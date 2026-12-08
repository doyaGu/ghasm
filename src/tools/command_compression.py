"""Decoder for the byte-token stream consumed at ROM $00267E."""

from __future__ import annotations

from dataclasses import dataclass
from enum import Enum


class CommandCompressionError(ValueError):
    """Raised when a command-compressed stream is malformed."""


class TokenKind(str, Enum):
    LITERAL = "literal"
    REPEAT_BYTE = "repeat_byte"
    REPEAT_PAIR = "repeat_pair"
    REPEAT_LITERAL_PAIRS = "repeat_literal_pairs"
    BACK_REFERENCE = "back_reference"


@dataclass(frozen=True)
class CommandToken:
    kind: TokenKind
    input_offset: int
    encoded: bytes
    output_offset: int
    output_size: int
    distance: int | None = None


@dataclass(frozen=True)
class CommandTokenRecipe:
    """One original token decision without retaining its literal byte values."""

    kind: TokenKind
    output_offset: int
    output_size: int
    distance: int | None = None


@dataclass(frozen=True)
class CommandDecodeResult:
    output: bytes
    tokens: tuple[CommandToken, ...]

    @property
    def encoded(self) -> bytes:
        """Reproduce the parsed token stream exactly, without recompression."""

        return b"".join(token.encoded for token in self.tokens)


def token_boundary_metrics(
    result: CommandDecodeResult, *, boundaries: tuple[int, ...] = (8, 16, 32)
) -> dict[str, object]:
    """Describe token placement without assigning graphics semantics to the bytes."""

    if any(boundary <= 0 for boundary in boundaries):
        raise ValueError("token boundaries must be positive")
    boundary_records: dict[str, dict[str, int]] = {}
    for boundary in boundaries:
        starts = sum(token.output_offset % boundary == 0 for token in result.tokens)
        ends = sum(
            (token.output_offset + token.output_size) % boundary == 0
            for token in result.tokens
        )
        crosses = sum(
            token.output_offset // boundary
            != (token.output_offset + token.output_size - 1) // boundary
            for token in result.tokens
            if token.output_size
        )
        crosses_by_kind = {
            kind.value: sum(
                token.kind == kind
                and token.output_size > 0
                and token.output_offset // boundary
                != (token.output_offset + token.output_size - 1) // boundary
                for token in result.tokens
            )
            for kind in TokenKind
        }
        back_references_crossing_history = sum(
            token.kind == TokenKind.BACK_REFERENCE
            and token.distance is not None
            and token.distance > token.output_offset % boundary
            for token in result.tokens
        )
        boundary_records[str(boundary)] = {
            "starts_aligned": starts,
            "ends_aligned": ends,
            "crosses": crosses,
            "crosses_by_kind": crosses_by_kind,
            "back_references_crossing_history": back_references_crossing_history,
        }
    return {
        "token_count": len(result.tokens),
        "encoded_size": len(result.encoded),
        "decoded_size": len(result.output),
        "boundaries": boundary_records,
    }


def compare_tokenizations(
    original: CommandDecodeResult, candidate: CommandDecodeResult
) -> dict[str, object]:
    """Compare token decisions at decoded offsets shared by two valid encodings."""

    if original.output != candidate.output:
        raise ValueError("tokenizations decode to different output bytes")
    original_by_offset = {token.output_offset: token for token in original.tokens}
    candidate_by_offset = {token.output_offset: token for token in candidate.tokens}
    shared_offsets = sorted(original_by_offset.keys() & candidate_by_offset.keys())
    exact = 0
    same_kind = 0
    same_span = 0
    first_difference: dict[str, object] | None = None
    for offset in shared_offsets:
        left = original_by_offset[offset]
        right = candidate_by_offset[offset]
        if left.kind == right.kind:
            same_kind += 1
        if left.output_size == right.output_size:
            same_span += 1
        if left.encoded == right.encoded:
            exact += 1
        elif first_difference is None:
            first_difference = {
                "output_offset": offset,
                "original_kind": left.kind.value,
                "original_output_size": left.output_size,
                "original_encoded": left.encoded.hex(),
                "candidate_kind": right.kind.value,
                "candidate_output_size": right.output_size,
                "candidate_encoded": right.encoded.hex(),
            }
    return {
        "shared_token_starts": len(shared_offsets),
        "exact_tokens_at_shared_starts": exact,
        "same_kind_at_shared_starts": same_kind,
        "same_span_at_shared_starts": same_span,
        "original_only_starts": len(original_by_offset.keys() - candidate_by_offset.keys()),
        "candidate_only_starts": len(candidate_by_offset.keys() - original_by_offset.keys()),
        "first_difference": first_difference,
    }


def _take(data: bytes, cursor: int, count: int, kind: TokenKind) -> bytes:
    end = cursor + count
    if end > len(data):
        raise CommandCompressionError(
            f"truncated {kind.value} token at compressed offset 0x{cursor - 1:X}"
        )
    return data[cursor:end]


def decode_command_stream(data: bytes, *, max_output_size: int = 0x1000000) -> CommandDecodeResult:
    """Decode exactly one length-bounded payload, consuming every input byte."""

    if max_output_size <= 0:
        raise CommandCompressionError("maximum output size must be positive")
    output = bytearray()
    tokens: list[CommandToken] = []
    cursor = 0
    while cursor < len(data):
        token_start = cursor
        output_start = len(output)
        control = data[cursor]
        cursor += 1
        distance: int | None = None

        if control & 0x80:
            kind = TokenKind.BACK_REFERENCE
            encoded_tail = _take(data, cursor, 1, kind)
            cursor += 1
            count = ((control >> 2) & 0x1F) + 2
            distance = (((control & 0x03) << 8) | encoded_tail[0]) + 1
            if distance > len(output):
                raise CommandCompressionError(
                    f"back-reference distance {distance} exceeds {len(output)} output "
                    f"byte(s) at compressed offset 0x{token_start:X}"
                )
            for _ in range(count):
                output.append(output[-distance])
        elif control & 0x20:
            repetitions = (control & 0x1F) + 2
            if control & 0x40:
                kind = TokenKind.REPEAT_LITERAL_PAIRS
                tail = _take(data, cursor, repetitions + 1, kind)
                cursor += len(tail)
                repeated = tail[0]
                for literal in tail[1:]:
                    output.extend((repeated, literal))
            else:
                kind = TokenKind.REPEAT_BYTE
                tail = _take(data, cursor, 1, kind)
                cursor += 1
                output.extend(tail * repetitions)
        elif control & 0x40:
            kind = TokenKind.REPEAT_PAIR
            repetitions = (control & 0x1F) + 2
            pair = _take(data, cursor, 2, kind)
            cursor += 2
            output.extend(pair * repetitions)
        else:
            kind = TokenKind.LITERAL
            count = (control & 0x1F) + 1
            literal = _take(data, cursor, count, kind)
            cursor += count
            output.extend(literal)

        if len(output) > max_output_size:
            raise CommandCompressionError(
                f"decoded output exceeds configured limit 0x{max_output_size:X}"
            )
        tokens.append(
            CommandToken(
                kind=kind,
                input_offset=token_start,
                encoded=data[token_start:cursor],
                output_offset=output_start,
                output_size=len(output) - output_start,
                distance=distance,
            )
        )
    return CommandDecodeResult(bytes(output), tuple(tokens))


def decode_length_prefixed_stream(
    data: bytes, *, max_output_size: int = 0x1000000
) -> tuple[int, CommandDecodeResult]:
    """Decode a big-endian 16-bit payload length followed by that payload."""

    if len(data) < 2:
        raise CommandCompressionError("length-prefixed stream is missing its 16-bit header")
    compressed_size = int.from_bytes(data[:2], "big")
    end = 2 + compressed_size
    if end > len(data):
        raise CommandCompressionError(
            f"length header requests {compressed_size} byte(s), only {len(data) - 2} remain"
        )
    return end, decode_command_stream(data[2:end], max_output_size=max_output_size)


def extract_command_stream_recipe(
    result: CommandDecodeResult,
) -> tuple[CommandTokenRecipe, ...]:
    """Discard encoded literals while preserving the original token topology."""

    return tuple(
        CommandTokenRecipe(
            kind=token.kind,
            output_offset=token.output_offset,
            output_size=token.output_size,
            distance=token.distance,
        )
        for token in result.tokens
    )


def encode_command_stream_with_recipe(
    data: bytes, recipe: tuple[CommandTokenRecipe, ...]
) -> bytes:
    """Rebuild an original token stream from editable decoded bytes."""

    encoded = bytearray()
    cursor = 0
    for index, token in enumerate(recipe):
        if token.output_offset != cursor:
            raise CommandCompressionError(
                f"recipe token {index} starts at {token.output_offset}, "
                f"expected {cursor}"
            )
        end = cursor + token.output_size
        if end > len(data):
            raise CommandCompressionError(
                f"recipe token {index} exceeds the {len(data)}-byte output"
            )
        chunk = data[cursor:end]
        if token.kind == TokenKind.LITERAL:
            if not 1 <= token.output_size <= 32:
                raise CommandCompressionError(
                    f"literal token {index} has invalid size {token.output_size}"
                )
            encoded.append(token.output_size - 1)
            encoded.extend(chunk)
        elif token.kind == TokenKind.REPEAT_BYTE:
            if not 2 <= token.output_size <= 33 or len(set(chunk)) != 1:
                raise CommandCompressionError(
                    f"repeat-byte token {index} no longer contains one value"
                )
            encoded.extend((0x20 | (token.output_size - 2), chunk[0]))
        elif token.kind == TokenKind.REPEAT_PAIR:
            if token.output_size % 2 or not 4 <= token.output_size <= 66:
                raise CommandCompressionError(
                    f"repeat-pair token {index} has invalid size {token.output_size}"
                )
            pair = chunk[:2]
            if chunk != pair * (token.output_size // 2):
                raise CommandCompressionError(
                    f"repeat-pair token {index} changes its repeated pair"
                )
            encoded.append(0x40 | (token.output_size // 2 - 2))
            encoded.extend(pair)
        elif token.kind == TokenKind.REPEAT_LITERAL_PAIRS:
            if token.output_size % 2 or not 4 <= token.output_size <= 66:
                raise CommandCompressionError(
                    f"repeat/literal token {index} has invalid size "
                    f"{token.output_size}"
                )
            if any(chunk[position] != chunk[0] for position in range(0, len(chunk), 2)):
                raise CommandCompressionError(
                    f"repeat/literal token {index} changes its repeated byte"
                )
            encoded.extend(
                (
                    0x60 | (token.output_size // 2 - 2),
                    chunk[0],
                )
            )
            encoded.extend(chunk[1::2])
        elif token.kind == TokenKind.BACK_REFERENCE:
            distance = token.distance
            if (
                distance is None
                or not 1 <= distance <= 1024
                or not 2 <= token.output_size <= 33
                or distance > cursor
            ):
                raise CommandCompressionError(
                    f"back-reference token {index} has invalid bounds"
                )
            for position in range(cursor, end):
                if data[position] != data[position - distance]:
                    raise CommandCompressionError(
                        f"back-reference token {index} differs at output "
                        f"offset 0x{position:X}"
                    )
            encoded_distance = distance - 1
            encoded.extend(
                (
                    0x80
                    | ((token.output_size - 2) << 2)
                    | (encoded_distance >> 8),
                    encoded_distance & 0xFF,
                )
            )
        else:
            raise CommandCompressionError(
                f"recipe token {index} has unsupported kind {token.kind}"
            )
        cursor = end
    if cursor != len(data):
        raise CommandCompressionError(
            f"recipe covers {cursor} of {len(data)} decoded byte(s)"
        )
    return bytes(encoded)


def _repeat_byte_candidate(data: bytes, position: int) -> tuple[int, bytes] | None:
    count = 1
    while count < 33 and position + count < len(data) and data[position + count] == data[position]:
        count += 1
    if count < 2:
        return None
    return count, bytes((0x20 | (count - 2), data[position]))


def _repeat_pair_candidate(data: bytes, position: int) -> tuple[int, bytes] | None:
    if position + 4 > len(data):
        return None
    pair = data[position : position + 2]
    repetitions = 1
    while (
        repetitions < 33
        and position + (repetitions + 1) * 2 <= len(data)
        and data[position + repetitions * 2 : position + repetitions * 2 + 2] == pair
    ):
        repetitions += 1
    if repetitions < 2:
        return None
    return repetitions * 2, bytes((0x40 | (repetitions - 2),)) + pair


def _repeat_literal_candidate(data: bytes, position: int) -> tuple[int, bytes] | None:
    if position + 4 > len(data):
        return None
    repeated = data[position]
    repetitions = 1
    while (
        repetitions < 33
        and position + (repetitions + 1) * 2 <= len(data)
        and data[position + repetitions * 2] == repeated
    ):
        repetitions += 1
    if repetitions < 2:
        return None
    literals = data[position + 1 : position + repetitions * 2 : 2]
    return (
        repetitions * 2,
        bytes((0x60 | (repetitions - 2), repeated)) + literals,
    )


def _back_reference_candidate(data: bytes, position: int) -> tuple[int, bytes] | None:
    best_count = 0
    best_distance = 0
    for distance in range(1, min(1024, position) + 1):
        count = 0
        while (
            count < 33
            and position + count < len(data)
            and data[position + count] == data[position + count - distance]
        ):
            count += 1
        if count >= 2 and (count > best_count or (count == best_count and distance < best_distance)):
            best_count = count
            best_distance = distance
    if best_count < 2:
        return None
    encoded_distance = best_distance - 1
    control = 0x80 | ((best_count - 2) << 2) | (encoded_distance >> 8)
    return best_count, bytes((control, encoded_distance & 0xFF))


def analyze_original_choices(data: bytes, result: CommandDecodeResult) -> dict[str, object]:
    """Measure special-token choices against the longest candidate of each class."""

    if result.output != data:
        raise ValueError("tokenization does not decode to the supplied bytes")
    precedence: dict[str, int] = {}
    special_count = 0
    maximum_span_within_kind = 0
    same_as_longest_candidate = 0
    for token in result.tokens:
        if token.kind == TokenKind.LITERAL:
            continue
        special_count += 1
        candidates = {
            TokenKind.BACK_REFERENCE: _back_reference_candidate(data, token.output_offset),
            TokenKind.REPEAT_BYTE: _repeat_byte_candidate(data, token.output_offset),
            TokenKind.REPEAT_PAIR: _repeat_pair_candidate(data, token.output_offset),
            TokenKind.REPEAT_LITERAL_PAIRS: _repeat_literal_candidate(
                data, token.output_offset
            ),
        }
        chosen = candidates[token.kind]
        if chosen is not None and chosen[0] == token.output_size:
            maximum_span_within_kind += 1
            if chosen[1] == token.encoded:
                same_as_longest_candidate += 1
        for alternative_kind, alternative in candidates.items():
            if alternative_kind == token.kind or alternative is None:
                continue
            if alternative[0] <= len(alternative[1]):
                continue
            key = f"{token.kind.value}>{alternative_kind.value}"
            precedence[key] = precedence.get(key, 0) + 1
    return {
        "special_token_count": special_count,
        "maximum_span_within_kind": maximum_span_within_kind,
        "shorter_than_maximum_span": special_count - maximum_span_within_kind,
        "same_as_longest_candidate": same_as_longest_candidate,
        "chosen_over_profitable_alternative": dict(sorted(precedence.items())),
    }


def encode_command_stream(data: bytes) -> bytes:
    """Deterministically encode data with the five confirmed token classes.

    This is a diagnostic encoder, not a claim about the original compressor.
    Exact compressed-byte comparison must be reported separately.
    """

    output = bytearray()
    literals = bytearray()

    def flush_literals() -> None:
        if literals:
            output.append(len(literals) - 1)
            output.extend(literals)
            literals.clear()

    position = 0
    while position < len(data):
        candidates = [
            candidate
            for candidate in (
                _back_reference_candidate(data, position),
                _repeat_byte_candidate(data, position),
                _repeat_pair_candidate(data, position),
                _repeat_literal_candidate(data, position),
            )
            if candidate is not None and candidate[0] > len(candidate[1])
        ]
        if candidates:
            size, encoded = max(
                candidates,
                key=lambda item: (item[0] - len(item[1]), item[0], bytes(reversed(item[1]))),
            )
            flush_literals()
            output.extend(encoded)
            position += size
            continue
        literals.append(data[position])
        position += 1
        if len(literals) == 32:
            flush_literals()
    flush_literals()
    return bytes(output)

/*
 * Weapon-projectile-owned views of the shared object record.
 *
 * Several offsets are deliberate unions. The chain index also selects a size
 * class (0..7), while the fused burst interprets that word as a byte offset
 * (2/4). +$4E names a homing target or a group leader. +$4C instead links a
 * foreground contact mark to its source projectile for tile priority.
 * The path at owner +$100 has three incompatible eight-byte slot formats;
 * player_projectile_bank owns their consumer views, player_weapon_system
 * integrates the Flame delta/position format. A short link sign-extends.
 */

    .ifndef GUNSTAR_GNU_PROJECTILE_FIELDS_INC
    .set GUNSTAR_GNU_PROJECTILE_FIELDS_INC,1

    .equ projectilePhase, 0x04
    .equ projectileAimAngle, 0x06

    .equ projectileChainIndex, 0x4A
    .equ projectileSizeClass, 0x4A
    .equ projectileOwnerRecord, 0x4C
    .equ projectileLinkedRecord, 0x4E
    .equ projectileTargetRecord, 0x4E
    .equ projectileLeaderRecord, 0x4E
    .equ projectilePathOffset, 0x50
    .equ projectileBurstStartAngle, 0x52

    /* Shared Flame producer/consumer slot: signed 1/16-pixel words. */
    .equ FlamePathSample_DeltaX, 0
    .equ FlamePathSample_PositionX, 2
    .equ FlamePathSample_DeltaY, 4
    .equ FlamePathSample_PositionY, 6
    .equ FlamePathSample_Bytes, 8
    .equ FlamePathSample_Count, 16
    .equ FlamePathSample_RingMask, 0x78

    .endif

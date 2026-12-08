/* Scene-object union, not the A100/A280 scene-state union. All fields are words.
 * Role is an unchecked byte offset into a longword table. A role/cache mismatch
 * clears only recState; a matching role does not imply that the body is active.
 * The parent stores the low word of its reserved adjacent child, sign-extended
 * by MOVEA.W on use. It neither allocates nor validates this handle.
 */

    .ifndef GUNSTAR_GNU_ATTRACT_STORY_OBJECT_FIELDS_INC
    .set GUNSTAR_GNU_ATTRACT_STORY_OBJECT_FIELDS_INC,1

    .equ attractStoryObjectSelector, 0x48
    .equ attractStoryObjectSelectorCache, 0x4A
    .equ attractStoryPhaseTimer, 0x4C
    .equ attractStoryOscillationCounter, 0x4E
    .equ attractStoryChildRecordPointer, 0x50

    .equ AttractStoryPhase_Active, 4
    .equ AttractLandingPhase_Wait, 4
    .equ AttractLandingPhase_Animate, 8

    .endif

/* Text-script record: phases 0/4; request is signed control or table byte
 * offset. WORD requests replace the pending value, not a queued script. LONG
 * completion reads pair +$48/+$4A (both zero); +$4C is independent. End/reset
 * clear active without clearing the cursor; reset retains marker visibility.
 * Delay is signed: zero runs, positive gates timing/skip, negative waits for a
 * press and blinks the advance marker. Input flag bit 7 enables pad OR reads.
 */

    .ifndef GUNSTAR_GNU_OBJECT_TEXT_SCRIPT_FIELDS_INC
    .set GUNSTAR_GNU_OBJECT_TEXT_SCRIPT_FIELDS_INC,1

    .equ TextScriptRecord_LifecyclePhase, 0x04
    .equ TextScriptRecordPhase_Setup, 0x00
    .equ TextScriptRecordPhase_Update, 0x04
    .equ TextScriptRecord_ScriptRequest, 0x48
    .equ TextScriptRecord_ActiveScriptSelector, 0x4A
    .equ TextScriptRecord_AdvanceWaitCountdown, 0x4C
    .equ TextScriptRecord_PlaneCursor, 0x4E
    .equ TextScriptRecord_DelaySkipThreshold, 0x50
    .equ TextScriptRecord_DelayCountdown, 0x52
    .equ TextScriptRecord_ScriptCursor, 0x54
    .equ TextScriptRecord_GlyphNotificationCommand, 0x58
    .equ TextScript_GlyphNotificationSound, 0xAD
    .equ TextScriptRecord_InputPollingFlagsByte, 0x59

    .endif

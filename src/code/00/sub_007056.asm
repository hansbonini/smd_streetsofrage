; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007056: 007056-00707C (confirmed: executed in the CDL runs)

sub_007056:
		jsr     sub_00708A(pc)
		subq.w  #$0001,$0050(a0)
		bne.s   loc_00706C
		subq.b  #$01,$0052(a0)
		beq.s   loc_00706E
		move.b  #$01,$0030(a0)
loc_00706C:
		rts
loc_00706E:
		lea     data_0070C0(pc),a6
		jsr     (sub_01053E).l
		jmp     sub_006C6E(pc)

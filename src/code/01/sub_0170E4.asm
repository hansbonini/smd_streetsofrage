; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0170E4: 0170E4-017120 (traced: reached by the static sweep)

sub_0170E4:
		bclr.b  #$00,$006A(a0)
		bne.w   loc_01700E
		move.w  $0014(a0),d1
		beq.s   loc_017104
		cmpi.w  #$0070,d1
		beq.s   loc_017104
		cmpi.w  #$0014,$0052(a0)
		bcs.s   loc_01710C
		bra.s   loc_017088
loc_017104:
		neg.l   $0020(a0)
		bra.w   loc_017088
loc_01710C:
		jsr     sub_017B42(pc)
		move.b  #$24,$0078(a0)
		addq.b  #$01,$0067(a0)
		moveq.l #$30,d0
		jmp     sub_01588A(pc)

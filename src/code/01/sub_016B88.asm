; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016B88: 016B88-016BC6 (traced: reached by the static sweep)

sub_016B88:
		movea.w $0070(a0),a1
		bset.b  #$02,$0001(a0)
		jsr     sub_017C36(pc)
		jsr     sub_017CF2(pc)
		jsr     sub_017B52(pc)
		subq.b  #$01,$0062(a0)
		beq.s   loc_016BBA
		bclr.b  #$02,$0001(a0)
		moveq.l #$00,d0
		btst.b  #$01,$0062(a0)
		bne.s   loc_016BB6
		moveq.l #$0C,d0
loc_016BB6:
		jmp     loc_01586A(pc)
loc_016BBA:
		clr.b   $0068(a0)
		clr.b   $0067(a0)
		jmp     loc_017AAE(pc)

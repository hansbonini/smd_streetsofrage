; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_012CE0: 012CE0-012D22 (traced: reached by the static sweep)

sub_012CE0:
		btst.b  #$03,($FA72).w
		beq.s   loc_012D20
		move.b  #$00,($FA53).w
		moveq.l #$01,d0
		jsr     sub_012B0A(pc)
		move.b  #$35,$0000(a1)
		move.l  $0010(a0),$0010(a1)
		move.l  $0014(a0),$0014(a1)
		move.l  $0018(a0),$0018(a1)
		addi.w  #$0028,$0018(a1)
		movea.w $0050(a0),a1
		moveq.l #$00,d1
		jsr     sub_0103D0(pc)
		jmp     sub_012B02(pc)
loc_012D20:
		rts

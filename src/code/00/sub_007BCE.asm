; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007BCE: 007BCE-007BFA (traced: reached by the static sweep)

sub_007BCE:
		jsr     sub_00AA22(pc)
		beq.s   loc_007BF8
		cmpi.b  #$03,d7
		beq.s   loc_007BF0
		cmpi.b  #$01,d7
		beq.s   loc_007BE8
		cmpi.b  #$02,d7
		bne.s   loc_007BF8
		rts
loc_007BE8:
		move.b  #$01,$007D(a1)
		rts
loc_007BF0:
		clr.w   $007E(a1)
		clr.b   $007C(a1)
loc_007BF8:
		rts

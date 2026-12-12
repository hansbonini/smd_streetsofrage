; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013FB4: 013FB4-013FE4 (traced: reached by the static sweep)

sub_013FB4:
		move.l  #$00003000,$005E(a0)
		move.l  #$FFF80000,$0024(a0)
		move.l  #$00040000,$001C(a0)
		movea.w $005C(a0),a1
		move.w  $0008(a1),d0
		btst.l  #$01,d0
		beq.s   loc_013FE2
		neg.l   $001C(a0)
		neg.l   $005E(a0)
loc_013FE2:
		rts

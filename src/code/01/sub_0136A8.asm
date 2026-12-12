; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0136A8: 0136A8-0136E2 (traced: reached by the static sweep)

sub_0136A8:
		move.w  #$FFB2,d7
		jsr     (sub_01069E).l
		move.w  #$0010,d0
		btst.b  #$01,$0009(a0)
		beq.s   loc_0136C2
		move.w  #$0012,d0
loc_0136C2:
		move.w  d0,$0008(a0)
		move.w  #$23B6,d1
		jsr     sub_0140CE(pc)
		move.w  #$000A,$0054(a0)
		move.b  #$03,$005B(a0)
		move.w  #$0001,$005E(a0)
		rts

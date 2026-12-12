; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0139E4: 0139E4-013A14 (traced: reached by the static sweep)

sub_0139E4:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_013A12
		move.w  #$0018,d0
		move.w  #$23B6,d1
		jsr     sub_0140CE(pc)
		jsr     sub_014048(pc)
		move.b  #$01,$000A(a0)
		move.w  #$003C,$0054(a0)
		move.b  #$07,$005B(a0)
		jsr     (sub_004D40).l
loc_013A12:
		rts

; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_073066: 073066-0730BA (confirmed: executed in the CDL runs)

sub_073066:
		moveq.l #$00,d0
		move.b  ($00FFF002).l,d0
		beq.w   loc_0730B8
		move.b  ($00FFF003).l,d0
		beq.s   loc_073082
		subq.b  #$01,($00FFF003).l
		rts
loc_073082:
		subq.b  #$01,($00FFF002).l
		beq.w   sub_072F8A
		move.b  #$04,($00FFF003).l
		lea     ($00FFF040).l,a3
		moveq.l #$04,d6
loc_07309C:
		movem.w d6,-(a7)
		addq.b  #$01,$0009(a3)
		move.b  $0009(a3),d3
		jsr     sub_0736DA(pc)
		adda.w  #$0030,a3
		movem.w (a7)+,d6
		dbf     d6,loc_07309C
loc_0730B8:
		rts

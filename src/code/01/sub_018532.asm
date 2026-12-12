; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018532: 018532-018564 (traced: reached by the static sweep)

sub_018532:
		move.w  #$2000,d7
loc_018536:
		lea     ($00FF8000).l,a4
		move.l  (a1)+,(a4)+
		move.l  #$00160000,(a4)+
loc_018544:
		moveq.l #$00,d0
		move.b  (a1)+,d0
		cmpi.b  #$FF,d0
		beq.s   loc_018558
		addi.w  #$07C0,d0
		add.w   d7,d0
		move.w  d0,(a4)+
		bra.s   loc_018544
loc_018558:
		move.b  #$01,($FA4F).w
		addq.w  #$0002,($FB4C).w
		rts

; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_019656: 019656-0196A4 (confirmed: executed in the CDL runs)

sub_019656:
		ext.l   d0
		ext.l   d1
		move.w  d0,d2
		move.w  d1,d3
		divs.w  d4,d0
		swap    d0
		divs.w  d5,d1
		swap    d1
		movea.l a2,a5
		lsr.w   #$04,d1
		add.w   d6,d1
		mulu.w  $002E(a1),d1
		lsr.w   #$04,d0
		add.w   d1,d0
		lea     $00(a5,d0.w),a5
		lsl.w   #$04,d6
		add.w   d6,d3
		andi.w  #$00FF,d3
		lsl.w   #$04,d3
		andi.w  #$FF00,d3
		andi.w  #$01FF,d2
		lsr.w   #$02,d2
		add.w   d3,d2
		andi.w  #$0FFC,d2
		cmpa.w  #$E000,a1
		beq.s   loc_01969E
		ori.w   #$6000,d2
		rts
loc_01969E:
		ori.w   #$4000,d2
		rts

; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007ADE: 007ADE-007B28 (traced: reached by the static sweep)

sub_007ADE:
		subq.b  #$01,$0057(a0)
		beq.s   loc_007B16
		moveq.l #$00,d0
		move.b  $0040(a0),d0
		lsl.w   #$02,d0
		lea     data_007B28(pc,d0.w),a1
		lea     ($00FF8000).l,a4
		move.l  (a1)+,(a4)+
		move.l  #$00010000,(a4)+
		moveq.l #$00,d0
		bchg.b  #$00,$0056(a0)
		beq.s   loc_007B0A
		moveq.l #$04,d0
loc_007B0A:
		move.l  data_007B40(pc,d0.w),(a4)+
		move.b  #$01,($FA18).w
		rts
loc_007B16:
		addq.b  #$01,$0030(a0)
		move.w  #$0002,$0024(a0)
		clr.w   $0054(a0)
		jmp     sub_0095CE(pc)

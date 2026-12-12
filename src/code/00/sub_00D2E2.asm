; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D2E2: 00D2E2-00D32C (confirmed: executed in the CDL runs)

sub_00D2E2:
		subq.w  #$0001,$0054(a0)
		move.w  $0054(a0),d0
		andi.w  #$000F,d0
		cmpi.w  #$000F,d0
		bne.s   loc_00D32A
		addq.b  #$01,$0058(a0)
		cmpi.b  #$06,$0058(a0)
		bcs.s   loc_00D306
		move.b  #$00,$0058(a0)
loc_00D306:
		moveq.l #$00,d0
		move.b  $0058(a0),d0
		lsl.w   #$02,d0
		lea     (data_03F53E).l,a1
		move.w  $00(a1,d0.w),($F43A).w
		addq.w  #$0002,d0
		cmpi.w  #$000C,d0
		bcs.s   loc_00D324
		moveq.l #$00,d0
loc_00D324:
		move.w  $00(a1,d0.w),($F43C).w
loc_00D32A:
		rts

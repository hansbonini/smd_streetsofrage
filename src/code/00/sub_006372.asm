; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006372: 006372-0063C4 (traced: reached by the static sweep)

sub_006372:
		subq.b  #$01,$0056(a0)
		bne.s   loc_0063C2
		move.b  #$02,$0056(a0)
		move.w  $0058(a0),d0
		lsl.w   #$02,d0
		lea     data_0063C4(pc,d0.w),a1
		move.w  $0010(a0),d1
		move.w  $0018(a0),d2
		jsr     sub_007E92(pc)
		bne.s   loc_0063C2
		move.b  #$0C,$0000(a6)
		move.w  $0014(a0),$0014(a6)
		add.w   (a1)+,d1
		add.w   (a1)+,d2
		move.w  d1,$0010(a6)
		move.w  d2,$0018(a6)
		move.w  #$0006,$0008(a6)
		cmpi.w  #$0007,$0058(a0)
		bcc.w   sub_00B17E
		addq.w  #$0001,$0058(a0)
loc_0063C2:
		rts

; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010F32: 010F32-010F5C (confirmed: executed in the CDL runs)

sub_010F32:
		move.w  d6,d3
		lea     (data_06EE52).l,a5
		moveq.l #$00,d0
		move.b  (a3)+,d0
		lsl.w   #$02,d0
		lea     $00(a5,d0.w),a5
loc_010F44:
		moveq.l #$00,d0
		move.b  (a5)+,d0
		lsl.w   #$05,d0
		lea     $00(a4,d0.w),a1
		jsr     sub_0104C6(pc)
		dbf     d3,loc_010F44
		dbf     d7,sub_010F32
		rts

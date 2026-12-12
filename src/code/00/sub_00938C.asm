; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00938C: 00938C-0093B4 (confirmed: executed in the CDL runs)

sub_00938C:
		moveq.l #$00,d6
		move.b  $0000(a0),d6
		subi.b  #$20,d6
		jsr     sub_00945A(pc)
		bsr.s   sub_0093CE
		bsr.s   sub_0093B4
		jsr     sub_009406(pc)
		move.w  d6,d0
		lea     (data_027032).l,a1
		add.w   d0,d0
		add.w   d0,d0
		movea.l $00(a1,d0.w),a1
		rts

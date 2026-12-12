; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007252: 007252-00727A (confirmed: executed in the CDL runs)

sub_007252:
		bset.b  #$00,$0031(a0)
		bne.s   loc_007276
		jsr     (sub_0104D8).l
		andi.w  #$0007,d0
		add.w   d0,d0
		move.w  data_00727A(pc,d0.w),d0
		ext.l   d0
		move.l  d0,$001C(a0)
		ori.b   #$04,$0001(a0)
loc_007276:
		jmp     sub_00B20E(pc)

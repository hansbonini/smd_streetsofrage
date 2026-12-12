; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C336: 00C336-00C356 (traced: reached by the static sweep)

sub_00C336:
		moveq.l #$00,d7
		moveq.l #$00,d0
		move.b  $0058(a0),d0
		addq.b  #$01,$0058(a0)
		move.b  data_00C356(pc,d0.w),d7
		add.w   d0,d0
		move.w  data_00C35E(pc,d0.w),d6
		move.l  #$00800000,d4
		jmp     sub_00B9BA(pc)

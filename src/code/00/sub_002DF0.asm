; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002DF0: 002DF0-002E32 (confirmed: executed in the CDL runs)

sub_002DF0:
		move.b  $0030(a0),d1
		eor.b   d0,d1
		beq.s   loc_002E2C
		move.b  d0,$0030(a0)
		lea     data_002F2C(pc),a1
		move.b  $00(a1,d0.w),d0
		movea.l $0004(a0),a1
		jsr     sub_0035D0(pc)
		jsr     sub_003A14(pc)
		jsr     sub_003614(pc)
		jsr     sub_003936(pc)
		bclr.b  #$01,$0058(a0)
		beq.s   loc_002E2C
		move.b  $005A(a0),$000A(a0)
		move.b  $005B(a0),$000D(a0)
loc_002E2C:
		jsr     sub_002E32(pc)
		rts

; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013B6C: 013B6C-013BC2 (traced: reached by the static sweep)

sub_013B6C:
		move.l  #$00100040,d0
		jsr     sub_012A78(pc)
		tst.w   d7
		beq.s   loc_013BB4
		btst.l  #$00,d7
		beq.s   loc_013B88
		move.l  $0020(a0),d0
		add.l   d0,$0014(a0)
loc_013B88:
		btst.l  #$01,d7
		beq.s   loc_013B96
		move.l  $001C(a0),d0
		add.l   d0,$0010(a0)
loc_013B96:
		cmpi.l  #$00028000,$0014(a0)
		bgt.s   loc_013BA8
		move.l  #$00028000,$0014(a0)
loc_013BA8:
		jsr     sub_014048(pc)
		jsr     sub_01401E(pc)
		jmp     sub_013ED8(pc)
loc_013BB4:
		move.b  #$00,$005B(a0)
		move.b  #$02,$0030(a0)
		rts

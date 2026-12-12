; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014214: 014214-01426E (traced: reached by the static sweep)

sub_014214:
		jsr     (sub_0097CE).l
		beq.s   loc_014262
		cmpi.w  #$0080,$002C(a0)
		bgt.s   loc_01422C
		move.l  #$00000000,$0020(a0)
loc_01422C:
		moveq.l #$00,d7
		cmpi.w  #$00A0,$0018(a0)
		blt.s   loc_014254
		move.l  #$00A00000,$0018(a0)
		move.l  $0024(a0),d0
		cmpi.l  #$00010000,d0
		blt.s   loc_014262
		asr.l   #$01,d0
		move.l  d0,$0024(a0)
		neg.l   $0024(a0)
loc_014254:
		move.l  $0062(a0),d0
		add.l   d0,$0024(a0)
		jmp     (sub_00B20E).l
loc_014262:
		moveq.l #$01,d7
		rts
loc_014266:
		lea     jtbl_01426E(pc),a1
		jmp     sub_012B3C(pc)

; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01417C: 01417C-014204 (traced: reached by the static sweep)

sub_01417C:
		jsr     (sub_0097CE).l
		beq.s   loc_0141FA
		cmpi.l  #$00708000,$0014(a0)
		bgt.s   loc_0141FA
		jsr     (sub_00AA22).l
		cmpi.b  #$03,d7
		bne.s   loc_0141A2
		move.w  #$0000,$007C(a0)
		rts
loc_0141A2:
		cmpi.b  #$01,d7
		bne.s   loc_0141B6
		move.b  #$14,$0034(a0)
		move.b  #$01,$007D(a1)
		bra.s   loc_0141F4
loc_0141B6:
		cmpi.b  #$02,d7
		bne.s   loc_0141F4
		move.l  $001C(a0),d0
		neg.l   d0
		asr.l   #$03,d0
		move.l  d0,$001C(a0)
		move.l  $0020(a0),d0
		asr.l   #$03,d0
		move.l  d0,$0020(a0)
		move.l  #$FFFD0000,$0024(a0)
		move.l  #$00014000,$0062(a0)
		move.b  #$02,$000A(a0)
		move.b  #$02,$0030(a0)
		jsr     (sub_0095E8).l
loc_0141F4:
		jmp     (sub_00B20E).l
loc_0141FA:
		jsr     (sub_0095E8).l
		jmp     sub_012B02(pc)

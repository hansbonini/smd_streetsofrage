; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00D8EC: 00D8EC-00D948 (confirmed: executed in the CDL runs)

sub_00D8EC:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00D900
		bset.b  #$02,$0001(a0)
		moveq.l #$28,d0
		jsr     sub_0096C0(pc)
loc_00D900:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00D946
		btst.b  #$01,$0031(a0)
		bne.s   loc_00D938
		cmpi.b  #$01,$000A(a0)
		bne.s   loc_00D946
		bset.b  #$01,$0031(a0)
		movea.w $006A(a0),a1
		move.b  #$03,$0051(a1)
		bclr.b  #$03,$0001(a1)
		bclr.b  #$03,$0048(a0)
		moveq.l #$A8,d7
		jsr     sub_01069E(pc)
loc_00D938:
		cmpi.b  #$02,$000A(a0)
		bne.s   loc_00D946
		move.w  #$0100,$0030(a0)
loc_00D946:
		rts

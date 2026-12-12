; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0164FC: 0164FC-016542 (traced: reached by the static sweep)

sub_0164FC:
		tst.w   $0032(a0)
		ble.s   loc_016512
		bset.b  #$00,$004B(a0)
		subq.b  #$01,$0062(a0)
		beq.w   loc_017AAE
		rts
loc_016512:
		bset.b  #$00,$0001(a0)
		subq.b  #$01,$0062(a0)
		beq.s   sub_016568
		cmpi.b  #$5A,$0062(a0)
		beq.s   loc_01652A
		bhi.s   loc_01658A
		rts
loc_01652A:
		btst.b  #$06,($FA05).w
		bne.s   sub_016542
loc_016532:
		jsr     (sub_0092F0).l
		jsr     sub_017F9C(pc)
		bsr.s   sub_016542
		jmp     loc_0171F6(pc)

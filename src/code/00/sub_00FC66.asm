; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00FC66: 00FC66-00FCB6 (traced: reached by the static sweep)

sub_00FC66:
		jsr     sub_00938C(pc)
		andi.w  #$0FFF,d1
		addi.w  #$0000,d1
		jsr     sub_00B1D6(pc)
		bset.b  #$03,$0001(a0)
		move.w  #$0202,$000C(a0)
		move.w  #$0018,$0008(a0)
		movea.w $0042(a0),a1
		btst.b  #$04,$0040(a1)
		beq.s   loc_00FC9A
		move.w  #$001C,$0008(a0)
loc_00FC9A:
		cmpi.w  #$0004,($FF02).w
		bne.s   loc_00FCA8
		bset.b  #$04,$0001(a0)
loc_00FCA8:
		tst.b   $0040(a0)
		beq.s   sub_00FCB6
		move.w  #$0400,$0030(a0)
		rts

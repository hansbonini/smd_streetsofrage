; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0160D0: 0160D0-016106 (traced: reached by the static sweep)

sub_0160D0:
		jsr     sub_016234(pc)
		cmpi.w  #$0014,$0014(a1)
		bcs.s   loc_0160E4
		cmpi.w  #$0019,$0050(a0)
		bcc.s   loc_0160E8
loc_0160E4:
		clr.b   $0067(a0)
loc_0160E8:
		moveq.l #$04,d0
		swap    d0
		cmpi.b  #$02,$005D(a0)
		bne.s   loc_0160F8
		addi.w  #$8000,d0
loc_0160F8:
		tst.b   $0060(a0)
		bpl.w   loc_01605E
		neg.l   d0
		bra.w   loc_01605E

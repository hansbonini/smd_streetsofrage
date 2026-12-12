; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0164CA: 0164CA-0164FC (traced: reached by the static sweep)

sub_0164CA:
		movea.w $0064(a0),a1
		jsr     sub_017A94(pc)
		jsr     sub_017C36(pc)
		jsr     sub_017CF2(pc)
		jsr     sub_017B52(pc)
		bclr.b  #$02,$0037(a0)
		bne.w   loc_017AAA
		cmpi.b  #$03,$0030(a0)
		beq.s   loc_0164FA
		btst.b  #$00,$0066(a0)
		beq.w   loc_017AAE
loc_0164FA:
		rts

; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00EB6E: 00EB6E-00EBAC (confirmed: executed in the CDL runs)

sub_00EB6E:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00EB90
		jsr     sub_0092AC(pc)
		bne.s   loc_00EBAA
		move.w  #$0014,d0
		jsr     sub_0096C0(pc)
		bset.b  #$02,$0001(a0)
		bclr.b  #$00,$0048(a0)
loc_00EB90:
		jsr     sub_00A9BA(pc)
		bmi.s   loc_00EBAA
		cmpi.b  #$03,$000A(a0)
		bne.s   loc_00EBAA
		move.w  #$0C00,$0030(a0)
		bset.b  #$02,$0031(a0)
loc_00EBAA:
		rts

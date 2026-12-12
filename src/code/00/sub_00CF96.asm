; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CF96: 00CF96-00CFA4 (confirmed: executed in the CDL runs)

sub_00CF96:
		subq.w  #$0001,$0056(a0)
		bne.s   loc_00CFA2
		move.b  $0059(a0),$0030(a0)
loc_00CFA2:
		rts

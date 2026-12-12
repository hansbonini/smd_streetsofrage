; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CFA4: 00CFA4-00CFB8 (confirmed: executed in the CDL runs)

sub_00CFA4:
		move.w  #$0446,d1
		bra.s   loc_00CFAE
loc_00CFAA:
		move.w  #$0ACE,d1
loc_00CFAE:
		move.w  d1,(a1)
		move.b  #$01,($FA01).w
		rts

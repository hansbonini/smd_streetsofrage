; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011A68: 011A68-011A76 (confirmed: executed in the CDL runs)

sub_011A68:
		moveq.l #$10,d6
		jsr     sub_0105CE(pc)
		bne.s   loc_011A74
		addq.w  #$0002,($FB48).w
loc_011A74:
		rts

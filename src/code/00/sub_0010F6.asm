; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0010F6: 0010F6-001104 (confirmed: executed in the CDL runs)

sub_0010F6:
		jsr     (sub_0105CC).l
		bne.s   loc_001102
		addq.w  #$0002,($FB0E).w
loc_001102:
		rts

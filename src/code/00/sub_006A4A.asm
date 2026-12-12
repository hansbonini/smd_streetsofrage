; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006A4A: 006A4A-006A60 (confirmed: executed in the CDL runs)

sub_006A4A:
		moveq.l #$0A,d7
loc_006A4C:
		lea     ($FF0C).w,a6
		cmpa.w  #$B800,a0
		beq.s   loc_006A5A
		lea     ($FF14).w,a6
loc_006A5A:
		jsr     (sub_010DA6).l

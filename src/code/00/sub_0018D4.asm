; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0018D4: 0018D4-0018F6 (confirmed: executed in the CDL runs)

sub_0018D4:
		lea     ($FC04).w,a1
		cmpa.w  #$B800,a0
		beq.s   loc_0018E2
		lea     ($FC08).w,a1
loc_0018E2:
		move.w  $0054(a0),d0
		or.w    (a1),d0
		move.w  d0,$0054(a0)
		lea     jtbl_0018F6(pc),a1
		jmp     (sub_00B186).l

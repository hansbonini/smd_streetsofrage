; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001564: 001564-001578 (confirmed: executed in the CDL runs)

sub_001564:
		lea     ($B800).w,a0
		lea     jtbl_001578(pc),a1
		move.w  $0030(a0),d0
		move.w  $00(a1,d0.w),d0
		jmp     $00(a1,d0.w)

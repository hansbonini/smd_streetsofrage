; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_072F82: 072F82-072F8A (confirmed: executed in the CDL runs)

sub_072F82:
		lsl.w   #$02,d0
		movea.l $00(a0,d0.w),a0
		rts

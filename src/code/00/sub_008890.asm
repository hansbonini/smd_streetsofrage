; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_008890: 008890-0088A0 (traced: reached by the static sweep)

sub_008890:
		move.w  ($F910).w,d0
		move.w  jtbl_0088A0(pc,d0.w),d0
		jsr     jtbl_0088A0(pc,d0.w)
		jmp     sub_00AD8E(pc)

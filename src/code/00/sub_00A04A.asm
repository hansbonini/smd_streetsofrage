; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00A04A: 00A04A-00A070 (confirmed: executed in the CDL runs)

sub_00A04A:
		move.b  #$01,$0044(a0)
		movea.w $003E(a0),a1
		move.b  $007D(a1),d1
		moveq.l #$00,d0
		btst.b  #$01,$0059(a1)
		bne.s   loc_00A068
		move.b  $007D(a1),d0
		add.w   d0,d0
loc_00A068:
		move.w  StateJumps_00A070(pc,d0.w),d0
		movea.l d0,a2
		jmp     (a2)

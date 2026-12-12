; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01934A: 01934A-019368 (confirmed: executed in the CDL runs)

sub_01934A:
		lea     ($00FF5400).l,a2
		move.w  ($E002).w,d0
		jsr     sub_0190EA(pc)
		cmpi.w  #$0004,($FF02).w
		beq.s   loc_019366
		move.l  ($E00E).w,$000E(a1)
loc_019366:
		rts

; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017F08: 017F08-017F26 (traced: reached by the static sweep)

sub_017F08:
		btst.b  #$06,($FA05).w
		bne.s   loc_017F1C
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_017F1A
		addq.w  #$0002,d2
loc_017F1A:
		addq.b  #$02,d1
loc_017F1C:
		move.b  d1,$004A(a0)
		move.w  d2,$0032(a0)
		rts

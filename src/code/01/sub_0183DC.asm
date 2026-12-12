; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0183DC: 0183DC-0183F0 (traced: reached by the static sweep)

sub_0183DC:
		jsr     (sub_0105CC).l
loc_0183E2:
		bne.s   loc_0183EE
		addq.w  #$0002,($FB4C).w
		move.w  #$0040,($FB0C).w
loc_0183EE:
		rts

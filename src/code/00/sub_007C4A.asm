; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007C4A: 007C4A-007C68 (traced: reached by the static sweep)

sub_007C4A:
		jsr     sub_00B20E(pc)
		cmpi.w  #$0040,$0018(a0)
		bcc.s   loc_007C66
		addq.b  #$01,$0030(a0)
		move.b  #$32,$0050(a0)
		move.w  #$0040,$0018(a0)
loc_007C66:
		rts

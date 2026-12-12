; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00FC1C: 00FC1C-00FC66 (traced: reached by the static sweep)

sub_00FC1C:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00FC36
		ori.b   #$09,$0001(a0)
		move.b  #$02,$0050(a0)
		move.b  #$01,$0051(a0)
loc_00FC36:
		subq.b  #$01,$0051(a0)
		bne.s   loc_00FC64
		jsr     (sub_000E46).l
		bne.s   loc_00FC64
		move.b  #$28,$0000(a1)
		move.w  $0042(a0),$0042(a1)
		move.b  $0034(a0),$0034(a1)
		subq.b  #$01,$0050(a0)
		beq.w   loc_009E3E
		move.b  #$08,$0051(a0)
loc_00FC64:
		rts

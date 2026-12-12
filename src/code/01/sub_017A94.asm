; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017A94: 017A94-017AB8 (traced: reached by the static sweep)

sub_017A94:
		move.w  $0010(a1),d0
		sub.w   $0010(a0),d0
		smi.b   $0060(a0)
		bpl.s   loc_017AA4
		neg.w   d0
loc_017AA4:
		move.w  d0,$0050(a0)
		rts
loc_017AAA:
		clr.b   $0066(a0)
loc_017AAE:
		move.b  #$01,$0030(a0)
		jmp     sub_015888(pc)

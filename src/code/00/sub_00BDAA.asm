; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BDAA: 00BDAA-00BDBC (traced: reached by the static sweep)

sub_00BDAA:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00BDBA
		move.b  #$06,$0030(a0)
		jmp     sub_00BE2E(pc)
loc_00BDBA:
		rts

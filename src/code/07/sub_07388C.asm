; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_07388C: 07388C-0738BC (confirmed: executed in the CDL runs)

sub_07388C:
		subq.b  #$01,$000E(a3)
		bne.s   loc_0738A2
		bclr.b  #$05,$0000(a3)
		jsr     sub_0738D8(pc)
		jsr     sub_0739B6(pc)
		rts
loc_0738A2:
		btst.b  #$01,(a3)
		bne.s   loc_0738BA
		jsr     (sub_0738BC).l
		jsr     sub_0739AC(pc)
		jsr     sub_072C1A(pc)
		jsr     sub_073980(pc)
loc_0738BA:
		rts

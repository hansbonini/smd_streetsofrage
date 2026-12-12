; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003496: 003496-0034CA (confirmed: executed in the CDL runs)

sub_003496:
		moveq.l #$a2,d7
		movea.w $007E(a0),a1
		cmpi.b  #$26,$0000(a1)
		bne.s   loc_0034A6
		moveq.l #$a4,d7
loc_0034A6:
		jsr     sub_0035D6(pc)
		andi.b  #$FE,$0030(a0)
		movea.w $007E(a0),a1
		move.w  $0010(a0),d0
		cmp.w   $0010(a1),d0
		bcs.s   loc_0034C2
		addq.b  #$01,$0030(a0)
loc_0034C2:
		jsr     sub_00351E(pc)
		bne.w   loc_0033E4

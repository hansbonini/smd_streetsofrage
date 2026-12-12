; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0065DC: 0065DC-006618 (confirmed: executed in the CDL runs)

sub_0065DC:
		jsr     sub_00B20E(pc)
		jsr     sub_00AD2A(pc)
		beq.s   loc_006602
		move.w  d6,$0018(a0)
		addq.b  #$01,$0030(a0)
		move.w  #$0003,$0050(a0)
		movea.l $0004(a0),a1
		move.w  $0008(a0),d0
		addq.w  #$0004,d0
		jmp     sub_00B1A2(pc)
loc_006602:
		cmpi.w  #$0003,($FF02).w
		bne.s   loc_006616
		cmpi.w  #$1000,d6
		bne.s   loc_006616
		move.w  #$0040,$0014(a0)
loc_006616:
		rts

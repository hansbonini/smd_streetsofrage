; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0171CC: 0171CC-0171F8 (traced: reached by the static sweep)

sub_0171CC:
		andi.b  #$01,$0037(a0)
		jsr     sub_017C36(pc)
		jsr     sub_017CF2(pc)
		jsr     sub_017B52(pc)
		cmpi.w  #$0001,d7
		bne.s   loc_0171EA
		move.b  #$01,$007D(a1)
loc_0171EA:
		cmpi.b  #$08,$000A(a0)
		beq.w   loc_017AAE
		rts
loc_0171F6:
		movea.l a0,a2

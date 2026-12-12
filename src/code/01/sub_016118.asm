; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016118: 016118-016152 (traced: reached by the static sweep)

sub_016118:
		andi.b  #$01,$0037(a0)
		movea.w $0072(a0),a1
		jsr     sub_0179F8(pc)
		jsr     sub_017A94(pc)
		jsr     sub_017B2C(pc)
		jsr     sub_017C36(pc)
		jsr     sub_017CF2(pc)
		jsr     sub_017B52(pc)
		cmpi.w  #$0001,d7
		bne.s   loc_016146
		move.b  #$01,$007D(a1)
loc_016146:
		clr.b   $0079(a0)
		lea     jtbl_016152(pc),a5
		jmp     loc_017A5C(pc)

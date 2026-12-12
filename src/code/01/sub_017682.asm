; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017682: 017682-0176AA (traced: reached by the static sweep)

sub_017682:
		andi.b  #$01,$0037(a0)
		jsr     sub_01753A(pc)
		bclr.b  #$00,$004B(a0)
		jsr     sub_017AF6(pc)
		jsr     sub_017C36(pc)
		jsr     sub_017CF2(pc)
		jsr     sub_017B52(pc)
		lea     jtbl_0176AA(pc),a5
		jmp     loc_017A5C(pc)

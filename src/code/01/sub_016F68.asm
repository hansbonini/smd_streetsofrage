; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_016F68: 016F68-016F96 (traced: reached by the static sweep)

sub_016F68:
		bclr.b  #$00,$006A(a0)
		cmpi.w  #$00E0,$0050(a0)
		bcc.s   loc_016F86
		cmpi.w  #$0028,$0050(a0)
		bcc.s   loc_016F8E
		cmpi.w  #$0010,$0052(a0)
		bcs.s   loc_016F8E
loc_016F86:
		clr.l   $001C(a0)
		clr.b   $0067(a0)
loc_016F8E:
		jsr     sub_01797E(pc)
		jmp     sub_017AB8(pc)

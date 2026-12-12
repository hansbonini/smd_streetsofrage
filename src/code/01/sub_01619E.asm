; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_01619E: 01619E-0161C6 (traced: reached by the static sweep)

sub_01619E:
		move.b  #$01,$006D(a0)
		move.b  $0030(a1),d0
		jsr     sub_0162A4(pc)
		tst.b   $0079(a0)
		beq.s   loc_0161BA
		cmpi.w  #$001A,$0052(a0)
		bcs.s   loc_0161BE
loc_0161BA:
		addq.b  #$01,$0067(a0)
loc_0161BE:
		jsr     sub_016BC6(pc)
		jmp     sub_017AB8(pc)

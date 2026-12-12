; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014CF6: 014CF6-014D36 (traced: reached by the static sweep)

sub_014CF6:
		movea.w $005C(a0),a1
		cmpi.b  #$01,$0030(a1)
		ble.s   loc_014D2E
		cmpi.b  #$78,$0030(a1)
		beq.s   loc_014D2E
		cmpi.b  #$79,$0030(a1)
		beq.s   loc_014D2E
		tst.b   $0044(a1)
		bne.w   sub_014E44
		cmpi.b  #$03,$000A(a0)
		beq.w   sub_014E44
		move.b  #$01,$0044(a0)
		bra.w   loc_014E4A
loc_014D2E:
		lea     jtbl_014D36(pc),a1
		jmp     loc_012B4C(pc)

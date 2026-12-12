; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BDBC: 00BDBC-00BDF4 (traced: reached by the static sweep)

sub_00BDBC:
		tst.b   $005A(a0)
		beq.s   loc_00BDF2
		move.l  #$00870001,d0
		jsr     sub_012B0A(pc)
		move.b  #$01,$0058(a1)
		move.l  #$00890001,d0
		jsr     sub_012B0A(pc)
		move.b  #$01,$0058(a1)
		move.w  #$0014,$0054(a0)
		move.b  #$07,$0030(a0)
		jmp     sub_00BE2E(pc)
loc_00BDF2:
		rts

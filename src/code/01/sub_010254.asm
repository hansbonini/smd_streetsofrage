; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010254: 010254-010296 (confirmed: executed in the CDL runs)

sub_010254:
		btst.b  #$02,$0031(a0)
		bne.s   loc_01027E
		move.w  $0010(a0),d0
		subi.w  #$0020,d0
		movea.w $0042(a0),a1
		cmp.w   $0010(a1),d0
		bgt.s   loc_010286
		bset.b  #$02,$0031(a0)
		movea.w $003E(a0),a1
		bclr.b  #$00,$0001(a1)
loc_01027E:
		btst.b  #$01,$0031(a0)
		bne.s   loc_010288
loc_010286:
		rts
loc_010288:
		movea.w $003E(a0),a1
		bset.b  #$02,$0031(a1)
		jmp     loc_009E3E(pc)

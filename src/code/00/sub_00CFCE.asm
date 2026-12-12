; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00CFCE: 00CFCE-00D014 (confirmed: executed in the CDL runs)

sub_00CFCE:
		move.w  #$FFB5,d7
		jsr     sub_01069E(pc)
		ori.b   #$01,$0001(a0)
		move.w  #$0028,$0054(a0)
		move.b  #$01,$0030(a0)
		move.l  #$00660001,d0
		jsr     sub_012B0A(pc)
		move.w  a1,$0050(a0)
		move.l  #$00670001,d0
		jsr     sub_012B0A(pc)
		move.w  a1,$0052(a0)
		move.l  #$00680001,d0
		jsr     sub_012B0A(pc)
		move.w  a1,$0056(a0)
		rts

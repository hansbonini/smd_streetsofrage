; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C930: 00C930-00C956 (confirmed: executed in the CDL runs)

sub_00C930:
		ori.b   #$0A,$0001(a0)
		move.w  #$00B0,$0018(a0)
		move.w  #$00A0,$0010(a0)
		move.w  #$0014,$0054(a0)
		lea     (SpriteMap_03A300).l,a1
		move.w  #$C031,d1
		jmp     sub_00B1DE(pc)

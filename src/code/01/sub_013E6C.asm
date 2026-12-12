; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013E6C: 013E6C-013E9E (traced: reached by the static sweep)

sub_013E6C:
		andi.b  #$FB,$0001(a0)
		ori.b   #$08,$0001(a0)
		move.w  #$0005,$0054(a0)
		move.b  #$02,$005B(a0)
		move.w  #$23B6,d1
		move.l  #SpriteMap_03468A,$0004(a0)
		moveq.l #$18,d0
		jsr     sub_0140CE(pc)
		addq.b  #$02,$000A(a0)
		jmp     sub_014048(pc)

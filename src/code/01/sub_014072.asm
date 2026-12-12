; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014072: 014072-01409A (traced: reached by the static sweep)

sub_014072:
		ori.b   #$0C,$0001(a0)
		move.l  #$00080000,$001C(a0)
		move.l  #$00080000,$0020(a0)
		jsr     sub_01401E(pc)
		move.w  #$225C,d1
		moveq.l #$00,d0
		jsr     sub_0140CE(pc)
		jmp     sub_014048(pc)

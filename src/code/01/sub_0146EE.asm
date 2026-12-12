; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0146EE: 0146EE-014720 (traced: reached by the static sweep)

sub_0146EE:
		ori.b   #$04,$0001(a0)
		movea.w $0050(a0),a1
		ori.b   #$04,$0001(a1)
		jsr     sub_01577C(pc)
		jsr     sub_015704(pc)
		neg.l   $001C(a0)
		move.l  #$00000000,$0020(a0)
		move.b  #$01,$005B(a0)
		move.w  #$0014,$0054(a0)
		rts

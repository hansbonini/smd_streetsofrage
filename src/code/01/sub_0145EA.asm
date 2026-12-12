; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0145EA: 0145EA-014608 (traced: reached by the static sweep)

sub_0145EA:
		ori.b   #$04,$0001(a0)
		movea.w $0050(a0),a1
		ori.b   #$04,$0001(a1)
		move.b  #$01,$005B(a0)
		jsr     sub_01577C(pc)
		jmp     sub_015704(pc)

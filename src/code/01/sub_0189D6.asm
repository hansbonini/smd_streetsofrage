; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0189D6: 0189D6-018A02 (traced: reached by the static sweep)

sub_0189D6:
		tst.b   $0000(a0)
		beq.s   loc_0189FE
		move.w  d7,-(a7)
		move.w  #$00FE,($FF02).w
		jsr     (sub_005218).l
		move.w  #$0007,($FF02).w
		clr.w   $0054(a0)
		move.w  (a7)+,d7
		cmpi.b  #$02,$0030(a0)
		bne.s   loc_018A00
loc_0189FE:
		subq.b  #$01,d7
loc_018A00:
		rts

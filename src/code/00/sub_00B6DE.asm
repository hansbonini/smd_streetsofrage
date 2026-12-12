; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00B6DE: 00B6DE-00B736 (confirmed: executed in the CDL runs)

sub_00B6DE:
		tst.w   ($FB06).w
		bne.s   loc_00B70E
		moveq.l #$00,d7
		move.b  ($FA30).w,d7
		addq.b  #$01,($FA30).w
		move.b  ($FA31).w,d0
		cmp.b   ($FA30).w,d0
		blt.s   loc_00B6FC
		jmp     loc_00B710(pc)
loc_00B6FC:
		moveq.l #$00,d0
		move.b  ($FA33).w,d0
		move.w  d0,($FF00).w
		tst.b   ($FA32).w
		bne.s   loc_00B70E
		rts
loc_00B70E:
		rts
loc_00B710:
		lsl.w   #$03,d7
		movea.l ($FC24).w,a0
		moveq.l #$00,d0
		move.w  $00(a0,d7.w),d0
		jsr     sub_012B0A(pc)
		move.w  $02(a0,d7.w),d0
		move.b  d0,$0000(a1)
		move.w  $04(a0,d7.w),($FB06).w
		move.w  $06(a0,d7.w),$0066(a1)
		rts

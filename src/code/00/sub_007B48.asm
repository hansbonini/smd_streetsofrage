; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007B48: 007B48-007BC4 (traced: reached by the static sweep)

sub_007B48:
		move.b  #$F4,$0002(a0)
		jsr     sub_007BCE(pc)
		move.b  #$EA,$0002(a0)
		jsr     sub_007BCE(pc)
		move.b  #$E9,$0002(a0)
		addi.l  #$00008000,$0024(a0)
		jsr     sub_00B20E(pc)
		move.w  $0054(a0),d0
		move.w  data_007BC4(pc,d0.w),d0
		cmp.w   $0018(a0),d0
		bcc.s   loc_007BA2
		addq.w  #$0002,$0054(a0)
		jsr     sub_007E92(pc)
		bne.s   loc_007BA2
		move.b  #$43,$0000(a6)
		move.w  $0010(a0),$0010(a6)
		move.w  $0014(a0),$0014(a6)
		move.w  $0018(a0),$0018(a6)
		move.w  a0,$0050(a6)
loc_007BA2:
		cmpi.w  #$00A0,$0018(a0)
		bcs.s   loc_007BC2
		move.l  #$FFFD0000,$0024(a0)
		clr.b   $0052(a0)
		addq.b  #$01,$0030(a0)
		jsr     sub_004D40(pc)
		jmp     sub_0095E8(pc)
loc_007BC2:
		rts

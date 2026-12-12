; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00BE2E: 00BE2E-00BEA6 (traced: reached by the static sweep)

sub_00BE2E:
		moveq.l #$00,d0
		move.b  $0058(a0),d0
		addq.b  #$01,$0058(a0)
		addi.b  #$10,d0
		jsr     sub_00B736(pc)
		jmp     sub_01053E(pc)
loc_00BE44:
		moveq.l #$00,d0
		move.b  $0059(a0),d0
		addq.b  #$01,$0059(a0)
		lsl.w   #$04,d0
		lea     (data_03F4FE).l,a1
		lea     $00(a1,d0.w),a1
		move.l  $0000(a1),($F446).w
		move.l  $0004(a1),($F44A).w
		move.l  $0008(a1),($F44E).w
		move.l  $000C(a1),($F452).w
		rts
loc_00BE74:
		moveq.l #$00,d0
		move.b  $0058(a0),d0
		addq.b  #$01,$0058(a0)
		cmpi.b  #$04,$0058(a0)
		bls.s   loc_00BE8C
		move.b  #$00,$0058(a0)
loc_00BE8C:
		lsl.w   #$02,d0
		move.w  data_00BEA6(pc,d0.w),d1
		addi.w  #$4100,d1
		move.w  data_00BEA8(pc,d0.w),$0054(a0)
		move.l  #$0000E42A,d0
		jmp     sub_00BAFE(pc)

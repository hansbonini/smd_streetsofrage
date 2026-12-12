; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C28C: 00C28C-00C318 (traced: reached by the static sweep)

sub_00C28C:
		subq.w  #$0001,$0054(a0)
		bne.s   loc_00C2FC
		jsr     sub_00C318(pc)
		moveq.l #$04,d0
		jsr     sub_00B736(pc)
		move.l  a6,$005E(a1)
		move.b  #$01,$0058(a1)
		moveq.l #$00,d7
		jsr     sub_00C31E(pc)
		moveq.l #$05,d0
		jsr     sub_00B736(pc)
		move.l  a6,$005E(a1)
		move.b  #$02,$0058(a1)
		moveq.l #$00,d7
		jsr     sub_00C31E(pc)
		moveq.l #$06,d0
		jsr     sub_00B736(pc)
		move.l  a6,$005E(a1)
		move.b  #$03,$0058(a1)
		moveq.l #$00,d7
		jsr     sub_00C31E(pc)
		moveq.l #$16,d0
		jsr     sub_00B736(pc)
		move.l  a6,$005E(a1)
		move.b  #$00,$0058(a1)
		jsr     sub_00C336(pc)
		jsr     sub_00C336(pc)
		jsr     sub_00C336(pc)
		jsr     sub_00C336(pc)
		jmp     sub_012B02(pc)
loc_00C2FC:
		cmpi.w  #$0002,$0054(a0)
		bne.s   loc_00C316
		lea     ($F400).w,a1
		moveq.l #$00,d1
		jsr     (sub_010400).l
		move.b  #$01,($FA01).w
loc_00C316:
		rts

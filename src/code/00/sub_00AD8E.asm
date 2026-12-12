; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00AD8E: 00AD8E-00AE4C (confirmed: executed in the CDL runs)

sub_00AD8E:
		lea     ($B800).w,a0
		clr.b   ($FA75).w
		move.w  #$FB72,($FB56).w
		moveq.l #$01,d7
loc_00AD9E:
		moveq.l #$00,d0
		move.b  (a0),d0
		beq.s   loc_00ADBA
		move.w  d7,-(a7)
		add.w   d0,d0
		lea     loc_00B236(pc),a1
		move.w  $00(a1,d0.w),d0
		movea.l d0,a1
		jsr     (a1)
		jsr     sub_00B132(pc)
		move.w  (a7)+,d7
loc_00ADBA:
		lea     $0080(a0),a0
		dbf     d7,loc_00AD9E
		cmpi.w  #$0014,($FF00).w
		beq.s   loc_00ADD2
		cmpi.w  #$0016,($FF00).w
		bne.s   loc_00ADDC
loc_00ADD2:
		jsr     sub_004478(pc)
		jsr     (sub_018AF8).l
loc_00ADDC:
		jsr     sub_0051CC(pc)
		jsr     sub_0043AA(pc)
		jsr     sub_010514(pc)
		move.w  ($FC04).w,($B854).w
		move.w  ($FC08).w,($B8D4).w
		move.b  ($FC05).w,($FA47).w
		move.b  ($FC09).w,($FA48).w
		lea     ($B800).w,a0
		bsr.s   sub_00AE4C
		lea     ($B880).w,a0
		bsr.s   sub_00AE4C
		lea     ($B900).w,a0
loc_00AE10:
		moveq.l #$41,d7
loc_00AE12:
		moveq.l #$00,d0
		move.b  (a0),d0
		beq.s   loc_00AE3A
		move.w  d7,-(a7)
		add.w   d0,d0
		lea     loc_00B236(pc),a1
		cmpi.w  #$0120,d0
		bcs.s   loc_00AE2A
		bset.l  #$10,d0
loc_00AE2A:
		move.w  $00(a1,d0.w),d0
		movea.l d0,a1
		jsr     (a1)
		jsr     sub_00B132(pc)
		bsr.s   sub_00AE4C
		move.w  (a7)+,d7
loc_00AE3A:
		lea     $0080(a0),a0
		dbf     d7,loc_00AE12
		bclr.b  #$00,($FA1B).w
		jmp     loc_00AE96(pc)

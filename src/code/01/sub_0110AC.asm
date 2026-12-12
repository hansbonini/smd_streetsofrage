; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0110AC: 0110AC-01119E (confirmed: executed in the CDL runs)

sub_0110AC:
		move.w  ($FF02).w,d0
		addi.w  #$000C,d0
		jsr     sub_00A63A(pc)
		move.l  #$34210403,d0
		jsr     sub_00A63A(pc)
		move.l  #$00003836,d0
		jsr     sub_00A63A(pc)
		move.l  #$00000502,d0
		jsr     sub_00A82A(pc)
		moveq.l #$02,d0
		jsr     (sub_00A5F4).l
		tst.w   ($FF02).w
		beq.s   loc_0110EA
		moveq.l #$39,d0
		jsr     sub_00A63A(pc)
loc_0110EA:
		lea     ($00FF80F8).l,a1
		lea     ($00FF60A8).l,a2
		jsr     sub_01046C(pc)
		move.b  #$08,($FA21).w
		move.b  #$08,($FA23).w
		move.b  #$08,($FA25).w
		clr.b   ($FA22).w
		lea     ($00FF8058).l,a1
		lea     ($00FF6008).l,a2
		jsr     sub_010454(pc)
		jsr     sub_010484(pc)
		move.w  #$9204,($00C00004).l
		lea     (data_06F2F0).l,a6
		jsr     sub_010538(pc)
		move.l  #$50800003,($00FF6000).l
		move.w  #$0027,($00FF6004).l
		move.w  #$0002,($00FF6006).l
		moveq.l #$10,d7
		jsr     sub_010CA8(pc)
		lea     ($00C00000).l,a2
		move.l  #$5F400003,($00C00004).l
		move.l  #$33333333,d1
		jsr     sub_011090(pc)
		move.l  #$EEEEEEEE,d1
		jsr     sub_011090(pc)
		move.l  #$57C00003,($00C00004).l
		moveq.l #$FF,d1
		jsr     sub_011090(pc)
		move.l  #$7E400003,($00C00004).l
		move.l  #$11111111,d1
		jmp     sub_011090(pc)

; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0006A6: 0006A6-000734 (confirmed: executed in the CDL runs)

sub_0006A6:
		move.w  ($E01A).w,d0
		sub.w   ($E01E).w,d0
		cmpi.w  #$0004,d0
		bcs.s   loc_0006B6
		rts
loc_0006B6:
		bclr.b  #$01,($FA05).w
		move.w  #$0004,($FB14).w
		lea     ($B900).w,a1
		moveq.l #$1F,d7
		move.w  ($E002).w,d1
		subi.w  #$0020,d1
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_0006DC
		addi.w  #$0180,d1
loc_0006DC:
		moveq.l #$00,d0
		move.b  $0000(a1),d0
		beq.s   loc_00072A
		jsr     (sub_009350).l
		bne.s   loc_00072A
		cmpi.w  #$0007,($FF02).w
		bne.s   loc_0006FC
		cmp.w   $0010(a1),d1
		bgt.s   loc_00072A
		bra.s   loc_000702
loc_0006FC:
		cmp.w   $0010(a1),d1
		blt.s   loc_00072A
loc_000702:
		move.w  d1,$0010(a1)
		moveq.l #$60,d2
		cmpi.w  #$0003,($FF02).w
		bne.s   loc_000712
		moveq.l #$20,d2
loc_000712:
		move.w  d2,$0014(a1)
		move.w  $0008(a1),d0
		bclr.l  #$01,d0
		cmpi.w  #$0004,d0
		beq.s   loc_00072A
		move.w  #$0100,$0030(a1)
loc_00072A:
		lea     $0080(a1),a1
		dbf     d7,loc_0006DC
		rts

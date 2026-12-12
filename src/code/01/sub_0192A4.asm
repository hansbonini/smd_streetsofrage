; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0192A4: 0192A4-019332 (confirmed: executed in the CDL runs)

sub_0192A4:
		btst.b  #$00,($FA1B).w
		beq.s   loc_0192F2
		move.l  $001A(a1),$0096(a1)
		move.l  $001E(a1),$009A(a1)
		move.l  $0022(a1),$009E(a1)
		move.l  $0026(a1),$00A2(a1)
		move.l  $0002(a1),d0
		move.l  d0,$008C(a1)
		move.l  $000E(a1),$0090(a1)
		move.w  $0000(a1),$0094(a1)
		cmpi.w  #$0006,($FF02).w
		beq.s   loc_0192F4
		addq.w  #$0004,$0000(a1)
		addi.l  #$FD000000,d0
		bpl.s   loc_0192EE
		moveq.l #$00,d0
loc_0192EE:
		move.l  d0,$001E(a1)
loc_0192F2:
		rts
loc_0192F4:
		addq.w  #$0001,$0000(a1)
		move.l  #$05000000,$0022(a1)
		clr.l   $001E(a1)
		move.w  #$0500,d0
		sub.w   $0090(a1),d0
		move.w  d0,($E022).w
		clr.l   ($E01E).w
		addq.w  #$0004,($E000).w
		move.l  ($E022).w,($E09E).w
		move.l  ($E026).w,($E0A2).w
		move.l  ($E002).w,($E08C).w
		move.l  ($E00E).w,($E090).w
		rts

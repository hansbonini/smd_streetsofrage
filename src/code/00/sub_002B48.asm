; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002B48: 002B48-002BA8 (confirmed: executed in the CDL runs)

sub_002B48:
		lea     ($FF20).w,a4
		cmpa.w  #$B800,a0
		beq.s   loc_002B56
		lea     ($FF23).w,a4
loc_002B56:
		move.b  $0050(a0),d0
		jsr     (sub_00B17E).l
		move.b  d0,$0050(a0)
		tst.b   (a4)
		beq.s   loc_002B7E
		move.b  #$01,$0000(a0)
		bset.b  #$02,$0059(a0)
		bset.b  #$00,$0001(a0)
		jmp     sub_001E0E(pc)
loc_002B7E:
		lea     ($FF08).w,a1
		cmpa.w  #$B800,a0
		beq.s   loc_002B8C
		lea     ($FF10).w,a1
loc_002B8C:
		move.b  #$0F,$0000(a0)
		bset.b  #$00,$0001(a0)
		jsr     (sub_012730).l
		beq.s   loc_002BA6
		bset.b  #$07,$004B(a0)
loc_002BA6:
		rts

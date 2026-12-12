; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00E6F2: 00E6F2-00E7B0 (confirmed: executed in the CDL runs)

sub_00E6F2:
		bset.b  #$00,$0031(a0)
		bne.s   loc_00E76E
		bclr.b  #$02,$0037(a0)
		bset.b  #$02,$0001(a0)
		moveq.l #$14,d0
		jsr     sub_0096C0(pc)
		bclr.b  #$01,$0009(a0)
		cmpi.w  #$0006,($FF02).w
		beq.s   loc_00E72E
		move.w  ($E002).w,d0
		addi.w  #$00A0,d0
		cmp.w   $0010(a0),d0
		bgt.s   loc_00E72E
		bset.b  #$01,$0009(a0)
loc_00E72E:
		movea.w $003E(a0),a1
		move.b  #$02,$007D(a1)
		bclr.b  #$01,$0009(a1)
		andi.b  #$FE,$0030(a1)
		moveq.l #$d0,d0
		btst.b  #$01,$0009(a0)
		beq.s   loc_00E75C
		bset.b  #$01,$0009(a1)
		ori.b   #$01,$0030(a1)
		moveq.l #$30,d0
loc_00E75C:
		add.w   $0010(a0),d0
		move.w  d0,$0010(a1)
		move.w  $0014(a0),$0014(a1)
		subq.w  #$0001,$0014(a1)
loc_00E76E:
		bclr.b  #$02,$0037(a0)
		bne.s   loc_00E7A8
		move.b  #$01,$0044(a0)
		cmpi.b  #$01,$000D(a0)
		bne.s   loc_00E7A0
		bset.b  #$02,$0031(a0)
		bne.s   loc_00E796
		movea.w $003E(a0),a1
		move.b  #$06,$007D(a1)
loc_00E796:
		movea.w $003E(a0),a1
		move.b  #$01,$0044(a1)
loc_00E7A0:
		cmpi.b  #$03,$000A(a0)
		bne.s   loc_00E7AE
loc_00E7A8:
		move.w  #$0100,$0030(a0)
loc_00E7AE:
		rts

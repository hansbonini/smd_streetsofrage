; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0172B2: 0172B2-017320 (traced: reached by the static sweep)

sub_0172B2:
		jsr     (sub_00AA22).l
		cmpi.b  #$03,d7
		bne.s   loc_0172C2
		clr.b   $007C(a1)
loc_0172C2:
		cmpi.w  #$0001,d7
		bne.s   loc_0172CE
		move.b  #$01,$007D(a1)
loc_0172CE:
		cmpi.b  #$02,d7
		beq.s   loc_017286
		move.l  #$00007000,d1
		cmpi.w  #$0040,$0008(a0)
		bne.s   loc_0172E4
		neg.l   d1
loc_0172E4:
		add.l   d1,$001C(a0)
		addi.l  #$FFFFD000,$0020(a0)
		subq.b  #$01,$006B(a0)
		bne.s   loc_01731C
		lea     $0064(a0),a1
		jsr     sub_017A94(pc)
		jsr     sub_017B2C(pc)
		move.w  $0014(a1),$0052(a0)
		clr.l   $001C(a0)
		clr.l   $0020(a0)
		addq.b  #$01,$0030(a0)
		moveq.l #$B5,d7
		jsr     (sub_01069E).l
loc_01731C:
		jmp     sub_017AB8(pc)

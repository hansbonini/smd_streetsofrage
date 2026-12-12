; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006F94: 006F94-006FEE (confirmed: executed in the CDL runs)

sub_006F94:
		ori.b   #$01,$0001(a0)
		tst.b   $000B(a0)
		bne.s   loc_006FB0
		move.w  ($E01E).w,d0
		addi.w  #$0140,d0
		cmp.w   $0010(a0),d0
		bcc.s   loc_006FB0
		rts
loc_006FB0:
		andi.b  #$FE,$0001(a0)
		ori.b   #$4E,$0001(a0)
		moveq.l #$00,d1
		lea     (SpriteMap_06D5EE).l,a1
		tst.b   $000B(a0)
		beq.s   loc_006FE0
		move.w  #$FFFC,$001C(a0)
		move.w  #$0008,$0024(a0)
		move.b  #$03,$0030(a0)
		jmp     sub_00B1F2(pc)
loc_006FE0:
		clr.w   ($FA5E).w
		move.b  #$05,$0052(a0)
		jmp     loc_006AC4(pc)

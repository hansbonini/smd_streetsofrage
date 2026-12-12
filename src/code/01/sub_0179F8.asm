; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0179F8: 0179F8-017A6E (traced: reached by the static sweep)

sub_0179F8:
		clr.b   $0077(a0)
		btst.b  #$01,$0059(a1)
		bne.s   loc_017A1C
		btst.b  #$01,$004B(a1)
		bne.s   loc_017A1C
		cmpi.b  #$5A,$0030(a1)
		bcs.s   loc_017A22
		cmpi.b  #$5F,$0030(a1)
		bhi.s   loc_017A22
loc_017A1C:
		move.b  #$01,$0077(a0)
loc_017A22:
		rts
loc_017A24:
		tst.b   $0060(a0)
		beq.s   loc_017A2E
		bset.l  #$01,d0
loc_017A2E:
		lea     (SpriteMap_02EF62).l,a1
loc_017A34:
		move.w  d0,$0008(a0)
		adda.w  $00(a1,d0.w),a1
		move.b  $0001(a1),$000C(a0)
		move.w  $0002(a1),d0
		bclr.l  #$0F,d0
		lea     $01(a1,d0.w),a1
		beq.s   loc_017A52
		addq.w  #$0002,a1
loc_017A52:
		move.b  (a1)+,$0002(a0)
		move.b  (a1)+,$0003(a0)
		rts
loc_017A5C:
		move.b  $0067(a0),d0
		andi.w  #$007F,d0
		add.w   d0,d0
		move.w  $00(a5,d0.w),d0
		jmp     $00(a5,d0.w)

; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017FC2: 017FC2-018018 (confirmed: executed in the CDL runs)

sub_017FC2:
		tst.b   ($FA5A).w
		bne.s   loc_017FCA
		rts
loc_017FCA:
		move.w  ($FB54).w,d0
		cmpi.w  #$01A4,d0
		bcc.s   loc_01800E
		lea     (loc_01A124+$3C).l,a1
		cmpi.w  #$0168,d0
		bcs.s   loc_017FE6
		lea     (SpriteDmaTable2).l,a1
loc_017FE6:
		addi.w  #$000A,($FB54).w
		move.w  DmaScript(pc,d0.w),d1
		muls.w  #$0006,d1
		move.l  $00(a1,d1.w),($FB64).w
		move.w  $04(a1,d1.w),($FB68).w
		move.l  DmaScript+$2(pc,d0.w),($FB6A).w
		move.l  DmaScript+$6(pc,d0.w),($FB6E).w
		rts
loc_01800E:
		clr.b   ($FA5A).w
		clr.w   ($FB54).w
		rts

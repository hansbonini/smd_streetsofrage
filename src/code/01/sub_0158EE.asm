; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0158EE: 0158EE-015946 (traced: reached by the static sweep)

sub_0158EE:
		move.b  #$01,$0001(a0)
		tst.b   ($FA5A).w
		bne.s   loc_015914
		bclr.b  #$07,$0040(a0)
		tst.b   $0040(a0)
		bne.s   loc_015916
		bset.b  #$00,$0078(a0)
		bne.s   loc_015916
		move.b  #$01,($FA5A).w
loc_015914:
		rts
loc_015916:
		move.l  $0018(a0),$004C(a0)
		jsr     sub_017F2E(pc)
		bsr.s   sub_015946
		move.w  a1,$0064(a0)
		move.b  $005D(a0),$007B(a0)
		move.b  #$1C,$0001(a0)
		jsr     sub_017EDC(pc)
		lea     (SpriteMap_02DD70).l,a1
		move.w  #$2000,d1
		jmp     (sub_00B1D6).l

; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_017858: 017858-0178D0 (traced: reached by the static sweep)

sub_017858:
		tst.b   $0030(a0)
		bne.s   loc_0178A6
		jsr     (sub_00AA22).l
		cmpi.b  #$03,d7
		bne.s   loc_01786E
		clr.b   $007C(a1)
loc_01786E:
		cmpi.w  #$0001,d7
		bne.s   loc_01787A
		move.b  #$01,$007D(a1)
loc_01787A:
		movea.w $006E(a0),a1
		cmpi.b  #$01,$000D(a0)
		bne.s   loc_0178A4
		cmpi.b  #$02,$000A(a0)
		bne.s   loc_0178A4
		moveq.l #$3C,d0
		lea     (SpriteMap_02EF62).l,a1
		jsr     (sub_00B1A2).l
		addq.b  #$01,$0030(a0)
		movea.w $006E(a0),a1
loc_0178A4:
		bra.s   sub_0178D0
loc_0178A6:
		jsr     (sub_00AA22).l
		cmpi.b  #$03,d7
		bne.s   loc_0178B6
		clr.b   $007C(a1)
loc_0178B6:
		cmpi.w  #$0001,d7
		bne.s   loc_0178C2
		move.b  #$01,$007D(a1)
loc_0178C2:
		movea.w $006E(a0),a1
		cmpi.b  #$02,$0030(a1)
		bne.w   loc_0171F6

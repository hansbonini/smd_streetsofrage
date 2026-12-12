; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001C44: 001C44-001CE2 (confirmed: executed in the CDL runs)

sub_001C44:
		movea.w ($FB56).w,a1
		move.l  $0010(a0),(a1)+
		move.l  $0014(a0),(a1)+
		move.l  $0018(a0),(a1)+
		jsr     sub_00502C(pc)
		jsr     sub_0050A6(pc)
		jsr     sub_00568A(pc)
		move.b  $0009(a0),$0048(a0)
		move.b  $000A(a0),$0047(a0)
		jsr     sub_0039C6(pc)
		jsr     (sub_0120EC).l
		jsr     sub_0040A6(pc)
		bne.w   loc_001CCA
		jsr     sub_003FCC(pc)
		jsr     sub_00333E(pc)
		jsr     sub_004650(pc)
		jsr     sub_004F4C(pc)
		jsr     sub_00358C(pc)
		bne.s   loc_001CD6
		lea     jtbl_001CE2(pc),a1
		jsr     (sub_00B186).l
		jsr     sub_003FA2(pc)
		jsr     sub_003886(pc)
		jsr     sub_00442C(pc)
		cmpi.b  #$01,$0000(a0)
		bne.s   loc_001CD6
		jsr     sub_00479C(pc)
		jsr     sub_003B00(pc)
		jsr     sub_0041EA(pc)
		jsr     sub_0032D8(pc)
		jsr     sub_004F72(pc)
		jsr     sub_004140(pc)
loc_001CCA:
		jsr     sub_004D60(pc)
		jsr     sub_004620(pc)
		clr.b   $007C(a0)
loc_001CD6:
		movea.w ($FB56).w,a1
		addq.w  #$0004,a1
		move.w  a1,($FB56).w
		rts

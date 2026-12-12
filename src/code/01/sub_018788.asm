; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018788: 018788-0187CA (traced: reached by the static sweep)

sub_018788:
		lea     ($FC50).w,a6
		moveq.l #$05,d0
loc_01878E:
		tst.l   -$0004(a6)
		beq.s   loc_0187AC
		move.b  d0,($FA50).w
		moveq.l #$0D,d7
		jsr     sub_010DA6(pc)
		jsr     sub_01881C(pc)
		cmpi.w  #$0046,($FB4C).w
		bcs.s   loc_0187B2
		bra.s   loc_0187BE
loc_0187AC:
		addq.w  #$0002,($FB4C).w
		rts
loc_0187B2:
		lea     ($FF0C).w,a6
		moveq.l #$01,d7
		jsr     sub_010DA6(pc)
		bra.s   sub_01881C
loc_0187BE:
		lea     ($FF14).w,a6
		moveq.l #$01,d7
		jsr     sub_010DA6(pc)
		bra.s   sub_01881C

; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0117FC: 0117FC-011876 (confirmed: executed in the CDL runs)

sub_0117FC:
		tst.b   ($FA77).w
		bne.s   loc_011830
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_011812
		btst.b  #$06,($FA05).w
		bne.s   loc_011814
loc_011812:
		rts
loc_011814:
		cmpi.w  #$0006,($FF02).w
		bne.s   loc_011830
		tst.b   ($FA73).w
		bne.s   loc_01182E
		move.b  #$01,($FA73).w
		move.b  #$50,($FA74).w
loc_01182E:
		rts
loc_011830:
		move.w  ($F50E).w,d0
		beq.s   loc_01182E
		add.w   d0,d0
		move.b  #$01,($F500).w
		lea     data_011950(pc),a6
		lea     $00(a6,d0.w),a6
		tst.b   (a6)
		beq.s   loc_01185E
		lea     ($F54E).w,a1
		lea     data_011906(pc),a2
		lea     ($F508).w,a4
		lea     (data_011988).l,a5
		bsr.s   sub_011876
loc_01185E:
		lea     ($F51A).w,a1
		lea     data_0118DC(pc),a2
		lea     ($F502).w,a4
		lea     (data_01197E).l,a5
		bsr.s   sub_011876
		jmp     sub_01196A(pc)

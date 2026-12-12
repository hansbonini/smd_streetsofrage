; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_010CA8: 010CA8-010CCC (confirmed: executed in the CDL runs)

sub_010CA8:
		lea     ($FB02).w,a6
		jsr     sub_010DCA(pc)
		tst.b   (a6)
		bne.s   sub_010CCC
		move.b  #$01,($FA52).w
		move.b  #$03,($FA49).w
		move.b  #$FF,($FA4A).w
		moveq.l #$E1,d7
		jsr     sub_01069E(pc)

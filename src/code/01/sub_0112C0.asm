; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0112C0: 0112C0-0112F2 (confirmed: executed in the CDL runs)

sub_0112C0:
		cmpi.w  #$0002,($FF02).w
		beq.s   loc_0112CE
		clr.b   ($FA0C).w
		rts
loc_0112CE:
		move.b  #$01,($FA0C).w
		move.w  #$0505,($FA0A).w
		clr.w   ($FB1A).w
		moveq.l #$00,d0
		lea     (Eni_065976).l,a0
		lea     ($00FF8000).l,a1
		jmp     (sub_0082D6).l

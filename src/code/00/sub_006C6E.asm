; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006C6E: 006C6E-006C84 (confirmed: executed in the CDL runs)

sub_006C6E:
		cmpi.b  #$45,$0000(a0)
		bne.s   loc_006C7A
		jsr     sub_0095E8(pc)
loc_006C7A:
		moveq.l #$00,d1
		movea.l a0,a1
		jmp     (sub_0103D0).l

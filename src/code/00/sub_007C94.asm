; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007C94: 007C94-007CBC (confirmed: executed in the CDL runs)

sub_007C94:
		movea.w $0050(a0),a1
		cmpi.b  #$07,$0030(a1)
		bcc.w   sub_006C6E
		cmpi.b  #$06,$0030(a1)
		bne.s   loc_007CBA
		move.w  $0018(a0),d0
		addi.w  #$0018,d0
		cmp.w   $0018(a1),d0
		bcc.w   sub_006C6E
loc_007CBA:
		rts

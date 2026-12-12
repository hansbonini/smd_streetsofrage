; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_003FA2: 003FA2-003FCC (confirmed: executed in the CDL runs)

sub_003FA2:
		cmpi.w  #$0006,($FF02).w
		bne.s   loc_003FCA
		andi.b  #$EF,$0001(a0)
		btst.b  #$00,$004B(a0)
		bne.s   loc_003FCA
		jsr     (sub_00AD2A).l
		cmpi.w  #$1000,d6
		bne.s   loc_003FCA
		ori.b   #$10,$0001(a0)
loc_003FCA:
		rts

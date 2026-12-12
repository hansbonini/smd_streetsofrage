; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_018680: 018680-0186B0 (traced: reached by the static sweep)

sub_018680:
		lea     data_01859C(pc),a1
		jsr     sub_018532(pc)
		cmpi.w  #$003E,($FB4C).w
		bne.s   loc_01869E
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_0186A0
		move.w  #$0052,($FB4C).w
loc_01869E:
		rts
loc_0186A0:
		btst.b  #$00,($FF18).w
		bne.s   loc_01869E
		addi.w  #$000A,($FB4C).w
		rts

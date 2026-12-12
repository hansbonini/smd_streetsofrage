; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002426: 002426-002444 (confirmed: executed in the CDL runs)

sub_002426:
		move.b  $000A(a0),d1
		jsr     sub_0039E8(pc)
		cmpi.b  #$02,$000A(a0)
		bne.s   loc_002442
		move.b  $0060(a0),d0
		bne.w   sub_002D20
		jmp     loc_002CD2(pc)
loc_002442:
		rts

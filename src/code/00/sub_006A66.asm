; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006A66: 006A66-006A98 (confirmed: executed in the CDL runs)

sub_006A66:
		cmpi.b  #$01,$0051(a0)
		bne.s   loc_006A70
		rts
loc_006A70:
		move.w  ($E002).w,d0
		cmpi.w  #$0007,($FF02).w
		beq.s   loc_006A88
		subi.w  #$0060,d0
		cmp.w   $0010(a0),d0
		bcs.s   loc_006A96
		bra.s   loc_006A92
loc_006A88:
		addi.w  #$0168,d0
		cmp.w   $0010(a0),d0
		bcc.s   loc_006A96
loc_006A92:
		jmp     sub_006C6E(pc)
loc_006A96:
		rts

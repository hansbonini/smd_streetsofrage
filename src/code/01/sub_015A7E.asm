; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015A7E: 015A7E-015AAC (traced: reached by the static sweep)

sub_015A7E:
		clr.b   $0074(a0)
		bsr.s   sub_015A64
		addq.b  #$01,$0078(a0)
		cmpi.b  #$0A,$0078(a0)
		bcc.s   loc_015A9C
		cmpi.w  #$0004,$0008(a0)
		bcc.w   sub_015888
		rts
loc_015A9C:
		clr.b   $0078(a0)
		move.b  #$01,$0067(a0)
		moveq.l #$04,d0
		jmp     sub_01588A(pc)

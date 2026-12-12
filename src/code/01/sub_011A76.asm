; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011A76: 011A76-011AB8 (confirmed: executed in the CDL runs)

sub_011A76:
		lea     ($DA10).w,a1
		moveq.l #$04,d7
loc_011A7C:
		addq.w  #$0004,$0006(a1)
		lea     $0008(a1),a1
		dbf     d7,loc_011A7C
		addq.w  #$0004,$0000(a1)
		lea     $0008(a1),a1
		moveq.l #$04,d7
loc_011A92:
		addi.w  #$FFFC,$0006(a1)
		lea     $0008(a1),a1
		dbf     d7,loc_011A92
		cmpi.w  #$0178,-$0002(a1)
		bcc.s   loc_011AB6
		addq.w  #$0002,($FB48).w
		move.w  #$0060,($FB4A).w
		jmp     sub_011B12(pc)
loc_011AB6:
		rts

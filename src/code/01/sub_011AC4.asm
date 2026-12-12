; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011AC4: 011AC4-011B04 (confirmed: executed in the CDL runs)

sub_011AC4:
		lea     ($DA10).w,a1
		moveq.l #$04,d7
loc_011ACA:
		addi.w  #$FFFA,$0006(a1)
		lea     $0008(a1),a1
		dbf     d7,loc_011ACA
		addi.w  #$FFFA,$0000(a1)
		lea     $0008(a1),a1
		moveq.l #$04,d7
loc_011AE4:
		addq.w  #$0006,$0006(a1)
		lea     $0008(a1),a1
		dbf     d7,loc_011AE4
		cmpi.w  #$0200,-$0002(a1)
		bcs.s   loc_011B02
		addq.w  #$0002,($FB48).w
		move.w  #$0030,($FB4A).w
loc_011B02:
		rts

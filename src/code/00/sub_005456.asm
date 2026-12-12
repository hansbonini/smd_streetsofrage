; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005456: 005456-0054E8 (confirmed: executed in the CDL runs)

sub_005456:
		bclr.b  #$00,($FF18).w
		lea     ($B880).w,a1
		cmpa.w  #$B800,a0
		beq.s   loc_00546A
		lea     ($B800).w,a1
loc_00546A:
		tst.b   $0000(a1)
		bne.w   sub_0055C6
		move.w  ($FF1A).w,d0
		beq.s   loc_005482
		tst.b   ($FF25).w
		beq.s   loc_0054AC
		jmp     sub_005504(pc)
loc_005482:
		lea     (data_011754).l,a3
		move.b  #$FA,$0060(a0)
		move.b  #$01,($FF22).w
		jsr     sub_005620(pc)
		lea     ($00FF605A).l,a2
		jsr     (sub_011708).l
		addq.w  #$0002,a2
		jmp     (sub_011708).l
loc_0054AC:
		lea     data_0054E8(pc),a3
loc_0054B0:
		move.b  #$04,$0030(a0)
loc_0054B6:
		move.w  #$0808,$0060(a0)
		jsr     sub_005620(pc)
		lea     ($00FF600E).l,a2
		addi.w  #$07DB,d0
		move.w  d0,$0012(a2)
		jsr     (sub_011708).l
		lea     ($00FF605E).l,a2
		jsr     (sub_011708).l
		addq.w  #$0002,a2
		jmp     (sub_011708).l

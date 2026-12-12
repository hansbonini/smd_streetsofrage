; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005526: 005526-0055C6 (confirmed: executed in the CDL runs)

sub_005526:
		bclr.b  #$01,($FF18).w
		lea     ($B880).w,a1
		cmpa.w  #$B800,a0
		beq.s   loc_00553A
		lea     ($B800).w,a1
loc_00553A:
		tst.b   $0000(a1)
		bne.w   sub_0055C6
		move.w  ($FF1C).w,d0
		bne.s   loc_00558A
		jsr     (sub_00B17E).l
		ori.b   #$41,$0001(a0)
		move.b  #$0F,$0000(a0)
		move.b  #$01,$0030(a0)
		move.b  #$FA,$0060(a0)
		move.b  #$02,($FF25).w
		jsr     sub_00563E(pc)
		lea     ($00FF608E).l,a2
		lea     (data_011754).l,a3
		jsr     (sub_011708).l
		addq.w  #$0002,a2
		jmp     (sub_011708).l
loc_00558A:
		move.b  #$04,$0030(a0)
loc_005590:
		move.w  #$0808,$0060(a0)
		jsr     sub_00563E(pc)
		lea     data_00550A(pc),a3
		lea     ($00FF6042).l,a2
		addi.w  #$07DB,d0
		move.w  d0,$0012(a2)
		jsr     (sub_011708).l
		lea     ($00FF6092).l,a2
		jsr     (sub_011708).l
		addq.w  #$0002,a2
		jmp     (sub_011708).l

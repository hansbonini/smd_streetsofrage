; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011CFE: 011CFE-011DEC (traced: reached by the static sweep)

sub_011CFE:
		btst.b  #$07,($FF44).w
		beq.w   loc_011D86
		subq.b  #$01,($DE0A).w
		bne.s   loc_011D84
		move.b  ($DE0B).w,($DE0A).w
		moveq.l #$00,d0
		move.w  ($DE08).w,d0
		moveq.l #$19,d1
		moveq.l #$00,d2
		cmpi.w  #$0064,d0
		bcc.w   loc_011DE6
		lea     ($00FF9000).l,a1
loc_011D2C:
		cmp.w   d1,d0
		bcs.s   loc_011D4C
		beq.s   loc_011D3A
		addi.w  #$0019,d1
		addq.w  #$0001,d2
		bra.s   loc_011D2C
loc_011D3A:
		addi.w  #$0100,($DE20).w
		subi.w  #$0032,($DE20).w
		addi.w  #$0019,d1
		addq.w  #$0001,d2
loc_011D4C:
		muls.w  #$0064,d2
		lea     $00(a1,d2.w),a1
		addi.w  #$0019,d0
		sub.w   d1,d0
		addq.w  #$0002,($DE20).w
		add.w   d0,d0
		move.w  $00(a1,d0.w),($DE28).w
		move.w  $32(a1,d0.w),($DE2A).w
		addq.w  #$0001,($DE08).w
		move.w  #$0002,($DE02).w
		cmpi.w  #$86D7,($DE2A).w
		beq.s   loc_011D84
		moveq.l #$a1,d7
		jmp     sub_01069E(pc)
loc_011D84:
		rts
loc_011D86:
		subq.b  #$01,($DE0A).w
		bne.s   loc_011DE4
		move.b  ($DE0B).w,($DE0A).w
		moveq.l #$00,d0
		move.w  ($DE08).w,d0
		cmpi.w  #$0032,d0
		bcc.s   loc_011DE6
		lea     ($00FF9000).l,a1
		cmpi.w  #$0019,d0
		bcs.s   loc_011DBA
		bne.s   loc_011DB2
		addi.w  #$00CE,($DE20).w
loc_011DB2:
		lea     $0064(a1),a1
		subi.w  #$0019,d0
loc_011DBA:
		addq.w  #$0002,($DE20).w
		add.w   d0,d0
		move.w  $00(a1,d0.w),($DE28).w
		move.w  $32(a1,d0.w),($DE2A).w
		addq.w  #$0001,($DE08).w
		move.w  #$0002,($DE02).w
		cmpi.w  #$86D7,($DE2A).w
		beq.s   loc_011DE4
		moveq.l #$a1,d7
		jmp     sub_01069E(pc)
loc_011DE4:
		rts
loc_011DE6:
		addq.w  #$0001,($DE04).w
		rts

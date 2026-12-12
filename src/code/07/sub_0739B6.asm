; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0739B6: 0739B6-073A42 (confirmed: executed in the CDL runs)

sub_0739B6:
		moveq.l #$00,d0
		move.b  $0009(a3),d1
		move.b  $000B(a3),d0
		beq.w   loc_073A0E
		subq.b  #$01,d0
		lea     (SoundEnvelopeTable).l,a0
		jsr     sub_072F82(pc)
		moveq.l #$00,d0
		move.b  $0012(a3),d0
loc_0739D6:
		move.b  $00(a0,d0.w),d1
		addq.w  #$0001,d0
		move.b  d0,$0012(a3)
		btst.l  #$07,d1
		beq.w   loc_073A00
		cmpi.b  #$83,d1
		beq.w   sub_073A42
		cmpi.b  #$81,d1
		beq.w   loc_073A36
		cmpi.b  #$80,d1
		beq.w   loc_073A3C
loc_073A00:
		add.b   $0009(a3),d1
		cmpi.b  #$0F,d1
		bmi.s   loc_073A0E
		move.w  #$000F,d1
loc_073A0E:
		btst.b  #$04,(a3)
		bne.s   loc_073A28
		btst.b  #$02,(a3)
		bne.s   loc_073A2A
		or.b    $0001(a3),d1
		addi.b  #$10,d1
		move.b  d1,($00C00011).l
loc_073A28:
		rts
loc_073A2A:
		ori.b   #$F0,d1
		move.b  d1,($00C00011).l
		rts
loc_073A36:
		bset.b  #$04,(a3)
		rts
loc_073A3C:
		move.b  #$00,d0
		bra.s   loc_0739D6

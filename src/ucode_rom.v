// Op Code Schema
/*
*         -----|-----|-----|-----   -----|-----|-----|-----   -----|-----|-----|-----     -----|-----|-----|-----   -----|-----|-----|-----
*        |  x  |  x  |  x  |  x  | |  x  |  x  |  x  |  x  | |  x  |  x  |  x  |  x  |   |  x  |  x  |  x  |  x  | |  x  |  x  |  x  |  x  |
*         -----|-----|-----|-----   -----|-----|-----|-----   -----|-----|-----|-----     -----|-----|-----|-----   -----|-----|-----|-----
*
*        <--op type-->                                       <-- ucode index val -->
*
*        00: alu op   <--subop-->  <-- alu 4-bit opcode -->
*                     00: reg-reg                                                        <--  dest reg index  -->  <--   aux reg index   -->
*                     01: acc-imd                                                        <--              immediate  value               -->
*                     10: eax-imd                                                        <--              immediate  value               -->
*                     11: ebx-imd                                                        <--              immediate  value               -->
*
*        01: mem op   <- ld addr -> <--     op type     -->
*                                   0000: load reg-reg                                   <--  dest reg index  -->  <--   src reg index   -->
*                                   xxxx: load reg-imm                                   <--              immediate  value               -->
*
*        02: control
*                     <-- ctl op ->
*                     00: jump      <--   subop type    -->
*                                   0000: unconditional
*                                   0001: equal
*                                   0010: not equal
*                                   0011: less than
*                                   0100: less or eq
*                                   0101: greater than
*                                   0110: greater or eq
*                                   0111: zero
*                                   1000: overflow
*                                   1001: no overflow
*                                   1010: carry
*                                   1011: no carry
*                                   1100: sign
*                                   1101: no sign
*
*        03: int
*
*
*
*
*
* */

module ucode_rom (
    output [15:0] control_signal,
    input  [ 3:0] uic,
    input  [ 7:0] op_code
);
  always
    forever begin
      case ({
        op_code, uic
      })
        // fetch cycle
        12'h??0: ;  // PC out, MR in
        12'h??1: ;  // RAM out, IR in, PC ena

        // HLT: halt
        12'h002: ;  // HLT, FIN

        // MOV dest, src: copy value from src to dest register
        12'h012: ;  // IR_out, REG_SEL_in, FIN

        // INC: increment A register
        12'h022: ;  // AX_out, P_in, ALU_INC
        12'h023: ;  // AX_in, ALU_out, FIN

        // ADD value: add value to A register
        12'h032: ;  // IR_out, Q_in, ALU_ADD
        12'h033: ;  // AX_out, P_in
        12'h034: ;  // AX_in, ALU_out, FIN

        // DEC: decrement A register
        12'h042: ;  // AX_out, P_in, ALU_DEC
        12'h043: ;  // AX_in, ALU_out, FIN

        // SUB value: subtract value from A register
        12'h052: ;  // IR_out, Q_in, ALU_SUB
        12'h053: ;  // AX_out, P_in
        12'h054: ;  // AX_in, ALU_out, FIN

        // JMP value: jump to address value
        12'h062: ;  // IR_out, PC_in, FIN

        default: ;
      endcase
    end
endmodule

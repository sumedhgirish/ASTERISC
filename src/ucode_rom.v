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

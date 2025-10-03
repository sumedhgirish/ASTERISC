module alu (
    input reg [15:0] P,
    input reg [15:0] Q,
    input [3:0] op_code,
    input output_enable,
    output tri [15:0] result
);
  reg [15:0] S;
  bufif1 (result, S, output_enable);
  always
    forever begin
      case (op_code)
        4'b0001: S = P + Q;
        4'b0010: S = P - Q;
        4'b0011: S = P * Q;
        4'b0100: S = P / Q;
        4'b0101: S = P & Q;
        4'b0110: S = P | Q;
        4'b0111: S = P ^ Q;
        4'b1000: S = ~P;
        4'b1001: S = P + 1;
        4'b1010: S = P - Q;
        4'b1011: S = P << Q;
        4'b1100: S = P >> Q;
        4'b1101: S = P <<< Q;
        4'b1110: S = P >>> Q;
        4'b1111: S = -P;
        default: ;
      endcase
    end
endmodule

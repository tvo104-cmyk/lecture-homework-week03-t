module shift_register
#(
    parameter DIRECTION = 1
) // parameters (if doesn't work in auto grader do paremeter DIRECTION = 1)
(
 input wire clk,
 input wire rst,
 input wire data,
 input wire wr_en, 
 output reg [31:0] out  
);



always @(posedge clk) begin
    if (rst) begin 
     out <= 32'b0;
    end
    else if (wr_en) begin
        if (DIRECTION) begin 
            out <= {data, out[31:1]};
        end
        else begin
            out <= {out[30:0], data};
        end
    end 
end

endmodule 
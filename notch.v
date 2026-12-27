module notch #(
    parameter signed [17:0] B0 =  63314,
    parameter signed [17:0] B1 = -117051,
    parameter signed [17:0] B2 =  63314,
    parameter signed [17:0] A1 = -109042,
    parameter signed [17:0] A2 =  53084
)(
    input  wire               clk,
    input  wire               rst,
    input  wire               in_valid,
    input  wire signed [23:0] x,
    output reg  signed [23:0] y
);

    reg signed [23:0] x1=0;
    reg signed [23:0] x2=0;
    reg signed [23:0] y2=0;
    wire signed [44:0] acc;

    assign acc = B0*x + B1*x1 + B2*x2 - A1*y - A2*y2;

    always @(posedge clk) begin
     if(rst) begin
       x1<=0;
       x2<=0;
       y2<=0;
       y<=0;
     end else if(in_valid) begin
       y<=acc>>>16;
       x1<=x;
       x2<=x1;
       y2<=y;
     end
    end

endmodule
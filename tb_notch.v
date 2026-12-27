`timescale 1ns/1ps

module tb_notch;
    reg               clk=0;
    reg               rst;
    reg               in_valid;
    reg signed [23:0] x;
    wire signed [23:0] mid;
    reg mid_valid;
    wire  signed [23:0] y;
    integer input_file;
    integer read_count;
    integer output_file;

    notch dut1 (.clk(clk), .rst(rst), .in_valid(in_valid),.x(x), .y(mid));
    notch #(
    .B0( 63258),
    .B1(-116822),
    .B2( 63258),
    .A1(-108925),
    .A2( 53084)
) dut2(.clk(clk), .rst(rst), .in_valid(mid_valid),.x(mid), .y(y));

    always #5 clk = ~clk;

    initial begin
       $dumpfile("notch.vcd");
       $dumpvars(0, tb_notch);
       rst=1;
       in_valid=0;
       mid_valid=0;
       x=0;
        @(negedge clk);
        rst = 0;
        in_valid=1;

        input_file = $fopen("input_samples.txt", "r");
        if (input_file == 0)
        $fatal(1, "Cannot open input_samples.txt");

        output_file = $fopen("output_samples.txt", "w");
        if (output_file == 0)
        $fatal(1, "Cannot open output_samples.txt");

        read_count = $fscanf(input_file, "%d", x);
        @(posedge clk);
        @(negedge clk);
        mid_valid=1;

        read_count = $fscanf(input_file, "%d", x);

        while(read_count==1) begin
          



          @(posedge clk);
            #1 $fdisplay(output_file, "%0d", y);

         read_count = $fscanf(input_file, "%d", x);
        end
        in_valid=0;
        @(posedge clk);
          #1 $fdisplay(output_file, "%0d", y);

    $fclose(input_file);
    $fclose(output_file);
    $finish;

    end
endmodule
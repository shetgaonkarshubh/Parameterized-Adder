module tb_param_adder();
    localparam W = 4; 

    reg  [W-1:0] a, b;
    reg          cin;
    wire [W-1:0] sum;
    wire         cout;

    param_adder #(.WIDTH(W)) dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        $dumpfile("param_test.vcd");
        $dumpvars(0, tb_param_adder);
        $monitor("Time=%0t | A=%d B=%d Cin=%b | Sum=%d Cout=%b", $time, a, b, cin, sum, cout);

        a = 4'd5; b = 4'd2; cin = 0; #10;
        
        a = 4'd15; b = 4'd1; cin = 0; #10;

        a = 4'd3; b = 4'd3; cin = 1; #10;

        $finish;
    end
endmodule
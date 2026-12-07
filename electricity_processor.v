module electricity_processor(
    input positive,
    input negative,
    output reg passed,
    output reg not_passed
);

always @(*) begin
    if (positive == 1'b1 && negative == 1'b1) begin
        passed = 1'b1;
        not_passed = 1'b0;
    end
    else begin
        passed = 1'b0;
        not_passed = 1'b1;
    end
end

endmodule

module Top_Module;

reg positive, negative;
wire passed, not_passed;

electricity_processor E1(
    .positive(positive),
    .negative(negative),
    .passed(passed),
    .not_passed(not_passed)
);

initial begin
    positive = 1'b1;
    negative = 1'b0;
    #10;

    $display("Positive = %b, Negative = %b", positive, negative);
    $display("Electricity Passed = %b", passed);
    $display("Electricity Not Passed = %b", not_passed);

    $finish;
end

endmodule
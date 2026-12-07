
module Device_signal_receiving(
    input positive,
    input negative,
    output reg signal_received,
    output reg signal_not_received
);

always @(*) begin
    if (positive == 1'b1 && negative == 1'b1) begin
        signal_received = 1'b1;
        signal_not_received = 1'b0;
    end
    else begin
        signal_received = 1'b0;
        signal_not_received = 1'b1;
    end
end

endmodule

module Top_Module;

reg positive, negative;
wire signal_received, signal_not_received;

Device_signal_receiving D1(
    .positive(positive),
    .negative(negative),
    .signal_received(signal_received),
    .signal_not_received(signal_not_received)
);

initial begin
    positive = 1'b1;
    negative = 1'b1;
    #10;

    $display("Positive = %b, Negative = %b", positive, negative);
    $display("Device received Signal= %b",signal_received);
    $display("Device received no signal = %b", signal_not_received);

    $finish;
end

endmodule
module test_price_collar;

    logic [15:0] order_price;
    logic [15:0] min_price;
    logic [15:0] max_price;

    logic accept;

    // Instantiate the hardware
    price_collar dut (
        .order_price(order_price),
        .min_price(min_price),
        .max_price(max_price),
        .accept(accept)
    );

    initial begin

        min_price = 16'd95;
        max_price = 16'd105;

        // Test 1: Below minimum
        order_price = 16'd90;
        #10;
        if (accept !== 1'b0)
            $display("FAIL: Price 90");
        else
            $display("PASS: Price 90 rejected");

        // Test 2: Exactly minimum
        order_price = 16'd95;
        #10;
        if (accept !== 1'b1)
            $display("FAIL: Price 95");
        else
            $display("PASS: Price 95 accepted");

        // Test 3: Within range
        order_price = 16'd100;
        #10;
        if (accept !== 1'b1)
            $display("FAIL: Price 100");
        else
            $display("PASS: Price 100 accepted");

        // Test 4: Exactly maximum
        order_price = 16'd105;
        #10;
        if (accept !== 1'b1)
            $display("FAIL: Price 105");
        else
            $display("PASS: Price 105 accepted");

        // Test 5: Above maximum
        order_price = 16'd108;
        #10;
        if (accept !== 1'b0)
            $display("FAIL: Price 108");
        else
            $display("PASS: Price 108 rejected");

        $finish;

    end

endmodule

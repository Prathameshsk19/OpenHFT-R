module test_price_collar;

    logic [15:0] order_price;
    logic [15:0] min_price;
    logic [15:0] max_price;

    logic accept;

    integer passed;
    integer failed;

    // Instantiate the hardware
    price_collar dut (
        .order_price(order_price),
        .min_price(min_price),
        .max_price(max_price),
        .accept(accept)
    );

    // Reusable test task
    task automatic check_case(
        input logic [15:0] test_price,
        input logic [15:0] test_min,
        input logic [15:0] test_max,
        input logic expected
    );

        begin
            order_price = test_price;
            min_price   = test_min;
            max_price   = test_max;

            #1;

            if (accept === expected) begin
                $display(
                    "PASS | Price=%0d Min=%0d Max=%0d Accept=%b",
                    order_price, min_price, max_price, accept
                );
                passed = passed + 1;
            end
            else begin
                $display(
                    "FAIL | Price=%0d Min=%0d Max=%0d Expected=%b Got=%b",
                    order_price, min_price, max_price,
                    expected, accept
                );
                failed = failed + 1;
            end
        end

    endtask

    initial begin

        passed = 0;
        failed = 0;

        $display("--------------------------------");
        $display("PRICE COLLAR VERIFICATION");
        $display("--------------------------------");

        check_case(94, 95, 105, 0);
        check_case(95, 95, 105, 1);
        check_case(100, 95, 105, 1);
        check_case(105, 95, 105, 1);
        check_case(106, 95, 105, 0);

        check_case(0, 0, 105, 1);
        check_case(65535, 0, 65535, 1);

        // Invalid configuration
        check_case(105, 106, 105, 0);

        $display("--------------------------------");
        $display("RESULTS: %0d PASSED, %0d FAILED",
                 passed, failed);
        $display("--------------------------------");

        if (failed == 0)
            $display("OVERALL RESULT: PASS");
        else
            $display("OVERALL RESULT: FAIL");

        $finish;

    end

endmodule

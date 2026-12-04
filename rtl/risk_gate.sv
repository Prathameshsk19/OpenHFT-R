module price_collar (

    input  logic [15:0] order_price,
    input  logic [15:0] min_price,
    input  logic [15:0] max_price,

    output logic        accept

);

    always_comb begin

        accept = (order_price >= min_price) &&
                 (order_price <= max_price);

    end

endmodule

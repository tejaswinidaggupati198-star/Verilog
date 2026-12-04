
module mux_2to1 (
    input A,
    input B,
    input S,
    output Y
);

    wire S_bar;
    wire n1, n2;

    assign S_bar = ~S;
    assign n1 = ~(A & S_bar);
    assign n2 = ~(B & S);

    assign Y = ~(n1 & n2);

endmodule

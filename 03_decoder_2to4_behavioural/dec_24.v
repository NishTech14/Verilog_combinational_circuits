module dec_24(a,b,E,i);
input a,b,E;
output reg[3:0]i;

always@(a or b or E)
begin
    if(E)
    begin
        if({a,b}==2'b00)
        begin
            i=4'b0001;
        end

        else if({a,b}==2'b01)
        begin
            i=4'b0010;
        end

        else if({a,b}==2'b10)
        begin
            i=4'b0100;
        end

        else if({a,b}==2'b11)
        begin
            i=4'b1000;
        end
    end

    else
    begin
        i=4'bxxxx;
    end
end
endmodule

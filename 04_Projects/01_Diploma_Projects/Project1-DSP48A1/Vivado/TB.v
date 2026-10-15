module TB();

reg [17:0] A,B,D,BCIN;
reg [47:0] C;
reg [47:0] PCIN;
reg [7 :0] OPMODE;
reg CARRYIN,CECARRYIN,CEOPMODE,RSTCARRYIN,RSTOPMODE;
reg CLK,CEA,CEB,CEC,CED,CEM,CEP,RSTA,RSTB,RSTC,RSTD,RSTM,RSTP;

wire CARRYOUT,CARRYOUTF;
wire [35:0] M;
wire [47:0] P,PCOUT;
wire [17:0] BCOUT;

Spartan6_DSP48A1 DUT(.A(A),.B(B),.C(C),.D(D),.CARRYIN(CARRYIN),.BCIN(BCIN),.CLK(CLK),.OPMODE(OPMODE),
                     .CEA(CEA),.CEB(CEB),.CEC(CEC),.CECARRYIN(CECARRYIN),.CED(CED),.CEM(CEM),.CEOPMODE(CEOPMODE),
                     .CEP(CEP),.RSTA(RSTA),.RSTB(RSTB),.RSTC(RSTC),.RSTD(RSTD),.RSTM(RSTM),.RSTP(RSTP),
                     .RSTCARRYIN(RSTCARRYIN),.RSTOPMODE(RSTOPMODE),.PCIN(PCIN),.CARRYOUT(CARRYOUT),.CARRYOUTF(CARRYOUTF),
                     .M(M),.P(P),.BCOUT(BCOUT),.PCOUT(PCOUT));

initial begin
    CLK = 0;
    forever begin
        #1 CLK = ~CLK;
    end
end

initial begin
    RSTA = 1:RSTB = 1;RSTC = 1;RSTD = 1;RSTM = 1;RSTP = 1;RSTCARRYIN = 1;RSTOPMODE = 1;

    A   = $random;B   = $random;D    = $random;C    = $random;CEA    = $random;CEB     = $random;
    CEM = $random;CEP = $random;PCIN = $random;BCIN = $random;OPMODE = $random;CARRYIN = $random;
    CEC = $random;CED = $random;CEOPMODE  = $random;CECARRYIN = $random;

    @(negedge CLK);
    if (CARRYOUT != 0 && CARRYOUTF != 0 && M != 0 && P != 0 && BCOUT != 0 && PCOUT != 0) begin
        $display("Error - DSP output is incorrect");
        $stop; 
    end

    RSTA = 0;RSTB = 0;RSTC = 0;RSTD = 0;RSTM = 0;RSTP = 0;RSTCARRYIN = 0;RSTOPMODE = 0;

    CEA = 1;CEB = 1;CEC = 1;CED = 1;CEM = 1;CEP = 1;CEOPMODE = 1;CECARRYIN = 1;

    OPMODE = 8'b11011101;

    A = 20;B = 10;D = 25;C = 350;

    PCIN    = $random;BCIN    = $random;CARRYIN = $random;

    @(negedge CLK);@(negedge CLK);@(negedge CLK);@(negedge CLK);

    if (BCOUT != 18'hf || M != 35'h12c || P != 48'h32 || PCOUT != 48'h32 || CARRYOUT != 0 || CARRYOUTF != 0) begin
        $display("Error - DSP output is incorrect");
        $stop;
    end

    OPMODE = 8'b00010000;

    A = 20;B = 10;D = 25;C = 350;

    PCIN = $random;BCIN = $random;CARRYIN = $random;

    @(negedge CLK);@(negedge CLK);@(negedge CLK);

    if (BCOUT != 18'h23 || M != 35'h2bc || P != 48'h0 || PCOUT != 48'h0 || CARRYOUT != 0 || CARRYOUTF != 0) begin
        $display("Error - DSP output is incorrect");
        $stop;
    end

    OPMODE = 8'b00001010;

    A = 20;B = 10;D = 25;C = 350;

    PCIN = $random;BCIN = $random;CARRYIN = $random;

    @(negedge CLK);@(negedge CLK);@(negedge CLK);

    if (BCOUT != 18'ha || M != 35'hc8 || P != PCOUT || CARRYOUT != CARRYOUTF) begin
        $display("Error - DSP output is incorrect");
        $stop;
    end

    OPMODE = 8'b10100111;

    A = 5;B = 6;D = 25;C = 350;PCIN = 3000;

    BCIN = $random;CARRYIN = $random;

    @(negedge CLK);@(negedge CLK);@(negedge CLK);

    if (BCOUT != 18'h6 || M != 35'h1e || P != 48'hfe6fffec0bb1 || PCOUT != 48'hfe6fffec0bb1 || CARRYOUT != 1 || CARRYOUTF != 1) begin
        $display("Error - DSP output is incorrect");
        $stop;
    end

    $stop;   
end
endmodule
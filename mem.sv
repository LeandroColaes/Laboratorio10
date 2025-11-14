module mem (
  input  logic        clk, we,
  input  logic [31:0] a, wd,
  output logic [31:0] rd,
  input  logic [31:0] va,
  output logic [31:0] vd,
  input mem_rstrb,
  input logic [3:0] mem_wmask,
  input logic VGA_CLK);
  logic  [31:0] RAM [0:255];

  // initialize memory with instructions and data
  initial
    $readmemh("riscv.hex", RAM);

	//wire [29:0] word_addr = a[31:2];
  // regular port (read/write)
  always_ff @(posedge clk) begin
	  if (we) begin //mem_rstrb 2. bruno levy
		  //RAM[a[31:2]] <= wd; //1. é funcional, consegue printar na tela, só
		  //o sw
		if(mem_wmask[0]) RAM[a[31:2]][ 7:0 ] <= wd[ 7:0 ];
      if(mem_wmask[1]) RAM[a[31:2]][15:8 ] <= wd[15:8 ];
      if(mem_wmask[2]) RAM[a[31:2]][23:16] <= wd[23:16];
     if(mem_wmask[3]) RAM[a[31:2]][31:24] <= wd[31:24];	
		  //rd <= RAM[word_addr];
	  end
	  rd <= RAM[a[31:2]];
      //if(mem_wmask[0]) RAM[word_addr][ 7:0 ] <= wd[ 7:0 ]; 2. bruno levy
      //if(mem_wmask[1]) RAM[word_addr][15:8 ] <= wd[15:8 ]; 2.
      //if(mem_wmask[2]) RAM[word_addr][23:16] <= wd[23:16]; 2.
     // if(mem_wmask[3]) RAM[word_addr][31:24] <= wd[31:24]; 2.	
    end

  // video port (read only)
  always_ff @(posedge VGA_CLK)
    vd <= RAM[va[31:2]];
endmodule

`timescale 1ns / 1ns

module map_memory (
    X,
    Y,
    D_in,
    D_out,
    RD,
    WR,
    clk,
    rst,
    up,
    right,
    left,
    down
);
  input [3:0] X, Y;
  input RD, WR, D_in, clk, rst;
  output reg D_out, up, right, left, down;
  reg [0:15] map[0:15];
  reg [0:15] row;
  reg [0:15] row2;
  reg is_first_time = 1;

 
  always @(posedge rst) begin
    $readmemb("map.txt", map);
  end


  always @(*) begin
    if (is_first_time == 1) begin
      $readmemb("map.txt", map);
      is_first_time = 0;
    end

    {down, left, right, up} = 4'b1111;
    row = map[X];
    if (RD) begin
      D_out = row[Y];
    end


    if (Y != 15) begin
      if (row[Y+1] == 0) right = 0;
    end


    if (Y != 0) begin
      if (row[Y-1] == 0) left = 0;
    end


    if (X != 0) begin
      row2 = map[X-1];
      if (row2[Y] == 0) up = 0;
    end

    if (X != 15) begin
      row2 = map[X+1];
      if (row2[Y] == 0) down = 0;
    end

  end

  always @(posedge clk) begin
    if (WR) begin
      row = map[X];
      row[Y] = D_in;
      map[X] = row;
    end

  end

endmodule

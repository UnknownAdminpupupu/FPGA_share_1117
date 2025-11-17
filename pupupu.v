`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    09:33:43 11/17/2025 
// Design Name: 
// Module Name:    zzz 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module zzz (
    // 1. Clock Sources (時脈)
    input         sys_clk_p,     // 200 MHz Differential Clock P (System Clock)

    // 2. User I/O - LEDs (LED 指示燈)
    output [1:0]  gpio_led,      // 對應 DS11, DS12, DS13, DS14

    // 4. User I/O - Pushbuttons (按鈕)
    input  [1:0]  gpio_button   // 對應 SW6, SW4, SW5, SW7
);


reg [29:0]cnt; //除頻用(debounce)
reg clk_bt;		//按鈕偵測訊號
reg [1:0]sta;	//狀態機
reg [2:0]shift_reg;		//抓取狀態移位暫存器

assign gpio_led[1:0]=sta; //狀態顯示在led上

//除頻
always@(posedge sys_clk_p)
begin
	if(cnt<2_000_000) cnt<=cnt+1;
	else 
	begin
		cnt<=0;
		clk_bt<=!clk_bt;
	end
end

//抓按下按鈕瞬間sta+1
always@(posedge clk_bt or posedge gpio_button[0])
begin
	if(gpio_button[0]==1)
		sta<=0;
	else
	begin
		if(shift_reg ==3'b001)
			sta <= sta+1;
	end
end

//移位暫存器抓取按鈕狀態
always@(posedge clk_bt or posedge gpio_button[0])
begin
	if(gpio_button[0]==1)
		shift_reg<=0;
	else
	begin
		shift_reg[2:1]<=shift_reg[1:0];
		shift_reg[0]<=gpio_button[1];
	end
end

   
endmodule

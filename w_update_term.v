`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Author: Pavan Kumar
// Create Date: 11-08-2022
// Module name: w_update_term.v
//////////////////////////////////////////////////////////////////////////////////

module w_update_term
#(parameter WIDTH = 16, QP = 12, RESET_VAL = {WIDTH{1'b0}})
(
    input clk,
    input reset,
    input [WIDTH+2:0] mu_error_log,
    input [WIDTH+2:0] x_n_log,
    input [WIDTH-1:0] weight,
    output [WIDTH-1:0] new_weight
);
    
   

    wire signed [WIDTH-1:0] x_n_error,x_n_error_d;
    

 //assign mu_q_error_sign = mu_error[WIDTH-1] ;
  //assign mu_q_error_abs = mu_q_error_sign ? -mu_error : mu_error ;
 //log1_16 mu_q_error_val (.data(mu_q_error_abs),.valid(mu_q_error_valid),.log(mu_q_error_log));

 
//DelayNUnit #(WIDTH+3, 1) mu_q_error_W(clk, reset, {mu_q_error_sign, mu_q_error_valid,mu_q_error_log}, mu_q_error_log_d); 

 //assign x_n_sign = x_n[WIDTH-1] ;
 // assign x_n_abs = x_n_sign ? -x_n : x_n ;
 //log1_16 mu_q_error_sat_val (.data(x_n_abs),.valid(x_n_valid),.log(x_n_log));

 
//DelayNUnit #(WIDTH+3, 1) x_n_W(clk, reset, {x_n_sign, x_n_valid,x_n_log}, x_n_log_d); 

log_multiplier #(.WIDTH(16)) log_multiplier_q_weight_log(.log_in1(x_n_log[WIDTH:0]), 
                                                      .log_in2(mu_error_log[WIDTH:0]), 
                                                      .log_in1_valid(x_n_log[WIDTH+2]),
                                                      .log_in2_valid(mu_error_log[WIDTH+2]), 
                                                      .in1_sign(x_n_log[WIDTH+1]),
                                                      .in2_sign(mu_error_log[WIDTH+1]),
                                                      .prod_out(x_n_error), 
                                                      .clk(clk), 
                                                     .rst(reset));

//log_multiplier #(.WIDTH(16)) log_multiplier_q_weight_log(.log_in1(x_n_log), 
                                                     // .log_in2(mu_error_log), 
                                                     // .log_in1_valid(x_n_valid),
                                                     // .log_in2_valid(mu_error_log_valid), 
                                                     // .in1_sign(x_n_sign),
                                                    //  .in2_sign(mu_error_log_sign),
                                                    //  .prod_out(x_n_error), 
                                                    //  .clk(clk), 
                                                    //  .rst(reset));



    
 DelayNUnit #(WIDTH, 1) IN_PIP(clk, reset, x_n_error, x_n_error_d); 
    assign new_weight = weight + x_n_error_d;

endmodule

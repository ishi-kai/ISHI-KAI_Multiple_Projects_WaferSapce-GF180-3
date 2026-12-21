module __clk_div__ClkDivDual__10_25_4_5_next(
  input wire clk,
  input wire reset,
  input wire _en_r,
  input wire _en_r_vld,
  input wire _tick_en_s_rdy,
  input wire _tick_adc_s_rdy,
  output wire _en_r_rdy,
  output wire _tick_en_s,
  output wire _tick_en_s_vld,
  output wire _tick_adc_s,
  output wire _tick_adc_s_vld
);
  reg [4:0] ____sub_cnt;
  reg [3:0] ____main_cnt;
  reg ___tick_adc_s_already_done_reg;
  reg ___tick_en_s_already_done_reg;
  wire sub_last;
  wire next_main_0_case_cmp;
  wire main_last;
  wire next_sub_0_case_cmp;
  wire next_sub_1_case_cmp;
  wire nor_531;
  wire and_532;
  wire [1:0] ____sub_cnt__next_value_predicates;
  wire [2:0] ____main_cnt__next_value_predicates;
  wire [2:0] one_hot_546;
  wire [3:0] one_hot_547;
  wire active_outputs_ready_0;
  wire p0_stage_done;
  wire and_574;
  wire and_576;
  wire ____sub_cnt__at_most_one_next_value;
  wire ____main_cnt__at_most_one_next_value;
  wire [1:0] concat_583;
  wire [4:0] add_585;
  wire [2:0] concat_588;
  wire [3:0] add_589;
  wire sub_mid;
  wire and_595;
  wire and_597;
  wire or_600;
  wire or_601;
  wire [4:0] one_hot_sel_602;
  wire or_603;
  wire [3:0] one_hot_sel_604;
  wire or_605;
  wire tick_en;
  wire tick_adc;
  wire and_608;
  wire or_609;
  wire and_610;
  wire or_611;
  assign sub_last = ____sub_cnt == 5'h18;
  assign next_main_0_case_cmp = ~_en_r;
  assign main_last = ____main_cnt == 4'h9;
  assign next_sub_0_case_cmp = ~(next_main_0_case_cmp | sub_last);
  assign next_sub_1_case_cmp = ~(_en_r & ~sub_last);
  assign nor_531 = ~(next_main_0_case_cmp | ~sub_last | main_last);
  assign and_532 = _en_r & sub_last & main_last;
  assign ____sub_cnt__next_value_predicates = {next_sub_0_case_cmp, next_sub_1_case_cmp};
  assign ____main_cnt__next_value_predicates = {next_main_0_case_cmp, nor_531, and_532};
  assign one_hot_546 = {____sub_cnt__next_value_predicates[1:0] == 2'h0, ____sub_cnt__next_value_predicates[1] && !____sub_cnt__next_value_predicates[0], ____sub_cnt__next_value_predicates[0]};
  assign one_hot_547 = {____main_cnt__next_value_predicates[2:0] == 3'h0, ____main_cnt__next_value_predicates[2] && ____main_cnt__next_value_predicates[1:0] == 2'h0, ____main_cnt__next_value_predicates[1] && !____main_cnt__next_value_predicates[0], ____main_cnt__next_value_predicates[0]};
  assign active_outputs_ready_0 = (_tick_adc_s_rdy | ___tick_adc_s_already_done_reg) & (_tick_en_s_rdy | ___tick_en_s_already_done_reg);
  assign p0_stage_done = _en_r_vld & active_outputs_ready_0;
  assign and_574 = _en_r_vld & ~___tick_adc_s_already_done_reg;
  assign and_576 = _en_r_vld & ~___tick_en_s_already_done_reg;
  assign ____sub_cnt__at_most_one_next_value = next_sub_0_case_cmp == one_hot_546[1] & next_sub_1_case_cmp == one_hot_546[0];
  assign ____main_cnt__at_most_one_next_value = next_main_0_case_cmp == one_hot_547[2] & nor_531 == one_hot_547[1] & and_532 == one_hot_547[0];
  assign concat_583 = {_en_r_vld & next_sub_0_case_cmp, _en_r_vld & next_sub_1_case_cmp};
  assign add_585 = ____sub_cnt + 5'h01;
  assign concat_588 = {_en_r_vld & next_main_0_case_cmp, _en_r_vld & nor_531, _en_r_vld & and_532};
  assign add_589 = ____main_cnt + 4'h1;
  assign sub_mid = ____sub_cnt == 5'h0c;
  assign and_595 = and_574 & _tick_adc_s_rdy;
  assign and_597 = and_576 & _tick_en_s_rdy;
  assign or_600 = ~p0_stage_done | ____sub_cnt__at_most_one_next_value | reset;
  assign or_601 = ~p0_stage_done | ____main_cnt__at_most_one_next_value | reset;
  assign one_hot_sel_602 = 5'h00 & {5{concat_583[0]}} | add_585 & {5{concat_583[1]}};
  assign or_603 = p0_stage_done & next_sub_0_case_cmp | p0_stage_done & next_sub_1_case_cmp;
  assign one_hot_sel_604 = 4'h0 & {4{concat_588[0]}} | add_589 & {4{concat_588[1]}} | 4'h0 & {4{concat_588[2]}};
  assign or_605 = p0_stage_done & next_main_0_case_cmp | p0_stage_done & nor_531 | p0_stage_done & and_532;
  assign tick_en = _en_r & sub_mid & main_last;
  assign tick_adc = _en_r & sub_last;
  assign and_608 = and_595 & ~p0_stage_done;
  assign or_609 = and_595 | p0_stage_done;
  assign and_610 = and_597 & ~p0_stage_done;
  assign or_611 = and_597 | p0_stage_done;
  always @ (posedge clk) begin
    if (reset) begin
      ____sub_cnt <= 5'h00;
      ____main_cnt <= 4'h0;
      ___tick_adc_s_already_done_reg <= 1'h0;
      ___tick_en_s_already_done_reg <= 1'h0;
    end else begin
      ____sub_cnt <= or_603 ? one_hot_sel_602 : ____sub_cnt;
      ____main_cnt <= or_605 ? one_hot_sel_604 : ____main_cnt;
      ___tick_adc_s_already_done_reg <= or_609 ? and_608 : ___tick_adc_s_already_done_reg;
      ___tick_en_s_already_done_reg <= or_611 ? and_610 : ___tick_en_s_already_done_reg;
    end
  end
  assign _en_r_rdy = p0_stage_done;
  assign _tick_en_s = tick_en;
  assign _tick_en_s_vld = and_576;
  assign _tick_adc_s = tick_adc;
  assign _tick_adc_s_vld = and_574;
endmodule


module clk_div(
  input wire clk,
  input wire reset,
  input wire _en_r,
  input wire _en_r_vld,
  input wire _tick_en_s_rdy,
  input wire _tick_adc_s_rdy,
  output wire _en_r_rdy,
  output wire _tick_en_s,
  output wire _tick_en_s_vld,
  output wire _tick_adc_s,
  output wire _tick_adc_s_vld
);
  wire instantiation_output_512;
  wire instantiation_output_513;
  wire instantiation_output_514;
  wire instantiation_output_515;
  wire instantiation_output_516;

  // ===== Instantiations
  __clk_div__ClkDivDual__10_25_4_5_next __clk_div__ClkDivDual__10_25_4_5_next_inst (
    .reset(reset),
    ._en_r(_en_r),
    ._en_r_vld(_en_r_vld),
    ._tick_en_s_rdy(_tick_en_s_rdy),
    ._tick_adc_s_rdy(_tick_adc_s_rdy),
    ._en_r_rdy(instantiation_output_512),
    ._tick_en_s(instantiation_output_513),
    ._tick_en_s_vld(instantiation_output_514),
    ._tick_adc_s(instantiation_output_515),
    ._tick_adc_s_vld(instantiation_output_516),
    .clk(clk)
  );
  assign _en_r_rdy = instantiation_output_512;
  assign _tick_en_s = instantiation_output_513;
  assign _tick_en_s_vld = instantiation_output_514;
  assign _tick_adc_s = instantiation_output_515;
  assign _tick_adc_s_vld = instantiation_output_516;
endmodule

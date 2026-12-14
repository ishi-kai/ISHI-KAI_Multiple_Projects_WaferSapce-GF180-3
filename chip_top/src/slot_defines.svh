`ifdef SLOT_1X1

// Power/ground pads for core and I/O
`define NUM_DVDD_PADS 6
`define NUM_DVSS_PADS 8

`define NUM_VDD_PADS 2
`define NUM_VSS_PADS 2

// Signal pads
`define NUM_INPUT_PADS 12
`define NUM_BIDIR_PADS 40
`define NUM_ANALOG_PADS 2

`endif

`ifdef SLOT_0P5X1

// Multi-project slot 0p5x1 (72 pads: 8 / 28 / 8 / 28):
//   - North half: GNSS AFE rev.5c (4 DVDD + 2 DVSS + gnss_dvss_e_s East #22)
//   - South half: ttgf-megabytebeat (ishikai-run3-rc5, VDD_BB, 19 pads + SW GNDs #4/#69),
//                 NE555 (VDD_555, 7 pads + SE GND #11),
//                 Inductor TEG teg7p_L9_open_short_gr_open (3x pad_noEMC #59/#60/#61),
//                 4 Silicon Arts (MA_KYUNGTAE, PROPPY, NORITSUNA, ISHI)
`define NUM_DVDD_PADS 4
`define NUM_DVSS_PADS 2

`define NUM_VDD_PADS 0
`define NUM_VSS_PADS 0

// Signal pads
`define NUM_INPUT_PADS 2
`define NUM_BIDIR_PADS 8      // 5 outputs, SDO, 2 test clocks
`define NUM_ANALOG_PADS 8     // REFIN AFCOUT VCTRL + 5 test pads: ATI ATQ AMUX VBGT IBIAS
`define NUM_NC_PADS 0
// COB supply-rail pads cut off from all domains (2 north GNSS + 2 mid PWR_AUX + 3 south = 7; north-center is inside afe_n_pad)
`define NUM_COBVDD_PADS 7

`endif

`ifdef SLOT_1X0P5

// Power/ground pads for core and I/O
`define NUM_DVDD_PADS 7
`define NUM_DVSS_PADS 7

`define NUM_VDD_PADS 1
`define NUM_VSS_PADS 1

// Signal pads
`define NUM_INPUT_PADS 4
`define NUM_BIDIR_PADS 46
`define NUM_ANALOG_PADS 4

`endif

`ifdef SLOT_0P5X0P5

// Power/ground pads for core and I/O
`define NUM_DVDD_PADS 3
`define NUM_DVSS_PADS 3

`define NUM_VDD_PADS 1
`define NUM_VSS_PADS 1

// Signal pads
`define NUM_INPUT_PADS 2
`define NUM_BIDIR_PADS 6
`define NUM_ANALOG_PADS 3
// unused pad positions of the fixed 56-pad frame (kept for the default bonding setup)
`define NUM_NC_PADS 29

`endif

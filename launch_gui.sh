#!/bin/bash
export DISPLAY=:0
PDK_ROOT="$HOME/OpenROAD/test"
RESULTS_DIR="$HOME/or_results"

cat <<EOF > /tmp/load_gui.tcl
read_lef $PDK_ROOT/Nangate45/Nangate45_tech.lef
read_lef $PDK_ROOT/Nangate45/Nangate45_stdcell.lef
read_lef $PDK_ROOT/Nangate45/fakeram45_64x32.lef
read_liberty $PDK_ROOT/Nangate45/Nangate45_typ.lib
read_liberty $PDK_ROOT/Nangate45/fakeram45_64x32.lib
read_db "$RESULTS_DIR/tinyrocket_routed.odb"
EOF
openroad -gui /tmp/load_gui.tcl

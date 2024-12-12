# Script should copy required files for syn
# Run this before running syn_matcha_dc.txtpb

# For now use ${ROOTDIR}/internal to store these scripts

INTERNAL_BUILD_DIR="$(dirname "$(realpath "$0")")"

cp -r $ROOTDIR/hw/kelvin/internal/syn/libs $INTERNAL_BUILD_DIR
cp $ROOTDIR/internal/matcha_syn_scripts/* $INTERNAL_BUILD_DIR

echo "$INTERNAL_BUILD_DIR"
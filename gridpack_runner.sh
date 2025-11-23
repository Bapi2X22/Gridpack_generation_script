#!/bin/bash

# Base inputcards directory path
BASE_PATH=../../../My_Analysis/genfragments/Gen_Cards/Cards/ggH

# Mass points (adjust as needed)
MASSES=(62p5)

# Loop over each mass point
for M in "${MASSES[@]}"; do
    PROC="hToaaTo2gamma2b_ma${M}GeV_MLM_4f_max1j"
    CARD_PATH="${BASE_PATH}/Inputcards_M${M}/"

    echo "=============================="
    echo " Running gridpack for mA = ${M} GeV"
    echo "=============================="
    echo "./gridpack_generation.sh ${PROC} ${CARD_PATH}"

    ./gridpack_generation.sh "${PROC}" "${CARD_PATH}"

    # Optional: check if successful
    if [ $? -eq 0 ]; then
        echo "Completed mA = ${M} GeV"
    else
        echo "Failed mA = ${M} GeV"
    fi
    echo
done


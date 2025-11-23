#!/bin/bash

# Base inputcards directory path
BASE_PATH=../../../My_Analysis/genfragments/Gen_Cards/Cards/ZH

# Mass points (adjust as needed)
MASSES=(62p5)

# Loop over each mass point
for M in "${MASSES[@]}"; do
    PROC="Zh_M125_ToAA_${M}_Tobbgg"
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


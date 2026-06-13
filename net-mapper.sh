#!/bin/bash

PLAGE="192.168.11.0/24"
REPORT_FIRST="/tmp/scan_actuel.txt"
REPORT_SECOND="/tmp/nouveau_scan.txt"

print_section() {
    echo ""
    echo "============================="
    echo "  $1"
    echo "============================="
}


scan_network (){
print_section "scanning en cours"
nmap -sn $PLAGE | grep "Nmap scan report" | tee $REPORT_FIRST
}


compare_scan(){
print_section "COMPARAISON"
if [ -f $REPORT_FIRST ]; then
cp $REPORT_FIRST $REPORT_SECOND
scan_network
fi
diff $REPORT_SECOND $REPORT_FIRST
}


main(){
compare_scan
}
main

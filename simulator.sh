#!/bin/bash

while true
do
    echo "====== OS Lab Simulator ======"
    echo "1. CPU Scheduling (FCFS)"
    echo "2. Page Replacement (FIFO)"
    echo "3. Deadlock Detection"
    echo "4. Disk Scheduling"
    echo "5. Thread vs Process Analyzer"
    echo "6. Exit"

    read ch

    case $ch in
        1)
            gcc cpu_fcfs.c -o cpu
            ./cpu
            ;;
        2)
            gcc page_fifo.c -o page
            ./page
            ;;
        3)
            gcc deadlock.c -o deadlock
            ./deadlock
            ;;
        4)
            gcc disk_fcfs.c -o disk
            ./disk
            ;;
        5)
            gcc analyzer.c -o analyzer -lpthread
            ./analyzer
            ;;
        6)
            exit
            ;;
        *)
            echo "Invalid choice"
            ;;
    esac
done

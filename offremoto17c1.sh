#!/bin/bash
echo 1 > /home/bh7/lucespi/estado17.txt
sshpass -p "1234567" ssh -l pi 192.168.68.210 "sudo /./home/pi/proyecto/ongpio17"

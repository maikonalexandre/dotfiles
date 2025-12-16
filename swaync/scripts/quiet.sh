#!/bin/bash

if ! powerprofilesctl get | grep -q "balanced";
then
    notify-send "Ativando economia de bateria..." powerprofilesctl -i battery-profile-powersave -a powerprofilesctl
    powerprofilesctl set power-saver
else
    notify-send "Desativando economia de bateria..." powerprofilesctl -i battery-profile-balanced -a powerprofilesctl
    powerprofilesctl set balanced
fi

#!/bin/bash

if hyprctl monitors | grep -q "Monitor HDMI-A-1"; then
    # Monitor externo conectado
    hyprctl eval "keyword monitor eDP-1,disable"
    hyprctl eval "keyword monitor HDMI-A-1,1920x1080@120,0x0,1"
else
    # Monitor externo desconectado
    hyprctl eval "keyword monitor eDP-1,1366x768@60,0x0,1"
fi
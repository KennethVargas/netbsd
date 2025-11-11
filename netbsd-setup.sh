#!/bin/sh
# NetBSD 10.1 setup script for XFCE4 + Dev tools + Neovim

# Set package path (adjust arch if not amd64)
export PKG_PATH="https://cdn.NetBSD.org/pub/pkgsrc/packages/NetBSD/amd64/10.1/All"

# Update pkgin
pkg_add pkgin
pkgin update

# Install Xorg and drivers
pkgin install modular-xorg xrandr xf86-video-vesa

# Install XFCE4 desktop
pkgin install xfce4 xfce4-extras

# Enable services
echo 'dbus=YES' >> /etc/rc.conf
echo 'hal=YES' >> /etc/rc.conf

# Create .xinitrc for XFCE
echo "exec startxfce4" > /root/.xinitrc
echo "exec startxfce4" > /home/$USER/.xinitrc

# Install C/C++ development tools
pkgin install gcc gmake cmake autoconf automake libtool gdb

# Install Neovim
pkgin install neovim

# Fonts for better desktop experience
pkgin install dejavu-ttf liberation-ttf

echo "✅ Setup complete. Run 'startx' to launch XFCE."

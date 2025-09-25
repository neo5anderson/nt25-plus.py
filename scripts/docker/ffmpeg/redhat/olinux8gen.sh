#!/usr/bin/bash

# dnf update -y
# dnf install -y oracle-epel-release-el8
# dnf install -y https://download1.rpmfusion.org/free/el/rpmfusion-free-release-8.noarch.rpm
# dnf install -y https://download1.rpmfusion.org/nonfree/el/rpmfusion-nonfree-release-8.noarch.rpm
# dnf config-manager --set-enabled ol8_codeready_builder
# dnf install -y ffmpeg ffmpeg-devel
# ffmpeg -v

microdnf install -y oracle-epel-release-el8
dnf install -y https://download1.rpmfusion.org/free/el/rpmfusion-free-release-8.noarch.rpm
dnf install -y https://download1.rpmfusion.org/nonfree/el/rpmfusion-nonfree-release-8.noarch.rpm
dnf config-manager --set-enabled ol8_codeready_builder
dnf install -y ffmpeg ffmpeg-devel
ffmpeg -v

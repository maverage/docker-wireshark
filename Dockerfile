# Pull the baseimage.
FROM jlesage/baseimage-gui:alpine-3.24-v4

# Install xterm.
RUN add-pkg wireshark

RUN add-pkg ttf-dejavu font-noto

RUN fc-cache -f

# Copy the start script.
COPY startapp.sh /startapp.sh

# Set the application name.
RUN set-cont-env APP_NAME "Wireshark"

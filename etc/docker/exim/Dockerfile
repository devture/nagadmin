FROM ghcr.io/devture/exim-relay:4.100.3-r0-0

USER root
COPY smarthost-tls.awk /tmp/smarthost-tls.awk
RUN awk -f /tmp/smarthost-tls.awk /etc/exim/exim.conf > /etc/exim/exim.conf.new \
    && mv /etc/exim/exim.conf.new /etc/exim/exim.conf \
    && exim -bP transport remote_smtp > /dev/null \
    && exim -bP transport remote_smtps > /dev/null
USER exim

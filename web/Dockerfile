# iSponsorBlockTV + web setup page (ttyd)
ARG UPSTREAM=ghcr.io/dmunozv04/isponsorblocktv:v2.11.0
FROM ${UPSTREAM}
RUN apk add --no-cache ttyd
COPY run.sh setup.sh /opt/ispbtv/
RUN chmod 755 /opt/ispbtv/*.sh
EXPOSE 8797
# default: the service. The web page runs the same image with: ttyd -W -p 8797 sh /opt/ispbtv/setup.sh
ENTRYPOINT ["sh", "/opt/ispbtv/run.sh"]

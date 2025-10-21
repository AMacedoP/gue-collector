FROM sflow/tshark

USER root
RUN apk add bash iproute2
COPY entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/sbin/tini", "-g", "--", "/entrypoint.sh"]

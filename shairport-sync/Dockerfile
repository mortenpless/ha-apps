FROM mikebrady/shairport-sync:classic
RUN apk add --no-cache curl
COPY shairport-sync.conf /etc/shairport-sync.conf
COPY volume-hook.sh /usr/local/bin/volume-hook.sh
RUN chmod 755 /usr/local/bin/volume-hook.sh

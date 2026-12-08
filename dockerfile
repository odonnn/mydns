FROM adguard/adguardhome:latest
RUN apk add --no-cache libcap && setcap -r /opt/adguardhome/AdGuardHome
COPY AdGuardHome.yaml /opt/adguardhome/conf/AdGuardHome.yaml
EXPOSE 3000
ENTRYPOINT ["/opt/adguardhome/AdGuardHome", "-c", "/opt/adguardhome/conf/AdGuardHome.yaml", "-w", "/opt/adguardhome/work"]


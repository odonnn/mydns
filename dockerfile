FROM adguard/adguardhome:latest
RUN apk add --no-cache libcap apache2-utils && setcap -r /opt/adguardhome/AdGuardHome
COPY AdGuardHome.yaml /opt/adguardhome/conf/AdGuardHome.yaml
RUN HASH=$(htpasswd -nbBC 10 "" "school1234" | tr -d ':\n') && sed -i "s|password:.*|password: $HASH|" /opt/adguardhome/conf/AdGuardHome.yaml
EXPOSE 3000
ENTRYPOINT ["/opt/adguardhome/AdGuardHome", "-c", "/opt/adguardhome/conf/AdGuardHome.yaml", "-w", "/opt/adguardhome/work"]

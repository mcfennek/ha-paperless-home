FROM nginx:alpine
RUN apk add --no-cache jq && rm -f /etc/nginx/conf.d/default.conf
COPY run.sh /run.sh
COPY www/ /usr/share/nginx/html/
RUN chmod +x /run.sh
CMD ["/run.sh"]

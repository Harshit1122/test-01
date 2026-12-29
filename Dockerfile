FROM nginx:alpine
COPY . /usr/share/nginx/html
RUN touch /run/nginx.pid && chown -R nginx:nginx /var/cache/nginx /run/nginx.pid
USER nginx
EXPOSE 80
CMD ["sh","-c","exec nginx -g 'daemon off;'"]

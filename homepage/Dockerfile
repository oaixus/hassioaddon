ARG BUILD_FROM=ghcr.io/gethomepage/homepage:latest
FROM ${BUILD_FROM}

# 安装 Nginx 用于处理 Ingress 路径重写
RUN apk add --no-cache nginx

# 复制配置文件与启动脚本
COPY nginx.conf /etc/nginx/nginx.conf
COPY run.sh /run.sh
RUN chmod a+x /run.sh

# 覆盖默认入口点，同时启动 Homepage 与 Nginx
ENTRYPOINT []
CMD ["/run.sh"]

# 使用适用于当前项目技术栈的轻量级官方镜像
FROM golang:1.22-alpine

# 全局设定工作目录为 /app
WORKDIR /app

# 将当前目录下的所有文件拷贝到容器的 /app 目录下
COPY . .

# 安装依赖并清理缓存，编译生成可执行文件
RUN go mod download && \
    go build -o server ./cmd/httpstub/main.go && \
    go clean -cache -modcache

# 设置必要的环境变量，确保服务绑定到 0.0.0.0 并指定默认配置
ENV MOCKS_FILE="/app/examples/hello_world.yml"
ENV GEN_CERTS="true"
ENV LISTEN_ADDR="0.0.0.0:8443"

# 暴露应用程序默认运行的端口
EXPOSE 8443

# 提供默认的启动命令，确保容器一启动就能跑起核心服务
CMD ["./server"]

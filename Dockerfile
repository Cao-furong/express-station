# 快递驿站包裹登记管理系统 —— 云端构建部署
# 仓库中只需两个文件：Dockerfile + project.zip（源码压缩包，约 0.4MB）
# 第一阶段：用 Maven 在云端编译打包；第二阶段：只保留 JRE 运行环境
FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /build
COPY project.zip /build/project.zip
RUN jar xf project.zip && cd backend && mvn -B -q -DskipTests package

FROM eclipse-temurin:17-jre

WORKDIR /app
COPY --from=build /build/backend/target/express-station-1.0.0.jar /app/app.jar

# 免费实例内存较小，限制堆大小，避免 OOM
ENV JAVA_TOOL_OPTIONS="-Xmx256m -XX:MaxMetaspaceSize=128m -Dfile.encoding=UTF-8"
ENV PORT=8888
EXPOSE 8888

ENTRYPOINT ["java", "-jar", "/app/app.jar"]

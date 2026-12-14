FROM eclipse-temurin:27-jre-alpine
ADD build/libs/raidalert-1.0.0.jar /
EXPOSE 8080
# Sized to fit a 256 MB machine. Override JDK_JAVA_OPTIONS at runtime to change the limits.
ENV JDK_JAVA_OPTIONS="-XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Xmx64m -Xss512k -XX:MaxMetaspaceSize=80m -XX:ReservedCodeCacheSize=32m -XX:MaxDirectMemorySize=16m -XX:+ExitOnOutOfMemoryError"
ENTRYPOINT ["java", "-jar", "/raidalert-1.0.0.jar"]

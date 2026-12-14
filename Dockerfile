FROM eclipse-temurin:27-jre-alpine
ADD build/libs/raidalert-1.0.0.jar /
EXPOSE 8080
# Sized for a 256 MB Fly machine, of which only ~210 MB is usable after the kernel's share
ENTRYPOINT ["java", \
  "-XX:+UseSerialGC", \
  "-XX:TieredStopAtLevel=1", \
  "-Xmx64m", \
  "-Xss512k", \
  "-XX:MaxMetaspaceSize=80m", \
  "-XX:ReservedCodeCacheSize=32m", \
  "-XX:MaxDirectMemorySize=16m", \
  "-XX:+ExitOnOutOfMemoryError", \
  "-jar", "/raidalert-1.0.0.jar"]

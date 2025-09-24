# Dockerfile para aplicación Java con JDK 12.0.2 y Tomcat 10
# Optimizado para despliegue en Coolify

# Etapa 1: Build - Usar Maven con JDK 12 para compilar la aplicación
FROM --platform=linux/amd64 maven:3.8.4-openjdk-11 as builder

# Instalar JDK 12.0.2 manualmente
RUN apt-get update && apt-get install -y wget && \
    wget -O /tmp/openjdk-12.0.2_linux-x64_bin.tar.gz \
    https://download.java.net/java/GA/jdk12.0.2/e482c34c86bd4bf8b56c0b35558996b9/10/GPL/openjdk-12.0.2_linux-x64_bin.tar.gz && \
    tar -xzf /tmp/openjdk-12.0.2_linux-x64_bin.tar.gz -C /opt/ && \
    rm /tmp/openjdk-12.0.2_linux-x64_bin.tar.gz

# Configurar JAVA_HOME para JDK 12.0.2
ENV JAVA_HOME=/opt/jdk-12.0.2
ENV PATH=$JAVA_HOME/bin:$PATH

# Verificar la versión de Java
RUN java -version

# Establecer directorio de trabajo
WORKDIR /app

# Copiar archivos de configuración de Maven
COPY pom.xml .

# Descargar dependencias (para aprovechar cache de Docker)
RUN mvn dependency:go-offline -B

# Copiar código fuente
COPY src ./src

# Compilar la aplicación
RUN mvn clean package -DskipTests

# Etapa 2: Runtime - Usar Tomcat 10 con JDK 12.0.2
FROM --platform=linux/amd64 ubuntu:20.04

# Evitar prompts interactivos durante la instalación
ENV DEBIAN_FRONTEND=noninteractive

# Instalar dependencias necesarias
RUN apt-get update && \
    apt-get install -y wget curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Instalar JDK 12.0.2
RUN wget -O /tmp/openjdk-12.0.2_linux-x64_bin.tar.gz \
    https://download.java.net/java/GA/jdk12.0.2/e482c34c86bd4bf8b56c0b35558996b9/10/GPL/openjdk-12.0.2_linux-x64_bin.tar.gz && \
    tar -xzf /tmp/openjdk-12.0.2_linux-x64_bin.tar.gz -C /opt/ && \
    rm /tmp/openjdk-12.0.2_linux-x64_bin.tar.gz

# Configurar JAVA_HOME
ENV JAVA_HOME=/opt/jdk-12.0.2
ENV PATH=$JAVA_HOME/bin:$PATH

# Instalar Tomcat 10
ENV TOMCAT_VERSION=10.1.15
RUN wget -O /tmp/apache-tomcat-${TOMCAT_VERSION}.tar.gz \
    https://archive.apache.org/dist/tomcat/tomcat-10/v${TOMCAT_VERSION}/bin/apache-tomcat-${TOMCAT_VERSION}.tar.gz && \
    tar -xzf /tmp/apache-tomcat-${TOMCAT_VERSION}.tar.gz -C /opt/ && \
    mv /opt/apache-tomcat-${TOMCAT_VERSION} /opt/tomcat && \
    rm /tmp/apache-tomcat-${TOMCAT_VERSION}.tar.gz

# Configurar variables de entorno para Tomcat
ENV CATALINA_HOME=/opt/tomcat
ENV CATALINA_BASE=/opt/tomcat
ENV PATH=$CATALINA_HOME/bin:$PATH

# Crear usuario para Tomcat (buena práctica de seguridad)
RUN groupadd -r tomcat && \
    useradd -r -g tomcat -d $CATALINA_HOME -s /bin/bash tomcat && \
    chown -R tomcat:tomcat $CATALINA_HOME && \
    chmod +x $CATALINA_HOME/bin/*.sh

# Configurar Tomcat para producción
RUN echo '<?xml version="1.0" encoding="UTF-8"?>' > $CATALINA_HOME/conf/server.xml && \
    echo '<Server port="8005" shutdown="SHUTDOWN">' >> $CATALINA_HOME/conf/server.xml && \
    echo '  <Listener className="org.apache.catalina.startup.VersionLoggerListener" />' >> $CATALINA_HOME/conf/server.xml && \
    echo '  <Listener className="org.apache.catalina.core.AprLifecycleListener" SSLEngine="on" />' >> $CATALINA_HOME/conf/server.xml && \
    echo '  <Listener className="org.apache.catalina.core.JreMemoryLeakPreventionListener" />' >> $CATALINA_HOME/conf/server.xml && \
    echo '  <Listener className="org.apache.catalina.mbeans.GlobalResourcesLifecycleListener" />' >> $CATALINA_HOME/conf/server.xml && \
    echo '  <Listener className="org.apache.catalina.core.ThreadLocalLeakPreventionListener" />' >> $CATALINA_HOME/conf/server.xml && \
    echo '  <GlobalNamingResources>' >> $CATALINA_HOME/conf/server.xml && \
    echo '    <Resource name="UserDatabase" auth="Container"' >> $CATALINA_HOME/conf/server.xml && \
    echo '              type="org.apache.catalina.UserDatabase"' >> $CATALINA_HOME/conf/server.xml && \
    echo '              description="User database that can be updated and saved"' >> $CATALINA_HOME/conf/server.xml && \
    echo '              factory="org.apache.catalina.users.MemoryUserDatabaseFactory"' >> $CATALINA_HOME/conf/server.xml && \
    echo '              pathname="conf/tomcat-users.xml" />' >> $CATALINA_HOME/conf/server.xml && \
    echo '  </GlobalNamingResources>' >> $CATALINA_HOME/conf/server.xml && \
    echo '  <Service name="Catalina">' >> $CATALINA_HOME/conf/server.xml && \
    echo '    <Connector port="8080" protocol="HTTP/1.1"' >> $CATALINA_HOME/conf/server.xml && \
    echo '               connectionTimeout="20000"' >> $CATALINA_HOME/conf/server.xml && \
    echo '               redirectPort="8443"' >> $CATALINA_HOME/conf/server.xml && \
    echo '               maxThreads="200"' >> $CATALINA_HOME/conf/server.xml && \
    echo '               minSpareThreads="10" />' >> $CATALINA_HOME/conf/server.xml && \
    echo '    <Engine name="Catalina" defaultHost="localhost">' >> $CATALINA_HOME/conf/server.xml && \
    echo '      <Realm className="org.apache.catalina.realm.LockOutRealm">' >> $CATALINA_HOME/conf/server.xml && \
    echo '        <Realm className="org.apache.catalina.realm.UserDatabaseRealm"' >> $CATALINA_HOME/conf/server.xml && \
    echo '               resourceName="UserDatabase"/>' >> $CATALINA_HOME/conf/server.xml && \
    echo '      </Realm>' >> $CATALINA_HOME/conf/server.xml && \
    echo '      <Host name="localhost" appBase="webapps"' >> $CATALINA_HOME/conf/server.xml && \
    echo '            unpackWARs="true" autoDeploy="true">' >> $CATALINA_HOME/conf/server.xml && \
    echo '        <Valve className="org.apache.catalina.valves.AccessLogValve" directory="logs"' >> $CATALINA_HOME/conf/server.xml && \
    echo '               prefix="localhost_access_log" suffix=".txt"' >> $CATALINA_HOME/conf/server.xml && \
    echo '               pattern="%h %l %u %t &quot;%r&quot; %s %b" />' >> $CATALINA_HOME/conf/server.xml && \
    echo '      </Host>' >> $CATALINA_HOME/conf/server.xml && \
    echo '    </Engine>' >> $CATALINA_HOME/conf/server.xml && \
    echo '  </Service>' >> $CATALINA_HOME/conf/server.xml && \
    echo '</Server>' >> $CATALINA_HOME/conf/server.xml

# Limpiar el directorio ROOT por defecto y copiar nuestra aplicación
RUN rm -rf $CATALINA_HOME/webapps/ROOT
COPY --from=builder /app/target/aplicacion-asociados.war $CATALINA_HOME/webapps/ROOT.war

# Configurar JVM para producción y escalabilidad
ENV JAVA_OPTS="-Djava.awt.headless=true -Dfile.encoding=UTF-8 -server -Xms512m -Xmx2048m -XX:NewSize=256m -XX:MaxNewSize=256m -XX:PermSize=256m -XX:MaxPermSize=256m -XX:+DisableExplicitGC"
ENV CATALINA_OPTS="-Dspring.profiles.active=production"

# Exponer puerto 8080
EXPOSE 8080

# Cambiar al usuario tomcat
USER tomcat

# Verificar versiones al iniciar
RUN java -version && \
    $CATALINA_HOME/bin/version.sh

# Comando para iniciar Tomcat
CMD ["catalina.sh", "run"]

# Healthcheck para Coolify
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD curl -f http://localhost:8080/ || exit 1

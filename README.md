# 🏢 Aplicación para Asociados

Aplicación web Java desarrollada para la gestión de asociados, optimizada para despliegue en **Coolify** con escalabilidad automática.

## 📋 Especificaciones Técnicas

- **Java**: JDK 12.0.2
- **Servidor**: Apache Tomcat 10.1.15
- **Framework**: Jakarta EE (Servlet API 5.0)
- **Build Tool**: Maven 3.8.4
- **Containerización**: Docker
- **Despliegue**: Coolify

## 🚀 Características

- ✅ Aplicación web responsive con interfaz moderna
- 👥 Gestión básica de asociados
- 📊 Dashboard con información del sistema
- 🔧 Configuración optimizada para producción
- 📈 Preparada para escalamiento automático
- 🏥 Health checks integrados
- 📝 Logging configurado

## 📁 Estructura del Proyecto

```
aplicacion-asociados/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/asociados/servlet/
│       │       ├── HomeServlet.java
│       │       └── AsociadosServlet.java
│       └── webapp/
│           └── WEB-INF/
│               └── web.xml
├── Dockerfile
├── docker-compose.yml
├── coolify.json
├── pom.xml
├── .dockerignore
└── README.md
```

## 🛠️ Desarrollo Local

### Prerrequisitos

- Docker y Docker Compose instalados
- Git (para clonar el repositorio)

### Ejecutar localmente

1. **Clonar el repositorio**:
   ```bash
   git clone <tu-repositorio>
   cd aplicacion-asociados
   ```

2. **Construir y ejecutar con Docker Compose**:
   ```bash
   docker-compose up --build
   ```

3. **Acceder a la aplicación**:
   - URL: http://localhost:8080
   - La aplicación estará disponible en el puerto 8080

### Compilar manualmente (opcional)

Si tienes Maven y JDK 12 instalados localmente:

```bash
mvn clean package
```

## 🚀 Despliegue en Coolify

### Opción 1: Despliegue desde Git

1. **Conectar repositorio en Coolify**:
   - Ir a tu instancia de Coolify
   - Crear nueva aplicación
   - Conectar con tu repositorio Git
   - Coolify detectará automáticamente el `Dockerfile`

2. **Configuración automática**:
   - Coolify leerá el archivo `coolify.json` para configuración
   - Puerto: 8080
   - Health check: `/`
   - Escalamiento automático habilitado

### Opción 2: Despliegue manual

1. **Construir imagen Docker**:
   ```bash
   docker build -t aplicacion-asociados .
   ```

2. **Subir a registry** (Docker Hub, etc.):
   ```bash
   docker tag aplicacion-asociados tu-usuario/aplicacion-asociados:latest
   docker push tu-usuario/aplicacion-asociados:latest
   ```

3. **Configurar en Coolify**:
   - Crear aplicación desde imagen Docker
   - Usar la imagen: `tu-usuario/aplicacion-asociados:latest`
   - Puerto: 8080

## ⚙️ Configuración de Escalamiento

La aplicación está configurada para escalamiento automático:

- **CPU mínimo**: 0.5 cores
- **CPU máximo**: 1.0 core
- **Memoria mínima**: 512MB
- **Memoria máxima**: 2GB
- **Réplicas**: 1-5 instancias
- **Trigger de escalamiento**: 70% CPU, 80% memoria

### Variables de Entorno

| Variable | Valor por Defecto | Descripción |
|----------|-------------------|-------------|
| `JAVA_OPTS` | `-Xms512m -Xmx2048m` | Configuración JVM |
| `CATALINA_OPTS` | `-Dspring.profiles.active=production` | Configuración Tomcat |

## 🔍 Monitoreo y Logs

### Health Check
- **Endpoint**: `http://localhost:8080/`
- **Intervalo**: 30 segundos
- **Timeout**: 10 segundos
- **Reintentos**: 3

### Logs
Los logs de Tomcat se almacenan en `/opt/tomcat/logs/` dentro del contenedor.

Para ver logs en tiempo real:
```bash
docker logs -f aplicacion-asociados
```

## 🧪 Testing

### Endpoints Disponibles

1. **Página Principal**: `/`
   - Dashboard con información del sistema
   - Estado de la aplicación

2. **Gestión de Asociados**: `/asociados`
   - Lista de asociados de ejemplo
   - Interfaz de gestión básica

### Verificar Funcionamiento

```bash
# Health check
curl http://localhost:8080/

# Verificar asociados
curl http://localhost:8080/asociados
```

## 🔧 Personalización

### Agregar Nuevos Servlets

1. Crear nueva clase en `src/main/java/com/asociados/servlet/`
2. Usar anotación `@WebServlet`
3. Extender `HttpServlet`
4. Recompilar con `mvn clean package`

### Modificar Configuración JVM

Editar las variables de entorno en:
- `Dockerfile` (línea ENV JAVA_OPTS)
- `docker-compose.yml` (sección environment)
- `coolify.json` (sección environment)

## 📞 Soporte

Para soporte técnico o preguntas sobre el despliegue:

1. Verificar logs de la aplicación
2. Revisar health checks en Coolify
3. Consultar documentación de Coolify
4. Contactar al equipo de desarrollo

## 🔄 Actualizaciones

Para actualizar la aplicación:

1. **Desarrollo local**: Hacer cambios y probar
2. **Commit y push**: Subir cambios al repositorio
3. **Coolify**: Automáticamente detectará cambios y redesplegará
4. **Verificación**: Confirmar que la aplicación funciona correctamente

---

**Nota**: Esta aplicación está optimizada para el hosting escalable según los requerimientos de la reunión del 8 de septiembre. El sistema permite aumentar recursos automáticamente según la demanda de uso.

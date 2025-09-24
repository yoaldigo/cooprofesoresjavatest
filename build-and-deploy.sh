#!/bin/bash

# Script para construir y desplegar la aplicación
# Uso: ./build-and-deploy.sh [local|coolify]

set -e

# Colores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Función para imprimir mensajes con color
print_message() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_header() {
    echo -e "${BLUE}================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}================================${NC}"
}

# Verificar que Docker está instalado
check_docker() {
    if ! command -v docker &> /dev/null; then
        print_error "Docker no está instalado. Por favor instala Docker primero."
        exit 1
    fi
    print_message "Docker encontrado: $(docker --version)"
}

# Construir la imagen Docker
build_image() {
    print_header "CONSTRUYENDO IMAGEN DOCKER"
    
    print_message "Limpiando imágenes anteriores..."
    docker rmi aplicacion-asociados:latest 2>/dev/null || true
    
    print_message "Construyendo nueva imagen..."
    docker build -t aplicacion-asociados:latest .
    
    print_message "Imagen construida exitosamente!"
    docker images | grep aplicacion-asociados
}

# Ejecutar localmente
run_local() {
    print_header "EJECUTANDO LOCALMENTE"
    
    print_message "Deteniendo contenedores existentes..."
    docker-compose down 2>/dev/null || true
    
    print_message "Iniciando aplicación..."
    docker-compose up -d
    
    print_message "Esperando que la aplicación esté lista..."
    sleep 30
    
    # Verificar que la aplicación está funcionando
    if curl -f http://localhost:8081/ > /dev/null 2>&1; then
        print_message "✅ Aplicación funcionando correctamente!"
        print_message "🌐 Accede a: http://localhost:8081"
        print_message "👥 Asociados: http://localhost:8081/asociados"
    else
        print_error "❌ La aplicación no responde. Verificando logs..."
        docker-compose logs
    fi
}

# Preparar para Coolify
prepare_coolify() {
    print_header "PREPARANDO PARA COOLIFY"
    
    print_message "Verificando archivos necesarios..."
    
    files=("Dockerfile" "coolify.json" "pom.xml" "src/main/java/com/asociados/servlet/HomeServlet.java")
    for file in "${files[@]}"; do
        if [[ -f "$file" ]]; then
            print_message "✅ $file encontrado"
        else
            print_error "❌ $file no encontrado"
            exit 1
        fi
    done
    
    print_message "📋 Instrucciones para Coolify:"
    echo ""
    echo "1. Sube este proyecto a tu repositorio Git"
    echo "2. En Coolify, crea una nueva aplicación"
    echo "3. Conecta con tu repositorio Git"
    echo "4. Coolify detectará automáticamente el Dockerfile"
    echo "5. La configuración se cargará desde coolify.json"
    echo ""
    print_message "🚀 Puerto de la aplicación: 8081"
    print_message "🏥 Health check: /"
    print_message "📈 Escalamiento automático: Habilitado"
}

# Función principal
main() {
    print_header "APLICACIÓN PARA ASOCIADOS - BUILD & DEPLOY"
    
    check_docker
    
    case "${1:-local}" in
        "local")
            build_image
            run_local
            ;;
        "coolify")
            build_image
            prepare_coolify
            ;;
        "build")
            build_image
            ;;
        *)
            print_error "Uso: $0 [local|coolify|build]"
            echo ""
            echo "Opciones:"
            echo "  local   - Construir y ejecutar localmente (por defecto)"
            echo "  coolify - Construir y preparar para Coolify"
            echo "  build   - Solo construir la imagen Docker"
            exit 1
            ;;
    esac
}

# Ejecutar función principal
main "$@"

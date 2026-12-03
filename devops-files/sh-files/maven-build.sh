
#!/usr/bin/env bash

set -Eeuo pipefail

# Validar que se haya recibido la ruta del proyecto.
if [[ $# -ne 1 ]]; then
    echo "ERROR: Debes indicar la ruta del proyecto Maven."
    echo "Uso: ./maven-build.sh <ruta-proyecto>"
    exit 1
fi

SOURCE_DIR="$1"

# Comprobar que existe el directorio.
if [[ ! -d "$SOURCE_DIR" ]]; then
    echo "ERROR: No existe el directorio: $SOURCE_DIR"
    exit 1
fi

# Resolver la ruta absoluta del proyecto.
SOURCE_DIR="$(cd "$SOURCE_DIR" && pwd)"

# Comprobar los archivos necesarios.
if [[ ! -f "$SOURCE_DIR/pom.xml" ]]; then
    echo "ERROR: No se encontró pom.xml"
    exit 1
fi

if [[ ! -x "$SOURCE_DIR/mvnw" ]]; then
    echo "ERROR: Maven Wrapper no existe o no tiene permisos de ejecución."
    exit 1
fi

echo "======================================"
echo " CENTRAL MAVEN BUILD"
echo "======================================"
echo "Source directory: $SOURCE_DIR"
echo "Build command: clean verify"
echo "======================================"

cd "$SOURCE_DIR"

# Ejecutar limpieza, compilación, pruebas y verificaciones.
./mvnw --verbose --batch-mode --no-transfer-progress clean verify

echo "======================================"
echo " MAVEN BUILD SUCCESSFUL"
echo "======================================"

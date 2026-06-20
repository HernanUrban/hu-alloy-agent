# Detener el script si ocurre algún error (Equivalente a set -e)
$ErrorActionPreference = "Stop"

# Nombre de la imagen
$IMAGE_NAME = "cbl-alloy-agent"

# Leer la versión desde el archivo VERSION
if (Test-Path "VERSION") {
    $VERSION = (Get-Content "VERSION").Trim()
} else {
    Write-Host "WARN! Archivo VERSION no encontrado. Se usa local" -ForegroundColor Yellow
    $VERSION = "local"
}

Write-Host "Construyendo imagen $IMAGE_NAME con versión: $VERSION"

# Build de la imagen Docker
docker build --platform linux/amd64 -t "${IMAGE_NAME}:${VERSION}" .

# (Opcional) Etiquetar también como 'latest'
docker tag "${IMAGE_NAME}:${VERSION}" "${IMAGE_NAME}:latest"

Write-Host "Imagen ${IMAGE_NAME}:${VERSION} construida exitosamente." -ForegroundColor Green
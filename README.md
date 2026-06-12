# TokTik

Proyecto para simular la aplicación **TikTok**, utilizando videos locales como fuente de contenido.

---

## ⚙️ Configuraciones realizadas en el proyecto.

### pubspec.yaml
#### Se habilitó el acceso a los videos locales agregando los assets:

```yaml
assets:
  - .env
```

#### Instalaron los siguientes paquetes.
  - go_router --> administrador de rutas
  - flutter_dotenv --> carga variables de entorno .env
  - dio --> manejo de peticiones Http
  - flutter_riverpod --> gestor de estado
  - card_swiper --> control de carrucel de fotos 
  - animate_do --> paquete de animaciones
  - intl --> Formateador


### Pasos adicionales para configurar el entorno
1. Copiar el .env.template y renombrarlo a .env
2. Cambiar las varaibles de entonro (The MOvieDB)

### The Movie DB

La fuente de datos se toman de API: [The Movie DB](https://developer.themoviedb.org/reference/movie-details)
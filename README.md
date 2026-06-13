# 🎬 365 Studio

**Estudio de producción de video con IA para creadores latinos.**

Flujo de trabajo completo para producir videos de alto impacto en español neutro latinoamericano — desde una idea hasta un MP4 listo para publicar, en menos de 15 minutos.

Desarrollado por la **Agencia Nanoboy** con Claude Code + Antigraviti.

---

## ¿Qué es esto?

Un kit de producción open source que combina:
- **HyperFrames** — renders cinematográficos desde HTML/CSS/GSAP
- **FFmpeg** — ingeniería de audio local, sin límites ni costos
- **GSAP** — animaciones fluidas y determinísticas
- **Estrategia SFX neurológica** — sonidos que anclan la atención sin que el espectador lo note

Todo documentado en español, para creadores que no tienen $89 para gastar en herramientas.

---

## 🛠️ Stack

| Herramienta | Uso | Costo |
|-------------|-----|-------|
| HyperFrames CLI | Renderizar composiciones HTML → MP4 | Gratis |
| FFmpeg | Ingeniería de audio y video | Gratis |
| GSAP | Animaciones en la composición | Gratis (CDN) |
| Whisper (local) | Transcripción para subtítulos | Gratis |
| Suno AI | Música de fondo para comerciales | Freemium |
| HeyGen | Avatares con voz en español | Freemium |

**Requisitos:** Node.js 22+, FFmpeg, Python 3.x

---

## 📁 Estructura del repo

```
365-studio/
├── templates/
│   └── podcast-youtube/        ← plantilla principal lista para usar
│       ├── index.html           ← composición 1920x1080, 3 columnas
│       └── assets/sfx/          ← 12 efectos de sonido incluidos
├── scripts/
│   ├── silence-video.bat        ← eliminar audio de video sin recodificar
│   ├── speed-voice.bat          ← acelerar locución preservando tono
│   └── make_video.py            ← quemar captions ASS con FFmpeg
├── css/
│   └── subtitles-glassmorphic.css  ← subtítulos estilo glassmorphism
├── docs/
│   ├── flujo-a-audio.md         ← ingeniería de audio local completa
│   ├── flujo-b-subtitulos.md    ← subtítulos dinámicos con highlighting
│   ├── sfx-strategy.md          ← estrategia neurológica de retención
│   └── hyperframes-rules.md     ← reglas críticas de HyperFrames
├── CLAUDE.md                    ← instrucciones para agente Claude Code
└── BRIEFING-ANTIGRAVITI.md      ← briefing para agente Antigraviti
```

---

## ⚡ Inicio rápido

```bash
# 1. Clonar el repo
git clone https://github.com/365diascollaboration-prog/365-studio
cd 365-studio/templates/podcast-youtube

# 2. Instalar HyperFrames
npm install

# 3. Editar la composición con tu video y textos
# Abre index.html y actualiza: título, video src, quote, CTA

# 4. Verificar
npx hyperframes lint

# 5. Renderizar
npx hyperframes render --quality high
# Output: renders/podcast-youtube_FECHA.mp4
```

---

## 🎞️ Flujo A — Ingeniería de Audio Local

Para usar video de HeyGen en inglés con tu voz en español sin perder calidad de píxeles.

### Paso 1 — Silenciar el video original
```bash
ffmpeg -y -i video_original.mp4 -an -vcodec copy video_mudo.mp4
```
`-an` elimina el audio. `-vcodec copy` no recodifica — calidad 100% preservada.

### Paso 2 — Acelerar la locución al tiempo exacto
```bash
ffmpeg -y -i "voz_cruda.wav" -filter:a "atempo=1.15" -vn -t 58.23 "voz_final.wav"
```
- `atempo=1.15` = 15% más rápido preservando el tono de voz
- `-t 58.23` = recorta exactamente al tiempo del video
- Para más del 15%: encadenar filtros `atempo=1.5,atempo=1.2`

### Paso 3 — Mezcla final en HyperFrames
Inyectar en `index.html`:
```html
<!-- Voz principal -->
<audio id="voz" class="clip"
  data-start="0" data-duration="58" data-track-index="2"
  src="assets/voz_final.wav"></audio>

<!-- Música de fondo al 12% -->
<audio id="musica" class="clip"
  data-start="0" data-duration="60" data-track-index="3"
  src="assets/musica.mp3"></audio>
```
Controlar volumen en JS:
```javascript
document.getElementById('musica').volume = 0.12;
```

---

## 🎨 Flujo B — Subtítulos Glassmórficos con Highlighting

### CSS base (ver `css/subtitles-glassmorphic.css`)
```css
.subtitles-container {
    position: absolute;
    bottom: 80px;
    left: 50%;
    transform: translateX(-50%);
    width: 1200px;
    min-height: 160px;
    background: rgba(0, 0, 0, 0.75);
    backdrop-filter: blur(15px);
    border: 1px solid rgba(255, 255, 255, 0.15);
    border-radius: 24px;
    padding: 30px 50px;
    text-align: center;
}

.subtitle-text {
    font-size: 40px;
    font-weight: 600;
    color: #ffffff;
    line-height: 1.4;
}

.highlight {
    color: #F5C00A; /* Amarillo comercial de alto contraste */
    font-weight: 800;
}
```

### Pronunciación fonética para IA
Las marcas con números se leen mal. Solución:
```html
<!-- Visible para el espectador -->
www.gerent<span>365</span>.com

<!-- En el transcript para la IA -->
"gerente tres sesenta y cinco punto com"
```

### Badge promocional con GSAP
```javascript
tl.from('#badge-promo', {
  opacity: 0,
  scale: 0.7,
  duration: 0.5,
  ease: 'back.out(1.7)'
}, 32.5); // aparece cuando la voz menciona el precio
```

---

## 🔊 Estrategia SFX Neurológica

15 sonidos colocados en los momentos exactos donde el cerebro se desconecta.
Volúmenes entre **0.20–0.35** — subconscientes, no invasivos.

| Tiempo | Archivo | Propósito neurológico |
|--------|---------|----------------------|
| 0s | descent.mp3 (0.35) | Engancha el subconsciente en frame 1 |
| 1s | notify.mp3 (0.30) | Dopamina de inicio |
| 5s | glitch.mp3 (0.20) | Refuerza identidad tech |
| 8.5s | stab.mp3 (0.28) | Cierra el intro |
| **30s** | snap.mp3 (0.32) | **1er punto crítico de abandono** |
| 60s | ping.mp3 (0.28) | Reorienta en marca 1 min |
| 90s | swoosh.mp3 (0.22) | Mantiene ritmo |
| **120s** | boom.mp3 (0.30) | **Impacto visceral midpoint** |
| 150s | nexawave.mp3 (0.22) | Sci-fi, refuerza aesthetic |
| **180s** | snap.mp3 (0.32) | **2do punto crítico de abandono** |
| 210s | ding.mp3 (0.28) | Ancla antes del final |
| 240s | choir.mp3 (0.30) | Recompensa emocional |
| 265s | boom.mp3 (0.32) | Clímax del tramo final |
| 288s | swoosh.mp3 (0.22) | Cierre cinematográfico |

Para videos más cortos: ajustar proporcionalmente.
Fórmula de repeats GSAP: `Math.floor(TOTAL_DUR / (cycleDur * 2)) - 1`

---

## 🧠 Reglas críticas de HyperFrames

1. Todo elemento con timing → `class="clip"` + `data-start` + `data-duration` + `data-track-index`
2. Track indexes únicos en toda la composición — nunca repetir
3. Video siempre `muted` + `data-has-audio="true"` (el framework maneja su audio)
4. Timelines registrados en `window.__timelines`:
   ```javascript
   window.__timelines = window.__timelines || {};
   window.__timelines['main'] = gsap.timeline({ paused: true });
   ```
5. Sin `Date.now()`, `Math.random()` ni fetch — todo determinístico
6. `src` directo en la etiqueta — nunca nodos hijos `<source>`
7. **Siempre** `npx hyperframes lint` antes de renderizar
8. Dos tweens en la misma propiedad del mismo elemento → `overwrite: 'auto'`

---

## ⚠️ Errores conocidos y soluciones

| Error | Causa | Solución |
|-------|-------|----------|
| HeyGen rechaza el archivo | Supera 32 MB o filtro de seguridad facial | Mezcla local con FFmpeg (Flujo A) |
| Voz "encimada" al final | Audio más largo que el video | `-t` exacto en FFmpeg |
| IA lee "365" como "tres sesenta y cinco" mal | Texto literal vs. pronunciación | Encoding fonético dual |
| Render falla en Puppeteer | Lint errors sin corregir | `npx hyperframes lint` primero |
| Animación salta | Dos tweens en misma propiedad | `overwrite: 'auto'` |

---

## 🤖 Para agentes de IA

Este repo incluye dos archivos de contexto:
- **`CLAUDE.md`** — Claude Code lo lee automáticamente al abrir la carpeta
- **`BRIEFING-ANTIGRAVITI.md`** — Pegar al inicio de cada sesión en Antigraviti

Con estos archivos, el agente llega al contexto completo sin explicaciones.

---

## 🌎 Creado por

**365 Dias Collaboration**
- YouTube: [@365diascollaboration](https://youtube.com/@365diascollaboration)
- GitHub: [365diascollaboration-prog](https://github.com/365diascollaboration-prog)

**Producido con:** Claude Code (Anthropic) + Antigraviti

---

## 📄 Licencia

MIT — Úsalo, modifícalo, compártelo. Solo dale crédito al proyecto.

## Compatibilidad

Probado en Windows 10 y Windows 11 con Node.js 22+.

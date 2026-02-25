# RadioBOSS Mañanera Auto 🇲🇽

Sistema automático para retransmitir la **conferencia mañanera de Claudia Sheinbaum** en RadioBOSS usando yt-dlp.

## 🚀 Instalación rápida

1. **Descarga este repositorio:**
   - Clic en el botón verde "Code" → "Download ZIP"
   - Descomprime en cualquier carpeta

2. **Ejecuta el instalador:**
   - Haz doble clic en `instalar.bat`
   - Espera a que descargue yt-dlp y copie los archivos a `C:\yt`

3. **Prueba que funciona:**
   - Ejecuta `C:\yt\obtener_mananera.bat`
   - Se creará el archivo `C:\yt\mananera_url.txt` con la URL del stream

## 📺 Configuración en RadioBOSS

### Evento 1: Actualizar URL (06:50 AM)

1. Abre RadioBOSS → **Programador de eventos**
2. Clic en **Agregar**
3. Configura:
   - **Hora:** 06:50 a.m.
   - **Días:** Lunes a Viernes
   - **Comando:** `run C:\yt\obtener_mananera.bat`
4. Guardar

### Evento 2: Iniciar transmisión (06:58 AM)

1. **Agregar** nuevo evento
2. Configura:
   - **Hora:** 06:58 a.m.
   - **Días:** Lunes a Viernes
   - **Tipo:** Retransmisión → Iniciar retransmisión
   - **URL:** `{filetext:C:\yt\mananera_url.txt}`
3. Guardar

### Evento 3: Detener transmisión (09:30 AM)

1. **Agregar** nuevo evento
2. Configura:
   - **Hora:** 09:30 a.m. (o cuando termine)
   - **Días:** Lunes a Viernes
   - **Tipo:** Retransmisión → Detener retransmisión
3. Guardar

## ⚙️ Cómo funciona

1. **yt-dlp** extrae la URL real del stream de YouTube del canal [@gobiernodemexico](https://www.youtube.com/@gobiernodemexico/streams)
2. La URL se guarda en `mananera_url.txt`
3. RadioBOSS lee ese archivo y retransmite el audio automáticamente
4. Cuando termina, vuelve a tu programación normal

## 🛠️ Solución de problemas

### "No se encuentra yt-dlp.exe"
- Vuelve a ejecutar `instalar.bat`
- Verifica que existe `C:\yt\yt-dlp.exe`

### "No se obtiene la URL"
- Asegúrate de tener conexión a internet
- El canal debe estar transmitiendo en vivo
- Ejecuta manualmente: `C:\yt\obtener_mananera.bat`

### "RadioBOSS no reproduce el stream"
- Verifica que `C:\yt\mananera_url.txt` contenga una URL válida
- La URL expira después de unas horas (por eso se actualiza cada día)
- Prueba copiar la URL y reproducirla manualmente en RadioBOSS (Playlist → Add URL)

## 📝 Notas

- La mañanera se transmite de **lunes a viernes** aproximadamente de 07:00 a 09:00 AM (hora de México)
- Las URLs de YouTube expiran, por eso el script se ejecuta cada día
- Puedes ajustar los horarios según tu zona horaria

## 📜 Licencia

**yuju** - Uso libre para estaciones de radio y medios de comunicación.

---

**Desarrollado para Estacionkusmedios** 🎧

Canal oficial: [Gobierno de México - YouTube](https://www.youtube.com/@gobiernodemexico/streams)
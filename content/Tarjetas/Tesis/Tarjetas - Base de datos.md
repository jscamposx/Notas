---
tags: [tarjetas]
fuente: "[[Base de Datos]]"
---
#flashcards/tesis/base-de-datos

# Tarjetas: Modelo de base de datos

Fuente: [[Base de Datos]]

¿En qué formato está escrito el modelo de datos y para qué herramienta?::DBML, para dbdiagram.io.

Motor de base de datos objetivo del modelo::MySQL 8 / MariaDB 10.11 (en el hub de la fase 2 se plantea SQLite).

¿Cuál es la idea central del "modelo dinámico"?::Tipos, categorías, estados y motivos no están en el esquema: son datos que una persona o un modelo agrega sin cambiar la estructura.

Los cuatro mecanismos dinámicos del modelo
?
1. Catálogos (`catalogos` + `catalogo_valores`).
2. Modelos de dispositivo con capacidades.
3. Campos personalizados.
4. Modelos de IA que proponen valores.

¿Cómo se agrega un valor nuevo a una lista del sistema?::Con un INSERT en `catalogo_valores`.

¿Qué significa `es_sistema = true` en un valor de catálogo?::Lo usa la lógica del código: no se borra, pero se puede renombrar.

¿Para qué sirven las capacidades de un modelo de dispositivo?::Dicen qué mide o hace el aparato (temperatura, encendido, flujo); al registrarlo ya se sabe qué guardar.

¿Cómo se agregan campos nuevos a una tabla sin `ALTER TABLE`?::Con campos personalizados (`campos_personalizados` + `valores_campo`).

¿Qué pasa si un modelo de IA propone un valor con confianza baja?::Queda con `aprobado = false` hasta que una persona lo acepte; todo queda registrado en `inferencias`.

¿Cuántos enums tiene el modelo y por qué tan pocos?::7, solo para lo que el código necesita fijo; lo demás son catálogos.

Los 7 enums del modelo::`origen_registro`, `tipo_valor`, `sentido`, `estado_proceso`, `direccion_sync`, `politica_conflicto` y `operacion_sync`.

Valores de `origen_registro`::manual, modelo, sistema y dispositivo.

¿Cómo se representan severidad, sensibilidad y vulnerabilidades?::Con escalas numéricas: severidad y nivel de 1 a 5, sensibilidad de 1 a 3 y CVSS de 0 a 10.

¿Cómo se representan los días de la semana?::Con números ISO (1 = lunes).

¿Cómo se garantiza que un valor pertenezca al catálogo correcto?::Un trigger BEFORE INSERT/UPDATE valida que sea de ese catálogo, esté activo y aprobado.

¿Qué significa que la sincronización sea *local-first*?::El hub es la fuente principal y la casa funciona sin internet; los cambios se suben a la nube después.

¿Cómo se encolan los cambios para la nube?::Un trigger por tabla los encola en `sincronizacion_nube` y un proceso en segundo plano los sube y reintenta.

Regla de conflictos de sincronización::Gana el cambio más reciente según `actualizado_en`, salvo que la política de la tabla diga otra cosa.

¿Qué datos suben a la nube y cuáles se quedan en el hub?::Las lecturas crudas se quedan; suben `consumos_periodo` (resumen por hora) y `estado_dispositivos`.

¿Qué es `estado_dispositivos` como "gemelo digital"?::La app escribe `valor_deseado` desde fuera y el hub lo aplica al aparato.

¿Qué datos nunca salen de la casa?::Biométricos, contraseñas, tokens, salud y capacidades marcadas como sensibles.

Valores iniciales del catálogo `modo_hogar`::en_casa, fuera_de_casa, dormido y vacaciones.

Valores iniciales de `tipo_red`::principal, iot e invitados.

Ejemplos de tipos de evento iniciales::fuga_agua, consumo_anomalo, nivel_bajo, movimiento, rostro_desconocido, humo, gas, stock_bajo, caducidad_proxima, presupuesto_excedido.

Modelos de IA iniciales del sistema::Detector de personas, reconocimiento facial, detector de fugas, desagregación de energía, clasificador de gastos, OCR de documentos, clasificador de contenido web y recomendador de recetas.

¿Cuántos módulos tiene el modelo, además del núcleo?::15 (m01 Energía a m15 Documentos), más `m00_nucleo` y `m00_dinamico`.

Tablas del módulo de control parental (m05)::`perfiles_control`, `horarios_internet`, `reglas_filtrado`, `actividad_internet` y `solicitudes_tiempo`.

Tablas para tarifas de servicios (m01)::`recursos`, `tarifas`, `tarifa_rangos`, `consumos_periodo` y `metas_consumo`.

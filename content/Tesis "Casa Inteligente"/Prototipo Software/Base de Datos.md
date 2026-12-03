// =====================================================================
//  CASA INTELIGENTE - Modelo de base de datos dinámico
//  Formato DBML para dbdiagram.io: copiar todo y pegar en el editor.
//  Motor objetivo: MySQL 8 / MariaDB 10.11 (en dbdiagram: Export > MySQL)
//
//  Base:     m00_nucleo · m00_dinamico (catálogos, capacidades,
//            campos personalizados y modelos de IA)
//  Módulos:  m01 Energía · m02 Agua · m03 Comida · m04 Dinero
//            m05 Control parental · m06 Seguridad · m07 Transporte
//            m08 Educación · m09 Comunicación · m10 Limpieza
//            m11 Actualizaciones · m12 Factor humano · m13 Mascotas
//            m14 Inventario del hogar · m15 Documentos
// =====================================================================

Project casa_inteligente {
  database_type: 'MySQL'
  Note: '''
# Casa inteligente: modelo dinámico

Los tipos, categorías, estados y motivos no están escritos en el esquema: son datos. Los agrega una persona desde la app o los propone un modelo, sin cambiar la estructura de la base de datos.

## Cuatro mecanismos dinámicos
1. Catálogos (catalogos + catalogo_valores): todas las listas del sistema. Un valor nuevo es un INSERT. Los valores con es_sistema = true son los que usa la lógica (por ejemplo motivo_movimiento.compra): no se borran, pero la persona puede renombrarlos.
2. Modelos de dispositivo con capacidades: el modelo trae lo que el aparato mide o hace (temperatura, encendido, flujo). Al registrar un aparato de ese modelo ya se sabe qué guardar. Para aparatos caseros, la persona agrega capacidades a mano en dispositivo_capacidades.
3. Campos personalizados: la persona agrega campos a cualquier tabla (color de la mascota, temperatura preferida, número de póliza) sin ALTER TABLE.
4. Modelos de IA: proponen valores de catálogo, tipos de evento, categorías de gasto, tipos de documento, automatizaciones y lecturas estimadas, con origen = modelo. Si su confianza no llega al umbral del modelo, quedan con aprobado = false hasta que alguien los acepte. Cada predicción y la respuesta de la persona quedan en inferencias.

## Enums: solo 7, para lo que el código necesita fijo
origen_registro, tipo_valor, sentido, estado_proceso, direccion_sync, politica_conflicto, operacion_sync.
Lo que antes era bajo/medio/alto ahora es una escala numérica: severidad y nivel de 1 a 5, sensibilidad de 1 a 3, vulnerabilidades con CVSS de 0 a 10. Los días de la semana son números ISO (1 = lunes).

## Integridad de los catálogos
La nota de cada columna que apunta a catalogo_valores dice a qué catálogo pertenece. Un trigger BEFORE INSERT/UPDATE valida que el valor sea de ese catálogo, esté activo y esté aprobado.

## Sincronización (local-first)
- El hub es la fuente principal; la casa funciona sin internet.
- La nota de cada tabla dice su política: subida, bajada, bidireccional o local.
- Un trigger por tabla encola el cambio en sincronizacion_nube; un proceso en segundo plano lo sube y reintenta.
- Conflictos: gana el cambio más reciente según actualizado_en, salvo que la política diga otra cosa.
- Las lecturas crudas se quedan en el hub. Suben consumos_periodo (resumen por hora) y estado_dispositivos (gemelo digital: la app escribe valor_deseado desde fuera y el hub lo aplica).
- Biométricos, contraseñas, tokens, salud y capacidades marcadas es_sensible nunca salen de la casa.

## Catálogos iniciales (ejemplos; la persona o un modelo agregan más)
- modo_hogar: en_casa, fuera_de_casa, dormido, vacaciones
- tipo_zona: recamara, cocina, bano, sala, cochera, jardin
- tipo_red: principal, iot, invitados
- tipo_dispositivo: camara, cerradura, sensor_movimiento, medidor_energia, enchufe_inteligente, sensor_flujo, valvula, termostato, robot_limpieza, comedero, celular, hub
- tecnologia_conexion: wifi, ethernet, zigbee, zwave, thread, bluetooth
- estado_dispositivo: activo, inactivo, desconectado, error, mantenimiento
- autoridad: policia, bomberos, ambulancia, proteccion_civil
- tipo_automatizacion: regla, rutina, escena
- tipo_accion: fijar_valor, notificar, anunciar, cambiar_modo
- magnitud: energia, potencia, volumen, masa, temperatura, tiempo, porcentaje, cantidad
- tipo_modelo_ia: vision, deteccion_anomalias, ocr, prediccion, clasificacion, recomendacion
- tipo_deposito: tinaco, cisterna, captacion_lluvia, agua_gris
- motivo_omision_riego: lluvia_pronosticada, humedad_suficiente, deposito_vacio
- tiempo_comida: desayuno, comida, cena, colacion
- estado_plan_comida: planeada, preparada, omitida
- tipo_restriccion: alergia, intolerancia, dieta
- alergeno: cacahuate, lactosa, gluten, mariscos, huevo, carne
- tipo_cuenta: debito, credito, ahorro, efectivo
- frecuencia: semanal, quincenal, mensual, bimestral, anual
- estado_pago: pendiente, pagado, vencido
- nivel_filtro: estricto, moderado, sin_filtro
- tipo_restriccion_internet: bloqueo_total, solo_educativo, sin_redes_sociales
- categoria_contenido: educativo, redes_sociales, videojuegos, video, apuestas, adultos
- tipo_biometrico: rostro, huella, voz, apariencia_mascota
- tipo_credencial: pin, tarjeta_nfc, codigo_temporal
- metodo_acceso: pin, tarjeta, rostro, huella, app, llave_fisica
- canal_reporte: llamada_automatica, sms, app_seguridad
- tipo_integracion: banco, clima, supermercado, plataforma_escolar
- tipo_vehiculo: auto, camioneta, motocicleta, bicicleta
- tipo_combustible: gasolina, diesel, electrico, hibrido
- modo_transporte: vehiculo_propio, transporte_publico, taxi_app, caminando, transporte_escolar
- proposito_viaje: trabajo, escuela, compras, salud, recreacion
- tipo_institucion: guarderia, escuela, universidad, academia, plataforma_en_linea
- nivel_educativo: preescolar, primaria, secundaria, preparatoria, licenciatura
- estado_tarea: pendiente, en_progreso, entregada, calificada
- canal_notificacion: push, sms, email, bocina, pantalla
- tipo_mensaje: mensaje, anuncio, recordatorio, intercomunicador
- metodo_limpieza: manual, robot, servicio_externo
- tipo_necesidad: movilidad_reducida, discapacidad_visual, discapacidad_auditiva, adulto_mayor
- motivo_intervencion: incomodidad, error_del_sistema, cambio_de_planes
- parentesco: madre, padre, hijo, abuelo, vecino
- especie: perro, gato, ave, pez
- raza: labrador y chihuahua (padre perro), siames (padre gato)
- tipo_atencion_mascota: vacuna, desparasitacion, consulta, cirugia
- categoria_articulo: alimento con hijos lacteos y frutas, limpieza, higiene, medicamento, alimento_mascota
- motivo_movimiento: compra, consumo, receta, limpieza, alimentacion_mascota, medicamento, caducado, desperdicio, ajuste
- categoria_bien: electrodomestico, electronico, mueble, herramienta
- estado_bien: en_uso, en_reparacion, guardado, dado_de_baja
- tipo_mantenimiento: preventivo, correctivo, verificacion
- etiqueta_documento: fiscal, escolar, medico, urgente

## Tablas dinámicas con datos iniciales
- tipos_evento: fuga_agua, consumo_anomalo, nivel_bajo, movimiento, rostro_desconocido, persona_llega, persona_sale, humo, gas, stock_bajo, caducidad_proxima, documento_por_vencer, dispositivo_desconectado, toma_omitida, presupuesto_excedido
- capacidades: encendido, brillo, temperatura, temperatura_objetivo, humedad, humedad_suelo, potencia, energia, energia_generada, flujo, volumen, nivel, apertura, bloqueo, movimiento, bateria, calidad_aire, peso, pasos (sensible), frecuencia_cardiaca (sensible)
- recursos: energia, energia_solar, agua_potable, agua_lluvia, gas, internet, gasolina
- unidades: kwh, w, l, m3, ml, g, kg, celsius, pct, min, km, gb, taza
- modelos_ia: detector_personas, reconocimiento_facial, detector_fugas, desagregacion_energia, clasificador_gastos, ocr_documentos, clasificador_contenido_web, recomendador_recetas
'''
}

// =====================================================================
// ENUMS COMPARTIDOS (los de sincronización están en m09)
// =====================================================================

Enum origen_registro {
  manual
  modelo
  sistema
  dispositivo
}

Enum tipo_valor {
  numero
  texto
  booleano
  fecha
  lista
}

Enum sentido {
  entrada
  salida
}

Enum estado_proceso {
  pendiente
  en_proceso
  completado
  fallido
  cancelado
}

// =====================================================================
// m00 NÚCLEO: hogar, personas, permisos, espacios, red, dispositivos,
//    lecturas, eventos, alertas y automatizaciones
// =====================================================================

Table hogar [headercolor: #393b79] {
  id_hogar int [pk, increment]
  uuid_hogar char(36) [not null, unique, note: 'Identificador global de la casa en la nube']
  nombre varchar(100) [not null]
  direccion varchar(255)
  codigo_postal varchar(10)
  zona_horaria varchar(50) [not null, default: 'America/Mexico_City']
  id_modo_actual int [ref: > catalogo_valores.id_valor, note: 'Catálogo: modo_hogar']
  creado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Una sola fila por hub. Sync: bidireccional (mas_reciente)'
}

Table historial_modos [headercolor: #393b79] {
  id_cambio bigint [pk, increment]
  id_modo_anterior int [ref: > catalogo_valores.id_valor, note: 'Catálogo: modo_hogar']
  id_modo_nuevo int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: modo_hogar']
  origen origen_registro [not null]
  id_usuario int [ref: > usuarios.id_usuario]
  id_automatizacion int [ref: > automatizaciones.id_automatizacion, note: 'Si lo cambió una automatización']
  fecha datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: subida'
}

Table modulos [headercolor: #393b79] {
  id_modulo tinyint [pk, increment]
  codigo varchar(30) [not null, unique]
  nombre varchar(60) [not null]
  activo boolean [not null, default: true, note: 'Una casa sin mascotas apaga ese módulo']
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Los 15 módulos y el núcleo. Sync: bidireccional (mas_reciente)'
}

Table roles [headercolor: #393b79] {
  id_rol tinyint [pk, increment]
  nombre varchar(40) [not null, unique, note: 'admin, adulto, menor, invitado... y los que cree la familia']
  descripcion varchar(255)
  es_sistema boolean [not null, default: false]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table permisos [headercolor: #393b79] {
  id_permiso smallint [pk, increment]
  id_modulo tinyint [not null, ref: > modulos.id_modulo]
  codigo varchar(40) [not null, note: 'ver, editar, administrar, aprobar_actualizacion...']
  descripcion varchar(255)
  indexes {
    (id_modulo, codigo) [unique, name: 'uq_permiso_modulo_codigo']
  }
  Note: 'Los trae el software: cada función nueva agrega su permiso. Sync: bajada'
}

Table rol_permisos [headercolor: #393b79] {
  id_rol tinyint [not null]
  id_permiso smallint [not null]
  indexes {
    (id_rol, id_permiso) [pk]
  }
  Note: 'Sync: bidireccional (gana_hub)'
}

Table usuarios [headercolor: #393b79] {
  id_usuario int [pk, increment]
  nombre varchar(60) [not null]
  apellidos varchar(100)
  id_rol tinyint [not null, ref: > roles.id_rol]
  fecha_nacimiento date
  email varchar(150) [unique]
  telefono varchar(20)
  rfc varchar(13)
  foto_url varchar(255)
  en_casa boolean [not null, default: false, note: 'Lo actualizan los eventos persona_llega y persona_sale']
  ultima_presencia datetime
  activo boolean [not null, default: true]
  creado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sus preferencias (temperatura, hora de dormir, tamaño de letra) son campos personalizados de esta tabla. Sync: bidireccional (mas_reciente)'
}

Table credenciales_usuario [headercolor: #393b79] {
  id_usuario int [pk]
  password_hash varchar(255) [not null]
  mfa_habilitado boolean [not null, default: false]
  mfa_secreto_cifrado varbinary(255)
  intentos_fallidos tinyint [not null, default: 0]
  bloqueado_hasta datetime
  ultimo_login datetime
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: local'
}

Table zonas [headercolor: #393b79] {
  id_zona int [pk, increment]
  nombre varchar(50) [not null]
  id_tipo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_zona']
  id_zona_padre int [ref: > zonas.id_zona, note: 'Planta alta > Recámara 1']
  es_exterior boolean [not null, default: false]
  superficie_m2 decimal(7,2)
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table redes_wifi [headercolor: #393b79] {
  id_red tinyint [pk, increment]
  ssid varchar(32) [not null]
  id_tipo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_red']
  vlan_id smallint
  aislada boolean [not null, default: false]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Segmentación: IoT e invitados separados de la red principal. Sync: bidireccional (gana_hub)'
}

Table modelos_dispositivo [headercolor: #393b79] {
  id_modelo int [pk, increment]
  fabricante varchar(100) [not null]
  modelo varchar(100) [not null]
  id_tipo int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_dispositivo']
  id_tecnologia int [ref: > catalogo_valores.id_valor, note: 'Catálogo: tecnologia_conexion']
  compatible_matter boolean [not null, default: false]
  soporta_ota boolean [not null, default: true]
  es_critico boolean [not null, default: false, note: 'Valor por defecto para sus aparatos']
  origen origen_registro [not null, default: 'sistema', note: 'sistema = catálogo del fabricante; manual = aparato casero']
  id_usuario_creador int [ref: > usuarios.id_usuario]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (fabricante, modelo) [unique, name: 'uq_modelo_fabricante']
  }
  Note: 'Plantilla: define qué capacidades tiene cada aparato de este modelo. Sync: bidireccional (mas_reciente)'
}

Table modelo_capacidades [headercolor: #393b79] {
  id_modelo int [not null]
  id_capacidad smallint [not null, ref: > capacidades.id_capacidad]
  intervalo_reporte_seg int [note: 'Cada cuánto manda lecturas']
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_modelo, id_capacidad) [pk]
  }
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table dispositivos [headercolor: #393b79] {
  id_dispositivo int [pk, increment]
  nombre varchar(100) [not null]
  id_modelo int [ref: > modelos_dispositivo.id_modelo, note: 'NULL en celulares, tablets o aparatos caseros']
  id_tipo int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_dispositivo']
  id_zona int [ref: > zonas.id_zona]
  id_red tinyint [ref: > redes_wifi.id_red]
  id_usuario_propietario int [ref: > usuarios.id_usuario, note: 'Le aplica el perfil de control parental de su dueño']
  id_recurso smallint [ref: > recursos.id_recurso, note: 'Si es medidor: qué recurso mide']
  mac_address char(17) [unique]
  ip_local varchar(45)
  numero_serie varchar(100)
  id_version_actual int [ref: > versiones_firmware.id_version]
  actualizacion_automatica boolean [not null, default: true]
  es_critico boolean [not null, default: false, note: 'Se actualiza de uno en uno']
  id_estado int [ref: > catalogo_valores.id_valor, note: 'Catálogo: estado_dispositivo']
  ultima_comunicacion datetime
  fecha_instalacion date
  creado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sus capacidades son las de su modelo más las de dispositivo_capacidades. Sync: bidireccional (mas_reciente)'
}

Table dispositivo_capacidades [headercolor: #393b79] {
  id_dispositivo int [not null]
  id_capacidad smallint [not null, ref: > capacidades.id_capacidad]
  intervalo_reporte_seg int
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_dispositivo, id_capacidad) [pk]
  }
  Note: 'Capacidades que la persona agrega a mano: sensor casero o función extra. Sync: bidireccional (mas_reciente)'
}

Table estado_dispositivos [headercolor: #393b79] {
  id_dispositivo int [not null]
  id_capacidad smallint [not null, ref: > capacidades.id_capacidad]
  valor_reportado decimal(14,4) [note: 'Lo que el aparato dice que tiene']
  valor_deseado decimal(14,4) [note: 'Lo que pidió la app o una automatización']
  id_valor_reportado int [ref: > catalogo_valores.id_valor, note: 'Catálogo: cualquiera (capacidades tipo lista)']
  id_valor_deseado int [ref: > catalogo_valores.id_valor, note: 'Catálogo: cualquiera (capacidades tipo lista)']
  reportado_en datetime
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_dispositivo, id_capacidad) [pk]
  }
  Note: 'Gemelo digital: desde fuera de casa la app escribe valor_deseado, se sincroniza y el hub lo aplica. Sync: bidireccional (mas_reciente)'
}

Table lecturas [headercolor: #393b79] {
  id_lectura bigint [pk, increment]
  id_dispositivo int [ref: > dispositivos.id_dispositivo]
  id_usuario int [ref: > usuarios.id_usuario, note: 'Lecturas personales capturadas a mano: peso, estado de ánimo']
  id_capacidad smallint [not null, ref: > capacidades.id_capacidad]
  valor decimal(14,4) [note: 'Capacidades tipo numero o booleano (0 o 1)']
  id_valor int [ref: > catalogo_valores.id_valor, note: 'Catálogo: cualquiera (capacidades tipo lista)']
  texto varchar(255) [note: 'Capacidades tipo texto']
  origen origen_registro [not null, default: 'dispositivo', note: 'modelo = valor estimado, por ejemplo el consumo de un aparato sin medidor']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  fecha datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_dispositivo, id_capacidad, fecha) [name: 'idx_lecturas_disp_cap_fecha']
  }
  Note: 'Una sola tabla para cualquier medición: luz, agua, temperatura, batería, pasos. Una capacidad nueva no necesita tabla nueva. CHECK: id_dispositivo o id_usuario. Sync: local (sube el resumen en consumos_periodo)'
}

Table tipos_evento [headercolor: #393b79] {
  id_tipo_evento smallint [pk, increment]
  codigo varchar(60) [not null, unique, note: 'fuga_agua, rostro_desconocido, stock_bajo, persona_llega...']
  nombre varchar(100) [not null]
  id_modulo tinyint [not null, ref: > modulos.id_modulo]
  nivel_base tinyint [not null, default: 2, note: '1 informativo ... 5 emergencia']
  genera_alerta boolean [not null, default: true]
  ignorar_si_identificado boolean [not null, default: false, note: 'No alertar si se reconoció a alguien de la casa o a la mascota']
  reporta_autoridad boolean [not null, default: false]
  id_autoridad int [ref: > catalogo_valores.id_valor, note: 'Catálogo: autoridad']
  segundos_para_cancelar smallint [note: 'Ventana para cancelar un falso positivo antes de reportar']
  es_sistema boolean [not null, default: false]
  activo boolean [not null, default: true]
  origen origen_registro [not null, default: 'manual']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia, note: 'Un modelo puede descubrir un tipo nuevo, por ejemplo paquete_entregado']
  aprobado boolean [not null, default: true]
  id_usuario_creador int [ref: > usuarios.id_usuario]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Cómo reacciona la casa a cada tipo de evento: es dato, no código. Sync: bidireccional (mas_reciente)'
}

Table eventos [headercolor: #393b79] {
  id_evento bigint [pk, increment]
  id_tipo_evento smallint [not null, ref: > tipos_evento.id_tipo_evento]
  id_dispositivo int [ref: > dispositivos.id_dispositivo]
  id_zona int [ref: > zonas.id_zona]
  nivel tinyint [not null, note: '1 a 5; parte de tipos_evento.nivel_base']
  confianza decimal(5,4) [note: 'Si lo detectó un modelo: de 0 a 1']
  origen origen_registro [not null]
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  id_usuario_identificado int [ref: > usuarios.id_usuario]
  id_mascota_identificada int [ref: > mascotas.id_mascota]
  id_modo_en_evento int [ref: > catalogo_valores.id_valor, note: 'Catálogo: modo_hogar']
  id_grabacion bigint [ref: > grabaciones.id_grabacion]
  entidad_tabla varchar(64) [note: 'Registro relacionado, por ejemplo articulos 15']
  entidad_id varchar(100)
  datos json [note: 'Detalle libre: litros perdidos, código de error...']
  descripcion varchar(255)
  fecha datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_tipo_evento, fecha) [name: 'idx_eventos_tipo_fecha']
  }
  Note: 'Todo lo que pasa en la casa, de cualquier módulo: fugas, intrusos, llegadas, stock bajo, documentos por vencer. Sync: subida (prioridad alta)'
}

Table alertas [headercolor: #393b79] {
  id_alerta bigint [pk, increment]
  id_evento bigint [not null, ref: > eventos.id_evento]
  severidad tinyint [not null, note: '1 a 5']
  titulo varchar(150) [not null]
  mensaje text
  atendida boolean [not null, default: false]
  id_usuario_atiende int [ref: > usuarios.id_usuario]
  fecha_atencion datetime
  creado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (atendida, severidad) [name: 'idx_alertas_pendientes']
  }
  Note: 'Eventos que necesitan atención de una persona. Sync: bidireccional (mas_reciente), prioridad alta'
}

Table automatizaciones [headercolor: #393b79] {
  id_automatizacion int [pk, increment]
  nombre varchar(100) [not null]
  id_tipo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_automatizacion']
  id_modulo tinyint [ref: > modulos.id_modulo]
  id_tipo_evento smallint [ref: > tipos_evento.id_tipo_evento, note: 'Se dispara con este tipo de evento']
  id_capacidad smallint [ref: > capacidades.id_capacidad, note: 'Se dispara cuando esta medición cumple la condición']
  id_modo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: modo_hogar (se dispara al entrar a este modo)']
  horario json [note: 'Ejemplo: {"dias": [1, 2, 3, 4, 5], "hora": "06:30"}']
  condicion json [note: 'Ejemplo: {"valor": "> 2", "entre": ["00:00", "05:00"]}']
  activa boolean [not null, default: true]
  origen origen_registro [not null, default: 'manual', note: 'modelo = rutina sugerida al ver un hábito repetido']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  aprobado boolean [not null, default: true]
  id_usuario_creador int [ref: > usuarios.id_usuario]
  creado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Reglas, rutinas y escenas. El disparador lo definen las columnas que tengan valor, no una lista fija. Sync: bidireccional (mas_reciente)'
}

Table automatizacion_acciones [headercolor: #393b79] {
  id_accion int [pk, increment]
  id_automatizacion int [not null]
  orden tinyint [not null]
  id_tipo_accion int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_accion']
  id_dispositivo int [ref: > dispositivos.id_dispositivo]
  id_capacidad smallint [ref: > capacidades.id_capacidad, note: 'Qué se cambia: encendido, temperatura_objetivo, apertura...']
  valor_objetivo decimal(14,4)
  parametros json
  retraso_seg smallint [not null, default: 0]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_automatizacion, orden) [unique, name: 'uq_accion_orden']
  }
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table ejecuciones_automatizacion [headercolor: #393b79] {
  id_ejecucion bigint [pk, increment]
  id_automatizacion int [not null, ref: > automatizaciones.id_automatizacion]
  id_evento bigint [ref: > eventos.id_evento, note: 'Evento que la disparó']
  origen origen_registro [not null]
  id_usuario int [ref: > usuarios.id_usuario]
  exitosa boolean [not null]
  detalle json
  fecha datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: subida'
}

Ref: rol_permisos.id_rol > roles.id_rol [delete: cascade]
Ref: rol_permisos.id_permiso > permisos.id_permiso [delete: cascade]
Ref: credenciales_usuario.id_usuario - usuarios.id_usuario [delete: cascade]
Ref: modelo_capacidades.id_modelo > modelos_dispositivo.id_modelo [delete: cascade]
Ref: dispositivo_capacidades.id_dispositivo > dispositivos.id_dispositivo [delete: cascade]
Ref: estado_dispositivos.id_dispositivo > dispositivos.id_dispositivo [delete: cascade]
Ref: automatizacion_acciones.id_automatizacion > automatizaciones.id_automatizacion [delete: cascade]

TableGroup m00_nucleo {
  hogar
  historial_modos
  modulos
  roles
  permisos
  rol_permisos
  usuarios
  credenciales_usuario
  zonas
  redes_wifi
  modelos_dispositivo
  modelo_capacidades
  dispositivos
  dispositivo_capacidades
  estado_dispositivos
  lecturas
  tipos_evento
  eventos
  alertas
  automatizaciones
  automatizacion_acciones
  ejecuciones_automatizacion
}

// =====================================================================
// m00 DINÁMICO: catálogos, unidades, capacidades, campos
//    personalizados y modelos de IA
// =====================================================================

Table catalogos [headercolor: #222222] {
  id_catalogo smallint [pk, increment]
  codigo varchar(60) [not null, unique, note: 'tipo_zona, especie, motivo_movimiento...']
  nombre varchar(100) [not null]
  descripcion varchar(255)
  id_modulo tinyint [ref: > modulos.id_modulo]
  es_jerarquico boolean [not null, default: false, note: 'Permite subniveles: Alimento > Lácteos']
  usuarios_pueden_agregar boolean [not null, default: true]
  modelos_pueden_agregar boolean [not null, default: false]
  es_sistema boolean [not null, default: false]
  origen origen_registro [not null, default: 'manual']
  id_usuario_creador int [ref: > usuarios.id_usuario]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Cada lista del sistema. Un campo personalizado tipo lista crea su propio catálogo. Sync: bidireccional (mas_reciente)'
}

Table catalogo_valores [headercolor: #222222] {
  id_valor int [pk, increment]
  id_catalogo smallint [not null, ref: > catalogos.id_catalogo]
  codigo varchar(60) [not null]
  nombre varchar(100) [not null, note: 'Lo que ve la persona; se puede renombrar']
  descripcion varchar(255)
  id_valor_padre int [ref: > catalogo_valores.id_valor, note: 'Catálogo: cualquiera (subnivel del mismo catálogo, o de otro: raza > especie)']
  id_modulo tinyint [ref: > modulos.id_modulo]
  orden smallint [not null, default: 0]
  color char(7)
  icono varchar(50)
  atributos json [note: 'Datos extra del valor; frecuencia mensual = {"meses": 1}']
  es_sistema boolean [not null, default: false, note: 'Lo usa la lógica: no se borra ni cambia su código']
  activo boolean [not null, default: true]
  origen origen_registro [not null, default: 'manual']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  aprobado boolean [not null, default: true, note: 'false = propuesta de un modelo esperando revisión']
  id_usuario_creador int [ref: > usuarios.id_usuario]
  creado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_catalogo, codigo) [unique, name: 'uq_valor_catalogo_codigo']
  }
  Note: 'Los valores de todas las listas: reemplaza los enums. Sync: bidireccional (mas_reciente)'
}

Table unidades [headercolor: #222222] {
  id_unidad smallint [pk, increment]
  codigo varchar(20) [not null, unique, note: 'kwh, l, m3, g, kg, celsius, taza...']
  nombre varchar(60) [not null]
  simbolo varchar(10) [not null]
  id_magnitud int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: magnitud']
  factor_a_base decimal(18,8) [not null, default: 1, note: 'valor_base = valor * factor + desplazamiento']
  desplazamiento decimal(12,4) [not null, default: 0, note: 'Solo temperatura (Fahrenheit)']
  es_base boolean [not null, default: false]
  origen origen_registro [not null, default: 'manual']
  id_usuario_creador int [ref: > usuarios.id_usuario]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'La persona puede agregar unidades de cocina como taza o cucharada. Sync: bidireccional (mas_reciente)'
}

Table capacidades [headercolor: #222222] {
  id_capacidad smallint [pk, increment]
  codigo varchar(40) [not null, unique, note: 'encendido, temperatura, flujo, energia, apertura, pasos...']
  nombre varchar(80) [not null]
  tipo_dato tipo_valor [not null]
  id_unidad smallint [ref: > unidades.id_unidad]
  id_catalogo smallint [ref: > catalogos.id_catalogo, note: 'Si tipo_dato = lista: de dónde salen sus valores']
  es_sensor boolean [not null, default: true, note: 'Se puede leer']
  es_actuador boolean [not null, default: false, note: 'Acepta órdenes']
  valor_min decimal(14,4)
  valor_max decimal(14,4)
  es_sensible boolean [not null, default: false, note: 'Salud o biometría: nunca sale de la casa']
  origen origen_registro [not null, default: 'sistema']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  aprobado boolean [not null, default: true]
  id_usuario_creador int [ref: > usuarios.id_usuario]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Qué puede medir o hacer un aparato. Un sensor nuevo solo necesita sus capacidades, no columnas nuevas. Sync: bidireccional (mas_reciente)'
}

Table campos_personalizados [headercolor: #222222] {
  id_campo int [pk, increment]
  entidad varchar(64) [not null, note: 'Tabla a la que se agrega el campo: mascotas, articulos, usuarios...']
  codigo varchar(60) [not null]
  nombre varchar(100) [not null]
  tipo_dato tipo_valor [not null]
  id_catalogo smallint [ref: > catalogos.id_catalogo, note: 'Si tipo_dato = lista']
  id_unidad smallint [ref: > unidades.id_unidad]
  obligatorio boolean [not null, default: false]
  orden smallint [not null, default: 0]
  activo boolean [not null, default: true]
  origen origen_registro [not null, default: 'manual', note: 'modelo = el OCR encontró un dato nuevo en las facturas']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  aprobado boolean [not null, default: true]
  id_usuario_creador int [ref: > usuarios.id_usuario]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (entidad, codigo) [unique, name: 'uq_campo_entidad_codigo']
  }
  Note: 'Campos que la persona agrega sin cambiar la tabla: color de la mascota, talla, temperatura preferida. Sync: bidireccional (mas_reciente)'
}

Table valores_campo [headercolor: #222222] {
  id_campo int [not null]
  id_registro bigint [not null, note: 'Llave del registro en la tabla indicada por campos_personalizados.entidad (sin llave foránea: es polimórfico)']
  valor_texto varchar(500)
  valor_numero decimal(18,6)
  valor_fecha datetime
  id_valor int [ref: > catalogo_valores.id_valor, note: 'Catálogo: cualquiera (el del campo)']
  origen origen_registro [not null, default: 'manual']
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_campo, id_registro) [pk]
  }
  Note: 'Se llena la columna que corresponde al tipo de dato del campo. Sync: bidireccional (mas_reciente)'
}

Table modelos_ia [headercolor: #222222] {
  id_modelo_ia smallint [pk, increment]
  nombre varchar(100) [not null, unique, note: 'detector_personas, desagregacion_energia, clasificador_gastos, ocr_documentos...']
  id_tipo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_modelo_ia']
  id_modulo tinyint [ref: > modulos.id_modulo]
  proposito varchar(255)
  numero_version varchar(20) [not null]
  proveedor varchar(100)
  ejecucion_local boolean [not null, default: true, note: 'Corre en el hub: lo que analiza no sale de la casa']
  umbral_confianza decimal(5,4) [not null, default: 0.9, note: 'Arriba de esto sus propuestas se aprueban solas']
  puede_proponer_valores boolean [not null, default: false]
  activo boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bajada'
}

Table inferencias [headercolor: #222222] {
  id_inferencia bigint [pk, increment]
  id_modelo_ia smallint [not null, ref: > modelos_ia.id_modelo_ia]
  entidad_tabla varchar(64) [not null, note: 'Sobre qué registro opinó: transacciones, documentos, eventos...']
  entidad_id varchar(100) [not null]
  resultado json [not null, note: 'Lo que predijo: categoría, texto, objeto detectado, consumo estimado']
  confianza decimal(5,4)
  id_valor_sugerido int [ref: > catalogo_valores.id_valor, note: 'Catálogo: cualquiera (valor que propuso)']
  aceptada boolean [note: 'NULL = sin revisar; true o false = respuesta de la persona']
  id_usuario_revisa int [ref: > usuarios.id_usuario]
  revisada_en datetime
  fecha datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_modelo_ia, fecha) [name: 'idx_inferencias_modelo_fecha']
    (entidad_tabla, entidad_id) [name: 'idx_inferencias_entidad']
  }
  Note: 'Predicciones y si la persona las aceptó: sirve para reentrenar y para medir qué tan bien funciona cada modelo. Sync: subida (excepto modelos locales que traten datos sensibles)'
}

Ref: valores_campo.id_campo > campos_personalizados.id_campo [delete: cascade]

TableGroup m00_dinamico {
  catalogos
  catalogo_valores
  unidades
  capacidades
  campos_personalizados
  valores_campo
  modelos_ia
  inferencias
}

// =====================================================================
// m01 ENERGÍA: recursos (luz, agua, gas, internet), tarifas,
//    consumo resumido y metas. Agua también usa estas tablas.
// =====================================================================

Table recursos [headercolor: #bcbd22] {
  id_recurso smallint [pk, increment]
  codigo varchar(40) [not null, unique, note: 'energia, energia_solar, agua_potable, agua_lluvia, gas, internet, gasolina']
  nombre varchar(80) [not null]
  id_unidad smallint [not null, ref: > unidades.id_unidad]
  id_capacidad_medicion smallint [ref: > capacidades.id_capacidad, note: 'Capacidad cuyas lecturas suman el consumo']
  id_categoria_gasto smallint [ref: > categorias_gasto.id_categoria, note: 'Dónde cae su costo en finanzas']
  es_generado boolean [not null, default: false, note: 'La casa lo produce: solar, lluvia captada']
  activo boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Energía, agua, gas e internet se manejan igual. Un recurso nuevo es una fila. Sync: bidireccional (mas_reciente)'
}

Table tarifas [headercolor: #bcbd22] {
  id_tarifa int [pk, increment]
  id_recurso smallint [not null, ref: > recursos.id_recurso]
  proveedor varchar(60) [not null, note: 'CFE, organismo de agua, gasera']
  nombre varchar(40) [not null, note: 'Ejemplo: 1C, DAC']
  cargo_fijo decimal(10,2) [not null, default: 0]
  periodo_dias smallint [not null, default: 60, note: 'Periodo de facturación']
  vigente_desde date [not null]
  vigente_hasta date
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table tarifa_rangos [headercolor: #bcbd22] {
  id_rango int [pk, increment]
  id_tarifa int [not null]
  nombre varchar(40) [not null, note: 'basico, intermedio, excedente, punta...']
  limite_inferior decimal(12,3) [note: 'Por consumo']
  limite_superior decimal(12,3)
  hora_inicio time [note: 'Por horario']
  hora_fin time
  meses json [note: 'Temporada: [4, 5, 6, 7, 8, 9] = verano; NULL = todo el año']
  precio_unitario decimal(10,4) [not null]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Escalones o franjas horarias, sin lista fija de tipos de tarifa. Sync: bidireccional (mas_reciente)'
}

Table consumos_periodo [headercolor: #bcbd22] {
  id_consumo bigint [pk, increment]
  id_recurso smallint [not null, ref: > recursos.id_recurso]
  id_dispositivo int [ref: > dispositivos.id_dispositivo, note: 'NULL = toda la casa']
  id_zona int [ref: > zonas.id_zona]
  inicio datetime [not null]
  fin datetime [not null]
  cantidad decimal(14,4) [not null, note: 'En la unidad del recurso']
  costo_estimado decimal(12,2)
  id_tarifa int [ref: > tarifas.id_tarifa]
  origen origen_registro [not null, default: 'sistema', note: 'modelo = estimado para aparatos sin medidor']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  indexes {
    (id_recurso, inicio) [name: 'idx_consumos_recurso_inicio']
  }
  Note: 'Resumen por hora que el hub calcula de las lecturas; esto sube a la nube y se compara con el recibo. Sync: subida'
}

Table metas_consumo [headercolor: #bcbd22] {
  id_meta int [pk, increment]
  id_recurso smallint [not null, ref: > recursos.id_recurso]
  periodo_dias smallint [not null, note: '1 = diaria, 7 = semanal, 30 = mensual']
  limite decimal(12,3) [not null]
  id_zona int [ref: > zonas.id_zona]
  id_usuario int [ref: > usuarios.id_usuario]
  restringir boolean [not null, default: false, note: 'false = solo avisar']
  activa boolean [not null, default: true]
  origen origen_registro [not null, default: 'manual', note: 'modelo = meta sugerida según el historial']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  aprobado boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Ref: tarifa_rangos.id_tarifa > tarifas.id_tarifa [delete: cascade]

TableGroup m01_energia {
  recursos
  tarifas
  tarifa_rangos
  consumos_periodo
  metas_consumo
}

// =====================================================================
// m02 AGUA: depósitos y riego. El consumo usa recursos y lecturas;
//    las fugas son eventos.
// =====================================================================

Table depositos_agua [headercolor: #1f77b4] {
  id_deposito int [pk, increment]
  nombre varchar(60) [not null]
  id_tipo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_deposito']
  id_recurso smallint [not null, ref: > recursos.id_recurso, note: 'agua_potable, agua_lluvia, agua_gris']
  capacidad_litros decimal(10,2) [not null]
  id_zona int [ref: > zonas.id_zona]
  id_dispositivo_nivel int [ref: > dispositivos.id_dispositivo]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Tinaco, cisterna, captación de lluvia. Fugas y nivel bajo son eventos. Sync: bidireccional (mas_reciente)'
}

Table programas_riego [headercolor: #1f77b4] {
  id_programa int [pk, increment]
  nombre varchar(60) [not null]
  id_zona int [not null, ref: > zonas.id_zona]
  id_dispositivo_valvula int [not null, ref: > dispositivos.id_dispositivo]
  id_deposito_fuente int [ref: > depositos_agua.id_deposito, note: 'Usar primero el agua de lluvia']
  dias_semana json [not null, note: '[1, 3, 5] = lunes, miércoles, viernes']
  hora_inicio time [not null]
  duracion_min smallint [not null]
  umbral_humedad_pct decimal(5,2)
  omitir_si_lluvia boolean [not null, default: true]
  activo boolean [not null, default: true]
  origen origen_registro [not null, default: 'manual', note: 'modelo = horario ajustado según clima y humedad']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  aprobado boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table registro_riego [headercolor: #1f77b4] {
  id_registro bigint [pk, increment]
  id_programa int [not null, ref: > programas_riego.id_programa]
  inicio datetime [not null]
  fin datetime
  litros_usados decimal(10,2)
  omitido boolean [not null, default: false]
  id_motivo_omision int [ref: > catalogo_valores.id_valor, note: 'Catálogo: motivo_omision_riego']
  Note: 'Sync: subida'
}

TableGroup m02_agua {
  depositos_agua
  programas_riego
  registro_riego
}

// =====================================================================
// m03 COMIDA: recetas, menú y restricciones. Los alimentos son
//    artículos del inventario (m14).
// =====================================================================

Table recetas [headercolor: #ff7f0e] {
  id_receta int [pk, increment]
  nombre varchar(100) [not null]
  descripcion varchar(255)
  porciones tinyint [not null, default: 4]
  tiempo_preparacion_min smallint
  instrucciones text
  calorias_por_porcion smallint
  origen origen_registro [not null, default: 'manual', note: 'modelo = sugerida con lo que hay en el inventario']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  id_usuario_creador int [ref: > usuarios.id_usuario]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table receta_ingredientes [headercolor: #ff7f0e] {
  id_receta int [not null]
  id_articulo int [not null, ref: > articulos.id_articulo]
  cantidad decimal(10,3) [not null]
  id_unidad smallint [not null, ref: > unidades.id_unidad, note: 'Puede ser distinta a la del artículo (taza vs litro): se convierte']
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_receta, id_articulo) [pk]
  }
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table plan_comidas [headercolor: #ff7f0e] {
  id_plan int [pk, increment]
  fecha date [not null]
  id_tiempo_comida int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: tiempo_comida']
  id_receta int [not null, ref: > recetas.id_receta]
  porciones tinyint [not null]
  id_estado int [ref: > catalogo_valores.id_valor, note: 'Catálogo: estado_plan_comida']
  id_usuario_prepara int [ref: > usuarios.id_usuario]
  origen origen_registro [not null, default: 'manual', note: 'modelo = menú sugerido']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (fecha, id_tiempo_comida) [name: 'idx_plan_fecha_tiempo']
  }
  Note: 'Al marcarse preparada se descuentan los ingredientes del inventario. Sync: bidireccional (mas_reciente)'
}

Table restricciones_alimentarias [headercolor: #ff7f0e] {
  id_restriccion int [pk, increment]
  id_usuario int [not null, ref: > usuarios.id_usuario]
  id_tipo int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_restriccion']
  id_alergeno int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: alergeno']
  severidad tinyint [not null, default: 3, note: '1 a 5']
  notas varchar(255)
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Se cruza con articulo_alergenos para avisar si una receta no es apta. Sync: bidireccional (mas_reciente)'
}

Ref: receta_ingredientes.id_receta > recetas.id_receta [delete: cascade]

TableGroup m03_comida {
  recetas
  receta_ingredientes
  plan_comidas
  restricciones_alimentarias
}

// =====================================================================
// m04 DINERO: cuentas, gastos, presupuestos, pagos fijos y recibos
// =====================================================================

Table categorias_gasto [headercolor: #2ca02c] {
  id_categoria smallint [pk, increment]
  nombre varchar(60) [not null, unique]
  id_categoria_padre smallint [ref: > categorias_gasto.id_categoria]
  id_modulo tinyint [ref: > modulos.id_modulo]
  es_deducible boolean [not null, default: false]
  uso_cfdi char(4) [note: 'D01 médicos, D08 transporte escolar, D10 colegiaturas']
  origen origen_registro [not null, default: 'manual', note: 'modelo = el clasificador de gastos propuso una categoría nueva']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  aprobado boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table cuentas_financieras [headercolor: #2ca02c] {
  id_cuenta int [pk, increment]
  id_usuario_titular int [not null, ref: > usuarios.id_usuario]
  id_integracion int [ref: > integraciones_externas.id_integracion]
  institucion varchar(100) [not null]
  id_tipo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_cuenta']
  alias varchar(60)
  ultimos_4 char(4)
  moneda char(3) [not null, default: 'MXN', note: 'Código ISO 4217']
  saldo_actual decimal(14,2)
  saldo_actualizado_en datetime
  activa boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table transacciones [headercolor: #2ca02c] {
  id_transaccion bigint [pk, increment]
  id_cuenta int [not null, ref: > cuentas_financieras.id_cuenta]
  id_categoria smallint [ref: > categorias_gasto.id_categoria]
  monto decimal(12,2) [not null, note: 'Negativo = gasto, positivo = ingreso']
  moneda char(3) [not null, default: 'MXN']
  descripcion varchar(255)
  comercio varchar(100)
  fecha datetime [not null]
  id_externo varchar(100) [note: 'Id del banco: evita duplicados']
  origen origen_registro [not null, note: 'sistema = vino del banco; manual = capturado. La categoría que propone un modelo queda en inferencias']
  id_documento int [ref: > documentos.id_documento]
  id_usuario_registra int [ref: > usuarios.id_usuario]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_cuenta, id_externo) [unique, name: 'uq_transaccion_banco']
    (id_categoria, fecha) [name: 'idx_transacciones_categoria_fecha']
  }
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table presupuestos [headercolor: #2ca02c] {
  id_presupuesto int [pk, increment]
  id_categoria smallint [not null, ref: > categorias_gasto.id_categoria]
  anio smallint [not null]
  mes tinyint [not null]
  monto_limite decimal(12,2) [not null]
  alerta_pct tinyint [not null, default: 80]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_categoria, anio, mes) [unique, name: 'uq_presupuesto_mes']
  }
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table pagos_recurrentes [headercolor: #2ca02c] {
  id_pago int [pk, increment]
  nombre varchar(100) [not null]
  id_categoria smallint [not null, ref: > categorias_gasto.id_categoria]
  id_cuenta int [ref: > cuentas_financieras.id_cuenta]
  monto_estimado decimal(12,2)
  id_frecuencia int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: frecuencia']
  dia_pago tinyint
  proxima_fecha date
  domiciliado boolean [not null, default: false]
  activo boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table recibos_servicio [headercolor: #2ca02c] {
  id_recibo int [pk, increment]
  id_recurso smallint [not null, ref: > recursos.id_recurso]
  id_pago int [ref: > pagos_recurrentes.id_pago]
  periodo_inicio date [not null]
  periodo_fin date [not null]
  consumo_facturado decimal(12,3) [note: 'En la unidad del recurso']
  monto decimal(12,2) [not null]
  fecha_limite_pago date
  id_estado int [ref: > catalogo_valores.id_valor, note: 'Catálogo: estado_pago']
  id_documento int [ref: > documentos.id_documento]
  id_transaccion bigint [ref: > transacciones.id_transaccion]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Se compara con consumos_periodo del mismo periodo para detectar cobros de más. Sync: bidireccional (mas_reciente)'
}

TableGroup m04_dinero {
  categorias_gasto
  cuentas_financieras
  transacciones
  presupuestos
  pagos_recurrentes
  recibos_servicio
}

// =====================================================================
// m05 CONTROL PARENTAL E INTERNET
// =====================================================================

Table perfiles_control [headercolor: #9467bd] {
  id_perfil int [pk, increment]
  id_usuario int [not null, unique]
  limite_diario_min smallint
  id_nivel_filtro int [ref: > catalogo_valores.id_valor, note: 'Catálogo: nivel_filtro']
  prioridad_red tinyint [not null, default: 2, note: '1 alta, 2 normal, 3 baja']
  limite_velocidad_mbps smallint
  activo boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table horarios_internet [headercolor: #9467bd] {
  id_horario int [pk, increment]
  id_perfil int [not null]
  dias_semana json [not null, note: '[1, 2, 3, 4, 5]']
  hora_inicio time [not null]
  hora_fin time [not null]
  id_tipo_restriccion int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_restriccion_internet']
  motivo varchar(50)
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table reglas_filtrado [headercolor: #9467bd] {
  id_regla int [pk, increment]
  id_perfil int [note: 'NULL = toda la casa']
  id_categoria_contenido int [ref: > catalogo_valores.id_valor, note: 'Catálogo: categoria_contenido']
  dominio varchar(255) [note: 'Regla para un sitio específico']
  permitir boolean [not null, default: false, note: 'false = bloquear']
  origen origen_registro [not null, default: 'manual', note: 'modelo = el clasificador detectó un sitio de apuestas']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  id_usuario_creador int [ref: > usuarios.id_usuario]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'CHECK: id_categoria_contenido o dominio. Sync: bidireccional (mas_reciente)'
}

Table actividad_internet [headercolor: #9467bd] {
  id_registro bigint [pk, increment]
  id_dispositivo int [not null, ref: > dispositivos.id_dispositivo]
  id_usuario int [ref: > usuarios.id_usuario]
  id_categoria_contenido int [ref: > catalogo_valores.id_valor, note: 'Catálogo: categoria_contenido']
  dominio varchar(255) [note: 'Solo si fue bloqueado']
  bloqueado boolean [not null, default: false]
  minutos smallint [not null, default: 0]
  mb_consumidos decimal(10,2)
  fecha datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_usuario, fecha) [name: 'idx_actividad_usuario_fecha']
  }
  Note: 'Sync: subida'
}

Table solicitudes_tiempo [headercolor: #9467bd] {
  id_solicitud int [pk, increment]
  id_usuario_solicita int [not null, ref: > usuarios.id_usuario]
  minutos_extra smallint [not null]
  motivo varchar(255)
  aprobada boolean [note: 'NULL = sin responder']
  id_usuario_responde int [ref: > usuarios.id_usuario]
  fecha_solicitud datetime [not null, default: `CURRENT_TIMESTAMP`]
  fecha_respuesta datetime
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Ref: perfiles_control.id_usuario - usuarios.id_usuario [delete: cascade]
Ref: horarios_internet.id_perfil > perfiles_control.id_perfil [delete: cascade]
Ref: reglas_filtrado.id_perfil > perfiles_control.id_perfil [delete: cascade]

TableGroup m05_control_parental {
  perfiles_control
  horarios_internet
  reglas_filtrado
  actividad_internet
  solicitudes_tiempo
}

// =====================================================================
// m06 SEGURIDAD: física (biométricos, accesos, cámaras, reportes) y
//    del sistema (sesiones, tokens, bitácora). Los eventos están en m00.
// =====================================================================

Table perfiles_biometricos [headercolor: #d62728] {
  id_perfil_bio int [pk, increment]
  id_usuario int [ref: > usuarios.id_usuario]
  id_mascota int [ref: > mascotas.id_mascota]
  nombre_visitante varchar(100)
  id_tipo int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_biometrico']
  plantilla_cifrada varbinary(4096) [not null, note: 'Vector cifrado que genera el modelo, nunca la foto']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia, note: 'Modelo que generó la plantilla']
  consentimiento boolean [not null]
  id_usuario_autoriza int [ref: > usuarios.id_usuario]
  fecha_consentimiento datetime [not null]
  activo boolean [not null, default: true]
  Note: 'CHECK: exactamente uno de id_usuario, id_mascota o nombre_visitante. Sync: local'
}

Table credenciales_acceso [headercolor: #d62728] {
  id_credencial int [pk, increment]
  id_usuario int [ref: > usuarios.id_usuario]
  nombre_invitado varchar(100)
  id_tipo int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_credencial']
  codigo_hash varchar(255) [not null]
  valido_desde datetime [not null]
  valido_hasta datetime
  dias_semana json
  hora_inicio time
  hora_fin time
  usos_maximos smallint
  usos_realizados smallint [not null, default: 0]
  activo boolean [not null, default: true]
  id_usuario_creador int [not null, ref: > usuarios.id_usuario]
  creado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Códigos con horario para limpieza, paseador o visitas. Sync: local'
}

Table accesos [headercolor: #d62728] {
  id_acceso bigint [pk, increment]
  id_dispositivo int [not null, ref: > dispositivos.id_dispositivo]
  id_metodo int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: metodo_acceso']
  id_credencial int [ref: > credenciales_acceso.id_credencial]
  id_perfil_bio int [ref: > perfiles_biometricos.id_perfil_bio]
  id_usuario int [ref: > usuarios.id_usuario]
  direccion sentido
  permitido boolean [not null]
  fecha datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_dispositivo, fecha) [name: 'idx_accesos_disp_fecha']
  }
  Note: 'Sync: subida (prioridad alta)'
}

Table grabaciones [headercolor: #d62728] {
  id_grabacion bigint [pk, increment]
  id_dispositivo int [not null, ref: > dispositivos.id_dispositivo]
  inicio datetime [not null]
  fin datetime
  url_archivo varchar(255) [not null]
  tamano_bytes bigint
  hash_sha256 char(64) [not null]
  cifrada boolean [not null, default: true]
  copia_en_nube boolean [not null, default: false]
  origen origen_registro [not null, note: 'dispositivo = por movimiento; sistema = por un evento; manual = la persona grabó']
  retener_hasta datetime
  protegida boolean [not null, default: false, note: 'Evidencia: no se borra']
  Note: 'Sync: subida (solo metadatos)'
}

Table reportes_autoridad [headercolor: #d62728] {
  id_reporte int [pk, increment]
  id_evento bigint [not null, ref: > eventos.id_evento]
  id_autoridad int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: autoridad']
  estado estado_proceso [not null, default: 'pendiente', note: 'pendiente = corre la ventana para cancelar']
  fue_falso_positivo boolean [not null, default: false]
  id_usuario_cancela int [ref: > usuarios.id_usuario]
  id_canal int [ref: > catalogo_valores.id_valor, note: 'Catálogo: canal_reporte']
  folio_externo varchar(50)
  evidencia_compartida boolean [not null, default: false]
  creado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  enviado_en datetime
  cerrado_en datetime
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Se crea cuando el tipo de evento tiene reporta_autoridad = true. Sync: bidireccional (mas_reciente), prioridad alta'
}

Table sesiones_usuario [headercolor: #d62728] {
  id_sesion bigint [pk, increment]
  id_usuario int [not null, ref: > usuarios.id_usuario]
  refresh_token_hash char(64) [not null, unique]
  access_token_jti varchar(100)
  cliente varchar(100)
  ip_origen varchar(45)
  emitido_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  expira_en datetime [not null]
  ultimo_uso datetime
  revocado boolean [not null, default: false]
  Note: 'Sync: local'
}

Table integraciones_externas [headercolor: #d62728] {
  id_integracion int [pk, increment]
  id_usuario int [not null, ref: > usuarios.id_usuario]
  id_tipo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_integracion']
  proveedor varchar(100) [not null]
  access_token_cifrado varbinary(2048)
  refresh_token_cifrado varbinary(2048)
  alcance varchar(255)
  emitido_en datetime
  expira_en datetime
  revocado boolean [not null, default: false]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: local'
}

Table tokens_dispositivo [headercolor: #d62728] {
  id_token int [pk, increment]
  id_dispositivo int [not null, ref: > dispositivos.id_dispositivo]
  token_hash char(64) [not null, unique]
  emitido_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  expira_en datetime
  revocado boolean [not null, default: false]
  Note: 'Sync: local'
}

Table bitacora_auditoria [headercolor: #d62728] {
  id_evento bigint [pk, increment]
  id_usuario int [note: 'Sin llave foránea a propósito: si se borra el usuario, su rastro se queda']
  accion varchar(100) [not null]
  tabla_afectada varchar(64)
  id_registro varchar(100)
  detalle json [note: 'Valores antes y después']
  exitoso boolean [not null, default: true]
  ip_origen varchar(45)
  fecha datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_usuario, fecha) [name: 'idx_bitacora_usuario_fecha']
  }
  Note: 'Solo inserción: triggers bloquean UPDATE y DELETE. Sync: subida (prioridad alta)'
}

TableGroup m06_seguridad {
  perfiles_biometricos
  credenciales_acceso
  accesos
  grabaciones
  reportes_autoridad
  sesiones_usuario
  integraciones_externas
  tokens_dispositivo
  bitacora_auditoria
}

// =====================================================================
// m07 TRANSPORTE
// =====================================================================

Table vehiculos [headercolor: #7f7f7f] {
  id_vehiculo int [pk, increment]
  alias varchar(60) [not null]
  id_tipo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_vehiculo']
  id_combustible int [ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_combustible']
  marca varchar(60)
  modelo varchar(60)
  anio smallint
  placa varchar(15) [unique]
  id_usuario_responsable int [ref: > usuarios.id_usuario]
  capacidad_bateria_kwh decimal(6,2)
  kilometraje_actual int
  id_dispositivo_rastreador int [ref: > dispositivos.id_dispositivo]
  activo boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Datos extra (color, número de póliza) como campos personalizados. Sync: bidireccional (mas_reciente)'
}

Table recargas_vehiculo [headercolor: #7f7f7f] {
  id_recarga int [pk, increment]
  id_vehiculo int [not null, ref: > vehiculos.id_vehiculo]
  id_recurso smallint [not null, ref: > recursos.id_recurso, note: 'gasolina, energia...']
  cantidad decimal(10,3) [not null, note: 'En la unidad del recurso']
  costo decimal(10,2)
  en_casa boolean [not null, default: false]
  id_dispositivo_cargador int [ref: > dispositivos.id_dispositivo]
  kilometraje int
  inicio datetime [not null]
  fin datetime
  id_transaccion bigint [ref: > transacciones.id_transaccion]
  Note: 'Sync: subida'
}

Table viajes [headercolor: #7f7f7f] {
  id_viaje bigint [pk, increment]
  id_usuario int [not null, ref: > usuarios.id_usuario]
  id_vehiculo int [ref: > vehiculos.id_vehiculo]
  id_modo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: modo_transporte']
  id_proposito int [ref: > catalogo_valores.id_valor, note: 'Catálogo: proposito_viaje']
  lugar_origen varchar(150) [note: 'Solo origen y destino, no el recorrido']
  lugar_destino varchar(150)
  distancia_km decimal(8,2)
  costo decimal(10,2)
  inicio datetime [not null]
  fin datetime
  id_transaccion bigint [ref: > transacciones.id_transaccion]
  Note: 'Sync: subida'
}

TableGroup m07_transporte {
  vehiculos
  recargas_vehiculo
  viajes
}

// =====================================================================
// m08 EDUCACIÓN
// =====================================================================

Table instituciones_educativas [headercolor: #8c6d31] {
  id_institucion int [pk, increment]
  nombre varchar(150) [not null]
  id_tipo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_institucion']
  telefono varchar(20)
  email varchar(150)
  sitio_web varchar(255)
  direccion varchar(255)
  id_integracion int [ref: > integraciones_externas.id_integracion]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table inscripciones [headercolor: #8c6d31] {
  id_inscripcion int [pk, increment]
  id_usuario int [not null, ref: > usuarios.id_usuario]
  id_institucion int [not null, ref: > instituciones_educativas.id_institucion]
  id_nivel int [ref: > catalogo_valores.id_valor, note: 'Catálogo: nivel_educativo']
  grado varchar(20)
  ciclo_escolar varchar(20)
  fecha_inicio date
  fecha_fin date
  id_pago int [ref: > pagos_recurrentes.id_pago, note: 'Colegiatura']
  activa boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table horarios_clase [headercolor: #8c6d31] {
  id_horario int [pk, increment]
  id_inscripcion int [not null]
  dia_semana tinyint [not null, note: '1 = lunes ... 7 = domingo']
  hora_inicio time [not null]
  hora_fin time [not null]
  materia varchar(80) [not null]
  en_linea boolean [not null, default: false, note: 'Prioridad de red para ese dispositivo']
  enlace_o_aula varchar(255)
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table tareas_escolares [headercolor: #8c6d31] {
  id_tarea int [pk, increment]
  id_inscripcion int [not null, ref: > inscripciones.id_inscripcion]
  materia varchar(80)
  titulo varchar(150) [not null]
  descripcion text
  fecha_asignacion date
  fecha_entrega date [not null]
  id_estado int [ref: > catalogo_valores.id_valor, note: 'Catálogo: estado_tarea']
  calificacion decimal(5,2)
  origen origen_registro [not null, default: 'manual', note: 'sistema = vino de la plataforma escolar']
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table calificaciones [headercolor: #8c6d31] {
  id_calificacion int [pk, increment]
  id_inscripcion int [not null, ref: > inscripciones.id_inscripcion]
  materia varchar(80) [not null]
  periodo varchar(20) [not null]
  calificacion decimal(5,2) [not null]
  id_documento int [ref: > documentos.id_documento, note: 'Boleta digitalizada']
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Ref: horarios_clase.id_inscripcion > inscripciones.id_inscripcion [delete: cascade]

TableGroup m08_educacion {
  instituciones_educativas
  inscripciones
  horarios_clase
  tareas_escolares
  calificaciones
}

// =====================================================================
// m09 COMUNICACIÓN: aparatos (MQTT), personas (notificaciones y
//    mensajes) y nube (sincronización)
// =====================================================================

Enum direccion_sync {
  subida
  bajada
  bidireccional
  local
}

Enum politica_conflicto {
  gana_hub
  gana_nube
  mas_reciente
}

Enum operacion_sync {
  insercion
  actualizacion
  eliminacion
}

Table registro_comunicacion [headercolor: #17becf] {
  id_mensaje bigint [pk, increment]
  id_dispositivo int [not null, ref: > dispositivos.id_dispositivo]
  direccion sentido [not null, note: 'entrada = del aparato al hub; salida = orden del hub']
  protocolo varchar(20) [not null, default: 'mqtt']
  topico varchar(255)
  payload json
  entregado boolean [not null, default: true]
  error varchar(255)
  latencia_ms int
  fecha datetime(3) [not null, default: `CURRENT_TIMESTAMP(3)`]
  indexes {
    (id_dispositivo, fecha) [name: 'idx_comunicacion_disp_fecha']
  }
  Note: 'Sync: local'
}

Table notificaciones [headercolor: #17becf] {
  id_notificacion bigint [pk, increment]
  id_alerta bigint [ref: > alertas.id_alerta]
  id_mensaje int [ref: > mensajes_hogar.id_mensaje]
  id_usuario int [not null, ref: > usuarios.id_usuario]
  id_canal int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: canal_notificacion']
  titulo varchar(150) [not null]
  texto varchar(500)
  estado estado_proceso [not null, default: 'pendiente']
  enviada_en datetime
  leida_en datetime
  error varchar(255)
  creado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'CHECK: id_alerta o id_mensaje. Sync: bidireccional (mas_reciente)'
}

Table preferencias_notificacion [headercolor: #17becf] {
  id_usuario int [not null]
  id_modulo tinyint [not null, ref: > modulos.id_modulo]
  id_canal int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: canal_notificacion']
  severidad_minima tinyint [not null, default: 2, note: '1 a 5']
  activa boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_usuario, id_modulo, id_canal) [pk]
  }
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table mensajes_hogar [headercolor: #17becf] {
  id_mensaje int [pk, increment]
  id_usuario_emisor int [ref: > usuarios.id_usuario]
  id_usuario_destino int [ref: > usuarios.id_usuario]
  id_zona_destino int [ref: > zonas.id_zona]
  id_tipo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_mensaje']
  contenido text [not null]
  programado_para datetime
  creado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Se entrega como notificaciones. Sync: bidireccional (mas_reciente)'
}

Table tablas_sincronizables [headercolor: #17becf] {
  nombre_tabla varchar(64) [pk]
  direccion direccion_sync [not null]
  prioridad tinyint [not null, default: 3, note: '1 inmediata ... 5 en lotes']
  politica politica_conflicto [not null, default: 'mas_reciente']
  descripcion varchar(255)
  Note: 'Sync: local'
}

Table sincronizacion_nube [headercolor: #17becf] {
  id_sync bigint [pk, increment]
  nombre_tabla varchar(64) [not null, ref: > tablas_sincronizables.nombre_tabla]
  clave_registro varchar(100) [not null]
  operacion operacion_sync [not null]
  direccion sentido [not null, default: 'salida', note: 'salida = sube a la nube; entrada = llegó de la nube']
  prioridad tinyint [not null]
  estado estado_proceso [not null, default: 'pendiente']
  intentos tinyint [not null, default: 0]
  proximo_intento datetime
  ultimo_error varchar(500)
  creado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  ultimo_cambio datetime [not null, default: `CURRENT_TIMESTAMP`]
  sincronizado_en datetime
  clave_pendiente varchar(180) [unique, note: 'Columna generada: evita encolar dos veces el mismo registro']
  indexes {
    (estado, prioridad, proximo_intento) [name: 'idx_sync_cola']
  }
  Note: 'Cola outbox que llenan los triggers. Sync: local'
}

Ref: preferencias_notificacion.id_usuario > usuarios.id_usuario [delete: cascade]

TableGroup m09_comunicacion {
  registro_comunicacion
  notificaciones
  preferencias_notificacion
  mensajes_hogar
  tablas_sincronizables
  sincronizacion_nube
}

// =====================================================================
// m10 LIMPIEZA
// =====================================================================

Table tareas_limpieza [headercolor: #637939] {
  id_tarea int [pk, increment]
  nombre varchar(100) [not null]
  id_zona int [ref: > zonas.id_zona]
  id_metodo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: metodo_limpieza']
  frecuencia_dias smallint [not null]
  duracion_estimada_min smallint
  id_usuario_asignado int [ref: > usuarios.id_usuario]
  id_dispositivo_robot int [ref: > dispositivos.id_dispositivo]
  puntos smallint [not null, default: 0, note: 'Gamificación para los niños']
  ultima_realizacion datetime
  proxima_fecha date
  activa boolean [not null, default: true]
  origen origen_registro [not null, default: 'manual', note: 'modelo = frecuencia ajustada según el uso de la zona']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table tarea_limpieza_insumos [headercolor: #637939] {
  id_tarea int [not null]
  id_articulo int [not null, ref: > articulos.id_articulo]
  cantidad_por_uso decimal(10,3) [not null]
  id_unidad smallint [not null, ref: > unidades.id_unidad]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_tarea, id_articulo) [pk]
  }
  Note: 'Al terminar la tarea se descuentan del inventario. Sync: bidireccional (mas_reciente)'
}

Table registro_limpieza [headercolor: #637939] {
  id_registro int [pk, increment]
  id_tarea int [not null, ref: > tareas_limpieza.id_tarea]
  id_usuario int [ref: > usuarios.id_usuario]
  id_dispositivo int [ref: > dispositivos.id_dispositivo]
  id_credencial_acceso int [ref: > credenciales_acceso.id_credencial, note: 'Personal externo que entró con código temporal']
  inicio datetime [not null]
  fin datetime
  completada boolean [not null, default: true]
  area_m2 decimal(7,2)
  observaciones varchar(255)
  Note: 'Sync: subida'
}

Ref: tarea_limpieza_insumos.id_tarea > tareas_limpieza.id_tarea [delete: cascade]

TableGroup m10_limpieza {
  tareas_limpieza
  tarea_limpieza_insumos
  registro_limpieza
}

// =====================================================================
// m11 ACTUALIZACIONES: firmware, vulnerabilidades, respaldos y
//    versiones del esquema
// =====================================================================

Table versiones_firmware [headercolor: #843c39] {
  id_version int [pk, increment]
  id_modelo int [not null, ref: > modelos_dispositivo.id_modelo]
  numero_version varchar(20) [not null]
  es_critica boolean [not null, default: false]
  notas_cambios text
  url_paquete varchar(255) [not null]
  hash_sha256 char(64) [not null, note: 'Integridad']
  firma_digital varbinary(512) [not null, note: 'Autenticidad']
  retirada boolean [not null, default: false]
  publicada_en datetime [not null]
  indexes {
    (id_modelo, numero_version) [unique, name: 'uq_version_modelo']
  }
  Note: 'Sync: bajada'
}

Table actualizaciones_dispositivo [headercolor: #843c39] {
  id_actualizacion int [pk, increment]
  id_dispositivo int [not null, ref: > dispositivos.id_dispositivo]
  id_version_origen int [ref: > versiones_firmware.id_version]
  id_version_destino int [not null, ref: > versiones_firmware.id_version]
  origen origen_registro [not null, note: 'sistema = automática; manual = la aprobó alguien']
  id_usuario_aprueba int [ref: > usuarios.id_usuario]
  estado estado_proceso [not null, default: 'pendiente']
  etapa varchar(30) [note: 'Texto del instalador: descargando, verificando firma, instalando']
  revertida boolean [not null, default: false]
  intentos tinyint [not null, default: 0]
  mensaje_error varchar(500)
  programada_para datetime
  iniciada_en datetime
  terminada_en datetime
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table vulnerabilidades [headercolor: #843c39] {
  id_vulnerabilidad int [pk, increment]
  codigo_cve varchar(20) [unique]
  descripcion text [not null]
  cvss decimal(3,1) [not null, note: 'Puntaje estándar de 0.0 a 10.0']
  id_version_corrige int [ref: > versiones_firmware.id_version]
  publicada_en date
  Note: 'Sync: bajada'
}

Table vulnerabilidad_version [headercolor: #843c39] {
  id_vulnerabilidad int [not null]
  id_version int [not null]
  indexes {
    (id_vulnerabilidad, id_version) [pk]
  }
  Note: 'Sync: bajada'
}

Table respaldos [headercolor: #843c39] {
  id_respaldo int [pk, increment]
  es_incremental boolean [not null, default: false]
  copia_en_nube boolean [not null, default: false]
  ruta varchar(255) [not null]
  tamano_bytes bigint
  hash_sha256 char(64)
  cifrado boolean [not null, default: true]
  estado estado_proceso [not null, default: 'en_proceso']
  restauracion_probada boolean [not null, default: false]
  id_usuario int [ref: > usuarios.id_usuario]
  iniciado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  terminado_en datetime
  Note: 'Sync: subida'
}

Table versiones_esquema [headercolor: #843c39] {
  numero_version varchar(20) [pk]
  descripcion varchar(255) [not null]
  aplicada_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: subida'
}

Ref: vulnerabilidad_version.id_vulnerabilidad > vulnerabilidades.id_vulnerabilidad [delete: cascade]
Ref: vulnerabilidad_version.id_version > versiones_firmware.id_version [delete: cascade]

TableGroup m11_actualizaciones {
  versiones_firmware
  actualizaciones_dispositivo
  vulnerabilidades
  vulnerabilidad_version
  respaldos
  versiones_esquema
}

// =====================================================================
// m12 FACTOR HUMANO
//    Preferencias = campos personalizados de usuarios.
//    Presencia = eventos persona_llega / persona_sale.
//    Bienestar (sueño, pasos) = lecturas con capacidades sensibles.
// =====================================================================

Table necesidades_accesibilidad [headercolor: #e377c2] {
  id_necesidad int [pk, increment]
  id_usuario int [not null, ref: > usuarios.id_usuario]
  id_tipo int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_necesidad']
  descripcion varchar(255)
  ajustes json [note: 'Ejemplo: {"alertas": ["voz", "luz"]}']
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table intervenciones_usuario [headercolor: #e377c2] {
  id_intervencion bigint [pk, increment]
  id_usuario int [not null, ref: > usuarios.id_usuario]
  id_ejecucion bigint [ref: > ejecuciones_automatizacion.id_ejecucion]
  id_dispositivo int [ref: > dispositivos.id_dispositivo]
  accion_sistema varchar(100) [not null]
  accion_usuario varchar(100) [not null]
  id_motivo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: motivo_intervencion']
  fecha datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Cuando la persona corrige al sistema. Es la retroalimentación con la que aprenden los modelos. Sync: subida'
}

Table encuestas [headercolor: #e377c2] {
  id_encuesta int [pk, increment]
  nombre varchar(100) [not null, note: 'Ejemplo: SUS (usabilidad), satisfacción con el módulo de agua']
  descripcion varchar(255)
  id_modulo tinyint [ref: > modulos.id_modulo]
  activa boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Cuestionarios para evaluar el sistema en la tesis. Sync: bidireccional (mas_reciente)'
}

Table preguntas_encuesta [headercolor: #e377c2] {
  id_pregunta int [pk, increment]
  id_encuesta int [not null]
  orden tinyint [not null]
  texto varchar(255) [not null]
  tipo_dato tipo_valor [not null]
  escala_min tinyint
  escala_max tinyint
  id_catalogo smallint [ref: > catalogos.id_catalogo, note: 'Opciones si tipo_dato = lista']
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table respuestas_encuesta [headercolor: #e377c2] {
  id_respuesta bigint [pk, increment]
  id_pregunta int [not null, ref: > preguntas_encuesta.id_pregunta]
  id_usuario int [not null, ref: > usuarios.id_usuario]
  valor_numero decimal(8,2)
  valor_texto text
  id_valor int [ref: > catalogo_valores.id_valor, note: 'Catálogo: cualquiera (el de la pregunta)']
  fecha datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: subida'
}

Table tratamientos_medicos [headercolor: #e377c2] {
  id_tratamiento int [pk, increment]
  id_usuario int [not null, ref: > usuarios.id_usuario]
  id_articulo int [ref: > articulos.id_articulo, note: 'El medicamento en el inventario']
  medicamento varchar(100) [not null]
  dosis varchar(50) [not null]
  cada_horas tinyint [not null]
  primera_toma datetime [not null]
  fecha_fin date
  activo boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: local'
}

Table tomas_medicamento [headercolor: #e377c2] {
  id_toma bigint [pk, increment]
  id_tratamiento int [not null]
  programada_para datetime [not null]
  tomada_en datetime
  omitida boolean [not null, default: false]
  origen origen_registro [note: 'manual = la persona confirmó; dispositivo = dispensador']
  Note: 'Si no se confirma se crea el evento toma_omitida, sin mandar el detalle médico. Sync: local'
}

Table contactos_emergencia [headercolor: #e377c2] {
  id_contacto int [pk, increment]
  id_usuario int [ref: > usuarios.id_usuario, note: 'NULL = de toda la casa']
  nombre varchar(100) [not null]
  id_parentesco int [ref: > catalogo_valores.id_valor, note: 'Catálogo: parentesco']
  telefono varchar(20) [not null]
  email varchar(150)
  prioridad tinyint [not null, default: 1]
  nivel_minimo tinyint [not null, default: 4, note: 'Se le avisa de eventos con este nivel o más']
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Ref: preguntas_encuesta.id_encuesta > encuestas.id_encuesta [delete: cascade]
Ref: tomas_medicamento.id_tratamiento > tratamientos_medicos.id_tratamiento [delete: cascade]

TableGroup m12_factor_humano {
  necesidades_accesibilidad
  intervenciones_usuario
  encuestas
  preguntas_encuesta
  respuestas_encuesta
  tratamientos_medicos
  tomas_medicamento
  contactos_emergencia
}

// =====================================================================
// m13 MASCOTAS
// =====================================================================

Table mascotas [headercolor: #8c564b] {
  id_mascota int [pk, increment]
  nombre varchar(60) [not null]
  id_especie int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: especie']
  id_raza int [ref: > catalogo_valores.id_valor, note: 'Catálogo: raza (su valor padre es la especie)']
  fecha_nacimiento date
  peso_kg decimal(5,2)
  microchip varchar(20) [unique]
  esterilizada boolean
  id_usuario_responsable int [ref: > usuarios.id_usuario]
  id_dispositivo_collar int [ref: > dispositivos.id_dispositivo]
  foto_url varchar(255)
  activa boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sexo, color o carácter van como campos personalizados. Sync: bidireccional (mas_reciente)'
}

Table salud_mascota [headercolor: #8c564b] {
  id_registro int [pk, increment]
  id_mascota int [not null, ref: > mascotas.id_mascota]
  id_tipo int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_atencion_mascota']
  descripcion varchar(255) [not null]
  fecha date [not null]
  proxima_fecha date
  veterinario varchar(100)
  costo decimal(10,2)
  id_documento int [ref: > documentos.id_documento]
  id_transaccion bigint [ref: > transacciones.id_transaccion]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table horarios_alimentacion [headercolor: #8c564b] {
  id_horario int [pk, increment]
  id_mascota int [not null]
  hora time [not null]
  porcion_g smallint [not null]
  id_articulo_alimento int [ref: > articulos.id_articulo]
  id_dispositivo_comedero int [ref: > dispositivos.id_dispositivo]
  activo boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table registro_alimentacion [headercolor: #8c564b] {
  id_registro bigint [pk, increment]
  id_mascota int [not null, ref: > mascotas.id_mascota]
  id_horario int [ref: > horarios_alimentacion.id_horario]
  id_articulo_alimento int [ref: > articulos.id_articulo]
  servido_g smallint [not null]
  consumido_g smallint
  fecha datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Cada porción servida se descuenta del inventario. Sync: subida'
}

Ref: horarios_alimentacion.id_mascota > mascotas.id_mascota [delete: cascade]

TableGroup m13_mascotas {
  mascotas
  salud_mascota
  horarios_alimentacion
  registro_alimentacion
}

// =====================================================================
// m14 INVENTARIO DEL HOGAR: consumibles y bienes durables
// =====================================================================

Table articulos [headercolor: #7b4173] {
  id_articulo int [pk, increment]
  nombre varchar(100) [not null]
  id_categoria int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: categoria_articulo (jerárquico: Alimento > Lácteos)']
  id_unidad smallint [not null, ref: > unidades.id_unidad]
  cantidad_actual decimal(10,3) [not null, default: 0]
  cantidad_minima decimal(10,3) [not null, default: 0]
  cantidad_reorden decimal(10,3)
  perecedero boolean [not null, default: false]
  fecha_caducidad date
  codigo_barras varchar(50) [unique]
  id_zona int [ref: > zonas.id_zona]
  id_categoria_gasto smallint [ref: > categorias_gasto.id_categoria]
  precio_promedio decimal(10,2)
  origen origen_registro [not null, default: 'manual', note: 'modelo = reconocido por la cámara del refrigerador o por el ticket']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table articulo_alergenos [headercolor: #7b4173] {
  id_articulo int [not null]
  id_alergeno int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: alergeno']
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_articulo, id_alergeno) [pk]
  }
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table movimientos_inventario [headercolor: #7b4173] {
  id_movimiento bigint [pk, increment]
  id_articulo int [not null, ref: > articulos.id_articulo]
  direccion sentido [not null]
  id_motivo int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: motivo_movimiento']
  cantidad decimal(10,3) [not null]
  origen origen_registro [not null]
  referencia_tabla varchar(64)
  referencia_id varchar(100)
  id_transaccion bigint [ref: > transacciones.id_transaccion]
  id_usuario int [ref: > usuarios.id_usuario]
  fecha datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_articulo, fecha) [name: 'idx_movimientos_articulo_fecha']
  }
  Note: 'Un trigger actualiza cantidad_actual y crea el evento stock_bajo. Sync: subida'
}

Table lista_compras [headercolor: #7b4173] {
  id_item int [pk, increment]
  id_articulo int [ref: > articulos.id_articulo]
  descripcion_libre varchar(100)
  cantidad decimal(10,3)
  origen origen_registro [not null, default: 'manual', note: 'sistema = stock bajo o menú; modelo = predicción de lo que se va a acabar']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  id_usuario_agrega int [ref: > usuarios.id_usuario]
  agregado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  comprado_en datetime [note: 'NULL = pendiente']
  descartado boolean [not null, default: false]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table bienes_hogar [headercolor: #7b4173] {
  id_bien int [pk, increment]
  nombre varchar(100) [not null]
  id_categoria int [ref: > catalogo_valores.id_valor, note: 'Catálogo: categoria_bien']
  marca varchar(60)
  modelo varchar(60)
  numero_serie varchar(100)
  id_zona int [ref: > zonas.id_zona]
  id_dispositivo int [ref: > dispositivos.id_dispositivo, note: 'Si el aparato es inteligente']
  fecha_compra date
  precio_compra decimal(12,2)
  valor_estimado decimal(12,2)
  fin_garantia date
  id_estado int [ref: > catalogo_valores.id_valor, note: 'Catálogo: estado_bien']
  asegurado boolean [not null, default: false]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Sync: bidireccional (mas_reciente)'
}

Table servicios_mantenimiento [headercolor: #7b4173] {
  id_servicio int [pk, increment]
  id_bien int [ref: > bienes_hogar.id_bien]
  id_vehiculo int [ref: > vehiculos.id_vehiculo]
  id_tipo int [ref: > catalogo_valores.id_valor, note: 'Catálogo: tipo_mantenimiento']
  descripcion varchar(255) [not null]
  proveedor varchar(100)
  fecha date [not null]
  kilometraje int
  costo decimal(10,2)
  proxima_fecha date
  proximo_kilometraje int
  id_documento int [ref: > documentos.id_documento]
  id_transaccion bigint [ref: > transacciones.id_transaccion]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'CHECK: exactamente uno de id_bien o id_vehiculo. Sync: bidireccional (mas_reciente)'
}

Ref: articulo_alergenos.id_articulo > articulos.id_articulo [delete: cascade]

TableGroup m14_inventario {
  articulos
  articulo_alergenos
  movimientos_inventario
  lista_compras
  bienes_hogar
  servicios_mantenimiento
}

// =====================================================================
// m15 DIGITALIZACIÓN DE DOCUMENTOS
// =====================================================================

Table tipos_documento [headercolor: #6b6ecf] {
  id_tipo_documento smallint [pk, increment]
  codigo varchar(40) [not null, unique, note: 'ine, curp, factura, contrato, garantia, boleta...']
  nombre varchar(80) [not null]
  id_modulo tinyint [ref: > modulos.id_modulo]
  nivel_sensibilidad tinyint [not null, default: 2, note: '1 normal, 2 confidencial, 3 restringido']
  cifrado_obligatorio boolean [not null, default: true]
  permite_ocr boolean [not null, default: true, note: 'false en INE, CURP o acta: no se guarda su texto']
  tiene_vencimiento boolean [not null, default: false]
  dias_aviso_vencimiento smallint
  origen origen_registro [not null, default: 'manual', note: 'modelo = el clasificador de documentos encontró un tipo nuevo']
  id_modelo_ia smallint [ref: > modelos_ia.id_modelo_ia]
  aprobado boolean [not null, default: true]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Las reglas de privacidad viven en el tipo, no en el código. Sync: bidireccional (mas_reciente)'
}

Table documentos [headercolor: #6b6ecf] {
  id_documento int [pk, increment]
  id_tipo_documento smallint [not null, ref: > tipos_documento.id_tipo_documento]
  titulo varchar(150) [not null]
  id_usuario_titular int [ref: > usuarios.id_usuario]
  id_vehiculo int [ref: > vehiculos.id_vehiculo]
  id_mascota int [ref: > mascotas.id_mascota]
  id_bien int [ref: > bienes_hogar.id_bien]
  id_inscripcion int [ref: > inscripciones.id_inscripcion]
  nombre_archivo varchar(255) [not null]
  url_archivo varchar(255) [not null]
  mime_type varchar(100)
  tamano_bytes bigint
  hash_sha256 char(64) [not null]
  cifrado boolean [not null, default: true]
  nivel_sensibilidad tinyint [not null, note: 'Nunca menor que el de su tipo (lo valida un trigger)']
  texto_ocr mediumtext [note: 'NULL si el tipo no permite OCR']
  fecha_documento date
  fecha_vencimiento date
  origen origen_registro [not null, note: 'manual = foto o escáner; sistema = descarga o XML del SAT']
  id_usuario_sube int [ref: > usuarios.id_usuario]
  creado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_tipo_documento, fecha_vencimiento) [name: 'idx_documentos_vencimiento']
    hash_sha256 [name: 'idx_documentos_hash']
  }
  Note: '''
Índice FULLTEXT (titulo, texto_ocr) para buscar, por ejemplo, recibo de luz de marzo.
El tipo lo puede proponer el modelo de OCR; la propuesta queda en inferencias.
Sync: bidireccional (mas_reciente). El archivo viaja cifrado por separado.
'''
}

Table datos_factura [headercolor: #6b6ecf] {
  id_documento int [pk]
  folio_fiscal char(36) [not null, unique, note: 'UUID del SAT']
  rfc_emisor varchar(13) [not null]
  nombre_emisor varchar(255)
  rfc_receptor varchar(13) [not null]
  uso_cfdi char(4)
  metodo_pago char(3)
  forma_pago char(2)
  subtotal decimal(12,2) [not null]
  iva decimal(12,2) [not null, default: 0]
  total decimal(12,2) [not null]
  moneda char(3) [not null, default: 'MXN']
  fecha_emision datetime [not null]
  es_deducible boolean [not null, default: false]
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  Note: 'Datos exactos del XML del CFDI. Sync: bidireccional (mas_reciente)'
}

Table documento_etiquetas [headercolor: #6b6ecf] {
  id_documento int [not null]
  id_etiqueta int [not null, ref: > catalogo_valores.id_valor, note: 'Catálogo: etiqueta_documento']
  actualizado_en datetime [not null, default: `CURRENT_TIMESTAMP`]
  indexes {
    (id_documento, id_etiqueta) [pk]
  }
  Note: 'Sync: bidireccional (mas_reciente)'
}

Ref: datos_factura.id_documento - documentos.id_documento [delete: cascade]
Ref: documento_etiquetas.id_documento > documentos.id_documento [delete: cascade]

TableGroup m15_documentos {
  tipos_documento
  documentos
  datos_factura
  documento_etiquetas
}

# Hoja de ruta · Casa Inteligente para InnovaTec

Una casa que administra sola sus recursos (luz, agua, comida, dinero) y su seguridad. Se presenta con una **maqueta física**, un **panel web** y el modelo de [[Base de Datos]]. Los temas a cubrir están en [[Puntos abarcar]] y el estilo visual en [[Tesis "Casa Inteligente"/Prototipo Software/Diseño]].

## Qué se evalúa

En ediciones anteriores de InnovaTecNM se calificaron tres cosas: **memoria técnica**, **modelo de negocio** y **funcionamiento del prototipo**. En la etapa local de 2025, la defensa fue una exposición de 6 minutos a cargo de dos integrantes, más preguntas. No encontré la convocatoria vigente: hay que confirmar fechas y requisitos en innova.tecnm.mx.

Fuentes: [Convocatoria InnovaTecNM 2025](https://itvictoria.edu.mx/convocatorias/Convocatoria%20InnovaTecNM%202025_Of.pdf) · [Convocatoria InnovaTecNM 2022](https://www.itjiquilpan.edu.mx/documentos/EneJun22/Convocatoria_InnovaTecNM2022.pdf)

## Fases

- [ ] **1 · Esqueleto funcional** (23 nov 2026): hub local, panel en tiempo real, maqueta virtual, 13 automatizaciones y modo demostración. Código en `sistema/`; instrucciones en `sistema/README.md`.
- [ ] **2 · Base de datos:** SQLite en el hub con las tablas del núcleo (zonas, dispositivos, capacidades, estado_dispositivos, lecturas, eventos, alertas, automatizaciones). Historial y gráficas por día.
- [ ] **3 · Maqueta física:** ESP32 y sensores, comunicados con el hub por MQTT. La maqueta virtual se queda como respaldo.
- [ ] **4 · Módulos de software:** Dinero, Documentos, Inventario y Comida, Control parental, Mascotas, Educación y Transporte. Los que no son sensores viven en el panel.
- [ ] **5 · Inteligencia:** detectar consumos raros de agua y luz, predecir el recibo del bimestre y sugerir reglas.
- [ ] **6 · Seguridad del sistema:** usuarios y roles, inicio de sesión con tokens, HTTPS y una red separada para los aparatos.
- [ ] **7 · Entregables:** memoria técnica, modelo de negocio (lienzo Canvas), guion de 6 minutos, video y ensayo de la demo.

## La maqueta (fase 3)

Lo que hoy simula la maqueta virtual, con un componente sugerido para cada pieza:

| Módulo | En la maqueta | Componente sugerido |
|---|---|---|
| Energía | 5 luces con brillo y medidor de consumo | LEDs con PWM, INA219 |
| Energía | Temperatura, humedad y ventilador | DHT22, motor DC de 5 V con transistor |
| Agua | Tinaco, bomba, válvula, flujo y fuga | HC-SR04 o sensor de nivel, minibomba de 5 V con relé, servo SG90, YF-S201, sensor de agua |
| Seguridad | Puerta con cerradura, 2 sensores de movimiento y alarma | Servo SG90 con reed switch, 2 × HC-SR501, buzzer |
| Seguridad | Gas en la cocina | MQ-2 |
| Comida | Refrigerador: temperatura y puerta | DS18B20 con reed switch |
| Limpieza | Calidad del aire | MQ-135 |
| Cerebro | Todo lo anterior | 1 o 2 ESP32 DevKit, fuente de 5 V a 3 A |

## Guion corto de la demo

1. Encender y atenuar luces desde el celular: la maqueta responde al instante.
2. Modo **Fuera de casa**: se apagan las luces, se bloquea la puerta y se arma la alarma.
3. Movimiento en la sala: suena la alarma, se encienden las luces y empieza la cuenta para avisar a la policía, con un botón de **falso positivo**. Son los "nuevos perros guardianes" de la idea original.
4. Fuga de agua: la válvula se cierra sola y llega la alerta.
5. Tinaco bajo: la bomba se enciende sola y se apaga cuando se llena.
6. Cierre: cada regla es un dato (`maqueta.json` ↔ tabla `automatizaciones`), así que se agrega una nueva sin programar.

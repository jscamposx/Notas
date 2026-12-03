---
tags: [tarjetas]
fuente: "[[Ofuscación de código]]"
---
#flashcards/tesis/ofuscacion

# Tarjetas: Ofuscación de código

Fuente: [[Ofuscación de código]]

¿Qué es la ofuscación de código?::Transformar un programa para que sea difícil de leer y analizar sin cambiar lo que hace.

¿Por qué la ofuscación es de "doble uso"?::Los desarrolladores la usan para proteger su código y los atacantes para esconder malware y evadir defensas.

Minificación vs. ofuscación vs. cifrado
?
- Minificación: reduce tamaño; no protege.
- Ofuscación: dificulta entender el código; solo retrasa.
- Cifrado: los datos no se leen sin la llave; protege si la llave está a salvo.

¿Por qué es un error confundir ofuscación con cifrado?::Si el código ofuscado se ejecuta en la máquina del usuario, la "llave" para desocultarlo viaja con él.

Las tres medidas de Collberg, Thomborson y Low (1997)
?
- Potencia: cuánto confunde a una persona.
- Resiliencia: cuánto resiste a un desofuscador automático.
- Costo: cuánto se pierde en rendimiento y tamaño.

¿Qué demostraron Barak et al. (2001)?::Que la ofuscación de "caja negra virtual" es imposible en general.

¿Qué noción más débil propone Barak et al.?::La ofuscación por indistinguibilidad (iO).

¿Por qué la ofuscación contradice el principio de Kerckhoffs?::Kerckhoffs exige seguridad aunque el atacante conozca todo menos la llave; la ofuscación depende de que no entienda el sistema.

¿Qué es un predicado opaco?::Una condición cuyo resultado conoce el autor pero no el analista, como `if ((x*x) % 4 < 2)`.

¿Qué es el aplanamiento del flujo de control?::Convertir la lógica en un bucle con un `switch` que despacha bloques, ocultando el orden real.

¿Qué es la virtualización como técnica de ofuscación?::Traducir el código a un bytecode propio con su intérprete (VMProtect, KoiVM).

Los tres niveles de ofuscación en JavaScript (Talos)::Ocultamiento estático, ocultamiento en ejecución (`eval`, empaquetado) y anti-análisis (trampas de depurador, detección de DevTools).

¿Qué es JSFuck?::Una forma extrema de escribir JavaScript usando solo seis caracteres.

Según OWASP, ¿cuál es la única forma de proteger por completo el JavaScript?::No ejecutarlo en un entorno no confiable.

¿Cómo trata OWASP MASVS la ofuscación en móviles?::Como necesaria pero no suficiente: debe combinarse con detección de manipulación, depuración y dispositivos alterados.

¿Qué técnica de MITRE ATT&CK corresponde a la ofuscación?::T1027 – Obfuscated Files or Information, en la táctica de evasión de defensas.

¿Qué descubrió Claroty Team82 (2022) sobre los WAF?::Agregar sintaxis JSON a una inyección SQL burlaba los WAF de Palo Alto, AWS, Cloudflare, F5 e Imperva.

Defensa real contra la inyección SQL::Consultas parametrizadas (no concatenar datos); el WAF es solo una capa extra.

¿Qué logró Unit 42 (Hu et al., 2024) reescribiendo malware con un LLM?::Cambiar el veredicto a "benigno" en el 88 % de las muestras; una pasó de 13 detecciones en VirusTotal a 0.

¿Por qué la IA cambió el problema de la ofuscación según Kaspersky?::Los LLM generan variantes casi ilimitadas: el problema ya no es el volumen sino la variedad.

¿Qué es CASCADE de Google?::Un sistema que combina Gemini con una representación intermedia del compilador para desofuscar JavaScript, en producción.

¿Qué mostró JsDeObsBench (CCS 2025)?::Los LLM desofuscan bien la compactación pero no tanto las cadenas, y el 37 % de su código no se ejecuta bien.

¿Es la ofuscación en la línea de comandos una señal de ataque?::Cisco la ve como fuerte indicio; Kaspersky como señal débil. Debe subir la sospecha, no probar un ataque.

Conclusión de comunidad, industria y teoría sobre la oscuridad::Sirve como capa, nunca como base.

¿Por qué no poner secretos en variables `VITE_`?::Porque se copian al bundle público del frontend.

¿Cómo proteger el firmware del ESP32?::Cifrado de flash en modo *release* + *secure boot*; el modo de desarrollo no protege.

¿Dónde deben vivir las llaves de API y la autorización en la casa inteligente?::En el hub o servidor, no en el cliente.

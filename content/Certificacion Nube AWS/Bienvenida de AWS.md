## Modelo cliente-servidor y pago por uso en AWS

### 1. Modelo cliente-servidor

En el modelo cliente-servidor, el **cliente** realiza una solicitud y el **servidor** se encarga de atenderla. El servidor primero valida la petición, verifica que puede realizarla y, si todo es correcto, procesa la solicitud y entrega al cliente lo solicitado.

**Analogía de la cafetería:**  
Imagina una cafetería con dos personas: el **cliente** y el **barista**. El cliente solicita un café —previamente pagado—, el barista recibe la petición, prepara el café y finalmente se lo entrega al cliente. De forma similar, en el modelo cliente-servidor el cliente hace una petición, el servidor la recibe, la valida, la procesa y devuelve la respuesta.

### 2. Pago por uso y elasticidad en AWS

Un concepto muy relacionado con AWS es el de **“pagas por lo que usas”**. Algunas aplicaciones tienen una demanda variable: en ciertos momentos reciben más clientes y necesitan más recursos, y en otros momentos la demanda baja.

AWS ofrece opciones para **aumentar los recursos cuando son necesarios** —siempre que la nube esté bien configurada— y también para **retirarlos o reducirlos cuando la demanda disminuye**. Así, el servicio se ajusta a la necesidad real y el costo funciona bajo el modelo de pago por uso: se paga por los recursos que realmente se consumen.

---

**Versión resumida para repaso:**

- **Cliente-servidor:** el cliente solicita, el servidor valida y verifica que puede atender, procesa y entrega lo solicitado.
    
- **Analogía cafetería:** cliente pide café → barista recibe, prepara y entrega; el cliente paga antes.
    
- **AWS y pago por uso:** la demanda fluctúa; AWS permite escalar recursos cuando hace falta y reducirlos cuando baja, pagando solo por lo que se usa.
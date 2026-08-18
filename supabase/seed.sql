insert into public.clientes (id, nombre, telefono, email, direccion) values
  ('11111111-1111-1111-1111-111111111111', 'Juan Pérez', '70011223', 'juan.perez@example.com', 'Av. Busch 1234, La Paz'),
  ('22222222-2222-2222-2222-222222222222', 'María Quispe', '71122334', null, 'Calle Sagárnaga 456, La Paz'),
  ('33333333-3333-3333-3333-333333333333', 'Taller Los Andes SRL', '2225566', 'contacto@losandes.example.com', 'El Alto, Zona Villa Adela');

-- Placas escritas "sucias" a propósito: el trigger debe normalizarlas.
insert into public.vehiculos (cliente_id, placa, marca, modelo, anio, color) values
  ('11111111-1111-1111-1111-111111111111', '1234-abc', 'Toyota', 'Corolla', 2015, 'Blanco'),
  ('11111111-1111-1111-1111-111111111111', '4567 XYZ', 'Nissan', 'Sentra', 2019, 'Gris'),
  ('22222222-2222-2222-2222-222222222222', '890def', 'Suzuki', 'Vitara', 2012, 'Rojo');

-- Migration unit 1: schema_changes
-- Transaction mode: transactional
-- Boundary reason: default

SET check_function_bodies = false;

CREATE FUNCTION public.normalizar_placa()
  RETURNS TRIGGER
  LANGUAGE plpgsql
  AS $function$
begin
  new.placa := upper(regexp_replace(coalesce(new.placa, ''), '[^A-Za-z0-9]', '', 'g'));
  return new;
end;
$function$;

CREATE TABLE public.vehiculos (
  id         uuid                     DEFAULT gen_random_uuid() NOT NULL,
  cliente_id uuid                     NOT NULL,
  placa      text                     NOT NULL,
  marca      text,
  modelo     text,
  anio       smallint,
  color      text,
  creado_en  timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE public.vehiculos
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.vehiculos
  ADD CONSTRAINT vehiculos_anio_valido CHECK (anio IS NULL OR anio >= 1900 AND anio <= 2100);

ALTER TABLE public.vehiculos
  ADD CONSTRAINT vehiculos_cliente_id_fkey FOREIGN KEY (cliente_id) REFERENCES public.clientes(id) ON DELETE RESTRICT;

ALTER TABLE public.vehiculos
  ADD CONSTRAINT vehiculos_pkey PRIMARY KEY (id);

ALTER TABLE public.vehiculos
  ADD CONSTRAINT vehiculos_placa_formato CHECK (placa ~ '^[A-Z0-9]{4,10}$'::text);

ALTER TABLE public.vehiculos
  ADD CONSTRAINT vehiculos_placa_unica UNIQUE (placa);

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.vehiculos TO anon;

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.vehiculos TO authenticated;

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.vehiculos TO service_role;

CREATE INDEX vehiculos_cliente_id_idx ON public.vehiculos (cliente_id);

CREATE TRIGGER vehiculos_normalizar_placa
  BEFORE INSERT OR UPDATE OF placa ON public.vehiculos
  FOR EACH ROW
  EXECUTE FUNCTION public.normalizar_placa();
-- Migration unit 1: schema_changes
-- Transaction mode: transactional
-- Boundary reason: default

CREATE TABLE public.clientes (
  id        uuid                     DEFAULT gen_random_uuid() NOT NULL,
  nombre    text                     NOT NULL,
  telefono  text,
  email     text,
  direccion text,
  creado_en timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE public.clientes
  ENABLE ROW LEVEL SECURITY;

ALTER TABLE public.clientes
  ADD CONSTRAINT clientes_pkey PRIMARY KEY (id);

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.clientes TO anon;

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.clientes TO authenticated;

GRANT MAINTAIN, REFERENCES, TRIGGER, TRUNCATE ON public.clientes TO service_role;
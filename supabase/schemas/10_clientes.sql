create table if not exists public.clientes (
  id uuid primary key default gen_random_uuid(),
  nombre text not null,
  telefono text,
  email text,
  direccion text,
  creado_en timestamptz not null default now()
);

alter table public.clientes enable row level security;

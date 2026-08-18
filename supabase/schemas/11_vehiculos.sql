-- Normaliza la placa: mayúsculas, sin espacios ni separadores.
create or replace function public.normalizar_placa()
returns trigger
language plpgsql
as $$
begin
  new.placa := upper(regexp_replace(coalesce(new.placa, ''), '[^A-Za-z0-9]', '', 'g'));
  return new;
end;
$$;

create table if not exists public.vehiculos (
  id uuid primary key default gen_random_uuid(),
  cliente_id uuid not null references public.clientes (id) on delete restrict,
  placa text not null,
  marca text,
  modelo text,
  anio smallint,
  color text,
  creado_en timestamptz not null default now(),
  constraint vehiculos_placa_unica unique (placa),
  constraint vehiculos_placa_formato check (placa ~ '^[A-Z0-9]{4,10}$'),
  constraint vehiculos_anio_valido check (anio is null or anio between 1900 and 2100)
);

create trigger vehiculos_normalizar_placa
  before insert or update of placa on public.vehiculos
  for each row execute function public.normalizar_placa();

create index if not exists vehiculos_cliente_id_idx on public.vehiculos (cliente_id);

alter table public.vehiculos enable row level security;

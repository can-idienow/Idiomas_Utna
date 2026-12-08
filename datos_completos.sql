-- Supabase > SQL Editor. Exige carrera, modalidad y periodo en todo alumno nuevo o editado.
-- ("not valid": no toca los registros viejos, solo valida los que se inserten o modifiquen)
alter table public.alumnados drop constraint if exists alumnados_completo_chk;
alter table public.alumnados add constraint alumnados_completo_chk
  check (btrim(carrera) <> '' and btrim(modalidad) <> '' and btrim(periodo) <> '') not valid;

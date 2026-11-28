BEGIN;

-- These internal tables are accessed through trusted server connections.
REVOKE ALL PRIVILEGES ON TABLE public.configuracoes_sistema, public.arquivos_antimalware
FROM PUBLIC, anon, authenticated;

ALTER TABLE public.configuracoes_sistema ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.arquivos_antimalware ENABLE ROW LEVEL SECURITY;

DO $$
BEGIN
  -- Prisma's shadow database can replay migrations without a ledger table.
  IF to_regclass('public._prisma_migrations') IS NOT NULL THEN
    REVOKE ALL PRIVILEGES ON TABLE public._prisma_migrations FROM PUBLIC, anon, authenticated;
    ALTER TABLE public._prisma_migrations ENABLE ROW LEVEL SECURITY;
  END IF;
END $$;

COMMIT;

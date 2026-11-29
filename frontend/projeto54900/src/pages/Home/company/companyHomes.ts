// Registro das Homes (landing pages) por empresa: slug da empresa -> componente da Home.
// Empresa sem entrada usa a `default` (ver pages/Home/CompanyHome.tsx).
//
// Para criar a Home de uma empresa: criar `pages/Home/company/<Slug>Home.tsx` e acrescentar uma linha
// aqui, com o slug exatamente como esta em company_manager.slug (ex.: tryikads: TryikadsHome).

import type { ComponentType } from 'react';

import DefaultHome from '@/pages/Home/company/DefaultHome';
import HelcioAngelo70222Home from '@/pages/Home/company/HelcioAngelo70222Home';
import IsquierdoHome from '@/pages/Home/company/IsquierdoHome';
import JcfroesHome from '@/pages/Home/company/JcfroesHome';
import Menezes22001Home from '@/pages/Home/company/Menezes22001Home';
import PaesHome from '@/pages/Home/company/PaesHome';
/*
CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:07:37
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\pages\Home\company\companyHomes.ts
LINHA ADICIONADA - linha 23 neste arquivo editado: import SalvinoOliveiraHome from '@/pages/Home/company/SalvinoOliveiraHome';
Antes de : import PaesHome from '@/pages/Home/company/PaesHome';
Depois de : import TryikadsHome from '@/pages/Home/company/TryikadsHome';
Motivo: registrar a Home unica (dashboard 2024 + 2026) da salvino-oliveira.
*/
import SalvinoOliveiraHome from '@/pages/Home/company/SalvinoOliveiraHome';
import TryikadsHome from '@/pages/Home/company/TryikadsHome';

export const COMPANY_HOMES: Readonly<Record<string, ComponentType>> = {
  default: DefaultHome,
  tryikads: TryikadsHome,
  menezes22001: Menezes22001Home,
  'helcio-angelo-70222': HelcioAngelo70222Home,
  paes55: PaesHome,
  isquierdo22077: IsquierdoHome,
  jcfroes: JcfroesHome,
  /*
  CODE/REVIEW - Gustavo Hammes - 29-11-2026 - 13:07:37
  Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\frontend\projeto54900\src\pages\Home\company\companyHomes.ts
  LINHA ADICIONADA - linha 42 neste arquivo editado:   'salvino-oliveira': SalvinoOliveiraHome,
  Antes de :   jcfroes: JcfroesHome,
  Depois de : };
  Motivo: a salvino-oliveira deixa de cair na Home default (cards) e passa a abrir o dashboard eleitoral 2024 + 2026.
  */
  'salvino-oliveira': SalvinoOliveiraHome,
};

/** Slug usado quando a URL nao traz empresa e como Home de quem nao tem a propria. */
export const DEFAULT_HOME_SLUG = 'default';

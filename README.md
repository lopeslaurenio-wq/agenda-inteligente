# Agenda Inteligente

Aplicação web instalável (PWA) para agenda, cronograma, alarmes, backup e integrações.

## Recursos
- Compromissos com data, horário, duração, categoria e lembretes.
- Calendário mensal e visão de próximos compromissos.
- Tarefas com prazo, prioridade e conclusão.
- Alarmes e notificações no navegador (exigem página ativa).
- Backup e restauração JSON.
- Integração OAuth com Google Calendar: importar eventos e enviar compromissos.
- Integração Supabase Auth por link mágico e sincronização manual com RLS.
- PWA e cache offline básico.

## Supabase
O projeto Supabase separado é `yikrwqliyeipaimcdibx` na região São Paulo. A migração em `supabase/migrations/` cria `public.app_items` com Row Level Security. Configure Authentication > URL Configuration com o domínio de produção e Redirect URLs. Use apenas chave publicável/anon no navegador; nunca use `service_role`.

## Google Calendar
Ative Google Calendar API no Google Cloud, configure OAuth consent screen e crie credencial OAuth do tipo Web application. Adicione o domínio de produção em Authorized JavaScript origins. Cole o Client ID no app; não coloque Client Secret no navegador.

## Publicação
Site estático. Pode ser hospedado no Netlify ou GitHub Pages com HTTPS. `index.html` é o ponto de entrada.

## Limitações
A sincronização Supabase desta versão é acionada manualmente e requer login por e-mail. Não há sincronização contínua/automática nem resolução de conflitos. Alarmes de navegador não são garantidos com a página fechada ou aparelho suspenso. Eventos importados do Google são copiados localmente; alterações posteriores não são sincronizadas automaticamente.
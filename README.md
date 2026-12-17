# Agenda Inteligente

Aplicação web instalável (PWA) para agenda pessoal, cronograma, alarmes e integração opcional com Google Calendar.

## Recursos disponíveis
- Cadastro, edição e exclusão de compromissos, tarefas e alarmes.
- Calendário mensal e lista de próximos compromissos.
- Tarefas com prazo, prioridade e conclusão.
- Alarmes locais e lembretes do navegador enquanto a página está ativa.
- Backup e restauração em JSON.
- Login Supabase por link mágico e sincronização manual/automática quando o usuário está autenticado.
- Atualizações em tempo real via Supabase Realtime.
- Google Calendar OAuth: importar eventos (incluindo eventos de dia inteiro) e criar/atualizar eventos enviados pelo app.
- PWA instalável e cache offline básico.

## Publicação
- Repositório: https://github.com/lopeslaurenio-wq/agenda-inteligente
- Site: https://lopeslaurenio-wq.github.io/agenda-inteligente/
- Deploy automático pelo GitHub Actions a cada push na branch main.

## Supabase
Projeto separado: `yikrwqliyeipaimcdibx`, região São Paulo.
A tabela `public.app_items` usa Row Level Security para restringir registros ao usuário autenticado. A tabela foi adicionada à publicação `supabase_realtime`.
Configure em Authentication > URL Configuration o site URL e redirect URL:
`https://lopeslaurenio-wq.github.io/agenda-inteligente/**`.
Use somente a chave publicável/anon no frontend; nunca exponha `service_role`.

## Google Calendar
A Google Calendar API precisa estar ativada no projeto Google Cloud. O OAuth Client ID usado no app é uma credencial pública de navegador; não colocar Client Secret no frontend.
Configure a origem JavaScript autorizada:
`https://lopeslaurenio-wq.github.io`.
Mantenha o app em Testing e adicione a conta Google que fará o teste como test user. A autorização é concedida pelo próprio usuário no botão “Conectar Google”. O token OAuth atual permanece em memória da sessão do navegador e pode exigir reconexão após recarregar/expirar.
A sincronização do calendário é acionada pelo usuário; não há sincronização bidirecional contínua em background nem tratamento automático de exclusões feitas diretamente no Google.

## Limitações importantes
- Alarmes e lembretes do navegador exigem que o app esteja aberto/ativo; navegadores e sistemas móveis podem suspender temporizadores. Não há garantia de disparo com o navegador fechado ou aparelho desligado.
- A sincronização Supabase exige login no mesmo e-mail em cada aparelho. A sincronização local/nuvem depende de conexão de internet.
- O app não é um aplicativo nativo e não oferece notificações push de servidor.
- Recursos gratuitos estão sujeitos aos limites/cotas dos respectivos provedores.

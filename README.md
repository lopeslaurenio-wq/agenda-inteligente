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
- GitHub Pages publica diretamente da branch `gh-pages`, pasta raiz (`/`). Para atualizar o site, sincronize os arquivos estáticos da branch `main` para `gh-pages`.
- O workflow `.github/workflows/pages.yml` permanece no repositório, mas não é a fonte ativa de publicação.

## Supabase
Projeto separado: `yikrwqliyeipaimcdibx`, região São Paulo, status ACTIVE_HEALTHY.
A tabela `public.app_items` usa Row Level Security e políticas para restringir leitura, inserção e atualização aos registros do próprio usuário autenticado. A tabela está na publicação `supabase_realtime`.
O frontend usa somente a chave publicável. Nunca exponha `service_role`.
A sincronização entre dispositivos exige login com o mesmo e-mail em cada aparelho e conexão à internet.

## Google Calendar
- API Google Calendar habilitada no projeto Google Cloud.
- OAuth Client ID de navegador configurado com a origem JavaScript `https://lopeslaurenio-wq.github.io`.
- Aplicativo OAuth está em modo Testing e a conta autorizada como test user precisa concluir a autorização Google no próprio navegador.
- O fluxo usa Google Identity Services token client; para esse fluxo de token no navegador, a origem JavaScript é usada e um redirect URI não é necessário.
- A conexão ainda precisa ser concluída pelo titular da conta no desafio de segurança do Google. O app não cria, importa ou altera eventos até a autorização e ação do usuário.
- A autorização vale durante a sessão do navegador e pode exigir reconexão após expirar/recarregar.

## Limitações conhecidas
- Alarmes e lembretes dependem de o app estar aberto/ativo. Navegadores e sistemas móveis podem suspender temporizadores; não há garantia de disparo com o navegador fechado ou aparelho desligado.
- O app não oferece notificações push de servidor nem alarme nativo em segundo plano.
- A sincronização Google é iniciada pelo usuário; não é sincronização bidirecional contínua em background e exclusões feitas diretamente no Google não são propagadas automaticamente.
- Recursos gratuitos estão sujeitos aos limites e cotas dos provedores.

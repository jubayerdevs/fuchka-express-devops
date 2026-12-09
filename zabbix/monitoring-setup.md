# Zabbix setup checklist
1. Copy `.env.example` to `.env`; set a strong ZABBIX_DB_PASSWORD and never commit `.env`.
2. Start with `docker compose up -d`; open `http://ZABBIX_HOST:8089`.
3. Install Agent 2 on shop and accounts-pc; configure active/passive server addresses and unique hostnames.
4. Configure EC2 agent auto-registration using host metadata `FUCHKA_EID_EC2`.
5. Add an HTTP agent item or web scenario for `https://YOUR_SHOP_URL/health`.
6. Add triggers: CPU >80% for 5m, disk >85%, backend unavailable, Jenkins unavailable.
7. Configure Telegram/email media type and actions; keep tokens in Zabbix secrets/macros.
8. Build War Room dashboard with host availability, CPU, memory, disk, and Problems widgets.
9. Export your own dashboard/templates to this directory.


# PoC - Banco de Dados Açaí Town (Modelo To-Be)

📍 **Status:** CONCLUÍDO E TESTADO

Este repositório contém os scripts oficiais usados na Prova de Conceito da FATEC Tatuí.

## 🔹 Conteúdo
- `poc_acaitown.sql` — criação das tabelas normalizadas + inserts + testes.

## 🔹 Evidências de Funcionamento
As tabelas foram criadas e populadas com sucesso em um ambiente PostgreSQL (NeonDB).

Exemplo de teste utilizado:

```sql
SELECT p.nome, m.tipo_mov, m.quantidade, m.data_mov
FROM movimentacao_estoque m
JOIN produtos p ON p.id_produto = m.id_produto;
```

## 🔗 Como usar
1. Abra seu banco PostgreSQL.
2. Execute o arquivo `poc_acaitown.sql`.
3. Rode as consultas de teste.
4. Confirme o funcionamento do modelo To-Be.

---
✔ Este repositório serve como prova formal da PoC.

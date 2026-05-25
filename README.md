# my-ai-test-cursor

长者康养 / 慢病智能体相关数据与 SQL 维度库。

## 目录结构

```
智能体/
├── 临时提示词                 # 数据集规划与模块清单
├── 康养数据集描述与价值.xlsx     # 数据集说明
├── API_TEST_TEMPLATE.md       # API 测试模板
├── URL_TO_SQL_TEMPLATE.md     # URL 转 SQL 模板
├── 慢病智能体/                 # 慢病智能体（待扩展）
├── 长者档案数据集/
│   └── 长者数据建表            # 长者档案 Doris 建表与数据
└── 长者睡眠库/
    ├── 睡眠音乐表.sql          # dim_ec_elder_sleep_music
    ├── 睡眠风险库.sql          # dim_ec_elder_sleep_risk
    ├── 睡眠方案库.sql          # dim_ec_elder_sleep_plan
    └── 睡眠疾病库.sql          # dim_ec_elder_sleep_disease
```

## 数据库

目标 Doris 库：`global_model_ec_dim`

| 表名 | 说明 |
|------|------|
| `dim_ec_elder_sleep_music` | 助眠音乐维度 |
| `dim_ec_elder_sleep_risk` | 睡眠风险维度 |
| `dim_ec_elder_sleep_plan` | 睡眠干预方案维度 |
| `dim_ec_elder_sleep_disease` | 睡眠相关疾病维度 |

## 使用说明

1. 在 Doris 中执行对应 `.sql` 文件的 `CREATE TABLE` 与 `INSERT` 语句。
2. 可使用 [sql-file-importer](https://github.com/) 技能脚本批量导入（每批 100 行，带限速）。

## 数据来源

睡眠库数据参考 AASM、WHO、NICE、ADA 等指南及公开文献；中国五行音乐部分参考辽宁中医杂志 2025、中华全科医学 2021 等。

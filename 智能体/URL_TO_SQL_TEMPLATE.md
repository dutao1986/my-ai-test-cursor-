# 网页转 Doris SQL 模板

后续如果你要读取指定 URL 的网页内容，并生成 Doris 建表 SQL、mock 数据 SQL 和接口测试信息，可以按这个模板填写。

## 1. 网页信息

- 目标 URL：
- 网页类型：
  - 普通网页 HTML
- 网页内容主要是什么：
  - 例如：新闻列表 / 商品列表 / 公告页面 / 文章详情 / 表格数据
- 是否需要登录才能访问网页：
  - 是 / 否
- 是否需要翻页：
  - 是 / 否
- 是否需要读取多个 URL：
  - 是 / 否

## 2. 想提取的字段

| 字段中文名 | 字段英文名 | 示例值 | Doris 类型 | 是否必填 | 说明 |
|---|---|---|---|---|---|
| 唯一 ID | id | 1 | BIGINT | 是 | 主键或去重字段 |
| 标题 | title | 示例标题 | STRING | 是 | 从网页中提取的标题 |
| 来源链接 | source_url | https://example.com/page | STRING | 是 | 原始网页地址 |
| 抓取时间 | crawl_time | 2026-05-18 11:00:00 | DATETIME | 是 | 抓取或生成数据的时间 |

可以继续添加字段，例如：

| 字段中文名 | 字段英文名 | 示例值 | Doris 类型 | 是否必填 | 说明 |
|---|---|---|---|---|---|
| 发布时间 | publish_time | 2026-05-18 10:00:00 | DATETIME | 否 | 网页中的发布时间 |
| 分类 | category | 财经 | STRING | 否 | 页面分类 |
| 摘要 | summary | 这是一段摘要 | STRING | 否 | 内容摘要 |
| 正文 | content | 这是一段正文 | STRING | 否 | 页面正文 |
| 图片地址 | image_url | https://example.com/a.png | STRING | 否 | 图片链接 |

## 3. Doris 表信息

- 数据库名：
- 表名：
- 表用途：
- 表模型：
  - 默认：`DUPLICATE KEY` 明细模型
- 主键 / 去重字段：
  - 默认：`id`
- 是否分区：
  - 否 / 是
- 分区字段：
  - 例如：`crawl_time`
- 分桶字段：
  - 默认：`id`
- 分桶数量：
  - 测试默认：`10`
- 副本数：
  - 测试默认：`1`

## 4. Mock 数据要求

- 需要生成多少条 mock 数据：
  - 例如：`10`
- 数据是否要接近真实网页：
  - 是 / 否
- 是否需要中文数据：
  - 是 / 否
- 是否需要覆盖异常情况：
  - 空标题
  - 空发布时间
  - 重复数据
  - 超长正文
  - 特殊字符

## 5. 最终要生成的 SQL 文件

建议生成以下 3 个文件：

- 建表 SQL：
  - `sql/表名.schema.sql`
- Mock 数据 SQL：
  - `sql/表名.mock.sql`
- 完整 SQL：
  - `sql/表名.all.sql`

## 6. Doris SQL 默认规则

如果你没有特殊要求，可以默认使用下面规则：

- 使用明细模型：`DUPLICATE KEY(id)`
- 文本字段：`STRING`
- 时间字段：`DATETIME`
- 整数字段：`BIGINT`
- 金额或小数字段：`DECIMAL(18, 2)`
- 测试副本数：`replication_num = 1`
- 测试分桶：`DISTRIBUTED BY HASH(id) BUCKETS 10`

## 7. 发布成接口后的测试信息

SQL 发布成接口后，把下面信息补充完整，我就可以帮你测试。

- 接口名称：
- 接口地址：
- 请求方法：
  - GET / POST
- 请求参数：

```json
{
  "keyword": "测试"
}
```

- 是否需要登录：
  - 是 / 否
- 请求头：

```json
{
  "Content-Type": "application/json"
}
```

- 期望返回：

```json
{
  "code": 200,
  "message": "success",
  "data": []
}
```

## 8. 最简单填写方式

如果你不想填太多，至少填写下面几项：

```text
目标 URL：
网页内容主要是什么：
想提取哪些字段：
Doris 数据库名：
Doris 表名：
需要生成多少条 mock 数据：
接口发布后的地址：
```

## 9. 示例

```text
目标 URL：https://example.com/news
网页内容主要是什么：新闻列表
想提取哪些字段：标题、发布时间、分类、详情链接、摘要
Doris 数据库名：test_db
Doris 表名：ods_news_list
需要生成多少条 mock 数据：10
接口发布后的地址：http://localhost:8080/api/news/list
```

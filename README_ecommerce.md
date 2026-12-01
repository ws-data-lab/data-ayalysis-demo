# 电商销售数据分析项目（Power BI）
> 求职作品集 | 电商销售看板，基于和鲸社区公开电商数据集完成，使用 Power BI 实现数据清洗、建模、DAX指标计算与可视化分析。

## 📌 项目简介
本项目对电商订单数据进行全流程分析，搭建销售看板，从营收、利润、品类、区域多维度复盘销售情况，定位亏损品类，辅助运营决策。
用到技术：Power Query 数据探查清洗、星型模型建模、DAX度量值、时间智能函数。

## 📊 数据集来源
数据集下载自【和鲸社区】电商公开数据集，原始文件：superstore_dataset2011-2015.csv，原始字段包含订单日期、客户ID、商品ID、品类、区域、销售额、利润等。

## 🔧 数据处理流程
1. Power Query 探查数据：检查核心字段（订单日期、客户ID、商品ID）空值，经检验关键字段无缺失值
2. 构建独立日期维度表 Dim_Date，建立星型模型，和主订单表建立关联
3. 使用 DAX 编写业务指标，包含基础指标、衍生指标、时间智能指标
4. 搭建可视化看板，完成多维度图表制作

## 🧮 核心DAX指标清单
```dax
-- 基础指标
总销售额 = SUM(superstore_dataset2[Sales])
总利润 = SUM(superstore_dataset2[Profit])
订单数 = DISTINCTCOUNT(superstore_dataset2[Order ID])
客户数 = DISTINCTCOUNT(superstore_dataset2[Customer ID])

-- 衍生指标
客单价 = DIVIDE([总销售额],[订单数],0)
利润率 = DIVIDE([总利润],[总销售额],0)

-- 时间智能指标
去年同期销售额 =
CALCULATE(
    [总销售额],
    SAMEPERIODLASTYEAR(Dim_Date[OrderDate])
)
销售额同比 =
VAR LY_Sales = [去年同期销售额]
RETURN
DIVIDE([总销售额] - LY_Sales, LY_Sales, 0)

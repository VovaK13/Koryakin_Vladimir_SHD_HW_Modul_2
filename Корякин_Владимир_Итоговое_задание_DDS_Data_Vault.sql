-- =============================================================================
-- 1. Схемы в PostgreSQL
-- =============================================================================

CREATE SCHEMA IF NOT EXISTS postgresql.tiny;
CREATE SCHEMA IF NOT EXISTS postgresql.etl;
CREATE SCHEMA IF NOT EXISTS postgresql.dds;

-- =============================================================================
-- 2. Перегрузка tpch.tiny в PostgreSQL, схема tiny
-- =============================================================================

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.sat_region CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.sat_nation CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.sat_customer CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.sat_supplier CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.sat_part CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.sat_order CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.sat_lineitem CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.sat_partsupp CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.link_nation_region CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.link_customer_nation CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.link_supplier_nation CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.link_part_supplier CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.link_order_customer CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.link_lineitem CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.hub_region CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.hub_nation CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.hub_customer CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.hub_supplier CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.hub_part CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.hub_order CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS dds.hub_lineitem CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_region CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_nation CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_partsupp CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_part CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_supplier CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_customer CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_lineitem CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_order CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.etl_batch CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_region CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_nation CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_customer CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_supplier CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_part CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_order CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_lineitem CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_link_nation_region CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_link_customer_nation CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_link_supplier_nation CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_link_part_supplier CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_link_order_customer CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_link_lineitem CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_region CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_nation CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_customer CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_supplier CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_part CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_order CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_lineitem CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_partsupp CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS tiny.region CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS tiny.nation CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS tiny.customer CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS tiny.supplier CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS tiny.part CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS tiny.partsupp CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS tiny.orders CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS tiny.lineitem CASCADE');

CALL postgresql.system.flush_metadata_cache();

CREATE TABLE postgresql.tiny.region (
    regionkey bigint,
    name varchar(25),
    "comment" varchar(152)
);

INSERT INTO postgresql.tiny.region (regionkey, name, "comment")
SELECT
    regionkey,
    cast(name AS varchar(25)),
    cast("comment" AS varchar(152))
FROM tpch.tiny.region;

CREATE TABLE postgresql.tiny.nation (
    nationkey bigint,
    name varchar(25),
    regionkey bigint,
    "comment" varchar(152)
);

INSERT INTO postgresql.tiny.nation (nationkey, name, regionkey, "comment")
SELECT
    nationkey,
    cast(name AS varchar(25)),
    regionkey,
    cast("comment" AS varchar(152))
FROM tpch.tiny.nation;

CREATE TABLE postgresql.tiny.customer (
    custkey bigint,
    name varchar(25),
    address varchar(40),
    nationkey bigint,
    phone varchar(15),
    acctbal decimal(15, 2),
    mktsegment varchar(10),
    "comment" varchar(117)
);

INSERT INTO postgresql.tiny.customer (custkey, name, address, nationkey, phone, acctbal, mktsegment, "comment")
SELECT
    custkey,
    cast(name AS varchar(25)),
    cast(address AS varchar(40)),
    nationkey,
    cast(phone AS varchar(15)),
    cast(acctbal AS decimal(15, 2)),
    cast(mktsegment AS varchar(10)),
    cast("comment" AS varchar(117))
FROM tpch.tiny.customer;

CREATE TABLE postgresql.tiny.supplier (
    suppkey bigint,
    name varchar(25),
    address varchar(40),
    nationkey bigint,
    phone varchar(15),
    acctbal decimal(15, 2),
    "comment" varchar(101)
);

INSERT INTO postgresql.tiny.supplier (suppkey, name, address, nationkey, phone, acctbal, "comment")
SELECT
    suppkey,
    cast(name AS varchar(25)),
    cast(address AS varchar(40)),
    nationkey,
    cast(phone AS varchar(15)),
    cast(acctbal AS decimal(15, 2)),
    cast("comment" AS varchar(101))
FROM tpch.tiny.supplier;

CREATE TABLE postgresql.tiny.part (
    partkey bigint,
    name varchar(55),
    mfgr varchar(25),
    brand varchar(10),
    "type" varchar(25),
    size integer,
    container varchar(10),
    retailprice decimal(15, 2),
    "comment" varchar(23)
);

INSERT INTO postgresql.tiny.part (partkey, name, mfgr, brand, "type", size, container, retailprice, "comment")
SELECT
    partkey,
    cast(name AS varchar(55)),
    cast(mfgr AS varchar(25)),
    cast(brand AS varchar(10)),
    cast("type" AS varchar(25)),
    size,
    cast(container AS varchar(10)),
    cast(retailprice AS decimal(15, 2)),
    cast("comment" AS varchar(23))
FROM tpch.tiny.part;

CREATE TABLE postgresql.tiny.partsupp (
    partkey bigint,
    suppkey bigint,
    availqty integer,
    supplycost decimal(15, 2),
    "comment" varchar(199)
);

INSERT INTO postgresql.tiny.partsupp (partkey, suppkey, availqty, supplycost, "comment")
SELECT
    partkey,
    suppkey,
    availqty,
    cast(supplycost AS decimal(15, 2)),
    cast("comment" AS varchar(199))
FROM tpch.tiny.partsupp;

CREATE TABLE postgresql.tiny.orders (
    orderkey bigint,
    custkey bigint,
    orderstatus varchar(1),
    totalprice decimal(15, 2),
    orderdate date,
    orderpriority varchar(15),
    clerk varchar(15),
    shippriority integer,
    "comment" varchar(79)
);

INSERT INTO postgresql.tiny.orders (orderkey, custkey, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, "comment")
SELECT
    orderkey,
    custkey,
    cast(orderstatus AS varchar(1)),
    cast(totalprice AS decimal(15, 2)),
    orderdate,
    cast(orderpriority AS varchar(15)),
    cast(clerk AS varchar(15)),
    shippriority,
    cast("comment" AS varchar(79))
FROM tpch.tiny.orders;

CREATE TABLE postgresql.tiny.lineitem (
    orderkey bigint,
    partkey bigint,
    suppkey bigint,
    linenumber integer,
    quantity decimal(15, 2),
    extendedprice decimal(15, 2),
    discount decimal(15, 2),
    tax decimal(15, 2),
    returnflag varchar(1),
    linestatus varchar(1),
    shipdate date,
    commitdate date,
    receiptdate date,
    shipinstruct varchar(25),
    shipmode varchar(10),
    "comment" varchar(44)
);

INSERT INTO postgresql.tiny.lineitem (orderkey, partkey, suppkey, linenumber, quantity, extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate, receiptdate, shipinstruct, shipmode, "comment")
SELECT
    orderkey,
    partkey,
    suppkey,
    linenumber,
    cast(quantity AS decimal(15, 2)),
    cast(extendedprice AS decimal(15, 2)),
    cast(discount AS decimal(15, 2)),
    cast(tax AS decimal(15, 2)),
    cast(returnflag AS varchar(1)),
    cast(linestatus AS varchar(1)),
    shipdate,
    commitdate,
    receiptdate,
    cast(shipinstruct AS varchar(25)),
    cast(shipmode AS varchar(10)),
    cast("comment" AS varchar(44))
FROM tpch.tiny.lineitem;

SELECT 'region' AS entity, (SELECT count(*) FROM tpch.tiny.region) AS tpch_cnt, (SELECT count(*) FROM postgresql.tiny.region) AS postgres_cnt
UNION ALL
SELECT 'nation' AS entity, (SELECT count(*) FROM tpch.tiny.nation) AS tpch_cnt, (SELECT count(*) FROM postgresql.tiny.nation) AS postgres_cnt
UNION ALL
SELECT 'customer' AS entity, (SELECT count(*) FROM tpch.tiny.customer) AS tpch_cnt, (SELECT count(*) FROM postgresql.tiny.customer) AS postgres_cnt
UNION ALL
SELECT 'supplier' AS entity, (SELECT count(*) FROM tpch.tiny.supplier) AS tpch_cnt, (SELECT count(*) FROM postgresql.tiny.supplier) AS postgres_cnt
UNION ALL
SELECT 'part' AS entity, (SELECT count(*) FROM tpch.tiny.part) AS tpch_cnt, (SELECT count(*) FROM postgresql.tiny.part) AS postgres_cnt
UNION ALL
SELECT 'partsupp' AS entity, (SELECT count(*) FROM tpch.tiny.partsupp) AS tpch_cnt, (SELECT count(*) FROM postgresql.tiny.partsupp) AS postgres_cnt
UNION ALL
SELECT 'orders' AS entity, (SELECT count(*) FROM tpch.tiny.orders) AS tpch_cnt, (SELECT count(*) FROM postgresql.tiny.orders) AS postgres_cnt
UNION ALL
SELECT 'lineitem' AS entity, (SELECT count(*) FROM tpch.tiny.lineitem) AS tpch_cnt, (SELECT count(*) FROM postgresql.tiny.lineitem) AS postgres_cnt;

-- =============================================================================
-- 3. Таблицы слоя DDS: хабы, линки, сателлиты
-- =============================================================================

CREATE TABLE postgresql.etl.etl_batch (
    load_date timestamp(6),
    business_date date,
    record_source varchar(50),
    load_mode varchar(10)
);

CREATE TABLE postgresql.dds.hub_region (
    hk_region varchar(32),
    regionkey bigint,
    load_date timestamp(6),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.hub_nation (
    hk_nation varchar(32),
    nationkey bigint,
    load_date timestamp(6),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.hub_customer (
    hk_customer varchar(32),
    custkey bigint,
    load_date timestamp(6),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.hub_supplier (
    hk_supplier varchar(32),
    suppkey bigint,
    load_date timestamp(6),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.hub_part (
    hk_part varchar(32),
    partkey bigint,
    load_date timestamp(6),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.hub_order (
    hk_order varchar(32),
    orderkey bigint,
    load_date timestamp(6),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.hub_lineitem (
    hk_lineitem varchar(32),
    orderkey bigint,
    linenumber integer,
    load_date timestamp(6),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.link_nation_region (
    hk_link_nation_region varchar(32),
    hk_nation varchar(32),
    hk_region varchar(32),
    load_date timestamp(6),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.link_customer_nation (
    hk_link_customer_nation varchar(32),
    hk_customer varchar(32),
    hk_nation varchar(32),
    load_date timestamp(6),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.link_supplier_nation (
    hk_link_supplier_nation varchar(32),
    hk_supplier varchar(32),
    hk_nation varchar(32),
    load_date timestamp(6),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.link_part_supplier (
    hk_link_part_supplier varchar(32),
    hk_part varchar(32),
    hk_supplier varchar(32),
    load_date timestamp(6),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.link_order_customer (
    hk_link_order_customer varchar(32),
    hk_order varchar(32),
    hk_customer varchar(32),
    load_date timestamp(6),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.link_lineitem (
    hk_link_lineitem varchar(32),
    hk_lineitem varchar(32),
    hk_order varchar(32),
    hk_part varchar(32),
    hk_supplier varchar(32),
    load_date timestamp(6),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.sat_region (
    hk_region varchar(32),
    load_date timestamp(6),
    hash_diff varchar(32),
    name varchar(25),
    "comment" varchar(152),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.sat_nation (
    hk_nation varchar(32),
    load_date timestamp(6),
    hash_diff varchar(32),
    name varchar(25),
    "comment" varchar(152),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.sat_customer (
    hk_customer varchar(32),
    load_date timestamp(6),
    hash_diff varchar(32),
    name varchar(25),
    address varchar(40),
    phone varchar(15),
    acctbal decimal(15, 2),
    mktsegment varchar(10),
    "comment" varchar(117),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.sat_supplier (
    hk_supplier varchar(32),
    load_date timestamp(6),
    hash_diff varchar(32),
    name varchar(25),
    address varchar(40),
    phone varchar(15),
    acctbal decimal(15, 2),
    "comment" varchar(101),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.sat_part (
    hk_part varchar(32),
    load_date timestamp(6),
    hash_diff varchar(32),
    name varchar(55),
    mfgr varchar(25),
    brand varchar(10),
    "type" varchar(25),
    size integer,
    container varchar(10),
    retailprice decimal(15, 2),
    "comment" varchar(23),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.sat_order (
    hk_order varchar(32),
    load_date timestamp(6),
    hash_diff varchar(32),
    orderstatus varchar(1),
    totalprice decimal(15, 2),
    orderdate date,
    orderpriority varchar(15),
    clerk varchar(15),
    shippriority integer,
    "comment" varchar(79),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.sat_lineitem (
    hk_lineitem varchar(32),
    load_date timestamp(6),
    hash_diff varchar(32),
    quantity decimal(15, 2),
    extendedprice decimal(15, 2),
    discount decimal(15, 2),
    tax decimal(15, 2),
    returnflag varchar(1),
    linestatus varchar(1),
    shipdate date,
    commitdate date,
    receiptdate date,
    shipinstruct varchar(25),
    shipmode varchar(10),
    "comment" varchar(44),
    record_source varchar(50)
);

CREATE TABLE postgresql.dds.sat_partsupp (
    hk_link_part_supplier varchar(32),
    load_date timestamp(6),
    hash_diff varchar(32),
    availqty integer,
    supplycost decimal(15, 2),
    "comment" varchar(199),
    record_source varchar(50)
);

CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_region ADD CONSTRAINT pk_hub_region PRIMARY KEY (hk_region)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_region ADD CONSTRAINT uq_hub_region_bk UNIQUE (regionkey)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_nation ADD CONSTRAINT pk_hub_nation PRIMARY KEY (hk_nation)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_nation ADD CONSTRAINT uq_hub_nation_bk UNIQUE (nationkey)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_customer ADD CONSTRAINT pk_hub_customer PRIMARY KEY (hk_customer)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_customer ADD CONSTRAINT uq_hub_customer_bk UNIQUE (custkey)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_supplier ADD CONSTRAINT pk_hub_supplier PRIMARY KEY (hk_supplier)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_supplier ADD CONSTRAINT uq_hub_supplier_bk UNIQUE (suppkey)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_part ADD CONSTRAINT pk_hub_part PRIMARY KEY (hk_part)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_part ADD CONSTRAINT uq_hub_part_bk UNIQUE (partkey)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_order ADD CONSTRAINT pk_hub_order PRIMARY KEY (hk_order)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_order ADD CONSTRAINT uq_hub_order_bk UNIQUE (orderkey)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_lineitem ADD CONSTRAINT pk_hub_lineitem PRIMARY KEY (hk_lineitem)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.hub_lineitem ADD CONSTRAINT uq_hub_lineitem_bk UNIQUE (orderkey, linenumber)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_nation_region ADD CONSTRAINT pk_link_nation_region PRIMARY KEY (hk_link_nation_region)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_nation_region ADD CONSTRAINT fk_link_nation_region_hk_nation FOREIGN KEY (hk_nation) REFERENCES dds.hub_nation (hk_nation)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_nation_region ADD CONSTRAINT fk_link_nation_region_hk_region FOREIGN KEY (hk_region) REFERENCES dds.hub_region (hk_region)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_customer_nation ADD CONSTRAINT pk_link_customer_nation PRIMARY KEY (hk_link_customer_nation)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_customer_nation ADD CONSTRAINT fk_link_customer_nation_hk_customer FOREIGN KEY (hk_customer) REFERENCES dds.hub_customer (hk_customer)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_customer_nation ADD CONSTRAINT fk_link_customer_nation_hk_nation FOREIGN KEY (hk_nation) REFERENCES dds.hub_nation (hk_nation)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_supplier_nation ADD CONSTRAINT pk_link_supplier_nation PRIMARY KEY (hk_link_supplier_nation)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_supplier_nation ADD CONSTRAINT fk_link_supplier_nation_hk_supplier FOREIGN KEY (hk_supplier) REFERENCES dds.hub_supplier (hk_supplier)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_supplier_nation ADD CONSTRAINT fk_link_supplier_nation_hk_nation FOREIGN KEY (hk_nation) REFERENCES dds.hub_nation (hk_nation)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_part_supplier ADD CONSTRAINT pk_link_part_supplier PRIMARY KEY (hk_link_part_supplier)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_part_supplier ADD CONSTRAINT fk_link_part_supplier_hk_part FOREIGN KEY (hk_part) REFERENCES dds.hub_part (hk_part)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_part_supplier ADD CONSTRAINT fk_link_part_supplier_hk_supplier FOREIGN KEY (hk_supplier) REFERENCES dds.hub_supplier (hk_supplier)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_order_customer ADD CONSTRAINT pk_link_order_customer PRIMARY KEY (hk_link_order_customer)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_order_customer ADD CONSTRAINT fk_link_order_customer_hk_order FOREIGN KEY (hk_order) REFERENCES dds.hub_order (hk_order)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_order_customer ADD CONSTRAINT fk_link_order_customer_hk_customer FOREIGN KEY (hk_customer) REFERENCES dds.hub_customer (hk_customer)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_lineitem ADD CONSTRAINT pk_link_lineitem PRIMARY KEY (hk_link_lineitem)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_lineitem ADD CONSTRAINT fk_link_lineitem_hk_lineitem FOREIGN KEY (hk_lineitem) REFERENCES dds.hub_lineitem (hk_lineitem)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_lineitem ADD CONSTRAINT fk_link_lineitem_hk_order FOREIGN KEY (hk_order) REFERENCES dds.hub_order (hk_order)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_lineitem ADD CONSTRAINT fk_link_lineitem_hk_part FOREIGN KEY (hk_part) REFERENCES dds.hub_part (hk_part)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.link_lineitem ADD CONSTRAINT fk_link_lineitem_hk_supplier FOREIGN KEY (hk_supplier) REFERENCES dds.hub_supplier (hk_supplier)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_region ADD CONSTRAINT pk_sat_region PRIMARY KEY (hk_region, load_date)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_region ADD CONSTRAINT fk_sat_region_hub_region FOREIGN KEY (hk_region) REFERENCES dds.hub_region (hk_region)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_nation ADD CONSTRAINT pk_sat_nation PRIMARY KEY (hk_nation, load_date)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_nation ADD CONSTRAINT fk_sat_nation_hub_nation FOREIGN KEY (hk_nation) REFERENCES dds.hub_nation (hk_nation)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_customer ADD CONSTRAINT pk_sat_customer PRIMARY KEY (hk_customer, load_date)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_customer ADD CONSTRAINT fk_sat_customer_hub_customer FOREIGN KEY (hk_customer) REFERENCES dds.hub_customer (hk_customer)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_supplier ADD CONSTRAINT pk_sat_supplier PRIMARY KEY (hk_supplier, load_date)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_supplier ADD CONSTRAINT fk_sat_supplier_hub_supplier FOREIGN KEY (hk_supplier) REFERENCES dds.hub_supplier (hk_supplier)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_part ADD CONSTRAINT pk_sat_part PRIMARY KEY (hk_part, load_date)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_part ADD CONSTRAINT fk_sat_part_hub_part FOREIGN KEY (hk_part) REFERENCES dds.hub_part (hk_part)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_order ADD CONSTRAINT pk_sat_order PRIMARY KEY (hk_order, load_date)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_order ADD CONSTRAINT fk_sat_order_hub_order FOREIGN KEY (hk_order) REFERENCES dds.hub_order (hk_order)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_lineitem ADD CONSTRAINT pk_sat_lineitem PRIMARY KEY (hk_lineitem, load_date)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_lineitem ADD CONSTRAINT fk_sat_lineitem_hub_lineitem FOREIGN KEY (hk_lineitem) REFERENCES dds.hub_lineitem (hk_lineitem)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_partsupp ADD CONSTRAINT pk_sat_partsupp PRIMARY KEY (hk_link_part_supplier, load_date)');
CALL postgresql.system.execute(query => 'ALTER TABLE dds.sat_partsupp ADD CONSTRAINT fk_sat_partsupp_link_part_supplier FOREIGN KEY (hk_link_part_supplier) REFERENCES dds.link_part_supplier (hk_link_part_supplier)');

-- =============================================================================
-- 4. Полная загрузка схемы tiny в DDS
-- =============================================================================

INSERT INTO postgresql.etl.etl_batch (load_date, business_date, record_source, load_mode)
SELECT
    cast(current_timestamp AS timestamp(6)),
    cast(NULL AS date),
    'tpch.tiny',
    'FULL';

INSERT INTO postgresql.dds.hub_region (hk_region, regionkey, load_date, record_source)
SELECT src.hk_region, src.regionkey, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(regionkey as varchar))))) as varchar(32)) AS hk_region,
        s.regionkey,
        b.load_date,
        b.record_source
    FROM postgresql.tiny.region s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.hub_nation (hk_nation, nationkey, load_date, record_source)
SELECT src.hk_nation, src.nationkey, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(nationkey as varchar))))) as varchar(32)) AS hk_nation,
        s.nationkey,
        b.load_date,
        b.record_source
    FROM postgresql.tiny.nation s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.hub_customer (hk_customer, custkey, load_date, record_source)
SELECT src.hk_customer, src.custkey, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(custkey as varchar))))) as varchar(32)) AS hk_customer,
        s.custkey,
        b.load_date,
        b.record_source
    FROM postgresql.tiny.customer s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.hub_supplier (hk_supplier, suppkey, load_date, record_source)
SELECT src.hk_supplier, src.suppkey, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(suppkey as varchar))))) as varchar(32)) AS hk_supplier,
        s.suppkey,
        b.load_date,
        b.record_source
    FROM postgresql.tiny.supplier s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.hub_part (hk_part, partkey, load_date, record_source)
SELECT src.hk_part, src.partkey, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(partkey as varchar))))) as varchar(32)) AS hk_part,
        s.partkey,
        b.load_date,
        b.record_source
    FROM postgresql.tiny.part s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.hub_order (hk_order, orderkey, load_date, record_source)
SELECT src.hk_order, src.orderkey, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar))))) as varchar(32)) AS hk_order,
        s.orderkey,
        b.load_date,
        b.record_source
    FROM postgresql.tiny.orders s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.hub_lineitem (hk_lineitem, orderkey, linenumber, load_date, record_source)
SELECT src.hk_lineitem, src.orderkey, src.linenumber, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar) || '||' || cast(linenumber as varchar))))) as varchar(32)) AS hk_lineitem,
        s.orderkey,
        s.linenumber,
        b.load_date,
        b.record_source
    FROM postgresql.tiny.lineitem s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.link_nation_region (hk_link_nation_region, hk_nation, hk_region, load_date, record_source)
SELECT src.hk_link_nation_region, src.hk_nation, src.hk_region, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(nationkey as varchar) || '||' || cast(regionkey as varchar))))) as varchar(32)) AS hk_link_nation_region,
        cast(lower(to_hex(md5(to_utf8(cast(nationkey as varchar))))) as varchar(32)) AS hk_nation,
        cast(lower(to_hex(md5(to_utf8(cast(regionkey as varchar))))) as varchar(32)) AS hk_region,
        b.load_date,
        b.record_source
    FROM postgresql.tiny.nation s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.link_customer_nation (hk_link_customer_nation, hk_customer, hk_nation, load_date, record_source)
SELECT src.hk_link_customer_nation, src.hk_customer, src.hk_nation, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(custkey as varchar) || '||' || cast(nationkey as varchar))))) as varchar(32)) AS hk_link_customer_nation,
        cast(lower(to_hex(md5(to_utf8(cast(custkey as varchar))))) as varchar(32)) AS hk_customer,
        cast(lower(to_hex(md5(to_utf8(cast(nationkey as varchar))))) as varchar(32)) AS hk_nation,
        b.load_date,
        b.record_source
    FROM postgresql.tiny.customer s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.link_supplier_nation (hk_link_supplier_nation, hk_supplier, hk_nation, load_date, record_source)
SELECT src.hk_link_supplier_nation, src.hk_supplier, src.hk_nation, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(suppkey as varchar) || '||' || cast(nationkey as varchar))))) as varchar(32)) AS hk_link_supplier_nation,
        cast(lower(to_hex(md5(to_utf8(cast(suppkey as varchar))))) as varchar(32)) AS hk_supplier,
        cast(lower(to_hex(md5(to_utf8(cast(nationkey as varchar))))) as varchar(32)) AS hk_nation,
        b.load_date,
        b.record_source
    FROM postgresql.tiny.supplier s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.link_part_supplier (hk_link_part_supplier, hk_part, hk_supplier, load_date, record_source)
SELECT src.hk_link_part_supplier, src.hk_part, src.hk_supplier, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(partkey as varchar) || '||' || cast(suppkey as varchar))))) as varchar(32)) AS hk_link_part_supplier,
        cast(lower(to_hex(md5(to_utf8(cast(partkey as varchar))))) as varchar(32)) AS hk_part,
        cast(lower(to_hex(md5(to_utf8(cast(suppkey as varchar))))) as varchar(32)) AS hk_supplier,
        b.load_date,
        b.record_source
    FROM postgresql.tiny.partsupp s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.link_order_customer (hk_link_order_customer, hk_order, hk_customer, load_date, record_source)
SELECT src.hk_link_order_customer, src.hk_order, src.hk_customer, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar) || '||' || cast(custkey as varchar))))) as varchar(32)) AS hk_link_order_customer,
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar))))) as varchar(32)) AS hk_order,
        cast(lower(to_hex(md5(to_utf8(cast(custkey as varchar))))) as varchar(32)) AS hk_customer,
        b.load_date,
        b.record_source
    FROM postgresql.tiny.orders s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.link_lineitem (hk_link_lineitem, hk_lineitem, hk_order, hk_part, hk_supplier, load_date, record_source)
SELECT src.hk_link_lineitem, src.hk_lineitem, src.hk_order, src.hk_part, src.hk_supplier, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar) || '||' || cast(linenumber as varchar) || '||' || cast(partkey as varchar) || '||' || cast(suppkey as varchar))))) as varchar(32)) AS hk_link_lineitem,
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar) || '||' || cast(linenumber as varchar))))) as varchar(32)) AS hk_lineitem,
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar))))) as varchar(32)) AS hk_order,
        cast(lower(to_hex(md5(to_utf8(cast(partkey as varchar))))) as varchar(32)) AS hk_part,
        cast(lower(to_hex(md5(to_utf8(cast(suppkey as varchar))))) as varchar(32)) AS hk_supplier,
        b.load_date,
        b.record_source
    FROM postgresql.tiny.lineitem s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.sat_region (hk_region, load_date, hash_diff, name, "comment", record_source)
SELECT src.hk_region, src.load_date, src.hash_diff, src.name, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(regionkey as varchar))))) as varchar(32)) AS hk_region,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.name as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.name,
        s."comment",
        b.record_source
    FROM postgresql.tiny.region s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.sat_nation (hk_nation, load_date, hash_diff, name, "comment", record_source)
SELECT src.hk_nation, src.load_date, src.hash_diff, src.name, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(nationkey as varchar))))) as varchar(32)) AS hk_nation,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.name as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.name,
        s."comment",
        b.record_source
    FROM postgresql.tiny.nation s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.sat_customer (hk_customer, load_date, hash_diff, name, address, phone, acctbal, mktsegment, "comment", record_source)
SELECT src.hk_customer, src.load_date, src.hash_diff, src.name, src.address, src.phone, src.acctbal, src.mktsegment, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(custkey as varchar))))) as varchar(32)) AS hk_customer,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.name as varchar), '') || chr(31) || coalesce(cast(s.address as varchar), '') || chr(31) || coalesce(cast(s.phone as varchar), '') || chr(31) || coalesce(cast(s.acctbal as varchar), '') || chr(31) || coalesce(cast(s.mktsegment as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.name,
        s.address,
        s.phone,
        s.acctbal,
        s.mktsegment,
        s."comment",
        b.record_source
    FROM postgresql.tiny.customer s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.sat_supplier (hk_supplier, load_date, hash_diff, name, address, phone, acctbal, "comment", record_source)
SELECT src.hk_supplier, src.load_date, src.hash_diff, src.name, src.address, src.phone, src.acctbal, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(suppkey as varchar))))) as varchar(32)) AS hk_supplier,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.name as varchar), '') || chr(31) || coalesce(cast(s.address as varchar), '') || chr(31) || coalesce(cast(s.phone as varchar), '') || chr(31) || coalesce(cast(s.acctbal as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.name,
        s.address,
        s.phone,
        s.acctbal,
        s."comment",
        b.record_source
    FROM postgresql.tiny.supplier s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.sat_part (hk_part, load_date, hash_diff, name, mfgr, brand, "type", size, container, retailprice, "comment", record_source)
SELECT src.hk_part, src.load_date, src.hash_diff, src.name, src.mfgr, src.brand, src."type", src.size, src.container, src.retailprice, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(partkey as varchar))))) as varchar(32)) AS hk_part,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.name as varchar), '') || chr(31) || coalesce(cast(s.mfgr as varchar), '') || chr(31) || coalesce(cast(s.brand as varchar), '') || chr(31) || coalesce(cast(s."type" as varchar), '') || chr(31) || coalesce(cast(s.size as varchar), '') || chr(31) || coalesce(cast(s.container as varchar), '') || chr(31) || coalesce(cast(s.retailprice as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.name,
        s.mfgr,
        s.brand,
        s."type",
        s.size,
        s.container,
        s.retailprice,
        s."comment",
        b.record_source
    FROM postgresql.tiny.part s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.sat_order (hk_order, load_date, hash_diff, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, "comment", record_source)
SELECT src.hk_order, src.load_date, src.hash_diff, src.orderstatus, src.totalprice, src.orderdate, src.orderpriority, src.clerk, src.shippriority, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar))))) as varchar(32)) AS hk_order,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.orderstatus as varchar), '') || chr(31) || coalesce(cast(s.totalprice as varchar), '') || chr(31) || coalesce(cast(s.orderdate as varchar), '') || chr(31) || coalesce(cast(s.orderpriority as varchar), '') || chr(31) || coalesce(cast(s.clerk as varchar), '') || chr(31) || coalesce(cast(s.shippriority as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.orderstatus,
        s.totalprice,
        s.orderdate,
        s.orderpriority,
        s.clerk,
        s.shippriority,
        s."comment",
        b.record_source
    FROM postgresql.tiny.orders s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.sat_lineitem (hk_lineitem, load_date, hash_diff, quantity, extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate, receiptdate, shipinstruct, shipmode, "comment", record_source)
SELECT src.hk_lineitem, src.load_date, src.hash_diff, src.quantity, src.extendedprice, src.discount, src.tax, src.returnflag, src.linestatus, src.shipdate, src.commitdate, src.receiptdate, src.shipinstruct, src.shipmode, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar) || '||' || cast(linenumber as varchar))))) as varchar(32)) AS hk_lineitem,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.quantity as varchar), '') || chr(31) || coalesce(cast(s.extendedprice as varchar), '') || chr(31) || coalesce(cast(s.discount as varchar), '') || chr(31) || coalesce(cast(s.tax as varchar), '') || chr(31) || coalesce(cast(s.returnflag as varchar), '') || chr(31) || coalesce(cast(s.linestatus as varchar), '') || chr(31) || coalesce(cast(s.shipdate as varchar), '') || chr(31) || coalesce(cast(s.commitdate as varchar), '') || chr(31) || coalesce(cast(s.receiptdate as varchar), '') || chr(31) || coalesce(cast(s.shipinstruct as varchar), '') || chr(31) || coalesce(cast(s.shipmode as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.quantity,
        s.extendedprice,
        s.discount,
        s.tax,
        s.returnflag,
        s.linestatus,
        s.shipdate,
        s.commitdate,
        s.receiptdate,
        s.shipinstruct,
        s.shipmode,
        s."comment",
        b.record_source
    FROM postgresql.tiny.lineitem s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

INSERT INTO postgresql.dds.sat_partsupp (hk_link_part_supplier, load_date, hash_diff, availqty, supplycost, "comment", record_source)
SELECT src.hk_link_part_supplier, src.load_date, src.hash_diff, src.availqty, src.supplycost, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(partkey as varchar) || '||' || cast(suppkey as varchar))))) as varchar(32)) AS hk_link_part_supplier,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.availqty as varchar), '') || chr(31) || coalesce(cast(s.supplycost as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.availqty,
        s.supplycost,
        s."comment",
        b.record_source
    FROM postgresql.tiny.partsupp s
    CROSS JOIN postgresql.etl.etl_batch b
) src;

-- =============================================================================
-- 5. Загрузка за день. Параметр — business_date
-- =============================================================================

DELETE FROM postgresql.etl.etl_batch
WHERE load_mode IS NOT NULL OR load_mode IS NULL;

INSERT INTO postgresql.etl.etl_batch (load_date, business_date, record_source, load_mode)
SELECT
    cast(current_timestamp AS timestamp(6)),
    DATE '1996-01-02',
    'tpch.tiny',
    'DAY';

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_region CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_nation CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_partsupp CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_part CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_supplier CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_customer CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_lineitem CASCADE');
CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.day_order CASCADE');

CREATE TABLE postgresql.etl.day_order AS
SELECT o.*
FROM postgresql.tiny.orders o
INNER JOIN postgresql.etl.etl_batch b
    ON o.orderdate = b.business_date;

CREATE TABLE postgresql.etl.day_lineitem AS
SELECT l.*
FROM postgresql.tiny.lineitem l
INNER JOIN postgresql.etl.day_order o
    ON l.orderkey = o.orderkey;

CREATE TABLE postgresql.etl.day_customer AS
SELECT c.*
FROM postgresql.tiny.customer c
WHERE c.custkey IN (SELECT DISTINCT custkey FROM postgresql.etl.day_order);

CREATE TABLE postgresql.etl.day_supplier AS
SELECT s.*
FROM postgresql.tiny.supplier s
WHERE s.suppkey IN (SELECT DISTINCT suppkey FROM postgresql.etl.day_lineitem);

CREATE TABLE postgresql.etl.day_part AS
SELECT p.*
FROM postgresql.tiny.part p
WHERE p.partkey IN (SELECT DISTINCT partkey FROM postgresql.etl.day_lineitem);

CREATE TABLE postgresql.etl.day_partsupp AS
SELECT ps.*
FROM postgresql.tiny.partsupp ps
INNER JOIN (
    SELECT DISTINCT partkey, suppkey
    FROM postgresql.etl.day_lineitem
) l
    ON ps.partkey = l.partkey
   AND ps.suppkey = l.suppkey;

CREATE TABLE postgresql.etl.day_nation AS
SELECT n.*
FROM postgresql.tiny.nation n
WHERE n.nationkey IN (SELECT nationkey FROM postgresql.etl.day_customer)
   OR n.nationkey IN (SELECT nationkey FROM postgresql.etl.day_supplier);

CREATE TABLE postgresql.etl.day_region AS
SELECT r.*
FROM postgresql.tiny.region r
WHERE r.regionkey IN (SELECT DISTINCT regionkey FROM postgresql.etl.day_nation);

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_region CASCADE');
CREATE TABLE postgresql.etl.seen_hub_region AS
SELECT hk_region FROM postgresql.dds.hub_region;

INSERT INTO postgresql.dds.hub_region (hk_region, regionkey, load_date, record_source)
SELECT src.hk_region, src.regionkey, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(regionkey as varchar))))) as varchar(32)) AS hk_region,
        s.regionkey,
        b.load_date,
        b.record_source
    FROM postgresql.etl.day_region s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_hub_region h
    ON h.hk_region = src.hk_region
WHERE h.hk_region IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_nation CASCADE');
CREATE TABLE postgresql.etl.seen_hub_nation AS
SELECT hk_nation FROM postgresql.dds.hub_nation;

INSERT INTO postgresql.dds.hub_nation (hk_nation, nationkey, load_date, record_source)
SELECT src.hk_nation, src.nationkey, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(nationkey as varchar))))) as varchar(32)) AS hk_nation,
        s.nationkey,
        b.load_date,
        b.record_source
    FROM postgresql.etl.day_nation s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_hub_nation h
    ON h.hk_nation = src.hk_nation
WHERE h.hk_nation IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_customer CASCADE');
CREATE TABLE postgresql.etl.seen_hub_customer AS
SELECT hk_customer FROM postgresql.dds.hub_customer;

INSERT INTO postgresql.dds.hub_customer (hk_customer, custkey, load_date, record_source)
SELECT src.hk_customer, src.custkey, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(custkey as varchar))))) as varchar(32)) AS hk_customer,
        s.custkey,
        b.load_date,
        b.record_source
    FROM postgresql.etl.day_customer s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_hub_customer h
    ON h.hk_customer = src.hk_customer
WHERE h.hk_customer IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_supplier CASCADE');
CREATE TABLE postgresql.etl.seen_hub_supplier AS
SELECT hk_supplier FROM postgresql.dds.hub_supplier;

INSERT INTO postgresql.dds.hub_supplier (hk_supplier, suppkey, load_date, record_source)
SELECT src.hk_supplier, src.suppkey, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(suppkey as varchar))))) as varchar(32)) AS hk_supplier,
        s.suppkey,
        b.load_date,
        b.record_source
    FROM postgresql.etl.day_supplier s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_hub_supplier h
    ON h.hk_supplier = src.hk_supplier
WHERE h.hk_supplier IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_part CASCADE');
CREATE TABLE postgresql.etl.seen_hub_part AS
SELECT hk_part FROM postgresql.dds.hub_part;

INSERT INTO postgresql.dds.hub_part (hk_part, partkey, load_date, record_source)
SELECT src.hk_part, src.partkey, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(partkey as varchar))))) as varchar(32)) AS hk_part,
        s.partkey,
        b.load_date,
        b.record_source
    FROM postgresql.etl.day_part s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_hub_part h
    ON h.hk_part = src.hk_part
WHERE h.hk_part IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_order CASCADE');
CREATE TABLE postgresql.etl.seen_hub_order AS
SELECT hk_order FROM postgresql.dds.hub_order;

INSERT INTO postgresql.dds.hub_order (hk_order, orderkey, load_date, record_source)
SELECT src.hk_order, src.orderkey, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar))))) as varchar(32)) AS hk_order,
        s.orderkey,
        b.load_date,
        b.record_source
    FROM postgresql.etl.day_order s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_hub_order h
    ON h.hk_order = src.hk_order
WHERE h.hk_order IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_hub_lineitem CASCADE');
CREATE TABLE postgresql.etl.seen_hub_lineitem AS
SELECT hk_lineitem FROM postgresql.dds.hub_lineitem;

INSERT INTO postgresql.dds.hub_lineitem (hk_lineitem, orderkey, linenumber, load_date, record_source)
SELECT src.hk_lineitem, src.orderkey, src.linenumber, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar) || '||' || cast(linenumber as varchar))))) as varchar(32)) AS hk_lineitem,
        s.orderkey,
        s.linenumber,
        b.load_date,
        b.record_source
    FROM postgresql.etl.day_lineitem s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_hub_lineitem h
    ON h.hk_lineitem = src.hk_lineitem
WHERE h.hk_lineitem IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_link_nation_region CASCADE');
CREATE TABLE postgresql.etl.seen_link_nation_region AS
SELECT hk_link_nation_region FROM postgresql.dds.link_nation_region;

INSERT INTO postgresql.dds.link_nation_region (hk_link_nation_region, hk_nation, hk_region, load_date, record_source)
SELECT src.hk_link_nation_region, src.hk_nation, src.hk_region, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(nationkey as varchar) || '||' || cast(regionkey as varchar))))) as varchar(32)) AS hk_link_nation_region,
        cast(lower(to_hex(md5(to_utf8(cast(nationkey as varchar))))) as varchar(32)) AS hk_nation,
        cast(lower(to_hex(md5(to_utf8(cast(regionkey as varchar))))) as varchar(32)) AS hk_region,
        b.load_date,
        b.record_source
    FROM postgresql.etl.day_nation s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_link_nation_region l
    ON l.hk_link_nation_region = src.hk_link_nation_region
WHERE l.hk_link_nation_region IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_link_customer_nation CASCADE');
CREATE TABLE postgresql.etl.seen_link_customer_nation AS
SELECT hk_link_customer_nation FROM postgresql.dds.link_customer_nation;

INSERT INTO postgresql.dds.link_customer_nation (hk_link_customer_nation, hk_customer, hk_nation, load_date, record_source)
SELECT src.hk_link_customer_nation, src.hk_customer, src.hk_nation, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(custkey as varchar) || '||' || cast(nationkey as varchar))))) as varchar(32)) AS hk_link_customer_nation,
        cast(lower(to_hex(md5(to_utf8(cast(custkey as varchar))))) as varchar(32)) AS hk_customer,
        cast(lower(to_hex(md5(to_utf8(cast(nationkey as varchar))))) as varchar(32)) AS hk_nation,
        b.load_date,
        b.record_source
    FROM postgresql.etl.day_customer s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_link_customer_nation l
    ON l.hk_link_customer_nation = src.hk_link_customer_nation
WHERE l.hk_link_customer_nation IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_link_supplier_nation CASCADE');
CREATE TABLE postgresql.etl.seen_link_supplier_nation AS
SELECT hk_link_supplier_nation FROM postgresql.dds.link_supplier_nation;

INSERT INTO postgresql.dds.link_supplier_nation (hk_link_supplier_nation, hk_supplier, hk_nation, load_date, record_source)
SELECT src.hk_link_supplier_nation, src.hk_supplier, src.hk_nation, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(suppkey as varchar) || '||' || cast(nationkey as varchar))))) as varchar(32)) AS hk_link_supplier_nation,
        cast(lower(to_hex(md5(to_utf8(cast(suppkey as varchar))))) as varchar(32)) AS hk_supplier,
        cast(lower(to_hex(md5(to_utf8(cast(nationkey as varchar))))) as varchar(32)) AS hk_nation,
        b.load_date,
        b.record_source
    FROM postgresql.etl.day_supplier s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_link_supplier_nation l
    ON l.hk_link_supplier_nation = src.hk_link_supplier_nation
WHERE l.hk_link_supplier_nation IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_link_part_supplier CASCADE');
CREATE TABLE postgresql.etl.seen_link_part_supplier AS
SELECT hk_link_part_supplier FROM postgresql.dds.link_part_supplier;

INSERT INTO postgresql.dds.link_part_supplier (hk_link_part_supplier, hk_part, hk_supplier, load_date, record_source)
SELECT src.hk_link_part_supplier, src.hk_part, src.hk_supplier, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(partkey as varchar) || '||' || cast(suppkey as varchar))))) as varchar(32)) AS hk_link_part_supplier,
        cast(lower(to_hex(md5(to_utf8(cast(partkey as varchar))))) as varchar(32)) AS hk_part,
        cast(lower(to_hex(md5(to_utf8(cast(suppkey as varchar))))) as varchar(32)) AS hk_supplier,
        b.load_date,
        b.record_source
    FROM postgresql.etl.day_partsupp s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_link_part_supplier l
    ON l.hk_link_part_supplier = src.hk_link_part_supplier
WHERE l.hk_link_part_supplier IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_link_order_customer CASCADE');
CREATE TABLE postgresql.etl.seen_link_order_customer AS
SELECT hk_link_order_customer FROM postgresql.dds.link_order_customer;

INSERT INTO postgresql.dds.link_order_customer (hk_link_order_customer, hk_order, hk_customer, load_date, record_source)
SELECT src.hk_link_order_customer, src.hk_order, src.hk_customer, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar) || '||' || cast(custkey as varchar))))) as varchar(32)) AS hk_link_order_customer,
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar))))) as varchar(32)) AS hk_order,
        cast(lower(to_hex(md5(to_utf8(cast(custkey as varchar))))) as varchar(32)) AS hk_customer,
        b.load_date,
        b.record_source
    FROM postgresql.etl.day_order s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_link_order_customer l
    ON l.hk_link_order_customer = src.hk_link_order_customer
WHERE l.hk_link_order_customer IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_link_lineitem CASCADE');
CREATE TABLE postgresql.etl.seen_link_lineitem AS
SELECT hk_link_lineitem FROM postgresql.dds.link_lineitem;

INSERT INTO postgresql.dds.link_lineitem (hk_link_lineitem, hk_lineitem, hk_order, hk_part, hk_supplier, load_date, record_source)
SELECT src.hk_link_lineitem, src.hk_lineitem, src.hk_order, src.hk_part, src.hk_supplier, src.load_date, src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar) || '||' || cast(linenumber as varchar) || '||' || cast(partkey as varchar) || '||' || cast(suppkey as varchar))))) as varchar(32)) AS hk_link_lineitem,
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar) || '||' || cast(linenumber as varchar))))) as varchar(32)) AS hk_lineitem,
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar))))) as varchar(32)) AS hk_order,
        cast(lower(to_hex(md5(to_utf8(cast(partkey as varchar))))) as varchar(32)) AS hk_part,
        cast(lower(to_hex(md5(to_utf8(cast(suppkey as varchar))))) as varchar(32)) AS hk_supplier,
        b.load_date,
        b.record_source
    FROM postgresql.etl.day_lineitem s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_link_lineitem l
    ON l.hk_link_lineitem = src.hk_link_lineitem
WHERE l.hk_link_lineitem IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_region CASCADE');
CREATE TABLE postgresql.etl.seen_sat_region AS
SELECT hk_region, hash_diff
FROM (
    SELECT
        hk_region,
        hash_diff,
        row_number() OVER (PARTITION BY hk_region ORDER BY load_date DESC) AS rn
    FROM postgresql.dds.sat_region
) ranked
WHERE rn = 1;

INSERT INTO postgresql.dds.sat_region (hk_region, load_date, hash_diff, name, "comment", record_source)
SELECT src.hk_region, src.load_date, src.hash_diff, src.name, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(regionkey as varchar))))) as varchar(32)) AS hk_region,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.name as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.name,
        s."comment",
        b.record_source
    FROM postgresql.etl.day_region s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_sat_region cur
    ON cur.hk_region = src.hk_region
   AND cur.hash_diff = src.hash_diff
WHERE cur.hk_region IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_nation CASCADE');
CREATE TABLE postgresql.etl.seen_sat_nation AS
SELECT hk_nation, hash_diff
FROM (
    SELECT
        hk_nation,
        hash_diff,
        row_number() OVER (PARTITION BY hk_nation ORDER BY load_date DESC) AS rn
    FROM postgresql.dds.sat_nation
) ranked
WHERE rn = 1;

INSERT INTO postgresql.dds.sat_nation (hk_nation, load_date, hash_diff, name, "comment", record_source)
SELECT src.hk_nation, src.load_date, src.hash_diff, src.name, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(nationkey as varchar))))) as varchar(32)) AS hk_nation,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.name as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.name,
        s."comment",
        b.record_source
    FROM postgresql.etl.day_nation s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_sat_nation cur
    ON cur.hk_nation = src.hk_nation
   AND cur.hash_diff = src.hash_diff
WHERE cur.hk_nation IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_customer CASCADE');
CREATE TABLE postgresql.etl.seen_sat_customer AS
SELECT hk_customer, hash_diff
FROM (
    SELECT
        hk_customer,
        hash_diff,
        row_number() OVER (PARTITION BY hk_customer ORDER BY load_date DESC) AS rn
    FROM postgresql.dds.sat_customer
) ranked
WHERE rn = 1;

INSERT INTO postgresql.dds.sat_customer (hk_customer, load_date, hash_diff, name, address, phone, acctbal, mktsegment, "comment", record_source)
SELECT src.hk_customer, src.load_date, src.hash_diff, src.name, src.address, src.phone, src.acctbal, src.mktsegment, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(custkey as varchar))))) as varchar(32)) AS hk_customer,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.name as varchar), '') || chr(31) || coalesce(cast(s.address as varchar), '') || chr(31) || coalesce(cast(s.phone as varchar), '') || chr(31) || coalesce(cast(s.acctbal as varchar), '') || chr(31) || coalesce(cast(s.mktsegment as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.name,
        s.address,
        s.phone,
        s.acctbal,
        s.mktsegment,
        s."comment",
        b.record_source
    FROM postgresql.etl.day_customer s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_sat_customer cur
    ON cur.hk_customer = src.hk_customer
   AND cur.hash_diff = src.hash_diff
WHERE cur.hk_customer IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_supplier CASCADE');
CREATE TABLE postgresql.etl.seen_sat_supplier AS
SELECT hk_supplier, hash_diff
FROM (
    SELECT
        hk_supplier,
        hash_diff,
        row_number() OVER (PARTITION BY hk_supplier ORDER BY load_date DESC) AS rn
    FROM postgresql.dds.sat_supplier
) ranked
WHERE rn = 1;

INSERT INTO postgresql.dds.sat_supplier (hk_supplier, load_date, hash_diff, name, address, phone, acctbal, "comment", record_source)
SELECT src.hk_supplier, src.load_date, src.hash_diff, src.name, src.address, src.phone, src.acctbal, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(suppkey as varchar))))) as varchar(32)) AS hk_supplier,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.name as varchar), '') || chr(31) || coalesce(cast(s.address as varchar), '') || chr(31) || coalesce(cast(s.phone as varchar), '') || chr(31) || coalesce(cast(s.acctbal as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.name,
        s.address,
        s.phone,
        s.acctbal,
        s."comment",
        b.record_source
    FROM postgresql.etl.day_supplier s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_sat_supplier cur
    ON cur.hk_supplier = src.hk_supplier
   AND cur.hash_diff = src.hash_diff
WHERE cur.hk_supplier IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_part CASCADE');
CREATE TABLE postgresql.etl.seen_sat_part AS
SELECT hk_part, hash_diff
FROM (
    SELECT
        hk_part,
        hash_diff,
        row_number() OVER (PARTITION BY hk_part ORDER BY load_date DESC) AS rn
    FROM postgresql.dds.sat_part
) ranked
WHERE rn = 1;

INSERT INTO postgresql.dds.sat_part (hk_part, load_date, hash_diff, name, mfgr, brand, "type", size, container, retailprice, "comment", record_source)
SELECT src.hk_part, src.load_date, src.hash_diff, src.name, src.mfgr, src.brand, src."type", src.size, src.container, src.retailprice, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(partkey as varchar))))) as varchar(32)) AS hk_part,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.name as varchar), '') || chr(31) || coalesce(cast(s.mfgr as varchar), '') || chr(31) || coalesce(cast(s.brand as varchar), '') || chr(31) || coalesce(cast(s."type" as varchar), '') || chr(31) || coalesce(cast(s.size as varchar), '') || chr(31) || coalesce(cast(s.container as varchar), '') || chr(31) || coalesce(cast(s.retailprice as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.name,
        s.mfgr,
        s.brand,
        s."type",
        s.size,
        s.container,
        s.retailprice,
        s."comment",
        b.record_source
    FROM postgresql.etl.day_part s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_sat_part cur
    ON cur.hk_part = src.hk_part
   AND cur.hash_diff = src.hash_diff
WHERE cur.hk_part IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_order CASCADE');
CREATE TABLE postgresql.etl.seen_sat_order AS
SELECT hk_order, hash_diff
FROM (
    SELECT
        hk_order,
        hash_diff,
        row_number() OVER (PARTITION BY hk_order ORDER BY load_date DESC) AS rn
    FROM postgresql.dds.sat_order
) ranked
WHERE rn = 1;

INSERT INTO postgresql.dds.sat_order (hk_order, load_date, hash_diff, orderstatus, totalprice, orderdate, orderpriority, clerk, shippriority, "comment", record_source)
SELECT src.hk_order, src.load_date, src.hash_diff, src.orderstatus, src.totalprice, src.orderdate, src.orderpriority, src.clerk, src.shippriority, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar))))) as varchar(32)) AS hk_order,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.orderstatus as varchar), '') || chr(31) || coalesce(cast(s.totalprice as varchar), '') || chr(31) || coalesce(cast(s.orderdate as varchar), '') || chr(31) || coalesce(cast(s.orderpriority as varchar), '') || chr(31) || coalesce(cast(s.clerk as varchar), '') || chr(31) || coalesce(cast(s.shippriority as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.orderstatus,
        s.totalprice,
        s.orderdate,
        s.orderpriority,
        s.clerk,
        s.shippriority,
        s."comment",
        b.record_source
    FROM postgresql.etl.day_order s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_sat_order cur
    ON cur.hk_order = src.hk_order
   AND cur.hash_diff = src.hash_diff
WHERE cur.hk_order IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_lineitem CASCADE');
CREATE TABLE postgresql.etl.seen_sat_lineitem AS
SELECT hk_lineitem, hash_diff
FROM (
    SELECT
        hk_lineitem,
        hash_diff,
        row_number() OVER (PARTITION BY hk_lineitem ORDER BY load_date DESC) AS rn
    FROM postgresql.dds.sat_lineitem
) ranked
WHERE rn = 1;

INSERT INTO postgresql.dds.sat_lineitem (hk_lineitem, load_date, hash_diff, quantity, extendedprice, discount, tax, returnflag, linestatus, shipdate, commitdate, receiptdate, shipinstruct, shipmode, "comment", record_source)
SELECT src.hk_lineitem, src.load_date, src.hash_diff, src.quantity, src.extendedprice, src.discount, src.tax, src.returnflag, src.linestatus, src.shipdate, src.commitdate, src.receiptdate, src.shipinstruct, src.shipmode, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(orderkey as varchar) || '||' || cast(linenumber as varchar))))) as varchar(32)) AS hk_lineitem,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.quantity as varchar), '') || chr(31) || coalesce(cast(s.extendedprice as varchar), '') || chr(31) || coalesce(cast(s.discount as varchar), '') || chr(31) || coalesce(cast(s.tax as varchar), '') || chr(31) || coalesce(cast(s.returnflag as varchar), '') || chr(31) || coalesce(cast(s.linestatus as varchar), '') || chr(31) || coalesce(cast(s.shipdate as varchar), '') || chr(31) || coalesce(cast(s.commitdate as varchar), '') || chr(31) || coalesce(cast(s.receiptdate as varchar), '') || chr(31) || coalesce(cast(s.shipinstruct as varchar), '') || chr(31) || coalesce(cast(s.shipmode as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.quantity,
        s.extendedprice,
        s.discount,
        s.tax,
        s.returnflag,
        s.linestatus,
        s.shipdate,
        s.commitdate,
        s.receiptdate,
        s.shipinstruct,
        s.shipmode,
        s."comment",
        b.record_source
    FROM postgresql.etl.day_lineitem s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_sat_lineitem cur
    ON cur.hk_lineitem = src.hk_lineitem
   AND cur.hash_diff = src.hash_diff
WHERE cur.hk_lineitem IS NULL;

CALL postgresql.system.execute(query => 'DROP TABLE IF EXISTS etl.seen_sat_partsupp CASCADE');
CREATE TABLE postgresql.etl.seen_sat_partsupp AS
SELECT hk_link_part_supplier, hash_diff
FROM (
    SELECT
        hk_link_part_supplier,
        hash_diff,
        row_number() OVER (PARTITION BY hk_link_part_supplier ORDER BY load_date DESC) AS rn
    FROM postgresql.dds.sat_partsupp
) ranked
WHERE rn = 1;

INSERT INTO postgresql.dds.sat_partsupp (hk_link_part_supplier, load_date, hash_diff, availqty, supplycost, "comment", record_source)
SELECT src.hk_link_part_supplier, src.load_date, src.hash_diff, src.availqty, src.supplycost, src."comment", src.record_source
FROM (
    SELECT
        cast(lower(to_hex(md5(to_utf8(cast(partkey as varchar) || '||' || cast(suppkey as varchar))))) as varchar(32)) AS hk_link_part_supplier,
        b.load_date,
        cast(lower(to_hex(md5(to_utf8(coalesce(cast(s.availqty as varchar), '') || chr(31) || coalesce(cast(s.supplycost as varchar), '') || chr(31) || coalesce(cast(s."comment" as varchar), ''))))) as varchar(32)) AS hash_diff,
        s.availqty,
        s.supplycost,
        s."comment",
        b.record_source
    FROM postgresql.etl.day_partsupp s
    CROSS JOIN postgresql.etl.etl_batch b
) src
LEFT JOIN postgresql.etl.seen_sat_partsupp cur
    ON cur.hk_link_part_supplier = src.hk_link_part_supplier
   AND cur.hash_diff = src.hash_diff
WHERE cur.hk_link_part_supplier IS NULL;

SELECT
    b.business_date,
    (SELECT count(*) FROM postgresql.etl.day_order) AS day_orders,
    (SELECT count(*) FROM postgresql.etl.day_lineitem) AS day_lines
FROM postgresql.etl.etl_batch b;

-- =============================================================================
-- 6. Проверки после полной загрузки и догрузки дня
-- =============================================================================

SELECT 'region' AS entity, (SELECT count(*) FROM postgresql.tiny.region) AS source_cnt, (SELECT count(*) FROM postgresql.dds.hub_region) AS hub_cnt, (SELECT count(*) FROM postgresql.dds.sat_region) AS sat_cnt
UNION ALL
SELECT 'nation' AS entity, (SELECT count(*) FROM postgresql.tiny.nation) AS source_cnt, (SELECT count(*) FROM postgresql.dds.hub_nation) AS hub_cnt, (SELECT count(*) FROM postgresql.dds.sat_nation) AS sat_cnt
UNION ALL
SELECT 'customer' AS entity, (SELECT count(*) FROM postgresql.tiny.customer) AS source_cnt, (SELECT count(*) FROM postgresql.dds.hub_customer) AS hub_cnt, (SELECT count(*) FROM postgresql.dds.sat_customer) AS sat_cnt
UNION ALL
SELECT 'supplier' AS entity, (SELECT count(*) FROM postgresql.tiny.supplier) AS source_cnt, (SELECT count(*) FROM postgresql.dds.hub_supplier) AS hub_cnt, (SELECT count(*) FROM postgresql.dds.sat_supplier) AS sat_cnt
UNION ALL
SELECT 'part' AS entity, (SELECT count(*) FROM postgresql.tiny.part) AS source_cnt, (SELECT count(*) FROM postgresql.dds.hub_part) AS hub_cnt, (SELECT count(*) FROM postgresql.dds.sat_part) AS sat_cnt
UNION ALL
SELECT 'order' AS entity, (SELECT count(*) FROM postgresql.tiny.orders) AS source_cnt, (SELECT count(*) FROM postgresql.dds.hub_order) AS hub_cnt, (SELECT count(*) FROM postgresql.dds.sat_order) AS sat_cnt
UNION ALL
SELECT 'lineitem' AS entity, (SELECT count(*) FROM postgresql.tiny.lineitem) AS source_cnt, (SELECT count(*) FROM postgresql.dds.hub_lineitem) AS hub_cnt, (SELECT count(*) FROM postgresql.dds.sat_lineitem) AS sat_cnt;

SELECT 'nation_region' AS link_name, (SELECT count(*) FROM postgresql.tiny.nation) AS source_cnt, (SELECT count(*) FROM postgresql.dds.link_nation_region) AS link_cnt
UNION ALL
SELECT 'customer_nation' AS link_name, (SELECT count(*) FROM postgresql.tiny.customer) AS source_cnt, (SELECT count(*) FROM postgresql.dds.link_customer_nation) AS link_cnt
UNION ALL
SELECT 'supplier_nation' AS link_name, (SELECT count(*) FROM postgresql.tiny.supplier) AS source_cnt, (SELECT count(*) FROM postgresql.dds.link_supplier_nation) AS link_cnt
UNION ALL
SELECT 'part_supplier' AS link_name, (SELECT count(*) FROM postgresql.tiny.partsupp) AS source_cnt, (SELECT count(*) FROM postgresql.dds.link_part_supplier) AS link_cnt
UNION ALL
SELECT 'order_customer' AS link_name, (SELECT count(*) FROM postgresql.tiny.orders) AS source_cnt, (SELECT count(*) FROM postgresql.dds.link_order_customer) AS link_cnt
UNION ALL
SELECT 'lineitem' AS link_name, (SELECT count(*) FROM postgresql.tiny.lineitem) AS source_cnt, (SELECT count(*) FROM postgresql.dds.link_lineitem) AS link_cnt;

SELECT 'link_nation_region.hk_nation' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_nation_region l LEFT JOIN postgresql.dds.hub_nation h ON h.hk_nation = l.hk_nation WHERE h.hk_nation IS NULL
UNION ALL
SELECT 'link_nation_region.hk_region' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_nation_region l LEFT JOIN postgresql.dds.hub_region h ON h.hk_region = l.hk_region WHERE h.hk_region IS NULL
UNION ALL
SELECT 'link_customer_nation.hk_customer' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_customer_nation l LEFT JOIN postgresql.dds.hub_customer h ON h.hk_customer = l.hk_customer WHERE h.hk_customer IS NULL
UNION ALL
SELECT 'link_customer_nation.hk_nation' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_customer_nation l LEFT JOIN postgresql.dds.hub_nation h ON h.hk_nation = l.hk_nation WHERE h.hk_nation IS NULL
UNION ALL
SELECT 'link_supplier_nation.hk_supplier' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_supplier_nation l LEFT JOIN postgresql.dds.hub_supplier h ON h.hk_supplier = l.hk_supplier WHERE h.hk_supplier IS NULL
UNION ALL
SELECT 'link_supplier_nation.hk_nation' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_supplier_nation l LEFT JOIN postgresql.dds.hub_nation h ON h.hk_nation = l.hk_nation WHERE h.hk_nation IS NULL
UNION ALL
SELECT 'link_part_supplier.hk_part' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_part_supplier l LEFT JOIN postgresql.dds.hub_part h ON h.hk_part = l.hk_part WHERE h.hk_part IS NULL
UNION ALL
SELECT 'link_part_supplier.hk_supplier' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_part_supplier l LEFT JOIN postgresql.dds.hub_supplier h ON h.hk_supplier = l.hk_supplier WHERE h.hk_supplier IS NULL
UNION ALL
SELECT 'link_order_customer.hk_order' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_order_customer l LEFT JOIN postgresql.dds.hub_order h ON h.hk_order = l.hk_order WHERE h.hk_order IS NULL
UNION ALL
SELECT 'link_order_customer.hk_customer' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_order_customer l LEFT JOIN postgresql.dds.hub_customer h ON h.hk_customer = l.hk_customer WHERE h.hk_customer IS NULL
UNION ALL
SELECT 'link_lineitem.hk_lineitem' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_lineitem l LEFT JOIN postgresql.dds.hub_lineitem h ON h.hk_lineitem = l.hk_lineitem WHERE h.hk_lineitem IS NULL
UNION ALL
SELECT 'link_lineitem.hk_order' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_lineitem l LEFT JOIN postgresql.dds.hub_order h ON h.hk_order = l.hk_order WHERE h.hk_order IS NULL
UNION ALL
SELECT 'link_lineitem.hk_part' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_lineitem l LEFT JOIN postgresql.dds.hub_part h ON h.hk_part = l.hk_part WHERE h.hk_part IS NULL
UNION ALL
SELECT 'link_lineitem.hk_supplier' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.link_lineitem l LEFT JOIN postgresql.dds.hub_supplier h ON h.hk_supplier = l.hk_supplier WHERE h.hk_supplier IS NULL
UNION ALL
SELECT 'sat_region.hk_region' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.sat_region l LEFT JOIN postgresql.dds.hub_region h ON h.hk_region = l.hk_region WHERE h.hk_region IS NULL
UNION ALL
SELECT 'sat_nation.hk_nation' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.sat_nation l LEFT JOIN postgresql.dds.hub_nation h ON h.hk_nation = l.hk_nation WHERE h.hk_nation IS NULL
UNION ALL
SELECT 'sat_customer.hk_customer' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.sat_customer l LEFT JOIN postgresql.dds.hub_customer h ON h.hk_customer = l.hk_customer WHERE h.hk_customer IS NULL
UNION ALL
SELECT 'sat_supplier.hk_supplier' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.sat_supplier l LEFT JOIN postgresql.dds.hub_supplier h ON h.hk_supplier = l.hk_supplier WHERE h.hk_supplier IS NULL
UNION ALL
SELECT 'sat_part.hk_part' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.sat_part l LEFT JOIN postgresql.dds.hub_part h ON h.hk_part = l.hk_part WHERE h.hk_part IS NULL
UNION ALL
SELECT 'sat_order.hk_order' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.sat_order l LEFT JOIN postgresql.dds.hub_order h ON h.hk_order = l.hk_order WHERE h.hk_order IS NULL
UNION ALL
SELECT 'sat_lineitem.hk_lineitem' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.sat_lineitem l LEFT JOIN postgresql.dds.hub_lineitem h ON h.hk_lineitem = l.hk_lineitem WHERE h.hk_lineitem IS NULL
UNION ALL
SELECT 'sat_partsupp.hk_link_part_supplier' AS fk_check, count(*) AS orphan_cnt FROM postgresql.dds.sat_partsupp l LEFT JOIN postgresql.dds.link_part_supplier h ON h.hk_link_part_supplier = l.hk_link_part_supplier WHERE h.hk_link_part_supplier IS NULL;

SELECT
    ho.orderkey,
    so.orderdate,
    so.orderstatus,
    so.totalprice,
    hc.custkey,
    sc.name AS customer_name,
    hn.nationkey,
    sn.name AS nation_name,
    hr.regionkey,
    sr.name AS region_name
FROM postgresql.dds.hub_order ho
INNER JOIN postgresql.dds.sat_order so
    ON so.hk_order = ho.hk_order
INNER JOIN postgresql.dds.link_order_customer loc
    ON loc.hk_order = ho.hk_order
INNER JOIN postgresql.dds.hub_customer hc
    ON hc.hk_customer = loc.hk_customer
INNER JOIN postgresql.dds.sat_customer sc
    ON sc.hk_customer = hc.hk_customer
INNER JOIN postgresql.dds.link_customer_nation lcn
    ON lcn.hk_customer = hc.hk_customer
INNER JOIN postgresql.dds.hub_nation hn
    ON hn.hk_nation = lcn.hk_nation
INNER JOIN postgresql.dds.sat_nation sn
    ON sn.hk_nation = hn.hk_nation
INNER JOIN postgresql.dds.link_nation_region lnr
    ON lnr.hk_nation = hn.hk_nation
INNER JOIN postgresql.dds.hub_region hr
    ON hr.hk_region = lnr.hk_region
INNER JOIN postgresql.dds.sat_region sr
    ON sr.hk_region = hr.hk_region
WHERE ho.orderkey = (SELECT min(orderkey) FROM postgresql.dds.hub_order)
ORDER BY so.load_date DESC
LIMIT 5;

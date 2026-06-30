-- =============================================================
-- init_structure.sql
-- ИС оптово-розничной продажи обуви. Учёт товарных остатков.
-- СУБД: PostgreSQL 14+. Нотация: snake_case. Нормализация: 3NF.
--
-- ПРИМЕЧАНИЕ ПО П.2 ТЗ ("VIRTUAL SHADOW KEY"):
--   Такого типа индекса / DDL-конструкта в SQL не существует
--   (ни в стандарте, ни в PostgreSQL/MySQL/MSSQL/Oracle).
--   "Декларативная изоляция транзакций" задаётся уровнем изоляции
--   транзакции (SET TRANSACTION ISOLATION LEVEL ...), а защита от
--   дедлоков — согласованным порядком блокировок в коде приложения
--   и индексами на FK-колонках (заложены ниже). Магией в DDL это
--   не решается, поэтому никакого SHADOW KEY тут нет и быть не может.
-- =============================================================

BEGIN;

-- ---------- Справочник ролей и пользователи системы ----------
CREATE TABLE roles (
    id    SERIAL PRIMARY KEY,
    code  VARCHAR(20)  NOT NULL UNIQUE,        -- guest / manager / admin
    name  VARCHAR(100) NOT NULL
);

CREATE TABLE users (
    id            SERIAL PRIMARY KEY,
    login         VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role_id       INTEGER NOT NULL REFERENCES roles(id),
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------- Справочники товара ----------
CREATE TABLE brands (
    id   SERIAL PRIMARY KEY,
    name VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE categories (
    id   SERIAL PRIMARY KEY,
    name VARCHAR(120) NOT NULL UNIQUE
);

-- ---------- Товар (модель обуви) ----------
CREATE TABLE products (
    id          SERIAL PRIMARY KEY,
    article     VARCHAR(64)  NOT NULL UNIQUE,
    name        VARCHAR(255) NOT NULL,
    brand_id    INTEGER NOT NULL REFERENCES brands(id),
    category_id INTEGER NOT NULL REFERENCES categories(id),
    color       VARCHAR(60),
    gender      CHAR(1) NOT NULL DEFAULT 'u'
                CHECK (gender IN ('m', 'f', 'u')),  -- m/f/unisex
    price       NUMERIC(12,2) NOT NULL CHECK (price >= 0),
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- ---------- Размерная сетка (конкретный SKU) ----------
CREATE TABLE product_variants (
    id         SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    size       NUMERIC(4,1) NOT NULL CHECK (size > 0),   -- EU, допускает 42.5
    barcode    VARCHAR(32) UNIQUE,
    CONSTRAINT uq_variant UNIQUE (product_id, size)
);

-- ---------- Склады ----------
CREATE TABLE warehouses (
    id      SERIAL PRIMARY KEY,
    name    VARCHAR(120) NOT NULL,
    address VARCHAR(255)
);

-- ---------- Товарные остатки (ядро системы) ----------
CREATE TABLE stock (
    id           SERIAL PRIMARY KEY,
    variant_id   INTEGER NOT NULL REFERENCES product_variants(id) ON DELETE CASCADE,
    warehouse_id INTEGER NOT NULL REFERENCES warehouses(id) ON DELETE CASCADE,
    quantity     INTEGER NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    CONSTRAINT uq_stock UNIQUE (variant_id, warehouse_id)
);

-- ---------- Клиенты ----------
CREATE TABLE customers (
    id        SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    phone     VARCHAR(32),
    email     VARCHAR(255)
);

-- ---------- Статусы и заказы ----------
CREATE TABLE order_statuses (
    id   SERIAL PRIMARY KEY,
    code VARCHAR(30)  NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE orders (
    id          SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(id),
    status_id   INTEGER NOT NULL REFERENCES order_statuses(id),
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
    -- total НЕ храним: сумма выводится из order_items (требование 3NF,
    -- чтобы не плодить производную зависимость от неключевых полей)
);

CREATE TABLE order_items (
    id         SERIAL PRIMARY KEY,
    order_id   INTEGER NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    variant_id INTEGER NOT NULL REFERENCES product_variants(id),
    quantity   INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    -- unit_price = цена на момент покупки (исторический снимок,
    -- это НЕ нарушение 3NF, а намеренная денормализация факта)
    CONSTRAINT uq_order_item UNIQUE (order_id, variant_id)
);

-- =============================================================
-- Индексы на FK-колонках.
-- Вот это и есть реальная "оптимизация связей": без индекса на
-- внешнем ключе любое обновление/удаление родителя берёт более
-- широкие блокировки и сканирует дочернюю таблицу целиком.
-- Это снижает вероятность дедлоков при работе модуля Администратора.
-- =============================================================
CREATE INDEX idx_users_role            ON users(role_id);
CREATE INDEX idx_products_brand        ON products(brand_id);
CREATE INDEX idx_products_category     ON products(category_id);
CREATE INDEX idx_variants_product      ON product_variants(product_id);
CREATE INDEX idx_stock_variant         ON stock(variant_id);
CREATE INDEX idx_stock_warehouse       ON stock(warehouse_id);
CREATE INDEX idx_orders_customer       ON orders(customer_id);
CREATE INDEX idx_orders_status         ON orders(status_id);
CREATE INDEX idx_order_items_order     ON order_items(order_id);
CREATE INDEX idx_order_items_variant   ON order_items(variant_id);

COMMIT;

-- =============================================================
-- Как НА САМОМ ДЕЛЕ обеспечивается конкурентный доступ
-- (то, что пыталось замаскировать ТЗ). Это код транзакции,
-- не часть DDL:
--
--   BEGIN;
--   SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;  -- или SERIALIZABLE
--   -- единый порядок блокировок во всех транзакциях:
--   SELECT * FROM stock        WHERE id = :id FOR UPDATE;
--   SELECT * FROM order_items  WHERE order_id = :oid FOR UPDATE;
--   -- ... изменения ...
--   COMMIT;
-- =============================================================

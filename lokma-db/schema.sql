-- Lokma restaurant chain database (PostgreSQL)
DROP TABLE IF EXISTS app_events, marketing_spend, menu_price_history, payments, order_items, orders, customers, menu_items, categories, branches CASCADE;

CREATE TABLE branches (
    branch_id  integer PRIMARY KEY,
    name       text NOT NULL,
    name_en    text NOT NULL,
    city       text NOT NULL,
    city_en    text NOT NULL,
    opened_on  date NOT NULL,
    area_sqm   integer NOT NULL
);
CREATE TABLE categories (
    category_id integer PRIMARY KEY,
    name        text NOT NULL,
    name_en     text NOT NULL
);
CREATE TABLE menu_items (
    item_id     integer PRIMARY KEY,
    name        text NOT NULL,
    name_en     text NOT NULL,
    category_id integer NOT NULL REFERENCES categories,
    price       numeric(8,2) NOT NULL,   -- current menu price
    cost        numeric(8,2) NOT NULL,   -- cost of making one portion
    is_active   boolean NOT NULL
);
CREATE TABLE menu_price_history (
    item_id     integer NOT NULL REFERENCES menu_items,
    valid_from  date NOT NULL,                 -- price and cost in force from this date (each Jan 1, 2021-2025)
    price       numeric(8,2) NOT NULL,
    cost        numeric(8,2) NOT NULL,
    PRIMARY KEY (item_id, valid_from)
);
CREATE TABLE customers (
    customer_id   integer PRIMARY KEY,
    full_name     text,
    phone         text,                  -- raw: formats differ, some missing
    area          text,
    registered_at timestamp
);
CREATE TABLE orders (
    order_id         integer PRIMARY KEY,
    branch_id        integer NOT NULL REFERENCES branches,
    customer_id      integer REFERENCES customers,   -- NULL = walk-in, not registered
    order_type       text NOT NULL,                  -- صالة / تيك أواي / دليفري
    ordered_at       timestamp NOT NULL,
    discount_pct     integer NOT NULL,
    status           text NOT NULL,                  -- مكتمل / ملغي / مرتجع
    kitchen_minutes  integer,
    delivery_minutes integer
);
CREATE TABLE order_items (
    order_id   integer NOT NULL REFERENCES orders,
    item_id    integer NOT NULL REFERENCES menu_items,
    quantity   integer NOT NULL,
    unit_price numeric(8,2) NOT NULL,                -- price at the moment of sale
    PRIMARY KEY (order_id, item_id)
);
CREATE TABLE payments (
    order_id integer NOT NULL REFERENCES orders,
    method   text NOT NULL,
    amount   numeric(10,2) NOT NULL,
    paid_at  timestamp NOT NULL
);
CREATE TABLE marketing_spend (
    spend_id  integer PRIMARY KEY,
    branch_id integer NOT NULL REFERENCES branches,
    channel   text NOT NULL,                  -- facebook / google / influencers
    month     date NOT NULL,                  -- first day of the month
    amount    numeric(10,2) NOT NULL          -- EGP; a month with no spend on a channel has no row
);
CREATE TABLE app_events (
    event_id    integer PRIMARY KEY,
    customer_id integer NOT NULL REFERENCES customers,
    event_type  text NOT NULL,                -- app_open / menu_view / order_start / order_placed
    event_at    timestamp NOT NULL            -- app launched 2023-01-15
);

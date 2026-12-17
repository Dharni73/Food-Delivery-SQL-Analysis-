CREATE TABLE customers (
    user_id       NUMBER PRIMARY KEY,
    first_name    VARCHAR2(100),
    last_name     VARCHAR2(100),
    phone_number  VARCHAR2(20),
    email         VARCHAR2(255),
    city          VARCHAR2(50),
    signup_date   DATE
);

CREATE TABLE categories (
    category_id    NUMBER PRIMARY KEY,
    category_name  VARCHAR2(100) NOT NULL
);

CREATE TABLE restaurants (
    restaurant_id    NUMBER PRIMARY KEY,
    restaurant_name  VARCHAR2(150) NOT NULL,
    city             VARCHAR2(50),
    cuisine          VARCHAR2(50),
    rating           NUMBER(2,1)
);

CREATE TABLE items (
    item_id        NUMBER PRIMARY KEY,
    item_name      VARCHAR2(150) NOT NULL,
    price          NUMBER(10,2) NOT NULL,
    category_id    NUMBER REFERENCES categories(category_id),
    restaurant_id  NUMBER REFERENCES restaurants(restaurant_id)
);

CREATE TABLE orders (
    order_id          NUMBER PRIMARY KEY,
    user_id           NUMBER REFERENCES customers(user_id),
    restaurant_id     NUMBER REFERENCES restaurants(restaurant_id),
    delivery_address  VARCHAR2(255),
    order_status      VARCHAR2(20),
    delivery_minutes  NUMBER,
    order_date        TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id  NUMBER PRIMARY KEY,
    order_id       NUMBER REFERENCES orders(order_id),
    item_id        NUMBER REFERENCES items(item_id),
    quantity       NUMBER NOT NULL,
    price          NUMBER(10,2)
);

CREATE TABLE payments (
    payment_id      NUMBER PRIMARY KEY,
    order_id        NUMBER REFERENCES orders(order_id),
    payment_method  VARCHAR2(50),
    payment_status  VARCHAR2(50),
    amount          NUMBER(10,2),
    paid_at         TIMESTAMP
);
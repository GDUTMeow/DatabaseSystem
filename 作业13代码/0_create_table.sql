CREATE TABLE users (
    uid        INT          NOT NULL,
    username   VARCHAR(30)  NOT NULL,
    pwd        VARCHAR(50)  NOT NULL,
    phone      VARCHAR(20),
    campus     VARCHAR(30),
    created_at TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (uid)
);

CREATE TABLE categories (
    cid  INT         NOT NULL,
    name VARCHAR(30) NOT NULL,
    PRIMARY KEY (cid)
);

CREATE TABLE goods (
    gid          INT           NOT NULL,
    title        VARCHAR(100)  NOT NULL,
    description  VARCHAR(500),
    price        DECIMAL(8,2)  NOT NULL,
    status       VARCHAR(10)   NOT NULL,
    published_at TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    sid          INT           NOT NULL,
    cid          INT           NOT NULL,
    PRIMARY KEY (gid),
    CONSTRAINT ck_goods_price  CHECK (price > 0),
    CONSTRAINT ck_goods_status CHECK (status IN ('在售', '已售', '已下架')),
    CONSTRAINT fk_goods_seller FOREIGN KEY (sid) REFERENCES users (uid),
    CONSTRAINT fk_goods_cat    FOREIGN KEY (cid) REFERENCES categories (cid)
);

CREATE TABLE orders (
    oid        INT           NOT NULL,
    bid        INT           NOT NULL,
    ordered_at TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    amount     DECIMAL(10,2) NOT NULL,
    status     VARCHAR(10)   NOT NULL,
    PRIMARY KEY (oid),
    CONSTRAINT ck_orders_amount CHECK (amount >= 0),
    CONSTRAINT ck_orders_status CHECK (status IN ('待支付', '已完成', '已取消')),
    CONSTRAINT fk_orders_buyer  FOREIGN KEY (bid) REFERENCES users (uid)
);

CREATE TABLE order_details (
    did   INT          NOT NULL,
    oid   INT          NOT NULL,
    gid   INT          NOT NULL,
    price DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (did),
    CONSTRAINT ck_detail_price CHECK (price > 0),
    CONSTRAINT fk_detail_order FOREIGN KEY (oid) REFERENCES orders (oid),
    CONSTRAINT fk_detail_goods FOREIGN KEY (gid) REFERENCES goods (gid)
);

CREATE TABLE reviews (
    rid         INT         NOT NULL,
    did         INT         NOT NULL,
    rating      INT         NOT NULL,
    content     VARCHAR(300),
    reviewed_at TIMESTAMP   NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (rid),
    CONSTRAINT ck_review_rating CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT fk_review_detail FOREIGN KEY (did) REFERENCES order_details (did)
);

CREATE UNIQUE INDEX uq_reviews_did ON reviews (did);

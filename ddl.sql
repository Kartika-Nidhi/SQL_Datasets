-- 1. Categories table (supports hierarchical parent-child categories)
CREATE TABLE categories (
    category_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    parent_category_id BIGINT UNSIGNED NULL,
    CONSTRAINT fk_categories_parent
        FOREIGN KEY (parent_category_id)
        REFERENCES categories (category_id)
        ON DELETE SET NULL
);

-- 2. Products table
CREATE TABLE products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_name TEXT NOT NULL,
    category_id BIGINT UNSIGNED NOT NULL,
    about_product TEXT,
    img_link TEXT,
    product_link TEXT,
    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id)
        REFERENCES categories (category_id)
        ON DELETE RESTRICT
);

-- 3. Product pricing history table (discount_percentage omitted as a derived metric)
CREATE TABLE product_pricing (
    pricing_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    product_id VARCHAR(50) NOT NULL,
    actual_price DECIMAL(12, 2) NOT NULL,
    discounted_price DECIMAL(12, 2) NOT NULL,
    effective_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pricing_product
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON DELETE CASCADE
);

-- 4. Users table
CREATE TABLE users (
    user_id VARCHAR(100) PRIMARY KEY,
    user_name VARCHAR(255) NOT NULL
);

-- 5. Reviews table (links users and products)
CREATE TABLE reviews (
    review_id VARCHAR(100) PRIMARY KEY,
    product_id VARCHAR(50) NOT NULL,
    user_id VARCHAR(100) NOT NULL,
    review_title TEXT,
    review_content TEXT,
    CONSTRAINT fk_reviews_product
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_reviews_user
        FOREIGN KEY (user_id)
        REFERENCES users (user_id)
        ON DELETE CASCADE
);

SHOW TABLES;
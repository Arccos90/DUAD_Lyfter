CREATE TABLE `products`(
    `Id` BIGINT NOT NULL,
    `code` VARCHAR(255) NOT NULL,
    `name` VARCHAR(255) NOT NULL,
    `price` DECIMAL(8, 2) NOT NULL,
    `entry_date` DATE NOT NULL,
    `brand` VARCHAR(255) NOT NULL,
    `stock_available` INT NOT NULL,
    PRIMARY KEY(`code`)
);
CREATE TABLE `invoices`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `invoice_number` BIGINT NOT NULL,
    `purchase_date` DATE NOT NULL,
    `buyer_email` VARCHAR(255) NOT NULL,
    `total_amount` DECIMAL(8, 2) NOT NULL
);
CREATE TABLE `products_per_invoice`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `quantity` INT NOT NULL,
    `total_amount` DECIMAL(8, 2) NOT NULL,
    `product_id` BIGINT NOT NULL,
    `invoice_id` BIGINT NOT NULL
);
CREATE TABLE `shopping_cart`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `buyer_email` VARCHAR(255) NOT NULL
);
CREATE TABLE `products_per_carts`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `shopping cart_id` BIGINT NOT NULL,
    `product_id` BIGINT NOT NULL,
    `quantity` INT NOT NULL
);
ALTER TABLE
    `products_per_carts` ADD CONSTRAINT `products_per_carts_shopping cart_id_foreign` FOREIGN KEY(`shopping cart_id`) REFERENCES `shopping_cart`(`id`);
ALTER TABLE
    `products_per_invoice` ADD CONSTRAINT `products_per_invoice_product_id_foreign` FOREIGN KEY(`product_id`) REFERENCES `products`(`Id`);
ALTER TABLE
    `products_per_carts` ADD CONSTRAINT `products_per_carts_product_id_foreign` FOREIGN KEY(`product_id`) REFERENCES `products`(`Id`);
ALTER TABLE
    `products_per_invoice` ADD CONSTRAINT `products_per_invoice_invoice_id_foreign` FOREIGN KEY(`invoice_id`) REFERENCES `invoices`(`id`);
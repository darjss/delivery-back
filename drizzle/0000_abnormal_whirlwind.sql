CREATE TABLE `admin_table` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`name` text NOT NULL,
	`phone_number` text NOT NULL,
	`email` text NOT NULL,
	`created_at` integer DEFAULT CURRENT_TIMESTAMP NOT NULL,
	`updated_at` integer DEFAULT CURRENT_TIMESTAMP NOT NULL
);
--> statement-breakpoint
CREATE UNIQUE INDEX `admin_table_phone_number_unique` ON `admin_table` (`phone_number`);--> statement-breakpoint
CREATE UNIQUE INDEX `admin_table_email_unique` ON `admin_table` (`email`);--> statement-breakpoint
CREATE TABLE `delivery_table` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`driver_id` integer,
	`customer_phone_number` text NOT NULL,
	`customer_address` text NOT NULL,
	`customer_name` text,
	`merchant_id` integer,
	`delivery_date` integer NOT NULL,
	`deliveryTime` integer NOT NULL,
	`delivery_region` text NOT NULL,
	`notes` text,
	`status` text DEFAULT 'pending' NOT NULL,
	`created_at` integer DEFAULT CURRENT_TIMESTAMP NOT NULL,
	`updated_at` integer DEFAULT CURRENT_TIMESTAMP NOT NULL,
	FOREIGN KEY (`driver_id`) REFERENCES `drivers_table`(`id`) ON UPDATE no action ON DELETE no action,
	FOREIGN KEY (`merchant_id`) REFERENCES `merchants_table`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE TABLE `drivers_table` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`name` text NOT NULL,
	`phone_number` text NOT NULL,
	`email` text NOT NULL,
	`created_at` integer DEFAULT CURRENT_TIMESTAMP NOT NULL,
	`updated_at` integer DEFAULT CURRENT_TIMESTAMP NOT NULL
);
--> statement-breakpoint
CREATE UNIQUE INDEX `drivers_table_phone_number_unique` ON `drivers_table` (`phone_number`);--> statement-breakpoint
CREATE UNIQUE INDEX `drivers_table_email_unique` ON `drivers_table` (`email`);--> statement-breakpoint
CREATE TABLE `merchants_table` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`name` text NOT NULL,
	`phone_number` text NOT NULL,
	`email` text NOT NULL,
	`created_at` integer DEFAULT CURRENT_TIMESTAMP NOT NULL,
	`updated_at` integer DEFAULT CURRENT_TIMESTAMP NOT NULL
);
--> statement-breakpoint
CREATE UNIQUE INDEX `merchants_table_phone_number_unique` ON `merchants_table` (`phone_number`);--> statement-breakpoint
CREATE UNIQUE INDEX `merchants_table_email_unique` ON `merchants_table` (`email`);
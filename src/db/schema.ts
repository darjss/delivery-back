import { sql } from "drizzle-orm";
import { int, sqliteTable, text } from "drizzle-orm/sqlite-core";
import { DELIVERY_STATUS } from "../lib/constants";

export const adminTable = sqliteTable("admin_table", {
  id: int().primaryKey({ autoIncrement: true }),
  name: text().notNull(),
  phone_number: text().notNull().unique(),
  email: text().notNull().unique(),
  created_at: int().notNull().default(sql`CURRENT_TIMESTAMP`),  
  updated_at: int().notNull().default(sql`CURRENT_TIMESTAMP`),
});

export const driversTable = sqliteTable("drivers_table", {
  id: int().primaryKey({ autoIncrement: true }),
  name: text().notNull(),
  phone_number: text().notNull().unique(),
  email: text().notNull().unique(),
  created_at: int().notNull().default(sql`CURRENT_TIMESTAMP`),
  updated_at: int().notNull().default(sql`CURRENT_TIMESTAMP`),
});

export const merchantsTable = sqliteTable("merchants_table", {
  id: int().primaryKey({ autoIncrement: true }),
  name: text().notNull(),
  phone_number: text().notNull().unique(),
  email: text().notNull().unique(),
  created_at: int().notNull().default(sql`CURRENT_TIMESTAMP`),
  updated_at: int().notNull().default(sql`CURRENT_TIMESTAMP`),
});

export const deliveryTable = sqliteTable("delivery_table", {
  id: int().primaryKey({ autoIncrement: true }),
  driver_id: int().references(() => driversTable.id),
  customer_phone_number: text().notNull(),
  customer_address: text().notNull(),
  customer_name: text(),
  merchant_id: int().references(() => merchantsTable.id),
  delivery_date: int().notNull(),
  deliveryTime: int().notNull(),
  delivery_region: text().notNull(),
  notes: text(),
  status: text("status", {enum: DELIVERY_STATUS}).notNull().default("pending"),
  created_at: int().notNull().default(sql`CURRENT_TIMESTAMP`),
  updated_at: int().notNull().default(sql`CURRENT_TIMESTAMP`),
});
CREATE TABLE "organizations" (
  "id" integer PRIMARY KEY,
  "name" varchar(255) NOT NULL,
  "comment" text,
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "departments" (
  "id" integer PRIMARY KEY,
  "organization_id" integer NOT NULL,
  "parent_id" integer,
  "name" varchar(255) NOT NULL,
  "comment" text,
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "positions" (
  "id" integer PRIMARY KEY,
  "name" varchar(255) NOT NULL,
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "files" (
  "id" integer PRIMARY KEY,
  "file_name" varchar(512) NOT NULL,
  "file_path" varchar(1024) NOT NULL,
  "mime_type" varchar(127),
  "file_size" bigint,
  "uploaded_at" timestamp DEFAULT (now())
);

CREATE TABLE "users" (
  "id" integer PRIMARY KEY,
  "username" varchar(255) UNIQUE NOT NULL,
  "full_name" varchar(255),
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "employees" (
  "id" integer PRIMARY KEY,
  "last_name" varchar(100) NOT NULL,
  "first_name" varchar(100) NOT NULL,
  "patronymic" varchar(100),
  "birth_date" date NOT NULL,
  "created_at" timestamp DEFAULT (now()),
  "updated_at" timestamp DEFAULT (now())
);

CREATE TABLE "employee_passports" (
  "id" integer PRIMARY KEY,
  "employee_id" integer UNIQUE NOT NULL,
  "series" varchar(10),
  "number" varchar(20),
  "issue_date" date,
  "division_code" varchar(20),
  "issued_by" text
);

CREATE TABLE "employee_registrations" (
  "id" integer PRIMARY KEY,
  "employee_id" integer UNIQUE NOT NULL,
  "region" varchar(100),
  "locality" varchar(150),
  "street" varchar(150),
  "house" varchar(20),
  "building" varchar(20),
  "apartment" varchar(20)
);

CREATE TABLE "employee_documents" (
  "id" integer PRIMARY KEY,
  "employee_id" integer NOT NULL,
  "file_id" integer NOT NULL,
  "document_type" varchar(50) DEFAULT 'passport_scan',
  "uploaded_at" timestamp DEFAULT (now())
);

CREATE TABLE "employment_records" (
  "id" integer PRIMARY KEY,
  "employee_id" integer NOT NULL,
  "department_id" integer NOT NULL,
  "position_id" integer NOT NULL,
  "hire_date" date NOT NULL,
  "salary" numeric(15,2) NOT NULL,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "salary_changes" (
  "id" integer PRIMARY KEY,
  "employment_record_id" integer NOT NULL,
  "new_salary" numeric(15,2) NOT NULL,
  "change_date" date NOT NULL,
  "reason" text,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "department_changes" (
  "id" integer PRIMARY KEY,
  "employment_record_id" integer NOT NULL,
  "old_department_id" integer,
  "new_department_id" integer NOT NULL,
  "change_date" date NOT NULL,
  "reason" text,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "dismissals" (
  "id" integer PRIMARY KEY,
  "employee_id" integer NOT NULL,
  "dismissal_date" date NOT NULL,
  "reason" text,
  "created_at" timestamp DEFAULT (now())
);

CREATE TABLE "audit_log" (
  "id" integer PRIMARY KEY,
  "user_id" integer NOT NULL,
  "operation_type" varchar(50) NOT NULL,
  "object_type" varchar(50) NOT NULL,
  "object_id" integer NOT NULL,
  "changed_fields" jsonb,
  "created_at" timestamp DEFAULT (now())
);

ALTER TABLE "departments" ADD FOREIGN KEY ("organization_id") REFERENCES "organizations" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "departments" ADD FOREIGN KEY ("parent_id") REFERENCES "departments" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "employee_passports" ADD FOREIGN KEY ("employee_id") REFERENCES "employees" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "employee_registrations" ADD FOREIGN KEY ("employee_id") REFERENCES "employees" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "employee_documents" ADD FOREIGN KEY ("employee_id") REFERENCES "employees" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "employee_documents" ADD FOREIGN KEY ("file_id") REFERENCES "files" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "employment_records" ADD FOREIGN KEY ("employee_id") REFERENCES "employees" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "employment_records" ADD FOREIGN KEY ("department_id") REFERENCES "departments" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "employment_records" ADD FOREIGN KEY ("position_id") REFERENCES "positions" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "salary_changes" ADD FOREIGN KEY ("employment_record_id") REFERENCES "employment_records" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "department_changes" ADD FOREIGN KEY ("employment_record_id") REFERENCES "employment_records" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "department_changes" ADD FOREIGN KEY ("old_department_id") REFERENCES "departments" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "department_changes" ADD FOREIGN KEY ("new_department_id") REFERENCES "departments" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "dismissals" ADD FOREIGN KEY ("employee_id") REFERENCES "employees" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "audit_log" ADD FOREIGN KEY ("user_id") REFERENCES "users" ("id") DEFERRABLE INITIALLY IMMEDIATE;

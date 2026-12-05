use hr;

CREATE TABLE `Job_history` (
	`start_date`	DATE	NULL	COMMENT '직원의 업무 시작일',
	`job_id2`	VARCHAR(10)	NOT NULL,
	`end_date`	DATE	NULL	COMMENT '직원 과거 직무 종료일',
	`employee_id2`	VARCHAR(20)	NOT NULL,
	`department_id2`	int	NOT NULL
);

CREATE TABLE `Jobs` (
	`job_id`	VARCHAR(10)	NOT NULL,
	`job_title`	VARCHAR(35)	NULL	COMMENT '직무명',
	`min_salary`	DECIMAL(6,0)	NULL	COMMENT '최소 급여',
	`max_salary`	DECIMAL(6,0)	NULL	COMMENT '최대 급여'
);

CREATE TABLE `Departments` (
	`department_id`	int	NOT NULL,
	`department_name`	VARCHAR(20)	NULL,
	`location_id`	VARCHAR(20)	NOT NULL,
	`employee_id`	INT	NOT NULL
);

CREATE TABLE `Employees` (
	`employee_id`	INT	NOT NULL,
	`job_id`	VARCHAR(10)	NOT NULL,
	`first_name`	VARCHAR(20)	NULL,
	`last_name`	VARCHAR(20)	NULL,
	`email`	VARCHAR(30)	NULL,
	`phone_number`	VARCHAR(20)	NULL,
	`hire_date`	DATE	NULL,
	`salary`	INT	NULL,
	`commission_pct`	FLOAT	NULL,
	`department_id`	INT	NOT NULL,
	`manager_id`	INT	NOT NULL
);

CREATE TABLE `Regions` (
	`region_id`	VARCHAR(20)	NOT NULL,
	`region_name`	VARCHAR(20)	NULL
);

CREATE TABLE `Locations` (
	`location_id`	VARCHAR(20)	NOT NULL,
	`street_address`	VARCHAR(50)	NULL,
	`postal_code`	VARCHAR(10)	NULL,
	`city`	VARCHAR(20)	NULL,
	`state_province`	VARCHAR(20)	NULL,
	`country_id`	VARCHAR(10)	NOT NULL
);

CREATE TABLE `Job_grade` (
	`grade_level`	CHAR(1)	NULL,
	`lowest_sal`	DECIMAL(6,0)	NULL,
	`highest_sal`	DECIMAL(6,0)	NULL
);

CREATE TABLE `Countries` (
	`country_id`	VARCHAR(10)	NOT NULL,
	`region_id`	VARCHAR(20)	NOT NULL
);

ALTER TABLE `Job_history` ADD CONSTRAINT `PK_JOB_HISTORY` PRIMARY KEY (
	`start_date`,
	`job_id2`
);

ALTER TABLE `Jobs` ADD CONSTRAINT `PK_JOBS` PRIMARY KEY (
	`job_id`
);

ALTER TABLE `Departments` ADD CONSTRAINT `PK_DEPARTMENTS` PRIMARY KEY (
	`department_id`
);

ALTER TABLE `Employees` ADD CONSTRAINT `PK_EMPLOYEES` PRIMARY KEY (
	`employee_id`
);

ALTER TABLE `Regions` ADD CONSTRAINT `PK_REGIONS` PRIMARY KEY (
	`region_id`
);

ALTER TABLE `Locations` ADD CONSTRAINT `PK_LOCATIONS` PRIMARY KEY (
	`location_id`
);

ALTER TABLE `Countries` ADD CONSTRAINT `PK_COUNTRIES` PRIMARY KEY (
	`country_id`
);

ALTER TABLE `Job_history` ADD CONSTRAINT `FK_Jobs_TO_Job_history_1` FOREIGN KEY (
	`job_id2`
)
REFERENCES `Jobs` (
	`job_id`
);
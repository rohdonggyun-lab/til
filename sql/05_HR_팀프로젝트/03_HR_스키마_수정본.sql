use hr;

CREATE TABLE Job_history (
	start_date	DATE	NULL,
	job_id2	VARCHAR(10)	NULL,
	end_date	DATE	NULL,
	employee_id2	VARCHAR(20)	NULL,
	department_id2	int	NULL
);

-- EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'직원의 업무 시작일' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'Job_history', @level2type=N'COLUMN',@level2name=N'start_date';

-- EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'직원 과거 직무 종료일' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'Job_history', @level2type=N'COLUMN',@level2name=N'end_date';

CREATE TABLE Jobs (
	job_id	VARCHAR(10)	NOT NULL,
	job_title	VARCHAR(35)	NULL,
	min_salary	INT	NOT NULL,
	max_salary	INT	NULL
);

-- EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'직무명' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'Jobs', @level2type=N'COLUMN',@level2name=N'job_title';

-- EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'최소 급여' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'Jobs', @level2type=N'COLUMN',@level2name=N'min_salary';

-- EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'최대 급여' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'Jobs', @level2type=N'COLUMN',@level2name=N'max_salary';

CREATE TABLE Departments (
	department_id	INT	NOT NULL,
	department_name	VARCHAR(20)	NULL,
	employee_id	INT	NULL,
	location_id	INT	NOT NULL
);

CREATE TABLE Employees (
	employee_id	INT	NULL,
	first_name	VARCHAR(30)	NULL,
	last_name	VARCHAR(30)	NULL,
	email	VARCHAR(30)	NULL,
	phone_number	VARCHAR(20)	NULL,
	hire_date	DATE	NULL,
	job_id	VARCHAR(30)	NULL,
	salary	INT	NULL,
	commission_pct	INT	NULL,
	manager_id	INT	NULL,
	department_id	INT	NULL
);

CREATE TABLE Regions (
	region_id	INT	NULL,
	region_name	VARCHAR(30)	NULL
);

CREATE TABLE Locations (
	location_id	INT	NOT NULL,
	street_address	VARCHAR(50)	NULL,
	postal_code	VARCHAR(10)	NULL,
	city	VARCHAR(20)	NULL,
	state_province	VARCHAR(20)	NULL,
	country_id	VARCHAR(10)	NULL
);

CREATE TABLE Job_grade (
	grade_level	CHAR(1)	NOT NULL,
	lowest_sal	INT	NOT NULL,
	highest_sal	INT	NOT NULL
);

CREATE TABLE Countries (
	country_id	CHAR(2)	NULL,
	country_name	VARCHAR(50)	NULL,
	region_id	VARCHAR(20)	NULL
);

ALTER TABLE Job_history ADD CONSTRAINT PK_JOB_HISTORY PRIMARY KEY (
	start_date,
	job_id2
);

ALTER TABLE Jobs ADD CONSTRAINT PK_JOBS PRIMARY KEY (
	job_id
);

ALTER TABLE Departments ADD CONSTRAINT PK_DEPARTMENTS PRIMARY KEY (
	department_id
);

ALTER TABLE Employees ADD CONSTRAINT PK_EMPLOYEES PRIMARY KEY (
	employee_id
);

ALTER TABLE Regions ADD CONSTRAINT PK_REGIONS PRIMARY KEY (
	region_id
);

ALTER TABLE Locations ADD CONSTRAINT PK_LOCATIONS PRIMARY KEY (
	location_id
);

ALTER TABLE Countries ADD CONSTRAINT PK_COUNTRIES PRIMARY KEY (
	country_id
);

ALTER TABLE Job_history ADD CONSTRAINT FK_Jobs_TO_Job_history_1 FOREIGN KEY (
	job_id2
)
REFERENCES Jobs (
	job_id
);


-- Users
INSERT INTO
    users (id, username, full_name)
VALUES (
        1,
        'ivanova_hr',
        'Иванова Мария Сергеевна'
    ),
    (
        2,
        'petrov_hr',
        'Петров Алексей Владимирович'
    );

-- Organizations
INSERT INTO
    organizations (id, name, comment)
VALUES (
        1,
        'ООО Ромашка',
        'Основная организация'
    ),
    (2, 'ИП Сидоров', NULL);

-- Departments
INSERT INTO
    departments (
        id,
        organization_id,
        parent_id,
        name,
        comment
    )
VALUES (
        1,
        1,
        NULL,
        'Администрация',
        NULL
    ),
    (
        2,
        1,
        1,
        'Бухгалтерия',
        'Подчиняется администрации'
    ),
    (3, 1, 1, 'ИТ отдел', NULL),
    (
        4,
        2,
        NULL,
        'Отдел продаж',
        NULL
    );

-- Positions
INSERT INTO
    positions (id, name)
VALUES (1, 'Директор'),
    (2, 'Бухгалтер'),
    (3, 'Разработчик'),
    (4, 'Менеджер по продажам');

-- Employees
INSERT INTO
    employees (
        id,
        last_name,
        first_name,
        patronymic,
        birth_date
    )
VALUES (
        1,
        'Козлов',
        'Дмитрий',
        'Андреевич',
        '1990-05-14'
    ),
    (
        2,
        'Смирнова',
        'Елена',
        'Павловна',
        '1985-11-22'
    ),
    (
        3,
        'Новиков',
        'Игорь',
        'Олегович',
        '1995-03-07'
    );

-- Employee passports
INSERT INTO
    employee_passports (
        id,
        employee_id,
        series,
        number,
        issue_date,
        division_code,
        issued_by
    )
VALUES (
        1,
        1,
        '4510',
        '123456',
        '2010-06-01',
        '770-001',
        'УФМС России по г. Москве'
    ),
    (
        2,
        2,
        '4511',
        '654321',
        '2005-09-15',
        '770-002',
        'УФМС России по г. Москве'
    ),
    (
        3,
        3,
        '4512',
        '111222',
        '2015-01-20',
        '780-001',
        'УФМС России по г. Санкт-Петербургу'
    );

-- Employee registrations
INSERT INTO
    employee_registrations (
        id,
        employee_id,
        region,
        locality,
        street,
        house,
        building,
        apartment
    )
VALUES (
        1,
        1,
        'Москва',
        'Москва',
        'Ленинский проспект',
        '42',
        NULL,
        '15'
    ),
    (
        2,
        2,
        'Московская область',
        'Химки',
        'Молодёжная',
        '8',
        '2',
        '34'
    ),
    (
        3,
        3,
        'Санкт-Петербург',
        'Санкт-Петербург',
        'Невский проспект',
        '100',
        NULL,
        '5'
    );

-- Employment records
INSERT INTO
    employment_records (
        id,
        employee_id,
        department_id,
        position_id,
        hire_date,
        salary
    )
VALUES (
        1,
        1,
        1,
        1,
        '2020-01-15',
        150000.00
    ),
    (
        2,
        2,
        2,
        2,
        '2019-03-01',
        90000.00
    ),
    (
        3,
        3,
        3,
        3,
        '2022-07-11',
        120000.00
    );

-- Salary changes
INSERT INTO
    salary_changes (
        id,
        employment_record_id,
        new_salary,
        change_date,
        reason
    )
VALUES (
        1,
        1,
        170000.00,
        '2021-01-01',
        'Ежегодная индексация'
    ),
    (
        2,
        3,
        135000.00,
        '2023-07-01',
        'Повышение по итогам года'
    );

-- Department changes
INSERT INTO
    department_changes (
        id,
        employment_record_id,
        old_department_id,
        new_department_id,
        change_date,
        reason
    )
VALUES (
        1,
        2,
        2,
        1,
        '2023-01-01',
        'Перевод по решению руководства'
    );

-- Dismissals
INSERT INTO
    dismissals (
        id,
        employee_id,
        dismissal_date,
        reason
    )
VALUES (
        1,
        2,
        '2024-06-30',
        'Собственное желание'
    );

-- Audit log
INSERT INTO
    audit_log (
        id,
        user_id,
        operation_type,
        object_type,
        object_id,
        changed_fields
    )
VALUES (
        1,
        1,
        'INSERT',
        'employment_records',
        1,
        '{"employee_id": 1, "department_id": 1, "position_id": 1, "salary": 150000}'
    ),
    (
        2,
        1,
        'INSERT',
        'salary_changes',
        1,
        '{"employment_record_id": 1, "new_salary": 170000, "reason": "Ежегодная индексация"}'
    ),
    (
        3,
        2,
        'INSERT',
        'dismissals',
        1,
        '{"employee_id": 2, "dismissal_date": "2024-06-30", "reason": "Собственное желание"}'
    );
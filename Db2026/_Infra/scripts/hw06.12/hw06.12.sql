
DO $$
BEGIN

    DROP TABLE IF EXISTS fact_personnel CASCADE;
    DROP TABLE IF EXISTS fact_sales CASCADE;

    DROP SEQUENCE IF EXISTS seq_fact_personnel CASCADE;
    DROP SEQUENCE IF EXISTS seq_fact_sales CASCADE;


    CREATE SEQUENCE seq_fact_sales;

    CREATE TABLE fact_sales
    (
        id BIGINT NOT NULL DEFAULT nextval('seq_fact_sales'),
        storage_id BIGINT NOT NULL,
        product_id BIGINT NOT NULL,
        product_group_id BIGINT NOT NULL,
        measurement_unit_id BIGINT NOT NULL,
        employee_id BIGINT NOT NULL,
        quantity NUMERIC(18,4) NOT NULL,
        amount NUMERIC(18,2) NOT NULL,
        time_id BIGINT NOT NULL,

        CONSTRAINT sales_pk PRIMARY KEY (id),

        CONSTRAINT sales_storage_fk
            FOREIGN KEY (storage_id) REFERENCES dim_storages(id),

        CONSTRAINT sales_product_fk
            FOREIGN KEY (product_id) REFERENCES dim_products(id),

        CONSTRAINT sales_group_fk
            FOREIGN KEY (product_group_id) REFERENCES dim_product_groups(id),

        CONSTRAINT sales_unit_fk
            FOREIGN KEY (measurement_unit_id) REFERENCES dim_measurement_units(id),

        CONSTRAINT sales_employee_fk
            FOREIGN KEY (employee_id) REFERENCES dim_employees(id),

        CONSTRAINT sales_time_fk
            FOREIGN KEY (time_id) REFERENCES dim_time(id)
    );

    ALTER SEQUENCE seq_fact_sales OWNED BY fact_sales.id;

    COMMENT ON TABLE fact_sales IS 'Данные о продажах для аналитической системы';

    COMMENT ON COLUMN fact_sales.id IS 'Уникальный номер записи';
    COMMENT ON COLUMN fact_sales.storage_id IS 'Склад, с которого выполнена продажа';
    COMMENT ON COLUMN fact_sales.product_id IS 'Идентификатор проданного товара';
    COMMENT ON COLUMN fact_sales.product_group_id IS 'Группа проданного товара';
    COMMENT ON COLUMN fact_sales.measurement_unit_id IS 'Единица измерения товара';
    COMMENT ON COLUMN fact_sales.employee_id IS 'Сотрудник, выполнивший продажу';
    COMMENT ON COLUMN fact_sales.quantity IS 'Количество проданного товара';
    COMMENT ON COLUMN fact_sales.amount IS 'Денежная сумма операции';
    COMMENT ON COLUMN fact_sales.time_id IS 'Период совершения продажи';


    CREATE SEQUENCE seq_fact_personnel;

    CREATE TABLE fact_personnel
    (
        id BIGINT NOT NULL DEFAULT nextval('seq_fact_personnel'),
        employee_id BIGINT NOT NULL,
        shifts_count INTEGER NOT NULL,
        working_hours NUMERIC(10,2) NOT NULL,
        time_id BIGINT NOT NULL,

        CONSTRAINT personnel_pk PRIMARY KEY (id),

        CONSTRAINT personnel_employee_fk
            FOREIGN KEY (employee_id) REFERENCES dim_employees(id),

        CONSTRAINT personnel_time_fk
            FOREIGN KEY (time_id) REFERENCES dim_time(id)
    );

    ALTER SEQUENCE seq_fact_personnel OWNED BY fact_personnel.id;

    COMMENT ON TABLE fact_personnel IS 'Показатели рабочего времени сотрудников';

    COMMENT ON COLUMN fact_personnel.id IS 'Уникальный номер записи';
    COMMENT ON COLUMN fact_personnel.employee_id IS 'Идентификатор сотрудника';
    COMMENT ON COLUMN fact_personnel.shifts_count IS 'Число отработанных смен';
    COMMENT ON COLUMN fact_personnel.working_hours IS 'Количество отработанных часов';
    COMMENT ON COLUMN fact_personnel.time_id IS 'Период учёта рабочего времени';

END $$;

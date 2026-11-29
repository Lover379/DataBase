do $$
begin

    -- Удаление объектов для повторного создания

    drop table if exists fact_purchases cascade;
    drop sequence if exists seq_fact_purchases cascade;


    -- Формирование таблицы фактов закупки

    create sequence seq_fact_purchases;
    comment on sequence seq_fact_purchases is 'Последовательность для формирования идентификаторов закупок';

    create table fact_purchases
    (
        id                  bigint default nextval('public.seq_fact_purchases') not null,
        product_id          bigint not null,
        measurement_unit_id bigint not null,
        product_group_id    bigint not null,
        vendor_id           bigint not null,
        quantity            numeric(18,4) not null,
        amount              numeric(18,2) not null,
        date_add            timestamp default now(),
        time_id             bigint not null
    );

    alter sequence seq_fact_purchases owned by fact_purchases.id;

    comment on table fact_purchases                      is 'Фактические данные о закупках продукции';
    comment on column fact_purchases.id                  is 'Идентификатор записи о закупке';
    comment on column fact_purchases.product_id          is 'Идентификатор товара из dim_products';
    comment on column fact_purchases.measurement_unit_id is 'Идентификатор базовой единицы измерения';
    comment on column fact_purchases.product_group_id    is 'Идентификатор группы товара';
    comment on column fact_purchases.vendor_id            is 'Идентификатор поставщика продукции';
    comment on column fact_purchases.quantity             is 'Объём закупки в базовых единицах';
    comment on column fact_purchases.amount               is 'Общая стоимость закупки';
    comment on column fact_purchases.date_add             is 'Момент добавления записи';
    comment on column fact_purchases.time_id              is 'Идентификатор месяца закупки из dim_time';


    -- Добавление первичного ключа и внешних связей

    alter table fact_purchases
        add constraint pk_fact_purchases primary key (id);

    comment on constraint pk_fact_purchases
        on fact_purchases is 'Первичный ключ таблицы закупок';


    alter table fact_purchases
        add constraint fk_fact_purchases_product
        foreign key (product_id) references dim_products (id);

    comment on constraint fk_fact_purchases_product
        on fact_purchases is 'Внешний ключ на таблицу номенклатуры';


    alter table fact_purchases
        add constraint fk_fact_purchases_measurement_unit
        foreign key (measurement_unit_id) references dim_measurement_units (id);

    comment on constraint fk_fact_purchases_measurement_unit
        on fact_purchases is 'Внешний ключ на таблицу единиц измерения';


    alter table fact_purchases
        add constraint fk_fact_purchases_product_group
        foreign key (product_group_id) references dim_product_groups (id);

    comment on constraint fk_fact_purchases_product_group
        on fact_purchases is 'Внешний ключ на таблицу групп продукции';


    alter table fact_purchases
        add constraint fk_fact_purchases_vendor
        foreign key (vendor_id) references dim_vendors (id);

    comment on constraint fk_fact_purchases_vendor
        on fact_purchases is 'Внешний ключ на таблицу поставщиков';


    alter table fact_purchases
        add constraint fk_fact_purchases_time
        foreign key (time_id) references dim_time (id);

    comment on constraint fk_fact_purchases_time
        on fact_purchases is 'Внешний ключ на таблицу временных периодов';

end $$;
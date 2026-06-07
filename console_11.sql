create table Orders(
    order_id bigserial primary key,
    customer_id bigint not null,
    order_date date,
    total_amount numeric(10,2)
);

insert into orders (
    customer_id,
    order_date,
    total_amount
)
select
    floor(random() * 10000 + 1)::int,
    current_date - floor(random() * 365)::int,
    round((random() * 10000000 + 100000)::numeric, 2)
from generate_series(1, 200000);


explain analyze select * from Orders where customer_id = 11;
create index idx_orders_customer_id on Orders(customer_id);

-- Seq scan: 13 ms
-- Index scan: 0.094 ms -> nhanh hơn đáng kể 
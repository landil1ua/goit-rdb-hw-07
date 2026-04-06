-- 1. Витягуємо рік, місяць і число з атрибута date
select
    id,
    date,
    year(date)  as year,
    month(date) as month,
    day(date)   as day
from orders
;


-- 2. Додаємо один день до атрибута date
select
    id,
    date,
    date_add(date, interval 1 day) as date_plus_1
from orders
;


-- 3. Кількість секунд з початку відліку (UNIX timestamp)
select
    id,
    date,
    unix_timestamp(date) as timestamp_sec
from orders
;


-- 4. Кількість рядків із date між двома значеннями
select count(*) as cnt_rows
from orders
where date between '1996-07-10 00:00:00' and '1996-10-08 00:00:00'
;


-- 5. JSON-об'єкт {"id": <id>, "date": <date>}
select
    id,
    date,
    json_object('id', id, 'date', date) as json_data
from orders
;

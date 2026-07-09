create database order_details;
 use order_details;
 create table order_tb(
  order_id int,
  product varchar(20),
  product_qty int,
  unit_price decimal(10,2),
  total_price decimal(10,2)
  );
  
  create table order_backup (
  order_id int,
  product varchar(20),
  total_price decimal (10,2)
  );
  
  #insert trigger
  DELIMITER $$
  create trigger trg_after_insert
  after insert
  on order_tb
  for each row
  begin
  insert into order_backup(order_id,product,total_price)values(new.order_id,new.product,new.total_price);
  end $$
  delimiter ;
  
  #after update
  DELIMITER $$
  create trigger trg_after_update
  after update
  on order_tb
  for each row
  begin
  insert into order_backup(order_id,product,total_price)values(new.order_id,new.product,new.total_price);
  end $$
  delimiter ;
  
  insert into order_tb values(100,'laptop',2,25000,30000),(2000,'mouse',3,15000,20000),
  (300,'keyboard',4,40000,45000);
  select*from order_backup;
  
  #update
  set sql_safe_updates=0;
  update order_tb
  set total_price  = 70000
  where order_id=100;
  
  select*from order_backup;
  
  
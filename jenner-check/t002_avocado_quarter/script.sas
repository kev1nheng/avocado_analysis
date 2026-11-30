/* Code needed to quarter aggregation */

proc sql;
create table avocado_t as
select Date, mean(Total_Volume) as Total_Volume,
mean(_4046) as small_size, mean(_4225) as large_size,
mean(_4770) as xlarge_size,
mean(Total_Bags) as Total_Bags, 
mean(Small_Bags) as Small_Bags,
mean(Large_Bags) as Large_Bags, mean(XLarge_Bags) as XLarge_Bags
from work.avocado
group by Date;
quit;

data work.avocado_t;
set work.avocado_t;
Q = qtr(Date);
Y = year(Date);
M = month(Date);
D = day(Date);
quarter = Date;
week = Date;
format Date date9.;
format week weekw.;
format quarter yyq.;
run;


/* SQL code to aggregate in quarter, I had to export manually in excel to combime them */

proc sql;
create table avocado_q01 as
select Q, mean(Total_Volume) as Total_Volume,
mean(small_size) as small_size, mean(large_size) as large_size,
mean(xlarge_size) as xlarge_size,
mean(Total_Bags) as Total_Bags, 
mean(Small_Bags) as Small_Bags,
mean(Large_Bags) as Large_Bags, mean(XLarge_Bags) as XLarge_Bags
from work.avocado_t  
where Y = 2015
group by Q;
quit;

proc sql;
create table avocado_q02 as
select Q, mean(Total_Volume) as Total_Volume,
mean(small_size) as small_size, mean(large_size) as large_size,
mean(xlarge_size) as xlarge_size,
mean(Total_Bags) as Total_Bags, 
mean(Small_Bags) as Small_Bags,
mean(Large_Bags) as Large_Bags, mean(XLarge_Bags) as XLarge_Bags
from work.avocado_t  
where Y = 2016
group by Q;
quit;

proc sql;
create table avocado_q03 as
select Q, mean(Total_Volume) as Total_Volume,
mean(small_size) as small_size, mean(large_size) as large_size,
mean(xlarge_size) as xlarge_size,
mean(Total_Bags) as Total_Bags, 
mean(Small_Bags) as Small_Bags,
mean(Large_Bags) as Large_Bags, mean(XLarge_Bags) as XLarge_Bags
from work.avocado_t  
where Y = 2017
group by Q;
quit;

proc sql;
create table avocado_q04 as 
select Q, mean(Total_Volume) as Total_Volume,
mean(small_size) as small_size, mean(large_size) as large_size,
mean(xlarge_size) as xlarge_size,
mean(Total_Bags) as Total_Bags, 
mean(Small_Bags) as Small_Bags,
mean(Large_Bags) as Large_Bags, mean(XLarge_Bags) as XLarge_Bags
from work.avocado_t  
where Y = 2018
group by Q;
quit;

proc sql;
create table avocado_2018q as
select 2018 as Year,Q as Quarter,small_size, large_size, xlarge_size,Total_Bags, Small_Bags,XLarge_Bags
from work.avocado_q04;
quit;

proc sql;
create table avocado_2017q as
select 2017 as Year,Q as Quarter,small_size, large_size, xlarge_size,Total_Bags, Small_Bags,XLarge_Bags
from work.avocado_q03;
quit;


proc sql;
create table avocado_2016q as 
select 2016 as Year,Q as Quarter,small_size, large_size, xlarge_size,Total_Bags, Small_Bags,XLarge_Bags
from work.avocado_q02;
quit;

proc sql;
create table avocado_2015q as
select 2015 as Year,Q as Quarter,small_size, large_size, xlarge_size,Total_Bags, Small_Bags,XLarge_Bags
from work.avocado_q01;
quit;

proc sort data=work.avocado_2015q;
 by Year;
 run;

 proc sort data=work.avocado_2016q;
 by Year;
 run;

 proc sort data=work.avocado_2017q;
 by Year;
 run;

  proc sort data=work.avocado_2018q;
 by Year;
 run;

 proc print data=avocado_2015q;
 run;


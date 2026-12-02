/* mock stand-in for mydir.tropic (store week price quant deal) */
data Tropic;
input store week price quant deal;
datalines;
2 1 3.19 3717 0
14 8 3.69 2515 1
32 15 3.69 2506 0
52 22 3.49 2726 1
62 29 3.49 2703 1
68 36 3.19 4489 0
71 43 2.99 4753 0
72 50 3.19 2813 0
93 57 3.29 3605 0
95 64 3.69 2702 0
111 71 3.19 2943 0
123 78 3.19 3651 0
124 85 2.99 4705 0
130 92 3.49 4021 0
5 99 3.29 3742 0
8 2 3.29 3277 0
2 9 3.79 3747 0
14 16 3.29 4337 1
32 23 3.79 2875 0
52 30 2.99 3292 0
62 37 3.29 2911 0
68 44 2.99 6467 0
71 51 3.69 3690 1
72 58 3.29 3384 0
93 65 3.49 3710 0
95 72 2.99 6378 0
111 79 3.79 2115 0
123 86 3.29 4327 0
124 93 3.49 2929 0
130 100 3.79 2650 0
5 3 3.29 2949 0
8 10 2.99 3942 1
2 17 3.79 2705 1
14 24 3.49 2488 0
32 31 3.69 2636 0
52 38 3.49 5147 1
62 45 3.49 5676 1
68 52 3.49 5019 0
71 59 3.19 3381 1
72 66 2.99 4415 0
93 73 3.29 3230 0
95 80 3.69 3135 1
111 87 3.19 4709 0
123 94 3.69 3565 0
124 101 3.49 4791 0
130 4 3.79 3802 0
5 11 3.49 3198 0
8 18 3.49 2452 0
2 25 3.19 4262 1
14 32 3.69 2433 1
32 39 3.19 4602 1
52 46 3.69 2154 0
62 53 3.69 2852 0
68 60 3.29 4174 0
71 67 2.99 5908 0
72 74 3.49 3426 0
93 81 3.19 2941 0
95 88 3.29 3781 0
111 95 3.69 2150 0
123 102 3.69 2819 0
124 5 2.99 5494 0
130 12 3.79 4427 1
5 19 3.29 3903 0
8 26 3.29 4781 0
2 33 3.69 2748 0
14 40 3.19 5709 1
32 47 3.79 3818 0
52 54 3.49 3427 1
62 61 2.99 6229 1
68 68 3.19 4717 0
71 75 3.49 4455 0
72 82 3.29 5535 0
93 89 3.19 2941 0
95 96 3.29 3036 0
111 103 3.69 4135 0
123 6 3.79 2644 0
124 13 3.79 2210 0
130 20 3.79 3659 0
5 27 3.19 3835 0
8 34 2.99 5685 0
2 41 3.49 3379 0
14 48 2.99 5349 0
32 55 3.19 3062 1
52 62 3.49 4447 0
62 69 3.69 5111 1
68 76 3.29 2921 0
71 83 2.99 3030 0
72 90 3.79 2180 0
93 97 3.19 3835 0
95 104 3.19 2772 0
111 7 3.69 2828 1
123 14 3.29 3985 0
124 21 2.99 6204 0
130 28 3.49 3963 0
5 35 3.69 2955 0
8 42 3.69 2343 0
;
run;


/*lq & lp*/
data Tropic;
set tropic;
lq=log(quant);
lp=log(price);
run;

/*season*/
data Tropic;
set tropic;
qrt1=0;
qrt2=0;
qrt3=0;
if (week>=1 and week<=13) or (week>=53 and week<=65) then qrt1=1;
if (week>=14 and week<=26) or (week>=66 and week<=78) then qrt2=1;
if (week>=27 and week<=39) or (week>=79 and week<=91) then qrt3=1;
run;

/* Get frequency table of DEAL and STORE */
data Tropic;
set tropic;
proc freq;
table deal store;
run;

/* Get descriptive statistics of sales by deal */
data Tropic;
set tropic;
proc means;
var quant;
class deal;
run;

/* Get average sales volume and price by store */
data Tropic;
set tropic;
proc means;
var quant price;
class store;
run;

/* Get average sales volume and price by quarter */
data Tropic;
set tropic;
if (week>=1 and week<=13) or (week>=53 and week<=65) then quarter=1;
if (week>=14 and week<=26) or (week>=66 and week<=78) then quarter=2;
if (week>=27 and week<=39) or (week>=79 and week<=91) then quarter=3;
if (week>=40 and week<=52) or (week>=92 and week<=104) then quarter=4;
run;

proc means;
var quant price;
class quarter;
run;

/* Get correlation matrix of sales, price, week, and deal */
data Tropic;
set tropic;
proc corr;
var quant price week deal;
run;

/*year*/
data Tropic;
set tropic;
Year09=0;
if (week>=1 and week<=52) then Year09=1;
run;

data Tropic;
set tropic;
if (week>=1 and week<=52) then Year=2009;
 else Year=2010;
proc means;
var quant price deal;
class Year;
run;

/*decimal*/
data Tropic;
set tropic;
end9=0;
if (MOD(price*100,10)=9) then end9=1;
run;

/*store*/
data Tropic;
set tropic;
store2=0;
if (store=2) then store2=1;
store14=0;
if (store=14) then store14=1;
store32=0;
if (store=32) then store32=1;
store52=0;
if (store=52) then store52=1;
store62=0;
if (store=62) then store62=1;
store68=0;
if (store=68) then store68=1;
store71=0;
if (store=71) then store71=1;
store72=0;
if (store=72) then store72=1;
store93=0;
if (store=93) then store93=1;
store95=0;
if (store=95) then store95=1;
store111=0;
if (store=111) then store111=1;
store123=0;
if (store=123) then store123=1;
store124=0;
if (store=124) then store124=1;
store130=0;
if (store=130) then store130=1;
run;

/*Holiday*/
data Tropic;
set tropic;
 if week=1 or week=3 or week=7 or week=22 or week=27 
 or week= 36 or week=41 or week=46 or week=48
 or week=52 or week=53 or week= 55 or week= 59 or week=74
 or week=79 or week=88 or week=92 or week=97 
 or week=99 or week=103 or week=104 then Holiday=1; else Holiday=0;
run;

/*One week before Holiday*/
data Tropic;
set tropic;
 if week=2 or week=6 or week=21 or week=26 
 or week=35 or week=40 or week=45 or week=47
 or week=51 or week=52 or week= 54 or week= 58 or week=73
 or week=78 or week=87 or week=91 or week=96 
 or week=98 or week=102 or week=103 then BeforeHoliday=1; else BeforeHoliday=0;
run;

proc reg;
/*model quant = price deal - linear model */
model quant = price deal week qrt1 qrt2 qrt3 end9 store2 store14 store32 store52 store62 store68 store71 store72 store93 store95 store111 store123 store124 store130 Holiday BeforeHoliday;    
/*model lq = lp deal - log-log model */
model lq = lp deal week qrt1 qrt2 qrt3 end9 store2 store14 store32 store52 store62 store68 store71 store72 store93 store95 store111 store123 store124 store130 Holiday BeforeHoliday;  
/*model lq = price deal - semi-log models */
model lq = price deal week qrt1 qrt2 qrt3 end9 store2 store14 store32 store52 store62 store68 store71 store72 store93 store95 store111 store123 store124 store130 Holiday BeforeHoliday; 
model lq = price deal week qrt1 qrt2 qrt3 end9 store2 store14 store32 store52 store62 store68 store71 store72 store93 store95 store111 store123 store124 store130 BeforeHoliday; 
run; 

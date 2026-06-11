/***************************************************************************************/
/* Kaggle Dataset - Human Resources Analytics */
/***************************************************************************************/

DATA work.data;
  INPUT satisfaction_level last_evaluation number_project average_montly_hours
        time_spend_company Work_accident left promotion_last_5years
        sales $ salary $;
DATALINES;
0.38 0.53 2 157 3 0 1 0 sales low
0.8 0.86 5 262 6 0 1 0 sales medium
0.11 0.88 7 272 4 0 1 0 sales medium
0.72 0.87 5 223 5 0 1 0 sales low
0.37 0.52 2 159 3 0 1 0 sales low
0.41 0.5 2 153 3 0 1 0 sales low
0.1 0.77 6 247 4 0 1 0 sales low
0.92 0.85 5 259 5 0 1 0 sales low
0.89 1 5 224 5 0 1 0 sales low
0.42 0.53 2 142 3 0 1 0 sales low
0.45 0.54 2 135 3 0 1 0 sales low
0.11 0.81 6 305 4 0 1 0 sales low
0.84 0.92 4 234 5 0 1 0 sales low
0.41 0.55 2 148 3 0 1 0 sales low
0.36 0.56 2 137 3 0 1 0 sales low
0.38 0.54 2 143 3 0 1 0 sales low
0.45 0.47 2 160 3 0 1 0 sales low
0.78 0.99 4 255 6 0 1 0 sales low
0.45 0.51 2 160 3 1 1 1 sales low
0.76 0.89 5 262 5 0 1 0 sales low
0.11 0.83 6 282 4 0 1 0 sales low
0.38 0.55 2 147 3 0 1 0 sales low
0.09 0.95 6 304 4 0 1 0 sales low
0.46 0.57 2 139 3 0 1 0 sales low
0.4 0.53 2 158 3 0 1 0 sales low
0.89 0.92 5 242 5 0 1 0 sales low
0.82 0.87 4 239 5 0 1 0 sales low
0.4 0.49 2 135 3 0 1 0 sales low
0.41 0.46 2 128 3 0 1 0 accounting low
0.38 0.5 2 132 3 0 1 0 accounting low
;
RUN;

/*to view descriptor information of the datafile*/
PROC CONTENTS DATA=work.data varnum;RUN;

/*display first 10 obs*/
PROC PRINT DATA=work.data(FIRSTOBS=1 OBS=10);RUN;

PROC FORMAT;
    value $deptfmt
    'IT'='IT'
    'RandD'='RandD'
    'accounting'='Accounting'
    'hr'='HR'
    'management'='Management'
    'marketing'='Marketing'
    'product_mng'='Product_Mng'
    'sales'='Sales'
    'support'='Support'
    'technical'='Technical';
RUN;

/*recoding*/
DATA work.datav1;
    SET work.data (RENAME=(sales=dept left=left_company Work_accident=work_accident average_montly_hours=average_monthly_hours));

    IF salary="low" THEN nsalary=1;
    ELSE IF salary='medium' THEN nsalary=2;
    ELSE IF salary='high' THEN nsalary=3;

    length dept $10;
    format dept $deptfmt.;
RUN;

PROC SORT DATA=work.datav1 out=work.datav1sorted;
    BY left_company salary;
RUN;

PROC MEANS DATA=work.datav1sorted maxdec=2;
    VAR satisfaction_level last_evaluation number_project average_monthly_hours time_spend_company nsalary;
    BY left_company salary;
RUN;

PROC FREQ DATA=work.datav1sorted;
    TABLES left_company*dept*salary/ NOFREQ NOROW NOPERCENT;
RUN;

PROC LOGISTIC DESCENDING DATA=work.datav1sorted;
    MODEL left_company = satisfaction_level last_evaluation average_monthly_hours time_spend_company nsalary/ LINK=LOGIT RSQ STB;
    OUTPUT P=pred OUT=work.output1;
RUN;

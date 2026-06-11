/***************************************************************************************/
/* Kaggle Dataset - Video Game Sales and Ratings */
/***************************************************************************************/

DATA work.data;
  LENGTH Name $44 Platform $4 Genre $12 Publisher $38
         Developer $38 Rating $4 User_Score $4;
  INPUT Name $ Platform $ Year_of_Release NA_Sales EU_Sales JP_Sales
        Other_Sales Global_Sales Critic_Score Critic_Count User_Score $
        User_Count Developer $ Rating $;
DATALINES;
WiiSports Wii 2006 41.36 28.96 3.77 8.45 82.53 76 51 8 322 Nintendo E
MarioBros NES 1985 29.08 3.58 6.81 0.77 40.24 . . . . . .
MarioKartWii Wii 2008 15.68 12.76 3.79 3.29 35.52 82 73 8.3 709 Nintendo E
NintendoWiiSports Wii 2009 15.61 10.93 3.28 2.95 32.77 80 73 8 192 Nintendo E
NewSuperMarioBros DS 2006 11.28 9.14 6.5 2.88 29.8 89 65 8.5 431 Nintendo E
WiiFit Wii 2007 8.94 8.03 3.6 2.15 22.72 76 51 7.7 146 Nintendo E
WiiFitPlus Wii 2009 9.09 8.59 2.53 1.79 22 81 55 7.6 153 Nintendo E
LuigisMansion GC 2001 5.63 2.89 1.27 0.73 10.52 78 63 7.1 233 Nintendo E
PicrossDS DS 2007 0.47 0.53 1.7 0.06 2.76 81 48 8.4 104 Nintendo E
GhostTrick DS 2010 0.18 0.18 0.65 0.04 1.05 80 21 8.9 118 Capcom T
NSMB2 3DS 2012 5.28 2.72 2.45 0.89 11.34 78 65 7 393 Nintendo E
Fifa12 PS3 2011 1.29 7.6 0.04 2.12 11.05 84 64 8 3495 EASports E
GTA5 X360 2013 9.63 5.31 0.06 1.38 16.38 97 41 7.7 2139 Rockstar M
Skyrim X360 2011 6.37 4.49 0.35 1.03 12.24 96 52 8.7 3637 Bethesda M
Minecraft X360 2013 5.87 1.97 0.17 0.72 8.73 . . 8.7 3247 Mojang E10
Halo4 X360 2012 6.72 1.74 0.05 0.45 8.96 87 87 7.4 4255 Microsoft M
CallOfDutyMW2 X360 2009 8.52 3.09 0.08 0.73 12.42 94 69 tbd 0 Infinity M
ResidentEvil6 PS3 2012 2.19 2.04 0.74 0.69 5.66 74 72 5.6 2376 Capcom M
FinalFantasy13 PS3 2009 1.41 0.95 1.3 0.26 3.92 83 55 7.7 1226 SquareEnix T
BioShockInfinite PS3 2013 2.43 1.15 0.09 0.33 4 94 82 8.5 4059 Irrational M
;
RUN;

PROC CONTENTS DATA=work.data VARNUM;RUN;
PROC PRINT DATA=work.data(OBS=10);RUN;
PROC FREQ DATA=work.data;TABLES User_Score Rating;RUN;

*recoding, remove missing names and handle tbd User_Score;
DATA work.data2;
    SET work.data;
    IF Name='' THEN DELETE;
    IF Rating='K-A' THEN DELETE;
    IF User_Score='tbd' THEN User_Score2=.;
    ELSE User_Score2=input(User_Score,6.);
    DROP User_Score;
    RENAME User_Score2=User_Score;
RUN;

PROC CONTENTS DATA=work.data2 VARNUM;RUN;
PROC PRINT DATA=work.data2(OBS=10);RUN;

PROC MEANS DATA=work.data2 MAXDEC=2;
    VAR NA_Sales EU_Sales JP_Sales Other_Sales Global_Sales
        Critic_Score Critic_Count User_Score User_Count;
RUN;

PROC FREQ DATA=work.data2;
    TABLES Platform Genre Rating;
RUN;

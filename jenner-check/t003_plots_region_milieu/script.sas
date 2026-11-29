* libname;
libname indata ".";

/* donnees d'exemple: meme structure que indata.data produite par wrangling.sas */
data indata.data;
	length group_age $ 10;
	input sexe age milieu region educ_an naissance group_age $;
	datalines;
1 65 2 2 10 1953 1950-1954
1 65 2 4 9 1953 1950-1954
1 64 1 8 12 1954 1950-1954
2 64 1 2 8 1954 1950-1954
2 64 1 4 10 1954 1950-1954
2 68 1 8 11 1950 1950-1954
1 62 1 2 8 1956 1955-1959
1 63 1 4 10 1955 1955-1959
1 60 1 8 14 1958 1955-1959
2 59 2 2 7 1959 1955-1959
2 59 2 4 5 1959 1955-1959
2 59 1 8 9 1959 1955-1959
1 58 2 2 6 1960 1960-1964
1 57 2 4 8 1961 1960-1964
1 55 1 8 11 1963 1960-1964
2 54 1 2 8 1964 1960-1964
2 54 1 4 6 1964 1960-1964
2 56 1 8 10 1962 1960-1964
1 53 1 2 8 1965 1965-1969
1 51 1 4 8 1967 1965-1969
1 49 1 8 13 1969 1965-1969
2 53 2 2 6 1965 1965-1969
2 51 2 4 6 1967 1965-1969
2 49 1 8 9 1969 1965-1969
1 48 2 2 6 1970 1970-1974
1 48 2 4 6 1970 1970-1974
1 46 1 8 10 1972 1970-1974
2 48 1 2 7 1970 1970-1974
2 48 1 4 5 1970 1970-1974
2 48 1 8 9 1970 1970-1974
1 40 1 2 6 1978 1975-1979
1 39 1 4 7 1979 1975-1979
1 41 1 8 9 1977 1975-1979
2 41 2 2 3 1977 1975-1979
2 40 2 4 5 1978 1975-1979
2 43 1 8 7 1975 1975-1979
1 38 2 2 3 1980 1980-1984
1 35 2 4 6 1983 1980-1984
1 37 1 8 10 1981 1980-1984
2 37 1 2 4 1981 1980-1984
2 37 1 4 6 1981 1980-1984
2 37 1 8 7 1981 1980-1984
1 30 1 2 4 1988 1985-1989
1 30 1 4 7 1988 1985-1989
1 33 1 8 7 1985 1985-1989
2 29 2 2 2 1989 1985-1989
2 33 2 4 1 1985 1985-1989
2 30 1 8 9 1988 1985-1989
1 24 2 2 4 1994 1990-1994
1 28 2 4 2 1990 1990-1994
1 27 1 8 6 1991 1990-1994
2 26 1 2 1 1992 1990-1994
2 24 1 4 2 1994 1990-1994
2 26 1 8 5 1992 1990-1994
1 23 1 2 2 1995 1995-2000
1 19 1 4 4 1999 1995-2000
1 23 1 8 7 1995 1995-2000
2 21 2 2 2 1997 1995-2000
2 22 2 4 3 1996 1995-2000
2 20 1 8 7 1998 1995-2000
;
run;

/*
'Moyenne des années de scolarité selon la génération au Niger et la région'
*/
/* Préparation de la données */
proc means data=indata.data nway noprint;
  where naissance >= 1950 and naissance <= 2000;
  class group_age sexe region;
  var educ_an;
  output out=r_summary_data mean=mo n=n;
run;

/* Agregation groupe d'âge et sexe */
data r_summary_data;
  set r_summary_data;
  if not missing(mo) and not missing(n);
run;

/* Plot par génération, region d'habitation et selon le sexe */
* région de Niamey (la région la plus développée);
proc sgplot data=r_summary_data;
where region=8;
scatter x=group_age y=mo / group=sexe groupdisplay=cluster
markerattrs=(symbol=circlefilled);
series x=group_age y=mo / group=sexe;
xaxis display=(nolabel);
yaxis grid label='Moyenne des années d''études';
keylegend / title='sexe (1=Homme, 2=Femme)' position=bottom across=2;
title 'Moyenne des années de scolarité selon la génération au Niger (Niamey)';
run;
**************;
* région de Diffa (la région la moins développée);
proc sgplot data=r_summary_data;
where region=2;
scatter x=group_age y=mo / group=sexe groupdisplay=cluster
markerattrs=(symbol=circlefilled);
series x=group_age y=mo / group=sexe;
xaxis display=(nolabel);
yaxis grid label='Moyenne des années d''études';
keylegend / title='sexe (1=Homme, 2=Femme)' position=bottom across=2;
title 'Moyenne des années de scolarité selon la génération au Niger (Diffa)';
run;

**************;
* région de Maradi (économiquement développée mais conservatrice);
proc sgplot data=r_summary_data;
where region=4;
scatter x=group_age y=mo / group=sexe groupdisplay=cluster
markerattrs=(symbol=circlefilled);
series x=group_age y=mo / group=sexe;
xaxis display=(nolabel);
yaxis grid label='Moyenne des années d''études';
keylegend / title='sexe (1=Homme, 2=Femme)' position=bottom across=2;
title 'Moyenne des années de scolarité selon la génération au Niger (Maradi)';
run;
**************;
*milieu;

/*
'Moyenne des années de scolarité selon la génération au Niger et le milieu d'habitation'
*/
/* Préparation de la données */
proc means data=indata.data nway noprint;
  where naissance >= 1950 and naissance <= 2000;
  class group_age sexe milieu;
  var educ_an;
  output out=d_summary_data mean=mo n=n;
run;

/* Plot par génération, milieu d'habitation et selon le sexe */
* milieu urbain;
proc sgplot data=d_summary_data;
where milieu=1;
scatter x=group_age y=mo / group=sexe groupdisplay=cluster
markerattrs=(symbol=circlefilled);
series x=group_age y=mo / group=sexe;
xaxis display=(nolabel);
yaxis grid label='Moyenne des années d''études';
keylegend / title='sexe (1=Homme, 2=Femme)' position=bottom across=2;
title 'Moyenne des années de scolarité selon la génération au Niger (urbain)';
run;

*milieu rural;
proc sgplot data=d_summary_data;
where milieu=2;
*panelby region;
scatter x=group_age y=mo / group=sexe groupdisplay=cluster
markerattrs=(symbol=circlefilled);
series x=group_age y=mo / group=sexe;
xaxis display=(nolabel);
yaxis grid label='Moyenne des années d''études';
keylegend / title='sexe (1=Homme, 2=Femme)' position=bottom across=2;
title 'Moyenne des années de scolarité selon la génération au Niger (rural)';
run;



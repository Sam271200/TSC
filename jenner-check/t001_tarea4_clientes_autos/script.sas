*Lo primero que hicimos fue subir nuestros datasets que encontramos a SAS en este caso fueron dos
Clientes y Autos que se relacionan por la compra de algun modelo de autos*;
Data Clientes;
infile datalines DSD MISSOVER FIRSTOBS=2;
INPUT ID Gender$ Ever_Married$ Age Graduated$ Profession$ Work_Experience Spending_Score$ Family_Size Car$;
datalines;
ID,Gender,Ever_Married,Age,Graduated,Profession,Work_Experience,Spending_Score,Family_Size,Car
458989,Female,Yes,36,Yes,Engineer,0,Low,1,"Mahindra Xylo D2 BSIV"
458994,Male,Yes,37,Yes,Healthcare,8,Average,4,"Maruti Swift 1.3 VXi"
458996,Female,Yes,69,No,,0,Low,1,"Ford Figo Aspire Facelift"
459000,Male,Yes,59,No,Executive,11,High,2,"Chevrolet Tavera Neo 3 LS 7 C BSIII"
459003,Male,Yes,47,Yes,Doctor,0,High,5,"Maruti Alto LXi"
459005,Male,Yes,61,Yes,Doctor,5,Low,3,"Mahindra Scorpio S7 140 BSIV"
459008,Female,Yes,47,Yes,Artist,1,Average,3,"Ford Fiesta Classic 1.4 SXI Duratorq"
459013,Male,Yes,50,Yes,Artist,2,Average,4,"Hyundai EON D Lite Plus"
459014,Male,No,19,No,Healthcare,0,Low,4,"Audi Q5 2.0 TDI"
459015,Male,No,22,No,Healthcare,0,Low,3,"Volkswagen Polo 1.5 TDI Highline"
459016,Female,No,22,No,Healthcare,0,Low,6,"Skoda Superb Ambition 2.0 TDI CR AT"
459024,Male,Yes,50,Yes,Artist,1,Average,5,"Maruti Wagon R DUO LPG"
;
RUN;

Data Autos;
infile datalines DSD MISSOVER FIRSTOBS=2;
INPUT Car$ Year Selling_Price Km_Driven Fuel$ Seller_Type$ Transmission$ Owner$;
datalines;
Car,year,selling_price,km_driven,fuel,seller_type,transmission,owner
"Mahindra Xylo D2 BSIV",2016,840000,70000,Diesel,Individual,Manual,"Second Owner"
"Maruti Swift 1.3 VXi",2010,2550000,40000,Petrol,Individual,Automatic,"Second Owner"
"Ford Figo Aspire Facelift",2011,270000,180000,Diesel,Individual,Manual,"Second Owner"
"Chevrolet Tavera Neo 3 LS 7 C BSIII",2016,690000,80000,Petrol,Individual,Automatic,"First Owner"
"Maruti Alto LXi",2013,550000,29000,Diesel,Individual,Manual,"First Owner"
"Mahindra Scorpio S7 140 BSIV",2009,150000,79000,Petrol,Individual,Manual,"Third Owner"
"Ford Fiesta Classic 1.4 SXI Duratorq",2011,1190000,175900,Diesel,Dealer,Automatic,"First Owner"
"Hyundai EON D Lite Plus",2018,930000,14500,Petrol,Dealer,Manual,"First Owner"
"Audi Q5 2.0 TDI",2017,700000,10000,Petrol,Individual,Manual,"First Owner"
"Volkswagen Polo 1.5 TDI Highline",2018,624000,14681,Diesel,Dealer,Manual,"First Owner"
"Skoda Superb Ambition 2.0 TDI CR AT",2017,860000,82080,Diesel,Individual,Automatic,"First Owner"
"Maruti Wagon R DUO LPG",2019,750000,15000,Petrol,Individual,Manual,"First Owner"
;
RUN;
PROC SORT DATA=Clientes; By Car; Run;
PROC SORT DATA=Autos; By Car; Run;
DATA Ventas;
MERGE Clientes Autos;
BY CAR;
RUN;

*Ahora generamos un resumen de cada tabla donde nos indica sus respectivas caracteristicas*;
proc contents data=Autos; run;

proc contents data=Clientes; run;

proc contents data=Ventas; run;

*Aqui creamos una nueva tabla con una condicion en la culumna Selling_Price*;
data  Ventas_Precio;
     set Ventas(where=(Selling_Price<=400000));
     run;
     
*Tambien creamos una columna para comprarar el modelo de autos con su respectivo precio y 
en que trabaja la persona que lo compro*;
data Precio_Auto(keep=Car  Selling_Price Gender );
      set Ventas;
run;


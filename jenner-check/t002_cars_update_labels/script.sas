data cars_update; *cria data set;
    set sashelp.cars; *origem dos dados;
	keep Make Model MSRP Invoice AvgMPG; *determina as coluna;
	AvgMPG=mean(MPG_Highway, MPG_City); *cria nova coluna aplicando a média;
	label MSRP="Manufacturer Suggested Retail Price" 
          AvgMPG="Average Miles per Gallon"
          Invoice = "Invoice Price"; *alterando o label;
run;

proc means data=cars_update min mean max;
    var MSRP Invoice;
run;

proc print data=cars_update label; *label força a exibição do label alterado;
    var Make Model MSRP Invoice AvgMPG;
run;



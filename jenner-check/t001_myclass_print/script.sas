/*Lendo a tabela sashelp.class e copida para o data myclass*/
data myclass;
	set sashelp.class;
run;

/*visualizando o data myclass no Results*/
proc print data=myclass;
run;

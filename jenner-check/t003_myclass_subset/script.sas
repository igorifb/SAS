data myclass;
	set sashelp.class;
	where Age >=15;
	*keep Name Age Height;*Retorna apenas esses campos;
	drop Sex Weight;
	*Retorna todas as colunas exceto Sex e Weight;
run;

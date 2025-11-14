function UPBIXB01()
	local aSXB := {}

	aAdd(aSXB,{;
				"BIAREA",; //XB_ALIAS
				"1",; //XB_TIPO
				"01",; //XB_SEQ
				"RE",; //XB_COLUNA
				"Áea Stage           ",; //XB_DESCRI
				"Area Stage          ",; //XB_DESCSPA
				"Stage Area          ",; //XB_DESCENG
				"SB1                                                                                                                                                                                                                                                       ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		})

	aAdd(aSXB,{;
				"BIAREA",; //XB_ALIAS
				"2",; //XB_TIPO
				"01",; //XB_SEQ
				"01",; //XB_COLUNA
				"                    ",; //XB_DESCRI
				"                    ",; //XB_DESCSPA
				"                    ",; //XB_DESCENG
				"BIXSelAreas(@MV_PAR04)                                                                                                                                                                                                                                    ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		})

	aAdd(aSXB,{;
				"BIAREA",; //XB_ALIAS
				"5",; //XB_TIPO
				"01",; //XB_SEQ
				"  ",; //XB_COLUNA
				"                    ",; //XB_DESCRI
				"                    ",; //XB_DESCSPA
				"                    ",; //XB_DESCENG
				".T.                                                                                                                                                                                                                                                       ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		})

	aAdd(aSXB,{;
				"BIXCTS",; //XB_ALIAS
				"1",; //XB_TIPO
				"01",; //XB_SEQ
				"DB",; //XB_COLUNA
				"Visao Gerencial     ",; //XB_DESCRI
				"Vision de  Gestion  ",; //XB_DESCSPA
				"Management View     ",; //XB_DESCENG
				"CTS                                                                                                                                                                                                                                                       ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		})

	aAdd(aSXB,{;
				"BIXCTS",; //XB_ALIAS
				"2",; //XB_TIPO
				"01",; //XB_SEQ
				"02",; //XB_COLUNA
				"Cod Visao + Entid Ge",; //XB_DESCRI
				"Cod Vision + Ente Ge",; //XB_DESCSPA
				"View Code + Man. Ent",; //XB_DESCENG
				"                                                                                                                                                                                                                                                          ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		})

	aAdd(aSXB,{;
				"BIXCTS",; //XB_ALIAS
				"4",; //XB_TIPO
				"01",; //XB_SEQ
				"01",; //XB_COLUNA
				"Cod Visao           ",; //XB_DESCRI
				"Cod Vision          ",; //XB_DESCSPA
				"View Code           ",; //XB_DESCENG
				"CTS_CODPLA                                                                                                                                                                                                                                                ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		})

	aAdd(aSXB,{;
				"BIXCTS",; //XB_ALIAS
				"4",; //XB_TIPO
				"01",; //XB_SEQ
				"02",; //XB_COLUNA
				"Entid Gerenc        ",; //XB_DESCRI
				"Ente de Gest.       ",; //XB_DESCSPA
				"Management Entity   ",; //XB_DESCENG
				"CTS_CONTAG                                                                                                                                                                                                                                                ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		})

	aAdd(aSXB,{;
				"BIXCTS",; //XB_ALIAS
				"4",; //XB_TIPO
				"01",; //XB_SEQ
				"03",; //XB_COLUNA
				"Entid Super         ",; //XB_DESCRI
				"Entie Super         ",; //XB_DESCSPA
				"Sup. Entity         ",; //XB_DESCENG
				"CTS_CTASUP                                                                                                                                                                                                                                                ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		})

	aAdd(aSXB,{;
				"BIXCTS",; //XB_ALIAS
				"4",; //XB_TIPO
				"01",; //XB_SEQ
				"04",; //XB_COLUNA
				"Desc Ent Ger        ",; //XB_DESCRI
				"Desc Ent Ges        ",; //XB_DESCSPA
				"Man. Ent. Desc.     ",; //XB_DESCENG
				"CTS_DESCCG                                                                                                                                                                                                                                                ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		})

	aAdd(aSXB,{;
				"BIXCTS",; //XB_ALIAS
				"5",; //XB_TIPO
				"01",; //XB_SEQ
				"  ",; //XB_COLUNA
				"                    ",; //XB_DESCRI
				"                    ",; //XB_DESCSPA
				"                    ",; //XB_DESCENG
				"CTS_CONTAG                                                                                                                                                                                                                                                ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		})

	aAdd(aSXB,{;
				"BIXCTS",; //XB_ALIAS
				"6",; //XB_TIPO
				"01",; //XB_SEQ
				"  ",; //XB_COLUNA
				"                    ",; //XB_DESCRI
				"                    ",; //XB_DESCSPA
				"                    ",; //XB_DESCENG
				"CTS->CTS_CODPLA=M->CTS_CODPLA                                                                                                                                                                                                                             ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		}) 	
return aSXB 
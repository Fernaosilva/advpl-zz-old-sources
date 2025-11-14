function UPBIXB06()
	local aSXB := {}
	
	//-------------------------------------------------------------------
	// Consulta específica de perfis de extração. 
	//------------------------------------------------------------------- 		
	aAdd(aSXB,{;
				"BIPROF",; 				 //XB_ALIAS
				"1",; 					 //XB_TIPO
				"01",; 				     //XB_SEQ
				"RE",; 				     //XB_COLUNA
				"Perfil de Extração  ",; //XB_DESCRI
				"Extraction Profile  ",; //XB_DESCSPA
				"Perfil de Extraccion",; //XB_DESCENG
				"SB1                                                                                                                                                                                                                                                       ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		})

	aAdd(aSXB,{;
				"BIPROF",; 				 //XB_ALIAS
				"2",; 	   				 //XB_TIPO
				"01",;					 //XB_SEQ
				"01",;					 //XB_COLUNA
				"                    ",; //XB_DESCRI
				"                    ",; //XB_DESCSPA
				"                    ",; //XB_DESCENG
				"BIXChooseProfile(@MV_PAR05)                                                                                                                                                                                                                                   ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		})

	aAdd(aSXB,{;
				"BIPROF",; 				 //XB_ALIAS
				"5",; 					 //XB_TIPO
				"01",; 					 //XB_SEQ
				"  ",; 				     //XB_COLUNA
				"                    ",; //XB_DESCRI
				"                    ",; //XB_DESCSPA
				"                    ",; //XB_DESCENG
				".T.                                                                                                                                                                                                                                                       ",; //XB_CONTEM
				"                                                                                                                                                                                                                                                          "; //XB_WCONTEM
		})	
return aSXB
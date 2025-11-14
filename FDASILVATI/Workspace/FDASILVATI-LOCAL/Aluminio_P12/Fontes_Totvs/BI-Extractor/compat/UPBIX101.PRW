function UPBIX101()
	local aSX1 := {}

	aAdd(aSX1,{;
				"BIXDT1    ",; //X1_GRUPO
				"01",; //X1_ORDEM
				"Período ?                     ",; //X1_PERGUNT
				"¿Periodo ?                    ",; //X1_PERSPA
				"Period ?                      ",; //X1_PERENG
				"MV_CH1",; //X1_VARIAVL
				"N",; //X1_TIPO
				1,; //X1_TAMANHO
				0,; //X1_DECIMAL
				5,; //X1_PRESEL
				"C",; //X1_GSC
				"BIXVerifPeriodo()                                           ",; //X1_VALID
				"MV_PAR01       ",; //X1_VAR01
				"Dia Atual      ",; //X1_DEF01
				"Dia Actual     ",; //X1_DEFSPA1
				"Current Date   ",; //X1_DEFENG1
				"                                                            ",; //X1_CNT01
				"               ",; //X1_VAR02
				"Dia Anterior   ",; //X1_DEF02
				"Dia Anterior   ",; //X1_DEFSPA2
				"Previous Day   ",; //X1_DEFENG2
				"                                                            ",; //X1_CNT02
				"               ",; //X1_VAR03
				"Mês Atual      ",; //X1_DEF03
				"Mes Actual     ",; //X1_DEFSPA3
				"Current Month  ",; //X1_DEFENG3
				"                                                            ",; //X1_CNT03
				"               ",; //X1_VAR04
				"Mês Anterior   ",; //X1_DEF04
				"Mes Anterior   ",; //X1_DEFSPA4
				"Previous month ",; //X1_DEFENG4
				"                                                            ",; //X1_CNT04
				"               ",; //X1_VAR05
				"Data Específica",; //X1_DEF05
				"Fecha Espec.   ",; //X1_DEFSPA5
				"Specific D",; //X1_DEFENG5
				"                                                            ",; //X1_CNT05
				"      ",; //X1_F3
				" ",; //X1_PYME
				"   ",; //X1_GRPSXG
				"              ",; //X1_HELP
				"                                        ",; //X1_PICTURE
				"      "; //X1_IDFIL
		})

	aAdd(aSX1,{;
				"BIXDT1    ",; //X1_GRUPO
				"02",; //X1_ORDEM
				"Data De ?                     ",; //X1_PERGUNT
				"¿De Fecha ?                   ",; //X1_PERSPA
				"Date from ?                   ",; //X1_PERENG
				"MV_CH2",; //X1_VARIAVL
				"D",; //X1_TIPO
				8,; //X1_TAMANHO
				0,; //X1_DECIMAL
				0,; //X1_PRESEL
				"G",; //X1_GSC
				"BIXVerifPeriodo()                                           ",; //X1_VALID
				"MV_PAR02       ",; //X1_VAR01
				"               ",; //X1_DEF01
				"               ",; //X1_DEFSPA1
				"               ",; //X1_DEFENG1
				"                                                            ",; //X1_CNT01
				"               ",; //X1_VAR02
				"               ",; //X1_DEF02
				"               ",; //X1_DEFSPA2
				"               ",; //X1_DEFENG2
				"                                                            ",; //X1_CNT02
				"               ",; //X1_VAR03
				"               ",; //X1_DEF03
				"               ",; //X1_DEFSPA3
				"               ",; //X1_DEFENG3
				"                                                            ",; //X1_CNT03
				"               ",; //X1_VAR04
				"               ",; //X1_DEF04
				"               ",; //X1_DEFSPA4
				"               ",; //X1_DEFENG4
				"                                                            ",; //X1_CNT04
				"               ",; //X1_VAR05
				"               ",; //X1_DEF05
				"               ",; //X1_DEFSPA5
				"          ",; //X1_DEFENG5
				"                                                            ",; //X1_CNT05
				"      ",; //X1_F3
				" ",; //X1_PYME
				"   ",; //X1_GRPSXG
				"              ",; //X1_HELP
				"                                        ",; //X1_PICTURE
				"      "; //X1_IDFIL
		})

	aAdd(aSX1,{;
				"BIXDT1    ",; //X1_GRUPO
				"03",; //X1_ORDEM
				"Data Até ?                    ",; //X1_PERGUNT
				"¿A Fecha ?                    ",; //X1_PERSPA
				"Date to ?                     ",; //X1_PERENG
				"MV_CH3",; //X1_VARIAVL
				"D",; //X1_TIPO
				8,; //X1_TAMANHO
				0,; //X1_DECIMAL
				0,; //X1_PRESEL
				"G",; //X1_GSC
				"BIXVerifPeriodo()                                           ",; //X1_VALID
				"MV_PAR03       ",; //X1_VAR01
				"               ",; //X1_DEF01
				"               ",; //X1_DEFSPA1
				"               ",; //X1_DEFENG1
				"                                                            ",; //X1_CNT01
				"               ",; //X1_VAR02
				"               ",; //X1_DEF02
				"               ",; //X1_DEFSPA2
				"               ",; //X1_DEFENG2
				"                                                            ",; //X1_CNT02
				"               ",; //X1_VAR03
				"               ",; //X1_DEF03
				"               ",; //X1_DEFSPA3
				"               ",; //X1_DEFENG3
				"                                                            ",; //X1_CNT03
				"               ",; //X1_VAR04
				"               ",; //X1_DEF04
				"               ",; //X1_DEFSPA4
				"               ",; //X1_DEFENG4
				"                                                            ",; //X1_CNT04
				"               ",; //X1_VAR05
				"               ",; //X1_DEF05
				"               ",; //X1_DEFSPA5
				"          ",; //X1_DEFENG5
				"                                                            ",; //X1_CNT05
				"      ",; //X1_F3
				" ",; //X1_PYME
				"   ",; //X1_GRPSXG
				"              ",; //X1_HELP
				"                                        ",; //X1_PICTURE
				"      "; //X1_IDFIL
		})

	aAdd(aSX1,{;
				"BIXDT1    ",; //X1_GRUPO
				"04",; //X1_ORDEM
				"Áreas ?                       ",; //X1_PERGUNT
				"¿Areas ?                      ",; //X1_PERSPA
				"Areas ?                       ",; //X1_PERENG
				"MV_CH4",; //X1_VARIAVL
				"C",; //X1_TIPO
				99,; //X1_TAMANHO
				0,; //X1_DECIMAL
				0,; //X1_PRESEL
				"G",; //X1_GSC
				"BIXValidArea()                                              ",; //X1_VALID
				"MV_PAR04       ",; //X1_VAR01
				"               ",; //X1_DEF01
				"               ",; //X1_DEFSPA1
				"               ",; //X1_DEFENG1
				"                                                            ",; //X1_CNT01
				"               ",; //X1_VAR02
				"               ",; //X1_DEF02
				"               ",; //X1_DEFSPA2
				"               ",; //X1_DEFENG2
				"                                                            ",; //X1_CNT02
				"               ",; //X1_VAR03
				"               ",; //X1_DEF03
				"               ",; //X1_DEFSPA3
				"               ",; //X1_DEFENG3
				"                                                            ",; //X1_CNT03
				"               ",; //X1_VAR04
				"               ",; //X1_DEF04
				"               ",; //X1_DEFSPA4
				"               ",; //X1_DEFENG4
				"                                                            ",; //X1_CNT04
				"               ",; //X1_VAR05
				"               ",; //X1_DEF05
				"               ",; //X1_DEFSPA5
				"          ",; //X1_DEFENG5
				"                                                            ",; //X1_CNT05
				"BIAREA",; //X1_F3
				" ",; //X1_PYME
				"   ",; //X1_GRPSXG
				"              ",; //X1_HELP
				"@!                                      ",; //X1_PICTURE
				"      "; //X1_IDFIL
		})
return aSX1 
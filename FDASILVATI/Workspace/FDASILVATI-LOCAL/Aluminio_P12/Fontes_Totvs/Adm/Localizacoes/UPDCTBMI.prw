#include "rwmake.ch"
#include "protheus.ch"
#include "UPDCTBMI.ch"

//Fecha de la ultima actualizacion realizada
#define CMP_LAST_UPDATED "26/08/2014"
#define CMP_LAST_UPDATED "18/04/2016"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³LdLtCTBMI ³ Autor ³ Luis Samaniego        Fecha ³22/07/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³Carga las actualizaciones del SIGACTB para mercado Inter-  ³±±
±±³           ³nacional (P10).                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDCTBMI                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                        ACTUALIZACIONES                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador ³ Fecha  ³ Comentario                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³L. Samaniego ³30/10/14³Se crea el parametro MV_NIVELCT                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³L. Samaniego ³27/11/14³Se crea el parametro MV_SLDCERO                 ³±±
±±³L. Samaniego ³08/01/15³TRESLX Se crea tabla RIW-Folios Fiscales Nómina ³±±
±±³Alf. Medrano ³21/04/16³TURVV4 Uso del NIT/Ced en tabla de Entidad CV0  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LdLtCTBMI()

		Do Case
			Case cPaisLoc== "MEX"
				aAdd(aLista,{.F.,"01",OemToAnsi(STR0004) + " ",Ctod("08/01/2015"),Ctod('/ /') })  // Contabilidad
				aAdd(aLista,{.F.,"02",OemToAnsi(STR0011) + "A1/A2_BCOPAGO  y A1/A2_CTAPAGO" + " ",Ctod("04/12/2015"),Ctod('/ /') })
			Case cPaisLoc== "COL"
				aAdd(aLista,{.F.,"01",OemToAnsi(STR0012) + " ",Ctod("18/04/2016"),Ctod('/ /') })  // Uso del NIT en la tabla de Entidades
		EndCase

Return (Nil)

Function LdUpCTBMI( cAtu )

	Local aArea		:= GetArea()
	Local cOrd		:= ""
	Local aHelpSpa	:= {}
	Local aHelpEng	:= {}
	Local aHelpPor	:= {}
	Local aOrden    := {{0,""},{0,""},{0,""}}
	Local nOrden    := 0
	Local cTblMoe := "ZK"
	Local cTblBco := "ZL"
	Local cTblMPag := "ZM"
	Local nTamBco  := TAMSX3("A6_COD")[1]
	
	DEFAULT cAtu 	:= ""
	
	//If !SX6->(dbSeek(Space(Len(SX6->X6_FIL))+"MV_CTBMOED")) .Or. !SX6->(dbSeek(Space(Len(SX6->X6_FIL))+"MV_CTBBANC"))
	If cAtu == "01"
		If !ValParam(@cTblMoe, @cTblBco, @cTblMPag)
			Return
		EndIf
	EndIf
	//EndIf

	Do Case
		Case cPaisLoc == "MEX"

			If ( cAtu == "01" )
				//Tabla CWD - Catalogo de Cuentas SAT
				SX2->(dbselectarea("SX2"))
				SX2->(DbSetOrder(1))
				If  !SX2->(dbseek("CWD"))
			       
					aadd(aSX2Cpos,{"CWD",;								//"X2_CHAVE"
									"",;									//"X2_PATH"
									"CWD",;         						//"X2_ARQUIVO"
									"Catalogo de Cuentas SAT",;			//"X2_NOME"
									"Catalogo de Cuentas SAT",;			//"X2_NOMESPA"
									"Catalogo de Cuentas SAT",;			//"X2_NOMEENG"
									"",;									//"X2_ROTINA"
									"E",;									//"X2_MODO"
									0,;										//"X2_DELET"
									"",;									//"X2_TTS"
									"CWD_FILIAL+CWD_CODIGO",;			//"X2_UNICO"
									"S",;									//"X2_PYME"
									"E",;									//"X2_MODO"
									"E"})									//"X2_MODO"
																		
									
					aadd(aSiXCpos,{"CWD",;								//"INDICE"
						   			"1",;									//"ORDEM"
						   			"CWD_FILIAL+CWD_CODIGO",;			//"CHAVE"
						   			"Código del SAT" ,;					//"DESCRICAO"
						   			"Código del SAT",;					//"DESCSPA"
						   			"Código del SAT",;					//"DESCENG"
						   			"U",;									//"PROPRI"
						   			"",;									//"F3"
						   			"",;									//"NICKNAME"
						   			"S"})									//"SHOWPESQ"
					
					aadd(aSiXCpos,{"CWD",;								//"INDICE"
						   			"2",;									//"ORDEM"
						   			"CWD_FILIAL+CWD_DESCRI",;			//"CHAVE"
						   			"Descripcion" ,;					//"DESCRICAO"
						   			"Descripcion",;						//"DESCSPA"
						   			"Descripcion",;						//"DESCENG"
						   			"U",;									//"PROPRI"
						   			"",;									//"F3"
						   			"",;									//"NICKNAME"
						   			"S"})									//"SHOWPESQ"
						   			
					/*aadd(aSiXCpos,{"CWD",;								//"INDICE"
						   			"3",;									//"ORDEM"
						   			"CWD_FILIAL+CWD_SUBCDE",;			//"CHAVE"
						   			"SubCuenta de" ,;					//"DESCRICAO"
						   			"SubCuenta de",;						//"DESCSPA"
						   			"SubCuenta de",;						//"DESCENG"
						   			"U",;									//"PROPRI"
						   			"",;									//"F3"
						   			"",;									//"NICKNAME"
						   			"S"})									//"SHOWPESQ"*/
				EndIf
						   			
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	   																		
				If  !SX3->(dbseek(PADR("CWD_FILIAL",10))) 
					aAdd(aSX3Cpos,{"CWD"      ,;				// X3_ARQUIVO
								"01",;							// X3_ORDEM
								"CWD_FILIAL",;				// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								FWGETTAMFILIAL,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Filial",;						// X3_TITULO 
								"Sucursal",;					// X3_TITSPA
								"Branch",;						// X3_TITENG 
								"Filial",;						// X3_DESCRIC 
								"Sucursal",;					// X3_DESCSPA
								"Branch",;						// X3_DESCENG 
								""        	,;					// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€€"	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"€€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Sucursal del Sistema")
					AADD(aHelpSpa,"Sucursal del Sistema")
					AADD(aHelpEng,"Sucursal del Sistema")
					PutSX1Help("P"+"CWD_FILIAL", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif 
					
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	
				If  !SX3->(dbseek(PADR("CWD_CODIGO",10))) 
					aAdd(aSX3Cpos,{"CWD",;				// X3_ARQUIVO
								"02",;					// X3_ORDEM
								"CWD_CODIGO",;				// X3_CAMPO 
								"C",;					// X3_TIPO 
								10,;					// X3_TAMANHO
								0,;					// X3_DECIMAL
								"Código SAT",;						// X3_TITULO 
								"Código SAT",;						// X3_TITSPA
								"Código SAT",;						// X3_TITENG 
								"Código del SAT",;						// X3_DESCRIC 
								"Código del SAT",;						// X3_DESCSPA
								"Código del SAT",;						// X3_DESCENG 
								"@!",;					// X3_PICTURE
								"VldCWDExist()",; 				// X3_VALID
								"€€€€€€€€€€€€€€",;			// X3_USADO
								"",;				        // X3_RELACAO
								"",;							// X3_F3
								1,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"",;							// X3_CHECK
								"",;							// X3_TRIGGER
								"",;							// X3_PROPRI
								"S",;							// X3_BROWSE
								"A",;							// X3_VISUAL
								"R",;							// X3_CONTEXT
								"€",;							// X3_OBRIGAT
								"" 	,;				// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								"",;							// X3_PICTVAR
								"Inclui",;							// X3_WHEN
								"",;							// X3_INIBRW
								"",;							// X3_GRPSXG
								"1",;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código agrupador del SAT")
					AADD(aHelpSpa,"Código agrupador del SAT")
					AADD(aHelpEng,"Código agrupador del SAT")
					PutSX1Help("P"+"CWD_CODIGO", aHelpPor,aHelpEng,aHelpSpa) 	
				Else
					If !AllTrim(SX3->X3_VALID) == "VldCWDExist()"
						RecLock("SX3",.F.)
							Replace X3_VALID With "VldCWDExist()"
						MsUnLock()
					EndIf
				Endif 
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	
				If  !SX3->(dbseek(PADR("CWD_DESCRI",10))) 
					aAdd(aSX3Cpos,{"CWD"      ,;				// X3_ARQUIVO
								"03",;					// X3_ORDEM
								"CWD_DESCRI",;				// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								150           ,;					// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Descripción",;						// X3_TITULO 
								"Descripción",;						// X3_TITSPA
								"Descripción",;						// X3_TITENG 
								"Descripción",;						// X3_DESCRIC 
								"Descripción",;						// X3_DESCSPA
								"Descripción",;						// X3_DESCENG 
								"@!"        	,;					// X3_PICTURE
								"",; 				// X3_VALID
								"€€€€€€€€€€€€€€"	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"S" ,;							// X3_BROWSE
								"A"	,;							// X3_VISUAL
								"R"	,;							// X3_CONTEXT
								"€" 	,;							// X3_OBRIGAT
								"" 	,;				// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Descripción de la cuenta")
					AADD(aHelpSpa,"Descripción de la cuenta")
					AADD(aHelpEng,"Descripción de la cuenta")
					PutSX1Help("P"+"CWD_DESCRI", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				/*SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	
				If  !SX3->(dbseek(PADR("CWD_SUBCDE",10))) 
					aAdd(aSX3Cpos,{"CWD"      ,;				// X3_ARQUIVO
								"04",;					// X3_ORDEM
								"CWD_SUBCDE",;				// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								TAMSX3("CT1_CONTA")[1]           ,;					// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"SubCuenta de",;						// X3_TITULO 
								"SubCuenta de",;						// X3_TITSPA
								"SubCuenta de",;						// X3_TITENG 
								"SubCuenta de",;						// X3_DESCRIC 
								"SubCuenta de",;						// X3_DESCSPA
								"SubCuenta de",;						// X3_DESCENG 
								"@!"        	,;					// X3_PICTURE
								"VldCWDExist() .And. VldCWDCta()",; 							// X3_VALID
								"€€€€€€€€€€€€€€"	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"CWD",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"S" ,;							// X3_BROWSE
								"A"	,;							// X3_VISUAL
								"R"	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Si la cuenta es subcuenta de otra cuenta")
					AADD(aHelpPor," colocar el código de cuenta madre")
					AADD(aHelpSpa,"Si la cuenta es subcuenta de otra cuenta")
					AADD(aHelpSpa," colocar el código de cuenta madre")
					AADD(aHelpEng,"Si la cuenta es subcuenta de otra cuenta")
					AADD(aHelpEng," colocar el código de cuenta madre")
					PutSX1Help("P"+"CWD_SUBCDE", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif*/
					
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	
				If  !SX3->(dbseek(PADR("CWD_NIVEL",10))) 
					aAdd(aSX3Cpos,{"CWD"      ,;				// X3_ARQUIVO
								"04",;					// X3_ORDEM
								"CWD_NIVEL",;				// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								1           ,;					// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Nivel",;						// X3_TITULO 
								"Nivel",;						// X3_TITSPA
								"Nivel",;						// X3_TITENG 
								"Nivel de la Cuenta",;						// X3_DESCRIC 
								"Nivel de la Cuenta",;						// X3_DESCSPA
								"Nivel de la Cuenta",;						// X3_DESCENG 
								"9"        	,;					// X3_PICTURE
								"",; 				// X3_VALID
								"€€€€€€€€€€€€€€"	,;			// X3_USADO
								"'1'"   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"S" ,;							// X3_BROWSE
								"A"	,;							// X3_VISUAL
								"R"	,;							// X3_CONTEXT
								"€" 	,;							// X3_OBRIGAT
								"" 	,;				// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Nivel de la Cuenta")
					AADD(aHelpSpa,"Nivel de la Cuenta")
					AADD(aHelpEng,"Nivel de la Cuenta")
					PutSX1Help("P"+"CWD_NIVEL", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
	                
	            nOrden		:= ProxOrdem("CT1") //Buscar el siguiente consecutivo para agregar los campos a la tabla CT1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
	
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))
                If  !SX3->(dbseek(PADR("CT1_CODAGR",10))) 
					aAdd(aSX3Cpos,{"CT1"      ,;				// X3_ARQUIVO
								aOrden[1,2],;					// X3_ORDEM
								"CT1_CODAGR",;				// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								10           ,;					// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Código SAT",;						// X3_TITULO 
								"Código SAT",;						// X3_TITSPA
								"Código SAT",;						// X3_TITENG 
								"Código del SAT",;						// X3_DESCRIC 
								"Código del SAT",;						// X3_DESCSPA
								"Código del SAT",;						// X3_DESCENG 
								"@!"        	,;					// X3_PICTURE
								"VldCWDExist()",; 							// X3_VALID
								"€€€€€€€€€€€€€€"	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"CWD",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"S" ,;							// X3_BROWSE
								"A"	,;							// X3_VISUAL
								"R"	,;							// X3_CONTEXT
								"€" 	,;						// X3_OBRIGAT
								"" 	,;				// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código agrupador del SAT")
					AADD(aHelpSpa,"Código agrupador del SAT")
					AADD(aHelpEng,"Código agrupador del SAT")
					PutSX1Help("P"+"CT1_CODAGR", aHelpPor,aHelpEng,aHelpSpa) 	
				
					nOrden		:= ProxOrdemSIX("CT1") //Buscar el siguiente consecutivo para agregar Indices
					aOrden[1,1] := Alltrim(Str(nOrden))
					aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0   
					
					aadd(aSiXCpos,{"CT1",;								//"INDICE"
							   			aOrden[1,1],;									//"ORDEM"
							   			"CT1_FILIAL+CT1_CODAGR",;			//"CHAVE"
							   			"Código del SAT" ,;					//"DESCRICAO"
							   			"Código del SAT",;					//"DESCSPA"
							   			"Código del SAT",;					//"DESCENG"
							   			"U",;									//"PROPRI"
							   			"",;									//"F3"
							   			"",;									//"NICKNAME"
							   			"S"})									//"SHOWPESQ"
				Endif
				
				dbSelectArea("SXB")
				dbSetOrder(1)
				If !SXB->(dbSeek(PADR("CWD", Len(SXB->XB_ALIAS))))		
						//			"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",			"XB_DESCSPA",			"XB_DESCENG",			"XB_CONTEM"
					aAdd(aSXBCpos,{'CWD',		"1",		"01",		"DB",			"Código del SAT",		"Código del SAT",		"Código del SAT",		"CWD->CWD_CODIGO"})
					aAdd(aSXBCpos,{"CWD", 		"2", 		"01",   	"01", 			"Código del SAT", 	"Código del SAT",		"Código del SAT",		"" })
					aAdd(aSXBCpos,{"CWD", 		"2", 		"02",   	"02", 			"Descripción", 		"Descripción",		"Descripción",		"" })		
					aAdd(aSXBCpos,{"CWD", 		"4",		"01",		"01", 			"Código del SAT",		"Código del SAT",		"Código del SAT",		"CWD->CWD_CODIGO" })
					aAdd(aSXBCpos,{"CWD", 		"4",		"01",		"02", 			"Descripción",		"Descripción",		"Descripción",		"CWD_DESCRI" })
					aAdd(aSXBCpos,{"CWD", 		"4",		"02",		"01", 			"Código del SAT",		"Código del SAT",		"Código del SAT",		"CWD->CWD_CODIGO" })
					aAdd(aSXBCpos,{"CWD", 		"4",		"02",		"02", 			"Descripción",		"Descripción",		"Descripción",		"CWD_DESCRI" })
					aAdd(aSXBCpos,{"CWD", 		"5",		"01",		"", 			"",						"",						"",						"CWD->CWD_CODIGO" })
				EndIf	
				
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Mes contable para generar los archivos ")
				aAdd(aHelpPor, "XML")
				aAdd(aHelpEng, "Mes contable para generar los archivos ")
				aAdd(aHelpEng, "XML")
				aAdd(aHelpSpa, "Mes contable para generar los archivos ")
				aAdd(aHelpSpa, "XML")
				PutSX1Help("P"+".CTBA6021.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Año contable para generar los archivos ")
				aAdd(aHelpPor, "XML")
				aAdd(aHelpEng, "Año contable para generar los archivos ")
				aAdd(aHelpEng, "XML")
				aAdd(aHelpSpa, "Año contable para generar los archivos ")
				aAdd(aHelpSpa, "XML")
				PutSX1Help("P"+".CTBA6022.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Ruta en dónde serán generados los XML")
				aAdd(aHelpEng, "Ruta en dónde serán generados los XML")
				aAdd(aHelpSpa, "Ruta en dónde serán generados los XML")
				PutSX1Help("P"+".CTBA6023.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Tipo de Archivo XML a generar")
				aAdd(aHelpEng, "Tipo de Archivo XML a generar")
				aAdd(aHelpSpa, "Tipo de Archivo XML a generar")
				PutSX1Help("P"+".CTBA6024.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Tipo de envio de balanza de comprobación")
				aAdd(aHelpPor, " N-Normal; C-Complementaria")
				aAdd(aHelpEng, "Tipo de envio de balanza de comprobación")
				aAdd(aHelpEng, " N-Normal; C-Complementaria")
				aAdd(aHelpSpa, "Tipo de envio de balanza de comprobación")
				aAdd(aHelpSpa, " N-Normal; C-Complementaria")
				PutSX1Help("P"+".CTBA6025.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Fecha de ultima modificación contable")
				aAdd(aHelpPor, " a la balanza de comprobación.")
				aAdd(aHelpEng, "Fecha de ultima modificación contable")
				aAdd(aHelpEng, " a la balanza de comprobación.")
				aAdd(aHelpSpa, "Fecha de ultima modificación contable")
				aAdd(aHelpSpa, " a la balanza de comprobación.")
				PutSX1Help("P"+".CTBA6026.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Expresar el tipo de solicitud de la ")
				aAdd(aHelpPor, "Póliza AF=Acto de Fiscalización; ")
				aAdd(aHelpPor, "FC=Fiscalización; Compulsa; ")
				aAdd(aHelpPor, "DE=Devolución; CO=Compensación")
				aAdd(aHelpEng, "Expresar el tipo de solicitud de la ")
				aAdd(aHelpEng, "Póliza AF=Acto de Fiscalización; ")
				aAdd(aHelpEng, "FC=Fiscalización; Compulsa; ")
				aAdd(aHelpEng, "DE=Devolución; CO=Compensación")
				aAdd(aHelpSpa, "Expresar el tipo de solicitud de la ")
				aAdd(aHelpSpa, "Póliza AF=Acto de Fiscalización; ")
				aAdd(aHelpSpa, "FC=Fiscalización; Compulsa; ")
				aAdd(aHelpSpa, "DE=Devolución; CO=Compensación")
				PutSX1Help("P"+".CTBA6027.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Expresar el número de orden asignado al ")
				aAdd(aHelpPor, "acto de fiscalización. Requerido para ")
				aAdd(aHelpPor, "tipo de solicitud = AF y FC")
				aAdd(aHelpEng, "Expresar el número de orden asignado al ")
				aAdd(aHelpEng, "acto de fiscalización. Requerido para ")
				aAdd(aHelpEng, "tipo de solicitud = AF y FC")
				aAdd(aHelpSpa, "Expresar el número de orden asignado al ")
				aAdd(aHelpSpa, "acto de fiscalización. Requerido para ")
				aAdd(aHelpSpa, "tipo de solicitud = AF y FC")
				PutSX1Help("P"+".CTBA6028.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Expresar el numero de tramite asignado a")
				aAdd(aHelpPor, " la solicitud de devolución o compensaci")
				aAdd(aHelpPor, "ón. Requerido para tipo de solicitud = ")
				aAdd(aHelpPor, "DE o CO")
				aAdd(aHelpEng, "Expresar el numero de tramite asignado a")
				aAdd(aHelpEng, " la solicitud de devolución o compensaci")
				aAdd(aHelpEng, "ón. Requerido para tipo de solicitud = ")
				aAdd(aHelpEng, "DE o CO")
				aAdd(aHelpSpa, "Expresar el numero de tramite asignado a")
				aAdd(aHelpSpa, " la solicitud de devolución o compensaci")
				aAdd(aHelpSpa, "ón. Requerido para tipo de solicitud = ")
				aAdd(aHelpSpa, "DE o CO")
				PutSX1Help("P"+".CTBA6029.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "Incluir los comprobantes fiscales de los")
				aAdd(aHelpPor, " recibos de nomina")
				aAdd(aHelpEng, "Incluir los comprobantes fiscales de los")
				aAdd(aHelpEng, " recibos de nomina")
				aAdd(aHelpSpa, "Incluir los comprobantes fiscales de los")
				aAdd(aHelpSpa, " recibos de nomina")
				PutSX1Help("P"+".CTBA60210.",aHelpPor,aHelpEng,aHelpSpa)
				
				aHelpPor	:= {}
				aHelpEng	:= {}
				aHelpSpa	:= {}
				aAdd(aHelpPor, "La opción Si, permite seleccionar")
				aAdd(aHelpPor, "las sucursales")
				aAdd(aHelpEng, "La opción Si, permite seleccionar")
				aAdd(aHelpEng, "las sucursales")
				aAdd(aHelpSpa, "La opción Si, permite seleccionar")
				aAdd(aHelpSpa, "las sucursales")
				PutSX1Help("P"+".CTBA60211.",aHelpPor,aHelpEng,aHelpSpa)
				
				dbSelectArea("SX1") 
		       dbSetOrder(1)
		       If  SX1->(dbSeek(PADR("CTBA602",10)+"04"))
		        	RecLock("SX1",.F.)
					dbDelete()
					MsUnLock("SX1")
				Endif
				If  SX1->(dbSeek(PADR("CTBA602",10)+"08"))
					If AllTrim(SX1->X1_PICTURE) <> "@! AAA9999999/99"
			        	RecLock("SX1",.F.)
						dbDelete()
						MsUnLock("SX1")
					EndIf
				Endif
				If  SX1->(dbSeek(PADR("CTBA602",10)+"09"))
					If AllTrim(SX1->X1_PICTURE) <> "@! 9999999999"
			        	RecLock("SX1",.F.)
						dbDelete()
						MsUnLock("SX1")
					EndIf
				Endif
				
				//				"X1_GRUPO",	"X1_ORDEM",	"X1_PERGUNT",				"X1_PERSPA",				"X1_PERENG",				"X1_VARIAVL",		"X1_TIPO",		"X1_TAMANHO",		"X1_DECIMAL",		"X1_PRESEL",	"X1_GSC",		"X1_VALID",				"X1_VAR01",	"X1_DEF01",				"X1_DEFSPA1",				"X1_DEFENG1",				"X1_CNT01",	"X1_VAR02",	"X1_DEF02",					"X1_DEFSPA2",					"X1_DEFENG2",					"X1_CNT02",	"X1_VAR03",	"X1_DEF03",	"X1_DEFSPA3",		"X1_DEFENG3",		"X1_CNT03",	"X1_VAR04",	"X1_DEF04",	"X1_DEFSPA4",		"X1_DEFENG4",		"X1_CNT04",	"X1_VAR05",	"X1_DEF05",	"X1_DEFSPA5",	"X1_DEFENG5",		"X1_CNT05",	"X1_F3",	"X1_PYME",		"X1_GRPSXG",	"X1_HELP",			"X1_PICTURE"
				// 			   	Grupo 			Ordem 			Pergunta Portugues  		Pergunta Espanhol			Pergunta Ingles			Variavel 			Tipo 			Tamanho			Decimal 			Presel  		GSC				Valid		 				Var01			Def01 						DefSPA1  					DefEng1					Cnt01			Var02			Def02		 					DefSpa2  						DefEng2  						Cnt02			Var03			Def03			DefSpa3 			DefEng3 			Cnt03 			Var04 			Def04 			DefSpa4 			DefEng4 			Cnt04			Var05			Def05			DefSpa5		DefEng5			Cnt05			XF3 		cPyme  		cGrpSxg 		CHelp				cPicture
				Aadd(aSX1Cpos,{"CTBA602",	"01",			"Mes?",					"Mes?",					"Mes?",					"MV_CH1",			"C",			2,					0,					0,				"G",			"VldCTBMes(MV_PAR01)",	"MV_PAR01",	"",							"",							"",							"",				"",				"",								"",								"",								"",				"",				"",				"",					"",					"",				"",				"",				"",					"",					"",				"",				"",				"",				"",					"",				"",			"",				"S",				".CTBA6021.",		"@!"})
				Aadd(aSX1Cpos,{"CTBA602",	"02",			"Año?",					"Año?",					"Año?",					"MV_CH2",			"C",			4,					0,					0,				"G",			"VldCTBAno(MV_PAR02)",	"MV_PAR02",	"",							"",							"",							"",				"",				"",								"",								"",								"",				"",				"",				"",					"",					"",				"",				"",				"",					"",					"",				"",				"",				"",				"",					"",				"",			"",				"S",				".CTBA6022.",		"@!"})
				Aadd(aSX1Cpos,{"CTBA602",	"03",			"Ruta de Generación?",	"Ruta de Generación?",	"Ruta de Generación?",	"MV_CH3",			"C",			99,					0,					0,				"G",			"GetDirCWD()",			"MV_PAR03",	"",							"",							"",							"",				"",				"",								"",								"",								"",				"",				"",				"",					"",					"",				"",				"",				"",					"",					"",				"",				"",				"",				"",					"",				"",			"",				"S",				".CTBA6023.",		"@!"})
				Aadd(aSX1Cpos,{"CTBA602",	"04",			"Tipo?",					"Tipo?",					"Tipo?",					"MV_CH4",			"C",			1,					0,					4,				"C",			"NaoVazio()",				"MV_PAR04",	"Catálogo",				"Catálogo",				"Catálogo",				"",				"",				"Balanza",						"Balanza",						"Balanza",						"",				"",				"Pólizas",		"Pólizas",			"Pólizas",			"",				"",				"Auxiliares",	"Auxiliares",		"Auxiliares",		"",				"",				"Todos",		"Todos",		"Todos",			"",				"",			"",				"S",				".CTBA6024.",		"@!"})
				Aadd(aSX1Cpos,{"CTBA602",	"05",			"Tipo de Envio de Balanza?", "Tipo de Envio de Balanza?", "Tipo de Envio de Balanza?", "MV_CH5", "C",		1,					0,					0,				"C",			"",							"MV_PAR05",	"Normal",					"Normal",					"Normal",					"",				"",				"Complementaria",				"Complementaria",				"Complementaria",				"",				"",				"",				"",					"",					"",				"",				"",				"",			       "",					"",				"",				"",				"",				"",					"",				"",			"",				"S",				".CTBA6025.",		"@!"})
				Aadd(aSX1Cpos,{"CTBA602",	"06",			"Fecha modificacion de Balanza?", "Fecha modificacion de Balanza?", "Fecha modificacion de Balanza?", "MV_CH6", "D",		8,		0,			0,				"G",			"",							"MV_PAR06",	"",							"",							"",							"",				"",				"",								"",								"",								"",				"",				"",				"",					"",					"",				"",				"",				"",			       "",					"",				"",				"",				"",				"",					"",				"",			"",				"S",				".CTBA6026.",		""})
				Aadd(aSX1Cpos,{"CTBA602",	"07",			"Tipo de solicitud de póliza?", "Tipo de solicitud de póliza?", "Tipo de solicitud de póliza?", "MV_CH7", "C",		1,		0,					0,				"C",			"",							"MV_PAR07",	"Act. Fiscalización",	"Act. Fiscalización",	"Act. Fiscalización",	"",				"",				"Fis. Compulsa",				"Fis. Compulsa",				"Fis. Compulsa",				"",				"",				"Devolución",	"Devolución",		"Devolución",		"",				"",				"Compensación","Compensación",	"Compensación",	"",				"",				"",				"",				"",					"",				"",			"",				"S",				".CTBA6027.",		""})
				Aadd(aSX1Cpos,{"CTBA602",	"08",			"Número de Orden?", 		"Número de Orden?", 		"Número de Orden?", 		"MV_CH8", 			"C",			99,					0,					0,				"G",			"",							"MV_PAR08",	"",							"",							"",							"",				"",				"",								"",								"",								"",				"",				"",				"",					"",					"",				"",				"",				"",			    	"",					"",				"",				"",				"",				"",					"",				"",			"",				"S",				".CTBA6028.",		"@! AAA9999999/99"})
				Aadd(aSX1Cpos,{"CTBA602",	"09",			"Número de Tramite?", 	"Número de Tramite?", 	"Número de Tramite?", 	"MV_CH9", 			"C",			99,					0,					0,				"G",			"",							"MV_PAR09",	"",							"",							"",							"",				"",				"",								"",								"",								"",				"",				"",				"",					"",					"",				"",				"",				"",			    	"",					"",				"",				"",				"",				"",					"",				"",			"",				"S",				".CTBA6029.",		"@! 9999999999"})
				Aadd(aSX1Cpos,{"CTBA602",	"10",			"Recibos de nómina CFDi?", 	"Recibos de nómina CFDi?", 	"Recibos de nómina CFDi?", 	"MV_CHA", 			"C",			1,					0,					1,				"C",			"VldCTBNom(MV_PAR10,  MV_PAR02+MV_PAR01)",							"MV_PAR10",	"No",							"No",							"No",							"",				"",				"Si",								"Si",								"Si",								"",				"",				"",				"",					"",					"",				"",				"",				"",			    	"",					"",				"",				"",				"",				"",					"",				"",			"",				"S",				".CTBA60210.",		""})
				Aadd(aSX1Cpos,{"CTBA602",	"11",			"Selecciona Sucursales?", 	"Selecciona Sucursales?", 	"Selecciona Sucursales?", 	"MV_CHB", 			"C",			1,		0,					1,				"C",			"",							"MV_PAR11",	"No",						"No",						"No",						"",				"",				"Si",							"Si",							"Si",							"",				"",				"",				"",					"",					"",				"",				"",				"",			    	"",					"",				"",				"",				"",				"",					"",				"",			"",				"S",				".CTBA60211.",		""})
			
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CTBAOPC"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",		"X6_DSCSPA2",		"X6_DSCENG2",		"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CTBAOPC",	"L",		"Mostrar atributos 'opcionales' del esquema SAT en",		"Mostrar atributos 'opcionales' del esquema SAT en",		"Mostrar atributos 'opcionales' del esquema SAT en",		" archivo XML",	" archivo XML",	" archivo XML",	"",				"",				"",				".T.",			".T.",			".T.",			"U",			""	})			
				Endif
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CTBMOED"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",												"X6_DSCSPA",												"X6_DSCENG",												"X6_DESC2",	"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CTBMOED",	"C",		"Tabla genérica del catálogo de monedas del SAT",	"Tabla genérica del catálogo de monedas del SAT",	"Tabla genérica del catálogo de monedas del SAT",	"",				"",				"",				"",				"",				"",				cTblMoe,		cTblMoe,		cTblMoe,			"U",			""	})			
				Else
					RecLock("SX6",.F.)
						Replace X6_CONTEUD With cTblMoe
						Replace X6_CONTSPA With cTblMoe
						Replace X6_CONTENG With cTblMoe 
					MsUnLock()
				Endif
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CTBBANC"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",												"X6_DSCSPA",												"X6_DSCENG",												"X6_DESC2",	"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CTBBANC",	"C",		"Tabla genérica del catálogo de bancos del SAT",		"Tabla genérica del catálogo de bancos del SAT",		"Tabla genérica del catálogo de bancos del SAT",		"",				"",				"",				"",				"",				"",				cTblBco,		cTblBco,		cTblBco,			"U",			""	})			
				Else
					RecLock("SX6",.F.)
						Replace X6_CONTEUD With cTblBco
						Replace X6_CONTSPA With cTblBco
						Replace X6_CONTENG With cTblBco 
					MsUnLock()
				Endif
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_NODOOPC"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",							"X6_DSCSPA",							"X6_DSCENG",							"X6_DESC2",	"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_NODOOPC",	"L",		"Muestra nodo opcional en XML",		"Muestra nodo opcional en XML",		"Muestra nodo opcional en XML",		"",				"",				"",				"",				"",				"",				".T.",			".T.",			".T.",			"U",			""	})			
				Endif
				
				/*dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_LOTEING"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",	"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_LOTEING",	"C",		"Lotes para tipo pólizas de ingreso",	"Lotes para tipo pólizas de ingreso",	"Lotes para tipo pólizas de ingreso",	"",				"",				"",				"",				"",				"",				"",				"",				"",				"U",			""	})			
				Endif*/
				
				/*dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_LOTEEGR"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",	"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_LOTEEGR",	"C",		"Lotes para tipo pólizas de egreso",	"Lotes para tipo pólizas de egreso",	"Lotes para tipo pólizas de egreso",	"",				"",				"",				"",				"",				"",				"",				"",				"",				"U",			""	})			
				Endif*/
				
				/*dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_LOTEDIA"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",	"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_LOTEDIA",	"C",		"Lotes para tipo de pólizas de diario",	"Lotes para tipo de pólizas de diario",	"Lotes para tipo de pólizas de diario",	"",				"",				"",				"",				"",				"",				"",				"",				"",				"U",			""	})			
				Endif*/
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_NIVELCT"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",	"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_NIVELCT",	"N",		"Nivel de cuentas que forman la balanza de comproba",	"Nivel de cuentas que forman la balanza de comproba",	"Nivel de cuentas que forman la balanza de comproba",	"ción",		"ción",		"ción",		"",				"",				"",				"1",			"1",			"1",			"U",			""	})			
				Endif
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_SLDCERO"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",			"X6_DSCSPA2",			"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_SLDCERO",	"L",		"Incluir cuentas con saldos en cero en Balanza",			"Incluir cuentas con saldos en cero en Balanza",			"Incluir cuentas con saldos en cero en Balanza",			" de Comprobación",	" de Comprobación",	" de Comprobación",		"",				"",				"",				".F.",			".F.",			".F.",			"U",			""	})			
				Endif
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDDIRS"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",	"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDDIRS",	"C",		"Diretorio onde serao gravados os arquivos com as c",	"Directorio donde se grabaran los archivos con clav",	"Directory to save the files containing the private",	"haves privadas e publicas.",		"es privadas y publicas.",		" and public keys.",		"",				"",				"",				"GetSrvProfString('startpath','')+'\cfd\llaves\' ",			"GetSrvProfString('startpath','')+'\cfd\llaves\' ",			"GetSrvProfString('startpath','')+'\cfd\llaves\' ",			"U",			""	})			
				Endif
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_KP"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",			"X6_DSCSPA2",			"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_KP",	"C",		"CFDi: Complemento recibo de nómina, nombre y exten",			"CFDi: Complemento recibo de nómina, nombre y exten",			"CFDi: Complemento recibo de nómina, nombre y exten",			"sión del archivo de la llave privada (.PEM)",	"sión del archivo de la llave privada (.PEM)",	"sión del archivo de la llave privada (.PEM)",		"",				"",				"",				"",			"",			"",			"U",			""	})			
				Endif
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CP"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",			"X6_DSCSPA2",			"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CP",	"C",		"CFDi: Complemento recibo de nómina, nombre y exten",			"CFDi: Complemento recibo de nómina, nombre y exten",			"CFDi: Complemento recibo de nómina, nombre y exten",			"sión del archivo del certificado (.PEM)",	"sión del archivo del certificado (.PEM)",	"sión del archivo del certificado (.PEM)",		"",				"",				"",				"",			"",			"",			"U",			""	})			
				Endif
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CS"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",			"X6_DSCSPA2",			"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CS",	"C",		"CFDi: Complemento recibo de nómina, número de cert",			"CFDi: Complemento recibo de nómina, número de cert",			"CFDi: Complemento recibo de nómina, número de cert",			"ificado de sello digital",	"ificado de sello digital",	"ificado de sello digital",		"",				"",				"",				"",			"",			"",			"U",			""	})			
				Endif
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CTBPATH"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",			"X6_DSCSPA2",			"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CTBPATH",	"C",		"Indica la ruta de forma local, donde sera almacena",			"Indica la ruta de forma local, donde sera almacena",			"Indica la ruta de forma local, donde sera almacena",			"do el archivo Cuentas_SAT.CSV",	"do el archivo Cuentas_SAT.CSV",	"do el archivo Cuentas_SAT.CSV",		"",				"",				"",				"C:\",			"C:\",			"C:\",			"U",			""	})			
				Endif
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CTBMPAG"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",			"X6_DSCSPA2",			"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CTBMPAG",	"C",		"Tabla genérica de métodos de pago del SAT",			"Tabla genérica de métodos de pago del SAT",			"Tabla genérica de métodos de pago del SAT",			"",	"",	"",		"",				"",				"",				"ZM",			"ZM",			"ZM",			"U",			""	})			
				Endif
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CL"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",			"X6_DSCSPA2",			"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CL",	"C",		"CFDi: Complemento recibo de nómina, clave de auten",			"CFDi: Complemento recibo de nómina, clave de auten",			"CFDi: Complemento recibo de nómina, clave de auten",			"ticación o de la llave privada.",	"ticación o de la llave privada.",	"ticación o de la llave privada.",		"",				"",				"",				"",			"",			"",			"U",			""	})			
				Endif
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_PX"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",			"X6_DSCSPA2",			"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_PX",	"C",		"CFDi: Complemento recibo de nómina, nombre y exten",			"CFDi: Complemento recibo de nómina, nombre y exten",			"CFDi: Complemento recibo de nómina, nombre y exten",			"sión del archivo de la llave privada (.pfx)",	"sión del archivo de la llave privada (.pfx)",	"sión del archivo de la llave privada (.pfx)",		"",				"",				"",				"",			"",			"",			"U",			""	})			
				Endif
				
				dbSelectArea("SX6")
		        dbSetOrder(1)
		        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDSMAR"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",			"X6_DSCSPA2",			"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDSMAR",	"C",		"CFDi: Carpeta local en donde se procesarán las fac",			"CFDi: Carpeta local en donde se procesarán las fac",			"CFDi: Carpeta local en donde se procesarán las fac",			"turas para generar el timbre.",	"turas para generar el timbre.",	"turas para generar el timbre.",		"",				"",				"",				"GetClientDir()",			"GetClientDir()",			"GetClientDir()",			"U",			""	})			
				Endif
			//ElseIf ( cAtu == "02" ) // Campos de SF1/ SF2
			
				nOrden		:= ProxOrdem("SF1") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_UUID",10)))
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"F1_UUID"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									36			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Folio Fiscal",;				// X3_TITULO
									"Folio Fiscal",;				// X3_TITSPA
									"Folio Fiscal",; 			    // X3_TITENG
									"Folio fiscal",;				// X3_DESCRIC
									"Folio fiscal",;				// X3_DESCSPA
									"Folio fiscal",;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Folio fiscal de timbrado CFDi.")
					AADD(aHelpSpa,"Folio fiscal de timbrado CFDi.")
					AADD(aHelpEng,"Folio fiscal de timbrado CFDi.")

					PutSX1Help("P"+"F1_UUID", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif	
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_FECTIMB",10)))
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"F1_FECTIMB",;					// X3_CAMPO
									"D"			,;					// X3_TIPO
									8			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Fecha timbre",;				// X3_TITULO
									"Fecha timbre",;				// X3_TITSPA
									"Fecha timbre",; 			    // X3_TITENG
									"Fecha de timbrado CFDi",;		// X3_DESCRIC
									"Fecha de timbrado CFDi",;		// X3_DESCSPA
									"Fecha de timbrado CFDi",;		// X3_DESCENG
									""			,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha de timbrado CFDi")
					AADD(aHelpSpa,"Fecha de timbrado CFDi")
					AADD(aHelpEng,"Fecha de timbrado CFDi")

					PutSX1Help("P"+"F1_FECTIMB", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_FECANTF",10)))
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"F1_FECANTF",;					// X3_CAMPO
									"D"			,;					// X3_TIPO
									8			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Fch Canc Tim",;				// X3_TITULO
									"Fch Canc Tim",;				// X3_TITSPA
									"Fch Canc Tim",;  		    	// X3_TITENG
									"Fecha cancelacion timbre",;	// X3_DESCRIC
									"Fecha cancelacion timbre",;	// X3_DESCSPA
									"Fecha cancelacion timbre",;	// X3_DESCENG
									""			,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha de cancelacion del timbre CFDi")
					AADD(aHelpSpa,"Fecha de cancelacion del timbre CFDi")
					AADD(aHelpEng,"Fecha de cancelacion del timbre CFDi")

					PutSX1Help("P"+"F1_FECANTF", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
					
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F1_TIMBRE",10)))
					aAdd(aSX3Cpos,{	"SF1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"F1_TIMBRE"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									20			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Cert. SAT"	,;					// X3_TITULO
									"Cert. SAT"	,;					// X3_TITSPA
									"Cert. SAT"	,;	 			    // X3_TITENG
									"Certificado SAT",;				// X3_DESCRIC
									"Certificado SAT",;				// X3_DESCSPA
									"Certificado SAT",;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Certificado del SAT")
					AADD(aHelpSpa,"Certificado del SAT")
					AADD(aHelpEng,"Certificado del SAT")

					PutSX1Help("P"+"F1_TIMBRE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				//======================================================================
				
				nOrden		:= ProxOrdem("SF2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF2
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_UUID",10)))
					aAdd(aSX3Cpos,{	"SF2"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"F2_UUID"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									36			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Folio Fiscal"	,;				// X3_TITULO
									"Folio Fiscal"	,;				// X3_TITSPA
									"Folio Fiscal"	,; 			    // X3_TITENG
									"Folio fiscal"	,;				// X3_DESCRIC
									"Folio fiscal"	,;				// X3_DESCSPA
									"Folio fiscal"	,;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Folio fiscal de timbrado CFDi")
					AADD(aHelpSpa,"Folio fiscal de timbrado CFDi")
					AADD(aHelpEng,"Folio fiscal de timbrado CFDi")

					PutSX1Help("P"+"F2_UUID", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_FECTIMB",10)))
					aAdd(aSX3Cpos,{	"SF2"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"F2_FECTIMB",;					// X3_CAMPO
									"D"			,;					// X3_TIPO
									8			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Fecha Timbre"	,;				// X3_TITULO
									"Fecha Timbre"	,;				// X3_TITSPA
									"Fecha Timbre"	,; 			    // X3_TITENG
									"Fecha de timbrado CFDi"	,;	// X3_DESCRIC
									"Fecha de timbrado CFDi"	,;	// X3_DESCSPA
									"Fecha de timbrado CFDi"	,;	// X3_DESCENG
									""			,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha de timbrado CFDi")
					AADD(aHelpSpa,"Fecha de timbrado CFDi")
					AADD(aHelpEng,"Fecha de timbrado CFDi")

					PutSX1Help("P"+"F2_FECTIMB", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_FECANTF",10)))
					aAdd(aSX3Cpos,{	"SF2"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"F2_FECANTF",;					// X3_CAMPO
									"D"			,;					// X3_TIPO
									8			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Fch Canc Tim"	,;				// X3_TITULO
									"Fch Canc Tim"	,;				// X3_TITSPA
									"Fch Canc Tim"	,; 		    	// X3_TITENG
									"Fecha cancelacion timbre"	,;	// X3_DESCRIC
									"Fecha cancelacion timbre"	,;	// X3_DESCSPA
									"Fecha cancelacion timbre"	,;	// X3_DESCENG
									""			,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha de cancelacion del timbre CFDi")
					AADD(aHelpSpa,"Fecha de cancelacion del timbre CFDi")
					AADD(aHelpEng,"Fecha de cancelacion del timbre CFDi")

					PutSX1Help("P"+"F2_FECANTF", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
					
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("F2_TIMBRE",10)))
					aAdd(aSX3Cpos,{	"SF2"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"F2_TIMBRE"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									20			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Cert. SAT"	,;					// X3_TITULO
									"Cert. SAT"	,;					// X3_TITSPA
									"Cert. SAT"	,;	 			    // X3_TITENG
									"Certificado SAT"	,;			// X3_DESCRIC
									"Certificado SAT"	,;			// X3_DESCSPA
									"Certificado SAT"	,;			// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Certificado del SAT")
					AADD(aHelpSpa,"Certificado del SAT")
					AADD(aHelpEng,"Certificado del SAT")

					PutSX1Help("P"+"F2_TIMBRE", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Endif
				
				//=====================================================================================
				
				nOrden		:= ProxOrdem("CT2") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CT2_UUID",10)))
					aAdd(aSX3Cpos,{	"CT2"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"CT2_UUID"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									36			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Folio Fiscal"	,;				// X3_TITULO
									"Folio Fiscal"	,;				// X3_TITSPA
									"Folio Fiscal"	,; 			    // X3_TITENG
									"Folio fiscal"	,;				// X3_DESCRIC
									"Folio fiscal"	,;				// X3_DESCSPA
									"Folio fiscal"	,;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Folio fiscal de timbrado CFDi")
					AADD(aHelpSpa,"Folio fiscal de timbrado CFDi")
					AADD(aHelpEng,"Folio fiscal de timbrado CFDi")

					PutSX1Help("P"+"CT2_UUID", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CT2_RFC",10)))
					aAdd(aSX3Cpos,{	"CT2"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"CT2_RFC"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"RFC"	,;				// X3_TITULO
									"RFC"	,;				// X3_TITSPA
									"RFC"	,; 			    // X3_TITENG
									"RFC"	,;				// X3_DESCRIC
									"RFC"	,;				// X3_DESCSPA
									"RFC"	,;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"‚A",;							// X3_RESERV
									""	,;							// X3_CHECK
									"S"	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									"1"	,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Registro Federal de Contribuyentes")
					AADD(aHelpSpa,"Registro Federal de Contribuyentes")
					AADD(aHelpEng,"Registro Federal de Contribuyentes")

					PutSX1Help("P"+"CT2_RFC", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif
				
				//=============================================================================
				
				nOrden		:= ProxOrdem("CT5") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CT5_UUID",10)))
					aAdd(aSX3Cpos,{	"CT5"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"CT5_UUID"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									200			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Folio Fiscal"	,;				// X3_TITULO
									"Folio Fiscal"	,;				// X3_TITSPA
									"Folio Fiscal"	,; 			    // X3_TITENG
									"Folio fiscal"	,;				// X3_DESCRIC
									"Folio fiscal"	,;				// X3_DESCSPA
									"Folio fiscal"	,;				// X3_DESCENG
									"@S40"		,;					// X3_PICTURE
									"Vazio() .Or. Ctb080Form()",;	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"’€",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									"2"	,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Folio fiscal de timbrado CFDi")
					AADD(aHelpSpa,"Folio fiscal de timbrado CFDi")
					AADD(aHelpEng,"Folio fiscal de timbrado CFDi")

					PutSX1Help("P"+"CT5_UUID", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CT5_RFC",10)))
					aAdd(aSX3Cpos,{	"CT5"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"CT5_RFC"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									200			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"RFC"	,;				// X3_TITULO
									"RFC"	,;				// X3_TITSPA
									"RFC"	,; 			    // X3_TITENG
									"RFC"	,;				// X3_DESCRIC
									"RFC"	,;				// X3_DESCSPA
									"RFC"	,;				// X3_DESCENG
									"@S40"		,;					// X3_PICTURE
									"Vazio() .Or. Ctb080Form()",;	// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"’€",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									"2"	,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Registro Federal de Contribuyentes")
					AADD(aHelpSpa,"Registro Federal de Contribuyentes")
					AADD(aHelpEng,"Registro Federal de Contribuyentes")

					PutSX1Help("P"+"CT5_RFC", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif
				
				//=====================================================================================
				
				nOrden		:= ProxOrdem("CTK") //Buscar el siguiente consecutivo para agregar los campos a la tabla SF1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CTK_UUID",10)))
					aAdd(aSX3Cpos,{	"CTK"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"CTK_UUID"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									36			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Folio Fiscal"	,;				// X3_TITULO
									"Folio Fiscal"	,;				// X3_TITSPA
									"Folio Fiscal"	,; 			    // X3_TITENG
									"Folio fiscal"	,;				// X3_DESCRIC
									"Folio fiscal"	,;				// X3_DESCSPA
									"Folio fiscal"	,;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Folio fiscal de timbrado CFDi")
					AADD(aHelpSpa,"Folio fiscal de timbrado CFDi")
					AADD(aHelpEng,"Folio fiscal de timbrado CFDi")

					PutSX1Help("P"+"CTK_UUID", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CTK_RFC",10)))
					aAdd(aSX3Cpos,{	"CTK"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"CTK_RFC"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									14			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"RFC"	,;				// X3_TITULO
									"RFC"	,;				// X3_TITSPA
									"RFC"	,; 			    // X3_TITENG
									"RFC"	,;				// X3_DESCRIC
									"RFC"	,;				// X3_DESCSPA
									"RFC"	,;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									""			,;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									""	,;							// X3_F3
									1	,;							// X3_NIVEL
									"‚A",;							// X3_RESERV
									""	,;							// X3_CHECK
									"S"	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"" 	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									"1"	,;							// X3_FOLDER
									"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Registro Federal de Contribuyentes")
					AADD(aHelpSpa,"Registro Federal de Contribuyentes")
					AADD(aHelpEng,"Registro Federal de Contribuyentes")

					PutSX1Help("P"+"CTK_RFC", aHelpPor,aHelpEng,aHelpSpa)
					nOrden++
				Endif
			//ElseIf ( cAtu == "03" )  
			
				//cTblMoe := SuperGetMV("MV_CTBMOED",.T.,'ZK')
				//cTblBco := SuperGetMV("MV_CTBBANC",.T.,'ZL')
			
				nOrden		:= ProxOrdem("CTO") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CTO_MOESAT",10)))
					aAdd(aSX3Cpos,{	"CTO"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"CTO_MOESAT"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									5			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Moneda SAT",;				// X3_TITULO
									"Moneda SAT",;				// X3_TITSPA
									"Moneda SAT",; 			    // X3_TITENG
									"Moneda SAT",;				// X3_DESCRIC
									"Moneda SAT",;				// X3_DESCSPA
									"Moneda SAT",;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"EXISTCPO('SX5','"+cTblMoe+"'+M->CTO_MOESAT)",;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									cTblMoe,;						// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"€"	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo de Moneda SAT")
					AADD(aHelpSpa,"Codigo de Moneda SAT")
					AADD(aHelpEng,"Codigo de Moneda SAT")

					PutSX1Help("P"+"CTO_MOESAT", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Else
					RecLock("SX3",.F.)
						Replace X3_VALID With "EXISTCPO('SX5','"+cTblMoe+"'+M->CTO_MOESAT)"
						Replace X3_F3 With cTblMoe
					MsUnLock()
				Endif
				
				nOrden		:= ProxOrdem("SA6") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A6_BCOSAT",10)))
					aAdd(aSX3Cpos,{	"SA6"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"A6_BCOSAT"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									5			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Bancos SAT",;				// X3_TITULO
									"Bancos SAT",;				// X3_TITSPA
									"Bancos SAT",; 			    // X3_TITENG
									"Bancos SAT",;				// X3_DESCRIC
									"Bancos SAT",;				// X3_DESCSPA
									"Bancos SAT",;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"EXISTCPO('SX5','"+cTblBco+"'+M->A6_BCOSAT)",;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									cTblBco,;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									"€"	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo de Banco SAT")
					AADD(aHelpSpa,"Codigo de Banco SAT")
					AADD(aHelpEng,"Codigo de Banco SAT")

					PutSX1Help("P"+"A6_BCOSAT", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				Else
					RecLock("SX3",.F.)
						Replace X3_VALID With "EXISTCPO('SX5','"+cTblBco+"'+M->A6_BCOSAT)"
						Replace X3_F3 With cTblBco
					MsUnLock()
				Endif
				
				//Tabla de Folios Fiscales de Nomina
				SX2->(dbselectarea("SX2"))
				SX2->(DbSetOrder(1))
				If  !SX2->(dbseek("RIW"))
			       
					aadd(aSX2Cpos,{"RIW",;								//"X2_CHAVE"
									"",;									//"X2_PATH"
									"RIW",;         						//"X2_ARQUIVO"
									"Folios Fiscales Nómina",;			//"X2_NOME"
									"Folios Fiscales Nómina",;			//"X2_NOMESPA"
									"Folios Fiscales Nómina",;			//"X2_NOMEENG"
									"",;									//"X2_ROTINA"
									"E",;									//"X2_MODO"
									0,;										//"X2_DELET"
									"",;									//"X2_TTS"
									"RIW_UUID+RIW_RFC",;			//"X2_UNICO"
									"S",;									//"X2_PYME"
									"E",;									//"X2_MODO"
									"E"})									//"X2_MODO"
																		
									
					aadd(aSiXCpos,{"RIW",;								//"INDICE"
						   			"1",;									//"ORDEM"
						   			"RIW_FILIAL+RIW_PROCES+RIW_ROTEIR+RIW_NUMPAG+RIW_PER",;			//"CHAVE"
						   			"FILIAL+PROCESO+ROTEIRO+NUMERO DE PAGO+PERIDO" ,;					//"DESCRICAO"
						   			"FILIAL+PROCESO+ROTEIRO+NUMERO DE PAGO+PERIDO",;					//"DESCSPA"
						   			"FILIAL+PROCESO+ROTEIRO+NUMERO DE PAGO+PERIDO",;					//"DESCENG"
						   			"U",;									//"PROPRI"
						   			"",;									//"F3"
						   			"",;									//"NICKNAME"
						   			"S"})									//"SHOWPESQ"
									
					aadd(aSiXCpos,{"RIW",;								//"INDICE"
						   			"2",;									//"ORDEM"
						   			"RIW_FILIAL+RIW_UUID",;			//"CHAVE"
						   			"FILIAL+UUID" ,;					//"DESCRICAO"
						   			"FILIAL+UUID",;					//"DESCSPA"
						   			"FILIAL+UUID",;					//"DESCENG"
						   			"U",;									//"PROPRI"
						   			"",;									//"F3"
						   			"",;									//"NICKNAME"
						   			"S"})									//"SHOWPESQ"
				EndIf
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	   																		
				If  !SX3->(dbseek(PADR("RIW_FILIAL",10))) 
					aAdd(aSX3Cpos,{"RIW"      ,;				// X3_ARQUIVO
								"01",;							// X3_ORDEM
								"RIW_FILIAL",;				// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								FWGETTAMFILIAL,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Filial",;						// X3_TITULO 
								"Sucursal",;					// X3_TITSPA
								"Branch",;						// X3_TITENG 
								"Filial",;						// X3_DESCRIC 
								"Sucursal",;					// X3_DESCSPA
								"Branch",;						// X3_DESCENG 
								""        	,;					// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€€"	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"€€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Sucursal del Sistema")
					AADD(aHelpSpa,"Sucursal del Sistema")
					AADD(aHelpEng,"Sucursal del Sistema")
					PutSX1Help("P"+"RIW_FILIAL", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif 
					
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	   																		
				If  !SX3->(dbseek(PADR("RIW_PROCES",10))) 
					aAdd(aSX3Cpos,{"RIW"      ,;				// X3_ARQUIVO
								"02",;							// X3_ORDEM
								"RIW_PROCES",;				// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								5,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Proceso",;						// X3_TITULO 
								"Proceso",;					// X3_TITSPA
								"Proceso",;						// X3_TITENG 
								"Código de proceso ",;						// X3_DESCRIC 
								"Código de proceso ",;					// X3_DESCSPA
								"Código de proceso ",;						// X3_DESCENG 
								"@!"        	,;					// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€ "	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de proceso")
					AADD(aHelpSpa,"Código de proceso")
					AADD(aHelpEng,"Código de proceso")
					PutSX1Help("P"+"RIW_PROCES", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	   																		
				If  !SX3->(dbseek(PADR("RIW_ROTEIR",10))) 
					aAdd(aSX3Cpos,{"RIW"      ,;				// X3_ARQUIVO
								"03",;							// X3_ORDEM
								"RIW_ROTEIR",;				// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								3,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Procedim.Cal",;						// X3_TITULO 
								"Procedim.Cal",;					// X3_TITSPA
								"Procedim.Cal",;						// X3_TITENG 
								"Procedimiento de Calculo",;						// X3_DESCRIC 
								"Procedimiento de Calculo",;					// X3_DESCSPA
								"Procedimiento de Calculo",;						// X3_DESCENG 
								"@!"        	,;					// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€ "	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Procedimiento de Calculo")
					AADD(aHelpSpa,"Procedimiento de Calculo")
					AADD(aHelpEng,"Procedimiento de Calculo")
					PutSX1Help("P"+"RIW_ROTEIR", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	   																		
				If  !SX3->(dbseek(PADR("RIW_NUMPAG",10))) 
					aAdd(aSX3Cpos,{"RIW"      ,;				// X3_ARQUIVO
								"04",;							// X3_ORDEM
								"RIW_NUMPAG",;				// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								2,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Num pago",;						// X3_TITULO 
								"Num pago",;					// X3_TITSPA
								"Num pago",;						// X3_TITENG 
								"Número de pago",;						// X3_DESCRIC 
								"Número de pago",;					// X3_DESCSPA
								"Número de pago",;						// X3_DESCENG 
								"@!"        	,;					// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€ "	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Número de pago")
					AADD(aHelpSpa,"Número de pago")
					AADD(aHelpEng,"Número de pago")
					PutSX1Help("P"+"RIW_NUMPAG", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	   																		
				If  !SX3->(dbseek(PADR("RIW_PER",10))) 
					aAdd(aSX3Cpos,{"RIW"      ,;				// X3_ARQUIVO
								"05",;							// X3_ORDEM
								"RIW_PER",;				// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								6,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Periodo",;						// X3_TITULO 
								"Periodo",;					// X3_TITSPA
								"Periodo",;						// X3_TITENG 
								"Periodo de Cálculo",;						// X3_DESCRIC 
								"Periodo de Cálculo",;					// X3_DESCSPA
								"Periodo de Cálculo",;						// X3_DESCENG 
								"@!"        	,;					// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€ "	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Periodo de Cálculo")
					AADD(aHelpSpa,"Periodo de Cálculo")
					AADD(aHelpEng,"Periodo de Cálculo")
					PutSX1Help("P"+"RIW_PER", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	   																		
				If  !SX3->(dbseek(PADR("RIW_UUID",10))) 
					aAdd(aSX3Cpos,{"RIW"      ,;				// X3_ARQUIVO
								"06",;							// X3_ORDEM
								"RIW_UUID",;				// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								36,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Folio Fiscal",;						// X3_TITULO 
								"Folio Fiscal",;					// X3_TITSPA
								"Folio Fiscal",;						// X3_TITENG 
								"Folio Fiscal",;						// X3_DESCRIC 
								"Folio Fiscal",;					// X3_DESCSPA
								"Folio Fiscal",;						// X3_DESCENG 
								"@!"        	,;					// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€ "	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Folio Fiscal")
					AADD(aHelpSpa,"Folio Fiscal")
					AADD(aHelpEng,"Folio Fiscal")
					PutSX1Help("P"+"RIW_UUID", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	   																		
				If  !SX3->(dbseek(PADR("RIW_RFC",10))) 
					aAdd(aSX3Cpos,{"RIW"      ,;				// X3_ARQUIVO
								"07",;							// X3_ORDEM
								"RIW_RFC",;				// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								14,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"RFC",;						// X3_TITULO 
								"RFC",;					// X3_TITSPA
								"RFC",;						// X3_TITENG 
								"RFC",;						// X3_DESCRIC 
								"RFC",;					// X3_DESCSPA
								"RFC",;						// X3_DESCENG 
								"@!"        	,;					// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€ "	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"RFC")
					AADD(aHelpSpa,"RFC")
					AADD(aHelpEng,"RFC")
					PutSX1Help("P"+"RIW_RFC", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	   																		
				If  !SX3->(dbseek(PADR("RIW_VALOR",10))) 
					aAdd(aSX3Cpos,{"RIW"      ,;				// X3_ARQUIVO
								"08",;							// X3_ORDEM
								"RIW_VALOR",;				// X3_CAMPO 
								"N"     	,;					// X3_TIPO 
								16,;				// X3_TAMANHO
								2           ,;					// X3_DECIMAL
								"Monto Total",;						// X3_TITULO 
								"Monto Total",;					// X3_TITSPA
								"Monto Total",;						// X3_TITENG 
								"Monto total del CFDi",;						// X3_DESCRIC 
								"Monto total del CFDi",;					// X3_DESCSPA
								"Monto total del CFDi",;						// X3_DESCENG 
								"@E 9,999,999,999,999.99"        	,;					// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€ "	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Monto total del CFDi")
					AADD(aHelpSpa,"Monto total del CFDi")
					AADD(aHelpEng,"Monto total del CFDi")
					PutSX1Help("P"+"RIW_VALOR", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	   																		
				If  !SX3->(dbseek(PADR("RIW_FECTIM",10))) 
					aAdd(aSX3Cpos,{"RIW"      ,;				// X3_ARQUIVO
								"09",;							// X3_ORDEM
								"RIW_FECTIM",;				// X3_CAMPO 
								"D"     	,;					// X3_TIPO 
								8,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Fecha timbre",;						// X3_TITULO 
								"Fecha timbre",;					// X3_TITSPA
								"Fecha timbre",;						// X3_TITENG 
								"Fecha de timbrado CFDi",;						// X3_DESCRIC 
								"Fecha de timbrado CFDi",;					// X3_DESCSPA
								"Fecha de timbrado CFDi",;						// X3_DESCENG 
								""        	,;					// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€ "	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha de timbrado CFDi")
					AADD(aHelpSpa,"Fecha de timbrado CFDi")
					AADD(aHelpEng,"Fecha de timbrado CFDi")
					PutSX1Help("P"+"RIW_FECTIM", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	   																		
				If  !SX3->(dbseek(PADR("RIW_FECANTF",10))) 
					aAdd(aSX3Cpos,{"RIW"      ,;				// X3_ARQUIVO
								"10",;							// X3_ORDEM
								"RIW_FECANTF",;				// X3_CAMPO 
								"D"     	,;					// X3_TIPO 
								8,;				// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Fch Canc Tim",;						// X3_TITULO 
								"Fch Canc Tim",;					// X3_TITSPA
								"Fch Canc Tim",;						// X3_TITENG 
								"Fecha cancelacion timbre",;						// X3_DESCRIC 
								"Fecha cancelacion timbre",;					// X3_DESCSPA
								"Fecha cancelacion timbre",;						// X3_DESCENG 
								""        	,;					// X3_PICTURE
								"",; 							// X3_VALID
								"€€€€€€€€€€€€€€ "	,;			// X3_USADO
								""   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"N" ,;							// X3_BROWSE
								""	,;							// X3_VISUAL
								""	,;							// X3_CONTEXT
								"" 	,;							// X3_OBRIGAT
								"" 	,;							// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Fecha cancelacion timbre")
					AADD(aHelpSpa,"Fecha cancelacion timbre")
					AADD(aHelpEng,"Fecha cancelacion timbre")
					PutSX1Help("P"+"RIW_FECANTF", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				If RETORDEM("CT2","CT2_FILIAL+CT2_LOTE+CT2_SBLOTE+CT2_DOC") <= 1
				
					nOrden		:= ProxOrdemSIX("CT2") //Buscar el siguiente consecutivo para agregar Indices
					aOrden[1,1] := If(nOrden >= 10, CHR(65 + (nOrden-10)) ,CHR(49 + (nOrden - 1)))
					
					aadd(aSiXCpos,{"CT2",;								//"INDICE"
						   			aOrden[1,1],;									//"ORDEM"
						   			"CT2_FILIAL+CT2_LOTE+CT2_SBLOTE+CT2_DOC",;			//"CHAVE"
						   			"Filial+LOTE+SUBLOTE+DOCUMENTO" ,;					//"DESCRICAO"
						   			"Filial+LOTE+SUBLOTE+DOCUMENTO",;					//"DESCSPA"
						   			"Filial+LOTE+SUBLOTE+DOCUMENTO",;					//"DESCENG"
						   			"U",;									//"PROPRI"
						   			"",;									//"F3"
						   			"",;									//"NICKNAME"
						   			"S"})									//"SHOWPESQ"
				EndIf
				
				If RETORDEM("SF2","F2_FILIAL+F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE+F2_TIPO+F2_ESPECIE") <= 1
				
					nOrden		:= ProxOrdemSIX("SF2") //Buscar el siguiente consecutivo para agregar Indices
					aOrden[1,1] := If(nOrden >= 10, CHR(65 + (nOrden-10)) ,CHR(49 + (nOrden - 1)))
					
					aadd(aSiXCpos,{"SF2",;								//"INDICE"
						   			aOrden[1,1],;									//"ORDEM"
						   			"F2_FILIAL+F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE+F2_TIPO+F2_ESPECIE",;			//"CHAVE"
						   			"Filial + Cliente + Tienda + Documento + Serie + Tipo + Especie" ,;					//"DESCRICAO"
						   			"Filial + Cliente + Tienda + Documento + Serie + Tipo + Especie",;					//"DESCSPA"
						   			"Filial + Cliente + Tienda + Documento + Serie + Tipo + Especie",;					//"DESCENG"
						   			"U",;									//"PROPRI"
						   			"",;									//"F3"
						   			"",;									//"NICKNAME"
						   			"S"})									//"SHOWPESQ"
				EndIf
				
				/*SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	
				If  SX3->(dbseek(PADR("CWD_SUBCDE",10)))
					If SX3->X3_TAMANHO <> TAMSX3("CT1_CONTA")[1]
						RecLock("SX3", .F.)
				          SX3->X3_TAMANHO := TAMSX3("CT1_CONTA")[1]
		          		MsUnLock()
		          		
		          		X31UpdTable("CWD")

                     If __GetX31Error()

                     	Alert(__GetX31Trace())

                   	Endif
		          		
					EndIf
				
				EndIf*/
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	
				If  SX3->(dbseek(PADR("F1_UUID",10)))
					If Alltrim(SX3->X3_PICTURE) <> "@! NNNNNNNN-NNNN-NNNN-NNNN-NNNNNNNNNNNN"
						RecLock("SX3", .F.)
				          SX3->X3_PICTURE := "@! NNNNNNNN-NNNN-NNNN-NNNN-NNNNNNNNNNNN"
		          		MsUnLock()
					EndIf
				
				EndIf
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	
				If  SX3->(dbseek(PADR("F2_UUID",10)))
					If Alltrim(SX3->X3_PICTURE) <> "@! NNNNNNNN-NNNN-NNNN-NNNN-NNNNNNNNNNNN"
						RecLock("SX3", .F.)
				          SX3->X3_PICTURE := "@! NNNNNNNN-NNNN-NNNN-NNNN-NNNNNNNNNNNN"
		          		MsUnLock()
					EndIf
				
				EndIf
				
				/*SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	
				If  SX3->(dbseek(PADR("CWD_SUBCDE",10)))
					If Alltrim(SX3->X3_F3) <> "CT1"
						RecLock("SX3", .F.)
				          SX3->X3_F3 := "CT1"
		          		MsUnLock()
					EndIf
				
				EndIf*/
				
				
				/*SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	
				If  SX3->(dbseek(PADR("CWD_NIVEL",10)))
					RecLock("SX3", .F.)
						dbDelete() 
					MsUnLock()
				EndIf*/
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	
				If  SX3->(dbseek(PADR("CWD_SUBCDE",10)))
					RecLock("SX3", .F.)
						dbDelete() 
					MsUnLock()
				EndIf
				
				SIX->(dbselectarea("SIX"))
				SIX->(DbGoTop())
				SIX->(DbSetOrder(1))	
				If  SIX->(dbseek("CWD"+"3"))
					RecLock("SIX", .F.)
						dbDelete() 
					MsUnLock()
					X31UpdTable("CWD")

                 If __GetX31Error()

                     Alert(__GetX31Trace())

                 Endif
				EndIf
				
				nOrden		:= ProxOrdem("CT1") //Buscar el siguiente consecutivo para agregar los campos a la tabla CT1
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0 
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	
				If  !SX3->(dbseek(PADR("CT1_NIVEL",10))) 
					aAdd(aSX3Cpos,{"CT1"      ,;				// X3_ARQUIVO
								aOrden[1,2],;					// X3_ORDEM
								"CT1_NIVEL",;				// X3_CAMPO 
								"C"     	,;					// X3_TIPO 
								1           ,;					// X3_TAMANHO
								0           ,;					// X3_DECIMAL
								"Nivel",;						// X3_TITULO 
								"Nivel",;						// X3_TITSPA
								"Nivel",;						// X3_TITENG 
								"Nivel de la Cuenta",;						// X3_DESCRIC 
								"Nivel de la Cuenta",;						// X3_DESCSPA
								"Nivel de la Cuenta",;						// X3_DESCENG 
								"9"        	,;					// X3_PICTURE
								"VldCWDNivel()",; 				// X3_VALID
								"€€€€€€€€€€€€€€"	,;			// X3_USADO
								"'1'"   	,;				        // X3_RELACAO
								"",;							// X3_F3
								1	,;							// X3_NIVEL
								"†€",;							// X3_RESERV
								"" 	,;							// X3_CHECK
								""  ,;							// X3_TRIGGER
								"" ,;							// X3_PROPRI
								"S" ,;							// X3_BROWSE
								"A"	,;							// X3_VISUAL
								"R"	,;							// X3_CONTEXT
								"€" 	,;							// X3_OBRIGAT
								"" 	,;				// X3_VLDUSER
								"",; 							// X3_CBOX
								"",; 							// X3_CBOXSPA
								"",; 							// X3_CBOXENG
								""  ,;							// X3_PICTVAR
								""  ,;							// X3_WHEN
								""	,;							// X3_INIBRW
								""  ,;							// X3_GRPSXG
								"1" ,;							// X3_FOLDER
								"S"} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Nivel de la Cuenta")
					AADD(aHelpSpa,"Nivel de la Cuenta")
					AADD(aHelpEng,"Nivel de la Cuenta")
					PutSX1Help("P"+"CT1_NIVEL", aHelpPor,aHelpEng,aHelpSpa) 	
				Endif
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbGoTop())
				SX3->(DbSetOrder(2))	
				If  SX3->(dbseek(PADR("CT1_CTASUP",10))) 
					If Alltrim(SX3->X3_TRIGGER) <> "S"
						RecLock("SX3", .F.)
				          SX3->X3_TRIGGER := "S"
		          		MsUnLock()
					EndIf	
				EndIF
				nOrden		:= ProxSeq("CT1_CONTA") //Buscar el siguiente consecutivo para agregar Indices
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0   
					
				SX7->(dbselectarea("SX7"))
				SX7->(DbGoTop())
				SX7->(DbSetOrder(1))	
				If  !SX7->(dbseek(PADR("CT1_CTASUP",10)+"001")) 
					aAdd(aSX7Cpos,{"CT1_CTASUP"      ,;				// X7_CAMPO
								"001"					,;					// X7_SEQUENC
								"IIF(!Empty(CT1->CT1_NIVEL),AllTrim(STR(VAL(CT1->CT1_NIVEL)+1)),"+"'1'"+")",;				// X7_REGRA
								"CT1_NIVEL"     		,;					// X7_CDOMIN 
								"P"           		,;					// X7_TIPO
								"S"           		,;					// X7_SEEK
								"CT1"						,;						// X7_ALIAS
								1						,;						// X7_ORDEM
								"XFILIAL("+"'CT1'"+")+M->CT1_CTASUP",;						// X7_CHAVE 
								""						,;		// X7_CONDIC 
								"U"} )		// X7_PROPRI
				 
					aAdd(aSX7Cpos,{"CT1_CONTA"      ,;				// X7_CAMPO
								Strzero(Val(aOrden[1,1]), 3)			,;					// X7_SEQUENC
								"IIF(!Empty(CT1->CT1_NIVEL),AllTrim(STR(VAL(CT1->CT1_NIVEL)+1)),"+"'1'"+")",;				// X7_REGRA
								"CT1_NIVEL"     		,;					// X7_CDOMIN 
								"P"           		,;					// X7_TIPO
								"S"           		,;					// X7_SEEK
								"CT1"						,;						// X7_ALIAS
								1						,;						// X7_ORDEM
								"XFILIAL("+"'CT1'"+")+M->CT1_CTASUP",;						// X7_CHAVE 
								""						,;		// X7_CONDIC 
								"U"} )		// X7_PROPRI
				Else
					While SX7->(!EOF()) .And. Alltrim(X7_CAMPO) == "CT1_CTASUP" 
						If Alltrim(X7_CDOMIN)=="CT1_NIVEL" .And. Alltrim(X7_SEEK)=="N" .And. Empty(X7_ALIAS) .And. Alltrim(X7_CHAVE)=="XFILIAL('CT1')+M->CT1_CTASUP"
							RecLock("SX7", .F.)
								SX7->X7_SEEK := "S"
								SX7->X7_ALIAS := "CT1"
				          	MsUnLock()
						EndIf
						SX7->(dbSkip())
					EndDo	
						
					If SX7->(dbseek(PADR("CT1_CONTA",10)))
						While SX7->(!EOF()) .And. Alltrim(X7_CAMPO) == "CT1_CONTA" 
							If Alltrim(X7_CDOMIN)=="CT1_CONTA" .And. Alltrim(X7_SEEK)=="N" .And. Empty(X7_ALIAS) .And. Alltrim(X7_CHAVE)=="XFILIAL('CT1')+M->CT1_CTASUP"
								RecLock("SX7", .F.)
									SX7->X7_SEEK := "S"
									SX7->X7_ALIAS := "CT1"
								MsUnLock()
							EndIf
							If Alltrim(X7_REGRA)=="M->CT1_CONTA" .And. Alltrim(X7_CDOMIN)=="CT1_CTLALU" .And. Alltrim(X7_SEEK)=="S" .And. X7_ALIAS=="CT1"
								RecLock("SX7", .F.)
									SX7->X7_SEEK := "N"
									SX7->X7_ALIAS := ""
								MsUnLock()
							EndIf
							SX7->(dbSkip())
						EndDo
					EndIf
				Endif
				
				dbSelectArea("SX6")
		       dbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CTBSEOP"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",			"X6_DSCSPA2",			"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CTBSEOP",	"L",		"Incluir Sello, Certificado, No. Certificado?",			"Incluir Sello, Certificado, No. Certificado?",			"Incluir Sello, Certificado, No. Certificado?",			"",						"",						"",							"",				"",				"",				".T.",			".T.",			".T.",			"U",			""	})			
				Endif
				
				dbSelectArea("SX6")
		       dbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CTBTSAL"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",							"X6_DSCSPA",							"X6_DSCENG",							"X6_DESC2",			"X6_DSCSPA2",			"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CTBTSAL",	"C",		"Tipo de Saldo de polizas",			"Tipo de Saldo de polizas",			"Tipo de Saldo de polizas",			"",						"",						"",							"",				"",				"",				"1",			"1",			"1",			"U",			""	})			
				Endif
							
			EndIf
			
			If ( cAtu == "02" )
			
				nOrden		:= ProxOrdem("SA1") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A1_BCOPAGO",10)))
					aAdd(aSX3Cpos,{	"SA1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"A1_BCOPAGO"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									nTamBco			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Bco Pago",;				// X3_TITULO
									"Bco Pago",;				// X3_TITSPA
									"Bco Pago",; 			    // X3_TITENG
									"Banco de pago",;				// X3_DESCRIC
									"Banco de pago",;				// X3_DESCSPA
									"Banco de pago",;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									'VldBcoSA6()',;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"BC8",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo de banco del ")
					AADD(aHelpPor,"pago de cliente.")
					AADD(aHelpSpa,"Codigo de banco del ")
					AADD(aHelpSpa,"pago de cliente.")
					AADD(aHelpEng,"Codigo de banco del ")
					AADD(aHelpEng,"pago de cliente.")

					PutSX1Help("P"+"A1_BCOPAGO", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				EndIf
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A1_CTAPAGO",10)))
					aAdd(aSX3Cpos,{	"SA1"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"A1_CTAPAGO"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									50			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Cta Pago",;				// X3_TITULO
									"Cta Pago",;				// X3_TITSPA
									"Cta Pago",; 			    // X3_TITENG
									"Cuenta de Pago",;				// X3_DESCRIC
									"Cuenta de Pago",;				// X3_DESCSPA
									"Cuenta de Pago",;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"",;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Número de cuenta del ")
					AADD(aHelpPor,"pago de cliente.")
					AADD(aHelpSpa,"Número de cuenta del ")
					AADD(aHelpSpa,"pago de cliente.")
					AADD(aHelpEng,"Número de cuenta del ")
					AADD(aHelpEng,"pago de cliente.")

					PutSX1Help("P"+"A1_CTAPAGO", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				EndIf
				
				nOrden		:= ProxOrdem("SA2") 
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_BCOPAGO",10)))
					aAdd(aSX3Cpos,{	"SA2"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"A2_BCOPAGO"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									nTamBco			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Bco Pago",;				// X3_TITULO
									"Bco Pago",;				// X3_TITSPA
									"Bco Pago",; 			    // X3_TITENG
									"Banco de pago",;				// X3_DESCRIC
									"Banco de pago",;				// X3_DESCSPA
									"Banco de pago",;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									'VldBcoSA6()',;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"BC8",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Codigo de banco para ")
					AADD(aHelpPor,"pago a proveedor.")
					AADD(aHelpSpa,"Codigo de banco para ")
					AADD(aHelpSpa,"pago a proveedor.")
					AADD(aHelpEng,"Codigo de banco para ")
					AADD(aHelpEng,"pago a proveedor.")

					PutSX1Help("P"+"A2_BCOPAGO", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				EndIf
				
				aOrden[1,1] := Alltrim(Str(nOrden))
				aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.)  //100 -> A0  
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("A2_CTAPAGO",10)))
					aAdd(aSX3Cpos,{	"SA2"		,;					// X3_ARQUIVO
									aOrden[1,2]	,;					// X3_ORDEM
									"A2_CTAPAGO"	,;					// X3_CAMPO
									"C"			,;					// X3_TIPO
									50			,;					// X3_TAMANHO
									0			,;					// X3_DECIMAL
									"Cta Pago",;				// X3_TITULO
									"Cta Pago",;				// X3_TITSPA
									"Cta Pago",; 			    // X3_TITENG
									"Cuenta de Pago",;				// X3_DESCRIC
									"Cuenta de Pago",;				// X3_DESCSPA
									"Cuenta de Pago",;				// X3_DESCENG
									"@!"		,;					// X3_PICTURE
									"",;					// X3_VALID
									"€€€€€€€€€€€€€€ "	,;			// X3_USADO
									""	,;							// X3_RELACAO
									"",;							// X3_F3
									1	,;							// X3_NIVEL
									"þA",;							// X3_RESERV
									""	,;							// X3_CHECK
									""	,;							// X3_TRIGGER
									""	,;							// X3_PROPRI
									"S" ,;							// X3_BROWSE
									"A"	,;							// X3_VISUAL
									"R"	,;							// X3_CONTEXT
									""	,;							// X3_OBRIGAT
									""	,;							// X3_VLDUSER
									""	,;							// X3_CBOX
									""	,;							// X3_CBOXSPA
									""	,;							// X3_CBOXENG
									""	,;							// X3_PICTVAR
									""	,;							// X3_WHEN
									""	,;							// X3_INIBRW
									""	,;							// X3_GRPSXG
									""	,;							// X3_FOLDER
									""} )							// X3_PYME

					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Número de cuenta para ")
					AADD(aHelpPor,"pago a proveedor.")
					AADD(aHelpSpa,"Número de cuenta para ")
					AADD(aHelpSpa,"pago a proveedor.")
					AADD(aHelpEng,"Número de cuenta para ")
					AADD(aHelpEng,"pago a proveedor.")

					PutSX1Help("P"+"A2_CTAPAGO", aHelpPor,aHelpEng,aHelpSpa)
					nOrden ++
				EndIf
				
				DbSelectArea("SX6")
				DbSetOrder(1)
		       If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CTBTRNS"))
		        									// "X6_FIL", 	"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",			"X6_DSCSPA2",			"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
		        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CTBTRNS",	"L",		"Muestra nodo <Transferencia> en pagos y cobros.",		"Muestra nodo <Transferencia> en pagos y cobros.",		"Muestra nodo <Transferencia> en pagos y cobros.",		"",						"",						"",							"",				"",				"",				".F.",			".F.",			".F.",			"U",			""	})			
				Endif 
			EndIf
		
		Case cPaisLoc== "COL"
			If ( cAtu == "01" )
			
			
				AADD(aSiXCpos,{"CV0",;									   //"INDICE"
						'4',;													//"ORDEM"
						"CV0_FILIAL+CV0_COD+CV0_TIPO00+CV0_CODIGO",;		//"CHAVE"
						"Codigo+Cliente/Prov/Partic+Tip Tercero+Codigo",;//"DESCRICAO"
						"Codigo+Cliente/Prov/Partic+Tip Tercero+Codigo",;//"DESCSPA"
						"Codigo+Cliente/Prov/Partic+Tip Tercero+Codigo",;//"DESCENG"
						"S",;													//"PROPRI"
						"",;													//"F3"
						"",;													//"NICKNAME"
						"S"})													//"SHOWPESQ"
			

				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CV0_COD",10)))
		
						AADD( aSX3Cpos, {  'CV0'															, ; //X3_ARQUIVO
									'21'																	, ; //X3_ORDEM
									'CV0_COD'																, ; //X3_CAMPO
									'C'																		, ; //X3_TIPO
									20																		, ; //X3_TAMANHO
									0																		, ; //X3_DECIMAL
									'Clte/Prov/Pa'														, ; //X3_TITULO
									'Clte/Prov/Pa'														, ; //X3_TITSPA
									'Clte/Prov/Pa'														, ; //X3_TITENG
									'Cliente/Prov/Participante'											, ; //X3_DESCRIC
									'Cliente/Prov/Participante'											, ; //X3_DESCSPA
									'Cliente/Prov/Participante'											, ; //X3_DESCENG
									'@!'																	, ; //X3_PICTURE
									''																		, ; //X3_VALID
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
									''																		, ; //X3_RELACAO
									''																		, ; //X3_F3
									1																		, ; //X3_NIVEL
									Chr(254) + Chr(192)													, ; //X3_RESERV
									''																		, ; //X3_CHECK
									''																		, ; //X3_TRIGGER
									''																		, ; //X3_PROPRI
									'N'																		, ; //X3_BROWSE
									'A'																		, ; //X3_VISUAL
									'R'																		, ; //X3_CONTEXT
									''																		, ; //X3_OBRIGAT
									''																		, ; //X3_VLDUSER
									''																		, ; //X3_CBOX
									''																		, ; //X3_CBOXSPA
									''																		, ; //X3_CBOXENG
									''																		, ; //X3_PICTVAR
									''																		, ; //X3_WHEN
									''																		, ; //X3_INIBRW
									''																		, ; //X3_GRPSXG
									''																		, ; //X3_FOLDER
									''																		} ) //X3_PYME
									
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código del cliente o de proveedor")
					AADD(aHelpPor,"o de participante ")
					AADD(aHelpSpa,"Código del cliente o de proveedor")
					AADD(aHelpSpa,"o de participante ")
					AADD(aHelpEng,"Código del cliente o de proveedor")
					AADD(aHelpEng,"o de participante ")

					PutSX1Help("P"+"CV0_COD", aHelpPor,aHelpEng,aHelpSpa)
					
				EndIf
				
				
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  !SX3->(dbseek(PADR("CV0_LOJA",10)))
				
						aAdd( aSX3Cpos, { ;
									'CV0'																	, ; //X3_ARQUIVO
									'22'																	, ; //X3_ORDEM
									'CV0_LOJA'																, ; //X3_CAMPO
									'C'																		, ; //X3_TIPO
									3																		, ; //X3_TAMANHO
									0																		, ; //X3_DECIMAL
									'TClte/Prv/Pa'														, ; //X3_TITULO
									'TClte/Prv/Pa'														, ; //X3_TITSPA
									'TClte/Prv/Pa'														, ; //X3_TITENG
									'Tienda Cliente/Prov/Parti'											, ; //X3_DESCRIC
									'Tienda Cliente/Prov/Parti'											, ; //X3_DESCSPA
									'Tienda Cliente/Prov/Parti'											, ; //X3_DESCENG
									'@!'																	, ; //X3_PICTURE
									''																		, ; //X3_VALID
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
									''																		, ; //X3_RELACAO
									''																		, ; //X3_F3
									0																		, ; //X3_NIVEL
									Chr(254) + Chr(192)													, ; //X3_RESERV
									''																		, ; //X3_CHECK
									''																		, ; //X3_TRIGGER
									''																		, ; //X3_PROPRI
									'N'																		, ; //X3_BROWSE
									'A'																		, ; //X3_VISUAL
									'R'																		, ; //X3_CONTEXT
									''																		, ; //X3_OBRIGAT
									''																		, ; //X3_VLDUSER
									''																		, ; //X3_CBOX
									''																		, ; //X3_CBOXSPA
									''																		, ; //X3_CBOXENG
									''																		, ; //X3_PICTVAR
									''																		, ; //X3_WHEN
									''																		, ; //X3_INIBRW
									''																		, ; //X3_GRPSXG
									''																		, ; //X3_FOLDER
									''																		} ) //X3_PYME
				
					aHelpPor	:= {}
					aHelpEng	:= {}
					aHelpSpa	:= {}
					AADD(aHelpPor,"Código de tienda del cliente o ")
					AADD(aHelpPor,"de proveedor o de participante ")
					AADD(aHelpSpa,"Código de tienda del cliente o ")
					AADD(aHelpSpa,"de proveedor o de participante ")
					AADD(aHelpEng,"Código de tienda del cliente o ")
					AADD(aHelpEng,"de proveedor o de participante ")

					PutSX1Help("P"+"CVC_LOJA", aHelpPor,aHelpEng,aHelpSpa)
				
				EndIf
				
				
				// LOS CAMPOS CVC_PAIS Y CVC_TIPDOC ya existen en diccionario, estos solo se actualizaran
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  SX3->(dbseek(PADR("CVC_PAIS",10)))				
						aAdd( aSX3Cpos, { ;
									'CVC'																	, ; //X3_ARQUIVO
									'07'																	, ; //X3_ORDEM
									'CVC_PAIS'																, ; //X3_CAMPO
									'C'																		, ; //X3_TIPO
									5																		, ; //X3_TAMANHO
									0																		, ; //X3_DECIMAL
									'Codigo Pais'															, ; //X3_TITULO
									'Codigo Pais'															, ; //X3_TITSPA
									'Country Code'														, ; //X3_TITENG
									'Codigo do Pais'														, ; //X3_DESCRIC
									'Codigo del Pais'														, ; //X3_DESCSPA
									'Country Code'														, ; //X3_DESCENG
									'@!'																	, ; //X3_PICTURE
									"Vazio() .OR. ExistCPO('SYA',M->CVC_PAIS)"						, ; //X3_VALID
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)			, ; //X3_USADO
									''																		, ; //X3_RELACAO
									'SYA'																	, ; //X3_F3
									1																		, ; //X3_NIVEL
									Chr(135) + Chr(128)													, ; //X3_RESERV
									''																		, ; //X3_CHECK
									''																		, ; //X3_TRIGGER
									''																		, ; //X3_PROPRI
									'N'																		, ; //X3_BROWSE
									'A'																		, ; //X3_VISUAL
									'R'																		, ; //X3_CONTEXT
									''																		, ; //X3_OBRIGAT
									''																		, ; //X3_VLDUSER
									''																		, ; //X3_CBOX
									''																		, ; //X3_CBOXSPA
									''																		, ; //X3_CBOXENG
									''																		, ; //X3_PICTVAR
									''																		, ; //X3_WHEN
									''																		, ; //X3_INIBRW
									''																		, ; //X3_GRPSXG
									''																		, ; //X3_FOLDER
									'S'																		} ) //X3_PYME
				EndIf
				
	
				SX3->(dbselectarea("SX3"))
				SX3->(DbSetOrder(2))
				If  SX3->(dbseek(PADR("CVC_TIPDOC",10)))				
						aAdd( aSX3Cpos, { ;
									'CVC'																	, ; //X3_ARQUIVO
									'19'																	, ; //X3_ORDEM
									'CVC_TIPDOC'															, ; //X3_CAMPO
									'C'																		, ; //X3_TIPO
									2																		, ; //X3_TAMANHO
									0																		, ; //X3_DECIMAL
									'Tipo Documen'															, ; //X3_TITULO
									'Tipo Documen'															, ; //X3_TITSPA
									'Tp.Document'															, ; //X3_TITENG
									'Tipo do Documento'														, ; //X3_DESCRIC
									'Tipo del Documento'													, ; //X3_DESCSPA
									'Type of Document'														, ; //X3_DESCENG
									'@!'																	, ; //X3_PICTURE
									"ExistCpo('SX5','TB'+M->CVC_TIPDOC)"									, ; //X3_VALID
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
									Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
									''																		, ; //X3_RELACAO
									'TB'																	, ; //X3_F3
									1																		, ; //X3_NIVEL
									Chr(135) + Chr(128)														, ; //X3_RESERV
									''																		, ; //X3_CHECK
									''																		, ; //X3_TRIGGER
									''																		, ; //X3_PROPRI
									'N'																		, ; //X3_BROWSE
									'A'																		, ; //X3_VISUAL
									'R'																		, ; //X3_CONTEXT
									''																		, ; //X3_OBRIGAT
									''																		, ; //X3_VLDUSER
									''																		, ; //X3_CBOX
									''																		, ; //X3_CBOXSPA
									''																		, ; //X3_CBOXENG
									''																		, ; //X3_PICTVAR
									''																		, ; //X3_WHEN
									''																		, ; //X3_INIBRW
									''																		, ; //X3_GRPSXG
									''																		, ; //X3_FOLDER
									'S'																		} ) //X3_PYME
											
				EndIf
				
			EndIf
		EndCase

	RestArea(aArea)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Laura Medina        º Data ³  24/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SX3 para la creación de nue- º±±
±±º          ³vos campos.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGACTB                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProxOrdem(cTabSA2,cOrden)

Local nProxOrdem:= 0
Local aAreaSX3  := SX3->(GetArea())
Local nOrden    := 0

Default cOrden	:= ""

// Verificando a ultima ordem utilizada
If  Empty(cOrden)
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabSA2)
		Do While SX3->X3_ARQUIVO == cTabSA2  .And. !SX3->(Eof())
			cOrden := SX3->X3_ORDEM
			SX3->(dbSkip())
		Enddo
	Else
		cOrden := "00"
	EndIf
Endif

SX3->(RestArea(aAreaSX3))

nOrden    := RetAsc(cOrden,3,.F.)   //A0 -> 100
nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Laura Medina        º Data ³  02/01/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica el no. de Orden de un campo en especifico.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGACTB                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EspOrdem(cTabSA2,cCampo)

Local nProxOrdem:= 0
Local aAreaSX3  := SX3->(GetArea())
Local nOrden    := 0
Local cOrden    := ""

Default cCampo	:= ""

// Verificando a ultima ordem utilizada
If  !Empty(cCampo)
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	If MsSeek(cCampo)
		//Do While Alltrim(SX3->X3_CAMPO)== cCampo  .And. !SX3->(Eof())
			cOrden := SX3->X3_ORDEM
		   //	SX3->(dbSkip())
		//Enddo
	Else
		cOrden := "00"
	EndIf
Endif

SX3->(RestArea(aAreaSX3))

nOrden    := RetAsc(cOrden,3,.F.)   //A0 -> 100
nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdemSIX ºAutor  ³Luis Samaniego   º Data ³  24/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SIX para la creación de nue- º±±
±±º          ³vos Indices.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGACTB                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProxOrdemSIX(cTabSA2,cOrden)

Local nProxOrdem:= 0
Local aAreaSX3  := SIX->(GetArea())
Local nOrden    := 0

Default cOrden	:= ""

// Verificando a ultima ordem utilizada
If  Empty(cOrden)
	dbSelectArea("SIX")
	dbSetOrder(1)
	If MsSeek(cTabSA2)
		Do While SIX->INDICE == cTabSA2  .And. !SIX->(Eof())
			cOrden := SIX->ORDEM
			SIX->(dbSkip())
		Enddo
	Else
		cOrden := "00"
	EndIf
Endif

SX3->(RestArea(aAreaSX3))

nOrden    := RetAsc(cOrden,3,.F.)   //A0 -> 100
nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem

//Obtiene Codigo de Tablas Genericas
Static Function ValParam(cTblMoe, cTblBco, cTblMPag)
Local cTitulo := OemToAnsi(STR0007)
Local nOpcA := 0
Local cMoeSAT := cTblMoe
Local cBcoSAT := cTblBco
Local cMPagSAT := cTblMPag
Local lOK := .F.
Private oDlg

Define msDialog oDlg Title cTitulo From 00,00 To 200, 400 Pixel

@ 020,015 Say STR0008 Size 070,8 Pixel Of oDlg
@ 020,085 msGet cMoeSAT Picture "@!" Size 040,8 Pixel Of oDlg
@ 040,015 Say STR0009 Size 070,8 Pixel Of oDlg
@ 040,085 msGet cBcoSAT Picture "@!" Size 040,8 Pixel Of oDlg
@ 060,015 Say STR0010 Size 070,8 Pixel Of oDlg
@ 060,085 msGet cMPagSAT Picture "@!" Size 040,8 Pixel Of oDlg

Activate msDialog oDlg On Init EnchoiceBar(oDlg, {||nOpcA := 1, oDlg:End()}, {||oDlg:End()}) Centered

	If nOpcA == 1 .And. !Empty(cMoeSAT) .And. !Empty(cBcoSAT) .And. !Empty(cMPagSAT)
		cTblMoe := cMoeSAT
		cTblBco := cBcoSAT
		cTblMPag := cMPagSAT
		lOk := .T.
	EndIf

Return lOK


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Laura Medina        º Data ³  24/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SX3 para la creación de nue- º±±
±±º          ³vos campos.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGACTB                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProxSeq(cCampo,cOrden)

Local nProxOrdem:= 0
Local aAreaSX7  := SX7->(GetArea())
Local nOrden    := 0

Default cOrden	:= ""

// Verificando a ultima ordem utilizada
If  Empty(cOrden)
	dbSelectArea("SX7")
	dbSetOrder(1)
	If MsSeek(cCampo)
		Do While Alltrim(SX7->X7_CAMPO) == cCampo  .And. !SX7->(Eof())
			cOrden := SX7->X7_SEQUENC
			SX7->(dbSkip())
		Enddo
	Else
		cOrden := "00"
	EndIf
Endif

SX7->(RestArea(aAreaSX7))

nOrden    := RetAsc(cOrden,3,.F.)   //A0 -> 100
nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem

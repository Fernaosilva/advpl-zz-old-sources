#INCLUDE "Protheus.ch"  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TMS11R110 ³Autor ³ Gustavo Almeida      ³Data  ³ 18/04/11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas / campos referente ao Update       ³±±
±±³          ³ AWB.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Projeto   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R110()
Local aRet      := { {},{},{},{},{},{},{},{},{} }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                    ³
//³ aRet[02] - Array com os dados SIX                                    ³
//³ aRet[03] - Array com os dados SX3                                    ³
//³ aRet[04] - Array com os dados SX5                                    ³
//³ aRet[05] - Array com os dados SX7                                    ³
//³ aRet[06] - Array com os dados SXA                                    ³
//³ aRet[07] - Array com os dados SXB                                    ³
//³ aRet[08] - Funcao de ajustes na base de dados apos a processamento   ³
//³ aRet[09] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aRet[1] := TMSAtuSX2()
aRet[2] := TMSAtuSIX()
aRet[3] := TMSAtuSX3()
aRet[4] := TMSAtuSX5()
//aRet[5] := {} //TMSAtuSX7()
//aRet[6] := {} //TMSAtuSXA()
aRet[7] := TMSAtuSXB()
//aRet[8] := //nome de funcao para ajuste na base de dados.
aRet[9] := TMSAtuSX6()

TMSAtuHlp()

Return(aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSX2 ³ Autor ³Jose Pinheiro Jr       ³ Data ³ 06.Abr.09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX2                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX2()
Local aSX2  := {}
Local cPath := Posicione('SX2',1,'DT6','X2_PATH')
Local cNome := SubStr(Posicione('SX2',1,'DT6','X2_ARQUIVO'),4,5)

AAdd( aSX2, { ;
		"DTV"       			 ,;	//Chave
		cPath	      			 ,;	//Path
		"DTV"+cNome 			 ,;	//Nome do Arquivo
		"AWB Agente"			 ,;	//Nome Port
		"AWB Agente"			 ,;	//Nome Esp
		"AWB Agent" 			 ,; 	//Nome Ing
		0							 ,;	//Delete
		"E"						 ,;	//Modo - (C)Compartilhado ou (E)Exclusivo
		""							 ,;	//TTS
		""							 ,;	//Rotina
		"N"						 ,;	//Pyme
		"DTV_FILIAL+DTV_NUMAWB+DTV_DIGAWB+DTV_CODCIA+DTV_LOJCIA" })//Unico
			
AAdd( aSX2, { ;
		"DD7"       			 ,; 	//Chave
		cPath	    				 ,; 	//Path
		"DD7"+cNome 			 ,; 	//Nome do Arquivo
		"Aeroportos x Regiao" ,; 	//Nome Port
		"Aeropuertos x Region",; 	//Nome Esp
		"Airports x Region"	 ,;	//Nome Ing
		0							 ,;	//Delete
		"C"						 ,;	//Modo - (C)Compartilhado ou (E)Exclusivo
		""							 ,;	//TTS
		""							 ,;	//Rotina
		"N"						 ,;	//Pyme
		"" 							}) //Unico
			
AAdd( aSX2, { ;
		"DD8"		  				 ,;	//Chave
		cPath						 ,;	//Path
		"DD8"+cNome 			 ,;	//Nome do Arquivo
		"Faturas de AWB's"	 ,;	//Nome Port
		"Facturas de AWB's"	 ,;	//Nome Esp
		"AWB Invoices"			 ,;	//Nome Ing
		0   						 ,;	//Delete
		"C" 						 ,;	//Modo - (C)Compartilhado ou (E)Exclusivo
		""  						 ,;	//TTS
		""  						 ,;	//Rotina
		"N" 						 ,;	//Pyme
		""                      }) //Unico
        	
AAdd( aSX2, {	;
		"DWW"	  									,;	 //Chave
		cPath										,;	 //Path
		"DWW"+cNome 							,;  //Nome do Arquivo
		"AWB'S Faltantes na Fatura"		,;  //Nome Port
		"AWB'S Faltantes en la Factura"  ,;  //Nome Esp
		"Missing AWBs in the Invoice"		,;	 //Nome Ing
		0   										,;	 //Delete
		"C"										,;	 //Modo - (C)Compartilhado ou (E)Exclusivo
		""  										,;	 //TTS
		""  										,;	 //Rotina
		"N" 										,;	 //Pyme
		""											  })//Unico

AAdd( aSX2, {	;
		"DWX"						 				,;	 //Chave
		cPath		    						 	,;	 //Path
		"DWX"+cNome 							,;	 //Nome do Arquivo
		"Desconto retroativo de AWB"		,;	 //Nome Port
		"Descuento retroactivo de AWB"	,;  //Nome Esp
		"AWB Retroactive Discount"			,;	 //Nome Ing
		0   										,;	 //Delete
		"C" 										,;	 //Modo - (C)Compartilhado ou (E)Exclusivo
		"" 										,;	 //TTS
		""  										,;	 //Rotina
		"N"										,;	 //Pyme
		""											  })//Unico
			
Return(aSX2)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSIX ³ Autor ³Jose Luiz Pinheiro Jr  ³ Data ³ 13.Abr.09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SIX - INDICE          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSIX()        

Local aSIX    := {}    
Local cOrdem  := '1'

//-------------------------------------
// Tabela DD7
//-------------------------------------
aAdd( aSIX, { ;
		'DD7'										, ; // Indice
		'1'										, ; // Ordem
		'DD7_FILIAL+DD7_CODREG+DD7_ITEM'	, ; // Chave
		'Cod. Regiao + Item'					, ; // Descricao
		'Cod.Region + Item'					, ; // Descricao SPA
		'Region Code + Item'					, ; // Descricao ENG
		'S'										, ; // Proprietario
		'DUY+XXX'								, ; // F3
		''											, ; // Nickname
		'S'										} ) // Showpesq

aAdd( aSIX, { ;
		'DD7'											, ; // Indice
		'2'											, ; // Ordem
		'DD7_FILIAL+DD7_CODAER+DD7_CODREG'	, ; // Chave
		'Aeroporto + Cod. Regiao'				, ; // Descricao
		'Aeropuerto + Cod.Region'				, ; // Descricao SPA
		'Airport + Region Code'					, ; // Descricao ENG
		'S'											, ; // Proprietario
		'XXX+DUY'									, ; // F3
		''												, ; // Nickname
		'S'											} ) // Showpesq
	

//---------------------------------------
// Tabela DD8
//---------------------------------------
cOrdem := '1'
aAdd( aSIX, { ;
		'DD8'														, ; // Indice
		'1'														, ; // Ordem
		'DD8_FILIAL+DD8_FATURA+DD8_CODCIA+DD8_LOJCIA', ; // Chave
		'No. Fatura + Cia. Aerea + Loja Cia.'			, ; // Descricao
		'No. Fatura + Cia. Aerea + Loja Cia.'			, ; // Descricao SPA
		'Nº Factura + Cia. Aerea + Tienda Cia.'		, ; // Descricao ENG
		'S'														, ; // Proprietario
		''															, ; // F3
		''															, ; // Nickname
		'S'														} ) // Showpesq

aAdd( aSIX, { ;
		'DD8'														, ; // Indice
		'2'														, ; // Ordem
		'DD8_FILIAL+DD8_CODCIA+DD8_LOJCIA+DD8_FATURA', ; // Chave
		'Cia. Aerea + Loja Cia. + No. Fatura'			, ; // Descricao
		'Cia. Aerea + Tienda Cia. + Nº Factura'		, ; // Descricao SPA
		'Airline + Comp.Store + Invoice Numb'			, ; // Descricao ENG
		'S'														, ; // Proprietario
		''															, ; // F3
		''															, ; // Nickname
		'S'														} ) // Showpesq

aAdd( aSIX, { ;
		'DD8'																 					, ; // Indice
		'3'																					, ; // Ordem
		'DD8_FILIAL+DD8_PREFIX+DD8_FATURA+DD8_TIPO+DD8_CODCIA+DD8_LOJCIA'	, ; // Chave
		'Prefixo + No. Fatura + Tipo + Cia. Aerea + Loja Cia.'				, ; // Descricao
		'Prefijo + Nº Factura + Tipo + Cia. Aerea + Tienda Cia.'				, ; // Descricao SPA
		'Prefix + Invoice Numb + Type + Airline + Comp.Store'					, ; // Descricao ENG
		'S'															  						, ; // Proprietario
		''																						, ; // F3
		''																						, ; // Nickname
		'S'																					} ) // Showpesq


//-------------------------------------------
// Tabela DWW
//-------------------------------------------
aAdd( aSIX, { ;
		'DWW'																	, ; // Indice
		'1'																	, ; // Ordem
		'DWW_FILIAL+DWW_FATURA+DWW_CODCIA+DWW_LOJCIA+DWW_ITEM', ; // Chave
		'No. Fatura + Cia Aerea + Loja Cia + Item'				, ; // Descricao
		'Num. Factura + Cia. Aerea + Tienda Cia + Item'			, ; // Descricao SPA
		'Invoice Nr. + Air Company + Comp.Store + Item'			, ; // Descricao ENG
		'S'																	, ; // Proprietario
		''																		, ; // F3
		''																		, ; // Nickname
		''																		} ) // Showpesq 
		
aAdd( aSIX, { ;
		'DWW'																  		, ; // Indice
		'2'																		, ; // Ordem
		"DWW_FILIAL+DWW_NUMAWB+DWW_DIGAWB+DWW_CODCIA+DWW_LOJCIA" , ; // Chave
		"No. AWB + Dig. Awb + Cod. Cia Aerea + Loj. Cia Aerea"	, ; // Descricao
		''		                                             		, ; // Descricao SPA
		''		                                               		, ; // Descricao ENG
		'S'																		, ; // Proprietario
		''																 			, ; // F3
		''																  			, ; // Nickname
		''																			} ) // Showpesq
//-------------------------------------------
// Tabela DWX
//-------------------------------------------
aAdd( aSIX, { ;
		'DWX'																	, ; // Indice
		'1'																	, ; // Ordem
		'DWX_FILIAL+DWX_FATURA+DWX_CODCIA+DWX_LOJCIA+DWX_ITEM', ; // Chave
		'No. Fatura + Cia. Aerea + Loja Cia + Item'				, ; // Descricao
		'No. Factura + Cia. Aerea + Tienda Cia + Item'			, ; // Descricao SPA
		'Invoice Nr. + Airline + Airline St. + Item'				, ; // Descricao ENG
		'S'																	, ; // Proprietario
		''																		, ; // F3
		''																		, ; // Nickname
		''																		} ) // Showpesq

aAdd( aSIX, { ;
		'DWX'																		, ; // Indice
		'2'																		, ; // Ordem
		'DWX_FILIAL+DWX_NUMAWB+DWX_DIGAWB+DWX_CODCIA+DWX_LOJCIA'	, ; // Chave
		'No. AWB + Dig. Awb +Cia. Aerea + Loja Cia'					, ; // Descricao
		'No. AWB + Dig. Awb +Cia. Aerea + Tienda Cia'				, ; // Descricao SPA
		'AWB Nr. + Dig. Awb +Airline + Airline St.'					, ; // Descricao ENG
		'S'																		, ; // Proprietario
		''																			, ; // F3
		''																			, ; // Nickname
		''																			} ) // Showpesq

//----------------------------------------
// Tabela DTV
//----------------------------------------
If !SIX->(dbSeek("DTV1")) .Or. Alltrim(SIX->CHAVE) <> "DTV_FILIAL+DTV_NUMAWB+DTV_DIGAWB+DTV_CODCIA+DTV_LOJCIA"
	Aadd( aSIX , { ;
			"DTV"																		, ; // Indice
			"1" 																		, ; // Ordem
			"DTV_FILIAL+DTV_NUMAWB+DTV_DIGAWB+DTV_CODCIA+DTV_LOJCIA" , ; // Chave
			"No. AWB + Dig. Awb + Cod. Cia Aerea + Loj. Cia Aerea" 	, ; // Descricao
			"" 																		, ; // Descricao SPA
			""																			, ; // Descricao ENG
			"S"																		, ; // Proprietario
			"" 																		, ; // F3
			"" 																		, ; // Nickname
			"S"																		} ) // Showpesq			
EndIf

If !SIX->(dbSeek("DTV2")) .Or. Alltrim(SIX->CHAVE) <> "DTV_FILIAL+DTV_FILORI+DTV_VIAGEM"
	aAdd( aSIX, { ;
			'DTV'																	, ; // Indice
			'2'																	, ; // Ordem
			'DTV_FILIAL+DTV_FILORI+DTV_VIAGEM'							, ; // Chave
			'Fil.Origem + Viagem'											, ; // Descricao
			'Suc.Origen + Viaje'												, ; // Descricao SPA
			'Brn.Origin + Trip'												, ; // Descricao ENG
			'S'																	, ; // Proprietario
			''																		, ; // F3
			''																		, ; // Nickname
			'S'																	} ) // Showpesq
EndIf

If !SIX->(dbSeek("DTV3")) .Or. Alltrim(SIX->CHAVE) <> "DTV_FILIAL+DTV_FATURA+DTV_CODCIA+DTV_LOJCIA"
	aAdd( aSIX, { ;
			'DTV'																	, ; // Indice
			'3'																	, ; // Ordem
			'DTV_FILIAL+DTV_FATURA+DTV_CODCIA+DTV_LOJCIA'			, ; // Chave
			'No. Fatura + Cia Aerea + Loja Cia'							, ; // Descricao
			'Num. Factura + Cia. Aerea + Tienda Cia'					, ; // Descricao SPA
			'Invoice Numb + AirCia Code + AirCia Unit'				, ; // Descricao ENG
			'S'																	, ; // Proprietario
			''																		, ; // F3
			''																		, ; // Nickname
			'S'																	} ) // Showpesq
EndIf


//----------------------------------------
// Tabela DT8
//----------------------------------------
If !SIX->(dbSeek("DT83")) .Or. Alltrim(SIX->CHAVE) <> "DT8_FILIAL+DT8_NUMAWB+DT8_DIGAWB+DT8_CODCIA+DT8_LOJCIA+DT8_CODPAS"
	Aadd( aSIX , { ;
			"DT8"																						, ; // Indice
	 		"3" 																						, ; // Ordem
	 		"DT8_FILIAL+DT8_NUMAWB+DT8_DIGAWB+DT8_CODCIA+DT8_LOJCIA+DT8_CODPAS"  , ; // Chave
	 		"No. AWB + Dig. Awb + Cod. Cia Aerea + Loj. Cia Aerea + Componente"  , ; // Descricao
	 		""																						 	, ; // Descricao SPA
	 		""																							, ; // Descricao ENG
	 		"S" 																						, ; // Proprietario
	 		"" 																						, ; // F3
	 		"" 																						, ; // Nickname
	 		"S"																						} ) // Showpesq
EndIf


If !SIX->(dbSeek("DT85")) .Or. AllTrim(SIX->CHAVE) <> 'DT8_FILIAL+DT8_NUMAWB+DT8_DIGAWB+DT8_CODCIA+DT8_LOJCIA+DT8_CODPRO'
	aAdd( aSIX, { ;
			'DT8'															 							, ; // Indice
			'5'															   						, ; // Ordem
			'DT8_FILIAL+DT8_NUMAWB+DT8_DIGAWB+DT8_CODCIA+DT8_LOJCIA+DT8_CODPRO'	, ; // Chave
			'No. AWB + Dig.AWB + Codigo + Loja + Produto'								, ; // Descricao
			'N¦ AWB + Dig.AWB + Codigo + Tienda + Producto'								, ; // Descricao SPA
			'AWB nbr. + Dig.AWB + Codigo + Tienda + Producto'							, ; // Descricao ENG
			'S'														  					 			, ; // Proprietario
			''																			 				, ; // F3
			''																							, ; // Nickname
			'S'																						} ) // Showpesq
EndIf			

//----------------------------------------
// Tabela DTX
//----------------------------------------

If !SIX->(dbSeek("DTX4")) .Or. Alltrim(SIX->CHAVE) <> "DTX_FILIAL+DTX_NUMAWB+DTX_DIGAWB+DTX_CODCIA+DTX_LOJCIA"
	Aadd( aSIX , { ;
			"DTX"																		, ; // Indice
	 		"4"																		, ; // Ordem
			"DTX_FILIAL+DTX_NUMAWB+DTX_DIGAWB+DTX_CODCIA+DTX_LOJCIA" , ; // Chave
			"No. AWB + Dig. Awb + Cod. Cia Aerea + Loj. Cia Aerea" 	, ; // Descricao
			""																			, ; // Descricao SPA
			""																			, ; // Descricao ENG
			"S"																		, ; // Proprietario
			""																			, ; // F3
			""																			, ; // Nickname
			"S" 																		} ) // Showpesq			
EndIf  
					
Return(aSIX)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSX3 ³ Autor ³Jose Luiz Pinheiro Jr  ³ Data ³ 06.Abr.09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX3()
Local aSX3      := {}
Local aPropCpos := {}
Local cOrdem    := "01"   
Local aCpoDel   := {}      
Local nCpo      := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA AS PROPRIEDADES DOS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
SX3->(DbSetOrder(2))

AAdd( aPropCpos, {'FILIAL'} )					  			// 1
AAdd( aPropCpos, {'OBRIGATORIO-NAO ALTERAVEL'} )	// 2
AAdd( aPropCpos, {'VIRTUAL'} )					  		// 3
AAdd( aPropCpos, {'NORMAL'} )								// 4
AAdd( aPropCpos, {'OBRIGATORIO-ALTERAVEL'})			// 5

//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Filial)
If SX3->( MsSeek( "DTQ_FILIAL" ) )
	AAdd( aPropCpos[1], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Obrigatorio - Nao Alteravel)
If SX3->( MsSeek( "DTC_LOTNFC" ) )
	AAdd( aPropCpos[2], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Virtual)
If SX3->( MsSeek( "DTY_NOMFOR" ) )
	AAdd( aPropCpos[3], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Normal, sem obrigatoriedade)
If SX3->( MsSeek( "DT3_ATALHO" ) )
	AAdd( aPropCpos[4], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo OBRIGATORIO existente para gravar o Reserv e o Usado (Campo Obrigatorio - Alteravel)
If SX3->( MsSeek( "DT3_DESCRI" ) )
	AAdd( aPropCpos[5], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf

//----------------------------------------
// Tabela DD7
//----------------------------------------
aAdd( aSX3, { ;
		'DD7'																	, ; // Arquivo
		cOrdem																, ; // Ordem	
		'DD7_FILIAL'														, ; // Campo
		'C'																	, ; // Tipo
		2																		, ; // Tamanho	
		0																		, ; // Decimal
		'Filial'																, ; // Titulo
		'Sucursal'															, ; // Titulo SPA
		'Branch'																, ; // Titulo ENG
		'Filial do Sistema'												, ; // Descricao
		'Sucursal del Sistema'											, ; // Descricao SPA
		'System Branch'													, ; // Descricao ENG
		''																		, ; // Picture
		''																		, ; // Valid
		aPropCpos[1][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[1][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		''																		, ; // Browse
		''																		, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
		'DD7'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD7_CODREG'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('DUY_GRPVEN')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Cod. Regiao'														, ; // Titulo
		'Cod.Region'														, ; // Titulo SPA
		'Region Code'														, ; // Titulo ENG
		'Codigo da Regiao'												, ; // Descricao
		'Codigo de la Region'											, ; // Descricao SPA
		'Code of Region'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		'Vazio() .Or. ExistCpo("DUY",M->DD7_CODREG,1)'			, ; // Valid
		aPropCpos[2][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[2][2][2]												, ; // Reserv
		''																		, ; // Check
		'S'																	, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'A'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
		'DD7'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD7_DESREG'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('DUY_DESCRI')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Desc. Regiao'														, ; // Titulo
		'Desc.Region'														, ; // Titulo SPA
		'Region Descr'														, ; // Titulo ENG
		'Descricao da Regiao'											, ; // Descricao
		'Descripcion de la Region'										, ; // Descricao SPA
		'Region Description'												, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[3][2][1]												, ; // Usado
		'Iif(Inclui,"",Posicione("DUY",1,xFilial("DUY")+DD7->DD7_CODREG,"DUY_DESCRI"))', ; // Relacao
		'DUY'																	, ; // F3
		1																		, ; // Nivel
		aPropCpos[3][2][2]												, ; // Reserv
		''																		, ; // Check
		'N'																	, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'V'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		'Posicione("DUY",1,xFilial("DUY")+DD7->DD7_CODREG,"DUY_DESCRI")'		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme
	
cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DD7'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD7_ITEM'															, ; // Campo
		'C'																	, ; // Tipo
		2																		, ; // Tamanho
		0																		, ; // Decimal
		'Item'																, ; // Titulo
		'Item'																, ; // Titulo SPA
		'Item'																, ; // Titulo ENG
		'Item'																, ; // Descricao
		'Item'																, ; // Descricao SPA
		'Item'																, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[2][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[2][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'A'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
		'DD7'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD7_CODAER'														, ; // Campo
		'C'																	, ; // Tipo
		3																		, ; // Tamanho
		0																		, ; // Decimal
		'Aeroporto'															, ; // Titulo
		'Aeropuerto'														, ; // Titulo SPA
		'Airport'															, ; // Titulo ENG
		'Codigo do Aeroporto'											, ; // Descricao
		'Codigo del Aeropuerto'											, ; // Descricao SPA
		'Code of Airport'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		'TMA910Vld()'														, ; // Valid
		aPropCpos[5][2][1]												, ; // Usado
		''																		, ; // Relacao
		'M9'																	, ; // F3
		1																		, ; // Nivel
		aPropCpos[5][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'A'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme


cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
		'DD7'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD7_NOMAER'														, ; // Campo
		'C'																	, ; // Tipo
		20																		, ; // Tamanho
		0																		, ; // Decimal
		'Nome Aerop.'														, ; // Titulo
		'Nombre Aerop'														, ; // Titulo SPA
		'Airp.Name'														, ; // Titulo ENG
		'Nome do Aeroporto'												, ; // Descricao
		'Nombre del Aeropuerto'												, ; // Descricao SPA
		'Name of Airport'												, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[3][2][1]												, ; // Usado
		'Iif(Inclui,"",Tabela("M9",DD7->DD7_CODAER,.F.))'		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[3][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'V'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		'Tabela("M9",DD7->DD7_CODAER,.F.)'							, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme


//------------------------------------------
// Tabela DD8
//------------------------------------------

cOrdem := "01"
aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_FILIAL'														, ; // Campo
		'C'																	, ; // Tipo
		2																		, ; // Tamanho
		0																		, ; // Decimal
		'Filial'																, ; // Titulo
		'Sucursal'															, ; // Titulo SPA
		'Branch'																, ; // Titulo ENG
		'Filial do Sistema'												, ; // Descricao
		'Sucursal del Sistema'											, ; // Descricao SPA
		'System Branch'													, ; // Descricao ENG
		''																		, ; // Picture
		''																		, ; // Valid
		aPropCpos[1][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[1][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		''																		, ; // Browse
		''																		, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)                         

aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_FATURA'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('E1_NUM')[1]												, ; // Tamanho
		0																		, ; // Decimal
		'No. Fatura'														, ; // Titulo
		'Nº Factura'														, ; // Titulo SPA
		'Invoice Numb'														, ; // Titulo ENG
		'Numero da Fatura'												, ; // Descricao
		'Numero de Factura'												, ; // Descricao SPA
		'Invoice Number'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[2][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[2][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'018'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)          

aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem	
		'DD8_CODCIA'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('DTV_CODCIA')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Cia. Aerea'														, ; // Titulo
		'Cia. Aerea'														, ; // Titulo SPA
		'Airline'															, ; // Titulo ENG
		'Nome Cia. Aerea'													, ; // Descricao
		'Nombre Cia. Aerea'												, ; // Descricao SPA
		'Name of Airline Company'										, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[2][2][1]												, ; // Usado
		''																		, ; // Relacao
		'FOR'																	, ; // F3
		1																		, ; // Nivel
		aPropCpos[2][2][2] 												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'001'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_LOJCIA'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('DTV_LOJCIA')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Loja Cia.'															, ; // Titulo
		'Tienda Cia.'														, ; // Titulo SPA
		'Comp.Store'														, ; // Titulo ENG
		'Loja Cia Aerea'													, ; // Descricao
		'Tienda Cia. Aerea'												, ; // Descricao SPA
		'Airline Store'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[2][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[2][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'002'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme
  	
cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)                      

aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo	
		cOrdem																, ; // Ordem
		'DD8_NOMCIA'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('DTV_NOMCIA')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Nome Cia.'															, ; // Titulo
		'Nombre Cia.'														, ; // Titulo SPA
		'Comp.Name'															, ; // Titulo ENG
		'Nome da Cia Aerea'												, ; // Descricao
		'Nombre de Cia. Aerea'											, ; // Descricao SPA
		'Name of Airline Comp.'											, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[3][2][1]												, ; // Usado
		'If(Inclui,"",Posicione("SA2",1,xFilial("DD8")+DD8->(DD8_CODCIA+DD8_LOJCIA),"A2_NREDUZ"))', ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[3][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'V'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		'Posicione("SA2",1,xFilial("SA2")+DD8->(DD8_CODCIA+DD8_LOJCIA),"A2_NREDUZ")', ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_DATFAT'														, ; // Campo
		'D'																	, ; // Tipo
		8																		, ; // Tamanho
		0																		, ; // Decimal
		'Data Fatura '														, ; // Titulo
		'Fecha Fact.'														, ; // Titulo SPA
		'Invoice Date'														, ; // Titulo ENG
		'Data do Faturamento'											, ; // Descricao
		'Fecha de la Facturacion'										, ; // Descricao SPA
		'Invoice Date'														, ; // Descricao ENG
		''																		, ; // Picture
		''																		, ; // Valid
		aPropCpos[5][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[5][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_VALOR'															, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'Vr. Titulo'														, ; // Titulo
		'Vlr. Titulo'														, ; // Titulo SPA
		'Bill Value'														, ; // Titulo ENG
		'Valor do Titulo'													, ; // Descricao
		'Valor del Titulo'												, ; // Descricao SPA
		'Value of the Bill'												, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_COMISS'														, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'Comissao'															, ; // Titulo
		'Comision'															, ; // Titulo SPA
		'Commission'														, ; // Titulo ENG
		'Comissao'															, ; // Descricao
		'Comision'															, ; // Descricao SPA
		'Commission'														, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_IRRF'															, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'Irrf'																, ; // Titulo
		'Irrf'																, ; // Titulo SPA
		'IRRF'																, ; // Titulo ENG
		'Irrf'																, ; // Descricao
		'Irrf'																, ; // Descricao SPA
		'IRRF'																, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)  

aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_ISS'															, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'Iss'																	, ; // Titulo
		'Iss'																	, ; // Titulo SPA
		'ISS'																	, ; // Titulo ENG
		'Iss'																	, ; // Descricao
		'Iss'																	, ; // Descricao SPA
		'ISS'																	, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme
	
cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_DECRET'														, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'D.Retroativo'														, ; // Titulo
		'D.Retroactiv'														, ; // Titulo SPA
		'Retroac.Disc'														, ; // Titulo ENG
		'Desconto Retroativo'											, ; // Descricao
		'Descuento Retroactivo'											, ; // Descricao SPA
		'Retroactive Discount'											, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)  

aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_PREFIX'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('E1_PREFIXO')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Prefixo'															, ; // Titulo
		'Prefijo'															, ; // Titulo SPA
		'Prefix'																, ; // Titulo ENG
		'Prefixo da Fatura'												, ; // Descricao
		'Prefijo de la Factura'											, ; // Descricao SPA
		'Invoice Prefix'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_TIPO'															, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('E1_TIPO')[1]												, ; // Tamanho
		0																		, ; // Decimal
		'Tipo'																, ; // Titulo
		'Tipo'																, ; // Titulo SPA
		'Type'																, ; // Titulo ENG
		'Tipo'																, ; // Descricao
		'Tipo'																, ; // Descricao SPA
		'Type'																, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		'05'																	, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)   

aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_DATLIB'														, ; // Campo
		'D'																	, ; // Tipo
		8																		, ; // Tamanho
		0																		, ; // Decimal
		'Dt.Liberacao'														, ; // Titulo
		'Fc.Liberac.'														, ; // Titulo SPA
		'Releas.Date'														, ; // Titulo ENG
		'Data da Liberacao'												, ; // Descricao
		'Fecha de la Liberacion'										, ; // Descricao SPA
		'Release Date'														, ; // Descricao ENG
		''																		, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)  

aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_USRLIB'														, ; // Campo
		'C'																	, ; // Tipo
		15																		, ; // Tamanho
		0																		, ; // Decimal
		'User. Liber.'														, ; // Titulo
		'User. Liber.'														, ; // Titulo SPA
		'Releas.User'														, ; // Titulo ENG
		'Usuario Liberacao'												, ; // Descricao
		'Usuario Liberacion'												, ; // Descricao SPA
		'Realease User'													, ; // Descricao ENG
		''																		, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DD8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DD8_STATUS'														, ; // Campo
		'C'																	, ; // Tipo
		1																		, ; // Tamanho
		0																		, ; // Decimal
		'Status'																, ; // Titulo
		'Estatus'															, ; // Titulo SPA
		'Status'																, ; // Titulo ENG
		'Status da Fatura'												, ; // Descricao
		'Estatus de la Factura'											, ; // Descricao SPA
		'Invoice Status'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		'1=Aberta;2=Liberada'											, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme


//-----------------------------------------
// Tabela DWW
//-----------------------------------------
cOrdem := "01" 

aAdd( aSX3, { ;
		'DWW'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWW_FILIAL'														, ; // Campo
		'C'																	, ; // Tipo
		2																		, ; // Tamanho
		0																		, ; // Decimal
		'Filial'																, ; // Titulo
		'Sucursal'															, ; // Titulo SPA
		'Branch'																, ; // Titulo ENG
		'Filial do Sistema'												, ; // Descricao
		'Sucursal del Sistema'											, ; // Descricao SPA
		'System Branch'													, ; // Descricao ENG
		''																		, ; // Picture
		''																		, ; // Valid
		aPropCpos[1][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[1][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		''																		, ; // Browse
		''																		, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DWW'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWW_FATURA'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('E1_NUM')[1]												, ; // Tamanho
		0																		, ; // Decimal
		'No. Fatura'														, ; // Titulo
		'Num. Factura'														, ; // Titulo SPA
		'Invoice Nr. '														, ; // Titulo ENG
		'Numero da Fatura'												, ; // Descricao
		'Numero de la Factura'											, ; // Descricao SPA
		'Invoice Number'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		''																		, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'018'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DWW'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWW_CODCIA'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('DTV_CODCIA')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Cia Aerea'															, ; // Titulo
		'Cia. Aerea'														, ; // Titulo SPA
		'Air Company'														, ; // Titulo ENG
		'Codigo Cia Aerea'												, ; // Descricao
		'Codigo Cia. Aerea'												, ; // Descricao SPA
		'Air Company Code'												, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		'FOR'																	, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'001'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)   

aAdd( aSX3, { ;
		'DWW'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWW_LOJCIA'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('DTV_LOJCIA')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Loja Cia'															, ; // Titulo
		'Tienda Cia'														, ; // Titulo SPA
		'Comp.Store'														, ; // Titulo ENG
		'Loja Cia Aerea'													, ; // Descricao
		'Tienda Cia Aerea'												, ; // Descricao SPA
		'Air Company Store'												, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'002'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)     

aAdd( aSX3, { ;
		'DWW'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWW_ITEM'															, ; // Campo
		'C'																	, ; // Tipo
		4																		, ; // Tamanho
		0																		, ; // Decimal
		'Item'																, ; // Titulo
		'Item'																, ; // Titulo SPA
		'Item'																, ; // Titulo ENG
		'Item'																, ; // Descricao
		'Item'																, ; // Descricao SPA
		'Item'																, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
		'DWW'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWW_NUMAWB'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('F1_DOC')[1]												, ; // Tamanho
		0																		, ; // Decimal
		'No. AWB'															, ; // Titulo
		'Nº AWB'																, ; // Titulo SPA
		'AWB Nr.'															, ; // Titulo ENG
		'Numero da AWB'													, ; // Descricao
		'Numero de AWB'													, ; // Descricao SPA
		'Number of AWB'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		'TMSA920Val()'														, ; // Valid
		aPropCpos[5][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[5][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'A'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'018'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)       

aAdd( aSX3, { ;
		'DWW'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWW_DIGAWB'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('DTV_DIGAWB')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Digito AWB'														, ; // Titulo
		'Digito AWB'														, ; // Titulo SPA
		'Digito AWB'														, ; // Titulo ENG
		'Digito do AWB'													, ; // Descricao
		'Digito do AWB'													, ; // Descricao SPA
		'Digito do AWB'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		'TMSA920Val()'														, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'A'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)    

aAdd( aSX3, { ;
		'DWW'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWW_VAWB'															, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'Valor AWB'															, ; // Titulo
		'Valor AWB'															, ; // Titulo SPA
		'AWB Value'															, ; // Titulo ENG
		'Valor da AWB'														, ; // Descricao
		'Valor de la AWB'													, ; // Descricao SPA
		'Value of AWB'														, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		'TMSA920Val()'														, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'A'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DWW'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWW_VALFRE'														, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'Frete CTRC'														, ; // Titulo
		'Flete CTRC'														, ; // Titulo SPA
		'CTRC Freight'														, ; // Titulo ENG
		'Valor do Frete CTRC'											, ; // Descricao
		'Valor del Flete CTRC'											, ; // Descricao SPA
		'Value of CTRC Freight'											, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		'TMSA920Val()'														, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'A'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DWW'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWW_RENTAB'														, ; // Campo
		'N'																	, ; // Tipo
		11																		, ; // Tamanho
		2																		, ; // Decimal
		'Rentabilidad'														, ; // Titulo
		'Rentabilidad'														, ; // Titulo SPA
		'Profitabilit'														, ; // Titulo ENG
		'Rentabilidade'													, ; // Descricao
		'Rentabilidad'												  		, ; // Descricao SPA
		'Profitability'													, ; // Descricao ENG
		'@E 999,999.99%'													, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme
	
//-----------------------------------------
// Tabela DWX
//-----------------------------------------
cOrdem := "01" 

aAdd( aSX3, { ;
		'DWX'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWX_FILIAL'														, ; // Campo
		'C'																	, ; // Tipo
		2																		, ; // Tamanho
		0																		, ; // Decimal
		'Filial'																, ; // Titulo
		'Sucursal'															, ; // Titulo SPA
		'Branch'																, ; // Titulo ENG
		'Filial do sistema'												, ; // Descricao
		'Sucursal del sistema'											, ; // Descricao SPA
		'System Branch'													, ; // Descricao ENG
		''																		, ; // Picture
		''																		, ; // Valid
		aPropCpos[1][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[1][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		''																		, ; // Browse
		''																		, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme
	
cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DWX'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWX_FATURA'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('E1_NUM')[1]												, ; // Tamanho
		0																		, ; // Decimal
		'No. Fatura'														, ; // Titulo
		'No. Factura'														, ; // Titulo SPA
		'Invoice Nr.'														, ; // Titulo ENG
		'Numero da Fatura'												, ; // Descricao
		'Numero de la Factura'											, ; // Descricao SPA
		'Invoice Number'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[2][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[2][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		''																		, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'018'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DWX'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWX_CODCIA'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('DTV_CODCIA')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Cia. Aerea'														, ; // Titulo
		'Cia. Aerea'														, ; // Titulo SPA
		'Airline'															, ; // Titulo ENG
		'Codigo da Cia Aerea'											, ; // Descricao
		'Codigo de la Cia Aerea'										, ; // Descricao SPA
		'Airline Code'														, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[2][2][1]												, ; // Usado
		''																		, ; // Relacao
		'SA2CIA'																, ; // F3
		1																		, ; // Nivel
		aPropCpos[2][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'001'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DWX'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWX_LOJCIA'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('DTV_LOJCIA')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Loja Cia'															, ; // Titulo
		'Tienda Cia'														, ; // Titulo SPA
		'Airline St.'														, ; // Titulo ENG
		'Loja Cia Aerea'													, ; // Descricao
		'Tienda de la Cia Aerea'										, ; // Descricao SPA
		'Airline Store'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[2][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[2][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'002'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DWX'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWX_ITEM'															, ; // Campo
		'C'																	, ; // Tipo
		4																		, ; // Tamanho
		0																		, ; // Decimal
		'Item'																, ; // Titulo
		'Item'																, ; // Titulo SPA
		'Item'																, ; // Titulo ENG
		'Item'																, ; // Descricao
		'Item'																, ; // Descricao SPA
		'Item'																, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[2][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[2][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
aAdd( aSX3, { ;
		'DWX'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWX_NUMAWB'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('F1_DOC')[1]												, ; // Tamanho
		0																		, ; // Decimal
		'No. AWB'    														, ; // Titulo
		'No. AWB'    														, ; // Titulo SPA
		'AWB Nr.'    														, ; // Titulo ENG
		'Numero do AWB' 												   , ; // Descricao
		'Numero de AWB'													, ; // Descricao SPA
		'AWB Number'														, ; // Descricao ENG
		'@!'																	, ; // Picture
		'TmsA920Val()'														, ; // Valid
		aPropCpos[5][2][1]												, ; // Usado
		''																		, ; // Relacao
		'DWX'																	, ; // F3
		1																		, ; // Nivel
		aPropCpos[5][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'A'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'018'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme 

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
		'DWX'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWX_DIGAWB'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('DTV_DIGAWB')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Digito AWB'														, ; // Titulo
		'Digito AWB'											  			, ; // Titulo SPA
		'Digito AWB'														, ; // Titulo ENG
		'Digito do AWB'													, ; // Descricao
		'Digito do AWB'													, ; // Descricao SPA
		'Digito do AWB'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		'TMSA920Val()'														, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'A'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''													  					, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme
	
cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
		'DWX'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWX_VAWB'															, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'Valor AWB'															, ; // Titulo
		'Valor AWB'															, ; // Titulo SPA
		'AWB Value'															, ; // Titulo ENG
		'Valor da AWB'														, ; // Descricao
		'Valor de AWB'														, ; // Descricao SPA
		'AWB Value'															, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		'Iif(Inclui,0,TMSA920Pos(DWX->DWX_NUMAWB,DWX->DWX_CODCIA,DWX->DWX_LOJCIA,DWX->DWX_DIGAWB)[3])', ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'V'																	, ; // Visual
		'V'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
		'DWX'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWX_FATRET'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('E1_NUM')[1]												, ; // Tamanho
		0																		, ; // Decimal
		'N.Fatura Ret'														, ; // Titulo
		'N.Fatura Ret'														, ; // Titulo SPA
		'Retr.Inv.Nr.'														, ; // Titulo ENG
		'Numero Fatura Retroativa'										, ; // Descricao
		'No Factura Retroactiva'										, ; // Descricao SPA
		'Retroactive Invoice Numb.'									, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		'Iif(Inclui,"",TMSA920Pos(DWX->DWX_NUMAWB,DWX->DWX_CODCIA,DWX->DWX_LOJCIA,DWX->DWX_DIGAWB)[2])', ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'V'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'018'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)  

aAdd( aSX3, { ;
		'DWX'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWX_DECRES'   													, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'Vl. Descresc'														, ; // Titulo
		'Vl. Retroces'														, ; // Titulo SPA
		'Reduct.Val. '														, ; // Titulo ENG
		'Valor do Decrescimo'											, ; // Descricao
		'Valor del Retroceso'											, ; // Descricao SPA
		'Reduction Value'											 		, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		'TmsA920Val()'														, ; // Valid
		aPropCpos[5][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[5][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'A'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
aAdd( aSX3, { ;
		'DWX'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DWX_DATDEC'														, ; // Campo
		'D'																	, ; // Tipo
		8																		, ; // Tamanho
		0																		, ; // Decimal
		'Dt.Decresc' 														, ; // Titulo
		'Fch. Retroc.'														, ; // Titulo SPA
		'Reduct.Date'														, ; // Titulo ENG
		'Data Decrescimo'        										, ; // Descricao
		'Fecha del Retroceso'											, ; // Descricao SPA
		'Reduction Date'													, ; // Descricao ENG
		''																		, ; // Picture
		''																		, ; // Valid
		aPropCpos[5][2][1]												, ; // Usado
		'dDataBase'															, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[5][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

//---------------------------------
// Tabela DTV
//---------------------------------
cOrdem := "01"     
aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_FILIAL'														, ; // Campo
		'C'																	, ; // Tipo
		2																		, ; // Tamanho
		0																		, ; // Decimal
		'Filial'																, ; // Titulo
		'Sucursal'															, ; // Titulo SPA
		'Branch'																, ; // Titulo ENG
		'Filial do Sistema'												, ; // Descricao
		'Sucursal del Sistema'											, ; // Descricao SPA
		'System Branch'													, ; // Descricao ENG
		''																		, ; // Picture
		''																		, ; // Valid
		aPropCpos[1][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[1][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		''																		, ; // Browse
		''																		, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_BALCAO'														, ; // Campo
		'C'																	, ; // Tipo
		1																		, ; // Tamanho
		0																		, ; // Decimal
		'AWB Balcao'														, ; // Titulo
		'AWB Mostrado'														, ; // Titulo SPA
		'Counter AWB'														, ; // Titulo ENG
		'AWB Balcao'														, ; // Descricao
		'AWB Mostrador'													, ; // Descricao SPA
		'Counter AWB'														, ; // Descricao ENG
		'@!'																	, ; // Picture
		'Pertence("12") .And. TMSA320Vld()'							, ; // Valid
		aPropCpos[5][2][1]												, ; // Usado
		'"2"'																	, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[5][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'S'																	, ; // Browse
		'A'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		'1=Sim;2=Não'														, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme


//-- Campos do DTV utilizados para fazer a pesquisa,
//-- Caso exista, é deletado para ser criado novamente.
aAdd(aCpoDel,{	'DTV_NUMORI','DTV_PESORI','DTV_PM3ORI'	, ;
					'DTV_FATURA','DTV_VAWBLQ','DTV_VCALC'  , ;
					'DTV_VAWB'  ,'DTV_RENTAB','DTV_VALFRE' , ;
					'DTV_PICM'	,'DTV_DECRES','DTV_STAFIN' , ;
					'DTV_OK'		,'DTV_DTLFAT','DTV_USLFAT' , ;
					'DTV_DATEFE','DTV_HOREFE' } )

SX3->(dBsetOrder(2))
For nCpo := 1 To Len(aCpoDel[1])
	If SX3->( dbSeek( Padr(aCpoDel[1,nCpo],LEN(SX3->X3_CAMPO))) )
		RecLock('SX3',.F.)
		SX3->( DbDelete() )
		SX3->( dbCommit() )
		MsUnLock()
	EndIf
Next nCpo

cOrdem := '33' //-- Ordem Inicial cadastrada no AtuSx
aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem  																, ; // Ordem
		'DTV_NUMORI'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('F1_DOC')[1]												, ; // Tamanho
		0																		, ; // Decimal
		'Awb Original'														, ; // Titulo
		'Awb Original'														, ; // Titulo SPA
		'Original AWB'														, ; // Titulo ENG
		'Numero AWB original'											, ; // Descricao
		'Numero AWB original'											, ; // Descricao SPA
		'Original AWB Number'											, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'018'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme


cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)

aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_PESORI'														, ; // Campo
		'N'																	, ; // Tipo
		11																		, ; // Tamanho
		4																		, ; // Decimal
		'Peso Orig.'														, ; // Titulo
		'Peso Orig.'														, ; // Titulo SPA
		'Orig.Weight'														, ; // Titulo ENG
		'Peso original da AWB.'											, ; // Descricao
		'Peso original de la AWB.'										, ; // Descricao SPA
		'AWB original weight'											, ; // Descricao ENG
		'@E 999,999.9999'													, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme
    
cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_PM3ORI'														, ; // Campo
		'N'																	, ; // Tipo
		11																		, ; // Tamanho
		4																		, ; // Decimal
		'Peso M3 Orig'														, ; // Titulo
		'Peso M3 Orig'														, ; // Titulo SPA
		'Or.M3 Weight'														, ; // Titulo ENG
		'Peso M3 original da AWB.'										, ; // Descricao
		'Peso M3 original de AWB.'										, ; // Descricao SPA
		'Original M3 weight of AWB'									, ; // Descricao ENG
		'@E 999,999.9999'													, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme
   
cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)  

aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_FATURA'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('E1_NUM')[1]												, ; // Tamanho
		0																		, ; // Decimal
		'No. Fatura'														, ; // Titulo
		'Num. Factura'														, ; // Titulo SPA
		'Invoice Numb'														, ; // Titulo ENG
		'Numero da fatura'												, ; // Descricao
		'Numero de la Factura'											, ; // Descricao SPA
		'Invoice Number'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		'018'																	, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme
    
cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)  

aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_VAWBLQ'														, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'Vlr.AWB Liq.'														, ; // Titulo
		'Vlr.AWB Nto.'														, ; // Titulo SPA
		'Net AWB Val.'														, ; // Titulo ENG
		'Valor da AWB sem Imposto'										, ; // Descricao
		'Valor de AWB sin Impuesto'									, ; // Descricao SPA
		'AWB value without tax'											, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme
		
cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_VCALC'															, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'Frete Calc.'														, ; // Titulo
		'Flete Calc.'														, ; // Titulo SPA
		'Freight Calc'														, ; // Titulo ENG
		'Freta calculado'													, ; // Descricao
		'Flete Calculado'													, ; // Descricao SPA
		'Freight Calculated'												, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_VAWB'															, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'Valor AWB'															, ; // Titulo
		'Valor AWB'															, ; // Titulo SPA
		'AWB Value'															, ; // Titulo ENG
		'Valor da AWB'														, ; // Descricao
		'Valor de la AWB'													, ; // Descricao SPA
		'Value of AWB'														, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
 
aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_RENTAB'														, ; // Campo
		'N'																	, ; // Tipo
		11																		, ; // Tamanho
		2																		, ; // Decimal
		'Rentabilid.'														, ; // Titulo
		'Rentabilidad'														, ; // Titulo SPA
		'Profitab.'															, ; // Titulo ENG
		'Rentabilidade'													, ; // Descricao
		'Rentabilidad'														, ; // Descricao SPA
		'Profitability'													, ; // Descricao ENG
		'@E 999,999.99%'													, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)   

aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_PICM'															, ; // Campo
		'N'																	, ; // Tipo
		5																		, ; // Tamanho
		2																		, ; // Decimal
		'Aliq. ICMS'														, ; // Titulo
		'Alic. ICMS'														, ; // Titulo SPA
		'ICMS Rate'															, ; // Titulo ENG
		'Aliquota do ICMS'												, ; // Descricao
		'Alicuota del ICMS'												, ; // Descricao SPA
		'ICMS Rate'															, ; // Descricao ENG
		'@E 99.99'															, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_DECRES'														, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'Vr. Decresc.'														, ; // Titulo
		'Vr. Descuent'														, ; // Titulo SPA
		'Decrease Val'														, ; // Titulo ENG
		'Valor do decrescimo'											, ; // Descricao
		'Valor del descuento'											, ; // Descricao SPA
		'Value of decrease'												, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_STAFIN'														, ; // Campo
		'C'																	, ; // Tipo
		1																		, ; // Tamanho
		0																		, ; // Decimal
		'Status fin.'														, ; // Titulo
		'Estatus Fin.'														, ; // Titulo SPA
		'Finan.Status'														, ; // Titulo ENG
		'Status financeiro'												, ; // Descricao
		'Estatus Financiero'												, ; // Descricao SPA
		'Financing Status'												, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		'1=Faturamento em aberto;2=Faturamento bloqueado;3=Faturada;4=Sem Saldo;5=Problema Integracao', ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)     

aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_OK'																, ; // Campo
		'C'																	, ; // Tipo
		2																		, ; // Tamanho
		0																		, ; // Decimal
		'Ok'																	, ; // Titulo
		'Ok'																	, ; // Titulo SPA
		'Ok'																	, ; // Titulo ENG
		'Ok para selecao'													, ; // Descricao
		'Ok para seleccion'												, ; // Descricao SPA
		'OK for selection'												, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)  

aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_DTLFAT'														, ; // Campo
		'D'																	, ; // Tipo
		8																		, ; // Tamanho
		0																		, ; // Decimal
		'Dt.Lib.Fat.'														, ; // Titulo
		'Fec.Lib.Fat.'														, ; // Titulo SPA
		'Inv.Rel.Dt. '												  		, ; // Titulo ENG
		'Data lib. faturamento'											, ; // Descricao
		'Fecha lib. facturacion'										, ; // Descricao SPA
		'Invoicing Rel. Date'											, ; // Descricao ENG
		''																		, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 

aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_USLFAT'														, ; // Campo
		'C'																	, ; // Tipo
		15																		, ; // Tamanho
		0																		, ; // Decimal
		'Usr.Lib.Fat.'														, ; // Titulo
		'Usr.Lib.Fat.'														, ; // Titulo SPA
		'Inv.Rel.Usr.'														, ; // Titulo ENG
		'Usuario lib. faturamento'										, ; // Descricao
		'Usuario lib. facturacion '									, ; // Descricao SPA
		'Invoicing Rel. User'											, ; // Descricao ENG
		''																		, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme


cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 
Aadd(aSX3,{ ;
		'DTV'																	, ; //Arquivo
		cOrdem																, ; //Ordem
		'DTV_DATEFE'										  			   , ; //Campo
		'D'																	, ; //Tipo
		8																		, ; //Tamanho
		0																		, ; //Decimal
		'Dt. Efetivac' 	     											, ; //Titulo
		'Fch. Efetiva'       											, ; //Titulo SPA
		'Effect.Date'														, ; //Titulo ENG
		'Data efetivacao'  												, ; //Descricao
		'Fecha efectivacion'   											, ; //Descricao SPA
		'Effectiveness Date'												, ; //Descricao ENG
		''																		, ; //Picture
		''    																, ; //VALID
		aPropCpos[4][2][1]												, ; //USADO
		''																		, ; //RELACAO
		''              													, ; //F3
		1																		, ; //NIVEL
		aPropCpos[4][2][2]												, ; //RESERV
		''																		, ; //CHECK
		''																		, ; //TRIGGER
		''																		, ; //PROPRI
		'N'																	, ; //BROWSE
		'V'																	, ; //VISUAL
		'R'																	, ; //CONTEXT
		''																		, ; //OBRIGAT
		''																		, ; //VLDUSER
		''																		, ; //CBOX
		''																		, ; //CBOX SPA
		''																		, ; //CBOX ENG
		''																		, ; //PICTVAR
		''																		, ; //WHEN
		''																		, ; //INIBRW
		''																		, ; //SXG
		''																		, ; //FOLDER
		'N'																	} ) //PYME  

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)       

Aadd(aSX3,{ ;
		'DTV'																	, ; //Arquivo
		cOrdem																, ; //Ordem
		'DTV_HOREFE'										      		, ; //Campo
		'C'																	, ; //Tipo
		4																		, ; //Tamanho
		0																		, ; //Decimal
		'Hora Efetiva'      												, ; //Titulo
		'Hora Efectiv'       											, ; //Titulo SPA
		'Effectiv.Hr.'														, ; //Titulo ENG
		'Hora da efetivacao'  											, ; //Descricao
		'Hora de efectivacion'   										, ; //Descricao SPA
		'Hour of effectiveness'											, ; //Descricao ENG
		'@R 99:99'															, ; //Picture
		''    																, ; //VALID
		aPropCpos[4][2][1]												, ; //USADO
		''																		, ; //RELACAO
		''				              										, ; //F3
		1																		, ; //NIVEL
		aPropCpos[4][2][2]												, ; //RESERV
		''																		, ; //CHECK
		''																		, ; //TRIGGER
		''																		, ; //PROPRI
		'N'																	, ; //BROWSE
		'V'																	, ; //VISUAL
		'R'																	, ; //CONTEXT
		''																		, ; //OBRIGAT
		''																		, ; //VLDUSER
		''																		, ; //CBOX
		''																		, ; //CBOX SPA
		''																		, ; //CBOX ENG
		''																		, ; //PICTVAR
		''																		, ; //WHEN
		''																		, ; //INIBRW
		''																		, ; //SXG
		''																		, ; //FOLDER
		'N'																	} ) //PYME  

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.) 
aAdd( aSX3, { ;
		'DTV'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTV_VALFRE'														, ; // Campo
		'N'																	, ; // Tipo
		14																		, ; // Tamanho
		2																		, ; // Decimal
		'Frete Rec.'														, ; // Titulo
		'Envío Rec'															, ; // Titulo SPA
		'Shipping Rec'														, ; // Titulo ENG
		'Frete a Receber'													, ; // Descricao
		'Envios por cobrar'												, ; // Descricao SPA
		'Shipping Receivable'											, ; // Descricao ENG
		'@E 999,999,999.99'												, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme
				
//-- Pega a proxima ordem de inclusao
SX3->(dBsetOrder(1))
SX3->(dbSeek("DT8"+"z",.T.))
SX3->(dbskip(-1))

If SX3->(!Eof()) .and. SX3->X3_ARQUIVO == "DT8"
	cOrdem := SX3->X3_ORDEM
	cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem := RetAsc(Str(cOrdem),2,.T.)
Else
	cOrdem := "01"
EndIf

Aadd( aSX3,{ ;
	   "DT8",;			         	//Arquivo
		cOrdem,;							//Ordem
		"DT8_CODCIA",;					//Campo
		"C",;								//Tipo
		TamSx3('DTV_CODCIA')[1],;	//Tamanho
		0,;								//Decimal
		"Codigo",;						//Titulo
		"Codigo",;         			//Titulo SPA
		"Code",;			          	//Titulo ENG
		"Codigo da Cia Aerea",;		//Descricao
		"Codigo da Cia Aerea",;	   //Descricao SPA
		"",;                       //Descricao ENG
		"@!",;                  	//Picture
		"",;								//VALID
		aPropCpos[4][2][1], ;      // Usado
		"" ,;			       			//RELACAO
		"",;           				//F3
		1,;					      	//NIVEL
		aPropCpos[4][2][2], ; 		// Reserv
		"",;						    	//CHECK
		"",;					 	   	//TRIGGER
		"",;						   	//PROPRI
		"N",;						   	//BROWSE
		"V",;						   	//VISUAL
		"R",;						   	//CONTEXT
		"",;						   	//OBRIGAT
		"",;						  		//VLDUSER
		"",;                       //CBOX
		"",;								//CBOX SPA
		"",;						   	//CBOX ENG
		"",;						 		//PICTVAR
		"",;								//WHEN
		"",;						  		//INIBRW
		"001",;						  	//SXG
		"",;						  		//FOLDER
  		""})			

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
	                       
Aadd( aSX3,{ ;
		"DT8",;							//Arquivo
		cOrdem,;							//Ordem
		"DT8_LOJCIA",;					//Campo
		"C",;								//Tipo
		TamSx3('DTV_LOJCIA')[1],;	//Tamanho
		0,;								//Decimal
		"Loja Cia ",;					//Titulo
		"Tda Cia",;         	  		//Titulo SPA
		"",;			          		//Titulo ENG
		"Loja da Cia Aerea",;		//Descricao
		"Tienda Cia Aerea",;	    	//Descricao SPA
		"",;                   		//Descricao ENG
		"@!",;                		//Picture
		"",;								//VALID
		aPropCpos[4][2][1], ;	   // Usado
		"" ,;			       			//RELACAO
		"",;           				//F3
		1,;					      	//NIVEL
		aPropCpos[4][2][2], ; 		// Reserv
		"",;						      //CHECK
		"",;					 	   	//TRIGGER
		"",;						   	//PROPRI
		"N",;						   	//BROWSE
		"V",;						   	//VISUAL
		"R",;						   	//CONTEXT
		"",;						   	//OBRIGAT
		"",;						  		//VLDUSER
		"",;                      	//CBOX
		"",;								//CBOX SPA
		"",;						   	//CBOX ENG
		"",;						 		//PICTVAR
		"",;								//WHEN
		"",;						  		//INIBRW
		"002",;						  	//SXG
		"",;						  		//FOLDER
		""})		

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
	                       
aAdd( aSX3, { ;
		'DT8'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DT8_DIGAWB'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('DTV_DIGAWB')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Digito AWB'														, ; // Titulo
		'Digito AWB'														, ; // Titulo SPA
		'Digito AWB'														, ; // Titulo ENG
		'Digito do AWB'													, ; // Descricao
		'Digito do AWB'													, ; // Descricao SPA
		'Digito do AWB'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme



//-- Pega a proxima ordem de inclusao
SX3->(dBsetOrder(1))
SX3->(dbSeek("DTX"+"z",.T.))
SX3->(dbskip(-1))

If SX3->(!Eof()) .and. SX3->X3_ARQUIVO == "DTX"
	cOrdem := SX3->X3_ORDEM
	cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdem := RetAsc(Str(cOrdem),2,.T.)
Else
	cOrdem := "01"
EndIf

Aadd( aSX3, { ;
		"DTX",;			  				//Arquivo
		cOrdem,;							//Ordem
		"DTX_CODCIA",;					//Campo
		"C",;								//Tipo
		TamSx3('DTV_CODCIA')[1],;	//Tamanho
		0,;								//Decimal
		"Codigo",;						//Titulo
		"Codigo",;         			//Titulo SPA
		"Code",;			          	//Titulo ENG
		"Codigo da Cia Aerea",;		//Descricao
		"Codigo da Cia Aerea",;	   //Descricao SPA
		"",;                       //Descricao ENG
		"@!",;                  	//Picture
		"",;								//VALID
		aPropCpos[4][2][1], ; 		// Usado
		"" ,;			       			//RELACAO
		"",;           				//F3
		1,;					      	//NIVEL
		aPropCpos[4][2][2], ; 		// Reserv
		"",;						    	//CHECK
		"",;					 	   	//TRIGGER
		"",;						   	//PROPRI
		"N",;						   	//BROWSE
		"V",;						   	//VISUAL
		"R",;						   	//CONTEXT
		"",;						   	//OBRIGAT
		"",;						  		//VLDUSER
		"",;                       //CBOX
		"",;								//CBOX SPA
		"",;						   	//CBOX ENG
		"",;						  		//PICTVAR
		"",;								//WHEN
		"",;						  		//INIBRW
		"001",;						  	//SXG
		"",;						  		//FOLDER
		""})			

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)	  
                     
Aadd( aSX3, { ;
		"DTX",;		  					//Arquivo
		cOrdem,;							//Ordem
		"DTX_LOJCIA",;					//Campo
		"C",;								//Tipo
		TamSx3('DTV_LOJCIA')[1],;	//Tamanho
		0,;								//Decimal
		"Loja Cia ",;					//Titulo
		"Tda Cia",;         			//Titulo SPA
		"",;			          		//Titulo ENG
		"Loja da Cia Aerea",;		//Descricao
		"Tienda Cia Aerea",;	      //Descricao SPA
		"",;                       //Descricao ENG
		"@!",;                  	//Picture
		"",;								//VALID
		aPropCpos[4][2][1], ; 		// Usado
		"" ,;			       			//RELACAO
		"",;           				//F3
		1,;					      	//NIVEL
		aPropCpos[4][2][2], ; 		// Reserv
		"",;						    	//CHECK
		"",;					 	   	//TRIGGER
		"",;						   	//PROPRI
		"N",;						   	//BROWSE
		"V",;						   	//VISUAL
		"R",;						   	//CONTEXT
		"",;						   	//OBRIGAT
		"",;						  		//VLDUSER
		"",;                    	//CBOX
		"",;								//CBOX SPA
		"",;						   	//CBOX ENG
		"",;						  		//PICTVAR
		"",;								//WHEN
		"",;						  		//INIBRW
		"002",;						  	//SXG
		"",;						  		//FOLDER
		""})		

cOrdem := Val(RetAsc(cOrdem,2,.F.)) + 1
cOrdem := RetAsc(Str(cOrdem),2,.T.)
	                       
aAdd( aSX3, { ;
		'DTX'																	, ; // Arquivo
		cOrdem																, ; // Ordem
		'DTX_DIGAWB'														, ; // Campo
		'C'																	, ; // Tipo
		TamSx3('DTV_DIGAWB')[1]											, ; // Tamanho
		0																		, ; // Decimal
		'Digito AWB'														, ; // Titulo
		'Digito AWB'														, ; // Titulo SPA
		'Digito AWB'														, ; // Titulo ENG
		'Digito do AWB'													, ; // Descricao
		'Digito do AWB'													, ; // Descricao SPA
		'Digito do AWB'													, ; // Descricao ENG
		'@!'																	, ; // Picture
		''																		, ; // Valid
		aPropCpos[4][2][1]												, ; // Usado
		''																		, ; // Relacao
		''																		, ; // F3
		1																		, ; // Nivel
		aPropCpos[4][2][2]												, ; // Reserv
		''																		, ; // Check
		''																		, ; // Trigger
		''																		, ; // Propri
		'N'																	, ; // Browse
		'V'																	, ; // Visual
		'R'																	, ; // Context
		''																		, ; // Obrigat
		''																		, ; // Vlduser
		''																		, ; // Cbox
		''																		, ; // Cbox SPA
		''																		, ; // Cbox ENG
		''																		, ; // Pictvar
		''																		, ; // When
		''																		, ; // Inibrw
		''																		, ; // SXG
		''																		, ; // Folder
		'N'																	} ) // Pyme



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CORRIGE O CAMPO DA TABELA DTV - DTV_CODCIA        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dBsetOrder(2))
If SX3->(dbSeek('DTV_DIGAWB'))
	RecLock('SX3',.F.)
	SX3->X3_VALID := 'TMSA320Vld()'
	SX3->X3_WHEN  := 'TMSA320Whe()'
	MsUnLock()
EndIf

If SX3->(dbSeek('DTV_CODCIA'))
	RecLock('SX3',.F.)
	SX3->X3_F3 := 'SA2CIA'
	MsUnLock()
EndIf

If SX3->(dbSeek('DTV_AERORI'))
	RecLock('SX3',.F.)
	SX3->X3_F3 := 'DD7'
	MsUnLock()
EndIf

If SX3->(dbSeek('DTV_AERDES'))
	RecLock('SX3',.F.)
	SX3->X3_F3 := 'DD7'
	MsUnLock()
EndIf

If SX3->(dbSeek('DTV_QTDVOL'))
	RecLock('SX3',.F.)
	SX3->X3_VALID := 'Positivo() .And. TMSA320Vld()'
	MsUnLock()
EndIf

If SX3->(dbSeek('DTV_PESO'))
	RecLock('SX3',.F.)
	SX3->X3_VALID := 'Positivo() .And. TMSA320Vld()'
	MsUnLock()
EndIf

If SX3->(dbSeek('DTV_PESOM3'))
	RecLock('SX3',.F.)
	SX3->X3_VALID := 'Positivo() .And. TMSA320Vld()'
	MsUnLock()
EndIf

If SX3->(dbSeek('DTV_VALMER'))
	RecLock('SX3',.F.)
	SX3->X3_VALID := 'Positivo() .And. TMSA320Vld()'
	MsUnLock()
EndIf
      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ CORRIGE O CAMPO DA TABELA SDG - DG_DOC	         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dBsetOrder(2))
If SX3->(dbSeek('DG_DOC'))
	
	Aadd( aSX3, {	'SDG' 							, ;//Arquivo
			SX3->X3_ORDEM								, ;//Ordem
			SX3->X3_CAMPO								, ;//Campo
			SX3->X3_TIPO								, ;//Tipo
			TamSx3('DTY_DOCSDG')[1]					, ;//Tamanho
			0												, ;//Decimal
			SX3->X3_TITULO								, ;//Titulo
			SX3->X3_TITSPA								, ;//Titulo SPA
			SX3->X3_TITENG								, ;//Titulo ENG
			SX3->X3_DESCRIC							, ;//Descricao
			SX3->X3_DESCSPA							, ;//Descricao SPA
			SX3->X3_DESCENG							, ;//Descricao ENG
			SX3->X3_PICTURE							, ;//Picture
			SX3->X3_VALID								, ;//VALID
			SX3->X3_USADO								, ;//USADO
			SX3->X3_RELACAO							, ;//RELACAO
			SX3->X3_F3									, ;//F3
			1												, ;//NIVEL
			SX3->X3_RESERV								, ;//RESERV
			SX3->X3_CHECK								, ;//CHECK
			SX3->X3_TRIGGER							, ;//TRIGGER
			SX3->X3_PROPRI								, ;//PROPRI
			SX3->X3_BROWSE								, ;//BROWSE
			SX3->X3_VISUAL								, ;//VISUAL
			SX3->X3_CONTEXT							, ;//CONTEXT
			SX3->X3_OBRIGAT							, ;//OBRIGAT
			SX3->X3_VLDUSER							, ;//VLDUSER
			''												, ;//CBOX
			''												, ;//CBOX SPA
			''												, ;//CBOX ENG
			''												, ;//PICTVAR
			SX3->X3_WHEN								, ;//WHEN
			SX3->X3_INIBRW								, ;//INIBRW
			'018'											, ;//SXG
			''												, ;//FOLDER
			'N'											} )//PYME

EndIf

If SX3->(dbSeek(Padr('DTV_NUMAWB',10)))

	Aadd( aSX3, {	'DTV'								, ;//Arquivo
			SX3->X3_ORDEM		 						, ;//Ordem
			SX3->X3_CAMPO								, ;//Campo
			SX3->X3_TIPO								, ;//Tipo
			TamSx3('F1_DOC')[1]						, ;//Tamanho
			0												, ;//Decimal
			SX3->X3_TITULO								, ;//Titulo
			SX3->X3_TITSPA								, ;//Titulo SPA
			SX3->X3_TITENG								, ;//Titulo ENG
			SX3->X3_DESCRIC							, ;//Descricao
			SX3->X3_DESCSPA							, ;//Descricao SPA
			SX3->X3_DESCENG							, ;//Descricao ENG
			'@!'											, ;//Picture
			'TMSA320Vld()'								, ;//VALID
			SX3->X3_USADO								, ;//USADO
			SX3->X3_RELACAO							, ;//RELACAO
			SX3->X3_F3									, ;//F3
			1												, ;//NIVEL
			SX3->X3_RESERV								, ;//RESERV
			SX3->X3_CHECK								, ;//CHECK
			SX3->X3_TRIGGER							, ;//TRIGGER
			SX3->X3_PROPRI								, ;//PROPRI
			SX3->X3_BROWSE								, ;//BROWSE
			SX3->X3_VISUAL								, ;//VISUAL
			SX3->X3_CONTEXT							, ;//CONTEXT
			SX3->X3_OBRIGAT							, ;//OBRIGAT
			SX3->X3_VLDUSER							, ;//VLDUSER
			''												, ;//CBOX
			''												, ;//CBOX SPA
			''												, ;//CBOX ENG
			''												, ;//PICTVAR
			'TMSA320Whe()'								, ;//WHEN
			SX3->X3_INIBRW								, ;//INIBRW
			'018'											, ;//SXG
			''												, ;//FOLDER
			'N'											} )//PYME
	
EndIf	

If SX3->(dbSeek(Padr('DTX_NUMAWB',10)))

	Aadd( aSX3, {	'DTX'								, ;//Arquivo
			SX3->X3_ORDEM				 				, ;//Ordem
			SX3->X3_CAMPO								, ;//Campo
			SX3->X3_TIPO								, ;//Tipo
			TamSx3('F1_DOC')[1]						, ;//Tamanho
			0												, ;//Decimal
			SX3->X3_TITULO								, ;//Titulo
			SX3->X3_TITSPA								, ;//Titulo SPA
			SX3->X3_TITENG								, ;//Titulo ENG
			SX3->X3_DESCRIC							, ;//Descricao
			SX3->X3_DESCSPA							, ;//Descricao SPA
			SX3->X3_DESCENG							, ;//Descricao ENG
			SX3->X3_PICTURE							, ;//Picture
			SX3->X3_VALID								, ;//VALID
			SX3->X3_USADO								, ;//USADO
			SX3->X3_RELACAO							, ;//RELACAO
			SX3->X3_F3									, ;//F3
			1												, ;//NIVEL
			SX3->X3_RESERV								, ;//RESERV
			SX3->X3_CHECK								, ;//CHECK
			SX3->X3_TRIGGER							, ;//TRIGGER
			SX3->X3_PROPRI								, ;//PROPRI
			SX3->X3_BROWSE								, ;//BROWSE
			SX3->X3_VISUAL								, ;//VISUAL
			SX3->X3_CONTEXT							, ;//CONTEXT
			SX3->X3_OBRIGAT							, ;//OBRIGAT
			SX3->X3_VLDUSER							, ;//VLDUSER
			''												, ;//CBOX
			''												, ;//CBOX SPA
			''												, ;//CBOX ENG
			''												, ;//PICTVAR
			SX3->X3_WHEN								, ;//WHEN
			SX3->X3_INIBRW								, ;//INIBRW
			'018'											, ;//SXG
			''												, ;//FOLDER
			'N'											} )//PYME

EndIf	

If SX3->(dbSeek(Padr('DT8_NUMAWB',10)))

	Aadd( aSX3, {	'DT8'								, ;//Arquivo
			SX3->X3_ORDEM								, ;//Ordem
			SX3->X3_CAMPO								, ;//Campo
			SX3->X3_TIPO								, ;//Tipo
			TamSx3('F1_DOC')[1]						, ;//Tamanho
			0											, ;//Decimal
			SX3->X3_TITULO								, ;//Titulo
			SX3->X3_TITSPA								, ;//Titulo SPA
			SX3->X3_TITENG								, ;//Titulo ENG
			SX3->X3_DESCRIC							, ;//Descricao
			SX3->X3_DESCSPA							, ;//Descricao SPA
			SX3->X3_DESCENG							, ;//Descricao ENG
			SX3->X3_PICTURE							, ;//Picture
			SX3->X3_VALID								, ;//VALID
			SX3->X3_USADO								, ;//USADO
			SX3->X3_RELACAO							, ;//RELACAO
			SX3->X3_F3									, ;//F3
			1												, ;//NIVEL
			SX3->X3_RESERV								, ;//RESERV
			SX3->X3_CHECK								, ;//CHECK
			SX3->X3_TRIGGER							, ;//TRIGGER
			SX3->X3_PROPRI								, ;//PROPRI
			SX3->X3_BROWSE								, ;//BROWSE
			SX3->X3_VISUAL								, ;//VISUAL
			SX3->X3_CONTEXT							, ;//CONTEXT
			SX3->X3_OBRIGAT							, ;//OBRIGAT
			SX3->X3_VLDUSER							, ;//VLDUSER
			''												, ;//CBOX
			''												, ;//CBOX SPA
			''												, ;//CBOX ENG
			''												, ;//PICTVAR
			SX3->X3_WHEN								, ;//WHEN
			SX3->X3_INIBRW								, ;//INIBRW
			'018'											, ;//SXG
			''												, ;//FOLDER
			'N'											} )//PYME
	
EndIf	

If SX3->(dbSeek('E2_ACRESC'))
	RecLock('SX3',.F.)
	SX3->X3_VALID := 'Positivo().And.IiF(INCLUI,.T.,SE2->E2_SALDO>0)'
	MsUnLock()
EndIf
If SX3->(dbSeek('E2_DECRESC'))
	RecLock('SX3',.F.)
	SX3->X3_VALID := '(M->E2_DECRESC<M->E2_VALOR).And.Positivo().And.IiF(INCLUI,.T.,SE2->E2_SALDO>0)'
	MsUnLock()
EndIf

If SX3->(dbSeek('DTV_USER'))
	RecLock('SX3',.F.)
	SX3->X3_RELACAO := 'RetCodUsr()'
	MsUnLock()
EndIf

Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSXB ³ Autor ³Jose Luiz Pinheiro Jr ³ Data ³ 17/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SXB                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSXB()

Local aSXB := {}

//------------------------------------------------
// Consulta DD7
//------------------------------------------------
aAdd( aSXB, { ;
		'DD7'																	, ; // Alias
		'1'																	, ; // Tipo
		'01'																	, ; // Sequencia
		'RE'																	, ; // Coluna
		'Aeroportos x Regiao'											, ; // Descricao
		'Aeropuerto vs Region'											, ; // Descricao SPA
		'Airports x Region'												, ; // Descricao ENG
		'DD7'																	} ) // Contem

aAdd( aSXB, { ;
		'DD7'																	, ; // Alias
		'2'																	, ; // Tipo
		'01'																	, ; // Sequencia
		'01'																	, ; // Coluna
		''																		, ; // Descricao
		''																		, ; // Descricao SPA
		''																		, ; // Descricao ENG
		'TmsA320DD7()'														} ) // Contem

aAdd( aSXB, { ;
		'DD7'																	, ; // Alias
		'5'																	, ; // Tipo
		'01'																	, ; // Sequencia
		''																		, ; // Coluna
		''																		, ; // Descricao
		''																		, ; // Descricao SPA
		''																		, ; // Descricao ENG
		'DD7->DD7_CODAER'													} ) // Contem


//------------------------------------------------
// Consulta SA2CIA
//------------------------------------------------
aAdd( aSXB, { ;
		'SA2CIA'																, ; // Alias
		'1'																	, ; // Tipo
		'01'																	, ; // Sequencia
		'RE'																	, ; // Coluna
		'Aeroportos x Regiao'											, ; // Descricao
		'Aeropuerto vs Region'											, ; // Descricao SPA
		'Airports x Region'		 										, ; // Descricao ENG
		'SA2'																	} ) // Contem

aAdd( aSXB, { ;
		'SA2CIA'																, ; // Alias
		'2'																	, ; // Tipo
		'01'																	, ; // Sequencia
		'01'																	, ; // Coluna
		''																		, ; // Descricao
		''																		, ; // Descricao SPA
		''																		, ; // Descricao ENG
		'TmsA320SA2()'														} ) // Contem

aAdd( aSXB, { ;
		'SA2CIA'																, ; // Alias
		'5'																	, ; // Tipo
		'01'																	, ; // Sequencia
		''																		, ; // Coluna
		''																		, ; // Descricao
		''																		, ; // Descricao SPA
		''																		, ; // Descricao ENG
		'SA2->A2_COD' 														} ) // Contem

aAdd( aSXB, { ;
		'SA2CIA'																, ; // Alias
		'5'																	, ; // Tipo
		'02'																	, ; // Sequencia
		''																		, ; // Coluna
		''																		, ; // Descricao
		''																		, ; // Descricao SPA
		''																		, ; // Descricao ENG
		'SA2->A2_LOJA'														} ) // Contem

//------------------------------------------------
// Consulta DWX
//------------------------------------------------
aAdd( aSXB, { ;
		'DWX'																	, ; // Alias
		'1'																	, ; // Tipo
		'01'																	, ; // Sequencia
		'RE'																	, ; // Coluna
		'AWB´s por Data'     											, ; // Descricao
		'AWB por Fecha'              									, ; // Descricao SPA
		'AWBs per Date'													, ; // Descricao ENG
		'DWX'																	} ) // Contem

aAdd( aSXB, { ;
		'DWX'																	, ; // Alias
		'2'																	, ; // Tipo
		'01'																	, ; // Sequencia
		'01'																	, ; // Coluna
		''																		, ; // Descricao
		''																		, ; // Descricao SPA
		''																		, ; // Descricao ENG
		'TmsA920DWX()'														} ) // Contem

aAdd( aSXB, { ;
		'DWX'																	, ; // Alias
		'5'																	, ; // Tipo
		'01'																	, ; // Sequencia
		''																		, ; // Coluna
		''																		, ; // Descricao
		''																		, ; // Descricao SPA
		''																		, ; // Descricao ENG
		'DTV->DTV_NUMAWB'													} ) // Contem

	
Return(aSXB)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSX5 ³ Autor ³Jose Luiz Pinheiro Jr ³ Data ³ 09/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX5                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX5()
Local aSX5      := {}

SX5->(DbSetOrder(1)) //--X5_FILIAL+X5_TABELA+X5_CHAVE
If !SX5->(Msseek(xFilial('SX5') + PadR('00',Len(SX5->X5_TABELA)) + PadR('M9',Len(SX5->X5_CHAVE))))
	//
	// Tabela 00
	//
	aAdd( aSX5, { ;
			'00'																	, ; //X5_TABELA
			'M9'																	, ; //X5_CHAVE
			'Aeroportos'														, ; //X5_DESCRI
			'Aeropuertos'														, ; //X5_DESCSPA
			'Airports'															} ) //X5_DESCENG
Endif

Return aClone( aSX5 )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSX6 ³ Autor ³Jose Luiz Pinheiro Jr ³ Data ³ 07/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX6                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX6()
Local aSx6	:= {}

AAdd( aSX6,	{ 	"  ",;		   							//--X6_FIL
		'MV_AWBPRO',;											//--X6_VAR
		"C",;														//--X6_TIPO
		"Numero sequencial de AWB's provisorias",;	//--X6_DESCRIC
		"Numero secuencial de AWB's provisorias",;	//--X6_DSCSPA
		"Sequential number of temporary AWBs.",;		//--X6_DSCENG
		"",;														//--X6_DESC1
		"",;														//--X6_DSCSPA1
		"",;														//--X6_DSCENG1
		"",;														//--X6_DESC2
		"",;														//--X6_DSCSPA2
		"",;														//--X6_DSCENG2
		StrZero(0,TamSx3('F1_DOC')[1]-1)	,;				//--X6_CONTEUD
		StrZero(0,TamSx3('F1_DOC')[1]-1)	,;				//--X6_CONTSPA
		StrZero(0,TamSx3('F1_DOC')[1]-1)	,;				//--X6_CONTENG				
		"S",;														//--X6_PROPRI
		"N",;														//--X6_PYME
		"",;														//--X6_VALID
		"",;														//--X6_INIT
		"",;														//--X6_DEFPOR
		"",;														//--X6_DEFSPA
		"" } )													//--X6_DEFENG


AAdd( aSX6,	{ 	"  ",;		   								//--X6_FIL
		"MV_NTLAWB",;												//--X6_VAR
		"C",;															//--X6_TIPO
		"Natureza do titulo para a liberacao da AWB",;	//--X6_DESCRIC
		"Naturaleza titulo para liberacion de AWB",;		//--X6_DSCSPA
		"Title nature to release AWB.",;						//--X6_DSCENG
		"",;															//--X6_DESC1
		"",;															//--X6_DSCSPA1
		"",;															//--X6_DSCENG1
		"",;															//--X6_DESC2
		"",;															//--X6_DSCSPA2
		"",;															//--X6_DSCENG2
		"",;															//--X6_CONTEUD
		"",;															//--X6_CONTSPA
		"",;															//--X6_CONTENG				
		"S",;															//--X6_PROPRI
		"N",;															//--X6_PYME
		"",;															//--X6_VALID
		"",;															//--X6_INIT
		"",;															//--X6_DEFPOR
		"",;															//--X6_DEFSPA
		"" } )														//--X6_DEFENG


AAdd( aSX6,	{ 	"  ",;		   								//--X6_FIL
		'MV_PRLAWB',;							  					//--X6_VAR
		"C",;											 				//--X6_TIPO
		"Prefixo do titulo para a liberacao da AWB",;	//--X6_DESCRIC
		"Prefijo de titulo para liberacion de AWB",;		//--X6_DSCSPA
		"Title prefix to release AWB",;						//--X6_DSCENG
		"",;															//--X6_DESC1
		"",;															//--X6_DSCSPA1
		"",;															//--X6_DSCENG1
		"",;															//--X6_DESC2
		"",;															//--X6_DSCSPA2
		"",;															//--X6_DSCENG2
		"",;															//--X6_CONTEUD
		"",;															//--X6_CONTSPA
		"",;															//--X6_CONTENG				
		"S",;															//--X6_PROPRI
		"N",;															//--X6_PYME
		"",;															//--X6_VALID
		"",;															//--X6_INIT
		"",;															//--X6_DEFPOR
		"",;															//--X6_DEFSPA
		"" } )														//--X6_DEFENG


AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
		'MV_PTOAWB',;															//--X6_VAR
		"N",;																		//--X6_TIPO
		"Percentual de tolerancia em relacao ao valor calcu",;	//--X6_DESCRIC
		"Porcentaje de tolerancia en relacion a valor calcu",;	//--X6_DSCSPA
		"Tolerance percentage regarding calculated AWB",;			//--X6_DSCENG
		"lado da AWB contra o valor digitado.",;						//--X6_DESC1
		"lado de la AWB contra valor digitado.",;						//--X6_DSCSPA1
		"value opposed to value entered.",;								//--X6_DSCENG1
		"",;																		//--X6_DESC2
		"",;																		//--X6_DSCSPA2
		"",;																		//--X6_DSCENG2
		"0",;																		//--X6_CONTEUD
		"0",;																		//--X6_CONTSPA
		"0",;																		//--X6_CONTENG				
		"S",;																		//--X6_PROPRI
		"N",;																		//--X6_PYME
		"",;																		//--X6_VALID
		"",;																		//--X6_INIT
		"",;																		//--X6_DEFPOR
		"",;																		//--X6_DEFSPA
		"" } )																	//--X6_DEFENG												


AAdd( aSX6,	{ 	"  ",;   													//--X6_FIL
		'MV_AWBINI',;															//--X6_VAR
		"C",;																		//--X6_TIPO
		"Data e hora inicio das operacoes dentro do padrao",;		//--X6_DESCRIC
		"Fecha y hora inicio de operaciones dentro de estan",;	//--X6_DSCSPA
		"Initial hour and date of operations according to",;		//--X6_DSCENG
		"para que os registros inseridos nao necessitem de",;		//--X6_DESC1
		"dar para que registros insertos no necesiten",;			//--X6_DSCSPA1
		"standard so that records added do not need",;				//--X6_DSCENG1
		"normatizacao. Formato e 'dd/mm/aaaa|hh:mm'",;				//--X6_DESC2
		"normatizacion. Formato es 'dd/mm/aaaa|hh:mm'",;			//--X6_DSCSPA2
		"regulation. Format is 'dd/mm/yyyy|hh:mm'",;					//--X6_DSCENG2
		DtoC(Date())+"|"+Substr(Time(), 1, 5),;						//--X6_CONTEUD
		"",;																		//--X6_CONTSPA
		"",;																		//--X6_CONTENG				
		"S",;																		//--X6_PROPRI
		"N",;																		//--X6_PYME
		"",;																		//--X6_VALID
		"",;																		//--X6_INIT
		"",;																		//--X6_DEFPOR
		"",;																		//--X6_DEFSPA
		"" } )																	//--X6_DEFENG
				
AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
		'MV_AWBDIG',;															//--X6_VAR
		"D",;																		//--X6_TIPO
		"Data do AWB que será considerado o campo",;					//--X6_DESCRIC
		"Fecha de la AWB a considerar el campo"   ,;					//--X6_DSCSPA
		"Date of the AWB to be considered the field" ,;				//--X6_DSCENG
		"DTV_DIGAWB nas pesquisas e relacionamentos do    ",;		//--X6_DESC1
		"DTV_DIGAWB en la investigación y las relaciones"  ,; 	//--X6_DSCSPA1
		"DTV_DIGAWB in research and relationships" ,;				//--X6_DSCENG1
		"sistema."                                  ,;				//--X6_DESC2
		"sistema."                                  ,;				//--X6_DSCSPA2
		"system."                                   ,;				//--X6_DSCENG2
		DtoC(Date()),;															//--X6_CONTEUD
		"",;																		//--X6_CONTSPA
		"",;																		//--X6_CONTENG				
		"S",;																		//--X6_PROPRI
		"N",;																		//--X6_PYME
		"",;																		//--X6_VALID
		"",;																		//--X6_INIT
		"",;																		//--X6_DEFPOR
		"",;																		//--X6_DEFSPA
		"" } )																	//--X6_DEFENG   
				
Return(aSX6)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Jefferson Tomaz        ³ Data ³ 08.Abr.09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao dos Helps                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuHlp()
Local aPerg := {}
Local nX    := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustando os Helps de Campos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         


PutHelp('PDD7_FILIAL',	{'Filial do Sistema.'},;
								{'Sucursal del sistema.'},;
								{'System branch.'},.F.)

PutHelp('PDD7_CODREG',	{'Codigo da regiao'},;
								{'Codigo de la Region'},;
								{'region code.'},.F.)

PutHelp('PDD7_DESREG',	{'Descricao da regiao'},;
								{'Descripcion de la region'},;
								{'region description'},.F.)

PutHelp('PDD7_ITEM'  ,	{'Item, este campo utilizamos quando temos ','vários aeroportos para mesma regiao'},;
								{'Item, este campo lo utilizamos cuando tenemos ','varios aeropuertos para la misma','region.'},;
								{'Item, this field is used when there are many','airports for the same region.'},.F.)	

PutHelp('PDD7_CODAER',	{'Codigo do Aeroporto.'},;
								{'Codigo del Aeropuerto.'},;
								{'Airport code.'},.F.)

PutHelp('PDD7_NOMAER',	{'Descricao do Aeroporto.'},;
								{'Descripcion del Aeropuerto.'},;
								{'Airport Description'},.F.)
                                            
                                            
PutHelp('PDD8_FILIAL',	{'Filial do Sistema.'},;
								{'Sucursal del sistema.'},;
								{'System branch.'},.F.)

PutHelp('PDD8_FATURA',	{'Numero da fatura da Cia Aerea.'},;
								{'Numero de la factura de la Cia Aerea.'},;
								{'Number of the airline invoice.'},.F.)

PutHelp('PDD8_CODCIA',	{'Codigo da Cia Aerea.'},;
								{'Codigo de la Cia Aerea.'},;
								{'Airline code.'},.F.)

PutHelp('PDD8_LOJCIA',{'Loja da Cia Aerea.'},;
								{'Tienda de la Cia Aerea.'},;
								{'Airline store.'},.F.)

PutHelp('PDD8_NOMCIA',	{'Nome da Cia Aerea.'},;
								{'Nombre de la Cia Aerea.'},;
								{'Name of the airline.'},.F.)

PutHelp('PDD8_DATFAT',	{'Data do Faturamento.'},;
								{'Fecha de facturacion.'},;
								{'Invoicing date.'},.F.)

PutHelp('PDD8_VALOR' ,	{'Valor do Titulo.'},;
								{'Valor del Titulo.'},;
								{'Bill value.'},.F.)	

PutHelp('PDD8_COMISS',	{'Valor da comissao paga ao agente aereo.'},;
								{'Valor de la comision paga al agente aereo.'},;
								{'Value of the commission paid to the air',' agent.'},.F.)

PutHelp('PDD8_IRRF'  ,	{'Valor do IRRF retido pela Cia Aerea.'},;
								{'Valor del IRRF retenido por la Cia Aerea.'},;
								{'Value of the IRRF withheld by the Airline', 'Company.'},.F.)	

PutHelp('PDD8_ISS'   ,	{'Valor do ISS retido pela Cia Aerea.'},;
								{'Valor del ISS retenido por la Cia Aerea.'},;
								{'Value of the ISS withheld by the Airline', 'Company.'},.F.)	

PutHelp('PDD8_DECRET',	{'Valor do desconto retroativo.'},;
								{'Valor del descuento retroactivo.'},;
								{'Retroactive Discount value'},.F.)

PutHelp('PDD8_PREFIX',	{'Prefixo do titulo.'},;
								{'Prefijo del titulo.'},;
								{'Bill prefix.'},.F.)

PutHelp('PDD8_TIPO'  ,	{'Tipo do titulo.'},;
								{'Tipo del titulo.'},;
								{'Bill type.'},.F.)	

PutHelp('PDD8_DATLIB',	{'Data da liberacao da fatura.'},;
								{'Fecha de la liberacion de la factura.'},;
								{'Date of invoice release.'},.F.)

PutHelp('PDD8_USRLIB',	{'Nome do usuario que efetuou a ','liberacao dafatura.'},;
								{'Nombre del usuario que efectuo la ','liberacion de la factura.'},;
								{'Name of the user that released the ','invoice.'},.F.)

PutHelp('PDD8_STATUS',	{'Status da fatura.'},;
								{'Estatus de la factura.'},;
								{'Invoice status'},.F.)
                                            
                                            
PutHelp('PDWW_FILIAL',	{'Filial do Sistema.'},;
								{'Sucursal del sistema.'},;
								{'System branch.'},.F.)

PutHelp('PDWW_FATURA',	{'Informe o Numero da Fatura da Cia Aerea.'},;
								{'Informe el Numero de la Factura de la Cia Aerea.'},;
								{'Enter number of the invoice for Airline Company.'},.F.)

PutHelp('PDWW_CODCIA',	{'Informe o Codigo da Cia Aerea.'},;
								{'Informe el Codigo de la Cia Aerea.'},;
								{'Enter airline company code.'},.F.)

PutHelp('PDWW_LOJCIA',	{'Informe a Loja da Cia Aerea.'},;
								{'Informe la Tienda de la Cia Aerea.'},;
								{'Enter airline company store.'},.F.)

PutHelp('PDWW_ITEM'  ,	{'Item, este campo utilizamos quando temos ','várias AWBs faltantes na mesma fatura.'},;
								{'Item, este campo lo utilizamos cuando tenemos ',' varias AWBs faltando en la misma','factura. '},;
								{'Item, this field is used when there are many ', 'AWBs missing in the same invoice.'},.F.)	

PutHelp('PDWW_NUMAWB',	{'Informe o Numero da AWB.',''},;
								{'Informe el Numero de la AWB.'},;
								{'Enter AWB number.'},.F.)

PutHelp('PDWW_DIGAWB',	{'Informe o Digito do AWB.',''},;
								{'Informe el Digito de la AWB.'},;
								{'Enter AWB Digit.'},.F.)

PutHelp('PDWW_VAWB'  ,	{'Valor da AWB faltante.'},;
								{'Valor de la AWB que falta.'},;
								{'Value of missing AWB.'},.F.)	

PutHelp('PDWW_VALFRE',  {'Informa o valor do frete do CTRC referente',' a AWB faltante.'},;
								{'Informa el valor del flete del CTRC ','referente a la AWB que falta.'},;
								{'Enter CTRC freight value concerning ','the missing AWB.'},.F.)

PutHelp('PDWW_RENTAB',	{'Valor da retanbilidade. Calculado pelo ','sistema com base no Valor da AWB / valor do ','Frete do CTRC.'},;
								{'Valor de la rentabilidad. Calculado por ','el sistema con base en el Valor de la AWB /',' valor del Flete del CTRC. '},;
								{'Profitability value. Calculated by the ','system based on value of AWB /CTRC ','freight value.'},.F.)
                                            

PutHelp('PDWX_FILIAL',	{'Filial do Sistema.'},;
								{'Sucursal del sistema.'},;
								{'System branch.'},.F.)

PutHelp('PDWX_FATURA',	{'Numero do Fatura.'},;
								{'Numero de la Factura.'},;
								{'Invoice No.'},.F.)

PutHelp('PDWX_CODCIA',	{'Codigo da Cia Aerea.'},;
								{'Codigo de la Cia. Aerea.'},;
								{'Airline code.'},.F.)

PutHelp('PDWX_LOJCIA',	{'Loja da Cia Aerea.'},;
								{'Tienda de la Cia Aerea'},;
								{'Airline store.'},.F.)	

PutHelp('PDWX_ITEM'  ,	{'Item.'},;
								{'Item.'},;
								{'Item.'},.F.)	

PutHelp('PDWX_NUMAWB',	{'Numero do AWB.'},;
								{'Numero del AWB.'},;
								{'AWB No.'},.F.)

PutHelp('PDWX_DIGAWB',	{'Digito do AWB.'},;
								{'Digito del AWB.'},;
								{'AWB Digit.'},.F.)

PutHelp('PDWX_VAWB'  ,	{'Valor da AWB. '},;
								{'Valor del AWB.'},;
								{'AWB value. '},.F.)	

PutHelp('PDWX_FATRET',	{'Numero da fatura retroativa.'},;
								{'Numero de la factura retroactiva.'},;
								{'Retroactive invoice No.'},.F.)

PutHelp('PDWX_DECRES',  {'Valor do decrescimo.'},;
								{'Valor del retroceso'},;
								{'Decrease value.'},.F.)

PutHelp('PDWX_DATDEC',	{'Data do decrescimo.'},;
								{'Fecha del retroceso.'},;
								{'Decrease date.'},.F.)
                                            
PutHelp('PDTV_FILIAL',	{'Filial do Sistema.'},;
								{'Sucursal del sistema.'},;
								{'System branch.'},.F.)

PutHelp('PDTV_BALCAO',	{'Indica se a AWB foi emitida no balcão da',' Cia Aerea. Caso positivo o numero da ','AWB será um número provisorio gerado ','automaticamente.'},;
                        {'Indica si la AWB se emitio en el mostrador',' de la Cia Aerea. En caso afirmativo, el ','numero de la AWB sera un numero provisorio ','generado automaticamente.'},;
                        {'Indicates if AWB was issued in the Airline ','balcony. If positive a temporary AWB No.',' is automatically generated.'},.F.)
                        
PutHelp('PDTV_NUMORI',	{'Numero da AWB original.'},;
								{'Numero de la AWB original.'},;
								{'Original AWB No.'},.F.) 

PutHelp('PDTV_PESORI',	{'Peso original da AWB.'},;
								{'Peso original de la AWB'},;
								{'Original AWB weight.'},.F.)

PutHelp('PDTV_PM3ORI',	{'Peso M3 original da AWB.'},;
								{'Peso M3 original de la AWB'},;
								{'Original AWB M3 weight.'},.F.)

PutHelp('PDTV_FATURA',	{'Numero da fatura a qual a AWB pertence.'},;
								{'Numero de la factura a la que pertenece ','la AWB'},;
								{'Invoice No. to which AWB belongs.'},.F.)

PutHelp('PDTV_VAWBLQ',	{'Valor da AWB sem impostos.'},;
								{'Valor de la AWB sin impuestos.'},;
								{'AWB value without taxes.'},.F.)
                                      
PutHelp('PDTV_VCALC' ,	{'Valor do frete calculado pelo sistema.'},;
								{'Valor del flete calculado por el sistema.'},;
								{'Freight value calculated by system.'},.F.)	

PutHelp('PDTV_VAWB'  ,	{'Valor da AWB.'},;
								{'Valor de la AWB.'},;
								{'AWB value.'},.F.) 

PutHelp('PDTV_RENTAB',	{'Valor da rentabilidade calculado pelo ','sistema, com base no valor da AWB x ','valor do frete.'},;
								{'Valor de la rentabilidad calculado por ','el sistema, con base en el valor de ','la AWB vs. valor del flete.'},;
								{'Profitability value calculated by system,',' based on the AWB value x freight value.'},.F.)

PutHelp('PDTV_VALFRE',	{'Valor Frete.'},;
								{'Valor del flete.'},;
								{'Freight value.'},.F.)

PutHelp('PDTV_PICM'  ,	{'Aliquota de ICMS.'},;
								{'Alicuota de ICMS.'},;
								{'ICMS rate.'},.F.)	

PutHelp('PDTV_DECRES',	{'Valor do decrescimo.'},;
								{'Valor del descuento.'},;
								{'Decrease value.'},.F.)

PutHelp('PDTV_STAFIN',	{'Status Financeiro.'},;
								{'Estatus Financiero.'},;
								{'Financial status.'},.F.)

PutHelp('PDTV_OK'    ,  {'Ok para seleção.'},;
								{'Ok para seleccion.'},;
								{'Ok for selection.'},.F.)	

PutHelp('PDTV_DTLFAT',	{'Data da liberação para faturamento'},;
								{'Fecha de liberacion para facturacion'},;
								{'Release date for invoicing'},.F.)

PutHelp('PDTV_USLFAT',	{'Nome do Usuario que liberou a AWB para ','faturamento.'},;
								{'Nombre del Usuario que libero la AWB para ','facturamiento.'},;
								{'Name of User releasing AWB for invoicing.'},.F.)

PutHelp('PDTV_DATEFE',	{'Data da efetivação'},;
								{'Fecha de la efectivacion.'},;
								{'Date of accomplishment'},.F.)

PutHelp('PDTV_HOREFE',	{'Hora da efetivação.'},;
								{'Hora de la efectivacion'},;
								{'Hour of accomplishment'},.F.)


//-- Deleta o grupo de perguntas, para que o mesmo seja criado novamente com os help´s.
Aadd(aPerg,"RTMSR23")
Aadd(aPerg,"RTMSR24") 
Aadd(aPerg,"TMA920DWX")
Aadd(aPerg,"TMA920")
Aadd(aPerg,"TMA930")

SX1->(dbSetOrder(1))
For nX := 1 To Len(aPerg)
	If SX1->(dbSeek(Padr(aPerg[nX],Len(SX1->X1_GRUPO))+"01"))
		While SX1->(!Eof()) .And. SX1->X1_GRUPO == Padr(aPerg[nX],Len(SX1->X1_GRUPO))
			RecLock("SX1",.F.)
			SX1->(dbDelete())
			SX1->(dbCommit())
			MsUnLock()
			SX1->(dbSkip())
		EndDo
	EndIf			
Next nX

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R110Des³ Autor ³ Gustavo Almeida    ³ Data ³ 18/04/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R110Des()
Local aRet := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aRet, 'TMS11R110')
AAdd( aRet, 'Melhorias do Transporte Aereo')
AAdd( aRet, AliasIndic("DT8") .And. DT8->(FieldPos("DT8_DIGAWB")) > 0) 
AAdd( aRet, 'SCTFBM / 00000017662/2010' )
AAdd( aRet, '' )

Return( aRet )

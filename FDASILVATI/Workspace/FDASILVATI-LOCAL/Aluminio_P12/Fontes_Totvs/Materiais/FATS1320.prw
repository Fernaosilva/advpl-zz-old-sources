#INCLUDE "PROTHEUS.CH"

Function Fats1320()
Local aChave		:= {}
Local oModel 		:= Nil
Local aIncons		:= {}     
Local cFilEnv		:= ""
Local nJ			:= 0
Local nOpc 		:= 3
Local aS1320	 	:= {}
Local ni			:= 0
Local nj			:= 0
Local nCMO,nCMP,nCMQ,nCRO

//Tratamento para filial de envio
cFilEnv := fTafGetFil(FWCodFil(), aIncons)

Aadd( aChave, { "C", "CMN_NOMEVE", "S1320", .T. } ) 
Aadd( aChave, { "C", "CMN_INDAPU", "1", .T. } ) 
Aadd( aChave, { "C", "CMN_PERAPU", "052014", .T. } ) 

Begin Transaction 

	//ÃšÃ„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Â¿ 
	//Â³FunÃ§Ã£o para validar se a operaÃ§Ã£o desejada pode ser realizadaÂ³ 
	//Ã€Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã™ 
	If FTafVldOpe( 'CMN', 2, @nOpc, cFilEnv, @aIncons, aChave, @oModel, 'TAFA288' ) 
		//ÃšÃ„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Â¿ 
		//Â³Quando se tratar de uma ExclusÃ£o direta, Ã© preciso apenas realizar Â³ 
		//Â³o Commit(), nÃ£o sendo necessÃ¡ria nenhuma manutenÃ§Ã£o nas informaÃ§ÃµesÂ³ 
		//Ã€Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã™
		
		aS1320 := Dados1320()	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5 
		   	oModel:LoadValue( "MODEL_CMN", "CMN_FILIAL", cFilEnv /*CMN->CMN_FILIAL*/ ) //filial da consolidadora
		   	oModel:LoadValue( 'MODEL_CMN', 'CMN_NOMEVE', "S1320" ) 
		   	oModel:LoadValue( 'MODEL_CMN', 'CMN_INDAPU', "1" )
		   	oModel:LoadValue( 'MODEL_CMN', 'CMN_PERAPU', "052014" )  
            			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//For nlI := 1 To Len( aRules )                 					
			// 	oModel:LoadValue( "MODEL_CMN", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
			//Next			        							

			// CMO
			nCMO := 1
			//cCMOPath := cInfEvento + "/infoServPrestados/ideEstabPrestador[" + AllTrim(Str(nCMO)) + "]"

			If nOpc == 4 
				For nJ := 1 to oModel:GetModel( 'MODEL_CMO' ):Length()
					oModel:GetModel( 'MODEL_CMO' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_CMO' ):DeleteLine()
				Next nJ
			EndIf 
			
			For nCMO := 1 to Len(aS1320)
				
				If nOpc == 4 .Or. nCMO > 1
					// Informa que a linha está válida para que seja incluída uma nova linha
					oModel:GetModel( "MODEL_CMO" ):LVALID := .T. 

					// Inclui uma linha a cada volta do laço
					oModel:GetModel( "MODEL_CMO" ):AddLine()
				EndIf
				
				// Grava dados no model
            	oModel:LoadValue( "MODEL_CMO", "CMO_TPINSC", "1" )
            	oModel:LoadValue( "MODEL_CMO", "CMO_INSCES", aS1320[1][2]  )

				// CMP
				nCMP := 1
				//cCMPPath := cCMOPath + "/ideContratante[" + AllTrim(Str(nCMP)) + "]"

				If nOpc == 4 //.And. oDados:XPathHasNode( cCMPPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_CMP' ):Length()
						oModel:GetModel( 'MODEL_CMP' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CMP' ):DeleteLine()
					Next nJ
				EndIf 
				
				For nCMP := 1 to Len(aS1320[nCMO][3])				
	
					If nOpc == 4 .Or. nCMP > 1
						// Informa que a linha está para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CMP" ):LVALID := .T.

						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CMP" ):AddLine()
					EndIf

            		oModel:LoadValue( "MODEL_CMP", "CMP_TPINSC", aS1320[nCMO][3][nCMP][1] )
            		oModel:LoadValue( "MODEL_CMP", "CMP_INSCCO", aS1320[nCMO][3][nCMP][2] )
            		oModel:LoadValue( "MODEL_CMP", "CMP_VLBRUT", aS1320[nCMO][3][nCMP][3] )
            		oModel:LoadValue( "MODEL_CMP", "CMP_VLSERV", aS1320[nCMO][3][nCMP][4] )
            		oModel:LoadValue( "MODEL_CMP", "CMP_BCRETE", aS1320[nCMO][3][nCMP][5] )
            		oModel:LoadValue( "MODEL_CMP", "CMP_VLRETE", aS1320[nCMO][3][nCMP][6] )
            		oModel:LoadValue( "MODEL_CMP", "CMP_VLADIC", aS1320[nCMO][3][nCMP][7] )
            		oModel:LoadValue( "MODEL_CMP", "CMP_VLNRET", aS1320[nCMO][3][nCMP][8] )
					
					// CMQ
					nCMQ := 1
					//cCMQPath := cCMPPath + "/nfsEmitidas[" + AllTrim(Str(nCMQ)) + "]"

					If nOpc == 4 
						For nJ := 1 to oModel:GetModel( 'MODEL_CMQ' ):Length()
							oModel:GetModel( 'MODEL_CMQ' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CMQ' ):DeleteLine()
						Next nJ
					EndIf 
					For nCMQ := 1 to Len(aS1320[nCMO][3][nCMP][9])					

						If nOpc == 4 .Or. nCMQ > 1
							// Informa que a linha está para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_CMQ" ):LVALID := .T.

							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_CMQ" ):AddLine()
						EndIf

						oModel:LoadValue( "MODEL_CMQ", "CMQ_SERIE", aS1320[nCMO][3][nCMP][9][nCMQ][1] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_NUMDOC",aS1320[nCMO][3][nCMP][9][nCMQ][2] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_DTEMIS",aS1320[nCMO][3][nCMP][9][nCMQ][3] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_INDOBR",aS1320[nCMO][3][nCMP][9][nCMQ][6] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_NRCNO", aS1320[nCMO][3][nCMP][9][nCMQ][7] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLBRUT",aS1320[nCMO][3][nCMP][9][nCMQ][8] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSERV",aS1320[nCMO][3][nCMP][9][nCMQ][9] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLDEDU",aS1320[nCMO][3][nCMP][9][nCMQ][10] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_BCRETE",aS1320[nCMO][3][nCMP][9][nCMQ][11] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLAPUR",aS1320[nCMO][3][nCMP][9][nCMQ][12] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSUBE",aS1320[nCMO][3][nCMP][9][nCMQ][13] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLRETE",aS1320[nCMO][3][nCMP][9][nCMQ][14] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLADIC",aS1320[nCMO][3][nCMP][9][nCMQ][15] )
						// CMRO - Itens da Nota
						nCRO := 1
						//cCROPath := cCMQPath + "/itensNfs[" + AllTrim(Str(nCRO)) + "]"
	
						If nOpc == 4 
							For nJ := 1 to oModel:GetModel( 'MODEL_CRO' ):Length()
								oModel:GetModel( 'MODEL_CRO' ):GoLine(nJ)
								oModel:GetModel( 'MODEL_CRO' ):DeleteLine()
							Next nJ
						EndIf 
						
						For nCRO := 1 To Len(aS1320[nCMO][3][nCMP][9][nCMQ][25])
							
							If nOpc == 4 .Or. nCRO > 1
								// Informa que a linha está para que seja incluída uma nova linha
								oModel:GetModel( "MODEL_CRO" ):LVALID := .T.	
								// Inclui uma linha a cada volta do laço
								oModel:GetModel( "MODEL_CRO" ):AddLine()
							EndIf
	
		            		oModel:LoadValue( "MODEL_CRO", "CRO_NRITEM", aS1320[nCMO][3][nCMP][9][nCMQ][25][nCRO][1] )
							oModel:LoadValue( "MODEL_CRO", "CRO_TPSERV", aS1320[nCMO][3][nCMP][9][nCMQ][25][nCRO][2] )  //FGetIdInt( "tpServico","", aS1320[nCMO][3][nCMP][9][nCMQ][25][nCRO][2],"",.F. )
							oModel:LoadValue( "MODEL_CRO", "CRO_VLRBRU", aS1320[nCMO][3][nCMP][9][nCMQ][25][nCRO][3] )
							oModel:LoadValue( "MODEL_CRO", "CRO_VBSRET", aS1320[nCMO][3][nCMP][9][nCMQ][25][nCRO][4] )
							
							//nCRO++
							//cCROPath := cCMQPath + "/itensNfs[" + AllTrim(Str(nCRO)) + "]"
						Next nCRO  // Fim - CRO	
						
						//oDados:XPathHasNode( cCMQPath + "/servPrestCondEspeciais" )
						If aS1320[nCMO][3][nCMP][9][nCMQ][16] >0 
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV15", aS1320[nCMO][3][nCMP][9][nCMQ][16] )
						EndIf
						If aS1320[nCMO][3][nCMP][9][nCMQ][17] >0	
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV20", aS1320[nCMO][3][nCMP][9][nCMQ][17] )
						EndIf
						If aS1320[nCMO][3][nCMP][9][nCMQ][18] >0	
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV25", aS1320[nCMO][3][nCMP][9][nCMQ][18] )
						EndIf 

						If .F. //oDados:XPathHasNode( cCMQPath + "/infoProcJudicial" )
		            		//nGetId := FGetIdInt( "tpProcesso", "nrProcesso", "J", cCMQPath + "/infoProcJudicial/nrProcJud" )

							oModel:LoadValue( "MODEL_CMQ", "CMQ_NRPROC", FTafGetVal( nGetId, "C", .T., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLNRET", FTafGetVal( cCMQPath + "/infoProcJudicial/vlrNaoRetido", "N", .F., @aIncons, .T. ) )
						EndIf 

						If .F. //oDados:XPathHasNode( cCMQPath + "/servSubempreitados" )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_CNPJSU", FTafGetVal( cCMQPath + "/servSubempreitados/cnpjSubempreiteiro", "C", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLRSUB", FTafGetVal( cCMQPath + "/servSubempreitados/vlrRetidoSubempreitada", "N", .F., @aIncons, .T. ) )
						EndIf 

						If .F. //oDados:XPathHasNode( cCMQPath + "/proprietarioCNO" )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_TPINSC", FTafGetVal( cCMQPath + "/proprietarioCNO/tpInscProprietario", "C", .F., @aIncons, .T. ) )
							oModel:LoadValue( "MODEL_CMQ", "CMQ_INSCPR", FTafGetVal( cCMQPath + "/proprietarioCNO/nrInscProprietario", "C", .F., @aIncons, .T. ) )
						EndIf 

						//nCMQ++
						//cCMQPath := cCMPPath + "/nfsEmitidas[" + AllTrim(Str(nCMQ)) + "]"
					Next nCMQ  // Fim - CMQ

					//nCMP++
					//cCMPPath := cCMOPath + "/ideContratante[" + AllTrim(Str(nCMP)) + "]"
				Next nCMP // Fim - CMP
				
				//nCMO++
				//cCMOPath := cInfEvento + "/infoServPrestados/ideEstabPrestador[" + AllTrim(Str(nCMO)) + "]"
			Next nCMO // Fim - CMO
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetiva a operacao desejada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FWFormCommit( oModel )	 
		lRet := .T.							 			   
		
		oModel:DeActivate()		         			    							
	EndIf  
End Transaction  	
Alert('Grv-1320')
Return

//*********************************************************
Static Function Dados1320()
Local cQuery		:= ""
Local cAliasQry	:= GetNextAlias()
Local aStru		:= SD2->(dbStruct())  
Local cDataIni	:= DTOS(FirstDay(dDataBase))
Local cDataFim	:= DTOS(LastDay(dDataBase))
Local nX			:= 0
Local aCFOP		:= XFUNCFRec()	//[01] - CFOPS que devem ser considerados como receita | 
										//[02] - CFOPS que NAO devem ser considerados como receita | 
										//[03] - CFOPS receitas nao operacionais 
Local aDados1320	:= {}	
//Local lConsolid := fGp23Cons()		//Verifica se consolidado ou descentralizado	
Local aEstabe		:= TiposSM0()							

cQuery += "SELECT D2_FILIAL, D2_EMISSAO, D2_CLIENTE, D2_LOJA, D2_DOC, D2_SERIE, D2_ITEM, D2_COD, D2_QUANT, D2_PRUNIT, D2_PRCVEN, D2_TOTAL, D2_VALBRUT," 
cQuery += " D2_BASEINS, D2_ALIQINS,D2_VALINS, F2_BASEINS, F2_VALINSS," 
cQuery += " D2_BASEICM, D2_VALICM, D2_PICM, D2_ICMSRET," 
cQuery += " D2_CODISS, D2_BASEISS, D2_ALIQISS, D2_VALISS, D2_ALIQSOL, D2_VALIPI," 
cQuery += " D2_BASEIRR, D2_VALIRRF," 
cQuery += " D2_TES, D2_CF, D2_TIPO, D2_NFORI, D2_SERIORI, D2_VALFRE, D2_SEGURO, D2_DESPESA," 
cQuery += " F2_VALBRUT, F2_VALMERC, F2_VALFAT, F2_VALICM, F2_BASEICM, F2_BASEISS, F2_VALISS," 
cQuery += " F2_BASEIRR, F2_VALIRRF," 
cQuery += " F2_CNO"
cQuery += " FROM "+RetSqlName( "SD2" ) + " SD2 LEFT JOIN"
cQuery += " "+RetSqlName( "SF2" ) + " ON D2_FILIAL = F2_FILIAL AND D2_SERIE = F2_SERIE AND D2_DOC = F2_DOC"
cQuery += " WHERE "
cQuery += " (D2_FILIAL = '"+ xFilial("SD2") +"') AND" 
cQuery += " (D2_TIPO IN ('N', 'C', 'I', 'P')) AND" 
cQuery += " (D2_EMISSAO BETWEEN '"+cDataIni+"' AND '"+cDataFim+"') AND" 
cQuery += " (F2_VALINSS > 0) AND" 
cQuery += " (SD2.D_E_L_E_T_ = ' ')"
cQuery += " ORDER BY D2_FILIAL, D2_CLIENTE, D2_LOJA, D2_DOC, D2_SERIE, D2_ITEM"
		
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQuery ), cAliasQry, .F., .T. )
For nX := 1 to Len(aStru)
	If aStru[nX,2] != 'C' .And. FieldPos(aStru[nX,1]) > 0 // Se existir o campo na Query
		TCSetField(cAliasQry, aStru[nX,1], aStru[nX,2],aStru[nX,3],aStru[nX,4])
	Endif
Next 

aDados1320 := Estrut1320(cAliasQry)

Return aDados1320

//*********************************************************************************************************
Static Function Estrut1320(cAliasQry)
Local aNfsEmitid
Local aNfs
Local ItensNFs
Local aPrestador := {}
Local nPos			:= 0
Local nPos2		:= 0
Local nAliqAdic	:= 0
Local lTipoServ	:= .F.
/*
aNfsEmitid[1] 	-	tpInscContratante	- ideContratante 
aNfsEmitid[2] 	-	nrInscContratante
aNfsEmitid[3]	-	nvlrBruto
aNfsEmitid[4]	-	nvlrServic
aNfsEmitid[5]	-	nvlrBaseRe
aNfsEmitid[6]	-	nvlrRetenc
aNfsEmitid[7]	-	nvlrAdicio
aNfsEmitid[8]	-	nvlrNaoRet

aNfsEmitid[9] -	aNotas
			[1]	- serie				- nfsEmitidas	
			[2] - numDoc				- nfsEmitidas
			[3] - dtEmissao			- nfsEmitidas
			[4] - dtPagtoNF			- nfsEmitidas
			[5] - tpServico			- nfsEmitidas
			[6] - IndObra				- nfsEmitidas
			[7] - nrCno				- nfsEmitidas
			[8] - vlrBruto			- nfsEmitidas
			[9] - vlrServ				- nfsEmitidas
			[10] - VlrDeduc			- nfsEmitidas
			[11] - VlrBaseRet			- nfsEmitidas
			[12] - VlrRetApur			- nfsEmitidas
			[13] - vlrRetSubemprei	- nfsEmitidas
			[14] - vlrRetenc			- nfsEmitidas
			[15] - vlrAdicional		- nfsEmitidas
			[16] - vlrSevicos15		- 	servPrestCondEspeciais
			[17] - vlrSevicos20		- 	servPrestCondEspeciais
			[18] - vlrSevicos25		- 	servPrestCondEspeciais 
			[19] - nrProcJud 			-		infoProcJudicial
			[20] - vlrNaoRetido 		-		infoProcJudicial
			[21] - cnpjSubEmpreiteiro		- ServSubEmpreitados
			[22] - vlrRetSubEmpreiteiada	- ServSubEmpreitados
			[23] - tpInscproprietario		- 	proprietarioCNO
			[24] - nrInscproprietario		- 	proprietarioCNO	
			[25] - ItensNFs
					[1] - nrItem
					[2] - tpServico
					[3] - vlrBruto
					[4] - vlrBaseRet
			
*/
aNfsEmitid := {}

aNfs := Array(25)
ZerarNF(aNfs)


DbSelectArea("SB5")
SB5->(DbSetOrder(1))
		
While !((cAliasQry)->(Eof()))	
		ZerarNF(aNfs)
		lTipoServ:= .F.
		If SB5->(MsSeek(xFilial("SB5")+(cAliasQry)->D2_COD))
			lTipoServ := .T.
		EndIf
		 
		DbSelectArea("SA1")
		SA1->(DbSetOrder(1))
		SA1->(MsSeek(xFilial("SA1")+(cAliasQry)->D2_CLIENTE+(cAliasQry)->D2_LOJA)) 
		If !Empty(SA1->A1_CGC) .And. lTipoServ		
		
			aNfs[1]:= (cAliasQry)->D2_SERIE
			aNfs[2]:= (cAliasQry)->D2_DOC
			aNfs[3]:= (cAliasQry)->D2_EMISSAO
			aNfs[4]:= ""//If ((cAliasQry)->E1_SALDO==0, (cAliasQry)->E1_BAIXA, "")
			aNfs[5]:= SB5->B5_TPESOC//Posicione('SB5',1,xFilial("SB5")+(cAliasQry)->D2_COD,"B5_TPESOC")
			If !Empty((cAliasQry)->F2_CNO)
				SON->(DbSetOrder(1))
				SON->(dbSeek( xFilial("SON") + (cAliasQry)->F2_CNO))
				aNfs[6]:= SON->ON_IDOBRA		
				aNfs[7]:= "" //se  ON_IDOBRA=0
				If SON->ON_IDOBRA=="3" 		//SubEmpreitada
					aNfs[7]:= SON->ON_CNO //Propriet.CNO 
					//aNfs[13]	:= 0				//vlrRetencaoSubempreitada
					//aNfs[14]	:= 0			 	//vlrRetencao
					aNfs[21]:= ""//
					aNfs[22]:= (cAliasQry)->F2_VALINSS 
					aNfs[23]:= SON->ON_TIPO
					aNfs[24]:= SON->ON_CGC
				Else 
					Do	Case
						Case 	SON->ON_IDOBRA=="2" //Empreit.Parcial
								aNfs[7]:= ""	//Contratante-ideContratante
						Case 	SON->ON_IDOBRA=="1" //Empreit.Total
								aNfs[7]:= ""	//Pestador-ideEstabPrestador
					EndCase
	
				Endif
				
			Else
				aNfs[6]:= "0"	
				aNfs[7]:= ""	
				aNfs[12]:= 0 
				aNfs[13]:= 0//(cAliasQry)->F2_VALINSS   
				aNfs[18]:= 0
				aNfs[19]:= 0
				aNfs[20]:= ""
				aNfs[21]:= 0
			Endif 
			
			aNfs[8]	:= 	(cAliasQry)->F2_VALBRUT									//vlrBruto
			aNfs[9]	:=	(cAliasQry)->F2_BASEINS									//vlrServicos
			//aNfs[10]	:= (cAliasQry)->F2_VALDEDU									//vlrDeduçoes
			aNfs[11]	:= (cAliasQry)->F2_BASEINS //- (cAliasQry)->F2_VALDEDU	//vlrBaseRetencao (vlrServicos-vlrDeduçoes)
			aNfs[12]	:= (cAliasQry)->F2_VALINSS 									//vlrRetencaoApurada
			
				IIF(aNfs[11]<>aNfs[9]-aNfs[10],ALERT('DIFERENÇA'),)//remover
						
			//ServPrestadosCondEspeciais
			SED->(DbSetOrder(1))
			SED->(dbSeek( xFilial("SED") + SA1->A1_NATUREZ))
			If SED->ED_PERCINS < 11
				aNfs[20]	:= (F2_VALINSS*(11 - D2_ALIQINS))/100  				//vlrNaoRetido
			EndIf
	       If SED->ED_TPAPOS $ " |1"  //Normal
				nAliqAdic := 0	       					
				aNfs[15]+= 0
				aNfs[16]:= 0
				aNfs[17]:= 0
				aNfs[18]:= 0		
			Else 
							  
				Do	Case 
					Case 	SED->ED_TPAPOS $ "2"	//> 15 anos
						nAliqAdic := 4
						aNfs[15]:= (cAliasQry)->F2_VALINSS-((cAliasQry)->F2_BASEINS*11/100)
						aNfs[16]:= (cAliasQry)->F2_BASEINS 
						aNfs[17]:= 0
						aNfs[18]:= 0
						
					Case 	SED->ED_TPAPOS $ "3"	//> 20 anos
						nAliqAdic := 3
						aNfs[15]:= (cAliasQry)->F2_VALINSS-((cAliasQry)->F2_BASEINS*11/100)
						aNfs[16]:= 0
						aNfs[17]:= (cAliasQry)->F2_BASEINS
						aNfs[18]:= 0
					Case 	SED->ED_TPAPOS $ "4"	//> 25 anos
						nAliqAdic := 2
						aNfs[15]:= (cAliasQry)->F2_VALINSS-((cAliasQry)->F2_BASEINS*11/100)
						aNfs[16]:= 0
						aNfs[17]:= 0
						aNfs[18]:= (cAliasQry)->F2_BASEINS
				EndCase
			Endif
	
			nPos:= Ascan(aNfsEmitid, {|x| x[2]= SA1->A1_CGC})		
			If nPos == 0
		 		AADD(aNfsEmitid,{;
							If(SA1->A1_PESSOA=="J", "1", "2"),;//tpInscContratante-1
							SA1->A1_CGC,;							//nrInscContratante-2
							(cAliasQry)->F2_VALBRUT,;			//nvlrBruto-3
							(cAliasQry)->F2_BASEINS,;			//nvlrServic-4
							(cAliasQry)->F2_BASEINS,; 			//nvlrBaseRet-5
							(cAliasQry)->F2_VALINSS,; 			//nvlrRetenc-6
							aNfs[15],; 							//nvlrAdicio-7
							0,; 									//nvlrNaoRet-8
					   		{aClone(aNfs)}})
					   		Aadd(aNfsEmitid[len(aNfsEmitid)][9][1][25],{(cAliasQry)->D2_ITEM,aNfs[5],(cAliasQry)->D2_VALBRUT,(cAliasQry)->D2_BASEINS})  
			Else	
			
				
				nPos2 := Ascan(aNfsEmitid[nPos][9], {|x| x[1]= (cAliasQry)->D2_SERIE .AND. x[2]= (cAliasQry)->D2_DOC})
				If nPos2 == 0
					aNfsEmitid[nPos,3]+= (cAliasQry)->F2_VALBRUT //nvlrBruto-3
					aNfsEmitid[nPos,4]+= (cAliasQry)->F2_BASEINS //nvlrServic-4
					aNfsEmitid[nPos,5]+= (cAliasQry)->F2_BASEINS //nvlrBaseRet-5
					aNfsEmitid[nPos,6]+= (cAliasQry)->F2_VALINSS //nvlrRetenc-6
					aNfsEmitid[nPos,7]+= aNfs[15] 					//nvlrAdicio-7
					aNfsEmitid[nPos,8]+= 0 							//nvlrNaoRet-8
					
	   		    	Aadd(aNfsEmitid[nPos][9],aClone(aNfs))
	   		    	Aadd(aNfsEmitid[nPos][9][len(aNfsEmitid[nPos][9])][25],{(cAliasQry)->D2_ITEM,aNfs[5],(cAliasQry)->D2_VALBRUT,(cAliasQry)->D2_BASEINS})    		    	
	   		    Else
	   		    	Aadd(aNfsEmitid[nPos][9][nPos2][25],{(cAliasQry)->D2_ITEM,aNfs[5],(cAliasQry)->D2_VALBRUT,(cAliasQry)->D2_BASEINS})
	   		    EndIf 	
	    
		    Endif
		EndIf
		(cAliasQry)->(dbSkip())
Enddo

Aadd(aPrestador,{1,SM0->M0_CGC,aNfsEmitid})

Return aPrestador

//*********************
Static Function ZerarNF(aNfs) 

aNfs[1]:= ""
aNfs[2]:= ""
aNfs[3]:= ""
aNfs[4]:= ""
aNfs[5]:= ""
aNfs[6]:= ""
aNfs[7]:= ""
aNfs[8]:= 0
aNfs[9]:= 0
aNfs[10]:= 0
aNfs[11]:= 0
aNfs[12]:= 0
aNfs[13]:= 0
aNfs[14]:= 0
aNfs[15]:= 0
aNfs[16]:= 0
aNfs[17]:= 0
aNfs[18]:= 0
aNfs[19]:= ""
aNfs[20]:= 0
aNfs[21]:= ""
aNfs[22]:= 0
aNfs[23]:= ""
aNfs[24]:= ""
aNfs[25]:={}

Return

//***********************************************************************
Static Function TiposSM0()
Local aArea			:= GetArea()
Local aAreaSM0		:= SM0->(GetArea())
Local aEstabele		:= {}
Local cCNPJ			:= ""
Local cFilialLot	:= ""
Local cTipo			:= ""

// Preenche um array com as filiais
DbSelectArea("SM0")
SM0->(DbGoTop())
While SM0->(!EOF())
	cCNPJ	:= ""
	cTipo	:= ""
	cFilialLot := SM0->M0_CODFIL
	If SM0->M0_TPINSC == 1 	//CEI
		cCNPJ:= SM0->M0_CEI
		cTipo:= "4"
	ElseIf SM0->M0_TPINSC == 2 //CNPJ
		cCNPJ:= SM0->M0_CGC
		cTipo:= "1"
	ElseIf SM0->M0_TPINSC ==3 //CPF
		cCNPJ:= SM0->M0_CGC
		cTipo:= "2"
	EndIf
	
	Aadd(aEstabele, {ALLTRIM(cFilialLot),; 
					cCNPJ,;
					cTipo})
	SM0->(dbSkip())
EndDo	
RestArea(aAreaSM0)
RestArea(aArea)
Return(aEstabele)








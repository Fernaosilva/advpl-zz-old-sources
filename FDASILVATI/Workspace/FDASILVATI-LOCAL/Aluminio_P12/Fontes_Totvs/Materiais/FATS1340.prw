#INCLUDE "PROTHEUS.CH"

Function Fats1340()
Local aChave		:= {}
Local oModel 		:= Nil
Local aIncons		:= {}     
Local cFilEnv		:= ""
Local nJ			:= 0
Local nOpc 		:= 3
Local aS1340	 	:= {}
Local ni			:= 0
Local nj			:= 0
Local nCMO,nCMP,nCMQ,nCRO

//Tratamento para filial de envio
cFilEnv := fTafGetFil(FWCodFil(), aIncons)

Aadd( aChave, { "C", "CMN_NOMEVE", "S1340", .T. } ) 
Aadd( aChave, { "C", "CMN_INDAPU", "1", .T. } ) 
Aadd( aChave, { "C", "CMN_PERAPU", "052014", .T. } ) 

Begin Transaction 

	//ÃšÃ„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Â¿ 
	//Â³FunÃ§Ã£o para validar se a operaÃ§Ã£o desejada pode ser realizadaÂ³ 
	//Ã€Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã™ 
	If FTafVldOpe( 'CMN', 2, @nOpc, cFilEnv, @aIncons, aChave, @oModel, 'TAFA290' ) 
		//ÃšÃ„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Â¿ 
		//Â³Quando se tratar de uma ExclusÃ£o direta, Ã© preciso apenas realizar Â³ 
		//Â³o Commit(), nÃ£o sendo necessÃ¡ria nenhuma manutenÃ§Ã£o nas informaÃ§ÃµesÂ³ 
		//Ã€Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã„Ã™
		
		aS1340 := Dados1340()	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5 
		   	oModel:LoadValue( "MODEL_CMN", "CMN_FILIAL", cFilEnv /*CMN->CMN_FILIAL*/ ) //filial da consolidadora
		   	oModel:LoadValue( 'MODEL_CMN', 'CMN_NOMEVE', "S1340" ) 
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
			
			For nCMO := 1 to Len(aS1340)
				
				If nOpc == 4 .Or. nCMO > 1
					// Informa que a linha está válida para que seja incluída uma nova linha
					oModel:GetModel( "MODEL_CMO" ):LVALID := .T. 

					// Inclui uma linha a cada volta do laço
					oModel:GetModel( "MODEL_CMO" ):AddLine()
				EndIf
				
				// Grava dados no model
            	oModel:LoadValue( "MODEL_CMO", "CMO_TPINSC", "1" )
            	oModel:LoadValue( "MODEL_CMO", "CMO_INSCES", aS1340[1][2]  )

				// CMP
				nCMP := 1
				//cCMPPath := cCMOPath + "/ideContratante[" + AllTrim(Str(nCMP)) + "]"

				If nOpc == 4 //.And. oDados:XPathHasNode( cCMPPath )
					For nJ := 1 to oModel:GetModel( 'MODEL_CMP' ):Length()
						oModel:GetModel( 'MODEL_CMP' ):GoLine(nJ)
						oModel:GetModel( 'MODEL_CMP' ):DeleteLine()
					Next nJ
				EndIf 
				
				For nCMP := 1 to Len(aS1340[nCMO][3])				
	
					If nOpc == 4 .Or. nCMP > 1
						// Informa que a linha está para que seja incluída uma nova linha
						oModel:GetModel( "MODEL_CMP" ):LVALID := .T.

						// Inclui uma linha a cada volta do laço
						oModel:GetModel( "MODEL_CMP" ):AddLine()
					EndIf

            		oModel:LoadValue( "MODEL_CMP", "CMP_TPINSC", aS1340[nCMO][3][nCMP][1] )
            		oModel:LoadValue( "MODEL_CMP", "CMP_INSCCO", aS1340[nCMO][3][nCMP][2] )
            		oModel:LoadValue( "MODEL_CMP", "CMP_VLBRUT", aS1340[nCMO][3][nCMP][3] )
            		oModel:LoadValue( "MODEL_CMP", "CMP_BCCOOP", aS1340[nCMO][3][nCMP][4] )
        					
					// CMQ
					nCMQ := 1
					//cCMQPath := cCMPPath + "/nfsEmitidas[" + AllTrim(Str(nCMQ)) + "]"

					If nOpc == 4 
						For nJ := 1 to oModel:GetModel( 'MODEL_CMQ' ):Length()
							oModel:GetModel( 'MODEL_CMQ' ):GoLine(nJ)
							oModel:GetModel( 'MODEL_CMQ' ):DeleteLine()
						Next nJ
					EndIf 
					For nCMQ := 1 to Len(aS1340[nCMO][3][nCMP][5])					

						If nOpc == 4 .Or. nCMQ > 1
							// Informa que a linha está para que seja incluída uma nova linha
							oModel:GetModel( "MODEL_CMQ" ):LVALID := .T.

							// Inclui uma linha a cada volta do laço
							oModel:GetModel( "MODEL_CMQ" ):AddLine()
						EndIf

						oModel:LoadValue( "MODEL_CMQ", "CMQ_SERIE", aS1340[nCMO][3][nCMP][5][nCMQ][1] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_NUMDOC",aS1340[nCMO][3][nCMP][5][nCMQ][2] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_DTEMIS",aS1340[nCMO][3][nCMP][5][nCMQ][3] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_INDOBR",aS1340[nCMO][3][nCMP][5][nCMQ][5] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_NRCNO", aS1340[nCMO][3][nCMP][5][nCMQ][6] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLBRUT",aS1340[nCMO][3][nCMP][5][nCMQ][7] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLMATE",aS1340[nCMO][3][nCMP][5][nCMQ][8] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSERV",aS1340[nCMO][3][nCMP][5][nCMQ][9] )
						oModel:LoadValue( "MODEL_CMQ", "CMQ_VLDEDU",aS1340[nCMO][3][nCMP][5][nCMQ][10] )						
						oModel:LoadValue( "MODEL_CMQ", "CMQ_BCCOOP",aS1340[nCMO][3][nCMP][5][nCMQ][11] )

						// CMRO - Itens da Nota
						nCRO := 1
						//cCROPath := cCMQPath + "/itensNfs[" + AllTrim(Str(nCRO)) + "]"
								
						//oDados:XPathHasNode( cCMQPath + "/servPrestCondEspeciais" )
						If aS1340[nCMO][3][nCMP][5][nCMQ][12] >0 
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV15", aS1340[nCMO][3][nCMP][5][nCMQ][12] )
						EndIf
						If aS1340[nCMO][3][nCMP][5][nCMQ][13] >0	
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV20", aS1340[nCMO][3][nCMP][5][nCMQ][13] )
						EndIf
						If aS1340[nCMO][3][nCMP][5][nCMQ][14] >0	
							oModel:LoadValue( "MODEL_CMQ", "CMQ_VLSV25", aS1340[nCMO][3][nCMP][5][nCMQ][14] )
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
Alert('Grv-1340')
Return

//*********************************************************
Static Function Dados1340()
Local cQuery		:= ""
Local cAliasQry	:= GetNextAlias()
Local aStru		:= SD2->(dbStruct())  
Local cDataIni	:= DTOS(FirstDay(dDataBase))
Local cDataFim	:= DTOS(LastDay(dDataBase))
Local nX			:= 0
Local aCFOP		:= XFUNCFRec()	//[01] - CFOPS que devem ser considerados como receita | 
										//[02] - CFOPS que NAO devem ser considerados como receita | 
										//[03] - CFOPS receitas nao operacionais 
Local aDados1340	:= {}	
//Local lConsolid := fGp23Cons()		//Verifica se consolidado ou descentralizado								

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

aDados1340 := Estrut1340(cAliasQry)

Return aDados1340

//*********************************************************************************************************
Static Function Estrut1340(cAliasQry)
Local aNfsEmitid
Local aNfs
Local ItensNFs
Local aPrestador := {}
Local nPos			:= 0
Local nPos2		:= 0
Local nAliqAdic	:= 0
/*
aNfsEmitid[1] 	-	tpInscContratante	- ideContratante 
aNfsEmitid[2] 	-	nrInscContratante
aNfsEmitid[3]	-	nvlrBruto
aNfsEmitid[4]	-	nvlrBaseCoop

aNfsEmitid[5] -	aNotas
			[1]	- serie				- nfsEmitidas	
			[2] - numDoc				- nfsEmitidas
			[3] - dtEmissao			- nfsEmitidas
			[4] - dtPagtoNF			- nfsEmitidas
			[5] - IndObra				- nfsEmitidas
			[6] - nrCno				- nfsEmitidas
			[7] - vlrBruto			- nfsEmitidas
			[8] - vlMate				- nfsEmitidas
			[9] - VlrServ				- nfsEmitidas
			[10] - VlrDedu			- nfsEmitidas
			[11] - VlrBaseCoop		- nfsEmitidas
			[12] - vlrSevicos15		- 	servPrestCondEspeciais
			[13] - vlrSevicos20		- 	servPrestCondEspeciais
			[14] - vlrSevicos25		- 	servPrestCondEspeciais 
			[15] - tpInscproprietario		- 	proprietarioCNO
			[16] - nrInscproprietario		- 	proprietarioCNO	
			
*/
aNfsEmitid := {}

aNfs := Array(16)

ZerarNF(aNfs)

While !((cAliasQry)->(Eof()))	
		ZerarNF(aNfs)
		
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
			
			If !Empty((cAliasQry)->F2_CNO)
				SNO->(DbSetOrder(1))
				SNO->(dbSeek( xFilial("SON") + (cAliasQry)->F2_CNO))
				aNfs[5]:= SON->ON_IDOBRA		
				aNfs[6]:= SON->ON_CNO  
				If SON->ON_IDOBRA=="3" 		//SubEmpreitada
					aNfs[15]:= SON->ON_TIPO
					aNfs[16]:= SON->ON_CGC
				Else
					aNfs[15]:= SON->ON_TIPO
					aNfs[16]:= SON->ON_CGC
				Endif
				
			Else
				aNfs[5]:= "0"	
				aNfs[6]:= ""
				aNfs[15]:= ""
				aNfs[16]:= ""	
			Endif 
			
			aNfs[7]	:= 	(cAliasQry)->F2_VALBRUT						//vlrBruto
			aNfs[8]	:=	0												//vlrMateEquip
			aNfs[9]	:= (cAliasQry)->F2_VALINSS						//vlrSErvicos
			aNfs[10]	:= 0 //(cAliasQry)->F2_VALDEDU					//vlrDeduçoes
			aNfs[11]	:= (cAliasQry)->F2_BASEINS 						//vlrBaseCoope

			
						//IIF(aNfs[7]<>aNfs[8]+aNfs[9],ALERT('DIFERENÇA'),) //remover
			//ServPrestadosCondEspeciais
			SED->(DbSetOrder(1))
			SED->(dbSeek( xFilial("SED") + SA1->A1_NATUREZ))
	       If SED->ED_TPAPOS $ " |1"  //Normal
				nAliqAdic := 0   							
				aNfs[12]:= 0
				aNfs[13]:= 0
				aNfs[14]:= 0		
			Else 
								  
				Do	Case 
					Case 	SED->ED_TPAPOS $ "2"	//> 15 anos
						nAliqAdic := 4						
						aNfs[12]:= ((cAliasQry)->F2_BASEINS*(nAliqAdic+(SED->ED_PERCINS-0,11))/100)-(cAliasQry)->F2_VALINSS
						aNfs[13]:= 0
						aNfs[14]:= 0
						
					Case 	SED->ED_TPAPOS $ "3"	//> 20 anos
						nAliqAdic := 3						
						aNfs[12]:= 0
						aNfs[13]:= ((cAliasQry)->F2_BASEINS*(nAliqAdic+(SED->ED_PERCINS-0,11))/100)-(cAliasQry)->F2_VALINSS
						aNfs[14]:= 0
					Case 	SED->ED_TPAPOS $ "4"	//> 25 anos
						nAliqAdic := 2						
						aNfs[12]:= 0
						aNfs[13]:= 0
						aNfs[14]:= ((cAliasQry)->F2_BASEINS*(nAliqAdic+(SED->ED_PERCINS-0,11))/100)-(cAliasQry)->F2_VALINSS
				EndCase
			Endif
	
			nPos:= Ascan(aNfsEmitid, {|x| x[2]= SA1->A1_CGC})		
			If nPos == 0
		 		AADD(aNfsEmitid,{;
							If(SA1->A1_PESSOA=="J", "1", "2"),;		//tpInscContratante-1
							SA1->A1_CGC,;							//nrInscContratante-2
							(cAliasQry)->F2_VALBRUT,;		//nvlrBruto-3
							(cAliasQry)->F2_BASEINS,;		//nvlrBaseCoop-4
					   		{aClone(aNfs)}})					   		 
			Else	
						
				nPos2 := Ascan(aNfsEmitid[nPos][5], {|x| x[1]= (cAliasQry)->D2_SERIE .AND. x[2]= (cAliasQry)->D2_DOC})
				If nPos2 == 0
	   		    	Aadd(aNfsEmitid[nPos][5],aClone(aNfs))
	   		    	aNfsEmitid[nPos,3]+= (cAliasQry)->F2_VALBRUT //nvlrBruto-3
					aNfsEmitid[nPos,4]+= (cAliasQry)->F2_BASEINS //nvlrBaseCoop-4	
	   		    	   		    	
				EndIf
		    Endif
		EndIf
		(cAliasQry)->(dbSkip())
Enddo

Aadd(aPrestador,{1,SM0->M0_CGC,aNfsEmitid})

Return aPrestador

//*************************************
Static Function ZerarNF(aNfs) 

aNfs[1]:= ""
aNfs[2]:= ""
aNfs[3]:= ""
aNfs[4]:= ""
aNfs[5]:= ""
aNfs[6]:= ""
aNfs[7]:= 0
aNfs[8]:= 0
aNfs[9]:= 0
aNfs[10]:= 0
aNfs[11]:= 0
aNfs[12]:= 0
aNfs[13]:= 0
aNfs[14]:= 0
aNfs[15]:= ""
aNfs[16]:= ""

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








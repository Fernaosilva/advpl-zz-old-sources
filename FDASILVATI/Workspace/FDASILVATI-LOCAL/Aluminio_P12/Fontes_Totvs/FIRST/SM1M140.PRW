#Include "Protheus.ch" 
#Include "Sdic.ch"
#Include "SM1M140.ch"  
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1M140  ³ Autor ³ Rafael O. de Almeida  ³ Data ³ 14.10.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao de títulos para geração do CNAB.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Financeiro.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Sm1M140()

Local aAreaOld	:= GetArea()
Local aCpos		:= {}
Local aParam	:= {}    
Local aNaoUsado	:= {}                        
Local cMarca	:= ""
Local cNomPerg	:= "SM1M140"+AllTrim(xFilial())  
Local cTpTitulo	:= ""  
Local cTitIni	:= CriaVar("SE1","E1_NUM")    
Local cTitFin	:= CriaVar("SE1","E1_NUM")
Local dEmiIni	:= Stod("")
Local dEmiFin	:= Stod("")
Local dVenIni	:= Stod("")
Local dVenFin	:= Stod("")
Local lContinua := .T.
Local nClose	:= 0
Local nOpca		:= 0
Local nRadio	:= 1
Local nXi		:= 1
Local oDlg
Local oGroup
Local oRadio           
Local nOpcx		:= 2
Local cSetFilter:= ""	
Local cContrato := ""
Local cNumBor 	:= ""
Local cBord     := ""
Local cImpBol   := ""
Local nBolPorPag:= 1
Local aImpBol   := {}   
Local lCobDesc  := .F.  //Indica que será gerado borderô de cobrança descontada
Local cHistorico:= ""
Local dDataMov  := dDatabase()
Local nValCred  := 0
Local nValTotCD := 0
Local lAchou   := .F.


Private	lGerBord:= .F.
Private aSize	:= {}
Private cFiltro	:= ""
Private cMarc	:= GetMark(,"SE1","E1_MARCA")

Private cNomArq	:= ""
Private	lInverte:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega valores default para a tela de parametros             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aParam,{1,"Título De:"		,cTitIni,"@!",,"",,60,.F.})
aadd(aParam,{1,"Título Até:"	,cTitFin,"@!",,"",,60,.T.})
aadd(aParam,{1,"Emissão De:"	,dEmiIni,"",,"",,60,.T.})
aadd(aParam,{1,"Emissão Até:"	,dEmiFin,"",,"",,60,.T.})
aadd(aParam,{1,"Vencimento De:"	,dVenIni,"",,"",,60,.T.})
aadd(aParam,{1,"Vencimento Até:",dVenFin,"",,"",,60,.T.})
aadd(aParam,{3,"Contas"			,nRadio	,{"Receber","Pagar"},40,,.T.})
aadd(aParam,{2,"Gera Bordero"   ,cBord  ,{"Sim","Não"},30,,.T.})
aadd(aParam,{2,"Imprime Boleto" ,cImpBol,{"Não","Sim"},45,,.T.})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a tela de parametros                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ParamBox(aParam,"Manutenção CNAB",,,,,,,,cNomPerg,.T.,.T.)
	Return Nil
EndIf                                          

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva os parametros.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ParamSave(cNomPerg,aParam,"1")

aParam[01][03] := ParamLoad(cNomPerg,aParam,1,aParam[01][03]) 
aParam[02][03] := ParamLoad(cNomPerg,aParam,2,aParam[02][03])
aParam[03][03] := ParamLoad(cNomPerg,aParam,3,aParam[03][03])
aParam[04][03] := ParamLoad(cNomPerg,aParam,4,aParam[04][03])
aParam[05][03] := ParamLoad(cNomPerg,aParam,5,aParam[05][03])
aParam[06][03] := ParamLoad(cNomPerg,aParam,6,aParam[06][03])
aParam[07][03] := ParamLoad(cNomPerg,aParam,7,aParam[07][03])
aParam[08][03] := ParamLoad(cNomPerg,aParam,8,aParam[08][03])
aParam[09][03] := ParamLoad(cNomPerg,aParam,9,aParam[09][03])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transfere os valores escolhidos nos paramentros para as       ³
//³variaveis usadas no programa.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitIni	:= aParam[01][03]   
cTitFin	:= aParam[02][03]
dEmiIni	:= aParam[03][03]
dEmiFin	:= aParam[04][03]
dVenIni	:= aParam[05][03]
dVenFin	:= aParam[06][03]
nRadio	:= aParam[07][03]
cBord	:= aParam[08][03]
cImpBol	:= aParam[09][03]

If nRadio == 1  
	M->E1_NUMBCO := ""
	cSetFilter:= SE1->(DBFILTER())     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posicionamentos da telas                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize 		:= MsAdvSize()                                              
	aObjects 	:= {}
	AAdd(aObjects,{120,110,.T.,.T.})
	AAdd(aObjects,{185,110,.T.,.T.})//120255
		
	aInfo		:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
	aPosObj	:= MsObjSize(aInfo,aObjects)
	
	aPosGet 	:= MsObjGetPos(aSize[3]-aSize[1],310,;
								{{5,70,160,205,295}},;
								{6,34,200,215})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega array com os campos que não serão exibidos no        ³
	//³ cabeçalho.                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE1")
	lTela := (aSize[3]<570) .and. IsPlugin() //Verifica se o programa foi iniciado pelo SmartClient ActiveX
	For nXi := 1 TO FCount()
		If	(FieldName(nXi) $ "E1_BANCO|E1_AGENCIA|E1_CONTA|E1_CONTRA") .Or.;
			(FieldDic(FieldName(nXi),SD_FFOLDER,"SE1") == 2 .And.;
			!(FieldName(nXi) $"E1_NUMBCO|E1_SEUNUM"))
			Loop		  
		EndIf   
		 aAdd(aNaoUsado,FieldDic(FieldName(nXi),SD_FFIELD,"SE1"))
	Next		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtro para os títulos a receber.			     		     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "SE1" )
	cFiltro := 'E1_FILIAL == "'+xFilial("SE1")+'" .And.'
	cFiltro += 'E1_NUM >= "'+cTitIni+'" .And. E1_NUM <= "'+cTitFin+'" .And. '
	cFiltro += 'DtoS(E1_EMISSAO) >= "'+DtoS(dEmiIni)+'" .And. DtoS(E1_EMISSAO) <= "'+DtoS(dEmiFin)+'" .And.'
	cFiltro += 'DtoS(E1_VENCTO) >= "'+DtoS(dVenIni)+'" .And. DtoS(E1_VENCTO) <= "'+DtoS(dVenFin)+'".And.'
	cFiltro += 'E1_CNAB <> "1" .And. E1_SALDO > 0 .And.'
	cFiltro += 'E1_STATUS <> "B".And. '  
	cFiltro += 'E1_TIPO $ "0123456789" '
	dbSetFilter({|| &cFiltro },cFiltro)  
	dbSetOrder(1)
	dbGoTop()             
	If SE1->(Eof())		
		MsgStop("Nenhum título encontrado!") 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura a apresentação do MBrowse                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		dbSelectArea("SE1")
		DbClearFilter()
		dbGoTop()		
		Return Nil
	EndIf 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Prepara o arquivo de trabalho para o MsSelect.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	M140Trb("SE1",@aCpos,@cMarca)	
	
	Define MsDialog oDlg Title "Manutenção de Títulos a receber." From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd Pixel   
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ MsMGet contas a Receber .                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],(IIF (lTela,aPosObj[1,3]/2,aPosObj[1,3])),aPosObj[1,4],"SE1",3,aNaoUsado,,.F.,oDlg,.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ MsSelect contas a Receber.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	oMark:= MsSelect():New("TRB","TRB_OK",,aCpos,/*@lInverte*/,@cMarca,{IIF(lTela,aPosObj[1,3]/2,aPosObj[1,3]),aPosObj[1,2],aPosObj[2,3],aPosObj[2,4]},,,,{||Inverte(cMarca)})
		oMark:bAval := { || GrvMark(cMarca,@lInverte)} 
		//oMark:bMark := { || GrvMark(cMarca,@lInverte)} 
		oMark:oBrowse:lhasMark := .T.
		//oMark:oBrowse:lCanAllmark := .T.
		//oMark:oBrowse:bAllMark := {||Inverte(cMarca)}
		//oMark:bAllMark := {||Inverte(cMarca)}
		//oMark:oBrowse:bLDblClick := {||GrvMark(cMarca,@lInverte)}
	    oMark:oBrowse:Refresh(.T.)     

	Activate MsDialog oDlg On Init (EnchoiceBar(oDlg,{|| Iif(M140Ok(nRadio),nOpca := 1,nOpca := 2),Iif(nOpca == 1,oDlg:End(),nOpca := 2)},{||nOpca := 2,oDlg:End()},,)) Center
	
	If cBord == "Sim"
		lGerBord := .T.
	Else
		lGerBord := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os títulos com os dados para o CNAB.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
	If nOpca == 1
		dbSelectArea("SE1")                           
		dbSetOrder(1)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os títulos selecionados.                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
		dbSelectArea("TRB")
		dbGoTop()
		
		//Se for Situação de cobrança de cobrança descontada
		If Posicione("SEO",,M->E1_SITUACA,"EO_DESCONT")=="1" .And. lGerBord
			lCobDesc := .T.
			nValTotCD := CalcTotCD()
			lGerBord :=GetDadoCob(M->E1_BANCO,M->E1_AGENCIA,M->E1_CONTA,M->E1_CONTRA,@cHistorico,@dDataMov,@nValCred,nValTotCD,.T.)
		EndIf	
		
		If lGerBord
			cNumBor := Soma1( Pad( GetMV( "MV_NUMBORP" ),Len( SE1->E1_NUMBOR ) ),Len( SE1->E1_NUMBOR ) )
		EndIf
				
		While TRB->(!Eof())
			If !Empty(TRB->TRB_OK)
				lAchou = .T.
				dbSelectArea("SE1")
				dbSeek(xFilial("SE1")+TRB->TRB_NUM+TRB->TRB_PARCELA+TRB->TRB_TIPO+TRB->TRB_PESSOA+TRB->TRB_SERIE)
				If SE1->(!Eof()) 
					If cImpBol != "Não"
						Aadd(aImpBol,{xFilial("SE1"),E1_NUM,E1_PARCELA,E1_TIPO,E1_PESSOA,E1_SERIE})
					EndIf
					Begin Transaction
					RecLock("SE1",.F.)
					For nXi := 1 TO FCount()
							
							If (AllTrim(FieldName(nXi)) == "E1_SEUNUM")
								SE1->E1_SEUNUM := SE1->(E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE)    
							ElseIf (AllTrim(FieldName(nXi)) == "E1_NUMBCO")
								SmNossoNum(SE1->E1_BANCO, SE1->E1_AGENCIA, SE1->E1_CONTA)        
								SE1->E1_NUMBCO := M->E1_NUMBCO
							ElseIf	ALLTRIM(FieldName(nXi)) == "E1_MSGSAC" .And. Empty(M->E1_MSGSAC)
								loop
							ElseIf	ALLTRIM(FieldName(nXi)) == "E1_MSGFCOM" .And. Empty(M->E1_MSGFCOM)
								loop
							ElseIf	((FieldName(nXi) $ "E1_BANCO|E1_AGENCIA|E1_CONTA|E1_CONTRA") .Or.;
								FieldDic(FieldName(nXi),SD_FFOLDER,"SE1") == 2) .And.;
								!(FieldName(nXi) $ "E1_IMPIPI|E1_IMPST")
								FieldPut(nXi,&("M->"+FieldName(nXi)))
							EndIf						
							
					Next
					
					If lGerBord
							SE1->E1_NUMBOR := cNumBor
					EndIf
						
					//Títulos que serão transferidos para cobrança descontada	
					If(lCobDesc)
						SE1->E1_STATUS:="B"
					EndIf		
					SE1->E1_FLUXO := POSICIONE("SA6", 1, E1_BANCO + E1_AGENCIA + E1_CONTA, "A6_FLUXO")

					SE1->(MsUnlock())	
					If lGerBord
						//Gera movimento bancário e atualiza saldo
						If(lCobDesc)
							nValTit := TitVlrCred(nValTotCD,nValCred) //Calcula valor de crédito do título.
							GeraE5CD(M->E1_BANCO,M->E1_AGENCIA,M->E1_CONTA,dDataMov,cHistorico,nValTit,.T.)
							SmAtuSalBco(M->E1_BANCO,M->E1_AGENCIA,M->E1_CONTA,dDataMov,nValTit,"+")
						EndIf
						cContrato := Posicione("SE4",1,SE1->(E1_BANCO+E1_AGENCIA+E1_CONTA),"E4_CONTRA")
						RecLock( "SEN",.T. )
						Replace SEN->EN_NUM     	With SE1->E1_NUM,;
								SEN->EN_PARCELA 	With SE1->E1_PARCELA,;
								SEN->EN_TIPO    	With SE1->E1_TIPO,;
								SEN->EN_PESSOA  	With SE1->E1_PESSOA,;
								SEN->EN_NOME  		With SE1->E1_NOME,;
								SEN->EN_SERIE		With SE1->E1_SERIE,;
								SEN->EN_BANCO		With SE1->E1_BANCO,;
								SEN->EN_AGENCIA  	With SE1->E1_AGENCIA,;
								SEN->EN_CONTA		With SE1->E1_CONTA,;
								SEN->EN_SALDO   	With SE1->E1_SALDO,;
								SEN->EN_NUMBOR  	With cNumBor,;
								SEN->EN_DATABOR 	With dDataBase(),;
								SEN->EN_CART    	With "1",;
								SEN->EN_CONTRA		With cContrato,;
								SEN->EN_MODELO   	With "01",;
								SEN->EN_FILIAL   	With xFilial("SEN"),;
								SEN->EN_FILORIG  	With SE1->E1_FILORIG
						MsUnlock()
					EndIf
					End Transaction
				EndIf
			EndIf
			NextNumBco(SE1->E1_BANCO + SE1->E1_AGENCIA + SE1->E1_CONTA)
			TRB->(dbSkip())
		EndDo
		
		If lGerBord .And. lAchou
			SX6->( GetMv( "MV_NUMBORP" ) )			
			If SX6->X6_CONTEUD < cNumbor
				If IsAceCentr(1)
					GrvSX6Emp(cEmpAnt,"MV_NUMBORP",cNumbor)		
					MsgInfo(STR0001 + cNumbor + STR0002, STR0003)//O borderô numero: XXX foi gerado.### Bordero Criado					
				Else
					RecLock( "SX6",.F. )
					SX6->X6_CONTEUD := cNumbor
					msUnlock()
					MsgInfo(STR0001 + cNumbor + STR0002, STR0003)//O borderô numero: XXX foi gerado.### Bordero Criado	
				EndIf
			Endif
		Else
			SmHelp(2,"OBRIGAT",STR0018,STR0019)
		EndIf
		If cImpBol != "Não" .And. lAchou
			
			nBolPorPag := 1
			
			//Filtra a tabela para melhorar a velocidade na verificação dos títulos na impressão do boleto.
			dbSelectArea("SE1")
			DbClearFilter()
			cFiltro := 'E1_FILIAL == "'+xFilial("SE1")+'" .And.'
			cFiltro += 'E1_NUM >= "'+cTitIni+'" .And. E1_NUM <= "'+cTitFin+'" .And. '
			cFiltro += 'DtoS(E1_EMISSAO) >= "'+DtoS(dEmiIni)+'" .And. DtoS(E1_EMISSAO) <= "'+DtoS(dEmiFin)+'" .And.'
			cFiltro += 'DtoS(E1_VENCTO) >= "'+DtoS(dVenIni)+'" .And. DtoS(E1_VENCTO) <= "'+DtoS(dVenFin)+'".And.'
			cFiltro += 'E1_CNAB <> "2"'
			dbSetFilter({|| &cFiltro },cFiltro)  
			dbGoTop()
				
			SmPrtBol("SE1",nBolPorPag,"SM1M140",aImpBol)
		EndIf
	EndIf	          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura a apresentação do MBrowse                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
	dbSelectArea("SE1")
	DbClearFilter()
	dbGoTop()		
Else             
	cSetFilter:= SE2->(DBFILTER())     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posicionamentos da telas                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize 		:= MsAdvSize()                                              
	aObjects 	:= {}
	AAdd(aObjects,{120,070,.T.,.F.})
	AAdd(aObjects,{070,110,.T.,.T.})//120255
		
	aInfo		:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
	aPosObj		:= MsObjSize(aInfo,aObjects)
	
	aPosGet 	:= MsObjGetPos(aSize[3]-aSize[1],310,;
								{{5,70,160,205,295}},;
								{6,34,200,215})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega array com os campos que não serão exibidos no        ³
	//³ cabeçalho.                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE2")
	For nXi := 1 TO FCount()
		If	((FieldName(nXi) $ "E2_BANCO|E2_AGENCIA|E2_CONTA") .Or.;
			FieldDic(FieldName(nXi),SD_FFOLDER,"SE2") == 2 ).And.;
			!(FieldName(nXi) $ "E2_BCOFAVO|E2_AGEFAVO|E2_CTAFAVO|E2_CODBAR|E2_LINDIG")
			Loop		  
		EndIf   
		 aAdd(aNaoUsado,FieldDic(FieldName(nXi),SD_FFIELD,"SE2"))
	Next		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtro para os títulos a receber.			     		     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "SE2" )
	cChave  := IndexKey()
	cFiltro	:= 'E2_FILIAL == "'+xFilial("SE2")+'" .And.'
	cFiltro += 'E2_NUM >= "'+cTitIni+'" .And. E2_NUM <= "'+cTitFin+'" .And. '
	cFiltro += 'DtoS(E2_EMISSAO) >= "'+DtoS(dEmiIni)+'" .And. DtoS(E2_EMISSAO) <= "'+DtoS(dEmiFin)+'" .And.'
	cFiltro += 'DtoS(E2_VENCTO) >= "'+DtoS(dVenIni)+'" .And. DtoS(E2_VENCTO) <= "'+DtoS(dVenFin)+'".And.'
	cFiltro += 'E2_CNAB <> "1" .And. E2_SALDO > 0 .And.'
	cFiltro += 'E2_TIPO $ "0123456789" '
	cIndex := CriaTrab( Nil,.F. )
	IndRegua("SE2",cIndex,cChave,,cFiltro,"Selecionando Registros...") 
	dbSetOrder(1)
	dbGoTop()             
	If SE2->(Eof())		
		MsgStop("Nenhum titulo encontrado!") 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura a apresentação do MBrowse                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		dbSelectArea("SE2")
		dbSetOrder(1)
		dbGoTop()
		RetIndex("SE2")
		If !Empty(cIndex)
			Ferase(cIndex+OrdBagExt())
		EndIf            
		
		dbSelectArea( "SE2" )
		Set Filter To &cSetFilter
		dbSetOrder(1)
		Return Nil
	EndIf             
	
	dbSelectArea("SE2")
	dbGoTop()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Prepara o arquivo de trabalho para o MsSelect.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M140Trb("SE2",@aCpos,@cMarca)
				
	Define MsDialog oDlg Title "Manutenção de Títulos a pagar." From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd Pixel   
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ MsMGet contas a Pagar .                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SE2",3,aNaoUsado,,.F.,oDlg,.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ MsSelect contas a Pagar.                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	oMark:= MsSelect():New("TRB","TRB_OK",,aCpos,/*@lInverte*/,@cMarca,{aPosObj[1,3],aPosObj[1,2],aPosObj[2,3],aPosObj[2,4]})
		oMark:bAval := { || GrvMark(cMarca,@lInverte)} 
		oMark:bMark := { || GrvMark(cMarca,@lInverte)} 
		oMark:oBrowse:lhasMark := .T.
		oMark:oBrowse:lCanAllmark := .T.
		oMark:oBrowse:bAllMark := {||Inverte(cMarca)}
		//oMark:oBrowse:bLDblClick := {||GrvMark(cMarca,@lInverte)}    
			
	    oMark:oBrowse:Refresh(.T.)     

	Activate MsDialog oDlg On Init (EnchoiceBar(oDlg,{|| Iif(M140Ok(nRadio),nOpca := 1,nOpca := 2),Iif(nOpca == 1,oDlg:End(),nOpca := 2)},{||nOpca := 2,oDlg:End()},,)) Center
	
	If cBord == "Sim"
		lGerBord := .T.
	Else
		lGerBord := .F.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os títulos com os dados para o CNAB.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
	If nOpca == 1              
		dbSelectArea("SAZ")                               
		dbSetorder(3)                
		
		dbSelectArea("SE2")
		dbSetOrder(1)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os títulos selecionados.                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
		dbSelectArea("TRB")
		dbGoTop()
		If lGerBord
			cNumBor := Soma1( Pad( GetMV( "MV_NUMBORP" ),Len( SE1->E1_NUMBOR ) ),Len( SE1->E1_NUMBOR ) )
		EndIf
		While TRB->(!Eof())
			If !Empty(TRB->TRB_OK)
				lAchou = .T.
				dbSelectArea("SE2")
				dbSeek(xFilial("SE2")+TRB->TRB_NUM+TRB->TRB_PARCELA+TRB->TRB_TIPO+TRB->TRB_PESSOA+TRB->TRB_SERIE)
				If SE2->(!Eof()) 
					Begin Transaction
					RecLock("SE2",.F.)
					For nXi := 1 TO FCount()
						If	(FieldName(nXi) $ "E2_BANCO|E2_AGENCIA|E2_CONTA") .Or.;
							FieldDic(FieldName(nXi),SD_FFOLDER,"SE2") == 2 .And.;
							!(FieldName(nXi) $ "E2_BCOFAVO|E2_AGEFAVO|E2_CTAFAVO|E2_CODBAR|E2_LINDIG")
							FieldPut(nXi,&("M->"+FieldName(nXi)))
							
		                ElseIf (FieldName(nXi) $ "E2_BCOFAVO|E2_AGEFAVO|E2_CTAFAVO").And.Empty(SE2->E2_BCOFAVO)
							SAZ->(dbSeek(xFilial("SAZ")+SE2->E2_PESSOA))                                      
							SE2->E2_BCOFAVO := SAZ->AZ_BANCO
							SE2->E2_AGEFAVO := SAZ->AZ_AGENCIA
							SE2->E2_CTAFAVO := SAZ->AZ_CONTA
						EndIf  
						If lGerBord
							SE2->E2_NUMBOR := cNumBor
						EndIf         		
					Next		
					SE2->E2_FLUXO := POSICIONE("SA6", 1, E2_BANCO + E2_AGENCIA + E2_CONTA, "A6_FLUXO")
						
					SE2->(MsUnlock())
					If lGerBord
						cContrato := Posicione("SE4",1,SE2->(E2_BANCO+E2_AGENCIA+E2_CONTA),"E4_CONTRA")
						RecLock( "SEN",.T. )
						Replace SEN->EN_NUM     	With SE2->E2_NUM,;
								SEN->EN_PARCELA 	With SE2->E2_PARCELA,;
								SEN->EN_TIPO    	With SE2->E2_TIPO,;
								SEN->EN_PESSOA  	With SE2->E2_PESSOA,;
								SEN->EN_NOME  		With SE2->E2_NOME,;
								SEN->EN_SERIE		With SE2->E2_SERIE,;
								SEN->EN_BANCO		With SE2->E2_BANCO,;
								SEN->EN_AGENCIA  	With SE2->E2_AGENCIA,;
								SEN->EN_CONTA		With SE2->E2_CONTA,;
								SEN->EN_SALDO   	With SE2->E2_SALDO,;
								SEN->EN_NUMBOR  	With cNumBor,;
								SEN->EN_DATABOR 	With dDataBase(),;
								SEN->EN_CART    	With "2",;
								SEN->EN_CONTRA		With cContrato,;
								SEN->EN_MODELO  	With SE2->E2_FORMA,;
								SEN->EN_TIPOPAG 	With SE2->E2_FINALD,;
								SEN->EN_FILIAL  	With xFilial("SEN"),;
								SEN->EN_FILORIG 	With SE2->E2_FILORIG
						MsUnlock()
					EndIf
					End Transaction
				EndIf
			EndIf
			TRB->(dbSkip())
		EndDo
		
		If lGerBord .And. lAchou
		
			SX6->( GetMv( "MV_NUMBORP" ) )
			If SX6->X6_CONTEUD < cNumbor
				If IsAceCentr(1)
					GrvSX6Emp(cEmpAnt,"MV_NUMBORP",cNumbor)		
					MsgInfo(STR0001 + cNumbor + STR0002, STR0003)//O borderô numero: XXX foi gerado.### Bordero Criado					
				Else
					RecLock( "SX6",.F. )
					SX6->X6_CONTEUD := cNumbor
					msUnlock()
					MsgInfo(STR0001 + cNumbor + STR0002, STR0003)//O borderô numero: XXX foi gerado.### Bordero Criado	
				EndIf
			Endif	
		EndIf

	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura a apresentação do MBrowse                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
	dbSelectArea("SE2")
	dbSetOrder(1)
	dbGoTop()
	RetIndex("SE2")
	If !Empty(cIndex)
		Ferase(cIndex+OrdBagExt())
	EndIf                      
	dbSelectArea("SE2")
	Set Filter To &cSetFilter
	dbSetOrder( 1 )
EndIf        

If Select("TRB") > 0
	dbSelectArea("TRB")
	dbCloseArea()
	Ferase(cNomArq+GetDBExtension())
	Ferase(cNomArq+OrdBagExt())

EndIf

RestArea(aAreaOld)

Return Nil      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Iverte ³ Autor ³ Rafael O. de Almeida     ³ Data ³ 15/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inverte as marcacoes dos títulos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Inverte(cMarca)

Local nReg := 0     

nReg := TRB->(Recno())

dbSelectArea("TRB")
dbGoTop()
While TRB->(!Eof())
	RecLock("TRB",.F.)
	If !Empty(AllTrim(TRB->TRB_OK))
		TRB->TRB_OK := "  "
	Else
		TRB->TRB_OK := cMarca	
	EndIf
	TRB->(MsUnlock())
	TRB->(dbSkip())
EndDo   
TRB->(dbGoto(nReg))

oMark:oBrowse:Refresh(.T.)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GrvMark ³ Autor ³ Rafael O. de Almeida    ³ Data ³ 15/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M140                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GrvMark(cMarca,lInverte) 

dbSelectArea("TRB")
RecLock("TRB",.F.)
If !Empty(AllTrim(TRB->TRB_OK))
	TRB->TRB_OK := "  "
Else                     
	TRB->TRB_OK := cMarca
EndIf
TRB->(MsUnlock())        

lInverte := !lInverte      

Return lInverte      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M140Ok  ³ Autor ³ Rafael O. de Almeida    ³ Data ³ 20/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida os dados informados.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M140                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M140Ok(nTipoTit,cBordero)   
Local aAreaOld := GetArea()
Local lRetorno := .T. 
Local cCNAB	 := ""
Local cBanco
Local cAgencia
Local cConta

Private Altera := .T.

oMark:oBrowse:Refresh(.T.) 
If nTipoTit == 1    
	cBanco   := M->E1_BANCO
	cAgencia := M->E1_AGENCIA
	cConta   := M->E1_CONTA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preencho as variáveis de memória para passar a        ³
	//³validação de datas. Rafael Almeida.                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	M->E1_VENCTO	:= SE1->E1_VENCTO 
	M->E1_EMISSAO	:= SE1->E1_EMISSAO
	M->E1_VENCREA	:= SE1->E1_VENCREA
	// Prencho o campo E1_NUMBCO para validar a tela.
	cCNAB := M->E1_CNAB
	If cCNAB  == "1"
		M->E1_NUMBCO := "000001"
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa as validações da rotina do contas a receber. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	lRetorno := M010TudOk()
Else                    
	cBanco   := M->E2_BANCO
	cAgencia := M->E2_AGENCIA
	cConta   := M->E2_CONTA
	
	dbSelectArea("SAZ")
	dbSetOrder(3)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ As variaveis de memoria para banco de favorecido são ³
	//³ preenchidas somente para passar a validação. Os valo_³
	//³ res gravados serão gravado a partir da tabela SAZ.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	M->E2_BCOFAVO := "1"
	M->E2_AGEFAVO := "1"
	M->E2_CTAFAVO := "1" 
	cCNAB := M->E2_CNAB

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa as validações da rotina do contas a pagar.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	lRetorno := Iif(lRetorno,M020TudOk(),lRetorno)
EndIf

If cCNAB == "1" .And. lRetorno
	If lGerBord
		If !VerfTit(nTipoTit)
			lGerBord := .F.
			lRetorno := .F.
		EndIf
	EndIf
EndIf

If lRetorno .And. Empty(cBanco) .or. Empty(cAgencia) .or. Empty(cConta)
	SmHelp(2,"OBRIGAT",STR0014,STR0015)
	lRetorno := .F.
	Altera   := .F.
EndIf

If lRetorno .And. cCNAB == "2"
	SmHelp(2,"OBRIGAT",STR0016,STR0017)
	lRetorno := .F.
	Altera   := .F.
EndIf

RestArea(aAreaOld)

Return lRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M140Trb ³ Autor ³ Rafael O. de Almeida    ³ Data ³ 21/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara os arquivos de trabalho para o MsSelect.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M140                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M140Trb(cAlias,aCampos,cMarck)

Local aAreaOld 	:= GetArea()
Local aStru  	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos apresentados no MsSelect.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aCampos,{"TRB_OK"		,," "										,FieldDic("E1_MARCA"	,SD_FPICTURE,"SE1")})
Aadd(aCampos,{"TRB_NUM"  	,,FieldDic("E1_NUM"		,SD_FTITLE,"SE1")	,FieldDic("E1_NUM"		,SD_FPICTURE,"SE1")})
Aadd(aCampos,{"TRB_PARCEL"	,,FieldDic("E1_PARCELA"	,SD_FTITLE,"SE1")	,FieldDic("E1_PARCELA"	,SD_FPICTURE,"SE1")})
Aadd(aCampos,{"TRB_TIPO"	,,FieldDic("E1_TIPO"	,SD_FTITLE,"SE1")	,FieldDic("E1_TIPO"		,SD_FPICTURE,"SE1")})
Aadd(aCampos,{"TRB_PESSOA"	,,FieldDic("E1_PESSOA"	,SD_FTITLE,"SE1")	,FieldDic("E1_PESSOA"	,SD_FPICTURE,"SE1")})
Aadd(aCampos,{"TRB_NOME"	,,FieldDic("E1_NOME"	,SD_FTITLE,"SE1")	,FieldDic("E1_NOME"		,SD_FPICTURE,"SE1")})
Aadd(aCampos,{"TRB_SERIE"	,,FieldDic("E1_SERIE"	,SD_FTITLE,"SE1")	,FieldDic("E1_SERIE"	,SD_FPICTURE,"SE1")})
Aadd(aCampos,{"TRB_EMISSA"	,,FieldDic("E1_EMISSAO"	,SD_FTITLE,"SE1")	,FieldDic("E1_EMISSAO"	,SD_FPICTURE,"SE1")})
Aadd(aCampos,{"TRB_VENCRE"	,,FieldDic("E1_VENCREA"	,SD_FTITLE,"SE1")	,FieldDic("E1_VENCREA"	,SD_FPICTURE,"SE1")})
Aadd(aCampos,{"TRB_VALOR"	,,FieldDic("E1_VALOR"	,SD_FTITLE,"SE1")	,FieldDic("E1_VALOR"	,SD_FPICTURE,"SE1")})
Aadd(aCampos,{"TRB_SALDO"	,,FieldDic("E1_SALDO"	,SD_FTITLE,"SE1")	,FieldDic("E1_SALDO"	,SD_FPICTURE,"SE1")})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura do arquivo de trabalho.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Aadd(aStru,{"TRB_OK"	,FieldDic("E2_OK"		,SD_FTYPE,"SE2")	,FieldDic("E2_OK"		,SD_FSIZE,"SE2")	,FieldDic("E2_OK"		,SD_FDECIMAL,"SE2")})
Aadd(aStru,{"TRB_NUM"  	,FieldDic("E2_NUM"		,SD_FTYPE,"SE2")	,FieldDic("E2_NUM"		,SD_FSIZE,"SE2")	,FieldDic("E2_NUM"		,SD_FDECIMAL,"SE2")})
Aadd(aStru,{"TRB_PARCEL",FieldDic("E2_PARCELA"	,SD_FTYPE,"SE2")	,FieldDic("E2_PARCELA"	,SD_FSIZE,"SE2")	,FieldDic("E2_PARCELA"	,SD_FDECIMAL,"SE2")})
Aadd(aStru,{"TRB_TIPO"	,FieldDic("E2_TIPO"		,SD_FTYPE,"SE2")	,FieldDic("E2_TIPO"		,SD_FSIZE,"SE2")	,FieldDic("E2_TIPO"		,SD_FDECIMAL,"SE2")})
Aadd(aStru,{"TRB_PESSOA",FieldDic("E2_PESSOA"	,SD_FTYPE,"SE2")	,FieldDic("E2_PESSOA"	,SD_FSIZE,"SE2")	,FieldDic("E2_PESSOA"	,SD_FDECIMAL,"SE2")})
Aadd(aStru,{"TRB_NOME"	,FieldDic("E2_NOME"		,SD_FTYPE,"SE2")	,FieldDic("E2_NOME"		,SD_FSIZE,"SE2")	,FieldDic("E2_NOME"		,SD_FDECIMAL,"SE2")})
Aadd(aStru,{"TRB_SERIE"	,FieldDic("E2_SERIE"	,SD_FTYPE,"SE2")	,FieldDic("E2_SERIE"	,SD_FSIZE,"SE2")	,FieldDic("E2_SERIE"	,SD_FDECIMAL,"SE2")})
Aadd(aStru,{"TRB_EMISSA",FieldDic("E2_EMISSAO"	,SD_FTYPE,"SE2")	,FieldDic("E2_EMISSAO"	,SD_FSIZE,"SE2")	,FieldDic("E2_EMISSAO"	,SD_FDECIMAL,"SE2")})
Aadd(aStru,{"TRB_VENCRE",FieldDic("E2_VENCREA"	,SD_FTYPE,"SE2")	,FieldDic("E2_VENCREA"	,SD_FSIZE,"SE2")	,FieldDic("E2_VENCREA"	,SD_FDECIMAL,"SE2")})
Aadd(aStru,{"TRB_VALOR"	,FieldDic("E2_VALOR"	,SD_FTYPE,"SE2")	,FieldDic("E2_VALOR"	,SD_FSIZE,"SE2")	,FieldDic("E2_VALOR"	,SD_FDECIMAL,"SE2")})
Aadd(aStru,{"TRB_SALDO"	,FieldDic("E2_SALDO"	,SD_FTYPE,"SE2")	,FieldDic("E2_SALDO"	,SD_FSIZE,"SE2")	,FieldDic("E2_SALDO"	,SD_FDECIMAL,"SE2")})


cNomArq  := CriaTrab(aStru,.T.)
DbUseArea(.T.,,cNomArq,"TRB",.F.,.F.)
IndRegua("TRB",cNomArq,"TRB_NUM+TRB_PARCEL+TRB_TIPO+TRB_PESSOA+TRB_SERIE",,,OemToAnsi("Indexando Arquivo...")) //"Indexando Arquivo..."
dbClearIndex()
dbSetIndex(cNomArq+OrdBagExt()) 

cMarck 	:= GetMark()  

If cAlias == "SE1"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega o arquivo de trabalho com títulos a receber. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	dbSelectArea("SE1")
	dbGoTop()
	While (SE1->(!Eof())) .And. SE1->E1_FILIAL == xFilial("SE1") 
		dbSelectArea("TRB")
		RecLock("TRB",.T.)
		TRB->TRB_OK 	:= ""//cMarck
		TRB->TRB_NUM 	:= SE1->E1_NUM
		TRB->TRB_PARCEL := SE1->E1_PARCELA
		TRB->TRB_TIPO 	:= SE1->E1_TIPO
		TRB->TRB_PESSOA := SE1->E1_PESSOA
		TRB->TRB_NOME 	:= SE1->E1_NOME
		TRB->TRB_SERIE 	:= SE1->E1_SERIE
		TRB->TRB_EMISSA := SE1->E1_EMISSAO
		TRB->TRB_VENCRE := SE1->E1_VENCREA
		TRB->TRB_VALOR 	:= SE1->E1_VALOR
		TRB->TRB_SALDO 	:= SE1->E1_SALDO
		TRB->(MsUnlock())
		SE1->(dbSkip())
	EndDo
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega o arquivo de trabalho com títulos a pagar.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	
	dbSelectArea("SE2")
	dbGoTop()
	While (SE2->(!Eof())) .And. SE2->E2_FILIAL == xFilial("SE2") 
		dbSelectArea("TRB")
		RecLock("TRB",.T.)
		TRB->TRB_OK 	:= ""//cMarck
		TRB->TRB_NUM 	:= SE2->E2_NUM
		TRB->TRB_PARCEL := SE2->E2_PARCELA
		TRB->TRB_TIPO 	:= SE2->E2_TIPO
		TRB->TRB_PESSOA := SE2->E2_PESSOA
		TRB->TRB_NOME 	:= SE2->E2_NOME
		TRB->TRB_SERIE 	:= SE2->E2_SERIE
		TRB->TRB_EMISSA := SE2->E2_EMISSAO
		TRB->TRB_VENCRE := SE2->E2_VENCREA
		TRB->TRB_VALOR 	:= SE2->E2_VALOR
		TRB->TRB_SALDO 	:= SE2->E2_SALDO
		TRB->(MsUnlock())
		SE2->(dbSkip())
	EndDo		
EndIf     

dbSelectArea("TRB")
dbGoTop()
RestArea(aAreaOld)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³VerfTit   ³ Autor ³ Guilherme Spadaccia   ³ Data ³ 08/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica se os dados da memoria da SE2 estao corretos.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M140                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerfTit(nTipo)
Local lRet       := .T.

TRB->( DbGoTop() )

If nTipo == 1
	While TRB->(!Eof()) .And. lRet
		If Empty(M->E1_LOCIMP)
			lRet := .F.
		EndIF
		TRB->(DbSkip())
	EndDo
Else
	While TRB->(!Eof()) .And. lRet
		If !Empty(TRB->TRB_OK)
			dbSelectArea("SE2")
			If dbSeek(xFilial("SE2")+TRB->TRB_NUM+TRB->TRB_PARCELA+TRB->TRB_TIPO+TRB->TRB_PESSOA+TRB->TRB_SERIE)
				If M->E2_FORMA == "03700"
					If SE2->E2_SALDO >= 5000
						Help(2,"ERRO",STR0008 + SE2->E2_NUM, STR0009 )
						lRet := .F.
						Loop
					EndIf
				EndIf
				If M->E2_FORMA == "03018"
					If SE2->E2_SALDO < 5000
						Help(2,"ERRO",STR0008 + SE2->E2_NUM, STR0010 )
						lRet := .F.
						Loop
					EndIf
				EndIf
				If M->E2_FORMA == "03700" .Or. M->E2_FORMA == "03018"
					If !Empty(SE2->E2_BANCO)
						If ( SE2->E2_BANCO == SE2->E2_BCOFAVO )
							Help(2,"ERRO",STR0008 + SE2->E2_NUM, STR0011 )
							lRet := .F.
							Loop
						EndIf
					Else
						If ( M->E2_BANCO == SE2->E2_BCOFAVO )
							Help(2,"ERRO",STR0008 + SE2->E2_NUM, STR0011 )
							lRet := .F.
							Loop
						EndIf
					EndIf
				EndIf				
				If M->E2_FORMA == "01000" .Or. SE2->E2_FORMA == "05   " .Or. SE2->E2_FORMA == "10   "
					If !Empty(M->E2_BANCO)
						If !( M->E2_BANCO == SE2->E2_BCOFAVO )
							Help(2,"ERRO",STR0008 + SE2->E2_NUM, STR0012 )
							lRet := .F.
							Loop
						EndIf
					Else
						If !( M->E2_BANCO == SE2->E2_BCOFAVO )
							Help(2,"ERRO",STR0008 + SE2->E2_NUM, STR0012 )
							lRet := .F.
							Loop
						EndIf					
					EndIf
				EndIf	
				If M->E2_FORMA == "31   "
					If !Empty(M->E2_BANCO)
						If ( M->E2_BANCO == SE2->E2_BCOFAVO )
							Help(2,"ERRO",STR0008 + SE2->E2_NUM, STR0013 )
							lRet := .F.
							Loop
						EndIf
					Else
						If ( M->E2_BANCO == SE2->E2_BCOFAVO )
							Help(2,"ERRO",STR0008 + SE2->E2_NUM, STR0013 )
							lRet := .F.
							Loop
						EndIf
					Endif
				EndIf
			EndIf
		EndIf
		TRB->(DbSkip())
	End Do
EndIf

SE2->( DbGoTop() )
TRB->( DbGoTop() )

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} CalcTotCD
Verifica no arquivo temporário todos os títulos marcados
para calcular o total de saldo
@author Felipe Leno
@since 09/10/2012

/*/
//-------------------------------------------------------------------
Static Function CalcTotCD()
Local nTotal := 0

Local aArea     := GetArea()
Local aAreaE1   := SE1->(GetArea())
Local aAreaTRB  := TRB->(GetArea())

TRB->(DBGoTop())

While TRB->(!Eof())
	If !Empty(TRB->TRB_OK)
		dbSelectArea("SE1")
		dbSeek(xFilial("SE1")+TRB->TRB_NUM+TRB->TRB_PARCELA+TRB->TRB_TIPO+TRB->TRB_PESSOA+TRB->TRB_SERIE)
		If SE1->(!Eof())
			nTotal += SE1->E1_SALDO
		EndIf
	EndIf
	TRB->(DbSkip())
EndDo
		 

RestArea(aAreaTRB)
RestArea(aAreaE1)
RestArea(aArea)


Return nTotal



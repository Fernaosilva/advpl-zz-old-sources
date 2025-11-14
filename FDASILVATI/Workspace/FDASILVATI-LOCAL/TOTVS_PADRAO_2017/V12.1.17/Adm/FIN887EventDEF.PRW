#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "FWEVENTVIEWCONSTS.CH"   
#Include 'FINA887.CH'
  

//-------------------------------------------------------------------
/*/{Protheus.doc} FINA887EventDef
Classe responsável pelo evento das regras de negócio da 
localização Padrão.

@type 		Class
@author 	Squad Innovación / FIN
@version	12.1.17 / Superior
@since		12/12/2017 
/*/
//-------------------------------------------------------------------
Class FINA887EventDEF From FwModelEvent 

	
	Method New() CONSTRUCTOR
	
	//---------------------
	// PosValid do Model. 
	//---------------------
	Method ModelPosVld()
	
	//--------------------------------------------------------------------
	// Bloco com regras de negócio antes da transação do modelo de dados.
	//--------------------------------------------------------------------
	Method BeforeTTS()
	
	//---------------------------------------------------------------------
	// Bloco com regras de negócio dentro da transação do modelo de dados.
	//---------------------------------------------------------------------
	Method InTTS()
	
	//-------------------------------------------------------------------
	// Bloco com regras de negócio depois transação do modelo de dados.
	//-------------------------------------------------------------------
	Method AfterTTS()
	
	//-------------------------------------------------------------------
	// Metodo de prevalidacion de lineas del Grid .
	//-------------------------------------------------------------------
	Method GridLinePreVld()
		
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New
Metodo responsável pela construção da classe.

@type 		Method
@author 	Squad Innovación / FIN
@version	12.1.17 / Superior
@since		12/12/2017 
/*/
//-------------------------------------------------------------------
Method New() Class FINA887EventDEF
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelPosVld
Método responsável por executar as validações das regras de negócio
genéricas do cadastro antes da gravação do formulario.
Se retornar falso, não permite gravar.

@type 		Method

@param 		oModel	 ,objeto	,Modelo de dados de Clientes.
@param 		cModelID ,caracter	,Identificador do sub-modelo.

@author 	Squad Innovación / FIN
@version	12.1.17 / Superior
@since		12/12/2017 
/*/
//-------------------------------------------------------------------
Method ModelPosVld(oModel,cModelID) Class FINA887EventDEF
	Local lValid 		:= .T.
	Local nOperation	:= oModel:GetOperation()
	Local oModelFJT		:= oModel:GetModel("FJTMASTER")
	Local cErrMoed		:= ""
	Local ctipo			:= ""
	Local cChaveCH 		:= ""
	Local aChaveCH		:= {}
	
	
	If nOperation == MODEL_OPERATION_INSERT
	
		If lValid .and. Empty(oModelFJT:getValue("FJT_RECIBO"))
			Help( ,, STR0017 ,, STR0030 ,1, 0 )//"Aviso" //"Indique el número de Recibo "
			lValid:= .F.
		EndIf
		If lValid .and. Empty(oModelFJT:getValue("FJT_CLIENT"))
			Help( " " , 1 , "NUMCLI" ,,, 2 , 0 )
			lValid:= .F.
		endIf
		If lValid .and. Empty(oModelFJT:getValue("FJT_LOJA"))
			Help( " " , 1 , "NUMCLI" ,,, 2 , 0 )
			lValid:= .F.
		endIF
		If lValid .and. !(dtMovFin(dDataRef,,"2") )      // Verificar data do recibo com o parametro MV_DATAFIN
			lValid:= .F. 
		EndIf           
		If lValid .and. Empty(dDataRef)
			Help( ,,STR0017 ,, STR0031 ,1, 0 )//"Aviso" //"Fecha de emision invalida."
			lValid := .F.
		EndIf
		If lValid 
			AEval(aItemSal,{|x,y|If(x[4]<0,cErrMoed+=SuperGetmv("MV_MOEDA"+Alltrim(STR(y)))+", ",) })
			cErrMoed:=Alltrim(cErrMoed)
			If Len(cErrMoed)>0
				lValid:= .F.
				Help( ,, STR0031 ,, STR0032  + Left(cErrMoed,Len(cErrMoed)-1) +  STR0033 ,1, 0 ) //"Aviso" //"Saldo en " //"insuficiente para hacer la cancelacion."
			Endif
		EndIf
		If lValid .And. !Empty(oModelFJT:getValue("FJT_COBRAD"))
			aArea:=GetArea()       
			DbSelectArea("SAQ")
			DbSetOrder(1)
			If dbSeek(xFilial("SAQ")+oModelFJT:getValue("FJT_COBRAD")) 
				ctipo:= SAQ->AQ_TIPOREC // TIPO recibo
			   If cTipo<> "3"
				lValid:= FNA887Cob(cTipo)
		   	EndIf
		   EndIf	
		   RestArea(aArea)
		EndIf 
		If lValid
		
			FNA887Bco()
		
		EndIf
		
		
	//// verifica se o numero do recibo ja foi utilizado (e nao eh pre-recibo) antes do inicio da transacao de gravacao
		//lExiste := IIf(SEL->( dbSeek(xFilial("SEL")+cSerie+cRecibo) ) .or. !MayIUseCode( "SEL"+xFilial("SEL")+cSerie+cRecibo ),.T.,.F.)
	///????????? PUNTO DE ENTRADA 
		If lValid .And. ExistBLock('A087TUDOK')
			lValid	:=	ExecBlock('A087TUDOK',.F.,.F.,nPanel)	
		Endif

		//lValid := .F.
	
	EndIf
	
	If ( lValid .And. nOperation == MODEL_OPERATION_UPDATE )
		
		//lValid := .F.
		
	EndIf

	If  nOperation == MODEL_OPERATION_DELETE 
		
		//Quando a rotina é automatica nao pode mostrar a tela. 
		
		If lValid
			If !DtMovFin(FJT->FJT_DTDIGI,,"2")					//menor que MV_DATAFIM
				Help ( " ", 1, "DTMOVFIN")
				lValid	:=	.F.
			Else 
				DbSelectArea('SEL')
				SEL->(DbSetorder(8))//EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO
				If SEL->(DbSeek(xFilial()+FJT->FJT_SERIE+FJT->FJT_RECIBO)) ///TROCAR REVISA POR VERSAO
					WHILE lValid .And. SEL->(!Eof()) .And. xFilial("FJT")+FJT->FJT_SERIE+FJT->FJT_RECIBO+FJT->FJT_VERSAO == EL_FILIAL+EL_SERIE+EL_RECIBO+EL_VERSAO
						If !(SubsTR(EL_TIPODOC,1,2)$"TB|RI|RG|RB|RS|RM")
							SE1->(DbSetOrder(2))//E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
							If SE1->(DbSeek(xFilial("SE1")+SEL->EL_CLIENTE+SEL->EL_LOJA+SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPO) )
								//Verifica se teve alguma baixa
								If SE1->E1_SALDO <> SE1->E1_VALOR
									lValid	:=	.F.
									If Subs(EL_TIPODOC,1,2)<>'RA'
										Help( ,, 'Help',, I18N("El documento #1[EL_PREFIXO/EL_NUMERO]# recibido por esta operacion sufrio anulaciones",{SEL->EL_PREFIXO+"/"+SEL->EL_NUMERO}), 1, 0 ) //"O documento #1[EL_PREFIXO/EL_NUMERO]# recebido por esta operação sofreu cancelamento(s)"
									Else
										Help( ,, 'Help',, I18N("El documento de credito #1[EL_PREFIXO/EL_NUMERO]# generado por esta operacion sufrio anulaciones",{SEL->EL_PREFIXO+"/"+SEL->EL_NUMERO}), 1, 0 ) //"O documento de crédito #1[EL_PREFIXO/EL_NUMERO]# gerado por esta operação sofreu cancelamento(s)"							
									Endif
									//Verifica se ainda esta em carteira (nao é necessário verificar para os titulos de credito gerados)
								ElseIf Subs(EL_TIPODOC,1,2)<>'RA' .And.!SE1->E1_SITUACA$"0 "
									//Este cPaisLoc é por causa do tratamento de carteira de cheques, inicialmente implementado só para Argentina,
									//neste tratamento os cheques podem ter diferentes status, caso nao seja argentina simplesmente avisa que nao esta em carteira
									//If cPaisLoc <> 'ARG' .Or. RTRIM(EL_TIPODOC) <> "CH"
										lValid	:=	.F.
										Help( ,, 'Help',, I18N("El documento #1[EL_PREFIXO/EL_NUMERO]# generado por esta operacion sufrio alteraciones (cobrado, transferido, etc.)",{SEL->EL_PREFIXO+"/"+SEL->EL_NUMERO}), 1, 0 ) //"O documento #1[EL_PREFIXO/EL_NUMERO]# gerado por esta operação sofreo alterações (cobrado,transferido, etc.)"
										//Para os cheques da Argentina verifica o status
									//eNDiF
								Endif
							Endif
						Endif
						DbSElectArea('SEL')
						dBSkip()
					EndDo
				EndIf
			Endif
		Endif
		
		
		if lValid    
			DbSelectArea("SEL")
			DbSetOrder(8)
			If DbSeek(FwxFilial("SEL")+FJT->FJT_SERIE+FJT->FJT_RECIBO)
				Aadd(aChaveCH,{SEL->EL_BCOCHQ,SEL->EL_AGECHQ,SEL->EL_CTACHQ,SEL->EL_PREFIXO,SEL->EL_NUMERO})
		    Endif
			cChaveCH := xFilial("SEF") + aChaveCH[1,1] + aChaveCH[1,2] + aChaveCH[1,3] + aChaveCH[1,5]
			If SEF->(DbSeek(cChaveCH))
				If nOperation == 5 .And. SEF->EF_STATUS # '01'   // Ativo
					Help(" ",1,"HELP","FA088 - RECIBO LIQUIDADO","Este recibo no puede anularse o borrarse.",1,0)//"FA088 - RECIBO LIQUIDADO"//"Este recibo não pode ser cancelado ou excluido."
					lRet:=.F.	   
				Endif	
			Endif	
		Endif	
		
		
		If lValid .and. !CtbValiDt(,dDataBASE,,,,{"FIN002"},)
			lValid	:=	.F. 
		EndIf
		
	
	EndIf 
	
Return lValid

//-------------------------------------------------------------------
/*/{Protheus.doc} BeforeTTS
Método responsável por executar regras de negócio genéricas do 
cadastro antes da transação do modelo de dados.

@type 		Method

@param 		oModel	,objeto	,Modelo de dados de Clientes.
@param 		cID		,caracter	,Identificador do sub-modelo.

@author 	Squad Innovación / FIN
@version	12.1.17 / Superior
@since		12/12/2017 
/*/
//-------------------------------------------------------------------
Method BeforeTTS(oModel, cModelId) Class FINA887EventDEF

	Local aArea     := GetArea()
	Local aRegAlt := {}
	Local nOperation	:= oModel:GetOperation()
	Local nx := 0
	Local oModelFJT 	:= oModel:GetModel('FJTMASTER')
	Local oModelSEL 	:= oModel:GetModel('SELDETAIL')
	Local nRec := 0
	
	If nOperation == MODEL_OPERATION_DELETE 
		FN887DEL()	 	
	EndIf 
	If nOperation == MODEL_OPERATION_UPDATE //4
		SEL->(dbselectArea("SEL"))
		aRegAlt := oModelSEL:GetLinesChanged(MODEL_GRID_LINECHANGED_UPDATED)
		For nx := 1 to Len(aRegAlt)
			nRec := oModelSEL:GetValue("RECNO",aRegAlt[nx])
			SEL->(DbGoTo(nRec))
			IF !SEL->(EOF()) 	
				AADD(aAltera,{aRegAlt[nx],SEL->EL_NUMERO  } )
			Endif
		Next
		SEL->(dbCloseArea())
	EndIf
	
	RestArea(aArea)
	
Return nil


//-------------------------------------------------------------------
/*/{Protheus.doc} InTTS
Método responsável por executar regras de negócio genéricas do
cadastro dentro da transação do modelo de dados.

@type 		Method

@param 		oModel	 ,objeto	,Modelo de dados de Clientes.
@param 		cModelId ,caracter	,Identificador do sub-modelo.

@author 	Squad Innovación / FIN
@version	12.1.17 / Superior
@since		12/12/2017 
/*/
//-------------------------------------------------------------------
Method InTTS(oModel,cModelId) Class FINA887EventDEF
	
	Local nOperation	:= oModel:GetOperation()
	Local lValid 		:= .T.
	Local oModelFJT 	:= oModel:GetModel('FJTMASTER')
	
	If nOperation == MODEL_OPERATION_UPDATE
	
	EndIf
	
	If nOperation == MODEL_OPERATION_DELETE
	
		If !FN887DEL()
			lValid := .F.
			lMsErroAuto := .T.
		Else
			Help(" ",1,"HELP",STR0035  ,STR0034  + oModelFJT:GetValue('FJT_RECIBO') + "  .",1,0)//"Recibo Eliminado" //" Se borro el recibo numero:  "
		EndIf
		
	EndIf

	
Return lValid

//-------------------------------------------------------------------
/*/{Protheus.doc} AfterTTS
Método responsável por executar regras de negócio genéricas do
cadastro depois da transação do modelo de dados.

@type 		Method

@param 		oModel	,objeto	,Modelo de dados de Clientes.
@param 		cID		,caracter	,Identificador do sub-modelo.

@author 	Squad Innovación / FIN
@version	12.1.17 / Superior
@since		12/12/2017 
/*/
//-------------------------------------------------------------------
Method AfterTTS(oModel,cID) Class FINA887EventDEF	
	Local cEventID	:= ""
	Local cMessagem	:= ""
	Local nOperation	:= oModel:GetOperation()
	Local oModelFJT 	:= oModel:GetModel('FJTMASTER')
	Local oModelSEL 	:= oModel:GetModel('SELDETAIL')
	Local oModelSE1 	:= oModel:GetModel('SE1DETAIL')
	Local nX := 0
	Local nValor := 0
	Local nMoneda := 0
	Local cCobrador := 0
	Local cRecProv := ""
	Local cProc	:= ""		//Numero do Processo Financeiro
	Local cTipo	:= ""
	Local cNatureza := ""
	Local cTpCred := ""
	Local aRecnoITF := {}
	Local nDescoSlv	:= 0
	Local nMultaSlv	:= 0 
	Local nJurosSlv	:= 0 
	Local cCliOri := ""
	Local cLojOri := ""
	Local cPrefixo := ""
	Local cNumero := ""
	Local cCliente := ""
	Local cLoja := ""
	Local nY := 0
	Local nJ := 0
	Local cTransit := ""
	Local cNum := ""
	Local cCampS := ""
	Local cBancoChq:= ""
	Local cAgenChq:= ""
	Local cContaChq:= ""
	Local cSeqFRF		:= ""
	Local lNoDocTran	:= .T.
	private aDiario	:= {}
	private cRecibo:= ""
	private cSerie:= ""	
	prIVATE cMotBx 	:= Space(TamSx3("E5_MOTBX")[1])
	Private nTotAbat  := 0
	private cDiario := ""
	Private cRevisao := PADL("0",TamSX3("EL_VERSAO")[1],"0")
	
	
If nOperation == MODEL_OPERATION_INSERT
Begin Transaction	
	
	
	///////////////////////////////////
	// Inicializa integração com PCO //
	///////////////////////////////////
	PcoIniLan("000361")
	////CLICO DE RECIBOS 
	//Gerar o número do processo do Recibo
	cProc:=FINFKSID('FKA','FKA_IDPROC')
	

	cRecibo		:= oModelFJT:GetValue('FJT_RECIBO')
	cNatureza 	:= oModelFJT:GetValue('FJT_NATURE')
	cSerie 		:= oModelFJT:GetValue('FJT_SERIE')
	cCobrador 	:= oModelFJT:GetValue('FJT_COBRAD')
	cRecProv	:= oModelFJT:GetValue("FJT_RECPRV")
	cCliOri 	:= oModelFJT:GetValue('FJT_CLIENT')
	cLojOri		:= oModelFJT:GetValue("FJT_LOJA")
	cCliente 	:= cCliOri
	cLoja		:= cLojOri

	
	dbselectarea("SEL")
	SEL->(DbSetOrder(8)) //EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO
	FOR nX := 1  TO oModelSEL:Length()
		
		cTipo	:= 	oModelSEL:GetValue("EL_TIPODOC",nX) 
		nValor  :=  oModelSEL:GetValue("EL_VALOR",nX)
		nMoneda := 	Val( oModelSEL:GetValue("EL_MOEDA",nX))
		cTpCred := 	oModelSEL:GetValue("EL_TPCRED",nX)
		cBanco	:= 	oModelSEL:GetValue("EL_BANCO", nX)
		cPrefixo:= 	oModelSEL:GetValue("EL_PREFIXO", nX)
		cNumero := 	oModelSEL:GetValue("EL_NUMERO", nX)
		cParcela:=	oModelSEL:GetValue("EL_PARCELA", nX)
		cBancoChq:= oModelSEL:GetValue("EL_BCOCHQ", nX)
		cAgenChq:=  oModelSEL:GetValue("EL_AGECHQ", nX)
		cContaChq:= oModelSEL:GetValue("EL_CTACHQ", nX)
		cTransit:= oModelSEL:GetValue("EL_TRANSIT", nX)
		
		
		//ALF
		If SEL->(DbSeek(xFilial("SEL")+cSerie+cRecibo+cTipo+cPrefixo+cNumero+cParcela))

			RecLock("SEL",.F.)
			
			SEL->EL_FILIAL:= xFilial("SEL")
			SEL->EL_SERIE := cSerie
			SEL->EL_DTDIGIT:= dDataBase
			SEL->EL_CANCEL := .F.
			SEL->EL_CLIENTE := cCliente
			SEL->EL_LOJA:= cLoja
			SEL->EL_COBRAD := cCobrador
			SEL->EL_RECPROV := cRecProv
			SEL->EL_CLIORIG := cCliOri
			SEL->EL_LOJORIG := cLojOri	
			//SEL->EL_VLMOED1:= Round( nValor * aTaxa[nMoneda] , MsDecimais(1))
			SEL->EL_TIPO	:= cTipo
			SEL->EL_RECIBO	:= cRecibo
			SEL->EL_NATUREZ := cNatureza
			
			For nJ := 1 To oModelSE1:Length()
				If oModelSE1:GetValue('OK', nJ ) // Esta Marcado
					SE1->(MsGoto(oModelSE1:GetValue("RECNO",nJ)))
					For nY  := 1 to len(aCamp)
						cNum 	:= aCamp[nY][1]
						cCampS 	:= aCamp[nY][2]
						&("EL_VLMOED" + cNum)  :=  oModelSE1:GetValue(cCampS,nJ)
					Next
				EndIf
			Next
			
			SEL->EL_RECIBO	:= cRecibo
			SEL->EL_MOEDA	:= STRZERO(Val(SEL->EL_MOEDA),2)			
			FN887GrTx( aTaxa ) // 
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Devido adaptacoes para documentos em transito ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SEL->EL_TRANSIT == "2" 
				SEL->EL_DTENTRA := dDataBase 		
				lNoDocTran := .T.
			Else
				lNoDocTran := .F.
			EndIf		
			MsUnlock()
			
			/*
			* Verifica se está implementado o tratamento de documentos em trânsito nos recibos de cobrança
			* Verificação dos tipos de documentos para cheques
			*/			
			If cTipo $ MVCHEQUE
				/*
				* Geração de Histórico de Cheques através do Recibos de Cobrança
				*/
				cSeqFRF := GetSx8Num("FRF","FRF_SEQ")

				FRF->(RecLock("FRF",.T.))
				FRF->FRF_FILIAL		:= xFilial("FRF")
				FRF->FRF_BANCO		:= cBancoChq
				FRF->FRF_AGENCIA	:= cAgenChq
				FRF->FRF_CONTA		:= cContaChq
				FRF->FRF_NUM		:= cNumero
				FRF->FRF_PREFIX		:= cPrefixo
				FRF->FRF_CART		:= "R"
				FRF->FRF_DATPAG		:= dDataBase 
				FRF->FRF_CLIENT	:= SEL->EL_CLIENTE
				FRF->FRF_LOJA	:= SEL->EL_LOJA
				FRF->FRF_NUMDOC	:= SEL->EL_RECIBO
				If cTransit  == "1"				    
					FRF->FRF_MOTIVO		:= "A0"
					FRF->FRF_DESCRI		:= STR0036 //"Entrada de Cheque via Recibo de Cobro"
				ElseIf cTransit  == "2"
					FRF->FRF_MOTIVO		:= "A1"
					FRF->FRF_DESCRI		:= STR0037 //"Entrada de Cheque em Transito via Recibo de Cobro"
				EndIf
				FRF->FRF_SEQ		:= cSeqFRF
				FRF->(MsUnLock())

				If  __lSX8
					While ( GetSX8Len() > nSaveSx8 )
						ConfirmSX8()
					End
				Endif
			
			EndIf
		
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calculo da Comissao do Cobrador caso o mesmo seja informado no Recibo e grava no ³
		//³arquivo SEX                                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cCobrador)
			FN887Com()
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravação da tabela de Cheques - Controle de Cheques          .                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SEL->EL_TIPODOC == "CH" .and. lNoDocTran   
			FN887SEF(cCredMed)
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gerar registro no SE1 se sao cheques ou pagtos sem movimentação imediata.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		/*If cTipo $ cCredMed .and. lNoDocTran
			Fin840SE1(cCliente,cLoja,aTaxa,"3",cSerie,cRecibo)
		EndIf
		*/
		
		If cTpCred $ "1|2" .Or. cTipo $ cCredInm
			//Valida a gravação do modelo de baixa ou movimento bancário.
			If !FaGrvSE5(2,cTpCred,cNatureza,cProc,nX, oModelFJT, oModelSEL, oModelSE1)
				DisarmTransaction()
				Return .F.
			EndIf
	        
	        If FinProcITF( SE5->(Recno()),1,,,,,cNatureza ) .AND. lRetCkPG(3,,cBanco)
	           FinProcITF( SE5->(Recno()),3,SE5->E5_VALOR, .F.,,,cNatureza,@aRecnoITF)
	        EndIf				
		EndIf
		/*
		If ExistBlock("FA087INC")
			ExecBlock("FA087INC",.F.,.F.)
		Endif
		*/
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calculo da Comissao do Cobrador caso o mesmo seja informado no Recibo e grava no ³
		//³arquivo SEX                                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		/*If !Empty(cCobrador)
	   		Fa840Com()
		  EndIf */	

	Next nX
	
	
	For nX := 1 To oModelSE1:Length()
		
		If oModelSE1:GetValue('OK', nX ) // Esta Marcado
			cDiario := oModelFJT:GetValue("FJT_RECPRV")
		
			SE1->(MsGoto(oModelSE1:GetValue("RECNO",nX)))
			
			RecLock("SE1",.F.)
			SE1->E1_BAIXA 	:=	dDataRef
			SE1->E1_MOTBX	:=oModelSE1:GetValue("E1_MOTBX",nX)
			SE1->E1_MOVIMEN	:=dDataRef 
			SE1->E1_SALDO	:=SE1->E1_SALDO - oModelSE1:GetValue("E1_CANCEL",nX)
			nDescoSlv	:= SE1->E1_DESCONT
			nMultaSlv	:= SE1->E1_MULTA
			nJurosSlv	:= SE1->E1_JUROS
			//nVlLiqSlv	:= SE1->E1_VALLIQ
			SE1->E1_DESCONT	:=	oModelSE1:GetValue("E1_DESCONT",nX)
			SE1->E1_MULTA	:= oModelSE1:GetValue("E1_MULTA",	nX)
			SE1->E1_JUROS	:= oModelSE1:GetValue("E1_JUROS",	nX)
			SE1->E1_VALLIQ	:=oModelSE1:GetValue("E1_CANCEL",nX) //- oModelSE1:GetValue("E1_DESCONT",nX) + oModelSE1:GetValue("E1_JUROS",	nX) + oModelSE1:GetValue("E1_MULTA",	nX) 
			SE1->E1_SERREC  :=cSerie
			SE1->E1_RECIBO	:=cRecibo
			SE1->E1_DTACRED	:=dDataRef
			SE1->E1_STATUS	:= IF(SE1->E1_SALDO<=0,"B","A")
			SE1->E1_NOMCLI := SA1->A1_NOME
			
			
			//--DUDAS abatimento O DESCUENTO 
			//+--------------------------------------------------------------+
			//¦ Baixar titulos de abatimento se for baixa total              ¦
			//+--------------------------------------------------------------+
			IF SE1->E1_SALDO > 0 .And. SE1->E1_SALDO == nTotAbat .And. !(SE1->E1_TIPO$ MV_CPNEG)
		
				E1_SALDO := 0
			    E1_STATUS 	:= "B"
				cTitulo  := xFilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA
				aAreaSE1 := GetArea()
				SE1->(DbSetOrder(1))
				
				If DbSeek(cTitulo )
					While !SE1->(EOF()) .And. xFilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA==cTitulo
						If SE1->E1_TIPO $ MVABATIM
							RecLock("SE1",.F.)
							Replace E1_SALDO    With 0
							Replace E1_BAIXA    With dDataBase
							Replace E1_MOVIMEN  With dDataBase
							SE1->(MsUnLock())
						EndIf
						dbSkip()
					Enddo
				EndIf
				RestArea(aAreaSE1)
		    EndIf
		    
			MsUnlock()
			
			//Valida a gravação dos movimentos com uso do modelo de baixa ou movimento bancário.	
			If !FaGrvSE5(1,,,cProc,nX)
				DisarmTransaction()
				Return .F.
			EndIf
		
			DbSelectArea("SEL")
			RecLock("SEL",.T.)
			EL_FILIAL   := xFilial("SEL") //SE1->E1_FILIAL
			EL_TIPODOC  := "TB"
			EL_PREFIXO  := SE1->E1_PREFIXO
			EL_NUMERO   := SE1->E1_NUM
			EL_PARCELA  := SE1->E1_PARCELA
			EL_TIPO   	:= SE1->E1_TIPO
			EL_BCOCHQ 	:= SE1->E1_BCOCHQ
			EL_AGECHQ   := SE1->E1_AGECHQ
			EL_CTACHQ   := SE1->E1_CTACHQ
			EL_EMISSAO  := SE1->E1_EMISSAO
			EL_DTDIGIT  := dDataBase
			EL_DTVCTO   := SE1->E1_VENCREA
			EL_NATUREZ  := SE1->E1_NATUREZ
			EL_MOEDA    := STRZERO(SE1->E1_MOEDA,2)
			//EL_VLMOED1 	:= Round((SE1->E1_VALLIQ)*aTaxa[Max(1,SE1->E1_MOEDA)],MsDecimais(1))
			For nY  := 1 to len(aCamp)
				cNum := aCamp[nY][1]
				cCampS := aCamp[nY][2]
				&("EL_VLMOED" + cNum)  :=  oModelSE1:GetValue(cCampS,nX)
			Next
			EL_DESCONT  := SE1->E1_DESCONT
	   		EL_MULTA    := SE1->E1_MULTA
	   		EL_JUROS    := SE1->E1_JUROS
			EL_VALOR    := SE1->E1_VALLIQ
			EL_CLIENTE 	:= SE1->E1_CLIENTE
			EL_LOJA	 	:= SE1->E1_LOJA
			EL_SERIE    := cSerie
			EL_RECIBO 	:= cRecibo
			EL_COBRAD	:=	cCobrador
			EL_RECPROV	:=	cRecProv
			EL_CLIORIG	:=	cCliOri
			EL_LOJORIG	:=	cLojOri     
	
			F087AGrvTx( aTaxa )
			MsUnlock()
		
			SE1->(MsGoto(oModelSE1:GetValue("RECNO",nX)))
			RecLock("SE1",.F.)	
			E1_DESCONT	+= nDescoSlv
			E1_MULTA	+= nMultaSlv
			E1_JUROS	+= nJurosSlv
			SE1->(MsUnlock())
		EndIf
	NEXT	


//Falta  NCC ALF
//If lGerNCC
//EndIf
	
If !SuperGetMV('MV_SERREC') 
	If  __lSX8
		While ( GetSX8Len() > nSaveSx8 )
			ConfirmSX8()
		End
	Endif
Else
	//Grava Nr do proximo Recibo da tabela RN no SX5.
	DbSelectArea("SX5")
	DbSetOrder(1)
	If DbSeek( xFilial("SX5")+"RN"+cSerie )
		//Verifica se nao foi atualizado com um numero de recibo mais novo (outra estacao)
		If X5_DESCRI <  StrZero((Val(cRecibo)+1),TamSX3("EL_RECIBO")[1])
			RecLock("SX5",.F.)
			Replace X5_DESCRI  With StrZero((Val(cRecibo)+1),TamSX3("EL_RECIBO")[1])
			Replace X5_DESCENG With StrZero((Val(cRecibo)+1),TamSX3("EL_RECIBO")[1])
			Replace X5_DESCSPA With StrZero((Val(cRecibo)+1),TamSX3("EL_RECIBO")[1])
			MsUnlock() 
		Endif
	EndIf	
EndIf

//Contabiliza
FNA887Cont()

lCancel:=.F.


dbCommit() 
ConfirmSX8()

End Transaction

	
		//--------------------------------------------------------------
		//  inclusao de Recibos.
		//--------------------------------------------------------------
ELSEIf nOperation == 4 //editar

	FN887Edit(oModelSEL,oModelFJT,lDigita,lGeraLanc,lAglutina)
	
EndIf
	

	
Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} GridLinePre
Metodo de prï¿½ validaï¿½ï¿½o da linha da Grid.

Grid line pre validation method.

@author Guilherme Spadaccia

@since 06/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Method GridLinePreVld(oSubModel, cModelID, nLine, cAction, cId, xValue, xCurrentValue) Class FINA887EventDEF
Local lRet := .T.

If cModelID == "SE1DETAIL" .and. lRet == .F.

	//lRet := .F.
	//Help("",1,"VALID",,"Only pair quantities are accepted",1,0)
	Help( ,, "Aviso",, "prueba ",1, 0 )
	
EndIf

Return lRet



Static Function FaGrvSE5(nTipo,cTpCred,cNatureza,cProc,nPosLin, oModelFJT, oModelSEL, oModelSE1)
Local lAdiantamento:=.F.
Local nTxMoeda := 0   
Local nMoedaF := 1
Local lGrvMov := .T.
Local oModMovBco	:= Nil
Local oFK5MovBco	:= Nil
Local oFKAMovBco	:= Nil
/*Local oModel 		:= FWModelActivate() 
Local oModelFJT 	:= oModel:GetModel('FJTMASTER')
Local oModelSEL 	:= oModel:GetModel('SELDETAIL')
Local oModelSE1 	:= oModel:GetModel('SE1DETAIL')
*/
/*
 * Reestrutura das tabelas do processo de movimento bancário
 */
Local oModelMov	:= FWLoadModel("FINM030") //Model de Mov. Bco.
Local oSubFKA		:= Nil	//RELACIONAMENTO
Local oSubFK5		:= Nil //MOVTO BANCARIO
Local oSubFK6     := Nil //MOVTO acessoorios
Local cFilSE5		:= FWxFilial("SE5")
Local cCamposE5	:= ""
Local cIdFK5		:= ""
Local cLog			:= ""
Local nTamHist    := TamSX3("FK5_HISTOR")[1]
Local cHistMov    	:= ""   
Local lRet			:= .T. //Validação do Modelo
Local aAlt := {}
Local cFilFK6		:= FWxFilial("FK6")
Local cIdFK2		:= ''
Local cChaveCH 	:= ""


//Local nPJurCalc	:= AScan(aCposSE1,"nJurosCalc")
//Local nPMulCalc	:= AScan(aCposSE1,"nMultaCalc")
//Local nPDescCalc:= AScan(aCposSE1,"nDescCalc")
local lExistFKD	:= ExistFunc("FAtuFKDBx")
nJurosCalc 	:= 0
nMultaCalc	:= 0
nDescCalc	:= 0
	
Private aBaixas		:= {}

Default cProc 		:= ""
Default nPosLin		:= 0


If nTipo==1


	lAdiantamento := .F.
	nDescont	  := SE1->E1_DESCONT * aTaxa[Max(SE1->E1_MOEDA,1)]
	nJuros		  := SE1->E1_JUROS   * aTaxa[Max(SE1->E1_MOEDA,1)]
	nMulta		  := SE1->E1_MULTA   * aTaxa[Max(SE1->E1_MOEDA,1)]
	nValRec		  := SE1->E1_VALLIQ  * aTaxa[Max(SE1->E1_MOEDA,1)]

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Taxa da moeda: calcula segundo valores do titulo SE1         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTxMoeda := Round( SE1->E1_VLCRUZ/SE1->E1_VALOR , TamSx3("M2_MOEDA"+AllTrim(STR(SE1->E1_MOEDA)))[2] )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³A correcao monetaria nao deve ser gravada pois os pagamentos sao feitos em bloco,    ³
	//³e nao temos como saber se o titulo foi pago com a mesma moeda (neste caso nao existe ³
	//³correcao monetaria) ou com outra moeda diferente.                                    ³
	//³A correcao eh tratada nos relatorios.                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nCM			:=	0
	nValToler	:=	0
	cLoteFin	:= GetSx8Num("SE5", "E5_LOTE", "E5_LOTE" + cEmpAnt)
	If lAdiantamento
		cBanco		:= SE1->E1_PORTADO
		cAgencia	:= SE1->E1_AGEDEP
		cConta		:= SE1->E1_CONTA
	Else
		cBanco		:= ""
		cAgencia	:= ""
		cConta		:= ""
	Endif
	nValEstrang	:= SE1->E1_VALLIQ
	dBaixa  	:= SE1->E1_DTACRED
	cMotBx		:= IF(Empty(SE1->E1_MOTIVO),"NOR",SE1->E1_MOTIVO)
	cHist070	:="Valor recebido por Recibo " + cRecibo + "-" + cSerie //"Valor recebido por Recibo "
	nMoedaF:= If(SA1->A1_MOEDALC > 0,SA1->A1_MOEDALC,Val(GetMV("MV_MCUSTO")))
	nTotAbat := 0
	
	//Atualiza saldo dos valores acessórios (FKD)
	If lExistFKD
		FAtuFKDBx(.F.)
	EndIf
	
	//nDescCalc 	:= aLinSe1[nPosLin][nPDescCalc]
	//nJurosCalc 	:= aLinSe1[nPosLin][nPJurCalc]
	//nMultaCalc 	:= aLinSe1[nPosLin][nPMulCalc]			
	
	FA070Mov(.T.,.T.,lAdiantamento,SE1->E1_DTACRED,@aBaixas,,,aTaxa[Max(SE1->E1_MOEDA,1)],,,,,cProc)
	ConfirmSX8()
	AtuSalDup(IIf(SE1->E1_TIPO$MV_CRNEG+"/"+MVRECANT,"+","-"),SE1->(E1_VALLIQ+E1_DESCONT-E1_JUROS-E1_MULTA),SE1->E1_MOEDA,SE1->E1_TIPO,aTaxa[nMoedaF],dDataBase)
	dbSelectArea("SE1")
	nSalvRec	:= SE1->(RecNo())
	cNum	  	:= SE1->E1_NUM
	cPrefixo	:= SE1->E1_PREFIXO
	cParcela	:= SE1->E1_PARCELA
	cCliente	:= SE1->E1_CLIENTE
	cLoja     	:= SE1->E1_LOJA
	cTipo   	:= ""
	//If lCarga
		//OmsGrvDAM(nSalvRec,SE5->E5_SEQ,cCarga,cSeqcar,cRecibo,"1")
	//EndIf
	If SuperGETMV("MV_TPCOMIS") == "O"
		aBaixas:={}
		If UsaSeqCor()
			AAdd(aDiario,{"SE5",SE5->(Recno()),cDiario,"E5_NODIA","E5_DIACTB"})
  		EndIf
		AAdd(aBaixas,{SE5->E5_MOTBX,SE5->E5_SEQ,SE5->(Recno()),,SE1->E1_VEND1})
		Pergunte("AFI440",.F.)
		Fa440CalcB(aBaixas,.F.,.F.,"FINA087A",,,,.T.,SE1->(Recno()))
		Pergunte("FIN87A",.F.)
	Endif

	///numbor			
	aAlt := {}
    aadd( aAlt,{ STR0039 ,'','','',STR0040  + Alltrim(Transform(nValEstrang,PesqPict("SE5","E5_VALOR"))) })//"Baja vía recibo" //"Se realizó una baja por el valor de "
	///chamada da Função que cria o Histórico de Cobrança
	FinaCONC(aAlt)	

ElseIf nTipo==2
	
	/*If l087GrSE5
		lGrvMov := ExecBlock('F087GrSE5',.F.,.F.,{cTpCred})
	Endif
		*/
	If lGrvMov
		SE5->(DbSetOrder(3))//	E5_FILIAL+E5_BANCO+E5_AGENCIA+E5_CONTA+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+DtoS(E5_DATA)
		IF !(SE5->(DbSeek(xFilial("SE5")+oModelSEL:GetValue("EL_BANCO",nPosLin)+oModelSEL:GetValue("EL_AGENCIA",nPosLin)+oModelSEL:GetValue("EL_CONTA",nPosLin)+;
			oModelSEL:GetValue("EL_PREFIXO",nPosLin)+oModelSEL:GetValue("EL_NUMERO",nPosLin)+oModelSEL:GetValue("EL_PARCELA",nPosLin)+oModelSEL:GetValue("EL_TIPODOC",nPosLin)+ DTOS(oModelSEL:GetValue("EL_DTVCTO",nPosLin)))))
			oModMovBco := FWLoadModel("FINM030")
			oFKAMovBco := oModMovBco:GetModel("FKADETAIL")
			oFK5MovBco := oModMovBco:GetModel("FK5DETAIL")	
			oModMovBco:SetOperation(MODEL_OPERATION_INSERT)
			oModMovBco:Activate()		
			oModMovBco:SetValue( "MASTER", "E5_GRV", .T.)
			oModMovBco:SetValue( "MASTER", "IDPROC", cProc)
			oModMovBco:SetValue( "MASTER", "NOVOPROC", .F. ) //Informa que a inclusão não será feita com um novo número de processo
		Else
			Return
		Endif
	
		//Carrego model de movimento bancario
		oModelMov:SetOperation( MODEL_OPERATION_INSERT ) //Inclusao
		oModelMov:Activate()
		oModelMov:SetValue( "MASTER", "E5_GRV", .T. ) //habilita gravação de SE5
		oModelMov:SetValue( "MASTER", "IDPROC", cProc )
		oModelMov:SetValue( "MASTER", "NOVOPROC", .F. ) //Informa que a inclusão não será feita com um novo número de processo 
		
		oSubFK5	:= oModelMov:GetModel("FK5DETAIL")
		oSubFK6    := oModelMov:GetModel("FK6DETAIL")
		oSubFKA	:= oModelMov:GetModel("FKADETAIL")
	
		//Reposiciono o banco informado no Recibo
		SA6->(DbSetOrder(1))
		SA6->(DbSeek(xFilial()+oModelSEL:GetValue("EL_BANCO", nPosLin)+oModelSEL:GetValue("EL_AGENCIA", nPosLin)+oModelSEL:GetValue("EL_CONTA", nPosLin)))
	
		//Define os campos que não existem nas FKs e que serão gravados apenas na E5, para que a gravação da E5 continue igual
		cCamposE5 += " { "
		cCamposE5 += " {'E5_FILIAL'		,'" + cFilSE5 + "'}"
		cCamposE5 += ",{'E5_PREFIXO'	,'" + oModelSEL:GetValue("EL_PREFIXO",nPosLin) +"}"
		cCamposE5 += ",{'E5_NUMERO'		,'" + oModelSEL:GetValue("EL_NUMERO",nPosLin) + "'}"
		cCamposE5 += ",{'E5_PARCELA'	,'" + oModelSEL:GetValue("EL_PARCELA",nPosLin) + "'}"
		cCamposE5 += ",{'E5_CLIFOR'		,'" + oModelFJT:GetValue("FJT_CLIENT") + "'}"
		cCamposE5 += ",{'E5_LOJA'		,'" + oModelFJT:GetValue("FJT_LOJA") + "'}"
		cCamposE5 += ",{'E5_BENEF'		,'" + SE1->E1_NOMCLI + "'}"
		cCamposE5 += ",{'E5_TIPO'		,'" + oModelSEL:GetValue("EL_TIPODOC",nPosLin) + "'}"
		cCamposE5 += ",{'E5_DTDIGIT'	, STOD('" + DTOS(dDataBase) + "')}"
		cCamposE5 += ",{'E5_SERREC'		,'" + oModelFJT:GetValue("FJT_SERIE") + "'}"
		cCamposE5 += ",{'E5_VENCTO'		, STOD('" + DTOS(oModelSEL:GetValue("EL_DTVCTO",nPosLin)) + "')}"
		cCamposE5 += " } "
		If !oSubFKA:IsEmpty()
			oSubFKA:AddLine()
		EndIf
		cIdFK5 := FWUUIDV4()
		oSubFKA:SetValue( "FKA_IDORIG"  , cIdFK5 )
		oSubFKA:SetValue( "FKA_TABORI" , 'FK5' ) //Todo o recibo precisa do mesmo número de processo
		
		cHistMov := Left( STR0041 + oModelFJT:GetValue("FJT_RECIBO") + "-" + oModelFJT:GetValue("FJT_SERIE") , nTamHist )	//"Valor cobrado por recibo "
		oSubFK5:SetValue( "FK5_RECPAG", "R" )
		oSubFK5:SetValue( "FK5_HISTOR", cHistMov ) //"Valor recebido por Recibo "
		oSubFK5:SetValue( "FK5_DATA", oModelFJT:GetValue("FJT_EMISSA") ) 
		oSubFK5:SetValue( "FK5_DTDISP", IIf(cTpCred=="1",dDataRef,oModelSEL:GetValue("EL_DTVCTO",nPosLin)) )	// 1-Imediato  2-Vencimento
		oSubFK5:SetValue( "FK5_TPDOC", "VL" )
		oSubFK5:SetValue( "FK5_VLMOE2", oModelSEL:GetValue("EL_VALOR",nPosLin) )
		oSubFK5:SetValue( "FK5_ORDREC", oModelFJT:GetValue("FJT_RECIBO") )
		oSubFK5:SetValue( "FK5_MOEDA", StrZero( SA6->A6_MOEDA, 2) )
		oSubFK5:SetValue( "FK5_VALOR", xMoeda(oModelSEL:GetValue("EL_VALOR",nPosLin),Val(oModelSEL:GetValue("EL_MOEDA",nPosLin)),Max(SA6->A6_MOEDA,1),,,aTaxa[Val(oModelSEL:GetValue("EL_MOEDA",nPosLin))],aTaxa[Max(SA6->A6_MOEDA,1)]) )
		oSubFK5:SetValue( "FK5_BANCO", oModelSEL:GetValue("EL_BANCO",nPosLin) )
		oSubFK5:SetValue( "FK5_AGENCI", oModelSEL:GetValue("EL_AGENCIA",nPosLin) )
		oSubFK5:SetValue( "FK5_CONTA", oModelSEL:GetValue("EL_CONTA",nPosLin) )
		oSubFK5:SetValue( "FK5_SEQ", PadL("1",TamSX3("E5_SEQ")[1],"0") )
		oSubFK5:SetValue( "FK5_LA", "S" )
		oSubFK5:SetValue( "FK5_NATURE", cNatureza )	
		oSubFK5:SetValue( "FK5_TXMOED", aTaxa[Max(SA6->A6_MOEDA,1)] )
		oSubFK5:SetValue( "FK5_ORIGEM", FunName() )
		oSubFK5:SetValue( "FK5_FILORI", cFilAnt )


		//Informo os campos que devem ser gravados somente na SE5
		oModelMov:SetValue( "MASTER", "E5_CAMPOS", cCamposE5 )
		
		//Se for movimento de cheque, vincula o cheque no processo 	
		If oModelSEL:GetValue("EL_TIPODOC",nPosLin) == "CH"
			aAreaSEF := GetArea()
			//Verifica se o  possui ID se não ele cria
			dbSelectArea( "SEF" )
			dbSetOrder( 1 )

			If msSeek( xFilial("SEF") + oModelSEL:GetValue("EL_BCOCHQ",nPosLin) + oModelSEL:GetValue("EL_AGECHQ",nPosLin) + oModelSEL:GetValue("EL_CTACHQ",nPosLin) + oModelSEL:GetValue("EL_NUMERO",nPosLin) )
				If Empty( SEF->EF_IDSEF )
					cChaveCH := FWUUIDV4()             
					Reclock( "SEF", .F. )
					SEF->EF_IDSEF	:= cChaveCH
					SEF->( msUnlock() )
				Else
					cChaveCH := SEF->EF_IDSEF
				Endif

				oFKAMovBco:AddLine()
				oFKAMovBco:SetValue( "FKA_IDORIG", cChaveCH )
				oFKAMovBco:SetValue( "FKA_TABORI", "SEF" )
			Endif

			RestArea( aAreaSEF )
		Endif
		
		
		If oModMovBco:VldData()
			oModMovBco:CommitData()
			
			If UsaSeqCor()
				AAdd(aDiario,{"SE5",SE5->(Recno()),cDiario,"E5_NODIA","E5_DIACTB"})
			EndIf
			
		
			nValToler	:= 0
			cBanco		:= oModelSEL:GetValue("EL_BANCO",nPosLin)
			cAgencia	:= oModelSEL:GetValue("EL_AGENCIA",nPosLin)
			cConta		:= oModelSEL:GetValue("EL_CONTA",nPosLin)
			cLoteFin	:= ""
			
			nValEstrang	:= SE1->E1_VALLIQ
			
			If SEL->EL_TPCRED == "1"
				dBaixa := dDataBase
			Else
				dBaixa := oModelSEL:GetValue("EL_DTVCTO",nPosLin)
			Endif	
					
			//cHist070:=STR0057+cReciboSE5+"-"+cSerieSE5 //"Valor recebido por Recibo "
			cHist070:=STR0038  + oModelFJT:GetValue("FJT_RECIBO") + "-" + oModelFJT:GetValue("FJT_SERIE")  //"Valor recebido por Recibo "
			
			IF !EMPTY(cBanco).And. MovBcoBx(cMotBx, .T.) .and. !lAdiantamento 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gravar Saldo Banc rio	        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AtuSalBco(cBanco,cAgencia,cConta,dBaixa,oModelSEL:GetValue("EL_VALOR",nPosLin),"+")
			EndIf
				
		Else
			lRet := .F.
			cLog := cValToChar(oModelMov:GetErrorMessage()[MODEL_MSGERR_IDFIELDERR]) + ' - '
			cLog += cValToChar(oModelMov:GetErrorMessage()[MODEL_MSGERR_ID]) + ' - '
			cLog += cValToChar(oModelMov:GetErrorMessage()[MODEL_MSGERR_MESSAGE])         	
			Help( ,,"MF087ASE5",,cLog, 1, 0 ) 
			lRet := .F.
			lMsErroAuto := .T.
		Endif
		oModMovBco:DeActivate()		
		/*	
		If oModelMov:VldData()
			oModelMov:CommitData()
			oModelMov:DeActivate()
		Else
			lRet := .F.
			cLog := cValToChar(oModelMov:GetErrorMessage()[MODEL_MSGERR_IDFIELDERR]) + ' - '
			cLog += cValToChar(oModelMov:GetErrorMessage()[MODEL_MSGERR_ID]) + ' - '
			cLog += cValToChar(oModelMov:GetErrorMessage()[MODEL_MSGERR_MESSAGE])         	
			Help( ,,"MF087ASE5",,cLog, 1, 0 ) 
		Endif
		
		If UsaSeqCor()
			AAdd(aDiario,{"SE5",SE5->(Recno()),cDiario,"E5_NODIA","E5_DIACTB"})
		EndIf
		
		nValToler	:= 0
		cBanco		:= oModelSEL:GetValue("EL_BANCO",nPosLin)
		cAgencia	:= oModelSEL:GetValue("EL_AGENCIA",nPosLin)
		cConta		:= oModelSEL:GetValue("EL_CONTA",nPosLin)
		cLoteFin	:= ""
		
		If SEL->EL_TPCRED == "1"
			dBaixa := dDataBase
		Else
			dBaixa := oModelSEL:GetValue("EL_DTVCTO",nPosLin)
		Endif				

		cHist070:="Valor cobrado por recibo " + oModelFJT:GetValue("FJT_RECIBO") + "-" + oModelFJT:GetValue("FJT_SERIE")  //"Valor recebido por Recibo "
	
		IF !EMPTY(cBanco).And. MovBcoBx(cMotBx, .T.) .and. !lAdiantamento 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar Saldo Banc rio	        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AtuSalBco(cBanco,cAgencia,cConta,dBaixa,oModelSEL:GetValue("EL_VALOR",nPosLin),"+")
		EndIf
	*/
	EndIf		
Endif

Return lRet
//-----------------------------------------------------------------------/////////////////
//-----------------------------------------------------------------------/////////////////
//-----------------------------------------------------------------------/////////////////
//-----------------------------------------------------------------------/////////////////
Static Function FN887Com() 

	Local aCpoSEX:={}
	
	SAQ->(dbGoto(nRecnoSAQ))
	//SE MUDAR ALGUMA POSICAO DO ARRAY ABAIXO, PRECISA CORRIGIR TB NOS FONTES FINA016/FINA87A/FINA088.
	AADD(aCpoSEX,SEL->EL_COBRAD )
	AADD(aCpoSEX,SEL->EL_SERIE )
	AADD(aCpoSEX,SEL->EL_RECIBO )
	AADD(aCpoSEX,SEL->EL_DTDIGIT )
	AADD(aCpoSEX,SEL->EL_CLIORIG)
	AADD(aCpoSEX,SEL->EL_LOJORIG )
	AADD(aCpoSEX,SEL->EL_VALOR  )
	AADD(aCpoSEX, SAQ->AQ_COMIS)
	AADD(aCpoSEX,Val(SEL->EL_MOEDA))
	AADD(aCpoSEX,(SEL->EL_VALOR ) *(SAQ->AQ_COMIS/100) )
	AADD(aCpoSEX,SEL->EL_TIPODOC )	
	AADD(aCpoSEX,SEL->EL_NUMERO)
	
	Fa016Calc(aCpoSEX)	

Return()



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ FINA841  º Autor ³Alfredo Medrano     º Data ³  19/02/2018 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Salva os dados alterados nos itens do recibo de cobrança   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³oGetSEL : Objeto do Grid com itens alterados do recibo      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN - Módulo Financeiro (Argentina)                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FN887Edit(oModelSEL,oModelFJT,lDigita,lGeraLanc,lAglutina)

Local aArea			:= GetArea()
Local nContCols 	:= 0
Local nX			:= 0
Local cSerie		:= ""
Local cTpDoc		:= ""
Local cPrefixo		:= ""
Local cNumero		:= ""
Local cParcela		:= ""
Local cCheque		:= ""
Local cBcoChq		:= ""
Local cAgeChq		:= ""
Local cCtaChq		:= ""
Local cPostal 		:= ""
Local cEndoss		:= ""
Local cCGC			:= ""
Local dEmissa		:= CTOD("  /  /  ")
Local dVencto		:= CTOD("  /  /  ")
Local aHedSEL := {}
/*
 * Variáveis utilizadas para a Contabilização
 */
Local aFlagCTB 	:= {}
Local lUsaFlag	:= GETMV( "MV_CTBFLAG" , .T. , .F. )
Local lUsaSeqCor:= UsaSeqCor()
Local aDiario	:= {}
Local cDiario	:= CTBAVerDia()
Local cLoteFin	:= ""
Local cArquivo	:= ""
Local nTotal	:= 0
Local nHdlPrv	:= 0
Local nLinha	:= 1
Local nLinAlt := 0
Local nRecSEL := 0


If lUsaSeqCor
	If !CTBvldDiario(cDiario,dDataBase)
		Return .F.
	Endif
Endif

DbSelectArea("SEL")
SEL->(DbSetOrder(8)) //EL_FILIAL+EL_SERIE+EL_RECIBO+EL_TIPODOC+EL_PREFIXO+EL_NUMERO+EL_PARCELA+EL_TIPO

DbSelectArea("SEF")
SEF->(DbSetOrder(3)) // Filial + Prefixo do Título + Número do Título + Parcela do Título + Tipo do Título + Número do Cheque + Seqüência do Cheque

/*
 * Busca da numeração do Lote de Contabilização do módulo do Financeiro
 */
dbSelectArea("SX5")
SX5->(DbSeek(xFilial("SX5")+"09FIN"))
cLoteFin := Iif(SX5->(Found()),AllTrim(X5DESCRI()),"FIN")

/*
 * Inicializa integração com o módulo SIGAPCO
 */
PcoIniLan("000361")

/*
 * Cria o Header a Contabilização
 */

nHdlPrv := HeadProva(cLoteFin,FunName(),Substr(cUsuario,7,6),@cArquivo)



BEGIN TRANSACTION

cSerie := oModelFJT:getvalue("FJT_SERIE")
cRecibo := oModelFJT:getvalue("FJT_RECIBO")

/*
Tipo da informação:
 MODEL_GRID_LINECHANGED_ALL Todas as linhas modificadas
 MODEL_GRID_LINECHANGED_INSERTED Somente as linhas inseridas
 MODEL_GRID_LINECHANGED_UPDATED Somente as linhas alteradas
 MODEL_GRID_LINECHANGED_DELETED Somente as linhas excluidas
*/
//aAltera := oModelSEL:GetLinesChanged(MODEL_GRID_LINECHANGED_UPDATED)
aHedSEL := aclone(oModelSEL:aHeader)
For nContCols := 1 To len(aAltera)

nLinAlt := aAltera[nContCols][1]

//EDITAR SOLO --> EL_NUMERO, EL_DTVCTO, EL_BCOCHQ, EL_AGECHQ, EL_CTACHQ, EL_ENDOSSA, EL_EMISREC, EL_CGC 
	nRecSEL := oModelSEL:GetValue("RECNO",nLinAlt)	
	cTpDoc	:= 	oModelSEL:GetValue("EL_TIPODOC",nLinAlt)			// Tipo do Documento
	cPrefixo:= oModelSEL:GetValue("EL_PREFIXO", nLinAlt)			// Prefixo do Título a Receber
	cNumero	:= oModelSEL:GetValue("EL_NUMERO", nLinAlt)			// Número do Título
	cParcela:= oModelSEL:GetValue("EL_PARCELA", nLinAlt)			// Parcela do Título a Receber
	cBcoChq	:= oModelSEL:GetValue("EL_BCOCHQ",nLinAlt) 				// Banco do Cheque
	cAgeChq	:= oModelSEL:GetValue("EL_AGECHQ", nLinAlt)				// Agência do Cheque
	cCtaChq	:= oModelSEL:GetValue("EL_CTACHQ", nLinAlt)				// C/C do Cheque
	//cCheque	:= oModelSEL:GetValue("E1_NUM",nLinAlt) 			// Número do Cheque	
	cEndoss	:= oModelSEL:GetValue("EL_ENDOSSA",nLinAlt)   		 	// Endossa
	cCGC	:= oModelSEL:GetValue("EL_CGC",nLinAlt)     			// Cuit do Firmante (CPF/CNPJ)
	dEmissa	:= oModelSEL:GetValue("EL_EMISSAO",nLinAlt)   			// Data de Emissão do Cheque
	dVencto	:= oModelSEL:GetValue("EL_DTVCTO",nLinAlt)  		
	cCheque := aAltera[nContCols][2]

	//IF !EOF() 
	SEL->(DbGoTo(nRecSEL))
	IF !SEL->(EOF()) 	
		
		If cTpDoc == 'CH'
	
 			Do Case
				Case VerPadrao("5BY")    // Novo Lancto
					cPad576 := "5BY"     //Estorno cheque
					lPad576 := VerPadrao(cPad576)
					cPad575 := "5BQ"     //Novo cheque
					lPad575 := VerPadrao(cPad575)
				OtherWise				 //	Antigo Lancto
					cPad576 := "576" 	 //Estorno do cheque
					lPad576 := VerPadrao(cPad576)
					cPad575 := "575"     //Novo cheque
					lPad575 := VerPadrao(cPad575)
			EndCase

			/*
			 * Estorna os lançamentos nas contas orçamentárias do SIGAPCO
			 */
			PcoDetLan("000361","07","FINA887")
			/*
			 * Grava os lançamentos nas contas orçamentárias do SIGAPCO
			 */
			PcoDetLan("000361","01","FINA887")

            /*
             * Se o ambiente do protheus utiliza as flags do CTB, armazaenar as informações do lançamento contábil
             */
         	If lUsaFlag
				aAdd( aFlagCTB, {"EL_LA", "S", "SEL", SEL->( Recno() ), 0, 0, 0} )
			EndIf

			/*
             * Se o ambiente do protheus utiliza CORRELATIVO do CTB, armazaenar as informações do lançamento contábil
             */
			If lUsaSeqCor
				aAdd(aDiario,{"SEL",nRecSEL,cDiario,"EL_NODIA","EL_DIACTB"})
			EndIf

            /*
             * Grava os detalhes dos lançamentos da contabilização de estorno do cheque
             */
   	   		If nHdlPrv >0 .And.lPad576
				nTotal += DetProva(nHdlPrv,;
								cPad576,;
								FunName(),;
								cLoteFin,;
								@nLinha,;
			                    /*lExecuta*/,;
			                    /*cCriterio*/,;
			                    /*lRateio*/,;
			                    /*cChaveBusca*/,;
			                    /*aCT5*/,;
			                    /*lPosiciona*/,;
			                    @aFlagCTB,;
			                    /*aTabRecOri*/,;
			                    /*aDadosProva*/ )
			Endif
			/*
             * Grava os detalhes dos lançamentos da contabilização do novo cheque
             */
			If nHdlPrv >0 .And. lPad575
				nTotal += DetProva(nHdlPrv,;
								cPad575,;
								FunName(),;
								cLoteFin,;
								@nLinha,;
			                    /*lExecuta*/,;
			                    /*cCriterio*/,;
			                    /*lRateio*/,;
			                    /*cChaveBusca*/,;
			                    /*aCT5*/,;
			                    /*lPosiciona*/,;
			                    @aFlagCTB,;
			                    /*aTabRecOri*/,;
			                    /*aDadosProva*/ )

			Endif

			
			
			If SEF->(DbSeek( xfilial("SEF") + cPrefixo + PADR(cRecibo,TamSx3('EF_TITULO')[1]) + cParcela + PADR(cTpDoc,TamSx3('EF_TIPO')[1]) + cCheque ) )
				/*
				 * Atualização de dados no cheque recebido
				 */
				SEF->(RecLock("SEF",.F.))
				SEF->EF_NUM 		:= cNumero
				SEF->EF_BANCO		:= cBcoChq
				SEF->EF_AGENCIA		:= cAgeChq
				SEF->EF_CONTA		:= cCtaChq
				SEF->EF_CPFCNPJ 	:= cCGC
				SEF->EF_DATA		:= dEmissa
				SEF->EF_VENCTO		:= dVencto
				SEF->EF_TERCEIR		:= Iif(SEL->EL_TERCEIR == "1",.T.,.F.)
				SEF->EF_ENDOSSA		:= cEndoss
				SEF->(MsUnLock())
			EndIf

		EndIf
	EndIf
		
Next nContCols

END TRANSACTION

/*
 * Finaliza a integração com o módulo SIGAPCO
 */
PcoFinLan("000361")

If nHdlPrv > 0
	RodaProva(	nHdlPrv, nTotal )
	cA100Incl(	cArquivo,;
				nHdlPrv,;
				3 /*nOpcx*/,;
				cLoteFin,;
				lDigita,;
				lAglutina,;
				lGeraLanc,;
				dDatabase,;
				/*dReproc*/,;
				@aFlagCTB,;
				/*aDadosProva*/,;
				aDiario )
Endif

aAltera := {}
RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FN887SEF ºAutor  ³Jair Ribeiro        º Data ³  08/18/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gerar registro no SEF para cheques						  º±±
±±º          ³ 							                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FN887SEF(cCredInm)

	Local nDias		:= Val(SEL->EL_ACREBAN)
	Local dBase		:= SEL->EL_DTVCTO
	Local aFeriados	:= RetFeriados() 
	Default cCredInm := ""
	
	While nDias > 0
		dBase++
		If Ascan(aFeriados,Dtos(dBase)) == 0 .And. Dow(dBase) <> 1 .And. Dow(dBase) <> 7
			nDias--
		EndIf
	EndDo
	If AliasInDic("SEF")
		SEF->(RecLock("SEF", .T.))
		Replace SEF->EF_FILIAL		WITH xFilial("SEF")
		Replace SEF->EF_BANCO		WITH SEL->EL_BCOCHQ
		Replace SEF->EF_AGENCIA		WITH SEL->EL_AGECHQ
		Replace SEF->EF_CONTA		WITH SEL->EL_CTACHQ
		Replace SEF->EF_NUM			WITH SEL->EL_NUMERO
		Replace SEF->EF_VALOR		WITH SEL->EL_VALOR
		Replace SEF->EF_BENEF		WITH SM0->M0_NOMECOM
		Replace SEF->EF_CART		WITH "R"  
		Replace SEF->EF_LA			WITH "S"  
		Replace SEF->EF_LIBER		WITH "S"
		Replace SEF->EF_SEQUENC		WITH "01"
		Replace SEF->EF_TEL			WITH GetAdvFVal("SA1","A1_TEL",xFilial("SA1")+PadR(SEL->EL_CLIENTE,TamSx3("A1_COD")[1])+PadR(SEL->EL_LOJA,TamSx3("A1_LOJA")[1]),1,"")
		Replace SEF->EF_PREFIXO		WITH SEL->EL_PREFIXO
		Replace SEF->EF_TITULO		WITH SEL->EL_RECIBO
		Replace SEF->EF_TIPO		WITH SEL->EL_TIPODOC
		Replace SEF->EF_PARCELA		WITH SEL->EL_PARCELA
		Replace SEF->EF_CLIENTE		WITH SEL->EL_CLIENTE
		Replace SEF->EF_LOJACLI		WITH SEL->EL_LOJA
		Replace SEF->EF_TERCEIR		WITH .F.
		Replace SEF->EF_EMITENT		WITH GetAdvFVal("SA1","A1_NOME",xFilial("SA1")+PadR(SEL->EL_CLIENTE,TamSx3("A1_COD")[1])+PadR(SEL->EL_LOJA,TamSx3("A1_LOJA")[1]),1,"")
		Replace SEF->EF_CPFCNPJ		WITH GetAdvFVal("SA1","A1_CGC",xFilial("SA1")+PadR(SEL->EL_CLIENTE,TamSx3("A1_COD")[1])+PadR(SEL->EL_LOJA,TamSx3("A1_LOJA")[1]),1,"")
		Replace SEF->EF_HIST   		WITH STR0042 + SEL->EL_RECIBO //"Recibo "
		Replace SEF->EF_ORIGEM		WITH "FINA887"  
		Replace SEF->EF_IDSEF 		WITH FWUUIDV4() //Identificador Unico do Titulo
		If SEL->EL_TIPO $ cCredInm
			Replace SEF->EF_STATUS  WITH "04"
		Else
			Replace SEF->EF_STATUS  WITH "01"
		Endif
		Replace SEF->EF_NATUR		WITH SEL->EL_NATUREZA
		Replace SEF->EF_PORTADO		WITH SEL->EL_BANCO 
		Replace SEF->EF_ENDOSSA		WITH SEL->EL_ENDOSSA
		Replace SEF->EF_TERCEIR		WITH Iif(SEL->EL_TERCEIR == "2",.T.,.F.)
		If SEF->EF_ENDOSSA=="1"
			Replace SEF->EF_CPFCNPJ	WITH SEL->EL_CGC
		Endif
		
		SEF->(MSUnlock())
	EndIf

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Fa840Cont ºAutor  ³Microsiga           º Data ³  03/23/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FNA887Cont()
	
	Local nHdlPrv	:=0
	Local cKeyImp 	:= ""
	Local cAlias	:= ""
	Local lAchou	:=.F.       
	Local aFlagCTB 	:= {}
	Local lUsaFlag	:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/) 
	Local nXE5 		:=0
	Local cPadrao 	:= ""
	Local cLoteCom := ""
	Local cArquivo := ""
	
	nTotalLanc		:=0
	cArquivo		:= ""
	nLinha 			:= 1

	If lGeraLanc

		//+--------------------------------------------------------------+
		//¦ Posiciona numero do Lote para Lancamentos do Financeiro      ¦
		//+--------------------------------------------------------------+
		dbSelectArea("SX5")
		dbSeek(xFilial()+"09FIN")
		cLoteCom:=IIF(Found(),AllTrim(X5DESCRI()),"FIN")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa Lancamento Contabil                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nHdlPrv := HeadProva( cLoteCom,;
		"FINA887" /*cPrograma*/,;
		Substr( cUsuario, 7, 6 ),;
		@cArquivo )

		If nHdlPrv <= 0
			Help(" ",1,"A100NOPROV")
		EndIf
	Else 
		Return
	EndIf

	If nHdlPrv > 0 .and. lGeraLanc

		//+--------------------------------------------------+
		//¦ Gera Lancamento Contab. para RECIBO.             ¦
		//+--------------------------------------------------+
		If lGeraLanc
			SEL->(DbSetOrder(8))
			SEL->(DbGotop())
			SEL->(DbSeek(xFilial("SEL")+cSerie+cRECIBO,.F.))
			Do while !SEL->(EOF()) .And. SEL->EL_SERIE==cSerie .And. SEL->EL_RECIBO==cRECIBO

				Do Case 
					Case SEL->EL_TIPODOC == "TB" .And. SEL->EL_TIPO $ MV_CRNEG+"/"+ MVRECANT .And. VerPadrao("5BN")
					lLancPad70 := .T. 
					cPadrao := "5BN" 
					Case SEL->EL_TIPODOC == "TB" .And. !(SEL->EL_TIPO $ MV_CRNEG+"/"+MVRECANT) .And. VerPadrao("5BO")
					lLancPad70 := .T.
					cPadrao := "5BO"			
					Case SEL->EL_TIPODOC == "RA" .And. VerPadrao("5BP")
					lLancPad70 := .T. 
					cPadrao := "5BP"
					Case SEL->EL_TIPODOC == "CH" .And. VerPadrao("5BQ")
					lLancPad70 := .T.  
					cPadrao := "5BQ"
					Case SEL->EL_TIPODOC == "DC" .And. VerPadrao("5BR")
					lLancPad70 := .T.
					cPadrao := "5BR"
					Case SEL->EL_TIPODOC == "EF" .And. VerPadrao("5BS")
					lLancPad70 := .T. 
					cPadrao := "5BS"
					Case SEL->EL_TIPODOC == "TF" .And. VerPadrao("5BT")
					lLancPad70 := .T.
					cPadrao := "5BT"
					Case SEL->EL_TIPODOC $ "RS/RL/RB/RI/RG/RR" .And. VerPadrao("5BU")
					lLancPad70 := .T.
					cPadrao := "5BU"
					Otherwise
					lLancPad70 := VerPadrao("575")
					cPadrao := "575"   
				EndCase			
				If lLancPad70
					SA6->(DbsetOrder(1))
					SA6->(DbSeek(xFilial("SA6")+SEL->EL_BANCO+SEL->EL_AGENCIA+SEL->EL_CONTA,.F.))

					SE1->(DbsetOrder(2))
					SE1->(DbSeek(xFilial("SE1")+SEL->EL_CLIORIG+SEL->EL_LOJORIG+SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPO,.F.))

					Do Case
						Case ( Alltrim(SEL->EL_TIPO) == Alltrim(GetSESnew("NCC")) )
						cAlias := "SF1"
						Case ( Alltrim(SEL->EL_TIPO) == Alltrim(GetSESnew("NDE")) )
						cAlias := "SF1"         
						Otherwise
						cAlias := "SF2"    
					EndCase
					cKeyImp := 	xFilial(cAlias)	+;
					SE1->E1_NUM		+;
					SE1->E1_PREFIXO	+;
					SE1->E1_CLIENTE	+;
					SE1->E1_LOJA			
					If ( cAlias == "SF1" )
						cKeyImp += SE1->E1_TIPO   
					Endif
					Posicione(cAlias,1,cKeyImp,"F"+SubStr(cAlias,3,1)+"_VALIMP1")
					lAchou:=.F.

					SE5->(DbSetOrder(2))
					//Nos casos de baixas parciais pelo recibo gera registros com a mesma chave.
					//A diferenca estah no campo E5_ORDREC(numero do recibo)		
					If SE5->(DbSeek(xFilial("SE5")+"BA"+SEL->EL_PREFIXO+SEL->EL_NUMERO+SEL->EL_PARCELA+SEL->EL_TIPO))
						While xFilial("SE5") == SE5->E5_FILIAL .And. SEL->EL_PREFIXO == SE5->E5_PREFIXO .And.;
						SEL->EL_NUMERO == SE5->E5_NUMERO .And. SEL->EL_PARCELA == SE5->E5_PARCELA .And.;
						SEL->EL_TIPO == SE5->E5_TIPO .And. SE5->E5_TIPODOC == "BA" .And.!SE5->(Eof()) .And. !lAchou
							If (SE5->E5_ORDREC == cRECIBO .And. SE5->E5_SERREC== cSerie )
								lAchou:=.T.
							Else
								SE5->(DbSkip())			
							EndIf

						EndDo
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Prepara Lancamento Contabil                                      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil 
						aAdd( aFlagCTB, {"EL_LA", "S", "SEL", SEL->( Recno() ), 0, 0, 0} )
					Endif
					nTotalLanc := nTotalLanc + DetProva( nHdlPrv,;
					cPadrao,;
					"FINA887" /*cPrograma*/,;
					cLoteCom,;
					@nLinha,;
					/*lExecuta*/,;
					/*cCriterio*/,;
					/*lRateio*/,;
					/*cChaveBusca*/,;
					/*aCT5*/,;
					/*lPosiciona*/,;
					@aFlagCTB,;
					/*aTabRecOri*/,;
					/*aDadosProva*/ )


					If UsaSeqCor()
						AAdd(aDiario,{"SEL",SEL->(Recno()),cDiario,"EL_NODIA","EL_DIACTB"})
					EndIf
				Endif	

				SEL->(DbSkip())
			EndDo
			
		Endif

		//+-----------------------------------------------------+
		//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
		//+-----------------------------------------------------+
		SEL->(DbSetOrder (8))
		SEL->(DbSeek(xFilial("SEL")+cSerie+cRecibo))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetiva Lan‡amento Contabil                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RodaProva(	nHdlPrv,; 
		nTotalLanc )

		lLanctOk := cA100Incl(	cArquivo,;
		nHdlPrv,;
		3 /*nOpcx*/,;
		cLoteCom,;
		lDigita,;
		lAglutina,;
		/*cOnLine*/,;
		/*dData*/,;
		/*dReproc*/,;
		@aFlagCTB,;
		/*aDadosProva*/,;
		aDiario )
		aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento


		If lLanctOk
			SEL->(DbSetOrder (8))
			If SEL->(DbSeek(xFilial("SEL")+cSerie+cRecibo))
				Do while SEL->EL_SERIE==cSerie .And. SEL->EL_RECIBO==cRecibo
					RecLock("SEL",.F.)
					Replace EL_LA With "S"
					MsUnLock()
					SEL->(DbSkip())
				Enddo
			EndIf
		Endif
	EndIf
	
Return


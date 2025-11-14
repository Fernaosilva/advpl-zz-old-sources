#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.ch'
#INCLUDE 'TMSXFUNF.ch'

//-------------------------------------------------------------------------------------------------
/*/ BIBLIOTECA DE FUNÇÕES USADAS PELAS ROTINAS DE DEMANDA
//-------------------------------------------------------------------------------------------------
/*/


//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMUpQtCDmd
Realiza a soma ou subtração das quantidades do contrato de demanda.

@param cFilial: filial do contrato de demanda.
@param cCod: código do contrato de demanda.
@param nQtd: quantidade a ser atualizada
@param nOper: indica qual a operação está sendo efetuada.
		1 = Inclusão de DEMANDA 
		2 = Exclusão de DEMANDA
		3 = Inclusão de PLANEJAMENTO DE DEMANDA
		4 = Exclusão de PLANEJAMENTO DE DEMANDA
		5 = Inclusão de PROGRAMAÇÃO DE CARGA
		6 = Exclusão de PROGRAMAÇÃO DE CARGA
		7 = Inclusão de VIAGEM
		8 = Exclusão de VIAGEM
		9 = Inclusão de RECUSA DE DEMANDA
@type function
@author Wander Horongoso
@version 12.1.17
@since 09/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Function TMUpQtCDmd(cFilCrt, cCod, nQtd, nOper) 
Local lRet := .T.
Local nSaldo := 0
Local aArea 

	If !Empty(cCod)
		
		aArea := DL7->(GetArea())
		
		dbSelectArea("DL7")
		dbSetOrder(1)
		
		If dbSeek(cFilCrt+cCod)
			RecLock("DL7",.F.)
		
			Do Case
				Case nOper == 1 				//Inclusão de DEMANDA 
					DL7->DL7_QTDDEM += nQtd
				Case nOper == 2 				//Exclusão de DEMANDA
					DL7->DL7_QTDDEM -= nQtd
				Case nOper == 3 				//Inclusão de PLANEJAMENTO DE DEMANDA
					DL7->DL7_QTDPLN += nQtd
					DL7->DL7_QTDDEM -= nQtd
				Case nOper == 4 				//Exclusão de PLANEJAMENTO DE DEMANDA
					DL7->DL7_QTDPLN -= nQtd
					DL7->DL7_QTDDEM += nQtd
				Case nOper == 5 				//Inclusão de PROGRAMAÇÃO DE CARGA
					DL7->DL7_QTDPRG += nQtd
					DL7->DL7_QTDPLN -= nQtd
				Case nOper == 6 				//Exclusão de PROGRAMAÇÃO DE CARGA
					DL7->DL7_QTDPRG -= nQtd
					DL7->DL7_QTDPLN += nQtd
				Case nOper == 7 				//Inclusão de VIAGEM
					DL7->DL7_QTDVIA += nQtd
					DL7->DL7_QTDPRG -= nQtd
				Case nOper == 8 				//Exclusão de VIAGEM
					DL7->DL7_QTDVIA -= nQtd
					DL7->DL7_QTDPRG += nQtd
				Case nOper == 9 				//Inclusão de RECUSA DE DEMANDA
					DL7->DL7_QTDREC += nQtd
					DL7->DL7_QTDDEM -= nQtd				
			EndCase
				
			MsUnlock("DL7")
		EndIf
		
		RestArea(aArea)
				
	EndIf			
	
return lRet 

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PicQtdDmd
Determina a picture do campo quantidade de acordo com o campo tipo de unidade.
Usado para para demanda (DL8) ou contrato de demanda (DL7).

@type function
@author Wander Horongoso
@version 12.1.17
@since 09/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Function PicQtdDmd()            //cUM)
Local cPict := ""
Local cUM := '1'

/*DL8_UM
	If ValType(cTipPes) <> 'U'
		
		If cTipPes == "1"			
			cPict := "@E 999,999,999.9999"			
		ElseIf cTipPes == "2"			
			If M->DL8_QTD > 99999
				M->DL8_QTD := 0
			Else
				M->DL8_QTD := Int(M->DL8_QTD)
			EndIf
			
			cPict := "@E 99999"			
		Endif
		
		//cPict := cPict + "%C"
	EndIf
*/

return cPict

/*/{Protheus.doc} TmIncDem
Realiza a soma ou subtração das quantidades do contrato de demanda.

@param cAlias: Alias da tabela que está incluindo uma demanda que NÃO seja DL8 ex.: (DT6. DTC. DT5... )
@param cIndex: Código do index que deverá ser utilizado para consultar a alias anterior
@param cChave: Chave utilizada para fazer a consulta na alias anterior
@param cCodDem: Código da demanda origem
@param cSeqDem: Sequência da demanda origem
@param aQtdDem: Array com todas as quantidades das demandas que deverão ser geradas

@type function
@author Gustavo Baptista
@version 12.1.17
@since 18/04/2018
/*/

function TmIncDem(cAlias, cIndex, cChave, cCodDem , cSeqDem, aQtdDem)
	
	Local oModelDL8
	Local nX, nY
	Local nSeq
	Local cQuery
	Local cTemp:= GetNextAlias()
	Local lRet := .T.
	Local nQtdTot:= 0
	Local cCod
	
	if Empty(cAlias) // Se alias vier em branco, significa que a chamada veio do fracionamento de demandas
		dbSelectArea("DL8")
		dbSetOrder(1)
		DL8->(DbSetOrder(1))

		if DL8->( dbSeek(xFilial('DL8')+cCodDem+cSeqDem))
		
			BEGIN TRANSACTION
		
			cQuery:= " SELECT MAX(DL8_SEQ) DL8_SEQ "
			cQuery+= " FROM "+RetSqlName('DL8')+ " DL8 "
			cQuery+= " WHERE DL8.DL8_FILIAL = '" + xFilial('DL8') + "'"
			cQuery+= " AND DL8.DL8_COD = '"+ cCodDem +"'"
			cQuery+= " AND DL8.D_E_L_E_T_ = '' "
	
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTemp, .F., .T. )
			
			nSeq:= (cTemp)->DL8_SEQ //nunca será zero pois sempre deve chegar aqui com uma demanda já criada.
			(cTemp)->(DbCloseArea())			
		
			for nX:= 1 to Len(aQtdDem)
	
				cCod:= ""
				
				if nX == 1 //se for o primeiro, sempre dá update no model
	
	
					for nY:= 1 to Len(aQtdDem)
					
						nQtdTot+= aQtdDem[nY]
					
					next
	
					if nQtdTot <> DL8->DL8_QTD
						Help( ,, 'HELP',,STR0001, 1, 0 ) //'Quantidade total difere da quantidade da demanda original'
						lRet:= .F.

						DisarmTransaction()
						Break

					endif
					if lRet
						oModelDL8 := FWLoadModel('TMSA153A')
						oModelDL8:SetOperation(MODEL_OPERATION_UPDATE)
						oModelDL8:Activate()
						oModelDL8:SetValue("MASTER_DL8","DL8_QTD",aQtdDem[1])	
						If oModelDL8:VldData()        
							oModelDL8:CommitData()  
						Else
							VarInfo("",oModelDL8:GetErrorMessage())  
							DisarmTransaction()
							Break
						EndIf 
						oModelDL8:DeActivate()
					endif
	
				else //senão, insert
				
					nSeq:= Soma1(nSeq)				
				
					if lRet
				
						oModelDL8 := FWLoadModel('TMSA153A')
						
						oModelDL8:GetModel('MASTER_DL8'):GetStruct():SetProperty("DL8_COD", MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,''))
						
						oModelDL8:SetOperation(MODEL_OPERATION_INSERT)
						oModelDL8:Activate()
						oModelDL8:SetValue("MASTER_DL8","DL8_FILIAL",xFilial("DL8"))
						oModelDL8:LoadValue("MASTER_DL8","DL8_CRTDMD",DL8->DL8_CRTDMD)
						oModelDL8:SetValue("MASTER_DL8","DL8_COD",DL8->DL8_COD)
						oModelDL8:SetValue("MASTER_DL8","DL8_SEQ",nSeq)
						oModelDL8:SetValue("MASTER_DL8","DL8_FILGER",DL8->DL8_FILGER)
						oModelDL8:SetValue("MASTER_DL8","DL8_CLIDEV",DL8->DL8_CLIDEV)
						oModelDL8:SetValue("MASTER_DL8","DL8_LOJDEV",DL8->DL8_LOJDEV)
						oModelDL8:SetValue("MASTER_DL8","DL8_DATPRV",DL8->DL8_DATPRV)
						oModelDL8:SetValue("MASTER_DL8","DL8_HORPRV",DL8->DL8_HORPRV)
						oModelDL8:SetValue("MASTER_DL8","DL8_UM",DL8->DL8_UM)
						oModelDL8:SetValue("MASTER_DL8","DL8_QTD",aQtdDem[nX])
						
						cMsg:= MSMM(DL8->DL8_CODOBS,/*nTam*/,/*nLin*/,,3,/*nTamSize*/,/*lWrap*/,/*cAlias*/,/*cCpoChave*/,/*cRealAlias*/,/*lSoInclui*/)
		
						oModelDL8:SetValue("MASTER_DL8","DL8_FILEXE",DL8->DL8_FILEXE)
		
						If oModelDL8:VldData()        
							oModelDL8:CommitData()
							oModelDL8:DeActivate()
							
							//grava o MEMO separadamente pois estava dando problema na sequencia dos códigos
							
							oModelDL8 := FWLoadModel('TMSA153A')
							oModelDL8:SetOperation(MODEL_OPERATION_UPDATE)
							oModelDL8:Activate()
							
							if !Empty(cMsg)
								cCod:= MSMM(cCod,,,cMsg,1,,,"DL8","DL8_CODOBS")
				
								oModelDL8:SetValue("MASTER_DL8","DL8_CODOBS",cCod)
							endif
							
							if oModelDL8:VldData()        
								oModelDL8:CommitData()
							endif							
							
							
						Else
							VarInfo("",oModelDL8:GetErrorMessage())  
							
							 DisarmTransaction()
							 Break
							
							lRet:= .F.
						EndIf 
						oModelDL8:DeActivate()
					endif
				
				endif			
			
			next		
	
			END TRANSACTION
	
		else
			Help( ,, 'HELP',, STR0002, 1, 0 ) //Demanda não encontrada
			lRet := .F.
	
		endif
	
	else //caso o alias venha preenchido, significa que veio de qualquer outro lugar, menos do fracionamento
		
		
		
	endif

return lRet


/*/{Protheus.doc} TmsDmdInc
Função para Inclusão de Demanadas
@param cCtrDem: Contrato de Demanda
@param aGridReg: Matriz contendo as regiões de origem e regiões destino do contrato. Ex.: aGridReg,{"1=Origem/2=Destino","Cod Reg.",Qtd.,"Prevista 1=Sim/2=Adicional"}) -  aGridReg,{"1","SC",50,"1"}) 
@param aSeqQtd: Matriz contento a sequencia e a quantidade. Ex: aSeqQtd,{70}
@param cCodDem: Código da demanda origem
@param cSeqDem: Sequência da demanda origem
@type Function
@author Marlon Augusto Heiber
@version 12.1.17
@since 07/05/2018
/*/
Function TmsDmdInc(cCtrDem , aGridReg , aSeqQtd )
	Local oModelDL8 := FWLoadModel('TMSA153A') 
	Local oModelDL7 := FWLoadModel('TMSA153C') 
	Local nX := 0
	Local nY := 0
	Local nContOri := 01
	Local nContDes := 01
	Local lRet := .T.
	Local cGridReg := ""
	Local nTotDemCtr := 0

	If !Empty(cCtrDem) // Se contrato de demanda vier em branco, significa que a chamada veio do fracionamento de demandas
		DbSelectArea("DL7")
		DL7->(DbSetOrder(1))
		If DL7->( DbSeek(xFilial('DL7')+cCtrDem))
			BEGIN TRANSACTION
				For nX:= 1 to Len(aSeqQtd)		
					//Atualiza a quantidade do Contrato de Demanda conforme a quantidade total informada para geração das demandas.
					nTotDemCtr += aSeqQtd[nX,1]
					If nTotDemCtr > DL7->DL7_QTDTOT .AND. nX = (Len(aSeqQtd))
						oModelDL7:SetOperation(MODEL_OPERATION_UPDATE)
						oModelDL7:Activate()
						oModelDL7:SetValue("MASTER_DL7","DL7_QTDTOT",nTotDemCtr)	
						If oModelDL7:VldData()        
							oModelDL7:CommitData()  
						Else
							VarInfo("",oModelDL7:GetErrorMessage())  
							DisarmTransaction()
							Break
						EndIf 
						oModelDL7:DeActivate()
					Endif	
					//Adiciona novas demandas			
					oModelDL8:SetOperation(MODEL_OPERATION_INSERT)
					oModelDL8:Activate()
					oModelDL8:SetValue("MASTER_DL8","DL8_FILIAL",xFilial("DL8"))
					oModelDL8:SetValue("MASTER_DL8","DL8_CRTDMD",cCtrDem)
					oModelDL8:SetValue("MASTER_DL8","DL8_CLIDEV",DL7->DL7_CLIDEV)
					oModelDL8:SetValue("MASTER_DL8","DL8_LOJDEV",DL7->DL7_LOJDEV)
					oModelDL8:SetValue("MASTER_DL8","DL8_UM",DL7->DL7_UM)
					oModelDL8:SetValue("MASTER_DL8","DL8_QTD",aSeqQtd[nX,1])
					If !Empty(aGridReg) 
						For nY:= 1 to Len(aGridReg)
							IiF(aGridReg[nY,1] == "1",cGridReg := "GRID_ORI",cGridReg := "GRID_DES")
							oModelDL8:SetValue(cGridReg,"DLA_FILIAL",xFilial("DLA"))
							oModelDL8:SetValue(cGridReg,"DLA_CODDMD",cCtrDem)
							oModelDL8:SetValue(cGridReg,"DLA_TIPREG",aGridReg[nY,1])
							oModelDL8:SetValue(cGridReg,"DLA_SEQREG",IiF(cGridReg == "GRID_ORI",StrZero(nContOri,TamSx3("DLA_SEQREG")[1]),StrZero(nContDes,TamSx3("DLA_SEQREG")[1]))) 
							oModelDL8:SetValue(cGridReg,"DLA_CODREG",aGridReg[nY,2])
							oModelDL8:SetValue(cGridReg,"DLA_QUANT" ,aGridReg[nY,3])
							oModelDL8:SetValue(cGridReg,"DLA_PREVIS",aGridReg[nY,4])
							oModelDL8:GetModel(cGridReg):AddLine()  
							IiF(cGridReg == "GRID_ORI",nContOri++,nContDes++)
						Next nY 
						nContOri := 01
						nContDes := 01
					EndIf
					If oModelDL8:VldData()        
						oModelDL8:CommitData()
						//Grava Tracking
						TmIncTrk('2', DL8->DL8_FILIAL, DL8->DL8_COD, DL8->DL8_SEQ,, 'I', ,)
					Else
						VarInfo("",oModelDL8:GetErrorMessage())  
						DisarmTransaction()
						lRet := .F.
						Break
					EndIf
					oModelDL8:DeActivate()
				Next nX	
			END TRANSACTION
		Else
			Help( ,, 'HELP',, STR0016, 1, 0 ) //"Contrato de Demanda não encontrado"
			lRet := .F.
		EndIf
	Else //Caso a função seja chamada sem informar a variavel cCtrDem.
		Help( ,, 'HELP',, STR0017, 1, 0 ) //"Contrato de Demanda não informado na chamada da função."
		lRet := .F.
	Endif
Return lRet

/*/{Protheus.doc} TmIncTrk
Realiza a criação de um registro de tracking da demanda.

@param cTipDoc: Tipo do documento 1 - Contrato, 2 - Demanda, 3 - Planejamento
@param cFilDoc: Filial do documento
@param cCodDoc: Código documento
@param cSeq: Sequência. Deve ser informado para tabelas com chave contendo sequencia (ex: DL8)
@param cDocPai: Código documento pai do cCodDoc
@param cTipOpe: Tipo de operação de tracking
@param cCodMotOpe: Código do motivo da operação. Deve ser informado quando o tracking for de recusa de planejamento ou de demanda, ou ainda suspensão ou retomada de contrato.
@param cObs: Texto contendo as linhas da observação

@type function
@author Wander Horongoso
@version 12.1.17
@since 19/04/2018
/*/

Function TmIncTrk(cTipDoc, cFilDoc, cCodDoc, cSeqDoc, cDocPai, cTipOpe, cCodMotOpe, cObs)
Local lRet := .T.
Local oModelDLB
Local aArea := {}
Local cMsgErro := ''
Local cQuery := {}
Local cTemp:= GetNextAlias()

Default cCodMotOpe := ''
Default cObs := ''
Default cSeqDoc := ''
Default cDocPai := ''

	Do Case 
		case cTipDoc == "1" //Contrato 
			aArea := DL7->(GetArea())
			dbSelectArea("DL7")
			dbSetOrder(1)
			
			If !dbSeek(cFilDoc+cCodDoc)
				cMsgErro := 'Contrato ' + AllTrim(cCodDoc) + iIf(!Empty(cFilDoc), ' da filial ' + AllTrim(cFilDoc), '') + ' não encontrado.'
				lRet := .F.
			EndIf		
		
		case cTipDoc == "2" //Demanda 
			aArea := DL8->(GetArea())
			dbSelectArea("DL8")
			dbSetOrder(1)
			
			If !dbSeek(cFilDoc+cCodDoc+cSeqDoc)
				cMsgErro := 'Demanda ' + AllTrim(cCodDoc) + '/' + AllTrim(cSeqDoc) + iIf(!Empty(cFilDoc), ' da filial ' + AllTrim(cFilDoc), '') + ' não encontrada.'
				lRet := .F.
			EndIf
		
		case cTipDoc == "3" //Planejamento 
			aArea := DL9->(GetArea())
			dbSelectArea("DL9")
			dbSetOrder(1)
			
			If !dbSeek(cFilDoc+cCodDoc)
				cMsgErro := 'Planejamento ' + AllTrim(cCodDoc) + iIf(!Empty(cFilDoc), ' da filial ' + AllTrim(cFilDoc), '') + ' não encontrado.'
				lRet := .F.
			EndIf
		Otherwise
			cMsgErro := 'Tabela não definida para o código ' + cTipDoc + '.'
			lRet := .F.
	EndCase
		
	If !lRet		
		Help( ,, 'HELP',,STR0008 + cMsgErro, 1, 0 ) //"Erro ao gravar o tracking: "
		lRet := .F.
	Else

		oModelDLB := FWLoadModel('TMSA154')

		oModelDLB:SetOperation(MODEL_OPERATION_INSERT)
		oModelDLB:Activate()   
		oModelDLB:SetValue("MASTER_DLB","DLB_FILIAL",xFilial("DLB"))
		oModelDLB:SetValue("MASTER_DLB","DLB_TIPOPE",cTipOpe)
		oModelDLB:SetValue("MASTER_DLB","DLB_TIPDOC",cTipDoc)
		oModelDLB:SetValue("MASTER_DLB","DLB_CODMOP",cCodMotOpe)
		oModelDLB:SetValue("MASTER_DLB","DLB_CODUSR",__cUserId)
	
		Do Case

			case cTipDoc == "1" //Contrato
				oModelDLB:SetValue("MASTER_DLB","DLB_CRTDMD",DL7->DL7_COD)
				oModelDLB:SetValue("MASTER_DLB","DLB_TIPDOC","1")
				oModelDLB:SetValue("MASTER_DLB","DLB_CLIDEV",DL7->DL7_CLIDEV)
				oModelDLB:SetValue("MASTER_DLB","DLB_LOJDEV",DL7->DL7_LOJDEV)
				oModelDLB:SetValue("MASTER_DLB","DLB_QTD",DL7->DL7_QTDTOT)
				oModelDLB:SetValue("MASTER_DLB","DLB_UM",DL7->DL7_UM)				

				cQuery:= " SELECT MAX(DLB_SEQTRK) DLB_SEQ "
				cQuery+= " FROM "+RetSqlName('DLB')+ " DLB "
				cQuery+= " WHERE DLB.DLB_FILIAL = '" + xFilial('DLB') + "'"
				cQuery+= " AND DLB.DLB_CRTDMD = '"+ DL7->DL7_COD +"'"
				cQuery+= " AND DLB.D_E_L_E_T_ = '' "
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTemp, .F., .T. )
			
				oModelDLB:SetValue("MASTER_DLB","DLB_SEQTRK",Soma1((cTemp)->DLB_SEQ))
				
				(cTemp)->(DbCloseArea())				
				
			case cTipDoc == "2" //Demanda
				oModelDLB:SetValue("MASTER_DLB","DLB_CODDMD",DL8->DL8_COD)
				oModelDLB:SetValue("MASTER_DLB","DLB_SEQDMD",DL8->DL8_SEQ)
				oModelDLB:SetValue("MASTER_DLB","DLB_CRTDMD",DL8->DL8_CRTDMD)
				oModelDLB:SetValue("MASTER_DLB","DLB_TIPDOC","2")
				oModelDLB:SetValue("MASTER_DLB","DLB_CLIDEV",DL8->DL8_CLIDEV)
				oModelDLB:SetValue("MASTER_DLB","DLB_LOJDEV",DL8->DL8_LOJDEV)
				oModelDLB:SetValue("MASTER_DLB","DLB_QTD",DL8->DL8_QTD)
				oModelDLB:SetValue("MASTER_DLB","DLB_UM",DL8->DL8_UM)
				oModelDLB:SetValue("MASTER_DLB","DLB_CODPLN",IIf(Empty(cDocPai),DL8->DL8_PLNDMD, cDocPai))
				If cTipOpe == 'P' .Or. cTipOpe == 'D'
					aAreaDL9 := DL9->(GetArea())
					aAreaDA3 := DA3->(GetArea())
					DL9->(DbSetOrder(1))
					DA3->(DbSetOrder(1))		
					If DL9->(dbSeek(xFilial('DL9')+cDocPai))
						oModelDLB:SetValue("MASTER_DLB","DLB_CODVEI",DL9->DL9_CODVEI)				
						oModelDLB:SetValue("MASTER_DLB","DLB_CODRB1",DL9->DL9_CODRB1)
						oModelDLB:SetValue("MASTER_DLB","DLB_CODRB2",DL9->DL9_CODRB2)
						oModelDLB:SetValue("MASTER_DLB","DLB_CODRB3",DL9->DL9_CODRB3)
						oModelDLB:SetValue("MASTER_DLB","DLB_CODMOT",DL9->DL9_CODMOT)
					
						If dbSeek(xFilial("DA3")+DL9->DL9_CODVEI)
							oModelDLB:SetValue("MASTER_DLB","DLB_CODFOR",DA3_CODFOR)					
							oModelDLB:SetValue("MASTER_DLB","DLB_LOJFOR",DA3_LOJFOR)
						EndIf
					EndIf
					RestArea(aAreaDL9)
					RestArea(aAreaDA3)
				EndIf
				oModelDLB:SetValue("MASTER_DLB","DLB_FILGER",DL8->DL8_FILGER)
				oModelDLB:SetValue("MASTER_DLB","DLB_FILEXE",DL8->DL8_FILEXE)				

				cQuery:= " SELECT MAX(DLB_SEQTRK) DLB_SEQ "
				cQuery+= " FROM "+RetSqlName('DLB')+ " DLB "
				cQuery+= " WHERE DLB.DLB_FILIAL = '" + xFilial('DLB') + "'"
				cQuery+= " AND DLB.DLB_CODDMD = '"+ cCodDoc +"'"
				cQuery+= " AND DLB.DLB_SEQDMD = '"+ cSeqDoc +"'"
				cQuery+= " AND DLB.D_E_L_E_T_ = '' "
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTemp, .F., .T. )
			
				oModelDLB:SetValue("MASTER_DLB","DLB_SEQTRK",Soma1((cTemp)->DLB_SEQ))
				
				(cTemp)->(DbCloseArea())				

			case cTipDoc == "3" //Planejamento
				oModelDLB:SetValue("MASTER_DLB","DLB_CODPLN",DL9->DL9_COD)
				oModelDLB:SetValue("MASTER_DLB","DLB_TIPDOC","3")
				oModelDLB:SetValue("MASTER_DLB","DLB_CODVEI",DL9->DL9_CODVEI)				
				oModelDLB:SetValue("MASTER_DLB","DLB_CODRB1",DL9->DL9_CODRB1)
				oModelDLB:SetValue("MASTER_DLB","DLB_CODRB2",DL9->DL9_CODRB2)
				oModelDLB:SetValue("MASTER_DLB","DLB_CODRB3",DL9->DL9_CODRB3)
				oModelDLB:SetValue("MASTER_DLB","DLB_CODMOT",DL9->DL9_CODMOT)
				oModelDLB:SetValue("MASTER_DLB","DLB_FILGER",DL9->DL9_FILGER)
				oModelDLB:SetValue("MASTER_DLB","DLB_FILEXE",DL9->DL9_FILEXE)
				
				//Grava código do proprietário vinculado ao veículo tracionador do planejamento
				dbSelectArea("DA3")
				dbSetOrder(1)
				If dbSeek(xFilial("DA3")+DL9->DL9_CODVEI)
					oModelDLB:SetValue("MASTER_DLB","DLB_CODFOR",DA3_CODFOR)					
					oModelDLB:SetValue("MASTER_DLB","DLB_LOJFOR",DA3_LOJFOR)
				EndIf
				
				cQuery:= " SELECT MAX(DLB_SEQTRK) DLB_SEQ "
				cQuery+= " FROM "+RetSqlName('DLB')+ " DLB "
				cQuery+= " WHERE DLB.DLB_FILIAL = '" + xFilial('DLB') + "'"
				cQuery+= " AND DLB.DLB_CODPLN = '"+ DL9->DL9_COD +"'"
				cQuery+= " AND DLB.DLB_TIPDOC = '3' "
				cQuery+= " AND DLB.D_E_L_E_T_ = '' "
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTemp, .F., .T. )
			
				oModelDLB:SetValue("MASTER_DLB","DLB_SEQTRK",Soma1((cTemp)->DLB_SEQ))
				
				(cTemp)->(DbCloseArea())				

			/*case cTipDoc == 'XXX' //Programação
				oModelDLB:SetValue("MASTER_DLB","DLB_CODPRG",DL8->DL8_HORPRV)
			case cTipDoc == 'XXX' //Viagem
				oModelDLB:SetValue("MASTER_DLB","DLB_VIAGEM",DL8->DL8_HORPRV)*/
		
		EndCase
		
		//Após validar gravar o model, efetua a gravação da observação na tabela SYP e também o código dessa observação na tabela DLB 
		
		If oModelDLB:VldData()        
			oModelDLB:CommitData()
			
			If Len(cObs) > 0
				MSMM(DLB->DLB_CODOBS,,,cObs,1,,,"DLB","DLB_CODOBS")
			EndIf
		Else
			Help( ,, 'HELP',,STR0008 + oModelDLB:GetErrorMessage(), 1, 0 ) //"Erro ao gravar o tracking: "
			lRet := .F.
		EndIf  
		
		oModelDLB:DeActivate()
	EndIf							
							
	If aArea <> nil .And. Len(aArea) > 0
		RestArea(aArea)
	EndIf	

return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} TMSMotDmd()
Função da demanda que monta tela de motivo e retorna código do motivo e o conteúdo da observação.
Usado para recusa, encerramento e outras operações em contrato, demanda ou planejamento.
@author  Gustavo Krug
@since   20/04/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function TMSMotDmd()
Local oEditor := nil
Local oDlMemo := nil
Local cStrBMemo := ""
Local bOk     := {||IIF(!Empty(AAdd(aRet, cMotivo),AAdd(aRet,cStrBMemo)),oDlMemo:End(),)}
Local bCancel := {|| oDlMemo:End() }
Local cMotivo := Space(2)
Local cDescMemo := Space(30)
Local aRet := {}    


	If Empty(Alias())
		dbSelectArea("SB1")
	EndIf

    DEFINE MSDIALOG oDlMemo FROM 180,180 TO 550,700 TITLE STR0003 PIXEL 
    

        @ 040,030 SAY STR0004 Size 80,10 OF oDlMemo PIXEL

        @ 040,050 MSGET cMotivo F3 "NM" Size 20,10 OF oDlMemo VALID (VldMotivo(cMotivo)) PIXEL 

        @ 040,080 SAY STR0005 Size 80,10 OF oDlMemo PIXEL

        @ 040,110 MSGET cDescMemo := Tabela("NM",cMotivo,.F.) Size 80,10 OF oDlMemo WHEN .F. PIXEL

        oEditor := tMultiget():new(60,30,{|x| If( pCount()>0,cStrBMemo := x, cStrBMemo)},oDlMemo,203,100,,,,,,.T.)

    ACTIVATE MSDIALOG oDlMemo CENTERED ON INIT EnchoiceBar(oDlMemo, bOk, bCancel)

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VldMotivo()
Função que valida se o motivo informado é valido.
@author  Gustavo Krug
@since   20/04/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------

Static Function VldMotivo(cMotivo)
Local lRet := .T.    
    IIF(!Empty(Tabela("NM",cMotivo,.F.)),lRet := .T.,lRet := .F.)
    If !lRet
        MsgInfo(STR0007,STR0006)
    EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} T153RecDmd()
Função para efetuar Recusa de Demanda
@author  Gustavo Krug
@since   23/04/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function T153RecDmd()
 
Local cTemp:= GetNextAlias()
Local nCont:= 0
Local cQuery:=''
Local aJustIf:= {}
Local oModelDL8
Local aDmd := {}
Local aAreaDL8 := DL8->(GetArea())
Local cMarkDMD := oBrwDeman:Mark()
Local nCont := 1
Local lRet := .T.

	DL8->(DbSetOrder(2))
	
	If DL8->(dbSeek(xFilial('DL8')+cMarkDMD))
		While DL8->(!Eof()) .And. Empty(DL8->DL8_PLNDMD) .And. DL8->DL8_MARK == cMarkDMD
			If DL8->DL8_STATUS == '2' .Or. !Empty(DL8->DL8_PLNDMD) //A demanda não pode estar planejada	
				Help( ,, STR0006,, STR0012 + DL8->DL8_COD + STR0013 + DL8->DL8_PLNDMD , 1, 0 ) //"Demanda " + DL8->DL8_COD + " possui planejamento de demanda"
				lRet := .F.
			Else
				aAdd(aDmd,DL8->(RECNO()))
			EndIf
			DL8->(dbSkip())
		EndDo 
	Else 
		Help( ,, STR0006,, STR0014, 1, 0 )	
		lRet := .F.
	EndIf

	RestArea(aAreaDL8)	
		
	If lRet	
		If MSGYESNO(STR0009,STR0010) //"Deseja realmente encerrar o contrato? " "Confirmação"
		
			aJustIf:= TMSMotDmd() //chamar tela de justIficativa
			If !Empty(aJustIf)
				While nCont <= Len(aDmd)
					DL8->(dbGoTo(aDmd[nCont]))
					//Retorna qtd da demanda para o contrato
					TMUpQtCDmd(xFilial("DL7"), DL8->DL8_CRTDMD, DL8->DL8_QTD, 9)
					//Grava Tracking
					TmIncTrk('2', DL8->DL8_FILIAL, DL8->DL8_COD, DL8->DL8_SEQ,, 'U', aJustif[1], aJustif[2])

					oModelDL8 := FWLoadModel('TMSA153A')
					oModelDL8:SetOperation(MODEL_OPERATION_UPDATE)
					oModelDL8:Activate()
					oModelDL8:SetValue("MASTER_DL8","DL8_STATUS",'3')     
					oModelDL8:SetValue("MASTER_DL8","DL8_MARK",'')
					If oModelDL8:VldData()        
						oModelDL8:CommitData() 					
					Else
						VarInfo("",oModelDL8:GetErrorMessage())  
					EndIf 
					
					oModelDL8:DeActivate()
					nCont++
				EndDo
				MsgInfo(STR0011)
				oBrwDeman:Refresh(.F.)
			EndIf			
		EndIf
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} VALIDQTDEM()
Validaçao da quantidade de demanda
@author  Marcelo Radulski Nunes
@since   07/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function VALIDQTDEM(cCampoUM, cCampoQtd)
Local lRet := .T.
	If &cCampoUM == '2' .and. &cCampoQtd <> INT(&cCampoQtd)
		lRet := .F.
		Help( ,, 'HELP',, STR0015, 1, 0 )//Não é permitido valor decimal para a unidade veículo. 
	EndIF		
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AJUSTQTDEM()
Ajuste da quantidade de demanda
@author  Marcelo Radulski Nunes
@since   07/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function AJUSTQTDEM(cCampoUM, cCampoQtd)
	If &cCampoUM == '2' .and. &cCampoQtd <> INT(&cCampoQtd)
		&cCampoQtd := INT(&cCampoQtd)		 
	EndIF		
Return .T.


/*/{Protheus.doc} TmValPesCp
//Valida se o(s) veículo(s) possui(em) capacidade de carga para as demandas relacionadas.
//A validação será feita dependendo de parâmetro e somente se as demandas tiverem unidade de medida = 1-Peso.
@author wander.horongoso
@since 07/05/2018
@version 1.0
@return Lógico: retorna verdadeiro se existir capacidade de os veículos carregarem as demandas. Falso se não houver possibilidade.
@param aDmd, array, relação de pesos das demandas a serem validados. 
@param aVeic, array, relação de veículos da composição.
@type function
/*/
Function TmValPesCp(aDmd, aVeic)
Local lRet := .T.
Local cTemp := GetNextAlias()
Local cQuery := ''
Local nQtPesDmd := 0
Local nQtCapVei := 0
Local cAux := ''
Local nX := 0
Local nPesCap := SuperGetMv("MV_PESCAP",,"1")
Local cMsg := ''

	If nPesCap $ "23"
		If Len(aDmd) > 0 .And. Len(aVeic) > 0

			for nX:=1 to Len(aDmd)
				nQtPesDmd += aDmd[nX]
			next

			//Calcula a capacidade dos veículos
			cAux := "'" + AllTrim(aVeic[1]) + "'"
			For nX := 2 to Len(aVeic)
				cAux += ", '" + AllTrim(aVeic[nX]) + "'"
			Next nX
	
			cQuery := " SELECT SUM(DA3.DA3_CAPACN) DA3_CAPACN "
			cQuery += " FROM " + RetSqlName("DA3") + " DA3, " + RetSqlName("DUT") + " DUT "
			cQuery += " WHERE DA3.DA3_FILIAL = '" + xFilial("DA3") + "'" 
			cQuery += " AND  DA3.DA3_COD IN (" + cAux + ")" 
			cQuery += " AND DUT.DUT_FILIAL = '" + xFilial("DUT") + "'"
			cQuery += " AND DUT.DUT_TIPVEI = DA3.DA3_TIPVEI"
			cQuery += " AND DUT.DUT_CATVEI <> '2'"	
			cQuery += " AND DUT.D_E_L_E_T_ = ''"	
			cQuery += " AND DA3.D_E_L_E_T_ = ''"
		
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTemp, .F., .T. )
			
			nQtCapVei := (cTemp)->DA3_CAPACN	
			(cTemp)->(DbCloseArea())
			
			//2 - Aviso: Efetua a validação de peso por capacidade do veículo e informa ao usuário.
			//3- Impede a operação: Efetua a validação de peso por capacidade do veículo e impede a continuidade da operação.				
			If nQtCapVei < nQtPesDmd
			
				cMsg := STR0018 + cValToChar(nQtPesDmd) + STR0019 + cValToChar(nQtCapVei) + ")."
				If nPesCap == '2'
					MsgInfo(cMsg)
				Else
					MsgStop(cMsg)				
					lRet := .F.				
				EndIf
			EndIf
		EndIf
	EndIf
return lRet	

//-------------------------------------------------------------------
/*/{Protheus.doc} VldQtdDLA()
Valida se habilita/desabilita campo quantidade no grid de regiões de origem, conforme campo Unidade de Medida
@author  Gustavo Krug
@since   11/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function VldQtdDLA()
Local lRet := .F.

    If !Empty(M->DL7_UM)
        If M->DL7_UM <> "2"
            lRet := .T.
        EndIf
    ElseIf !Empty(M->DL8_UM)
        If M->DL8_UM <> "2"
            lRet := .T.
        EndIf
    EndIf

Return lRet

/*/{Protheus.doc} TMCalcQtd
//Função para calcular os campos de qtd saldo e qtd extra (estes campos são virtuais)

Tipo 1 usado em casos em que a tabela não está posicionada
Tipo 2 usado quando a tabela está posicionada e é necessário refazer o cálculo
Tipo 3 usado nos momentos em que está chamando pela demanda

@author gustavo.baptista
@since 15/05/2018
@version 1.0
@return ${return}, ${return_description}
param cCampo, characters, descricao
@param nTotAtu, numeric, descricao
@param lTipo, logical, descricao
@type function
/*/
Function TMCalcQtd(cCampo, nValAtu, lTipo)

	Local nRet:= 0
	Local nQtd:= 0
	Local nQtdExt:= 0
	Local nQtdSld:= 0
	
	Default nValAtu:= 0
	Default lTipo:= 2
	
	if lTipo == 1 //momentos em que dl7 não está posicionada
		nQtd := nValAtu - (M->DL7_QTDDEM + M->DL7_QTDPLN + M->DL7_QTDPRG + M->DL7_QTDVIA + M->DL7_QTDREC)
	elseif lTipo == 2 //momentos em que dl7 está posicionada
		nQtd := nValAtu - (DL7->DL7_QTDDEM + DL7->DL7_QTDPLN + DL7->DL7_QTDPRG + DL7->DL7_QTDVIA + DL7->DL7_QTDREC)
	elseif lTipo == 3 //momentos em que está chamando pela demanda
		
		if !EMPTY(M->DL8_CRTDMD)
			nQtd := DL7->DL7_QTDTOT - (nValAtu + DL7->DL7_QTDDEM + DL7->DL7_QTDPLN + DL7->DL7_QTDPRG + DL7->DL7_QTDVIA + DL7->DL7_QTDREC)
		else
			nQtd:= 0
		endif
	
	endif

	if nQtd < 0
		nQtdExt := (nQtd)*-1
		nQtdSld:= 0
	else
		nQtdExt := 0
		nQtdSld := nQtd		
	endif
	
	if cCampo == 'SALDO' 
		nRet:= nQtdSld
	else
		nRet:= nQtdExt
	endif

Return nRet
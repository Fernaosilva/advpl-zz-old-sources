#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TMSINTCOL.CH'
#INCLUDE "FWMVCDEF.CH"

Static lEstorno  := .F.											// Recebe se for operação de estorno
Static lINTVENT	 := SuperGetMv( "MV_INTVENT" , .F. , .F.,  )	// Habilita a integração das etiquetas geradas com o PACK LOCATOR
Static lTMSCDOC	 := SuperGetMv( "MV_TMSCDOC" , .F. , .F.,  )	// Informa se a conferência de documentos é obrigatória do carregamento da viagem
Static lTMSBLVG	 := SuperGetMV( "MV_TMSBLVG",, .F.)				// Sistema Devera bloquear a Viagem, mesmo com a existencia de um desbloqueio anterior.
Static lTMSCDES	 := SuperGetMv( "MV_TMSCDES" , .F. , .F.,  )	// Indica a obrigatoriedade ( .T. ) da conferência das etiquetas no descarregamento da viagem.
Static cFil360 	:= ""	// Recebe a Filial da Ocorrencia do TMSA360
Static cReg360 	:= ""	// Recebe o numero da Ocorrencia do TMSA360

/*
DDR_STATUS :
	0 - "Sem Conferência"
	1 - "Aguardando Conferência NF"
	2 - "Em Conferência"
	3 - "Conferido NF"
	4- 	"Falha Conferência NF"
	5-  "Aguard.Envio Carregamento"
	6 - "Aguardando Conferência Carregamento"
	7 - "Carregado"
	8 - "Falha Carregamento"
	9 - "Aguardando Envio Descarregamento"
	A - "Aguardando Conferência Descarregamento"
	B - "Descarregado"
	C - "Falha Descarregamento"
	D - "Carregado com Falha"
	E - "Descarregado com Falha"
	F - "Entregue"
	G - "Não Entregue"
	
DTA_STATUS :
	0=Não Utiliza
	1=Aguardando Carregamento
	2=Carregado
	3=Aguardando Descarregamento
	4=Falha Carregamento
	5=Descarregado
	6=Falha Descarregamento
	7=Carregado com Falha
	8=Descarregado com Falha
	
DUD_STATUS :
	1=Em Aberto
	2=Em Transito
	3=Carregado
	4=Encerrado
	9=Cancelado 
*/

/*/-----------------------------------------------------------
{Protheus.doc} IntSolConf()
Solicita a conferencia no coletor de dados
Uso: SIGATMS

@sample
//IntSolConf(cTipo,cFilOri,cViagem,aRecDTA)                                                                                  

@author Paulo Henrique Correa Cardoso	
@since 09/11/2015
@version 1.0
-----------------------------------------------------------/*/
Function IntSolConf(cTipo,cFilOri,cViagem,aRecDTA,lEstorna)
Local lExec		 	:= .F.	// Verifica se deve executar
Local aAreas	 	:= {}	// Recebe as areas que devem ser restauradas
Local cMsgErro		:= ""	// Recebe a Mensagem de Erro
Local nCountRec 	:= 0	// Recebe o contador do aRecDTA
Local lIntegDef		:= .F.	// Veririfa se Envia mensagem de integração para o coletor
Local cStatus		:= ""	// Recebe o Status da Etiqueta
Local lIntDoc		:= .F.	// Verifica se o documento deve ter integração
Local cStsDTA		:= ""	// Recebe o Status da DTA

Default cTipo	 	:= ""	// Recebe  tipo da solicitacao de conferencia  C= Carregamento | D= Descarregamento
Default cFilOri 	:= ""	// Recebe a Filial de Origem da Viagem
Default cViagem 	:= ""	// Recebe o numero da viagem
Default aRecDTA		:= {}	// Recebe os Registros da DTA que devem ser Processados
Default lEstorna	:= .F.	// Verifica se eh originado pelo estorno

lEstorno := lEstorna

aAreas	:= { DTQ->(GetArea()), DTW->(GetArea()),SM0->(GetArea()), GetArea() }

If lExec := Iif( AliasInDic("DDR") .And. AliasInDic("DDW") .And. lINTVENT .And. (DTA->(FieldPos("DTA_STATUS")) > 0), .T., .F.)

	
	If  !( (cTipo == "C" .AND. lTMSCDOC) .OR. (cTipo == "D" .AND. lTMSCDES) ) // Verifica o Tipo
		
		cMsgErro := STR0006 //"A configuração do Tipo da solicitação esta incorreta."
		
	ElseIf Len(aRecDTA) > 0
		
			For nCountRec := 1 To Len(aRecDTA)
				DTA->(dbGoTo( aRecDTA[nCountRec][1] ))
				
				// Verifica se o Documento deve possuir integração
				lIntDoc := IntDTCAtiv(DTA->DTA_FILDOC , DTA->DTA_DOC , DTA->DTA_SERIE)
				
				If lIntDoc
					If IsInCallStack("TMS360Crr") 	// Verifica se veio do carregamento utilizado para Transferencia de Viagem
						cStsDTA := Iif( cTipo == "C", StrZero(2,Len(DTA->DTA_STATUS)), StrZero(5,Len(DTA->DTA_STATUS)) )
					Else
						cStsDTA := Iif( cTipo == "C", StrZero(1,Len(DTA->DTA_STATUS)), StrZero(3,Len(DTA->DTA_STATUS)) )
					EndIf
				Else
					cStsDTA := StrZero(0,Len(DTA->DTA_STATUS))
				EndIf	
								
				// Atualiza o Status da DTA
				RecLock('DTA',.F.)
				DTA->DTA_STATUS :=  cStsDTA
				DTA->(MsUnLock())
				
				If lIntDoc .AND. !IsInCallStack("TMS360Crr")
				
					// Atualiza status da DUD
					If !lEstorno .AND. cTipo == "C"
						dbSelectArea("DUD")
						DUD->(dbSetOrder(1)) 
						If DUD->(MsSeek ( xFilial("DUD") + DTA->DTA_FILDOC + DTA->DTA_DOC + DTA->DTA_SERIE + DTA->DTA_FILORI + DTA->DTA_VIAGEM))
							RecLock('DUD',.F.)
							DUD->DUD_STATUS := StrZero(1,Len(DUD->DUD_STATUS)) //Em Aberto
							MsUnLock()
						EndIf
					EndIf
					
					
					cStatus := Iif( cTipo == "C", StrZero(5,Len(DDR->DDR_STATUS))	, StrZero(9,Len(DDR->DDR_STATUS)) )
					
					// Atualiza as Etiquetas do Doc
					cMsgErro := AtuStsEtq(cFilOri,cViagem,DTA->DTA_FILDOC,DTA->DTA_DOC,DTA->DTA_SERIE,cStatus)
				EndIf
				
				//Se houve erro para a execucao
				If !Empty(cMsgErro)
					Exit
				EndIf
					
			Next nCountRec		
		
		// Executa a rotina de Integração
		If Empty(cMsgErro) .AND. !IsInCallStack("TMS360Crr")
			FwIntegDef("TMSINTCOL")
		EndIf

	Else
		cMsgErro := STR0007 //"Não Possui Documento para realizar o Processamento"
	EndIf
Else
	cMsgErro := STR0012 //"A integração não esta configurada no ambiente" 
EndIf
	
AEval( aAreas, { |x| RestArea(x) } )

Return cMsgErro


/*/-----------------------------------------------------------
{Protheus.doc} IntEftCar()
Efetiva o Carregamento da Viagem
Uso: SIGATMS

@sample
//IntEftCar(cFilOri,cViagem,aRecDTA)                                                                                 

@author Paulo Henrique Correa Cardoso	
@since 10/11/2015
@version 1.0
-----------------------------------------------------------/*/
Function IntEftCar(cFilOri,cViagem,aRecDTA,lLibera)
Local lExec		 	:= .F.	// Verifica se deve executar
Local aAreas	 	:= {}	// Recebe as areas que devem ser restauradas
Local cMsgErro		:= ""	// Recebe a Mensagem de Erro
Local nCountRec 	:= 0	// Recebe o contador do aRecDTA
Local lEventual 	:= .F. 	// Recebe se eh Eventual
Local lCarreg		:= .F.	// Verifica se Executa o Carregamento do 210
Local lTmsBlVg  	:= SuperGetMV( 'MV_TMSBLVG',, .F.) 
Local lLiberAnt		:= .F.	

Default cFilOri 	:= ""	// Recebe a Filial de Origem da Viagem
Default cViagem 	:= ""	// Recebe o numero da viagem
Default aRecDTA		:= {}	// Recebe {RECONO DTA, lFalha}
Default lLibera		:= .F.	// Verifica se veio da Rotina de Liberação

aAreas	:= { DTQ->(GetArea()), DTW->(GetArea()),SM0->(GetArea()), GetArea() }

If lExec := Iif( AliasInDic("DDR") .And. AliasInDic("DDW") .And. lINTVENT .And. (DTA->(FieldPos("DTA_STATUS")) > 0), .T., .F.)
	
	If Len(aRecDTA) > 0
			
		For nCountRec := 1 To Len(aRecDTA)
			DTA->(dbGoTo( aRecDTA[nCountRec][1] ))
			
			lLiberAnt := .F.	
			
			//Verifica se é Eventual
			dbSelectArea("DTQ")
			DTQ->(dbSetOrder(2))
			If DTQ->( dbSeek(FwxFilial("DTQ") + cFilOri + cViagem ) )
			
				// Verifica se houve chegada eventual na filial
				If DTA->(FieldPos("DTA_FLDCEV") ) > 0 
					If DTA->DTA_FLDCEV = DTQ->DTQ_FILATU
						lEventual := .T.
					Else
						lEventual := .F.
					EndIf
				EndIf
				
				// Verifica se é estorno
				dbSelectArea("DUD")
				DUD->(dbSetOrder(1)) 
				If DUD->(MsSeek ( xFilial("DUD") + DTA->DTA_FILDOC + DTA->DTA_DOC + DTA->DTA_SERIE + DTA->DTA_FILORI + DTA->DTA_VIAGEM))
				
					If  (DTA->DTA_FLDCEV == DTQ->DTQ_FILATU) .OR. (DTQ->DTQ_FILATU ==  DUD->DUD_FILDCA )
						lEstorno := .T.
					Else
						lEstorno := .F.
					EndIf		
				
				EndIf
				
			EndIf
				
			// Atualiza o Status da DTA
			RecLock('DTA',.F.)
			If lLibera
				DTA->DTA_STATUS := StrZero(7,Len(DTA->DTA_STATUS)) // Carregado com Falha
			Else
				If aRecDTA[nCountRec][2]
				
					If  !lTmsBlVg // Tratamento Do Parâmetro MV_TMSBLVG Para Viagens (Não Exclui Liberações).
						If Tmsa029Blq( 9  ,"TMSA140" ,"98" ,cFilAnt,"DUC","1",xFilial('DUC')+cFilOri+cViagem,'','' ) == 'L' // Liberado
							lLiberAnt := .T.
						EndIf	
					EndIf
					DTA->DTA_STATUS := Iif( lLiberAnt,StrZero(7,Len(DTA->DTA_STATUS)),StrZero(4,Len(DTA->DTA_STATUS)))
				Else
					DTA->DTA_STATUS := StrZero(2,Len(DTA->DTA_STATUS))
				EndIf
			EndIf
			
			DTA->(MsUnLock())
			
			dbSelectArea("DUD")
			DUD->(dbSetOrder(1)) 
			If DUD->(MsSeek ( xFilial("DUD") + DTA->DTA_FILDOC + DTA->DTA_DOC + DTA->DTA_SERIE + DTA->DTA_FILORI + DTA->DTA_VIAGEM))
				// Atualiza status da DUD
				If !aRecDTA[nCountRec][2] .OR. (aRecDTA[nCountRec][2] .AND. lLiberAnt )
					RecLock('DUD',.F.)
					DUD->DUD_STATUS := Iif(lEstorno,StrZero(2,Len(DUD->DUD_STATUS)),StrZero(3,Len(DUD->DUD_STATUS))) 	 //Se estorno = Em transito se não =Carregado  
					DUD->(MsUnLock())
				Else
					RecLock('DUD',.F.)
					DUD->DUD_STATUS :=  Iif(lEstorno,StrZero(2,Len(DUD->DUD_STATUS)),StrZero(1,Len(DUD->DUD_STATUS))) 	 //Se estorno = Em transito se não = Em aberto  
					DUD->(MsUnLock())
				EndIf
			EndIf
			
			// Se for estorno, executa o carregamento
			If lEstorno
				lCarreg := .T. 
			EndIf
			
		Next nCountRec		
		
		// Executa o carregamento
		If lCarreg 
			If !TmsCarViag(cFilOri,cViagem,lEstorno,lEventual)
				cMsgErro := STR0013 //"Falha ao Efetivar o Carregamento"
			EndIf
		EndIf
		
	Else
		cMsgErro := STR0007 //"Não Possui Documento para realizar o Processamento"
	EndIf
	
Else
	cMsgErro := STR0012 //"A integração não esta configurada no ambiente" 
EndIf
	
AEval( aAreas, { |x| RestArea(x) } )

Return cMsgErro


/*/-----------------------------------------------------------
{Protheus.doc} IntEftDes()
Efetiva o Descarregamento da Viagem
Uso: SIGATMS

@sample
//IntEftDes(cFilOri,cViagem,aRecDTA,dDataIni,cHoraIni,dDataFim,cHoraFim)                                                                                

@author Paulo Henrique Correa Cardoso	
@since 10/11/2015
@version 1.0
-----------------------------------------------------------/*/
Function IntEftDes(cFilOri,cViagem,aRecDTA,dDataIni,cHoraIni,dDataFim,cHoraFim,lLibera)
Local lExec		 	:= .F.				// Verifica se deve executar
Local aAreas	 	:= {}				// Recebe as areas que devem ser restauradas
Local cMsgErro		:= ""				// Recebe a Mensagem de Erro
Local nCountRec 	:= 0				// Recebe o contador do aRecDTA
Local lEventual		:= .F.				// Recebe se é Eventual
Local lBlq			:= .F.				// Recebe se houve Bloqueio em um dos documentos 
Local lTmsBlVg  	:= SuperGetMV( 'MV_TMSBLVG',, .F.) 
Local lLiberAnt		:= .F.	

Default cFilOri		:= ""				// Recebe a Filial de Origem da Viagem
Default cViagem	 	:= ""				// Recebe a Viagem
Default aRecDTA	 	:= {}				// Contem RECNOS os quais deseja executar uma Acao
Default dDataIni 	:= CTOD("  /  /  ") // Recebe a Data Inicial do Apontamento de Descarregamento
Default cHoraIni 	:= ""               // Recebe a Hora Inicial do Apontamento de Descarregamento
Default dDataFim 	:= CTOD("  /  /  ") // Recebe a Data Final do Apontamento de Descarregamento
Default cHoraFim 	:= ""				// Recebe a Hora Final do Apontamento de Descarregamento
Default lLibera		:= .F.				// Verifica se veio da Rotina de Liberação

aAreas	:= { DTQ->(GetArea()), DTW->(GetArea()),SM0->(GetArea()), GetArea() }

If lExec := Iif( AliasInDic("DDR") .And. AliasInDic("DDW") .And. lINTVENT .And. (DTA->(FieldPos("DTA_STATUS")) > 0), .T., .F.)
	
	If Len(aRecDTA) > 0
			
		For nCountRec := 1 To Len(aRecDTA)
			DTA->(dbGoTo( aRecDTA[nCountRec][1] ))
			
			lLiberAnt := .F.
			
			//Verifica se é Eventual
			dbSelectArea("DTQ")
			DTQ->(dbSetOrder(2))
			If DTQ->( dbSeek(FwxFilial("DTQ") + cFilOri + cViagem ) )
			
				// Verifica se houve chegada eventual na filial
				If DTA->(FieldPos("DTA_FLDCEV") ) > 0 
					If DTA->DTA_FLDCEV = DTQ->DTQ_FILATU
						lEventual := .T.
					Else
						lEventual := .F.
					EndIf
				EndIf
				
			EndIf
			
			// Atualiza o Status da DTA
			RecLock('DTA',.F.)
			
			If lLibera
				DTA->DTA_STATUS := StrZero(8,Len(DTA->DTA_STATUS)) // Descarregado com Falha
			Else
			
				If aRecDTA[nCountRec][2]
				
					If  !lTmsBlVg // Tratamento Do Parâmetro MV_TMSBLVG Para Viagens (Não Exclui Liberações).
						If Tmsa029Blq( 9  ,"TMSA140" ,"99" ,cFilAnt,"DUC","1",xFilial('DUC')+cFilOri+cViagem,'','' ) == 'L' // Liberado
							lLiberAnt := .T.
						EndIf	
					EndIf
					
					DTA->DTA_STATUS := Iif( lLiberAnt,StrZero(8,Len(DTA->DTA_STATUS)),StrZero(6,Len(DTA->DTA_STATUS)))
				Else
					DTA->DTA_STATUS := StrZero(5,Len(DTA->DTA_STATUS))
				EndIf
			
			EndIf
			
			DTA->(MsUnLock())
			
			// Atualiza status da DUD
			dbSelectArea("DUD")
			DUD->(dbSetOrder(1)) 
			If DUD->(MsSeek ( xFilial("DUD") + DTA->DTA_FILDOC + DTA->DTA_DOC + DTA->DTA_SERIE + DTA->DTA_FILORI + DTA->DTA_VIAGEM))
				
				// Verifica se é estorno	
				If DUD->DUD_FILORI  == DTQ->DTQ_FILATU
					lEstorno := .T.
				Else
					lEstorno := .F.
				EndIf
				
				RecLock('DUD',.F.)	
				
				If (lEstorno .AND. !aRecDTA[nCountRec][2]) .OR. ( lEstorno .AND. aRecDTA[nCountRec][2] .AND. lLiberAnt ) //Estorno sem falha 
				
					DUD->DUD_STATUS := StrZero(1,Len(DUD->DUD_STATUS))	// Em Aberto
					
				ElseIf aRecDTA[nCountRec][2] .AND. !lEstorno // Falha e não é estorno
				
					DUD->DUD_STATUS := StrZero(2,Len(DUD->DUD_STATUS))	// Em Transito
				
				EndIf
				
				//Houve Bloqueio no documento 
				If aRecDTA[nCountRec][2] .AND. !lLiberAnt
					lBlq := .T.
				EndIf
				
				MsUnLock()					
			EndIf
		
		Next nCountRec		
		
		If !lBlq .AND. !(IColQtdSts(cFilOri,cViagem,"A,C") > 0)
			If !TmsDesViag(cFilOri,cViagem,lEstorno,dDataIni,cHoraIni,dDataFim,cHoraFim,lEventual)
				cMsgErro := STR0014 //"Falha ao Efetivar o Descarregamento"
			EndIf
		EndIf
		
	Else
		cMsgErro := STR0007 //"Não Possui Documento para realizar o Processamento"
	EndIf
	
Else
	cMsgErro := STR0012 //"A integração não esta configurada no ambiente" 
EndIf
	
AEval( aAreas, { |x| RestArea(x) } )

Return cMsgErro



/*/-----------------------------------------------------------
{Protheus.doc} TmsCarViag()
Função utilizada para Executar o Carregamento dos Doctos de uma 
determinada Viagem.   
Uso: SIGATMS

@sample
// TmsCarViag(cFILVIA, cVIAGEM,lEstorna,lEventual)                                                                                

@author Adalberto Monteiro	
@since 16/01/15
@version 1.0
-----------------------------------------------------------/*/
Static Function TmsCarViag(cFILVIA, cVIAGEM,lEstorna,lEventual)
Local aAreas		:= { GetArea() }				// Recebe as Areas
Local aYesFields	:= {}                           // Recebe os campos que devem aparecer na tela de Carregamento 
Local aEtiqStat		:= {}                           // Recebe o Status das Etiquetas
Local cQuery		:= ""                           // Recebe a Query
Local cAtivDca		:= GetMV('MV_ATIVDCA',,'')		// Recebe a atividade de descarregamento
Local cAtivChg		:= GetMV('MV_ATIVCHG',,'')		// Recebe a Atividade de Chegada em Filial
Local lLocaliz		:= GetMv('MV_LOCALIZ') == 'S'	// Recebe de o  parametro MV_LOCALIZ for igual a 'S'
Local lRet			:= .T.                          // Recebe o Retorno
Local cAliasQry		:= ""                           // Recebe o Alias da Query	

Private aHeader		:= {}                           // Recebe o cabecalho do Grig TMSA210
Private aCols		:= {}                           // Recebe o Grid do TMSA210
Private cSerTms		:= "" 							// Recebe o Tipo do Servico
Private cTipTra		:= "" 							// Recebe o Tipo do Transporte
Private aRotina		:= {}							// Recebe o	Menu de Rotinas
Private cCadastro	:= STR0010  					// "Operacoes de Transporte."

Default cFILVIA		:= ""							// Recebe a Filial de Origem da Viagem
Default cVIAGEM		:= ""							// Recebe a Viagem
Default lEstorna	:= .F.							// Recebe se eh estorno
Default lEventual	:= .F.							// Recebe se eh Eventual

lEstorno := lEstorna

If !lEstorno
	
	AAdd(aYesFields, 'DTA_FILORI')
	AAdd(aYesFields, 'DTA_VIAGEM')
	AAdd(aYesFields, 'DTA_LOCAL')
	AAdd(aYesFields, 'DTA_LOCALI')
	AAdd(aYesFields, 'DTA_UNITIZ')
	AAdd(aYesFields, 'DTA_CODANA')
	AAdd(aYesFields, 'DTA_FILDOC')
	AAdd(aYesFields, 'DTA_DOC')
	AAdd(aYesFields, 'DTA_SERIE')
	AAdd(aYesFields, 'DTA_FILDCA')
	AAdd(aYesFields, 'DTA_FILDPC')
	AAdd(aYesFields, 'DTA_QTDVOL')
	AAdd(aYesFields, 'DTA_PESO')
	AAdd(aYesFields, 'DTA_PESOM3')
	AAdd(aYesFields, 'DTA_PESLIQ')
	AAdd(aYesFields, 'DTA_METRO3')
	AAdd(aYesFields, 'DTA_VALMER')
	AAdd(aYesFields, 'DTA_QTDVOL')
	AAdd(aYesFields, 'DTA_PESO')
	AAdd(aYesFields, 'DTA_PESOM3')
	AAdd(aYesFields, 'DTA_PESLIQ')
	AAdd(aYesFields, 'DTA_METRO3')
	AAdd(aYesFields, 'DTA_VALMER')
	AAdd(aYesFields, 'DTA_SERTMS')
	AAdd(aYesFields, 'DTA_TIPTRA')

	DTQ->(DbSetOrder(2)) //--DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM+DTQ_ROTA
	If DTQ->(MsSeek(xFilial('DTQ') + cFILVIA + cVIAGEM))
		RegToMemory('DTA',.T.)
		M->DTA_FILIAL	:= xFilial('DTA')
		M->DTA_FILORI	:= DTQ->DTQ_FILORI
		M->DTA_VIAGEM	:= DTQ->DTQ_VIAGEM
	
		cSerTms		:= DTQ->DTQ_SERTMS
		cTipTra		:= DTQ->DTQ_TIPTRA 

		//-- Monta o aHeader e aCols
		TMSFillGetDados( 4, 'DTA', 2, xFilial('DTA') + DTQ->DTQ_FILORI + DTQ->DTQ_VIAGEM, { || DTA->(DTA_FILIAL+DTA_FILORI+DTA_VIAGEM) }, {|| .T. }, {}, aYesFields )
	
		Processa({|| lRet := TmsA210Grv( {}, 3, lLocaliz )}, STR0011) //"Aguarde! Executando Carregamento..."
	EndIf

Else	
	If !lEventual
		aEtiqStat := {}

		If FindFunction('TMSEtiqSta')
			aEtiqStat := TMSEtiqSta(/*cFILORI*/, /*cLOTNFC*/, /*FILDOC*/, /*DOC*/, /*SERIE*/, /*cNUMNFC*/, /*cSERNFC*/, /*cCODPRO*/, /*cCLIREM*/, /*cLOJREM*/, cFILVIA, cVIAGEM)
		EndIf
		
		lRet := Iif( Len(aEtiqStat) > 0 .And. lINTVENT .And. lTMSCDES, .T., .F.)
		
		If lRet
			lRet := .F.

			DTQ->(dbSetOrder(2)) //--DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM+DTQ_ROTA
			DTQ->(MsSeek(xFilial('DTQ') + cFILVIA + cVIAGEM))
	

			// Efetuar Estorno da Atividade de Descarregamento - cAtivDca
			DTW->(DbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
			If DTW->(MsSeek(xFilial('DTW') + cFILVIA + cVIAGEM + cAtivDca + DTQ->DTQ_FILATU ))
			
				If Len(aRotina) == 0
					aRotina := MenuD350()
				Endif
				
				lRet := TMSA350Est( "DTW", DTW->(RecNo()), 4, .T. )
			EndIf
			
			If lRet
				// Efetuar Estorno da Atividade de Chegada em Filial - cAtivChg
				DTW->(DbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
				If DTW->(MsSeek(xFilial('DTW') + cFILVIA + cVIAGEM + cAtivChg + cFilAnt ))

					If Len(aRotina) == 0
						aRotina := MenuD350()
					EndIf

					lRet := TMSA350Est( "DTW", DTW->(RecNo()), 4, .T. )
				EndIf
			EndIf
		EndIf
	Else
		cAliasQry	:= GetNextAlias()
		
		cQuery :=" SELECT DTA_FILDOC												" + CRLF
		cQuery +=" 	   ,DTA_DOC                                                     " + CRLF
		cQuery +=" 	   ,DTA_SERIE                                                   " + CRLF
		cQuery +=" FROM " + RetSqlName ("DTA")                                        + CRLF
		cQuery +=" WHERE	DTA_FILIAL = '"+ FwxFilial("DTA") +"'                   " + CRLF
		cQuery +=" 		AND DTA_FILORI = '"+ cFILVIA +"'                            " + CRLF
		cQuery +=" 		AND DTA_VIAGEM = '"+ cVIAGEM +"'   							" + CRLF
		
		If DTA->(FieldPos("DTA_FLDCEV") ) > 0 
			cQuery +=" 		AND DTA_FLDCEV = '"+ cFilAnt +"'                        " + CRLF
		EndIf
		
		cQuery +=" 		AND D_E_L_E_T_ = ' '                                        " + CRLF
		cQuery +=" 		AND DTA_FILDOC	|| DTA_DOC || DTA_SERIE NOT IN ( SELECT DUA_FILDOC	|| DUA_DOC || DUA_SERIE  	" + CRLF
		cQuery +=" 								FROM " + RetSqlName ("DUA") + " DUA                     				" + CRLF
		cQuery +=" 									INNER JOIN " + RetSqlName ("DT2") + " DT2           				" + CRLF
		cQuery +=" 									ON                              									" + CRLF			 
		cQuery +=" 										DT2_FILIAL = '"+ FwxFilial("DT2") +"'          					" + CRLF
		cQuery +=" 										AND DT2_CODOCO = DUA_CODOCO 									" + CRLF			 
		cQuery +=" 										AND DT2.D_E_L_E_T_ = ' '										" + CRLF	
		cQuery +="                                                                  									" + CRLF
		cQuery +=" 								WHERE	DUA_FILIAL = '"+ FwxFilial("DUA") +"'           				" + CRLF
		cQuery +=" 										AND DUA_FILORI = DTA_FILORI 									" + CRLF
		cQuery +=" 										AND DUA_VIAGEM = DTA_VIAGEM 									" + CRLF
		cQuery +=" 										AND DT2_TIPOCO  = '" + StrZero(13, Len(DT2->DT2_TIPOCO)) + "'   " + CRLF
		cQuery +=" 										AND DUA.D_E_L_E_T_ = ' '   										" + CRLF
		cQuery +=" 							)                                       									" + CRLF
					
					
					
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)
		
		While (cAliasQry)->( !Eof() )
			A360EsChEv((cAliasQry)->DTA_FILDOC, (cAliasQry)->DTA_DOC, (cAliasQry)->DTA_SERIE, cFILVIA, cVIAGEM)
			
			(cAliasQry)->( DbSkip() )	
		EndDo
	EndIf
EndIf

AEval( aAreas, { |x| RestArea(x) } )
Return(lRet) 

/*/-----------------------------------------------------------
{Protheus.doc} TmsDesViag()
Função utilizada para Executar o Descarregamento (Estorno do
 Carregamento DTA) de uma determinada Viagem.    
Uso: SIGATMS

@sample
// TmsDesViag( cFILVIA, cVIAGEM,lEstorno,dDataIni,cHoraIni,dDataFim,cHoraFim,lEventual)                                                                               

@author Adalberto Monteiro	
@since  14/01/15 
@version 1.0
-----------------------------------------------------------/*/
Function TmsDesViag( cFILVIA, cVIAGEM,lEstorna,dDataIni,cHoraIni,dDataFim,cHoraFim,lEventual)
Local lRet			:= .T.									//	
Local lExec			:= .F.									//
Local lDestAli		:= .F.                                  //
Local lIDMPos		:= DTW->(FieldPos('DTW_IDMPOS')) > 0    //
Local lCodVei		:= DTA->(FieldPos('DTA_CODVEI')) > 0    //
Local lLocaliza		:= GetMV('MV_LOCALIZ')=="S"             //
Local aYesFields	:= {}                                   //
Local aAreas		:= { GetArea() }                        //
Local nOpc			:= 4 	                        		// Estorno 
Local nCount		:= 0                                    //
Local bSeekFor		:= {|| DTA->DTA_FILATU == cFilAnt }	    //
Local cAtivDca		:= GetMV('MV_ATIVDCA',,'')				// atividade de descarregamento
Local cAtivChg		:= GetMV('MV_ATIVCHG',,'')				// Atividade de Chegada em Filial
Local cFilAli		:= ""									//
Local cFilAtu		:= ""                                   //
Local cESTCAR		:= ""                                   //
Local cQuery		:= ""                                   //
Local cAliasQry		:= ""									//

Default cFILVIA		:= ""									//
Default cVIAGEM		:= ""                                   //
Default lEstorna	:= .F.                                  //
Default dDataIni	:= CTOD("  /  /  ")                     //
Default cHoraIni	:= ""                                   //
Default dDataFim	:= CTOD("  /  /  ")                     //
Default cHoraFim    := ""                                   //
Default lEventual	:= .F.                                  //

Private aHeader		:= {}									//
Private aCols		:= {}									//

lExec := Iif( AliasInDic("DDR") .And. AliasInDic("DDW") .And. lINTVENT .And. (DTA->(FieldPos("DTA_STATUS")) > 0), .T., .F.)
	
lEstorno := lEstorna
	
If	lExec .And. lEstorno //Estorno Carregamento da Viagem
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o aHeader e aCols.                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd( aYesFields, 'DTA_ESTCAR' )
	AAdd( aYesFields, 'DUD_STATUS' )		//-- Status
	AAdd( aYesFields, 'DUD_STROTA' )		//-- Status Rota
	AAdd( aYesFields, 'DUD_SEQUEN' )		//-- Sequencia
	AAdd( aYesFields, 'DUD_STATUS' )		//-- Status
	AAdd( aYesFields, 'DTA_LOCAL' )			//-- Armazem
	AAdd( aYesFields, 'DTA_LOCALI')			//-- Endereco
	AAdd( aYesFields, 'DTA_UNITIZ')			//-- Armazem
	AAdd( aYesFields, 'DTA_CODANA')			//-- Endereco
	AAdd( aYesFields, 'DTA_FILDOC' )		//-- Fil.Docto.
	AAdd( aYesFields, 'DTA_DOC'    )		//-- No.Docto.
	AAdd( aYesFields, 'DTA_SERIE'  )		//-- Serie Docto.
	AAdd( aYesFields, 'DT6_NOMREM' )		//-- Nome Remet.
	AAdd( aYesFields, 'DT6_NOMDES' )		//-- Nome Dest.
	AAdd( aYesFields, 'DUE_BAIRRO' )		//-- Bairro
	AAdd( aYesFields, 'DUE_MUN'    )		//-- Municipio
	AAdd( aYesFields, 'DUE_EST'    )		//-- Estado
	AAdd( aYesFields, 'DT5_DATENT' )		//-- Prz.Entrega
	AAdd( aYesFields, 'DTA_QTDVOL' )		//-- Qtde.Volume
	AAdd( aYesFields, 'DT6_VOLORI' )		//-- Qtde.Volume
	AAdd( aYesFields, 'DT6_PESO'   )		//-- Peso Real
	AAdd( aYesFields, 'DT6_PESOM3' )		//-- Peso Cubado
	AAdd( aYesFields, 'DT6_VALMER' )		//-- Vlr. Mercadoria
	AAdd( aYesFields, 'DTA_TIPAGD' )		//-- Tipo do Agendamento de Entrega
	AAdd( aYesFields, 'DTA_DATAGD' )		//-- Data do Agendamento de Entrega
	AAdd( aYesFields, 'DTA_PRDAGD' )		//-- Período do Agendamento de Entrega
	AAdd( aYesFields, 'DTA_INIAGD' )		//-- Início do Agendamento de Entrega
	AAdd( aYesFields, 'DTA_FIMAGD' )		//-- Final do Agendamento de Entrega

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o aHeader e aCols.                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TMSFillGetDados(nOpc, "DTA", 2, xFilial("DTA")+cFILVIA+cVIAGEM, Iif(nOpc != 3,;
	{ || DTA->(DTA_FILIAL+DTA_FILORI+DTA_VIAGEM) }, {|| ""}), bSeekFor, {}, aYesFields )

	
	If Len(aCols) > 0
		dbSelectArea("DTA")
		dbSetOrder(1) 	//DTA_FILIAL+DTA_FILDOC+DTA_DOC+DTA_SERIE+DTA_FILORI+DTA_VIAGEM
	
		// Deixar selecionado para ESTORNO somente aqueles com STATUS igual a "DESCARREGADO" //
		For	nCount := 1 To Len(aCols)
			cESTCAR := "2"

			If !(GdDeleted(nCount))
				If MsSeek(xFilial("DTA") + aCols[nCount][GdFieldPos('DTA_FILDOC')] + aCols[nCount][GdFieldPos('DTA_DOC')] + aCols[nCount][GdFieldPos('DTA_SERIE' )] + cFILVIA + cVIAGEM )
					If (DTA->DTA_STATUS $ "5|8" ) // Descarregado ou Descarregado com Falha
						cESTCAR := "1"
					Endif	
				EndIf
			EndIf

			aCols[nCount][GdFieldPos('DTA_ESTCAR')] := cESTCAR
		Next nCount

		//-- Cria variaveis de memoria para operacoes de carregamento
		RegToMemory('DTA',.T.)
		M->DTA_FILIAL	:= xFilial('DTA')
		M->DTA_FILORI	:= cFILVIA
		M->DTA_VIAGEM	:= cVIAGEM

		Processa({|| TmsA210Grv({}, nOpc, lLocaliza)}, STR0009) //"Efetivando Descarregamento."
	EndIf	

ElseIf lExec .And. lTMSCDES // 5= Chegada de Viagem 
	
	If !lEventual
		
		cAliasQry	:= GetNextAlias()
		cQuery := ""
		cQuery	+=   " SELECT DTQ.DTQ_FILATU, DTW.DTW_ATIVID, DTW.DTW_DATREA, DTW.DTW_HORREA " + CRLF
		cQuery	+=     " FROM " + RetSqlName ("DTQ") + " DTQ " + CRLF
		cQuery	+=          " INNER JOIN " + RetSqlName ("DTW") + " DTW "
		cQuery	+=          "  ON (DTW.DTW_FILIAL = '" + xFilial ("DTW") + "' "
		cQuery	+=          "  AND DTW.DTW_FILORI = DTQ.DTQ_FILORI AND "
		cQuery	+=          "  DTW.DTW_VIAGEM = DTQ.DTQ_VIAGEM AND "
		cQuery	+=          "  DTW.DTW_STATUS = '2' AND "
		cQuery	+=          "  DTW.DTW_FILATU = DTQ.DTQ_FILATU AND "
		cQuery	+=          "  DTW.D_E_L_E_T_ = ' ') " + CRLF
		cQuery	+=    " WHERE DTQ.DTQ_FILIAL = '" + xFilial ("DTQ") + "' " + CRLF
		cQuery	+=      " AND DTQ.DTQ_FILORI = '" + cFILVIA + "' " + CRLF
		cQuery	+=      " AND DTQ.DTQ_VIAGEM = '" + cVIAGEM + "' " + CRLF
		cQuery	+=      " AND DTQ.D_E_L_E_T_ = ' ' " + CRLF	
		cQuery	+= " ORDER BY DTW.DTW_FILIAL, DTW.DTW_FILORI, DTW.DTW_VIAGEM, DTW.DTW_DATREA DESC, DTW.DTW_HORREA DESC " + CRLF
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)

		If (cAliasQry)->( !Eof() )
			cFilAtu := (cAliasQry)->DTQ_FILATU
			cFilAli := Posicione("DVL", 1, xFilial("DVL") + (cAliasQry)->DTQ_FILATU, "DVL_FILALI" )
			
			If !Empty(cFilAli) .And. TmsAlianca()
				cFilAtu  := cFilAli
				lDestAli := .T.
			EndIf
			
			If cAtivChg == (cAliasQry)->DTW_ATIVID
				lRet := TMSMovViag(cFILVIA, cVIAGEM, (cAliasQry)->DTW_ATIVID, , , , , cFilAtu, lDestAli)
			EndIf
			
			If !Empty(cAtivDca) .And. lRet
				DTW->(DbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
				DTW->(MsSeek(xFilial('DTW') + cFILVIA + cVIAGEM + cAtivDca + cFilAtu))
				
				If (DTW->DTW_STATUS == StrZero(1,Len(DTW->DTW_STATUS))) // 1=Em Aberto;2=Encerrado;9=Cancelado
				
					//Data e Hora de Inicio do apontamento de descarregamento
					If Empty(dDataIni).OR. Empty(cHoraIni)
						dDataIni	:= (cAliasQry)->DTW_DATREA
						cHoraIni	:= (cAliasQry)->DTW_HORREA
					EndIf
					
					//Data e Hora de Fim do apontamento de descarregamento
					If Empty(dDataFim).OR. Empty(cHoraFim)
						dDataFim	:= dDataBase
						cHoraFim    := StrTran(Left(Time(),5),":","")
					EndIf
					
					lRet := TMSA350Grv(3, cFILVIA, cVIAGEM, cAtivDca, dDataIni, cHoraIni, dDataFim, cHoraFim, .F., .F. , Space(Len(DTW->DTW_IDMPOS)) )
				EndIf
			EndIf
		EndIf

		(cAliasQry)->( DbCloseArea() )
	Else
		cAliasQry	:= GetNextAlias()
		
		cQuery := " SELECT	DUA_FILDOC					"
		cQuery += " 		,DUA_DOC	           		"
		cQuery += " 		,DUA_SERIE              	"
		cQuery += " FROM " + RetSqlName ("DUA") + " DUA "
			
		cQuery += " 	INNER JOIN " + RetSqlName ("DT2") + " DT2    "
		cQuery += " 	ON                              			 "
		cQuery += " 		DT2_FILIAL = '"+ FwxFilial("DT2") +"'    "
		cQuery += " 		AND DT2_CODOCO = DUA_CODOCO 			 "
		cQuery += " 		AND DT2.D_E_L_E_T_ = ' '				 "
		
		cQuery += " WHERE	DUA_FILIAL = '"+ FwxFilial("DUA") +"'	 "
		cQuery += " 		AND DUA_FILORI = '"+ cFILVIA +"' 		 "
		cQuery += " 		AND DUA_VIAGEM = '"+ cVIAGEM +"' 		 "
		cQuery += " 		AND DT2_TIPOCO  = '" + StrZero(13, Len(DT2->DT2_TIPOCO)) + "' "
		cQuery += " 		AND DUA.D_E_L_E_T_ = ' '    	 		 "
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)
		
		While (cAliasQry)->( !Eof() )
			A360ChgEvt((cAliasQry)->DUA_FILDOC, (cAliasQry)->DUA_DOC, (cAliasQry)->DUA_SERIE, cFILVIA, cVIAGEM)
			(cAliasQry)->( DbSkip() )	
		EndDo
					
	EndIf
EndIf

AEval( aAreas, { |x| RestArea(x) } )
Return(lRet)


/*/-----------------------------------------------------------
{Protheus.doc} IntDTCAtiv()
Verifica se a Integração esta ligada para o Documento
Uso: SIGATMS

@sample
//IntDTCAtiv(cFilDoc, cDoc, cSerie)                                                                                

@author Paulo Henrique Correa Cardoso	
@since 18/11/2015
@version 1.0
-----------------------------------------------------------/*/
Static Function IntDTCAtiv(cFilDoc, cDoc, cSerie)
Local aAreas		:= {}	// Recebe as areas que devem ser restauradas 
Local lRet			:= .F.	// Recebe o Retorno

Default cFilDoc 	:= ""	// Recebe a Filial do Documento
Default cDoc		:= ""	// Recebe o Documento 
Default cSerie		:= ""	// Recebe a Serie do Documento

aAreas	:= { DTC->(GetArea()), DY4->(GetArea()), GetArea() }

If  DTC->(FieldPos("DTC_CNFCOL"))>0

	dbSelectArea("DY4")
	DY4->( dbSetOrder(1) ) //Fil.Docto. + No.Docto. + Serie Docto. + Doc.Cliente + Serie Dc.Cli + Produto
	If DY4->(dbSeek(FwxFilial("DY4")+ cFilDoc + cDoc + cSerie))
	
		While DY4->( !EOF() .AND. DY4_FILIAL == FwxFilial("DY4") .AND. DY4_FILDOC == cFilDoc .AND. DY4_DOC == cDoc  .AND. DY4_SERIE == cSerie )
			
			DbSelectArea("DTC")
			DbSetOrder(2) //Filial + Doc.Cliente + Serie Dc.Cli + Remetente + Loja Remet. + Cod. Produto				
			If DTC->(dbSeek(xFilial("DTC")+DY4->DY4_NUMNFC+DY4->DY4_SERNFC+DY4->DY4_CLIREM+DY4->DY4_LOJREM+DY4->DY4_CODPRO+DY4->DY4_FILORI+DY4->DY4_LOTNFC))						
				
				If DTC->DTC_CNFCOL == "1"
					lRet := .T.
				EndIf
				
			Endif					
			
			DY4->( dbSkip() )
		EndDo	
	Else	
		dbSelectArea("DTC")
		DTC->( dbSetOrder(3) )
		If DTC->( dbSeek(FwxFilial("DTC")+ cFilDoc  + cDoc + cSerie ) )
			
			While DTC->( !EOF() .AND. DTC_FILIAL == FwxFilial("DTC") .AND. DTC_FILDOC == cFilDoc .AND. DTC_DOC == cDoc  .AND. DTC_SERIE == cSerie )
			
				If DTC->DTC_CNFCOL == "1"
					lRet := .T.
				EndIf
				
				DTC->(dbSkip())
			EndDo
		EndIf
	
	EndIf
Else
	lRet := .T.
EndIf

AEval( aAreas, { |x| RestArea(x) } )

Return lRet

/*/-----------------------------------------------------------
{Protheus.doc} AtuStsEtq()
Atualiza as Etiquetas do Documento
Uso: SIGATMS

@sample
//AtuStsEtq(cFilOri,cViagem,cFildoc,cDoc,cSerie,cStatus)                                                                                  

@author Paulo Henrique Correa Cardoso	
@since 10/11/2015
@version 1.0
-----------------------------------------------------------/*/
Static Function AtuStsEtq(cFilOri,cViagem,cFildoc,cDoc,cSerie,cStatus)
Local cMsgErro 		:= ""	// Recebe a Mensagem de erro de Retorno
Local aCpo			:= {} 	// Recebe o campos da Etiqueta
Local aAtuEtqs		:= {}	// Recebe as Etiquetas que serão atualizadas
Local aRetAtu	 	:= {}	// Recebe a Retorno da Rotina de Atualização de Etiquetas
Local cFilNF		:= ""	// Recebe a Filial da Nota
Local cNF			:= ""	// Recebe a Nota
Local cSerNf		:= ""	// Recebe a serie da Nota
Local cProd			:= ""	// Recebe o codigo do Produto
Local cClirem 		:= ""	// Recebe o cliente Remetente
Local cLojRem 		:= ""	// Recebe a loja do cliente Remetente
Local cLote 		:= ""	// Recebe o Lote
Local cAliasQry		:= ""	// Recebe o Proximo alias disponivel
Local cQuery		:= ""	// Recebe a Query

Default cFilOri		:= ""	// Recebe a Filial de Origem da Viagem
Default cViagem		:= ""   // Recebe a Viagem
Default cFildoc		:= ""   // Recebe a Filial do Documento 
Default cDoc   		:= ""   // Recebe o Documento 
Default cSerie 		:= ""   // Recebe a Serie do Documento 
Default cStatus 	:= ""	// Recebe o Status


// Obter as Notas Fiscais do Documento da DTA,para Efetuar a Atualização de suas Etiquetas.	
cAliasQry	:= GetNextAlias()

If !Empty(cFilDoc) .AND. !Empty(cDoc) .AND. !Empty(cSerie)
	
	cQuery	+= " SELECT * FROM ( 				"											+ CRLF	
	cQuery	+= " SELECT			DDR.DDR_CODETI, "											+ CRLF
	cQuery	+= " 				DDR.DDR_FILORI,	"											+ CRLF
	cQuery	+= " 				DDR.DDR_CLIREM,	"											+ CRLF
	cQuery	+= " 				DDR.DDR_LOJREM,	"											+ CRLF
	cQuery	+= " 				DDR.DDR_LOTNFC,	"											+ CRLF
	cQuery	+= " 				DTC.DTC_FILORI, "											+ CRLF
	cQuery	+= " 				DTC.DTC_NUMNFC, "											+ CRLF
	cQuery	+= " 				DTC.DTC_SERNFC, "											+ CRLF
	cQuery	+= " 				DTC.DTC_LOTNFC, "											+ CRLF
	cQuery	+= " 				DTC.DTC_CODPRO  "											+ CRLF
	cQuery	+=   " FROM " + RetSqlName ("DTC") + " DTC "									+ CRLF
	cQuery	+= " INNER JOIN " 	+ RetSqlName ("DDR") + " DDR "								+ CRLF
	cQuery	+= " ON 				DDR.DDR_FILIAL =  '" + FwxFilial ("DDR") + "' "			+ CRLF
	cQuery	+= " AND 				DDR.DDR_FILORI =  DTC.DTC_FILORI "						+ CRLF
	cQuery	+= " AND 				DDR.DDR_LOTNFC =  DTC.DTC_LOTNFC "						+ CRLF
	cQuery	+= " AND 				DDR.DDR_FILNFC =  DTC.DTC_FILORI "						+ CRLF
	cQuery	+= " AND 				DDR.DDR_NUMNFC =  DTC.DTC_NUMNFC "						+ CRLF
	cQuery	+= " AND 				DDR.DDR_SERNFC =  DTC.DTC_SERNFC "						+ CRLF
	cQuery	+= " AND 				DDR.DDR_CODPRO =  DTC.DTC_CODPRO "						+ CRLF
	cQuery	+= " AND 				DDR.DDR_CLIREM =  DTC.DTC_CLIREM "						+ CRLF
	cQuery	+= " AND 				DDR.DDR_LOJREM =  DTC.DTC_LOJREM "						+ CRLF
	cQuery	+= " AND 				DDR.D_E_L_E_T_ =  ' ' " 								+ CRLF
	cQuery	+=  " WHERE DTC.DTC_FILIAL = '" + FwxFilial ("DTC") + "' " 						+ CRLF
	cQuery	+=    " AND DTC.DTC_FILDOC = '" + cFilDoc + "' " 								+ CRLF
	cQuery	+=    " AND DTC.DTC_DOC = '"    + cDoc + "' " 									+ CRLF
	cQuery	+=    " AND DTC.DTC_SERIE = '"  + cSerie + "' " 								+ CRLF
	cQuery	+=    " AND DTC.D_E_L_E_T_ = ' ' " 												+ CRLF	

	//-- Pesquisa De Reentregas DY4
	If ChkFile("DY4")

		cQuery	+= " UNION "	 															+ CRLF

		cQuery	+= " SELECT			DDR.DDR_CODETI, "										+ CRLF
		cQuery	+= " 				DDR.DDR_FILORI,	"										+ CRLF
		cQuery	+= " 				DDR.DDR_CLIREM,	"										+ CRLF
		cQuery	+= " 				DDR.DDR_LOJREM,	"										+ CRLF
		cQuery	+= " 				DDR.DDR_LOTNFC,	"										+ CRLF
		cQuery	+= " 				DTC.DTC_FILORI, "										+ CRLF
		cQuery	+= " 				DTC.DTC_NUMNFC, "										+ CRLF
		cQuery	+= " 				DTC.DTC_SERNFC, "										+ CRLF
		cQuery	+= " 				DTC.DTC_LOTNFC, "										+ CRLF
		cQuery	+= " 				DTC.DTC_CODPRO  "										+ CRLF
		cQuery	+= " FROM " 			+ RetSqlName ("DTC") + " DTC " 						+ CRLF
		cQuery	+= " INNER JOIN " 	+ RetSqlName ("DDR") + " DDR "							+ CRLF
		cQuery	+= " ON 				DDR.DDR_FILIAL =  '" + FwxFilial ("DDR") + "' "		+ CRLF
		cQuery	+= " AND 				DDR.DDR_FILORI =  DTC.DTC_FILORI "					+ CRLF
		cQuery	+= " AND 				DDR.DDR_LOTNFC =  DTC.DTC_LOTNFC "					+ CRLF
		cQuery	+= " AND 				DDR.DDR_FILNFC =  DTC.DTC_FILORI "					+ CRLF
		cQuery	+= " AND 				DDR.DDR_NUMNFC =  DTC.DTC_NUMNFC "					+ CRLF
		cQuery	+= " AND 				DDR.DDR_SERNFC =  DTC.DTC_SERNFC "					+ CRLF
		cQuery	+= " AND 				DDR.DDR_CODPRO =  DTC.DTC_CODPRO "					+ CRLF
		cQuery	+= " AND 				DDR.DDR_CLIREM =  DTC.DTC_CLIREM "					+ CRLF
		cQuery	+= " AND 				DDR.DDR_LOJREM =  DTC.DTC_LOJREM "					+ CRLF
		cQuery	+= " AND 				DDR.D_E_L_E_T_ =  ' ' " 							+ CRLF
		cQuery	+= " INNER JOIN "		+ RetSqlName ("DY4") + " DY4 "						+ CRLF
		cQuery	+= " ON    			DY4.DY4_FILIAL =  '" + FwxFilial ("DY4") + "' " 		+ CRLF
		cQuery	+= " AND 				DY4.DY4_FILORI =  DTC.DTC_FILORI "					+ CRLF
		cQuery	+= " AND 				DY4.DY4_LOTNFC =  DTC.DTC_LOTNFC "					+ CRLF
		cQuery	+= " AND 				DY4.DY4_NUMNFC =  DTC.DTC_NUMNFC "					+ CRLF
		cQuery	+= " AND 				DY4.DY4_SERNFC =  DTC.DTC_SERNFC "					+ CRLF
		cQuery	+= " AND 				DY4.DY4_CODPRO =  DTC.DTC_CODPRO "					+ CRLF
		cQuery	+= " AND 				DY4.DY4_FILDOC =  '" + cFilDoc + "' " 				+ CRLF
		cQuery	+= " AND 				DY4.DY4_DOC    =  '" + cDoc + "' " 					+ CRLF
		cQuery	+= " AND 				DY4.DY4_SERIE  =  '" + cSerie + "' " 				+ CRLF
		cQuery	+= " AND 				DY4.D_E_L_E_T_ =  ' ' " 							+ CRLF
		cQuery	+= " WHERE 			DTC.DTC_FILIAL =  '" + FwxFilial ("DTC") + "' " 		+ CRLF
		cQuery	+= " AND 				DTC.D_E_L_E_T_ =  ' ' " 							+ CRLF

	EndIf
	cQuery += " ) TRB "
	cQuery += " ORDER BY  DTC_FILORI, "
	cQuery += "           DTC_NUMNFC, "
	cQuery += "           DTC_SERNFC, "
	cQuery += "           DTC_CODPRO  "
	cQuery := ChangeQuery(cQuery)

	dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)

	// Atualiza as Etiquetas do Doc
	While (cAliasQry)->( !Eof() ) 

		aCpo := {}
		// Campos que serão atualizados na Etiqueta 
		AADD(aCpo,{"DDR", "DDR_STATUS"  , cStatus})
		AADD(aCpo,{"DDR", "DDR_FILORI"  , (cAliasQry)->DDR_FILORI})
		AADD(aCpo,{"DDR", "DDR_CODETI"  , (cAliasQry)->DDR_CODETI})
		AADD(aCpo,{"DDW", "DDW_FILORI"  , (cAliasQry)->DDR_FILORI})
		AADD(aCpo,{"DDW", "DDW_CODETI"  , (cAliasQry)->DDR_CODETI})
		AADD(aCpo,{"DDW", "DDW_CODOPE"  , "1"})
		AADD(aCpo,{"DDW", "DDW_FILDOC"  , cFildoc})
		AADD(aCpo,{"DDW", "DDW_DOC"  	, cDoc})
		AADD(aCpo,{"DDW", "DDW_SERIE"  	, cSerie})
		AADD(aCpo,{"DDW", "DDW_DATMOV"  , dDataBase})
		AADD(aCpo,{"DDW", "DDW_HORETI"  , TIME()})
		AADD(aCpo,{"DDW", "DDW_CODUSR"  , RetCodUsr()})
		AADD(aCpo,{"DDW", "DDW_NOMUSR"  , AllTrim(UsrFullName(RetCodUsr()))})
		AADD(aCpo,{"DDW", "DDW_FUNCAO"  , FUNNAME()})
		AADD(aCpo,{"DDW", "DDW_STATUS"  , cStatus})
		AADD(aCpo,{"DDW", "DDW_VIAGEM"  , cViagem})
		AADD(aCpo,{"DDW", "DDW_FILVGM"  , cFilOri})
		
		AADD(aAtuEtqs,aCpo)
		
		cFilNF	:= (cAliasQry)->DTC_FILORI
		cNF		:= (cAliasQry)->DTC_NUMNFC
		cSerNf	:= (cAliasQry)->DTC_SERNFC
		cProd	:= (cAliasQry)->DTC_CODPRO
		cClirem := (cAliasQry)->DDR_CLIREM
		cLojRem := (cAliasQry)->DDR_LOJREM
		cLote 	:= (cAliasQry)->DTC_LOTNFC
		
		(cAliasQry)->( DbSkip() )
		
		If (cAliasQry)->( Eof() ) .OR. cFilNF != (cAliasQry)->DTC_FILORI .OR. cNF != (cAliasQry)->DTC_NUMNFC .OR. ;
		   cSerNf != (cAliasQry)->DTC_SERNFC .OR. cProd != (cAliasQry)->DTC_CODPRO  
			
			aRetAtu := A055xAut( cFilNF, cNF, cSerNf, cClirem, cLojRem ,cLote, cProd, aAtuEtqs, MODEL_OPERATION_UPDATE , .T. )
			aAtuEtqs := {}
			
			// Verifica erro na atualização de Etiquetas
			If !aRetAtu[1]
				cMsgErro := STR0015 //"Erro na Atualização de Etiquetas"
				 Exit
			EndIf
		EndIf
		
	EndDo
	(cAliasQry)->( dbCloseArea() )	
Else
	cMsgErro := STR0007 //"Não Possui Documento para realizar o Processamento"
EndIf

Return cMsgErro




/*/-----------------------------------------------------------
{Protheus.doc} VerFilOri()
Identificar se o Processo da Viagem encontra-se sendo executado na	
Filial de Origem da Viagem 

Uso: SIGATMS

@sample
//VerFilOri()                                                                                      

@author Paulo Henrique Correa Cardoso	
@since 09/11/2015
@version 1.0
-----------------------------------------------------------/*/
Function VerFilOri(cFilOri,cViagem)

Local cAliasQry := ""		// Recebe o Proximo Alias Disponivel
Local cQuery 	:= ""		// Recebe a Query
Local lRet		:= .F.		// Recebe o Retorno

Default cFilOri := ""		// Recebe a Filial de Origem da Viagem
Default cViagem := ""		// Recebe a Viagem
	
If !Empty(cFilOri) .AND. !Empty(cViagem)

	cAliasQry	:= GetNextAlias()
	cQuery := ""
	cQuery	+= " SELECT DTQ.DTQ_FILORI, DTQ.DTQ_FILATU " + CRLF
	cQuery	+= " FROM " + RetSqlName ("DTQ") + " DTQ " + CRLF
	cQuery	+=  " WHERE DTQ.DTQ_FILIAL = '" + xFilial ("DTQ") + "' " + CRLF
	cQuery	+=    " AND DTQ.DTQ_FILORI = '" + cFilOri + "' " + CRLF
	cQuery	+=    " AND DTQ.DTQ_VIAGEM = '" + cViagem + "' " + CRLF
	cQuery	+=    " AND DTQ.D_E_L_E_T_ = ' ' " + CRLF	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)

	If (cAliasQry)->( !Eof() )

		If (cAliasQry)->DTQ_FILORI == (cAliasQry)->DTQ_FILATU
			lRet := .T.		// Filial de Origem
		Else
			lRet := .F. 	// Outra Filial
		EndIf
		
	EndIf
	(cAliasQry)->( dBCloseArea() )
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TMSStsCar
Retorna o Status da DTA Venture
@class
@author	Paulo Henrique Corrêa Cardoso
@version	1.0
@since		06/05/2015
@return	
@Param		cFilDoc	: 	Recebe a Filial do Documento.
@Param		cDoc	: 	Recebe o Documento.
@Param		cSerie	: 	Recebe a Serie do Docuento.
@Param		cFilOri	: 	Recebe a Filial de Origem da Viagem.
@Param		cViagem	: 	Recebe o Código da Viagem.
@sample

/*/
//------------------------------------------------------------------- 
Function TMSStsCar(cFilDoc,cDoc,cSerie,cFilOri,cViagem )
Local cRet 		:= ""			// Recebe o Retorno
Local aAreas	:= {}			// Recebe a Area da DTA e a Area Ativa
Default cFilDoc := ""			// Recebe a Filial do Documento.
Default cDoc 	:= ""			// Recebe o Documento.
Default cSerie 	:= ""			// Recebe a Serie do Docuento.
Default cFilOri := ""			// Recebe a Filial de Origem da Viagem.
Default cViagem := ""			// Recebe o Código da Viagem.

aAreas	:= { DTA->(GetArea()),DTQ->(GetArea()),GetArea() }	


dbSelectArea("DTA")
DTA->(dbSetOrder(1))

If DTA->( dbSeek( FwxFilial("DTA") + cFilDoc + cDoc + cSerie + cFilOri + cViagem ) )
	cRet := DTA->DTA_STATUS
EndIf

//Verifica se a Conferencia com o Pack Locator esta ligada pra viagem
DbSelectArea("DTQ")
DbSetOrder(2)
If MsSeek(xFilial("DTQ") + cFilOri + cViagem,.f.)

	If DTQ->(FieldPos("DTQ_CNFCOL"))>0
	
		If DTQ->DTQ_CNFCOL != "1"
			cRet := "0"
		EndIf
		
	EndIf
	
EndIf

AEval( aAreas, { |x| RestArea(x) } )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TMSRemovVg
Remove as etiquetas da viagem e volta ao ultimo status antes da viagem
@class
@author	Paulo Henrique Corrêa Cardoso
@version	1.0
@since		11/05/2015
@return	
@Param		cFilNfc	: 	Recebe a Filial da Nota fiscal do cliente .
@Param		cNfc	: 	Recebe a Nota fiscal do cliente.
@Param		cSerNfc	: 	Recebe a Serie da Nota fiscal do cliente.
@Param		cCliRem :   Recebe o Cliente remetente
@Param		cLojRem :	Recebe a Loja do Cliente Remetente
@Param		cLotNfc	: 	Recebe o lote.
@Param		cProduto:   Recebe o Produto
@sample

/*/
//------------------------------------------------------------------- 
Function TMSRemovVg(cFilNfc, cNfc, cSerNfc, cCliRem, cLojRem ,cLotNfc, cProduto)
Local cQuery	 := ""				// Recebe a Query
Local aArea 	 := GetArea()		// Recebe a area atual
Local cAliasQry	 := GetNextAlias()	// Recebe a proxima alias disponivel
Local cStatus	 := ""				// Recebe o Status
Local aAtuEtqs	 := {}				// Recebe as Etiquetas
Local aCpo		 := {}				// Recebe os dados da Etiqueta
Local aRetAtu	 := {.F.,""}		// Recebe o Retorno

// Monta a Query
cQuery := IntQrUltSt(cFilNfc,cNfc,cSerNfc,cLotNfc,,,,"","5")
dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)

dbSelectArea("DDW")
DDW->(dbSetOrder(1))
While (cAliasQry)->( !Eof() )
	aCpo    := {}

	DDW->(dbGoTo((cAliasQry)->RECNO))
	cStatus := DDW->DDW_STATUS
	If DDW->( !EOF() )
		// Campos que serão atualizados na Etiqueta 
		AADD(aCpo,{"DDR", "DDR_STATUS"  , cStatus})
		AADD(aCpo,{"DDR", "DDR_FILORI"  , DDW->DDW_FILORI})
		AADD(aCpo,{"DDR", "DDR_CODETI"  , DDW->DDW_CODETI})
		AADD(aCpo,{"DDW", "DDW_FILORI"  , DDW->DDW_FILORI})
		AADD(aCpo,{"DDW", "DDW_CODETI"  , DDW->DDW_CODETI})
		AADD(aCpo,{"DDW", "DDW_CODOPE"  , "1"})
		AADD(aCpo,{"DDW", "DDW_DATMOV"  , dDataBase})
		AADD(aCpo,{"DDW", "DDW_HORETI"  , TIME()})
		AADD(aCpo,{"DDW", "DDW_CODUSR"  , RetCodUsr()})
		AADD(aCpo,{"DDW", "DDW_NOMUSR"  , AllTrim(UsrFullName(RetCodUsr()))})
		AADD(aCpo,{"DDW", "DDW_FUNCAO"  , FUNNAME()})
		AADD(aCpo,{"DDW", "DDW_STATUS"  , cStatus})
									  
		AADD(aAtuEtqs,aCpo)
	EndIf
	
	(cAliasQry)->( DbSkip() )
EndDo

// Atualiza DDR e DDW
If Len(aAtuEtqs) > 0
	aRetAtu := A055xAut( cFilNfc, cNfc, cSerNfc, cCliRem, cLojRem ,cLotNfc, cProduto, aAtuEtqs, MODEL_OPERATION_UPDATE , .F. )
EndIf				

(cAliasQry)->( DbCloseArea() )	
RestArea(aArea)
Return aRetAtu

//-------------------------------------------------------------------
/*/{Protheus.doc} IntGvOldSt
Realiza a copia do registro da movimentação de Etiqueta Referente ao Ultimo Status
@class
@author	Paulo Henrique Corrêa Cardoso
@version	1.0
@since		11/05/2015
@return	
@Param		cFilNfc	: 	Recebe a Filial da Nota fiscal do cliente .
@Param		cNfc	: 	Recebe a Nota fiscal do cliente.
@Param		cSerNfc	: 	Recebe a Serie da Nota fiscal do cliente.
@Param		cCliRem :   Recebe o Cliente remetente
@Param		cLojRem :	Recebe a Loja do Cliente Remetente
@Param		cLotNfc	: 	Recebe o lote.
@Param		cProduto:   Recebe o Produto
@sample

/*/
//------------------------------------------------------------------- 
Function IntGvOldSt(aDocs,cStatus)
Local aAreaAtu	:= GetArea()
Local cQuery		:= ""
Local aCpo    	:= {}
Local cAliasQry	:= ""
Local aAreaDDW	:= {}
Local nCount		:= 0

Default aDocs 	:= {} 
Default cStatus	:= ""

If Len(aDocs) > 0

	dbSelectArea("DTA")
	
	For nCount := 1 To Len(aDocs)
		cAliasQry	:= GetNextAlias()
		DTA->(dbGoTo(aDocs[nCount][1]) )
		
		cQuery := IntQrUltSt(,,,,DTA->DTA_FILDOC,DTA->DTA_DOC,DTA->DTA_SERIE,DTA->DTA_VIAGEM,cStatus)
		dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)

		dbSelectArea("DDR")
		DDR->(dbSetOrder(1))
		dbSelectArea("DDW")
		
		While (cAliasQry)->( !Eof() )
			aCpo    := {}
			DDW->(dbGoTo((cAliasQry)->RECNO))
			
			If DDR->( dbSeek(FwxFilial("DDR")+ DDW->DDW_FILORI + DDW->DDW_CODETI) )
				RecLock('DDR',.F.)
				DDR->DDR_STATUS := DDW->DDW_STATUS
				DDR->(MsUnLock())
			EndIf
			
			aAreaDDW := DDW->(GetArea())
			
			AADD(aCpo,{"DDW_DATMOV"  , dDataBase})
			AADD(aCpo,{"DDW_HORETI"  , TIME()})
			AADD(aCpo,{"DDW_CODUSR"  , RetCodUsr()})
			AADD(aCpo,{"DDW_NOMUSR"  , AllTrim(UsrFullName(RetCodUsr()))})
			AADD(aCpo,{"DDW_FUNCAO"  , FUNNAME()})
			
			DDW->(TmsCopyReg(aCpo))
			RestArea(aAreaDDW)
			
			(cAliasQry)->( DbSkip() )
		EndDo
		(cAliasQry)->(dbCloseArea())
	Next nCount
	
	
EndIf

RestArea(aAreaAtu)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} IntQrUltSt
Busca o Ultimo registro de movimentação de Etiqueta antes de um determinado Status
@class
@author	Paulo Henrique Corrêa Cardoso
@version	1.0
@since		18/03/2016
@return	
@Param		cFilNfc	: 	Recebe a Filial da Nota fiscal do cliente .
@Param		cNfc		: 	Recebe a Nota fiscal do cliente.
@Param		cSerNfc	: 	Recebe a Serie da Nota fiscal do cliente.
@Param		cCliRem	:   Recebe o Cliente remetente
@Param		cLojRem 	:	Recebe a Loja do Cliente Remetente
@Param		cLotNfc	: 	Recebe o lote.
@Param		cViagem	:   Recebe a Viagem
@Param		cStatus	:   Recebe o Status
@sample

/*/
//------------------------------------------------------------------- 
Function IntQrUltSt(cFilNfc,cNfc,cSerNfc,cLotNfc,cFilDoc,cDoc,cSerie,cViagem,cStatus)
Local cQuery := ""

Default cFilNfc	:= ""
Default cNfc		:= ""
Default cSerNfc	:= ""
Default cLotNfc	:= ""
Default cFilDoc	:= ""
Default cDoc		:= ""
Default cSerie	:= ""
Default cViagem	:= ""
Default cStatus	:= ""


If (!Empty(cFilNfc).AND. !Empty(cNfc).AND. !Empty(cSerNfc).AND. !Empty(cLotNfc).OR.;
   (!Empty(cFilDoc) .AND. !Empty(cDoc).AND. !Empty(cSerie) ) ) .AND. !Empty(cStatus)

	cQuery += " SELECT MAX(DDW.R_E_C_N_O_) AS RECNO  	  		" + CRLF
	cQuery += " FROM " + RetSqlName ("DDR") + " AS DDR         	" + CRLF
	cQuery += " INNER JOIN " + RetSqlName ("DDW") + " AS DDW   	" + CRLF
	cQuery += " 	ON DDR_FILIAL = DDW_FILIAL          			" + CRLF
	cQuery += " 	AND DDR_FILORI = DDW_FILORI         			" + CRLF
	cQuery += " 	AND DDR_CODETI = DDW_CODETI         			" + CRLF
	cQuery += " WHERE DDR_FILIAL = '"+ FwxFilial("DDR") +"'    	" + CRLF
	If !Empty(cFilNfc).AND. !Empty(cNfc).AND. !Empty(cSerNfc).AND. !Empty(cLotNfc)
		cQuery += " 	  AND DDR_FILNFC = '"+ cFilNfc +"'           	" + CRLF
		cQuery += " 	  AND DDR_NUMNFC = '"+ cNfc +"'      		  	" + CRLF
		cQuery += " 	  AND DDR_SERNFC = '"+ cSerNfc +"'           	" + CRLF
		cQuery += " 	  AND DDR_LOTNFC = '"+ cLotNfc +"'           	" + CRLF

	ElseIf !Empty(cFilDoc) .AND. !Empty(cDoc).AND. !Empty(cSerie)
		cQuery += " 	AND DDW_FILDOC = '"+ cFilDoc +"'  				" + CRLF
		cQuery += " 	AND DDW_DOC = '"+ cDoc +"'  					" + CRLF
		cQuery += " 	AND DDW_SERIE = '"+ cSerie +"'  				" + CRLF
	EndIf
	
	cQuery += " 	  AND DDW_VIAGEM = '"+ cViagem +"'    			" + CRLF
	cQuery += " 	  AND DDW_STATUS < '"+ cStatus +"'          	" + CRLF
	cQuery += " 	  AND DDR.D_E_L_E_T_ = ' '          			" + CRLF
	cQuery += " 	  AND DDW.D_E_L_E_T_ = ' '          			" + CRLF
	cQuery += " GROUP BY DDW_CODETI                     			" + CRLF
	
	cQuery := ChangeQuery(cQuery)
EndIf

Return cQuery

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TMSLotDDR ºAutor Adalberto Monteiro  º Data ³  08/04/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada para efetuar a atualização do Status de   º±±
±±º          ³ todas as Etiquetas (DDR) de um Determinado Lote informado. º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Booleano                                                   º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSLotDDR( cFILORI, cLOTNFC, cStatDE, cStatPARA, cViagem, aNfCli, cFilOco, cNumOco,lVisual )

Local aAreas		:= { DTP->(GetArea()), GetArea() }			// Recebe as Areas Ativas
Local aATUDDR		:= {}										// Recebe os dados da Etiqueta
Local cQuery		:= ""										// Recebe a Query
Local cAliasQry		:= GetNextAlias()							// Recebe o Proximo alias disponivel
Local lRet			:= .T.										// Recebe o Retorno
Local cFilNF		:= ""										// Recebe a Filial da Nota
Local cNF			:= ""										// Recebe a Nota
Local cSerNf		:= ""										// Recebe a serie da Nota
Local cProd			:= ""										// Recebe o codigo do Produto
Local cClirem 		:= ""										// Recebe o cliente Remetente
Local cLojRem 		:= ""										// Recebe a loja do cliente Remetente
Local cLote 		:= ""										// Recebe o Lote
Local aAtuEtqs		:= {}										// Recebe as Etiquetas que deverão ser atualizadas
Local aCpo			:= {}										// Recebe os campos 
Local aRetAtu		:= {}										// Recebe o Retorno da Atualização de etiquetas

Default cFILORI		:= ""										// Recebe a Filial de Origem
Default cLOTNFC		:= ""										// Recebe o Lote
Default cStatDE		:= StrZero(4,Len(DDR->DDR_STATUS)) 			// 4 - Falha Conferência NF 
Default cStatPARA	:= StrZero(3,Len(DDR->DDR_STATUS)) 			// 3 - Conferido NF
Default cViagem		:= ""										// Recebe a Viagem
Default aNFCli		:= {}										// Se Vier Informado Filtra Query
Default cFilOco		:= ""
Default cNumOco		:= ""
Default lVisual		:= .T.			

lRet := Iif( AliasInDic("DDR") .And. AliasInDic("DDW") .And. lINTVENT .And. !Empty(cFILORI).And. (!Empty(cLOTNFC).Or.!Empty(cViagem)), .T., .F.)

If lRet

	cQuery := QryEtqsSts(cFILORI,cViagem,cStatDE,cLOTNFC,aNFCli)

	dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)
	
	If (cAliasQry)->( !Eof() )

		While (cAliasQry)->( !Eof() )
			aCpo := {}
			// Campos que serão atualizados na Etiqueta 
			AADD(aCpo,{"DDR", "DDR_STATUS"  , cStatPARA})
			AADD(aCpo,{"DDR", "DDR_FILORI"  , (cAliasQry)->DDR_FILORI})
			AADD(aCpo,{"DDR", "DDR_CODETI"  , (cAliasQry)->DDR_CODETI})
			AADD(aCpo,{"DDW", "DDW_FILORI"  , (cAliasQry)->DDR_FILORI})
			AADD(aCpo,{"DDW", "DDW_CODETI"  , (cAliasQry)->DDR_CODETI})
			AADD(aCpo,{"DDW", "DDW_CODOPE"  , "1"})
			AADD(aCpo,{"DDW", "DDW_FILDOC"  , (cAliasQry)->DTC_FILDOC})
			AADD(aCpo,{"DDW", "DDW_DOC"  	, (cAliasQry)->DTC_DOC})
			AADD(aCpo,{"DDW", "DDW_SERIE"  	, (cAliasQry)->DTC_SERIE})
			AADD(aCpo,{"DDW", "DDW_DATMOV"  , dDataBase})
			AADD(aCpo,{"DDW", "DDW_HORETI"  , TIME()})
			AADD(aCpo,{"DDW", "DDW_CODUSR"  , RetCodUsr()})
			AADD(aCpo,{"DDW", "DDW_NOMUSR"  , AllTrim(UsrFullName(RetCodUsr()))})
			AADD(aCpo,{"DDW", "DDW_FUNCAO"  , FUNNAME()})
			AADD(aCpo,{"DDW", "DDW_STATUS"  , cStatPARA})
			AADD(aCpo,{"DDW", "DDW_FILOCO"  , cFilOco})
			AADD(aCpo,{"DDW", "DDW_NUMOCO"  , cNumOco})
			
			AADD(aAtuEtqs,aCpo)
			
			cFilNF	:= (cAliasQry)->DTC_FILORI
			cNF		:= (cAliasQry)->DTC_NUMNFC
			cSerNf	:= (cAliasQry)->DTC_SERNFC
			cProd	:= (cAliasQry)->DTC_CODPRO
			cClirem := (cAliasQry)->DDR_CLIREM
			cLojRem := (cAliasQry)->DDR_LOJREM
			cLote 	:= (cAliasQry)->DTC_LOTNFC
			
			(cAliasQry)->( DbSkip() )
			
			If (cAliasQry)->( Eof() ) .OR. cFilNF != (cAliasQry)->DTC_FILORI .OR. cNF != (cAliasQry)->DTC_NUMNFC .OR. ;
			   cSerNf != (cAliasQry)->DTC_SERNFC .OR. cProd != (cAliasQry)->DTC_CODPRO  
				
				aRetAtu := A055xAut( cFilNF, cNF, cSerNf, cClirem, cLojRem ,cLote, cProd, aAtuEtqs, MODEL_OPERATION_UPDATE , lVisual )
				aAtuEtqs := {}
				
				// Verifica erro na atualização de Etiquetas
				If !aRetAtu[1]
					 lRet := .F.
					 Exit
				EndIf
			EndIf

		EndDo

	EndIf

	(cAliasQry)->( DbCloseArea() )
EndIf

AEval( aAreas, { |x| RestArea(x) } )

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSLotXEtiºAutor Adalberto Monteiro  º Data ³  06/01/15     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada para Validar Lotes x Suas Etiquetas (NFS) º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSLotXEti( cFILORI, cLOTNFC, cFILNFC, cCLIREM, cLOJREM, cNUMNFC, cSERNFC, lAtuLote )
	Local aAreas		:= { DTP->(GetArea()), DTC->(GetArea()), GetArea() } 
	Local lMVTMSCOBR	:= SuperGetMv( "MV_TMSCOBR" , .F. , .F.,  )	// Verifica se a conferência das etiquetas é obrigatória antes do cálculo do frete.
	Local lRet			:= .T.
	Local cQuery		:= ""
	Local cAliasQry		:= ""
	Local cMsgErr		:= ""
	Local nTOTEtiq		:= 0 // Total de Etiquetas x Notas Fiscais
	Local nTOTConf		:= 0 // Total de Notas Fiscais com suas Etiquetas ja com Conferencia OK
	Local nI			:= 0
	Local aMsgErr		:= {}

	Default cFILORI		:= ""
	Default cLOTNFC		:= ""
	Default cFILNFC		:= ""
	Default cCLIREM		:= ""
	Default cLOJREM		:= ""
	Default cNUMNFC		:= ""
	Default cSERNFC		:= ""
	Default lAtuLote 	:= .F.
	
	If !(AliasInDic("DDR")) .Or. !(AliasInDic("DDW"))
		lMVTMSCOBR	:= .F.
		lRet		:= .F.
	EndIf

	If lRet .And. lMVTMSCOBR
		If Empty(cFILORI) .And. Empty(cLOTNFC) .And. !Empty(cFILNFC) .And. !Empty(cCLIREM) .And. !Empty(cLOJREM) .And. !Empty(cNUMNFC) .And. !Empty(cSERNFC)

			// Obter o Numero do Lote a partir dos dados da Nota Fiscal informada //
			cAliasQry	:= GetNextAlias()
			cQuery	:= " "
			cQuery	+= " SELECT	* " 																	+ CRLF
			cQuery	+= " FROM		( " 																	+ CRLF
			cQuery	+= " 				SELECT		DTC.DTC_FILORI AS DTC_FILORI, " 					+ CRLF
			cQuery	+= " 							DTC.DTC_LOTNFC AS DTC_LOTNFC,  " 					+ CRLF
			cQuery	+= " 							'DTC' AS ORIGEM  "				 					+ CRLF
			cQuery	+=   " FROM " + RetSqlName ("DTC") + " DTC " + CRLF
			cQuery	+=    " WHERE DTC.DTC_FILIAL = '" + xFilial ("DTC") + "' " + CRLF
			cQuery	+= " 				AND 		DTC.DTC_FILORI = '" + cFILNFC + "' " 				+ CRLF
			cQuery	+=      " AND DTC.DTC_CLIREM = '" + cCLIREM + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_LOJREM = '" + cLOJREM + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_NUMNFC = '" + cNUMNFC + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_SERNFC = '" + cSERNFC + "' " + CRLF
			cQuery	+=      " AND DTC.D_E_L_E_T_ = ' ' " + CRLF

			//-- Pesquisa De Reentregas DY4
			If ChkFile("DY4")

				cQuery	+= " UNION "	 																	+ CRLF

				cQuery	+= " 				SELECT		DY4.DY4_FILORI AS DTC_FILORI, " 				+ CRLF
				cQuery	+= " 							DY4.DY4_LOTNFC AS DTC_LOTNFC,  " 				+ CRLF
				cQuery	+= " 							'DTC' AS ORIGEM  "				 				+ CRLF
				cQuery	+= " 				FROM 		" + RetSqlName ("DY4") + " DY4 " 				+ CRLF
				cQuery	+= " 				WHERE 		DY4.DY4_FILIAL = '" + xFilial ("DY4") + "' " 	+ CRLF
				cQuery	+= " 				AND 		DY4.DY4_FILORI = '" + cFILNFC + "' " 			+ CRLF
				cQuery	+= " 				AND 		DY4.DY4_CLIREM = '" + cCLIREM + "' " 			+ CRLF
				cQuery	+= " 				AND 		DY4.DY4_LOJREM = '" + cLOJREM + "' " 			+ CRLF
				cQuery	+= " 				AND 		DY4.DY4_NUMNFC = '" + cNUMNFC + "' " 			+ CRLF
				cQuery	+= " 				AND 		DY4.DY4_SERNFC = '" + cSERNFC + "' " 			+ CRLF
				cQuery	+= " 				AND 		DY4.D_E_L_E_T_ = ' ' " 							+ CRLF

			EndIf

			cQuery	+= " 				) TRB " 															+ CRLF

			cQuery	+= " ORDER BY DTC_FILORI, DTC_LOTNFC "			 									+ CRLF

			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)
			
			If (cAliasQry)->( !Eof() )
				lRet	 := .T.
				cFILORI := (cAliasQry)->DTC_FILORI
				cLOTNFC := (cAliasQry)->DTC_LOTNFC
			Else
				AAdd(aMsgErr, {STR0001 + cFILORI + " / " + cLOTNFC,'00',''} ) //"Não foram encontradas NFS vinculadas ao Lote."
				lRet := .F.
			EndIf

			(cAliasQry)->( DbCloseArea() )
		EndIf
	Else
		AAdd(aMsgErr, {STR0002, '00', ''} )//"Parâmetro MV_TMSCOBR não encontra-se habilitado."
		lRet := .F.
	EndIf
	
	If lRet
		lRet := Iif(!Empty(cFILORI) .And. !Empty(cLOTNFC), .T., .F. )
	
		If !lRet
			AAdd(aMsgErr, {STR0003,'00',''} )//"Lote não informado."
		EndIf
	EndIf

		
	// Obter o Status do respectivo Lote, onde a continuidade do Processo se dara//
	// somente quando seu status for igual a 6 - Bloqueado para conferência		//
	If lRet
		cAliasQry	:= GetNextAlias()
		cQuery	:= " "
		cQuery	+= " SELECT DTP.DTP_STATUS " + CRLF
		cQuery	+= " FROM " + RetSqlName ("DTP") + " DTP " + CRLF
		cQuery	+=  " WHERE DTP.DTP_FILIAL = '" + xFilial ("DTP") + "' " + CRLF
		cQuery	+=    " AND DTP.DTP_FILORI = '" + cFILORI + "' " + CRLF
		cQuery	+=    " AND DTP.DTP_LOTNFC = '" + cLOTNFC + "' " + CRLF
		cQuery	+=    " AND DTP.D_E_L_E_T_ = ' ' " + CRLF
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)
		
		If (cAliasQry)->( !Eof() ) .And. ((cAliasQry)->DTP_STATUS $ StrZero(6,Len(DTP->DTP_STATUS))+"|"+StrZero(7,Len(DTP->DTP_STATUS) ))
			lRet := .T.
		EndIf

		(cAliasQry)->( DbCloseArea() )
	EndIf

	// Obter a quantidade de Etiquetas em Conferencia (DDR) x Notas Fiscais / Produto do respectivo Lote	//
	// Obter a quantidade de Notas Fiscais com suas Etiquetas ja com Conferencia OK							//
	If lRet
		nTOTEtiq 	:= 0
		nTOTConf 	:= 0
		cAliasQry	:= GetNextAlias()

		cQuery	:= " "
		cQuery	+=   " SELECT COUNT(DDR.DDR_NUMNFC) TOTREG,  DDR.DDR_STATUS " + CRLF
		cQuery	+=   " FROM " + RetSqlName ("DDR") + " DDR " + CRLF
		cQuery	+=    " WHERE DDR.DDR_FILIAL = '" + xFilial ("DDR") + "' " + CRLF
		cQuery	+=      " AND DDR.DDR_FILORI = '" + cFILORI + "' " + CRLF
		cQuery	+=      " AND DDR.DDR_LOTNFC = '" + cLOTNFC + "' " + CRLF
		cQuery	+=      " AND DDR.D_E_L_E_T_ = ' ' " + CRLF
		cQuery	+= " GROUP BY DDR.DDR_STATUS " + CRLF
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)

		(cAliasQry)->(DbGoTop())

		If (cAliasQry)->( !Eof() )

			While (cAliasQry)->( !Eof() )
				nTOTEtiq += (cAliasQry)->TOTREG
				
				// 3 - Conferido NF //
				If (cAliasQry)->DDR_STATUS == StrZero(3,Len(DDR->DDR_STATUS)) .OR. (cAliasQry)->DDR_STATUS == StrZero(0,Len(DDR->DDR_STATUS))
					nTOTConf += (cAliasQry)->TOTREG
				EndIf

				(cAliasQry)->( DbSkip() )
			EndDo

		Else
			lRet := .F.
		EndIf

		If nTOTConf != nTOTEtiq 				
			lRet := .F.
        EndIf

		(cAliasQry)->( DbCloseArea() )
	EndIf

	If lRet .AND. !lAtuLote
		// Atualizar o Status do Lote ( DTP_STATUS ) //
		lRet := TMSAtuLote( cFILORI, cLOTNFC, lRet)

		If !lRet	
			AAdd(aMsgErr, {STR0008 + cFILORI + " / " + cLOTNFC ,'00',''} ) //"Problemas na Atualização do Status do Lote "
		EndIf
	EndIf	

	If !Empty( aMsgErr )
		cMsgErr := ""
		For nI := 1 To Len(aMsgErr)
			cMsgErr += iIf(!Empty(cMsgErr),Chr(13)+Chr(10),"") + aMsgErr[nI][1]
		Next nI

		Help("", 1, "TMSINTC001", , cMsgErr , 1, 0)

	EndIf
	
	AEval( aAreas, { |x| RestArea(x) } )	
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TMSEtiqImp ºAutor Adalberto Monteiro  º Data ³  12/01/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada para obter se todas as etiquetas encontramº±±
±±º          ³ -se ou nao impressas, podendo essa informacao ser obtida:  º±±
±±º          ³ cAcao 1 : Filial/Lote                                      º±±
±±º          ³ cAcao 2 : CTe                                              º±±
±±º          ³ cAcao 3 : Nota Fiscal                                      º±±
±±º          ³ cAcao 4 : Viagem.                                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Caractere indicando: 1=Sim ou 2=Nao ou 3=Nao Utiliza       º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
Function TMSEtiqImp( cAcao, cFILORI, cLOTNFC, cFILDOC, cNUMDOC, cSERDOC, cNUMNFC, cSERNFC, cCODPRO, cCLIREM, cLOJREM, cFILVIA, cVIAGEM)
	Local aAreas		:= { DTQ->(GetArea()), GetArea() }
	Local cEtiqueImp	:= "3" // 1=Sim;2=Nao;3=Nao Utiliza
	Local cQuery		:= ""
	Local cAliasQry	:= GetNextAlias()
	Local lExec		:= .T.
	Local nTOTEtiq	:= 0
	Local nTotImp		:= 0

	Default cAcao	:= ""
	Default cFILORI	:= ""
	Default cLOTNFC	:= ""
	Default cFILDOC	:= ""
	Default cNUMDOC	:= ""
	Default cSERDOC	:= ""
	Default cNUMNFC	:= ""
	Default cSERNFC	:= ""
	Default cCODPRO	:= ""
	Default cCLIREM	:= ""
	Default cLOJREM	:= ""
	Default cFILVIA	:= ""
	Default cVIAGEM	:= ""
	
	lExec := Iif( AliasInDic("DDR") .And. AliasInDic("DDW") .And. lINTVENT .And. !Empty(cAcao), .T., .F.) 
	
	If lExec
		cQuery := ""
		cQuery	+=   " SELECT COUNT(DDR.DDR_CODETI) TOTREG, DDR.DDR_FIMP " + CRLF
		cQuery	+=   " FROM " + RetSqlName ("DTC") + " DTC " + CRLF
		cQuery	+=   " INNER JOIN " 	+ RetSqlName ("DDR") + " DDR "						+ CRLF
		cQuery	+=   " ON 				DDR.DDR_FILIAL 	= '" + xFilial ("DDR") + "' "	+ CRLF
		cQuery	+=   " AND 			DDR.DDR_FILORI 	= DTC.DTC_FILORI "				+ CRLF
		cQuery	+=   " AND 			DDR.DDR_LOTNFC 	= DTC.DTC_LOTNFC "				+ CRLF
		cQuery	+=   " AND 			DDR.DDR_FILNFC 	= DTC.DTC_FILORI "				+ CRLF
		cQuery	+=   " AND 			DDR.DDR_NUMNFC 	= DTC.DTC_NUMNFC "				+ CRLF
		cQuery	+=   " AND 			DDR.DDR_SERNFC 	= DTC.DTC_SERNFC "				+ CRLF
		cQuery	+=   " AND 			DDR.DDR_CODPRO 	= DTC.DTC_CODPRO "				+ CRLF
		cQuery	+=   " AND 			DDR.DDR_CLIREM 	= DTC.DTC_CLIREM "				+ CRLF
		cQuery	+=   " AND 			DDR.DDR_LOJREM 	= DTC.DTC_LOJREM "				+ CRLF
		cQuery	+=   " AND 			DDR.D_E_L_E_T_ 	= ' ' " 							+ CRLF
		
		If cAcao == '2' .Or. cAcao == '4' // 2-CTe; 4-Viagem

			cQuery	+=	" INNER JOIN " + RetSqlName ("DT6") + " DT6 "						+ CRLF
			cQuery	+=	" ON 			DT6.DT6_FILIAL 	= '" + xFilial ("DT6") + "' "	+ CRLF
			cQuery	+=	" AND 			DT6.DT6_FILDOC 	= DTC.DTC_FILDOC "				+ CRLF
			cQuery	+=	" AND 			DT6.DT6_DOC 		= DTC.DTC_DOC "					+ CRLF
			cQuery	+=	" AND 			DT6.DT6_SERIE 	= DTC.DTC_SERIE "					+ CRLF
			cQuery	+=	" AND 			DT6.D_E_L_E_T_ 	= ' ' " 							+ CRLF

			If cAcao == '4' // Viagem

				cQuery	+=	" INNER JOIN " + RetSqlName ("DUD") + " DUD "						+ CRLF
				cQuery	+=	" ON 			DUD.DUD_FILIAL 	= '" + xFilial ("DUD") + "' "	+ CRLF
				cQuery	+=	" AND 			DUD.DUD_FILORI 	= '" + cFILVIA + "' "			+ CRLF
				cQuery	+=	" AND 			DUD.DUD_VIAGEM 	= '" + cVIAGEM + "' "			+ CRLF
				cQuery	+=	" AND 			DUD.DUD_FILDOC 	= DT6.DT6_FILDOC "				+ CRLF
				cQuery	+=	" AND 			DUD.DUD_DOC 		= DT6.DT6_DOC "					+ CRLF
				cQuery	+=	" AND 			DUD.DUD_SERIE 	= DT6.DT6_SERIE "					+ CRLF
				cQuery	+=	" AND 			( DUD.DUD_FILDCA 	= '" + cFilAnt + "' " 			+ CRLF
				cQuery	+=	" 				  OR " 												+ CRLF
				cQuery	+=	" 				  DUD.DUD_FILATU 	= '" + cFilAnt + "') "			+ CRLF
				cQuery	+=	" AND 			DUD.D_E_L_E_T_ 	= '' " 							+ CRLF

			EndIf
		EndIf

		cQuery	+=    " WHERE DTC.DTC_FILIAL = '" + xFilial ("DTC") + "' " + CRLF

		If cAcao == '1' // Lote
			cQuery	+=      " AND DTC.DTC_FILORI = '" + cFILORI + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_LOTNFC = '" + cLOTNFC + "' " + CRLF
	
		ElseIf cAcao == '2' // CTe
			cQuery	+=      " AND DTC.DTC_FILDOC = '" + cFILDOC + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_DOC = '" + cNUMDOC + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_SERIE = '" + cSERDOC + "' " + CRLF
	
		ElseIf cAcao == '3' // Nota Fiscal
			cQuery	+=      " AND DTC.DTC_NUMNFC = '" + cNUMNFC + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_SERNFC = '" + cSERNFC + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_CODPRO = '" + cCODPRO + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_CLIREM = '" + cCLIREM + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_LOJREM = '" + cLOJREM + "' " + CRLF
	
		ElseIf cAcao == '4' // Viagem
		EndIf

		cQuery	+=      " AND DTC.D_E_L_E_T_ = ' ' " + CRLF
		cQuery	+= " GROUP BY DDR.DDR_FIMP " + CRLF

		If cAcao == '2' .Or. cAcao == '4' // 2-CTe; 4-Viagem

			//-- Pesquisa De Reentregas DY4
			If ChkFile("DY4")
			cQuery	+=   " UNION ALL " + CRLF
			cQuery	+=   " SELECT COUNT(DDR.DDR_CODETI) TOTREG, DDR.DDR_FIMP " + CRLF
			cQuery	+=   " FROM " + RetSqlName ("DTC") + " DTC " + CRLF
				cQuery	+= " INNER JOIN "	+ RetSqlName ("DDR") + " DDR "						+ CRLF
				cQuery	+= " ON 			DDR.DDR_FILIAL 	= '" + xFilial ("DDR") + "' "	+ CRLF
				cQuery	+= " AND 			DDR.DDR_FILORI 	= DTC.DTC_FILORI "				+ CRLF
				cQuery	+= " AND 			DDR.DDR_LOTNFC 	= DTC.DTC_LOTNFC "				+ CRLF
				cQuery	+= " AND 			DDR.DDR_FILNFC 	= DTC.DTC_FILORI "				+ CRLF
				cQuery	+= " AND 			DDR.DDR_NUMNFC 	= DTC.DTC_NUMNFC "				+ CRLF
				cQuery	+= " AND 			DDR.DDR_SERNFC 	= DTC.DTC_SERNFC "				+ CRLF
				cQuery	+= " AND 			DDR.DDR_CODPRO 	= DTC.DTC_CODPRO "				+ CRLF
				cQuery	+= " AND 			DDR.DDR_CLIREM 	= DTC.DTC_CLIREM "				+ CRLF
				cQuery	+= " AND 			DDR.DDR_LOJREM 	= DTC.DTC_LOJREM "				+ CRLF
				cQuery	+= " AND 			DDR.D_E_L_E_T_ 	= ' ' " 							+ CRLF
				cQuery	+= " INNER JOIN "	+ RetSqlName ("DY4") + " DY4 "						+ CRLF
				cQuery	+= " ON    		DY4.DY4_FILIAL 	= '" + xFilial ("DY4") + "' " 	+ CRLF
				cQuery	+= " AND 			DY4.DY4_FILORI 	= DTC.DTC_FILORI "				+ CRLF
				cQuery	+= " AND 			DY4.DY4_LOTNFC 	= DTC.DTC_LOTNFC "				+ CRLF
				cQuery	+= " AND 			DY4.DY4_NUMNFC 	= DTC.DTC_NUMNFC "				+ CRLF
				cQuery	+= " AND 			DY4.DY4_SERNFC 	= DTC.DTC_SERNFC "				+ CRLF
				cQuery	+= " AND 			DY4.DY4_CODPRO 	= DTC.DTC_CODPRO "				+ CRLF
				cQuery	+= " AND			DY4.D_E_L_E_T_ 	= ' ' "							+ CRLF

				If cAcao == '2' // CTe

					cQuery	+=	" AND 			DY4.DY4_FILDOC 	= '" + cFILDOC + "' " 			+ CRLF
					cQuery	+=	" AND 			DY4.DY4_DOC 		= '" + cNUMDOC + "' " 			+ CRLF
					cQuery	+=	" AND 			DY4.DY4_SERIE 	= '" + cSERDOC + "' " 			+ CRLF

				EndIf

				If cAcao == '2' .Or. cAcao == '4' // CTe

					cQuery	+=	" INNER JOIN " + RetSqlName ("DT6") + " DT6 "						+ CRLF
					cQuery	+=	" ON 			DT6.DT6_FILIAL 	= '" + xFilial ("DT6") + "' "	+ CRLF
					cQuery	+=	" AND 			DT6.DT6_FILDOC 	= DY4.DY4_FILDOC "				+ CRLF
					cQuery	+=	" AND 			DT6.DT6_DOC 		= DY4.DY4_DOC "					+ CRLF
					cQuery	+=	" AND 			DT6.DT6_SERIE 	= DY4.DY4_SERIE "					+ CRLF
					cQuery	+=	" AND 			DT6.D_E_L_E_T_ 	= ' ' " 							+ CRLF

					If cAcao == '4' // Viagem

						cQuery	+=	" INNER JOIN " + RetSqlName ("DUD") + " DUD "						+ CRLF
						cQuery	+=	" ON 			DUD.DUD_FILIAL 	= '" + xFilial ("DUD") + "' "	+ CRLF
						cQuery	+=	" AND 			DUD.DUD_FILORI 	= '" + cFILVIA + "' "			+ CRLF
						cQuery	+=	" AND 			DUD.DUD_VIAGEM 	= '" + cVIAGEM + "' "			+ CRLF
						cQuery	+=	" AND 			DUD.DUD_FILDOC 	= DT6.DT6_FILDOC "				+ CRLF
						cQuery	+=	" AND 			DUD.DUD_DOC 		= DT6.DT6_DOC "					+ CRLF
						cQuery	+=	" AND 			DUD.DUD_SERIE 	= DT6.DT6_SERIE "					+ CRLF
						cQuery	+=	" AND 			( DUD.DUD_FILDCA 	= '" + cFilAnt + "' " 			+ CRLF
						cQuery	+=	" 				  OR " 												+ CRLF
						cQuery	+=	" 				  DUD.DUD_FILATU 	= '" + cFilAnt + "') "			+ CRLF
						cQuery	+=	" AND 			DUD.D_E_L_E_T_ 	= '' " 							+ CRLF

					EndIf
				EndIf

			cQuery	+=    " WHERE DTC.DTC_FILIAL = '" + xFilial ("DTC") + "' " + CRLF
			cQuery	+=      " AND DTC.D_E_L_E_T_ = ' ' " + CRLF
			cQuery	+= " GROUP BY DDR.DDR_FIMP " + CRLF

			EndIf
		EndIf
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)
		
		If (cAliasQry)->( !Eof() )

			While (cAliasQry)->( !Eof() )
				nTOTEtiq += (cAliasQry)->TOTREG
				
				// 0=Nao Impresso / 1=Impresso
				If (cAliasQry)->DDR_FIMP == StrZero(1,Len(DDR->DDR_FIMP))
					nTotImp += (cAliasQry)->TOTREG
				EndIf

				(cAliasQry)->( DbSkip() )
			EndDo

			cEtiqueImp := Iif(lExec .And. nTotImp > 0 .And. nTOTEtiq == nTotImp, "1", "2")
		EndIf

		(cAliasQry)->( DbCloseArea() )
	EndIf
	
	AEval( aAreas, { |x| RestArea(x) } )
Return (cEtiqueImp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TMSEtiqSta ºAutor Adalberto Monteiro  º Data ³  13/01/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada para obter o Status das etiquetas (DDR)   º±±
±±º          ³ podendo essa informacao ser obtida:                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Vetor contendo o DDR_STATUS e Total de Etiquetas do Status º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSEtiqSta(cFILORI, cLOTNFC, cFILDOC, cNUMDOC, cSERDOC, cNUMNFC, cSERNFC, cCODPRO, cCLIREM, cLOJREM, cFILVIA, cVIAGEM)
	Local lExec		:= .T.
	Local lFILATU		:= .T.
	Local lINTVENT	:= SuperGetMv( "MV_INTVENT" , .F. , .F.,  )	// Habilita a integração das etiquetas geradas com o PACK LOCATOR

	Local cDesStatus	:= ""
	Local cQuery		:= ""
	Local cAliasQry	:= ""
	Local aRet			:= {}
	Local aAreas		:= { GetArea() }
	Local nPosicao	:= 0
	Local nI			:= 0

	Default cFILORI	:= ""
	Default cLOTNFC	:= ""
	Default cFILDOC	:= ""
	Default cNUMDOC	:= ""
	Default cSERDOC	:= ""
	Default cNUMNFC	:= ""
	Default cSERNFC	:= ""
	Default cCODPRO	:= ""
	Default cCLIREM	:= ""
	Default cLOJREM	:= ""
	Default cFILVIA	:= ""
	Default cVIAGEM	:= ""

	If !Empty(cFILORI) .And. !Empty(cLOTNFC)
		cAcao := '1' // Etiquetas dos Doctos do Lote de Recebimento 
	ElseIf !Empty(cFILDOC) .And. !Empty(cNUMDOC) .And. !Empty(cSERDOC)
		cAcao := '2' // Etiquetas das NFs do CTe 
	ElseIf !Empty(cNUMNFC) .And. !Empty(cSERNFC) .And. !Empty(cCODPRO) .And. !Empty(cCLIREM) .And. !Empty(cLOJREM)
		cAcao := '3' // Etiquetas da Nota Fiscal 
	ElseIf !Empty(cFILVIA) .And. !Empty(cVIAGEM)
		cAcao := '4' // Etiquetas das Notas Fiscais dos CTes da Viagem
	Else
		cAcao := ""
	EndIf 

	lExec := Iif( AliasInDic("DDR") .And. AliasInDic("DDW") .And. lINTVENT .And. !Empty(cAcao), .T., .F.) 

	If lExec .And. cAcao == '4' // Viagem
		////////////////////////////////////////////////////////////////////////
		//	Identificar se o Processo da Viagem encontra-se sendo executado na	// 
		//	Filial de Origem da Viagem ou na Chegada de outra Filial.			//
		////////////////////////////////////////////////////////////////////////
		lFILATU := VerFilOri(cFILVIA,cVIAGEM)
		
	EndIf

	If lExec
		cAliasQry	:= GetNextAlias()
		cQuery := ""
		cQuery	+=   " SELECT COUNT(DDR.DDR_CODETI) TOTREG, DDR.DDR_STATUS" + CRLF
		
		// Utilizado para realizar o Estorno de viagem que já liberou as etiquetas para serem incluidas em nova viagem
		If cAcao == '4'
			cQuery += " ,ISNULL( ( SELECT MAX(R_E_C_N_O_) FROM " + RetSqlName ("DDW") + " WHERE DDW_FILVGM = '" + cFILVIA + "' AND DDW_VIAGEM = '" + cVIAGEM + "' AND D_E_L_E_T_ = ' '),0) AS RECNODDW " + CRLF
		EndIf
		
		cQuery	+=   " FROM " + RetSqlName ("DTC") + " DTC " + CRLF
		cQuery	+= " INNER JOIN 	" + RetSqlName ("DDR") + " DDR "						+ CRLF
		cQuery	+= " ON 			DDR.DDR_FILIAL = '" + xFilial ("DDR") + "' "			+ CRLF
		cQuery	+= " AND 			DDR.DDR_FILORI = DTC.DTC_FILORI "						+ CRLF
		cQuery	+= " AND 			DDR.DDR_LOTNFC = DTC.DTC_LOTNFC "						+ CRLF
		cQuery	+= " AND 			DDR.DDR_FILNFC = DTC.DTC_FILORI "						+ CRLF
		cQuery	+= " AND 			DDR.DDR_NUMNFC = DTC.DTC_NUMNFC "						+ CRLF
		cQuery	+= " AND 			DDR.DDR_SERNFC = DTC.DTC_SERNFC "						+ CRLF
		cQuery	+= " AND 			DDR.DDR_CODPRO = DTC.DTC_CODPRO "						+ CRLF
		cQuery	+= " AND 			DDR.DDR_CLIREM = DTC.DTC_CLIREM "						+ CRLF
		cQuery	+= " AND 			DDR.DDR_LOJREM = DTC.DTC_LOJREM "						+ CRLF
		cQuery	+= " AND 			DDR.D_E_L_E_T_ = '' " 									+ CRLF

		If cAcao == '2' .Or. cAcao == '4' // CTe ou Viagem

			cQuery	+= " INNER JOIN	" + RetSqlName ("DT6") + " DT6 "					+ CRLF
			cQuery	+= " ON 			DT6.DT6_FILIAL 	= '" + xFilial ("DT6") + "' "	+ CRLF
			cQuery	+= " AND 			DT6.DT6_FILDOC 	= DTC.DTC_FILDOC "				+ CRLF
			cQuery	+= " AND 			DT6.DT6_DOC 		= DTC.DTC_DOC "					+ CRLF
			cQuery	+= " AND 			DT6.DT6_SERIE 	= DTC.DTC_SERIE "					+ CRLF
			cQuery	+= " AND 			DT6.D_E_L_E_T_ 	= '' " 							+ CRLF

		EndIf

		If cAcao == '4' // Viagem
		
			cQuery	+= " INNER JOIN " + RetSqlName ("DTQ") + " DTQ "						+ CRLF
			cQuery	+= " ON 			DTQ.DTQ_FILIAL 	= '" + xFilial ("DTQ") + "' "	+ CRLF
			cQuery	+= " AND 			DTQ.DTQ_FILORI 	= '" + cFILVIA + "' "			+ CRLF
			cQuery	+= " AND 			DTQ.DTQ_VIAGEM 	= '" + cVIAGEM + "' "			+ CRLF
			cQuery	+= " AND 			DTQ.D_E_L_E_T_ 	= '' " 							+ CRLF

			cQuery	+= " INNER JOIN 	" + RetSqlName ("DUD") + " DUD "					+ CRLF
			cQuery	+= " ON 			DUD.DUD_FILIAL 	= '" + xFilial ("DUD") + "' "	+ CRLF
			cQuery	+= " AND 			DUD.DUD_FILORI 	= DTQ.DTQ_FILORI "				+ CRLF
			cQuery	+= " AND 			DUD.DUD_VIAGEM 	= DTQ.DTQ_VIAGEM "				+ CRLF
			cQuery	+= " AND 			DUD.DUD_FILDOC 	= DT6.DT6_FILDOC "				+ CRLF
			cQuery	+= " AND 			DUD.DUD_DOC 		= DT6.DT6_DOC "					+ CRLF
			cQuery	+= " AND 			DUD.DUD_SERIE 	= DT6.DT6_SERIE "					+ CRLF
			
			If !lFilAtu
		  		cQuery	+= " AND 		(DUD.DUD_FILATU = DTQ.DTQ_FILATU OR DUD.DUD_FILDCA = DTQ.DTQ_FILATU) " + CRLF
			EndIf

			cQuery	+= " AND 			DUD.D_E_L_E_T_ 	= '' " 								+ CRLF

		EndIf

		cQuery	+=    " WHERE DTC.DTC_FILIAL = '" + xFilial ("DTC") + "' " + CRLF

		If cAcao == '1' // Lote
			cQuery	+=      " AND DTC.DTC_FILORI = '" + cFILORI + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_LOTNFC = '" + cLOTNFC + "' " + CRLF
	
		ElseIf cAcao == '2' // CTe
			cQuery	+=      " AND DTC.DTC_FILDOC = '" + cFILDOC + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_DOC = '" + cNUMDOC + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_SERIE = '" + cSERDOC + "' " + CRLF
	
		ElseIf cAcao == '3' // Nota Fiscal
			cQuery	+=      " AND DTC.DTC_NUMNFC = '" + cNUMNFC + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_SERNFC = '" + cSERNFC + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_CODPRO = '" + cCODPRO + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_CLIREM = '" + cCLIREM + "' " + CRLF
			cQuery	+=      " AND DTC.DTC_LOJREM = '" + cLOJREM + "' " + CRLF
	
		EndIf

		cQuery	+=      " AND DTC.D_E_L_E_T_ = ' ' " + CRLF
		cQuery	+= " GROUP BY DDR.DDR_STATUS" + CRLF

		//-- Pesquisa De Reentregas DY4
		If ChkFile("DY4")
			cQuery	+=   " UNION ALL " + CRLF
			cQuery	+=   " SELECT COUNT(DDR.DDR_CODETI) TOTREG, DDR.DDR_STATUS" + CRLF
		
			// Utilizado para realizar o Estorno de viagem que já liberou as etiquetas para serem incluidas em nova viagem
			If cAcao == '4'
				cQuery += " ,ISNULL( ( SELECT MAX(R_E_C_N_O_) FROM " + RetSqlName ("DDW") + " WHERE DDW_FILVGM = '" + cFILVIA + "' AND DDW_VIAGEM = '" + cVIAGEM + "' AND D_E_L_E_T_ = ' '),0) AS RECNODDW " + CRLF
			EndIf
		
			cQuery	+=   " FROM " + RetSqlName ("DTC") + " DTC " + CRLF
			cQuery	+= " INNER JOIN 	" + RetSqlName ("DDR") + " DDR "					+ CRLF
			cQuery	+= " ON 			DDR.DDR_FILIAL = '" + xFilial ("DDR") + "' "		+ CRLF
			cQuery	+= " AND 			DDR.DDR_FILORI = DTC.DTC_FILORI "					+ CRLF
			cQuery	+= " AND 			DDR.DDR_LOTNFC = DTC.DTC_LOTNFC "					+ CRLF
			cQuery	+= " AND 			DDR.DDR_FILNFC = DTC.DTC_FILORI "					+ CRLF
			cQuery	+= " AND 			DDR.DDR_NUMNFC = DTC.DTC_NUMNFC "					+ CRLF
			cQuery	+= " AND 			DDR.DDR_SERNFC = DTC.DTC_SERNFC "					+ CRLF
			cQuery	+= " AND 			DDR.DDR_CODPRO = DTC.DTC_CODPRO "					+ CRLF
			cQuery	+= " AND 			DDR.DDR_CLIREM = DTC.DTC_CLIREM "					+ CRLF
			cQuery	+= " AND 			DDR.DDR_LOJREM = DTC.DTC_LOJREM "					+ CRLF
			cQuery	+= " AND 			DDR.D_E_L_E_T_ = '' " 								+ CRLF
			cQuery	+= " INNER JOIN "	+ RetSqlName ("DY4") + " DY4 "						+ CRLF
			cQuery	+= " ON    		DY4.DY4_FILIAL 	= '" + xFilial ("DY4") + "' " 	+ CRLF
			cQuery	+= " AND 			DY4.DY4_FILORI 	= DTC.DTC_FILORI "				+ CRLF
			cQuery	+= " AND 			DY4.DY4_LOTNFC 	= DTC.DTC_LOTNFC "				+ CRLF
			cQuery	+= " AND 			DY4.DY4_NUMNFC 	= DTC.DTC_NUMNFC "				+ CRLF
			cQuery	+= " AND 			DY4.DY4_SERNFC 	= DTC.DTC_SERNFC "				+ CRLF
			cQuery	+= " AND 			DY4.DY4_CODPRO 	= DTC.DTC_CODPRO "				+ CRLF
			cQuery	+= " AND			DY4.D_E_L_E_T_ 	= ' ' "							+ CRLF

			If cAcao == '1' // Lote

				cQuery	+= " AND 		DY4.DY4_FILORI 	= '" + cFILORI + "' " 			+ CRLF
				cQuery	+= " AND 		DY4.DY4_LOTNFC 	= '" + cLOTNFC + "' " 			+ CRLF

			ElseIf cAcao == '2' // CTe

				cQuery	+= " AND 		DY4.DY4_FILDOC	= '" + cFILDOC + "' " 			+ CRLF
				cQuery	+= " AND 		DY4.DY4_DOC 		= '" + cNUMDOC + "' " 			+ CRLF
				cQuery	+= " AND 		DY4.DY4_SERIE 	= '" + cSERDOC + "' " 			+ CRLF

			ElseIf cAcao == '3' // Nota Fiscal

				cQuery	+= " AND 		DY4.DY4_NUMNFC 	= '" + cNUMNFC + "' " 			+ CRLF
				cQuery	+= " AND 		DY4.DY4_SERNFC 	= '" + cSERNFC + "' " 			+ CRLF
				cQuery	+= " AND 		DY4.DY4_CODPRO 	= '" + cCODPRO + "' " 			+ CRLF
				cQuery	+= " AND 		DY4.DY4_CLIREM 	= '" + cCLIREM + "' " 			+ CRLF
				cQuery	+= " AND 		DY4.DY4_LOJREM 	= '" + cLOJREM + "' " 			+ CRLF

			EndIf

			If cAcao == '2' .Or. cAcao == '4' // CTe ou Viagem

				cQuery	+= " INNER JOIN	" + RetSqlName ("DT6") + " DT6 "				+ CRLF
				cQuery	+= " ON 			DT6.DT6_FILIAL 	= '" + xFilial ("DT6") + "' " + CRLF
				cQuery	+= " AND 			DT6.DT6_FILDOC 	= DY4.DY4_FILDOC "			+ CRLF
				cQuery	+= " AND 			DT6.DT6_DOC 		= DY4.DY4_DOC "				+ CRLF
				cQuery	+= " AND 			DT6.DT6_SERIE 	= DY4.DY4_SERIE "				+ CRLF
				cQuery	+= " AND 			DT6.D_E_L_E_T_ 	= '' " 						+ CRLF

			EndIf

			If cAcao == '4' // Viagem

				cQuery	+= " INNER JOIN " + RetSqlName ("DTQ") + " DTQ "					+ CRLF
				cQuery	+= " ON 			DTQ.DTQ_FILIAL 	= '" + xFilial ("DTQ") + "' "	+ CRLF
				cQuery	+= " AND 			DTQ.DTQ_FILORI 	= '" + cFILVIA + "' "		+ CRLF
				cQuery	+= " AND 			DTQ.DTQ_VIAGEM 	= '" + cVIAGEM + "' "		+ CRLF
				cQuery	+= " AND 			DTQ.D_E_L_E_T_ 	= '' " 						+ CRLF

				cQuery	+= " INNER JOIN 	" + RetSqlName ("DUD") + " DUD "				+ CRLF
				cQuery	+= " ON 			DUD.DUD_FILIAL 	= '" + xFilial ("DUD") + "' "	+ CRLF
				cQuery	+= " AND 			DUD.DUD_FILORI 	= DTQ.DTQ_FILORI "			+ CRLF
				cQuery	+= " AND 			DUD.DUD_VIAGEM 	= DTQ.DTQ_VIAGEM "			+ CRLF
				cQuery	+= " AND 			DUD.DUD_FILDOC 	= DT6.DT6_FILDOC "			+ CRLF
				cQuery	+= " AND 			DUD.DUD_DOC 		= DT6.DT6_DOC "				+ CRLF
				cQuery	+= " AND 			DUD.DUD_SERIE 	= DT6.DT6_SERIE "				+ CRLF

				If !lFilAtu
			  		cQuery	+= " AND 		(DUD.DUD_FILATU = DTQ.DTQ_FILATU OR DUD.DUD_FILDCA = DTQ.DTQ_FILATU) " + CRLF
				EndIf

				cQuery	+= " AND 			DUD.D_E_L_E_T_	= '' " 						+ CRLF

			EndIf

			cQuery	+=    " WHERE DTC.DTC_FILIAL = '" + xFilial ("DTC") + "' " + CRLF
			cQuery	+=      " AND DTC.D_E_L_E_T_ = ' ' " + CRLF
			cQuery	+= " GROUP BY DDR.DDR_STATUS " + CRLF
		EndIf

		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)
		
		If (cAliasQry)->( !Eof() )

			While (cAliasQry)->( !Eof() )
				cDesStatus	:= ""
				
				// Se e a etiqueta estiver sem viagem, paga o ultimo status de quando ela estava na viagem buscada
				If cAcao == '4' .AND. (cAliasQry)->DDR_STATUS == '3' .AND. (cAliasQry)->RECNODDW > 0
					
					dbSelectArea("DDW")
					dbGoto((cAliasQry)->RECNODDW)
					
					Aadd( aRet, { DDW->DDW_STATUS, cDesStatus, (cAliasQry)->TOTREG } )
					
				Else
					Aadd( aRet, { (cAliasQry)->DDR_STATUS, cDesStatus, (cAliasQry)->TOTREG } )
				EndIf
				
				(cAliasQry)->( DbSkip() )
			EndDo
		EndIf
		
		(cAliasQry)->( DbCloseArea() )
	EndIf
	
	AEval( aAreas, { |x| RestArea(x) } )
Return(aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} IntegDef

@class
@author	Paulo Henrique Corrêa Cardoso
@version	1.0
@since		09/04/2015
@return	
@Param		cXML: 			Xml.
@Param		nTypeTrans: 	Tipo de transação: Envio/Recebimento.
@Param		cTypeMessage: 	Tipo da mensagem.
@sample

/*/
//------------------------------------------------------------------- 
Static Function IntegDef( cXml, nType, cTypeMsg )
Local aRet := {}

aRet := TMSIINTCOL( cXml, nType, cTypeMsg )

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TmsStaDDR
Verifica Se o Lote De NFs Possui Determinado Bloqueio De Etiquetas Venture
@class
@author	Eduardo Alberti
@version	1.0
@since		30/Jul/2015
@return	Nil
@sample	TmsStaDDR(cFilOri,cLoteNfC,cStatus)
/*/
//-------------------------------------------------------------------
Function TmsStaDDR(cFilOri,cLoteNfC,cStatus,cRet)
Local aArea 		:= GetArea()
Local lRet  		:= .f.
Local nTotReg		:= 0
Local cAliasT		:= ''
Local bQuery		:= {|| Iif(Select(cAliasT) > 0, (cAliasT)->(dbCloseArea()), Nil) , dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasT,.F.,.T.), dbSelectArea(cAliasT), (cAliasT)->(dbEval({|| nTotReg++ })), (cAliasT)->(dbGoTop())  }

Default cRet 		:= ""
Default cStatus	:= ""

If !Empty(cLoteNfC) 

	//-- Verifica Se Ainda Existem Etiquetas Com Falha
	cAliasT := GetNextAlias()
	nTotReg := 0

	cQuery := ""
	cQuery += " SELECT  DISTINCT DDR.DDR_STATUS "
	cQuery += " FROM    " +	RetSqlName("DDR") + " DDR "
	cQuery += " WHERE   DDR.DDR_FILIAL =  '" + xFilial("DDR")  + "' "
	cQuery += " AND     DDR.DDR_FILORI =  '" + PadR(cFilOri ,TamSX3("DTC_FILORI")[1]) 	+ "' "
	cQuery += " AND     DDR.DDR_LOTNFC =  '" + PadR(cLoteNfC,TamSX3("DTC_LOTNFC")[1])	+ "' "

	//-- Somente Pesquisa Status Se Este Tiver Sido Informado
	If !Empty(cStatus)
		cQuery += " AND     DDR.DDR_STATUS IN  " + FormatIn(cStatus,',')  				  	+ "  "
	EndIf 
	
	cQuery += " AND     DDR.D_E_L_E_T_ =  ' ' "
								
	cQuery := ChangeQuery(cQuery)
								
	//-- Executa Query
	Eval(bQuery)

	//-- Mantém DTP Bloqueado Pois Ainda Existem Etiquetas Com Falha No DDR
	If nTotReg > 0
	
		lRet := .t.
		
		DbSelectArea(cAliasT)
		While (cAliasT)->(!Eof())
		
			cRet += Iif(!Empty(cRet),",","") + (cAliasT)->DDR_STATUS
			
			(cAliasT)->(DbSkip())
		EndDo			
	EndIf

	//-- Fecha Arquivo Temporário
	If !Empty(cAliasT) .And. Select(cAliasT) > 0
		(cAliasT)->(DbCloseArea())
	EndIf
EndIf

RestArea(aArea)

Return(lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} IntColEst
Retorna se é operação de Estorno
@class
@author	Paulo Henrique	
@version	1.0
@since		29/09/2015
@return	Nil
@sample	IntColEst()
/*/
//-------------------------------------------------------------------
Function IntColEst()

Return lEstorno

//-------------------------------------------------------------------
/*/{Protheus.doc} IntDtaRec
Busca os Recnos da DTA, referente a viagem que necessitam de Integração
@class
@author	Paulo Henrique	
@version	1.0
@since		11/11/2015
@return	Nil
@sample	IntDtaRec(cFilOri,cViagem,cTipo,lFalha,lEstorna)
/*/
//-------------------------------------------------------------------
Function IntDtaRec(cFilOri,cViagem,cTipo,lFalha,lEstorna)
Local aRet 		 := {} 		// Recebe o Retorno
Local cQuery 	 := ""				// Recebe a Query
Local cAliasQry  := ""			// Recebe o Proximo alias disponivel
Local cStatus	 := ""				// Recebe o Status

Default cFilOri	 := ""			// Recebe a Filial de origem da Viagem
Default cViagem	 := ""			// Recebe a Viagem	 
Default cTipo	 := ""				// Recebe o Tipo : CC= Conf.Carregamento | CD= Conf.Decarregametno | SC= Sol.Carregamento | SD= Sol. Descarregamento | EB= Estorno da Baixa de Entrega
Default lFalha	 := .F.		// Busca Recnos com Falha 
Default lEstorna := .F.			// Verifica se Foi originado de um estorno

lEstorno := lEstorna

// Verifica o Status da DTA
If cTipo == "CC"
	cStatus	:= Iif(lFalha,"'4'","'2'")
	lFalha  := Iif( IsInCallStack('Tmsa029Obj'),.F.,lFalha )
	
ElseIf cTipo == "CD"
	cStatus := Iif(lFalha,"'6'","'5'")
	lFalha  := Iif( IsInCallStack('Tmsa029Obj'),.F.,lFalha )
	
ElseIf cTipo == "SC"
	If lEstorno
		cStatus := "'5','8'"
	Else	
		cStatus := "'1'"
	EndIf
	lFalha 	:= .F.
	
	
ElseIf cTipo == "SD" .OR. cTipo == "EB"
	cStatus := "'2','7'"
	lFalha 	:= .F.
	
EndIf

lFilAtu := VerFilOri(cFilOri,cViagem)

If !lFilAtu .OR. ( lFilAtu .AND.( ( ("D" $ cTipo .OR.  cTipo == "EB") .AND. lEstorno) .OR.  "C" $ cTipo  ))

	cAliasQry  := GetNextAlias()
	cQuery += " SELECT DTA.R_E_C_N_O_  AS RECNO 						" + CRLF
	cQuery += " FROM " + RetSqlName ("DTQ") + " DTQ " + CRLF
	cQuery += " INNER JOIN " 	+ RetSqlName ("DTA") + " DTA "						+ CRLF
	cQuery += " ON 				DTA.DTA_FILIAL 	=  '" + xFilial ("DTA") + "' "	+ CRLF
	cQuery += " AND 				DTA.DTA_FILORI 	=  DTQ.DTQ_FILORI "				+ CRLF
	cQuery += " AND 				DTA.DTA_VIAGEM 	=  DTQ.DTQ_VIAGEM "				+ CRLF
	cQuery += " AND 				DTA.D_E_L_E_T_ 	=  ' ' " 							+ CRLF
	cQuery += " INNER JOIN " 	+ RetSqlName ("DUD") + " DUD "						+ CRLF
	cQuery += " ON 				DUD.DUD_FILIAL 	=  '" + xFilial ("DUD") + "' "	+ CRLF
	cQuery += " AND 				DUD.DUD_FILORI 	=  DTA.DTA_FILORI "				+ CRLF
	cQuery += " AND 				DUD.DUD_VIAGEM 	=  DTA.DTA_VIAGEM "				+ CRLF
	cQuery += " AND 				DUD.DUD_FILDOC 	=  DTA.DTA_FILDOC "				+ CRLF
	cQuery += " AND 				DUD.DUD_DOC 		=  DTA.DTA_DOC "					+ CRLF
	cQuery += " AND 				DUD.DUD_SERIE 	=  DTA.DTA_SERIE "				+ CRLF
	cQuery += " AND 				DUD.D_E_L_E_T_ 	=  ' ' " 							+ CRLF
	
	If !lFilAtu 
		cQuery	+= " AND			  (  " + CRLF
		cQuery	+= "					(DUD.DUD_FILDCA = DTQ.DTQ_FILATU OR DUD.DUD_FILATU = DTQ.DTQ_FILATU ) "	+ CRLF
		
		If DTA->(FieldPos("DTA_FLDCEV") ) > 0 
			cQuery	+= "		 			 OR	DTA.DTA_FLDCEV = DTQ.DTQ_FILATU " + CRLF
		EndIf
		
		cQuery	+= "				   ) " + CRLF
	EndIf
	cQuery += " WHERE	DTQ.DTQ_FILIAL = '" + FwxFilial("DTQ") + "'		" + CRLF
	cQuery += " 		AND DTQ.DTQ_FILORI = '" + cFilOri + "'			" + CRLF
	cQuery += " 		AND DTQ.DTQ_VIAGEM = '" + cViagem + "'			" + CRLF
	cQuery += " 		AND DTA_STATUS IN( " + cStatus + "	)			" + CRLF
	cQuery += " 		AND DTQ.D_E_L_E_T_ = ' ' 						" + CRLF
	
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)
		
	While (cAliasQry)->( !Eof() )
			
		AADD(aRet,{(cAliasQry)->RECNO,lFalha})	
	
		(cAliasQry)->(DbSkip())
	EndDo			
EndIf

Return aRet

/*/-----------------------------------------------------------
{Protheus.doc} RetDTAStat()
Retorna as opções do status do Carregamento DTA.

Uso: TMSINTCOL

@sample
//RetDTAStat()

@author Paulo Henrique	
@since 27/01/2016
@version 1.0
-----------------------------------------------------------/*/
Function RetDTAStat()
Local cRet := ""	// Recebe a String de Retorno

/*
0=Não Utiliza
1=Aguard. Carregamento
2=Carregado
3=Aguard. Descarreg.
4=Falha Carregamento
5=Descarregado
6=Falha Descarreg.
7=Carregado com Falha
8=Descarregado com Falha
*/

cRet := "0="+STR0016+";1="+STR0017+";2="+STR0018+";3="+STR0019+";4="+STR0020+";5="+STR0021+";6="+STR0022+";7="+STR0023+";8="+STR0024

Return cRet

/*/-----------------------------------------------------------
{Protheus.doc} QryEtqsSts()
Retorna a Query de Busca de Etiquetas por Status, Viagem, Lote
e Nota do Cliente

Uso: QryEtqsSts

@sample
//RetDTAStat()

@author Paulo Henrique	
@since 27/01/2016
@version 1.0
-----------------------------------------------------------/*/
Function QryEtqsSts(cFilOri,cViagem,cStatBus,cLotNfc,aNFCli,aOrderSts)

Local cQuery		:= "" 			// Recebe a Query
Local cOrderSts		:= ""			// Recebe a Query para Ordenação

Default cFilOri		:= "" 			// Recebe a Filial de Origem
Default cViagem 	:= "" 			// Recebe a Viagem 
Default cStatBus	:= ""			// Recebe o Status das Etiquetas que serão buscadas 
Default cLotNfc 	:= "" 			// Recebe o Lote
Default aNFCli		:= {} 			// Recebe aa Nota e Serie da Nota do Cliente
Default aOrderSts	:= {}			// Recebe a Ordenação de Status

If Len(aOrderSts) > 0
	cOrderSts := IColOrdQry(aOrderSts,"DDR_STATUS")
EndIf

cQuery  := " SELECT  DDR_CODETI, "
cQuery	+= " 			DDR_FILORI, "
cQuery	+= " 			DTC_FILORI, "
cQuery	+= " 			DTC_NUMNFC, "
cQuery	+= " 			DTC_SERNFC, "
cQuery	+= " 			DTC_CODPRO, "
cQuery	+= " 			DTC_LOTNFC, "
cQuery	+= " 			DTC_QTDVOL, "
cQuery	+= " 			DDR_CLIREM, "
cQuery	+= " 			DDR_LOJREM, "
cQuery	+= " 			DTC_FILDOC, "
cQuery	+= " 			DTC_DOC   , "
cQuery	+= " 			DTC_SERIE , "
cQuery	+= " 			ORIGEM, "
cQuery	+= " 			DDW_CODOCO, "
cQuery	+= " 			DDW_FILDOC, "
cQuery	+= " 			DDW_DOC, "
cQuery	+= " 			DDW_SERIE, "
cQuery	+= " 			MAX(DDW_RECNO)AS DDW_RECNO  "

If !Empty(cOrderSts)
	cQuery	+= " ,ORDENACAO" 
EndIf
cQuery	+= ", DDW_VIAGEM "
cQuery	+= ", DDW_FILVGM "

cQuery	+= " FROM ( "
cQuery	+= " SELECT 	DDR.DDR_CODETI AS DDR_CODETI, "
cQuery	+= " 			DDR.DDR_FILORI AS DDR_FILORI, "
cQuery	+= " 			DTC.DTC_FILORI AS DTC_FILORI, "
cQuery	+= " 			DTC.DTC_NUMNFC AS DTC_NUMNFC, "
cQuery	+= " 			DTC.DTC_SERNFC AS DTC_SERNFC, "
cQuery	+= " 			DTC.DTC_CODPRO AS DTC_CODPRO, "
cQuery	+= " 			DTC.DTC_LOTNFC AS DTC_LOTNFC, "
cQuery	+= " 			DTC.DTC_QTDVOL AS DTC_QTDVOL, "
cQuery	+= " 			DDR.DDR_CLIREM AS DDR_CLIREM, "
cQuery	+= " 			DDR.DDR_LOJREM AS DDR_LOJREM, "
cQuery	+= " 			DTC.DTC_FILDOC AS DTC_FILDOC, "
cQuery	+= " 			DTC.DTC_DOC    AS DTC_DOC   , "
cQuery	+= " 			DTC.DTC_SERIE  AS DTC_SERIE , "
cQuery	+= " 			'DTC'          AS ORIGEM, "
cQuery	+= " 			DDW.DDW_CODOCO AS DDW_CODOCO, "
cQuery	+= " 			DDW.DDW_FILDOC AS DDW_FILDOC, "
cQuery	+= " 			DDW.DDW_DOC    AS DDW_DOC, "
cQuery	+= " 			DDW.DDW_SERIE  AS DDW_SERIE, "
cQuery	+= " 			DDW.R_E_C_N_O_  AS DDW_RECNO "

If !Empty(cOrderSts)
	cQuery	+= ", " + cOrderSts + " AS ORDENACAO" 
EndIf

If !Empty(cViagem)
	cQuery	+= ", DDW_VIAGEM AS DDW_VIAGEM "
	cQuery	+= ", DDW_FILVGM AS DDW_FILVGM "
Else
	cQuery	+= ", ''         AS DDW_VIAGEM "
	cQuery	+= ", ''         AS DDW_FILVGM "
EndIf

cQuery	+= " FROM " 			+ RetSqlName ("DTC") + " DTC "
cQuery	+= " INNER JOIN " 	+ RetSqlName ("DDR") + " DDR "
cQuery	+= " ON  				DDR.DDR_FILIAL =  '" + xFilial ("DDR") + "' "
cQuery	+= " AND 				DDR.DDR_FILORI =  DTC.DTC_FILORI "
cQuery	+= " AND 				DDR.DDR_LOTNFC =  DTC.DTC_LOTNFC "
cQuery	+= " AND 				DDR.DDR_FILNFC =  DTC.DTC_FILORI "
cQuery	+= " AND 				DDR.DDR_NUMNFC =  DTC.DTC_NUMNFC "
cQuery	+= " AND 				DDR.DDR_SERNFC =  DTC.DTC_SERNFC "
cQuery	+= " AND 				DDR.DDR_CODPRO =  DTC.DTC_CODPRO "
cQuery	+= " AND 				DDR.DDR_CLIREM =  DTC.DTC_CLIREM "
cQuery	+= " AND 				DDR.DDR_LOJREM =  DTC.DTC_LOJREM "

If !Empty(cStatBus)
	cQuery	+= " AND 				DDR.DDR_STATUS =  '" + cStatBus + "' "
EndIf

cQuery	+= " AND 				DDR.D_E_L_E_T_ =  ' ' "
cQuery += " INNER JOIN 		"	+ RetSqlName ("DDW") + " DDW "
cQuery += " ON				DDW.DDW_FILIAL =  '" + xFilial("DDW")  	+ "' "
cQuery += " AND				DDW.DDW_FILORI =  DDR.DDR_FILORI "
cQuery += " AND				DDW.DDW_CODETI =  DDR.DDR_CODETI "

If Empty(cViagem)
	cQuery	+= " AND 			DDW.DDW_FILATU =  '" + cFilOri + "' "
EndIf	

cQuery += " AND				DDW.D_E_L_E_T_ =  ' ' "

If !Empty(cViagem)

	cQuery += " INNER JOIN (SELECT      DDW.DDW_CODETI,MAX(DDW.R_E_C_N_O_) AS DDWREC "
	cQuery += "             FROM        " + RetSqlName("DDW") + " DDW "
	cQuery += "             WHERE       DDW.DDW_FILIAL  =  '" + xFilial("DDW")  	+ "' "
	cQuery += "             AND         DDW.DDW_FILVGM  =  '" + cFilOri 			+ "' "
	cQuery += "             AND         DDW.DDW_VIAGEM  =  '" + cViagem		 	+ "' "
	cQuery += "             AND         DDW.D_E_L_E_T_  =  ' ' "
	cQuery += "             GROUP BY    DDW.DDW_CODETI ) TRB "
	cQuery += " ON          TRB.DDWREC      =  DDW.R_E_C_N_O_ "

EndIf

cQuery	+= " WHERE				DTC.DTC_FILIAL =  '" + xFilial ("DTC") + "' "

If !Empty(cLOTNFC)
	cQuery	+= " AND 				DTC.DTC_LOTNFC =  '" + cLotNfc + "' "
EndIf

//-- Filtra Por NF Quando Informado
If Len(aNFCli) > 0
	cQuery	+= " AND 				DTC.DTC_NUMNFC =  '" + aNFCli[1] + "' "		
	cQuery	+= " AND 				DTC.DTC_SERNFC =  '" + aNFCli[2] + "' "		
EndIf

cQuery	+= " AND 				DTC.D_E_L_E_T_ =  ' ' "

//-- Pesquisa De Reentregas DY4
If ChkFile("DY4")

	cQuery	+= " UNION "

	cQuery	+= " SELECT 	DDR.DDR_CODETI AS DDR_CODETI, "
	cQuery	+= " 			DDR.DDR_FILORI AS DDR_FILORI, "
	cQuery	+= " 			DY4.DY4_FILORI AS DTC_FILORI, "
	cQuery	+= " 			DY4.DY4_NUMNFC AS DTC_NUMNFC, "
	cQuery	+= " 			DY4.DY4_SERNFC AS DTC_SERNFC, "
	cQuery	+= " 			DY4.DY4_CODPRO AS DTC_CODPRO, "
	cQuery	+= " 			DY4.DY4_LOTNFC AS DTC_LOTNFC, "
	cQuery	+= " 			DY4.DY4_QTDVOL AS DTC_QTDVOL, "
	cQuery	+= " 			DDR.DDR_CLIREM AS DDR_CLIREM, "
	cQuery	+= " 			DDR.DDR_LOJREM AS DDR_LOJREM, "
	cQuery	+= " 			DY4.DY4_FILDOC AS DTC_FILDOC, "
	cQuery	+= " 			DY4.DY4_DOC    AS DTC_DOC   , "
	cQuery	+= " 			DY4.DY4_SERIE  AS DTC_SERIE , "
	cQuery	+= " 			'DY4'          AS ORIGEM , "
	cQuery	+= " 			DDW.DDW_CODOCO AS DDW_CODOCO, "
	cQuery	+= " 			DDW.DDW_FILDOC AS DDW_FILDOC, "
	cQuery	+= " 			DDW.DDW_DOC    AS DDW_DOC, "
	cQuery	+= " 			DDW.DDW_SERIE  AS DDW_SERIE, "
	cQuery	+= " 			DDW.R_E_C_N_O_  AS DDW_RECNO "
	
	If !Empty(cOrderSts)
		cQuery	+= ", " + cOrderSts + " AS ORDENACAO" 
	EndIf	
	
	If !Empty(cViagem)
		cQuery	+= ", DDW_VIAGEM AS DDW_VIAGEM "
		cQuery	+= ", DDW_FILVGM AS DDW_FILVGM "
	Else
		cQuery	+= ", ''         AS DDW_VIAGEM "
		cQuery	+= ", ''         AS DDW_FILVGM "
	EndIf

	cQuery	+= " FROM " 			+ RetSqlName ("DY4") + " DY4 "
	cQuery	+= " INNER JOIN " 	+ RetSqlName ("DDR") + " DDR "
	cQuery	+= " ON  				DDR.DDR_FILIAL =  '" + xFilial ("DDR") + "' "
	cQuery	+= " AND 				DDR.DDR_FILORI =  DY4.DY4_FILORI "
	cQuery	+= " AND 				DDR.DDR_LOTNFC =  DY4.DY4_LOTNFC "
	cQuery	+= " AND 				DDR.DDR_FILNFC =  DY4.DY4_FILORI "
	cQuery	+= " AND 				DDR.DDR_NUMNFC =  DY4.DY4_NUMNFC "
	cQuery	+= " AND 				DDR.DDR_SERNFC =  DY4.DY4_SERNFC "
	cQuery	+= " AND 				DDR.DDR_CODPRO =  DY4.DY4_CODPRO "
	cQuery	+= " AND 				DDR.DDR_CLIREM =  DY4.DY4_CLIREM "
	cQuery	+= " AND 				DDR.DDR_LOJREM =  DY4.DY4_LOJREM "
	
	If !Empty(cStatBus)
		cQuery	+= " AND 				DDR.DDR_STATUS =  '" + cStatBus + "' "
	EndIf
	
	cQuery	+= " AND 				DDR.D_E_L_E_T_ =  ' ' "
	cQuery += " INNER JOIN 		"	+ RetSqlName ("DDW") + " DDW "
	cQuery += " ON				DDW.DDW_FILIAL =  '" + xFilial("DDW")  	+ "' "
	cQuery += " AND				DDW.DDW_FILORI =  DDR.DDR_FILORI "
	cQuery += " AND				DDW.DDW_CODETI =  DDR.DDR_CODETI "

	If Empty(cViagem)
		cQuery	+= " AND 			DDW.DDW_FILATU =  '" + cFilOri + "' "
	EndIf		

	cQuery += " AND				DDW.D_E_L_E_T_ =  ' ' "

	If !Empty(cViagem)

		cQuery += " INNER JOIN (SELECT      DDW.DDW_CODETI,MAX(DDW.R_E_C_N_O_) AS DDWREC "
		cQuery += "             FROM        " + RetSqlName("DDW") + " DDW "
		cQuery += "             WHERE       DDW.DDW_FILIAL  =  '" + xFilial("DDW")  	+ "' "
		cQuery += "             AND         DDW.DDW_FILVGM  =  '" + cFilOri 			+ "' "
		cQuery += "             AND         DDW.DDW_VIAGEM  =  '" + cViagem		 	+ "' "
		cQuery += "             AND         DDW.D_E_L_E_T_  =  ' ' "
		cQuery += "             GROUP BY    DDW.DDW_CODETI ) TRB "
		cQuery += " ON          TRB.DDWREC      =  DDW.R_E_C_N_O_ "

	EndIf

	cQuery	+= " WHERE				DY4.DY4_FILIAL =  '" + xFilial ("DY4") + "' "

	If !Empty(cLOTNFC)
		cQuery	+= " AND 				DY4.DY4_LOTNFC =  '" + cLotNfc + "' "
	EndIf

	//-- Filtra Por NF Quando Informado
	If Len(aNFCli) > 0
		cQuery	+= " AND 				DY4.DY4_NUMNFC =  '" + aNFCli[1] + "' "		
		cQuery	+= " AND 				DY4.DY4_SERNFC =  '" + aNFCli[2] + "' "		
	EndIf

	cQuery	+= " AND 				DY4.D_E_L_E_T_ =  ' ' "

EndIf

cQuery += " ) TRB "

cQuery  += " GROUP BY   DDR_CODETI, "
cQuery	+= " 			DDR_FILORI, "
cQuery	+= " 			DTC_FILORI, "
cQuery	+= " 			DTC_NUMNFC, "
cQuery	+= " 			DTC_SERNFC, "
cQuery	+= " 			DTC_CODPRO, "
cQuery	+= " 			DTC_LOTNFC, "
cQuery	+= " 			DTC_QTDVOL, "
cQuery	+= " 			DDR_CLIREM, "
cQuery	+= " 			DDR_LOJREM, "
cQuery	+= " 			DTC_FILDOC, "
cQuery	+= " 			DTC_DOC   , "
cQuery	+= " 			DTC_SERIE , "
cQuery	+= " 			ORIGEM, "
cQuery	+= " 			DDW_CODOCO, "
cQuery	+= " 			DDW_FILDOC, "
cQuery	+= " 			DDW_DOC, "
cQuery	+= " 			DDW_SERIE "

If !Empty(cOrderSts)
	cQuery	+= " ,ORDENACAO" 
EndIf

cQuery	+= ", DDW_VIAGEM "
cQuery	+= ", DDW_FILVGM "

cQuery += " ORDER BY  "

If !Empty(cOrderSts)
	cQuery	+= " ORDENACAO, " 
EndIf
cQuery += " 		  DDW_FILDOC, "   
cQuery += "      	  DDW_DOC, 	  "  
cQuery += "      	  DDW_SERIE,   "
cQuery += "      	  DDW_CODOCO, "
cQuery += "           DTC_FILORI, "
cQuery += "           DTC_NUMNFC, "
cQuery += "           DTC_SERNFC "

cQuery := ChangeQuery(cQuery) 

Return cQuery

/*/-----------------------------------------------------------
{Protheus.doc} IntColGOco()
Gera Ocorrencias da integração com a Venture

Uso: TMSINTCOL

@sample
//IntColGOco(cFilOri,cViagem,cStsEtq)

@author Paulo Henrique	
@since 28/01/2016
@version 1.0
-----------------------------------------------------------/*/
Function IntColGOco(cFilOri,cViagem,cStsEtq,aStsEtq)
Local aOcoGer		:= {} 			// Recebe a Ocorrencia Gerada
Local cAliasQry		:= ""			// Recebe o alias temporario
Local cQuery		:= ""			// Recebe a Query
Local aArea			:= GetArea()	// Recebe a Area ativa
Local nPeso			:= 0 			// Recebe o Peso
Local nQtdOco		:= 0 			// Recebe a Quantidade de volumes com Ocorrencias no Item
Local nCount 		:= 0	 		// Recebe o Contador de Linhas de Registro de Ocorrencia
Local cFilDoc		:= "" 			// Recebe a Filial do Documento
Local cDoc			:= "" 			// Recebe o Documento
Local cSerieDoc		:= "" 			// Recebe a Serie do Documento
Local aCab			:= {} 			// Recebe os itens do Cabeçalho 
Local aItem			:= {} 			// Recebe as Informações da Linha do Registro de Ocorrencia
Local aItens		:= {} 			// Recebe as Linhas de Registro de Ocorrencia
Local aItensNf		:= {} 			// Recebe as informações das Nf's com quantidade de Volumes 
Local aNotas		:= {}			// Recebe o Array de Notas
Local aNfSer		:= {} 			// Recebe as informações das Nf's
Local cFilNf		:= "" 			// Recebe a Filial da NF
Local cNf			:= "" 			// Recebe a NF
Local cSerieNf		:= "" 			// Recebe a Serie da NF
Local nQtdVolNf		:= 0 			// Recebe a Quantidade de Ocorrencias da NF
Local nQtdVolDTC	:= 0 			// Recebe a Quantidade de Volumes da NF
Local cTpIdPd		:= ""			// Recebe o Tipo de Intentificação de Produto
Local aIdPrdItem	:= {} 			// Recebe o item da identificação do produto
Local aIdProd		:= {}	 		// Recebe os Detalhes da Identificação de Produto
Local cOcorr		:= "" 			// Recebe o Codigo da Ocorrencia
Local cLinOco		:= "" 			// Recebe a Linha da Ocorrencia em String
Local cMotivo		:= ""			// Recebe o Motivo
Local aEtqs			:= {}			// Recebe as Etiquetas
Local cErro			:= ""			// Recebe o Erro de ExecAuto

Private lMSErroAuto := .F.			// Recebe se houve erro na rotina automatica
 
Default cFilOri  	:= ""			// Recebe a Filial de Origem da Via 
Default cViagem  	:= ""			// Redcebe a Viagem
Default cStsEtq  	:= ""			// Recebe o Status de Busca das Etiquetas
Default aStsEtq		:= {}			// Recebe a Ordenação da Query por Status

//Pega o Tipo da Identificação de Produto
cTpIdPd		:= SuperGetMV("MV_TMSCETQ",.F.,"INTEAI")

// Pega o Proximo alias disponivel
cAliasQry := GetNextAlias()
								 	
// Busca as Etiquetas Liberadas com Falha de Descarregamento
cQuery := QryEtqsSts(cFilOri,cViagem,cStsEtq,,,aStsEtq)
dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)

If (cAliasQry)->( !Eof() )

	nCount := 0
	nQtdVolNf  := 0
	
			
	dbSelectArea("DT6")
	DT6->(dbSetOrder(1))
	
	dbSelectArea("DT2")
	DT2->(DbSetOrder(1))
		
	While (cAliasQry)->( !Eof() )
		
		If cFilDoc + cDoc + cSerieDoc + cOcorr  != (cAliasQry)->DDW_FILDOC + (cAliasQry)->DDW_DOC + (cAliasQry)->DDW_SERIE + (cAliasQry)->DDW_CODOCO
			nCount += 1
			
			// Informações do Documento
			cFilDoc 	:= (cAliasQry)->DDW_FILDOC
			cDoc 		:= (cAliasQry)->DDW_DOC
			cSerieDoc 	:= (cAliasQry)->DDW_SERIE 
			cOcorr 		:= (cAliasQry)->DDW_CODOCO
			
			
			
			
			// Dados da ExecAuto
			AAdd(aItem,	{"DUA_SEQOCO", StrZero(nCount,Len(DUA->DUA_SEQOCO))		, Nil}	)
			AAdd(aItem,	{"DUA_DATOCO", dDataBase                         	 	, Nil}	)
			AAdd(aItem,	{"DUA_HOROCO", StrTran( SUBSTR( TIME(), 1, 5) ,":","")  , Nil}	)
			AAdd(aItem,	{"DUA_CODOCO", cOcorr					                , Nil}	)
			AAdd(aItem,	{"DUA_FILDOC", cFilDoc 		, Nil}	)
			AAdd(aItem,	{"DUA_DOC"   , cDoc    		, Nil}	)
			AAdd(aItem,	{"DUA_SERIE" , cSerieDoc 	, Nil}	)	   
		EndIf   
		
		// Contador de Quantidade de Ocorrencias 
		nQtdOco += 1
		
		//Calculo do Peso
		If DT6->( dbSeek(FwxFilial("DT6") + cFilDoc + cDoc + cSerieDoc ))
			nPeso := (DT6->DT6_PESO / DT6->DT6_QTDVOL) * nQtdOco
		EndIf
		
		
		// Informações da Nota Fiscal do Cliente
		cFilNf		:= (cAliasQry)->DTC_FILORI
		cNf			:= (cAliasQry)->DTC_NUMNFC
		cSerieNf	:= (cAliasQry)->DTC_SERNFC
		nQtdVolDTC	:= (cAliasQry)->DTC_QTDVOL
		nQtdVolNf   += 1
		
		// Preenche o código da Etiqueta e o tipo de Identificação do Produto
		AADD(aIdPrdItem,{cTpIdPd,"",(cAliasQry)->DDR_CODETI,.F.})
		
		// Preenche o campo Motivo
		cMotivo += (cAliasQry)->DDR_CODETI
		
		// Adiciona as Etiquetas no Array de Etiquetas
		AADD(aEtqs,(cAliasQry)->DDW_RECNO)
		
		// Passa para o proximo Registro da Consulta
		(cAliasQry)->( DbSkip() )
		
		//Input's na Quebra da Nota
		If cFilNf + cNf + cSerieNf != (cAliasQry)->DTC_FILORI +(cAliasQry)->DTC_NUMNFC + (cAliasQry)->DTC_SERNFC 
			AAdd(aItensNf,{cNf,cSerieNf,nQtdVolDTC,nQtdVolNf,.F.})
			AAdd(aNfSer,{cNf,cSerieNf})
			
			// Preenche array de Identificação do Produto
			If Len(aIdPrdItem) > 0
				AAdd( aIdProd,{cFilDoc + cDoc + cSerieDoc + cNf + cSerieNf ,aIdPrdItem})
				aIdPrdItem := {}
			EndIf
			
			// Zera o Contador de volumes da Nf
			nQtdVolNf := 0
		EndIf
		
		// Input's na Quebra do Documento
		If cFilDoc + cDoc + cSerieDoc + cOcorr != (cAliasQry)->DDW_FILDOC + (cAliasQry)->DDW_DOC + (cAliasQry)->DDW_SERIE + (cAliasQry)->DDW_CODOCO
			
			// Adiciona o Array de Notas
			If Len(aItensNf) > 0
				If DT2->(DbSeek(xFilial("DT2")+ cOcorr ))
					cLinOco:= Alltrim(Str(nCount))
					
					// Verifica se Preenche o Array de Notas
					If DT2->DT2_CATOCO <> StrZero( 2, Len( DT2->DT2_CATOCO ) ) .And. DT2->DT2_TIPOCO == StrZero(6, Len(DT2->DT2_TIPOCO) )
						AAdd(aNotas,{cFilDoc + cDoc + cSerieDoc,aClone(aItensNf),aClone(aNfSer),DT2->DT2_CODOCO,DT2->DT2_TIPPND,cLinOco })
					EndIf
					
					aItensNf := {}
					aNfSer 	 := {}
				EndIf
			EndIf
		
			// Dados da ExecAuto
			AAdd(aItem,	{"DUA_MOTIVO" , cMotivo  , Nil}	)
			AAdd(aItem,	{"DUA_QTDOCO" , nQtdOco  , Nil}	)
			AAdd(aItem,	{"DUA_PESOCO" , nPeso  	 , Nil}	)
			
			// Zera a Quantidade de Ocorrencias do Doc
			nQtdOco := 0 
			
			// Apaga o Motivo
			cMotivo := ""
			
			// Preenche os Itens da Ocorrencia
			AADD(aItens,aItem)
			aItem := {}
		
		Else
			cMotivo += ","			
		EndIf
			
	EndDo
	
	//-- Cabecalho da Ocorrencia
	AAdd(aCab,{"DUA_FILORI",cFilOri,Nil})
	AAdd(aCab,{"DUA_VIAGEM",cViagem,Nil})
							
	
	// Executa a ExecAuto do TMSA360							
	lMsErroAuto := .F.
	//MsExecAuto({|a,b,c,d,e|Tmsa360(a,b,c,d,e)},aCab,aItens,aNotas,3 , aIdProd  )
	Tmsa360(aCab,aItens,aNotas,3 , aIdProd)
	If lMsErroAuto
		cErro := MostraErro()	
	EndIf
	
	// Prepara o Retorno
	AADD(aOcoGer,cFil360)
	AADD(aOcoGer,cReg360)
	AADD(aOcoGer,cErro)
	
EndIf

// Fecha a Area
If Select(cAliasQry) > 0
	(cAliasQry)->(DbCloseArea())
EndIf	

//Recupera a area
RestArea(aArea)


Return aOcoGer

//-------------------------------------------------------------------
/*/{Protheus.doc} IColSetOco
Preenche as Variaveis staticas cFil360 e cReg360 a partir da gravação do  TMSA360

@class
@author	Paulo Henrique Corrêa Cardoso	
@version	1.0
@since		29/01/2016
@return	
@Param		cFilOco: 	Filial da Ocorrencia
@Param		cNumOco: 	Numero da Ocorrencia
@sample

/*/
//-------------------------------------------------------------------
Function IColSetOco(cFilOco,cNumOco)

	Default cFilOco := ""		// Recebe a Filial da Ocorrencia
	Default cNumOco := ""		// Recebe o Numero da Ocorrencia

	// Seta Variaveis Staticas
	cFil360 := cFilOco
	cReg360 := cNumOco

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} IColOrdQry
Cria o camp Case para Ordenação de Query

@class
@author	Paulo Henrique Corrêa Cardoso	
@version	1.0
@since		08/02/2016
@return	
@Param		aStatus: 	Valores para ordenação em sequencia
@Param		cNumOco: 	Campo para verificação
@sample

/*/
//-------------------------------------------------------------------
Static Function IColOrdQry(aStatus,cCampo)
Local cQuery := ""				// Recebe a Query
Local nCount := 0				// Recebe o Contador

Default aStatus := {}			// Recebe ps Status de Forma Ordenada
Default cCampo 	:= ""			// Recebe o campo que será validado

If Len(aStatus) > 0

	cQuery += "CASE "
	
	For nCount := 1 To Len(aStatus)
	
		cQuery += " WHEN "+ cCampo +" = '"+ aStatus[nCount] +"' THEN '"+ cValToChar(nCount)+"' "
	
	Next nCount
	
	cQuery += " ELSE '" + cValToChar(nCount) + "' END "

EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} IColOrdQry
Retorna a Quantidade de Etiquetas de determinados Status

@class
@author	Paulo Henrique Corrêa Cardoso	
@version	1.0
@since		16/02/2016
@return	
@Param		cFilVgm: 	Filial de Origem da Viagem
@Param		cViagem: 	Viagem
@Param		cStatus: 	Status que serão buscadas as quantidades separadas por ','
@sample
/*/
//-------------------------------------------------------------------
Function IColQtdSts(cFilVgm,cViagem,cStatus)
Local cQuery	:= ""		// Recebe a Query
Local nRet		:= 0		// Recebe o Retorno
Local aArea		:= GetArea()// Recebe a Area ativa
Local cAliasQry	:= ""		// Recebe o alias temporario

Default cFilVgm	:= ""
Default cViagem	:= ""
Default cStatus	:= ""

If !Empty(cFilVgm) .AND. !Empty(cViagem) .AND. !Empty(cStatus)

	// Pega o Proximo alias disponivel
	cAliasQry := GetNextAlias()
									 	
	// Busca as Etiquetas Liberadas com Falha de Descarregamento
	cQuery := " SELECT COUNT(1) QtdFalhas "
	cQuery += " FROM " + RetSqlName("DDW") + " DDW "
	cQuery += " INNER JOIN( "
	cQuery += " 			SELECT MAX(DDW.R_E_C_N_O_)   RECNO "
	cQuery += " 			FROM " + RetSqlName("DDW") + " DDW "    
	
	cQuery += "				INNER JOIN  " + RetSqlName("DUD") + " DUD "
	cQuery += "					ON	DUD_FILIAL = '" + xFilial("DUD")  + "' "
	cQuery += "						AND DDW_FILDOC = DUD_FILDOC "
	cQuery += "						AND DDW_DOC = DUD_DOC "
	cQuery += "						AND DUD.D_E_L_E_T_ = ' '	 "
	
	cQuery += " 			WHERE   DDW.DDW_FILIAL = '" + FwxFilial("DDW") + "' "
	cQuery += " 				   AND DUD.DUD_FILORI = '" + cFilVgm + "' "
	cQuery += " 				   AND DUD.DUD_VIAGEM = '" + cViagem + "' "
	cQuery += " 				   AND  DDW.D_E_L_E_T_ = ' ' "
	
	cQuery += " 			GROUP BY DDW.DDW_CODETI	   "
	cQuery += " 			) TRB "
				
	cQuery += " ON DDW.R_E_C_N_O_ =	 TRB.RECNO "
	cQuery += " WHERE DDW_STATUS IN "+ FormatIn(cStatus,',') 
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)
	
	If (cAliasQry)->( !Eof() )
		nRet := (cAliasQry)->QtdFalhas
	EndIf
EndIf

RestArea(aArea)	

Return nRet 

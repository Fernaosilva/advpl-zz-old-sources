#Include "TmsA350.ch"
#Include "protheus.ch"
#Include "FwMvcDef.ch"
#DEFINE USADO CHR(0)+CHR(0)+CHR(1)

Static lTM350KMO  := ExistBlock('TM350KMO')
Static lTM350GRV  := ExistBlock('TM350GRV')
Static lTM350VLD  := ExistBlock('TM350VLD')
Static lTMA350EST := ExistBlock('TMA350EST')
Static lTM350KMA  := ExistBlock('TM350KMA')
Static lTM350TKM  := ExistBlock('TM350TKM')
Static lTM350MNT  := ExistBlock('TM350MNT')
Static lCarreg350 := Nil //Integracao Venture, verifica se é um carregamento ou descarregamento.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA350  ³ Autor ³ Alex Egydio           ³ Data ³27.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Operacoes de Transporte                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA350(cTop350,cBot350,nInd350)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMS                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA350(cTop350,cBot350,nInd350,cSerTms,cTipTra)

Local aCores      := {}
Local cFilMbrow   := ""
Local cFilMbrPE   := ""
Local lPainel       := .F.
Private cCadastro := STR0001 //'Operacoes de Transporte'

DEFAULT cTop350 := ""
DEFAULT cBot350 := ""
DEFAULT nInd350 := 2
DEFAULT cSerTms := ""
DEFAULT cTipTra := ""

If Type("aPanAgeTMS") == "U"
	aPanAgeTMS := Array(6)
EndIf

lPainel := IsInCallStack("TMSAF76") .And. !Empty(aPanAgeTMS)
If Type("aRotina") == "U"
	Private aRotina := MenuD350()
EndIf

//-- Ajuste do dicionário SX3
AjustaSX3()

//-- Ajuste do dicionário SX7
AjustaSX7()

aCores := Tmsa350Cor()

DbSelectArea("DTW")
DbSetOrder(nInd350)

If !Empty(cSerTms+cTipTra)
	//-- Criado 02 novos parametros para executar filtro no MBrowse permitindo selecionar os indices para Pesquisa.
	cFilMbrow := "DTW_FILIAL == '" + xFilial("DTW") + "' .And. DTW_SERTMS == '" + cSerTms + "' .And. DTW_TIPTRA == '" + cTipTra + "'"
	cTop350 := Nil
	cBot350 := Nil
EndIf

If ExistBlock("TM350FIL")
	cFilMbrPE := ExecBlock("TM350FIL",.F.,.F.)
	If Valtype(cFilMbrPE) == "C" .And. !Empty(cFilMbrPE)
		cFilMbrow += " " + cFilMbrPE
	EndIf
EndIf

If lPainel
	If (at("(",aPanAgeTMS[6])>0)
		&(aPanAgeTMS[6])
	Else
		&(aPanAgeTMS[6] + "('" + aPanAgeTMS[1] + "'," + StrZero(aPanAgeTMS[2],10) + "," + StrZero(aPanAgeTMS[3],2) + ")")
	Endif
Else
	mBrowse( 6,1,22,75,"DTW", , , , , ,aCores,cTop350,cBot350,,,,,,,,,,cFilMbrow)
EndIf

RetIndex("DTW")

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA350Mnt³ Autor ³ Alex Egydio           ³ Data ³27.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao nas operacoes de transporte                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA350Mnt(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA350Mnt( cAlias, nReg, nOpcx )

Local aAreaDTW		:= DTW->( GetArea() )
Local aRetFil		:= {}
Local cStatus		:= StrZero( 1, Len( DTW->DTW_STATUS ) )				//-- Somente operacoes em aberto
Local cFilOri		:= DTW->DTW_FILORI
Local cViagem		:= DTW->DTW_VIAGEM
Local cAtivChg		:= SuperGetMV('MV_ATIVCHG',,'')
Local cAtivSai		:= SuperGetMV('MV_ATIVSAI',,'')
Local cAtivRDP		:= SuperGetMv('MV_ATIVRDP',,'')
Local cAtivRta		:= SuperGetMV('MV_ATIVRTA',,'')
Local cAtivRtp		:= SuperGetMV('MV_ATIVRTP',,'')
Local lContVei		:= SuperGetMV('MV_CONTVEI',,.T.) // Verifica se o sistema Controla Motoristas / Veiculos
Local lMostra		:= SuperGetMV('MV_KMVEIOP',,.F.) // Valida se mostra a Tela de apontamento MANUAL de Chegada/Saida de Viagens
Local lAlianca		:= TMSAlianca() //-- Utiliza Alianca
Local oEnch
Local aAltera		:= {}
Local bVerViagem 	:= {|| TmsA350Viag() }
Local aButtons		:= { {"CARGA"  , bVerViagem , "Viagem - <F4 >" , "Viagem" } }
Local nOpca			:= 0
Local aObjects		:= {}
Local aInfo			:= {}
Local nSeqAte		:= 0
Local lSaida		:= ( DTW->DTW_ATIVID == cAtivSai )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Opcoes do parametro "MV_PCANOP" :                                ³
//³ 0 = Cancelar as Operacoes Anteriores.                            ³
//³ 1 = Perguntar se as Operacoes Anteriores deverao ser canceladas. ³
//³ 2 = Nao Cancelar as Operacoes Anteriores                         ³
//³ 3 = Apontamento Obrigatorio das Operacoes Anteriores             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPCanOp		:= GetMv('MV_PCANOP',,1) // Opcoes para o cancelamento de operacoes de transportes.
Local lCancelaDTW	:= .F.
Local lEventual		:= .F.
Local lTMSOPdg		:= AliasInDic('DEG') .And. SuperGetMV('MV_TMSOPDG',,'0') == '2' //-- Integracao com Operadoras de Frota
Local aMsgErr 		:= {}
Local lKmObrig		:= SuperGetMv('MV_KMOBRIG',,.T.) // Obriga informar a Quilometragem do veiculo
Local lRet			:= .T.
Local lEncRepom		:= SuperGetMV('MV_ENREPOM',,"1") == '1'  //-- Encerra Repom pela Ocorrencia = 2 / Rotina de Encerramento = 1
Local lFrotaProp	:= .F.
Local nCheSai		:= 0
Local lRetCHE		:= .T.
Local nOpcao		:= 9
Local cFilAti		:= ""
Local lContinua		:= .T.
Local lEsporad		:= .F. //-- Apontamento esporádico
Local nCount		:= 1
Local nPos			:= 0
Local aEsporad		:= {}
Local cSequen		:= CriaVar("DTW_SEQUEN")
Local aAreaDTQ		:= {}
Local lRestAlter	:= Altera
Local nCntFor		:= 0
Local lMDFe			:= DTX->(FieldPos("DTX_TIPMAN")) > 0
Local lDTX_SERMAN   := DTX->(FieldPos("DTX_SERMAN")) > 0
Local lIntOpt		:= GetMv( "MV_INTOPT" , .F. , .F.)
Local lFinaliza		:= .T.
Local lChega		:= ( DTW->DTW_ATIVID == cAtivChg )
Local cSerTMS		:= DTW->DTW_SERTMS
Local cFilAtiv		:= DTW->DTW_FILATI
// Integracao Venture x Conferencia de Volumes
Local cAtivDca	:= SuperGetMV('MV_ATIVDCA',,'') //-- Atividade de Descarregamento
Local lINTVENT	:= SuperGetMv( "MV_INTVENT" , .F. , .F.,  ) .AND. AliasIndic("DDR")	// Habilita a integração das etiquetas geradas com o PACK LOCATOR
Local lTMSCDES	:= SuperGetMv( "MV_TMSCDES" , .F. , .F.,  ) .AND. AliasIndic("DDR")	// Indica a obrigatoriedade ( .T. ) da conferência das etiquetas no descarregamento da viagem.
Local aEtiqStat	:= {}

Private aPosObj		:= {}
Private aTela[0][0]
Private aGets[0]
Private oDlgEsp
Private aSetKey		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza ajustes no dicionario de dados                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaHlp()
AjustaSX3()

INCLUI := .F.

If nOpcx == 3 //-- Apontar
	If Empty(DTW->DTW_VIAGEM)
		Help("",1,"TMSA35033") //"Não existem registros para efetuar o apontamento/estorno das operacoes."
		RestArea( aAreaDTW )
		MsUnLockAll()
		Return( .F. )
	EndIf	
	/* Verifica se o registro n„o est  em uso por outra esta‡„o. */
	If !SoftLock("DTW")
		Return( Nil )
	EndIf

	/* Verifica se o registro n„o est  em uso por outra esta‡„o. */
	DTQ->(DbSetOrder(2))
	If DTQ->(MsSeek(xFilial('DTQ')+cFilOri+cViagem))
		If !SoftLock("DTQ")
			RestArea( aAreaDTW )
			Return( Nil )
		EndIf
	EndIf
	
	//Verifica se a Conferencia com o Pack Locator esta ligada pra viagem
	If lINTVENT .AND. DTQ->(FieldPos("DTQ_CNFCOL"))>0

		If DTQ->DTQ_CNFCOL == "0"
			lINTVENT := .F.
		EndIf
		
	EndIf

	If DTW->DTW_STATUS <> StrZero(1,Len(DTW->DTW_SERTMS)) //-- Em Aberto
		Help("",1,"TMSA35016") //"Manutencao permitida somente para operacoes em aberto."
		RestArea( aAreaDTW )
		MsUnLockAll()
		Return( .F. )
	EndIf

	If DTW->DTW_SERTMS == StrZero(2, Len(DTW->DTW_SERTMS)) .And. DTW->DTW_TIPTRA == StrZero(2, Len(DTW->DTW_TIPTRA)) .And.;
		Empty(cAtivRTA)
		Help('',1,'TMSA35011') //O Parametro MV_ATIVRTA esta Vazio ...
		RestArea( aAreaDTW )
		MsUnLockAll()
		Return( .F. )
	EndIf

	If DTW->DTW_SERTMS == StrZero(2, Len(DTW->DTW_SERTMS)) .And. DTW->DTW_TIPTRA == StrZero(3, Len(DTW->DTW_TIPTRA)) .And.;
		Empty(cAtivRTP)
		Help('',1,'TMSA35013') //O Parametro MV_ATIVRTP esta Vazio ...
		RestArea( aAreaDTW )
		MsUnLockAll()
		Return( .F. )
	EndIf

	If DTW->DTW_ATIVID == cAtivRDP
		DF7->(DbSetOrder(2))
		If !DF7->(MsSeek(xFilial('DF7') + DTW->(DTW_FILORI+DTW_VIAGEM)))
			Help('',1,'TMSA35024') //-- 'A retirada do reboque nao foi lancada!'
			Return( .F. )
		EndIf
	EndIf

	//---- Verifica se o Manifesto está autorizado
	If lMDFe .And. DTW->DTW_ATIVID == cAtivSai
		DTX->(DbSetOrder(3))
		DTX->( DbSeek( cSeek := xFilial('DTX') + DTQ->(DTQ_FILORI + DTQ_VIAGEM) ))
		Do While !DTX->(Eof()) .And. DTX->(DTX_FILIAL + DTX_FILORI + DTX_VIAGEM) == cSeek 
			If DTX->DTX_TIPMAN == '2' 
				If DTX->DTX_IDIMDF <> '100' .And. Empty(DTX->DTX_CTGMDF) 
                 	If lDTX_SERMAN                                                         
						Help('',1,'TMSA35032',, DTX->(DTX_FILMAN+" - "+DTX_MANIFE+" - "+DTX_SERMAN)  ,4,1) 
					Else
						Help('',1,'TMSA35032',, DTX->(DTX_FILMAN+" - "+DTX_MANIFE)  ,4,1) 
					EndIf
					RestArea( aAreaDTW )
					MsUnLockAll()
					Return( .F. )
				EndIf
			EndIf
			DTX->(dbSkip())
		EndDo
	EndIf
	nOpcx := aRotina[ nOpcx, 4 ]

	If lContVei 
		If	(DTW->DTW_ATIVID == cAtivChg .And. IIf(DTQ->DTQ_TIPTRA=='2' .Or. DTQ->DTQ_TIPTRA=='3',  DTQ->DTQ_FILORI == cFilAnt, .T.)  ) .Or. ;
			(DTW->DTW_ATIVID == cAtivSai) .Or. ;
			(DTW->DTW_ATIVID == cAtivRta) .Or. ;
			(DTW->DTW_ATIVID == cAtivRtp) .Or. ;
			(DTW->DTW_ATIVID == cAtivRDP)
			Help("", 1,'TMSA35008',,Tabela("L3", DTW->DTW_ATIVID, .F.),5,1)// "Esta operacao e apontada pela rotina de movimento de veiculos/motoristas."
			RestArea( aAreaDTW )
			MsUnLockAll()
			Return( nOpcA )
		EndIf
	EndIf

	If (!Empty(DTW->DTW_FILATI) .And. DTW->DTW_FILATI <> cFilAnt)
		If lAlianca //Se utiliza alianca verifica o destino da viagem
			DVL->( DbSetOrder(1) )
			If !( DVL->( MsSeek( xFilial("DVL") + DTW->DTW_FILATI ) ) .And. DTW->DTW_FILORI == cFilAnt )//Se o Destino for filial de alianca permite encerrar a viagem na origem
				Help('',1, 'TMSA35009') //O Apontamento Nao sera efetuado pois a Filial de Atividade desta Operacao e diferente da Filial Atual ...               	
				RestArea( aAreaDTW )
				MsUnLockAll()
				Return( .F. )
			EndIf
		Else
			If (ExistBlock('TM350CHGE'))
				lRetCHE := ExecBlock('TM350CHGE',.F.,.F., {DTW->DTW_FILORI, DTW->DTW_VIAGEM, DTW->DTW_CATOPE, DTW->DTW_ATIVID}) //Ponto de entrada para habilitar ou desabilitar a chegada eventual.
			EndIf
			If(lRetCHE)
				If	DTW->DTW_ATIVID == cAtivChg .And. ;
					DTW->DTW_CATOPE <> StrZero(2,Len(DTW->DTW_CATOPE)) .And. ; //-- Eventual
					MsgYesNo(STR0029, STR0018)//"A Filial de Atividade da chegada é diferente da Filial atual, deseja efetuar a chegada nesta filial ?"###"Atencao"
					lEventual := .T.
				Else
				Help('',1, 'TMSA35009') //O Apontamento Nao sera efetuado pois a Filial de Atividade desta Operacao e diferente da Filial Atual ...
					RestArea( aAreaDTW )
					MsUnLockAll()
					Return( .F. )
				EndIf
			 Else
				Help('',1, 'TMSA35009') //O Apontamento Nao sera efetuado pois a Filial de Atividade desta Operacao e diferente da Filial Atual ...               	
				RestArea( aAreaDTW )
				MsUnLockAll()
				Return( .F. )
			EndIf
		EndIf
	EndIf
	
	// Verifica se existem operacoes em aberto de chegada/saida.
	If !TMSA350VOp(DTW->DTW_FILORI,DTW->DTW_VIAGEM,DTW->DTW_SEQUEN,cAtivChg,cAtivSai,@nCheSai)
		If ( nCheSai == 1)
			Help("",1,"TMSA35015")     			// "Existem operacoes de chegada/saida","anteriores em aberto."
			RestArea( aAreaDTW )
			MsUnLockAll()
			Return( .F. )
		EndIf
		Do Case
		Case nPCanOp == 0 						// Cancelar as Operacoes Anteriores.
				nOpcao := 1

		Case nPCanOp == 1						// Perguntar se as Operacoes Anteriores deverao ser canceladas.
			If MsgYesNo(STR0019, STR0018)		// "Existem operacoes anteriores 'em aberto'. Deseja cancelar essas operacoes ?"###"Atencao"
				nOpcao := 1
			Else
			EndIf

		Case nPCanOp == 3 						// Apontamento Obrigatorio das Operacoes anteriores
			Help("",1,"TMSA35018") 		   		// "Existem Operacoes Anteriores em Aberto; Favor aponta-las"
			RestArea( aAreaDTW )
			MsUnLockAll()
			Return( .F. )
		EndCase
	EndIf

	// Atividade de Descarregamento / Chegada / Saida
	If (DTW->DTW_ATIVID == cAtivDca) .Or. (DTW->DTW_ATIVID == cAtivChg) .Or. (DTW->DTW_ATIVID == cAtivSai)	
		// Obter Status das Etiquetas dos Documentos vinculados a Viagem //
		If lINTVENT .And. lTMSCDES .And. FindFunction('TMSEtiqSta')
			aEtiqStat := TMSEtiqSta(/*cFILORI*/, /*cLOTNFC*/, /*FILDOC*/, /*DOC*/, /*SERIE*/, /*cNUMNFC*/, /*cSERNFC*/, /*cCODPRO*/, /*cCLIREM*/, /*cLOJREM*/, DTW->DTW_FILORI, DTW->DTW_VIAGEM)

			If Len(aEtiqStat) > 0
				// Impedir o apontamento se houver Documentos em Processo de Descarregamento : 9=Aguardando Conferência Descarregamento
				If Ascan( aEtiqStat, { |x| x[ 01 ] == "A"} ) > 0
					Help("",1,"TMSA35033") //"O Apontamento não será efetuado pois existem documentos em processo de descarregamento !" 	
					Return( .F. )
				EndIf
				
				// Impedir o Apontamento se Houver Documentos em Processo de Carregamento : 6 - Aguardando Conferência Carregamento  //
				If Ascan( aEtiqStat, { |x| x[ 01 ] == StrZero(6,Len(DDR->DDR_STATUS))} ) > 0
					Help("",1,"TMSA35034") //"O Apontamento não será efetuado pois existem documentos em processo de carregamento !" 		
					Return( .F. )
				EndIf

				// Impedir o Apontamento: '8' -> "O Apontamento não será efetuado. Motivo: " + "Falha Carregamento"
				If Ascan( aEtiqStat, { |x| x[ 01 ] == StrZero(8,Len(DDR->DDR_STATUS))} ) > 0
					Help("",1,"TMSA35037",, STR0064 + STR0056 ,1,0) //-- "O Apontamento não será efetuado. Motivo: " + "Falha Carregamento"
					Return( .F. )
				EndIf

				// Impedir o Apontamento: 'C' -> "O Apontamento não será efetuado. Motivo: " + "Falha Descarregamento"
				If Ascan( aEtiqStat, { |x| x[ 01 ] == "C"} ) > 0
					Help("",1,"TMSA35037",, STR0064 + STR0056 ,1,0) //-- "O Apontamento não será efetuado. Motivo: " + "Falha Descarregamento"
					Return( .F. )
				EndIf
			EndIf
		EndIf
	EndIf

	RestArea( aAreaDTW )

	AAdd( aAltera, 'DTW_DATINI' )
	AAdd( aAltera, 'DTW_HORINI' )
	AAdd( aAltera, 'DTW_DATREA' )
	AAdd( aAltera, 'DTW_HORREA' )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se Existem Campos de Usuario no SX3                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3->(DbSetOrder(1))
	If SX3->(MsSeek('DTW'))
		Do While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == 'DTW'
			If SX3->X3_PROPRI == 'U'
				AAdd(aAltera,SX3->X3_CAMPO)
			EndIf
			SX3->(dbSkip())
		EndDo
	EndIf

Else

	nOpcx := aRotina[ nOpcx, 4 ]

	If nOpcx == 6
		If MsgYesNo(STR0042,STR0043) //-- Deseja incluir nova atividade? , Apontamento Esporadico

			INCLUI := .T.
			ALTERA := .F.

			AAdd( aAltera, 'DTW_ATIVID' )
			AAdd( aAltera, 'DTW_DATPRE' )
			AAdd( aAltera, 'DTW_HORPRE' )
			AAdd( aAltera, 'DTW_DATINI' )
			AAdd( aAltera, 'DTW_HORINI' )
			AAdd( aAltera, 'DTW_DATREA' )
			AAdd( aAltera, 'DTW_HORREA' )

			SX3->(DbSetOrder(1))
			If SX3->(MsSeek('DTW'))
				Do While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == 'DTW'
					If SX3->X3_PROPRI == 'U'
						AAdd(aAltera,SX3->X3_CAMPO)
					EndIf
					SX3->(dbSkip())
				EndDo
			EndIf

			For nCount := 1 To DTW->( FCount() )

				Aadd( aEsporad , { "M->" + AllTrim(DTW->(FieldName(nCount) ) )  , &("DTW->" +  AllTrim(DTW->( FieldName(nCount) ) ) ) } )

			Next nCount

			lEsporad  := .T.
		Else
			lContinua := .F.
		EndIf

	EndIf
EndIf

If lContinua .And. lEsporad
	//-- Verifica status da viagem
	lContinua := TMA350VEsp(DTW->DTW_FILORI,DTW->DTW_VIAGEM,,.T.)
EndIf

If nOpcx == 2 .And. Empty(DTW->DTW_VIAGEM)
	lContinua := .F.
EndIf

If lContinua
	//-- Configura variaveis da Enchoice
	RegToMemory(cAlias,lEsporad)
	If lEsporad
		//-- Atribui para as variaveis de memoria os mesmos valores do registro posicionado
		For nCount := 1 To Len(aEsporad)
			&(aEsporad[nCount,1]) := aEsporad[nCount,2]
		Next nCount

		cSequen := Soma1(M->DTW_SEQUEN)

		While !TMA350VEsp(M->DTW_FILORI,M->DTW_VIAGEM,cSequen) 
			cSequen := Soma1(cSequen)
		EndDo

		M->DTW_SEQUEN	:= cSequen
		M->DTW_STATUS 	:= StrZero(1,Len(DTW->DTW_STATUS)) //-- Em aberto
		M->DTW_CATOPE 	:= StrZero(2,Len(DTW->DTW_CATOPE)) //-- Eventual
		M->DTW_ATIVID 	:= CriaVar("DTW_ATIVID")
		M->DTW_DATINI	:= CriaVar("DTW_DATINI")
		M->DTW_HORINI	:= CriaVar("DTW_HORINI")
		M->DTW_DATREA	:= CriaVar("DTW_DATREA")
		M->DTW_HORREA	:= CriaVar("DTW_HORREA")
	EndIf

	If ExistBlock("TM350INI")
		ExecBlock("TM350INI",.F.,.F.,{nOpcx})
	EndIf

	//-- Inicializa Teclas de Atalhos
	AAdd(aSetKey, { VK_F4 ,  bVerViagem } )
	TmsKeyOn(aSetKey)

	//-- Calcula as dimensoes dos objetos
	aSize  := MsAdvSize( .T. )

	AAdd( aObjects, { 100, 100,.T.,.T. } )

	aInfo  := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
	aPosObj:= MsObjSize( aInfo, aObjects,.T. )

	DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
		//-- Monta a Enchoice
		SetEnch("")
		oEnch := MsMGet():New( cAlias, nReg, Iif(lEsporad,3,nOpcx),,,,, aPosObj[1], aAltera, 3, , , , , ,.T. )

	ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{||nOpca:=1,if(Obrigatorio(aGets,aTela).And.A350TudOk(nOpcx,lEsporad),oDlgEsp:End(),nOpca := 0)},{||oDlgEsp:End()},, aButtons ) 	


	//-- Finaliza Teclas de Atalhos
	TmsKeyOff(aSetKey)

	If	nOpca == 1 .And. (nOpcx == 3 .Or. lEsporad)
		Begin Transaction
			If(nOpcao == 1)
				TMSA350COp(DTW->DTW_FILORI,DTW->DTW_VIAGEM,DTW->DTW_SEQUEN)
			EndIf
			//-- Se o Parametro MV_CONTVEI estiver desabilitado e o parametro MV_KMVEIOP estiver habilitado,
			//-- a Operacao de Chegada de Viagem, Saida de Viagem, Retorno de Aeroporto e Retorno de Porto, sera' apontada manualmente
			If !lContVei .And. lKmObrig .And. lMostra .And. !Empty(M->DTW_DATREA) .And. (M->DTW_ATIVID == cAtivChg .Or. M->DTW_ATIVID == cAtivSai .Or. M->DTW_ATIVID == cAtivRta .Or. M->DTW_ATIVID == cAtivRtp )
				lRet := TMSA350Km(M->DTW_FILORI,M->DTW_VIAGEM,lSaida,lKmObrig,M->DTW_DATREA,M->DTW_HORREA)
			EndIf

			//-- Se nao encontrou Atividade de Chegada/Saida 'Prevista' com status 'Em Aberto' no DTW,
			//-- grava operacao de chegada/Saida 'Eventual'
			cFilAti:= M->DTW_FILATI

			If lRet .And. lEventual
				TM350Event(DTW->DTW_FILORI,DTW->DTW_VIAGEM,@cFilAti)
				If Empty(cFilAti)
					cFilAti:= M->DTW_FILATI
				EndIf
			EndIf

			If lRet .And. lEsporad
				RecLock('DTW',.T.)
				For nCntFor := 1 To DTW->( FCount() )
					If FieldName( nCntFor ) == 'DTW_FILIAL'
						FieldPut( nCntFor, xFilial('DTW') )
					Else
						FieldPut( nCntFor, M->&( Eval( {|x| FieldName(x) },nCntFor ) ) )
					EndIf
				Next
				DTW->( MsUnLock() )
			EndIf

			If lRet .And. (nOpcx == 3 .Or. (lEsporad .And. !Empty(M->DTW_DATREA)))
				lRet := TMSA350Grv(nOpcx, cFilOri, cViagem,,,,,,, lEventual) 
				//-- Cancela as operacoes anteriores em aberto.
				If lRet .And. lCancelaDTW
					TMSA350COp(cFilOri,cViagem,M->DTW_SEQUEN)
				EndIf
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³REALIZA A INTEGRACAO COM OPERADORAS DE FROTA³
			//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
			//³Quando o controle de veiculos NAO estiver   ³
			//³ativo, a abertura do controle de viagem com ³
			//³a Operadora de Frotas ira ocorrer no momento³
			//³do apontamento da Operacao de Saida de via_ ³
			//³gem. Quando o controle de veiculos estiver  ³
			//³ativo, a abertura do controle de viagem sera³
			//³realizada atraves do fechamento da viagem.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//operacoes repom para saida de viagem
			If lRet .And. !lContVei .And. lTMSOPdg .And. (M->DTW_ATIVID == cAtivSai .And. cFilAti == M->DTW_FILORI)
				DTR->(DbSetOrder(1))
				If DTR->(MsSeek(xFilial('DTR')+ M->(DTW_FILORI+DTW_VIAGEM))) .And. !Empty(DTR->DTR_CODOPE)
					lFrotaProp := Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI,'DA3_FROVEI') == '1'
					If lFrotaProp .Or. DTR->DTR_CODOPE == '02' 
						CursorWait()
						MsgRun( STR0031,; //-- "Emissao do Controle de Viagem na Operadora"
						STR0030,; //-- 'Aguarde...'
						{|| lRet := TMA310Oper( DTR->DTR_CODOPE, M->DTW_FILORI, M->DTW_VIAGEM, @aMsgErr, nOpcx, DTR->DTR_CODVEI )} )
						CursorArrow()
						If !lRet .And. !Empty( aMsgErr )
							TmsMsgErr( aMsgErr )
							//-- Exclui ou atualiza os registros de entradas e saidas de veiculo.
							DUV->( DbSetOrder(1) )
							If M->DTW_ATIVID == cAtivSai // Saida de Viagem
								DUV->( MsSeek( cSeek := xFilial("DUV")+M->DTW_FILORI + M->DTW_VIAGEM ) )
								Do While !DUV->(Eof()) .And. DUV->( DUV_FILIAL + DUV->DUV_FILORI + DUV->DUV_VIAGEM ) == cSeek
									RecLock("DUV", .F.)
									DUV->(dbDelete())
									DUV->(MsUnLock())
									DUV->(dbSkip())
								EndDo
							ElseIf M->DTW_ATIVID == cAtivChg // Chegada de Viagem
								DUV->( MsSeek( cSeek := xFilial("DUV") + M->DTW_FILORI + DTW->DTW_VIAGEM ) )
								Do While !DUV->( Eof() ) .And. DUV->( DUV_FILIAL + DUV->DUV_FILORI + DUV->DUV_VIAGEM ) == cSeek
									If DUV->DUV_FILENT == cFilAnt
										RecLock("DUV", .F.)
										DUV->DUV_FILENT := CriaVar("DUV_FILENT", .F.)
										DUV->(MsUnLock())
									EndIf
									DUV->(dbSkip())
								EndDo
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf

			//Utilizando o Parametro para encerrar a Repom na Operacao de Ocorrencia
			//operacoes repom para apontamento de chegada da viagem
			If lRet .And. !lEncRepom // Encerramento da Repom é pela Operacoes de Ocorrencia
				DTQ->(DbSetOrder(2))
				DTQ->(MsSeek(xFilial("DTQ")+cFilOri+cViagem))
				If lRet .And. !lContVei .And. lTMSOPdg .And. (M->DTW_ATIVID == cAtivChg .And. cFilAti == DTQ->DTQ_FILDES)
					DTR->(DbSetOrder(1))
					If DTR->(MsSeek(xFilial('DTR')+ M->(DTW_FILORI+DTW_VIAGEM))) .And. DTR->DTR_CODOPE == '01'
						lFrotaProp := Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI,'DA3_FROVEI') == '1'
						CursorWait()
						MsgRun( If( !lFrotaProp,STR0036, STR0037 ) ,; //-- 'Quitacao do Contrato junto a Operadora de Frotas...' ## 'Baixa da Viagem junto a Operadora de Frotas...'
						STR0030,; //-- 'Aguarde...'
						{|| lRet := TMA340Oper( DTR->DTR_CODOPE, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, @aMsgErr, lFrotaProp, nOpcx )} )
						CursorArrow()
						If !lRet .And. !Empty( aMsgErr )
							TmsMsgErr( aMsgErr )
						EndIf
					EndIf
				EndIf
			EndIf
            /*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inicia integração com OpenTech, caso esteja habilitado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/
			//Iniciar Viagem
			If lRet .And. lIntOpt .And. lSaida
				TMSOPTCH(8 , cFilOri , cViagem )
			EndIF
			
			//Concluir Viagem
			If lRet .And. lIntOpt .And. lChega
				If cSerTMS == STRZERO(2, Len(DTW->DTW_SERTMS) )
					//Se for viagem de transporte verifica se todos os documentos serão descarregados na filial de chegada.
					//Caso sim, finaliza a viagem
					//Se não, retira os documentos da viagem e a deixa em aberto no OpenSil
					lFinaliza := TM350VerDc(cFilOri , cViagem , cFilAtiv)
					If !lFinaliza
						//Se não for finalizar a viagem, cancela os documentos da viagem no OpenSil
						//Para no proximo fechamento da viagem, incluir somente os documentos que continuaram na viagem
						TMOptCanDc( , cFilOri , cViagem )
					EndIf
				EndIf
				
				If lFinaliza
					//Finaliza a viagem no sistema OpenSil, via WebService
					TMSOPTCH(6 , cFilOri , cViagem )
				EndIf
			EndIf
			
			If !lRet
				DisarmTransaction()
			EndIf
		End Transaction
	EndIf
	RestArea( aAreaDTW )

	MsUnLockAll()

	//-- Atualiza o Status dos Documentos de Redespacho
	If nOpcx == 3
		TMSA350Sta( cFilOri, cViagem)
	EndIf

	If lTM350MNT
		ExecBlock("TM350MNT",.F.,.F.,{lRet, nOPcx, DTW->DTW_ATIVID, DTW->DTW_SERTMS, cFilOri, cViagem})
	EndIf

EndIf

Altera := lRestAlter

Return( nOpca )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA350Leg³ Autor ³ Alex Egydio           ³ Data ³28.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda do status das operacoes de transporte      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA350Leg()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -> Texto da legenda.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA350Leg( cTxtLeg )
Local aStatus := {	{ 'BR_VERDE'    , STR0010 },;		//'Em Aberto'
					{ 'BR_VERMELHO' , STR0013 },;		//'Encerrado'
					{ 'BR_PRETO'    , STR0011 }}		//'Cancelado'

Default cTxtLeg := STR0012

BrwLegenda( cCadastro, cTxtLeg , aStatus )			//'Status'

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA350Grv³ Autor ³Robson Alves           ³ Data ³24.09.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua gravacao dos apontamentos das operacoes             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA350Grv(ExpC1,ExpC2,ExpC3,ExpD1,ExpC4)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao Selecionada                                  ³±±
±±³          ³ ExpC1 = Filial da viagem.                                  ³±±
±±³          ³ ExpC2 = Codigo da viagem.                                  ³±±
±±³          ³ ExpC3 = Atividade.                                         ³±±
±±³          ³ ExpD1 = Data Inicio.                                       ³±±
±±³          ³ ExpC4 = Hora Inicio.                                       ³±±
±±³          ³ ExpD2 = Data Realizado.                                    ³±±
±±³          ³ ExpC5 = Hora Realizado.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA350Grv(nOpcx, cFilOri, cViagem, cAtividade, dDatIni, cHorIni, dDatRea, cHorRea, lRecursivo, lEvent , cIdMPos )

Local lRet      := .T.
Local cAtivChg  := SuperGetMV('MV_ATIVCHG',,'') //-- Atividade de Chegada de Viagem
Local cAtivSai  := SuperGetMV('MV_ATIVSAI',,'') //-- Atividade de Saida de Viagem
Local cAtivDca  := SuperGetMV('MV_ATIVDCA',,'') //-- Atividade de Descarregamento
Local cAtivRDP  := SuperGetMv('MV_ATIVRDP',,'') //-- Atividade de Saida para retirada do Reboque
Local cAtivRTP  := SuperGetMv('MV_ATIVRTP',,'') //-- Atividade de Retorno do Porto
Local cAtivDES  := SuperGetMv('MV_ATIVDES',,'') //-- Atividade de Descanso do Motorista
Local cAtivREF  := SuperGetMv('MV_ATIVREF',,'') //-- Atividade de Refeição do Motorista
Local lContVei  := SuperGetMV('MV_CONTVEI',,.T.)//-- Controla Motoristas / Veiculos ?
Local bCampo    := {|x| FieldName(x) }
Local nCntFor   := 0
Local cSeek     := ""
Local cSeekDT6  := ""
Local cAliasQry := ""
Local cQuery    := ""
Local aDocImp   := {}
Local cFilAtu   := cFilAnt
Local cFilAli   := ""
Local lDestAli  := .F.
Local lDocBlq   := .F. //-- Obtem os Documentos Nao Bloqueados.
Local aDoc      := {}
Local lAchouDUD := .F.
Local nA        := 0
Local cStatus   := "'" + StrZero(4,Len(DUD->DUD_STATUS)) + "','" + StrZero(9,Len(DUD->DUD_STATUS)) + "'"
Local lExisDFV  := AliasIndic('DFV')
Local lAptJor   := SuperGetMv("MV_CONTJOR",,.F.) .And. AliasInDic('DEW') //-- Apontamento da jornada de trabalho do motorista  
Local cUltSeq   := DTW->(DTW_SEQUEN)

//-- Integração MNT
Local lMntTms   := (GetMV('MV_NGMNTMS',,'N') == 'S') //Ativa integracao TMS X MNT
Local cAtivIsp  := ( SuperGetMv('MV_ATIVISP',,'')) 
Local cCodBem   := ""
Local nCntBem   := 0
Local cBemRb1   := ""
Local nCntRb1   := 0
Local cBemRb2   := ""
Local nCntRb2   := 0
Local dData     := CToD("")
Local cHora     := ""
Local dDatOdo   := Nil
Local cHorOdo   := Nil
Local aFolder   := {}
Local cSerIsp   := (SuperGetMV('MV_SERISP',,'' ))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacoes se o a versao usada é igual ou superior ³
//³que versão 10 Release 11.5                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lR5        := GetRpoRelease() >= "R5" // Indica se o release e 11.5
Local nVersao    := Val(GetVersao(.F.))     // Indica a versao do Protheus
Local lExeIntMnt := ((nVersao == 11 .And. lR5) .Or. nVersao > 11) //-- Verificação de Release .5 do Protheus 11
Local lIDMPos    := DTW->(FieldPos('DTW_IDMPOS')) > 0
Local cIteDTR    := ""
Local cCodMot    := ""
//-- unitizador
Local cSeekDIZ		:= ""
Local aUnitVgm		:= {}
Local cFilOriDIZ	:= ""
Local cViagemDIZ	:= ""
Local cTRUNITI		:= SuperGetMv("MV_TRUNITI",,.F.) // (0 = Chegada, 1 = encerramento da viagem ; 2=manual)
Local nUnitiz       := 1
Local lExistDiz		:= AliasInDic('DIZ')
//---
// Integracao Venture x Conferencia de Volumes
Local lINTVENT	:= SuperGetMv( "MV_INTVENT" , .F. , .F.,  ) .AND. AliasIndic("DDR")	// Habilita a integração das etiquetas geradas com o PACK LOCATOR
Local lTMSCDES	:= SuperGetMv( "MV_TMSCDES" , .F. , .F.,  ) .AND. AliasIndic("DDR")	// Indica a obrigatoriedade ( .T. ) da conferência das etiquetas no descarregamento da viagem.
Local lChegFil	:= .F.
Local lIntegVent	:= .F. //Variavel que indica se chamará ou não a função IntegDef.
Local aEtiqStat	:= {}
Local lGravar		:= .T.
Local lEstorno  := .F.

Default lRecursivo := .F.
Default lEvent     := .F. //--Chegada Eventual

lCarreg350 := Nil //Limpa variável de carragemento

//Verifica se a Conferencia com o Pack Locator esta ligada pra viagem
DbSelectArea("DTQ")
DbSetOrder(2)
If MsSeek(xFilial("DTQ") + cFilOri + cViagem,.f.)

	If lINTVENT .AND. DTQ->(FieldPos("DTQ_CNFCOL"))>0
	
		If DTQ->DTQ_CNFCOL == "0"
			lINTVENT := .F.
		EndIf
		
	EndIf
	
EndIf

If !Empty(cAtividade)
	RegToMemory("DTW", .F.)
EndIf

If lRet .And. lTM350VLD
	lRet := ExecBlock('TM350VLD',.F.,.F.,{cFilOri, cViagem, nOpcx})
	If	ValType(lRet) <> 'L'
		lRet := .T.
	EndIf
EndIf

If lRet
	If nOpcx == 3 .Or. nOpcx == 6 //-- Apontamento ou Apontamento esporádico

		DEFAULT cAtividade	:= M->DTW_ATIVID
		DEFAULT dDatIni		:= M->DTW_DATINI
		DEFAULT cHorIni		:= M->DTW_HORINI
		DEFAULT dDatRea		:= M->DTW_DATREA
		DEFAULT cHorRea		:= M->DTW_HORREA




		If lIDMPos
			DEFAULT cIdMPos	:= M->DTW_IDMPOS
		EndIf

		If cAtividade == cAtivSai

			If lRet
				// Se for viagem de entrega, verifica se existe algum documento de reentrega nao impresso
				DTQ->(DbSetOrder(2))
				If DTQ->(MsSeek(xFilial('DTQ')+cFilOri+cViagem)) .And. DTQ->DTQ_SERTMS == StrZero(3,Len(DTQ->DTQ_SERTMS))
					aDocImp := {}
					cAliasQry := GetNextAlias()
					cQuery := "SELECT DUD_FILDOC, DUD_DOC, DUD_SERIE "
					cQuery += " FROM " + RetSqlName("DUD") + " DUD "
					cQuery += "WHERE DUD_FILIAL = '" + xFilial("DUD")  + "' "
					cQuery += "  AND DUD_FILORI = '" + DTQ->DTQ_FILORI + "' "
					cQuery += "  AND DUD_VIAGEM = '" + DTQ->DTQ_VIAGEM + "' "
					cQuery += "  AND DUD.D_E_L_E_T_ = ' '"
					cQuery += "  AND EXISTS (SELECT 1 FROM " + RetSqlName("DT6") + " DT6 " // Alterado para usar subquery para reduzir tempo de exec.
					cQuery += "WHERE DT6_FILIAL = '" + xFilial("DT6") + "' "
					cQuery += "  AND DT6_FILDCO = DUD_FILDOC "
					cQuery += "  AND DT6_DOCDCO = DUD_DOC "
					cQuery += "  AND DT6_SERDCO = DUD_SERIE "
					cQuery += "  AND DT6_DOCTMS IN ('7','D') "
					cQuery += "  AND DT6_FIMP   = '" + StrZero(0,Len(DT6->DT6_FIMP)) + "' "
					cQuery += "  AND DT6.D_E_L_E_T_ = ' ')"
					cQuery := ChangeQuery(cQuery)
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
					While (cAliasQry)->(!Eof())
						AAdd(aDocImp,{ STR0016 + ": " +(cAliasQry)->DUD_FILDOC+"/"+(cAliasQry)->DUD_DOC+"/"+(cAliasQry)->DUD_SERIE+STR0023 ,,}) //"Conhecimento: "###" nao foi impresso."
						(cAliasQry)->(DbSkip())
					EndDo
					(cAliasQry)->(DbCloseArea())
					DbSelectArea("DTW")
					If Len(aDocImp) > 0
						TmsMsgErr(aDocImp)
						lRet := .F.
					EndIf
				EndIf
			EndIf

			If lRet
				TMSStatVei(cFilOri,cViagem,nOpcx,cAtividade)
			EndIf
		EndIf

		If lRet
			If !Empty( dDatRea ) .And. !Empty( cHorRea )
				If	cAtividade == cAtivChg .Or. cAtividade == cAtivSai .Or. cAtividade == cAtivDca
					//-- Verifica se a atividade da chegada de viagem eh alianca.
					If	cAtividade == cAtivChg
						cFilAli := Posicione("DVL",1,xFilial("DVL")+M->DTW_FILATI,"DVL_FILALI")
						If !Empty(cFilAli) .And. TmsAlianca()
							cFilAtu  := cFilAli
							lDestAli := .T.
						EndIf
						TMSStatVei(cFilOri,cViagem,nOpcx,cAtividade)
											
					EndIf
					
					// Viagem de Transporte / Transferencia
					If DTQ->DTQ_SERTMS == StrZero(2,Len(DTQ->DTQ_SERTMS)) .AND. !lEvent
						If !lINTVENT .Or. !lTMSCDES .Or. (cAtividade != cAtivChg)
							lRet := TMSMovViag(cFilOri,cViagem,cAtividade,,,,,cFilAtu,lDestAli)
						Else
							lChegFil := .T.  // Venture - Indica Chegada Filial
						EndIf
					Else
						lRet := TMSMovViag(cFilOri,cViagem,cAtividade,,,,,cFilAtu,lDestAli)
					EndIf

				EndIf

				M->DTW_STATUS := StrZero(2, Len(DTW->DTW_STATUS))
			EndIf
		EndIf

		// Envia Mensagem de apontamento de Operação 
		If lINTVENT
			If IsInCallStack("FWUMessage") .OR. IsInCallStack("FWFormEai")
				//-- Dentro De Transação Chama Adapter + função IntegDef abaixo para envio de mensagem unica
				StartJob( "A350JbIntg" , GetEnvServer() , .T. , cEmpAnt, cFilAnt,.T.,DTW->DTW_FILORI,DTW->DTW_VIAGEM,DTW->DTW_SEQUEN,.F.)
			Else
				FwIntegDef("TMSA350",,,,"TMSA350") // Chama Adapter + função IntegDef abaixo para envio de mensagem unica
			EndIf
		EndIf
		
		//Verifica se existem outras viagens em aberto para o motorista.
		//Caso exista apresenta help informando as viagens em aberto
		//pois a rotina de apontamente de jornada, nao permite lancamento retroativo.
		If lRet .And. lAptJor .And. cAtividade == cAtivSai
			aVgApAbert := TM350VgApA(cFilOri, cViagem)
			if !Empty(aVgApAbert)
			   for nCntFor := 1 to len(aVgApAbert)
			      cVgApAberto := aVgApAbert[nCntFor]+ Chr(13) + Chr(10)
			   Next nCntFor
			   Help('',1,'TMSA35038',,cVgApAberto,5,0) 
			   lRet := .F.				
			EndIf			
		EndIf

		//--O tratamento abaixo aplica-se somente quando o apontamento
		//--da operacao nao se tratar da categoria "Eventual".
		//--O tratamento para operacoes da categoria "Eventual" eh realizado
		//--atraves da funcao "TM350Event()"
		If !lEvent
			If lRet
				M->DTW_ATIVID := cAtividade
				M->DTW_DATINI := dDatIni
				M->DTW_HORINI := cHorIni
				M->DTW_DATREA := dDatRea
				M->DTW_HORREA := cHorRea

				If !lDestAli //-- Atividade na filial destino parceiro (alianca).
					M->DTW_FILATI := cFilAnt
				EndIf

				If DTW->(FieldPos('DTW_FILATU')) > 0
					M->DTW_FILATU := M->DTW_FILATI
				EndIf

				If lIDMPos
					M->DTW_IDMPOS := cIDMPos
				EndIf

				RecLock('DTW',.F.)
				For nCntFor := 1 To DTW->( FCount() )
					If FieldName( nCntFor ) == 'DTW_FILIAL'
						FieldPut( nCntFor, xFilial('DTW') )
					Else
						FieldPut( nCntFor, M->&( Eval( bCampo,nCntFor ) ) )
					EndIf
				Next

				DTW->( MsUnLock() )

				//-- Apontamento das ocorrencias informativas para doc. de redespacho.
				If lExisDFV .And. cAtivChg == cAtividade .And. DTQ->DTQ_SERTMS == "3" .And. DTQ->DTQ_TIPVIA == "5"
					lRet:= TMSA350Red(nOpcx)
					If !lRet
						DisarmTransaction()
					EndIf
				EndIf

				If lChegFil .And. lINTVENT .And. FindFunction('IntSolConf')
					// Se for viagem de TRANSPORTE
					DTQ->(DbSetOrder(2))
					If DTQ->(MsSeek(xFilial('DTQ')+cFilOri+cViagem)) .And. DTQ->DTQ_SERTMS == StrZero(2,Len(DTQ->DTQ_SERTMS))
						// Altera o Status da Viagem para Chegada em Filial
						RecLock("DTQ", .F.)
		
						If DTQ->DTQ_STATUS != '3'
							DTQ->DTQ_STATUS := StrZero( 4, Len( DTQ->DTQ_STATUS ) ) //-- Chegada em Filial 
						EndIf
		
						DTQ->DTQ_FILATU := cFilAtu
						DTQ->(MsUnLock())
					EndIf
				
					lCarreg350 := .F.
					lEstorno 	:= .F.
					//Solicitar Descarregamento vindo da Chegada da Viagem em Filial (TMSA350).
					IntSolConf("D",cFilOri,cViagem, IntDtaRec(cFilOri,cViagem,"SD",.F.,lEstorno) ,lEstorno)	
					
				EndIf

			EndIf

			//-- Atividade de Saida para retirada do Reboque
			If M->DTW_ATIVID == cAtivRDP
				DF7->(DbSetOrder(2)) //DF7_FILIAL+DF7_FILORI+DF7_VIAGEM
				If DF7->(MsSeek(xFilial('DF7') + M->(DTW_FILORI+DTW_VIAGEM)))
					RecLock('DF7',.F.)
					DF7->DF7_STATUS := StrZero(2,Len(DF7->DF7_STATUS))
					MsUnLock()
					If !Empty(DF7->DF7_FILDTR) .And. !Empty(DF7->DF7_VGEDTR)
						DTW->(DbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
						If DTW->(MsSeek(xFilial('DTW') + DF7->(DF7_FILDTR+DF7_VGEDTR) + cAtivSai))
							If !lRecursivo
								TMSA350Grv(3, DF7->DF7_FILDTR, DF7->DF7_VGEDTR, cAtivSai, dDatIni, cHorIni, dDataBase, StrTran(Left(Time(),5),":",""), .T.)
							EndIf
						EndIf
					EndIf
				EndIf
				//-- Atualizar status do 2o.cavalo para em viagem.
				TMSStatVei(cFilOri,cViagem,nOpcx,cAtivSai,1)
			EndIf
			//-- Atividade de Saida de Viagem
			If M->DTW_ATIVID == cAtivSai
				DF7->(DbSetOrder(3)) //DF7_FILIAL+DF7_FILDTR+DF7_VGEDTR+DF7_CODVEI
				If DF7->(MsSeek(xFilial('DF7') + M->(DTW_FILORI+DTW_VIAGEM)))
					DTW->(DbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
					If DTW->(MsSeek(xFilial('DTW') + DF7->(DF7_FILORI+DF7_VIAGEM) + cAtivRDP))
						If !lRecursivo
							TMSA350Grv(3, DF7->DF7_FILORI, DF7->DF7_VIAGEM, cAtivRDP, dDatIni, cHorIni, dDataBase, StrTran(Left(Time(),5),":",""), .T.)
						EndIf
					EndIf
				EndIf
			EndIf
			//-- Atividade de Retorno do Porto
			If M->DTW_ATIVID == cAtivRTP
				DF7->(DbSetOrder(3))  //DF7_FILIAL+DF7_FILDTR+DF7_VGEDTR+DF7_CODVEI
				If DF7->(MsSeek(xFilial('DF7') + M->(DTW_FILORI+DTW_VIAGEM)))
					DTW->(DbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
					If DTW->(MsSeek(xFilial('DTW') + DF7->(DF7_FILORI+DF7_VIAGEM) + cAtivChg))
						If !lRecursivo
							TMSA350Grv(3, DF7->DF7_FILORI, DF7->DF7_VIAGEM, cAtivChg, dDatIni, cHorIni, dDataBase, StrTran(Left(Time(),5),":",""), .T.)
						EndIf
					EndIf
				EndIf
				//-- Atualizar status do 1o.cavalo para em filial.
				TMSStatVei(cFilOri,cViagem,nOpcx,cAtivChg,1)
			EndIf
			//-- Atividade de Chegada de Viagem
			If M->DTW_ATIVID == cAtivChg
				DF7->(DbSetOrder(2)) //DF7_FILIAL+DF7_FILORI+DF7_VIAGEM
				If DF7->(MsSeek(xFilial('DF7') + M->(DTW_FILORI+DTW_VIAGEM)))
					If !Empty(DF7->DF7_FILDTR) .And. !Empty(DF7->DF7_VGEDTR)
						DTW->(DbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
						If DTW->(MsSeek(xFilial('DTW') + DF7->(DF7_FILDTR+DF7_VGEDTR) + cAtivRTP))
							If !lRecursivo
								TMSA350Grv(3, DF7->DF7_FILDTR, DF7->DF7_VGEDTR, cAtivRTP, dDatIni, cHorIni, dDataBase, StrTran(Left(Time(),5),":",""), .T.)
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
			//-- Atividade da Inspecao de Veiculos
			If lMntTms
				If M->DTW_ATIVID == cAtivIsp
					lRet := TMSIntMnt( "1", cSerIsp, M->DTW_FILORI, M->DTW_VIAGEM, , ,@aFolder)
					If lRet
						TmsMntGrOs( "1",cSerIsp, @aFolder )
					Else
						DisarmTransaction()
					EndIf
				EndIf
			EndIf
			If lAptJor .And. lRet
				If M->DTW_ATIVID == cAtivREF .Or. M->DTW_ATIVID == cAtivDES .Or. M->DTW_ATIVID == cAtivChg .Or. M->DTW_ATIVID == cAtivSai
					//-- Apontamento do motorista
					TMSA350Apt(cFilOri, cViagem, nOpcx, M->DTW_ATIVID, dDatIni, cHorIni, dDatRea, cHorRea )

				ElseIf M->DTW_ATIVID == cAtivDca //-- Descarregamento
					//-- Atualiza tempo de espera da jornada de trabalho para o caso do tempo da jornada ter excedido.
					cIteDTR := Posicione('DTR',1,xFilial('DTR')+cFilOri+cViagem,'DTR_ITEM')
					cCodMot := Posicione('DUP',1,xFilial('DUP')+cFilOri+cViagem+cIteDTR,'DUP_CODMOT')
					AO35AtuSal( cCodMot, dDatIni )
				EndIf
			EndIf

		EndIf
		If Empty( dDatRea ) .And. Empty( cHorRea )
			// Nao chama novamente a tela de inclusao.
			MBRCHGLoop()
		EndIf

	ElseIf nOpcx == 5 //-- Estorno
	
		lCarreg350 := .T.

		DEFAULT cAtividade := DTW->DTW_ATIVID
		DEFAULT dDatIni    := DTW->DTW_DATINI
		DEFAULT cHorIni    := DTW->DTW_HORINI
		DEFAULT dDatRea    := DTW->DTW_DATREA
		DEFAULT cHorRea    := DTW->DTW_HORREA
		
		// Envia Mensagem de estorno de apontamento de Operação 
		If  lINTVENT .AND. FindFunction("TMSI350")
		
			If IsInCallStack("FWUMessage") .OR. IsInCallStack("FWFormEai")
				//-- Dentro De Transação Chama Adapter + função IntegDef abaixo para envio de mensagem unica
				StartJob( "A350JbIntg" , GetEnvServer() , .T. , cEmpAnt, cFilAnt,.T.,DTW->DTW_FILORI,DTW->DTW_VIAGEM,DTW->DTW_SEQUEN,.T.)
			Else
				FwIntegDef("TMSA350",,,,"TMSA350") // Chama Adapter + função IntegDef abaixo para envio de mensagem unica
			EndIf

		EndIf

		//-- Exclui a operacao eventual
		If	DTW->DTW_FILATI == cFilAnt .And. DTW->DTW_CATOPE == StrZero(2,Len(DTW->DTW_CATOPE)) 

			//-- Deletar a operacao de Chegada de Viagem Eventual e a operacao de Saida de Viagem Eventual
			If cAtividade == cAtivChg 
				If Empty( aDoc )
					TMSVerMov( cFilOri, cViagem,,,, lDocBlq , @aDoc, .F. , .T. )
				EndIf

				DUD->(DbSetOrder(1)) //DUD_FILIAL+DUD_FILDOC+DUD_DOC+DUD_SERIE+DUD_FILORI+DUD_VIAGEM

				For nA := 1 To Len( aDoc )
					//-- Caso exista o Doc na filial atual.
					lAchouDUD := DUD->( MsSeek(xFilial("DUD") + aDoc[nA][1] + aDoc[nA][2] + aDoc[nA][3] + cFilAtu ) )

					If lAchouDUD .And. !Empty(DUD->DUD_VIAGEM) .And. (DUD->DUD_VIAGEM <> cViagem) .And. !(DUD->DUD_STATUS $ cStatus)
						Help("", 1,'TMSA35026',, DUD->(DUD_VIAGEM+" - "+DUD_FILDOC+"-"+DUD_DOC+"/"+DUD_SERIE)  ,4,1)// 'Ja existe outra Viagem registrada para esse Documento!'
						lRet := .F.
						Exit
					EndIf
				Next

				If lRet
					// Estorna movimento
					TMSMovViag( cFilOri, cViagem, cAtividade , , , 5 )
									
					RecLock('DTW',.F.)
					DTW->(DbDelete())
					MsUnLock()
					//-- Apaga no DTW a operacao de Saida de Viagem Eventual.
					DTW->(dbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
					If DTW->(MsSeek(cSeek := xFilial("DTW") + cFilOri + cViagem + cAtivSai + cFilAnt))
						//-- Varre o DTW para apagar a Saida de Viagem Eventual. Isto porque, ao estornar uma
						//-- Chegada de Viagem 'Eventual' na Filial Origem, o sistema tem que ignorar a
						//-- Saida de Viagem 'Prevista', e apagar somente a Saida de Viagem 'Eventual'
						Do While !DTW->(Eof()) .And. DTW->(DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI) == cSeek
							If ( DTW->DTW_CATOPE == StrZero(2,Len(DTW->DTW_CATOPE)) .And. DTW->(DTW_SEQUEN) > cUltSeq ) // Saida de viagem 'Eventual'
								RecLock('DTW',.F.)
								DTW->(DbDelete())
								MsUnLock()
							EndIf
							DTW->(dbSkip())
						EndDo
					EndIf
					TMSStatVei(cFilOri,cViagem,nOpcx,cAtividade)
				EndIf
			ElseIf cAtividade == cAtivSai

				RecLock('DTW',.F.)
				DTW->DTW_DATINI := Ctod('')
				DTW->DTW_HORINI := Space(Len(DTW->DTW_HORINI))
				DTW->DTW_DATREA := Ctod('')
				DTW->DTW_HORREA := Space(Len(DTW->DTW_HORREA))
				DTW->DTW_STATUS := StrZero(1, Len(DTW->DTW_STATUS))
				If lIDMPos
					DTW->DTW_IDMPOS := Space(Len(DTW->DTW_IDMPOS))
				EndIf
				MsUnLock()

				// Altera o Status da Viagem para Chegada em Filial
				DTQ->(DbSetOrder(1))
				DTQ->(MsSeek(xFilial('DTQ') + cViagem ))
				RecLock("DTQ", .F.)
				DTQ->DTQ_STATUS := StrZero( 4, Len( DTQ->DTQ_STATUS ) ) //-- Chegada em Filial 
				MsUnLock()

				//Altera o Status dos documentos que foram incluídos 
				DUD->(DbSetOrder(2))
				DUD->(MsSeek(xFilial('DUD') + cFilOri + cViagem ))
				While DUD->(!Bof()) .And. DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) ==  xFilial("DTW") + cFilOri + cViagem
					If ( DUD->DUD_DOCTRF == "1" )
						RecLock("DUD", .F.)
						DUD->DUD_STATUS := StrZero(3,Len(DUD->DUD_STATUS)) //-- Carregado
						MsUnLock()
						//Altera o Status da DT6 para documentos que foram incluídos
						DT6->(DbSetOrder(1))
						DT6->(MsSeek(xFilial('DT6') + DUD->DUD_FIlDOC + DUD->DUD_DOC + DUD->DUD_SERIE ))
						RecLock("DT6", .F.)
						DT6->DT6_STATUS := StrZero(2,Len(DT6->DT6_STATUS)) //-- Carregado
						MsUnLock()
					EndIf
					DUD->(dbSkip())
				EndDo
				TMSStatVei(cFilOri,cViagem,nOpcx,cAtividade)
			EndIf

		//-- Deixa a operacao prevista em aberto
		Else
			IF cAtividade == cAtivChg
				If Empty( aDoc )
					TMSVerMov( cFilOri, cViagem,,,, lDocBlq , @aDoc, .F. , .T. )
				EndIf

				DUD->( DbSetOrder(1) )

				For nA := 1 To Len( aDoc )
					//-- Caso exista o Doc na filial atual.
					lAchouDUD := DUD->( MsSeek(xFilial("DUD") + aDoc[nA][1] + aDoc[nA][2] + aDoc[nA][3] + cFilAtu ) )

					If lAchouDUD .And. !Empty(DUD->DUD_VIAGEM) .And. (DUD->DUD_VIAGEM <> cViagem) .And. !(DUD->DUD_STATUS $ cStatus)
						Help("", 1,'TMSA35026',, DUD->(DUD_VIAGEM+" - "+DUD_FILDOC+"-"+DUD_DOC+"/"+DUD_SERIE)  ,4,1)// 'Ja existe outra Viagem registrada para esse Documento!'
						lRet := .F.
						Exit
					EndIf
				Next
				If lRet
					TMSStatVei(cFilOri,cViagem,nOpcx,cAtividade)
				EndIf
			EndIf

			//-- Atividade de Descarregamento
			If cAtividade == cAtivDca .And. lINTVENT .And. lTMSCDES
				If FindFunction('TMSEtiqSta')
					aEtiqStat := TMSEtiqSta(/*cFILORI*/, /*cLOTNFC*/, /*FILDOC*/, /*DOC*/, /*SERIE*/, /*cNUMNFC*/, /*cSERNFC*/, /*cCODPRO*/, /*cCLIREM*/, /*cLOJREM*/, cFilOri, cViagem)

					//////////////////////////////////////////////////////////////////////////////////
					// No estorno da operação de DESCARREGAMENTO e havendo documentos onde o Status	//
					// de suas Etiquetas encontra-se como "Descarregado" ou "Falha Descarregamento",	// 
					// seu estorno sera impedido de ser processado nesse momento e será solicitado o	//
					// Processo de Carregamento desses documentos na respectiva Viagem.				//
					//////////////////////////////////////////////////////////////////////////////////
					If	(Ascan( aEtiqStat, { |x| x[ 01 ] == "B"} ) > 0) .Or.;
						(Ascan( aEtiqStat, { |x| x[ 01 ] == "C"} ) > 0)
						lGravar := .F.
						
						
						If FindFunction('IntSolConf')
							lEstorno 	:= .T.
							//Solicitar processo de Carregamento.
							IntSolConf("C",cFilOri,cViagem, IntDtaRec(cFilOri,cViagem,"SC",.F.,lEstorno) ,lEstorno)	
						EndIf
					EndIf
				EndIf
			EndIf

			If lRet .And. lGravar
				RecLock('DTW',.F.)
				DTW->DTW_DATINI := Ctod('')
				DTW->DTW_HORINI := Space(Len(DTW->DTW_HORINI))
				DTW->DTW_DATREA := Ctod('')
				DTW->DTW_HORREA := Space(Len(DTW->DTW_HORREA))
				DTW->DTW_STATUS := StrZero(1, Len(DTW->DTW_STATUS))
				If DTW->(FieldPos('DTW_FILATU')) > 0
					DTW->DTW_FILATU := DTW->DTW_FILORI
				EndIf
				If lIDMPos
					DTW->DTW_IDMPOS := Space(Len(DTW->DTW_IDMPOS))
				EndIf
				MsUnLock()

				If cAtividade == cAtivSai .Or. cAtividade == cAtivChg
					//-- Verifica se a atividade da chegada de viagem eh alianca.
					If	cAtividade == cAtivChg
						cFilAli := Posicione("DVL",1,xFilial("DVL")+DTW->DTW_FILATI,"DVL_FILALI")
						If !Empty(cFilAli)
							cFilAtu := cFilAli
						EndIf
					ElseIf cAtividade == cAtivSai
						TMSStatVei(cFilOri,cViagem,nOpcx,cAtividade)
					EndIf
					// Estorna movimento
					TMSMovViag( cFilOri, cViagem, cAtividade,,,5,,cFilAtu)
					//-- Estorno das ocorrencias informativas para doc. de redespacho.
					If lExisDFV .And. cAtivChg == cAtividade .And. DTQ->DTQ_SERTMS == "3" .And. DTQ->DTQ_TIPVIA == "5"
						lRet:= TMSA350Red(nOpcx)
						If !lRet
							DisarmTransaction()
						EndIf	
					EndIf
				EndIf
			EndIf
		EndIf

		If lRet .And. lGravar
			//-- Se o parametro MV_CONTVEI estiver desabilitado
			If !lContVei
				//-- Atualiza DUV (Registro de Entrada / Saida de Veiculos)
				DUV->(dbSetOrder(1))
				If cAtividade == cAtivSai// Saida de Viagem
					DUV->(MsSeek(cSeek := xFilial("DUV")+DTW->DTW_FILORI+DTW->DTW_VIAGEM))
					Do While !DUV->(Eof()) .And. DUV->(DUV_FILIAL+DUV->DUV_FILORI+DUV->DUV_VIAGEM) == cSeek
						If !Empty(DUV->DUV_FILSAI) .And. DUV->DUV_FILSAI == cFilAnt 
							If lMntTms
								cCodBem := Posicione("DA3",1,xFilial("DA3")+DUV->DUV_CODVEI,"DA3_CODBEM")		// Bem Dai
								If !Empty(cCodBem)
									nCntBem := Posicione("ST9",1,xFilial("ST9")+cCodBem,"T9_POSCONT")			// Contador Bem Pai
								EndIf
								If !Empty(DUV->DUV_CODRB1)
									cBemRb1 := Posicione("DA3",1,xFilial("DA3")+DUV->DUV_CODRB1,"DA3_CODBEM")	//Bem Filho1
									If !Empty(cBemRb1)
										nCntRb1 := Posicione("ST9",1,xFilial("ST9")+cBemRb1,"T9_POSCONT")		//Contador Bem Filho1
									EndIf
								EndIf
								If !Empty(DUV->DUV_CODRB2)
									cBemRb2 := Posicione("DA3",1,xFilial("DA3")+DUV->DUV_CODRB2,"DA3_CODBEM")	//Bem Filho2
									If !Empty(cBemRb2)
										nCntRb2 := Posicione("ST9",1,xFilial("ST9")+cBemRb2,"T9_POSCONT")		//Bem Filho2
									EndIf
								EndIf
								cHora := Left(DUV->DUV_HORSAI,2) + ":" + SubStr(DUV->DUV_HORSAI,3,2)			// Hora da Movimentação
								dData := DUV->DUV_DATSAI														// Data da Movimentação
								//-- Funcao para Desmontar a Estrutura - Integracao TMS X MNT (Manutencao de Ativos)
								If TMSAtuMnt(DUV->DUV_CODVEI,DUV->DUV_CODRB1,DUV->DUV_CODRB2,nCntBem,nCntRb1,nCntRb2,2,dData,cHora,.T.)
									RecLock("DUV", .F.)
									DUV->(dbDelete())
									DUV->(MsUnLock())
								Else
									DisarmTransaction()
								EndIf
							Else
								RecLock("DUV", .F.)
								DUV->(dbDelete())
								DUV->(MsUnLock())
							EndIf
						EndIf
						DUV->(dbSkip())
					EndDo
				ElseIf cAtividade == cAtivChg // Chegada de Viagem
					DUV->(dbSetOrder(1))
					DUV->(MsSeek(cSeek := xFilial("DUV")+DTW->DTW_FILORI+DTW->DTW_VIAGEM))
					// Atualiza DUV (Registro de Entrada / Saida de Veiculos)
					Do While !DUV->(Eof()) .And. DUV->(DUV_FILIAL+DUV->DUV_FILORI+DUV->DUV_VIAGEM) == cSeek
						If !Empty(DUV->DUV_FILENT)
							If lMntTms
								cCodBem := Posicione("DA3",1,xFilial("DA3")+DUV->DUV_CODVEI,"DA3_CODBEM")
								If !Empty(cCodBem)
									nCntBem := Posicione("ST9",1,xFilial("ST9")+cCodBem,"T9_POSCONT")
								EndIf
								If !Empty(DUV->DUV_CODRB1)
									cBemRb1 := Posicione("DA3",1,xFilial("DA3")+DUV->DUV_CODRB1,"DA3_CODBEM")
									If !Empty(cBemRb1)
										nCntRb1 := Posicione("ST9",1,xFilial("ST9")+cBemRb1,"T9_POSCONT")
									Endif
								EndIf
								If !Empty(DUV->DUV_CODRB2)
									cBemRb2 := Posicione("DA3",1,xFilial("DA3")+DUV->DUV_CODRB2,"DA3_CODBEM")
									If !Empty(cBemRb2)
										nCntRb2 := Posicione("ST9",1,xFilial("ST9")+cBemRb2,"T9_POSCONT")
									EndIf
								EndIf
								cHora := Left(DUV->DUV_HORENT,2) + ":" + SubStr(DUV->DUV_HORENT,3,2)
								dData := DUV->DUV_DATENT
								//-- Funcao para Montar a Estrutura - Integracao TMS X MNT (Manutencao de Ativos)
								If TMSAtuMnt(DUV->DUV_CODVEI,DUV->DUV_CODRB1,DUV->DUV_CODRB2,nCntBem,nCntRb1,nCntRb2,1,@dData,@cHora,.T.)
									RecLock("DUV", .F.)
									DUV->DUV_FILENT := CriaVar("DUV_FILENT", .F.)
									DUV->DUV_ODOENT := 0
									DUV->(MsUnLock())
								Else
									DisarmTransaction()
								EndIf
							Else
								RecLock("DUV", .F.)
								DUV->DUV_FILENT := CriaVar("DUV_FILENT", .F.)
								DUV->DUV_ODOENT := 0
								DUV->(MsUnLock())
							EndIf
						EndIf
						DUV->(dbSkip())
					EndDo
				EndIf
			EndIf
			//-- Atividade de Saida para retirada do Reboque
			If DTW->DTW_ATIVID == cAtivRDP
				DF7->(DbSetOrder(2)) //DF7_FILIAL+DF7_FILORI+DF7_VIAGEM
				If DF7->(MsSeek(xFilial('DF7') + DTW->(DTW_FILORI+DTW_VIAGEM)))
					RecLock('DF7',.F.)
					DF7->DF7_STATUS := StrZero(1,Len(DF7->DF7_STATUS))
					MsUnLock()

					If !Empty(DF7->DF7_FILDTR) .And. !Empty(DF7->DF7_VGEDTR)
						DTW->(DbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
						If DTW->(MsSeek(xFilial('DTW') + DF7->(DF7_FILDTR+DF7_VGEDTR) + cAtivSai))
							If !lRecursivo
								TMSA350Grv(5, DF7->DF7_FILDTR, DF7->DF7_VGEDTR, cAtivSai, dDatIni, cHorIni, dDataBase, StrTran(Left(Time(),5),":",""), .T.)
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
			//-- Atividade de Saida de Viagem
			If DTW->DTW_ATIVID == cAtivSai
				DF7->(DbSetOrder(3)) //DF7_FILIAL+DF7_FILDTR+DF7_VGEDTR+DF7_CODVEI
				If DF7->(MsSeek(xFilial('DF7') + DTW->(DTW_FILORI+DTW_VIAGEM)))
					DTW->(DbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
					If DTW->(MsSeek(xFilial('DTW') + DF7->(DF7_FILORI+DF7_VIAGEM) + cAtivRDP))
						If !lRecursivo
							TMSA350Grv(5, DF7->DF7_FILORI, DF7->DF7_VIAGEM, cAtivRDP, dDatIni, cHorIni, dDataBase, StrTran(Left(Time(),5),":",""), .T.)
						EndIf
					EndIf
				EndIf
			EndIf
			//-- Atividade de Retorno do Porto
			If DTW->DTW_ATIVID == cAtivRTP
				DF7->(DbSetOrder(3))  //DF7_FILIAL+DF7_FILDTR+DF7_VGEDTR+DF7_CODVEI
				If DF7->(MsSeek(xFilial('DF7') + DTW->(DTW_FILORI+DTW_VIAGEM)))
					DTW->(DbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
					If DTW->(MsSeek(xFilial('DTW') + DF7->(DF7_FILORI+DF7_VIAGEM) + cAtivChg))
						If !lRecursivo
							TMSA350Grv(5, DF7->DF7_FILORI, DF7->DF7_VIAGEM, cAtivChg, dDatIni, cHorIni, dDataBase, StrTran(Left(Time(),5),":",""), .T.)
						EndIf
					EndIf
				EndIf
			EndIf
			//-- Atividade de Chegada de Viagem
			If DTW->DTW_ATIVID == cAtivChg
				DF7->(DbSetOrder(2)) //DF7_FILIAL+DF7_FILORI+DF7_VIAGEM
				If DF7->(MsSeek(xFilial('DF7') + DTW->(DTW_FILORI+DTW_VIAGEM)))
					If !Empty(DF7->DF7_FILDTR) .And. !Empty(DF7->DF7_VGEDTR)
						DTW->(DbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
						If DTW->(MsSeek(xFilial('DTW') + DF7->(DF7_FILDTR+DF7_VGEDTR) + cAtivRTP))
							If !lRecursivo
								TMSA350Grv(5, DF7->DF7_FILDTR, DF7->DF7_VGEDTR, cAtivRTP, dDatIni, cHorIni, dDataBase, StrTran(Left(Time(),5),":",""), .T.)
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
			//-- Atividade da Inspecao de Veiculos
			If DTW->DTW_ATIVID == cAtivIsp
				If lExeIntMnt
					If lMntTms
						TmsMntEsOs('1',DTW->DTW_FILORI,DTW->DTW_VIAGEM)
					EndIf
				EndIf
			EndIf
			
			//Estorna apontamento do motorista 
			If lAptJor 
				If cAtividade == cAtivREF .Or.  cAtividade == cAtivDES .Or.  cAtividade == cAtivChg .Or.  cAtividade == cAtivSai
					//-- Apontamento do motorista
					TMSA350Apt(cFilOri, cViagem, nOpcx,  cAtividade, dDatIni, cHorIni, dDatRea, cHorRea )

				ElseIf cAtividade == cAtivDca //-- Descarregamento
					//-- Atualiza tempo de espera da jornada de trabalho para o caso do tempo da jornada ter excedido.
					cIteDTR := Posicione('DTR',1,xFilial('DTR')+cFilOri+cViagem,'DTR_ITEM')
					cCodMot := Posicione('DUP',1,xFilial('DUP')+cFilOri+cViagem+cIteDTR,'DUP_CODMOT')
					AO35AtuSal( cCodMot, dDatIni )
				EndIf
			EndIf
			
		EndIf
		
	EndIf
	

EndIf
If lRet .And. lTM350GRV
	lRet := ExecBlock('TM350GRV',.F.,.F.,{cFilOri, cViagem, nOpcx, cAtividade})
	If	ValType(lRet) <> 'L'
		lRet := .T.
	EndIf
EndIf

//-- Unitizador 
If lExistDiz   
	If lRet .AND. cAtivChg == DTW->DTW_ATIVID .AND. cTRUNITI == '0' //Chegada de Viagem
		
		DbSelectArea("DIZ")
		DIZ->( DbSetOrder(1) ) // DIZ_FILIAL + DIZ_FILORI + DIZ_VIAGEM + DIZ_CODUNI + DIZ_CODANA
		DIZ->( DbGoTop() )
		
		DbSelectArea("DCO")
		DCO->( DbSetOrder(1) ) // DCO_FILIAL+DCO_UNITIZ+DCO_CODANA
		DCO->( DbGoTop() )
		
		If DIZ->( DbSeek(cSeekDIZ := xFilial("DIZ") + DTW->(DTW_FILORI + DTW_VIAGEM)) )
			cFilOriDIZ := DIZ->DIZ_FILORI
			cViagemDIZ := DIZ->DIZ_VIAGEM
			
			While DIZ->( !Eof() ) .AND. DIZ->(DIZ_FILIAL + DIZ_FILORI + DIZ_VIAGEM) == cSeekDIZ
			
				DCO->( DbSeek(xFilial("DCO") + DIZ->(DIZ_CODUNI + DIZ_CODANA)) )				
			
				If	DCO->DCO_FILORI == cFilOriDIZ .AND. DCO->DCO_VIAGEM == cViagemDIZ .AND.;
					DCO->DCO_STATUS == "3" .AND. !Empty(DCO->DCO_DTFIM) .AND. !Empty(DCO->DCO_HRFIM)
					
					AAdd( aUnitVgm , {DCO->DCO_FILORI, DCO->DCO_VIAGEM, DCO->DCO_UNITIZ, DCO->DCO_CODANA} )
					
				EndIf
			
				DIZ->( DbSkip() )
			
			EndDo
		EndIf                        
		
		If nOpcx == 3 //chamada da tela do retorno do unitizador no apontamento de chegada de viagem
			Pergunte("TMB144",.F.)
			nUnitiz := mv_par04 
			If (Len(aUnitVgm) > 0  .OR. nUnitiz == 1) .AND. lRet .AND. cAtivChg == DTW->DTW_ATIVID
				If MsgYesNo(STR0046) // STR0046 "Deseja identificar quais Unitizadores retornaram de viagem?"  
				    If !Empty(cViagemDIZ)
						DIZ->( DbSetOrder(1) ) // DIZ_FILIAL + DIZ_FILORI + DIZ_VIAGEM + DIZ_CODUNI + DIZ_CODANA
						If DIZ->( DbSeek(xFilial("DIZ") + cFilOriDIZ + cViagemDIZ ))
							FWExecView(STR0047, 'TmsA149', 4, , { || .T. } )  //STR0047 "Retorno de Unitizadores"
						EndIf
					Else		                                                                                 
						FWExecView(STR0047, 'TmsA149', 3, , { || .T. } )  //STR0047 "Retorno de Unitizadores"
					EndIf		
				EndIf
			EndIf 
		Endif	
	
	EndIf
Endif
//---

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA350Est³ Autor ³ Alex Egydio           ³ Data ³20.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Estorno de operacoes                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA350Est()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA350Est( cAlias, nReg, nOpcx, lViagem )

Local aAreaDTW	  	:= DTW->( GetArea() )
Local cFilOri	  	:= DTW->DTW_FILORI
Local cViagem	  	:= DTW->DTW_VIAGEM
Local cAtividade  	:= DTW->DTW_ATIVID
Local cStatus	  	:= StrZero( 2, Len( DTW->DTW_STATUS ) )				//-- Somente operacoes encerradas serao estornadas
Local nOpca		  	:= 0
Local cAtivChg	  	:= GetMV('MV_ATIVCHG',,'') //-- Atividade de Chegada de Viagem
Local cAtivSai	  	:= GetMV('MV_ATIVSAI',,'') //-- Atividade de Saida de Viagem
Local cAtivDca	  	:= GetMV('MV_ATIVDCA',,'') //-- Atividade de Descarregamento
Local cAtivRta	  	:= GetMV('MV_ATIVRTA',,'') //-- Atividade de retorno do aeroporto
Local cAtivRtp	  	:= GetMV('MV_ATIVRTP',,'') //-- Atividade de Retorno do Porto
Local cAtivCHP    	:= GetMv('MV_ATIVCHP',,'') //-- Atividade de Chegada do reboque no destino
Local lContVei    	:= GetMV('MV_CONTVEI',,.T.)//-- Controla Motoristas / Veiculos ?
Local lEncerrada 	:= .T.
Local lVgeInter   	:= .F.
Local lTMSOPdg    	:= AliasInDic('DEG') .And. SuperGetMV('MV_TMSOPDG',,'0') == '2' //-- Integracao com Operadoras de Frota
Local aMsgErr     	:= {}
Local lEncRepom  	:= SuperGetMV('MV_ENREPOM',,"1") == '1'  //-- Encerra Repom pela Ocorrencia = 2 / Rotina de Encerramento = 1
Local nPCanOp     	:= SuperGetMv('MV_PCANOP',,1) // Opcoes para o cancelamento de operacoes de transportes.
Local lEventual   	:= .F.
Local lChgEvent   	:= .F.
Local lRet        	:= .T.
Local lFrotaProp	:= .F.
Local cFilDes		:= ""
Local cQuery		:= ""
Local cAliasQry		:= GetNextAlias()
Local lExistDiz		:= AliasInDic('DIZ') //unitizador
Local aEtiqStat	:= {}

// Integracao Venture x Conferencia de Volumes
Local lINTVENT	:= SuperGetMv( "MV_INTVENT" , .F. , .F.,  ) .AND. AliasIndic("DDR")	// Habilita a integração das etiquetas geradas com o PACK LOCATOR
Local lTMSCDES	:= SuperGetMv( "MV_TMSCDES" , .F. , .F.,  ) .AND. AliasIndic("DDR")	// Indica a obrigatoriedade ( .T. ) da conferência das etiquetas no descarregamento da viagem.

If ValType(lViagem) == "L"
	lVgeInter := lViagem
EndIf

nOpcx := aRotina[ nOpcx, 4 ]

If Empty(DTW->DTW_VIAGEM)
	Help("",1,"TMSA35033") //"Não existem registros para efetuar o apontamento/estorno das operacoes."
	RestArea( aAreaDTW )
	MsUnLockAll()
	Return( .F. )
EndIf	

/* Verifica se o registro n„o est  em uso por outra esta‡„o. */
If !SoftLock("DTW")
	Return( Nil )
EndIf

/* Verifica se o registro n„o est  em uso por outra esta‡„o. */
DTQ->(DbSetOrder(2)) //DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM+DTQ_ROTA
If DTQ->(MsSeek(xFilial('DTQ')+cFilOri+cViagem))
	If !SoftLock("DTQ")
		RestArea( aAreaDTW )
		Return( Nil )
	EndIf
EndIf

//Verifica se a Conferencia com o Pack Locator esta ligada pra viagem
If lINTVENT .AND. DTQ->(FieldPos("DTQ_CNFCOL"))>0

	If DTQ->DTQ_CNFCOL == "0"
		lINTVENT := .F.
	EndIf
	
EndIf

If DTW->DTW_STATUS <> StrZero(2,Len(DTW->DTW_SERTMS)) //-- Encerrada
	Help("",1,"TMSA35017") // "Manutencao permitida somente para operacoes encerradas"
	RestArea( aAreaDTW )
	MsUnLockAll()
	Return( .F. )
EndIf

If ! TMSChkViag( cFilOri, cViagem, .F., .F., .F.,,,,,,,,, lEncerrada )
	RestArea( aAreaDTW )
	MsUnLockAll()
	Return( .F. )
EndIf

If lExistDiz 
	If ! A149deluni( cFilOri, cViagem,,,) // valida se existe unitizadores em viagens posteriores
		RestArea( aAreaDTW )
		MsUnLockAll()
		Return( .F. )   
	EndIf 
Endif	

If ( !Empty(DTW->DTW_FILATI) .And. DTW->DTW_FILATI <> cFilAnt ) .And. ;
	!( DTW->DTW_FILORI == cFilAnt .And. !Empty(Posicione("DVL",1,xFilial("DVL")+DTW->DTW_FILATI,"DVL_FILALI")) ) //-- filial parceiro (alianca)
	Help('',1,'TMSA35010') //O Estorno Nao sera Efetuado pois a Filial de Atividade desta Operacao e diferente da Filial Atual.
	RestArea( aAreaDTW )
	MsUnLockAll()
	Return( .F. )
EndIf

If	DUD->(FieldPos('DUD_FILATU'))>0 .And.	( (DTW->DTW_ATIVID == cAtivChg) .Or.;
												  (DTW->DTW_ATIVID == cAtivDca .And. lINTVENT .And. lTMSCDES) )
	If DTW->DTW_SERTMS == StrZero(2, Len(DTW->DTW_SERTMS)) .And.; 
		TmsA350Doc(	cFilOri,;
						cViagem,;
						Iif(DTW->DTW_ATIVID == cAtivChg, cAtivChg, cAtivDca),;
						Iif(DTW->DTW_ATIVID == cAtivChg, Tabela('L3',cAtivChg,.F.), Tabela('L3',cAtivDca,.F.)) )
		RestArea( aAreaDTW )
		MsUnLockAll()
		Return( .F. )
	EndIf
EndIf

If DTW->DTW_ATIVID == cAtivCHP
	DF7->(DbSetOrder(2)) //DF7_FILIAL+DF7_FILORI+DF7_VIAGEM
	If DF7->(MsSeek(xFilial('DF7') + DTW->(DTW_FILORI+DTW_VIAGEM)))
		Help('',1,'TMSA35025') //-- 'Existe lancamento para retirada do reboque no porto para esta viagem'
		Return( .F. )
	EndIf
EndIf

If (DTW->DTW_ATIVID == cAtivDca) .Or. (DTW->DTW_ATIVID == cAtivChg)	// Atividade de Descarregamento / Chegada
	
	// Obter Status das Etiquetas dos Documentos vinculados a Viagem //
	If lINTVENT .AND. lTMSCDES

		If FindFunction('TMSEtiqSta')
			aEtiqStat := TMSEtiqSta(/*cFILORI*/, /*cLOTNFC*/, /*FILDOC*/, /*DOC*/, /*SERIE*/, /*cNUMNFC*/, /*cSERNFC*/, /*cCODPRO*/, /*cCLIREM*/, /*cLOJREM*/, DTW->DTW_FILORI, DTW->DTW_VIAGEM)
		Else
			aEtiqStat := {}
		EndIf
		
		If Len(aEtiqStat) > 0
			// Impedir o Estorno se houver Documentos em Processo de Descarregamento : 9 - Aguardando Conferência Descarregamento  //
			If Ascan( aEtiqStat, { |x| x[ 01 ] == "A"} ) > 0
				lRet := .F.
				Help('',1,'TMSA35035') //"O estorno não será efetuado pois existem documentos em processo de descarregamento !"
				Return( .F. )
			EndIf

			// Impedir o Estorno se Houver Documentos em Processo de Carregamento : 6 - Aguardando Conferência Carregamento  //
			If Ascan( aEtiqStat, { |x| x[ 01 ] == StrZero(6,Len(DDR->DDR_STATUS))} ) > 0
				Help('',1,'TMSA35036') //"O estorno não será efetuado pois existem documentos em processo de carregamento !"	
				Return( .F. )
			EndIf
		EndIf

		If !lVgeInter .And. (DTW->DTW_ATIVID == cAtivDca)
			If MsgYesNo(STR0048, STR0018)// "Ao estornar a Operação de Descarregamento, será Estornada automaticamente a Operação de Chegada. Deseja continuar com sua execução?"###"Atenção"
				lRet := .T.
			Else
				lRet := .F.
				Return( .F. )
			EndIf
		EndIf
		
	EndIf
EndIf

If lTMA350EST
	lRet := ExecBlock('TMA350EST',.F.,.F.,{nOpcx})
	If	ValType(lRet) <> 'L'
		lRet := .T.
	EndIf

	If !lRet
		Return( .F. )
	EndIf
EndIf


If	DTW->(DTW_FILIAL+DTW_FILORI+DTW->DTW_VIAGEM+DTW_STATUS) == xFilial('DTW')+cFilOri+cViagem+cStatus

	If	DTW->DTW_STATUS != StrZero( 2, Len( DTW->DTW_STATUS ) )	//-- Diferente de encerrado
		Help("", 1, 'TMSA35001')	//-- Somente operacoes com status encerrado serao estornados.
		RestArea( aAreaDTW )
		MsUnLockAll()
		Return( .F. )
	EndIf

	//Nao e permitido estornar operacoes anteriores as operacoes ja encerradas, se suas atividades
	//estiverem contidas nos parametros de chegada, saida e descarregamento
	If DTW->DTW_ATIVID == cAtivChg .Or. DTW->DTW_ATIVID == cAtivSai .Or. DTW->DTW_ATIVID == cAtivDca
		If TMA350VlEst(DTW->DTW_FILORI,DTW->DTW_VIAGEM,DTW->DTW_SEQUEN,cAtivChg,cAtivSai,cAtivDca)
			RestArea( aAreaDTW )
			Help("",1,"TMSA35023") //"Existem operacoes posteriores encerradas, o estorno nao sera realizado"
			MsUnLockAll()
			Return( .F. )
		EndIf
	EndIf

	If lContVei 
		If !lVgeInter .And. ((DTW->DTW_ATIVID == cAtivChg .And. DTQ->DTQ_SERTMS <> '2' .And. DTQ->DTQ_TIPTRA <> '2') .Or.; 
			(DTW->DTW_ATIVID == cAtivChg .And. DTQ->DTQ_FILORI == cFilAnt) .Or.;
			(DTW->DTW_ATIVID == cAtivSai ) .Or. ;
			(DTW->DTW_ATIVID == cAtivRta ) .Or. ;
			(DTW->DTW_ATIVID == cAtivRtp ))
			Help("", 1,'TMSA35008',,Tabela("L3", DTW->DTW_ATIVID, .F.),5,1)// "Esta operação é apontada pela rotina de movimento de veículos/motoristas."
			RestArea( aAreaDTW )
			MsUnLockAll()
			Return( .F. )
		EndIf	
	EndIf

	If !TMSA350Oco(cFilOri,cViagem)
		Help("", 1,'TMSA35014') //"Existem documentos na viagem com ocorrencias informadas"
		RestArea( aAreaDTW )
		MsUnLockAll()
		Return( .F. )
	EndIf

	If !lVgeInter
		nOpca := AxVisual( 'DTW', DTW->(Recno()), 2)
	Else
		nOpca := 1
	EndIf
	
	Begin Transaction 
		If nOpca == 1 

			//-- Reativa a operacao de chegada em filial (Origem) quando for estorno de chegada eventual.
			If cAtividade == cAtivChg .And. ; //-- Chegada de Viagem
				DTW->DTW_SERTMS <> StrZero(2,Len(DTW->DTW_SERTMS)) .And. ; //-- Diferente de Transporte (Coleta/Entrega)
				DTW->DTW_CATOPE == StrZero(2,Len(DTW->DTW_CATOPE)) //-- Eventual
				aArea := DTW->(GetArea())
				lEventual:= .T.
				//-- Para Coleta/Entrega devera ser atualizada a filial destino da viagem.
				DTQ->(DbSetOrder(2))
				If DTQ->(MsSeek(xFilial("DTQ")+cFilOri+cViagem))
					cFilDes:= DTQ->DTQ_FILDES
					RecLock("DTQ",.F.)
					DTQ->DTQ_FILDES := DTQ->DTQ_FILORI
					MsUnlock()
				EndIf
				DTW->(DbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
				If DTW->(MsSeek(xFilial("DTW")+cFilOri+cViagem+cAtividade+cFilOri))
					RecLock('DTW',.F.)
					DTW->DTW_DATREA := CriaVar('DTW_DATREA', .F.)
					DTW->DTW_HORREA := CriaVar('DTW_HORREA', .F.) 				
					DTW->DTW_STATUS := StrZero(1,Len(DTW->DTW_STATUS))	//-- Aberto
					MsUnLock()
				EndIf
				RestArea( aArea )
			EndIf

			//-- Verificar se trata-se de chegada eventual antes de estornar / excluir apontamento atual.
			lChgEvent := DTW->DTW_ATIVID == cAtivChg .And. DTW->DTW_CATOPE == StrZero(2,Len(DTW->DTW_CATOPE)) //-- Eventual

			//-- Estorna operacao posicionada 
			lRet := TMSA350Grv( nOpcx, cFilOri, cViagem )

			//-- Estorna operacoes anteriores se canceladas conforme parametro MV_PCANOP ou Chegada Eventual.
			If nPCanOp == 0 .Or. nPCanOp == 1 .Or. lEventual
				cQuery := " SELECT DTW_STATUS, R_E_C_N_O_ DTWRECNO "
				cQuery += " FROM " + RetSqlName("DTW")
				cQuery += " WHERE DTW_FILIAL = '" + xFilial("DTW") + "' "
				cQuery += "   AND DTW_FILORI = '" + cFilOri + "' "
				cQuery += "   AND DTW_VIAGEM = '" + cViagem + "' "
				If lChgEvent
					//-- Para chegada eventual registro atual foi excluido, posicionando no DTW anterior.
					cQuery += "	  AND DTW_SEQUEN <= '" + DTW->DTW_SEQUEN + "' "
				Else
					cQuery += "	  AND DTW_SEQUEN <  '" + DTW->DTW_SEQUEN + "' "
				EndIf
				cQuery += "   AND D_E_L_E_T_ = ' ' "
				cQuery += " ORDER BY DTW_SEQUEN DESC"
				cQuery := ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
				While (cAliasQry)->(!Eof())
					If (cAliasQry)->DTW_STATUS == StrZero(9,Len(DTW->DTW_STATUS))
						DTW->(dbGoto((cAliasQry)->DTWRECNO))
						lRet := TMSA350Grv( 5, cFilOri, cViagem )
					Else
						Exit
					EndIf
					(cAliasQry)->(dbSkip())
				EndDo
				(cAliasQry)->(DbCloseArea())
				RestArea( aAreaDTW )
			EndIf
		
			If lRet .And. !lEncRepom // Encerramento da Repom é pela Ocorrencia entao estorna pela Ocorrencia
				DTQ->(DbSetOrder(2))
				DTQ->(MsSeek(xFilial("DTQ")+cFilOri+cViagem))
				If !lContVei .And. lTMSOPdg .And. (DTW->DTW_ATIVID == cAtivChg .And. (Iif(lEventual .And. !Empty(cFilDes), DTW->DTW_FILATI == cFilDes, DTW->DTW_FILATI == DTQ->DTQ_FILDES)) )
					DTR->(DbSetOrder(1))
					If DTR->(MsSeek(xFilial('DTR')+ cFilOri + cViagem)) .And. DTR->DTR_CODOPE == '01'
						lFrotaProp := Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI,'DA3_FROVEI') == '1'
						CursorWait()                                                       
						MsgRun( If( !lFrotaProp, STR0036,STR0037 ) ,; //-- 'Quitacao do Contrato junto a Operadora de Frotas...' ## 'Baixa da Viagem junto a Operadora de Frotas...'
								  STR0030,; //-- 'Aguarde...'
						{|| lRet := TMA340Oper( DTR->DTR_CODOPE, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, @aMsgErr, lFrotaProp, 5 )} ) // 5--Estorno
						CursorArrow()
						If !lRet .And. !Empty( aMsgErr )
							TmsMsgErr( aMsgErr )
						EndIf
					EndIf
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³REALIZA A INTEGRACAO COM OPERADORAS DE FROTA³
			//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
			//³Quando o controle de veiculos NAO estiver   ³
			//³ativo, o estorno do controle de viagem com  ³
			//³a Operadora de Frotas ira ocorrer no momento³
			//³do estorno da Operacao de Saida de viagem   ³
			//³Quando o controle de veiculos estiver ativo,³
			//³o estorno do controle de viagem sera        ³
			//³realizado atraves do estorno do fechamento  ³
			//³da viagem.                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .And. !lContVei .And. lTMSOPdg .And. (DTW->DTW_ATIVID == cAtivSai .And. DTW->DTW_FILATI == DTW->DTW_FILORI)
				DTR->(DbSetOrder(1))
				If DTR->(MsSeek(xFilial('DTR')+ cFilOri + cViagem)) .And. !Empty(DTR->DTR_CODOPE)
					lFrotaProp := Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI,'DA3_FROVEI') == '1'
					If lFrotaProp .Or. DTR->DTR_CODOPE == '02'  
						CursorWait()
						MsgRun( STR0032,; //-- "Estorno do Controle de Viagem na Operadora"
								STR0030,; //-- 'Aguarde...'
								{|| lRet := TMA310Oper( DTR->DTR_CODOPE, cFilOri, cViagem, @aMsgErr, 5 )} )
						CursorArrow()

						If !lRet .And. !Empty( aMsgErr )
							TmsMsgErr( aMsgErr )
						EndIf
					EndIf
				EndIf
			EndIf
			
			// Integração Venture - Estorna o Status de Etiqueta na operação de chegada da viagem de entrega 
			If lINTVENT .AND. lTMSCDES .AND. DTW->DTW_ATIVID == cAtivChg .AND.;
				DTW->DTW_SERTMS == StrZero(3, Len(DTW->DTW_SERTMS))
				
				// Estorna o Status da Etiqueta
				IntGvOldSt(IntDtaRec(cFilOri,cViagem,"EB",.F.,.T.),"F") 
			EndIf
			
		EndIf

		If !lRet
			DisarmTransaction()
		EndIf
	End Transaction

Else
	Help("", 1,'TMSA35004',, STR0026 + cViagem,5,11) 	//"Nao ha operacoes encerradas para esta viagem"###"Viagem: "
EndIf

RestArea( aAreaDTW )

MsUnLockAll()

//-- Atualiza o Status dos Documentos de Redespacho
TMSA350Sta( cFilOri, cViagem)

Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA350Vld³ Autor ³Robson Alves           ³ Data ³12.03.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao de campos.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA350Vld()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA350Vld()

Local lRet      := .T.
Local aAreaDTW  := DTW->( GetArea() )
Local aAreaDTQ  := DTQ->( GetArea() )
Local cCampo    := ReadVar()
Local lMntTms   := (GetMV('MV_NGMNTMS',,'N') == 'S') //Ativa integracao TMS X MNT

If cCampo == "M->DTW_HORINI" .Or. cCampo == "M->DTW_DATINI"

	If !Empty(M->DTW_HORINI)
		/* Posiciona a sequencia anterior da operacao. */
		DTW->( DbSetOrder( 1 ) )
		DTW->( dbSkip( -1 ) )
	
		If ( DTW->( DTW_FILIAL + DTW_FILORI + DTW_VIAGEM ) <> xFilial( "DTW" ) + M->DTW_FILORI + M->DTW_VIAGEM ) .Or.;
			DTW->(Bof())  // Primeira operacao.
			DTQ->( DbSetOrder( 2 ) )
			DTQ->( MsSeek( xFilial( "DTQ" ) + M->DTW_FILORI + M->DTW_VIAGEM ) )
	
			lRet := AtVldHora(M->DTW_HORINI) .And. ValDatHor(M->DTW_DATINI,M->DTW_HORINI,DTQ->DTQ_DATGER,DTQ->DTQ_HORGER)
		Else
			lRet := AtVldHora(M->DTW_HORINI) .And. ValDatHor(M->DTW_DATINI,M->DTW_HORINI,DTW->DTW_DATREA,DTW->DTW_HORREA)
		EndIf
	
		If lRet .And. !Empty(M->DTW_HORREA)
			lRet := ValDatHor(M->DTW_DATREA,M->DTW_HORREA,M->DTW_DATINI,M->DTW_HORINI)
		EndIf
				
	EndIf

ElseIf cCampo == "M->DTW_HORREA" .Or. cCampo == "M->DTW_DATREA"

	If !Empty(M->DTW_HORREA)
		lRet := AtVldHora(M->DTW_HORREA) .And. ValDatHor(M->DTW_DATREA,M->DTW_HORREA,M->DTW_DATINI,M->DTW_HORINI)
		If lRet
			/* Posiciona a sequencia anterior da operacao. */
			DTW->( DbSetOrder( 1 ) )
			DTW->( dbSkip( -1 ) )
		
			If ( DTW->( DTW_FILIAL + DTW_FILORI + DTW_VIAGEM ) <> xFilial( "DTW" ) + M->DTW_FILORI + M->DTW_VIAGEM ) .Or.;
				DTW->(Bof())  // Primeira operacao.
				DTQ->( DbSetOrder( 2 ) )
				DTQ->( MsSeek( xFilial( "DTQ" ) + M->DTW_FILORI + M->DTW_VIAGEM ) )
	
				lRet := AtVldHora(M->DTW_HORREA) .And. ValDatHor(M->DTW_DATREA,M->DTW_HORREA,DTQ->DTQ_DATGER,DTQ->DTQ_HORGER)
			Else
				lRet := AtVldHora(M->DTW_HORREA) .And. ValDatHor(M->DTW_DATREA,M->DTW_HORREA,DTW->DTW_DATREA,DTW->DTW_HORREA)
			EndIf
		EndIf		
	EndIf

ElseIf cCampo == 'M->DUV_ODOENT'

	lRet := TMSVOdoEnt(aCols[n,GDFieldPos("DTR_CODVEI")],M->DUV_ODOENT,0,.F.,,dDataBase)
	
ElseIf cCampo == 'M->DUV_ODOER1'

	If Empty(aCols[n,GDFieldPos("DTR_CODRB1")]) .And. M->DUV_ODOER1 <> 0
		Help("",1,"TMSA35022") //"Reboque não informado."
		lRet := .F.
	ElseIf lMntTms // Integração ativa
		If M->DUV_ODOER1 <> 0
			If Posicione("ST9",1,xFilial("ST9")+aCols[n,GDFieldPos("DTR_CODRB1")],"T9_TEMCONT") == "P" // controlado pelo pai da estrutura
				Help("",1,"TMSA35027")	//"Reboque (Bem) Controlador pelo Pai da Estrutura."
				lRet := .F.
				M->DUV_ODOER1 := 0
			EndIf
		EndIf
	Else
		lRet := TMSVOdoEnt(aCols[n,GDFieldPos("DTR_CODRB1")],M->DUV_ODOER1,1,.F.,,dDataBase)
	EndIf

ElseIf cCampo == 'M->DUV_ODOER2'

	If Empty(aCols[n,GDFieldPos("DTR_CODRB2")]) .And. M->DUV_ODOER2 <> 0
		Help("",1,"TMSA35022")	//"Reboque não informado."
		lRet := .F.
	ElseIf lMntTms
		If M->DUV_ODOER2 <> 0
			If Posicione("ST9",1,xFilial("ST9")+aCols[n,GDFieldPos("DTR_CODRB2")],"T9_TEMCONT") == "P"
				Help("",1,"TMSA35027") //"Reboque (Bem) Controlador pelo Pai da Estrutura."
				lRet := .F.
				M->DUV_ODOER2 := 0
			EndIf
		EndIf
	EndIf
	If lRet
		lRet := TMSVOdoEnt(aCols[n,GDFieldPos("DTR_CODRB2")],M->DUV_ODOER2,2,.F.,,dDataBase)
	EndIf

ElseIf cCampo == 'M->DUV_ODOSAI'

	lRet := TMSVOdoSai(aCols[n,GDFieldPos("DTR_CODVEI")],M->DUV_ODOSAI,0,,,dDataBase)

ElseIf cCampo == 'M->DUV_ODOSR1'

	If Empty(aCols[n,GDFieldPos("DTR_CODRB1")]) .And. M->DUV_ODOSR1 <> 0
		Help("",1,"TMSA35022") //"Reboque não informado."
		lRet := .F.
	ElseIf lMntTms
		If M->DUV_ODOSR1 <> 0
			If Posicione("ST9",1,xFilial("ST9")+aCols[n,GDFieldPos("DTR_CODRB1")],"T9_TEMCONT") == "P"
				Help("",1,"TMSA35027") //"Reboque (Bem) Controlador pelo Pai da Estrutura."
				lRet := .F.
				M->DUV_ODOSR1 := 0
			EndIf
		EndIf
	EndIf
	If lRet
		lRet := TMSVOdoSai(aCols[n,GDFieldPos("DTR_CODRB1")],M->DUV_ODOSR1,1,,,dDataBase)
	EndIf

ElseIf cCampo == 'M->DUV_ODOSR2'

	If Empty(aCols[n,GDFieldPos("DTR_CODRB2")]) .And. M->DUV_ODOSR2 <> 0
			Help("",1,"TMSA35022") //"Reboque não informado."
			lRet := .F.
	ElseIf lMntTms
		If M->DUV_ODOSR2 <> 0
			If Posicione("ST9",1,xFilial("ST9")+aCols[n,GDFieldPos("DTR_CODRB2")],"T9_TEMCONT") == "P"
				Help("",1,"TMSA35027") //"Reboque (Bem) Controlador pelo Pai da Estrutura."
				lRet := .F.
				M->DUV_ODOSR2 := 0
			EndIf
		EndIf
	EndIf
	If lRet
		lRet := TMSVOdoSai(aCols[n,GDFieldPos("DTR_CODRB2")],M->DUV_ODOSR2,2,,,dDataBase)
	EndIf

EndIf

RestArea( aAreaDTW )
RestArea( aAreaDTQ )

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A350TudOk ³ Autor ³Rodrigo A Sartorio     ³ Data ³27.11.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao geral da Tela                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpN1 - Opcao Selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A350TudOk(nOpcx)                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A350TudOk(nOpcx,lEsporad)
Local lRet 			:= .T. 
Local cAtivRef		:= SuperGetMv('MV_ATIVREF',,"")  //-- Atividade de Refeicao
Local cAtivDes		:= SuperGetMV('MV_ATIVDES',,"")  //-- Atividade de Descanso

Default lEsporad := .F.

If ExistBlock('TMA350TOK') 
	lRet := ExecBlock('TMA350TOk',.F.,.F.,{nOpcx})
	If	ValType(lRet) <> 'L'
		lRet := .T.
	EndIf				
EndIf	

If lEsporad

	If M->DTW_ATIVID == cAtivRef
		lRet := .T.
	ElseIf M->DTW_ATIVID == cAtivDes
		lRet := .T.
	Else
		lRet := .F.
		Help('',1,'TMSA35030') //-- O apontamento esporádico só é permitido para atividades de descanso e/ou refeição. 	
	EndIf 
   
 	If lRet   
 	   //-- Valida apontamento entre as datas previstas da viagem 
 		lRet := TMA350VEsp(M->DTW_FILORI,M->DTW_VIAGEM,,, M->DTW_DATPRE, M->DTW_HORPRE )
 	    
 	EndIf


EndIf 

If lRet .And. ( Empty(M->DTW_DATINI) .Or. Empty(M->DTW_HORINI) )
	Help('',1,'TMSA35012') // OBRIGATORIO o preenchimento dos campos de data e hora inicial
	lRet:=.F.
EndIf


Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA350Km    ³ Autor ³Patricia A. Salomao    ³ Data ³14.06.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Se o parametro MV_CONTVEI estiver desabilitado, o apontamento  ³±±
±±³          ³de Chegada/Saida de Viagens e' feito manualmente.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA350Km()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Filial Origem da Viagem                                ³±±
±±³          ³ExpC2 - Numero da Viagem                                       ³±±
±±³          ³ExpL3 - E saida de veiculo? Sim(T) Nao(F)                      ³±±
±±³          ³ExpL4 - E obrigatorio informar a quilometragem? Sim(T) Nao(F)  ³±±
±±³          ³ExpD5 - Data de Saida da Viagem                                ³±±
±±³          ³ExpC6 - Hora de Saida da Viagem                                ³±±
±±³          ³ExpD7 - Data de Entrada da Viagem                              ³±±
±±³          ³ExpC8 - Hora de Entrada da Viagem                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA350 / TMSA430                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA350Km(cFilOri,cViagem,lSaida,lKmObrig,dDatSai,cHorSai,dDatEnt,cHorEnt)

//-- Verifica se esta' sendo apontado a Saida de Viagem
Local cSeek      := cModVei    := cModRB1    := cModRB2 := ''
Local nOpca      := nPosCodVei := nPosCodRB1 := nPosCodRB2 := 0
Local aTam       := {}
Local aAlter     := {}
Local aArea      := GetArea()
Local nX         := 0
Local nW         := 0
Local oDlg       := {}
Local nPosOdoRb1 := 0
Local nPosOdoRb2 := 0
Local nOdoSai    := 0
Local nOdoSR1    := 0
Local nOdoSR2    := 0
Local lRet       := lKmObrig
Local aRet       := {}
Local nUsado     := 0
Local nPosOdoSai := 0
Local nPosOdoSb1 := 0
Local nPosOdoSb2 := 0
Local cAtivRTP   := SuperGetMv('MV_ATIVRTP',,'')
Local lMostraDTR :=	.T.
Local lMostraRB  :=	.T.
Local lObrig     := .T. //-- utilizado pelo PE TM350OBB

//--Integracao MNT
Local lMntTms    := (GetMV('MV_NGMNTMS',,'N') == 'S') //Ativa integracao TMS X MNT
Local cAtivChg   := GetMV('MV_ATIVCHG',,'')
Local nAcao      := 1
Local dData      := CToD("")
Local cHora      := ""

Default cFilOri  := ""
Default cViagem  := ""
Default lSaida   := .T.
Default lKmObrig := .F.
Default dDatSai  := dDataBase
Default cHorSai  := Left(StrTran(Time(),":",""),4)
Default dDatEnt  := dDatSai
Default cHorEnt  := cHorSai

Private oGet 

//-- Salva as variaveis utilizadas na GetDados Anterior.
SaveInter()

aCols   := {}
aHeader := {}

//-- Montagem do aHeader
aTam:=TamSX3("DTR_CODVEI")	//-- Codigo do Veiculo
AAdd(aHeader,{RetTitle("DTR_CODVEI"),"DTR_CODVEI"	,PesqPict("DTR","DTR_CODVEI",atam[1]),aTam[1],aTam[2],"",USADO, "C" ,"DTR"," "})
aTam:=TamSX3("DTR_MODVEI")	//-- Descricao do Veiculo
AAdd(aHeader,{RetTitle("DTR_MODVEI"),"DTR_MODVEI"	,PesqPict("DTR","DTR_MODVEI",atam[1]),aTam[1],aTam[2],"",USADO, "C" ,"DTR"," "})
aTam:=TamSX3("DTR_CODRB1")	//-- Codigo do 1o.Reboque
AAdd(aHeader,{RetTitle("DTR_CODRB1"),"DTR_CODRB1"	,PesqPict("DTR","DTR_CODRB1",atam[1]),aTam[1],aTam[2],"",USADO, "C" ,"DTR"," "})
aTam:=TamSX3("DTR_MODRB1")	//-- Descricao do 1o.Reboque
AAdd(aHeader,{RetTitle("DTR_MODRB1"),"DTR_MODRB1"	,PesqPict("DTR","DTR_MODRB1",atam[1]),aTam[1],aTam[2],"",USADO, "C" ,"DTR"," "})
aTam:=TamSX3("DTR_CODRB2") //-- Codigo do 2o.Reboque
AAdd(aHeader,{RetTitle("DTR_CODRB2"),"DTR_CODRB2"	,PesqPict("DTR","DTR_CODRB2",atam[1]),aTam[1],aTam[2],"",USADO, "C" ,"DTR"," "})
aTam:=TamSX3("DTR_MODRB2")	//-- Descricao do 2o.Reboque
AAdd(aHeader,{RetTitle("DTR_MODRB2"),"DTR_MODRB2"	,PesqPict("DTR","DTR_MODRB2",atam[1]),aTam[1],aTam[2],"",USADO, "C" ,"DTR"," "})
If !lSaida
	aTam:=TamSX3("DUV_ODOENT")	//-- Odometro de Chegada
	AAdd(aHeader,{RetTitle("DUV_ODOENT"),"DUV_ODOENT"	,PesqPict("DUV","DUV_ODOENT"),aTam[1],aTam[2],"Tmsa350Vld()",SX3->X3_USADO, "N" ,"DUV"," "})
	AAdd(aAlter, "DUV_ODOENT")
	If DUV->(FieldPos("DUV_ODOER1")) > 0
		aTam:=TamSX3("DUV_ODOER1")	//-- Odometro de Saida Reboque 1
		AAdd(aHeader,{RetTitle("DUV_ODOER1"),"DUV_ODOER1"	,PesqPict("DUV","DUV_ODOER1"),aTam[1],aTam[2],"Tmsa350Vld()",SX3->X3_USADO, "N" ,"DUV"," "})
		AAdd(aAlter, "DUV_ODOER1")	
	EndIf
	If DUV->(FieldPos("DUV_ODOER2")) > 0
		aTam:=TamSX3("DUV_ODOER2")	//-- Odometro de Saida Reboque 2
		AAdd(aHeader,{RetTitle("DUV_ODOER2"),"DUV_ODOER2",PesqPict("DUV","DUV_ODOER2"),aTam[1],aTam[2],"Tmsa350Vld()",SX3->X3_USADO, "N" ,"DUV"," "})
		AAdd(aAlter, "DUV_ODOER2")	
	EndIf	
Else
	AAdd(aAlter, "DUV_ODOSAI")	
	If DUV->(FieldPos("DUV_ODOSR1")) > 0
		AAdd(aAlter, "DUV_ODOSR1")	
	EndIf
	If DUV->(FieldPos("DUV_ODOSR2")) > 0
		AAdd(aAlter, "DUV_ODOSR2")	
	EndIf
EndIf
aTam:=TamSX3("DUV_ODOSAI")	//-- Odometro de Saida
AAdd(aHeader,{RetTitle("DUV_ODOSAI"),"DUV_ODOSAI"	,PesqPict("DUV","DUV_ODOSAI"),aTam[1],aTam[2],"Tmsa350Vld()",SX3->X3_USADO, "N" ,"DUV"," "})
If DUV->(FieldPos("DUV_ODOSR1")) > 0
	aTam:=TamSX3("DUV_ODOSR1")	//-- Odometro de Saida Reboque 1
	AAdd(aHeader,{RetTitle("DUV_ODOSR1"),"DUV_ODOSR1"	,PesqPict("DUV","DUV_ODOSR1"),aTam[1],aTam[2],"Tmsa350Vld()",SX3->X3_USADO, "N" ,"DUV"," "})
EndIf
If DUV->(FieldPos("DUV_ODOSR2")) > 0
	aTam:=TamSX3("DUV_ODOSR2")	//-- Odometro de Saida Reboque 2
	AAdd(aHeader,{RetTitle("DUV_ODOSR2"),"DUV_ODOSR2",PesqPict("DUV","DUV_ODOSR2"),aTam[1],aTam[2],"Tmsa350Vld()",SX3->X3_USADO, "N" ,"DUV"," "})
EndIf

If lTM350KMO
	aRet := ExecBlock('TM350KMO',.F.,.F.,{aClone(aHeader), lSaida})
	If	ValType(aRet) <> 'A'
		aRet := aClone(aHeader)
	EndIf
	aHeader := aClone(aRet)
EndIf

nUsado := Len(aHeader)

nPosCodVei := GdFieldPos("DTR_CODVEI",aHeader)
nPosDCodVe := GdFieldPos("DTR_MODVEI",aHeader)	//-- Descricao do Veiculo

nPosCodRB1 := GdFieldPos("DTR_CODRB1",aHeader)
nPosDCodB1 := GdFieldPos("DTR_MODRB1",aHeader)	//-- Descricao do 1o.Reboque

nPosCodRB2 := GdFieldPos("DTR_CODRB2",aHeader)
nPosDCodB2 := GdFieldPos("DTR_MODRB2",aHeader)	//-- Descricao do 2o.Reboque

nPosOdomet := GdFieldPos(IIf(lSaida,'DUV_ODOSAI','DUV_ODOENT'),aHeader)
nPosOdoRb1 := GdFieldPos(IIf(lSaida,'DUV_ODOSR1','DUV_ODOER1'),aHeader)
nPosOdoRb2 := GdFieldPos(IIf(lSaida,'DUV_ODOSR2','DUV_ODOER2'),aHeader)

If !lSaida
	nPosOdoSai := GdFieldPos('DUV_ODOSAI',aHeader)  //-- Odometro de Saida
	nPosOdoSb1 := GdFieldPos('DUV_ODOSR1',aHeader)	//-- Odometro de Saida Reboque 1
	nPosOdoSb2 := GdFieldPos('DUV_ODOSR2',aHeader)	//-- Odometro de Saida Reboque 2
EndIf

//-- Montagem do aCols

//-- Se Atividade for Retorno do Porto, verifica se existe o registro do Retorno de Reboque
If DTW->DTW_ATIVID == cAtivRTP
	DF7->(DbSetOrder(3)) //DF7_FILIAL+DF7_FILDTR+DF7_VGEDTR+DF7_CODVEI
	If DF7->(MsSeek(xFilial('DF7') + M->(DTW_FILORI+DTW_VIAGEM)))
		If DF7->DF7_STATUS == '1'
			lMostraDTR:= .F.
		EndIf
	Else
			lMostraRB := .F.
	EndIf
EndIf

DTR->(DbSetOrder(1))
DTR->(MsSeek(cSeek := xFilial('DTR')+cFilOri+cViagem))
Do While !DTR->(Eof()) .And. DTR->(DTR_FILIAL+DTR_FILORI+DTR_VIAGEM)==cSeek
   cModVei := Posicione("DA3",1,xFilial("DA3") + DTR->DTR_CODVEI,"DA3_DESC")

	If lMostraRB
		If lMostraDTR
			cModRB1 := Posicione("DA3",1,xFilial("DA3") + DTR->DTR_CODRB1,"DA3_DESC")
			cModRB2 := Posicione("DA3",1,xFilial("DA3") + DTR->DTR_CODRB2,"DA3_DESC")
		Else
			cModRB1 := Posicione("DA3",1,xFilial("DA3") + DF7->DF7_CODRB1,"DA3_DESC")
			cModRB2 := Posicione("DA3",1,xFilial("DA3") + DF7->DF7_CODRB2,"DA3_DESC")
		EndIf
	EndIf
	If lSaida
		If DUV->(FieldPos("DUV_ODOSR1")) > 0
			AAdd(aCols,Array(nUsado+1))
			aCols[Len(aCols),nPosCodVei]:= DTR->DTR_CODVEI
			aCols[Len(aCols),nPosDCodVe]:= cModVei
			If lMostraRB
				If lMostraDTR
					aCols[Len(aCols),nPosCodRB1]:= DTR->DTR_CODRB1
					aCols[Len(aCols),nPosDCodB1]:= cModRB1
					aCols[Len(aCols),nPosCodRB2]:= DTR->DTR_CODRB2
					aCols[Len(aCols),nPosDCodB2]:= cModRB2
				Else
					aCols[Len(aCols),nPosCodRB1]:= DF7->DF7_CODRB1
					aCols[Len(aCols),nPosDCodB1]:= cModRB1
					aCols[Len(aCols),nPosCodRB2]:= DF7->DF7_CODRB2
					aCols[Len(aCols),nPosDCodB2]:= cModRB2
				EndIf
			EndIf
			aCols[Len(aCols),nPosOdomet]:= 0
			aCols[Len(aCols),nPosOdoRb1]:= 0
			aCols[Len(aCols),nPosOdoRb2]:= 0
			aCols[Len(aCols),nUsado+1]:= .F.
		Else
			AAdd(aCols,Array(nUsado+1))
			aCols[Len(aCols),nPosCodVei]:= DTR->DTR_CODVEI
			aCols[Len(aCols),nPosDCodVe]:= cModVei
			If lMostraRB
				If lMostraDTR
					aCols[Len(aCols),nPosCodRB1]:= DTR->DTR_CODRB1
					aCols[Len(aCols),nPosDCodB1]:= cModRB1
					aCols[Len(aCols),nPosCodRB2]:= DTR->DTR_CODRB2
					aCols[Len(aCols),nPosDCodB2]:= cModRB2
				Else
					aCols[Len(aCols),nPosCodRB1]:= DF7->DF7_CODRB1
					aCols[Len(aCols),nPosDCodB1]:= cModRB1
					aCols[Len(aCols),nPosCodRB2]:= DF7->DF7_CODRB2
					aCols[Len(aCols),nPosDCodB2]:= cModRB2
				EndIf
			EndIf
			aCols[Len(aCols),nPosOdomet]:= 0
			aCols[Len(aCols),nUsado+1]:= .F.
		EndIf
	Else
		DUV->(DbSetOrder(2)) // Tabela de Registros Entradas/Saidas de Veiculos
		DUV->(MsSeek(xFilial('DUV')+ DTR->DTR_FILORI+DTR->DTR_VIAGEM+DTR->DTR_CODVEI ))
		Do While !DUV->(Eof()) .And. xFilial('DUV')+DUV->DUV_FILORI+DUV->DUV_VIAGEM+;
			DUV->DUV_CODVEI == DTR->DTR_FILIAL+DTR->DTR_FILORI+DTR->DTR_VIAGEM+DTR->DTR_CODVEI
				nOdoSai := DUV->DUV_ODOSAI
				If DUV->(FieldPos("DUV_ODOSR1")) > 0
					nOdoSR1 := DUV->DUV_ODOSR1
					nOdoSR2 := DUV->DUV_ODOSR2
				EndIf
			DUV->(dbSkip())
		EndDo
		If DUV->(FieldPos("DUV_ODOSR1")) > 0
			AAdd(aCols,Array(nUsado+1))
			aCols[Len(aCols),nPosCodVei]:= DTR->DTR_CODVEI
			aCols[Len(aCols),nPosDCodVe]:= cModVei
			If lMostraRB
				If lMostraDTR
					aCols[Len(aCols),nPosCodRB1]:= DTR->DTR_CODRB1
					aCols[Len(aCols),nPosDCodB1]:= cModRB1
					aCols[Len(aCols),nPosCodRB2]:= DTR->DTR_CODRB2
					aCols[Len(aCols),nPosDCodB2]:= cModRB2
				Else
					aCols[Len(aCols),nPosCodRB1]:= DF7->DF7_CODRB1
					aCols[Len(aCols),nPosDCodB1]:= cModRB1
					aCols[Len(aCols),nPosCodRB2]:= DF7->DF7_CODRB2
					aCols[Len(aCols),nPosDCodB2]:= cModRB2
				EndIf
			EndIf
			aCols[Len(aCols),nPosOdomet]:= 0
			aCols[Len(aCols),nPosOdoRb1]:= 0
			aCols[Len(aCols),nPosOdoRb2]:= 0
			aCols[Len(aCols),nPosOdoSai]:= nOdoSai //-- Odometro de Saida
			aCols[Len(aCols),nPosOdoSb1]:= nOdoSR1 //-- Odometro de Saida Reboque 1
			aCols[Len(aCols),nPosOdoSb2]:= nOdoSR2 //-- Odometro de Saida Reboque 2
			aCols[Len(aCols),nUsado+1]:= .F.
		Else
			AAdd(aCols,Array(nUsado+1))
			aCols[Len(aCols),nPosCodVei]:= DTR->DTR_CODVEI
			aCols[Len(aCols),nPosDCodVe]:= cModVei
			If lMostraRB
				If lMostraDTR
					aCols[Len(aCols),nPosCodRB1]:= DTR->DTR_CODRB1
					aCols[Len(aCols),nPosDCodB1]:= cModRB1
					aCols[Len(aCols),nPosCodRB2]:= DTR->DTR_CODRB2
					aCols[Len(aCols),nPosDCodB2]:= cModRB2
				Else
					aCols[Len(aCols),nPosCodRB1]:= DF7->DF7_CODRB1
					aCols[Len(aCols),nPosDCodB1]:= cModRB1
					aCols[Len(aCols),nPosCodRB2]:= DF7->DF7_CODRB2
					aCols[Len(aCols),nPosDCodB2]:= cModRB2
				EndIf
			EndIf
			aCols[Len(aCols),nPosOdomet]:= 0       //-- Odometro de Entrada	
			aCols[Len(aCols),nPosOdoSai]:= nOdoSai //-- Odometro de Saida
			aCols[Len(aCols),nUsado+1]:= .F.
		EndIf
	EndIf
	DTR->(dbSkip())
EndDo

If lTM350KMA
	aRet := ExecBlock('TM350KMA',.F.,.F.,{aClone(aAlter), lSaida})
	If	ValType(aRet) <> 'A'
		aRet := aClone(aAlter)
	EndIf
	aAlter := aClone(aRet)
EndIf

If  ExistBlock("TM350OBB")
	lObrig := ExecBlock("TM350OBB",.F.,.F.,{aCols})
EndIf

If !Empty(aCols) .And. lObrig
	DEFINE MSDIALOG oDlg TITLE STR0022 From 9,0 To 28,80 OF oMainWnd //"Informe a Quilometragem do Veiculo"
		
		oGet := MSGetDados():New(15,3,142,314, 3,'AllwaysTrue','AllwaysTrue' ,,.F.,aAlter)
		
		oGet:oBrowse:bAdd := { || .F. }
		
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||Iif(oGet:TudoOk() .And. TMSA350KmOk(lSaida), (nOpca := 1,oDlg:End()), nOpca :=0 )},{||nOpca:=0,If(MsgYesNo(STR0033,STR0018),Nil,oDlg:End() )}) //"O preenchimento da quilometragem é obrigatória. Deseja retornar e preencher os valores corretamente?"###"Atencao"
EndIf

If nOpca == 1 .And. lObrig
	For nX :=1 To Len(aCols)
		TMSA430DUV(lSaida, cFilOri, cViagem, aCols[nX][nPosCodVei], aCols[nX][nPosCodRB1],;
					  aCols[nX][nPosCodRB2], aCols[nX][nPosOdomet], cFilAnt, dDatEnt, cHorEnt, dDatSai, cHorSai,Iif(nPosOdoRB1 > 0,aCols[nX][nPosOdoRB1],""),Iif(nPosOdoRB2 > 0,aCols[nX][nPosOdoRB2],""))

		If lMntTms
			If DTW->DTW_ATIVID == cAtivChg .Or. DTW->DTW_FILATI <> DTW->DTW_FILORI
				//-- Desmonsta a Estrutura
				nAcao := 2
			Else
				//-- Monta Estrutura do Bem
				nAcao := 1
			EndIf
			If nAcao == 1
				cHora := Left(DUV->DUV_HORSAI,2) + ":" + SubStr(DUV->DUV_HORSAI,3,2)
				dData := DUV->DUV_DATSAI
				//-- Atualizar o Odometro - Integracao TMS X MNT (Manutencao de Ativos)
				If	!TMSAtuMnt(aCols[nX][nPosCodVei],aCols[nX][nPosCodRB1],aCols[nX][nPosCodRB2],aCols[nX][nPosOdomet],Iif(nPosOdoRB1 > 0,aCols[nX][nPosOdoRB1],0),Iif(nPosOdoRB2 > 0,aCols[nX][nPosOdoRB2],0),nAcao,dData,cHora)
					lRet := .F.
				EndIf
			EndIf
			//-- Caso o apontamento de chegada seja na filial de destino da viagem, a estrutura do bem sera desmontada
			If nAcao == 2 .And. ;
				DTW->DTW_ATIVID == cAtivChg .And. ;
				DTW->DTW_FILATI == Posicione("DTQ",2,xFilial("DTQ")+DTW->DTW_FILORI+DTW->DTW_VIAGEM,"DTQ_FILDES")
				//-- Desmonta Estrutura do Bem
				cHora := Left(DUV->DUV_HORENT,2) + ":" + SubStr(DUV->DUV_HORENT,3,2)
				dData := DUV->DUV_DATENT
				//-- Atualizar o Odometro - Integracao TMS X MNT (Manutencao de Ativos)
				If !TMSAtuMnt(aCols[nX][nPosCodVei],aCols[nX][nPosCodRB1],aCols[nX][nPosCodRB2],aCols[nX][nPosOdomet],Iif(nPosOdoRB1 > 0,aCols[nX][nPosOdoRB1],0),Iif(nPosOdoRB2 > 0,aCols[nX][nPosOdoRB2],0),nAcao,dData,cHora)
					lRet := .F.
				EndIf
				If lRet
					//-- Verifica necessidade de manutenção preventiva
					nAcao := 3
					If	!TMSAtuMnt(aCols[nX][nPosCodVei],aCols[nX][nPosCodRB1],aCols[nX][nPosCodRB2],aCols[nX][nPosOdomet],Iif(nPosOdoRB1 > 0,aCols[nX][nPosOdoRB1],0),Iif(nPosOdoRB2 > 0,aCols[nX][nPosOdoRB2],0),nAcao)
						lRet := .F.
					EndIf
				EndIf
			EndIf
		EndIf
	Next
Else
	If lKmObrig .And. lObrig
		Help("",1,"TMSA35020") //"Favor Informar a Quilometragem do Veiculo"
		lRet := .F.
	Else
		lRet := .T.
	EndIf
EndIf

//-- Restaura GetDados Anterior
RestInter()

RestArea(aArea)

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„ot   ³TMSA350KmOk  ³ Autor ³Patricia A. Salomao    ³ Data ³14.06.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³TudoOk() da Tela de Apontamento de Chegada / Saida de Viagens  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA350KmOk(ExpL1)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1 - Saida ou Chegada de Viagem                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA350                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA350KmOk(lSaida)

Local lRet   :=  .T.
Local cCampo :=  ''

Default lSaida := .T.

cCampo := IIf(lSaida,'DUV_ODOSAI','DUV_ODOENT')

If Empty(GdFieldGet(cCampo,n))
	Help('',1,'OBRIGAT2',,RetTitle(cCampo),04,01) //Um ou alguns campos obrigatorios nao foram preenchidos no Browse"
	Return( .F. )
EndIf

If lTM350TKM
	lRet := ExecBlock('TM350TKM',.F.,.F.,{lSaida,GdFieldGet(cCampo,n)})
	If	ValType(lRet) <> 'L'
		lRet := .T.
	EndIf
EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA350Doc³ Autor ³ Alex Egydio           ³ Data ³28.09.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se incluiu na viagem documentos gerados na filial ³±±
±±³          ³ atual                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Filial de origem da viagem                         ³±±
±±³          ³ ExpC2 - Codigo da viagem                                   ³±±
±±³          ³ ExpC3 - Codigo da atividade                                ³±±
±±³          ³ ExpC4 - Descricao da atividade                             ³±±
±±³          ³ ExpL1 - .T. = Apresenta help                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TmsA350Doc(cFilOri,cViagem,cCodAti,cDesAti,lHelp)
Local aArea		:= GetArea()
Local cAliasNew	:= ''
Local cQuery		:= ''
Local lRet			:= .F.
Local cSerTms		:= StrZero(2,Len(DUD->DUD_SERTMS))
Local cTipTra		:= StrZero(2,Len(DUD->DUD_TIPTRA))
Local cAtivChg	:= GetMV('MV_ATIVCHG',,'')
Local cAtivDca	:= GetMV('MV_ATIVDCA',,'') //-- Atividade de Descarregamento
// Integracao Venture x Conferencia de Volumes
Local lINTVENT	:= SuperGetMv( "MV_INTVENT" , .F. , .F.,  ) .AND. AliasIndic("DDR")	// Habilita a integração das etiquetas geradas com o PACK LOCATOR
Local lTMSCDES	:= SuperGetMv( "MV_TMSCDES" , .F. , .F.,  ) .AND. AliasIndic("DDR")	// Indica a obrigatoriedade ( .T. ) da conferência das etiquetas no descarregamento da viagem.

DEFAULT cCodAti	:= ''
DEFAULT cDesAti	:= ''
DEFAULT lHelp		:= .T.

//Verifica se a Conferencia com o Pack Locator esta ligada pra viagem
DbSelectArea("DTQ")
DbSetOrder(2)
If MsSeek(xFilial("DTQ") + cFilOri + cViagem,.f.)

	If lINTVENT .AND. DTQ->(FieldPos("DTQ_CNFCOL"))>0
	
		If DTQ->DTQ_CNFCOL == "0"
			lINTVENT := .F.
		EndIf
		
	EndIf
	
EndIf

DUD->(DbSetOrder(2))
DUD->( MsSeek(xFilial('DUD')+cFilOri+DTW->DTW_VIAGEM) )

//--EVENTUAL
If	DTW->DTW_CATOPE == StrZero(2,Len(DTW->DTW_CATOPE)) .And.;
	cFilOri == DTW->DTW_FILATI .And.; 
	( (cCodAti == cAtivChg) .Or. (cCodAti == cAtivDca .And. lINTVENT .And. lTMSCDES) )
	//--ESTORNO DE CHEGADA EVENTUAL: Chegada eventual ocorrida na filial de
	//--origem da viagem.
	//--Buscar todos documentos (DUD) da mesma filial de
	//--origem da viagem, verificando o campo DUD_DOCTRF pois se no documento 
	//--estiver com 1 significa que o DUD não foi incluido na origem da viagem.
	//--Caso exista algum documento com o status diferente de "2-EM TRANSITO"
	//--nao deve permitir o estorno do apontamento da operacao.
	
	cQuery := " SELECT COUNT(DUD_DOC) DUD_DOC "
	cQuery += " From " + RetSqlTab('DUD')
	cQuery += " Where DUD_FILIAL = '"+xFilial("DUD")+"'"
	cQuery += " AND DUD_FILORI = '"+DTW->DTW_FILATI+"'"
	cQuery += " AND DUD_VIAGEM = '"+cViagem+"'"
	cQuery += " AND DUD_DOCTRF = '1' "
	cQuery += " AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	
	cAliasNew := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.F.,.T.)
	If (cAliasNew)->DUD_DOC > 0
		lRet := .T.
	EndIf
	(cAliasNew)->(DbCloseArea())

Else

	//--ESTORNO DE UM APONTAMENTO NORMAL
	cQuery := " SELECT COUNT(DUD_FILATU) DUD_COUNT"
	cQuery += " FROM " + RetSqlTab('DUD')
	cQuery += " WHERE DUD_FILIAL = '"+xFilial("DUD")+"'"
	cQuery += "   AND DUD_FILORI = '"+cFilOri+"'"
	cQuery += "   AND DUD_VIAGEM = '"+cViagem+"'"
	cQuery += "   AND DUD_FILATU = '"+cFilAnt+"'"
	cQuery += "   AND (( DUD_SERTMS = '"  + cSerTms + "' AND DUD_TIPTRA <> '" + cTipTra + "') "
	cQuery += "     OR ( DUD_SERTMS <> '" + cSerTms + "' AND DUD_TIPTRA  = '" + cTipTra + "') "
	cQuery += "     OR ( DUD_SERTMS <> '" + cSerTms + "' AND DUD_TIPTRA <> '" + cTipTra + "'))"
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)

	cAliasNew := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.F.,.T.)
	If	(cAliasNew)->DUD_COUNT > 0
		lRet := .T.
	EndIf
	
	(cAliasNew)->(DbCloseArea())
EndIf

If	lRet .And. lHelp
	Help("",1,"TMSA35021",,cCodAti + ' - ' + cDesAti + CHR(13) + CHR(10) + STR0021 + cViagem + CHR(13) + CHR(10) + STR0020 + cFilAnt,1,12) //"A operacao "###" nao sera estornada pois a viagem "###"contem documentos gerados na filial"
EndIf

RestArea(aArea)

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA350Oco  ³ Autor ³Eduardo de Souza       ³ Data ³ 23/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existe ocorrencia para o docto da viagem.         ³±±
±±³          ³ Quando informada uma ocorrencia para o documento, o status    ³±±
±±³          ³ do docto sera cancelado, encerrado ou sera bloqueado.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA350Oco(ExpC1,ExpC2)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Filial Origem                                         ³±±
±±³          ³ ExpC2 - Viagem                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA350/TMSA430                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA350Oco(cFilOri,cViagem)

Local lRet      := .T.
Local cQuery    := ""
Local cAliasTRB := ""
Local cStatus   := "'" + StrZero(4,Len(DUD->DUD_STATUS)) + "','" + StrZero(9,Len(DUD->DUD_STATUS)) + "'"
Local cNoDocBlq := "'" + StrZero(2,Len(DUD->DUD_STATUS)) + "','" + StrZero(3,Len(DUD->DUD_STATUS)) + "'"

cAliasTRB := GetNextAlias()
cQuery := " SELECT SUM(NREGDUD) NREGDUD FROM ( "
cQuery += " SELECT COUNT(DUD_FILIAL) NREGDUD "
cQuery += "   FROM "
cQuery += RetSqlName("DUD") + " DUD, "
cQuery += RetSqlName("DT6") + " DT6  "
cQuery += "   WHERE DUD.DUD_FILIAL = '" + xFilial("DUD") + "' "
cQuery += "   AND DUD.DUD_FILORI   = '" + cFilOri + "' "
cQuery += "   AND DUD.DUD_VIAGEM   = '" + cViagem + "' "
cQuery += "   AND DUD.DUD_SERTMS   <> '" + StrZero(2,Len(DUD->DUD_SERTMS)) + "' "
cQuery += "   AND DUD.DUD_STATUS IN ( " + cStatus + " ) "
cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
cQuery += "   AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "' "
cQuery += "   AND DT6.DT6_FILDOC = DUD.DUD_FILDOC "
cQuery += "   AND DT6.DT6_DOC    = DUD.DUD_DOC "
cQuery += "   AND DT6.DT6_SERIE  = DUD.DUD_SERIE "
cQuery += "   AND DT6.DT6_BLQDOC IN ( " + cNoDocBlq + " ) "
cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
cQuery += " UNION ALL "
cQuery += " SELECT COUNT(DUD_FILIAL) NREGDUD  "
cQuery += "   FROM "
cQuery += RetSqlName("DUD") + " DUD, "
cQuery += RetSqlName("DT6") + " DT6  "
cQuery += "   WHERE DUD.DUD_FILIAL = '" + xFilial("DUD") + "' "
cQuery += "   AND DUD.DUD_FILORI   = '" + cFilOri + "' "
cQuery += "   AND DUD.DUD_VIAGEM   = '" + cViagem + "' "
cQuery += "   AND DUD.DUD_SERTMS   <> '" + StrZero(2,Len(DUD->DUD_SERTMS)) + "' "
cQuery += "   AND DUD.DUD_STATUS NOT IN ( " + cStatus + " ) "
cQuery += "   AND DUD.D_E_L_E_T_ = ' ' "
cQuery += "   AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "' "
cQuery += "   AND DT6.DT6_FILDOC = DUD.DUD_FILDOC "
cQuery += "   AND DT6.DT6_DOC    = DUD.DUD_DOC "
cQuery += "   AND DT6.DT6_SERIE  = DUD.DUD_SERIE "
cQuery += "   AND DT6.DT6_BLQDOC = '" + StrZero(1,Len(DT6->DT6_BLQDOC)) + "' "
cQuery += "   AND DT6.D_E_L_E_T_ = ' ' ) DUDDT6 "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB, .F., .T.)
If (cAliasTRB)->(!Eof())
	If (cAliasTRB)->NREGDUD > 0
		lRet := .F.
	EndIf
EndIf
(cAliasTRB)->(DbCloseArea())

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA350COp  ³ Autor ³Eduardo de Souza       ³ Data ³ 06/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cancela as operacoes anteriores a sequencia atual.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA350COp()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA350                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA350COp(cFilOri,cViagem,cSeqAte)
Local aAreaDTW := DTW->(GetArea())
Local cQuery		:= ""
Local cAliasQry		:= GetNextAlias()

cQuery := " SELECT DTW_STATUS, R_E_C_N_O_ DTWRECNO "
cQuery += " FROM " + RetSqlName("DTW")
cQuery += " WHERE DTW_FILIAL = '" + xFilial("DTW") + "' "
cQuery += "   AND DTW_FILORI = '" + cFilOri + "' "
cQuery += "   AND DTW_VIAGEM = '" + cViagem + "' "
cQuery += "   AND DTW_SEQUEN < '" + DTW->DTW_SEQUEN + "' "
cQuery += "   AND D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY DTW_SEQUEN DESC"
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
While (cAliasQry)->(!Eof())
	//-- Cancelada as operacoes anteriores em aberto.
	If (cAliasQry)->DTW_STATUS == StrZero(1,Len(DTW->DTW_STATUS))
		DTW->(dbGoto((cAliasQry)->DTWRECNO))
		RecLock('DTW',.F.)
		DTW->DTW_DATINI := dDataBase
		DTW->DTW_HORINI := StrTran(Left(Time(),5),":","")
		DTW->DTW_DATREA := dDataBase
		DTW->DTW_HORREA := StrTran(Left(Time(),5),":","")
		DTW->DTW_STATUS := StrZero(9, Len(DTW->DTW_STATUS))
		DTW->( MsUnLock() )
		(cAliasQry)->(dbSkip())
	Else
		Exit
	EndIf
EndDo
(cAliasQry)->(DbCloseArea())
RestArea( aAreaDTW )
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA350VOp  ³ Autor ³Eduardo de Souza       ³ Data ³ 06/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida as operacoes anteriores                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA350VOp()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Filial Origem                                         ³±±
±±³          ³ ExpC2 - Viagem                                                ³±±
±±³          ³ ExpC3 - Sequencia                                             ³±±
±±³          ³ ExpL1 - Atividade de Chegada / Saida                          ³±±
±±³          ³ ExpC4 - Atividade de Chegada                                  ³±±
±±³          ³ ExpC5 - Atividade de Saida                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA350                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA350VOp(cFilOri,cViagem,cSequen,cAtivChg,cAtivSai,nCheSai)
Local aArea      := GetArea()
Local cQuery     := ""
Local lRet       := .T.
Local cAliasQry  := GetNextAlias()
Default cAtivChg := ""
Default cAtivSai := ""

cQuery := " SELECT DTW_ATIVID, DTW_FILATI "
cQuery += " FROM " + RetSqlName("DTW")
cQuery += " WHERE DTW_FILIAL = '" + xFilial("DTW") + "' "
cQuery += "   AND DTW_FILORI = '" + cFilOri + "' "
cQuery += "   AND DTW_VIAGEM = '" + cViagem + "' "
cQuery += "   AND DTW_SEQUEN < '" + cSequen + "' "
cQuery += "   AND DTW_STATUS = '" + StrZero(1,Len(DTW->DTW_STATUS)) + "' "
cQuery += "   AND D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
If (cAliasQry)->(!Eof())
	lRet := .F.
EndIf
DbSelectArea ("DUD")
DUD->( DbSetOrder(2) )
DbSeek(xFilial("DUD") + cFilOri + cViagem)
While (cAliasQry)->(!Eof())
	If (  ((cAliasQry)->(DTW_ATIVID) == Iif (Valtype(cAtivChg) != "C", AllTrim(STR(cAtivChg)), cAtivChg)   ;
	.Or.   (cAliasQry)->(DTW_ATIVID) == Iif (Valtype(cAtivSai) != "C", AllTrim(STR(cAtivSai)), cAtivSai) ) ;
	.And. ((cAliasQry)->(DTW_FILATI) == DUD->DUD_FILATU) )
		nCheSai := 1
	EndIf
	(cAliasQry)->(dbSkip())
EndDo
(cAliasQry)->(DbCloseArea())

RestArea(aArea)
Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TmsA350Viag³ Autor ³ Rodolfo Rosseto      ³ Data ³ 14/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Visualiza a viagem                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsA350Viag()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA350                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TmsA350Viag()

//-- Finaliza Teclas de Atalhos
TmsKeyOff(aSetKey)

TmsVisViag(DTW->DTW_FILORI,DTW->DTW_VIAGEM,DTW->DTW_SERTMS,DTW->DTW_TIPTRA)

//-- Inicializa Teclas de Atalhos
TmsKeyOn(aSetKey)

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TMA350VlEst³ Autor ³ Rodolfo Rosseto      ³ Data ³ 03/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida operacoes no estorno da viagem                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMA350VlEst(ExpC1,ExpC2,ExpC3)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Filial Origem da Viagem                            ³±±
±±³          ³ ExpC2 = Viagem                                             ³±±
±±³          ³ ExpC3 = Sequencia da Operacao                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA350                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMA350VlEst(cFilOri,cViagem,cSequen,cAtivChg,cAtivSai,cAtivDca)

Local aArea     := GetArea()
Local lRet      := .F.
Local cAliasNew := ''
Local cQuery    := ''

cAliasNew:=GetNextAlias()
cQuery := " SELECT COUNT(DTW_FILIAL) CNT "
cQuery += " FROM " + RetSqlName("DTW")
cQuery += " WHERE DTW_FILIAL = '" + xFilial("DTW") + "' "
cQuery += "   AND DTW_FILORI = '" + cFilOri + "' "
cQuery += "   AND DTW_VIAGEM = '" + cViagem + "' "
cQuery += "   AND DTW_SEQUEN > '" + cSequen + "' "
cQuery += "   AND DTW_ATIVID IN ('" + cAtivChg + "','" + cAtivSai + "','" + cAtivDca + "')"
cQuery += "   AND DTW_STATUS = '" + StrZero(2,Len(DTW->DTW_STATUS)) + "' "
cQuery += "   AND D_E_L_E_T_ = '' "
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.F.,.T.)
If	(cAliasNew)->CNT > 0
	lRet := .T.
EndIf

DbSelectArea(cAliasNew)
DbCloseArea()

RestArea(aArea)
Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TM350Event ³ Autor ³ Eduardo de Souza     ³ Data ³ 31/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Gera Chegada Eventual                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TM350Event(ExpC1,ExpC2)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Filial Origem da Viagem                            ³±±
±±³          ³ ExpC2 = Viagem                                 			  ³±±
±±³          ³ ExpC3 = Filial Atividade da Chegada Eventual   			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA350                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TM350Event(cFilOri,cViagem,cFilAti)

Local cAtivChg  := GetMV('MV_ATIVCHG',,'')
Local cAtivSai  := GetMV('MV_ATIVSAI',,'')
Local cAtivCan  := '' 
Local aCab      := {}
Local nSequen   := 0
Local nCntFor   := 0
Local bCampo    := {|x| FieldName(x) }
Local lGrvOk    := .T.
Local aAreaDTW  := DTW->(GetArea())

Default cFilAti := ""

//-- Obtem a sequencia anterior da atividade
If DTW->DTW_SERTMS <> StrZero(3,Len(DTW->DTW_SERTMS)) 
  If DTW->DTW_ATIVID == cAtivChg
  	  DTW->(dbSkip(-1))
  EndIf
EndIf

nSequen := 0
nSequen := Soma1(DTW->DTW_SEQUEN) 
RecLock('DTW',.F.)
DTW->DTW_SEQUEN := nSequen
DTW->( MsUnLock() )
//-- Permitir a chegada/saida de uma viagem em uma filial nao prevista
DTW->(DbSetOrder(3)) //DTQ_FILIAL+DTQ_SERTMS+DTQ_TIPTRA+DTQ_FILORI+DTQ_VIAGEM
DTW->(DbSeek(xFilial('DTW') + cFilOri + cViagem + StrZero(1,Len(DTW->DTW_STATUS)),.T.))
nSequenOri	:= Soma1(nSequen) 
nSequen 	:= Soma1(Soma1(nSequen)) 

//-- Gera Operacao de Chegada de Viagem Eventual
If DTW->(DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_STATUS) == xFilial('DTW')+cFilOri+cViagem+StrZero(1,Len(DTW->DTW_STATUS))
	AAdd(aCab, {'DTW_FILIAL', xFilial('DTW')})
	AAdd(aCab, {'DTW_SEQUEN', nSequenOri})
	AAdd(aCab, {'DTW_TIPOPE', StrZero(2,Len(DTW->DTW_TIPOPE))})
	AAdd(aCab, {'DTW_DATPRE', dDataBase})
	AAdd(aCab, {'DTW_HORPRE', StrTran(Left(Time(),5),':','')})
	AAdd(aCab, {'DTW_DATINI', M->DTW_DATINI})
	AAdd(aCab, {'DTW_HORINI', M->DTW_HORINI})
	AAdd(aCab, {'DTW_DATREA', M->DTW_DATREA})
	AAdd(aCab, {'DTW_HORREA', M->DTW_HORREA})
	AAdd(aCab, {'DTW_ATIVID', GetMv('MV_ATIVCHG',,'')})
	AAdd(aCab, {'DTW_STATUS', StrZero(2,Len(DTW->DTW_STATUS))})
	AAdd(aCab, {'DTW_FILATI', cFilAnt})
	AAdd(aCab, {'DTW_FILATU', cFilAnt})
	AAdd(aCab, {'DTW_CATOPE', StrZero(2,Len(DTW->DTW_CATOPE))})
	DbSelectArea("DTW")
	TmsCopyReg(aCab)
	cFilAti:= cFilAnt
EndIf
//-- Gera Operacao de Saida de Viagem Eventual
//-- A operacao de Saida de Viagem 'Eventual', sera' criada pela funcao TMSCriaDTW(), e nao atraves da funcao TMSA350Grv().
//-- Isto e' feito porque a funcao TMSA350Grv() executa a TMSMovViag(), que deixaria a operacao de 'Saida
//-- de Viagem Eventual' com Status 'Baixado' e a Viagem com Status 'Em Transito'; Sendo que o correto,
//-- e' gerar uma operacao de 'Chegada de Viagem Eventual' com Status 'Baixado' e uma Operacao de
//-- 'Saida de Viagem Eventual' com Status 'Em Aberto'; Ao apontar a Saida de Viagem, no Movto. de Veiculos/
//-- motorista, a Operacao de 'Saida de Viagem Eventual' ficara' com Status 'Baixado' e a Viagem com Status
//-- 'Em Transito'
If DTW->DTW_SERTMS == StrZero(2,Len(DTW->DTW_SERTMS)) //-- Transporte
	nSequenOri := Soma1(nSequenOri)
	aCab := {}
	AAdd( aCab, { 'DTW_FILORI'	, DTW->DTW_FILORI					, Nil } )
	AAdd( aCab, { 'DTW_VIAGEM'	, DTW->DTW_VIAGEM					, Nil } )
	AAdd( aCab, { 'DTW_SEQUEN'	, nSequenOri						, Nil } )
	AAdd( aCab, { 'DTW_DATPRE'	, dDataBase							, Nil } )
	AAdd( aCab, { 'DTW_HORPRE'	, StrTran(Left(Time(),5),':','')	, Nil } )
	AAdd( aCab, { 'DTW_DATINI'	, Ctod("")							, Nil } )
	AAdd( aCab, { 'DTW_HORINI'	, ""								, Nil } )
	AAdd( aCab, { 'DTW_DATREA'	, Ctod("")							, Nil } )
	AAdd( aCab, { 'DTW_HORREA'	, ""								, Nil } )
	AAdd( aCab, { 'DTW_SERVIC'	, DTW->DTW_SERVIC					, Nil } )
	AAdd( aCab, { 'DTW_TAREFA'	, DTW->DTW_TAREFA					, Nil } )
	AAdd( aCab, { 'DTW_ATIVID'	, GetMv("MV_ATIVSAI")				, Nil } )
	AAdd( aCab, { 'DTW_FILATI'	, cFilAnt							, Nil } )
	AAdd( aCab, { 'DTW_FILATU'	, cFilAnt							, Nil } )
	AAdd( aCab, { 'DTW_SERTMS'	, DTW->DTW_SERTMS					, Nil } )
	AAdd( aCab, { 'DTW_TIPTRA'	, DTW->DTW_TIPTRA					, Nil } )
	AAdd( aCab, { 'DTW_STATUS'	, StrZero(1,Len(DTW->DTW_STATUS))	, Nil } ) // Aberto
	AAdd( aCab, { 'DTW_TIPOPE'	, StrZero(2,Len(DTW->DTW_STATUS))	, Nil } ) // Tipo de Operacao == "Transporte"
	AAdd( aCab, { 'DTW_CATOPE'	, StrZero(2,Len(DTW->DTW_STATUS))	, Nil } ) // Categoria da operacao 2=Eventual.
	lGrvOk := TMSCriaDTW( aCab )
Else
	//-- Para Coleta/Entrega devera ser atualizada a filial destino da viagem.
	DTQ->(DbSetOrder(2))
	If DTQ->(DbSeek(xFilial("DTQ")+cFilOri+cViagem))
		RecLock("DTQ",.F.)
		DTQ->DTQ_FILDES := cFilAnt
		MsUnlock()
	EndIf
	// Posiciona a operacao de chegada/saida.
	// Encerra a operacao de transporte de chegada/saida da origem.	
	//if DTQ->DTQ_SERTMS == StrZero(3,Len(DTQ->DTQ_SERTMS))
	If DTW->DTW_SERTMS == StrZero(3,Len(DTW->DTW_SERTMS))
	  cAtivCan := cAtivChg
	else
	  cAtivCan := cAtivSai
	EndIf
		
	DTW->(DbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
	If DTW->(DbSeek(xFilial("DTW") + cFilOri + cViagem + cAtivCan + cFilOri))
		RecLock('DTW',.F.)
		DTW->DTW_DATREA := dDataBase
		DTW->DTW_HORREA := StrTran(Left(Time(),5),":","")
		DTW->DTW_STATUS := StrZero(9, Len(DTW->DTW_STATUS))
		DTW->( MsUnLock() )
	EndIf
EndIf

RestArea(aAreaDTW)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSA350_V  ³ Autor ³ Telso Carneiro       ³ Data ³ 02/10/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para verificar a ultima versao do fonte   ³±±
±±³			 ³ TMSA350.PRW aplicado no rpo do cliente, assim verificando  ³±±
±±³			 ³ a necessidade de uma atualizacao neste fonte.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA144Sub 	                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA350_V()
Local nRet := 20061002 // 02 de outubro de 2006
Return( nRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuD350  ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function MenuD350()
Local lAptJor		:= SuperGetMv("MV_CONTJOR",,.F.) //-- Apontamento da jornada de trabalho do motorista 

Private aRotina	:=	{}

aAdd( aRotina, { STR0002 ,'TMSXPesqui',0,1,0,.F.} )	//-- 'Pesquisar'
aAdd( aRotina, { STR0003 ,'TmsA350Mnt',0,2,0,Nil} )	//-- 'Visualizar'
aAdd( aRotina, { STR0004 ,'TmsA350Mnt',0,3,0,Nil} )	//-- 'Apontar'
aAdd( aRotina, { STR0005 ,'TmsA350Est',0,5,0,Nil} )	//-- 'Estornar'
If lAptJor
	aAdd( aRotina, { STR0043 ,'TmsA350Mnt',0,6,0,Nil} )	//-- 'Esporádico'
EndIf
aAdd( aRotina, { STR0006 ,'TmsA350Leg',0,7,0,.F.} )	//-- 'Legenda'


If ExistBlock("TMA350MNU")
	ExecBlock("TMA350MNU",.F.,.F.)
EndIf

Return( aRotina )
  
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA350Red³ Autor ³Andre Godoi	        ³ Data ³13.12.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua o Apontamento e Estorno de Oorrencias para          ³±±
±±³			 ³ documentos de redespacho, ocorrencia Informativa     	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA350Red()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 -> Opcao para apontamento de ociorrencia ou estorno. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA350Red(nOpcx)
Local aArea     	:= GetArea()
Local aDUD     		:= DUD->(GetArea())
Local cQuery    	:= ""
Local cAliasQry 	:= GetNextAlias()
Local cAlias	 	:= ""
Local cOcorBx   	:= SuperGetMv('MV_OCORRDP',,"")
Local lEncViag  	:= SuperGetMv("MV_ENCVIAG",.F.,"2") == "1" //-- Define se devera encerrar a viagem com ocorrencia para todos documentos.
Local cNumRed		:= ""  
Local lTmsGfe		:= SuperGetMV( 'MV_TMSGFE',, .F. ) .And. (DFV->(FieldPos("DFV_UFORI")) > 0)
Local lRet			:= .T.
Local aRedesp		:= {}
Local nCount		:= 0
Local aAreaAnt		:= {}
Local aCab			:= {}
Local aItens		:= {}
Local aChaveDocs	:= {}	// Armazena a chave dos documentos apontados


Private lMsErroAuto := .F.

//-- Apontamento de Ocorrencia
If nOpcx == 3

	//-- Seleciona todos os Doc. de Redespacho da Viagem.
	cQuery	:= "SELECT DUD_FILDOC, DUD_DOC, DUD_SERIE, DUD_SERTMS, DUD_NUMRED, DFT_CODFOR, DFT_LOJFOR "
	cQuery	+= "  FROM " + RetSqlName("DUD") + " DUD "

	cQuery 	+= "  JOIN " + RetSQLName("DFV") + " DFV "
	cQuery	+= "    ON DFV.DFV_FILIAL	= '" + xFilial("DFV")  + "' "
	cQuery	+= "   AND DFV.DFV_FILDOC	= DUD.DUD_FILDOC "
	cQuery	+= "   AND DFV.DFV_DOC		= DUD.DUD_DOC "
	cQuery	+= "   AND DFV.DFV_SERIE	= DUD.DUD_SERIE "
	cQuery	+= "   AND DFV.DFV_STATUS 	<>'" + StrZero(9,Len(DFV->DFV_STATUS)) + "'"
	cQuery 	+= "   AND DFV.D_E_L_E_T_ 	= ' '"

	cQuery 	+= "  JOIN " + RetSQLName("DFT") + " DFT "
	cQuery	+= "    ON DFT.DFT_FILIAL	= '" + xFilial("DFT")  + "' "
	cQuery	+= "   AND DFT.DFT_NUMRED	= DFV.DFV_NUMRED "
	cQuery	+= "   AND DFT.DFT_CODFOR	= DFV.DFV_CODFOR "
	cQuery	+= "   AND DFT.DFT_LOJFOR	= DFV.DFV_LOJFOR "
	cQuery += "   AND DFT.D_E_L_E_T_ 	= ' '"

	cQuery	+= " WHERE DUD.DUD_FILIAL	= '" + xFilial("DUD")  + "' "
	cQuery	+= "   AND DUD.DUD_FILORI 	= '" + DTQ->DTQ_FILORI + "' "
	cQuery	+= "   AND DUD.DUD_VIAGEM 	= '" + DTQ->DTQ_VIAGEM + "' "
	cQuery	+= "   AND DUD.DUD_STATUS 	<>'" + StrZero(9,Len(DUD->DUD_STATUS)) + "'"
	cQuery 	+= "   AND DUD.D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

	If (cAliasQry)->(!Eof()) .And. MsgYesNo(STR0041, STR0018 ) //--"Deseja apontar as ocorrências para os documentos de redespacho desta viagem ?."###"Atencao"


		While (cAliasQry)->(!Eof())
			//--Documentos da viagem que serão atualizados
			AAdd(aChaveDocs, {(cAliasQry)->DUD_FILDOC, (cAliasQry)->DUD_DOC, (cAliasQry)->DUD_SERIE, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM})
		
			//--- Quando a integracao do TMS x GFE esta ativa, as ocorrencias serao realizadas pela Baixa do Redespacho TMSAR05 
			If lTmsGfe .And. Posicione('SA2',1,xFilial('SA2')+(cAliasQry)->DFT_CODFOR+(cAliasQry)->DFT_LOJFOR,'A2_PAGGFE')  == "1" //Sim
				//-- Pode haver mais de um Redespacho na viagem
				If Ascan(aRedesp,(cAliasQry)->DUD_NUMRED ) == 0
					AAdd(aRedesp,(cAliasQry)->DUD_NUMRED )
				EndIf
			Else		

				//-- Cabecalho da Ocorrencia
				AAdd(aCab,{'DUA_FILORI',DTQ->DTQ_FILORI,Nil})
				AAdd(aCab,{'DUA_VIAGEM',DTQ->DTQ_VIAGEM,Nil})
	
				//-- Itens da Ocorrencia
				AAdd(aItens,{;
				{'DUA_DATOCO', dDataBase								, Nil},;
				{'DUA_HOROCO', Strtran(Left(Time(),5),":","")	, Nil},;
				{'DUA_CODOCO', cOcorBx									, Nil},;
				{'DUA_SERTMS', StrZero(3,Len(DUD->DUD_SERTMS)) , Nil},;
				{'DUA_FILDOC', (cAliasQry)->DUD_FILDOC				, Nil},;
				{'DUA_DOC'   , (cAliasQry)->DUD_DOC					, Nil},;
				{'DUA_SERIE' , (cAliasQry)->DUD_SERIE				, Nil}})
			EndIf
			
			(cAliasQry)->(dbSkip())
		
		EndDo
		(cAliasQry)->(DbCloseArea())
		
		If Len(aRedesp) > 0
			For nCount:= 1 to Len(aRedesp)
				DFT->(DbSetOrder(1))
				If DFT->( MsSeek( xFilial('DFT') + aRedesp[nCount] ) )
					aAreaAnt:= GetArea()
					lRet:= TMSAR05Bax('DFT',DFT->(RECNO()),,.T.,DTQ->DTQ_FILORI,DTQ->DTQ_VIAGEM)
					RestArea(aAreaAnt)
					If lEncViag .And. DTQ->DTQ_STATUS <> StrZero(3,Len(DTQ->DTQ_STATUS)) .And. lRet 
						lRet:= TMSA340Grv(.T.)
					EndIf
				EndIf
			Next nCount
				
		ElseIf !Empty(aItens)
			MsExecAuto({|a,b,c,d,e|Tmsa360(a,b,c,d,e)},aCab,aItens,{},3,{})
			If !lMsErroAuto
				Aviso(STR0018, STR0040, {"Ok"})
			Else
				lRet:= .F.	
			EndIf

			If lEncViag .And. DTQ->DTQ_STATUS <> StrZero(3,Len(DTQ->DTQ_STATUS)) .And. !lMsErroAuto
				TMSA340Grv(.T.)
			EndIf
		EndIf
		
		//Altera o Status dos documentos que foram apontados para "Encerrado" (DUD_STATUS=4)
		If lRet .AND. Len(aChaveDocs) > 0
			For nCount := 1 To Len(aChaveDocs)
			
				DUD->(DbSetOrder(1)) // DUD_FILIAL+DUD_FILDOC+DUD_DOC+DUD_SERIE+DUD_FILORI+DUD_VIAGEM
				DUD->(dbSeek(xFilial('DUD') + aChaveDocs[nCount][1] + aChaveDocs[nCount][2] + aChaveDocs[nCount][3] + aChaveDocs[nCount][4] + aChaveDocs[nCount][5]))
				While !DUD->(Eof()) .AND. DUD->DUD_FILIAL == xFilial('DUD') .AND. ;
					   DUD->DUD_FILDOC	== aChaveDocs[nCount][1] .AND. ;
					   DUD->DUD_DOC	    == aChaveDocs[nCount][2] .AND. ;
					   DUD->DUD_SERIE	== aChaveDocs[nCount][3] .AND. ;
					   DUD->DUD_FILORI	== aChaveDocs[nCount][4] .AND. ;
					   DUD->DUD_VIAGEM	== aChaveDocs[nCount][5]
					   
					RecLock("DUD", .F.)
						DUD->DUD_STATUS := StrZero(4,Len(DUD->DUD_STATUS)) //-- Encerrado
					MsUnLock()
					
					DUD->(dbSkip())					
				EndDo
			Next
		EndIf
	EndIf
ElseIf nOpcx == 5 //-- Estorno

   //-- Seleciona todos os apontamentos para os Doc do Redespacho.
	cQuery	:= "SELECT 	DUA.DUA_FILOCO, DUA.DUA_NUMOCO, DUA.DUA_FILORI, DUA.DUA_VIAGEM, "
	cQuery	+= " 		DUA.DUA_SEQOCO, DUA.DUA_DATOCO, DUA.DUA_HOROCO, DUA.DUA_CODOCO, DUA.DUA_SERTMS, "
	cQuery	+= " 		DUA.DUA_FILDOC, DUA.DUA_DOC,    DUA.DUA_SERIE,  DUA.DUA_QTDOCO, DUA.DUA_PESOCO, DFV.DFV_NUMRED "
	cQuery	+= "  FROM " + RetSqlName("DUD") + " DUD "

	cQuery 	+= "  JOIN " + RetSQLName("DFV") + " DFV "
	cQuery	+= "    ON DFV.DFV_FILDOC	= DUD.DUD_FILDOC "
	cQuery	+= "   AND DFV.DFV_DOC		= DUD.DUD_DOC "
	cQuery	+= "   AND DFV.DFV_SERIE	= DUD.DUD_SERIE "
	cQuery 	+= "   AND DFV.D_E_L_E_T_ 	= ' '"

	cQuery 	+= "  JOIN " + RetSQLName("DUA") + " DUA "	
	cQuery	+= "    ON DUA.DUA_FILDOC	= DFV.DFV_FILDOC "
	cQuery	+= "   AND DUA.DUA_DOC		= DFV.DFV_DOC "
	cQuery	+= "   AND DUA.DUA_SERIE	= DFV.DFV_SERIE "
	cQuery	+= "   AND DUA.DUA_CODOCO	= '" + cOcorBx + "' " 
	cQuery 	+= "   AND DUA.D_E_L_E_T_ 	= ' '"
		
	cQuery	+= " WHERE DUA.DUA_FILIAL	= '" + xFilial("DUA")  + "' "
	cQuery	+= "   AND DUD.DUD_FILORI 	= '" + DTQ->DTQ_FILORI + "' "
	cQuery	+= "   AND DUD.DUD_VIAGEM 	= '" + DTQ->DTQ_VIAGEM + "' "
	cQuery 	+= "   AND DUD.D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

	If (cAliasQry)->(!Eof()) .And. MsgYesNo(STR0038, STR0018 ) //"Deseja estornar as ocorrências para os documentos de redespacho desta viagem ?."###"Atencao"

		//-- Cabecalho da Ocorrencia
		AAdd(aCab,{"DUA_FILOCO",(cAliasQry)->DUA_FILOCO,Nil})
		AAdd(aCab,{"DUA_NUMOCO",(cAliasQry)->DUA_NUMOCO,Nil})
		AAdd(aCab,{"DUA_FILORI",(cAliasQry)->DUA_FILORI,Nil})
		AAdd(aCab,{"DUA_VIAGEM",(cAliasQry)->DUA_VIAGEM,Nil})

		While (cAliasQry)->(!Eof())

			//-- Itens da Ocorrencia
			AAdd(aItens,{	{"DUA_SEQOCO", (cAliasQry)->DUA_SEQOCO , Nil},;
							{"DUA_ESTOCO", StrZero( 1, TamSX3('DUA_ESTOCO')[1]), Nil},;
							{"DUA_DATOCO", (cAliasQry)->DUA_DATOCO , Nil},;
							{"DUA_HOROCO", (cAliasQry)->DUA_HOROCO , Nil},;
							{"DUA_CODOCO", (cAliasQry)->DUA_CODOCO , Nil},;
							{"DUA_SERTMS", (cAliasQry)->DUA_SERTMS , Nil},;
							{"DUA_FILDOC", (cAliasQry)->DUA_FILDOC , Nil},;
							{"DUA_DOC"   , (cAliasQry)->DUA_DOC    , Nil},;
							{"DUA_SERIE" , (cAliasQry)->DUA_SERIE  , Nil},;
							{"DUA_QTDOCO", (cAliasQry)->DUA_QTDOCO , Nil},;
							{"DUA_PESOCO", (cAliasQry)->DUA_PESOCO , Nil}})
							
			//--Documentos a serem estornados
			AAdd(aChaveDocs, {(cAliasQry)->DUA_FILDOC, (cAliasQry)->DUA_DOC, (cAliasQry)->DUA_SERIE, (cAliasQry)->DUA_FILORI, (cAliasQry)->DUA_VIAGEM})

			(cAliasQry)->(dbSkip())
		EndDo
		(cAliasQry)->(DbCloseArea())

		If !Empty(aItens)
			MsExecAuto({|a,b,c,d,e|Tmsa360(a,b,c,d,e)},aCab,aItens,{},6,{})
			If !lMsErroAuto
				Aviso(STR0018, STR0039, {"Ok"})
				
				//Altera o Status dos documentos que foram estornados para "Em Transito" (DUD_STATUS=2)
				If lRet .AND. Len(aChaveDocs) > 0
					For nCount := 1 To Len(aChaveDocs)
					
						DUD->(DbSetOrder(1)) // DUD_FILIAL+DUD_FILDOC+DUD_DOC+DUD_SERIE+DUD_FILORI+DUD_VIAGEM
						DUD->(dbSeek(xFilial('DUD') + aChaveDocs[nCount][1] + aChaveDocs[nCount][2] + aChaveDocs[nCount][3] + aChaveDocs[nCount][4] + aChaveDocs[nCount][5]))
						While !DUD->(Eof()) .AND. DUD->DUD_FILIAL == xFilial('DUD') .AND. ;
							   DUD->DUD_FILDOC	== aChaveDocs[nCount][1] .AND. ;
							   DUD->DUD_DOC	    == aChaveDocs[nCount][2] .AND. ;
							   DUD->DUD_SERIE	== aChaveDocs[nCount][3] .AND. ;
							   DUD->DUD_FILORI	== aChaveDocs[nCount][4] .AND. ;
							   DUD->DUD_VIAGEM	== aChaveDocs[nCount][5]
							
							RecLock("DUD", .F.)
								DUD->DUD_STATUS := StrZero(2,Len(DUD->DUD_STATUS)) //-- Em Transito
							MsUnLock()
							
							DUD->(dbSkip())					
						EndDo
					Next
				EndIf				
			EndIf
		EndIf
		
	EndIf
EndIf

If lMsErroAuto
	MostraErro()
	lRet:= .F.
EndIf

RestArea(aArea)
RestArea(aDUD)

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA350Sta³ Autor ³Andre Godoi	       	³ Data ³13.12.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o Status da tabela DFT, de acordo som os doc. da  ³±±
±±³			 ³ tabela filha DFV											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA350Sta()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA350Sta( cFilOri, cViagem)
Local cAliasQry := GetNextAlias()
Local lExisDFV  := AliasIndic('DFV')
Local aArea     := GetArea()

Default cFilOri := ""
Default cViagem := ""

If lExisDFV
	DFT->(DbSetOrder(1))
	
	cQuery := " SELECT "
	cQuery += " 	COUNT(DFV_DOC) INDICADO, 0 ENTREGUE, 0 ABERTO, DFV_NUMRED "
	cQuery += " 	FROM " + RetSqlName("DFV") + " DFV "
	cQuery += " INNER JOIN " + RetSqlName("DUD") + " DUD ON DUD.DUD_FILIAL='" + xFilial("DUD") + "'"
	cQuery += " 	AND DUD.DUD_FILDOC = DFV.DFV_FILDOC"
	cQuery += " 	AND DUD.DUD_DOC    = DFV.DFV_DOC"
	cQuery += " 	AND DUD.DUD_SERIE  = DFV.DFV_SERIE"
	cQuery += " 	AND DUD.DUD_FILORI ='" + cFilOri + "' "
	cQuery += " 	AND DUD.DUD_VIAGEM ='" + cViagem + "' "
	cQuery += " 	AND DUD.D_E_L_E_T_<>'*'"
	cQuery += " WHERE "
	cQuery += "		  	DFV.DFV_FILIAL = '" + xFilial("DFV") + "' "
	cQuery += " AND  	DFV.DFV_STATUS = '2' "
	cQuery += " AND	DFV.D_E_L_E_T_ = ' ' "
	cQuery += "	GROUP BY DFV_NUMRED "     
	cQuery += " UNION ALL "
	cQuery += " SELECT "
	cQuery += " 	0 INDICADO ,COUNT(DFV_DOC) ENTREGUE, 0 ABERTO, DFV_NUMRED "
	cQuery += " 	FROM " + RetSqlName("DFV") + " DFV "
	cQuery += " INNER JOIN " + RetSqlName("DUD") + " DUD ON DUD.DUD_FILIAL='" + xFilial("DUD") + "'"
	cQuery += " 	AND DUD.DUD_FILDOC = DFV.DFV_FILDOC"
	cQuery += " 	AND DUD.DUD_DOC    = DFV.DFV_DOC"
	cQuery += " 	AND DUD.DUD_SERIE  = DFV.DFV_SERIE"
	cQuery += " 	AND DUD.DUD_FILORI ='" + cFilOri + "' "
	cQuery += " 	AND DUD.DUD_VIAGEM ='" + cViagem + "' "
	cQuery += " 	AND DUD.D_E_L_E_T_<>'*'"
	cQuery += " WHERE "
	cQuery += "   	  	DFV.DFV_FILIAL = '" + xFilial("DFV") + "' "
	cQuery += " AND	DFV.DFV_STATUS = '3' "
	cQuery += " AND	DFV.D_E_L_E_T_ = ' ' "
	cQuery += "	GROUP BY DFV_NUMRED "     
	cQuery += " UNION ALL "
	cQuery += " SELECT "
	cQuery += " 	0 INDICADO , 0 ENTREGUE, COUNT(DFV_DOC) ABERTO, DFV_NUMRED "
	cQuery += " 	FROM " + RetSqlName("DFV") + " DFV "
	cQuery += " INNER JOIN " + RetSqlName("DUD") + " DUD ON DUD.DUD_FILIAL='" + xFilial("DUD") + "'"
	cQuery += " 	AND DUD.DUD_FILDOC = DFV.DFV_FILDOC"
	cQuery += " 	AND DUD.DUD_DOC    = DFV.DFV_DOC"
	cQuery += " 	AND DUD.DUD_SERIE  = DFV.DFV_SERIE"
	cQuery += " 	AND DUD.DUD_FILORI ='" + cFilOri + "' "
	cQuery += " 	AND DUD.DUD_VIAGEM ='" + cViagem + "' "
	cQuery += " 	AND DUD.D_E_L_E_T_<>'*'"
	cQuery += " WHERE "
	cQuery += "   	  	DFV.DFV_FILIAL = '" + xFilial("DFV") + "' "
	cQuery += " AND	DFV.DFV_STATUS = '1' "
	cQuery += " AND	DFV.D_E_L_E_T_ = ' ' "
	cQuery += "	GROUP BY DFV_NUMRED "     
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
				
	While (cAliasQry)->(!Eof())
		If DFT->( MsSeek( xFilial('DFT') + (cAliasQry)->DFV_NUMRED ) ) 
			RecLock('DFT', .F.)
			If DFT->DFT_QTDDOC == (cAliasQry)->INDICADO
				DFT->DFT_STATUS := StrZero( 2, Len( DFT->DFT_STATUS ) )
			ElseIf DFT->DFT_QTDDOC == (cAliasQry)->ENTREGUE
				DFT->DFT_STATUS := StrZero( 3, Len( DFT->DFT_STATUS ) )
			ElseIf DFT->DFT_QTDDOC == (cAliasQry)->ABERTO
				DFT->DFT_STATUS := StrZero( 1, Len( DFT->DFT_STATUS ) )
			EndIf
			MsUnLock()
		EndIf
		(cAliasQry)->(dbSkip())
	EndDo

	(cAliasQry)->(DbCloseArea())
EndIf

RestArea(aArea)

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSStatVei³ Autor ³ Richard Anderson      ³ Data ³17.11.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o status do veiculo                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSStatVei()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA350                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function TMSStatVei(cFilOri,cViagem,nOpcx,cAtivid,nVeic)

Local nCnt     := 0
Local cSeekDTR := ''
Local cCodVei  := ''
Local cAtivChg := SuperGetMV('MV_ATIVCHG',,'') //-- Atividade de Chegada de Viagem
Local cAtivSai := SuperGetMV('MV_ATIVSAI',,'') //-- Atividade de Saida de Viagem
Local cAtivRDP := SuperGetMv('MV_ATIVRDP',,'') //-- Atividade de Saida para retirada do Reboque
Local cAtivRTP := SuperGetMv('MV_ATIVRTP',,'') //-- Atividade de Retorno do Porto

Local aAreaDA3 := DA3->(GetArea())
Local aAreaDTR := DTR->(GetArea())

Default nVeic  := 3

DA3->(dbSetOrder(1))
DTR->(dbSetOrder(1))
DTR->(dbSeek(cSeekDTR := xFilial('DTR')+cFilOri+cViagem))

While DTR->(!Eof()) .And. DTR->(DTR_FILIAL+DTR_FILORI+DTR_VIAGEM) == cSeekDTR
	For nCnt := 1 To nVeic
		//-- Chegada porto: Atualizar status do 1o. cavalo para em filial somente sem data final.
		//-- Saida   porto: Atualizar status do 2o. cavalo para em viagem somente sem data final.
		If nVeic == 1
			If (cAtivid == cAtivSai .And. DTR->DTR_ITEM == '01' .Or. ;
				cAtivid == cAtivChg .And. DTR->DTR_ITEM <> '01')
				Exit
			EndIf
		EndIf
		//-- Alterar Status veiculo e reboques.
		cCodVei:= ''
		If nCnt == 1
			cCodVei := DTR->DTR_CODVEI
		ElseIf nCnt == 2 .And. !Empty(DTR->DTR_CODRB1)
			cCodVei := DTR->DTR_CODRB1
		ElseIf nCnt == 3 .And. !Empty(DTR->DTR_CODRB2)
			cCodVei := DTR->DTR_CODRB2
		EndIf
		If Empty(cCodVei)
			Exit
		Else
			If !DA3->(dbSeek(DTR->DTR_FILORI + cCodVei))
				If !DA3->(dbSeek(xFilial('DA3')+cCodVei))
					Help( ,, 'HELP',, "Não foi encontrado o veículo '" + AllTrim(cCodVei) + "' na filial de origem da viagem ou na filial corrente. Apontamento será cancelado.", 1, 0,)
					Exit
				EndIf
			EndIf
		EndIf
		If nOpcx == 3 //-- Apontamento
			If cAtivid == cAtivSai
				RecLock("DA3",.F.)
				DA3->DA3_STATUS := "3"  // Em Viagem
				DA3->DA3_FILVGA := cFilOri
				DA3->DA3_NUMVGA := cViagem
				DA3->DA3_FILATU := CriaVar("DA3_FILATU",.F.)
				MsUnLock()
			ElseIf cAtivid == cAtivChg
				RecLock("DA3",.F.)
				DA3->DA3_STATUS := "2"  // Em Filial
				DA3->DA3_FILVGA := ''
				DA3->DA3_NUMVGA := ''
				DA3->DA3_FILATU := cFilAnt
				MsUnLock()
			EndIf
		ElseIf nOpcx == 5 //-- Estorno
			If cAtivid == cAtivSai
				RecLock("DA3",.F.)
				DA3->DA3_STATUS := "2"  // Em Filial
				DA3->DA3_FILVGA := ''
				DA3->DA3_NUMVGA := ''
				DA3->DA3_FILATU := cFilAnt
				MsUnLock()
			ElseIf cAtivid == cAtivChg
				RecLock("DA3",.F.)
				DA3->DA3_STATUS := "3"  // Em Viagem
				DA3->DA3_FILVGA := cFilOri
				DA3->DA3_NUMVGA := cViagem
				DA3->DA3_FILATU := CriaVar("DA3_FILATU",.F.)
				MsUnLock()
			EndIf
		EndIf
	Next nCnt
	DTR->(dbSkip())
EndDo

RestArea(aAreaDA3)
RestArea(aAreaDTR)

Return NIL
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaHlp ³ Autor ³Leandro Paulino        ³ Data ³19.01.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajusta Helps                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustaHlp()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function AjustaHlp()

Local aHlpPor := {}
Local aHlpSpa := {}
Local aHlpEng := {}

Aadd (aHlpPor,"A operação não será finalizada")
Aadd (aHlpPor,"devido a quilometragem do veículo, ")
Aadd (aHlpPor,"não ter sido informada.")

Aadd (aHlpSpa,"La operación no se cerrará debido al ")
Aadd (aHlpSpa,"kilometraje del vehículo, no fue ")
Aadd (aHlpSpa, "informado.")

Aadd (aHlpEng,"The operation will not be finalized due ")
Aadd (aHlpEng,"to vehicle mileage, it was not informed.")

PutHelp("PTMSA35020",aHlpPor,aHlpEng,aHlpSpa,.F.)
PutHelp('PTMSA35033',{'Não existem registros para efetuar ',' o apontamento/estorno de operações! ','',''},{},{},.T.)

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}

Aadd(aHlpPor,"Reboque (Bem Filho) controlado pelo ")
Aadd(aHlpPor,"pai da estrutura.")

Aadd(aHlpSpa,"Trailer (Buena hijo ), controlada por el padre ")
Aadd(aHlpSpa,"de la estructura.")

Aadd(aHlpEng,"Trailer (Good son) by the driver, father")
Aadd(aHlpEng,"of the structure.")

PutHelp("PTMSA35027",aHlpPor,aHlpEng,aHlpSpa,.F.)

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}

Aadd(aHlpPor,"Apontamento esporádico não permitido.")
Aadd(aHlpPor,"A viagem já está cancelada!")

Aadd(aHlpSpa,"Apuntadores no esporádico permitido.")
Aadd(aHlpSpa,"El viaje se cancela!")

Aadd(aHlpEng,"Pointing sporadic not allowed.")
Aadd(aHlpEng,"The trip is canceled!")

PutHelp("PTMSA35028",aHlpPor,aHlpEng,aHlpSpa,.F.)

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}

Aadd(aHlpPor,"Apontamento esporádico não permitido.")
Aadd(aHlpPor,"A viagem já está encerrada!")

Aadd(aHlpSpa,"Apuntadores no esporádico permitido.")
Aadd(aHlpSpa,"El viaje ha terminado!")

Aadd(aHlpEng,"Pointing sporadic not allowed.")
Aadd(aHlpEng,"The trip is over!")

PutHelp("PTMSA35029",aHlpPor,aHlpEng,aHlpSpa,.F.)

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}

Aadd(aHlpPor,'O apontamento esporádico só é ')
Aadd(aHlpPor,'permitido para atividades de ')
Aadd(aHlpPor,'descanso e/ou refeição. ')

Aadd(aHlpSpa,'El nombramiento sólo se permite ')
Aadd(aHlpSpa,'actividades esporádicas de reposo ')
Aadd(aHlpSpa,'y / o comida.')

Aadd(aHlpEng,'The appointment is only allowed ')
Aadd(aHlpEng,'sporadic activities to rest ')
Aadd(aHlpEng,'and / or meal.')

PutHelp("PTMSA35030",aHlpPor,aHlpEng,aHlpSpa,.F.)

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}

Aadd(aHlpPor,'A atividade deve estar informada nos ')
Aadd(aHlpPor,' parâmetros MV_ATIVREF para refeição ')
Aadd(aHlpPor,' ou MV_ATIVDES para descanso.')

Aadd(aHlpSpa,'La actividad debe ser informada de ')
Aadd(aHlpSpa,'los parámetros MV_ATIVREF para comida')
Aadd(aHlpSpa,' o MV_ATIVDES para descansar.')

Aadd(aHlpEng,'The activity must be informed in ')
Aadd(aHlpEng,'parameters MV_ATIVREF for meal or ')
Aadd(aHlpEng,'MV_ATIVDES for rest.')

PutHelp("STMSA35030",aHlpPor,aHlpEng,aHlpSpa,.F.)

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}

Aadd(aHlpPor,'Apontamento esporádico deve estar ')
Aadd(aHlpPor,'entre a primeira data prevista e ')
Aadd(aHlpPor,'última prevista dessa viagem. ')

Aadd(aHlpSpa,'Señalando esporádico debe estar ')
Aadd(aHlpSpa,'entre las primera y última fecha ')
Aadd(aHlpSpa,'planeamos este viaje.')

Aadd(aHlpEng,'Pointing sporadic must be between ')
Aadd(aHlpEng,'the first and last date planned ')
Aadd(aHlpEng,'this trip.')

PutHelp("PTMSA35031",aHlpPor,aHlpEng,aHlpSpa,.F.)

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}
Aadd(aHlpPor,'Ajuste a data e hora prevista. ')
Aadd(aHlpSpa,'Ajuste la fecha y hora programada.')
Aadd(aHlpEng,'Set the date and time scheduled.')
PutHelp("STMSA35031",aHlpPor,aHlpEng,aHlpSpa,.F.)

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}
Aadd(aHlpPor,'MDF-e não autorizado ou não enviado.')
Aadd(aHlpSpa,'MDF-e no autorizado o no enviado')
Aadd(aHlpSpa,'para Sefaz')
Aadd(aHlpEng,'MDF-e not authorized or not sent')
Aadd(aHlpEng,'to Sefaz.')
PutHelp("PTMSA35032",aHlpPor,aHlpEng,aHlpSpa,.T.)

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}
Aadd(aHlpPor,'Verificar o motivo da não autorização ou')
Aadd(aHlpPor,'o motivo de não enviar para Sefaz no')
Aadd(aHlpPor,'monitor')

Aadd(aHlpSpa,'Verificar el motivo de la no autorizacion e')
Aadd(aHlpSpa,'motivo de no enviar para Sefaz en el monitor.')

Aadd(aHlpEng,'Check reason not to be authorized or sent')
Aadd(aHlpEng,'to Sefaz in the monitor.')

PutHelp("STMSA35032",aHlpPor,aHlpEng,aHlpSpa,.T.)

// HELP's referentes a integração com a Venture

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}
Aadd(aHlpPor,'O Apontamento não será efetuado ')
Aadd(aHlpPor,'pois existem documentos em processo ')
Aadd(aHlpPor,'de descarregamento !')

PutHelp("STMSA35033",aHlpPor,aHlpEng,aHlpSpa,.T.)
//--------------------------------------------------------

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}
Aadd(aHlpPor,'O Apontamento não será efetuado ')
Aadd(aHlpPor,'pois existem documentos em processo ')
Aadd(aHlpPor,'de carregamento !')

PutHelp("STMSA35034",aHlpPor,aHlpEng,aHlpSpa,.T.)
//--------------------------------------------------------

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}
Aadd(aHlpPor,'O Estorno não será efetuado ')
Aadd(aHlpPor,'pois existem documentos em processo ')
Aadd(aHlpPor,'de descarregamento !')

PutHelp("STMSA35035",aHlpPor,aHlpEng,aHlpSpa,.T.)
//--------------------------------------------------------

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}
Aadd(aHlpPor,'O Estorno não será efetuado ')
Aadd(aHlpPor,'pois existem documentos em processo ')
Aadd(aHlpPor,'de carregamento !')

PutHelp("STMSA35036",aHlpPor,aHlpEng,aHlpSpa,.T.)

//--------------------------------------------------------

aHlpPor := {}
aHlpSpa := {}
aHlpIng := {}

Aadd(aHlpPor,'Antes de realizar este apontamento é ')
Aadd(aHlpPor,'necessário realizar apontamento de ')
Aadd(aHlpPor,'Fim de Viagem (FV) para: ')

PutHelp("PTMSA35038",aHlpPor,aHlpEng,aHlpSpa,.T.)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSX3 ³ Autor ³Caio Murakami          ³ Data ³23.02.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajusta SX3   								          ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustaSX3()	               	                         ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                         ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function AjustaSX3()  
Local aArea    := GetArea()
Local aAreaSX3 := SX3->( GetArea() )

dbSelectArea("SX3")
dbSetOrder(2)

If MsSeek("DTW_DATPRE") .And. SX3->X3_VISUAL == "V"
	RecLock('SX3', .F.)
	SX3->X3_VISUAL := "A" 
	SX3->X3_WHEN 	:= "INCLUI"
	MsUnlock()
EndIf
If MsSeek("DTW_HORPRE") .And. SX3->X3_VISUAL == "V"
RecLock('SX3', .F.)
	SX3->X3_VISUAL := "A" 
	SX3->X3_WHEN 	:= "INCLUI"
	MsUnlock()
EndIf
If MsSeek("DTW_ATIVID") .And. SX3->X3_VISUAL == "V"
	RecLock('SX3', .F.)
	SX3->X3_VISUAL := "A"
	SX3->X3_F3		:= "L3" 
	SX3->X3_TRIGGER:= "S"
	SX3->X3_WHEN 	:= "INCLUI"
	MsUnlock()
EndIf

If MsSeek("DUV_ODOSR1") .And. !SX3->X3_RESERV == "’€"
	RecLock('SX3', .F.)
	SX3->X3_RESERV := "’€"
	MsUnlock()
EndIf
If MsSeek("DUV_ODOSR2") .And. !SX3->X3_RESERV == "’€"
	RecLock('SX3', .F.)
	SX3->X3_RESERV := "’€"
	MsUnlock()
EndIf
If MsSeek("DUV_ODOVEI") .And. !SX3->X3_RESERV == "’€"
	RecLock('SX3', .F.)
	SX3->X3_RESERV := "’€"
	MsUnlock()
EndIf
If MsSeek("DUV_ODORB1") .And. !SX3->X3_RESERV == "’€"
	RecLock('SX3', .F.)
	SX3->X3_RESERV := "’€"
	MsUnlock()
EndIf
If MsSeek("DUV_ODORB2") .And. !SX3->X3_RESERV == "’€"
	RecLock('SX3', .F.)
	SX3->X3_RESERV := "’€"
	MsUnlock()
EndIf
If MsSeek("DUV_ODOER1") .And. !SX3->X3_RESERV == "’€"
	RecLock('SX3', .F.)
	SX3->X3_RESERV := "’€"
	MsUnlock()
EndIf
If MsSeek("DUV_ODOER2") .And. !SX3->X3_RESERV == "’€"
	RecLock('SX3', .F.)
	SX3->X3_RESERV := "’€"
	MsUnlock()
EndIf

RestArea(aArea)
RestArea(aAreaSX3)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSX7 ³ Autor ³ Caio Murakami         ³ Data ³23/02/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Acerta os gatilhos                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSX7()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA350                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AjustaSX7()
Local aArea	:= GetArea()

dbSelectArea("SX7")
dbSetOrder(1) 

If !dbSeek("DTW_ATIVID")
	RecLock("SX7", .T. )      
	SX7->X7_CAMPO   	:= "DTW_ATIVID"
	SX7->X7_SEQUENC   := "001"
	SX7->X7_REGRA     := 'Tabela("L3",M->DTW_ATIVID,.F.) ' 
	SX7->X7_CDOMIN    := "DTW_DESATI"
	SX7->X7_TIPO      := "P"
	SX7->X7_SEEK      := "N"
	SX7->X7_PROPRI    := "S"
	MsUnLock()
EndIf


RestArea( aArea )

Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TMA350VEsp³ Autor ³ Caio Murakami        ³ Data ³ 23/02/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Valida apontamento esporádio                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMA350VEsp(ExpC1,ExpC2,ExpC3)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Filial Origem da Viagem                            ³±±
±±³          ³ ExpC2 = Viagem                                 			  ³±±
±±³          ³ ExpC3 = Sequencia da Operacao                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA350                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMA350VEsp(cFilOri,cViagem,cSequen, lVldVge , dDatPre , cHorPre )
Local lRet 			:= .T.
Local aAreaDTW    	:= {}
Local dDatDe		:= CToD("")
Local cHorDe		:= ""
Local dDatAte		:= CToD("")
Local cHorAte		:= ""

Default lVldVge 	:= .F. //-- Valida viagem 
Default cSequen	:= ""

If lVldVge 

   lRet := TMSChkViag(cFilOri, cViagem, .F., .F., .F., .F., .F., .F., .F., .F., .F., , .F., .T., .F., .F., .F., .F., ,  )
   
Else

	aAreaDTW    := DTW->( GetArea() )
	If !Empty(cSequen)
		DTW->( dbSetOrder(1) ) 
		If DTW->( MsSeek( xFilial("DTW") + cFilOri + cViagem + cSequen ) )  
			lRet := .F.
		EndIf 
			      
	Else
		DTW->( dbSetOrder(1) ) 
		If DTW->( MsSeek( xFilial("DTW") + cFilOri + cViagem  ) )  
	  		dDatDe := DTW->DTW_DATPRE
			cHorDe := DTW->DTW_HORPRE	
			
			DTW->( dbSeek( xFilial('DTW') + cFilOri + cViagem + 'z', .T. ) )
			DTW->( dbSkip(-1) )
			If DTW->( !Eof() ) .And. DTW->(DTW_FILIAL+DTW_FILORI+DTW_VIAGEM) == xFilial("DTW") + cFilOri + cViagem
			   dDatAte 	:= DTW->DTW_DATPRE
				cHorAte 	:= DTW->DTW_HORPRE	
			Else
			   dDatAte 	:= dDatDe
				cHorAte 	:= dHorDe
			EndIf				
		   If !(DtoS(dDatPre) + cHorPre >= DtoS(dDatDe)+cHorDe .And. DtoS(dDatPre) + cHorPre <= DToS(dDatAte) + cHorAte)
		   	lRet := .F.
		   	Help('',1,'TMSA35031') //-- Apontamento esporádico deve estar entre a primeira data prevista e última prevista dessa viagem. 
		   EndIf
		EndIf 
	
	EndIf
	RestArea(aAreaDTW) 
	
EndIf

Return lRet	


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA350Apt³ Autor ³ Caio Murakami        ³ Data ³07.02.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza apontamento de refeicao e descanso			    	  ´±±
±±³ 			 ³	para a jornada do motorista										  ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA350Apt()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA350                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
   
Static Function TMSA350Apt(cFilOri, cViagem, nOpcx, cAtivid, dDatIni, cHorIni, dDatRea, cHorRea )
Local aArea			:= GetArea()
Local aAreaDTR 		:= DTR->( GetArea() )
Local aAreaDUP		:= DUP->( GetArea() )   
Local cChaveDUP		:= ""
Local aCodMot		:= {} 
Local aCab			:= {}
Local aItens		:= {} 
Local aItemDEW   	:= {}
Local nCount		:= 0
Local nAux			:= 0
Local cAptJor  		:= ""
Local lFimApont		:= .F.  
Local lAponta		:= .T.
Local dData	  		:= dDatIni
Local cHora			:= cHorIni 
Local cAtivDes		:= GetMv('MV_ATIVDES',,'')
Local cAtivRef		:= GetMv('MV_ATIVREF',,'')
Local cAtivChg   	:= GetMV('MV_ATIVCHG',,'')
Local cAtivSai   	:= GetMV('MV_ATIVSAI',,'')
Local nI			:= 0    
Local aErro			:= {}
Local lRet			:= .T.
Local dIniVge     := CToD("")
Local cQuery      := ""
Local cAliasQry   := ""

//-- Busca motoristas da viagem 
DUP->( dbSetOrder(1) ) //-- DUP_FILIAL+DUP_FILORI+DUP_VIAGEM
If DUP->( MsSeek( cChaveDUP := xFilial("DUP") + cFilOri + cViagem )) 
	While DUP->( !Eof() ) .And. DUP->(DUP_FILIAL+DUP_FILORI+DUP_VIAGEM) == cChaveDUP 
   	Aadd( aCodMot , DUP->DUP_CODMOT )	   	   
   	DUP->( dbSkip() )
	EndDo
EndIf

If nOpcx <> 5  

	If !Empty(cHorRea)	
		lFimApont 	:= .T.
	EndIf 
	
	If lFimApont
		//-- Descanso
		If cAtivid == cAtivDes
			cAptJor := "ID" //-- Inicio Descanso
		//-- Refeicao
		ElseIf cAtivid == cAtivRef
			cAptJor := "IR" //-- Inicio Refeica
		ElseIf cAtivid == cAtivChg
		 	cAptJor := "FV" //-- Fim Viagem    
		ElseIf cAtivid == cAtivSai 
		   cAptJor := "IV" //-- Inicio Viagem 
		EndIf
	Else
		//-- Descanso
		If cAtivid == cAtivDes
			cAptJor := "ID" //-- Fim Descanso
		//-- Refeicao
		ElseIf cAtivid == cAtivRef
			cAptJor := "IR" //-- Fim Refeicao
		ElseIf cAtivid == cAtivChg
		 	lAponta := .F.
		ElseIf cAtivid == cAtivSai 
		   lAponta := .F.
		EndIf
	EndIf  
	
EndIf   

If lAponta
	If cAtivid == cAtivChg
		cAliasQry := GetNextAlias()
	   cQuery := " SELECT MAX(DTW_DATREA) DTW_DATREA " 
	   cQuery += "  FROM " + RetSQLName("DTW") 
	   cQuery += " WHERE DTW_FILIAL = '" + xFilial("DTW") + "' " 
	   cQuery += "   AND DTW_FILORI = '" + cFilOri  + "' " 
	   cQuery += "   AND DTW_VIAGEM = '" + cViagem  + "' "
	   cQuery += "   AND DTW_ATIVID = '" + cAtivSai + "' "
	   cQuery += "   AND D_E_L_E_T_ = ' ' " 
	   cQuery := ChangeQuery(cQuery)
	   dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),(cAliasQry),.F.,.T.)  
	   If (cAliasQry)->(!Eof())
	   	dIniVge := SToD((cAliasQry)->DTW_DATREA)
		EndIf
		(cAliasQry)->(dbCloseArea())
		RestArea(aArea)
	EndIf				   	
                    
	For nCount := 1 To Len(aCodMot)
		aCab 		:= {}
		aItens	:= {}
		
		If nOpcx <> 5
			
			DA4->( dbSetOrder(1) )
			If DA4->( MsSeek( xFilial("DA4") + aCodMot[nCount] ) )
				Aadd( aCab, {"DA4_COD", aCodMot[nCount], Nil } )
				
				aItemDEW := {}
				dData 	:= dDatIni
				cHora	   := cHorIni
				
				AO35SetVar( Iif(!Empty(dIniVge),dIniVge,dData), dDataBase )
							
				For nI := 1 To 2
					DEW->( dbSetOrder(1) )
					If !DEW->( MsSeek( xFilial("DEW") + aCodMot[nCount] + cAptJor + DtoS(dData) + cHora ) )
						
						Aadd( aItemDEW, {"DEW_APTJOR", cAptJor 	, Nil } )
						Aadd( aItemDEW, {"DEW_DATAPT", dData 		, Nil } )
						Aadd( aItemDEW, {"DEW_HORAPT", cHora		, Nil } )
						Aadd( aItemDEW, {"DEW_FILORI", cFilOri 	, Nil } )
						Aadd( aItemDEW, {"DEW_VIAGEM", cViagem 	, Nil } )
						Aadd( aItemDEW, {"DEW_TIPAPT", "1" 			, Nil } ) //-- Apontamento automatico
						Aadd(aItens,aClone(aItemDEW))
						
					EndIf
					
					If lFimApont .And. ( cAtivid == cAtivDes .Or. cAtivid == cAtivRef )
						aItemDEW := {}
						dData		:= dDatRea
						cHora		:= cHorRea
						
						//-- Descanso
						If cAtivid == cAtivDes
							cAptJor := "FD"
							//-- Refeicao
						ElseIf cAtivid == cAtivRef
							cAptJor := "FR"
						EndIf
					Else
						Exit
					EndIf
				Next nI
				
				If Len(aItens) > 0
					TMSMdlAuto( aCab , aItens , 4 , "TMSAO35" , "OMSA040_DA4" , "MdGridDEW" , "DA4" , "DEW",, STR0044 ) //-- "Controle de Jornada de Trabalho"
				EndIf
				
			EndIf
		Else
			lAponta := .T.
			DEW->( dbSetOrder(1) ) //-- DEW_FILIAL+DEW_CODMOT+DEW_APTJOR+DTOS(DEW_DATAPT)+DEW_HORAPT
			nAux    := 1
			
			DA4->( DbSetOrder( 1 ) )
			DA4->( DbSeek( xFilial( 'DA4' ) + aCodMot[nCount] ) )
			
			AO35SetVar( dDatRea, dDataBase )
			
			oModel := FwLoadModel( 'TMSAO35' )
			oModel:SetOperation( MODEL_OPERATION_UPDATE )
			oModel:Activate()
			
			While lAponta
				
				dData := dDatIni
				cHora	:= cHorIni
				
				If cAtivid == cAtivChg
					cAptJor 	:= "FV" //-- Fim Refeicao
					lAponta	:= .F.
				ElseIf cAtivid == cAtivSai
					cAptJor 	:= "IV" //-- Inicio Viagem
					lAponta	:= .F.
				EndIf
				
				If lAponta
					//-- Descanso
					If cAtivid == cAtivDes
						If nAux == 1
							cAptJor 	:= "FD" //-- Fim Descanso
							dData 	:= dDatRea
							cHora		:= cHorRea
						Else
							cAptJor 	:= "ID" //-- Inicio Descanso
							lAponta 	:= .F.
							dData		:= dDatIni
							cHora   	:= cHorIni
						EndIf
						//-- Refeicao
					ElseIf cAtivid == cAtivRef
						If nAux == 1
							cAptJor 	:= "FR" //-- Fim Refeicao
							dData 	:= dDatRea
							cHora		:= cHorRea
						Else
							cAptJor 	:= "IR" //-- Inicio Refeicao
							lAponta 	:= .F.
							dData		:= dDatIni
							cHora   	:= cHorIni
						EndIf
					EndIf
				EndIf
				
				oModel:GetModel( 'MdGridDEW' ):SeekLine( {  {"DEW_APTJOR", cAptJor  }  } )
				lRet := oModel:GetModel( 'MdGridDEW' ):DeleteLine()
				
				nAux++
			EndDo
			
			lRet := oModel:VldData()
			If lRet
				lRet := oModel:CommitData()
			EndIf
			If !lRet
				aErro := oModel:GetErrorMessage()
				
				AutoGrLog( 'STR0061' + ' [' + AllToChar( aErro[1] ) + ']' ) //-- "Id do formulário de origem:"
				AutoGrLog( 'STR0062' + ' [' + AllToChar( aErro[2] ) + ']' )  //-- "Id do campo de origem: "
				AutoGrLog( 'STR0063' + ' [' + AllToChar( aErro[3] ) + ']' )  //-- "Id do formulário de erro: "
				AutoGrLog( 'STR0064' + ' [' + AllToChar( aErro[4] ) + ']' )  //-- "Id do campo de erro: "
				AutoGrLog( 'STR0065' + ' [' + AllToChar( aErro[5] ) + ']' )  //-- "Id do erro: "
				AutoGrLog( 'STR0066' + ' [' + AllToChar( aErro[6] ) + ']' )  //-- "Mensagem do erro: "
				AutoGrLog( 'STR0067' + ' [' + AllToChar( aErro[7] ) + ']' )  //-- "Mensagem da solução: "
				AutoGrLog( 'STR0068' + ' [' + AllToChar( aErro[8] ) + ']' )  //-- "Valor atribuído: "
				AutoGrLog( 'STR0069' + ' [' + AllToChar( aErro[9] ) + ']' )  //-- "Valor anterior: "
				
				MostraErro()
			EndIf
			// Desativamos o Model
			oModel:DeActivate()
			
		EndIf
	Next nCount
	
EndIf


RestArea( aAreaDUP )
RestArea( aAreaDTR )
RestArea( aArea    )
Return NIL

//06/05/13
Function TM350VerDc( cFilOri , cViagem , cFilAtiv )

	Local lRet 		:= .T.
	
	Local cChaveDUD	:= ""
	
	Local aAreaDUD	:= DUD->( GetArea() )
	
	Local nDocFil	:= 0
	Local nDocTot	:= 0
	
	DUD->( dbSetOrder(2) )
	DUD->( dbSeek( cChaveDUD := (xFilial("DUD")+cFilOri+cViagem) ) )
	While DUD->(!Eof()) .And. DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == cChaveDUD
		If AllTrim(DUD->DUD_FILDCA) == AllTrim(cFilAtiv)
			nDocFil++ //Documentos que serão descarregados na filial de chegada
		EndIf
		nDocTot++ //Total de documentos da viagem
		DUD->(dbSkip())
	EndDo
	
	If nDocFil != nDocTot
		lRet := .F. // Não finaliza a viagem no OpenSil
	EndIf
	
	RestArea(aAreaDUD)
	
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Tmsa350Cor³ Autor ³ Leandro Paulino       ³ Data ³30/10/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta Legenda do Browser                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Tmsa350Cor()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA350                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Tmsa350Cor()
Local aCores := {}

	AAdd(aCores,{"DTW_STATUS=='1'","BR_VERDE"		})	//-- Em Aberto
	AAdd(aCores,{"DTW_STATUS=='2'","BR_VERMELHO"	})	//-- Encerrado
	AAdd(aCores,{"DTW_STATUS=='9'","BR_PRETO"		})	//-- Cancelado

Return aCores 


//-------------------------------------------------------------------
/*/{Protheus.doc} RetCar350
Função que retorna o valor da variável static lCarreg350.

@class
@author	Alexandre Yukio Arume
@version	1.0
@since		12/02/2015
@return	

@sample

/*/
//------------------------------------------------------------------- 
Function RetCar350()

Return lCarreg350

//==========================================================================================
/*/{Protheus.doc} IntegDef(cXml, cTypeTrans, cTypeMessage)
FUNÇÃO DE ENVIO DE MENSAGEM UNICA - Apontamento de Operações
@class
@author Paulo Henrique Corrêa Cardoso
@version    1.0
@since      26/11/15
@return     aRet //Indica se a mensagem foi processada com sucesso/Xml de retorno da funcao
@Param  	cXml 
@Param		nTypeTrans
@Param     cTypemessage
@sample
/*/
//==========================================================================================
Static Function IntegDef( cXML, cTypeTrans, cTypeMessage )

Local aRet := {}		// Recebe o Retorno

aRet := TMSI350(cXml, cTypeTrans, cTypeMessage)

Return aRet

//==========================================================================================
/*/{Protheus.doc} A350JbIntg(cEmp,cFil,lRpc,cFilOri,cViagem,cSequen,lEstorno)
Executa a IntegDef via StartJob
@class
@author Paulo Henrique Corrêa Cardoso	
@version    1.0
@since      08/02/16
@Param  	cEmp 
@Param		cFil
@Param      lRpc
@Param      cFilOri
@Param      cViagem
@Param      cSequen
@Param      lEstorno

@sample
/*/
//==========================================================================================
Function A350JbIntg(cEmp,cFil,lRpc,cFilOri,cViagem,cSequen,lEstorno)

Private lA350IntEs := lEstorno

Default lRPC 		:= .F.

If lRPC
	RpcSetType(3)
	RpcSetEnv(cEmp,cFil,,,"TMS",, , /*lShowFinal*/, /*lAbend*/, .T. /*lOpenSX*/, /*lConnect*/)
Endif

dbSelectArea("DTW")
DTW->(dbSetOrder(1))
If DTW->( DbSeek( FwxFilial("DTW")+ cFilOri + cViagem + cSequen) )
	FwIntegDef("TMSA350",,,,"TMSA350")
EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TM350VgApA ³ Autor ³ Marcelo Nunes        ³ Data ³ 27/02/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica se o motorista da viagem esta em alguma outra     ³±±
±±³          ³ viagem que ainda possui o apontamento de chegada da viagem ³±±
±±³          ³ em aberto.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TM350VgApA(cFilOri,cViagem)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cFilOri = Filial Origem da Viagem Atual                    ³±±
±±³          ³ cViagem = Viagem Atual                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Array contendo Viagem e motorista                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TM350VgApA(cFilOri, cViagem)
Local aVgApAbert := {}
Local cQuery := ""
Local cAliasQry := GetNextAlias()
Local cAtivChg  := SuperGetMV('MV_ATIVCHG',,'')
Local cDatIni   := SPACE(TamSX3("DTW_DATINI")[1])

	cQuery := " SELECT A.DEW_VIAGEM, B.DA4_COD, B.DA4_NOME "
	cQuery += " FROM "+ RetSqlName("DEW")+ " A "
	cQuery += " LEFT JOIN "+ RetSqlName("DA4")+ " B "
	cQuery += " ON B.DA4_COD = A.DEW_CODMOT"
	cQuery += " WHERE A.DEW_FILIAL = '" + xFilial("DEW") + "' "	
	cQuery += " AND A.DEW_VIAGEM <> '" + cViagem  + "' "
	cQuery += " AND A.DEW_APTJOR = 'IV' "
	cQuery += " AND A.DEW_CODMOT IN (SELECT DISTINCT X1.DUP_CODMOT "
	cQuery += "                      FROM "+ RetSqlName("DUP")+ " X1 "
	cQuery += "                	     WHERE X1.DUP_FILIAL = '" + xFilial("DUP") + "' "
	cQuery += "                      AND X1.DUP_FILORI = '" + cFilOri  + "' "
	cQuery += "                      AND X1.DUP_VIAGEM = '" + cViagem  + "' "	
	cQuery += "                      AND X1.D_E_L_E_T_ <> '*') "
	cQuery += " AND NOT EXISTS(SELECT 1 " 
	cQuery += "                FROM "+ RetSqlName("DEW")+ " X2 "
	cQuery += "                WHERE X2.DEW_FILIAL = '" + xFilial("DEW") + "' " 
	cQuery += "                AND X2.DEW_CODMOT = A.DEW_CODMOT "
	cQuery += "                AND X2.DEW_FILORI = A.DEW_FILORI "
	cQuery += "                AND X2.DEW_VIAGEM = A.DEW_VIAGEM "
	cQuery += "                AND X2.DEW_APTJOR = 'FV' "
	cQuery += "                AND X2.D_E_L_E_T_ <> '*') "
	cQuery += " AND EXISTS(SELECT 1 "
	cQuery += "            FROM "+ RetSqlName("DTW")+ " X3 "
	cQuery += "            WHERE X3.DTW_FILIAL = '" + xFilial("DTW") + "' "
	cQuery += "            AND X3.DTW_FILORI = A.DEW_FILORI "
	cQuery += "            AND X3.DTW_VIAGEM = A.DEW_VIAGEM "
	cQuery += "            AND ISNULL(X3.DTW_DATINI,'"+cDatIni+"') = '"+ cDatIni +"'"
	cQuery += "            AND X3.DTW_ATIVID = '" + cAtivChg + "'"
	cQuery += "            AND X3.D_E_L_E_T_ <> '*') "
	cQuery += " AND A.D_E_L_E_T_ <> '*' "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	While (cAliasQry)->(!Eof())
		AAdd( aVgApAbert, "Viagem: " + AllTrim((cAliasQry)->DEW_VIAGEM) + " / " + "Motorista: " + (cAliasQry)->DA4_COD + "-" + AllTrim((cAliasQry)->DA4_NOME))
		(cAliasQry)->(dbSkip())		
	EndDo
	(cAliasQry)->(DbCloseArea())

Return aVgApAbert
#Include 'TmsA170.ch'
#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA170  ³ Autor ³ Antonio C Ferreira    ³ Data ³22.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Lote de Entrada de Notas Fiscais.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA170(xAutoCab,nOpcAuto)

Local aCores    := {}
Local cLotNfc   := ''
Local aRet

Private cCadastro	:= STR0001		//"Lote de Entrada de Notas Fiscais."
Private aRotina		:= MenuDef()

Private l170Auto	:= xAutoCab <> NIL
Private aAutoCab	:= {}

Default xAutoCab    := {}
Default nOpcAuto    := 3

Aadd(aCores,{"DTP_STATUS=='1'",'BR_AMARELO'	})	// Aberto
Aadd(aCores,{"DTP_STATUS=='2'",'BR_VERDE'	})	// Digitado
Aadd(aCores,{"DTP_STATUS=='3'",'BR_AZUL'	})	// Calculado
Aadd(aCores,{"DTP_STATUS=='4'",'BR_VERMELHO'})		// Bloqueado
Aadd(aCores,{"DTP_STATUS=='5'",'BR_LARANJA' })	// Erro de Gravacao
Aadd(aCores,{"DTP_STATUS=='6'",'BR_MARROM' 	})	// Bloqueado para conferência 
Aadd(aCores,{"DTP_STATUS=='7'",'BR_VIOLETA' })	// Bloqueado para falha

AjustaSx3()
AjustaHlp()

If	!l170Auto
	mBrowse(6,1,22,75,'DTP',,,,,,aCores)
Else
	lMsHelpAuto := .T.
	aAutoCab    := xAutoCab
	MBrowseAuto(nOpcAuto,Aclone(aAutoCab),'DTP')
	cLotNfc := DTP->DTP_LOTNFC
EndIf

RetIndex('DTP')

Return(cLotNfc)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA170Mnt³ Autor ³ Antonio C Ferreira    ³ Data ³22.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Lote de Entrada de Notas Fiscais.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA170Mnt(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

Function TMSA170Mnt( cTmsAlias, nTmsReg, nTmsOpcx, aEstrutura )

Local cServico, cTarefa, nA, lGet

//-- EnchoiceBar
Local aTmsVisual
Local aTmsAltera
Local aTmsButtons	  := {}
Local aTelOld		  := Iif( Type('aTela') == 'A', aClone( aTela ), {} )
Local aGetOld		  := Iif( Type('aGets') == 'A', aClone( aGets ), {} )
Local nOpca			  := 0
Local oTmsEnch

//-- Dialog
Local cCadOld		  := Iif( Type('cCadastro') == 'C', cCadastro, '' )
Local oTmsDlgEsp
//-- GetDados
Local aHeaOld		  := Iif( Type('aHeader') == 'A', aClone( aHeader ), {} )
Local aColOld		  := Iif( Type('aCols') == 'A', aClone( aCols ), {} )
Local NOld          := Iif( Type('N') == 'N', N, 0 )
Local aNoFields	  := {}
Local nCntFor	     := 0
Local lNaoExcluir   := .F.
Local nMaximoLinhas := 0
//-- Controle de dimensoes de objetos
Local aObjects		  := {}
Local aInfo			  := {}
//-- Checkbox
Local oAllMark
Local dDataTMS := GetMv("MV_DATATMS",.F.,CtoD(''))  
Local lDataVld := dDataBase <= dDataTMS

//-- Valida Integridade do DTP
Local aAreaDTP:= DTP->(GetArea())
Local cFilOri := ''
Local cLotNfc := ''
//-- EnchoiceBar
Private aTela[0][0]
Private aGets[0]
//-- GetDados
Private aHeader	  := {}
Private aCols		  := {}
Private oTmsGetD
Private aTmsPosObj  := {}
//-- Checkbox
Private lAllMark	  := .T.   // Usado para o controle da repeticao do campo memo DTP_MOTIVO. NAO TROQUE PARA LOCAL!!!


DEFAULT cTmsAlias   := 'DTP'
DEFAULT nTmsReg	  := 1
DEFAULT nTmsOpcx	  := 2
DEFAULT aEstrutura  := {}

AjustaSx3()
AjustaHlp()

l170Auto := Iif(Type('l170Auto') == 'U',.F.,l170Auto)
If	!l170Auto
	If (nTmsOpcx >= 4) .And. !(AllTrim(DTP->DTP_STATUS) $ "1/2/6/7")
		Help(" ", 1, "TmsA17001") // "O Lote de Entrada ja foi Calculado ou Encerrado, nao e possivel manipular o mesmo."
		Return .F.  
   ElseIf lDataVld
	   Help ( " ", 1, "FECHATMS" )  
		Return( .F. )			
	ElseIf DTP->DTP_FILORI <> cFilAnt
		If nTmsOpcx == 4 //--Alterar
			Help("",1,"TMSA17011",,STR0015 + DTP->DTP_FILORI + " / " + STR0016 + DTP->DTP_LOTNFC,4,0) //--Nao e permitido alterar um Lote de outra Filial ### "Filial Origem" ### "Lote"
			Return .F.
		ElseIf nTmsOpcx == 5 //--Excluir
			Help("",1,"TMSA17012",,STR0015 + DTP->DTP_FILORI + " / " + STR0016 + DTP->DTP_LOTNFC,4,0) //--Nao e permitido excluir um Lote de outra Filial ### "Filial Origem" ### "Lote"
			Return .F.
		EndIf
	EndIf
EndIf

//-- Configura variaveis da Enchoice
RegToMemory( cTmsAlias, INCLUI )

If INCLUI
	//-- Ajusta SXE e SXF caso estejam corrompidos.
	//-- Protecao para nao duplicar o numero do lote dentro da filial de origem.
	cFilOri := M->DTP_FILORI
	cLotNfc := M->DTP_LOTNFC
	cMay 	:= AllTrim(xFilial('DTP'))+cFilOri+cLotNfc
	FreeUsedCode()
	DTP->( DbSetOrder( 2 ) ) //-- DTP_FILIAL+DTP_FILORI+DTP_LOTNFC
	While DTP->(MsSeek(xFilial('DTP')+cFilOri+cLotNfc)) .Or. !MayIUseCode(cMay)
		ConfirmSx8()
		cLotNfc := CriaVar("DTP_LOTNFC")
		FreeUsedCode()
		cMay := AllTrim(xFilial('DTP'))+cFilOri+cLotNfc
	EndDo
	M->DTP_FILORI := cFilOri
	M->DTP_LOTNFC := cLotNfc
	If IsInCallStack('TMSAF76') .And. Type('M->DTC_NUMSOL') <> 'U'
		M->DTP_NUMSOL := M->DTC_NUMSOL
	EndIf	
	RestArea( aAreaDTP )
EndIf
cCadastro:= STR0001 //"Lote de Entrada de Notas Fiscais."


If	!l170Auto
	DC5->(DbSetOrder(1))  // DC5_FILIAL+DC5_SERVIC+DC5_ORDEM
	DC6->(DbSetOrder(1))  // DC6_FILIAL+DC6_TAREFA+DC6_ORDEM

	cServico := GetMV("MV_SVCLOT")  // Servico para Conferencia	de lote das notas fiscais

	If INCLUI
		If ((cServico==NIL) .Or. ValType(cServico)!="C" .Or. Empty(cServico))
			cServico := "xxx"
		
		ElseIf DC5->(!MsSeek(xFilial("DC5")+cServico))
			Help(" ", 1, "TmsA17003") //-- Parametro MV_SVCLOT com o Codigo de Servico invalido!
		
			cServico := "xxx"
		EndIf
	EndIf


	If (cServico != "xxx")
		//-- Configura variaveis da GetDados
		FillGetDados( nTmsOpcx, 'DUK', 1, xFilial( 'DUK' ) + M->(DTP_FILORI + DTP_LOTNFC), { ||  DUK->(DUK_FILIAL + DUK_FILORI + DUK_LOTNFC) },;
		{ || .T. }, aNoFields,	/*aYesFields*/, /*lOnlyYes*/, /*cQuery*/, /*bMontCols*/ )
	
		//-- Inicializa a Sequencia da getdados se a linha estiver em branco.
		If Len( aCols ) == 1 .And. Empty( GDFieldGet( 'DUK_SEQUEN', 1 ) )
			nA := 0
		
			If INCLUI
			
				Do While DC5->( !Eof() .And. (DC5_SERVIC == cServico) )
					cTarefa := DC5->DC5_TAREFA
				
					DC6->( MsSeek(xFilial("DC6") + cTarefa) )
					Do While DC6->( !Eof() .And. (DC6_TAREFA == cTarefa) )
						++nA
						If (nA > 1)
							aadd( aCols, Array( len(aCols[1]) ) )
						EndIf

						For nCntFor := 1 To Len(aHeader)
							If aHeader[nCntFor,10] != "V"
								aCols[nA,nCntFor]:= CriaVar(aHeader[nCntFor,2])
							Else
								If aHeader[nCntFor,2] == "DUK_ALI_WT"
									aCols[nA,nCntFor]:= "DUK"
								ElseIf aHeader[nCntFor,2] == "DUK_REC_WT"
									aCols[nA,nCntFor]:= 0
								Else
									aCols[nA,nCntFor]:= CriaVar(aHeader[nCntFor,2])
								EndIf
							EndIf
						Next nCntFor
						aCols[nA,Len(aHeader)+1] := .F.

						GDFieldPut( 'DUK_SEQUEN', StrZero(nA,Len(DUK->DUK_SEQUEN))	, nA )
						GDFieldPut( 'DUK_SERVIC', cServico                   			, nA )
						GDFieldPut( 'DUK_DESSER', Tabela("L4",cServico,.F.)			, nA )
						GDFieldPut( 'DUK_TAREFA', cTarefa                     			, nA )
						GDFieldPut( 'DUK_DESTAR', Tabela("L2",cTarefa,.F.) 			, nA )
						GDFieldPut( 'DUK_ATIVID', DC6->DC6_ATIVID       				, nA )
						GDFieldPut( 'DUK_DESATI', Tabela("L3",DC6->DC6_ATIVID,.F.)	, nA )
					
						DC6->( DbSkip() )
					EndDo
				
					DC5->( DbSkip() )
				EndDo
			
			Endif
		
			If (nA == 0)
				aCols := {}
				cServico := "xxx"
			Endif
		EndIf
	EndIf


	nMaximoLinhas := Len(aCols)

	lGet := (cServico != "xxx")

	//-- Dimensoes padroes
	aSize := MsAdvSize()
	AAdd( aObjects, { 70, 70, .T., .T. } )
	If lGet
		AAdd( aObjects, { 230, 230, .T., .T. } )
	EndIf

	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
	aTmsPosObj := MsObjSize( aInfo, aObjects,.T.)

	DEFINE MSDIALOG oTmsDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
	//-- Monta a enchoice.
	oTmsEnch		:= MsMGet():New( cTmsAlias, nTmsReg, nTmsOpcx,,,, aTmsVisual, aTmsPosObj[1],aTmsAltera, 3,,,,,,.T. )

	If lGet
		//        MsGetDados(                   nT ,                  nL,                 nB,                  nR,            nOpc,     cLinhaOk,      cTudoOk,     cIniCpos,lDeleta,aAlter,nFreeze,lEmpty,nMax,cFieldOk,cSuperDel,aTeclas,cDelOk,oWnd)
		oTmsGetD := MSGetDados():New(aTmsPosObj[ 2, 1 ], aTmsPosObj[ 2, 2 ],aTmsPosObj[ 2, 3 ], aTmsPosObj[ 2, 4 ], nTmsOpcx,'TMSA170LinOk','TmsA170TOk',"+DUK_SEQUEN",lNaoExcluir,  ,  ,  ,nMaximoLinhas,  ,  ,  ,  ,  )
	EndIf

	ACTIVATE MSDIALOG oTmsDlgEsp ON INIT EnchoiceBar(oTmsDlgEsp,{||Iif( Iif(lGet, oTmsGetD:TudoOk(), .T.) .and. Obrigatorio( aGets, aTela ), (nOpca := 1,oTmsDlgEsp:End()), (nOpca :=0, .F.))},{||nOpca:=0,oTmsDlgEsp:End()},, aTmsButtons )
Else
	If EnchAuto(cTmsAlias,aAutoCab,,nTmsOpcx,aTMSVisual,{|| Obrigatorio(aGets,aTela)})
		nOpca := 1
	EndIf
EndIf

If nTmsOpcx != 2 .And. nOpcA == 1
	
	TMSA170Grv( M->DTP_FILORI, M->DTP_LOTNFC, nTmsOpcx )
	
	If __lSX8
		ConfirmSX8()
	EndIf
ElseIf __lSX8
	RollBackSX8()
EndIf

If !Empty( cCadOld )
	cCadastro := cCadOld
EndIf

If	!Empty( aTelOld )
	aTela		:= aClone( aTelOld )
	aGets		:= aClone( aGetOld )
EndIf

If	!Empty( aHeaOld )
	aHeader	:= aClone( aHeaOld )
	aCols	:= aClone( aColOld )
	N       := NOld
EndIf

Return nOpca
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA170Vld³ Autor ³ Robson Alves          ³ Data ³05.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a quantidade de notas digitadas(DTP_QTDDIG).        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsA170Vld()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± */
Function TmsA170Vld()

Local cCampo    := ReadVar()
Local lRet      := .T.
Local nPDatIni  := GDFieldPos( 'DUK_DATINI' )
Local nPDatFim  := GDFieldPos( 'DUK_DATFIM' )
Local lTmsCFec  := TmsCFec()
Local aAreaDTX  := {}
Local aAreaDTQ  :={}
Local aArea     := GetArea()
Local cAliasQry := ""
Local cQuery    := ""
Local cProGen   := Padr(SuperGetMV('MV_PROGEN',,''),Len(SB1->B1_COD))
Local lTMSCTe   := SuperGetMv( "MV_TMSCTE", .F., .F. )

If (cCampo == "M->DTP_QTDDIG") .And. (M->DTP_QTDDIG > M->DTP_QTDLOT)
	Help(" ", 1, "TmsA17002") // "A quantidade de notas digitadas nao pode ser maior que a quantidade de notas por lote."
	lRet := .F.
	
ElseIf (cCampo == "M->DTP_QTDLOT") .And. !Empty(M->DTP_QTDDIG) .And. (M->DTP_QTDLOT < M->DTP_QTDDIG)
	lRet := .F.
	
ElseIf  (cCampo == "M->DUK_DATINI") .And. !Empty(aCols[n][nPDatFim]) .And. (M->DUK_DATINI > aCols[n][nPDatFim]) .Or.;
	(cCampo == "M->DUK_DATFIM") .And. (M->DUK_DATFIM < aCols[n][nPDatIni])
	lRet := .F.
	
ElseIf cCampo $ "M->DTP_NUMSOL"
	DT5->(dbSetOrder(1))
	If DT5->(MsSeek(xFilial("DT5") + M->DTP_FILORI + M->DTP_NUMSOL)) 
		If !lTmsCFec
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nao permite Solicitacao de Coleta com Status diferente de 'Encerrada'    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If DT5->DT5_STATUS <> StrZero(4, Len(DT5->DT5_STATUS)) // Encerrada
		 		Help("",1,"TMSA05045") // So' serao aceitas Solicitacoes de Coleta Encerradas !!!
				lRet := .F.
			EndIf         
		Else
			If DT5->DT5_STATUS == StrZero(1, Len(DT5->DT5_STATUS)) .Or. ; // Em Aberto
			   DT5->DT5_STATUS == StrZero(5, Len(DT5->DT5_STATUS)) .Or. ; // Documento Informado
			   DT5->DT5_STATUS == StrZero(6, Len(DT5->DT5_STATUS)) .Or. ; // Bloqueada
			   DT5->DT5_STATUS == StrZero(9, Len(DT5->DT5_STATUS))        // Cancelada
		 		Help("",1,"TMSA05060") // So' serao aceitas Solicitacoes de Coleta com status diferente de 'Em Aberto', 'Documento informado' e 'Cancelado' !!!
				lRet := .F.
			EndIf
		EndIf
	EndIf	  
ElseIf cCampo $ "M->DTP_VIAGEM"    

	lRet := TMSChkViag(M->DTP_FILORI,M->DTP_VIAGEM,.T.,.F.,.T.,,,,,.T.,.T.)   
	
     
	If lRet
		aAreaDTQ := DTQ->(GetArea()) 
		DTQ->(dbSetOrder(2))
		If ( (DTQ->(MsSeek(xFilial("DTP")+M->DTP_FILORI+M->DTP_VIAGEM))) .And. DTQ->DTQ_SERTMS=='1' ) 
		
		   	Help("",1,"TMSA17014")
		 
			lRet := .F.
		EndIf
		RestArea(aAreaDTQ)
	EndIf
	
	If lRet
		aAreaDTX := DTX->(GetArea())
		DTX->(dbSetOrder(3))
		If DTX->(MsSeek(xFilial("DTX")+M->DTP_FILORI+M->DTP_VIAGEM))
			Help("",1,"TMSA17005") // Ja existe manifesto para esta viagem
			lRet := .F.
		EndIf
		RestArea(aAreaDTX)
	EndIf
		
	If lRet .And. !(AllTrim(M->DTP_STATUS) $ "1")
		Help("",1,"TMSA17006") // Permitido alterar a Viagem somente  ","de Lote com Status em aberto!
		lRet := .F.
	EndIf
	
ElseIf cCampo $ "M->DTP_LOTNFC" .And. TmsExp() .And. Substr(FunName(),1,7)=="TMSA144"  
	If	!Empty(M->DTP_QTDDIG)
		Help("",1,"TMSA17004") // Existem Notas Fiscais utilizando este ,Lote.
		lRet := .F.
	EndIf	

ElseIf cCampo $ "M->DTP_NUMCOT"
	If M->DTP_STATUS <> StrZero(1,Len(DTP->DTP_STATUS)) //-- Em Aberto
		Help("",1,"TMSA17009") // Somente será permitido selecionar cotação de frete para lote em aberto.
		lRet := .F.
   Else
   	If !Vazio() .And. ( lRet := ExistCpo('DT4',M->DTP_FILORI+M->DTP_NUMCOT,1) )
			DT4->(dbSetOrder(1))
			If DT4->(MsSeek(xFilial("DT4")+M->DTP_FILORI+M->DTP_NUMCOT))
				If DT4->DT4_STATUS <> StrZero(4,Len(DT4->DT4_STATUS)) .And. DT4->DT4_STATUS <> StrZero(9,Len(DT4->DT4_STATUS))
					If Posicione("DC5",1,xFilial("DC5")+DT4->DT4_SERVIC,"DC5_TIPRAT") == StrZero(0,Len(DC5->DC5_TIPRAT)) .Or. ; //-- Nao Tem
						DC5->DC5_TIPRAT == StrZero(4,Len(DC5->DC5_TIPRAT)) // -- Qtde Doctos
						Help("",1,"TMSA17007") // Escolha uma cotação que possua serviço de transporte configurado para rateio de frete (DC5_TIPRAT) e que não utilize rateio por documento.
						lRet := .F.
					EndIf
				Else
					Help("",1,"TMSA17008") // Nao será permitido selecionar cotação de frete encerrada ou cancelada.
					lRet := .F.
				EndIf
			EndIf
			//-- Verifica se foi informado o produto diferente do generico na cotacao
			If lRet
				cAliasQry := GetNextAlias()
				cQuery := " SELECT COUNT(DVF_CODPRO) CNT "
				cQuery += " 	FROM  " + RetSqlName("DVF")
				cQuery += " 	WHERE DVF_FILIAL = '" + xFilial("DVF") + "' "
				cQuery += " 		AND DVF_FILORI = '" + M->DTP_FILORI + "' "
				cQuery += " 		AND DVF_NUMCOT = '" + M->DTP_NUMCOT + "' "
				cQuery += " 		AND DVF_CODPRO <> '" + cProGen + "' "
				cQuery += " 		AND D_E_L_E_T_ = ' ' "
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
				If (cAliasQry)->CNT > 0
					Help("",1,"TMSA17010") // Somente será permitido selecionar cotação de frete com produto generico informado.
					lRet := .F.
				EndIf
				(cAliasQry)->(DbCloseArea())
				RestArea( aArea )
			EndIf
		EndIf
	EndIf
ElseIf cCampo $ 'M->DTP_TIPLOT' .And. M->DTP_TIPLOT == '3'
	If M->DTP_TIPLOT == StrZero(3,Len(DTP->DTP_TIPLOT)) .And. !lTMSCTe
		Help(" ", 1, "TMSA17013") // "Lote Eletrônico aceito apenas quando ", "o parâmetro MV_TMSCTE estiver ativo"}
		lRet := .F.
	EndIf
ElseIf cCampo $ 'M->DTP_TIPLOT' .And. M->DTP_TIPLOT == '4' .And. !IsInCallStack("TMSA144")
		Help(" " ,1, "TMSA17015") // "O lote para CTe Único, só pode ser criado a partir do TMSEXPRESS!!"
		lRet := .F.                                	
ElseIf cCampo $ 'M->DTP_TIPLOT' .And. M->DTP_TIPLOT == '4' 
	If M->DTP_TIPLOT == StrZero(4,Len(DTP->DTP_TIPLOT)) .And. M->DTP_QTDLOT < 5
		Help(" " ,1, "TMSA17016") // "Quando o Tipo do Lote for CTe Único, a quantidade do lote de ser igual ou maior que 5!!"}
		lRet := .F.
	EndIf

	aAreaDTQ := DTQ->(GetArea()) 
	DTQ->(dbSetOrder(2))
	If ( (DTQ->(MsSeek(xFilial("DTP")+M->DTP_FILORI+M->DTP_VIAGEM))) .And. DTQ->DTQ_SERTMS=='2' ) 
	   	Help("",1,"TMSA17017") // Criação do Lote CT-e Único só e permitido na viagem de entrega.
		lRet := .F.
	EndIf
	RestArea(aAreaDTQ)

ElseIf cCampo $ 'M->DTP_QTDLOT' 
	If M->DTP_TIPLOT == StrZero(4,Len(DTP->DTP_TIPLOT)) .And. M->DTP_QTDLOT < 5
		Help(" " ,1, "TMSA17016") // "Quando o Tipo do Lote for CTe Único, a quantidade do lote de ser igual ou maior que 5!!"}
		lRet := .F.
	EndIf

	If M->DTP_TIPLOT == '4' 
		aAreaDTQ := DTQ->(GetArea()) 
		DTQ->(dbSetOrder(2))
		If ( (DTQ->(MsSeek(xFilial("DTP")+M->DTP_FILORI+M->DTP_VIAGEM))) .And. DTQ->DTQ_SERTMS=='2' ) 
		   	Help("",1,"TMSA17017") // Criação do Lote CT-e Único só e permitido na viagem de entrega.
			lRet := .F.
		EndIf
		RestArea(aAreaDTQ)
	EndIf

EndIf

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA170Lin³ Autor ³ Antonio C Ferreira    ³ Data ³22.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes da linha da GetDados                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA170Lin()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA170LinOk()

Local lRet     := .T.
Local nPDatIni := GDFieldPos( 'DUK_DATINI' )
Local nPHorIni := GDFieldPos( 'DUK_HORINI' )
Local nPDatFim := GDFieldPos( 'DUK_DATFIM' )
Local nPHorFim := GDFieldPos( 'DUK_HORFIM' )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida a data e hora digitada.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !GDdeleted(n) .And. (lRet:=MaCheckCols(aHeader,aCols,n))
	lRet := ValDatHor( aCols[n][nPDatFim], aCols[n][nPHorFim], aCols[n][nPDatIni], aCols[n][nPHorIni] )
EndIf

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA170TOk³ Autor ³ Antonio C Ferreira    ³ Data ³25.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tudo Ok da GetDados                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TmsA170TOk()

Local na
Local lRet   := .T.
Local aArea  := GetArea()

//-- Analisa se os campos obrigatorios da GetDados foram informados.
For nA := 1 to Len(aCols)
	If !( lRet := oTmsGetD:ChkObrigat( nA ) )
		Exit
	Endif
Next

//-- Analisa o linha ok.
If lRet .And. (Len(aCols) > 0)
	lRet := TMSA170LinOk()
EndIf
//-- Analisa se todas os itens da GetDados estao deletados.
If lRet .And. Ascan( aCols, { |x| x[ Len( x ) ] == .F. } ) == 0
	Help( ' ', 1, 'OBRIGAT2') //"Um ou alguns campos obrigatorios nao foram preenchidos no Browse"
	lRet := .F.
EndIf

If (AllTrim(M->DTP_STATUS) == "2") // Digitado.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o DTP(Lote de Entrada de Notas Fiscais) e verifica se a     ³
	//³quantidade de notas foi alterado para maior, entao muda-se o status do ³
	//³lote para 1 = Em aberto.                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("DTP")
	dbSetOrder(1)
	If MsSeek(xFilial("DTP") + M->DTP_LOTNFC) .And. M->DTP_QTDLOT > DTP->DTP_QTDLOT
		M->DTP_STATUS := TMSA170Sta( .T. )
	EndIf	
EndIf

RestArea(aArea)

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA170Grv³ Autor ³ Antonio C Ferreira   ³ Data ³22.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravar dados                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

Static Function TMSA170Grv( cFilOri, cLote, nTmsOpcx )

Local nCntFor	:= 0
Local nCntFo1	:= 0     
Local cQuery := ""
Local cAliasNew
				
DbSelectArea("DTP")

If	nTmsOpcx == 5  // Exclusao
	DTC->(DbSetOrder(1))
	If !DTC->(MsSeek(xFilial("DTC")+cFilOri+cLote))
		Begin Transaction
		RecLock('DTP', .F., .T.)
		DbDelete()
		MsUnLock()
		If (Len(aCols) > 0)
			DUK->( DbSetOrder( 1 ) )
			While DUK->( DbSeek( xFilial('DUK') + cFilOri + cLote, .F. ) )
				//-- Exclui Complemento de Regioes .
				DUK->( RecLock('DUK', .F., .T.) )
				DUK->( DbDelete() )
				DUK->( MsUnLock() )
			EndDo
		EndIf
		//-- Atualiza Status da Cotacao de Frete
		//-- Verifica se o counteudo do campo cotacao foi zerado.
		If !Empty(DTP->DTP_NUMCOT)
			DbSelectArea("DT4")
			DbSetOrder(1)
			If MsSeek(xFilial("DT4")+DTP->DTP_FILORI+DTP->DTP_NUMCOT)
				RecLock("DT4",.F.)
				DT4->DT4_STATUS := '1'  //-- Cotacao de Frete Pendente
				MsUnLock()
			EndIf             
		EndIf
		End Transaction
	Else
		Help(" ",1,"TMSA17004") //"Existem Notas Fiscais utilizando este Lote."
	EndIf
EndIf

If	(nTmsOpcx == 3) /* Inclusao */ .or. (nTmsOpcx == 4) /* Alteracao */

	Begin Transaction
		//-- Atualiza Status da Cotacao de Frete
		If	!Empty(M->DTP_NUMCOT)
			DbSelectArea("DT4")
			DbSetOrder(1)
			If MsSeek(xFilial("DT4")+M->DTP_FILORI+M->DTP_NUMCOT)
				RecLock("DT4",.F.)
				DT4->DT4_STATUS := '4'  //-- Cotacao de Frete Encerrada
				MsUnLock()
			EndIf             
		EndIf
		//-- Verifica se o counteudo do campo cotacao foi modificado
		If nTmsOpcx == 4 
			If DTP->DTP_NUMCOT <> M->DTP_NUMCOT
				DbSelectArea("DT4")
				DbSetOrder(1)
				If !Empty(DTP->DTP_NUMCOT)
					If MsSeek(xFilial("DT4")+DTP->DTP_FILORI+DTP->DTP_NUMCOT)
						RecLock("DT4",.F.)
						DT4->DT4_STATUS := '1'  //-- Cotacao de Frete Pendente
						MsUnLock()
					EndIf
				EndIf
			EndIf
		EndIf

		RecLock( "DTP", (nTmsOpcx==3) )
		
		Aeval( dbStruct(), { |aFieldName, nI | FieldPut( nI, If('FILIAL' $ aFieldName[1],;
		xFilial( "DTP" ), M->&(aFieldName[1]) ) ) } )
		
		If  (nTmsOpcx == 4) /* Alteracao */
			DbSelectArea('DTC')
			DbSetOrder(1)
			If MsSeek(xFilial("DTc")+DTP->DTP_FILORI+DTP->DTP_LOTNFC)
				cAliasNew := CriaTrab(Nil,.F.)
				cQuery := " SELECT * "
				cQuery += "   FROM " + RetSQLName("DTC") + " DTC "
				cQuery += "   WHERE DTC.DTC_FILIAL = '" + xFilial("DTC") + "'"
				cQuery += "     AND DTC.DTC_FILORI = '" + M->DTP_FILORI + "'"
				cQuery += "     AND DTC.DTC_LOTNFC = '" + M->DTP_LOTNFC + "'"
				cQuery += "     AND DTC.DTC_DOC    = ' '"	
				cQuery += "     AND DTC.D_E_L_E_T_ = ' ' "
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasNew, .F., .T. )
				If (cAliasNew)->(Eof())
					If FindFunction("TMSAtuLote")
						TMSAtuLote( DTP->DTP_FILORI, DTP->DTP_LOTNFC, .F., {"DTP_STATUS", "3"} )
					Else
						DTP->DTP_STATUS := "3"
					EndIf
				Else
					If FindFunction("TMSAtuLote")
						TMSAtuLote( DTP->DTP_FILORI, DTP->DTP_LOTNFC )
					Else
						DTP->DTP_STATUS := DTP->( If((DTP_QTDLOT>0) .And. (DTP_QTDLOT==DTP_QTDDIG), "2", "1") )
					EndIf
				EndIf	
				(cAliasNew)->(DbCloseArea())
			Else
				If FindFunction("TMSAtuLote")
					TMSAtuLote( DTP->DTP_FILORI, DTP->DTP_LOTNFC )
				Else
					DTP->DTP_STATUS := DTP->( If((DTP_QTDLOT>0) .And. (DTP_QTDLOT==DTP_QTDDIG), "2", "1") )			
				EndIf
			EndIf
		EndIf

		DTP->( MsUnLock() )

		For nCntFor := 1 To Len( aCols )
			If	!GDDeleted( nCntFor )
				
				If	DUK->( MsSeek( xFilial('DUK') + cFilOri + cLote + GDFieldGet( 'DUK_SEQUEN', nCntFor ), .F. ) )
					RecLock('DUK', .F.)
				Else
					RecLock('DUK', .T.)
					
					DUK->DUK_FILIAL	 	:= xFilial('DUK')
					DUK->DUK_FILORI    := cFilOri
					DUK->DUK_LOTNFC		:= cLote
				EndIf
				
				For nCntFo1 := 1 To Len(aHeader)
					If	aHeader[nCntFo1,10] != 'V'
						DUK->( FieldPut(FieldPos(aHeader[nCntFo1,2]), aCols[nCntFor,nCntFo1]) )
					EndIf
				Next
				
				DUK->( MsUnLock() )
				
			Else
				If	DUK->( MsSeek( xFilial('DUK') + cFilOri + cLote + GDFieldGet( 'DUK_SEQUEN', nCntFor ), .F. ) )
					DUK->( RecLock('DUK', .F., .T.) )
					DUK->( DbDelete() )
					DUK->( MsUnLock() )
				EndIf
			EndIf
		Next
	End Transaction
EndIf

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA170Leg³ Autor ³ Alex Egydio           ³ Data ³13.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe legenda do status do lote de entrada de NF do cliente³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA170Leg()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± */
Function TMSA170Leg()
Local aLegenda := {}
Local aRet
	
aLegenda := {	{ 'BR_AMARELO'  , 	STR0009 	},;  	//'Em Aberto'
				{ 'BR_VERDE'	,	STR0010 	},;  	//'Digitado'
				{ 'BR_AZUL'		,	STR0011 	},;  	//'Calculado'
				{ 'BR_VERMELHO'	,	STR0012 	},;  	//'Bloqueado'
				{ 'BR_LARANJA'  , 	STR0013 	},; 	// 'Cancelado'
				{ 'BR_MARROM'	,	STR0017		},;  	//'Bloqueado p.conferência'
				{ 'BR_VIOLETA'	,	STR0018		}}  	//'Bloqueado p.falha'

If ExistBlock("TMA170LEG")
	aRet := ExecBlock("TMA170LEG",.F.,.F., {aLegenda})
	If ValType(aRet) == "A" .And. !Empty(aRet)
		aLegenda := aClone(aRet)
	EndIf
EndIf

BrwLegenda( STR0014, STR0008 , aLegenda )  //"Status do Lote" ### "Status"

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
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
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()
     
Private aRotina	:= {	{ STR0002 ,'AxPesqui'  ,0,1,0,.F.},;	//'Pesquisar'
								{ STR0003 ,'TMSA170Mnt',0,2,0,NIL},; 	//'Visualizar'
								{ STR0004 ,'TMSA170Mnt',0,3,0,NIL},; 	//'Incluir'
								{ STR0005 ,'TMSA170Mnt',0,4,0,NIL},; 	//'Alterar'
								{ STR0006 ,'TMSA170Mnt',0,5,0,NIL},; 	//'Excluir'
								{ STR0007 ,'TmsA170Leg',0,6,0,.F.} } 	//'Legenda'


If ExistBlock("TMA170MNU")
	ExecBlock("TMA170MNU",.F.,.F.,)	
EndIf

Return(aRotina)


/*{Protheus.doc} TMSA170

Função para ajusta SX3 DTC_TIPLOT

@author Fabio Marchiori Sampaio	
@since 26/05/14
@version 1.0
*/

Static Function AjustaSx3()
Local cRELACAO:= ""
Local cValid	:= ""
Local cBox		:= ""
Local lAltera	:= .F.

dbSelectArea("SX3")
dbSetOrder(2)

If MsSeek("DTP_TIPLOT") .And. AllTrim(SX3->X3_CBOX)=="1=Normal;2=Refaturamento;3=Eletronico"
	RecLock('SX3', .F.)
	SX3->X3_CBOX    := "1=Normal;2=Refaturamento;3=Eletronico;4=CTe Único"
	SX3->X3_VALID	:= 'Pertence("1234") .And. TmsA170Vld()'
	MsUnlock()
EndIf

If MsSeek("DTP_STATUS")
	cRELACAO	:= SX3->X3_RELACAO
	cValid		:= SX3->X3_VALID
	cBox		:= SX3->X3_CBOX

	If (AllTrim(SX3->X3_VALID) != 'Pertence("1234567")')
		lAltera	:= .T.
		cValid		:= 'Pertence("123456")'
		cBox		:= "1=Aberto;2=Digitado;3=Calculado;4=Bloqueado;5=Erro de Gravacao;6=Bloqueado p.conferência;7=Bloqueado p.falha"  
	EndIf

	If lAltera
		RecLock('SX3', .F.)
		SX3->X3_RELACAO	:= cRELACAO
		SX3->X3_VALID		:= cValid
		SX3->X3_CBOX		:= cBox
		MsUnlock()
	EndIf
EndIf

//Remocao do campo DTP_SITCTE. Toda a logica referente a situacao de CTe, deve ser baseada no campo DT6_SITCTE.
If MsSeek("DTP_SITCTE")
	RecLock('SX3', .F.)
	SX3->X3_BROWSE := "N"
	MsUnlock()
EndIf

//A instrucao RELACAO do campo DT6_SITCTE deve ser igual a "0", de modo que este campo sempre 
// seja inicializado igual a "0", e nao mais ficar baseada no campo DTP_SITCTE.
If MsSeek("DT6_SITCTE")
	RecLock('SX3', .F.)
	SX3->X3_RELACAO := '"0"'
	MsUnlock()
EndIf

Return()

/*{Protheus.doc} TMSA170

Função para ajusta HELP

@author Fabio Marchiori Sampaio	
@since 07/07/14
@version 1.0
*/

Static Function AjustaHlp()

Local aHlpPor1  :=  {"Existem Notas Fiscais utilizando este ","Lote."}
Local aHlpIng1  :=  {"There are Invoices using this ","Lot"}
Local aHlpEsp1  :=  {"Existen Facturas utilizando este ","Lote."}  

Local aHlpPor2  :=  {"Já existe manifesto para esta viagem!"}
Local aHlpIng2  :=  {"There is already a manifest for this trip!"}
Local aHlpEsp2  :=  {"¡ Ya existe manifiesto para este viaje !"} 

Local aHlpPor3  :=  {"Permitido alterar a Viagem somente  ","de Lote com Status em aberto!"}
Local aHlpIng3  :=  {"Trip only allowed to be changed     ","from Lot with a pending Status!"}
Local aHlpEsp3  :=  {"¡Permitido modificar viaje solamente", " de lote com estatus pendiente!"} 

Local aHlpPor4  :=  {"Escolha uma cotação que possua serviço","de transporte configurado para rateio","de frete (DC5_TIPRAT)","e que não utilize rateio por documento."}
Local aHlpIng4  :=  {}
Local aHlpEsp4  :=  {}

Local aHlpPor5  :=  {"Não será permitido selecionar cotação","de frete encerrada ou cancelada."}
Local aHlpIng5  :=  {}
Local aHlpEsp5  :=  {}

Local aHlpPor6  :=  {"Somente será permitido selecionar","cotação de frete para lote em aberto."}
Local aHlpIng6  :=  {}
Local aHlpEsp6  :=  {}

Local aHlpPor7  :=  {"Somente será permitido selecionar","cotação de frete com produto generico","informado."}
Local aHlpIng7  :=  {}
Local aHlpEsp7  :=  {}

Local aHlpPor8  :=  {"Não é permitido alterar um Lote de ","outra Filial."}
Local aHlpIng8  :=  {}
Local aHlpEsp8  :=  {}

Local aHlpPor9  :=  {"Não é permitido excluir um Lote de ","outra Filial."}
Local aHlpIng9  :=  {}
Local aHlpEsp9  :=  {}

//-- Cte
Local aHlpPor10  :=  {"Lote Eletrônico aceito apenas quando ", "o parâmetro MV_TMSCTE estiver ativo."}
Local aHlpIng10  :=  {"Electronic Lot accepted only", " when parameter MV_TMSCTE is active!"}
Local aHlpEsp10  :=  {"¡Se acepta el lote economico solamente", " cuando el parametro MV_TMSCTE este activo!"}

Local aHlpPor11  :=  {"Ative o parametro MV_TMSCTE."}
Local aHlpIng11  :=  {"Enable parameter MV_TMSCTE."}
Local aHlpEsp11  :=  {"Active el parametro MV_TMSCTE."}

Local aHlpPor12  :=  {"Nao permitido viagem de coleta.","Informe outro tipo de viagem"}
Local aHlpIng12  :=  {}
Local aHlpEsp12  :=  {}

Local aHlpPor13  :=  {"O lote para CTe Único, só pode "," ser criado a partir do TMSEXPRESS!!"}
Local aHlpIng13  :=  {}
Local aHlpEsp13  :=  {}

Local aHlpPor14  :=  {"Quando o Tipo do Lote for CTe Único,","a quantidade do lote deve ser igual"," ou maior que 5!!"}
Local aHlpIng14  :=  {}
Local aHlpEsp14  :=  {}

Local aHlpPor15  :=  {"Criação do Lote CT-e Único só é","permitido na viagem de entrega."}
Local aHlpIng15  :=  {}
Local aHlpEsp15  :=  {}



//-- Fim Cte

//Ajuste de Novos Helps
PutHelp("PTMSA17004",aHlpPor1,aHlpIng1,aHlpEsp1,.F.)
PutHelp("PTMSA17005",aHlpPor2,aHlpIng2,aHlpEsp2,.F.) 
PutHelp("PTMSA17006",aHlpPor3,aHlpIng3,aHlpEsp3,.F.) 
PutHelp("PTMSA17007",aHlpPor4,aHlpIng4,aHlpEsp4,.F.) 
PutHelp("PTMSA17008",aHlpPor5,aHlpIng5,aHlpEsp5,.F.) 
PutHelp("PTMSA17009",aHlpPor6,aHlpIng6,aHlpEsp6,.F.) 
PutHelp("PTMSA17010",aHlpPor7,aHlpIng7,aHlpEsp7,.F.)
PutHelp("PTMSA17011",aHlpPor8,aHlpIng8,aHlpEsp8,.F.)
PutHelp("PTMSA17012",aHlpPor9,aHlpIng9,aHlpEsp9,.F.)

//--Inicio do Help do Cte
PutHelp("PTMSA17013",aHlpPor10,aHlpIng10,aHlpEsp10,.F.)
PutHelp("STMSA17013",aHlpPor11,aHlpIng11,aHlpEsp11,.F.)
PutHelp("PTMSA17014",aHlpPor12,aHlpIng12,aHlpEsp12,.F.)
//--Fim do Help do Cte

PutHelp("PTMSA17015",aHlpPor13,aHlpIng13,aHlpEsp13,.F.)
PutHelp("PTMSA17016",aHlpPor14,aHlpIng14,aHlpEsp14,.F.)
PutHelp("PTMSA17017",aHlpPor15,aHlpIng15,aHlpEsp15,.F.)                   

Return()


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA170Whe³ Autor ³ 	A.S.M				³ Data ³22.10.2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes antes de editar o campo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA170Whe()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA170Whe(cCampo)
Local lRet       := .T.

Default cCampo   := ReadVar()

If cCampo == "M->DTP_RATEIO"
	If INCLUI
		lRet := .T.
	ElseIf M->DTP_QTDDIG > 0
		lRet := .F.
	ElseIf M->DTP_QTDDIG == 0
		lRet := .T.
	EndIf
EndIf
Return( lRet )




/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA170Sta³ Autor ³ 	A.S.M				³ Data ³12.01.2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes antes de editar o campo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tratar campo DTP_STATUSm contemplando integracao Venture   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA170Sta( lIncluir )
Local cRet			:= ""	// Recebe o Retorno
Local lMVTMSCOBR	:= SuperGetMv( "MV_TMSCOBR" , .F. , .F.,  ) .AND. AliasIndic("DDR")	// Verifica se a conferência das etiquetas é obrigatória antes do cálculo do frete.
	
Default lIncluir	:= .F.

If lIncluir
	If lMVTMSCOBR
		cRet := StrZero(6,Len(DTP->DTP_STATUS))
	Else
		cRet := StrZero(1,Len(DTP->DTP_STATUS))
	EndIf
EndIf

Return( cRet )
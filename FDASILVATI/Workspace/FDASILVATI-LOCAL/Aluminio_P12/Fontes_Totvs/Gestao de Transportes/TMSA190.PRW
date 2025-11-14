#Include "Protheus.ch"
#Include "TmsA190.ch" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Tmsa190  ³ Autor ³ Richard Anderson      ³ Data ³23.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manifesto de Carga.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tmsa190()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMS (Transporte)                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsA190()
Local lPainel  := .F.

Private cCadastro := STR0001 //'Manifesto de Carga'
Private aRotina	  := MenuDef()

//-- Ajuste de SX3.
AjustaSX3()

If Type("aPanAgeTMS") == "U"
	aPanAgeTMS := Array(6)
EndIf

lPainel := IsInCallStack("TMSAF76")

If lPainel
	If !Empty(aPanAgeTMS)
		&(aPanAgeTMS[6] + "('" + aPanAgeTMS[1] + "'," + StrZero(aPanAgeTMS[2],10) + "," + Str(aPanAgeTMS[3]) + ")")
	EndIf
Else
	mBrowse( 6,1,22,75,"DTX",,,,"Empty(DTX_NUMCTC)")
EndIf

Return Iif(lPainel,aRotina,Nil)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Tmsa190Mnt³ Autor ³ Richard Anderson      ³ Data ³23.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao Manifesto de Carga.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsA190Mnt()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TmsA190Mnt( cAlias, nRecno, nOpc, cFilOri, cViagem, lVgeExpr, lConfirma , lManAutom)

Local aRotTmp   := Iif(AllTrim(FunName()) == "TMSAE73", aRotina:= Aclone(Menudef(.F.,.F.)), {})
Local aRet      := {}
Local aRotOld   := Iif(Type("aRotina") <> "U", aClone(aRotina), {})  // Salva o aRotina.
Local nOpcVge   := 4
Local lRet      := .T.
Local cObs
Local lTm190Exc := ExistBlock("TM190EXC")
Local lManViag  := GetNewPar("MV_MANVIAG",.F.)
Local lAberto   := .T.

//-- Controle de dimensoes de objetos
Local aSize     := {}
Local aObjects  := {}
Local aInfo     := {}
Local aPosObj   := {}
Local aButtons  := {}
Local bEval     := {}

//-- Folder I
Local aPages    := {'HEADER'}
Local aTitles   := {STR0039} //'Documentos'
Local oFolder
//-- Folder II
Local aTitles2  := {STR0040} //'Resumo'
Local oFolder2
//-- Listbox I
Local cLbx      := ''
Local oLbx
//-- Listbox II
Local cLbx2     := ''
Local oLbx2

//-- Enchoice
Local oEnch
Local oDlgEsp
Local aVisual   := {}
Local nOpca     := 0
Local nCntFor   := 0
Local lIncOld   := Inclui
Local nMdfeExc  := SuperGetMv( "MV_MDFEEXC", .F., 0   ) //-- Prazo em horas para cancelamento do MDF-e autorizado
Local nHoras    := 0
Local cObsCan   := ""  
Local cSerieMDF := ""
Local lPergA    := .T.
Local lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0

Default lManAutom := "TMSA14" $ Substr(FunName(),1,6) //Identifica se a chamada do manifesto veio do carregamento automatico
Default cFilOri   := ""
Default cViagem   := ""
Default lVgeExpr  := .F.
Default lConfirma := .T.

Private aTela[0][0]
Private aGets[0]
Private aDoctos  := {}
Private aTotal   := {}  
Private cSerman := SuperGetMv( "MV_SERMAN", .F., ""   ) //-- Série do Manifesto
Private cTipMan := "1"

//-- Ajuste de HELP.
AjustaHelp()

If Left(FunName(),7) == "TMSA190"
	nOpc := aRotina[nOpc,4]
Endif
If nOpc == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Configura variaveis da Enchoice                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SX3")
	DbSetOrder(1)
	MsSeek("DTX")
	While ( !Eof() .And. (SX3->X3_ARQUIVO == "DTX") )
		If	x3uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
			If	( SX3->X3_CONTEXT == "V"  .Or. Inclui )
				M->&(SX3->X3_CAMPO) := CriaVar(SX3->X3_CAMPO)
			Else
				M->&(SX3->X3_CAMPO) := DTX->(FieldGet(FieldPos(SX3->X3_CAMPO)))
			EndIf
			Aadd( aVisual, SX3->X3_CAMPO )
		EndIf
		dbSelectArea("SX3")
		dbSkip()
	EndDo

	Aadd(aButtons,	{'CARGA',{||TmsVisViag(DTX->DTX_FILORI,DTX->DTX_VIAGEM)},STR0041, STR0041}) //"Viagem"
	
	If lDTX_SERMAN .And. !Empty(DTX->DTX_SERMAN)
		cSerieMDF := DTX->DTX_SERMAN
	EndIf 
	
	//-- Carrega o Vetor com os documentos do Manifesto
	TMSA190Doc(DTX->DTX_FILORI, DTX->DTX_VIAGEM, DTX->DTX_FILMAN, DTX->DTX_MANIFE, cSerieMDF, DTX->DTX_PRMACO)

	If Len(aDoctos) > 0
		//-- Calcula as dimensoes dos objetos
		aSize  := MsAdvSize(.T.)

		AAdd( aObjects, { 100,35,.T.,.T. } )
		AAdd( aObjects, { 100,50,.T.,.T. } )
		AAdd( aObjects, { 100,30,.T.,.T. } )

		aInfo  := { aSize[1],aSize[2],aSize[3],aSize[4], 0, 0 }
		aPosObj:= MsObjSize( aInfo, aObjects, .T. )

		DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
			//-- Monta a Enchoice
			oEnch := MsMGet():New( cAlias, nRecno, nOpc,,,, aVisual, aPosObj[1], , 3, , , , , ,.T. )

			//-- Monta o Objeto Folder contendo os documentos do manifesto
			oFolder:=TFolder():New( aPosObj[2,1], aPosObj[2,2], aTitles, aPages, oDlgEsp,,,,.T.,.T.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1])

			For nCntFor := 1 To Len( oFolder:aDialogs )
				oFolder:aDialogs[ nCntFor ]:oFont := oDlgEsp:oFont
			Next

			@ 0, 0 LISTBOX oLbx VAR cLbx FIELDS HEADER STR0042 , STR0043 , STR0044 , STR0038 , STR0037 , STR0038 , STR0036 , STR0034 ,; //'CTRC','Serie','Remetente','Insc.Estadual','Destinatario', 'Insc.Estadual','Cidade','UF'
			        STR0033 , STR0032 , STR0031 , STR0030 , STR0029 , STR0028 , STR0027 SIZE aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1]-15	OF oFolder:aDialogs[1] ON DBLCLICK ( .T. ) PIXEL //'Vols.','Peso Real','Peso Cob.','Valor Merc.','Tp.Frete','Filial Orig.', 'Filial Dest.'
			oLbx:SetArray(aDoctos)
			oLbx:bLine:={ || aDoctos[ oLbx:nAT ] }

			//-- Monta o Objeto Folder contendo o resumo do Manifesto
			oFolder2:=TFolder():New( aPosObj[3,1], aPosObj[3,2], aTitles2, aPages, oDlgEsp,,,,.T.,.T.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1])

			For nCntFor := 1 To Len( oFolder2:aDialogs )
				oFolder2:aDialogs[ nCntFor ]:oFont := oDlgEsp:oFont
			Next

			@ 0, 0 LISTBOX oLbx2 VAR cLbx2 FIELDS HEADER '', STR0030 , STR0026 , STR0025 , STR0024 , STR0023 , STR0022 , STR0032 , STR0021 , STR0020 SIZE aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1]-15	OF oFolder2:aDialogs[1] ON DBLCLICK ( .T. ) PIXEL //' Valor Merc. ',' Valor Frete ','Valor N. Tributavel',' Valor Tributavel ',' Valor ICMS ',' Volumes ',' Peso Real ',' Peso Cobrado ','No. CTRCs'
			oLbx2:SetArray(aTotal)
			oLbx2:bLine:={ || aTotal[ oLbx2:nAT ] }

		ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar( oDlgEsp, { || nOpca := 1,oDlgEsp:End()}, {||oDlgEsp:End()},,aButtons)	 
	EndIf

ElseIf nOpc == 5
	If ( ExistBlock('TMMANVIAG') )
		lRet := ExecBlock('TMMANVIAG',.F.,.F.)
		If !lRet
			Help("", 1, "TMSA19014") // "Não é permitido excluir manifesto."
			Return .F.
		EndIf
	EndIf
	If !Empty(DTX->DTX_NUMAWB) //Manifesto com AWB relacionada.
		Help("", 1, "TMSA19013") // "Não é permitido excluir manifesto com AWB relacionada"
		Return .F.
	EndIf
	
	If !FWChkFuncAccess('TMSA190', 4, .F.)
		Help('',1,'TMSA19021') //-- Usuario sem acesso a rotina de exclusao.
		Return .F.
	EndIf

	If DTX->(FieldPos("DTX_STIMDF")) > 0
		If  !Empty(DTX->DTX_CHVMDF) .And. DTX->DTX_STIMDF = '1'
			Help("", 1, "TMSA19018")	// "Não é permitido excluir manifesto. Aguardando retorno da Sefaz"
			Return .F.		 
		ElseIf DTX->DTX_STIMDF == '2' .And. DTX->DTX_STFMDF <> '2' // 100 - Autorizado o uso do CT-e
			nHoras := Round(SubtHoras( DTX->DTX_DATMAN, SubStr(DTX->DTX_HORMAN,1,2) + ":" + SubStr(DTX->DTX_HORMAN,3,2) , ;
			Date(), 		  SubStr(Time(),1,2)		  + ":" + SubStr(Time(),4,2) ),2) //Prazo em Horas
			If nHoras > nMdfeExc
				Help(' ', 1, 'TMSA19015', ,"Prazo "+Alltrim(STR(nMdfeExc))+" horas",5,1 )
				Return .F.
			Else
				lRet:= TMSA190Obs(@cObsCan)
				If !lRet
					Return .F.
				EndIf
			EndIf
		ElseIf DTX->DTX_STFMDF == '2'
			Help("", 1, "TMSA19017") 
			Return .F.
		EndIf
	EndIf

	If Empty(DTX->DTX_NUMCTC) // Em Aberto
		/* Se o parametro MV_MANVIAG estiver desabilitado, somente permitir excluir os manifestos para viagens em aberto. */
		If lManViag .And. DTQ->DTQ_FILORI <> cFilAnt
			lAberto := .F. //-- Nao verifica se a viagem esta em Aberto
		EndIf
		If ! TMSChkViag( DTX->DTX_FILORI, DTX->DTX_VIAGEM, lAberto, .F., .F., , .F., , , .T., .T. )
			Return .F.
		EndIf

		If lTm190Exc //PE de tratamento da exclusao do manifesto
			lRet := ExecBlock("TM190EXC",.F.,.F.)
		EndIf

		If lRet .And. lConfirma
			lRet := MsgYesNo( STR0006 + DTX->DTX_MANIFE + " ?")  //"Deseja realmente excluir o manifesto "
		EndIf
		If lRet
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Excuta a funcao para excluir o Manifesto.                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Processa({|| TmsA190Proc(.T., DTX->DTX_FILORI, DTX->DTX_VIAGEM, cObsCan)},STR0008)   //"Excluindo Manifesto. Por favor aguarde..."
		EndIf
	Else
		Help("", 1, "TMSA19001") // "Ja existe contrato para esse Manifesto."
	EndIf

ElseIf nOpc == 3
	If ( ExistBlock('TMMANVIAG') )
		lRet := ExecBlock('TMMANVIAG',.F.,.F.)
		If !lRet
			Help("", 1, "TMSA19014") // "Não é permitido excluir manifesto.
			Return .F.
		EndIf
	EndIf

	If DTX->(FieldPos("DTX_TIPMAN")) > 0
		TmsA190ASX1() //Novo pergunte para definir o tipo de Manifesto que sera gerado.
		TmsA190BSX1() //Novo pergunte para definir uso quando Manifesto for Eletronico.
	EndIf
	TmsA190CSX1() //Novo pergunte para definir uso quando Manifesto for Normal.
	TmsA190SX1()  //Exclui antigo pergunte da base de dados.
	
	//-- Pergunte TmsA190A: Variaveis utilizadas como parametros
	// mv_par01		Tipo Manifesto              1- Normal / 2- Eletronico
	//
	// Em seguida, de acordo com o retorno do TMA190A, eh aberto outro Pergunte:
	//-- Pergunte TmsA190B (Caso Manifesto Eletronico): Variaveis utilizadas como parametros
	// mv_par01		Filial Origem            ?
	// mv_par02		Viagem                   ?	
	//
	//-- Pergunte TmsA190C (Caso Manifesto Normal): Variaveis utilizadas como parametros
	// mv_par01		Filial Origem            ?
	// mv_par02		Viagem                   ?
	// mv_par03		Separar por Filial       ? 1=Descarga / 2=Destino / 3=Nao separa
	// mv_par04		Separar Filial de Origem ? 1=Sim / 2=Nao
	// mv_par05		Separar por Estado       ? 1=Sim / 2=Nao
	// mv_par06		Separar Regioes Isentadas? 1=Sim / 2=Nao
	// mv_par07		Separar Carga Perigosa   ? 1=Sim / 2=Nao
	// mv_par08		Imprime Manifesto        ? 1=Sim / 2=Nao
	// mv_par09		Separar Regioes Destinos ? 1=Sim / 2=Nao
	// mv_par10		Quantidade de Documentos por manifesto 
	
	//Se o campo do Tipo de Manifesto ainda nao constar na base, utilizar o Pergunte antigo.
	If DTX->(FieldPos("DTX_TIPMAN")) > 0
		If Pergunte("TMA190A", .T.)
			cTipMan := cValToChar(mv_par01)
			If cTipMan == "2"    //Manifesto eletronico
				mv_par03 := 1    //Separar por Filial       ? 1=Descarga / 2=Destino / 3=Nao separa
				mv_par04 := 2	   //Separar Filial de Origem ? 1=Sim / 2=Nao
				mv_par05 := 1    //Separar por Estado       ? 1=Sim / 2=Nao (Informe se deve separar por estado da regiao de calculo)
				mv_par06 := 2	   //Separar Regioes Isentadas? 1=Sim / 2=Nao
				mv_par07 := 2	   //Separar Carga Perigosa   ? 1=Sim / 2=Nao
				mv_par08 := 2    //Imprime Manifesto        ? 1=Sim / 2=Nao
				mv_par09 := 2	   //Separar Regioes Destinos ? 1=Sim / 2=Nao
				mv_par10 := 9999 //Quantidade de Documentos por manifesto
			EndIf
			lPergA := .T.
		Else
			lPergA := .F.
		EndIf		
	Else
		cTipMan := "1"
	EndIf

	//-- Caso a viagem seja informada, apresenta o pergunte com a viagem atual.
	If ValType(cFilOri) == 'C' .And. !Empty(cFilOri) .Or. !Empty(cViagem)
		SX1->(DbSetOrder(1))
		If SX1->( MsSeek(Padr(Iif(cTipMan=="2","TMA190B","TMA190C"),Len(SX1->X1_GRUPO))+"01"))
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cFilOri
			SX1->( MsUnlock() )
		EndIf
		If SX1->( MsSeek(Padr(Iif(cTipMan=="2","TMA190B","TMA190C"),Len(SX1->X1_GRUPO))+"02"))
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cViagem
			SX1->( MsUnlock() )
		EndIf
	EndIf

	If lPergA .And. (Pergunte(Iif(cTipMan=="2","TMA190B","TMA190C"), Iif(lManAutom,.F.,.T.))) 
		cFilOri := mv_par01
		cViagem := mv_par02
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Somente permitir gerar manifestos para viagens de transporte           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("DTQ")
		DbSetOrder(2)
		DTQ->(MsSeek(xFilial('DTQ') + cFilOri + cViagem))
		If !TMSChkViag( cFilOri, cViagem, .F., .F., .F., , .F., , , .T., .T. )
			Return .F.
		EndIf
		
		If	DTQ->DTQ_SERTMS != '2' .And. DTQ->DTQ_SERTMS != '3'
			Help("",1,"TMSA19006") // So sera permitido Gerar Manifesto para Viagens de Transporte ou Entrega
			Return .F.
		EndIf

		DTR->( DbSetOrder( 1 ) )
		If DTR->( MsSeek( xFilial("DTR") + cFilOri + cViagem ) )
			Altera := .T.
			Inclui := .F.
		Else
			Help( " ", 1, "TMSA24002",, STR0015 + cFilOri + " " + cViagem, 4, 1 ) //-- Complemento de viagem nao encontrado (DTR).	//'Viagem : '
			Return .F.
		EndIf

		//-- Observacao da Viagem
		cObs := MsMM(DTQ->DTQ_CODOBS,80)

		If (lManViag .And. DTQ->DTQ_FILORI <> cFilAnt)
			bEval := { || .T.}
		Else
			DTY->( DbSetOrder( 2 ) )
			If DTY->(MsSeek(xFilial('DTY') + cFilOri + cViagem)) .And. DTY->DTY_FILORI == cFilAnt
				//Se tiver Contrato chama o Complemento como Visualizacao, evitando que o usuario altere os dados
				bEval := { || TMSA240Mnt( 'DTR', DTR->( Recno() ), 2, cFilOri, cViagem,,,,,cObs,,,lConfirma,,!lVgeExpr) == 1	}
				Inclui := .F.
			Else
				bEval := { || TMSA240Mnt( 'DTR', DTR->( Recno() ), nOpcVge, cFilOri, cViagem,,,,,cObs,,,lConfirma,,!lVgeExpr) == 1	}
			EndIf
		EndIf

		If	Eval(bEval)
		
			If cTipMan == "2"    //Manifesto eletronico
				mv_par03 := 1    //Separar por Filial       ? 1=Descarga / 2=Destino / 3=Nao separa
				mv_par04 := 2	   //Separar Filial de Origem ? 1=Sim / 2=Nao
				mv_par05 := 1    //Separar por Estado       ? 1=Sim / 2=Nao (Informe se deve separar por estado da regiao de calculo)
				mv_par06 := 2	   //Separar Regioes Isentadas? 1=Sim / 2=Nao
				mv_par07 := 2	   //Separar Carga Perigosa   ? 1=Sim / 2=Nao
				mv_par08 := 2    //Imprime Manifesto        ? 1=Sim / 2=Nao
				mv_par09 := 2	   //Separar Regioes Destinos ? 1=Sim / 2=Nao
				mv_par10 := 9999 //Quantidade de Documentos por manifesto
			EndIf		

			Inclui := lIncOld

			If ExistBlock("TMA190TOk")
				lRet := ExecBlock("TMA190TOk",.F.,.F.)
			EndIf

			If lRet
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Nao Gerar Manifesto, se nao foi informado nenhum Veiculo  para a Viagem  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DTR->(dbSetOrder(3))
				If !DTR->(MsSeek(xFilial('DTR')+cFilOri+cViagem))
					Help("",1,"TMSA19008") //  O Manifesto Nao sera gerado porque nao foi informado Veiculo para esta viagem ...
					Return .F.
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Nao Gerar Manifesto, se nao foi informado nenhum Motorista para a Viagem ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DUP->(dbSetOrder(2))
				If !DUP->(MsSeek(xFilial('DUP')+cFilOri+cViagem)) .Or. Empty(DUP->DUP_CODMOT) 
					Help("",1,"TMSA1907") //  O Manifesto Nao sera gerado porque nao foi informado motorista para esta viagem ...
					Return .F.
				EndIf
				
				If TMS190LDUD(cFilOri, cViagem)
					Processa( {|| lRet:= TmsA190Proc(.F., cFilOri, cViagem ) }, STR0011)  //"Manifesto de Carga"
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Restaura o aRotina.                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRotina := aClone(aRotOld)
		EndIf
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Tmsa190Pro³ Autor ³ Richard Anderson      ³ Data ³23.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava ou exclui o Manifesto de Carga.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsA190Proc(ExpL1,ExpC2,ExpC3)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = .T. = Excluir                                      ³±±
±±³          ³ ExpC2 = Filial de Origem                                   ³±±
±±³          ³ ExpC3 = Viagem                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TmsA190Proc(lExcluir, cFilOri, cViagem, cObsCan)

Local aAreaDUD    := DUD->(GetArea())
Local lAchouDoc   := .F.
Local nA          := 0
Local nB          := 0
Local nC          := 0
Local lGravou     := .F.
Local lContinua   := .T.
Local nCtrc       := 0
Local cNota       := ""
Local aTotNota    := {}
Local lHelp       := .F.
Local cEstado     := ""
Local cManife     := ""
Local aManifestos := {}
Local aDataBase   := {}
Local dDatMan	    := ""
Local cHoraBase   := ""
Local lTm190Grv   := ExistBlock("TM190GRV")
Local lTm190Fim   := ExistBlock("TM190FIM")
Local cDocto      := ""
Local cSerie      := ""
Local lDTX_CDRDES := DTX->(FieldPos("DTX_CDRDES")) > 0
Local lDTX_CODVEI := DTX->(FieldPos("DTX_CODVEI")) > 0
Local lDUD_FILATU := DUD->(FieldPos("DUD_FILATU")) > 0 
Local lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0
Local lManViag    := GetNewPar("MV_MANVIAG",.F.)   
Local lTm190Fil   := ExistBlock('TM190FIL') //-- Permite ao usuario, incluir filtro.
Local lRet        := .T.
Local lChave   	  := .T.
Local lMDFe       := .F.
Local cMdfeDoc    := SuperGetMV('MV_MDFEDOC',,'')
Local lHVerao     := SuperGetMV("MV_TMSHRVR",,.F.)	//-- Define se encontra-se no periodo de horario de verao.
Local cHVerFil    := SuperGetMV("MV_TMSHRFL",,"")	//-- Define Filiais que nao aderiram ao horario de verao e/ou possuem diferenca de fuso.
Local cUF         := SuperGetMV("MV_ESTADO",.F.,"") //-- Define o estado da filial
Local aTipoDoc    := Iif(!Empty(cMdfeDoc),Str2Arr(Upper(cMdfeDoc), ","),'')  //quebra em array por delimitador "+"
Local aViagens    := {}
Local aVgaPrinc   := {}
Local cQuery      := ""
Local cAliasTop   := GetNextAlias()
Local lVgaCol     := .F.
Local aVgaColig   := {}

Local lQtVeicDTR  := 1
Local lCntVeiDTR  := 1
Local cCntVeiDTR  := ''
Local cAliasCnt   := "DTR"
Local cPrMaCo     := ''

Default lExcluir  := .F.
Default cObsCan   := ""

If lExcluir
	ProcRegua(1)
	Begin Transaction
	
	//MLOG-2579 - Exclusao dos Manifestos gerados em processo de comboio.
	If !TMS190EXCO(DTX->DTX_FILMAN, DTX->DTX_MANIFE, DTX->DTX_SERMAN, lDTX_SERMAN, lDTX_CODVEI, cObsCan)
		DisarmTransaction()
		Return .F.				
	EndIf	
		
	cQuery :=  " SELECT DUD_FILIAL, DUD_FILORI, DUD_VIAGEM, DUD_FILMAN, DUD_MANIFE, DUD_SERMAN FROM " 
	cQuery +=  RetSqlName('DUD')+" DUD, "
	cQuery +=  RetSqlName('DTX')+" DTX  "
	cQuery +=  " WHERE  DUD_FILIAL = '" + xFilial("DUD") + "' AND DTX_FILIAL = '" + xFilial("DTX") + "'"
	
	cQuery += " AND DUD.DUD_FILMAN = '" + DTX->DTX_FILMAN + "' AND DUD.DUD_MANIFE = '" + Iif(!Empty(DTX->DTX_PRMACO),DTX->DTX_PRMACO,DTX->DTX_MANIFE) + "'" 
	cQuery += " AND DTX.DTX_FILMAN = '" + DTX->DTX_FILMAN + "' AND DTX.DTX_MANIFE = '" + DTX->DTX_MANIFE + "'"
	
	If lDTX_SERMAN
		cQuery += " AND DUD.DUD_SERMAN = '"+ DTX->DTX_SERMAN+"' AND DTX.DTX_SERMAN = '" + DTX->DTX_SERMAN + "'" 
	EndIf

	cQuery += " AND DUD.D_E_L_E_T_ = ' ' "
	cQuery += " AND DTX.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTop,.T.,.T.)
	
	While (cAliasTop)->(!Eof())
		IncProc() 

		DUD->( dbSetOrder(5) ) //DUD_FILIAL+DUD_FILORI+DUD_VIAGEM+DUD_FILMAN+DUD_MANIFE+DUD_SERMAN	
		If DUD->(MsSeek( xFilial("DUD") + (cAliasTop)->DUD_FILORI+(cAliasTop)->DUD_VIAGEM+(cAliasTop)->DUD_FILMAN+(cAliasTop)->DUD_MANIFE+(cAliasTop)->DUD_SERMAN) )
		
			If lDTX_SERMAN 
		   		lChave := DUD->(DUD_FILMAN + DUD_MANIFE + DUD_SERMAN) == DTX->(DTX_FILMAN + DTX_MANIFE + DTX_SERMAN)
		 	Else
		 		lChave := DUD->(DUD_FILMAN + DUD_MANIFE) == DTX->(DTX_FILMAN + DTX_MANIFE)
			EndIf 
			
			If  lChave
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Limpa Seq. Carregamento e Documento do Manifesto                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("DUD", .F.)
				DUD->DUD_FILMAN := Space( Len( DUD->DUD_FILMAN ) )
				DUD->DUD_MANIFE := Space( Len( DUD->DUD_MANIFE ) )
				If lDTX_SERMAN
			   		DUD->DUD_SERMAN := Space( Len( DUD->DUD_SERMAN ) )
				EndIf
				MsUnLock()
	
			EndIf

		EndIf
		(cAliasTop)->(dbSkip())
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Tabela para envio do Cancelamento da MDFe                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If DTX->(FieldPos('DTX_TIPMAN')) > 0 .And. DTX->DTX_TIPMAN == '2' .And. DTX->DTX_STIMDF == '2' 
		RecLock("DYN", .T.)
		DYN->DYN_FILIAL:= xFilial('DYN')
		DYN->DYN_FILMAN:= DTX->DTX_FILMAN
		DYN->DYN_MANIFE:= DTX->DTX_MANIFE
		If lDTX_SERMAN
			DYN->DYN_SERMAN:= DTX->DTX_SERMAN
		EndIf
		DYN->DYN_FILORI:= DTX->DTX_FILORI
		DYN->DYN_VIAGEM:= DTX->DTX_VIAGEM
		DYN->DYN_DATMAN:= DTX->DTX_DATMAN
		DYN->DYN_HORMAN:= DTX->DTX_HORMAN
		DYN->DYN_FILDCA:= DTX->DTX_FILDCA
		DYN->DYN_CDRDES:= DTX->DTX_CDRDES
		If lDTX_CODVEI				
			DYN->DYN_CODVEI:= DTX->DTX_CODVEI
		EndIf	
		DYN->DYN_CHVMDF:= DTX->DTX_CHVMDF
		DYN->DYN_PRIMDF:= DTX->DTX_PRIMDF
		DYN->DYN_STIMDF:= DTX->DTX_STIMDF
		DYN->DYN_RTIMDF:= DTX->DTX_RTIMDF
		DYN->DYN_IDIMDF:= DTX->DTX_IDIMDF
		DYN->DYN_CTGMDF:= DTX->DTX_CTGMDF
		DYN->DYN_STCMDF:= '0'
		DYN->DYN_RTCMDF:= STR0049 //'016 - Cancelamento do MDF-e nao transmitido.
		DYN->DYN_IDCMDF:= ''
		MSMM(DYN->DYN_CODOBS,,,cObsCan,1,,,"DYN","DYN_CODOBS")
		If !Empty(DTX->DTX_PRMACO)
			DYN->DYN_PRMACO := DTX->DTX_PRMACO
		EndIf		
		MsUnLock()
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui DTX(Manifesto de Carga).                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("DTX", .F.)
	dbDelete()
	MsUnLock()
	
	End Transaction
Else
	dbSelectArea("DUD")
	dbSetOrder(4)  
	If DTX->(FieldPos('DTX_TIPMAN')) > 0 .And. cTipMan == '2'
		Pergunte(Iif(cTipMan=="2","TMA190B","TMA190C"), .F.)
	Else
		Pergunte("TMA190C", .F.)
	EndIf                                               
                                                                                             
	If MsSeek( xFilial("DUD") + cFilOri + StrZero(1,Len(DUD->DUD_STATUS)) + cViagem )
	
		While DUD->( !Eof() ) .And. DUD->( DUD_FILIAL+DUD_FILORI+DUD_STATUS+DUD_VIAGEM ) == xFilial("DUD") + cFilOri + StrZero(1,Len(DUD->DUD_STATUS)) + cViagem
		
			If DUD->DUD_SERTMS != StrZero(1,Len(DUD->DUD_SERTMS))
				lRet:= .F.
				Exit
			EndIf
			
			DUD->( dbSkip() )
		EndDo
	EndIf
	
	If !lRet
		Help("", 1, "TMSA19002") //"Existem conhecimentos que ainda nao foram carregados."
		Return .F.
	EndIf
	
	Begin Transaction

	Aadd(aViagens, {cFilOri,cViagem})

	DbSelectArea("DTR")
	DbSetOrder(1)
	MsSeek(xFilial("DTR") + cFilOri + cViagem)
		If !Empty(DTR->DTR_FILVGE+DTR->DTR_NUMVGE)
			//Não e a Viagem Principal, acha viagem principal
			aVgaPrinc := VgaPrincial(cFilOri, cViagem)			
		Else
			DbSetOrder(2) //DTR_FILIAL+DTR_FILVGE+DTR_NUMVGE+DTR_ITEM
			If MsSeek(xFilial("DTR")  + cFilOri + cViagem)
				//Achou viagem coligada, procura a principal
				aVgaPrinc := VgaPrincial(cFilOri, cViagem)
			EndIf
		EndIf
		
	//Procura Viagens Coligadas
	If Len(aVgaPrinc) > 0 
		aVgaColig := VgaColigada(aVgaPrinc[1][1], aVgaPrinc[1][2] )
	EndIf

	If Len(aVgaColig) > 0
		If MsgYesNo( "Deseja gerar manifesto para viagens coligada? ")  //"Deseja manifesto para viagem coligada "
			aViagens := aClone(aVgaColig)
			lVgaCol := .T.
		EndIf
	EndIf
	
	For nC := 1 To Len(aViagens)
	
		// Documentos do movimento de viagem
		DbSelectArea("DUD")
		DbSetOrder(2)
		MsSeek(xFilial("DUD") + aViagens[nC][1] + aViagens[nC][2])
	
		While DUD->( !Eof() ) .And. DUD->( DUD_FILIAL+DUD_FILORI+DUD_VIAGEM ) == xFilial("DUD")+aViagens[nC][1] + aViagens[nC][2]
	
			If !Empty(DUD->DUD_FILMAN) .Or. !Empty(DUD->DUD_MANIFE)
				DUD->( dbSkip() )
				Loop
			EndIf
	
			If lDUD_FILATU .And. lManViag .And. DUD->DUD_FILATU <> cFilAnt 
				DUD->( dbSkip() )
				Loop
			EndIf
			
			If AllTrim(DUD->DUD_SERIE) == 'COL' 
				DUD->( dbSkip() )
				Loop
			EndIf
	
			DT6->( DbSetOrder( 1 ) )
			DT6->( MsSeek( xFilial("DT6") + DUD->( DUD_FILDOC + DUD_DOC + DUD_SERIE ) ) )
			
			If DT6->DT6_DOCTMS == StrZero( 5, Len( DT6->DT6_DOCTMS )) .And. cTipMan = "2" //--Nota Fiscal de Serv. de Transp e MDF-e.
				DUD->( dbSkip() )
				Loop
			Else 
				lRet := .T.
			EndIf

			lAchouDoc := .T.			
	
			If lTm190Fil
				lRet :=ExecBlock('TM190FIL',.F.,.F.) 
				If ValType(lRet) <> 'L'
					lRet := .F.
				EndIf
			EndIf
	
			If lRet
			
				//MLOG-2579 - Verificar se existe mais de 1 veiculo tracionado na viagem.
				// Uma vez existindo, entende-se que se trata de operacao de comboio, e por conta disto, caso seja MDF-e, 
				// devera ser gerado 1 Manifesto para cada veiculo da viagem.
				If cTipMan = "2"
					cAliasCnt := GetNextAlias()
					cQuery := "SELECT Count(*) nQtdVeic "
					cQuery += " FROM "+RetSqlName("DTR")+ " DTR "
					cQuery += " WHERE DTR_FILIAL = '"+xFilial("DTR")+"'"
					cQuery += "   AND DTR_FILORI = '"+DUD->DUD_FILORI+"'"
					cQuery += "   AND DTR_VIAGEM = '"+DUD->DUD_VIAGEM+"'"
					cQuery += "   AND D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery(cQuery)
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasCnt)
					lQtVeicDTR := (cAliasCnt)->nQtdVeic	
					dbCloseArea()				
				Else
					lQtVeicDTR := 1
				EndIf
				
				For lCntVeiDTR := 1 To lQtVeicDTR
					cCntVeiDTR := Padl(cValtoChar(lCntVeiDTR),2,"0")
					cManife := TmsA190Num( @aManifestos,cCntVeiDTR) // Obtem a sequencia de carregamento.
					
					//MLOG-2579 - Caso se trate de comboio, armazenar o primeiro Manifesto gerado para esta operacao.
					If lQtVeicDTR > 1 .And. lCntVeiDTR = 1 
						cPrMaCo := cManife
					EndIf 
					
					If Empty(cManife)
						DisarmTransaction()
						Return .F.				
					EndIf 
		
					aManifestos[Ascan(aManifestos, {|x| x[4] == cManife  })][5]  += 1
					aManifestos[Ascan(aManifestos, {|x| x[4] == cManife  })][6]  += DT6->DT6_QTDVOL
					aManifestos[Ascan(aManifestos, {|x| x[4] == cManife  })][7]  += DT6->DT6_PESO
					aManifestos[Ascan(aManifestos, {|x| x[4] == cManife  })][8]  += DT6->DT6_PESOM3
					aManifestos[Ascan(aManifestos, {|x| x[4] == cManife  })][9]  += DT6->DT6_VALMER
					aManifestos[Ascan(aManifestos, {|x| x[4] == cManife  })][10] += DT6->DT6_PESCOB
		
					If !Empty(DT6->DT6_CHVCTE) .Or. !Empty(DT6->DT6_CHVCTG)
						aManifestos[Ascan(aManifestos, {|x| x[4] == cManife  })][16] += 1
					EndIf
		
					If Len(aTipoDoc) > 0 .And. Ascan(aTipoDoc,{|x| x == DT6->DT6_DOCTMS})  > 0
						aManifestos[Ascan(aManifestos, {|x| x[4] == cManife  })][17] += 1
					EndIf	
					RecLock("DUD",.F.)
					DUD->DUD_FILMAN := cFilAnt
					//MLOG-2579 - Se o Primeiro Manifesto de Comboio estiver preenchido, ele deve ser armazenado na DUD.
					// Entendemos que Manifestos de operacao de Comboio sao gerados todos ao mesmo tempo em uma mesma filial,
					// portanto, somente o numero precisa ser armazenado. Filial e Serie serao os mesmos.
					If !Empty(cPrMaCo)
						DUD->DUD_MANIFE := cPrMaCo                       
					Else
						DUD->DUD_MANIFE := cManife
					EndIf
					If lDTX_SERMAN
						DUD->DUD_SERMAN := cSerman   //-- Serie do Manifesto
					EndIf	
					MsUnLock()
				Next lQtVeicDTR
			EndIf
	
			DUD->( dbSkip() )
		EndDo

	Next nC
	
	If !lAchouDoc
		Help(' ', 1, 'TMSA19005')   //-- "Nenhum Documento foi encontrado para esta Viagem!"
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o DTX(Manifesto de Carga).                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nA := 1 To Len(aManifestos)
			If !Empty(aManifestos[nA][4])
				//-- Busca a data e hora de emissao - Tratamento horário de verão
				If	!Empty(cHVerFil) .And. cFilAnt $ cHVerFil
					If	FindFunction("FwTimeUF")
						//-- Depois de oito anos sem adota-lo, o estado da Bahia, no Nordeste, o adotou em 2011.
						//-- Em 2012, no entanto, a Bahia voltou atras nessa decisao. 
						cUF := IIF(cUF == "BA", "PE", cUF)
						aDataBase 	:= FwTimeUF(cUF,,lHVerao)
						dDatMan		:= Stod(aDataBase[1])
						cHoraBase 	:= StrTran(Left(aDataBase[2],5),':','')
					EndIf
				Else
					dDatMan	:= Date()
					cHoraBase 	:= Left( StrTran( Time(), ":", "" ), 4 )
				EndIf
				RecLock("DTX", .T.)
				DTX->DTX_FILIAL := xFilial("DTX")
				DTX->DTX_FILMAN := cFilAnt
				DTX->DTX_FILDCA := aManifestos[nA][1]
				DTX->DTX_MANIFE := aManifestos[nA][4]
				If lDTX_SERMAN
					DTX->DTX_SERMAN := aManifestos[nA][18]				
				EndIf
				If lVgaCol
					DTX->DTX_FILORI := aManifestos[nA][19] //aVgaPrinc[1][1]
					DTX->DTX_VIAGEM := aManifestos[nA][20] //aVgaPrinc[1][2]
				Else
					DTX->DTX_FILORI := cFilOri
					DTX->DTX_VIAGEM := cViagem
				EndIf
				DTX->DTX_DATMAN := dDatMan
				DTX->DTX_HORMAN := cHoraBase
				DTX->DTX_QTDDOC := aManifestos[nA][5]
				DTX->DTX_QTDVOL := aManifestos[nA][6]
				DTX->DTX_PESO   := aManifestos[nA][7]
				DTX->DTX_PESOM3 := aManifestos[nA][8]
				DTX->DTX_VALMER := aManifestos[nA][9]
				DTX->DTX_PESCOB := aManifestos[nA][10]
				If lDTX_CDRDES
					DTX->DTX_CDRDES := aManifestos[nA][13]
				EndIf
				If lDTX_CODVEI
					DTX->DTX_CODVEI := aManifestos[nA][14]
				EndIf

				If DTX->(FieldPos('DTX_TIPMAN')) > 0
					DTX->DTX_TIPMAN := cTipMan    //Normal ou Eletronico 
					If cTipMan = "2"
					    //--- Se todos os documentos do Manifesto forem do Tipo Apoio, nao gera como manifesto eletronico                      
						If aManifestos[nA][17] > 0 .And. aManifestos[nA][17] == aManifestos[nA][5]
							DTX->DTX_TIPMAN := '1'  		//Normal
						Else
							DTX->DTX_STATUS = StrZero(1,Len(DTX->DTX_STATUS))  //Em Aberto
							DTX->DTX_RTIMDF := STR0047 		//'003 - O MDF-e ainda não foi transmitida - aguarde a transmissao'
							DTX->DTX_RTFMDF := STR0048 		//'033 - Encerramento do MDF-e nao transmitido'						
						EndIf	
					EndIf                                                    
					DTX->DTX_QTDCTE := aManifestos[nA][16]
				EndIf
				If !Empty(cPrMaCo) .And. cPrMaCo <> aManifestos[nA][4]
					DTX->DTX_PRMACO := cPrMaCo
				Else
					DTX->DTX_PRMACO := ''
				EndIf
				MsUnLock()
			EndIf
			If lTm190Grv //PE para tratamento posterior a cada gravacao do manifesto
				ExecBlock("TM190GRV",.F.,.F.)
			EndIf
		Next nA
	EndIf
	End Transaction

	If lTm190Fim //PE apos a gravação e fora da transação 
		ExecBlock("TM190FIM",.F.,.F.)
	EndIf

	If lAchouDoc 
		TmsA190Imp("DTX",0) //Chamada de impressao se a opcao for manifestar
	EndIf
EndIf

RestArea(aAreaDUD)

Return lAchouDoc

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA190Num³ Autor ³ Richard Anderson      ³ Data ³23.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Obtem a sequencia de carregamento a partir da filial de     ³±±
±±³          ³Descarga + Estado do conhecimento que esta sendo manifestado³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsA190Num(ExpA1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Manifestos e seus atributos.                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± */
Static Function TmsA190Num( aManifestos,cCntVeiDTR )

Local cRet, nPos
Local cManife   := ""
Local cFilSep   := ""
Local cEstado   := ""
Local cSepOri   := ""
Local lSepEst   := Iif(cTipMan == "2",.T.,mv_par05 == 1) // Separa por Estado. Para MDFe, sempre separar por UF.
Local lSepCar   := (SB5->(FieldPos("B5_CARPER")) > 0 .And. mv_par07 == 1)
Local cSepCar   := "0"
Local lSepIsent :=(DUY->(FieldPos("DUY_REGISE")) > 0 .And. mv_par06 == 1) // Separa por Regioes Isentadas
Local lSepDes   :=(DTX->(FieldPos("DTX_CDRDES")) > 0 .And. mv_par09 == 1) // Separa por Regioes Destinos
Local lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0
Local cCdrDes   := ""
Local cCodVei   := ""
Local cCond     := ""
Local cMay      := ""
Local cChave    := ""
Local aAreaDTX  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna as Filiais / Regioes de Descarga da Rota                      ³
//³ Elementos contidos por dimensao:                                      ³
//³ 1. Regiao Origem da Rota                                              ³
//³ 2. Regioes de Descarga da Rota                                        ³
//³ 3. Filiais de Descarga da Rota                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//-- Viagem de Entrega
If	DUD->DUD_SERTMS == StrZero(3,Len(DUD->DUD_SERTMS))
	If cTipMan == "2" //Eletronico
		cFilSep := DUD->DUD_FILDCA
	Else
		cFilSep := cFilAnt
	EndIf
//-- Viagem de Transporte
Else
	If cTipMan == "2" //Eletronico
		cFilSep := DUD->DUD_FILDCA
	ElseIf mv_par03 == 1   		// Separar Filial 1 = Descarga 
		cFilSep := DUD->DUD_FILDCA
	ElseIf mv_par03 == 2 		// Separar Filial 2 = Destino
		cFilSep := DT6->DT6_FILDES
	ElseIf mv_par03 == 3 		// Separar Filial 3 = Nao Separa
		cFilSep := cFilAnt		
	EndIf
EndIf

cSepOri := If(mv_par04 == 1 .And. DT6->DT6_FILDOC <> cFilAnt,"1","0")
cIsenta := If(lSepIsent,Posicione('DUY',1,xFilial('DUY')+DUD->DUD_CDRCAL,'DUY_REGISE'),"")
cCdrDes := If(lSepDes,DUD->DUD_CDRDES,"")

aAreaSM0 := SM0->(GetArea()) 

If cTipMan == "2" //Eletronico
	If		DUD->DUD_SERTMS == StrZero(3,Len(DUD->DUD_SERTMS)) //Entrega
		cEstado := If(lSepEst,Posicione('DUY',1,xFilial('DUY')+DUD->DUD_CDRCAL,'DUY_EST'),Space(Len(DUY->DUY_EST)))
	ElseIf DUD->DUD_SERTMS == StrZero(2,Len(DUD->DUD_SERTMS)) //Transferencia
		cEstado := If(lSepEst,Posicione('SM0',1,cEmpAnt+DUD->DUD_FILDCA,'M0_ESTENT'),Space(Len(DUY->DUY_EST)))
		                      //Posicione("SM0",1,cEmpAnt+DTX->DTX_FILDCA,"M0_ESTENT")
	EndIf
Else
	cEstado := If(lSepEst,Posicione('DUY',1,xFilial('DUY')+DUD->DUD_CDRCAL,'DUY_EST'),Space(Len(DUY->DUY_EST)))
EndIf
RestArea(aAreaSM0)

If lSepCar
	DTC->(dbSetOrder(3))
	DTC->(MsSeek(xFilial("DTC")+DUD->(DUD_FILDOC+DUD_DOC+DUD_SERIE)))

	SB5->(dbSetOrder(1))
	SB5->(MsSeek(xFilial("SB5")+DTC->DTC_CODPRO))

	If SB5->B5_CARPER == StrZero(1,Len(SB5->B5_CARPER)) //-- Sim
		cSepCar := "1"
	EndIf
EndIf

If DTX->(FieldPos('DTX_CODVEI')) > 0
	aAreaDTR := DTR->(GetArea())
	DTR->(dbSetOrder(1))
	DTR->(MsSeek(xFilial('DTQ') + DUD->(DUD_FILORI+DUD_VIAGEM+cCntVeiDTR)))
	cCodVei := DTR->DTR_CODVEI
	RestArea(aAreaDTR)	
		
	If Empty(cCodVei)
		cCodVei := Posicione('DTA',1,xFilial('DTA')+DUD->(DUD_FILDOC+DUD_DOC+DUD_SERIE+DUD_FILORI+DUD_VIAGEM),'DTA_CODVEI')
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca no array a posicao da Filial de Descarga + Estado do conhecimen- ³
//³ to que esta sendo Manifestado, para criar ou obter o numero do mesmo.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//-- Ponto de entrada antes da busca do que esta sendo manifestado.
If ExistBlock("TMS190MAN")
	cCond := ExecBlock("TMS190MAN",.F.,.F.,{aManifestos})
	If ValType(cCond) <> 'C'
		cCond := ""
	EndIf
EndIf

If	( cTipMan == "2" .And. ( nPos := Ascan(aManifestos, { |x| x[2] + x[3] + x[11] + x[12] + x[13] + x[14] + x[15]== cSepOri + cEstado + cSepCar + cIsenta + cCdrDes + cCodVei + cCond .And. x[5] < mv_par10 } ) ) == 0 ) .Or.; 
	( cTipMan == "1" .And. ( nPos := Ascan(aManifestos, { |x| x[1] + x[2] + x[3]  + x[11] + x[12] + x[13] + x[14] + x[15]== cFilSep + cSepOri + cEstado + cSepCar + cIsenta + cCdrDes + cCodVei + cCond .And. x[5] < mv_par10 } ) ) == 0 )
	cManife := TmsA190Ser()
	
		If AliasInDic("DYN")
		//--- Verifica se o manifesto foi cancelado e nao permite a mesma numeracao                  
		If lDTX_SERMAN
			cChave := xFilial('DYN') + cFilAnt + cManife + cSerman
			cMay:= AllTrim(xFilial('DYN'))+cFilAnt+cManife+cSerman
		Else
			cChave := xFilial('DYN') + cFilAnt + cManife                                    
			cMay:= AllTrim(xFilial('DYN'))+cFilAnt+cManife
		EndIf
				
		FreeUsedCode()

		DYN->( DbSetOrder( 1 ) )
		While DYN->(MsSeek( cChave )) .Or. !LockByName(cMay)
			ConfirmSx8()
			cManife := TmsA190Ser() 
			FreeUsedCode()
			cMay    := cChave
		EndDo
	EndIf
	If __lSX8
		ConfirmSX8()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define Array contendo os Manifestos e seus atributos.                 ³
	//³ Elementos contidos por dimensao:                                      ³
	//³  1. Filial de Separacao                                               ³
	//³  2. Separacao por Origem                                              ³
	//³  3. Estado                                                            ³
	//³  4. Numero do Manifesto.                                              ³
	//³  5. Quantidade de Documentos.                                         ³
	//³  6. Quantidade de Volumes.                                            ³
	//³  7. Peso Real                                                         ³
	//³  8. Peso Cubado                                                       ³
	//³  9. Valor mercadoria                                                  ³
	//³ 10. Peso Cobrado                                                      ³
	//³ 11. Separacao por carga perigosa                                      ³
	//³ 12. Regiao Isenta                                                     ³
	//³ 13. Regiao de Destino                                                 ³
	//³ 14. Codigo do Veiculo                                                 ³
	//³ 15. Campo especifico retornado pelo ponto de entrada                  ³
	//³ 16. Qtd Conhecimento de Transporte - Eletronico                       ³
	//³ 17. Qtd Conhecimento do Tipo Apoio                                    ³
	//³ 18. Serie do Manifesto                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aManifestos, { cFilSep, cSepOri, cEstado, cManife, 0, 0, 0, 0, 0, 0, cSepCar, cIsenta, cCdrDes, cCodVei, cCond, 0, 0 ,cSerman, DUD->DUD_FILORI, DUD->DUD_VIAGEM} )
	nPos := Len(aManifestos)
Else
	If aManifestos[nPos][5] == mv_par10
		cManife := TmsA190Ser()
		         
	    If AliasInDic("DYN")
		    //--- Verifica se o manifesto foi cancelado e nao permite a mesma numeracao                  
			If lDTX_SERMAN
				cChave := xFilial('DYN') + cFilAnt + cManife + cSerman
				cMay:= AllTrim(xFilial('DYN'))+cFilAnt+cManife+cSerman
			Else
				cChave := xFilial('DYN') + cFilAnt + cManife                                    
				cMay:= AllTrim(xFilial('DYN'))+cFilAnt+cManife
			EndIf
			
			FreeUsedCode()
		
			DYN->( DbSetOrder( 1 ) )
			While DYN->(MsSeek( cChave )) .Or. !LockByName(cMay)
				ConfirmSx8()
				cManife := TmsA190Ser() 
				FreeUsedCode()
				cMay    := cChave
			EndDo   
		EndIf
		If __lSX8
			ConfirmSX8()
		EndIf
		Aadd(aManifestos, { cFilSep, cSepOri, cEstado, cManife, 0, 0, 0, 0, 0, 0, cSepCar, cIsenta, cCdrDes, cCodVei, cCond, 0, 0 , cSerman, DUD->DUD_FILORI, DUD->DUD_VIAGEM} )
		nPos := Len(aManifestos)
	EndIf
EndIf

cRet := aManifestos[nPos][4]

Return( cRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA190Leg³ Autor ³ Patricia A. Salomao   ³ Data ³04.09.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda do status do Manifesto.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsA190Leg()                                               ³±±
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
Function TmsA190Leg()

BrwLegenda(cCadastro, STR0019,; //"Status"
			{{"BR_VERDE",		STR0013},;	//"Em Aberto"
			{ "BR_VERMELHO",	STR0014}})	//"Contrato Gerado"

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³tmsa190SX1³ Autor ³Wellington A Dos Santos³ Data ³05/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui pergunta no sx1                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA190                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TmsA190SX1()

Local aArea		:= GetArea()

SX1->(DbSetOrder(1))
If SX1->(MsSeek("TMA190"))
	While SX1->(!Eof()) .And. SX1->X1_GRUPO == Padr("TMA190",Len(SX1->X1_GRUPO))
		Reclock("SX1",.F.)
		SX1->( DbDelete() )
		MsUnlock()
		SX1->(dbSkip())
	EndDo
EndIf

RestArea(aArea)
Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSA190ASX1³ Autor ³Aluizio F Habizenreuter³ Data ³04/04/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui pergunta no sx1                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA190A                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TmsA190ASX1()

Local aHelpPor 	:= {}
Local aHelpSpa 	:= {}
Local aHelpEng 	:= {}
Local aArea		:= GetArea()

aHelpPor := {}
aAdd(aHelpPor,"Informe se o Manifesto será do Tipo")
aAdd(aHelpPor,"Normal ou Eletronico.")
aAdd(aHelpPor,"Ao selecionar 'Eletronico', devido as") 
aAdd(aHelpPor,"regras do Manifesto Eletrônico, somente") 
aAdd(aHelpPor,"o código da filial e o código da viagem")
aAdd(aHelpPor,"serão solicitados, e a filial de ")
aAdd(aHelpPor,"separação utilizada na geração do")
aAdd(aHelpPor,"manifesto, será sempre a filial de ")
aAdd(aHelpPor,"descarga.")
aAdd(aHelpPor,"Ao selecionar 'Normal', além do código") 
aAdd(aHelpPor,"da filial e do código da viagem, outras")
aAdd(aHelpPor,"opções poderão ser utilizadas para ")
aAdd(aHelpPor,"geração de manifestos.")

aHelpSpa := {}
aHelpEng := {}

PutSX1("TMA190A", "01","Tipo do Manifesto","Tipo de Manifiesto","Manifest Type", "mv_cha", "C", 1, 0, 1, "C", "", "", "", "", "mv_par01", ;
"Normal","Normal" ,"Normal", "", "Eletronico","Eletronico","Eletronic","", "", "", "", "", "", "", "","",aHelpPor,aHelpEng,aHelpSpa)

RestArea(aArea)
Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSA190BSX1³ Autor ³Aluizio F Habizenreuter³ Data ³04/04/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui pergunta no sx1                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA190B                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TmsA190BSX1()

Local aHelpPor 	:= {}
Local aHelpSpa 	:= {}
Local aHelpEng 	:= {}
Local aArea		:= GetArea()

aHelpPor := {}
aAdd(aHelpPor,"Informe a filial origem para o")
aAdd(aHelpPor,"processamento.")

aHelpSpa := {}
aHelpEng := {}

PutSX1("TMA190B", "01","Filial Origem ?","¿Sucursal Origen ?","Origin Branch ?", "mv_ch1", "C", Len(DTQ->DTQ_FILORI), 0, 0, "G", "", "DL5", "", "", "mv_par01", ;
"","" ,"", "", "","","","", "", "", "", "", "", "", "","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aAdd(aHelpPor,"Informe a viagem para o processamento.")

aHelpSpa := {}
aHelpEng := {}

PutSX1("TMA190B", "02","Viagem ?","¿Viaje ?","Trip ?", "mv_ch2", "C", Len(DTQ->DTQ_VIAGEM), 0, 0, "G", "", "", "", "", "mv_par02", ;
"","" ,"", "", "","","","", "", "", "", "", "", "", "","",aHelpPor,aHelpEng,aHelpSpa)

RestArea(aArea)
Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSA190CSX1³ Autor ³Aluizio F Habizenreuter³ Data ³04/04/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui pergunta no sx1                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA190C                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TmsA190CSX1()

Local aHelpPor 	:= {}
Local aHelpSpa 	:= {}
Local aHelpEng 	:= {}
Local aArea		:= GetArea()

aHelpPor := {}
aAdd(aHelpPor,"Informe a filial origem para o")
aAdd(aHelpPor,"processamento.")

aHelpSpa := {}
aHelpEng := {}

PutSX1("TMA190C", "01","Filial Origem ?","¿Sucursal Origen ?","Origin Branch ?", "mv_ch1", "C", Len(DTQ->DTQ_FILORI), 0, 0, "G", "", "DL5", "", "", "mv_par01", ;
"","" ,"", "", "","","","", "", "", "", "", "", "", "","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aAdd(aHelpPor,"Informe a viagem para o processamento.")

aHelpSpa := {}
aHelpEng := {}

PutSX1("TMA190C", "02","Viagem ?","¿Viaje ?","Trip ?", "mv_ch2", "C", Len(DTQ->DTQ_VIAGEM), 0, 0, "G", "", "", "", "", "mv_par02", ;
"","" ,"", "", "","","","", "", "", "", "", "", "", "","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aAdd(aHelpPor,"Informe o tipo de separação de filial")
aAdd(aHelpPor," para o manifesto.")

aHelpSpa := {}
aAdd(aHelpSpa,"Informe el tipo de separacion de ")
aAdd(aHelpSpa,"sucursal para la declaracion.")

aHelpEng := {}
aAdd(aHelpEng,"Enter the type of branch division")
aAdd(aHelpEng," for the manifest.")

PutSX1("TMA190C", "03", "Separar por Filial ?","¿Separar por Sucursal? ","Separate by branch? ", "MV_CH3", "N", 1, 0, 1, "C", "", "", "", "", "MV_PAR03", ;
"Descarga","Descarga","Unloading", "", "Destino","Destino","Destination","Não Separa", "No se separa", "Does not separate", "", "", "", "", "","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aAdd(aHelpPor,"Informe se deve separar a filial ")
aAdd(aHelpPor,"de origem dos documentos.")

aHelpSpa := {}
aAdd(aHelpSpa,"Informe si debe separar la sucursal ")
aAdd(aHelpSpa,"de origen de los documentos.")

aHelpEng := {}
aAdd(aHelpEng,"Inform if there must be a document ")
aAdd(aHelpEng,"source branch division.")

PutSX1("TMA190C", "04","Separar Filial de Origem ?","¿Separar Sucursal de Origen ?","Separate Origin branch ?", "mv_ch4", "N", 1, 0, 1, "C", "", "", "", "", "MV_PAR04", ;
"Sim","Si" ,"Yes", "", "Nao","No","No","", "", "", "", "", "", "", "","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aAdd(aHelpPor,"Informe se deve separar por estado")
aAdd(aHelpPor," da região de cálculo.")

aHelpSpa := {}
aAdd(aHelpSpa,"Informe si debe separar por provincia")
aAdd(aHelpSpa," de la region de calculo.")

aHelpEng := {}
aAdd(aHelpEng,"Enter if there must be separated by ")
aAdd(aHelpEng,"area state.")

PutSX1("TMA190C", "05","Separar por Estado ?","¿Separar por Provincia?","Separate by state ?", "mv_ch5", "N", 1, 0, 1, "C", "", "", "", "", "MV_PAR05", ;
"Sim","Si" ,"Yes", "", "Nao","No","No","", "", "", "", "", "", "", "","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aAdd(aHelpPor,"Informe se deve separar por regiões")
aAdd(aHelpPor," isentadas.")

aHelpSpa := {}
aAdd(aHelpSpa,"Informe si se debe separar por regiones")
aAdd(aHelpSpa," exentas.")

aHelpEng := {}
aAdd(aHelpEng,"Enter if it must be sorted by exempted")
aAdd(aHelpEng," areas.")

dbSelectArea("SX1")
dbSetOrder(1)
dbSeek("TMA190C")

PutSX1("TMA190C", "06","Separar Regiões Isentas ?","¿Separar Regiones Exentas?","Separate exempted regions ?", "mv_ch6", "N", 1, 0, 1, "C", "", "", "", "", "MV_PAR06", ;
"Sim","Si" ,"Yes", "", "Nao","No","No","", "", "", "", "", "", "", "","",aHelpPor,aHelpEng,aHelpSpa)


If SB5->(FieldPos("B5_CARPER")) > 0
	aHelpPor := {}
	aAdd(aHelpPor,"Informe se deve separar carga")
	aAdd(aHelpPor," perigosa.")

	aHelpSpa := {}
	aAdd(aHelpSpa,"Informe si debe separar carga pe")
	aAdd(aHelpSpa," peligrosa.")

	aHelpEng := {}
	aAdd(aHelpEng,"Enter if it must be separ. by")
	aAdd(aHelpEng," dangerous cargo.")

	PutSX1("TMA190C", "07","Separar Carga Perigosa ?","¿Separar Carga Peligrosa? ","Separate dangerous cargo?", "mv_ch7", "N", 1, 0, 1, "C", "", "", "", "", "MV_PAR07", ;
	"Sim","Si" ,"Yes", "", "Nao","No","No","", "", "", "", "", "", "", "","",aHelpPor,aHelpEng,aHelpSpa)

	aHelpPor := {}
	aAdd(aHelpPor,"Informe se Imprime Manifesto")

	aHelpSpa := {}
	aAdd(aHelpSpa,"Informe si Imprime Declaracion")

	aHelpEng := {}
	aAdd(aHelpEng,"Enter manifest to be printed")

	PutSX1("TMA190C", "08","Imprime Manifesto ?","¿Imprime Declaracion?","Print Manifest ?", "mv_ch8", "C", 1, 0, 1, "C", "", "", "", "", "mv_par08", ;
	"Sim","Si" ,"Yes", "", "Nao","No","No","", "", "", "", "", "", "", "","",aHelpPor,aHelpEng,aHelpSpa)
EndIf

aHelpPor := {}
aAdd(aHelpPor,"Informe se deve separar região")
aAdd(aHelpPor," destino.")

aHelpSpa := {}
aAdd(aHelpSpa,"Informe si debe separar region")
aAdd(aHelpSpa," destino.")

aHelpEng := {}
aAdd(aHelpEng,"Info if region to be separated")
aAdd(aHelpEng," destin. ")

PutSX1("TMA190C", "09","Separar Região Destino ?","¿Separar Region Destino?","Separate Destin. Region?", "mv_ch9", "C", 1, 0, 1, "C", "", "", "", "", "mv_par09", ;
"Sim","Si" ,"Yes", "", "Nao","No","No","", "", "", "", "", "", "", "","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aAdd(aHelpPor,"Informe quantidade de documentos")
aAdd(aHelpPor,"por manifesto.")

aHelpSpa := {}
aAdd(aHelpSpa,"Informe quantidade de documentos")
aAdd(aHelpSpa,"por manifesto.")

aHelpEng := {}
aAdd(aHelpEng,"Informe quantidade de documentos")
aAdd(aHelpEng,"por manifesto.")

PutSX1("TMA190C", "10","Quantidade de Documentos","Quantidade de Documentos","Quantidade de Documentos", "mv_cha", "N", 4, 0, 0, "G", "", "", "", "", "mv_par10", ;
"","" ,"", "", "","","","", "", "", "", "", "", "", "","",aHelpPor,aHelpEng,aHelpSpa)

RestArea(aArea)
Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA190Doc³ Autor ³ Patricia A. Salomao   ³ Data ³20.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega o Vetor (aDoctos) com os documentos do Manifesto e  ³±±
±±³          ³Vetor (aTotal) contendo o Resumo do Manifesto               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TmsA190Doc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Filial de Origem da Viagem                          ³±±
±±³          ³ExpC2 - No. da Viagem                                       ³±±
±±³          ³ExpC3 - Filial do Manifesto                                 ³±±
±±³          ³ExpC4 - No. do Manifesto                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA190                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± */
Static Function TMSA190Doc(cFilOri, cViagem, cFilMan, cManife, cSerman, cPrMaCo )

Local cSeekDUD   := ''
Local cInscRem   := ''
Local cNomRem    := ''
Local cInscDes   := ''
Local cNomDes    := ''
Local cAliasTop  := ''
Local cQuery     := ''
Local nValMercC  := 0
Local nValFreteC := 0
Local nValICMC   := 0
Local nVolsC     := 0
Local nPesoC     := 0
Local nPesoCobC  := 0
Local nCtrcsC    := 0
Local nVarNTribC := 0
Local nVarTribC  := 0
Local nValMercF  := 0
Local nValFreteF := 0
Local nValICMF   := 0
Local nVolsF     := 0
Local nPesoF     := 0
Local nPesoCobF  := 0
Local nCtrcsF    := 0
Local nVarNTribF := 0
Local nVarTribF  := 0
Local lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0
Local aAreaDTR    := DTR->(GetArea())

Default cFilOri  := ''
Default cViagem  := ''
Default cFilMan  := ''
Default cManife  := ''
Default cSerman  := ''
Default cPrMaCo  := ''

cSeekDUD   := ''
cAliasTop  := ''
cQuery     := ''

cAliasTop := GetNextAlias()
cQuery := " SELECT DUD_FILDOC,DUD_DOC, DUD_SERIE, DUD_FILORI, DUD_VIAGEM, DUD_FILMAN, DUD_MANIFE, DT6_DOC, DT6_SERIE, DT6_QTDVOL, DT6_PESO,"
cQuery += "  DT6_PESCOB, DT6_VALMER, DT6_TIPFRE, DT6_FILDES, DT6_CLIREM, DT6_LOJREM, DT6_CLIDES, DT6_LOJDES, DT6_VALFAT, F2_VALICM, F2_BASEICM"
If lDTX_SERMAN
	cQuery += "  ,DUD_SERMAN "
EndIf
cQuery += " FROM "
cQuery += RetSqlName('DUD')+" DUD, "
cQuery += RetSqlName('DT6')+" DT6  "
cQuery += "  LEFT JOIN " + RetSqlName("SF2") + " SF2 "
If !Empty(xFilial('SF2'))	//-- Arquivo SF2 criado em modo exclusivo
	cQuery += "     ON  SF2.F2_FILIAL  = DT6.DT6_FILDOC"
Else
	cQuery += "     ON  SF2.F2_FILIAL  = '"+xFilial("SF2")+"'"
EndIf
cQuery += "		AND SF2.F2_DOC      = DT6.DT6_DOC"
cQuery += "		AND SF2.F2_SERIE    = DT6.DT6_SERIE"
cQuery += "		AND SF2.D_E_L_E_T_  = ' '"
cQuery += " WHERE DUD.DUD_FILIAL  = '"+xFilial("DUD")+"'"
cQuery += "		AND DUD.DUD_FILMAN  = '"+cFilMan+"'"
cQuery += "		AND DUD.DUD_MANIFE  = '"+Iif(!Empty(cPrMaCo),cPrMaCo,cManife)+"'"
If lDTX_SERMAN
	cQuery += "		AND DUD.DUD_SERMAN  = '"+cSerman+"'"
EndIf
cQuery += "		AND DUD.D_E_L_E_T_  = ' '"
cQuery += "		AND DT6.DT6_FILIAL  = '"+xFilial("DT6")+"'"
cQuery += "		AND DT6.DT6_FILDOC  = DUD.DUD_FILDOC "
cQuery += "		AND DT6.DT6_DOC     = DUD.DUD_DOC"
cQuery += "		AND DT6.DT6_SERIE   = DUD.DUD_SERIE"
cQuery += "		AND DT6.D_E_L_E_T_  = ' '"

cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTop,.T.,.T.)

While (cAliasTop)->(!Eof())

	SA1->(dbSetOrder(1))
	SA1->(MsSeek(xFilial('SA1')+(cAliasTop)->DT6_CLIREM+(cAliasTop)->DT6_LOJREM))
	cInscRem := Iif(Empty(SA1->A1_INSCR), STR0018 , SA1->A1_INSCR) //'Em Branco'
	cNomRem  := Iif(Empty(SA1->A1_NOME) , STR0018 , Left(SA1->A1_NOME, 25)) //'Em Branco'

	SA1->(MsSeek(xFilial('SA1')+(cAliasTop)->DT6_CLIDES+(cAliasTop)->DT6_LOJDES))
	cInscDes := Iif(Empty(SA1->A1_INSCR), STR0018 , SA1->A1_INSCR) //'Em Branco'
	cNomDes  := Iif(Empty(SA1->A1_NOME) , STR0018 , Left(SA1->A1_NOME, 25)) //'Em Branco'

	AAdd(aDoctos, { (cAliasTop)->DT6_DOC ,;
					(cAliasTop)->DT6_SERIE,;
					Substr(cNomRem,1,20),;
					Transform(cInscRem,PesqPict("SA1", "A1_INSCR")),;
					Substr(cNomDes,1,20),;
					Transform(cInscDes,PesqPict("SA1", "A1_INSCR")),;
					SA1->A1_MUN,;
					SA1->A1_EST,;
					Transform((cAliasTop)->DT6_QTDVOL,PesqPict("DT6", "DT6_QTDVOL")),;
					Transform((cAliasTop)->DT6_PESO,  PesqPict("DT6", "DT6_PESO"  )),;
					Transform((cAliasTop)->DT6_PESCOB,PesqPict("DT6", "DT6_PESCOB")),;
					Transform((cAliasTop)->DT6_VALMER,PesqPict("DT6", "DT6_VALMER")),;
					IIf((cAliasTop)->DT6_TIPFRE == "1", "CIF", "FOB"),;
					cFilAnt,; 
					(cAliasTop)->DT6_FILDES } )

	If (cAliasTop)->DT6_TIPFRE == "1" // Frete CIF
		nValMercC  += (cAliasTop)->DT6_VALMER	// Valor Mercadoria CIF
		nValFreteC += (cAliasTop)->DT6_VALFAT	// Valor do Frete CIF
		nValICMC   += (cAliasTop)->F2_VALICM	// Valor do ICMS CIF
		nVolsC     += (cAliasTop)->DT6_QTDVOL	// Volumes CIF
		nPesoC     += (cAliasTop)->DT6_PESO		// Peso Liquido CIF
		nPesoCobC  += (cAliasTop)->DT6_PESCOB	// Peso Cobrado Liquido CIF
		nVarNTribC += (cAliasTop)->DT6_VALFAT-(cAliasTop)->F2_BASEICM	// Valor nao Tributavel CIF
		nVarTribC  += (cAliasTop)->F2_BASEICM	// Valor Tributavel CIF
		nCtrcsC    += 1							// Numero de Conhecimentos CIF
	Else // Frete FOB
		nValMercF  += (cAliasTop)->DT6_VALMER	// Valor Mercadoria FOB
		nValFreteF += (cAliasTop)->DT6_VALFAT	// Valor do Frete FOB
		nValICMF   += (cAliasTop)->F2_VALICM	// Valor do ICMS FOB
		nVolsF     += (cAliasTop)->DT6_QTDVOL	// Volumes FOB
		nPesoF     += (cAliasTop)->DT6_PESO		// Peso Liquido FOB
		nPesoCobF  += (cAliasTop)->DT6_PESCOB	// Peso Cobrado FOB
		nVarNTribF += (cAliasTop)->DT6_VALFAT-(cAliasTop)->F2_BASEICM	// Valor nao Tributavel CIF
		nVarTribF  += (cAliasTop)->F2_BASEICM	// Valor Tributavel CIF
		nCtrcsF    += 1							// Numero de Conhecimentos FOB
	EndIf

	(cAliasTop)->(dbSkip())
EndDo
dbCloseArea()

//-- Resumo Geral do Manifesto :

//-- Documentos CIF
AAdd(aTotal, {	STR0017 ,;  //"CIF"
				Transform(nValMercC ,PesqPict("DT6", "DT6_VALMER")),;
				Transform(nValFreteC,PesqPict("DT6", "DT6_VALFAT")),;
				Transform(nVarNTribC,PesqPict("DT6", "DT6_VALMER")),;
				Transform(nVarTribC ,PesqPict("DT6", "DT6_VALMER")),;
				Transform(nValICMC  ,PesqPict("SF2", "F2_VALICM" )),;
				Transform(nVolsC    ,PesqPict("DT6", "DT6_QTDVOL")),;
				Transform(nPesoC    ,PesqPict("DT6", "DT6_PESO"  )),;
				Transform(nPesoCobC ,PesqPict("DT6", "DT6_PESO"  )),;
				nCtrcsC } )

//-- Documentos FOB
AAdd(aTotal, {	STR0016 ,; //"FOB"
				Transform(nValMercF ,PesqPict("DT6", "DT6_VALMER")),;
				Transform(nValFreteF,PesqPict("DT6", "DT6_VALFAT")),;
				Transform(nVarNTribF,PesqPict("DT6", "DT6_VALMER")),;
				Transform(nVarTribF ,PesqPict("DT6", "DT6_VALMER")),;
				Transform(nValICMF  ,PesqPict("SF2", "F2_VALICM" )),;
				Transform(nVolsF    ,PesqPict("DT6", "DT6_QTDVOL")),;
				Transform(nPesoF    ,PesqPict("DT6", "DT6_PESO"  )),;
				Transform(nPesoCobF ,PesqPict("DT6", "DT6_PESO"  )),;
				nCtrcsF } )

//-- Documentos CIF+FOB
AAdd(aTotal, {	STR0007 ,; //"TOTAL"
				Transform(nValMercC+nValMercF  ,PesqPict("DT6", "DT6_VALMER")),;
				Transform(nValFreteC+nValFreteF,PesqPict("DT6", "DT6_VALFAT")),;
				Transform(nVarNTribC+nVarNTribF,PesqPict("DT6", "DT6_VALMER")),;
				Transform(nVarTribC+nVarTribF  ,PesqPict("DT6", "DT6_VALMER")),;
				Transform(nValICMC+nValICMF    ,PesqPict("SF2", "F2_VALICM" )),;
				Transform(nVolsC+nVolsF        ,PesqPict("DT6", "DT6_QTDVOL")),;
				Transform(nPesoC+nPesoF        ,PesqPict("DT6", "DT6_PESO"  )),;
				Transform(nPesoCobC+nPesoCobF  ,PesqPict("DT6", "DT6_PESO"  )),;
				nCtrcsC+nCtrcsF } )

RestArea(aAreaDTR)

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA190Imp³ Autor ³Rodolfo K. Rosseto     ³ Data ³21.01.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chama o programa de impressao do cliente de acordo com      ³±±
±±³          ³manif. posicionado e grava os ultimos valores no SX1        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1 = Imprime o manifesto apos a gravacao?                ³±±
±±³			 |ExpL2 = Origem de Chamada da função 1=aRotina 2=Manifesto	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsA190Imp(cAlias,nRecno,nOpcx)

Local cFilOri     := ""
Local cViagem     := ""
Local lImpMan     := .F.
Local cFilMan_De  := ""
Local cFilMan_Ate := ""
Local cManife_De  := ""
Local cManife_Ate := ""
Local lImp        := .F.
Local lRTMSR04    := ExistBlock("RTMSR04")
Local lTMSR590    := FindFunction("TMSR590") .And. FindFunction("TRepInUse") //.And. TRepInUse()
Local aArea       := GetArea()

If DTX->(FieldPos('DTX_TIPMAN')) > 0 .And. Iif(nRecno > 0, DTX->DTX_TIPMAN == '2', cTipMan == '2')
	Pergunte("TMA190B", .F.)
	mv_par08 := 2
Else
	Pergunte("TMA190C", .F.)
EndIf

cFilOri := Iif(nRecno > 0,DTX->DTX_FILORI,mv_par01)
cViagem := Iif(nRecno > 0,DTX->DTX_VIAGEM,mv_par02)
lImpMan := Iif(nRecno > 0,.T.,(SB5->(FieldPos("B5_CARPER")) > 0 .And. mv_par08 == 1)) 

If nRecno > 0 //-- Chamada da mBrowse
	cFilMan_De  := DTX->DTX_FILMAN
	cFilMan_Ate := cFilMan_De
	cManife_De  := DTX->DTX_MANIFE
	cManife_Ate := cManife_De
Else
	cFilMan_De  := Space(Len(DTX->DTX_FILMAN))
	cFilMan_Ate := Replicate('z',Len(DTX->DTX_FILMAN))
	cManife_De  := Space(Len(DTX->DTX_MANIFE))
	cManife_Ate := Replicate('z',Len(DTX->DTX_MANIFE))
EndIf

If lImpMan
	If lRTMSR04
		SX1->(DbSetOrder(1))
		If SX1->(MsSeek("RTMR0401"))  //-- Filial de Origem
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cFilOri
			MsUnlock()
		EndIf
		If SX1->(MsSeek("RTMR0402"))	//-- Viagem
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cViagem
			MsUnlock()
		EndIf
		If SX1->(MsSeek("RTMR0403"))	//-- Fil.Manifesto De
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cFilMan_De
			MsUnlock()
		EndIf
		If SX1->(MsSeek("RTMR0404"))	//-- Fil.Manifesto Ate
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cFilMan_Ate
			MsUnlock()
		EndIf
		If SX1->(MsSeek("RTMR0405"))	//-- Manifesto De
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cManife_De
			MsUnlock()
		EndIf
		If SX1->(MsSeek("RTMR0406"))	//-- Manifesto Ate
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cManife_Ate
			MsUnlock()
		EndIf
		ExecBlock("RTMSR04",.F.,.F.)
		lImp := .T.
	ElseIf lTMSR590 .And. !lImp
		SX1->(DbSetOrder(1))
		If SX1->( MsSeek(Padr("TMR590",Len(SX1->X1_GRUPO))+"01")) //--Filial de Origem
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cFilOri
			MsUnlock()
		EndIf
		If SX1->(MsSeek(Padr("TMR590",Len(SX1->X1_GRUPO))+"02"))	//-- Viagem
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cViagem
			MsUnlock()
		EndIf
		If SX1->(MsSeek(Padr("TMR590",Len(SX1->X1_GRUPO))+"03"))	//-- Fil.Manifesto De
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cFilMan_De
			MsUnlock()
		EndIf
		If SX1->(MsSeek(Padr("TMR590",Len(SX1->X1_GRUPO))+"04"))	//-- Fil.Manifesto Ate
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cFilMan_Ate
			MsUnlock()
		EndIf
		If SX1->(MsSeek(Padr("TMR590",Len(SX1->X1_GRUPO))+"05"))	//-- Manifesto De
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cManife_De
			MsUnlock()
		EndIf
		If SX1->(MsSeek(Padr("TMR590",Len(SX1->X1_GRUPO))+"06"))	//-- Manifesto Ate
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cManife_Ate
			MsUnlock()
		EndIf
		TMSR590() //--Manifesto do Padrao
	EndIf
EndIf
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSA190_V  ³ Autor ³ Telso Carneiro       ³ Data ³ 02/10/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para verificar a ultima versao do fonte   ³±±
±±³          ³ TMSA190.PRW aplicado no rpo do cliente, assim verificando  ³±±
±±³          ³ a necessidade de uma atualizacao neste fonte.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA144Sub                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA190_V()
Local nRet := 20070717 // 17 de julho de 2007
Return nRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³AjustaHelp ³ Autor:³ TOTVS                  ³ Data:³19/09/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Ajusta helps do TMSA190.PRW                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³AjustaHelp()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMSA190                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaHelp()

Local aHlpPor1 := {"Não é permitido excluir manifesto com ","AWB relacionada"}
Local aHlpEsp1 := {"No es permitido excluir manifiesto con ","AWB relacionada"}
Local aHlpIng1 := {"No deletion allowed for manifest with ","AWB related"}

Local aPHlpPor2 := {"Não é permitido excluir manifesto."," "}
Local aPHlpEsp2 := {"No es permitido excluir manifiesto."," "}
Local aPHlpIng2 := {"No deletion allowed for manifest."," "}

Local aSHlpPor2 := {"Verificar ponto de entrada TMMANVIAG."," "}
Local aSHlpEsp2 := {"Compruebe TMMANVIAG(). ", " "}
Local aSHlpIng2 := {"Check the TMMANVIAG().", " "}

Local aPHlpPor3 := {"Não é permitido excluir manifesto.","Prazo para cancelamento do MDF-e","ultrapassado."}
Local aPHlpEsp3 := {}
Local aPHlpIng3 := {}

Local aPHlpPor4 := {"Para o cancelamento do manifesto","é obrigatória a descrição do motivo.",,"Tamanho minimo de 15 caracteres."}
Local aPHlpEsp4 := {}
Local aPHlpIng4 := {}

Local aPHlpPor5 := {"Não é permitido excluir manifesto.","MDF-e já encerrado na SEFAZ."}
Local aPHlpEsp5 := {}
Local aPHlpIng5 := {}

Local aPHlpPor6 := {"Não é permitido excluir manifesto.","Aguardando retorno da SEFAZ."}
Local aPHlpEsp6 := {}
Local aPHlpIng6 := {}

Local aPHlpPor7 := {"Série do manifesto não encontrada ","na tabela genérica PT."}
Local aPHlpEsp7 := {}
Local aPHlpIng7 := {}

Local aPHlpPor8 := {"Ocorreu algum problema na última  ","geração de manifesto."}
Local aPHlpEsp8 := {}
Local aPHlpIng8 := {}

Local aPHlpPor9 := {"Usuário sem acesso a rotina de exclusão."," "}
Local aPHlpEsp9 := {"Usuário sem acesso a rotina de exclusão."," "}
Local aPHlpIng9 := {"Usuário sem acesso a rotina de exclusão."," "}

//Ajuste de Novos Helps
PutHelp("PTMSA19013",aHlpPor1,aHlpIng1,aHlpEsp1,.F.)
PutHelp("PTMSA19014",aPHlpPor2,aPHlpIng2,aPHlpEsp2)
PutHelp("STMSA19014",aSHlpPor2,aSHlpIng2,aSHlpEsp2)
PutHelp("PTMSA19015",aPHlpPor3,aPHlpIng3,aPHlpEsp3)
PutHelp("PTMSA19016",aPHlpPor4,aPHlpIng4,aPHlpEsp4)
PutHelp("PTMSA19017",aPHlpPor5,aPHlpIng5,aPHlpEsp5)
PutHelp("PTMSA19018",aPHlpPor6,aPHlpIng6,aPHlpEsp6)
PutHelp("PTMSA19019",aPHlpPor7,aPHlpIng7,aPHlpEsp7)
PutHelp("PTMSA19020",aPHlpPor8,aPHlpIng8,aPHlpEsp8)
PutHelp("PTMSA19021",aPHlpPor9,aPHlpIng9,aPHlpEsp9)

aPHlpPor3 := {"Verifique o parametro MV_MDFEEXC."}
aPHlpEsp3 := {}
aPHlpIng3 := {}

PutHelp("STMSA19015",aPHlpPor3,aPHlpIng3,aPHlpEsp3)
Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o:    ³AjustaSX3  ³ Autor:³ Katia Bianchi          ³ Data:³12/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o: ³Ajusta SX3 da DTX                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe:   ³AjustaSX3()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso:       ³ TMSA190                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX3()

Local aArea    := GetArea()
Local cReserv  := ""

DbSelectArea("SX3")
DbSetOrder(2)
If SX3->(dbSeek("DTC_QTDVOL"))
	cReserv  := SX3->X3_RESERV
	If SX3->(dbSeek("DTX_QTDVOL") .And. SX3->X3_RESERV<>cReserv)
		RecLock("SX3",.F.)
		SX3->X3_RESERV  := cReserv
		MsUnLock()
	EndIf
EndIf

RestArea(aArea)
Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMSA190Obs³ Autor:³ TOTVS                 ³ Data:³19/09/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Observacao do Cancelamento do Manifesto                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA190Obs                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA190Obs(cObsCan)

Local oDlgObs
Local nOpcao   := 0
Local cObsDlg  := ""
Local lRet     := .T.

DEFINE MSDIALOG oDlgObs TITLE STR0050 FROM 15,20 TO 25,62 

@ 0.5,0.7  GET oGet VAR cObsDlg OF oDlgObs MEMO SIZE 150,40

DEFINE SBUTTON FROM 52,100 TYPE 1 OF oDlgObs ENABLE ACTION (nOpcao := 1,oDlgObs:End())
DEFINE SBUTTON FROM 52,128 TYPE 2 OF oDlgObs ENABLE ACTION (nOpcao := 0,oDlgObs:End())

ACTIVATE MSDIALOG oDlgObs CENTERED

If nOpcao == 0
	lRet:= .F.
Else
	cObsDlg := NoAcentoCte( cObsDlg )
	If Empty(cObsDlg) .Or. Len(AllTrim(cObsDlg)) < 15
		Help("", 1, "TMSA19016") 
		lRet:= .F.
	Else
		cObsCan:= cObsDlg
	EndIf
EndIf

Return(lRet)     
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMSA190Ser³ Autor:³ Alex Amaral           ³ Data:³12/06/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função que retorna o numero do manifesto                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA190Ser                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA190Ser()

Local cRet  	:= "" 
Local cNumNF  	:= "" 
Local cFilSx5	:= xFilial("SX5")      
Local lContinua := .T.
Local __lChgX5FIL := ExistBlock("CHGX5FIL")
Local cTabSX5   := ""

If !Empty(cSerman)                   
	IF __lChgX5FIL
		cFilSx5 := ExecBlock("CHGX5FIL",.f.,.f.)
	Endif
	
	DbSelectArea("SX5")
	dbSetOrder(1)
	
	If SX5->(MsSeek(xFilial("SX5")+"00PT"))
		cTabSX5 := "PT"
	Else
		cTabSX5 := "ZV"
	EndIf
	
	If DbSeek(cFilSX5+cTabSX5+cSerman) 

 		If InTransact()
			If !RecLock("SX5",.F.)
				lContinua := .F.
			EndIf
		Else
			While ( !SX5->(MsRLock()) )
				nVezes ++
				If ( nVezes > 10 )
					Help(" ",1,"TMSA19020") //Ocorreu algum problema na última geração de manifesto
					lContinua := .F.
					Exit
				EndIf
				Sleep(100)
			EndDo
       EndIf

		If ( lContinua )
			cRet := StrZero( Val( SX5->X5_DESCRI ),TamSx3("DTX_MANIFE")[1],0 )  
			cNumNF := Soma1(Alltrim(SX5->X5_DESCRI))
			SX5->X5_DESCRI  := cNumNF
			SX5->X5_DESCSPA := cNumNF
			SX5->X5_DESCENG := cNumNF			
		EndIf   
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Destrava os registro do SX5                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !InTransact()
			SX5->(MsRUnLock())
		Else
			SX5->(MsUnlock())
		EndIf
	Else                 
		Help(' ', 1, 'TMSA19019', ,"Série: "+Alltrim(cSerman) ) //"Série do manifesto não encontrada na tabela genérica ZV"
	EndIf
Else 
	cRet  := GETSX8NUM("DTX","DTX_MANIFE")   
EndIf

Return(cRet)
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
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
Static Function MenuDef()

Local lRTMSR04 := ExistBlock("RTMSR04")
Local lTMSR590 := FindFunction("TMSR590") .And. FindFunction("TRepInUse") //.And. TRepInUse()
Local lRTMSR28 := ExistBlock("RTMSR28")
Local aOpcMenu := {}                

Private aRotina := {}

If lRTMSR04 .Or. lTMSR590
	AAdd(aOpcMenu, { STR0035, 'TmsA190Imp'  ,0 ,2})
EndIf
If lRTMSR28
	AAdd(aOpcMenu, { STR0046, 'U_RTMSR28'  ,0 ,2})	    //-- DAMDFE
EndIf

aRotina	:= {	{ STR0002 ,"AxPesqui"  ,0,1,0,.F.},;	// "Pesquisar"
				{ STR0003 ,"TmsA190Mnt",0,2,0,NIL},;  	// "Visualizar"
				{ STR0004 ,"TmsA190Mnt",0,3,0,NIL},;  	// "Manifestar"
				{ STR0005 ,"TmsA190Mnt",0,5,0,NIL},;  	// "Excluir"
				{ STR0012 ,"TmsA190Leg",0,6,0,.F.},;  	// "Legenda"
				{ STR0035 ,aOpcMenu  ,0,7,0,NIL} }	// "Imprimir"

If IsInCallStack("TMSAF76")
	AAdd(aRotina, { STR0045 ,"Tmsae73" ,0,8,0,.F.} )	// "MDF-e"
Else
	AAdd(aRotina, { STR0045 ,"Tmsae73()" ,0,8,0,.F.} )	// "MDF-e"
EndIf			

Return(aRotina)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VgaPrincial³Autor:³ Fabio Marchiori       ³ Data:³01/07/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Procura a Viagem Principal	                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VgaPrincial                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function VgaPrincial(cFilOri, cViagem)

Local aViagens    := {}
Local aAreaDTR    := DTR->(GetArea())
Local cChave      := ""

	DbSelectArea("DTR")
	DbSetOrder(1)
	If MsSeek(xFilial("DTR") + cFilOri + cViagem)
		If Empty(DTR->DTR_FILVGE+DTR->DTR_NUMVGE)
			Aadd(aViagens, { DTR->DTR_FILORI, DTR->DTR_VIAGEM})
			//Achou Viagem Principal
		Else
			While .T.
				If !Empty(DTR->DTR_FILORI+DTR->DTR_NUMVGE)
					cChave := DTR->DTR_FILORI+DTR->DTR_NUMVGE
					DbSetOrder(1)
					If MsSeek(xFilial("DTR") + cChave)
						If Empty(DTR->DTR_FILVGE+DTR->DTR_NUMVGE)
							Aadd(aViagens, { DTR->DTR_FILORI, DTR->DTR_VIAGEM})
							Exit
							//Achou a Viagem Principal
						EndIf
					EndIf
				EndIf
			EndDo
		EndIf	
	EndIf
	
RestArea(aAreaDTR)
Return (aViagens)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VgaColigada³Autor:³ Fabio Marchiori       ³ Data:³01/07/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Procura Viagens Coligadas                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VgaColigada                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function VgaColigada(cFilOri, cViagem)

Local aViagens    := {{cFilOri, cViagem, .F.}}
Local aAreaDTR    := DTR->(GetArea())
Local nX          := 0

	DbSelectArea("DTR")
	DbSetOrder(2)
		//Viagem Principal
		For nX := 1 To Len(aViagens)
			If MsSeek(xFilial("DTR") + aViagens[nX][1] + aViagens[nX][2] )
				If aViagens[nX][3] == .F.
					While !DTR->( Eof() ) .And. DTR->DTR_FILVGE + DTR->DTR_NUMVGE = aViagens[nX][1] + aViagens[nX][2]
						aViagens[nX][3] := .T. 
						Aadd(aViagens, { DTR->DTR_FILORI, DTR->DTR_VIAGEM, .F.})
					DTR->( dbSkip() )
					EndDo
				EndIf
			EndIf
		Next nX
		// Viagem Principal + Coligadas 
		For nX := 1 To Len(aViagens)
			If MsSeek(xFilial("DTR") + aViagens[nX][1] + aViagens[nX][2] )
				If aViagens[nX][3] == .F.
					While !DTR->( Eof() ) .And. DTR->DTR_FILVGE + DTR->DTR_NUMVGE = aViagens[nX][1] + aViagens[nX][2]
						aViagens[nX][3] := .T. 
						Aadd(aViagens, { DTR->DTR_FILORI, DTR->DTR_VIAGEM, .F.})
					DTR->( dbSkip() )
					EndDo
				EndIf
			EndIf
		Next nX

RestArea(aAreaDTR)
Return (aViagens)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMS190LDUD³ Autor ³ Ruan Salvador         ³ Data ³24/04/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ISSUE     ³MLOG-2565                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÙ±±
±±³Descri‡…o ³Limpa os campos DUD_SERMAN,DUD_FILMAN,DUD_MANIFE da tabela  ³±±
±±³          ³DUD - Movimento de viagem, com a finalidade de "librarar"   ³±±
±±³          ³os conhecimento para geracao de um novo manifesto.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMS190LDUD(cFilOri, cViagem)

Local lRet := .T.
Local cFilEst  := {}
Local aMNConfl := {}
Local cMNConfl := ''
Local nCont
Local cAliasMNE

	cFilEst := TMS190ESTD(cFilOri, cViagem) /* Busca todas as Filiais por Estados, presentes nos conhecimentos da viagem */
	
	If !Empty(cFilEst) 
		aMNConfl := TMS190MNCF(cFilOri, cViagem, cFilEst) /* Busca todos manifesto que sao conflitantes com os novos conhecimentos*/ 
	EndIf
	
	If !Empty(aMNConfl)
		/* Mensagem com os manifestos conflitantes */
		For nCont := 1 To Len (aMNConfl)
			If cMNConfl = ''
				cMNConfl = CHR(13)+CHR(10) + STR0057 + aMNConfl[nCont,1] + STR0045 + ': '  + aMNConfl[nCont,2]
			Else
				cMNConfl += CHR(13)+CHR(10) + STR0057 + aMNConfl[nCont,1] + STR0045 + ': '  + aMNConfl[nCont,2]
			EndIf
		Next
		ApMsgStop (STR0051 + CHR(13)+CHR(10) + cMNConfl, STR0052 )
		Return .F.
	EndIf
	
	cAliasMNE := TMS190MNEN(cFilOri, cViagem) /* Busca todos os manifestos que foram encerrados antes de seu destino */

	If (cAliasMNE)->(!Eof())
		lRet := TMS190TDUD(cAliasMNE, cFilOri, cViagem)
	EndIf

Return (lRet) 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMS190ESTD³ Autor ³ Ruan Salvador         ³ Data ³24/04/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca todas as Filiais por Estados, presentes nos          ³±±
±±³          ³ conhecimentos da viagem                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMS190ESTD(cFilOri, cViagem)
	
local aEstados   := {} //Array contendo todas as filiais dos estados presentes na viagem
Local cAliasEst  := GetNextAlias() 
Local cQuery     := ''
Local cFilEst    
Local cEstados		  
Local nContEst 
Local cFilEst
	
	cQuery :=  " SELECT DISTINCT DUD_FILDCA " 
	cQuery +=  "   FROM "+RetSqlName('DUD')+" DUD "
	cQuery +=  "  WHERE DUD_FILIAL = '" + xFilial("DUD") + "'" 
	cQuery +=  "    AND DUD.DUD_FILORI = '" + cFilOri + "'"
	cQuery +=  "    AND DUD.DUD_VIAGEM = '" +cViagem + "'"
	cQuery +=  "    AND DUD.DUD_SERTMS = '2' " // 1-Coleta 2-Transporte 3-Entrega 
	cQuery +=  "    AND ISNULL(DUD.DUD_MANIFE,'"+Space(TamSX3('DUD_MANIFE')[1])+ "') = '"+Space(TamSX3('DUD_MANIFE')[1])+"'" 
	cQuery +=  "    AND DUD.DUD_STATUS NOT IN (4,9) " //1-Aberto 2-Transito 3-Carregado 4-Encerrado 9-Cancelado 
	cQuery +=  "    AND DUD.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasEst,.T.,.T.)
	
	aArea := (cAliasEst)->(GetArea())
	aAreaSM0 := SM0->(GetArea())
	
	/* Busca os Estados das filiais presentes nos conhecimentos da viagem*/
	While (cAliasEst)->(!Eof())
	   cEstados := Posicione('SM0',1,cEmpAnt + (cAliasEst)->DUD_FILDCA,'M0_ESTENT')
	   
	   If aScan( aEstados,{|x| x == cEstados }) = 0
	     aadd(aEstados,cEstados)
	   EndIf
	   
	   (cAliasEst)->(dbSkip())
	EndDo
	RestArea(aArea)
	
	/* Busca Filiais por Estado */
	For nContEst := 1 to Len(aEstados)
		DbSelectArea("SM0")
		SM0->(DbGoTop())
		
		While SM0->(!Eof())
			If SM0->M0_ESTENT == aEstados[nContEst] .and. SM0->M0_CODIGO == cEmpAnt
				If Empty(cFilEst)
					cFilEst := "'"+SM0->M0_CODFIL+"'"
				Else
					cFilEst := cFilEst + "," +"'"+SM0->M0_CODFIL+"'"
				EndIf
			EndIf     
		SM0->(dbSkip())
		EndDo
	End
	RestArea(aAreaSM0)
		
Return (cFilEst)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMS190MNCF³ Autor ³ Ruan Salvador         ³ Data ³24/04/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca todos manifesto que sao conflitantes com os novos    ³±±
±±³          ³ conhecimentos												    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMS190MNCF(cFilOri, cViagem, cFilEst)

Local cAliasDoc  := GetNextAlias()
Local cQuery := ''
Local aMNConfl := {} //Manifestos conflitantes

	cQuery :=  ""
	cQuery :=  " SELECT DISTINCT DUD.DUD_FILMAN , DUD.DUD_MANIFE " 
	cQuery +=  "   FROM "+RetSqlName('DUD')+" DUD,"+ RetSqlName('DTX')+" DTX "
	cQuery +=  "  WHERE DUD_FILIAL = '" + xFilial("DUD") + "'" 
	cQuery +=  "    AND DUD.DUD_FILORI = '" + cFilOri + "'"
	cQuery +=  "    AND DUD.DUD_VIAGEM = '" +cViagem + "'"
	cQuery +=  "    AND DUD.DUD_SERTMS = '2' " // 1-Coleta 2-Transporte 3-Entrega 
	cQuery +=  "    AND ISNULL(DUD.DUD_MANIFE,'"+Space(TamSX3('DUD_MANIFE')[1])+ "') <> '"+Space(TamSX3('DUD_MANIFE')[1])+"'" 
	cQuery +=  "    AND DUD.DUD_STATUS NOT IN (4,9) " //1-Aberto 2-Transito 3-Carregado 4-Encerrado 9-Cancelado
	cQuery +=  "    AND DUD.DUD_FILDCA IN ("+cFilEst+")"
	cQuery +=  "    AND DUD.D_E_L_E_T_ = ' ' " 
	cQuery +=  "    AND DTX.DTX_FILMAN = DUD.DUD_FILMAN "
	cQuery +=  "    AND DTX.DTX_MANIFE = DUD.DUD_MANIFE "
	cQuery +=  "    AND DTX.DTX_SERMAN = DUD.DUD_SERMAN "
	cQuery +=  "	  AND DTX.DTX_STATUS IN (1,2) " 
	cQuery +=  "    AND DTX.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDoc,.T.,.T.)
	aArea := (cAliasDoc)->(GetArea())
	
	While (cAliasDoc)->(!Eof())
		Aadd(aMNConfl, {(cAliasDoc)->DUD_FILMAN, (cAliasDoc)->DUD_MANIFE})
		(cAliasDoc)->(dbSkip())   
	EndDo
	RestArea(aArea)
	
Return (aMNConfl)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMS190MNEN³ Autor ³ Ruan Salvador         ³ Data ³24/04/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca todos os manifestos que foram encerrados antes de    ³±±
±±³          ³ seu destino 													    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMS190MNEN(cFilOri, cViagem)

Local cQuery := ''
Local cAliasMNE  := GetNextAlias()

	cQuery :=  ""
	cQuery :=  " SELECT DUD.DUD_FILMAN , DUD.DUD_MANIFE, DUD.DUD_SERMAN, DUD.DUD_FILDOC, DUD.DUD_DOC, DUD.DUD_SERIE, DUD.DUD_FILDCA, DUD.DUD_SEQUEN " 
	cQuery +=  "   FROM "+RetSqlName('DUD')+" DUD,"+ RetSqlName('DTX')+" DTX "
	cQuery +=  "  WHERE DUD_FILIAL = '" + xFilial("DUD") + "'" 
	cQuery +=  "    AND DUD.DUD_FILORI = '" + cFilOri + "'"
	cQuery +=  "    AND DUD.DUD_VIAGEM = '" +cViagem + "'"
	cQuery +=  "    AND DUD.DUD_SERTMS = '2' " // 1-Coleta 2-Transporte 3-Entrega 
	cQuery +=  "    AND ISNULL(DUD.DUD_MANIFE,'"+Space(TamSX3('DUD_MANIFE')[1])+ "') <> '"+Space(TamSX3('DUD_MANIFE')[1])+"'" 
	cQuery +=  "    AND DUD.DUD_STATUS NOT IN (4,9) " //1-Aberto 2-Transito 3-Carregado 4-Encerrado 9-Cancelado
	cQuery +=  "    AND DUD.D_E_L_E_T_ = ' ' " 
	cQuery +=  "    AND DTX.DTX_FILMAN = DUD.DUD_FILMAN "
	cQuery +=  "    AND DTX.DTX_MANIFE = DUD.DUD_MANIFE "
	cQuery +=  "    AND DTX.DTX_SERMAN = DUD.DUD_SERMAN "
	cQuery +=  "    AND DTX.DTX_STATUS = 3 " //Encerrado
	cQuery +=  "    AND DTX.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasMNE,.T.,.T.)

Return (cAliasMNE)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMS190TDUD³ Autor ³ Ruan Salvador         ³ Data ³24/04/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela de selecao de conhecimentos que tiveram MDF-e         ³±±
±±³          ³ encerrado antes do destino (UF)           				    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMS190TDUD(cAliasMNE, cFilOri, cViagem)

Local aButtons    := {} //Botoes da tela 
Local aStructBrw  := {} //Estrutura da tela
Local aCamposBrw  := {} //Campos que compoem a tela
Local aColsBrw    := {} //Colunas que compoem a tela
Local lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0
Local cAliComp    := GetNextAlias()
Local aAreaSX3    := SX3->(GetArea())
Local aAreaDUD    := DUD->(GetArea())
Local nCont     
Local lRetDUD
Local cFilEst  := {}
Local aMNConfl := {}
Local cMNConfl := ''
	
	Aadd(aCamposBrw,"DUD_FILMAN")
	Aadd(aCamposBrw,"DUD_MANIFE")
	Aadd(aCamposBrw,"DUD_SERMAN")
	Aadd(aCamposBrw,"DUD_FILDOC")
	Aadd(aCamposBrw,"DUD_DOC")
	Aadd(aCamposBrw,"DUD_SERIE")
	Aadd(aCamposBrw,"DUD_FILDCA")
	Aadd(aCamposBrw,"DUD_SEQUEN")

	Aadd(aStructBrw, {"MARK"  , "C", 1, 0})
	
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2)) 
	
	For nCont := 1 To Len(aCamposBrw)
		If SX3->(MsSeek(aCamposBrw[nCont])) 
			Aadd(aStructBrw, {aCamposBrw[nCont], SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL})
		EndIf
		
		If aCamposBrw[nCont] != 'DUD_SEQUEN' 
			oBrwCol := FWBrwColumn():New()
			oBrwCol:SetType(SX3->X3_TIPO)
			oBrwCol:SetData(&("{|| " + aCamposBrw[nCont] + " }"))
			oBrwCol:SetTitle(Trim(X3TITULO()))
			oBrwCol:SetSize(SX3->X3_TAMANHO)
			oBrwCol:SetDecimal(SX3->X3_DECIMAL)
			oBrwCol:SetPicture(SX3->X3_PICTURE)
			oBrwCol:SetReadVar(aCamposBrw[nCont])
			AAdd(aColsBrw, oBrwCol)
		EndIf	                
	Next
	RestArea(aAreaSX3)

	cAliComp := CriaTrab(aStructBrw, .T.)
	DbUseArea( .T.,, cAliComp, "TRB", .F. , .F. ) 
	DbSelectArea("TRB") 
	
	While (cAliasMNE)->(!Eof())
		("TRB")->(RecLock(("TRB"), .T.))
		("TRB")->DUD_FILMAN := (cAliasMNE)->DUD_FILMAN
		("TRB")->DUD_MANIFE := (cAliasMNE)->DUD_MANIFE
		("TRB")->DUD_SERMAN := (cAliasMNE)->DUD_SERMAN
		("TRB")->DUD_FILDOC := (cAliasMNE)->DUD_FILDOC
		("TRB")->DUD_DOC    := (cAliasMNE)->DUD_DOC
		("TRB")->DUD_SERIE  := (cAliasMNE)->DUD_SERIE
		("TRB")->DUD_FILDCA := (cAliasMNE)->DUD_FILDCA
		("TRB")->DUD_SEQUEN := (cAliasMNE)->DUD_SEQUEN
		("TRB")->(MsUnlock())
		(cAliasMNE)->(dbSkip())
	EndDo
	
	oDlgMan := FWDialogModal():New()
	oDlgMan:SetBackground(.F.)
	oDlgMan:SetTitle(STR0055) 
	oDlgMan:SetEscClose(.T.)
	oDlgMan:SetSize(300, 500)
	oDlgMan:CreateDialog()

	oPnlModal := oDlgMan:GetPanelMain()

	oFWLayer := FWLayer():New() //-- Container
	oFWLayer:Init(oPnlModal, .F., .F.) //-- Inicializa container

	oFWLayer:AddLine('LIN', 100, .F.) //-- Linha
	oFWLayer:AddCollumn('COL', 100, .F., 'LIN') //-- Coluna

	oPnlObj := oFWLayer:GetColPanel('COL', 'LIN')
	
	oMarkBrw := FWMarkBrowse():New()
	oMarkBrw:SetTemporary(.T.)
	oMarkBrw:SetColumns(aColsBrw)
	oMarkBrw:SetAlias("TRB")
	oMarkBrw:SetFieldMark("MARK")
	oMarkBrw:SetDescription(STR0056)	
	oMarkBrw:SetOwner(oPnlObj)
	oMarkBrw:SetWalkThru(.F.)
	oMarkBrw:SetAmbiente(.F.)
	oMarkBrw:DisableConfig()
	oMarkBrw:DisableFilter()
	oMarkBrw:DisableReport()
	oMarkBrw:DisableSeek()
	oMarkBrw:DisableSaveConfig()

	bConfir := {|| oDlgMan:DeActivate(),;
					 lRetDUD    := .T.}

	bCancel := {|| oDlgMan:DeActivate(),;
					 lRetDUD    := .F.}
	    
	//-- Cria botoes de operacao
	Aadd(aButtons, {"", STR0053, bConfir, , , .T., .F.}) // 'Confirmar'
	Aadd(aButtons, {"", STR0054, bCancel, , , .T., .F.}) // 'Cancelar'                                               
	oDlgMan:AddButtons(aButtons)
	
	oMarkBrw:Activate()
	While TRB->(!Eof())
		oMarkBrw:MarkRec() 
	TRB->(dbSkip())
	EndDo
	oMarkBrw:Refresh(.T.)
	oMarkBrw:GoTop(.T.)
	
	oDlgMan:Activate()
	
	If lRetDUD 
		aArea := TRB->(GetArea())
		TRB->(DbGoTop())
		
		While TRB->(!Eof()) 
			If !Empty(TRB->MARK) .or. TRB->MARK <> ' '  
				DUD->( dbSetOrder(2) ) //DUD_FILIAL+DUD_FILORI+DUD_VIAGEM+DUD_SEQUEN+DUD_FILDOC+DUD_DOC+DUD_SERIE
				If DUD->(MsSeek( xFilial("DUD") + cFilOri + cViagem + TRB->DUD_SEQUEN + TRB->DUD_FILDOC + TRB->DUD_DOC + TRB->DUD_SERIE ))
					
					RecLock("DUD", .F.)
					DUD->DUD_FILMAN := Space( Len( DUD->DUD_FILMAN ) )
					DUD->DUD_MANIFE := Space( Len( DUD->DUD_MANIFE ) )
				   	DUD->DUD_SERMAN := Space( Len( DUD->DUD_SERMAN ) )
					MsUnLock()		
	
				EndIf
			EndIf
			TRB->(dbSkip())
		EndDo
		RestArea(aArea)
		RestArea(aAreaDUD)
		
		cFilEst := TMS190ESTD(cFilOri, cViagem) /* Busca todas as Filiais por Estados, presentes nos conhecimentos da viagem */
	
		If !Empty(cFilEst) 
			aMNConfl := TMS190MNCF(cFilOri, cViagem, cFilEst) /* Busca todos manifesto que sao conflitantes com os novos conhecimentos*/ 
		EndIf
		
		If !Empty(aMNConfl)
			/* Mensagem com os manifestos conflitantes */
			For nCont := 1 To Len (aMNConfl)
				If cMNConfl = ''
					cMNConfl = CHR(13)+CHR(10) + STR0057 + aMNConfl[nCont,1] + STR0045 + ': '  + aMNConfl[nCont,2]
				Else
					cMNConfl += CHR(13)+CHR(10) + STR0057 + aMNConfl[nCont,1] + STR0045 + ': '  + aMNConfl[nCont,2]
				EndIf
			Next
			ApMsgStop (STR0051 + CHR(13)+CHR(10) + cMNConfl, STR0052 )
			Return .F.
		EndIf
	EndIf
	
	//-- Ao finalizar, elimina tabelas temporarias
	DbSelectArea('TRB')
	DbCloseArea()
	If File(cAliComp+GetDBExtension())
		FErase(cAliComp+GetDBExtension())
	EndIf
Return (lRetDUD)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMS190EXCO³ Autor ³ Aluizio Habizenreuter ³ Data ³09/06/2017³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para exclusao dos Manifestos emitidos em comboio.   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMS190EXCO(cFilMan, cManife, cSerMan, lDTX_SERMAN, lDTX_CODVEI, cObsCan)

Local cAliasCom := GetNextAlias()
Local cManfsExc := ''
Local aAreaDTX  := DTX->(GetArea())
Local lConfirma := .T. 

Default cFilMan := ''
Default cManife := ''
Default cSerMan := ''
Default lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0
Default lDTX_CODVEI := DTX->(FieldPos("DTX_CODVEI")) > 0
Default cObsCan   := ""

cQuery := " SELECT DTX1.* FROM " + RetSqlName('DTX')+" DTX1  "
cQuery += " WHERE DTX1.DTX_FILMAN = '" + cFilMan + "'"

//Exclusao dos Manifestos do Comboio a partir do primeiro MDFe do comboio.
cQuery += " AND (DTX1.DTX_PRMACO = '" + cManife + "'" 
cQuery += "  OR  DTX1.DTX_MANIFE = (SELECT DTX2.DTX_PRMACO FROM " + RetSqlName('DTX') + " DTX2 WHERE DTX2.DTX_FILMAN = '" + DTX->DTX_FILMAN + "' and DTX2.DTX_MANIFE = '" + cManife + "' and DTX2.D_E_L_E_T_ = ' '))"

If lDTX_SERMAN
	cQuery += " AND DTX1.DTX_SERMAN = '" + cSerMan + "'" 
EndIf

cQuery += " AND DTX1.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasCom,.T.,.T.)
TcSetField(cAliasCom ,"DTX_DATMAN ","D",8,0) 

While (cAliasCom)->(!Eof())

	If Empty(cManfsExc)
		cManfsExc := (cAliasCom)->DTX_MANIFE
	Else
		cManfsExc += ", " + (cAliasCom)->DTX_MANIFE
	EndIf 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Tabela para envio do Cancelamento da MDFe                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If DTX->(FieldPos('DTX_TIPMAN')) > 0 .And. (cAliasCom)->DTX_TIPMAN == '2' .And. (cAliasCom)->DTX_STIMDF == '2' 
		RecLock("DYN", .T.)
		DYN->DYN_FILIAL := xFilial('DYN')
		DYN->DYN_FILMAN := (cAliasCom)->DTX_FILMAN
		DYN->DYN_MANIFE := (cAliasCom)->DTX_MANIFE
		If lDTX_SERMAN
			DYN->DYN_SERMAN := (cAliasCom)->DTX_SERMAN
		EndIf
		DYN->DYN_FILORI := (cAliasCom)->DTX_FILORI
		DYN->DYN_VIAGEM := (cAliasCom)->DTX_VIAGEM
		DYN->DYN_DATMAN := (cAliasCom)->DTX_DATMAN
		DYN->DYN_HORMAN := (cAliasCom)->DTX_HORMAN
		DYN->DYN_FILDCA := (cAliasCom)->DTX_FILDCA
		DYN->DYN_CDRDES := (cAliasCom)->DTX_CDRDES
		If lDTX_CODVEI				
			DYN->DYN_CODVEI := (cAliasCom)->DTX_CODVEI
		EndIf	
		DYN->DYN_CHVMDF := (cAliasCom)->DTX_CHVMDF
		DYN->DYN_PRIMDF := (cAliasCom)->DTX_PRIMDF
		DYN->DYN_STIMDF := (cAliasCom)->DTX_STIMDF
		DYN->DYN_RTIMDF := (cAliasCom)->DTX_RTIMDF
		DYN->DYN_IDIMDF := (cAliasCom)->DTX_IDIMDF
		DYN->DYN_CTGMDF := (cAliasCom)->DTX_CTGMDF
		DYN->DYN_STCMDF := '0'
		DYN->DYN_RTCMDF := STR0049 //'016 - Cancelamento do MDF-e nao transmitido.
		DYN->DYN_IDCMDF := ''
		MSMM(DYN->DYN_CODOBS,,,cObsCan,1,,,"DYN","DYN_CODOBS")
		If !Empty((cAliasCom)->DTX_PRMACO)
			DYN->DYN_PRMACO := (cAliasCom)->DTX_PRMACO
		EndIf
		MsUnLock()
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui DTX(Manifesto de Carga).                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("DTX")
	DbSetOrder(2)
	If MsSeek(xFilial("DTX") + (cAliasCom)->DTX_FILMAN + (cAliasCom)->DTX_MANIFE)	
		RecLock("DTX", .F.)
		DTX->(dbDelete())
		MsUnLock()
	EndIf
	
	(cAliasCom)->(dbSkip())
EndDo

If !Empty(cManfsExc)
	lConfirma := MsgYesNo("O Manifesto que esta sendo excluido foi gerado a partir de processo de comboio. Por conta disso, os Manifestos a seguir tambem serão excluidos: " + cManfsExc + ". Confirma a exclusão de todos os Manifestos?")
EndIf

RestArea(aAreaDTX)
(cAliasCom)->(dbCloseArea())
	
Return lConfirma


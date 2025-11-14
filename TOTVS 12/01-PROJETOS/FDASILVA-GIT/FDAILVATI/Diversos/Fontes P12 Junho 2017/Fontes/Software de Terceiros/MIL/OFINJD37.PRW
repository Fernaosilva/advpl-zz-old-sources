
#include 'protheus.ch'
#include 'tbiconn.ch'
#include 'OFINJD37.ch'

/*/{Protheus.doc} mil_ver()
    Versao do fonte modelo novo

    @author Vinicius Gati
    @since  12/08/2015
/*/
Static Function mil_ver()
	If .F.
		mil_ver()
	EndIf
Return "4"

/*/{Protheus.doc} OFINJD37 "Nível de atendimento por Cliente"

  Pontos de entrada:
		N/A		
	Parametros:
		N/A

    @author Vinicius Gati
    @since  16/10/2015
/*/
Function OFINJD37()
	Private oHlp     := DMS_ArrayHelper():New()
	Private oSqlH    := DMS_SqlHelper():New()
	Private oMetas   := DMS_MetasDeInteresseDAO():New()
	Private aMetas   := {}
	Private aSizeAut := MsAdvSize(.t.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
	Private oVerm    := LoadBitmap( GetResources() , "BR_VERMELHO" )  // Nada atendido
	Private oAmar    := LoadBitmap( GetResources() , "BR_AMARELO"  )  // Parcialmente atendido
	Private oVerd    := LoadBitmap( GetResources() , "BR_VERDE"    )  // Atendido
	Private oBtnImprimir := nil
	Private oCampDAO := DMS_CampanhaDAO():New()
	Private aIntCab := {} // Cabeçalhos da função FGX_VISINT
	Private aIntIte := {} // Itens da função FGX_VISINT

	AADD(aIntCab, {STR0013  /*Cliente    */ , "C", 030, "@!"          })
	AADD(aIntCab, {STR0014  /*Loja       */ , "C", 020, "@!"          })
	AADD(aIntCab, {STR0022  /*Nome       */ , "C", 055, "@!"          })
	AADD(aIntCab, {STR0024  /*Grupo      */ , "C", 035, "@!"          })
	AADD(aIntCab, {STR0025  /*Código     */ , "C", 030, "@!"          })
	AADD(aIntCab, {STR0023  /*Cod Item   */ , "C", 030, "@!"          })
	AADD(aIntCab, {STR0015  /*Desc. Peça */ , "C", 040, "@!"          })
	AADD(aIntCab, {STR0016  /*Qtd Hits   */ , "N", 030, "@E 999"      })
	AADD(aIntCab, {STR0017  /*Imediato   */ , "N", 030, "@E 99999999" })
	AADD(aIntCab, {STR0018  /*NA         */ , "C", 050, "@!"          })

	FS_GtParametros()

	FS_UILoad()

	SetKey(VK_F7, nil)
	SetKey(VK_F8, nil)
Return NIL

/*/{Protheus.doc} FS_UILoad

	@author       Vinicius Gati
	@since        01/11/2016
	@description  Desenha a interface com usuario

/*/
Static Function FS_UILoad()
	Local aObjects := {} , aPosObj := {} , aInfo := {}
	cSizeCli       := SPACE(TAMSX3("A1_COD")[1])
	cSizeLoja      := SPACE(TAMSX3("A1_LOJA")[1])
	dDtIni         := dDatabase-30
	dDtFin         := dDatabase
	cProdut        := SPACE(TAMSX3("B1_COD")[1])
	aAcoesRel      := {;
		{ "PARAMETROS", {|| Pergunte('OFJD37'), oLbMetas:Refresh() }, ("<F7> "+ STR0021 /*"Configuração"*/) },;
		{ "PARAMETROS", {|| FS_MetasLeg() }, ("<F8> "+ STR0007 /*"Legenda"*/) };
	}
	SetKey(VK_F7, {|| Pergunte('OFJD37'), oLbMetas:Refresh() }) // setando a configuracao de parametros no atalho F7
	SetKey(VK_F8, {|| FS_MetasLeg() }) // setando a configuracao de parametros no atalho F7
	AAdd( aObjects, { 01 , 26 , .T. , .F. } ) // Filtro
	AAdd( aObjects, { 01 , 10 , .T. , .T. } ) // ListBox
	aInfo   := { aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
	aPosObj := MsObjSize (aInfo, aObjects,.F.)

	//"Relatório 'Nível de atendimento por cliente'"
	DEFINE MSDIALOG oWindow TITLE STR0003 FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL
	//
	@ aPosObj[1,1] + 002 , aPosObj[1,2] TO aPosObj[1,3] , aPosObj[1,4] LABEL STR0019 /*"Filtro"*/ OF oWindow PIXEL // label bloco
	
	// Filtro Cliente
	@ aPosObj[1,1] + 012 , aPosObj[1,2] + 008 SAY STR0011 OF oWindow PIXEL
	@ aPosObj[1,1] + 011 , aPosObj[1,2] + 040 MSGET oGtCli  VAR cSizeCli PICTURE "@!" F3 "SA1" SIZE 15,08 OF oWindow PIXEL HASBUTTON
	// Filtro Loja Cli
	@ aPosObj[1,1] + 012 , aPosObj[1,2] + 080 SAY STR0012 OF oWindow PIXEL
	@ aPosObj[1,1] + 011 , aPosObj[1,2] + 095 MSGET oGtLoja VAR cSizeLoja PICTURE "@R 99" SIZE 20,08 OF oWindow PIXEL HASBUTTON

	// Data Inicial
	@ aPosObj[1,1] + 012 , aPosObj[1,2] + 120 SAY STR0009 /*Data I*/ OF oWindow PIXEL
	@ aPosObj[1,1] + 011 , aPosObj[1,2] + 150 MSGET oGtDtI VAR dDtIni PICTURE "@D" SIZE 45,08 OF oWindow PIXEL HASBUTTON
	// Data Final
	@ aPosObj[1,1] + 012 , aPosObj[1,2] + 195 SAY STR0010 /*Data F*/ OF oWindow PIXEL
	@ aPosObj[1,1] + 011 , aPosObj[1,2] + 225 MSGET oGtDtF VAR dDtFin PICTURE "@D" SIZE 45,08 OF oWindow PIXEL HASBUTTON

	@ aPosObj[1,1] + 011 , aPosObj[1,4] - 060 BUTTON oFiltra PROMPT STR0008 /*Filtrar*/ OF oWindow SIZE 50,10 PIXEL ACTION FS_Buscar()
	//
	aLBHeader := {}
	@ aPosObj[2,1] + 000 , aPosObj[2,2] + 000 LISTBOX oLbMetas ;
		FIELDS ;
		HEADER   "", STR0013 /*'Cliente'*/, STR0014 /*'Loja'*/, STR0022 /*"Nome"*/,  STR0024/*Grupo*/, STR0025/*Código*/, STR0023/*Cód Item*/, STR0015 /*'Desc. Peça'*/,  STR0016 /*'Qtd Hits'*/,  STR0017 /*'Imediato'*/, STR0018 /*'NA'*/ ;
		COLSIZES 35,                    30,                 30,                100,                30,                30,                  30,                       50,                      30,                      30,              30  ;
		SIZE aPosObj[2,4] - 2,aPosObj[2,3] - aPosObj[2,1] - 15 OF oWindow PIXEL ;
		ON DBLCLICK FS_DblClick()
	oLbMetas:SetArray(aMetas)
	oLbMetas:bLine        := FS_Valores()
	oLbMetas:bHeaderClick := FS_HeaderClick()
	//
	// Nível de atendimento geral
	cTotNa := "                      "
	@ aPosObj[2,3] - 011 , 010 SAY STR0020 /*"NA do período:"*/ OF oWindow PIXEL
	@ aPosObj[2,3] - 012 , 085 MSGET oGtTotNa VAR cTotNa SIZE 60,08 OF oWindow PIXEL WHEN .F.
	//
	@ aPosObj[2,3] - 012 , 170 BUTTON oBtnImprimir PROMPT STR0026 /*"Imprimir"*/ OF oWindow SIZE 60,08 PIXEL ACTION FS_Imprimir()
	//
	FS_Buscar()
	//
	ACTIVATE MSDIALOG oWindow ON INIT (EnchoiceBar(oWindow, {|| lOk:=.t., oWindow:End() }, { || oWindow:End() },,aAcoesRel))

Return .T.

/*/{Protheus.doc} FS_DblClick

	@author       Vinicius Gati
	@since        01/11/2016
	@description  Evento double click do grid

/*/
Static Function FS_DblClick()
Return .T.

/*/{Protheus.doc} FS_HeaderClick

	@author       Vinicius Gati
	@since        01/11/2016
	@description  Evento header click do grid

/*/
Static Function FS_HeaderClick()
Return { |oObj,nCol| IIf( nCol == 1, FS_MetasLeg(), Nil) }

/*/{Protheus.doc} FS_Valores

	@author       Vinicius Gati
	@since        01/11/2016
	@description  Indica os valores mostrados em cada coluna do listbox

/*/
Static Function FS_Valores()
Return { || IIF(LEN(oLbMetas:aArray) < oLbMetas:nAt, {oVerd,"","","","","","","","","","",""},;
	{ ;
		FS_ShowStatus( (100*oLbMetas:aArray[oLbMetas:nAt]:GetValue('VQ3_IMEDB'))/oLbMetas:aArray[oLbMetas:nAt]:GetValue('VQ3_HITSB') ) ,;
		oLbMetas:aArray[oLbMetas:nAt]:GetValue('VQ3_CODCLI'),;
		oLbMetas:aArray[oLbMetas:nAt]:GetValue('VQ3_LOJCLI'),;
		oLbMetas:aArray[oLbMetas:nAt]:GetValue('A1_NOME'),;
		oLbMetas:aArray[oLbMetas:nAt]:GetValue('B1_GRUPO'),;
		oLbMetas:aArray[oLbMetas:nAt]:GetValue('VQ3_PRODUT'),;
		oLbMetas:aArray[oLbMetas:nAt]:GetValue('B1_CODITE'),;
		oLbMetas:aArray[oLbMetas:nAt]:GetValue('B1_DESC'),;
		oLbMetas:aArray[oLbMetas:nAt]:GetValue('VQ3_HITSB'),;
		oLbMetas:aArray[oLbMetas:nAt]:GetValue('VQ3_IMEDB'),;
		FS_IntFmtCol((100*oLbMetas:aArray[oLbMetas:nAt]:GetValue('VQ3_IMEDB'))/oLbMetas:aArray[oLbMetas:nAt]:GetValue('VQ3_HITSB'));
	})}

/*/{Protheus.doc} FS_Buscar

	@author       Vinicius Gati
	@since        01/11/2016
	@description  Busca os dados de Interesses

/*/
Static Function FS_Buscar()
	Local cQuery  := ""
	Local oSqlHlp := DMS_SqlHelper():New()
	Local oArrHlp := DMS_ArrayHelper():New()
	Local aValues := {}
	Local nIdx    := 0
	Local nSum    := 0.0
	Local cMedia  := ""

	cQuery += " SELECT VQ3_CODCLI, VQ3_LOJCLI, A1_NOME, VQ3_PRODUT, B1_CODITE, B1_GRUPO, B1_DESC, SUM(VQ3_HITSB) VQ3_HITSB, SUM(VQ3_IMEDB) VQ3_IMEDB FROM " + RetSqlName('VQ3') + " VQ3 "
	cQuery += " INNER JOIN " + RetSqlName("SA1") + " SA1 ON A1_FILIAL = '"+xFilial('SA1')+"' AND A1_COD = VQ3_CODCLI AND A1_LOJA = VQ3_LOJCLI AND SA1.D_E_L_E_T_ = ' ' "
	cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON B1_COD    =  VQ3_PRODUT AND SB1.D_E_L_E_T_ = ' ' "
	cQuery += " WHERE VQ3_FILIAL = '"+xFilial('VQ3')+"' AND VQ3_HITSB > 0 AND VQ3.D_E_L_E_T_ = ' ' "
	if ! Empty(cSizeCli) .AND. ! Empty(cSizeLoja)
		cQuery += " AND VQ3_CODCLI = '"+cSizeCli+"' AND VQ3_LOJCLI = '"+cSizeLoja+"' "
	ElseIf ! Empty(cSizeCli)
		cQuery += " AND VQ3_CODCLI = '"+cSizeCli+"' "
	EndIf
	If ! Empty(dDtIni ) .AND. ! Empty(dDtFin)
		cQuery += " AND (VQ3_ANO+VQ3_MES+VQ3_DIA) >= '" + DTOS(dDtIni) + "' AND (VQ3_ANO+VQ3_MES+VQ3_DIA) <= '" + DTOS(dDtFin) + "' "
	EndIf
	If ! Empty(cProdut)
		cQuery += " AND VQ3_PRODUT = '"+cProdut+"' "
	EndIf
	cQuery += " GROUP BY VQ3_CODCLI, VQ3_LOJCLI, A1_NOME, VQ3_PRODUT, B1_CODITE, B1_GRUPO, B1_DESC "

	aRegs := oSqlHlp:GetSelect({;
		{'campos', {"VQ3_CODCLI", "VQ3_LOJCLI", "A1_NOME", "VQ3_PRODUT", "B1_DESC", "VQ3_HITSB", "VQ3_IMEDB", "B1_CODITE", "B1_GRUPO"}},;
		{'query' , cQuery};
	})

	aValues := oArrHlp:Map(aRegs, {|reg| (100*reg:GetValue('VQ3_IMEDB')) / reg:GetValue('VQ3_HITSB') })
	For nIdx := 1 to LEN(aValues)
		nSum += aValues[nIdx]
	Next
	nMedia := nSum/LEN(aValues)
	cMedia := FG_AlinVlrs(Transform(nMedia, "@E 9999.9"))
	cTotNa := cMedia

	oLbMetas:SetArray( aRegs )
	oLbMetas:bLine := FS_Valores()
	oLbMetas:Refresh()
Return .T.

/*/{Protheus.doc} FS_MetasLeg

	@author       Vinicius Gati
	@since        01/04/2016
	@description  Mostra a legenda dos status dos movimentos de estoque

/*/
Static Function FS_MetasLeg()
	Local aLegenda := {          ;
		{'BR_VERDE'    , STR0004 /*'Alto' */  },; //Atendido
		{'BR_AMARELO'  , STR0005 /*'Médio' */ },; //Parcialmente Atendido
		{'BR_VERMELHO' , STR0006 /*'Baixo' */ } ; //Não atendido
	}

	BrwLegenda( STR0007, STR0007, aLegenda ) // Legenda
Return

/*/{Protheus.doc} FS_Imprimir

	@author       Vinicius Gati
	@since        29/08/2016
	@description  Mostra a legenda dos status dos movimentos de estoque

/*/
Static Function FS_Imprimir()
	if LEN(oLbMetas:aArray) > 0
		aRel := {}
		AEVAL( oLbMetas:aArray, {|el| AADD(aRel , {;
			el:GetValue('VQ3_CODCLI'),;
			el:GetValue('VQ3_LOJCLI'),;
			el:GetValue('A1_NOME'   ),;
			el:GetValue('B1_GRUPO'  ),;
			el:GetValue('VQ3_PRODUT'),;
			el:GetValue('B1_CODITE' ),;
			el:GetValue('B1_DESC'   ),;
			el:GetValue('VQ3_HITSB' ),;
			el:GetValue('VQ3_IMEDB' ),;
			FS_IntFmtCol((100*el:GetValue('VQ3_IMEDB'))/el:GetValue('VQ3_HITSB'));
		}) })

		FGX_VISINT("OFINJD37" , STR0003 /*"Relatório de ..."*/ , aIntCab , aRel , .F. )
	Else
		MsgInfo(STR0027 /*"Nenhum registro encontrar para impressão"*/)
	EndIf
Return

/*/{Protheus.doc} FS_GtParametros

	@author       Vinicius Gati
	@since        04/04/2016
	@description  Criação do SX1 para legenda
	@equivalent   ValidPerg
/*/
Static Function FS_GtParametros()
	Local i,j
	_sAlias := Alias()
	dbSelectArea("SX1")
	dbSetOrder(1)
	aRegs := {}

	AADD(aRegs,{"OFJD37","01",STR0001 /* Verde '>= que %'?    */,"","","MV_CH1","N", 3,0,0,"G","!VAZIO()","MV_PAR01","","","","85","","","","","","","","","","","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{"OFJD37","02",STR0002 /* Vermelho '<= que %'? */,"","","MV_CH2","N", 3,0,0,"G","!VAZIO()","MV_PAR02","","","","25","","","","","","","","","","","","","","","","","","","","","","","","","",""})

	For i:=1 to Len(aRegs)
		If !DbSeek(PADR("OFJD37", LEN(X1_GRUPO)) + aRegs[i,2])
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				FieldPut(j,aRegs[i,j])
			Next
			MsUnlock()
			dbCommit()
		EndIf
	Next
	DbSelectArea(_sAlias)

	Pergunte('OFJD37', .F.)
Return Nil

/*/{Protheus.doc} FS_IntFmtCol

	@author       Vinicius Gati
	@since        04/04/2016
	@description  Formata a coluna da quantidade de interesses

/*/
Static Function FS_IntFmtCol(nPercInt)
Return FG_AlinVlrs(Transform(nPercInt, "@E 999999.9")) + "%" 

/*/{Protheus.doc} FS_ShowStatus

	@author       Vinicius Gati
	@since        01/11/2016
	@description  Buscar o nome descritivo da campanha para mostrar no GRID

/*/
Static Function FS_ShowStatus(nPerc)
	If nPerc <= MV_PAR02 // porcentagem do vermelho
		Return oVerm
	ElseIf nPerc >= MV_PAR01 // porcentagem do verde
		Return oVerd
	Else
		Return oAmar
	EndIf
Return oVerm

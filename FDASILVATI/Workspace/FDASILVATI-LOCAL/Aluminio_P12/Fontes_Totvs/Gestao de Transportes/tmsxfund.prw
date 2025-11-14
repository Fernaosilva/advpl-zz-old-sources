#INCLUDE "PROTHEUS.CH"
#INCLUDE "TMSXFUND.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSTcLk   ºAutor  ³Telso Carneiro      º Data ³  23/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza o TCLINK  e TCUNLINK atraves do parametro           º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSTcLk(nCon,lRotAuto)

Local cTMSTcLk	 := GetMv('MV_TMSTCLK',,'') //'ddabase';'ip or named';porta
Local	aTCLINK   := {}

Default lRotAuto := .F.

If ValType(nCon) == 'U'
	If !Empty(cTMSTCLK)
		While AT(";",cTMSTCLK) > 0
			Aadd(aTCLINK,Subs(cTMSTCLK,1,AT(";",cTMSTCLK)-1))
			cTMSTCLK :=	Stuff(cTMSTCLK,1,AT(";",cTMSTCLK),"")
		EndDo
		Aadd(aTCLINK,cTMSTCLK)
		nCon := TCLink(aTCLINK[1],aTCLINK[2],Val(aTCLINK[3]))
		If (nCon < 0) .And. !lRotAuto //--So mostra a tela se nao for chamada automaticamente
			MsgAlert(STR0004+Str(nCon,10,0)) //'Falha Conexao TOPCONN 1 - Erro: '
		EndIf
	EndIf
Else
	If !Empty(cTMSTCLK) .And. (nCon > 0)
		TCUnLink(nCon)
	EndIf
EndIf


Return(nCon)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSF3TcLk ºAutor  ³Telso Carneiro      º Data ³  23/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza F3 Para TCLINK e TCUNLINK atraves da funcao TMSTcLk º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSF3TcLk(cAlias)
Local nCon1     := 0
Local lRet      := .F.
Local cCadastro := STR0001 //"Funcionários"
Local aRotOld   := aClone(aRotina)
Local aCampos   := {}
Local aRotina   := {}

Private nOpcSel := 0

SRA->(DbClosearea())
nCon1 := TMSTcLk()
If (nCon1 > 0)

	ChkFile("SRA")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define os campos do Browse.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aCampos, "RA_MAT")
	Aadd(aCampos, "RA_NOME")

	Aadd( aRotina, { STR0002,"TMSConfSel",0,2,,,.T.} )   //"&Confirmar"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE.                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	MaWndBrowse(0,0,300,600,cCadastro,"SRA",aCampos,aRotina,,,,.T.)
	aRotina := aClone(aRotOld)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna codigo posicionado                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcSel == 1
		lRet    := .T.
		VAR_IXB := SRA->RA_MAT
	EndIf

	TMSTclK(nCon1)
	ChkFile("SRA")

EndIf



Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSSelField ºAutor  ³Richard Anderson  º Data ³  30/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Seleciona um ou mais documentos de transporte               º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSSelField(cCampo,cCpoGet)

Local   lSetKey := (Type('aSetKey') == 'A')
Local   aOpcoes := {}
Local   aItens  := {}
Local   lValid  := .F.
Local   lConsF3 := .F.
Local   lArray  := .T.
Local   aMem    := {}
Local   lInv    := .F.
Local   lAll    := .T.
Local   aRet    := {}
Local   cRet    := ''
Local   cCpoSep := ''
Local   cCpoTit := ''
Local   cTitulo := STR0005 //-- "Seleção de Itens"

Default cCampo  := ''
Default cCpoGet := ''

If Empty(cCpoGet) .And. '->' $ cCampo
	cCpoGet := cCampo
EndIf

If !Empty(cCpoGet)
	cCpoSep := ';'+StrTran(&cCpoGet,' ','')
	cCpoTit := Right(cCpoGet,10)
	cTitulo := Posicione('SX3', 2, cCpoTit, 'X3Titulo()')
EndIf

If lSetKey
	//-- Finaliza Teclas de Atalhos
	TmsKeyOff(aSetKey)
EndIf

aOpcoes := TMSValField(cCampo,lValid,,lConsF3,lArray)

aEval(aOpcoes, {| e, nI | Aadd(aItens, {4, "", "*" $ cCpoSep .Or. ";" + e[1] $ cCpoSep, e[1] + "-" + e[2], 80,,.F.}), Aadd(aMem, MemVarBlock("MV_PAR" + StrZero(nI, 2)))})

If ParamBox( aItens, cTitulo, @aRet, , {{ 5, { |oPanel| TMSMrkField(aMem, @lInv),oPanel:Refresh() }, STR0003 }} , .T.) //"Marca/Desmarca Todos"
	aEval(aRet, {|z,w| If(z, cRet += If(Len(cRet) > 0, ";","") + aOpcoes[w,1],lAll := .F.)})
	If !Empty(cCpoGet)
		&cCpoGet := Padr(Iif(lAll,'*',cRet),Len(&cCpoGet))
	EndIf
EndIf

If lSetKey
	//-- Inicializa Teclas de Atalhos
	TmsKeyOn(aSetKey)
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSMrkField  ³ Autor ³ Richard Anderson  ³ Data ³30.10.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca/Desmarca todos os CheckBox do PARAMBOX()             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSMrkField(aMem,lInv)

lInv := !lInv
aEval(aMem, {|z| Eval(z, lInv)})

Return

//-------------------------------------------------------------------------------------------------
/* {Protheus.doc} TmsClrQb
@autor		: Eduardo Alberti
@descricao	: Retorna As Classes De Risco e Grupos de Embalagens Incompativeis Com o Codigo Do
@descricao	: Produto, Numero da Nota Fiscal e Serie Passados Por Parametro.
@since		: Oct./2014
@using		: Divergencias Das Classes De Risco/Grupo Embalagens
@review	: Ao Final Do Desenvolvimento Mover Para TMSXFUND
*/
//-------------------------------------------------------------------------------------------------
Function TmsClrQb(aVetDiv,lVeNF,cProduto,cNfCli,cSerCli,cNumCTR,cSerCTR,nRecDTC,nRecDY4)

Local aArea		:= GetArea()
Local aArSB5		:= SB5->(GetArea())
Local aArDY3		:= DY3->(GetArea())
Local aSeqs		:= {}
Local aProds		:= {}
Local nI     		:= 0
Local nJ			:= 0
Local nPos     	:= 0
Local cTmp   		:= GetNextAlias()
Local cQuery 		:= ""
Local cQuery2 	:= ""
Local cCodIn		:= ""
Local cSeqMax   	:= ""
Local cRet			:= "0001"
Local lRet			:= .t.
Local lSimp		:= .t.
Local lNf			:= .f.
Local lCalc		:= .t.
Local cDbType		:= TCGetDB()
Local cFuncNull	:= ""

Default cNfCli	:= ""
Default cSerCli	:= ""
Default cNumCTR	:= ""
Default cSerCTR	:= ""
Default cProduto	:= ""
Default nRecDTC	:= 0
Default nRecDY4	:= 0
Default aVetDiv	:= {}
Default lVeNf		:= .t.

// Tratamento para ISNULL em diferentes BD's
Do Case
	Case cDbType $ "DB2/POSTGRES"
		cFuncNull	:= "COALESCE"
	Case cDbType $ "ORACLE/INFORMIX"
  		cFuncNull	:= "NVL"
 	Otherwise
 		cFuncNull	:= "ISNULL"
EndCase

// Determina As Sequencias Ja Utilizadas
For nI := 1 To Len(aVetDiv)

		//cCodIn 	+= Iif(!Empty(cCodIn),"|","") + aVetDiv[nI,1] + aVetDiv[nI,2]
	cSeqMax := Iif(cSeqMax > aVetDiv[nI,3],cSeqMax,aVetDiv[nI,3])

	nPos 	 := aScan(aSeqs,aVetDiv[nI,03])
	If nPos == 0
		aAdd(aSeqs,aVetDiv[nI,03])
	EndIf

Next nI

	// Determina Se NF Utilizara Mesma Sequencia Para Todos Itens
If !(lVeNF) .And. ( nRecDTC > 0 .Or. nRecDY4 > 0 )

		// Identifica Se a NF Jah Se Encontra No Vetor De Sequencias De Quebras
	nPos := aScan(aVetDiv,{|x| x[5]+x[6] == cNfCli + cSerCli })

		// Se Aproveitar Mesma Sequencia De NF Já Existente, Nao Precisa Recalcular Incompatibilidades
	If !(lVeNF) .And. nPos > 0
		cRet := aVetDiv[nPos,3]
		lCalc:= .f.
	ElseIf nRecDTC > 0

		DbSelectArea("DTC")
		DTC->(DbGoTo(nRecDTC))

		cQuery := ""
		cQuery += " SELECT      DISTINCT DTC.DTC_CODPRO "
		cQuery += " FROM        " + RetSqlName("DTC") + " DTC "
		cQuery += " WHERE       DTC.DTC_FILIAL =  '" + xFilial("DTC") 		+ "' "
		cQuery += " AND         DTC.DTC_FILORI =  '" + DTC->DTC_FILORI 	+ "' "
		cQuery += " AND         DTC.DTC_LOTNFC =  '" + DTC->DTC_LOTNFC 	+ "' "
		cQuery += " AND         DTC.DTC_CLIREM =  '" + DTC->DTC_CLIREM 	+ "' "
		cQuery += " AND         DTC.DTC_LOJREM =  '" + DTC->DTC_LOJREM 	+ "' "
		cQuery += " AND         DTC.DTC_CLIDES =  '" + DTC->DTC_CLIDES 	+ "' "
		cQuery += " AND         DTC.DTC_LOJDES =  '" + DTC->DTC_LOJDES 	+ "' "
		cQuery += " AND         DTC.DTC_SERVIC =  '" + DTC->DTC_SERVIC 	+ "' "
		cQuery += " AND         DTC.DTC_NUMNFC =  '" + DTC->DTC_NUMNFC 	+ "' "
		cQuery += " AND         DTC.DTC_SERNFC =  '" + DTC->DTC_SERNFC 	+ "' "
		cQuery += " AND         DTC.D_E_L_E_T_ =  ' '	"

		cQuery := ChangeQuery(cQuery)

		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cTmp, .F., .T.)

		DbSelectArea(cTmp)
		(cTmp)->(DbGoTop())
		While (cTmp)->(!Eof())

			aAdd(aProds, (cTmp)->DTC_CODPRO)

			DbSelectArea(cTmp)
			(cTmp)->(DbSkip())
		EndDo
	Else

		DbSelectArea("DY4")
		DY4->(DbGoTo(nRecDY4))

		cQuery := ""
		cQuery += " SELECT      DISTINCT DY4.DY4_CODPRO "
		cQuery += " FROM        " + RetSqlName("DY4") + " DY4 "
		cQuery += " WHERE       DY4.DY4_FILIAL =  '" + xFilial("DY4") 		+ "' "
		cQuery += " AND         DY4.DY4_FILORI =  '" + DY4->DY4_FILORI 	+ "' "
		cQuery += " AND         DY4.DY4_LOTNFC =  '" + DY4->DY4_LOTNFC 	+ "' "
		cQuery += " AND         DY4.DY4_CLIREM =  '" + DY4->DY4_CLIREM 	+ "' "
		cQuery += " AND         DY4.DY4_LOJREM =  '" + DY4->DY4_LOJREM 	+ "' "
		cQuery += " AND         DY4.DY4_NUMNFC =  '" + DY4->DY4_NUMNFC 	+ "' "
		cQuery += " AND         DY4.DY4_SERNFC =  '" + DY4->DY4_SERNFC 	+ "' "
		cQuery += " AND         DY4.D_E_L_E_T_ =  ' '	"

		cQuery := ChangeQuery(cQuery)

		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cTmp, .F., .T.)

		DbSelectArea(cTmp)
		(cTmp)->(DbGoTop())
		While (cTmp)->(!Eof())

			aAdd(aProds, (cTmp)->DY4_CODPRO)

			DbSelectArea(cTmp)
			(cTmp)->(DbSkip())
		EndDo
	EndIf

	// Fecha Arquivo Temporario
	If Select(cTmp) > 0
		(cTmp)->(DbCloseArea())
	EndIf
Else

	aAdd(aProds,cProduto)

EndIf


If lCalc

	For nJ := 1 To Len(aProds)

		cProduto := aProds[nJ]

		If !Empty(cProduto)

			cQuery := ""
			cQuery += " SELECT	* "
			cQuery += " FROM 		( "

			For nI := 1 To 2

				If nI == 1
						// Pesquisa Incompatibilidade pelos campos DDT_RISCOP e DDT_GREMBP
					cQuery += " SELECT      " + cFuncNull + "(DDT.DDT_RISCOP,'" + Space(TamSx3("DDT_RISCOP")[1]) + "') AS DDT_RISCOP, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_GREMBP,'" + Space(TamSx3("DDT_GREMBP")[1]) + "') AS DDT_GREMBP, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_RISCOI,'" + Space(TamSx3("DDT_RISCOI")[1]) + "') AS DDT_RISCOI, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_GREMBI,'" + Space(TamSx3("DDT_GREMBI")[1]) + "') AS DDT_GREMBI "
				Else
						// Pesquisa Incompatibilidade pelos campos DDT_RISCOI e DDT_GREMBI (Invertido)
					cQuery += " SELECT      " + cFuncNull + "(DDT.DDT_RISCOI,'" + Space(TamSx3("DDT_RISCOI")[1]) + "') AS DDT_RISCOP, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_GREMBI,'" + Space(TamSx3("DDT_GREMBI")[1]) + "') AS DDT_GREMBP, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_RISCOP,'" + Space(TamSx3("DDT_RISCOP")[1]) + "') AS DDT_RISCOI, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_GREMBP,'" + Space(TamSx3("DDT_GREMBP")[1]) + "') AS DDT_GREMBI  "
				EndIf

				cQuery += " FROM        " + RetSqlName("SB1") + " SB1 "
				cQuery += " INNER JOIN  " + RetSqlName("SB5") + " SB5 "
				cQuery += " ON          SB5.B5_FILIAL   =  '" + xFilial("SB5") + "' "
				cQuery += " AND         SB5.B5_COD      =  SB1.B1_COD "
				cQuery += " AND         SB5.D_E_L_E_T_  =  ' ' "
				cQuery += " INNER JOIN  " + RetSqlName("DY3") + " DY3 "
				cQuery += " ON          DY3.DY3_FILIAL  =  '" + xFilial("DY3") + "' "
				cQuery += " AND         DY3.DY3_ONU     =  SB5.B5_ONU "
				cQuery += " AND         DY3.DY3_ITEM    =  SB5.B5_ITEM "
				cQuery += " AND         DY3.D_E_L_E_T_  =  ' ' "
				cQuery += " INNER JOIN  " + RetSqlName("DDT") + " DDT "
				cQuery += " ON          DDT.DDT_FILIAL  =  '" + xFilial("DDT") + "' "

				If nI == 1
					cQuery += " AND         DDT.DDT_RISCOP  =  DY3.DY3_NRISCO "
					cQuery += " AND         ((DDT.DDT_GREMBP  LIKE 	CASE "
					cQuery += "                                  	WHEN DY3.DY3_GRPEMB = '" + Space(TamSx3("DY3_GRPEMB")[1]) + "' THEN '%' "
					cQuery += "                                  	ELSE DY3.DY3_GRPEMB "
					cQuery += "                                  	END ) "
					cQuery += "             OR "
					cQuery += "             (DDT.DDT_GREMBP = '" + Space(TamSx3("DDT_GREMBP")[1]) + "' )) "
				Else
					cQuery += " AND         DDT.DDT_RISCOI  =  DY3.DY3_NRISCO "
					cQuery += " AND         ((DDT.DDT_GREMBI  LIKE	CASE "
					cQuery += "                                  	WHEN DY3.DY3_GRPEMB = '" + Space(TamSx3("DY3_GRPEMB")[1]) + "' THEN '%' "
					cQuery += "                                  	ELSE DY3.DY3_GRPEMB "
					cQuery += "                                  	END ) "
					cQuery += "             OR "
					cQuery += "             (DDT.DDT_GREMBI = '" + Space(TamSx3("DDT_GREMBI")[1]) + "' )) "
				EndIf

				cQuery += " AND         DDT.D_E_L_E_T_  =  ' ' "
				cQuery += " WHERE       SB1.B1_FILIAL   =  '" + xFilial("SB1") + "' "
				cQuery += " AND         SB1.B1_COD      =  '" + cProduto       + "' "
				cQuery += " AND         SB1.D_E_L_E_T_  =  ' ' "

				If nI == 1
					cQuery += " UNION " // Nao Utilizar "Union All"
				EndIf

			Next nI

			cQuery += " ) TRB "
			cQuery += " ORDER BY DDT_RISCOP, DDT_GREMBP, DDT_RISCOI, DDT_GREMBI "

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ponto de entrada utilizado para tratar query executada pela consulta.  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("TMSDIVQY")
				cQuery2 := ExecBlock("TMSDIVQY",.F.,.F.,{cProduto,cQuery})
				cQuery	 := Iif(!Empty(cQuery2),cQuery2,cQuery)
			EndIf

			cQuery := ChangeQuery(cQuery)

				// Fecha Arquivo Temporario
			If Select(cTmp) > 0
				(cTmp)->(DbCloseArea())
			EndIf

			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cTmp, .F., .T.)

			DbSelectArea(cTmp)
			(cTmp)->(DbGoTop())
			While (cTmp)->(!Eof())

				For nI := 1 To Len(aVetDiv)

					lSimp := Iif(Empty((cTmp)->DDT_GREMBI) .Or. Empty(aVetDiv[nI,2]),.T.,.F.)

					If ((cTmp)->DDT_RISCOI + Iif(lSimp,"",(cTmp)->DDT_GREMBI)) == (aVetDiv[nI,1] + Iif(lSimp,"",aVetDiv[nI,2]) )

						lRet 	:= .f.
						nPos 	:= aScan(aSeqs,aVetDiv[nI,03])

							// Deleta a Sequencia Incompativel
						If nPos > 0
							aDel(aSeqs,nPos)
							aSize(aSeqs,Len(aSeqs) -1)
						EndIf

							// Atualiza Cod. Do Produto Incompativel
						If !(cProduto $ aVetDiv[nI,11])

							aVetDiv[nI,11] += Iif(!Empty(aVetDiv[nI,11]),",","") + cProduto

						EndIf
					EndIf

				Next nI

				DbSelectArea(cTmp)
				(cTmp)->(DbSkip())
			EndDo

				// Se Nao Existe Incompatibilidade Inclui No Grupo '0001'
			If lRet
				cRet := "0001"
			Else
				If Len(aSeqs) > 0 // Se Sobraram Sequencias Compativeis, Inclui Na Primeira Sequencia Disponivel
					cRet := aSeqs[1]
				Else // Se Nao Sobraram Sequencias, Cria Nova Apartir da Ultima Utilizada
					cRet := Soma1(cSeqMax,Len(cSeqMax))
				EndIf
			EndIf

				// Define Se Todos Itens De Uma Mesma NF Terao a Mesma Sequencia (Notas Nao Podem Ser Quebradas Em Varios CTRs)
			If !(lVeNF)

					//-- Procura Dentro Do Vetor Se a NF Ja Existe
				For nI := 1 To Len(aVetDiv)
					If (aVetDiv[nI,5] + aVetDiv[nI,6]) ==  (cNfCli + cSerCli)
								// Se a Sequencia Existente For Maior Que a Calculada, Fica Com a Maior
						If 	aVetDiv[nI,3] >  cRet
							cRet := aVetDiv[nI,3]
						EndIf
					EndIf
				Next nI

					//-- Ajusta Sequencias Da NF Ja Gravada No Vetor
				For nI := 1 To Len(aVetDiv)
					If (aVetDiv[nI,5] + aVetDiv[nI,6]) ==  (cNfCli + cSerCli)
						aVetDiv[nI,3] := cRet
					EndIf
				Next nI

			EndIf
		EndIf

			// Posiciona No Compl. Produto
		DbSelectArea("SB5")
		DbSetOrder(1) //-- B5_FILIAL+B5_COD
		MsSeek(xFilial("SB5") + cProduto , .F.)

			// Posiciona Na Classificação ONU
		DbSelectArea("DY3")
		DbSetOrder(1) //-- DY3_FILIAL+DY3_ONU+DY3_ITEM
		MsSeek(xFilial("DY3") + SB5->B5_ONU + SB5->B5_ITEM, .F.)

			// Adiciona Nova Linha No Vetor Caso Nao Exista.
		nPos := aScan(aVetDiv,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8] == DY3->DY3_NRISCO + DY3->DY3_GRPEMB + cRet + cProduto + cNfCli + cSerCli + cNumCTR + cSerCTR })

		If nPos == 0
			aAdd(aVetDiv,{DY3->DY3_NRISCO, DY3->DY3_GRPEMB, cRet, cProduto, cNfCli, cSerCli, cNumCTR, cSerCTR, nRecDTC,nRecDY4,"" })
		EndIf

	Next nJ
Else
		// Adiciona Nova Linha No Vetor Caso Nao Exista.
	nPos := aScan(aVetDiv,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8] == DY3->DY3_NRISCO + DY3->DY3_GRPEMB + cRet + cProduto + cNfCli + cSerCli + cNumCTR + cSerCTR })

	If nPos == 0
		aAdd(aVetDiv,{DY3->DY3_NRISCO, DY3->DY3_GRPEMB, cRet, cProduto, cNfCli, cSerCli, cNumCTR, cSerCTR, nRecDTC,nRecDY4,"" })
	EndIf
EndIf

	// Ordena Vetor
If Len(aVetDiv) > 1
	aVetDiv := aSort(aVetDiv,,,{ |x,y| ( x[3]+x[1]+x[2] ) < ( y[3]+y[1]+y[2] ) } )
EndIf

	// Fecha Arquivo Temporario
If Select(cTmp) > 0
	(cTmp)->(DbCloseArea())
EndIf

	// Devolve Posicionamento Original Das Tabelas
RestArea(aArDY3)
RestArea(aArSB5)
RestArea(aArea)

Return(cRet)
/*/-----------------------------------------------------------
{Protheus.doc} TMSAgdVgVl()
Valida a data de Agendamento para o documento selecionado na viagem

Uso: SIGATMS

@sample
//TMSAgdVgVl()

@author Paulo Henrique Corrêa Cardoso.
@since 22/08/2014
@version 1.0
-----------------------------------------------------------/*/
Function TMSAgdVgVl(cFilDoc,cDoc,cSerie,dDatViagem,cHorViagem)
Local aRet 			:= {.T.,""}			// Recebe o Retorno
Local dDatAgend		:= STOD("//")		// Recebe a Data do Agendamento
Local cTipPeriod	:= ""				// Recebe o Tipo de Periodo de agendamento
Local nHoraIni		:= 0				// Recebe a Hora de Inicio do Agendamento
Local nHoraFim		:= 0				// Recebe a Hora de Fim do Agendamento
Local nHoraViag		:= 0				// Recebe a Hora da Viagem
Local cHoraIni		:= ""				// Recebe a Hora inicial Formatada
Local cHoraFim		:= ""				// Recebe a Hora final Formatada

Default cFilDoc 	:= ""				// Recebe a Filial do Documento
Default cDoc		:= ""				// Recebe o Numero do Documento
Default cSerie		:= ""				// Recebe a Serie do Documento
Default dDatViagem	:= STOD("//")		// Recebe a Data da Viagem
Default cHorViagem	:= ""				// Recebe a Hora da Viagem

dbSelectArea("DYD")
DYD->( dbSetOrder(2) )

// Busca ultimo agendamento do Documento
DYD->( dbSeek( FwxFilial("DYD")+ cFilDoc + cDoc + cSerie + REPLICATE("Z",TamSx3("DYD_NUMAGD")[1]),.T.))
DYD->(dbSkip(-1))

If DYD->DYD_STATUS != '6' .AND. DYD->DYD_FILDOC == cFilDoc .AND. DYD->DYD_DOC == cDoc .AND. DYD->DYD_SERIE  == cSerie

	dDatAgend  := DYD->DYD_DATAGD
	cTipPeriod := DYD->DYD_PRDAGD
	cHoraIni   := TRANSFORM(DYD->DYD_INIAGD, PesqPict("DYD","DYD_INIAGD") )
	cHoraFim   := TRANSFORM(DYD->DYD_FIMAGD, PesqPict("DYD","DYD_FIMAGD") )
	nHoraIni   := DataHora2Str(dDatAgend,cHoraIni )
	nHoraFim   := DataHora2Str(dDatAgend,cHoraFim )
	nHoraViag  := DataHora2Str(dDatViagem,cHorViagem)
	cHoraIni   := TRANSFORM(cHoraIni, PesqPict("DYD","DYD_INIAGD") )
	cHoraFim   := TRANSFORM(cHoraFim, PesqPict("DYD","DYD_FIMAGD") )

	Do Case
		 // Verifica se o tipo de agendamento eh "Pendente Agendamento"
		 Case DYD->DYD_TIPAGD == "4"
			aRet := {.F.,STR0042}    //"Este documento está pendente de Agendamento de Entrega. Cliente configurado como uso obrigatório de agendamento."

		// Verifica se Data da Viagem eh diferente da Data de Agendamento
		Case dDatAgend != dDatViagem
			aRet := {.F.,STR0010}  //"Data da viagem diferente da data Agendada"

		// De
		Case cTipPeriod == "1" .AND.  nHoraIni > nHoraViag
			aRet := {.F.,STR0011 + cHoraIni } //"A hora de cadastro da viagem deve ser a partir de: "###

		// Ate
		Case cTipPeriod == "2" .AND.  nHoraFim < nHoraViag
			aRet := {.F.,STR0012 + cHoraFim} //"A hora de cadastro da viagem foi até: ###

		// De / Ate
		Case cTipPeriod == "3" .AND.  !( nHoraIni <= nHoraViag .AND. nHoraFim >= nHoraViag )
			aRet := {.F.,STR0013 + cHoraIni + STR0014 + cHoraFim} // "A hora de cadastro da viagem deve ser entre: "###" e "###

		// Na Hora
		Case cTipPeriod == "4" .AND.  nHoraIni != nHoraViag
			aRet := {.F.,STR0015 + cHoraIni} //"A hora de cadastro da viagem deve ser às: "###

		OtherWise
			aRet := {.T.,""}
	EndCase

EndIf

Return aRet
//-------------------------------------------------------------------------------------------------
/* {Protheus.doc} TmsRetDvP
@autor		: Eduardo Alberti
@descricao	: Retorna Os Produtos Divergentes Dos Produtos Que Foram Passados Por Parametro.
@since		: Jan./2015
@using		: Divergencias Das Classes De Risco/Grupo Embalagens
@review	:
*/
//-------------------------------------------------------------------------------------------------
Function TmsRtDvP(aProds)

	Local aArea		:= GetArea()
	Local nRecTMP		:= 0
	Local cAliasTMP	:= ""
	Local cTmp   		:= GetNextAlias()
	Local cQuery		:= ""
	Local cQuery2		:= ""
	Local nI			:= 0
	Local nJ			:= 0
	Local aRet			:= {}
	Local cProds		:= ""
	Local nTamProd	:= TamSX3("B1_COD")[1]
	Local cDbType		:= TCGetDB()
	Local cFuncNull	:= ""

	// Tratamento para ISNULL em diferentes BD's
	Do Case
		Case cDbType $ "DB2/POSTGRES"
			cFuncNull	:= "COALESCE"
		Case cDbType $ "ORACLE/INFORMIX"
	  		cFuncNull	:= "NVL"
	 	Otherwise
	 		cFuncNull	:= "ISNULL"
	EndCase

	Begin Sequence

		// Testa Se Vetor De Entrada Existe
		If ValType(aProds) <> "A"
			Break
		EndIf

		// Gera Variável De Pesquisa De Divergencias
		For nJ := 1 To Len(aProds)

			If !Empty(aProds[nJ]) .And. (!PadR(aProds[nJ],nTamProd) $ cProds)
				cProds += Iif(!Empty(cProds),",","") + PadR(aProds[nJ],nTamProd)
			EndIf
		Next nJ

		// Pesquisa Cadastro De Divergencias Conforme Produtos Passados
		If !Empty(cProds)

			cQuery := ""
			cQuery += " SELECT	* "
			cQuery += " FROM 		( "

			For nI := 1 To 2

				If nI == 1
					// Pesquisa Incompatibilidade pelos campos DDT_RISCOP e DDT_GREMBP
					cQuery += " SELECT      SB1.B1_COD, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_RISCOP,'" + Space(TamSx3("DDT_RISCOP")[1]) + "') AS DDT_RISCOP, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_GREMBP,'" + Space(TamSx3("DDT_GREMBP")[1]) + "') AS DDT_GREMBP, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_RISCOI,'" + Space(TamSx3("DDT_RISCOI")[1]) + "') AS DDT_RISCOI, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_GREMBI,'" + Space(TamSx3("DDT_GREMBI")[1]) + "') AS DDT_GREMBI "
				Else
					// Pesquisa Incompatibilidade pelos campos DDT_RISCOI e DDT_GREMBI (Invertido)
					cQuery += " SELECT      SB1.B1_COD, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_RISCOI,'" + Space(TamSx3("DDT_RISCOI")[1]) + "') AS DDT_RISCOP, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_GREMBI,'" + Space(TamSx3("DDT_GREMBI")[1]) + "') AS DDT_GREMBP, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_RISCOP,'" + Space(TamSx3("DDT_RISCOP")[1]) + "') AS DDT_RISCOI, "
					cQuery += "             " + cFuncNull + "(DDT.DDT_GREMBP,'" + Space(TamSx3("DDT_GREMBP")[1]) + "') AS DDT_GREMBI  "
				EndIf

				cQuery += " FROM        " + RetSqlName("SB1") + " SB1 "
				cQuery += " INNER JOIN  " + RetSqlName("SB5") + " SB5 "
				cQuery += " ON          SB5.B5_FILIAL   =  '" + xFilial("SB5") + "' "
				cQuery += " AND         SB5.B5_COD      =  SB1.B1_COD "
				cQuery += " AND         SB5.D_E_L_E_T_  =  ' ' "
				cQuery += " INNER JOIN  " + RetSqlName("DY3") + " DY3 "
				cQuery += " ON          DY3.DY3_FILIAL  =  '" + xFilial("DY3") + "' "
				cQuery += " AND         DY3.DY3_ONU     =  SB5.B5_ONU "
				cQuery += " AND         DY3.DY3_ITEM    =  SB5.B5_ITEM "
				cQuery += " AND         DY3.D_E_L_E_T_  =  ' ' "
				cQuery += " INNER JOIN  " + RetSqlName("DDT") + " DDT "
				cQuery += " ON          DDT.DDT_FILIAL  =  '" + xFilial("DDT") + "' "

				If nI == 1
					cQuery += " AND         DDT.DDT_RISCOP  =  DY3.DY3_NRISCO "
					cQuery += " AND         ((DDT.DDT_GREMBP  LIKE 	CASE "
					cQuery += "                                  	WHEN DY3.DY3_GRPEMB = '" + Space(TamSx3("DY3_GRPEMB")[1]) + "' THEN '%' "
					cQuery += "                                  	ELSE DY3.DY3_GRPEMB "
					cQuery += "                                  	END ) "
					cQuery += "             OR "
					cQuery += "             (DDT.DDT_GREMBP = '" + Space(TamSx3("DDT_GREMBP")[1]) + "' )) "
				Else
					cQuery += " AND         DDT.DDT_RISCOI  =  DY3.DY3_NRISCO "
					cQuery += " AND         ((DDT.DDT_GREMBI  LIKE	CASE "
					cQuery += "                                  	WHEN DY3.DY3_GRPEMB = '" + Space(TamSx3("DY3_GRPEMB")[1]) + "' THEN '%' "
					cQuery += "                                  	ELSE DY3.DY3_GRPEMB "
					cQuery += "                                  	END ) "
					cQuery += "             OR "
					cQuery += "             (DDT.DDT_GREMBI = '" + Space(TamSx3("DDT_GREMBI")[1]) + "' )) "
				EndIf

				cQuery += " AND         DDT.D_E_L_E_T_  =  ' ' "
				cQuery += " WHERE       SB1.B1_FILIAL   =  '" + xFilial("SB1")       + "' "
				cQuery += " AND         SB1.B1_COD      IN  " + FormatIn(cProds,",") + "  "
				cQuery += " AND         SB1.D_E_L_E_T_  =  ' ' "

				If nI == 1
					cQuery += " UNION " // Nao Utilizar "Union All"
				EndIf

			Next nI

			cQuery += " ) TRB "
			cQuery += " ORDER BY B1_COD, DDT_RISCOP, DDT_GREMBP, DDT_RISCOI, DDT_GREMBI "

			//-------------------------------------------------------------------------------------------------
			// Ponto de entrada utilizado para tratar query executada pela consulta.
			//-------------------------------------------------------------------------------------------------
			If ExistBlock("TmsDvPQr")
				cQuery2 := ExecBlock("TmsDvPQr",.F.,.F.,{aProds,cQuery})
				cQuery	 := Iif(!Empty(cQuery2),cQuery2,cQuery)
			EndIf

			cQuery := ChangeQuery(cQuery)

				// Fecha Arquivo Temporario
			If Select(cTmp) > 0
				(cTmp)->(DbCloseArea())
			EndIf

			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cTmp, .F., .T.)

			DbSelectArea(cTmp)
			(cTmp)->(DbGoTop())

			// Cria Arquivo Temporario
			cArqTmp	:= Criatrab((cTmp)->(DbStruct()),.t.)
			cAliasTMP	:= GetNextAlias()

			If Select( cAliasTMP ) > 0
				(cAliasTMP)->( dbCloseArea() )
			Endif

			DbUseArea(.t.,,cArqTmp,cAliasTMP,.t.,.f.)

			If Select(cAliasTMP) <= 0
				Break
			Else
				// Appenda Arquivo Temporário Da Query
				DbSelectArea(cAliasTMP)
				Append From &(cTmp) //Record nRecno
			EndIf

			// Fecha Arquivo Temporario
			If Select(cTmp) > 0
				(cTmp)->(DbCloseArea())
			EndIf

			// Pesquisa Divergencias Com Demais Produtos
			DbSelectArea(cAliasTMP)
			(cAliasTMP)->(DbGoTop())
			While (cAliasTMP)->(!Eof())

				// Guarda Posicionamento Do Arquivo Fisico
				nRecTMP:= (cAliasTMP)->(Recno())

				TmsRtDvPTp((cAliasTMP)->B1_COD,(cAliasTMP)->DDT_RISCOP,(cAliasTMP)->DDT_GREMBP,cAliasTMP,@aRet)

				// Devolve Posicionamento
				DbSelectArea(cAliasTMP)
				(cAliasTMP)->(DbGoTo(nRecTMP))

				DbSelectArea(cAliasTMP)
				(cAliasTMP)->(DbSkip())
			EndDo
		EndIf

	End Sequence

	//-------------------------------------------------------------------------------------------------
	// Deleta Arquivo de Trabalho
	//-------------------------------------------------------------------------------------------------
	If !Empty(cAliasTMP) .And. Select(cAliasTMP) > 0
		(cAliasTMP)->(DbCloseArea())
		Ferase(cArqTmp  + GetDbExtension())	// Arquivo de trabalho
	EndIf

	RestArea(aArea)

Return(aRet)
//-------------------------------------------------------------------------------------------------
/* {Protheus.doc} TmsRtDvPTp
@autor		: Eduardo Alberti
@descricao	: Calcula Divergencias No Arquivo Temporário
@since		: Jan./2015
@using		: TmsRtDvP - Divergencias Das Classes De Risco/Grupo Embalagens
@review	:
*/
//-------------------------------------------------------------------------------------------------
Static Function TmsRtDvPTp(cProd,cRiscoP,cGrEmbP,cTmp,aRet)

	Local nRecTMP:= (cTmp)->(Recno())
	Local lSimp  := .f.
	Local nPos   := 0

	// Pesquisa Divergencias Com Demais Produtos
	DbSelectArea(cTmp)
	(cTmp)->(DbGoTop())
	While (cTmp)->(!Eof())

		If (cTmp)->B1_COD <> cProd

			lSimp := Iif(Empty((cTmp)->DDT_GREMBI) .Or. Empty(cGrEmbP),.T.,.F.)
			nPos  := aScan(aRet,{|x| x[1] == cProd})

			If ((cTmp)->DDT_RISCOI + Iif(lSimp,"",(cTmp)->DDT_GREMBI)) == (cRiscoP + Iif(lSimp,"",cGrEmbP) )

				If nPos == 0
					aAdd(aRet,{cProd,(cTmp)->B1_COD})
				Else
					If !(cTmp)->B1_COD $ aRet[nPos,2]
						aRet[nPos,2] += Iif(!Empty(aRet[nPos,2]),",","") + (cTmp)->B1_COD
					EndIf
				EndIf
			Else
				If nPos == 0
					aAdd(aRet,{cProd,""})
				EndIf
			EndIf
		EndIf

		DbSelectArea(cTmp)
		(cTmp)->(DbSkip())
	EndDo

	DbSelectArea(cTmp)
	(cTmp)->(DbGoTo(nRecTMP))

Return()


//-------------------------------------------------------------------------------------------------
/* {Protheus.doc} TmsVeiViag
@autor		: Katia
@descricao	: Retorna os Veiculos e Motoristas da Viagem
@descricao	: aVeiViag - Veiculos da Viagem, aMotViag - Motoristas da Viagem
@since		: 23/03/2015
@using		: RRE - Regra de Restricao de Embarque
*/
//-------------------------------------------------------------------------------------------------
Function TmsVeiViag(cFilOri,cViagem,aVeiViag,aMotViag,aTipos)

Local cQuery     := ""
Local cAliasQry  := GetNextAlias()
Local nIdade     := ""
Local nPos       := 0
Local cDbType		:= TCGetDB()
Local cFuncNull  := ""
Local cVeiculos  := ""
Local lDataVld   := .F.
Local dDatIniVge := CtoD(Space(08))
Local dDatFimVge := CtoD(Space(08))
Local cTipMot    := ""
Local lNumVld    := .T.

Default cFilOri  := ""
Default cViagem  := ""
Default aVeiViag := {}
Default aMotViag := {}
Default aTipos   := {}

// Tratamento para ISNULL em diferentes BD's
Do Case
	Case cDbType $ "DB2/POSTGRES"
		cFuncNull	:= "COALESCE"
	Case cDbType $ "ORACLE/INFORMIX"
  		cFuncNull	:= "NVL"
 	Otherwise
 		cFuncNull	:= "ISNULL"
EndCase

//Composição array aVeiViag
//1- Veiculo
//2- Tipo de Veiculo
//3- Frota do Veiculo
//4- Idade do Veiculo
//5- Dt Inicio Liberacao Seguro 
//6- Dt Fim Liberacao Seguro                   
//7- Indica se Dt Liberacao Seguro é valido
//8- Indica se o Numero de Liberacao é valido
//9- Numero da liberacao
//10- Caracteristicas Veiculo

//Composição array aMotViag
//1.1- Motorista
//1.2- Dt Inicio Liberacao Seguro
//1.3- Dt Fim Liberacao Seguro
//1.4- Indica se Dt Liberacao Seguro é valido
//1.5- Indica se o Numero de Liberação é valido
//1.6- Nro de Liberação
//1.7- Codigo Caracteristicas

cQuery := ""
cQuery += "SELECT DTR_ITEM, DTR_CODVEI, " + cFuncNull + "(DA3.DA3_TIPVEI, '') DA3_TIPVEI, " + cFuncNull + "(DA3.DA3_FROVEI,'') DA3_FROVEI,  " + cFuncNull + "(DA3.DA3_ANOFAB,'')  DA3_ANOFAB, "
cQuery += " DJA.DJA_LIBSEG DJA_LIBSEG, DJA.DJA_DTIVSG DJA_DTIVSG, DJA.DJA_DTFVSG DJA_DTFVSG , DJA.DJA_CHAVE DJA_CHAVE  , "
cQuery += " DTR_CODRB1, " + cFuncNull + "(DA31.DA3_TIPVEI,'') DA31_TIPVEI, " + cFuncNull + "(DA31.DA3_FROVEI,'') DA31_FROVEI , " + cFuncNull + "(DA31.DA3_ANOFAB,'') DA31_ANOFAB, "
cQuery += " DJA1.DJA_LIBSEG DJA1_LIBSEG, DJA1.DJA_DTIVSG DJA1_DTIVSG, DJA1.DJA_DTFVSG DJA1_DTFVSG , DJA1.DJA_CHAVE DJA1_CHAVE  ,"
cQuery += " DTR_CODRB2, " + cFuncNull + "(DA32.DA3_TIPVEI,'') DA32_TIPVEI, " + cFuncNull + "(DA32.DA3_FROVEI,'') DA32_FROVEI, " + cFuncNull + "(DA32.DA3_ANOFAB,'') DA32_ANOFAB, "
cQuery += " DJA2.DJA_LIBSEG DJA2_LIBSEG, DJA2.DJA_DTIVSG DJA2_DTIVSG, DJA2.DJA_DTFVSG DJA2_DTFVSG , DJA2.DJA_CHAVE DJA2_CHAVE  , "
cQuery += " DTR_DATINI, DTR_DATFIM "
cQuery += " FROM " + RetSqlName("DTR")+ " DTR "

cQuery += " JOIN " + RetSqlName("DA3")+ " DA3 "
cQuery += " ON DA3.DA3_FILIAL = '" + xFilial('DA3') + "' "
cQuery += " AND DA3.DA3_COD = DTR_CODVEI "
cQuery += " AND DA3.D_E_L_E_T_=' ' "

cQuery += " LEFT JOIN " + RetSqlName("DA3")+ " DA31 "
cQuery += " ON DA31.DA3_FILIAL = '" + xFilial('DA3') + "' "
cQuery += " AND DA31.DA3_COD = DTR_CODRB1 "
cQuery += " AND DA31.D_E_L_E_T_=' ' "

cQuery += " LEFT JOIN " + RetSqlName("DA3")+ " DA32 "
cQuery += " ON DA32.DA3_FILIAL = '" + xFilial('DA3') + "' "
cQuery += " AND DA32.DA3_COD = DTR_CODRB2 "
cQuery += " AND DA32.D_E_L_E_T_=' ' "  

cQuery += " JOIN " + RetSqlName("DJA")+ " DJA "
cQuery += " ON DJA.DJA_FILIAL = '" + xFilial('DJA') + "' "   
cQuery += " AND DJA.DJA_FILORI  = '" + cFilOri + "' "
cQuery += " AND DJA.DJA_VIAGEM = '" + cViagem + "' "
cQuery += " AND DJA.DJA_ALIAS = 'DA3' "
cQuery += " AND DJA.DJA_CHAVE = '" + xFilial('DA3') + "' || DTR_CODVEI "  
cQuery += " AND DJA.D_E_L_E_T_=' ' "

cQuery += " LEFT JOIN " + RetSqlName("DJA")+ " DJA1 "
cQuery += " ON DJA1.DJA_FILIAL = '" + xFilial('DJA') + "' "
cQuery += " AND DJA1.DJA_FILORI  = '" + cFilOri + "' "
cQuery += " AND DJA1.DJA_VIAGEM = '" + cViagem + "' "
cQuery += " AND DJA1.DJA_ALIAS = 'DA3' "
cQuery += " AND DJA1.DJA_CHAVE = '" + xFilial('DA3')  + "' || DTR_CODRB1 " 
cQuery += " AND DJA1.D_E_L_E_T_=' ' "       

cQuery += " LEFT JOIN " + RetSqlName("DJA")+ " DJA2 "
cQuery += " ON DJA2.DJA_FILIAL = '" + xFilial('DJA') + "' "    
cQuery += " AND DJA2.DJA_FILORI  = '" + cFilOri + "' "
cQuery += " AND DJA2.DJA_VIAGEM = '" + cViagem + "' "
cQuery += " AND DJA2.DJA_ALIAS = 'DA3' "
cQuery += " AND DJA2.DJA_CHAVE = '" + xFilial('DA3') + "' || DTR_CODRB2 " 
cQuery += " AND DJA2.D_E_L_E_T_=' ' "

cQuery += " WHERE DTR_FILIAL = '" + xFilial('DTR') + "' "
cQuery += " AND DTR_FILORI  = '" + cFilOri + "' "
cQuery += " AND DTR_VIAGEM = '" + cViagem + "' "
cQuery += " AND DTR.D_E_L_E_T_=''
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
TcSetField(cAliasQry,"DTR_DATINI", "D", 8, 0)
TcSetField(cAliasQry,"DTR_DATFIM", "D", 8, 0)
TcSetField(cAliasQry,"DJA_DTIVSG", "D", 8, 0)
TcSetField(cAliasQry,"DJA_DTFVSG", "D", 8, 0)  
TcSetField(cAliasQry,"DJA1_DTIVSG", "D", 8, 0)   
TcSetField(cAliasQry,"DJA1_DTFVSG", "D", 8, 0)
TcSetField(cAliasQry,"DJA2_DTIVSG", "D", 8, 0) 
TcSetField(cAliasQry,"DJA2_DTFVSG", "D", 8, 0)
While !(cAliasQry)->(EoF())
	dDatIniVge:= (cAliasQry)->DTR_DATINI
	dDatFimVge:= (cAliasQry)->DTR_DATFIM

	TmsTipos((cAliasQry)->DTR_ITEM,(cAliasQry)->DA3_FROVEI ,cFilOri,cViagem,@aTipos)
	
	lDataVld:= TmsVldDtSg((cAliasQry)->DJA_DTIVSG, (cAliasQry)->DJA_DTFVSG,dDatIniVge,dDatFimVge,(cAliasQry)->DA3_FROVEI)
	
	lNumVld:= .T.
	If (cAliasQry)->DA3_FROVEI == '2' //Terceiro
		lNumVld := TmsVldNLib('DA3',(cAliasQry)->DJA_CHAVE,(cAliasQry)->DJA_LIBSEG,cFilOri,cViagem)
	EndIf	

	nIdade :=  Year(dDataBase) - Val((cAliasQry)->DA3_ANOFAB)

	aAdd(aVeiViag, {(cAliasQry)->DTR_CODVEI,(cAliasQry)->DA3_TIPVEI,(cAliasQry)->DA3_FROVEI,nIdade,(cAliasQry)->DJA_DTIVSG, (cAliasQry)->DJA_DTFVSG,lDataVld,lNumVld,(cAliasQry)->DJA_LIBSEG,{} })

	If Empty(cVeiculos)
		cVeiculos:= " '" + (cAliasQry)->DTR_CODVEI + "' "
	Else
		cVeiculos+= ", '" + (cAliasQry)->DTR_CODVEI + "' "
	EndIf

	If !Empty((cAliasQry)->DTR_CODRB1)
		lDataVld:= TmsVldDtSg((cAliasQry)->DJA1_DTIVSG, (cAliasQry)->DJA1_DTFVSG,dDatIniVge,dDatFimVge,(cAliasQry)->DA31_FROVEI)

		lNumVld:= .T.
		If (cAliasQry)->DA31_FROVEI == '2' //Terceiro
			lNumVld := TmsVldNLib('DA3',(cAliasQry)->DJA1_CHAVE,(cAliasQry)->DJA1_LIBSEG,cFilOri,cViagem)
		EndIf	
		
		nIdade :=  Year(dDataBase) - Val((cAliasQry)->DA31_ANOFAB)
		aAdd(aVeiViag, {(cAliasQry)->DTR_CODRB1,(cAliasQry)->DA31_TIPVEI,(cAliasQry)->DA31_FROVEI,nIdade,(cAliasQry)->DJA1_DTIVSG, (cAliasQry)->DJA1_DTFVSG,lDataVld,lNumVld,(cAliasQry)->DJA1_LIBSEG,{} })
		cVeiculos+= ", '" + (cAliasQry)->DTR_CODRB1 + "' "
		
		TmsTipos((cAliasQry)->DTR_ITEM,(cAliasQry)->DA31_FROVEI ,cFilOri,cViagem,@aTipos)
	EndIf

	If !Empty((cAliasQry)->DTR_CODRB2)
		lDataVld:= TmsVldDtSg((cAliasQry)->DJA2_DTIVSG, (cAliasQry)->DJA2_DTFVSG,dDatIniVge,dDatFimVge,(cAliasQry)->DA32_FROVEI)

		lNumVld:= .T.
		If (cAliasQry)->DA32_FROVEI == '2' //Terceiro
			lNumVld := TmsVldNLib('DA3',(cAliasQry)->DJA2_CHAVE,(cAliasQry)->DJA2_LIBSEG,cFilOri,cViagem)
		EndIf	
		
		nIdade :=  Year(dDataBase) - Val((cAliasQry)->DA32_ANOFAB)
		aAdd(aVeiViag, {(cAliasQry)->DTR_CODRB2,(cAliasQry)->DA32_TIPVEI,(cAliasQry)->DA32_FROVEI,nIdade,(cAliasQry)->DJA2_DTIVSG, (cAliasQry)->DJA2_DTFVSG,lDataVld,lNumVld,(cAliasQry)->DJA2_LIBSEG,{} })
		cVeiculos+= ", '" + (cAliasQry)->DTR_CODRB2 + "' "
		
		TmsTipos((cAliasQry)->DTR_ITEM,(cAliasQry)->DA32_FROVEI ,cFilOri,cViagem,@aTipos)
	EndIf
	
	(cAliasQry)->(DbSkip())
EndDo
(cAliasQry)->(dbCloseArea())


//---- Caracteristicas do Veiculo
If !Empty(cVeiculos)
	cAliasQry  := GetNextAlias()
	cQuery := ""
	cQuery += "SELECT DJ8_CODVEI, " + cFuncNull + "(DJ8_CODCAR,'') CODCAR FROM " + RetSqlName("DJ8")+ " DJ8 "
	cQuery += " WHERE DJ8.DJ8_FILIAL = '" + xFilial('DJ8') + "' "
	cQuery += " AND DJ8.DJ8_CODVEI IN (" + cVeiculos + ") "
	cQuery += " AND DJ8.D_E_L_E_T_=' ' "
	cQuery += " ORDER BY DJ8_CODVEI, DJ8_CODCAR "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	While !(cAliasQry)->(EoF())
		nPos := Ascan( aVeiViag, { | e | e[1] == (cAliasQry)->DJ8_CODVEI } )
		If nPos > 0
			Aadd(aVeiViag[nPos][10], (cAliasQry)->CODCAR)
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())

	//---- Motorista da Viagem e Caracteristicas
	cAliasQry  := GetNextAlias()
	cQuery := ""
	cQuery += "SELECT DUP_CODMOT, " + cFuncNull + "(DJ2_CODCAR,'') CODCAR, "
	cQuery += cFuncNull + "(DJA.DJA_LIBSEG,'') DJA_LIBSEG, DJA_DTIVSG,  DJA_DTFVSG, DJA_CHAVE "
	cQuery += " FROM " + RetSqlName("DUP")+ " DUP "
	cQuery += " LEFT JOIN " + RetSqlName("DJ2")+ " DJ2 "
	cQuery += " ON DJ2.DJ2_FILIAL = '" + xFilial('DJ2') + "' "
	cQuery += " AND DJ2.DJ2_CODMOT = DUP_CODMOT "
	cQuery += " AND DJ2.D_E_L_E_T_=' ' "  
	cQuery += " LEFT JOIN " + RetSqlName("DJA")+ " DJA "
	cQuery += " ON DJA.DJA_FILIAL = '" + xFilial('DJA') + "' "   
	cQuery += " AND DJA.DJA_FILORI  = '" + cFilOri + "' "
	cQuery += " AND DJA.DJA_VIAGEM = '" + cViagem + "' "
	cQuery += " AND DJA.DJA_ALIAS = 'DA4' "
	cQuery += " AND DJA.DJA_CHAVE = '" + xFilial('DA4')  + "' || DUP_CODMOT "
	cQuery += " AND DJA.D_E_L_E_T_=' ' "
	cQuery += " WHERE DUP_FILIAL = '" + xFilial('DUP') +  "' "
	cQuery += " AND DUP_FILORI = '" + cFilOri +   "' "
	cQuery += " AND DUP_VIAGEM = '" + cViagem +   "' "
	cQuery += " AND DUP.D_E_L_E_T_='' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	TcSetField(cAliasQry,"DJA_DTIVSG", "D", 8, 0)
	TcSetField(cAliasQry,"DJA_DTFVSG", "D", 8, 0)
	While !(cAliasQry)->(EoF())
		nPos := Ascan( aMotViag, { | e | e[1] == (cAliasQry)->DUP_CODMOT } )
		If nPos == 0
			cTipMot:= Posicione("DA4",1,xFilial("DA4")+(cAliasQry)->DUP_CODMOT,"DA4_TIPMOT")

			lDataVld:= TmsVldDtSg((cAliasQry)->DJA_DTIVSG,(cAliasQry)->DJA_DTFVSG,dDatIniVge,dDatFimVge,cTipMot)
			
			lNumVld:= .T.
			If cTipMot == '2' //Terceiro
				lNumVld := TmsVldNLib('DA4',(cAliasQry)->DJA_CHAVE,(cAliasQry)->DJA_LIBSEG,cFilOri,cViagem)
			EndIf	
			
			Aadd( aMotViag, {(cAliasQry)->DUP_CODMOT,(cAliasQry)->DJA_DTIVSG,(cAliasQry)->DJA_DTFVSG,lDataVld,lNumVld,(cAliasQry)->DJA_LIBSEG,{(cAliasQry)->CODCAR}})
		Else
			Aadd(aMotViag[nPos][7], (cAliasQry)->CODCAR)
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
EndIf

Return Nil


//-------------------------------------------------------------------------------------------------
/* {Protheus.doc} TmsRetRRE
@autor		: Katia
@descricao	: Retorna vetor com as Regras de Restrições
@since		: 23/03/2015
@using		: RRE - Regra de Restricao de Embarque
*/
//-------------------------------------------------------------------------------------------------
Function TmsRetRRE(aVetRRE,aVeiculo,aMotorista,cRotRRE,aListChk,cFilOri,cViagem,aTipos)

Local aArea     := GetArea()
Local cQryDJ7   := ""
Local cAbrang   := ""
Local nJ        := 0
Local cData     := DtoS(dDataBase)
Local nX        := 1
Local cMVCliGen := GetMV("MV_CLIGEN",,'')
Local cCliGen   := Left(Alltrim(cMVCliGen),Len(DTC->DTC_CLIDEV))
Local cLojGen   := Right(Alltrim(cMVCliGen),Len(DTC->DTC_LOJDEV))
Local aRet      := {}
Local nY        := 0
Local nPos      := 0
Local nZ        := 0
Local cCodRRE   := ""
Local nVlrRRE   := 0
Local lTabRRE   := AliasIndic("DJ4")
Local cTipMot   := ""
Local lBlqDJ5   := .F.
Local lRegDJ5   := .F.
Local lBlqVge   := DJ5->(FieldPos('DJ5_BLQVLR')) > 0
Local cTipFro   := ""
Local nTamTip   := 0
Local nYY       := 0 
Local nTamTipos := 1
Local lViagem   := !Upper(cRotRRE) $ ("TMSA040|TMSA200|TMSA460")

Default aVetRRE   := {}
Default aVeiculo  := {}
Default aMotorista:= {}
Default cRotRRE   := ""
Default aListChk  := {}
Default cFilOri   := ""
Default cViagem   := ""
Default aTipos    := {}

//Composição array aVeiculo
//1- Veiculo
//2- Tipo de Veiculo
//3- Frota do Veiculo
//4- Idade do Veiculo
//5- Dt Ini Liberacao Seguro
//6- Dt Fim Liberacao Seguro
//7- Indica se Dt Liberacao Seguro é valido
//8- Indica se Nro Liberacao Seguro é valido
//9- Numero de Liberacao
//10- Array com Caracteristicas Veiculo

//Composição array aMotorista
//1.1- Motorista
//1.2- Dt Ini Liberacao Seguro
//1.3- Dt Fim Liberacao Seguro
//1.4- Indica se Dt Liberacao Seguro é valido
//1.5- Indica se Nro Liberacao Seguro é valido
//1.6- Nro Liberacao
//1.7- Array com Caracteristicas Motorista

//Composição array aVetRRE
//1- Cliente
//2- Loja
//3- Produto
//4- Qtde Volume
//5- Peso
//6- Peso Cubado
//7- Valor Total do Produto
//8- Codigo RRE
//9- Valor do RRE

//Composição array aRet
//1- Codigo RRE
//2- Cliente
//3- Loja
//4- Produto ou Gpo de Produto
//5- Tipo Bloqueio RRE  (VLR, LIV, PES, PES3, TIPV, TIPM, TIPF, CARM, CARV)
//6- Texto - Identificação do Bloqueio
//7- Codigo da Caracteristica            //Utilizado para o controle do bloqueio da rotina Motorista x Docto Exigido
//8- Codigo do Motorista e ou Veiculo    //Utilizado para o controle do bloqueio da rotina Motorista x Docto Exigido

//--- Tipo Bloqueio RRE
//VLR - Vlr Mercadoria
//LIV - Limite Idade Veiculo
//PES - PESO
//PES3- PESO CUBADO
//TIPV - Tipo Veiculo
//TIPM - Tipo Motorista
//TIPF - Tipo Frotas
//CARM - Caracteristicas Motorista
//CARV - Caracteristicas Veiculo

//-- Adiciona Vetor Somente Para Testes
//aAdd(aVetRRE,{'000002','01','PRODRRE001     ',01,2001,1300,100000.00,''})
//cRotRRE := 'TMSA200' //TmsRetRRE()

If lTabRRE
	nTamTipos:= IIf(Len(aTipos)>0,Len(aTipos),1)
	
	aSort(aVetRRE,,, {|x,y| x[1]+x[2] < y[1]+y[2]})  //Ordena por Cliente e Loja

	For nJ := 1 To Len(aVetRRE)

		cCliRRE := aVetRRE[nJ][1]
		cLojRRE := aVetRRE[nJ][2]
		cProduto:= aVetRRE[nJ][3]
		nQtdVol := aVetRRE[nJ][4]
		nPeso   := aVetRRE[nJ][5]
		nPesoM3 := aVetRRE[nJ][6]
		nValor  := aVetRRE[nJ][7]
		nVlrRRE := aVetRRE[nJ][9]
		cCodRRe := ""

		cGrupo  := Posicione("SB1",1,xFilial("SB1")+cProduto,"B1_GRUPO")

		If Empty(aVetRRE[nJ][8])   //Faz a pesquisa da RRE do Cliente

			For nYY:=1 To nTamTipos   //Pode ocorrer de ter mais de um veiculo e ou motorista quando a rotina for VIAGEM
				If lViagem .And. Len(aTipos)> 0
					cTipFro:= Right(aTipos[nYY],1)
					cTipMot:= Left(aTipos[nYY],1)
				EndIf	
						
				cQryDJ4:= GetNextAlias()
	
				//REGRA DE BUSCA:
				//Pesquisa RRE por Cliente + Loja  - Tipo de Frota e Tipo de Motorista Especificos (Terceiro, Proprio, Agregado) 
				//Pesquisa RRE por Cliente + Loja - Tipo de Frota e Tipo de Motorista TODOS
				//Pesquisa RRE por Cliente - Tipo de Frota e Tipo de Motorista Especificos (Terceiro, Proprio, Agregado) 
				//Pesquisa RRE por Cliente - Tipo de Frota e Tipo de Motorista TODOS
				//Pesquisa RRE por Cliente Generico - Tipo de Frota e Tipo de Motorista Especificos (Terceiro, Proprio, Agregado) 
				//Pesquisa RRE por Cliente Generico - Tipo de Frota e Tipo de Motorista TODOS
				
				For nX:= 1 To 3
	
					cQuery := " SELECT		DJ4_CODRRE, DJ4_CODCLI, DJ4_LOJCLI, DJ4_ABRANG, DJ4_RREVGE, DJ4_RRECOL, DJ4_RRECOT, DJ4_RRECAL "
					cQuery += " FROM " 		+ RetSqlName("DJ4") + " DJ4 "
					cQuery += " WHERE 		DJ4_FILIAL = '" + xFilial("DJ4") + "' "
	
					If nX == 1 		//Codigo Cliente + Loja
						cQuery += " AND 		DJ4_CODCLI = '" + cCliRRE + "' "
						cQuery += " AND 		DJ4_LOJCLI = '" + cLojRRE + "' "
						cQuery += " AND 		DJ4_ABRANG = '1' "
						If lViagem 
							If  !Empty(cTipFro) .And. !Empty(cTipMot) 
								cQuery += " AND	((DJ4_TIPFRO = '" + cTipFro + "'  AND DJ4_TIPMOT = '" + cTipMot + "') "
								cQuery += " OR (DJ4_TIPFRO = '4' AND DJ4_TIPMOT = '4') ) "
							Else  //Se nao informado o Tipo de Frota e Tipo de Motorista, vai procurar a regra TODOS
								cQuery += " AND  DJ4_TIPFRO = '4' AND DJ4_TIPMOT = '4' "
							EndIf	
						EndIf	 

					
					ElseIf nX == 2	//Codigo Cliente
						cQuery += " AND 		DJ4_CODCLI = '" +  cCliRRE + "' "
						cQuery += " AND 		DJ4_ABRANG = '2' "
						If lViagem
							If  !Empty(cTipFro) .And. !Empty(cTipMot) 
								cQuery += " AND	((DJ4_TIPFRO = '" + cTipFro + "'  AND DJ4_TIPMOT = '" + cTipMot + "') "
								cQuery += " OR (DJ4_TIPFRO = '4' AND DJ4_TIPMOT = '4') ) "
							Else  //Se nao informado o Tipo de Frota e Tipo de Motorista, vai procurar a regra TODOS
								cQuery += " AND  DJ4_TIPFRO = '4' AND DJ4_TIPMOT = '4' "
							EndIf
						EndIf	 
	
					ElseIf nx == 3	//Cliente Generico
						cQuery += " AND 		DJ4_CODCLI = '" + cCliGen + "' "
						cQuery += " AND 		DJ4_LOJCLI = '" + cLojGen + "' "
						If lViagem
							If  !Empty(cTipFro) .And. !Empty(cTipMot) 
								cQuery += " AND	((DJ4_TIPFRO = '" + cTipFro + "'  AND DJ4_TIPMOT = '" + cTipMot + "') "
								cQuery += " OR (DJ4_TIPFRO = '4' AND DJ4_TIPMOT = '4') ) "
							Else //Se nao informado o Tipo de Frota e Tipo de Motorista, vai procurar a regra TODOS
								cQuery += " AND  DJ4_TIPFRO = '4' AND DJ4_TIPMOT = '4' "
							EndIf
						EndIf	 	
					EndIf
	
					//-- Controla Data Validade Da RRE
					cQuery += " AND 			( 	('" + cData + "' BETWEEN 	DJ4_DATINI AND DJ4_DATFIM 		) OR "
					cQuery += " 					('" + cData + "' >= 			DJ4_DATINI AND DJ4_DATFIM = ' '	)	) "
	
					If Upper(cRotRRE) $ "TMSA200" //Calculo do Frete
						cQuery += " AND  DJ4_RRECAL = 'T' "	
					ElseIf Upper(cRotRRE) $ "TMSA040"   //Cotação de Frete
						cQuery += " AND  DJ4_RRECOT = 'T' "
					ElseIf Upper(cRotRRE) $ "TMSA460"   //Solicitação de Coleta
						cQuery += " AND  DJ4_RRECOL = 'T' "
					Else   //Viagem
						cQuery += " AND  DJ4_RREVGE = 'T' "
					EndIf
					
					cQuery += " AND DJ4.D_E_L_E_T_ = ' ' "
					cQuery += " ORDER BY DJ4_TIPFRO, DJ4_TIPMOT "
	
					cQuery := ChangeQuery(cQuery)
					dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cQryDJ4, .F., .T.)
					//Conout("Query DJ4: ",cQuery)
					
					If (cQryDJ4)->(!Eof())
						cCodRRE:= (cQryDJ4)->DJ4_CODRRE
						Exit
					EndIf
					//-- Fecha Arquivo Temporário
					If Select(cQryDJ4) > 0
						(cQryDJ4)->(dbCloseArea())
					EndIf				
				Next nX
				//-- Fecha Arquivo Temporário
				If Select(cQryDJ4) > 0
					(cQryDJ4)->(dbCloseArea())
				EndIf
				
			Next nYY

			//-- Guarda o codigo da RRE
			If !Empty(cCodRRE)
				For nX := 1 To Len(aVetRRE)
					If aVetRRE[nX][1] + aVetRRE[nX][2] == cCliRRE + cLojRRE
						aVetRRE[nX][8]:= cCodRRE
					Else
						Exit
					EndIf

				Next nX
			EndIf
		Else
			cCodRRE:= aVetRRE[nJ][8]
		EndIf

		If !Empty(cCodRRE)
			DJ4->(DbSetOrder(1))
			If DJ4->(dbSeek(xFilial('DJ4')+cCodRRE)) 
	
				//-- Verifica Limite Valor (Total DJ4)
				If nVlrRRE > DJ4->DJ4_LME
					nPos := aScan(aRet,{|x| x[1]+x[2]+x[3]+x[4]+x[5] == DJ4->DJ4_CODRRE + DJ4->DJ4_CODCLI + DJ4->DJ4_LOJCLI + Space(Len(DTC->DTC_CODPRO)) + 'VLR' })
					If nPos == 0
						aAdd(aRet,{;
							DJ4->DJ4_CODRRE,;
							DJ4->DJ4_CODCLI,;
							DJ4->DJ4_LOJCLI,;
							Space(TamSX3('DJ5_CODPRO')[1]),;
							'VLR',;
							(	STR0016 + Alltrim(Transform( nVlrRRE ,PesqPict("DJ4","DJ4_LME"))) + ' ' + ;    //Valor Limite da Mercadoria:
								STR0017 + ': ' + cCodRRE + ' ' + ;   //Maior que Limite da Restrição:
								STR0043 + Alltrim(Transform( DJ4->DJ4_LME ,PesqPict("DJ4","DJ4_LME"))) ),;  //Limite Maximo Embarque:
								'',;
								''})
					EndIf
				EndIf
	
			    //-- Verifica veiculos (Tipo Frota e Idade Maxima Veiculo)
			   	If !Empty(DJ4->DJ4_TIPFRO)  .Or. !Empty(DJ4->DJ4_LIV)
				   For nY:= 1 To Len(aVeiculo)
						If !Empty(DJ4->DJ4_TIPFRO) .And. DJ4->DJ4_TIPFRO <> '4' //Todos
							If (DJ4->DJ4_TIPFRO == '2' .And. !aVeiculo[nY][3] $ ('2|1')) ;    //Agregado
							.Or. (DJ4->DJ4_TIPFRO == '3' .And. !aVeiculo[nY][3] $ ('3|1'));   //Terceiro
							.Or. (DJ4->DJ4_TIPFRO == '1'  .And. aVeiculo[nY][3] <> '1')	      //Propria
	
								nPos := aScan(aRet,{|x| x[1]+x[2]+x[3]+x[4]+x[5] == DJ4->DJ4_CODRRE + DJ4->DJ4_CODCLI + DJ4->DJ4_LOJCLI + Space(Len(DTC->DTC_CODPRO)) + 'TIPF' })
								If nPos == 0
									aAdd(aRet,{;
										DJ4->DJ4_CODRRE,;
										DJ4->DJ4_CODCLI,;
										DJ4->DJ4_LOJCLI,;
										Space(Len(DTC->DTC_CODPRO)),;
										'TIPF',;
										(	STR0019 + aVeiculo[nY][3] + ' ' +;    //Tipo de Frota:
										 	STR0020 + DJ4->DJ4_CODRRE + ' ' +;  //Diferente da Restrição:
										 	STR0021 + DJ4->DJ4_TIPFRO ),;   //Tipo:
										 	'',;
											''})
								EndIf
							EndIf
						EndIf
						If !Empty(DJ4->DJ4_LIV) .And. aVeiculo[nY][4] > DJ4->DJ4_LIV
							nPos := aScan(aRet,{|x| x[1]+x[2]+x[3]+x[4]+x[5] == DJ4->DJ4_CODRRE + DJ4->DJ4_CODCLI + DJ4->DJ4_LOJCLI + Space(Len(DTC->DTC_CODPRO))+ 'LIV' })
								If nPos == 0
									aAdd(aRet,{;
										DJ4->DJ4_CODRRE,;
										DJ4->DJ4_CODCLI,;
										DJ4->DJ4_LOJCLI,;
										Space(Len(DTC->DTC_CODPRO)),;
										'LIV',;
										(	STR0022 + Alltrim(Transform( aVeiculo[nY][4] ,PesqPict('DJ4','DJ4_LIV'))) + ' ' +;  //Idade do Veiculo
											STR0023 + Alltrim(DJ4->DJ4_CODRRE) + ' ' +;  //Superior ao Permitido pela Restrição:
											STR0024 + Alltrim(Transform( DJ4->DJ4_LIV ,PesqPict('DJ4','DJ4_LIV')))	 ),;  //Idade
											'',;
											''})
								EndIf
						EndIf
				   Next nY
				EndIf
	
				//-- Verificar Motoristas (Tipo Motorista)
				If !Empty(DJ4->DJ4_TIPMOT)
				   For nY:= 1 To Len(aMotorista)
						If !Empty(DJ4->DJ4_TIPMOT) .And. DJ4->DJ4_TIPMOT <> '4' //Todos
							cTipMot:= Posicione("DA4",1,xFilial("DA4")+aMotorista[nY][1],"DA4_TIPMOT")
	
							If (DJ4->DJ4_TIPMOT == '2' .And. !cTipMot $ ('2|1')) ;    //Agregado
							.Or. (DJ4->DJ4_TIPMOT == '3' .And. !cTipMot $ ('3|1'));   //Terceiro
							.Or. (DJ4->DJ4_TIPMOT == '1'  .And. cTipMot <> '1')	      //Propria
	
								nPos := aScan(aRet,{|x| x[1]+x[2]+x[3]+x[4]+x[5] == DJ4->DJ4_CODRRE + DJ4->DJ4_CODCLI + DJ4->DJ4_LOJCLI + Space(Len(DTC->DTC_CODPRO))+ 'TIPM' })
								If nPos == 0
										aAdd(aRet,{;
											DJ4->DJ4_CODRRE,;
											DJ4->DJ4_CODCLI,;
											DJ4->DJ4_LOJCLI,;
											Space(Len(DTC->DTC_CODPRO)),;
											'TIPM',;
											(	STR0025 + Posicione("DA4",1,xFilial("DA4")+aMotorista[nY][1],"DA4_TIPMOT") +' '+;  //Tipo de Motorista:
												STR0026 + Alltrim(DJ4->DJ4_CODRRE) +' '+;  //Diferente do Permitido pela Restrição:
												STR0021 + DJ4->DJ4_TIPMOT  ),;  //Tipo:
												'',;
												''})
								EndIf
							EndIf
						EndIf
				   Next nY
				EndIf
	
				lBlqDJ5 := .F.
				lRegDJ5 := .F.
				//--- Buscar o item da DJ5 a partir do valor do DJ5_VALMER
				//--- Pode haver mais de uma faixa de valor para o mesmo produto.
				cQryDJ5:= GetNextAlias()
				cQuery:= " SELECT 	DJ5_CODRRE, DJ5_ITEM, DJ5_CODGRP, DJ5_CODGRP, DJ5_CODPRO, DJ5_LIV, DJ5_VALMER, DJ5_TIPVEI, DJ5_PESO, DJ5_PESOM3 "
				If lBlqVge
					cQuery+= ", DJ5_BLQVLR "
				EndIf
				cQuery+= " FROM 		" +  RetSqlName("DJ5") + " DJ5 "
				cQuery+= " WHERE 		DJ5_FILIAL 	= '" + xFilial("DJ5") 	+ "' "
				cQuery+= " AND 		DJ5_CODRRE 	= '" + DJ4->DJ4_CODRRE 	+ "' "
				If !Empty(cProduto)
					cQuery+= " AND 		(DJ5_CODPRO	= '" + cProduto + "' "
					If !Empty(cGrupo)
						cQuery+= "      		OR DJ5_CODGRP = '" + cGrupo + "')"
					Else
						cQuery+= " ) "
					EndIf
				Else
					cQuery+= " AND DJ5_CODGRP = '" + cGrupo + "'"
				EndIf  
				cQuery+= " AND DJ5_VALMER <=  " +  Str(nValor	, TamSX3("DJ5_VALMER")[1],TamSX3("DJ5_VALMER")[2]) 
				cQuery+= " AND 		DJ5.D_E_L_E_T_= ' ' "
				cQuery+= " ORDER BY DJ5_CODRRE, DJ5_VALMER DESC "
				cQuery := ChangeQuery(cQuery)	
				dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cQryDJ5, .F., .T.)
				If (cQryDJ5)->(!Eof())
					lRegDJ5:= .T.
				EndIf
				
				If !lRegDJ5
					(cQryDJ5)->(dbCloseArea())
										
					cQryDJ5:= GetNextAlias()
					cQuery:= " SELECT 	DJ5_CODRRE, DJ5_ITEM, DJ5_CODGRP, DJ5_CODGRP, DJ5_CODPRO, DJ5_LIV, DJ5_VALMER, DJ5_TIPVEI, DJ5_PESO, DJ5_PESOM3 "
					If lBlqVge
						cQuery+= ", DJ5_BLQVLR "
					EndIf
					cQuery+= " FROM 		" +  RetSqlName("DJ5") + " DJ5 "
					cQuery+= " WHERE 		DJ5_FILIAL 	= '" + xFilial("DJ5") 	+ "' "
					cQuery+= " AND 		DJ5_CODRRE 	= '" + DJ4->DJ4_CODRRE 	+ "' "
					If !Empty(cProduto)
						cQuery+= " AND 		(DJ5_CODPRO	= '" + cProduto + "' "
						If !Empty(cGrupo)
							cQuery+= "      		OR DJ5_CODGRP = '" + cGrupo + "')"
						Else
							cQuery+= " ) "
						EndIf
					Else
						cQuery+= " AND DJ5_CODGRP = '" + cGrupo + "'"
					EndIf
					cQuery+= " AND DJ5_VALMER >=  " + Str(nValor	, TamSX3("DJ5_VALMER")[1],TamSX3("DJ5_VALMER")[2])  
					cQuery+= " AND 		DJ5.D_E_L_E_T_= ' ' "
					cQuery+= " ORDER BY DJ5_CODRRE, DJ5_VALMER ASC "
		
					cQuery := ChangeQuery(cQuery)
		
					dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cQryDJ5, .F., .T.)
					If (cQryDJ5)->(!Eof())
						lRegDJ5:= .T.
					EndIf
				EndIf
				
				If lRegDJ5
					lBloqueia:= .T.
					If lBlqVge .And. (cQryDJ5)->DJ5_BLQVLR == '2'  //1=Sim,2=Nao
						lBloqueia:= .F.
					EndIf
					
					
					If !Empty((cQryDJ5)->DJ5_VALMER) .And. nValor >= (cQryDJ5)->DJ5_VALMER .And. lBloqueia
						
						aAdd(aRet,{;
							DJ4->DJ4_CODRRE,;
							DJ4->DJ4_CODCLI,;
							DJ4->DJ4_LOJCLI,;
							Iif(!Empty((cQryDJ5)->DJ5_CODPRO),(cQryDJ5)->DJ5_CODPRO,(cQryDJ5)->DJ5_CODGRP),;
							'VLRDJ5',;
							(	STR0027 + Alltrim(Transform( nValor ,PesqPict('DJ4','DJ4_LME'))) + ' ' +;   //Valor Mercadoria
								STR0017 + cCodRRE + ' '+; //Maior que Limite da Restrição:
								STR0032 + (cQryDJ5)->DJ5_ITEM + ' ' +;  //Item
								Iif(!Empty((cQryDJ5)->DJ5_CODPRO), STR0028 + Alltrim((cQryDJ5)->DJ5_CODPRO) + ' ' + Alltrim(Posicione("SB1",1,xFilial("SB1") + (cQryDJ5)->DJ5_CODPRO,"B1_DESC")) ,;   //Produto:
						       STR0029 + (cQryDJ5)->DJ5_CODGRP + ' ' + Alltrim(Posicione("SBM",1,xFilial("SBM") + (cQryDJ5)->DJ5_CODGRP,"BM_DESC"))) + ' ' +;   //Grupo Prod.:
								STR0018 + ' ' + Alltrim(Transform( (cQryDJ5)->DJ5_VALMER ,PesqPict('DJ5','DJ5_VALMER'))) ) ,;  //De:
							'',;
							''})
							
							lBlqDJ5:= .T.
					EndIf
					
					If !Empty((cQryDJ5)->DJ5_PESO) .And.  nPeso >= (cQryDJ5)->DJ5_PESO .And. lBloqueia
						aAdd(aRet,{;
							DJ4->DJ4_CODRRE,;
							DJ4->DJ4_CODCLI,;
							DJ4->DJ4_LOJCLI,;
							Iif(!Empty((cQryDJ5)->DJ5_CODPRO),(cQryDJ5)->DJ5_CODPRO,(cQryDJ5)->DJ5_CODGRP),;
							'PES5',;
							(	STR0030 + Alltrim(Transform( nPeso ,PesqPict('DJ5','DJ5_PESO'))) +' '+;  //Peso:
								STR0017 + DJ4->DJ4_CODRRE +' '+;  //Maior que Limite da Restrição:
								STR0032 + (cQryDJ5)->DJ5_ITEM +' '+;  //Item:
								Iif(!Empty((cQryDJ5)->DJ5_CODPRO), STR0028 + Alltrim((cQryDJ5)->DJ5_CODPRO) + ' ' + Alltrim(Posicione("SB1",1,xFilial("SB1") + (cQryDJ5)->DJ5_CODPRO,"B1_DESC")) ,;   //Produto:
								                                   STR0029 + (cQryDJ5)->DJ5_CODGRP + ' ' + Alltrim(Posicione("SBM",1,xFilial("SBM") + (cQryDJ5)->DJ5_CODGRP,"BM_DESC")))+' '+;  //Grupo Prod:
								STR0018 + Alltrim(Transform( (cQryDJ5)->DJ5_PESO ,PesqPict('DJ5','DJ5_PESO'))) ) ,;  //De:
							'',;
							''})
						lBlqDJ5:= .T.
					EndIf
					
					If !Empty((cQryDJ5)->DJ5_PESOM3) .And. nPesoM3 >= (cQryDJ5)->DJ5_PESOM3 .And. lBloqueia
						aAdd(aRet,{;
							DJ4->DJ4_CODRRE,;
							DJ4->DJ4_CODCLI,;
							DJ4->DJ4_LOJCLI,;
							Iif(!Empty((cQryDJ5)->DJ5_CODPRO),(cQryDJ5)->DJ5_CODPRO,(cQryDJ5)->DJ5_CODGRP),;
							'PES35',;
							(	STR0031 + Alltrim(Transform( nPesoM3 ,PesqPict('DJ5','DJ5_PESOM3'))) +' '+;  //Peso Cub.:
								STR0017 + DJ4->DJ4_CODRRE +' '+;  //Maior Que Limite Da Restrição:
								STR0032 + (cQryDJ5)->DJ5_ITEM +' '+;  //Item:
								Iif(!Empty((cQryDJ5)->DJ5_CODPRO), STR0028 + Alltrim((cQryDJ5)->DJ5_CODPRO) + ' ' + Alltrim(Posicione("SB1",1,xFilial("SB1") + (cQryDJ5)->DJ5_CODPRO,"B1_DESC")) ,;  //Produto:
								                                   STR0029 + (cQryDJ5)->DJ5_CODGRP + ' ' + Alltrim(Posicione("SBM",1,xFilial("SBM") + (cQryDJ5)->DJ5_CODGRP,"BM_DESC")))+' '+;   //Grupo Prod:
								STR0018 + Alltrim(Transform( (cQryDJ5)->DJ5_PESOM3 ,PesqPict('DJ5','DJ5_PESOM3'))) ) ,;  //De:
							'',;
							''})
						lBlqDJ5:= .T.
					EndIf
					
					//--- Verifica bloqueio do Tipo do Veiculo e Idade do Veiculo
					If lRegDJ5 .And. lBloqueia
						If (!Empty((cQryDJ5)->DJ5_TIPVEI) .Or. !Empty((cQryDJ5)->DJ5_LIV)) 
							For nY:= 1 To Len(aVeiculo)
								If !Empty((cQryDJ5)->DJ5_TIPVEI) .And. aVeiculo[nY][2] <> (cQryDJ5)->DJ5_TIPVEI
									nPos := aScan(aRet,{|x| x[1]+x[2]+x[3]+x[4]+x[5] == DJ4->DJ4_CODRRE + DJ4->DJ4_CODCLI + DJ4->DJ4_LOJCLI + Iif(!Empty((cQryDJ5)->DJ5_CODPRO),(cQryDJ5)->DJ5_CODPRO,(cQryDJ5)->DJ5_CODGRP) + 'TIPV' })
									If nPos == 0
										aAdd(aRet,{;
											DJ4->DJ4_CODRRE,;
											DJ4->DJ4_CODCLI,;
											DJ4->DJ4_LOJCLI,;
											Iif(!Empty((cQryDJ5)->DJ5_CODPRO),(cQryDJ5)->DJ5_CODPRO,(cQryDJ5)->DJ5_CODGRP),;
											'TIPV',;
											(	STR0033 + aVeiculo[nY][2] +' '+;   //Tipo de Veiculo:
												STR0026 + DJ4->DJ4_CODRRE +' '+;  //Diferente Do Permitido pela Restrição:
												STR0032 + (cQryDJ5)->DJ5_ITEM +' '+;  //Item:
												Iif(!Empty((cQryDJ5)->DJ5_CODPRO), STR0028 + Alltrim((cQryDJ5)->DJ5_CODPRO) + ' ' + Alltrim(Posicione("SB1",1,xFilial("SB1") + (cQryDJ5)->DJ5_CODPRO,"B1_DESC")) ,;   //Produto:
												                                   STR0029 + (cQryDJ5)->DJ5_CODGRP + ' ' + Alltrim(Posicione("SBM",1,xFilial("SBM") + (cQryDJ5)->DJ5_CODGRP,"BM_DESC")))+' '+;  //Grupo Prod:
												STR0018 + (cQryDJ5)->DJ5_TIPVEI ) ,;  //De:
												'',;
												''})
										lBlqDJ5:= .T.
									EndIf
								EndIf
		
								If !Empty((cQryDJ5)->DJ5_LIV) .And. aVeiculo[nY][4] > (cQryDJ5)->DJ5_LIV 
									nPos := aScan(aRet,{|x| x[1]+x[2]+x[3]+x[4]+x[5] == DJ4->DJ4_CODRRE + DJ4->DJ4_CODCLI + DJ4->DJ4_LOJCLI + Iif(!Empty((cQryDJ5)->DJ5_CODPRO),(cQryDJ5)->DJ5_CODPRO,(cQryDJ5)->DJ5_CODGRP) + 'LIV' })
									If nPos == 0
										aAdd(aRet,{;
											DJ4->DJ4_CODRRE,;
											DJ4->DJ4_CODCLI,;
											DJ4->DJ4_LOJCLI,;
											Iif(!Empty((cQryDJ5)->DJ5_CODPRO),(cQryDJ5)->DJ5_CODPRO,(cQryDJ5)->DJ5_CODGRP),;
											'LIV',;
											(	STR0022 + Alltrim(Transform( aVeiculo[nY][4] ,PesqPict('DJ5','DJ5_LIV'))) +' '+;  //Idade do Veiculo:
												STR0017 + DJ4->DJ4_CODRRE +' '+;  //Maior que Limite da Restrição:
												STR0032 + (cQryDJ5)->DJ5_ITEM +' '+;  //Item:
												Iif(!Empty((cQryDJ5)->DJ5_CODPRO), STR0028 + Alltrim((cQryDJ5)->DJ5_CODPRO) + ' ' + Alltrim(Posicione("SB1",1,xFilial("SB1") + (cQryDJ5)->DJ5_CODPRO,"B1_DESC")) ,;  //Produto:
												                                   STR0029 + (cQryDJ5)->DJ5_CODGRP + ' ' + Alltrim(Posicione("SBM",1,xFilial("SBM") + (cQryDJ5)->DJ5_CODGRP,"BM_DESC")))+' '+; //Grupo Prod:
												STR0018 + Alltrim(Transform( (cQryDJ5)->DJ5_LIV ,PesqPict('DJ5','DJ5_LIV'))) ) ,; //De:
												'',;
												''})
										lBlqDJ5:= .T.			
									EndIf
								EndIf
							Next nY
						EndIf
					EndIf
					
					If 	lRegDJ5 //.And. lBlqDJ5  //Achou Item DJ5     
						If (Len(aVeiculo) > 0 .Or. Len(aMotorista) > 0) //.And. lBloqueia   
							//--- Verifica Caracteristicas do Veiculo e Motorista
							cQryDJ6:= GetNextAlias()
		
							cQuery:= " SELECT DJ6_CODRRE, DJ6_ITEM, DJ6_CODCAR, DJ0_TIPO, DJ0_DESCRI, DJ0_CODDOC FROM " +  RetSqlName("DJ6") + " DJ6 "
							cQuery+= " INNER JOIN " + RetSqlName("DJ0") + " DJ0 "
							cQuery+= " ON DJ0_FILIAL = '" + xFilial("DJ0") + "' "
							cQuery+= " AND DJ0_CODIGO = DJ6_CODCAR "
							cQuery+= " AND DJ0.D_E_L_E_T_= ' ' "
							cQuery+= " WHERE DJ6_FILIAL = '" + xFilial("DJ6") + "' "
							cQuery+= " AND DJ6_CODRRE = '" + (cQryDJ5)->DJ5_CODRRE + "' "
							cQuery+= " AND DJ6_ITEM = '" + (cQryDJ5)->DJ5_ITEM + "' "
							cQuery+= " AND DJ6.D_E_L_E_T_=' ' "
		
							cQuery := ChangeQuery(cQuery)
		
							dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cQryDJ6, .F., .T.)
		
							While (cQryDJ6)->(!Eof())
		
				  			    //-- Em caso de mais de um veiculo na Viagem, todos os veiculos devem possuir as caracteristas da RRE
								If (cQryDJ6)->DJ0_TIPO == '1'  //Veiculo
									For nZ:= 1 To Len(aVeiculo)
										If Len(aVeiculo[nZ][10]) > 0
											If Ascan(aVeiculo[nZ][10], {|x| + x ==  (cQryDJ6)->DJ6_CODCAR }) == 0
		
												nPos := aScan(aRet,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[7]+x[8] == DJ4->DJ4_CODRRE + DJ4->DJ4_CODCLI + DJ4->DJ4_LOJCLI +;
													                                                          Iif(!Empty((cQryDJ5)->DJ5_CODPRO),(cQryDJ5)->DJ5_CODPRO,(cQryDJ5)->DJ5_CODGRP)+;
													                                                          'CARV' + (cQryDJ6)->DJ6_CODCAR + aVeiculo[nZ][1] })
												If nPos == 0
													aAdd(aRet,{;
													DJ4->DJ4_CODRRE,;
													DJ4->DJ4_CODCLI,;
													DJ4->DJ4_LOJCLI,;
													Iif(!Empty((cQryDJ5)->DJ5_CODPRO),(cQryDJ5)->DJ5_CODPRO,(cQryDJ5)->DJ5_CODGRP),;
													'CARV',;
													(	STR0034 + (cQryDJ6)->DJ6_CODCAR + ' - ' + Alltrim((cQryDJ6)->DJ0_DESCRI)+' '+; //Caracteristica Veiculo:
														STR0035 + aVeiculo[nZ][1] +' '+;   //Veiculo:
														STR0032 + (cQryDJ5)->DJ5_ITEM ) ,; //Item: //	Iif(!Empty((cQryDJ5)->DJ5_CODPRO),' Grupo: ' + Alltrim((cQryDJ5)->DJ5_CODGRP),' Produto: ' + Alltrim((cQryDJ5)->DJ5_CODPRO))  ),;
													(cQryDJ6)->DJ6_CODCAR,;
													aVeiculo[nZ][1] })
												EndIf
											EndIf
										Else   //Gera Bloqueio quando o Veiculo nao tem caracteristica
											aAdd(aRet,{;
													DJ4->DJ4_CODRRE,;
													DJ4->DJ4_CODCLI,;
													DJ4->DJ4_LOJCLI,;
													Iif(!Empty((cQryDJ5)->DJ5_CODPRO),(cQryDJ5)->DJ5_CODPRO,(cQryDJ5)->DJ5_CODGRP),;
													'CARV',;
													(	STR0034 + (cQryDJ6)->DJ6_CODCAR + ' - ' + Alltrim((cQryDJ6)->DJ0_DESCRI)+' '+; //Caracteristica Veiculo:
														STR0035 + aVeiculo[nZ][1] +' '+;   //Veiculo:
														STR0032 + (cQryDJ5)->DJ5_ITEM ) ,; //Item: //	Iif(!Empty((cQryDJ5)->DJ5_CODPRO),' Grupo: ' + Alltrim((cQryDJ5)->DJ5_CODGRP),' Produto: ' + Alltrim((cQryDJ5)->DJ5_CODPRO))  ),;
													(cQryDJ6)->DJ6_CODCAR,;
													aVeiculo[nZ][1] })
										EndIf
									Next nZ
								Else    //Motorista
									If Len(aMotorista) > 0
										For nZ:= 1 To Len(aMotorista)
											If Len(aMotorista[nZ][7]) > 0
												If Ascan(aMotorista[nZ][7], {|x| + x ==  (cQryDJ6)->DJ6_CODCAR }) == 0
			
													nPos := aScan(aRet,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[7]+x[8] == DJ4->DJ4_CODRRE + DJ4->DJ4_CODCLI + DJ4->DJ4_LOJCLI + ;
																														 Iif(!Empty((cQryDJ5)->DJ5_CODPRO),(cQryDJ5)->DJ5_CODPRO,(cQryDJ5)->DJ5_CODGRP) +;
																														'CARM' + (cQryDJ6)->DJ6_CODCAR + aMotorista[nZ][1] })
													If nPos == 0
														aAdd(aRet,{;
														DJ4->DJ4_CODRRE,;
														DJ4->DJ4_CODCLI,;
														DJ4->DJ4_LOJCLI,;
														Iif(!Empty((cQryDJ5)->DJ5_CODPRO),(cQryDJ5)->DJ5_CODPRO,(cQryDJ5)->DJ5_CODGRP),;
														'CARM',;
														(	STR0036 + (cQryDJ6)->DJ6_CODCAR + ' - ' + Alltrim((cQryDJ6)->DJ0_DESCRI)+' '+;   //Caracteristica Motorista:
															STR0037 + aMotorista[nZ][1] +' '+;  //Motorista:
															STR0032 + (cQryDJ5)->DJ5_ITEM ),; //Item: //Iif(!Empty((cQryDJ5)->DJ5_CODPRO),' Grupo: ' + Alltrim((cQryDJ5)->DJ5_CODGRP),' Produto: ' + Alltrim((cQryDJ5)->DJ5_CODPRO))  ),;
														(cQryDJ6)->DJ6_CODCAR,;
														aMotorista[nZ][1] })
													EndIf
												EndIf
											Else
												aAdd(aRet,{;
														DJ4->DJ4_CODRRE,;
														DJ4->DJ4_CODCLI,;
														DJ4->DJ4_LOJCLI,;
														Iif(!Empty((cQryDJ5)->DJ5_CODPRO),(cQryDJ5)->DJ5_CODPRO,(cQryDJ5)->DJ5_CODGRP),;
														'CARM',;
														(	STR0036 + (cQryDJ6)->DJ6_CODCAR + ' - ' + Alltrim((cQryDJ6)->DJ0_DESCRI)+' '+;   //Caracteristica Motorista:
															STR0037 + aMotorista[nZ][1] +' '+;  //Motorista:
															STR0032 + (cQryDJ5)->DJ5_ITEM ),; //Item: //Iif(!Empty((cQryDJ5)->DJ5_CODPRO),' Grupo: ' + Alltrim((cQryDJ5)->DJ5_CODGRP),' Produto: ' + Alltrim((cQryDJ5)->DJ5_CODPRO))  ),;
														(cQryDJ6)->DJ6_CODCAR,;
														aMotorista[nZ][1] })
											EndIf
										Next nZ
									EndIf
								EndIf	
		
								(cQryDJ6)->(dbSkip())
							EndDo
							(cQryDJ6)->(dbCloseArea())
						EndIf
		
						//--- Chek List da RRE (Itens por viagem)
						If cRotRRE $ "TMSA310
		
							cQryDJ7:= GetNextAlias()
							cQuery:= " SELECT DJ7_CODRRE, DJ7_ITEM, DJ7_IDCHK, DJ7_OBRIGA, DJ3_DESCRI FROM " +  RetSqlName("DJ7") + " DJ7 "
							cQuery+= " INNER JOIN " + RetSqlName("DJ3") + " DJ3 "
							cQuery+= " ON DJ3_FILIAL = '" + xFilial("DJ3") + "' "
							cQuery+= " AND DJ3_CODIGO = DJ7_IDCHK "
							cQuery+= " AND DJ3.D_E_L_E_T_= ' ' "
							cQuery+= " WHERE DJ7_FILIAL = '" + xFilial("DJ6") + "' "
							cQuery+= " AND DJ7_CODRRE = '" + (cQryDJ5)->DJ5_CODRRE + "' "
							cQuery+= " AND DJ7_ITEM = '" + (cQryDJ5)->DJ5_ITEM + "' "
							cQuery+= " AND DJ7.D_E_L_E_T_=' ' "
							cQuery := ChangeQuery(cQuery)
		
							dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cQryDJ7, .F., .T.)
		
							While (cQryDJ7)->(!Eof())
								nPos := aScan(aListChk,{|x| x[1] == (cQryDJ7)->DJ7_IDCHK })
								If nPos == 0
									aAdd(aListChk,{(cQryDJ7)->DJ7_IDCHK,(cQryDJ7)->DJ3_DESCRI,(cQryDJ7)->DJ7_OBRIGA,.F.})
									
									DJ9->(DbSetOrder(1)) 
									If !DJ9->(DbSeek(xFilial("DJ9") + cFilOri + cViagem + (cQryDJ7)->DJ7_IDCHK  ) ) 
										RecLock("DJ9",.T.)
										DJ9->DJ9_FILIAL:= xFilial("DJ9")
										DJ9->DJ9_FILORI:= cFilOri
										DJ9->DJ9_VIAGEM:= cViagem
										DJ9->DJ9_IDCHK := (cQryDJ7)->DJ7_IDCHK   
										DJ9->DJ9_IDMARK:= .F.
										DJ9->DJ9_OBRIGA:= (cQryDJ7)->DJ7_OBRIGA
										DJ9->(MsUnLock())					
									EndIf
								
								EndIf
								(cQryDJ7)->(dbSkip())
							EndDo
							(cQryDJ7)->(dbCloseArea())
		
						EndIf
						
						//Exit
					EndIf
				EndIf	
				(cQryDJ5)->(dbCloseArea())
			EndIf
		EndIf
	Next nJ
		
EndIf

RestArea(aArea)

Return(aRet)


//-------------------------------------------------------------------------------------------------
/* {Protheus.doc} TmsVldDtSg
@autor		: Katia
@descricao	: Valida Data Liberacao da Seguradora
@since		: 23/03/2015
@using		: RRE - Regra de Restricao de Embarque
*/
//-------------------------------------------------------------------------------------------------
Function TmsVldDtSg(dDtIniSg,dDtFimSg,dDatIni,dDatFim,cTipoTer)
Local lRet     := .T.

Default dDtIniSg := CtoD(Space(08))
Default dDtFimSg := CtoD(Space(08))
Default dDatIni  := CtoD(Space(08))
Default dDatFim  := CtoD(Space(08))
Default cTipoTer := ""

If Empty(dDtIniSg) .Or. Empty(dDtFimSg)  //Obrigatorio informar as duas datas
	lRet:= .F.
EndIf

If lRet
	If Empty(dDatFim)
		dDatFim:= dDataBase
	EndIf

	If !Empty(dDtIniSg)
		lRet:= .F.
		If !Empty(dDtFimSg)  //Data Final de Validade de Seguro do Motorista
			If dDatIni >= dDtIniSg .And. dDatFim <= dDtFimSg
				lRet:= .T.
			EndIf
		Else  //Veiculo
			If dDtLibSg >= dDatIni .And. dDtLibSg >= dDatFim
				lRet:= .T.
			EndIf
		EndIf
			
	EndIf
EndIf

Return lRet



//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TmsListDiv
@autor		: Eduardo Alberti
@descricao	: Monta Dialog Com Divergencias De Produtos e RRE
@since		: Mar./2015
@using		: Atualização De Bloqueios TMS .
@review	:

Argumentos	:

/*/
//-------------------------------------------------------------------------------------------------
Function TmsListDiv(aDiverg)

Local aArea 			:= GetArea()
Local oDlgDiverg 		:= Nil
Local oDiverg  		:= Nil
Local aListTot  		:= {}
Local aCoordenadas	:= MsAdvSize(.T.)
Local lOpcClick 		:= .f.
Local aButtons		:= {}
Local cTitulo			:= STR0038 + "  " + STR0039   //"Existem Bloqueios de Divergencias e ou Exigencias da RRE. Deseja continuar ?"
Local aCab				:= {STR0028, STR0040, STR0041} // { "Produto","Tp.Bloqueio","Divergencia/Exigencia"}

Default aDiverg      := {}

//oDlgDiverg		:= TDialog():New(000,000,aCoordenadas[6],aCoordenadas[5],OemToAnsi(_cTitulo ),,,,,,,,oMainWnd,.T.)			// Tela Inteira
oDlgDiverg 		:= TDialog():New(000,000,aCoordenadas[6]/1.5,aCoordenadas[5]/1.5,OemToAnsi(cTitulo ),,,,,,,,oMainWnd,.T.) 	// Tela Menor
oDiverg 			:= TWBrowse():New(014,003,oDlgDiverg:nClientWidth/2-5,oDlgDiverg:nClientHeight/2-45,,aCab,,oDlgDiverg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
//oDiverg:lHScroll	:= .F. // Indica se habilita(.T.)/desabilita (.F.) a barra de rolagem horizontal.
//oDiverg:lVScroll	:= .F. // Indica se habilita(.T.)/desabilita(.F.) a barra de rolagem vertical.

oDiverg:SetArray(aDiverg)

oDiverg:bLine := {||{;
aDiverg[oDiverg:nAt][01],;
aDiverg[oDiverg:nAt][02],;
aDiverg[oDiverg:nAt][03]}}

Activate MsDialog oDlgDiverg On Init EnchoiceBar(oDlgDiverg,/*bOk*/ {|| lOpcClick := .t., oDlgDiverg:End()} ,/*bCancel*/ {|| oDlgDiverg:End() },/*lMsgDel*/,aButtons,/*nRecno*/,/*cAlias*/,/*lMashups*/,/*lImpCad*/,/*lPadrao*/,/*lHasOk*/,/*lWalkThru*/,/*cProfileID*/)

RestArea(aArea)

Return(lOpcClick)

//--------------------------------------------------------------------
/*/{Protheus.doc} TmsVLDSIX
VERIFICAÇÃO SE EXISTE INDICE NA SIX

@author Felipe Barbieri
@since  30/07/15
@obs    Valida se índice existe na tabela
@param  Nome da tabela, Ordem do Indice
@version 1.0
/*/
//--------------------------------------------------------------------
Function TmsVLDSIX(cIndice,cOrdem)
Local lRet  := .F.
Local aArea := getArea()

DbSelectArea("SIX")
SIX->(DbSetOrder(1))

If SIX->(MsSeek(cIndice+cOrdem))
   lRet := .T.
EndIf       

restArea(aArea)

Return(lRet)

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  TmsPsqDY4
@autor		: Ramon Prado
@descricao	: Verifica se existe DY4 para o documento/nota fiscal em questao
@since		: Fev./2015
@review	:

Argumentos	:

/*/
//-------------------------------------------------------------------------------------------------
Function TmsPsqDY4(cFilDoc, cDoc, cSerie, cNumNfc, cSerNfc,cCodPro)
Local aArea	:= getArea()
Local lRet		:= .F.
Local lDY4		:= AliasIndic("DY4")

Default cNumNfc := ""
Default cSerNfc := ""
Default cCodPro := ""

If lDY4
	DbSelectArea("DY4")
	DbSetOrder(1) //Filial + Fil.Docto. + No.Docto. + Serie Docto. + Doc.Cliente + Serie Dc.Cli + Produto
	If MsSeek(xFilial("DY4")+cFilDoc+cDoc+cSerie+cNumNfc+cSerNfc+cCodPro)
		lRet := .T.
	Endif
EndIf

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  TmsPesqSix
@autor		: Ramon Prado
@descricao	: Verifica se existe o indice desejado no dicionario SIX
@since		: Jun./2015
@review	:

Argumentos: cIndice, cOrdem   Exemplo: cIndice "DY4", cOrdem "1"
/*/
//-------------------------------------------------------------------------------------------------
Function TmsPesqSix(cIndice,cOrdem)
Local lRet      := .T.
Local aAreaSix  := SIX->(GetArea())

SIX->(dbSetOrder(1))
If !( SIX->(dbSeek(cIndice+cOrdem)))
	lRet := .F.
EndIf

RestArea(aAreaSix)
Return lRet
//-------------------------------------------------------------------------------------------------
/* {Protheus.doc} TmsVldNLib
@autor		: Katia
@descricao	: Valida Numero Liberacao da Seguradora
@since		: 23/03/2015
@using		: RRE - Regra de Restricao de Embarque
*/
//-------------------------------------------------------------------------------------------------
Function TmsVldNLib(cAliasDJA,cChaveDJA,cNumLib,cFilOri,cViagem)
Local lRet      := .T.
Local cQuery    := ""
Local cAliasQDJA:= ""

If Empty(cNumLib)
	lRet:= .F.
Else
	cAliasQDJA:= GetNextAlias() 
	cQuery := ""
	cQuery += "SELECT COUNT(*) NREG "
	cQuery += " FROM " + RetSqlName("DJA")+ " DJA "
	cQuery += " WHERE DJA.DJA_FILIAL = '" + xFilial('DJA') + "' "
	cQuery += " AND DJA.DJA_ALIAS = '" + cAliasDJA + "' "
	cQuery += " AND DJA.DJA_LIBSEG = '" + cNumLib  + "' "
	cQuery += " AND (DJA.DJA_CHAVE <> '" + cChaveDJA  + "' "
	cQuery += " OR (DJA.DJA_CHAVE = '" + cChaveDJA  + "' "
	cQuery += " AND DJA.DJA_VIAGEM <> '" + cViagem  + "') ) "
	cQuery += " AND DJA.D_E_L_E_T_=' ' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQDJA, .F., .T.)
	If (cAliasQDJA)->NREG > 0
		lRet:= .F.
	EndIf
	
	(cAliasQDJA)->(dbCloseArea())
EndIf	
Return lRet


//-------------------------------------------------------------------------------------------------
/* {Protheus.doc} TmsTipos
@autor		: Katia
@descricao	: Monta Array com os Tipos de Frota e Tipo de Motorista
@since		: 14/12/2015
@using		: RRE - Regra de Restricao de Embarque
*/
//-------------------------------------------------------------------------------------------------
Function TmsTipos(cItemDTR,cFroVei,cFilOri,cViagem,aTipos)

Local cQuery    := ""
Local cAliasDA4 := ""
Default cItemDTR:= ""
Default cFroVei := ""
Default cFilOri := ""
Default cViagem := ""

If !Empty(cFroVei)
	cAliasDA4 := GetNextAlias()
	cQuery := " SELECT DUP_ITEDTR, DA4_TIPMOT "
	cQuery += " FROM " + RetSqlName("DUP") + " DUP "
	cQuery += " INNER JOIN " + RetSqlName("DA4") + " DA4 ON "
	cQuery += "        DA4.DA4_FILIAL = '" + xFilial("DA4") + "' AND " 
	cQuery += "        DA4.DA4_COD = DUP.DUP_CODMOT  AND "
	cQuery += "        DA4.D_E_L_E_T_ = '' "
	cQuery += " WHERE  DUP.DUP_FILIAL = '" + xFilial("DUP") + "' AND "
	cQuery += "       DUP_FILORI     = '" + cFilOri + "' AND "
	cQuery += "       DUP_VIAGEM     = '" + cViagem + "' AND "
	cQuery += "       DUP_ITEDTR     = '" + cItemDTR + "' AND "
	cQuery += "       DUP.D_E_L_E_T_ = '' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDA4,.F.,.T.)
	While (cAliasDA4)->(!Eof())
		If !Empty((cAliasDA4)->DA4_TIPMOT)
			nPos:= aScan(aTipos,cFroVei+(cAliasDA4)->DA4_TIPMOT)
			If nPos == 0
				aAdd(aTipos,cFroVei+(cAliasDA4)->DA4_TIPMOT)
			EndIf
		EndIf	
		
		(cAliasDA4)->(DbSkip())
	EndDo
	(cAliasDA4)->(DbCloseArea())
EndIf
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A050DACTE ºAutor Felipe Barbieri     º Data ³  20/01/17     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada Impressão do DACTE                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TmsVerCTe()
Local lRTMSR27   := ExistBlock("RTMSR27",,.T.)
Local lRTMSR31   := ExistBlock("RTMSR31",,.T.)
Local cVersaoCTe := ""
Local cError     := ""
Local lUsaColab  := UsaColaboracao("2")

If !lUsaColab
	cIdEnt      := getCfgEntidade(@cError)
	If !Empty(cIdEnt)
		cVersaoCTe := getCfgVersao(@cError, cIdEnt, "57" )
		cVersaoTSS := getVersaoTSS(@cError)
		
		If cVersaoCTe = "3.00" .And. lRTMSR31 .And. cVersaoTSS >= "2.66"
			ExecBlock("RTMSR31",.F.,.F.)
		ElseIf cVersaoCTe <= "2.00" .And. lRTMSR27
		   ExecBlock("RTMSR27",.F.,.F.)
		EndIf
	EndIf
Else
	cVersaoCte		:= ColGetPar("MV_VERCTE","")
	If cVersaoCTe = "3.00" .And. lRTMSR31
		ExecBlock("RTMSR31",.F.,.F.)
	ElseIf cVersaoCTe <= "2.00" .And. lRTMSR27
	   ExecBlock("RTMSR27",.F.,.F.)
	EndIf
EndIf

Return Nil




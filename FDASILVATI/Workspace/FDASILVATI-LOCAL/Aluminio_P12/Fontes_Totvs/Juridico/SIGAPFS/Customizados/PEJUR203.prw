#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PEJUR203 ³ Autor ³ Alexandre B. Silva    ³ Data ³31/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pontos de Entrada da Emissao de Faturas                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ JA203GRV ³ Autor ³ Alexandre B. Silva    ³ Data ³31/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pontos de Entrada para complementar gravacao de Fatura     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JA203GRV()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function JA203GRV()
Local aArea		:= GetArea()
Local aAreaNXA	:= NXA->(GetArea())
Local aAreaNVV	:= NVV->(GetArea())
Local aAreaNX0	:= NX0->(GetArea())
Local aAreaSE1	:= SE1->(GetArea())
Local aAreaNS7	:= NS7->(GetArea())
Local aAreaNXB	:= NXB->(GetArea())
Local aAreaNT0	:= NT0->(GetArea())
Local cTipo		:= PARAMIXB[1]	//1 - Fatura / 2 - Minuta de Fatura / 3 - Minuta de Pré-fatura
Local cQry		:= ""
Local cQry2		:= ""
Local cProForm	:= ""
Local lQuadro   := .F.
Local cMsg      := ""
Local lRet      := .T.
Local cDesc		:= ""
Local cTpRat	:= ""
Local cImpPer	:= ""
Local cJurFat   := ""
Local cQryRes   := ""
Local cQryRes2  := ""
Local cCaso     := ""
Local cDesCaso  := ""
Local cTpAdia   := ""
Local aValConv  := {}
Local nValorFT  := 0 

Private JA204CODMOT	:= ''

//Somente faturas
If cTipo == '1'
	
	//Verifica se e proveniente de fatura adicional, atraves de adiantamento, para replicar dados para os titulos do financeiro
	If !Empty(NXA->NXA__FATPF)
		
		cQry := "SELECT NWF.NWF_CCASO, NWF.NWF_DCASO, NWF.NWF_TPADI " + CRLF
		cQry += "  FROM " + RetSqlName('NWF') + " NWF " + CRLF
		cQry += " WHERE NWF.NWF_FILIAL = '" + xFilial('NWF') + "' " + CRLF
		cQry +=   " AND NWF.NWF__FATPF = '" + NXA->NXA__FATPF + "' " + CRLF
		cQry +=   " AND NWF.D_E_L_E_T_ = ' ' " + CRLF
		
		cQryRes := GetNextAlias()
		cQry := ChangeQuery(cQry, .F.)
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), cQryRes, .T., .F. )
		
		If !(cQryRes)->(EOF())
			cCaso    := (cQryRes)->NWF_CCASO
			cDesCaso := (cQryRes)->NWF_DCASO
			cTpAdia  := (cQryRes)->NWF_TPADI
		EndIf
		(cQryRes)->(dbCloseArea())	
	
		NS7->( dbSetOrder(1) ) //NS7_FILIAL+NS7_COD
		If NS7->(dbSeek( xFilial('NS7') + NXA->NXA_CESCR ))
			
			cJurFat := xFilial('NXA')+ '-' + NXA->NXA_CESCR + '-' + NXA->NXA_COD + '-' + NS7->NS7_CFILIA  //Chave de acesso a titulos do PFS
			
			cQry2 := "SELECT SE1.R_E_C_N_O_ SE1RECNO " + CRLF
			cQry2 +=  " FROM " + RetSqlName("SE1") +" SE1 " + CRLF
			cQry2 += " WHERE SE1.E1_FILIAL  = '" + NS7->NS7_CFILIA + "' "+CRLF //A filial da SE1 é a filial do escritório
			cQry2 +=   " AND SE1.E1_JURFAT = '" + cJurFat + "'" + CRLF
			cQry2 +=   " AND SE1.D_E_L_E_T_ = ' ' " + CRLF
			
			cQryRes2 := GetNextAlias()
			cQry2 := ChangeQuery(cQry2, .F.)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry2 ), cQryRes2, .T., .F. )
			
			While !(cQryRes2)->(EOF())
				SE1->(DbGoto((cQryRes2)->SE1RECNO))
				RecLock('SE1',.F.)
				SE1->E1__FATPF := NXA->NXA__FATPF
				SE1->E1__CCASO := cCaso
				SE1->E1__DCASO := cDesCaso
				SE1->E1__TPADI := cTpAdia
				SE1->E1__SIGLA := POSICIONE('RD0',1,XFILIAL('RD0')+NXA->NXA_CPART,'RD0_SIGLA')
				SE1->(MsUnlock())
				(cQryRes2)->(DbSkip())
			EndDo
			
			(cQryRes2)->(dbCloseArea())
		EndIf
		
	EndIf
	
	If !Empty(NXA->NXA_CPREFT) //Tem Pré-Fatura
		NX0->(DbSetOrder(1))
		If NX0->(DbSeek(xFilial('NX0')+NXA->NXA_CPREFT))
			cProForm := NX0->NX0__PRFOR
			cTpRat   := NX0->NX0__TPFAT
		EndIF
	EndIf
	
	If !Empty(NXA->NXA_CFTADC) //Tem Fatura Adicional
		
		NVV->(DbSetOrder(1))
		NVV->(DbSeek(xFilial('NVV')+NXA->NXA_CFTADC))
		
		cProForm := NVV->NVV__PRFOR
		cImpPer	 := NVV->NVV_IMPPER
		
	EndIf
	
	//Replica campo de fatura pro-forma sim/nao
	If !Empty(cProForm) .or. !Empty(cImpPer)
		NXA->(RecLock('NXA',.F.))
		If !Empty(cProForm)
			NXA->NXA__PRFOR := cProForm
		EndIf
		If !Empty(cImpPer)
			NXA->NXA_IMPPER := cImpPer
		EndIf
		
		NXA->(MsUnlock())
	EndIf
	
	//Replica campo de TIPO DE RATEIO
	If !Empty(cTpRat)
		NXA->(RecLock('NXA',.F.))
		NXA->NXA__TPFAT := cTpRat
		NXA->(MsUnlock())
	EndIf
	
	//-- ROTINA DE QUADROS DE FATURAMENTO - INICIO
	If lRet
		If !Empty( NXA->NXA_CJCONT)
			NW2->( dbSetOrder( 1 ) )
			ZBK->( dbSetOrder( 1 ) )
			
			//-- Verifica se existe algum Quadro de Faturamento relacionado a Juncao faturado.
			If NW2->( MsSeek( xFilial("NW2") + NXA->NXA_CJCONT) ) .And. !Empty( NW2->NW2__CODQU )
				If ZBK->( MsSeek( xFilial("ZBK") + NW2->NW2__CODQU ) )
					cUrl    := ZBK->ZBK_URL
					lQuadro := .T.
					cMsg 	:= "Existe um relatório externo (Quadro de Faturamento) configurado para a Junção. O Sistema abrirá automaticamente o Navegador de Internet para emissão do relatório."
				EndIf
			EndIf
		ElseIf 	!Empty( NXA->NXA_CCONTR)
			NT0->( dbSetOrder( 1 ) )
			ZBK->( dbSetOrder( 1 ) )
			
			//-- Verifica se existe algum Quadro de Faturamento relacionado ao Contrato faturado.
			If NT0->( MsSeek( xFilial("NT0") + NXA->NXA_CCONTR) ) .And. !Empty( NT0->NT0__CODQU )
				If ZBK->( MsSeek( xFilial("ZBK") + NT0->NT0__CODQU ) )
					cUrl    := ZBK->ZBK_URL
					lQuadro := .T.
					cMsg	:= "Existe um relatório externo (Quadro de Faturamento) configurado para o Contrato. O Sistema abrirá automaticamente o Navegador de Internet para emissão do relatório."
				EndIf
			EndIf
		EndIF
		
		//-- Abre o Navegador informando a URL do Quadro de Faturamento
		If lQuadro
			iF !Empty(cUrl)
				ApMsgInfo(cMsg)
				ShellExecute( "Open", cUrl, "", "C:\"  , 1 )// não passo o caminho do IE, ele achará o navegador padrão.
			Else
				ApMsgInfo("URL não cadastrada, verificar.")
			EndIf
		EndIf
	EndIf
	//-- ROTINA DE QUADROS DE FATURAMENTO - FIM
	
EndIf

cDesc	:= JurGetDados("NXG", 2, xFilial("NXG")+ NXA->NXA_CPREFT + NXA->NXA_CLIPG + NXA->NXA_LOJPG + NXA->NXA_CFTADC + NXA->NXA_CFIXO, "NXG__DDESC")

If !Empty(cDesc)
	NXA->(RecLock('NXA',.F.))
	NXA->NXA__DDESC := cDesc
	NXA->(MsUnlock())
EndIf

cCliAc  := JurGetDados("NXG", 2, xFilial("NXG")+ NXA->NXA_CPREFT + NXA->NXA_CLIPG + NXA->NXA_LOJPG + NXA->NXA_CFTADC + NXA->NXA_CFIXO, "NXG_CLIAC")
cLojaAc	:= JurGetDados("NXG", 2, xFilial("NXG")+ NXA->NXA_CPREFT + NXA->NXA_CLIPG + NXA->NXA_LOJPG + NXA->NXA_CFTADC + NXA->NXA_CFIXO, "NXG_LOJAAC")

If !Empty(cCliAc)
	NXA->(RecLock('NXA',.F.))
	NXA->NXA_CLIAC 	:= cCliAc
	NXA->NXA_LOJAAC := cLojaAc
	NXA->(MsUnlock())
EndIf

If !Empty(NXA->NXA_CPREFT) //Tem Pré-Fatura
	
	NX0->(DbSetOrder(1))
	If NX0->(DbSeek(xFilial('NX0')+NXA->NXA_CPREFT))
		
		NXA->(RecLock('NXA',.F.))
		NXA->NXA_IMPPER	:= NX0->NX0_IMPPER
		NXA->NXA_PINFAT	:= NX0->NX0_PINFAT
		NXA->NXA_PFIFAT := NX0->NX0_PFIFAT
		NXA->(MsUnlock())
	EndIF
	
	
EndIf

//Faz o ajuste de valor de teto nos contratos da fatura
If NT0->(FieldPos('NT0__VLFAT')) > 0 .And. NXA->NXA_TIPO == 'FT' .And. NXA->NXA_SITUAC == '1' // Fatura válida
	NXB->( dbSetOrder(3) ) // NXB_FILIAL+NXB_CESCR+NXB_CFATUR+NXB_CCONTR
	If NXB->( DbSeek( xFilial("NXB") + NXA->NXA_CESCR + NXA->NXA_COD  ) )
		While ( NXB->(NXB_FILIAL+NXB_CESCR+NXB_CFATUR) == xFilial("NXB") + NXA->NXA_CESCR + NXA->NXA_COD )
			NT0->(DbSetOrder(1)) // NT0_FILIAL + NT0_COD 
			If NT0->( DbSeek( xFilial("NT0") + NXB->NXB_CCONTR ) )
				If NXB->(FieldPos('NXB_VTAB')) > 0
					nValorFT :=  NXB->NXB_VLFATH - NXB->NXB_VTAB	
				Else
					nValorFT :=  NXB->NXB_VLFATH
				EndIf
			
	   			aValConv := JA201FConv(NT0->NT0_CMOE, NXA->NXA_CMOEDA, nValorFT, "8", NXA->NXA_DTEMI, NXA->NXA_CFILA,/*cpreft*/, /*cXfilial*/ , NXA->NXA_CESCR, NXA->NXA_COD) //rotina do produto padrão para fazer a conversão de moedas
	   			RecLock( 'NT0', .F. )
	   			NT0->NT0__VLFAT := NT0->NT0__VLFAT + aValConv[1] //Incrementa o valor faturado no caso
				NT0->(MsUnlock())
			EndIf					
	    	NXB->(DbSkip())
	    EndDo
    EndIf
EndIf

SE1->(RestArea(aAreaSE1))
NS7->(RestArea(aAreaNS7))
NXB->(RestArea(aAreaNXB))
NT0->(RestArea(aAreaNT0))
NX0->(RestArea(aAreaNX0))
NVV->(RestArea(aAreaNVV))
NXA->(RestArea(aAreaNXA))
RestArea(aArea)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ JA203ADI ³ Autor ³ Alexandre B. Silva    ³ Data ³31/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pontos de Entrada para complementar gravacao de Fatura     ³±±
±±³Descri‡…o ³ apos a utilizacao de adiantamentos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JA203ADI()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function JA203ADI

Local aArea		:= GetArea()
Local aAreaNXA	:= NXA->(GetArea())
Local aAreaSE1	:= SE1->(GetArea())
Local aAreaNWF	:= NWF->(GetArea())
Local aRecRA	:= PARAMIXB[1]
Local cQuery	:= ''
Local cAlias	:= GetNextAlias()

Private JA204CODMOT	:= ''

If !Empty(aRecRA)

	SE1->(DbGoTo(aRecRA[1]))

	cQuery := "Select NWF__FATPF "
	cQuery += "  From " + RetSqlName('NWF') + " NWF "
	cQuery += " Where NWF_FILIAL = '" + xFilial('NWF') + "' "
	cQuery += "   And NWF_TITULO = '" + SE1->E1_NUM + "' "
	cQuery += "   And D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
	
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf
	
	dbUseArea( .T., "TOPCONN", TCGenQry( Nil, Nil, cQuery ), cAlias, .T., .F. )
	
	If !(cAlias)->(Eof())

		NXA->(RecLock('NXA',.F.))
		NXA->NXA__FATPF := (cAlias)->NWF__FATPF
		NXA->(MsUnlock())
		
	EndIf
	
	(cAlias)->(DbCloseArea())

EndIf

NXA->(RestArea(aAreaNXA))
SE1->(RestArea(aAreaSE1))
NWF->(RestArea(aAreaNWF))
RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ JA203BOL ³ Autor ³ Alexandre B. Silva    ³ Data ³31/03/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pontos de Entrada para complementar gravacao de Fatura     ³±±
±±³Descri‡…o ³ para emissao de boleto                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ JA203BOL()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAJUR - Especifico PNA                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function JA203BOL
          
Local aRecsSE1 := aClone(PARAMIXB[1])
Local aParams  := aClone(PARAMIXB[2])
Local aAreaSE1 := SE1->(GetArea())
Local aArea    := GetArea()

Private JA204CODMOT	:= ''

//If aParams[23] <> "4"
	If !Empty(aRecsSE1)

		SE1->(DbGoTo(aRecsSE1[1]))

		If AllTrim(SE1->E1_PORTADO) == '033' .And. NXA->NXA_FPAGTO == '2' .And. NXA->NXA_TIPO == 'FT'
			
			//Se impressao em tela, faz a pergunta
			If aParams[23] == "2"
				If MsgYesNo('Deseja imprimir o boleto para a fatura?')
					U_BOL_SANT( aRecsSE1, 2, aParams[23] )
				EndIf
			Else
				U_BOL_SANT( aRecsSE1, 2, aParams[23] )
			EndIf

		EndIf

	EndIf
//EndIf


If NXA->NXA__PRFOR == '1' //Fatura pro-forma, tem que ser cancelada e gerar adiantamento automaticamente.

	//Chamado 7505 - O codigo de motivo de cancelamento deve ser selecionado para cada uma das faturas na fila de impressao
	J204SetMot()

	//Cancela a fatura
	JA204CanFT(.T.)

EndIf

SE1->(RestArea(aAreaSE1))
RestArea(aArea)

Return (.T.)  


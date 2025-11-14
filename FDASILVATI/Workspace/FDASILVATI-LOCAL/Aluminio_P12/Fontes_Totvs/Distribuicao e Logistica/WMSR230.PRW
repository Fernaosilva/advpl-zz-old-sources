#Include 'FIVEWIN.CH'  
#Include 'WMSR230.CH'

//----------------------------------------------------------
/*/{Protheus.doc} WMSR230
Reabastecimento

@author  Flavio Luiz Vicco
@version	P11
@since   18/10/2006
/*/
//----------------------------------------------------------
Function WMSR230()
Local oReport
	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		Return DLGR230()
	EndIf
	AjustaSX1()
	// Interface de impressao
	oReport:= ReportDef()
	oReport:PrintDialog()
Return NIL

//-------------------------
// Definições do relatório
//-------------------------
Static Function ReportDef()
Local cAliasNew := "D12"
Local cTitle    := OemToAnsi(STR0010) // Servicos/Tarefas/Atividades
Local oReport
Local oSection1
Local oSection2
Local oSection3
dbSelectArea(cAliasNew)
dbSetOrder(1)
	cAliasNew := GetNextAlias()
	// Criacao do componente de impressao
	oReport := TReport():New("WMSR230",cTitle,"DLR230",{|oReport| ReportPrint(oReport,cAliasNew)},STR0010) // Servicos/Tarefas/Atividades
	oReport:SetLandscape()
	//-------------------------------------
	// Variaveis utilizadas para parametros
	//-------------------------------------
	// mv_par01 - Servico   de       ?
	// mv_par02 - Servico   ate      ?
	// mv_par03 - Tarefa    de       ?
	// mv_par04 - Tarefa    Ate      ?
	// mv_par05 - Atividade De       ?
	// mv_par06 - Atividade Ate      ?
	// mv_par07 - Documento De       ?
	// mv_par08 - Documento Ate      ?
	// mv_par09 - Serie De           ?
	// mv_par10 - Serie Ate          ?
	// mv_par11 - Data De            ?
	// mv_par12 - Data Ate           ?
	// mv_par13 - Quantidade         ? 1a.UM / 2a.UM / U.M.I. / Nao Imprime
	// mv_par14 - Tipo de Documento  ? Doc/Ser WMS / Doc/Ser Ori. CQ / Carga/Unitiz.
	//------------------------------------------------------------------------------
	Pergunte(oReport:uParam,.F.)
	// Criacao da secao utilizada pelo relatorio
	oSection1:= TRSection():New(oReport,STR0022+' - '+STR0006,{"D12"},/*aOrdem*/) // Movimentos por endereco - Estrutura
	oSection1:SetLineStyle()
	oSection1:SetCharSeparator("")
	TRCell():New(oSection1,"ESTORI"       ,""   ,STR0006+': ',,10,,{|| (cAliasNew)->ESTORI }) // Estrutura
	TRCell():New(oSection1,"CDESEST"      ,""   ,STR0034,,30,,{|| Posicione('DC8',1,xFilial('DC8')+(cAliasNew)->ESTORI,'DC8_DESEST') }) // Descrição:
	
	// Criacao da secao utilizada pelo relatorio
	oSection2:= TRSection():New(oSection1,STR0022+' - '+STR0032,{"D12"},/*aOrdem*/) // Movimentos por endereco - Endereco
	TRCell():New(oSection2,"D12_ENDORI"   ,"D12",STR0023) // End.Origem
	TRCell():New(oSection2,"ESTDES"       ,""   ,STR0024) // Estru.
	TRCell():New(oSection2,"D12_ENDDES"   ,"D12")
	TRCell():New(oSection2,"D12_DOC"      ,"D12")
	TRCell():New(oSection2,"D12_SERIE"    ,"D12")
	TRCell():New(oSection2,"D12_CARGA"    ,"D12")
	TRCell():New(oSection2,"D12_IDUNIT"   ,"D12")
	TRCell():New(oSection2,"D12_LOTECT"   ,"D12")
	TRCell():New(oSection2,"D12_NUMLOT"   ,"D12")
	TRCell():New(oSection2,"D12_PRODUT"   ,"D12",STR0025) // Cod.Produto
	TRCell():New(oSection2,"B1_UM"        ,"SB1",STR0020) // UM:
	TRCell():New(oSection2,"B1_SEGUM"     ,"SB1",STR0020) // UM:
	TRCell():New(oSection2,"B1_DESC"      ,"SB1",STR0026,,30) // Produto
	TRCell():New(oSection2,"D12_QTDMOV"   ,"D12",STR0012) // 1a. U.M.
	TRCell():New(oSection2,"D12_QTDMO2"   ,"D12",STR0013,,,,{||ConvUm((cAliasNew)->D12_PRODUT,(cAliasNew)->D12_QTDMOV,0,2)}) // 2a. U.M.
	TRCell():New(oSection2,"NUMI"         ,"",   STR0029,PesqPict("D12","D12_QTDMOV")) // Unitizador
	TRCell():New(oSection2,"N1UM"         ,"",   STR0012,PesqPict("D12","D12_QTDMOV")) // 1a. U.M.
	TRCell():New(oSection2,"N2UM"         ,"",   STR0013,PesqPict("D12","D12_QTDMOV")) // 2a. U.M.
	TRCell():New(oSection2,"LACUNA1"      ,"",   STR0029,,12,,{||"[__________]"}) // Unitizador
	TRCell():New(oSection2,"LACUNA2"      ,"",   STR0013,,12,,{||"[__________]"}) // 2a. U.M.
	TRCell():New(oSection2,"LACUNA3"      ,"",   STR0012,,12,,{||"[__________]"}) // 1a. U.M.
	
	// Criacao da secao utilizada pelo relatorio                               ³
	oSection3:= TRSection():New(oSection2,STR0022+' - '+STR0033,{"D12"},/*aOrdem*/) // Movimentos por endereco - Recurso Humano
	TRCell():New(oSection3,"SEPARADOR"    ,"",   STR0008,,45,,{||"  _______________________   ___:___   ___:___"}) // Separador :
	TRCell():New(oSection3,"CONFERENTE"   ,"",   STR0009,,44,,{||" _______________________   ___:___   ___:___"}) // Conferente :
	oSection3:SetLineStyle()
	oSection3:SetCharSeparator("")
Return(oReport)
//---------------------------------------------------------
// Impressão do relatório
//---------------------------------------------------------
Static Function ReportPrint(oReport,cAliasNew)
Local oSection1  := oReport:Section(1)
Local oSection2  := oReport:Section(1):Section(1)
Local oSection3  := oReport:Section(1):Section(1):Section(1)
Local oBreak1
Local cCondicao  := ""
Local cChave     := ""
Local cCondWhile := "ESTORI"
Local cValoWhile := ""
Local cVazio     := Space(TamSx3("D12_CARGA")[1])
Local nUMI       := 0
Local n1UM       := 0
Local n2UM       := 0
Local aQtdUni    := {}
Local cCodCFG    := ""
Local cCodCFG1   := ""
Local cPicCFG    := ""
Local cDocD12    := ""
Local cSerieD12  := ""

	cCondicao := "%"
	If mv_par14 == 1
		cCondicao += " AND D12.D12_DOC    >= '" + MV_PAR07 + "' AND D12.D12_DOC    <= '" + MV_PAR08 + "'"
		cCondicao += " AND D12.D12_SERIE  >= '" + MV_PAR09 + "' AND D12.D12_SERIE  <= '" + MV_PAR10 + "'"
	ElseIf mv_par14 == 3
		cCondicao += " AND D12.D12_CARGA  <> '" + cVazio   + "'"
		cCondicao += " AND D12.D12_CARGA  >= '" + MV_PAR07 + "' AND D12.D12_CARGA  <= '" + MV_PAR08 + "'"
		cCondicao += " AND D12.D12_IDUNIT >= '" + MV_PAR09 + "' AND D12.D12_IDUNIT <= '" + MV_PAR10 + "'"
	EndIf
	cCondicao += "%"
	If mv_par14 <= 2
		cChave	 := '%D12.D12_FILIAL, ESTORI, D12.D12_DOC, D12.D12_SERIE, D12.D12_ENDORI, D12.D12_PRODUT, D12.D12_LOCORI%'
	ElseIf mv_par14 == 3
		cChave	 := '%D12.D12_FILIAL, ESTORI, D12.D12_CARGA, D12.D12_IDUNIT, D12.D12_ENDORI, D12.D12_PRODUT, D12.D12_LOCORI%'
	EndIf
	oSection1:BeginQuery()
	BeginSql Alias cAliasNew
	   SELECT D12.D12_FILIAL, D12.D12_LOCORI, D12.D12_ENDORI, D12.D12_DOC,    D12.D12_SERIE,  D12.D12_CARGA,
	          D12.D12_SERVIC, D12.D12_TAREFA, D12.D12_ATIVID, D12.D12_QTDMOV, D12.D12_PRODUT, 
	          D12.D12_LOTECT, D12.D12_NUMLOT, D12.D12_ENDDES, D12.D12_IDUNIT, 
	          SBEORI.BE_ESTFIS AS ESTORI, SBEDES.BE_ESTFIS AS ESTDES
	     FROM %table:D12% D12
	    INNER JOIN %table:SBE% SBEORI
	       ON SBEORI.BE_LOCAL   = D12.D12_LOCORI
	      AND SBEORI.BE_LOCALIZ = D12.D12_ENDORI
	      AND SBEORI.D_E_L_E_T_ = ''
	      AND SBEORI.BE_FILIAL  = %xFilial:SBE%
	    INNER JOIN %table:SBE% SBEDES
	       ON SBEDES.BE_LOCAL   = D12.D12_LOCDES
	      AND SBEDES.BE_LOCALIZ = D12.D12_ENDDES 
	      AND SBEDES.D_E_L_E_T_ = ''
	      AND SBEDES.BE_FILIAL  = %xFilial:SBE%
	    WHERE D12_FILIAL        = %xFilial:D12%
	      AND D12.D12_SERVIC    >= %Exp:MV_PAR01%
	      AND D12.D12_SERVIC    <= %Exp:MV_PAR02%
	      AND D12.D12_TAREFA    >= %Exp:MV_PAR03%
	      AND D12.D12_TAREFA    <= %Exp:MV_PAR04%
	      AND D12.D12_ATIVID    >= %Exp:MV_PAR05%
	      AND D12.D12_ATIVID    <= %Exp:MV_PAR06%
	      AND D12.D12_DATINI    >= %Exp:DtoS(MV_PAR11)%
	      AND D12.D12_DATINI    <= %Exp:DtoS(MV_PAR12)%
	      AND D12.%NotDel%
	      %Exp:cCondicao%
	    ORDER BY %Exp:cChave%
	EndSql
	// Metodo EndQuery ( Classe TRSection )
	// Prepara o relatório para executar o Embedded SQL.
	// ExpA1 : Array com os parametros do tipo Range
	oSection1:EndQuery(/*Array com os parametros do tipo Range*/)

	oBreak1 := TRBreak():New(oSection2,{||(cAliasNew)->(&cCondWhile) },,.F.,,.T.)
	If mv_par13 == 1
		oSection2:Cell("D12_QTDMO2"):Disable()
		oSection2:Cell("B1_SEGUM"):Disable()
		oSection2:Cell("NUMI"):Disable()
		oSection2:Cell("N1UM"):Disable()
		oSection2:Cell("N2UM"):Disable()
		oSection2:Cell("LACUNA1"):Disable()
		oSection2:Cell("LACUNA2"):Disable()
		oSection2:Cell("LACUNA3"):Disable()
	ElseIf mv_par13 == 2
		oSection2:Cell("D12_QTDMOV"):Disable()
		oSection2:Cell("B1_UM"):Disable()
		oSection2:Cell("NUMI"):Disable()
		oSection2:Cell("N1UM"):Disable()
		oSection2:Cell("N2UM"):Disable()
		oSection2:Cell("LACUNA1"):Disable()
		oSection2:Cell("LACUNA2"):Disable()
		oSection2:Cell("LACUNA3"):Disable()
	ElseIf mv_par13 == 3
		oSection2:Cell("D12_QTDMOV"):Disable()
		oSection2:Cell("B1_UM"):Disable()
		oSection2:Cell("D12_QTSEGUM"):Disable()
		oSection2:Cell("B1_SEGUM"):Disable()
		oSection2:Cell("LACUNA1"):Disable()
		oSection2:Cell("LACUNA2"):Disable()
		oSection2:Cell("LACUNA3"):Disable()
	Else
		oSection2:Cell("D12_QTDMOV"):Disable()
		oSection2:Cell("B1_UM"):Disable()
		oSection2:Cell("D12_QTSEGUM"):Disable()
		oSection2:Cell("B1_SEGUM"):Disable()
		oSection2:Cell("NUMI"):Disable()
		oSection2:Cell("N1UM"):Disable()
		oSection2:Cell("N2UM"):Disable()
	EndIf
	oSection2:SetParentQuery()
	oSection3:SetParentQuery()
	oSection1:Init()
	oSection2:Init()
	oSection3:Init()
	While !oReport:Cancel() .And. !(cAliasNew)->(Eof())
		oReport:IncMeter()
		If oReport:Cancel()
			Exit
		EndIf
		//-->
		If mv_par13 == 3
			n1UM := n2UM := nUMI := 0
			nUMI := QtdUni((cAliasNew)->D12_PRODUT, (cAliasNew)->D12_LOCORI, ConvUm((cAliasNew)->D12_PRODUT,(cAliasNew)->D12_QTDMOV,0,2),1)
			If !(QtdComp(nUMI) == QtdComp(int(nUMI)))  // Se a Quantidade de Unitizadores for diferente de um numero inteiro
				n2UM := nUMI - Int(nUMI)
				n2UM := QtdUni((cAliasNew)->D12_PRODUT, (cAliasNew)->D12_LOCORI, n2UM,2)
				If !(QtdComp(n2UM) == int(QtdComp(n2UM)))
					n1UM := n2UM - Int(n2UM)
					n1UM := ConvUm((cAliasNew)->D12_PRODUT,0,n1UM,1)
				Endif
			EndIf
			oSection2:Cell("NUMI"):SetValue(nUMI)
			oSection2:Cell("N1UM"):SetValue(n1UM)
			oSection2:Cell("N2UM"):SetValue(n2UM)
		EndIf
		If mv_par14 == 2
			cDocD12   := (cAliasNew)->D12_DOC
			cSerieD12 := (cAliasNew)->D12_SERIE
			DLR230OrCQ(@cDocD12, @cSerieD12)
			oSection2:Cell("D12_DOC"):SetValue(cDocD12)
			oSection2:Cell("D12_SERIE"):SetValue(cSerieD12)
		EndIf
		// Le picture do endereco Origem
		If SBE->(MsSeek(xFilial('SBE')+(cAliasNew)->D12_LOCORI+(cAliasNew)->D12_ENDORI, .F.))
			If !(cCodCFG==SBE->BE_CODCFG) // Verifica se o codigo mudou
				cCodCFG := SBE->BE_CODCFG
				cPicCFG := DLXPicEnd(SBE->BE_CODCFG)
				oSection2:Cell("D12_ENDORI"):SetPicture(cPicCFG)
			EndIf
		EndIf
		// Le picture do endereco Destino
		If SBE->(MsSeek(xFilial('SBE')+(cAliasNew)->D12_LOCORI+(cAliasNew)->D12_ENDDES, .F.))
			If !(cCodCFG1==SBE->BE_CODCFG) // Verifica se o codigo mudou
				cCodCFG1 := SBE->BE_CODCFG
				cPicCFG  := DLXPicEnd(SBE->BE_CODCFG)
				oSection2:Cell("D12_ENDDES"):SetPicture(cPicCFG)
			EndIf
		EndIf
		If	cValoWhile != (cAliasNew)->(&cCondWhile)
			cValoWhile := (cAliasNew)->(&cCondWhile)
			oSection1:PrintLine()
		EndIf
		oSection2:PrintLine()
		oReport:SkipLine()
		oSection3:PrintLine()
		oReport:ThinLine()
		(cAliasNew)->(dbSkip())
		If	cValoWhile != (cAliasNew)->(&cCondWhile)
			oSection2:Finish()
			oSection2:Init()
			oReport:EndPage()
		EndIf
	EndDo
	oSection1:Finish()
	oSection2:Finish()
	oSection3:Finish()
Return NIL
//-----------------------------------------------------------------
// Calcula quantidade
//-----------------------------------------------------------------
Static Function QTDUNI(cProduto, cLocal, nQuant,cTipo)
Local nRet := nQuant
Local aAreaAnt   := GetArea()
Local aAreaSB5   := SB5->(GetArea())
Local aAreaDC2   := DC2->(GetArea())
Local aAreaDC3   := DC3->(GetArea())
	dbSelectArea('SB5')
	SB5->(dbSetOrder(1))
	DC3->(dbSetOrder(1))
	If MSSeek(xFilial('SB5')+cProduto, .F.) .And. DC3->(MsSeek(xFilial('DC3')+cProduto+cLocal, .F.))
		dbSelectArea('DC2')
		DC2->(dbSetOrder(1))
		If MSSeek(xFilial('DC2')+DC3->DC3_CODNOR, .F.)
			if cTipo == 1
				nRet := (nRet) / (DC2_LASTRO*DC2_CAMADA)
			ElseIf cTipo == 2
				nRet := (nRet) * (DC2_LASTRO*DC2_CAMADA)
			Endif
		EndIf
	EndIf	
	RestArea(aAreaDC3)
	RestArea(aAreaDC2)
	RestArea(aAreaSB5)
	RestArea(aAreaAnt)
Return nRet
//--------------------------------------------------------------------
// Carrega dados qualidade
//--------------------------------------------------------------------
Static Function DLR230OrCQ(cDoc, cSerie)
Local aAreaAnt   := GetArea()
	dbSelectArea('SD7')
	dbSetorder(1)
	If MsSeek(xFilial('SD7')+cDoc, .F.)
		cDoc   := SD7->D7_DOC
		cSerie := SD7->D7_SERIE
	EndIf
	RestArea(aAreaAnt)
Return Nil
//-----------------------------------------------------------------------------
// AjustaSX1
//-----------------------------------------------------------------------------
Static Function AjustaSX1()
Local cPerg      := 'DLR230'
Local nTam       := TamSx3("D12_DOC")[1]
Local nTamSX1    := Len(SX1->X1_GRUPO)
Local aHelpPor01 := {'Servico de Reabastecimento Inicial a ser', 'considerado na impressao.               '}
Local aHelpEsp01 := {'Servicio de Reabastecimiento Inicial que', 'se debe considerar en la impresion.     '}
Local aHelpEng01 := {'Initial replenishment service to be     ', 'considered when printing.               '}
Local aHelpPor02 := {'Servico de Reabastecimento Final a ser  ', 'considerado na impressao.               '}
Local aHelpEsp02 := {'Servicio de Reabastecimiento Final que  ', 'se debe considerar en la impresion.     '}
Local aHelpEng02 := {'Final replenishment service to be       ', 'considered when printing.               '}
Local aHelpPor03 := {'Tarefa Inicial do Servico de            ', 'Reabastecimento a ser considerado       ', 'na impressao.   '}
Local aHelpEsp03 := {'Tarea Inicial del Servicio de           ', 'Reabastecimiento que se debe considerar ', 'en la impresion.'}
Local aHelpEng03 := {'Initial task of replenishment           ', 'service to be considered                ', 'when printing.  '}
Local aHelpPor04 := {'Tarefa Final do Servico de              ', 'Reabastecimento a ser considerado       ', ' na impressao.  '}
Local aHelpEsp04 := {'Tarea Final del Servicio de             ', 'Reabastecimiento que se debe considerar ', 'en la impresion.'}
Local aHelpEng04 := {'Final task of replenishment service     ', 'to be considered when printing.         '}
Local aHelpPor05 := {'Atividade Inicial da Tarefa a ser       ', 'considerada na impressao.               '}
Local aHelpEsp05 := {'Actividad Inicial de la Tarea que       ', 'se debe considerar en la impresion.     '}
Local aHelpEng05 := {'Initial activity of the task to be      ', 'considered when printing.               '}
Local aHelpPor06 := {'Atividade Final da Tarefa a ser         ', 'considerada na impressao.               '}
Local aHelpEsp06 := {'Actividad Final de la tarea que         ', 'se debe considerar en la impresion.     '}
Local aHelpEng06 := {'Final activity of the task to be        ', 'considered when printing.               '}
Local aHelpPor07 := {'Documento Inicial a ser considerado na  ', 'Filtragem dos                           ', 'Servicos/Tarefas/Atividades'}
Local aHelpEsp07 := {'Documento Inicial que se considerara en ', 'la Filtracion de los                    ', 'Servicios/Tareas/Actividades'}
Local aHelpEng07 := {'Initial Document to be considered in the', 'Filtering of the                        ', 'Services/Tasks/Activities'}
Local aHelpPor08 := {'Documento Final a ser considerado na    ', 'Filtragem dos                           ', 'Servicos/Tarefas/Atividades'}
Local aHelpEsp08 := {'Documento Final que se considerara en la', 'Filtracion de los                       ', 'Servicios/Tareas/Actividades'}
Local aHelpEng08 := {'Final Document to be considered in the  ', 'Filtering of the                        ', 'Services/Tasks/Activities'}
Local aHelpPor09 := {'Serie Inicial a ser considerada na      ', 'Filtragem dos                           ', 'Servicos/Tarefas/Atividades'}
Local aHelpEsp09 := {'Serie Inicial que se considerara en la  ', 'filtracion de los                       ', 'Servicios/Tareas/Actividades'}
Local aHelpEng09 := {'Initial Series to be considered in the  ', 'Filtering of the                        ', 'Services/Tasks/Activities'}
Local aHelpPor10 := {'Serie Final a ser considerada na        ', 'Filtragem dos                           ', 'Servicos/Tarefas/Atividades'}
Local aHelpEsp10 := {'Serie Final que se considerara en la    ', 'Filtracion de los                       ', 'Servicios/Tareas/Actividades'}
Local aHelpEng10 := {'Final Series to be considered in the    ', 'Filtering of the                        ', 'Services/Tasks/Activities'}
Local aHelpPor11 := {'Data Inicial a ser considerada na       ', 'Filtragem dos                           ', 'Servicos/Tarefas/Atividades'}
Local aHelpEsp11 := {'Fecha Inicial que se considerara en la  ', 'Filtracion de los                       ', 'Servicios/Tareas/Actividades'}
Local aHelpEng11 := {'Initial Date to be considered in the    ', 'Filtering of the                        ', 'Services/Tasks/Activities'}
Local aHelpPor12 := {'Data Final a ser considerada na         ', 'Filtragem dos                           ', 'Servicos/Tarefas/Atividades'}
Local aHelpEsp12 := {'Fecha Final que se considerara en la    ', 'Filtracion de los                       ', 'Servicios/Tareas/Actividades'}
Local aHelpEng12 := {'Final Date to be considered in the      ', 'Filtering of the                        ', 'Services/Tasks/Activities'}
Local aHelpPor13 := {'Especifica se as Quantidades deverao ser', 'impressas na 1aUM, 2aUM, na U.M.I ou se ', 'nao devera ser impressa'}
Local aHelpEsp13 := {'Especifica si las cantidades deberan ser', 'impresas en la  1aUM, 2aUM, en la  U.M.I ','o si no', 'deberan imprimirse.'}
Local aHelpEng13 := {'Specifies if the quantities must be     ', 'printed in the 1st UM, 2nd UM, in the UMI ','or if it must be printed.'}
Local aHelpPor14 := {'Considerar como Doc/Ser. o Doc/Ser. do  ', 'WMS, o Doc/Ser. originais da mov. CQ ou ',  'Carga/Unitizador do OMS.'}
Local aHelpEsp14 := {'Considerar como Doc/Ser el Doc/Ser      ', 'de WMS, o Doc/Ser originales de mov. CQ o', 'Carga/Unitizador de OMS.'}
Local aHelpEng14 := {'Consider as Doc/Ser or Doc/Ser of WMS,  ', 'or Doc/Ser. original of the mov. CQ ',      'or Load/Unitizer of OMS.'}
	// Verifica se a pergunta 13 esta atualizada - Se nao estiver, apaga todas as perguntas...
	If	SX1->(MsSeek(PADR(cPerg,nTamSX1)+'13', .F.)) .And. (AllTrim(SX1->X1_DEF04)<>'Nao Imprime')
		If	SX1->(MsSeek(PADR(cPerg,nTamSX1)+'07', .F.))
			Do While !SX1->(Eof()) .And. PADR(cPerg,nTamSX1) == SX1->X1_GRUPO
				Reclock('SX1', .F.)
				dbDelete()
				MsUnlock()
				SX1->(dbSkip())
			EndDo
		EndIf
		// Atualizar parametros
		PutSx1(cPerg, '07', 'Documento De       ?', '¿De Documento ?               ', 'From Document ?               ', 'mv_ch7', 'C', nTam, 0, 2, 'G','','','','', 'mv_par07', '',            '',            '',            ''          , '',               '',                '',                '',              '',              '',              '',            '',           '',           '','','', aHelpPor07, aHelpEng07, aHelpEsp07)
		PutSx1(cPerg, '08', 'Documento Ate      ?', '¿A Documento ?                ', 'To Document ?                 ', 'mv_ch8', 'C', nTam, 0, 2, 'G','','','','', 'mv_par08', '',            '',            '',            'zzzzzz'    , '',               '',                '',                '',              '',              '',              '',            '',           '',           '','','', aHelpPor08, aHelpEng08, aHelpEsp08)
		PutSx1(cPerg, '09', 'Serie De           ?', '¿De Serie ?                   ', 'From Series ?                 ', 'mv_ch9', 'C', 3,    0, 2, 'G','','','','', 'mv_par09', '',            '',            '',            ''          , '',               '',                '',                '',              '',              '',              '',            '',           '',           '','','', aHelpPor09, aHelpEng09, aHelpEsp09)
		PutSx1(cPerg, '10', 'Serie Ate          ?', '¿A Serie ?                    ', 'To Series ?                   ', 'mv_cha', 'C', 3,    0, 2, 'G','','','','', 'mv_par10', '',            '',            '',            'zzz'       , '',               '',                '',                '',              '',              '',              '',            '',           '',           '','','', aHelpPor10, aHelpEng10, aHelpEsp10)
		PutSx1(cPerg, '11', 'Data De            ?', '¿De Fecha ?                   ', 'From Date ?                   ', 'mv_chb', 'D', 8,    0, 2, 'G','','','','', 'mv_par11', '',            '',            '',            ''          , '',               '',                '',                '',              '',              '',              '',            '',           '',           '','','', aHelpPor11, aHelpEng11, aHelpEsp11)
		PutSx1(cPerg, '12', 'Data Ate           ?', '¿A Fecha ?                    ', 'To Date ?                     ', 'mv_chc', 'D', 8,    0, 2, 'G','','','','', 'mv_par12', '',            '',            '',            "'31/12/49'", '',               '',                '',                '',              '',              '',              '',            '',           '',           '','','', aHelpPor12, aHelpEng12, aHelpEsp12)
		PutSx1(cPerg, '13', 'Quantidade         ?', '¿Cantidad ?                   ', 'Quantity ?                    ', 'mv_chd', 'N', 1,    0, 1, 'C','','','','', 'mv_par13', '1a.UM',       '1a.UM',       '1st MU',      ''          , '2a.UM',          '2a.U.M.',         '2nd MU',          'U.M.I.',        'U.M.I.',        'U.M.I.',        'Nao Imprime', 'No Imprime', 'Dont Print', '','','', aHelpPor13, aHelpEng13, aHelpEsp13)
		PutSx1(cPerg, '14', 'Tipo de Documento  ?', '¿Tipo de Documento ?          ', 'Document type ?               ', 'mv_che', 'N', 1,    0, 1, 'C','','','','', 'mv_par14', 'Doc/Ser WMS', 'Doc/Ser WMS', 'Doc/Ser WMS', ''          , 'Doc/Ser Ori. CQ','Doc/Ser Ori. CC', 'Ori Doc/Ser CQ ', 'Carga/Unitiz.', 'Carga/Unitiz.', 'Carga/Unitiz.', '',            '',           '',           '','','', aHelpPor14, aHelpEng14, aHelpEsp14)
	EndIf
	// Atualizar Help
	PutSX1Help("P."+cPerg+"01.",aHelpPor01,aHelpEng01,aHelpEsp01)
	PutSX1Help("P."+cPerg+"02.",aHelpPor02,aHelpEng02,aHelpEsp02)
	PutSX1Help("P."+cPerg+"03.",aHelpPor03,aHelpEng03,aHelpEsp03)
	PutSX1Help("P."+cPerg+"04.",aHelpPor04,aHelpEng04,aHelpEsp04)
	PutSX1Help("P."+cPerg+"05.",aHelpPor05,aHelpEng05,aHelpEsp05)
	PutSX1Help("P."+cPerg+"06.",aHelpPor06,aHelpEng06,aHelpEsp06)
	PutSX1Help("P."+cPerg+"07.",aHelpPor07,aHelpEng07,aHelpEsp07)
	PutSX1Help("P."+cPerg+"08.",aHelpPor08,aHelpEng08,aHelpEsp08)
	PutSX1Help("P."+cPerg+"09.",aHelpPor09,aHelpEng09,aHelpEsp09)
	PutSX1Help("P."+cPerg+"10.",aHelpPor10,aHelpEng10,aHelpEsp10)
	PutSX1Help("P."+cPerg+"11.",aHelpPor11,aHelpEng11,aHelpEsp11)
	PutSX1Help("P."+cPerg+"12.",aHelpPor12,aHelpEng12,aHelpEsp12)
	PutSX1Help("P."+cPerg+"13.",aHelpPor13,aHelpEng13,aHelpEsp13)
	PutSX1Help("P."+cPerg+"14.",aHelpPor14,aHelpEng14,aHelpEsp14)
	// Verifica se a pergunta 07 esta atualizada
	If	SX1->(MsSeek(cPerg+'07', .F.) .And. X1_TAMANHO <> nTam)
		Reclock('SX1', .F.)
		SX1->X1_TAMANHO := nTam
		MsUnlock()
	EndIf
	// Verifica se a pergunta 08 esta atualizada
	If	SX1->(MsSeek(cPerg+'08', .F.) .And. X1_TAMANHO <> nTam)
		Reclock('SX1', .F.)
		SX1->X1_TAMANHO := nTam
		MsUnlock()
	EndIf
Return NIL

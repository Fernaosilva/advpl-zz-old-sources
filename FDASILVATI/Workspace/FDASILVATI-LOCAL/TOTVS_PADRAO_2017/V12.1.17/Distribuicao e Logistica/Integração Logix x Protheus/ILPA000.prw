#INCLUDE "PROTHEUS.CH"
#INCLUDE "ILPA000.CH"

Function ILPA000()
Local oDlg := Nil
Local dDataDe := ctod("")
Local dDataAte := date()
Local oProcess := MsNewProcess():New( { |lCancel| Processar(oProcess,@lCancel,dDataDe,dDataAte,cDirArq) }, STR0007, STR0008 + "...", .T. ) // "Extração de Dados" ## "Aguarde iniciar o processamento"
Local cDirArq := SuperGetMv("MV_WMSDOC",.F.,"\spool\logix\")

	DEFINE MSDIALOG oDlg FROM  100,4 TO 287,520 TITLE OemToAnsi(STR0001) PIXEL // "Extração de dados Integração Logix x Protheus"

	@ 009,010 SAY OemToAnsi(STR0002 + CRLF + STR0003) SIZE 240, 54 OF oDlg PIXEL // "A extração dos dados irá considerar o período informado para rastrear os documentos de entrada, de cobertura, pedidos de venda e notas fiscais integradas com o Protheus. Os arquivos serão gerados no diretório do parâmetro MV_WMSDOC. Para posterior comparação das informações e validação da integridade dos ambientes Logix e Protheus, deverá executar o relatório XYZ no Logix."

	@ 005,004 TO 91,255 LABEL "" OF oDlg PIXEL

	@ 060,010 SAY OemToAnsi(STR0004) SIZE 39, 8 OF oDlg PIXEL // "Data Inicial:"
	@ 060,084 SAY OemToAnsi(STR0005) SIZE 39, 8 OF oDlg PIXEL // "Data Final:"
	@ 076,010 SAY OemToAnsi(STR0006) SIZE 39, 8 OF oDlg PIXEL // "Diretório:"

	@ 060,040 MSGET dDataDe  SIZE 39,09 VALID !Empty(dDataDe)  OF oDlg PIXEL
	@ 060,113 MSGET dDataAte SIZE 39,09 VALID !Empty(dDataAte) OF oDlg PIXEL
	@ 076,040 MSGET cDirArq  SIZE 97,09 WHEN .F. OF oDlg PIXEL

	DEFINE SBUTTON FROM 076, 197 TYPE 1 ACTION (oProcess:Activate(), oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 076, 224 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg

	ACTIVATE MSDIALOG oDlg Center
Return

Static Function Processar(oProcess,lCancel,dDataDe,dDataAte,cDirArq)
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasQry  := ""
Local cAliasQry2 := ""
Local cAliasQry3 := ""
Local cNumSeq    := ""
Local cDataDe    := StrZero(Day(dDataDe),2)+StrZero(Month(dDataDe),2)+Str(Year(dDataDe),4)
Local cDataAte   := StrZero(Day(dDataAte),2)+StrZero(Month(dDataAte),2)+Str(Year(dDataAte),4)
Local nReg       := 0
Local nTotReg    := 0
Local nInputDoc  := 0
Local nCoverDoc  := 0
Local nSalesOrd  := 0

	oProcess:SetRegua1(3)

	If !Arquivos(@nInputDoc,@nCoverDoc,@nSalesOrd,cDataDe,cDataAte,cDirArq)
		lRet := .F.
	EndIf

	If lRet
		oProcess:IncRegua1(STR0009) // "Processando Documentos"

		cQuery := "SELECT SD1.D1_DOC,"
		cQuery +=       " SD1.D1_SERIE,"
		cQuery +=       " SD1.D1_FORNECE,"
		cQuery +=       " SD1.D1_LOJA,"
		cQuery +=       " SD1.D1_COD,"
		cQuery +=       " SD1.D1_ITEM,"
		cQuery +=       " SD1.D1_UM,"
		cQuery +=       " SD1.D1_QUANT,"
		cQuery +=       " SD1.D1_VUNIT,"
		cQuery +=       " SD1.D1_TOTAL,"
		cQuery +=       " SD1.D1_NUMSEQ,"
		cQuery +=       " SD1.D1_NFORI,"
		cQuery +=       " SD1.D1_SERIORI,"
		cQuery +=       " SD1.D1_ITEMORI,"
		cQuery +=       " SD1.D1_IDENTB6"
		cQuery +=  " FROM "+RetSqlName("SD1")+" SD1"
		cQuery += " INNER JOIN "+RetSqlName("SF1")+" SF1"
		cQuery +=    " ON SF1.F1_FILIAL  = '"+xFilial("SF1")+"'"
		cQuery +=   " AND SF1.F1_DOC     = SD1.D1_DOC"
		cQuery +=   " AND SF1.F1_SERIE   = SD1.D1_SERIE"
		cQuery +=   " AND SF1.F1_FORNECE = SD1.D1_FORNECE"
		cQuery +=   " AND SF1.F1_LOJA    = SD1.D1_LOJA"
		cQuery +=   " AND SF1.F1_ORIGEM  = 'MSGEAI'"
		cQuery +=   " AND SF1.D_E_L_E_T_ = ' '"
		cQuery += " WHERE SD1.D1_FILIAL  = '"+xFilial("SD1")+"'"
		cQuery +=   " AND SD1.D1_EMISSAO >= '"+DTOS(dDataDe)+"'"
		cQuery +=   " AND SD1.D1_EMISSAO <= '"+DTOS(dDataAte)+"'"
		cQuery +=   " AND SD1.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .T., .T. )
		TCSetField(cAliasQry,"D1_QUANT","N",TamSx3("D1_QUANT")[1],TamSx3("D1_QUANT")[2])
		TCSetField(cAliasQry,"D1_VUNIT","N",TamSx3("D1_VUNIT")[1],TamSx3("D1_VUNIT")[2])
		TCSetField(cAliasQry,"D1_TOTAL","N",TamSx3("D1_TOTAL")[1],TamSx3("D1_TOTAL")[2])

		(cAliasQry)->(dbEval({|| nTotReg++ }))
		oProcess:SetRegua2(nTotReg)

		(cAliasQry)->(dbGoTop())
		Do While (cAliasQry)->(!Eof())
			If lCancel
				If MsgYesNo(STR0010) //"Confirmar cancelamento da extração, o arquivo ficará incompleto."
					Exit
				Else
					lCancel := .F.
				EndIf
			EndIf
			nReg++
			oProcess:IncRegua2(cValtoChar(nReg)+"/"+cValtoChar(nTotReg))

			// Atualiza barra de processmento durante a metade dos documentos encontrados
			If nReg == Int(nTotReg / 2)
				oProcess:IncRegua1(STR0009) // "Processando Documentos"
			EndIf

			cNumSeq := Space(TamSx3("D1_NUMSEQ")[1])
			// Verifica se o documento do SD1 é um documento de cobertura para gravar o arquivo coveragedocument
			cQuery := "SELECT SDH.DH_TPMOV"
			cQuery +=  " FROM "+RetSqlName("SDH")+" SDH"
			cQuery += " WHERE SDH.DH_FILIAL  = '"+xFilial("SDH")+"'"
			cQuery +=   " AND SDH.DH_IDENTNF = '"+(cAliasQry)->D1_NUMSEQ+"'"
			cQuery +=   " AND SDH.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasQry2 := GetNextAlias()
			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry2, .T., .T. )
			If (cAliasQry2)->(!Eof())
				If (cAliasQry2)->DH_TPMOV == "1" // Origem
					// Busca os documentos de cobertura que o regularizam
					cQuery := "SELECT SD1.D1_NUMSEQ"
					cQuery +=  " FROM "+RetSqlName("SDH")+" SDH,"
					cQuery +=           RetSqlName("SD1")+" SD1"
					cQuery += " WHERE SDH.DH_FILIAL  = '"+xFilial("SDH")+"'"
					cQuery +=   " AND SDH.DH_IDENTNF = '"+(cAliasQry)->D1_NUMSEQ+"'"
					cQuery +=   " AND SDH.DH_TPMOV   = '1'"
					cQuery +=   " AND SDH.D_E_L_E_T_ = ' '"
					cQuery +=   " AND SD1.D1_FILIAL  = '"+xFilial("SD1")+"'"
					cQuery +=   " AND SD1.D1_DOC     = SDH.DH_DOC"
					cQuery +=   " AND SD1.D1_SERIE   = SDH.DH_SERIE"
					cQuery +=   " AND SD1.D1_FORNECE = SDH.DH_CLIENTE"
					cQuery +=   " AND SD1.D1_LOJA    = SDH.DH_LOJACLI"
					cQuery +=   " AND SD1.D1_NFORI   = '"+(cAliasQry)->D1_DOC+"'"
					cQuery +=   " AND SD1.D1_SERIORI = '"+(cAliasQry)->D1_SERIE+"'"
					cQuery +=   " AND SD1.D1_ITEMORI = '"+(cAliasQry)->D1_ITEM+"'"
					cQuery +=   " AND SD1.D_E_L_E_T_ = ' '"
					cQuery += " GROUP BY SD1.D1_NUMSEQ"
					cQuery := ChangeQuery(cQuery)
					cAliasQry3 := GetNextAlias()
					dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry3, .T., .T. )
					TCSetField(cAliasQry3,"D1_QUANT","N",TamSx3("D1_QUANT")[1],TamSx3("D1_QUANT")[2])
					Do While (cAliasQry3)->(!Eof())
						cNumSeq := (cAliasQry3)->D1_NUMSEQ
						// Gravação inputdocument
						FWrite(nInputDoc, cEmpAnt+"/"+cFilAnt+"|"+cDataDe+"|"+cDataAte+"|") //empresa/filial|data_inicial|data_final|
						FWrite(nInputDoc, (cAliasQry)->(D1_DOC+"|"+D1_SERIE+"|"+D1_FORNECE+D1_LOJA+"|"+D1_COD+"|"+D1_ITEM+"|"+D1_UM+"|"+StrTran(Transform(D1_QUANT,PesqPict("SD1","D1_QUANT")),".","")+"|"+StrTran(Transform(D1_VUNIT,PesqPict("SD1","D1_VUNIT")),".","")+"|"+StrTran(Transform(D1_TOTAL,PesqPict("SD1","D1_TOTAL")),".","")+"|"+cNumSeq+"|"+D1_IDENTB6+"|" + CRLF) )
						(cAliasQry3)->(dbSkip())
					EndDo
					(cAliasQry3)->(dbCloseArea())
				ElseIf (cAliasQry2)->DH_TPMOV == "2"
					// Gravação coveragedocument
					FWrite(nCoverDoc, cEmpAnt+"/"+cFilAnt+"|"+cDataDe+"|"+cDataAte+"|") //empresa/filial|data_inicial|data_final|
					FWrite(nCoverDoc, (cAliasQry)->(D1_DOC+"|"+D1_SERIE+"|"+D1_FORNECE+D1_LOJA+"|"+D1_COD+"|"+D1_ITEM+"|"+D1_UM+"|"+StrTran(Transform(D1_QUANT,PesqPict("SD1","D1_QUANT")),".","")+"|"+StrTran(Transform(D1_VUNIT,PesqPict("SD1","D1_VUNIT")),".","")+"|"+StrTran(Transform(D1_TOTAL,PesqPict("SD1","D1_TOTAL")),".","")+"|"+D1_NUMSEQ+"|"+D1_IDENTB6+"|" + CRLF) )
				EndIf
				(cAliasQry2)->(dbSkip())
			Else
				// Gravação inputdocument
				FWrite(nInputDoc, cEmpAnt+"/"+cFilAnt+"|"+cDataDe+"|"+cDataAte+"|") //empresa/filial|data_inicial|data_final|
				FWrite(nInputDoc, (cAliasQry)->(D1_DOC+"|"+D1_SERIE+"|"+D1_FORNECE+D1_LOJA+"|"+D1_COD+"|"+D1_ITEM+"|"+D1_UM+"|"+StrTran(Transform(D1_QUANT,PesqPict("SD1","D1_QUANT")),".","")+"|"+StrTran(Transform(D1_VUNIT,PesqPict("SD1","D1_VUNIT")),".","")+"|"+StrTran(Transform(D1_TOTAL,PesqPict("SD1","D1_TOTAL")),".","")+"|"+cNumSeq+"|"+D1_IDENTB6+"|" + CRLF) )
			EndIf
			(cAliasQry2)->(dbCloseArea())

			// Busca somente se existe o saldo de terceiros que algum pedido consumiu
			If !Empty((cAliasQry)->D1_IDENTB6)
				// Busca os pedidos de venda (salesorder) vinculados ao documento de entrada inputdocument/coveragedocument
				cQuery := "SELECT SC6.C6_NUM,"
				cQuery +=       " SC6.C6_CLI,"
				cQuery +=       " SC6.C6_LOJA,"
				cQuery +=       " SC6.C6_ITEM,"
				cQuery +=       " SC6.C6_PRODUTO,"
				cQuery +=       " SC6.C6_UM,"
				cQuery +=       " SC6.C6_QTDVEN,"
				cQuery +=       " SC6.C6_PRCVEN,"
				cQuery +=       " SC6.C6_VALOR,"
				cQuery +=       " SC6.C6_IDENTB6,"
				cQuery +=       " CASE WHEN (SC6.C6_QTDVEN = SC6.C6_QTDENT) THEN '1' ELSE '0' END FATURADA" // Indica que o item foi faturado quando a quantidade for totalmente entregue
				cQuery +=  " FROM "+RetSqlName("SC6")+" SC6"
				cQuery += " WHERE SC6.C6_FILIAL  = '"+xFilial("SC6")+"'"
				cQuery +=   " AND SC6.C6_IDENTB6 = '"+(cAliasQry)->D1_IDENTB6+"'"
				cQuery +=   " AND SC6.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasQry2 := GetNextAlias()
				dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry2, .T., .T. )
				TCSetField(cAliasQry2,"C6_QTDVEN","N",TamSx3("C6_QTDVEN")[1],TamSx3("C6_QTDVEN")[2])
				TCSetField(cAliasQry2,"C6_PRCVEN","N",TamSx3("C6_PRCVEN")[1],TamSx3("C6_PRCVEN")[2])
				TCSetField(cAliasQry2,"C6_VALOR","N",TamSx3("C6_VALOR")[1],TamSx3("C6_VALOR")[2])
				TCSetField(cAliasQry2,"FATURADA","C",1,0)
				Do While (cAliasQry2)->(!Eof())
					// salesorder
					FWrite(nSalesOrd, cEmpAnt+"/"+cFilAnt+"|"+cDataDe+"|"+cDataAte+"|") //empresa/filial|data_inicial|data_final|
					FWrite(nSalesOrd, (cAliasQry2)->(C6_NUM+"|"+C6_CLI+C6_LOJA+"|"+C6_PRODUTO+"|"+C6_ITEM+"|"+C6_UM+"|"+StrTran(Transform(C6_QTDVEN,PesqPict("SC6","C6_QTDVEN")),".","")+"|"+StrTran(Transform(C6_PRCVEN,PesqPict("SC6","C6_PRCVEN")),".","")+"|"+StrTran(Transform(C6_VALOR,PesqPict("SC6","C6_VALOR")),".","")+"|"+C6_IDENTB6+"|"+FATURADA+"|" + CRLF) )
					(cAliasQry2)->(dbSkip())
				EndDo
				(cAliasQry2)->(dbCloseArea())
			EndIf
			(cAliasQry)->(dbSkip())
		EndDo
		(cAliasQry)->(dbCloseArea())

		oProcess:IncRegua1(STR0009) // "Processando Documentos"

		FClose(nSalesOrd)
		FClose(nCoverDoc)
		FClose(nInputDoc)
	EndIf

	If !lRet .Or. lCancel
		MsgAlert(STR0011) // "Extração Cancelada!"
	Else
		MsgInfo(STR0012) // "Extração Concluída."
	EndIf

RestArea(aAreaAnt)
Return

Static Function Arquivos(nInputDoc,nCoverDoc,nSalesOrd,cDataDe,cDataAte,cDirArq)
Local cInputDoc := "inputdocument_"+cDataDe+"_"+cDataAte+".txt"
Local cCoverDoc := "coveragedocument_"+cDataDe+"_"+cDataAte+".txt"
Local cSalesOrd := "salesorder_"+cDataDe+"_"+cDataAte+".txt"

	If SubStr(cDirArq,Len(cDirArq),1) != "\" .And. SubStr(cDirArq,Len(cDirArq),1) != "/"
		cDirArq += "\"
	EndIf

	// Verifica existencia do diretório
	If !ExistDir(cDirArq)
		MsgStop(STR0013+cDirArq) // "Não foi encontrado o diretório: "
		Return .F.
	EndIf
	// Verificar se os arquivos já existem no diretório com o mesmo período de extração
	If File(cDirArq+cInputDoc)
		If FErase(cDirArq+cInputDoc) == -1
			MsgStop(STR0014+"(FError: "+STR(FError(),4)+")") // "Falha na exclusão do arquivo inputdocument"
			Return .F.
		EndIf
	EndIf
	If File(cDirArq+cCoverDoc)
		If FErase(cDirArq+cCoverDoc) == -1
			MsgStop(STR0015+"(FError: "+STR(FError(),4)+")") // "Falha na exclusão do arquivo coveragedocument"
			Return .F.
		EndIf
	EndIf
	If File(cDirArq+cSalesOrd)
		If FErase(cDirArq+cSalesOrd) == -1
			MsgStop(STR0016+"(FError: "+STR(FError(),4)+")") // "Falha na exclusão do arquivo salesorder"
			Return .F.
		EndIf
	EndIf

	// Criação do arquivo InputDocument
	nInputDoc := FCreate(cDirArq+cInputDoc)
	// Criação do arquivo CoverageDocument
	nCoverDoc := FCreate(cDirArq+cCoverDoc)
	// Criação do arquivo SalesOrder
	nSalesOrd := FCreate(cDirArq+cSalesOrd)

Return .T.

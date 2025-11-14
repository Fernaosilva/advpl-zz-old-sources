#include "protheus.ch" 
#include "apvt100.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ CBMT100AGR  ³ Autor ³ Anderson Rodrigues  ³ Data ³ 22/04/02   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³  Realiza o enderecamento automatico p/ o CQ na classificacao  ³±±
±±³          ³  da Nota									                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAACD                                                    	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/       
Function CBMT100AGR()
Local aCB0	:= {}
Local aSD1	:= {}
Local aSD7	:= {}
Local aQEK	:= {}
#IFDEF TOP
	Local cAlias:= ""
	Local cQuery:= ""
#ENDIF
Private lMsErroAuto := .f.
Private lMsHelpAuto := .t.

If !SuperGetMV("MV_CBPE009",.F.,.F.)
	Return .t.
EndIf       

If l103Class .And. (SD1->D1_LOCAL == SuperGetMv("MV_CQ",.F.)) 
	CBNFEDistAut(SD1->D1_COD,SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_FORNECE,SD1->D1_LOJA)
EndIf		

If (SA2->A2_IMPIP == "4") .Or. (SA2->A2_IMPIP $ "03 " .And. SuperGetMv("MV_IMPIP",.F.,"3") == "4" )
	If Inclui .or. Altera
		ACDI10NF(SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,.T.,(__cInternet == "AUTOMATICO"))
		SD1->(dbSeek(xFilial("SF1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
		While SD1->(!EOF() .and. D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA ==  ;
			xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
			If SD1->D1_LOCAL == SuperGetMv("MV_CQ",.F.)
				CBNFEDistAut(SD1->D1_COD,SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_FORNECE,SD1->D1_LOJA)
			EndIf 
			SD1->(dbSkip())
		EndDo
	EndIf
ElseIf UsaCB0("01") .And. (Inclui .or. Altera) .And. SuperGetMv("MV_IMPIP",.F.,"3") == "2"

	If CB0->(FieldPos("CB0_ITNFE")) <= 0 .And. !FindFunction("CBAtuLote")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para atender a clientes que trabalham com código interno e        ³
		//³geram suas etiquetas a partir da Pre-Nota e possuem controle      ³
		//³de Rastreabilidade, foi incluida o tratamento abaixo para         ³
		//³alimentar os campos de rastreabilidade preenchidos automaticamente³
		//³na NF                                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCB0 := CB0->(GetArea())
		aSD1 := SD1->(GetArea())
	
		CB0->(DbSetOrder(6))
	
		SD1->(dbSeek(xFilial("SF1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)	)
		While SD1->(!EOF() .and. D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA ==  ;
				xFilial('SD1')+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
	
			CB0->( DbSeek(xFilial("CB0")+SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD)) )
			While CB0->(! Eof() .and. xFilial("CB0")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_COD ==;
				CB0_FILIAL+CB0_NFENT+CB0_SERIEE+CB0_FORNEC+CB0_LOJAFO+CB0_CODPRO)
				RecLock("CB0",.F.)
				If	Rastro(SD1->D1_COD)
					CB0->CB0_LOTE  := SD1->D1_LOTECTL
					CB0->CB0_SLOTE := SD1->D1_NUMLOTE
					CB0->CB0_DTVLD := SD1->D1_DTVALID
				EndIf
				CB0->CB0_LOCAL := SD1->D1_LOCAL
				CB0->(MsUnLock())
				CB0->(DbSkip())
			Enddo
			SD1->(dbSkip())
		EndDo
	
		CB0->(RestArea(aCB0))
		SD1->(RestArea(aSD1))
	EndIf
EndIf

If UsaCB0("01") .And. (Inclui .or. Altera)
	aCB0 := CB0->(GetArea())
	aQEK := QEK->(GetArea())
	aSD7 := SD7->(GetArea())

	#IFDEF TOP
		If TcSrvType() != "AS/400"
			cAlias := GetNextAlias()
		
			cQuery := "SELECT D7_DOC,D7_SERIE,D7_FORNECE,D7_LOJA,D7_PRODUTO,D7_LOCDEST "
			cQuery += "FROM "+RetSqlName("SD7")+" SD7, "+RetSqlName("QEK")+" QEK "
			cQuery += "WHERE SD7.D7_FILIAL = QEK.QEK_FILIAL "
			cQuery += "AND D7_DOC||D7_SERIE||D7_FORNECE||D7_LOJA||D7_PRODUTO = QEK_NTFISC||QEK_SERINF||QEK_FORNEC||QEK_LOJFOR||QEK_PRODUT "
			cQuery += "AND QEK.QEK_VERIFI = 2 "
			cQuery += "AND SD7.D7_TIPO = 1 "
			cQuery += "AND SD7.D7_FILIAL = '"+xFilial("SD7")+"' "
			cQuery += "AND SD7.D7_DOC = '"+SF1->F1_DOC+"' "
			cQuery += "AND SD7.D7_SERIE = '"+SF1->F1_SERIE+"' "
			cQuery += "AND SD7.D_E_L_E_T_ <> '*' "
			cQuery += "AND QEK.D_E_L_E_T_ <> '*' "
			
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)

			CB0->(DbSetOrder(6))	// CB0_FILIAL+CB0_NFENT+CB0_SERIEE+CB0_FORNEC+CB0_LOJAFO+CB0_CODPRO
			
			While (cAlias)->(!Eof())
				If Localiza((cAlias)->D7_PRODUTO)
					CB0->(MsSeek(xFilial("CB0")+(cAlias)->(D7_DOC+D7_SERIE+D7_FORNECE+D7_LOJA+D7_PRODUTO)))
					While CB0->(!Eof()) .And. ;
						xFilial("CB0")+(cAlias)->D7_DOC+(cAlias)->D7_SERIE+(cAlias)->D7_FORNECE+(cAlias)->D7_LOJA+(cAlias)->D7_PRODUTO ==;
						CB0->CB0_FILIAL+CB0->CB0_NFENT+CB0->CB0_SERIEE+CB0->CB0_FORNEC+CB0->CB0_LOJAFO+CB0->CB0_CODPRO

						RecLock("CB0",.F.)
						CB0->CB0_LOCAL	= (cAlias)->D7_LOCDEST
						CB0->CB0_LOCALI	= ""
						CB0->(MsUnlock())
						CB0->(DbSkip())
					EndDo
				EndIf
				(cAlias)->(DbSkip())
			EndDo
			
			(cAlias)->(DbCloseArea())
		Else
	#ENDIF
			QEK->(DbSetOrder(11))	// QEK_FILIAL+QEK_FORNEC+QEK_LOJFOR+QEK_NTFISC+QEK_SERINF+QEK_ITEMNF+QEK_TIPONF+QEK_LOTE+QEK_NUMSEQ
			SD7->(DbSetOrder(1))	// D7_FILIAL+D7_NUMERO+D7_PRODUTO+D7_LOCAL+D7_SEQ+dtos(D7_DATA)
			CB0->(DbSetOrder(6))	// CB0_FILIAL+CB0_NFENT+CB0_SERIEE+CB0_FORNEC+CB0_LOJAFO+CB0_CODPRO

			If QEK->(MsSeek(xFilial("QEK")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_DOC+SF1->F1_SERIE))
				While QEK->(!Eof())
					// Verifica se existe entrada certificada automaticamente (QEK_VERIFI = 2) e se o produto controla endereço.
					If QEK->QEK_VERIFI == 2 .And. Localiza(QEK->QEK_PRODUT)
						SD7->(MsSeek(xFilial("SD7")+SubStr(QEK->QEK_CERFOR,1,6)+QEK->QEK_PRODUT))
						While SD7->(!Eof())
							// Verifica se existe movimentação de CQ liberada. D7_TIPO = 1
							If SD7->D7_TIPO == 1 .And. CB0->(MsSeek(xFilial("CB0")+SD7->(D7_DOC+D7_SERIE+D7_FORNECE+D7_LOJA+D7_PRODUTO)))
								While CB0->(!Eof() .And. ;
									xFilial("CB0")+SD7->D7_DOC+SD7->D7_SERIE+SD7->D7_FORNECE+SD7->D7_LOJA+SD7->D7_PRODUTO ==;
									CB0->CB0_FILIAL+CB0->CB0_NFENT+CB0->CB0_SERIEE+CB0->CB0_FORNEC+CB0->CB0_LOJAFO+CB0->CB0_CODPRO)
								
									RecLock("CB0",.F.)
									CB0->CB0_LOCAL	= SD7->D7_LOCDEST
									CB0->CB0_LOCALI	= ""
									CB0->(MsUnlock())
									CB0->(DbSkip())
								EndDo
							EndIf
							SD7->(DbSkip())
						EndDo
					EndIf
					QEK->(DbSkip())
				EndDo
			EndIf
			
	#IFDEF TOP
		EndIf
	#ENDIF
	
	CB0->(RestArea(aCB0))
	QEK->(RestArea(aQEK))
	SD7->(RestArea(aSD7))
EndIf

If __cInternet == "AUTOMATICO"
   Return .t.
Endif

If ! Empty(GetMV("MV_CBCQEND")) .And. Empty(GetMV("MV_DISTAUT"))
	If IsTelnet()
		DistriCQ(SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_FORNECE,SD1->D1_LOJA)
	Else
		Processa({||DistriCQ(SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_FORNECE,SD1->D1_LOJA)})
	EndIf
EndIf

Return .t.

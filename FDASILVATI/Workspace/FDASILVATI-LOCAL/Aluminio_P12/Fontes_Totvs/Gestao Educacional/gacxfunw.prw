#INCLUDE "gacxfunw.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ TrataLIKE³ Autor ³ Cesar Eduardo Valadao ³ Data ³20/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Transforma os campos em sintaxe SQL                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TrataLIKE(lPesqExata, cCampo, cConteudo)
Local cRet := ""
cConteudo := AllTrim(cConteudo)
If !Empty(cConteudo)
	cRet := " AND UPPER("+cCampo+")"+If(!lPesqExata," LIKE '%"+alltrim(upper(cConteudo))+"%'"," = '"+alltrim(upper(cConteudo))+"'")
EndIf             

Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³JM1Details³ Autor ³ Cesar Eduardo Valadao ³ Data ³25/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna os detalhes do Exemplar                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function JM1Details(cPublic, cExemplar, cLocal)
Local aRet := {}
Default cLocal := ""
dbselectarea("JMN")
dbsetorder(6) // JMN_FILIAL+JMN_PUBLIC+JMN_EXEMPL+JMN_CLIENT+JMN_LOJA

dbSelectArea("JM1")
dbSetOrder(3)
dbSeek(xFilial("JM1")+cPublic)
While !EOF() .And. JM1->JM1_FILIAL+JM1->JM1_PUBLIC == xFilial("JM1")+cPublic
	cData := ""
	If JM1_STATUS <> "1"	// Exemplar Ativo
		dbSkip()
		Loop
	EndIf 
	If cLocal <> ""
		If cLocal <> JM1->JM1_LOCACE             
			dbSkip()
			Loop
		EndIf 
	EndIf
	If Empty(cExemplar)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³verificar se existe emprestimo do exemplar para outro cliente³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_aArea := GetArea()
		DbSelectArea("JMM")
		DbSetOrder(2) //Exemplar + Data Ent
		If JMM->(DbSeek(xFilial("JMM")+JM1->JM1_EXEMPL+'        '))
			cData := JMM->JMM_DTPRDV
		EndIf
		RestArea(_aArea)
		
		If Empty(cData)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³verificar se existe reserva do exemplar para outro cliente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if ! JMN->( dbseek(xFilial("JMN") +JM1->JM1_PUBLIC + JM1->JM1_EXEMPL ) )
				AAdd(aRet, {JM1->JM1_EXEMPL, JM1->JM1_CHAMAD, JM1->JM1_TOMBO, JM1->JM1_VOLUME, JM1->JM1_EDICAO, 1, cData})
			else
				cData := JMN->JMN_DTLIM
				AAdd(aRet, {JM1->JM1_EXEMPL, JM1->JM1_CHAMAD, JM1->JM1_TOMBO, JM1->JM1_VOLUME, JM1->JM1_EDICAO, 0, DTOS(cData)})
			endif
		Else
			AAdd(aRet, {JM1->JM1_EXEMPL, JM1->JM1_CHAMAD, JM1->JM1_TOMBO, JM1->JM1_VOLUME, JM1->JM1_EDICAO, 0, DTOS(cData)})
		EndIf
	Else
		If JM1_EXEMPL == cExemplar
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³verificar se existe emprestimo do exemplar para outro cliente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_aArea := GetArea()
			DbSelectArea("JMM")
			DbSetOrder(2) //Exemplar + Data Ent
			If JMM->(DbSeek(xFilial("JMM")+JM1->JM1_EXEMPL+'        '))
				cData := JMM->JMM_DTPRDV
			EndIf
			RestArea(_aArea)
			
			If cData == ""
				if ! JMN->( dbseek(xFilial("JMN") +JM1->JM1_PUBLIC + JM1_EXEMPL ) )
					AAdd(aRet, {JM1->JM1_EXEMPL, JM1->JM1_CHAMAD, JM1->JM1_TOMBO, JM1->JM1_VOLUME, JM1->JM1_EDICAO, 1, cData})
				else
					cData := JMN->JMN_DTLIM
					AAdd(aRet, {JM1->JM1_EXEMPL, JM1->JM1_CHAMAD, JM1->JM1_TOMBO, JM1->JM1_VOLUME, JM1->JM1_EDICAO, 0, DTOS(cData)})
				endif
			Else
				AAdd(aRet, {JM1->JM1_EXEMPL, JM1->JM1_CHAMAD, JM1->JM1_TOMBO, JM1->JM1_VOLUME, JM1->JM1_EDICAO, 0, DTOS(cData)})
			EndIf
			Exit
		EndIf
	EndIf
	dbSkip()
End
Return(aRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GACSintJM3³ Autor ³ Cesar Eduardo Valadao ³ Data ³19/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a Pesquisa Sintetica de Livros                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GACSintJM3(cTitulo, cTituloOri, cSubTit, cAutor, cEditora, cAno, cISBN, cCodAssunto, lPesqExata, nTopSearch)
Local i, aRet := {0, "", "", {}}, cPublica := ""
Local cAlias := Alias()
Local nReg   := 0
Default lPesqExata := .F.
Default nTopSearch := 0

If Empty(cTitulo) .And. Empty(cTituloOri) .And. Empty(cSubTit) .And. Empty(cAutor) .And. Empty(cEditora) .And. Empty(cAno) .And. Empty(cISBN) .And. Empty(cCodAssunto)
	Return({1, "SyntheticSearchBooks", STR0001, {}}) //"Nao foi informado nenhum campo para a pesquisa."
EndIf

cQuery := "SELECT JM0.JM0_TITULO TITULO, SA2.A2_NOME EDITORA, JM0.JM0_PUBLIC PUBLICA, "
// Calculo do numero de exemplares disponiveis
cQuery += "((SELECT COUNT(*) FROM "+RetSQLName("JM1")+" JM1"
cQuery += "   WHERE JM1.JM1_PUBLIC=JM0.JM0_PUBLIC AND"
cQuery += "     JM1.D_E_L_E_T_<>'*'  AND"
cQuery += "     JM1.JM1_STATUS = '1' AND"
cQuery += "     JM1.JM1_FILIAL='"+xFilial("JM1")+"') - "
cQuery += " (SELECT COUNT(*) FROM "+RetSQLName("JMM")+" JMM"
cQuery += "   WHERE JMM.JMM_PUBLIC=JM0.JM0_PUBLIC AND"
cQuery += "     JMM.D_E_L_E_T_<>'*' AND"
cQuery += "     JMM.JMM_FILIAL='"+xFilial("JMM")+"' AND"
cQuery += "     JMM.JMM_DTENT='"+Space(8)+"') - "
cQuery += " (SELECT COUNT(*) FROM "+RetSQLName("JMN")+" JMN"
cQuery += "   WHERE JMN.JMN_PUBLIC=JM0.JM0_PUBLIC AND"
cQuery += "     JMN.D_E_L_E_T_<>'*' AND"
cQuery += "     JMN.JMN_FILIAL='"+xFilial("JMN")+"')) DISPONIV"
// Fim do calculo
cQuery += "  FROM "+RetSQLName("JM0")+" JM0, "+RetSQLName("JM3")+" JM3, "+RetSQLName("SA2")+" SA2"
cQuery += "  WHERE JM0.D_E_L_E_T_<>'*' AND"
cQuery += "    JM3.D_E_L_E_T_<>'*' AND"
cQuery += "    SA2.D_E_L_E_T_<>'*' AND"
cQuery += "    JM0.JM0_FILIAL='"+xFilial("JM0")+"' AND"
cQuery += "    JM3.JM3_FILIAL='"+xFilial("JM3")+"' AND"
cQuery += "    SA2.A2_FILIAL='"+xFilial("SA2")+"' AND"
cQuery += "    JM0.JM0_TPPUBL = 'JM3' AND"
cQuery += "    JM0.JM0_PUBLIC = JM3.JM3_PUBLIC AND"
cQuery += "    JM3.JM3_EDITOR = SA2.A2_COD AND"
cQuery += "    JM3.JM3_EDILOJ = SA2.A2_LOJA"
If !Empty(cAutor)
	cQuery += "    AND JM3.JM3_LIVRO IN "
	cQuery += "(SELECT JMR.JMR_LIVRO FROM "+RetSQLName("JMF")+" JMF, "+RetSQLName("JMR")+" JMR"
	cQuery += "  WHERE JMF.D_E_L_E_T_<>'*' AND"
	cQuery += "    JMR.D_E_L_E_T_<>'*' AND"
	cQuery += "    JMF.JMF_FILIAL='"+xFilial("JMF")+"' AND"
	cQuery += "    JMR.JMR_FILIAL='"+xFilial("JMR")+"' AND"
	cQuery += "    JMR.JMR_AUTOR = JMF.JMF_AUTOR "
	cQuery += TrataLIKE(lPesqExata, "JMF.JMF_NOME", cAutor) + ")"
EndIf
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_TITULO", cTitulo)
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_TITORI", cTituloOri)
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_SUBTIT", cSubTit)
cQuery += TrataLIKE(lPesqExata, "SA2.A2_NOME", cEditora)
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_ANO", cAno)
cQuery += TrataLIKE(lPesqExata, "JM3.JM3_ISBN", cISBN)
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_ASSUNT", cCodAssunto)

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
If TRB->(EOF()) 
	dbCloseArea()
	If !Empty(cAlias)
		DbSelectArea(cAlias)
	Endif
	Return({1, "SyntheticSearchBooks", STR0002, {}}) //"Nao foi encontrado nenhum resultado para a pesquisa selecionada."
Else
	While !TRB->(EOF()) .AND. nReg <= nTopSearch
		nReg++
		cPublica += "'"+TRB->PUBLICA+"',"
		AAdd(aRet[4], {TRB->TITULO, {}, TRB->EDITORA, TRB->PUBLICA, Max(0,TRB->DISPONIV)})
		TRB->(dbSkip())
	End
	dbCloseArea()
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera os autor(es) dos livros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT JM3.JM3_PUBLIC PUBLICA, JMF.JMF_NOME AUTOR, JMR.JMR_TIPO TIPO FROM "+RetSQLName("JM3")+" JM3, "+RetSQLName("JMR")+" JMR, "+RetSQLName("JMF")+" JMF"
cQuery += "  WHERE JM3.D_E_L_E_T_<>'*' AND"
cQuery += "    JMR.D_E_L_E_T_<>'*' AND"
cQuery += "    JMF.D_E_L_E_T_<>'*' AND"
cQuery += "    JM3.JM3_FILIAL='"+xFilial("JM3")+"' AND"
cQuery += "    JMR.JMR_FILIAL='"+xFilial("JMR")+"' AND"
cQuery += "    JMF.JMF_FILIAL='"+xFilial("JMF")+"' AND"
cQuery += "    JM3.JM3_LIVRO = JMR.JMR_LIVRO AND"
cQuery += "    JMR.JMR_AUTOR = JMF.JMF_AUTOR AND"
cQuery += "    JM3.JM3_PUBLIC IN ("+Substr(cPublica,1,Len(cPublica)-1)+")"
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
If TRB->(EOF())
	dbCloseArea()
Else
	While !TRB->(EOF())
		i := AScan(aRet[4], {|x| x[4]==TRB->PUBLICA})
		AAdd(aRet[4][i][2], {TRB->AUTOR, TRB->TIPO})
		TRB->(dbSkip())
	End
	dbCloseArea()
EndIf	

If !Empty(cAlias)
	DbSelectArea(cAlias)
Endif

Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GACSintJM4³ Autor ³ Cesar Eduardo Valadao ³ Data ³20/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a Pesquisa Sintetica de Periodicos                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GACSintJM4(cTitulo, cTituloOri, cSubTit, cEditora, cAno, cISSN, cCodAssunto, lPesqExata, nTopSearch)
Local aRet := {0, "", "", {}}
Local cAlias := Alias()
Local nReg := 0
Default lPesqExata := .F.
Default nTopSearch := 0

If Empty(cTitulo) .And. Empty(cTituloOri) .And. Empty(cSubTit) .And. Empty(cEditora) .And. Empty(cAno) .And. Empty(cISSN) .And. Empty(cCodAssunto)
	Return({1, "SyntheticSearchPeriodicals", STR0001, {}}) //"Nao foi informado nenhum campo para a pesquisa."
EndIf

cQuery := "SELECT 	JM0.TITULO,"
cQuery += " JM4.JM4_EDITOR EDITORA,"
cQuery += " JM0.PUBLICA, "
cQuery += "	((SELECT "
cQuery += "	COUNT(*) "
cQuery += "	FROM "+RetSqlName("JM1")+" JM1 "
cQuery += "	WHERE "
cQuery += "	JM1.JM1_PUBLIC=JM0.PUBLICA "
cQuery += "	AND JM1.D_E_L_E_T_<>'*' "
cQuery += "	AND JM1.JM1_FILIAL='"+xFilial("JMI")+"') - "
cQuery += "	(SELECT "
cQuery += "	COUNT(*) "
cQuery += "	FROM "+RetSqlName("JMM")+" JMM "
cQuery += "	WHERE "
cQuery += "	JMM.JMM_PUBLIC=JM0.PUBLICA "
cQuery += "	AND JMM.D_E_L_E_T_<>'*' "
cQuery += "	AND JMM.JMM_FILIAL='"+xFilial("JMM")+"' "
cQuery += "	AND JMM.JMM_DTENT='"+Space(8)+"') - "
cQuery += "	(SELECT COUNT(*) "
cQuery += "	FROM "+RetSqlName("JMN")+" JMN "
cQuery += "	WHERE JMN.JMN_PUBLIC=JM0.PUBLICA "
cQuery += "	AND JMN.D_E_L_E_T_<>'*' "
cQuery += "	AND JMN.JMN_FILIAL='"+xFilial("JMN")+"')) DISPONIV "
cQuery += " FROM (SELECT "
cQuery += " JM0.JM0_TITULO TITULO, "
cQuery += "	JM0.JM0_PUBLIC PUBLICA "
cQuery += " FROM "+RetSqlName("JM0")+" JM0 "
cQuery += " WHERE " 
cQuery += "	JM0.JM0_FILIAL='"+xFilial("JM0")+"' "
cQuery += " AND  JM0.D_E_L_E_T_<>'*' "
cQuery += "	AND JM0.JM0_TPPUBL = 'JM4' "
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_TITULO", cTitulo)
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_TITORI", cTituloOri)
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_SUBTIT", cSubTit)
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_ANO", cAno)
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_ASSUNT", cCodAssunto)
cQuery += " GROUP BY "
cQuery += "	JM0.JM0_TITULO, "
cQuery += "	JM0.JM0_PUBLIC) JM0, "
cQuery += " "+RetSqlName("JM4")+" JM4 LEFT OUTER JOIN "+RetSqlName("SA2")+" SA2 " 
cQuery += " ON JM4.JM4_EDITOR = SA2.A2_COD "
cQuery += " AND SA2.A2_FILIAL=JM4.JM4_FILIAL "
cQuery += " AND SA2.D_E_L_E_T_<>'*' "
cQuery += " AND JM4.D_E_L_E_T_<>'*' "
cQuery += " WHERE "
cQuery += " JM0.PUBLICA = JM4.JM4_PUBLIC "
cQuery += TrataLIKE(lPesqExata, "SA2.A2_NOME", cEditora)
cQuery += TrataLIKE(lPesqExata, "JM4.JM4_ISSN", cISSN)
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
If TRB->(EOF())
	dbCloseArea()
	If !Empty(cAlias)
		DbSelectArea(cAlias)
	Endif
	Return({1, "SyntheticSearchPeriodicals", STR0002, {}}) //"Nao foi encontrado nenhum resultado para a pesquisa selecionada."
Else
	While !TRB->(EOF()) .AND. nReg <= nTopSearch
		nReg++
		AAdd(aRet[4], {TRB->TITULO, {}, TRB->EDITORA, TRB->PUBLICA, Max(0,TRB->DISPONIV)})
		TRB->(dbSkip())
	End
	dbCloseArea()
EndIf

If !Empty(cAlias)
	DbSelectArea(cAlias)
Endif

Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GACSintJM5³ Autor ³ Cesar Eduardo Valadao ³ Data ³26/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a Pesquisa Sintetica de Tese/Dissertacao/Monografia³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GACSintJM5(cTitulo, cTituloOri, cSubTit, cAutor, cOrientador, cAno, lPesqExata, nTopSearch)
Local i, aRet := {0, "", "", {}}, cPublica := ""
Local cAlias := Alias()
Local nReg   := 0
Default lPesqExata := .F.
Default nTopSearch := 0

If Empty(cTitulo) .And. Empty(cTituloOri) .And. Empty(cSubTit) .And. Empty(cAutor) .And. Empty(cOrientador) .And. Empty(cAno)
	Return({1, "SyntheticSearchThesis", STR0001, {}}) //"Nao foi informado nenhum campo para a pesquisa."
EndIf

cQuery := "SELECT JM0.JM0_TITULO TITULO, JM0.JM0_PUBLIC PUBLICA, "
// Calculo do numero de exemplares disponiveis
cQuery += "((SELECT COUNT(*) FROM "+RetSQLName("JM1")+" JM1"
cQuery += "   WHERE JM1.JM1_PUBLIC=JM0.JM0_PUBLIC AND"
cQuery += "     JM1.D_E_L_E_T_<>'*' AND"
cQuery += "     JM1.JM1_FILIAL='"+xFilial("JM1")+"') - "
cQuery += " (SELECT COUNT(*) FROM "+RetSQLName("JMM")+" JMM"
cQuery += "   WHERE JMM.JMM_PUBLIC=JM0.JM0_PUBLIC AND"
cQuery += "     JMM.D_E_L_E_T_<>'*' AND"
cQuery += "     JMM.JMM_FILIAL='"+xFilial("JMM")+"' AND"
cQuery += "     JMM.JMM_DTENT='"+Space(8)+"') - "
cQuery += " (SELECT COUNT(*) FROM "+RetSQLName("JMN")+" JMN"
cQuery += "   WHERE JMN.JMN_PUBLIC=JM0.JM0_PUBLIC AND"
cQuery += "     JMN.D_E_L_E_T_<>'*' AND"
cQuery += "     JMN.JMN_FILIAL='"+xFilial("JMN")+"')) DISPONIV"
// Fim do calculo
cQuery += "  FROM "+RetSQLName("JM0")+" JM0, "+RetSQLName("JM5")+" JM5"
cQuery += "  WHERE JM0.D_E_L_E_T_<>'*' AND"
cQuery += "    JM5.D_E_L_E_T_<>'*' AND"
cQuery += "    JM0.JM0_FILIAL='"+xFilial("JM0")+"' AND"
cQuery += "    JM5.JM5_FILIAL='"+xFilial("JM5")+"' AND"
cQuery += "    JM0.JM0_TPPUBL = 'JM5' AND"
cQuery += "    JM0.JM0_PUBLIC = JM5.JM5_PUBLIC"
If !Empty(cAutor)
	cQuery += "    AND JM5.JM5_DOCUM IN "
	cQuery += "(SELECT JMS.JMS_DOCUM FROM "+RetSQLName("JMF")+" JMF, "+RetSQLName("JMS")+" JMS"
	cQuery += "  WHERE JMF.D_E_L_E_T_<>'*' AND"
	cQuery += "    JMS.D_E_L_E_T_<>'*' AND"
	cQuery += "    JMF.JMF_FILIAL='"+xFilial("JMF")+"' AND"
	cQuery += "    JMS.JMS_FILIAL='"+xFilial("JMS")+"' AND"
	cQuery += "    JMS.JMS_AUTOR = JMF.JMF_AUTOR "
	cQuery += TrataLIKE(lPesqExata, "JMF.JMF_NOME", cAutor) + ")"
EndIf
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_TITULO", cTitulo)
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_TITORI", cTituloOri)
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_SUBTIT", cSubTit)
cQuery += TrataLIKE(lPesqExata, "JM0.JM0_ANO", cAno)
cQuery += TrataLIKE(lPesqExata, "JM5.JM5_ORIENT", cOrientador)
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
If TRB->(EOF())
	dbCloseArea()
	If !Empty(cAlias)
		DbSelectArea(cAlias)
	Endif
	Return({1, "SyntheticSearchBooks", STR0002, {}}) //"Nao foi encontrado nenhum resultado para a pesquisa selecionada."
Else
	While !TRB->(EOF()) .AND. nReg <= nTopSearch
		nReg++
		cPublica += "'"+TRB->PUBLICA+"',"
		AAdd(aRet[4], {TRB->TITULO, {}, "", TRB->PUBLICA, Max(0,TRB->DISPONIV)})
		TRB->(dbSkip())
	End
	dbCloseArea()
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera os autor(es) dos livros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT JM5.JM5_PUBLIC PUBLICA, JMF.JMF_NOME AUTOR, JMS.JMS_TIPO TIPO FROM "+RetSQLName("JM5")+" JM5, "+RetSQLName("JMS")+" JMS, "+RetSQLName("JMF")+" JMF"
cQuery += "  WHERE JM5.D_E_L_E_T_<>'*' AND"
cQuery += "    JMS.D_E_L_E_T_<>'*' AND"
cQuery += "    JMF.D_E_L_E_T_<>'*' AND"
cQuery += "    JM5.JM5_FILIAL='"+xFilial("JM5")+"' AND"
cQuery += "    JMS.JMS_FILIAL='"+xFilial("JMS")+"' AND"
cQuery += "    JMF.JMF_FILIAL='"+xFilial("JMF")+"' AND"
cQuery += "    JM5.JM5_DOCUM = JMS.JMS_DOCUM AND"
cQuery += "    JMS.JMS_AUTOR = JMF.JMF_AUTOR AND"
cQuery += "    JM5.JM5_PUBLIC IN ("+Substr(cPublica,1,Len(cPublica)-1)+")"
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
If TRB->(EOF())
	dbCloseArea()
Else
	While !TRB->(EOF())
		i := AScan(aRet[4], {|x| x[4]==TRB->PUBLICA})
		AAdd(aRet[4][i][2], {TRB->AUTOR, TRB->TIPO})
		TRB->(dbSkip())
	End
	dbCloseArea()
EndIf

If !Empty(cAlias)
	DbSelectArea(cAlias)
Endif

Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GACAnalJM3³ Autor ³ Cesar Eduardo Valadao ³ Data ³20/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a Pesquisa Analitica de Livros                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GACAnalJM3(cPublic, cExemplar)
Local aRet := {0, "", "", {}, {}}
Local cAlias := Alias()

If Empty(cPublic) .And. Empty(cExemplar)
	Return({1, "AnalyticSearchBooks", STR0001, {}, {}}) //"Nao foi informado nenhum campo para a pesquisa."
EndIf

dbSelectArea("JM0")
dbSetOrder(1)
If !dbSeek(xFilial("JM0")+cPublic)
	dbSelectArea(cAlias)
	Return({1, "AnalyticSearchBooks", STR0002, {}, {}}) //"Nao foi encontrado nenhum resultado para a pesquisa selecionada."
EndIf
If JM0->JM0_TPPUBL <> "JM3"
	dbSelectArea(cAlias)
	Return({1, "AnalyticSearchBooks",+;
	STR0004+AllTrim(Posicione("JM2", 1, xFilial("JM2")+"JM3", "JM2->JM2_DESCRI"))+; //"Esta publicacao nao pertence a categoria "
	STR0003+AllTrim(Posicione("JM2", 1, xFilial("JM2")+JM0->JM0_TPPUBL, "JM2->JM2_DESCRI"))+".", {}, {}}) //". Selecione a pesquisa na categoria "
EndIf
aRet[4] := Array(24)			// Dever ser a mesma estrutura de WSDetailsBooks
aRet[4][ 1] := Posicione("JM6", 1, xFilial("JM6")+JM0->JM0_GRUPO, "JM6->JM6_DESCRI")
aRet[4][ 2] := Posicione("JAG", 1, xFilial("JAG")+JM0->JM0_AREA, "JAG->JAG_DESC")
aRet[4][ 3] := JM0->JM0_TITULO
aRet[4][ 4] := JM0->JM0_TITORI
aRet[4][ 5] := JM0->JM0_SUBTIT
aRet[4][ 6] := Posicione("JM8", 1, xFilial("JM8")+JM0->JM0_COLEC, "JM8->JM8_DESCRI")
aRet[4][ 7] := Posicione("JMH", 1, xFilial("JMH")+JM0->JM0_ASSUNT, "JMH->JMH_DESCRI")
aRet[4][ 8] := JM0->JM0_ANO
aRet[4][ 9] := Posicione("JM9", 1, xFilial("JM9")+JM0->JM0_LOCAL, "JM9->JM9_DESCRI")
aRet[4][10] := Tabela("12", JM0->JM0_EST, .F.)
aRet[4][11] := Posicione("SYA", 1, xFilial("SYA")+JM0->JM0_PAIS, "SYA->YA_DESCR")
aRet[4][12] := Tabela("ID", JM0->JM0_IDIOMA, .F.)
aRet[4][13] := JM0->JM0_EMAIL
aRet[4][14] := JM0->JM0_SITE
aRet[4][15] := MSMM(JM0->JM0_CODSIN, 80)
aRet[4][16] := !Empty(JM0->JM0_BITMAP)
aRet[4][17] := MSMM(JM0->JM0_CODOBS, 80)
aRet[4][18] := MSMM(JM0->JM0_CODRES, 80)
dbSelectArea("JM3")
dbSetOrder(2)
dbSeek(xFilial("JM3")+cPublic)
aRet[4][19] := JM3->JM3_ISBN
aRet[4][20] := {}
aRet[4][21] := Posicione("SA2", 1, xFilial("SA2")+JM3->JM3_EDITOR+JM3->JM3_EDILOJ, "SA2->A2_NOME")
aRet[4][22] := Tabela("26", JM3->JM3_INSTRU, .F.)
aRet[4][23] := JM3->JM3_ILUSTR == "1"
aRet[4][24] := JM3->JM3_PAGINA
dbSelectArea("JMR")
dbSetOrder(1)
dbSeek(xFilial("JMR")+JM3->JM3_LIVRO)
While !EOF() .And. JMR->JMR_FILIAL+JMR->JMR_LIVRO == xFilial("JMR")+JM3->JM3_LIVRO
	AAdd(aRet[4][20], {Posicione("JMF", 1, xFilial("JMF")+JMR->JMR_AUTOR, "JMF->JMF_NOME"), ACAX3Combo("JMR_TIPO", JMR->JMR_TIPO)})
	dbSkip()
End
aRet[5] := AClone(JM1Details(cPublic,cExemplar))
Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GACAnalJM4³ Autor ³ Cesar Eduardo Valadao ³ Data ³26/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a Pesquisa Analitica de Tese/Dissertacao/Monografia³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GACAnalJM4(cPublic, cExemplar)
Local aRet := {0, "", "", {}, {}}
Local cAlias := Alias()

If Empty(cPublic) .And. Empty(cExemplar)
	Return({1, "AnalyticSearchPeriodicals", STR0001, {}, {}}) //"Nao foi informado nenhum campo para a pesquisa."
EndIf

dbSelectArea("JM0")
dbSetOrder(1)
If !dbSeek(xFilial("JM0")+cPublic)
	dbSelectArea(cAlias)
	Return({1, "AnalyticSearchPeriodicals", STR0002, {}, {}}) //"Nao foi encontrado nenhum resultado para a pesquisa selecionada."
EndIf
If JM0->JM0_TPPUBL <> "JM4"
	dbSelectArea(cAlias)
	Return({1, "AnalyticSearchBooks",+;
	STR0004+AllTrim(Posicione("JM2", 1, xFilial("JM2")+"JM4", "JM2->JM2_DESCRI"))+; //"Esta publicacao nao pertence a categoria "
	STR0003+AllTrim(Posicione("JM2", 1, xFilial("JM2")+JM0->JM0_TPPUBL, "JM2->JM2_DESCRI"))+".", {}, {}}) //". Selecione a pesquisa na categoria "
EndIf
aRet[4] := Array(24)			// Dever ser a mesma estrutura de WSDetailsPeriodicals
aRet[4][ 1] := Posicione("JM6", 1, xFilial("JM6")+JM0->JM0_GRUPO, "JM6->JM6_DESCRI")
aRet[4][ 2] := Posicione("JAG", 1, xFilial("JAG")+JM0->JM0_AREA, "JAG->JAG_DESC")
aRet[4][ 3] := JM0->JM0_TITULO
aRet[4][ 4] := JM0->JM0_TITORI
aRet[4][ 5] := JM0->JM0_SUBTIT
aRet[4][ 6] := Posicione("JM8", 1, xFilial("JM8")+JM0->JM0_COLEC, "JM8->JM8_DESCRI")
aRet[4][ 7] := Posicione("JMH", 1, xFilial("JMH")+JM0->JM0_ASSUNT, "JMH->JMH_DESCRI")
aRet[4][ 8] := JM0->JM0_ANO
aRet[4][ 9] := Posicione("JM9", 1, xFilial("JM9")+JM0->JM0_LOCAL, "JM9->JM9_DESCRI")
aRet[4][10] := Tabela("12", JM0->JM0_EST, .F.)
aRet[4][11] := Posicione("SYA", 1, xFilial("SYA")+JM0->JM0_PAIS, "SYA->YA_DESCR")
aRet[4][12] := Tabela("ID", JM0->JM0_IDIOMA, .F.)
aRet[4][13] := JM0->JM0_EMAIL
aRet[4][14] := JM0->JM0_SITE
aRet[4][15] := MSMM(JM0->JM0_CODSIN, 80)
aRet[4][16] := !Empty(JM0->JM0_BITMAP)
aRet[4][17] := MSMM(JM0->JM0_CODOBS, 80)
aRet[4][18] := MSMM(JM0->JM0_CODRES, 80)
dbSelectArea("JM4")
dbSetOrder(2)
dbSeek(xFilial("JM4")+cPublic)
aRet[4][19] := JM4->JM4_ISSN
aRet[4][20] := JM4->JM4_PASTA
aRet[4][21] := JM4->JM4_NUMERO
aRet[4][22] := Posicione("SA2", 1, xFilial("SA2")+JM4->JM4_EDITOR+JM4->JM4_EDILOJ, "SA2->A2_NOME")
aRet[4][23] := Posicione("JMK",1,xFilial("JMK")+JM4->JM4_PERIOD,"JMK->JMK_DESCRI")
aRet[4][24] := Tabela("26", JM4->JM4_INSTRU, .F.)
aRet[5] := AClone(JM1Details(cPublic,cExemplar))
Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GACAnalJM5³ Autor ³ Cesar Eduardo Valadao ³ Data ³02/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a Pesquisa Analitica de Tese/Dissertacao/Monografia³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GACAnalJM5(cPublic, cExemplar)
Local aRet := {0, "", "", {}, {}}
Local cAlias := Alias()

If Empty(cPublic) .And. Empty(cExemplar)
	Return({1, "AnalyticSearchThesis", STR0001, {}, {}}) //"Nao foi informado nenhum campo para a pesquisa."
EndIf

dbSelectArea("JM0")
dbSetOrder(1)
If !dbSeek(xFilial("JM0")+cPublic)
	dbSelectArea(cAlias)
	Return({1, "AnalyticSearchThesis", STR0002, {}, {}}) //"Nao foi encontrado nenhum resultado para a pesquisa selecionada."
EndIf
If JM0->JM0_TPPUBL <> "JM5"
	dbSelectArea(cAlias)
	Return({1, "AnalyticSearchThesis",+;
	STR0004+AllTrim(Posicione("JM2", 1, xFilial("JM2")+"JM5", "JM2->JM2_DESCRI"))+; //"Esta publicacao nao pertence a categoria "
	STR0003+AllTrim(Posicione("JM2", 1, xFilial("JM2")+JM0->JM0_TPPUBL, "JM2->JM2_DESCRI"))+".", {}, {}}) //". Selecione a pesquisa na categoria "
EndIf
aRet[4] := Array(27)			// Dever ser a mesma estrutura de WSDetailsThesis
aRet[4][ 1] := Posicione("JM6", 1, xFilial("JM6")+JM0->JM0_GRUPO, "JM6->JM6_DESCRI")
aRet[4][ 2] := Posicione("JAG", 1, xFilial("JAG")+JM0->JM0_AREA, "JAG->JAG_DESC")
aRet[4][ 3] := JM0->JM0_TITULO
aRet[4][ 4] := JM0->JM0_TITORI
aRet[4][ 5] := JM0->JM0_SUBTIT
aRet[4][ 6] := Posicione("JM8", 1, xFilial("JM8")+JM0->JM0_COLEC, "JM8->JM8_DESCRI")
aRet[4][ 7] := Posicione("JMH", 1, xFilial("JMH")+JM0->JM0_ASSUNT, "JMH->JMH_DESCRI")
aRet[4][ 8] := JM0->JM0_ANO
aRet[4][ 9] := Posicione("JM9", 1, xFilial("JM9")+JM0->JM0_LOCAL, "JM9->JM9_DESCRI")
aRet[4][10] := Tabela("12", JM0->JM0_EST, .F.)
aRet[4][11] := Posicione("SYA", 1, xFilial("SYA")+JM0->JM0_PAIS, "SYA->YA_DESCR")
aRet[4][12] := Tabela("ID", JM0->JM0_IDIOMA, .F.)
aRet[4][13] := JM0->JM0_EMAIL
aRet[4][14] := JM0->JM0_SITE
aRet[4][15] := MSMM(JM0->JM0_CODSIN, 80)
aRet[4][16] := !Empty(JM0->JM0_BITMAP)
aRet[4][17] := MSMM(JM0->JM0_CODOBS, 80)
aRet[4][18] := MSMM(JM0->JM0_CODRES, 80)
dbSelectArea("JM5")
dbSetOrder(3)
dbSeek(xFilial("JM5")+cPublic)
aRet[4][19] := {}
aRet[4][20] := JM5->JM5_ORIENT
aRet[4][21] := Tabela("26", JM3->JM3_INSTRU, .F.)
aRet[4][22] := JM5->JM5_DEPOS
aRet[4][23] := JM5->JM5_DTDEP
aRet[4][24] := JM5->JM5_PATENT
aRet[4][25] := JM5->JM5_PAGINA
aRet[4][26] := JM5->JM5_PRIVIL
aRet[4][27] := JM5->JM5_CONCES
dbSelectArea("JMS")
dbSetOrder(1)
dbSeek(xFilial("JMS")+JM5->JM5_DOCUM)
While !EOF() .And. JMS->JMS_FILIAL+JMS->JMS_DOCUM == xFilial("JMS")+JM5->JM5_DOCUM
	AAdd(aRet[4][19], {Posicione("JMF", 1, xFilial("JMF")+JMS->JMS_AUTOR, "JMF->JMF_NOME"), ACAX3Combo("JMS_TIPO", JMS->JMS_TIPO)})
	dbSkip()
End
aRet[5] := AClone(JM1Details(cPublic,cExemplar))
Return(aRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GACReserva³ Autor ³ Cesar Eduardo Valadao ³ Data ³19/02/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a Reserva de Exemplares                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Versoes   ³ 14/04/04 - implementado regra de reservas - wilker         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GACReserva(cUserCode, cPublic, cExemplar, cCliente, cLoja, cTpPublic)
Local aRet    	 := {0, "", "", {}}
Local aTpPublic  := { "JM3", "JM4" , "JM5" }
Local i   		 := 0
Local aAux       := {}
Local nTamAux 	 := 0
Local cQuery  	 := ""
Local cDescPub   := ""
Local cTipoUsr   := ""
Local lReserva   := .F.
Local cAlias     := Alias()
Local nDiasEmpr  := 0
Default cCliente := ""
Default cLoja    := ""

If Empty(cUserCode) .And. Empty(cPublic) .And. Empty(cExemplar) .And. Empty(cCliente) .And. Empty(cLoja)
	Return({1, "Reservation", STR0001, {}}) //"Nao foi informado nenhum campo para a pesquisa."
EndIf

If Empty(cUserCode) .And. Empty(cCliente) .And. Empty(cLoja)
	Return({1, "Reservation", STR0005, {}}) //"Nao foi informado a identificacao do solicitante."
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verificar se o usuario está bloqueado e nao reservar a publicacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³buscar o codigo do cliente e loja / ref tab. SA1, caso não seja passado como parâmetro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                                                                             '
cQuery := " SELECT JMO_CLIENT, JMO_LOJA, JMO_TPUSR, JMO_STATUS "
cQuery += " FROM "
cQuery += RetSqlName("JMO")+" JMO "
cQuery += " WHERE JMO_FILIAL = '"+xFilial("JMO")+"' "
cQuery += " AND JMO_CODPOR = '"+cUserCode+"' "
cQuery += " AND JMO.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)

If TRB->(EOF())
	dbCloseArea()
	If !Empty(cAlias)
		dbSelectArea(cAlias)
	EndIf		
	Return({1, "Reservation", STR0006, {}}) //"Nao foi encontrado o código de cliente para este usuário"
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³verificar se o usuario está bloqueado e nao reservar a publicacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TRB->JMO_STATUS == "2"
		dbCloseArea()
		If !Empty(cAlias)
			dbSelectArea(cAlias)
		EndIf		
		Return({1, "Reservation", STR0009, {}}) //"Aluno bloqueado para reserva"
	Endif
	
	cCliente := iif(Empty(cCliente),TRB->JMO_CLIENT,cCliente)
	cLoja    := iif(Empty(cLoja),TRB->JMO_LOJA,cLoja)
	cTipoUsr := iif(Empty(cTipoUsr),TRB->JMO_TPUSR,cTipoUsr)
EndIf

dbCloseArea()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verificar se eh permitido fazer reserva para este tipo de publicacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If val(cTpPublic) > 0 
	cTpPublic := aTpPublic[val(cTpPublic)]
EndIf

if Gaca140_02( cTipoUsr, cTpPublic, "JML_RESWEB" ) == "2"
	Return({1, "Reservation", STR0007, {}}) //"Regra de Segurança : Nao é permitido reservar a publicação pela web"
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verificar a quantidade de dias para o emprestimo da publicacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDiasEmpr := Gaca140_02( cTipoUsr, cTpPublic, "JML_RESERV" )
if ValType(nDiasEmpr) <> "N"
	nDiasEmpr := 0
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verificar se existe reserva para este cliente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ1
dbSelectArea("JMN")
JMN->(dbSetOrder(7))
if (JMN->(dbSeek(xFilial("JMN")+cPublic+cCliente+cLoja )) .And. (JMN->JMN_DTLIM >= dDataBase .Or. Empty(JMN->JMN_DTLIM))) 	
	 Return({1, "Reservation", STR0008, {}}) 
endif           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³buscar exemplar disponivel caso, nao seja passado com parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Empty(cExemplar)
	aAux := JM1Details(cPublic, "")
	nTamAux := Len(aAux)
	If nTamAux > 0
		For i := 1 To nTamAux
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³verificar se existe reserva para este cliente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbselectarea("JMN")
			dbsetorder(6) // JMN_FILIAL+JMN_PUBLIC+JMN_EXEMPL+JMN_CLIENT+JMN_LOJA
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³verificar se existe reserva do exemplar para outro cliente³
			//³buscar ate encontrar exemplar disponivel...               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if ! JMN->( dbseek(xFilial("JMN") + cPublic + ( aAux[i][1] ) ) )
				
				// incluir
				cExemplar := aAux[i][1]
				if Reclock("JMN",.T.)
					
					JMN->JMN_FILIAL   := xFilial("JMN")
					JMN->JMN_RESERV   := GetSX8Num( "JMN", "JMN_RESERV" )
					JMN->JMN_DTMOV    := date()
					JMN->JMN_DTLIM    := date()+nDiasEmpr
					JMN->JMN_EXEMPL   := cExemplar
					JMN->JMN_PUBLIC   := cPublic
					JMN->JMN_CLIENT   := cCliente
					JMN->JMN_LOJA     := cLoja
					ConfirmSX8()
					JMN->( MsUnlock() )
					
					lReserva := .T.
					cDescPub := Gaca180_14(cExemplar,cPublic,"JM0_TITULO")
					exit
				endif
				
			endif
		Next i
	EndIf
Else // possui codigo do exemplar, efetivar a reserva direto, pois passou pelo parametro o codigo
	
	
	dbselectarea("JMN")
	dbsetorder(6) // JMN_FILIAL+JMN_PUBLIC+JMN_EXEMPL+JMN_CLIENT+JMN_LOJA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³verificar se existe reserva para o exemplar para outro cliente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if ! JMN->( dbseek(xFilial("JMN") + cPublic + cExemplar ) )
		
		// incluir
		if Reclock("JMN",.T.)
			
			JMN->JMN_FILIAL   := xFilial("JMN")
			JMN->JMN_RESERV   := GetSX8Num( "JMN", "JMN_RESERV" )
			JMN->JMN_DTMOV    := date()
			JMN->JMN_DTLIM    := date()+nDiasEmpr
			JMN->JMN_EXEMPL   := cExemplar
			JMN->JMN_PUBLIC   := cPublic
			JMN->JMN_CLIENT   := cCliente
			JMN->JMN_LOJA     := cLoja
			ConfirmSX8()
			JMN->( MsUnlock() )
			
			lReserva := .T.
			cDescPub := Gaca180_14(cExemplar,cPublic,"JM0_TITULO")
		endif
	endif
endif

if !lReserva
	Return({1, "Reservation", STR0008, {}}) //"Nao foi possível reservar o exemplar / O exemplar foi reservado em outra operação"
endif

// Colocar aqui a codificacao da reserva
AAdd(aRet[4], {cPublic, cExemplar, dDataBase+nDiasEmpr, cDescPub })
dbclosearea()
if !Empty(cAlias)
	dbselectarea(cAlias)
endif
Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GACTpPubl ³ Autor ³ Itamar Oliveira       ³ Data ³09/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna os tipos de publicacao para a combo ser preenchida  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Versoes   ³ 09/12/05 - Alteracao na consulta padrao do porta GAC       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GACTpPubl	()
Local aRet := {}, cQuery := ""

	cQuery := "Select JM2_ALIAS, JM2_DESCRI"
	cQuery += " FROM "
	cQuery += RetSqlName("JM2")+" JM2 "
	cQuery += " WHERE JM2_FILIAL = '"+xFilial("JM2")+"' "
	cQuery += " AND JM2.D_E_L_E_T_ <> '*' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)

	Do While !EOF()
		aAdd(aRet, { TRB->JM2_ALIAS, TRB->JM2_DESCRI } )
		TRB->(DbSkip())
	EndDo
	dbCloseArea()

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GACCpCampo³ Autor ³ Itamar Oliveira       ³ Data ³09/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna os campos para pesquisa WEB dos exemplares          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Versoes   ³ 09/12/05 - Alteracao na consulta padrao do porta GAC       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GACCpCampo(_cAlias)
Local aRet := {}, cQuery := "", _aArea := GetArea()

//Campos da Publicacao
aAdd(aRet, { "JM0_TITULO", AvSX3("JM0_TITULO", 5) } )
aAdd(aRet, { "JM0_ASSUNT", AvSX3("JM0_ASSUNT", 5) } )
aAdd(aRet, { "JM0_ANO", AvSX3("JM0_ANO", 5) } )
aAdd(aRet, { "JMF_NOME", AvSX3("JMF_NOME", 5) } )
//aAdd(aRet, { "A2_NOME", AvSX3("A2_NOME", 5) } )
aAdd(aRet, { "JM0_PUBLIC", AvSX3("JM0_PUBLIC", 5) } )  

if (_cAlias = 'JM3') .OR. (_cAlias = 'JM4') 
	//Caso seja livro ou periodicos, entao adiciona a opcao 'Razao Social' - Que busca a publicacao por nome da editora - BOPS 0000128443
	aAdd(aRet, { "A2_NOME", AvSX3("A2_NOME", 5) } )
endif 
	
If _cAlias == "SEL"
	DbSelectArea("SX3")
	DbSetOrder(1)
	SX3->(DbSeek("JM1"))
Else
	cQuery := "SELECT JMU_CAMPO, JMU_TITULO"
	cQuery += " FROM "
	cQuery += RetSqlName("JMU")+" JMU "
	cQuery += " WHERE JMU_FILIAL = '"+xFilial("JMU")+"' "
	cQuery += " AND JMU.D_E_L_E_T_ <> '*' "
	cQuery += " AND JMU_TPPUBL = '" + _cAlias + "' " 
	cQuery += " AND JMU_USAPSQ = '1' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
EndIf

Do While !EOF()
	If _cAlias == "SEL"
		If SX3->X3_ARQUIVO == "JM1" 
			If X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL 
				aAdd(aRet, { SX3->X3_CAMPO, SX3->X3_TITULO } )
			EndIf
			SX3->(DbSkip())
		Else
			Exit
		EndIf
	Else
		aAdd(aRet, { TRB->JMU_CAMPO, TRB->JMU_TITULO } )
		TRB->(DbSkip())
	EndIf
EndDo

If _cAlias != "SEL"
	dbCloseArea()
EndIf

RestArea(_aArea)
Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GACSint   ³ Autor ³ Itamar Oliveira       ³ Data ³15/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a Pesquisa Sintetica de Livros, Periodicos e Teses ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GACSint(aValores)
Local nCont		:= 0 
Local aRet 		:= {0, "", "", {}}
Local cPublica1 := ""
Local cPublica3 := ""
Local cAlias 	:= Alias()
Local nReg   	:= 0
Local lPesqExata:= .F.
Local nAutor 	:= 0
Local cCampo 	:= ""
Local nTopSearch:= Val(aValores:TOPSEARCH)
Local aTabela   := {}
Local cQuery	:= ""
Local lExistJMV := TCCanOpen(RetSqlName("JMV"))
Local cPrefixCpo := '' 
Local nI := 0
Local cCodLoc := ''
Local nTot	  := 0  
Local lupdgac05 := .F.   //Variavel flag que identifica se o sistema possuia a melhora UPDGAC05

/*     
ESTRUTURA DO OBJETO aValores
aValores:TOPSEARCH)
aValores:TYPESEARCH)
aValores:USERCODE)
aValores:aValues[1]:FIELD -> C
aValores:aValues[1]:SEARCHEXAC -> L
aValores:aValues[1]:VALUE -> C
*/

//Trava o cursor enquanto a busca esta sendo executada
CursorWait()

If AT(";", aValores:TYPESEARCH) > 0
	aTabela := Separa(Left(aValores:TYPESEARCH, Len(aValores:TYPESEARCH) -1), ";")
Else
	AaDd(aTabela, AllTrim(aValores:TYPESEARCH))
EndIf

For nCont := 1 To Len(aTabela)
    If cQuery == ""
		cQryTemp := MontaQuery(aValores, aTabela[nCont])
		If cQryTemp != ""
			cQuery := cQryTemp
		EndIf
	Else                                                
		cQryTemp := MontaQuery(aValores, aTabela[nCont])
		If cQryTemp != ""
			cQuery += " UNION ALL "
			cQuery += cQryTemp
		EndIf
	EndIf
Next

If cQuery != ""
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.) 
Else
	TRB->(dbCloseArea())
	Return({1, "SyntheticSearch", STR0002, {}}) //"Nao foi encontrado nenhum resultado para a pesquisa selecionada."
EndIf
	
If TRB->(EOF()) 
	TRB->(dbCloseArea())
	If !Empty(cAlias)
		DbSelectArea(cAlias)
	Endif
	Return({1, "SyntheticSearch", STR0002, {}}) //"Nao foi encontrado nenhum resultado para a pesquisa selecionada."
Else
	While !TRB->(EOF()) .AND. nReg <= nTopSearch
		nReg++
		cPublica1 += "'"+TRB->PUBLICA+"',"
		AAdd(aRet[4], {TRB->TIPOPUBL, TRB->PUBLICA, TRB->TITULO, {} /*Autor*/, TRB->ANO, {}/*Localizacao*/, {} /*Max(0,TRB->TOTAL)*/, {} /*Max(0,TRB->DISPONIV)*/, "Local Preferencia"/*Local de Preferencia*/, TRB->TABELA})
		TRB->(dbSkip())
	End
	TRB->(dbCloseArea())
EndIf	



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coleta os autores dos livros.                                              ³
//³OBS: Este trecho da rotina foi re-estruturado atraves da UPDGAC05 p/ tratar³
//³os erros ocasionados em estouro de tamanho de query (Query Than 15980 Byts)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('JMR')
lUpdGac05 := iif(JMR->(FieldPos('JMR_PUBLIC')) > 0,.T.,.F.)
 
if !lUpdGac05
	cQuery := ""                                       
	For nCont := 1 To Len(aTabela)
		cTab := aTabela[nCont]
		
		if cTab == 'JM3'
			cExpr := cTab + "->(FieldPos('" + cTab + "_LIVRO'))"
		elseif cTab == 'JM5'
			cExpr := cTab + "->(FieldPos('" + cTab + "_DOCUM'))"
		else
			//lTrata = Flag para tratativa de campos com alias de tamanho 3 (xxx_campo) e tamanho 2 (xx_campo)
			dbSelectArea("SX3") 
	    	SX3->(dbSetOrder(2))	
			cPrefixCpo := Iif(dbSeek(cTab+"_FILIAL"),cTab,substr(cTab,2,2))
			cExpr := cTab + "->(FieldPos('" + cPrefixCpo + "_PUBLIC'))"
		endif
		
		If &cExpr > 0
		    If cQuery == ""
				cQuery := "SELECT "
			Elseif (cTab == 'JM3' .or. cTab == 'JM5' .or. lExistJMV)  //cTab != 'JM3' .AND. cTab != 'JM5' .AND.
				//So entra caso seja JM3;JM5 ou contenha a melhoria UPDGAC04
				cQuery += " UNION ALL "
				cQuery += "SELECT "
			EndIf
			
			if cTab == 'JM3'
				cQuery += cTab + "." + cTab + "_PUBLIC  PUBLICA, "
				cQuery += "JMF.JMF_NOME AUTOR, "
				cQuery += "JMR.JMR_TIPO TIPO "
				cQuery += "FROM "
				cQuery += RetSQLName(cTab) + " " + cTab  + ", "
				cQuery += RetSQLName("JMR") + " JMR, "
				cQuery += RetSQLName("JMF") + " JMF "
		    elseif cTab == 'JM5'
			    cQuery += cTab + "." + cTab + "_PUBLIC  PUBLICA, "
				cQuery += "JMF.JMF_NOME AUTOR, "
				cQuery += "JMS.JMS_TIPO TIPO "
				cQuery += "FROM "
				cQuery += RetSQLName(cTab) + " " + cTab  + ", "
				cQuery += RetSQLName("JMS") + " JMS, "
				cQuery += RetSQLName("JMF") + " JMF "
		    elseif lExistJMV
			    //lTrata = Flag para tratativa de campos com alias de tamanho 3 (xxx_campo) e tamanho 2 (xx_campo)
				dbSelectArea("SX3") 
			   	SX3->(dbSetOrder(2))	
				cPrefixCpo := Iif(dbSeek(cTab+"_FILIAL"),cTab,substr(cTab,2,2))
			    
			    cQuery += cTab + "." + cPrefixCpo + "_PUBLIC  PUBLICA, "
				cQuery += "JMF.JMF_NOME AUTOR, "
				cQuery += "JMV.JMV_TIPO TIPO "
				cQuery += "FROM "
				cQuery += RetSQLName(cTab) + " " + cTab  + ", "
				cQuery += RetSQLName("JMV") + " JMV, "
				cQuery += RetSQLName("JMF") + " JMF "
		    else
		    	cQuery := '' //Limpa a select dada em cima caso nada satsfazer! 
		    Endif
			
			if cTab == 'JM3'
				cQuery += "WHERE "
				cQuery += cTab + ".D_E_L_E_T_ <> '*' AND "
				cQuery += "JMR.D_E_L_E_T_ <> '*' AND "
				cQuery += "JMF.D_E_L_E_T_ <> '*' AND "
		    elseif cTab == 'JM5'
			    cQuery += "WHERE "
				cQuery += cTab + ".D_E_L_E_T_ <> '*' AND "
				cQuery += "JMS.D_E_L_E_T_ <> '*' AND "
				cQuery += "JMF.D_E_L_E_T_ <> '*' AND "
		    elseif lExistJMV
		   		//lTrata = Flag para tratativa de campos com alias de tamanho 3 (xxx_campo) e tamanho 2 (xx_campo)
				dbSelectArea("SX3") 
	    		SX3->(dbSetOrder(2))	
				cPrefixCpo := Iif(dbSeek(cTab+"_FILIAL"),cTab,substr(cTab,2,2))
			    
			    cQuery += "WHERE "
				cQuery += cTab + ".D_E_L_E_T_ <> '*' AND "
				cQuery += "JMV.D_E_L_E_T_ <> '*' AND "
				cQuery += "JMF.D_E_L_E_T_ <> '*' AND "
		    Endif
				
			if cTab == 'JM3'
				cQuery += cTab + "." + cTab + "_FILIAL = '" + xFilial(cTab) + "' AND "
				cQuery += "JMR.JMR_FILIAL='" + xFilial("JMR") + "' AND "
				cQuery += "JMF.JMF_FILIAL='" + xFilial("JMF") + "' AND "
				cQuery += cTab + "." + cTab + "_LIVRO = JMR.JMR_LIVRO AND "
				cQuery += "JMR.JMR_AUTOR = JMF.JMF_AUTOR AND "
				cQuery += "JMR.JMR_ITEM = '001' AND "
				cQuery += cTab + "." + cTab + "_PUBLIC IN ("+Substr(cPublica1,1,Len(cPublica1)-1)+")"
			elseif cTab == 'JM5'
			    cQuery += cTab + "." + cTab + "_FILIAL = '" + xFilial(cTab) + "' AND "
				cQuery += "JMS.JMS_FILIAL='" + xFilial("JMS") + "' AND "
				cQuery += "JMF.JMF_FILIAL='" + xFilial("JMF") + "' AND "
				cQuery += cTab + "." + cTab + "_DOCUM = JMS.JMS_DOCUM AND "
				cQuery += "JMS.JMS_AUTOR = JMF.JMF_AUTOR AND "
				cQuery += "JMS.JMS_ITEM = '001' AND "
				cQuery += cTab + "." + cTab + "_PUBLIC IN ("+Substr(cPublica1,1,Len(cPublica1)-1)+")"
		    elseif lExistJMV
				//lTrata = Flag para tratativa de campos com alias de tamanho 3 (xxx_campo) e tamanho 2 (xx_campo)
				dbSelectArea("SX3") 
	    		SX3->(dbSetOrder(2))	
				cPrefixCpo := Iif(dbSeek(cTab+"_FILIAL"),cTab,substr(cTab,2,2))
				
				cQuery += cTab + "." + cPrefixCpo + "_FILIAL = '" + xFilial(cTab) + "' AND "
				cQuery += "JMV.JMV_FILIAL='" + xFilial("JMV") + "' AND "
				cQuery += "JMF.JMF_FILIAL='" + xFilial("JMF") + "' AND "
				cQuery += cTab + "." + cPrefixCpo + "_PUBLIC = JMV.JMV_PUBLIC AND "
				cQuery += "JMV.JMV_AUTOR = JMF.JMF_AUTOR AND "
				cQuery += "JMV.JMV_ITEM = '001' AND "
				cQuery += cTab + "." + cPrefixCpo + "_PUBLIC IN ("+Substr(cPublica1,1,Len(cPublica1)-1)+")"	    
		    Endif 
		EndIf
	Next 	
	If AllTrim(cQuery) != "" 
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
		If TRB->(EOF())
			dbCloseArea()
		Else
			While !TRB->(EOF())
				nCont := AScan(aRet[4], {|x| x[2]==TRB->PUBLICA})
				AAdd(aRet[4][nCont][4], {TRB->AUTOR, TRB->TIPO})
				TRB->(dbSkip())
			End
			dbCloseArea()
		EndIf                           
	EndIf
	
	//AGRUPAMENTO POR LOCAIS + TOTAL DE EXEMPLARES
	cQuery := "SELECT "
	cQuery += "JM0.JM0_PUBLIC PUBLICA, "
	cQuery += "JA3.JA3_CODLOC CODLOCAL, "
	cQuery += "JA3.JA3_DESLOC  DESCLOCAL, "
	cQuery += "Count(*) TOTAL "
	cQuery += "FROM "
	cQuery += RetSQLName("JM0") + " JM0, "
	cQuery += RetSQLName("JM1") + " JM1, "
	cQuery += RetSQLName("JA3") + " JA3  "
	cQuery += "WHERE "
	cQuery += "JM0.D_E_L_E_T_ <> '*' AND "
	cQuery += "JM1.D_E_L_E_T_ <> '*' AND "
	cQuery += "JA3.D_E_L_E_T_ <> '*' AND "
	cQuery += "JM0.JM0_FILIAL='" + xFilial("JM0") + "' AND "
	cQuery += "JM1.JM1_FILIAL='" + xFilial("JM1") + "' AND "
	cQuery += "JA3.JA3_FILIAL='" + xFilial("JA3") + "' AND "
	cQuery += "JM0.JM0_PUBLIC = JM1.JM1_PUBLIC AND "
	cQuery += "JM1.JM1_LOCACE = JA3.JA3_CODLOC AND "
	cQuery += "JM1.JM1_PUBLIC IN ("+Substr(cPublica1,1,Len(cPublica1)-1)+") "
	cQuery += "GROUP BY JM0.JM0_PUBLIC, JA3.JA3_CODLOC, JA3.JA3_DESLOC "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
	If TRB->(EOF())
		dbCloseArea()
	Else
		While !TRB->(EOF())
			nCont := AScan(aRet[4], {|x| x[2]==TRB->PUBLICA})
			AAdd(aRet[4][nCont][6], {TRB->CODLOCAL, TRB->DESCLOCAL})
			AAdd(aRet[4][nCont][7], {TRB->TOTAL}) //Total de Exemplares
			AAdd(aRet[4][nCont][8], {TRB->TOTAL}) //Total de Exemplares disponiveis (Serah alimentado no proximo Select)
			TRB->(dbSkip())
		End
		dbCloseArea()
	EndIf 
    
	//TOTAL DE EXEMPLARES UTILIZADOS PARA CALCULAR OS DISPONIVEIS - POR LOCAL
	cQuery := "SELECT "
	cQuery += "JM0.JM0_PUBLIC PUBLICA, "
	cQuery += "JA3.JA3_CODLOC CODLOCAL, "
	cQuery += "Count(*) UTILIZADO "
	cQuery += "FROM "
	cQuery += RetSQLName("JM0") + " JM0, "
	cQuery += RetSQLName("JM1") + " JM1, "
	cQuery += RetSQLName("JA3") + " JA3, "
	cQuery += RetSQLName("JMM") + " JMM  "
	cQuery += "WHERE "
	cQuery += "JM0.D_E_L_E_T_ <> '*' AND "
	cQuery += "JM1.D_E_L_E_T_ <> '*' AND "
	cQuery += "JA3.D_E_L_E_T_ <> '*' AND "
	cQuery += "JMM.D_E_L_E_T_ <> '*' AND "
	cQuery += "JM0.JM0_FILIAL='" + xFilial("JM0") + "' AND "
	cQuery += "JM1.JM1_FILIAL='" + xFilial("JM1") + "' AND "
	cQuery += "JA3.JA3_FILIAL='" + xFilial("JA3") + "' AND "
	cQuery += "JMM.JMM_FILIAL='" + xFilial("JMM") + "' AND "
	cQuery += "JM0.JM0_PUBLIC = JM1.JM1_PUBLIC AND "
	cQuery += "JM1.JM1_LOCACE = JA3.JA3_CODLOC AND "
	cQuery += "JM1.JM1_EXEMPL = JMM.JMM_EXEMPL AND "
	cQuery += "JM1.JM1_PUBLIC IN ("+Substr(cPublica1,1,Len(cPublica1)-1)+") AND "
	cQuery += "JMM.JMM_DTENT='        ' "
	cQuery += "GROUP BY JM0.JM0_PUBLIC,	JA3.JA3_CODLOC, JA3.JA3_DESLOC "
	                                                                    
	cQuery += "UNION ALL " 
	cQuery += "SELECT "
	cQuery += "JM0.JM0_PUBLIC PUBLICA, "
	cQuery += "JA3.JA3_CODLOC CODLOCAL, "
	cQuery += "Count(*) UTILIZADO "
	cQuery += "FROM "
	cQuery += RetSQLName("JM0") + " JM0, "
	cQuery += RetSQLName("JM1") + " JM1, "
	cQuery += RetSQLName("JA3") + " JA3, "
	cQuery += RetSQLName("JMN") + " JMN  "
	cQuery += "WHERE "
	cQuery += "JM0.D_E_L_E_T_ <> '*' AND "
	cQuery += "JM1.D_E_L_E_T_ <> '*' AND "
	cQuery += "JA3.D_E_L_E_T_ <> '*' AND "
	cQuery += "JMN.D_E_L_E_T_ <> '*' AND "
	cQuery += "JM0.JM0_FILIAL='" + xFilial("JM0") + "' AND "
	cQuery += "JM1.JM1_FILIAL='" + xFilial("JM1") + "' AND "
	cQuery += "JA3.JA3_FILIAL='" + xFilial("JA3") + "' AND "
	cQuery += "JMN.JMN_FILIAL='" + xFilial("JMN") + "' AND "
	cQuery += "JM0.JM0_PUBLIC = JM1.JM1_PUBLIC AND "
	cQuery += "JM1.JM1_LOCACE = JA3.JA3_CODLOC AND "
	cQuery += "JM1.JM1_EXEMPL = JMN.JMN_EXEMPL AND "
	cQuery += "JM1.JM1_PUBLIC IN ("+Substr(cPublica1,1,Len(cPublica1)-1)+") "
	cQuery += "GROUP BY JM0.JM0_PUBLIC,	JA3.JA3_CODLOC, JA3.JA3_DESLOC"
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
	If TRB->(EOF())
		dbCloseArea()
	Else             
		While !TRB->(EOF())
			nPos1 := AScan(aRet[4], {|x| x[2]==TRB->PUBLICA })
			nPos2 := AScan(aRet[4][nPos1][6], {|x| x[1]==TRB->CODLOCAL })
			aRet[4][nPos1][8][nPos2][1] := aRet[4][nPos1][7][nPos2][1] - TRB->UTILIZADO
			TRB->(dbSkip())
		End          
		dbCloseArea()
	EndIf 
	
	cQuery := "SELECT "
	cQuery += "JMO_LOCACE LOCACE "
	cQuery += " FROM "
	cQuery += RetSQLName("AI3") + " AI3, "
	cQuery += RetSQLName("JMO") + " JMO  "
	cQuery += "WHERE "
	cQuery += "AI3.AI3_CODUSU = JMO.JMO_CODPOR AND "
	cQuery += "AI3.AI3_CODUSU = '" + aValores:USERCODE + "'"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
	If TRB->(EOF())
		dbCloseArea()
	Else             
		For nCont := 1 To Len(aRet[4])
			aRet[4][nCont][9] := TRB->LOCACE
		Next
		dbCloseArea()
	EndIf
	
	If !Empty(cAlias)
		DbSelectArea(cAlias)
	Endif     

Else 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Possui a melhoria UPDGAC05                  ³
	//³Campos JMR_PUBLIC e JMS_PUBLIC foram criados³
	//³Fix U_FIX144126() foi executada             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//Alimenta a coluna de autores.
	For nI := 1 to len(aRet[4])
		if alltrim(aRet[4,nI,10]) == 'JM3'
		    aAdd(aRet[4,nI,4],{Posicione('JMF',1,xFilial('JMF')+ Posicione('JMR',3,xFilial('JMR')+aRet[4,nI,2],'JMR_AUTOR'),'JMF_NOME'),''})
		elseif alltrim(aRet[4,nI,10]) == 'JM5'
	   		aAdd(aRet[4,nI,4],{Posicione('JMF',1,xFilial('JMF')+ Posicione('JMS',3,xFilial('JMS')+aRet[4,nI,2],'JMS_AUTOR'),'JMF_NOME'),''})
		elseif lExistJMV
		 	aAdd(aRet[4,nI,4],{Posicione('JMF',1,xFilial('JMF')+ Posicione('JMV',1,xFilial('JMV')+aRet[4,nI,2],'JMV_AUTOR'),'JMF_NOME'),''})
		else
		 	aAdd(aRet[4,nI,4],{'',''})
		endif
	Next nI  
	
	//Alimenta a coluna de COD. LOCAIS E DESC LOCAIS
	For nI := 1 to len(aRet[4])
		cCodLoc := Posicione('JM1',3,xFilial('JM1')+aRet[4,nI,2],'JM1_LOCACE') 
		aAdd(aRet[4,nI,6],{cCodLoc,Posicione('JA3',1,xFilial('JA3')+cCodLoc,'JA3_DESLOC')})
	Next nI
	 
	//Coleta o total de exemplares existentes no cad acervos
	For nI := 1 to len(aRet[4])
	 	cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JM1')
	 	cQuery += " WHERE JM1_FILIAL = '" + xFilial('JM1') + "'"
	 	cQuery += " AND JM1_PUBLIC = '" + aRet[4,nI,2] + "'" 
	 	cQuery += " AND D_E_L_E_T_ <> '*' "  
	 	cQuery += " UNION ALL "
	 	cQuery += "SELECT COUNT(*) TOTAL FROM " + retsqlname('JMM') + " JMM "
		cQuery += " WHERE JMM.JMM_FILIAL = '"  + retsqlname('JMM') + "'" 
		cQuery += " AND JMM.JMM_PUBLIC = '" + aRet[4,nI,2] + "'" 
		cQuery += " AND JMM.JMM_DTENT = '        ' " 
		cQuery += " AND JMM.D_E_L_E_T_ <> '*' " 
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
	  	nTot := TRB->TOTAL
	  	aAdd(aRet[4,nI,7],{nTot})
	  	TRB->(dbSkip())
	  	aAdd(aRet[4,nI,8],{nTot-TRB->TOTAL})
	 	TRB->(dbCloseArea()) 		
	Next nI 

endif

CursorArrow()

Return(aRet)
             
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GACAnalit ³ Autor ³ Itamar Oliveira       ³ Data ³28/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Realiza a Pesquisa Analitica dos Tipos de Publicacao       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GACAnalit(cPublic, cCodLocal, cTipo)
Local aRet := {0, "", "", {}, {}}
Local cAlias := Alias()

If Empty(cPublic) .And. Empty(cCodLocal)
	Return({1, "AnalyticSearch", STR0001, {}, {}}) //"Nao foi informado nenhum campo para a pesquisa."
EndIf

dbSelectArea("JM0")
dbSetOrder(1)
If !dbSeek(xFilial("JM0")+cPublic)
	dbSelectArea(cAlias)
	Return({1, "AnalyticSearch", STR0002, {}, {}}) //"Nao foi encontrado nenhum resultado para a pesquisa selecionada."
EndIf

aRet[4] := Array(25)			// Dever ser a mesma estrutura de WSDetails
aRet[4][ 1] := Posicione("JM6", 1, xFilial("JM6")+JM0->JM0_GRUPO, "JM6->JM6_DESCRI")
aRet[4][ 2] := Posicione("JAG", 1, xFilial("JAG")+JM0->JM0_AREA, "JAG->JAG_DESC")
aRet[4][ 3] := JM0->JM0_TITULO
aRet[4][ 4] := JM0->JM0_TITORI
aRet[4][ 5] := JM0->JM0_SUBTIT
aRet[4][ 6] := Posicione("JM8", 1, xFilial("JM8")+JM0->JM0_COLEC, "JM8->JM8_DESCRI")
aRet[4][ 7] := Posicione("JMH", 1, xFilial("JMH")+JM0->JM0_ASSUNT, "JMH->JMH_DESCRI")
aRet[4][ 8] := JM0->JM0_ANO
aRet[4][ 9] := Posicione("JM9", 1, xFilial("JM9")+JM0->JM0_LOCAL, "JM9->JM9_DESCRI")
aRet[4][10] := Tabela("12", JM0->JM0_EST, .F.)
aRet[4][11] := Posicione("SYA", 1, xFilial("SYA")+JM0->JM0_PAIS, "SYA->YA_DESCR")
aRet[4][12] := Tabela("ID", JM0->JM0_IDIOMA, .F.)
aRet[4][13] := JM0->JM0_EMAIL
aRet[4][14] := JM0->JM0_SITE
aRet[4][15] := MSMM(JM0->JM0_CODSIN, 80)
aRet[4][16] := !Empty(JM0->JM0_BITMAP)
aRet[4][17] := MSMM(JM0->JM0_CODOBS, 80)
aRet[4][18] := MSMM(JM0->JM0_CODRES, 80)

aRet[4][19] := "" //JM3->JM3_ISBN
aRet[4][20] := {}

aRet[4][21] := "" //Posicione("SA2", 1, cExpr, "SA2->A2_NOME")

aRet[4][22] := "" //Tabela("26", JM3->JM3_INSTRU, .F.)
aRet[4][23] := .T. //JM3->JM3_ILUSTR == "1"
aRet[4][24] := 180 //"" //JM3->JM3_PAGINA
aRet[4][25] := Posicione("JA3", 1, xFilial("JA3")+cCodLocal, "JA3->JA3_DESLOC")

cExpr := cTipo + "->(FieldPos('" + cTipo + "_LIVRO'))"
If &cExpr > 0
	cQuery := "Select "
	cQuery += cTipo + "." + cTipo + "_LIVRO LIVRO "
	cQuery += "From "
	cQuery += RetSqlName(cTipo) + " " + cTipo + " "
	cQuery += "Where "
	cQuery += cTipo + "." + cTipo + "_PUBLIC = " + valtosql(cPublic)
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
	If TRB->(EOF())
		cLivro := ""
	Else             
		cLivro := TRB->LIVRO
	EndIf
	dbCloseArea()

	dbSelectArea("JMR")
	dbSetOrder(1)
	dbSeek(xFilial("JMR")+cLivro)
	While !EOF() .And. JMR->JMR_FILIAL+JMR->JMR_LIVRO == xFilial("JMR")+cLivro
		AAdd(aRet[4][20], {Posicione("JMF", 1, xFilial("JMF")+JMR->JMR_AUTOR, "JMF->JMF_NOME"), ACAX3Combo("JMR_TIPO", JMR->JMR_TIPO)})
		dbSkip()
	End
EndIf
aRet[5] := AClone(JM1Details(cPublic,"",cCodLocal))
Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³MontaQuery³ Autor ³ Itamar Oliveira       ³ Data ³22/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta as querys de retorno                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MontaQuery(aValores, cTab)
Local cQuery 	:= ""
Local nCont  	:= 0 
Local nAutor 	:= 0
Local nEditor	:= 0
Local nVolume	:= 0
Local nExempl	:= 0 
Local lPsqEditor:= .F.
Local lPsqAutor := .F.
Local lAssunto 	:= .F.  
Local lPesqDLoc:= .F. 
Local cExpressao:= ""
Local lExistJMV := TCCanOpen(RetSqlName("JMV"))
Local lAutorJM3 := (aValores:TypeSearch == 'JM3')
Local lAutorJM5 := (aValores:TypeSearch == 'JM5')
Local lAutorOut := len(aValores:TypeSearch) >= 12  //Todos os tipos de publicacao
Local cPrefixCpo	:= ''      					   //cPrefixCpo = String para tratativa de campos com alias de tamanho 3 (xxx_campo) e tamanho 2 (xx_campo)


//Coleta o prefixo dos campos da tabela cTAB
dbSelectArea("SX3") 
SX3->(dbSetOrder(2))	
cPrefixCpo := Iif(dbSeek(cTab+"_FILIAL"),cTab,substr(cTab,2,2))	


//Verifica se foi selecionado uma pesquisa pelo campo AUTOR ou por Campo da tabela de exemplares.
For nCont := 1 To Len(aValores:aValues)
	If aValores:aValues[nCont]:FIELD == "JMF_NOME"
		nAutor := nCont
	EndIf
	If Left(aValores:aValues[nCont]:FIELD, 3) == "JM1"
		nExempl := nCont
	EndIf
	If aValores:aValues[nCont]:FIELD == "JM1_VOLDES"         
		nVolume := nCont
	EndIf
	If aValores:aValues[nCont]:FIELD == "A2_NOME"
		nEditor := nCont
	EndIf
	If aValores:aValues[nCont]:FIELD == "JM0_ASSUNT"
		lAssunto := .T.
	EndIf
	If aValores:aValues[nCont]:FIELD == "JM1_DESLOC"
		lPesqDLoc := .T.
	EndIf
Next

//Remocao do identificador "AS" para que a query seja compativel com Oracle/IBM_DB2
cQuery := "SELECT "
cQuery += "JM0.JM0_TITULO  TITULO, "
cQuery += "JM0.JM0_PUBLIC  PUBLICA, "
cQuery += "JM2.JM2_DESCRI  TIPOPUBL, "
cQuery += "JM0.JM0_ANO  ANO, "
cQuery += "'" + cTab + "'  TABELA " 
cQuery += "FROM "
cQuery += RetSQLName("JM0") + " JM0, " 
cQuery += RetSQLName("JM1") + " JM1, " 
cQuery += RetSQLName("JM2") + " JM2, " 
cQuery += RetSQLName(cTab) + " " + cTab + " "

If nEditor > 0 
	//Se possui campo para consulta por editora, faz o "FROM" da tabela.
	cExpressao := cTab + "->(FieldPos('" + cPrefixCpo + "_EDITOR'" + ") > 0) .And. "
	cExpressao += cTab + "->(FieldPos('" + cPrefixCpo + "_EDILOJ'" + ") > 0) "
	If &cExpressao
		cQuery += ", " + RetSQLName("SA2") + " SA2 "
		lPsqEditor := .T.
	EndIf
EndIf

If nAutor > 0
	if cTab == 'JM3'
		cExpressao := cTab + "->(FieldPos('" + cPrefixCpo + "_LIVRO'" + ") > 0) "
	elseif cTab == 'JM5'
		cExpressao := cTab + "->(FieldPos('" + cPrefixCpo + "_DOCUM'" + ") > 0) "
	elseif lExistJMV
		cExpressao := cTab + "->(FieldPos('" + cPrefixCpo + "_PUBLIC'" + ") > 0) "	
	endif
	
	If !Empty(cExpressao) .and. &(cExpressao) .and. cTab == 'JM3'
		cQuery += ", " + RetSQLName("JMR") + " JMR "
		cQuery += ", " + RetSQLName("JMF") + " JMF "
		lPsqAutor := .T.
	elseif !Empty(cExpressao) .and. &(cExpressao) .and. cTab == 'JM5'
		cQuery += ", " + RetSQLName("JMS") + " JMS "
		cQuery += ", " + RetSQLName("JMF") + " JMF "
		lPsqAutor := .T. 
	elseif lExistJMV 
		cQuery += ", " + RetSQLName("JMV") + " JMV "
		cQuery += ", " + RetSQLName("JMF") + " JMF "
		lPsqAutor := .T.
	EndIf
EndIf

If nVolume > 0 
	cQuery += ", " + RetSqlName("JMC") + " JMC "
EndIf
	
If lAssunto
	cQuery += ", " + RetSqlName("JMH") + " JMH "
EndIf 

if lPesqDLoc
	cQuery += ", " + RetSqlName("JA3") + " JA3 "
endif

cQuery += "WHERE "

cQuery += "JM0.D_E_L_E_T_ <> '*' AND "
cQuery += "JM1.D_E_L_E_T_ <> '*' AND "
cQuery += "JM2.D_E_L_E_T_ <> '*' AND " 
cQuery += cTab + ".D_E_L_E_T_ <> '*' AND "

If lPsqEditor
	cQuery += "SA2.D_E_L_E_T_ <> '*' AND "
EndIf 

If lPsqAutor
	If cTab == 'JM3'
		cQuery += "JMR.D_E_L_E_T_ <> '*' AND "
	elseif cTab == 'JM5'
		cQuery += "JMS.D_E_L_E_T_ <> '*' AND "
	elseif lExistJMV
		cQuery += "JMV.D_E_L_E_T_ <> '*' AND " 	
	endif
	cQuery += "JMF.D_E_L_E_T_ <> '*' AND "
EndIf                                     
If nVolume > 0 
	cQuery += "JMC.D_E_L_E_T_ <> '*' AND "
EndIf
If lAssunto
	cQuery += "JMH.D_E_L_E_T_ <> '*' AND "
EndIf 

If lPesqDLoc
  	cQuery += "JA3.D_E_L_E_T_ <> '*' AND "
Endif

cQuery += "JM0.JM0_FILIAL='" + xFilial("JM0")+ "' AND "
cQuery += "JM1.JM1_FILIAL='" + xFilial("JM1")+ "' AND "
cQuery += "JM2.JM2_FILIAL='" + xFilial("JM2")+ "' AND "  
cQuery += cTab + "." + cPrefixCpo + "_FILIAL = '" + xFilial(cTab)+ "' AND "

If lPsqEditor
	cQuery += "SA2.A2_FILIAL='" + xFilial("SA2")+ "' AND "
EndIf     


If lPsqAutor                    
   	if cTab == 'JM3'
   		cQuery += "JMR.JMR_FILIAL='" + xFilial("JMR")+ "' AND "
	elseif cTab == 'JM5'
		cQuery += "JMS.JMS_FILIAL='" + xFilial("JMS")+ "' AND "
	Elseif lExistJMV
	 	cQuery += "JMV.JMV_FILIAL='" + xFilial("JMV")+ "' AND " 
	Endif
	cQuery += "JMF.JMF_FILIAL='" + xFilial("JMF")+ "' AND " 
EndIf   
 
If nVolume > 0                       
	cQuery += "JMC.JMC_FILIAL='" + xFilial("JMC")+ "' AND "
EndIf 

If lAssunto
	cQuery += "JMH.JMH_FILIAL='" + xFilial("JMH")+ "' AND "
EndIf

if lPesqDLoc
	cQuery += "JA3.JA3_FILIAL='" + xFilial("JA3")+ "' AND "
endif

//Relacionamentos
If nExempl > 0
	cQuery += "JM0.JM0_PUBLIC = JM1.JM1_PUBLIC AND "
EndIf      

If lAssunto
	cQuery += " JM0.JM0_ASSUNT = JMH.JMH_ASSUNT AND "
EndIf

cQuery += " JM0.JM0_TPPUBL = JM2.JM2_ALIAS AND "

If cTab <> 'SA2'
	cQuery += " JM0.JM0_PUBLIC = " + cTab + "." + cPrefixCpo + "_PUBLIC AND "
Endif

If lPsqEditor
	cQuery += cTab + "." + cPrefixCpo  + "_EDITOR = SA2.A2_COD AND "
	cQuery += cTab + "." + cPrefixCpo  + "_EDILOJ = SA2.A2_LOJA AND "
EndIf
If lPsqAutor
	if alltrim(cTab) == 'JM3'
		cQuery += cTab + "." + cPrefixCpo + "_LIVRO = JMR.JMR_LIVRO AND "
		cQuery += "JMR.JMR_AUTOR = JMF.JMF_AUTOR AND "
	elseif alltrim(cTab) == 'JM5'
		cQuery += cTab + "." + cPrefixCpo + "_DOCUM = JMS.JMS_DOCUM AND "
		cQuery += "JMS.JMS_AUTOR = JMF.JMF_AUTOR AND "
	elseif lExistJMV
		cQuery += cTab + "." + cPrefixCpo + "_PUBLIC = JMV.JMV_PUBLIC AND "
		cQuery += "JMV.JMV_AUTOR = JMF.JMF_AUTOR AND "                
	endif
EndIf               


If nVolume > 0 
	cQuery += " JM1.JM1_VOLUME = JMC.JMC_VOLUME AND "
EndIf

If lPesqDLoc
     cQuery += " JM1.JM1_LOCACE = JA3.JA3_CODLOC AND "
Endif

cQuery += "JM0.JM0_TPPUBL = '" + cTab + "' "
                          
//Monta condicoes LIKE especificadas na tela de pesquisa
For nCont := 1 To Len(aValores:aValues)
	cCampo := ""
	If aValores:aValues[nCont]:FIELD == "JM1_VOLDES"
		cCampo := "JMC.JMC_DESCRI"
	ElseIf aValores:aValues[nCont]:FIELD == "JM0_ASSUNT"
		cCampo := "JMH.JMH_DESCRI"
	Elseif aValores:aValues[nCont]:FIELD == "JM1_DESLOC"
		cCampo := "JA3.JA3_DESLOC"	
	Else
		If aValores:aValues[nCont]:FIELD != "JMF_NOME" .Or. lPsqAutor
			If Len(Left(aValores:aValues[nCont]:FIELD, At("_", aValores:aValues[nCont]:FIELD)-1)) == 2
				cCampo := "S" + Left(aValores:aValues[nCont]:FIELD, At("_", aValores:aValues[nCont]:FIELD)-1) + "." + aValores:aValues[nCont]:FIELD
			else
				cCampo := Left(aValores:aValues[nCont]:FIELD, At("_", aValores:aValues[nCont]:FIELD)-1) + "." + aValores:aValues[nCont]:FIELD
			EndIf
		EndIf
	EndIf

	If cCampo != ""
		cQuery += TrataLIKE(	aValores:aValues[nCont]:SEARCHEXAC,;
							 	cCampo,;
							 	aValores:aValues[nCont]:VALUE )
	Else
		cQuery := ""
	EndIf
Next

If cQuery != ""
	cQuery += " Group by JM0.JM0_TITULO, JM0.JM0_PUBLIC, JM2.JM2_DESCRI, JM0.JM0_ANO"
EndIf

Return cQuery

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GACSearchNew³ Autor ³ Itamar Oliveira     ³ Data ³29/12/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna se utiliza a nova versao da pesquisa ou nao        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GACSearchNew()
Local lRet 	:= .F.
Local _aArea:= GetArea()	

If TCCanOpen(RetSQLName("JMU")) .And. JMU->( FieldPos("JMU_USAPSQ") > 0 )
	lRet := .T.
EndIf

RestArea(_aArea)
Return lRet

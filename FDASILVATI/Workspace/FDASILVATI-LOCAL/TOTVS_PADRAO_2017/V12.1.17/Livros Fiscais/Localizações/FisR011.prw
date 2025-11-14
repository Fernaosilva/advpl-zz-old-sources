#include "RwMake.ch"
#Include "Protheus.ch"
#Include "TopConn.ch"
#Include "FisR011.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma      ³  FisR011   º Autor ³ Rodrigo M. Pontes  º Data ³  30/11/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao     ³Relatorio de impressão dos livros fiscais do Peru. Relatorio  º±±
±±º              ³de registro de vendas e ingressos.	                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso           ³FisR011                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºLuis Enríquez ³ 13-01-2017 ³ SERINN001-744 ³ Se realiza merge para modificar º±±
±±º              ³            ³               ³ craeación de tabla temporal comoº±±
±±º              ³            ³               ³ para CTREE y se elimina la fun- º±±
±±º              ³            ³               ³ ción AjustaSX1.                 º±±
±±ºjonathan glez ³ 06-02-2018 ³ DMINA-762     ³ Se realiza homologacion de los  º±±
±±º              ³            ³               ³ Libros de Ventas para Perú de 11º±±
±±º              ³            ³               ³ vs 12.                          º±±
±±ºgSantacruz    ³ 21-04-2018 ³ DMINA-2739    ³ Se inicializa la variable  los  º±±
±±º              ³            ³               ³ cTipoDoc_Anu para Perú          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FISR011()
Local clPerg	:= "FISR011"
Local olReport
Local cSerieSF3 := 0

Private npPag     := 0
Private lCpDoc    := SF3->(FieldPos("F3_TPDOC"))>0
Private oTmpTable := Nil
Private aOrdem    := {}
Private aEstTRI   := {}
Private lSer3     := SFP->(FieldPos("FP_YSERIE"))>0 //impresion de la serie 2 ( factura electrocnica - Peru )
Private cLivFisV  := ALLTRIM(SUPERGETMV("MV_LIVFISV", .T., "1")) //Num. Impuesto de conceptos Tributarios

// Determina o uso dos campos _SERIE2 para o Peru
Private lSerie2 := SF1->(FieldPos("F1_SERIE2")) > 0 .and.;
SF2->(FieldPos("F2_SERIE2")) > 0 .and.;
SF3->(FieldPos("F3_SERIE2")) > 0 .and.;
GetNewPar("MV_LSERIE2",.F.)
Private lSerOri := SF1->(FieldPos("F1_SERORI")) > 0 .and.;
                  SF2->(FieldPos("F2_SERORI")) > 0 .and.;
                  SF3->(FieldPos("F3_SERORI")) > 0

	/*ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³| mv_par01 - Data inicial?  - Data inicial dos livros fiscais   |³
	³| mv_par02 - Data Final? - Data final dos livros fiscais        |³
	³| mv_par03 - Imprime paginas? - se imprime nº de pag ou não     |³
	||         [1] - Sim	(Imprime Pagina)			              ||
	||         [2] - Não (Não Imprime Pagina)		                  ||
	³| mv_par04 - N. Pag. Inicial? - Nº da pag. que se deve iniciar  ||
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ*/

	Pergunte(clPerg,.F.)
	olReport := FLivFis011(clPerg)
	olReport:SetParam(clPerg)
	olReport:PrintDialog()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FLivFis011³ Autor ³ Rodrigo M. Pontes     ³ Data | 30/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criação do objeto TReport para a impressão do relatorio.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FLivFis011(ExpC1)           				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Perguntas dos parametros                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      |FisR011                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function FLivFis011(clPerg)
Local clNomProg	 := FunName()
Local clTitulo 	 := STR0001 //Registros de Vendas e Ingressos
Local clDesc   	 := STR0002 //Relatorio de registros de Vendas e Ingressos

	npPag  := mv_par04

	olReport := TReport():New(clNomProg,clTitulo,clPerg,{|olReport| FImpLivFis(olReport)},clDesc)
	olReport:SetLandscape()			 // Formato paisagem
	olReport:oPage:nPaperSize := 8 	 // Impressão em papel A3
	olReport:lHeaderVisible   := .F. // Não imprime cabeçalho do protheus
	olReport:lFooterVisible   := .F. // Não imprime rodapé do protheus
	olReport:lParamPage       := .F. // Não imprime pagina de parametros

Return olReport

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FImpLivFis³ Autor ³ Rodrigo M. Pontes     ³ Data | 30/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressão do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FImpLivFis(ExpC1)           				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Objeto tReport                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      |FisR011                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function FImpLivFis(olReport)
Local nI    	:= 0
Local nlExpo	:= 0 //Total de exportação
Local nlBase	:= 0 //Total de base do imposto
Local nlExon	:= 0 //Total (isento do IGV e Exonerada)
Local nlInaf	:= 0 //Total (isento do IGV e Inafecta)
Local nlIsc		:= 0 //Total do Valor de ISC
Local nlIgv		:= 0 //Total do Valor de IGV
Local nlTrib	:= 0 //Total outros tributados
Local nlValC	:= 0 //Total do Valor total do documento
Local nColT		:= 0 //Coluna de impressão do total
Local nLinT		:= 0 //Linha de impressão do total
Local nLinP		:= 0 //Linha de impressão do total parcial
Local nColP		:= 0 //Coluna de impressão do total parcial
Local nlExpoPar	:= 0 //Total parcial de exportação
Local nlBasePar	:= 0 //Total parcial de base do imposto
Local nlExonPar	:= 0 //Total parcial (isento do IGV e Exonerada)
Local nlInafPar	:= 0 //Total parcial (isento do IGV e Inafecta)
Local nlIscPar	:= 0 //Total parcial do Valor de ISC
Local nlIgvPar	:= 0 //Total parcial do Valor de IGV
Local nlTribPar	:= 0 //Total parcial outros tributados
Local nlValCPar	:= 0 //Total parcial do Valor total do documento
Local nlF3Base	:= 0 //Recebe o valor da base imponible
Local nReg		:= 0 //Contador de registros
Local nlTotReg	:= 0 //Total de registros
Local nlTotRel	:= 0 //Total geral de registros
Local nlTotPag	:= 77 //80
Local nCol		:= 0
Local i			:= 0
Local clSql		:= ""
Local cTpDoc	:= ""
Local dDtEmis	:= Ctod("  /  /  ")
Local lCodSf1	:= .F.
Local lCodSf2	:= .F.
Local lNotOri	:= .F.
Local nSinal	:= 1
Local cCorrela	:= ""
Local aFiliais	:= MatFilCalc(MV_PAR05 == 1) //Seleciona Filiais
Local lUsaNewKey := TamSX3("F3_SERIE")[1] == 14
Local nT:=1
Local lBrinde:= .F.
Local lImpri := .T.
Local nValcont:= 0

	// Caso o usuario clicar em imprimir direto sem passar pela tela de parametros, as Datas estao vindo numericas.
	If Type("mv_par01") != "D"
		DbSelectArea("SX1")
		DbSetOrder(1)
		If DbSeek(PadR("FISR011",10)+"01")
			mv_par01	:= StoD(X1_CNT01)
		EndIf
		If DbSeek(PadR("FISR011",10)+"02")
			mv_par02	:= StoD(X1_CNT01)
		EndIf
	Endif

	DbSelectArea("SX3")
	SX3->(DbSetOrder(2))
	If DbSeek("F1_TPDOC")
		lCodSf1:=.T.
	Endif
	If DbSeek("F2_TPDOC")
		lCodSf2:=.T.
	Endif

	//Query para trazer o campo de "Outros Tributos"
	clSql := "SELECT DISTINCT CASE WHEN F3_DTCANC = ' '"
	clSql += "       THEN D2_BASIMP"+cLivFisV + " "
	clSql += "       ELSE 0"
	clSql += "       END AS TRIBUTO"
	clSql += " ,     F3_NFISCAL"

	If lSerie2
		clSql += " , F3_SERIE2"
	EndIf
	If lSerOri
	    clSql += " , F3_SERORI"
	EndIf

	clSql +=" , F3_SERIE"
	clSql += " ,     F3_CLIEFOR"
	clSql += " ,     F3_LOJA"
	clSql += " FROM " + RetSqlName("SF3") + " F3"
	clSql += " LEFT JOIN " + RetSqlName("SD2") + " D2"
	clSql += " ON ( D2_DOC = F3_NFISCAL"
	clSql += " AND D2_SERIE = F3_SERIE"
	clSql += " AND D2_CLIENTE = F3_CLIEFOR"
	clSql += " AND D2_LOJA = F3_LOJA"
	clSql += " AND D2_ESPECIE = F3_ESPECIE"
	clSql += " AND D2_FILIAL  = F3_FILIAL "
	clSql += " AND D2_TES  = F3_TES "
	clSql += " AND D2.D_E_L_E_T_ = ' ' "

	If (TcSrvType()=="AS/400")
		clSql += " AND D2.@DELETED@ <> '*' ) "
	Else
		clSql += " AND D2.D_E_L_E_T_ <> '*' ) "
	Endif

	clSql += " WHERE (F3_BASIMP"+cLivFisV + " > 0 AND D2_BASIMP"+cLivFisV + "  > 0) "
	clSql += " AND F3_TIPOMOV = 'V'
	clSql += " AND ( F3_FILIAL = '"+Space(TamSX3("F3_FILIAL")[1])+"'"

	For nI:=1 To Len(aFiliais)
		If aFiliais[nI,1]
			clSql += " OR F3_FILIAL = '"+aFiliais[nI,2]+"'"
		EndIf
	Next nI

	clSql += " )"

	If (TcSrvType()=="AS/400")
		clSql += " AND F3.@DELETED@ <> '*'"
	Else
		clSql += " AND F3.D_E_L_E_T_ <> '*'"
	Endif

	If lCpDoc
		clSql += "AND (F3.F3_TPDOC <> '') "
	EndIf

	clSql += " AND F3_ENTRADA BETWEEN '" + DtoS(mv_par01) + "' AND '" + DtoS(mv_par02) + " '"
	clSql += " GROUP BY F3_NFISCAL"
	clSql += " ,        F3_DTCANC"
	clSql += " ,        F3_SERIE"

	If lSerie2
		clSql += " , F3_SERIE2"
	EndIf
	If lSerOri
	    clSql += " , F3_SERORI"
	EndIf

	clSql += " ,        F3_CLIEFOR"
	clSql += " ,        F3_LOJA"
	clSql += " ,        D2_BASIMP"+cLivFisV + " "
	clSql += " ORDER BY F3_NFISCAL"

	TcQuery clSql New Alias "TRI"
	TCSetField("TRI","D2_BASIMP"+cLivFisV,"N",14,2)
	TCSetField("TRI","TRIBUTO","N",14,2)

	aEstTRI := TRI->(dbStruct()())
	aOrdem	:=	{"F3_NFISCAL","F3_SERIE","F3_CLIEFOR","F3_LOJA"}

	oTmpTable := FWTemporaryTable():New("TRIB")
	oTmpTable:SetFields( aEstTRI )
	oTmpTable:AddIndex("IN1", aOrdem)
	oTmpTable:Create()

	DbSelectArea("TRI")
	TRI->(DbGoTop())
	Do While TRI->(!Eof())
		RecLock("TRIB",.T.)
			TRIB->TRIBUTO	  := TRI->TRIBUTO
			TRIB->F3_NFISCAL  := TRI->F3_NFISCAL
			TRIB->F3_SERIE2	  := TRI->F3_SERIE2
			TRIB->F3_SERORI	  := TRI->F3_SERORI
			TRIB->F3_SERIE	  := TRI->F3_SERIE
			TRIB->F3_CLIEFOR  := TRI->F3_CLIEFOR
			TRIB->F3_LOJA	  := TRI->F3_LOJA
		TRIB->(MsUnlock())
		TRI->(dbSkip())
	EndDo
	TRI->(DbCloseArea())

	//Query de todos os campos, exceto Outros tributos
	clSql := "SELECT DISTINCT F3_ESPECIE"
	clSql += " ,     F3_EMISSAO"

	//Alteração realizada em 21/03/13 para atender OAS - Antonio
	//Imprimir anulado no vencimento da fatura.
	clSql += " ,     CASE WHEN F3_DTCANC =  ' '"
	clSql += "       THEN E1_VENCREA "
	clSql += "       ELSE 'Anulado       '"
	clSql += "       END AS E1_VENCREA "

	If !lCodSf2
		clSql += " ,     CCL_CODGOV"
	Else
	    clSql += " ,     CASE WHEN F3_DTCANC =  ' '    AND  F3_TIPO='D' "
	    clSql += "       THEN F1_TPDOC
	    clSql += "       WHEN F3_DTCANC =  ' '    AND  F3_TIPO IN ('N','C') "
	    clSql += "       THEN F2_TPDOC
	    clSql += "       ELSE '01' "
	    clSql += "       END AS CCL_CODGOV "
	EndIf

	If lUsaNewKey
		clSql += " ,   F3_SDOC"
	Endif

	If lSerie2
		clSql += " , F3_SERIE2"
	EndIf
	If lSerOri
	    clSql += " , F3_SERORI"
	EndIf
	If lCpDoc
		clSql += " ,     F3_TPDOC"
	EndIf

	clSql += " ,     F3_FILIAL"
	clSql += " ,     F3_SERIE"
	clSql += " ,     F3_NFISCAL"
	clSql += " ,     F3_CLIEFOR"
	clSql += " ,     F3_LOJA"

	// Alteração realizada em 06/02/13 para atender OAS - Regiane
	// Para NFs canceladas é preciso trazer o correlativo do CT2 atraves do campo CT2_KEY que usa o TIPO
	clSql += " ,     F3_TIPO "

	//Alteração realizada em 08/02/13 para atender OAS - Regiane
	//Analisando o documento com o layout do TXT concluimos ser melhor imprimir o nome sempre
	clSql += " ,     A1_NOME "
	clSql += " ,     A1_EST "

	//Alteração realizada em 08/02/13 para atender OAS - Regiane
	//Analisando o documento com o layout do TXT concluimos ser melhor imprimir o nome sempre
	clSql += " ,     CASE WHEN F3_DTCANC =  ' '"
	clSql += "       THEN F2_NODIA"
	clSql += "       ELSE '   '  "
	clSql += "       END AS F2_NODIA"
	clSql += " ,     CASE WHEN F3_DTCANC = ' '"
	clSql += "       THEN F1_NODIA"
	clSql += "       ELSE '   '  "
	clSql += "       END AS F1_NODIA"
	clSql += " ,     CASE WHEN F3_DTCANC = ' '"
	clSql += "       THEN A1_TIPDOC "
	clSql += "       ELSE A1_TIPDOC "
	clSql += "       END AS A1_TIPDOC "

	//Alteração realizada em 08/02/13 para atender OAS - Regiane
	//Analisando o documento com o layout do TXT concluimos ser melhor imprimir o CGC sempre
	clSql += " ,     CASE WHEN F3_DTCANC =  ' '"
	clSql += "       THEN A1_CGC"
	clSql += "       ELSE 'Anulado       '"
	clSql += "       END AS A1_CGC"
	clSql += " ,     CASE WHEN F3_DTCANC =  ' '"
	clSql += "       THEN A1_PFISICA "
	clSql += "       ELSE 'Anulado       ' "
	clSql += "       END AS A1_PFISICA "

	//Alteração realizada em 08/02/13 para atender OAS - Regiane
	//Analisando o documento com o layout do TXT concluimos ser melhor imprimir o nome sempre
	clSql += " ,     CASE WHEN (F3_DTCANC = ' ' AND A1_EST = 'EX')                      THEN SUM(F3_VALCONT) ELSE 0 END AS EXPORTACAO "
	clSql += " ,     CASE WHEN F3_DTCANC = ' '  AND A1_EST<>'EX' AND F4_CALCIGV = '1'    THEN SUM(F3_BASIMP1) ELSE 0 END AS F3_BASIMP1 "
	clSql += " ,     CASE WHEN F3_DTCANC = ' '  AND A1_EST<>'EX' AND F4_CALCIGV = '1'    THEN SUM(F3_BASIMP2) ELSE 0 END AS F3_BASIMP2 "
	clSql += " ,     CASE WHEN F3_DTCANC = ' '  AND F4_CALCIGV = '2'  AND A1_EST<>'EX'   THEN SUM(F3_EXENTAS) ELSE 0 END AS EXONERADA "
	clSql += " ,     CASE WHEN F3_DTCANC = ' '  AND F4_CALCIGV = '3'  AND A1_EST<>'EX'   THEN SUM(F3_EXENTAS) ELSE 0 END AS INAFECTA "
	clSql += " ,     CASE WHEN F3_DTCANC = ' '  THEN SUM(F3_VALIMP2)  ELSE 0  END AS F3_VALIMP2 "
	clSql += " ,     CASE WHEN F3_DTCANC = ' '  THEN SUM(F3_VALIMP1)  ELSE 0  END AS F3_VALIMP1 "
	clSql += " ,     CASE WHEN F3_DTCANC = ' '  THEN SUM(F3_VALCONT)  ELSE 0  END AS F3_VALCONT "
	clSql += " ,     CASE WHEN F3_DTCANC = ' '  THEN F2_TXMOEDA       ELSE 0  END AS F2_TXMOEDA "
	clSql += " ,     (SELECT COUNT(*) FROM " + RetSqlName("SF3") + " ) AS CONTREG"
	clSql += " FROM      " + RetSqlName("SF3") + " F3"
	clSql += " LEFT JOIN " + RetSqlName("SE1") + " E1"
	clSql += " ON ( E1_NUM = F3_NFISCAL"
	clSql += " AND E1_PREFIXO = F3_SERIE"
	clSql += " AND E1_CLIENTE = F3_CLIEFOR"
	clSql += " AND E1_LOJA = F3_LOJA"
	clSql += " AND E1_TIPO IN ('NF','NCC','NDC')  "

	// Alteração realizada em 01/02/13 para atender OAS - Regiane
	clSql += " AND E1_FILIAL = F3_FILIAL "

	If (TcSrvType()=="AS/400")
		clSql += " AND E1.@DELETED@ <> '*' ) "
	Else
		clSql += " AND E1.D_E_L_E_T_ <> '*' ) "
	Endif

	If !lCodSf2
		clSql += " LEFT JOIN " + RetSqlName("CCM") + " CCM"
		clSql += " ON ( CCM_COD42 = F3_ESPECIE"
		clSql += " AND CCM_FILIAL = '" + xFilial("CCM") + "'"

		If (TcSrvType()=="AS/400")
			clSql += " AND CCM.@DELETED@ <> '*' ) "
		Else
			clSql += " AND CCM.D_E_L_E_T_ <> '*' ) "
		Endif

		clSql += " LEFT JOIN " + RetSqlName("CCL") + " CCL"
		clSql += " ON ( CCL_CODIGO = CCM_CODGOV"
		clSql += " AND CCL_FILIAL = '" + xFilial("CCL") + "'"

		If (TcSrvType()=="AS/400")
			clSql += " AND CCL.@DELETED@ <> '*' ) "
		Else
			clSql += " AND CCL.D_E_L_E_T_ <> '*' ) "
		Endif
	Endif

	clSql += " LEFT JOIN " + RetSqlName("SA1") + " A1"
	clSql += " ON ( A1_COD = F3_CLIEFOR"
	clSql += " AND A1_LOJA = F3_LOJA"
	clSql += " AND A1_FILIAL = '" + xFilial("SA1") + "'"

	If (TcSrvType()=="AS/400")
		clSql += " AND A1.@DELETED@ <> '*' ) "
	Else
		clSql += " AND A1.D_E_L_E_T_ <> '*' ) "
	Endif

	clSql += " LEFT JOIN " + RetSqlName("SF4") + " F4"
	clSql += " ON ( F4_CODIGO = F3_TES"
	clSql += " AND F4_FILIAL = '" + xFilial("SF4") + "'"

	If (TcSrvType()=="AS/400")
		clSql += " AND F4.@DELETED@ <> '*' ) "
	Else
		clSql += "  AND F4.D_E_L_E_T_ <> '*' ) "
	Endif

	clSql +=  " LEFT JOIN " + RetSqlName("SF2") + " F2 ON( F2_DOC = F3_NFISCAL AND F2_SERIE = F3_SERIE AND F2_ESPECIE = F3_ESPECIE AND F2_CLIENTE = F3_CLIEFOR AND F2_LOJA = F3_LOJA AND F2_FILIAL = F3_FILIAL AND F2.D_E_L_E_T_ = ' '   ) "
	clSql +=  " LEFT JOIN " + RetSqlName("SF1") + " F1 ON( F1_DOC = F3_NFISCAL AND F1_SERIE = F3_SERIE AND F1_ESPECIE = F3_ESPECIE AND F1_FORNECE = F3_CLIEFOR AND F1_LOJA = F3_LOJA AND F1_FILIAL = F3_FILIAL AND F1.D_E_L_E_T_ = ' '   ) "

	If !lCodSf2
		clSql += " WHERE ((F3_TIPOMOV = 'V'  AND F3_ESPECIE = 'NF') "
		clSql += " OR (F3_TIPOMOV = 'C' AND F3_FORMUL = 'S' AND F3_ESPECIE <> 'NF' ) "
		clSql += " OR (F3_TIPOMOV = 'V'  AND F3_FORMUL = 'S' AND F3_ESPECIE <> 'NF') )"
	Else
		clSql += " WHERE ((F3_TIPOMOV = 'V'  ) "
		clSql += " OR (F3_TIPOMOV = 'C' AND F3_FORMUL = 'S' ) "
		clSql += " OR (F3_TIPOMOV = 'V' AND F3_FORMUL = 'S' ) )"
	Endif

	clSql += " AND ( F3_FILIAL = '"+Space(TamSX3("F3_FILIAL")[1])+"'"

	For nI:=1 To Len(aFiliais)
		If aFiliais[nI,1]
			clSql += " OR F3_FILIAL = '"+aFiliais[nI,2]+"'"
		EndIf
	Next nI

	clSql += " )"

	If (TcSrvType()=="AS/400")
		clSql += " AND F3.@DELETED@ <> '*'"
	Else
		clSql += " AND F3.D_E_L_E_T_ <> '*'"
	Endif

	clSql += " AND F3_ENTRADA BETWEEN '" + DtoS(mv_par01) + "' AND '" + DtoS(mv_par02) + " '"

	//Alterado em 05/02/13 por Regiane - para atender o projeto da OAS - Peru (segundo a consultoria este relatorio deve sair por ordem de correlativo e emissão)
	// como buscamos no CT2 o correlativo para as NFs canceladas é preciso apresentar no group by os 2 campos F2_NODIA e CT2_NODIA
	clSql += " GROUP BY F2_NODIA"
	clSql += " ,     F1_NODIA"
	clSql += " ,     F3_EMISSAO"
	clSql += " ,     F3_NFISCAL"
	clSql += " ,     F3_FILIAL"
	clSql += " ,     F3_SERIE"

	If lUsaNewKey
		clSql += " ,     F3_SDOC"
	EndIf
	If lSerie2
		clSql += " , F3_SERIE2"
	EndIf
	If lSerOri
	    clSql += " , F3_SERORI"
	EndIf

	clSql += " ,     F3_CLIEFOR"
	clSql += " ,     F3_LOJA"
	clSql += " ,     F3_DTCANC"
	clSql += " ,     E1_VENCREA"

	If !lCodSf2
		clSql += " ,     CCL_CODGOV"
	Else
		clSql += " ,     F2_TPDOC"
		clSql += " ,     F1_TPDOC"
	Endif

	clSql += " ,     A1_TIPDOC"
	clSql += " ,     A1_CGC"
	clSql += " ,     A1_PFISICA"
	clSql += " ,     A1_NOME"
	clSql += " ,     A1_EST"
	clSql += " ,     F2_TXMOEDA"
	clSql += " ,     F4_CALCIGV"
	clSql += " ,     F3_ESPECIE"
	clSql += " ,     F3_TIPO"

	If lCpDoc
		clSql += " ,     F3_TPDOC"
	EndIf

	clSql += " ORDER BY CCL_CODGOV,F3_SERIE, F3_NFISCAL "

	TcQuery clSql New Alias "PER"

	TCSetField("PER","F3_EMISSAO","D")
	TCSetField("PER","E1_VENCREA","D")
	TCSetField("PER","F3_BASIMP1","N",14,2)
	TCSetField("PER","F3_BASIMP2","N",14,2)
	TCSetField("PER","F3_EXENTAS","N",14,2)
	TCSetField("PER","F3_VALIMP1","N",14,2)
	TCSetField("PER","F3_VALIMP2","N",14,2)
	TCSetField("PER","F3_VALCONT","N",14,2)

	//IMPRESSAO
	DbSelectArea("PER")
	If PER->(!EOF())
		FCabR011(olReport,nCol) //Impressão do cabeçalho
		While PER->(!EOF())
			nReg++
			PER->(DbSkip())
		Enddo
	Endif

	If alltrim(STR(MV_PAR06)) $ "1|3"

		PER->(dbGoTop())
		olReport:SetMeter(RecCount())
		While PER->(!Eof())

			If olReport:Cancel()
				Exit
			EndIf

			If	lImpri
				nlTotRel++
			 	lImpri:=.F.
			EndIf

			cCorrela:= Iif(alltrim(PER->F3_ESPECIE) $ "NF|NDC|NCE|NCP|NDI",PER->F2_NODIA,PER->F1_NODIA)
			IF EMPTY(cCorrela)
			   cCorrela :=BuscaCorre(PER->F3_FILIAL,PER->F3_NFISCAL,PER->F3_SERIE,PER->F3_CLIEFOR,PER->F3_LOJA,PER->F3_EMISSAO)
				If EMPTY(cCorrela)
					cCorrela := "          "
				EndIf
			ENDIF

			nSinal   := Iif(("NC"$PER->F3_ESPECIE .OR. PER->CCL_CODGOV=='25' ),-1,1)
		    cFil    := PER->F3_FILIAL
		    cNFiscal := PER->F3_NFISCAL
		    cSerie   := PER->F3_SERIE
		    cClifor  := PER->F3_CLIEFOR
		    cLoja    := PER->F3_LOJA
		    cEspecie := PER->F3_ESPECIE
		    cNome    := PER->A1_NOME
		    cCGC     := PER->A1_CGC
		    cPessFis := PER->A1_PFISICA
		    cTipoDoc := PER->A1_TIPDOC
		    cCodGov  := PER->CCL_CODGOV
		    dEmissao := PER->F3_EMISSAO
            cTipoDoc_Anu:=''
		    If lCpDoc
		    	cTipoDoc_Anu:=PER->F3_TPDOC
		    EndIf

		   lBrinde:= .F.
		   IF ALLTRIM( cCGC)<>'Anulado'
			   	nValcont1 := PER->F3_VALCONT-(PER->EXONERADA+PER->F3_BASIMP1+PER->F3_BASIMP2+PER->F3_VALIMP2+PER->F3_VALIMP1+PER->EXPORTACAO+PER->INAFECTA)
			    nTxMoeda  := PER->F2_TXMOEDA
			    nExporta  := PER->EXPORTACAO
			    nExonera  := PER->EXONERADA
			    nInafecta := PER->INAFECTA
			    nValimp2  := PER->F3_VALIMP2
			    nValimp1  := PER->F3_VALIMP1
		   		nBase1    := PER->F3_BASIMP1
			    nBase2    := PER->F3_BASIMP2
			    nValcont  := 0
		   Else
		   		nValcont  := 0
			    nTxMoeda  := 0
			    nExporta  := 0
			    nExonera  := 0
			    nInafecta := 0
			    nValimp2  := 0
			    nValimp1  := 0
				nBase1    := 0
		    	nBase2    := 0
		   EndIf

			dVenctoRe:=PER->E1_VENCREA
			cSer2:=""
			cSerOri:=""

			If lSerie2
				cSer2:=PER->F3_SERIE2
			EndIf
			If lSerOri
				cSerOri:=PER->F3_SERORI
			EndIf

			lImprime:=.T.

			If PER->(Eof())
				lImprime:=.F.
			EndIf

			cSerieSF3:= (PER->&(SerieNfId("SF3",3,"F3_SERIE")))
			DbSelectArea("PER")
			PER->(DbSkip())

			If PER->(!Eof())
				nlTotRel++
			EndIf

			If lBrinde
	    		nBase1		:= 0
	        	nBase2		:= 0
	        	nValimp1	:= 0
	        	nValimp2	:= 0
	    	EndIf

			If nBase1 > 0 .And. nBase2 = 0
				nlBasePar	+= nBase1* nSinal //Total parcial
				nlBase		+= nBase1* nSinal //Total geral
				nlF3Base	:= nBase1* nSinal //Campo para a impressão
			Elseif nBase1 = 0 .And. nBase2 > 0
				nlBasePar	+= nBase2* nSinal //Total parcial
				nlBase		+= nBase2* nSinal //Total geral
				nlF3Base	:= nBase2* nSinal //Campo para a impressão
			Elseif nBase1 > 0 .And. nBase2 > 0
				nlBasePar	+= (nBase1 - nBase2)* nSinal //Total parcial
				nlBase		+= (nBase1 - nBase2)* nSinal //Total geral
				nlF3Base	:= (nBase1 - nBase2)* nSinal //Campo para a impressão
			Else
				nlBasePar	+= 0
				nlBase		+= 0
				nlF3Base	:= 0
			Endif

			IF ALLTRIM( cCGC)<>'Anulado'
				nlExpoPar += nExporta * nSinal //Total parcial
				nlExpo	  += nExporta * nSinal //Total geral
				nlExonPar += nExonera * nSinal //Total parcial
				nlExon    += nExonera * nSinal//Total geral
				nlInafPar += nInafecta* nSinal //Total parcial
				nlInaf    += nInafecta* nSinal //Total geral
				nlIscPar  += nValimp2 * nSinal //Total parcial
				nlIsc	  += nValimp2 * nSinal //Total geral
				nlIgvPar  += nValimp1 * nSinal //Total parcial
				nlIgv	  += nValimp1 * nSinal //Total geral

				nValcont := nValcont+nValcont1+nExporta+Abs(nlF3Base)+nExonera+nInafecta+nValimp2+nValimp1
	    		If lBrinde
	    			nValcont:=0
	    		EndIf

				nlValCPar +=  (nValcont1+nExporta+Abs(nlF3Base)+nExonera+nInafecta+nValimp2+nValimp1)* nSinal //Total parcial
				nlValC    +=  (nValcont1+nExporta+Abs(nlF3Base)+nExonera+nInafecta+nValimp2+nValimp1)* nSinal //Total geral
				If(cFil==PER->F3_FILIAL .And. cNFiscal==PER->F3_NFISCAL .And.    cSerie==PER->F3_SERIE  .And.     cClifor==PER->F3_CLIEFOR  .And.     cLoja==PER->F3_LOJA .And.  cEspecie==PER->F3_ESPECIE   )  .And. PER->(!Eof())
	  				lImprime:=.F.
				EndIf
			EndIf

			If lImprime
				olReport:PrintText(cCorrela          ,olReport:Row(),olReport:Col()+0040)//1
				olReport:PrintText(DtoC(dEmissao)    ,olReport:Row(),olReport:Col()+0070)//2
				olReport:PrintText(DtoC(dVenctoRe)   ,olReport:Row(),olReport:Col()+0070)//3

				cEspSFP := "0"
				If Alltrim(cEspecie) $ "NDP/NDE/NCI/NCC"
					If lCodSf1
						cTpDoc:=Trim(SF1->F1_TPDOC)
					Endif
					DbSelectArea("SF1")
					SF1->(DbSetOrder(1))
				Else
					If !EMPTY(cCodGov) .And. AllTrim(cCGC) <> 'Anulado'
						cTpDoc:= Trim(cCodGov)
					ElseIf cTpDoc <> "12" .And. AllTrim(cCGC) <> 'Anulado'
						cTpDoc:= Trim(BuscaTpDoc(cFil,cNFiscal,cSerie,cClifor,cLoja))
					ElseIf  AllTrim(cCGC) == 'Anulado' .and. lCpDoc
						cTpDoc := AllTrim(cTipoDoc_Anu)
					EndIf
				EndIf

				cSerieNf := Alltrim(Iif(lSerOri .and. !Empty(cSerOri),RetNewSer(cSerOri),Iif(lSerie2 .and. !Empty(cSer2),RetNewSer(cSer2),RetNewSer(cSerie)) ))

				// Adicionado por SISTHEL para impresion de la serie 2 ( factura electrocnica - Peru
				SFP->( dbSetOrder(5) )	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE, R_E_C_N_O_, D_E_L_E_T_
				If Alltrim(cEspecie) == "NF"
					If SFP->( dbSeek( xFilial("SFP")+cFil+cSerie+"1" ) )
						cEspSFP := "1"
					ElseIF SFP->( dbSeek( xFilial("SFP")+cFil+cSerie+"6" ) )
						cEspSFP := "6"
					EndIF
				ElseIf Alltrim(cEspecie) == "NCC"
					cEspSFP := "2"
				ElseIf Alltrim(cEspecie) == "NDC"
					cEspSFP := "3"
				ElseIf Alltrim(cEspecie) == "NCI"
					cEspSFP := "4"
				ELSEIF Alltrim(cEspecie) == "NDI"
					cEspSFP := "5"
				EndIf

				If SFP->( dbSeek( xFilial("SFP")+cFil+cSerie+cEspSFP ) )
					If lSer3 .And. !Empty(SFP->FP_YSERIE)
						cSerieNf := Alltrim(SFP->FP_YSERIE)
						If Len( Alltrim(SFP->FP_YSERIE) ) > 4
							cTpDoc := "12"
						EndIf
					EndIf
				EndIf

				olReport:PrintText(Trim(cTpDoc),olReport:Row(),olReport:Col()+0055)//4

				// Adicionado por SISTHEL para impresion de la serie 2 ( factura electrocnica - Peru )
				SFP->( dbSetOrder(5) )	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE, R_E_C_N_O_, D_E_L_E_T_
				If SFP->( dbSeek( xFilial("SFP")+cFil+cSerieNf+"1" ) )
					If lSer3 .And. !Empty(SFP->FP_YSERIE)
						cSerieNf := Alltrim(SFP->FP_YSERIE)
					EndIf
				Else
					If SFP->( dbSeek( xFilial("SFP")+cFil+cSerieNf+"6" ) )
						If lSer3 .And. !Empty(SFP->FP_YSERIE)
							cSerieNf := Alltrim(SFP->FP_YSERIE)
						EndIf
					EndIf
				EndIf
				If Len(cSerieNf)<=3
					cSerieNf := Replicate("0",4-Len(cSerieNf))+cSerieNf
				EndIf
				// -------------------------------------------------------------------------[ Fim ]-- //

				If lSer3 .AND. Len(ALLTRIM(cSerieNf))> 4
					olReport:PrintText(Alltrim(cSerieNf)+Space(TamSX3("FP_YSERIE")[1]-Len(Alltrim(cSerieNf)))   ,olReport:Row(),olReport:Col()+093)//5
				Else
					If !Empty(cSer2) .And. Subs(cSer2,1,1) $ "B|E|F"
						cSerieNf := Alltrim(cSer2)
					Else
						cSerieNf := AllTrim(RetNewSer(cSerie))
					EndIf

					nTam := TamSX3("F3_SERIE")[1]
					If nTam <= 3 .And. Subs(cSerie,1,1) $ "B|E|F"
						For nT := Len(cSerieNf)+1 to 4
							cSerieNf:= cSerieNf + "0"
						Next
					Else
						cSerieNf := Replicate("0",4-Len(cSerieNf))+cSerieNf
					EndIf

					olReport:PrintText(Alltrim(cSerieNf)   ,olReport:Row(),olReport:Col()+093)//5
				EndIf

				IF lSer3
					olReport:PrintText(cNFiscal  ,olReport:Row(),olReport:Col()+0050/*0163*/)//6
				Else
					olReport:PrintText(cNFiscal  ,olReport:Row(),olReport:Col()+0200/*0163*/)//6
				EndIf

				IF ALLTRIM( cCGC)<>'Anulado'
					olReport:PrintText(cTipoDoc ,olReport:Row(),olReport:Col()+0040)//7
				Else
					olReport:PrintText(SPACE(2) ,olReport:Row(),olReport:Col()+0040)//7
				EndIf

				olReport:PrintText(IIF(!EMPTY( cCGC), cCGC,SUBSTR(cPessFis,1,14)) ,olReport:Row(),olReport:Col()+0100)//8

				IF ALLTRIM( cCGC)<>'Anulado'
					olReport:PrintText(Left(cNome,40) ,olReport:Row(),olReport:Col()+0060)//9
				Else
					olReport:PrintText(SPACE(40)      ,olReport:Row(),olReport:Col()+0060)//9
				EndIf

				olReport:PrintText(Transform(nlExpoPar * nSinal ,"@E 999,999,999.99")	,olReport:Row(),olReport:Col()+0001)//10
				olReport:PrintText(Transform(nlF3Base		    ,"@E 999,999,999.99")	,olReport:Row(),olReport:Col()+0008)//11
				olReport:PrintText(Transform(nlExonPar * nSinal ,"@E 999,999,999.99")	,olReport:Row(),olReport:Col()+0013)//12
				olReport:PrintText(Transform(nlInafPar * nSinal ,"@E 999,999,999.99")	,olReport:Row(),olReport:Col()+0015)//13
				olReport:PrintText(Transform(nValimp2  * nSinal ,"@E 999,999,999.99")	,olReport:Row(),olReport:Col()+0003)//14
				olReport:PrintText(Transform(nValimp1  * nSinal ,"@E 999,999,999.99")	,olReport:Row(),olReport:Col()+0018)//15

				DbSelectArea("TRIB")
				TRIB->(DbSetOrder(1))
				If TRIB->(DbSeek(cNFiscal+cSerie+cClifor+cLoja))
					IF TRIB->TRIBUTO > 0
						olReport:PrintText(Transform(TRIB->TRIBUTO ,"@E 999,999,999.99")	,olReport:Row(),olReport:Col()+0030)//16
						nlTribPar += (TRIB->TRIBUTO )* nSinal //Total parcial
						nlTrib	  += (TRIB->TRIBUTO )* nSinal //Total geral
						TRIBUTO   += nlTribPar
					Else
						olReport:PrintText(Transform(0 ,"@E 999,999,999.99")	,olReport:Row(),olReport:Col()+0030)//16
						nlTribPar += 0 //Total parcial
						nlTrib	  += 0 //Total geral
						TRIBUTO   := 0
						TRIBUTO   += nlTribPar
					EndIf
				Else
					olReport:PrintText(Transform(0   ,"@E 999,999,999.99")	,olReport:Row(),olReport:Col()+0030)//16
				EndIf

				olReport:PrintText(Transform( nValcont* nSinal,"@E 999,999,999.99")	,olReport:Row(),olReport:Col()+0040)//17
				olReport:PrintText(Transform( nTxMoeda        ,"@E 999999.9999 ")   ,olReport:Row(),olReport:Col()+0020)//18
			 	If Alltrim(cEspecie) $ "NDC/NCE/NCP/NDI"
				   	DbSelectArea("SD2")
					SD2->(DbSetOrder(3))
					If DbSeek(cFil + cNFiscal + cSerie + cClifor + cLoja )
				        If Len(Trim(SD2->D2_NFORI)) > 0
				        	_cTpoDoc := ""			// SISTHEL

				        	DbSelectArea("SF2")
				        	SF2->(DbSetOrder(1))
				        	If SF2->(dbSeek(cFil+AvKey(cNFiscal,"F2_DOC")+AvKey(cSerie,"F2_SERIE")+AvKey(cClifor,"F2_CLIENTE")+AvKey(cLoja,"D2_LOJA")))
				        		olReport:PrintText(Trim(DtoC(SF2->F2_EMISSAO)) ,olReport:Row(),olReport:Col()+0075)//19
				        		_cTpoDoc := Trim(SF2->F2_TPDOC)		// SISTHEL
				        	Else
				        		olReport:PrintText("      "	 ,olReport:Row(),olReport:Col()+0075)//19
				        		_cTpoDoc := ""	 // SISTHEL
				        	Endif

							// Adicionado por SISTHEL para impresion de la serie 2 ( factura electrocnica - Peru )
							SFP->( dbSetOrder(5) )	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE, R_E_C_N_O_, D_E_L_E_T_
							If SFP->( dbSeek( xFilial("SFP")+cFil+cSerie+"1" ) )
								If lSer3 .And. !Empty(SFP->FP_YSERIE)
									cSSerie := Alltrim(SFP->FP_YSERIE)
								Else
									If lSerie2 .And. !Empty(SFP->FP_SERIE2)
										cSSerie := Alltrim(SFP->FP_SERIE2)
									EndIF
								EndIf
							Else
								If SFP->( dbSeek( xFilial("SFP")+cFil+cSerie+"6" ) )
									If lSer3 .And. !Empty(SFP->FP_YSERIE)
										cSSerie := Alltrim(SFP->FP_YSERIE)
									Else
										If lSerie2 .And. !Empty(SFP->FP_SERIE2)
											cSSerie := Alltrim(SFP->FP_SERIE2)
										EndIF
									EndIf
								EndIf
							EndIf

							If Len(cSSerie)<=3
								cSSerie := Replicate("0",4-Len(cSSerie))+cSSerie
							EndIf

							olReport:PrintText(Trim(_cTpoDoc) ,olReport:Row(),olReport:Col()+0055)//20
							If !Empty(SD2->D2_NFORI+SD2->D2_SERIORI)
								olReport:nCol := 4450
								olReport:PrintText(Trim(cSSerie) ,olReport:Row(),olReport:Col()+0015)//21
								FLinR011(olReport,nCol,nlTotReg,nReg,.F.)
								lNotOri:=.T.
							Else
								lNotOri:=.F.
							Endif

						ElseIf PER->(!Eof())
							lNotOri:=.F.
						EndIf
					Endif

					nlTotReg++
					If lNotOri
						olReport:Box(olReport:Row()-005,olReport:Col()-0005,olReport:Row()-005,olReport:Col()+4850,)
					Else
						FLinR011(olReport,nCol,nlTotReg,nReg,.T.)
					Endif

				ElseIf Alltrim(cEspecie) $ "NDP/NDE/NCI/NCC"
				  	DbSelectArea("SD1")
					SD1->(DbSetOrder(1))
					If DbSeek(cFil + cNFiscal + cSerie + cClifor + cLoja )
						_cTpoDoc := ""		// SISTHEL
						DbSelectArea("SF2")
						SF2->(DbSetOrder(1))
						If DbSeek(cFil + AvKey(SD1->D1_NFORI,"F2_DOC")+ AvKey(SD1->D1_SERIORI,"F2_SERIE")+AvKey(SD1->D1_FORNECE,"D2_CLIENTE")+AvKey(SD1->D1_LOJA,"D2_LOJA"))
							olReport:PrintText(Trim(DtoC(SF2->F2_EMISSAO)) ,olReport:Row(),olReport:Col()+0075)//19
							_cTpoDoc := Trim(SF2->F2_TPDOC)		// SISTHEL
						Else
							olReport:PrintText("      "	 ,olReport:Row(),olReport:Col()+0075)//19
							_cTpoDoc := ""						// SISTHEL
						Endif

						olReport:PrintText(Trim(_cTpoDoc) ,olReport:Row(),olReport:Col()+0055)//20

						If !Empty(SD1->D1_NFORI+SD1->D1_SERIORI)
							olReport:nCol:=4450

							cSSerie := SD1->D1_SERIORI
							SFP->( dbSetOrder(5) )	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE, R_E_C_N_O_, D_E_L_E_T_
							If SFP->( dbSeek( xFilial("SFP")+cFil+cSSerie+"1" ) )
								If lSer3 .And. !Empty(SFP->FP_YSERIE)
									cSSerie := Alltrim(SFP->FP_YSERIE)
								Else
									If 	lSerie2 .And. !Empty(SFP->FP_SERIE2)
										cSSerie := Alltrim(SFP->FP_SERIE2)
									EndIF
								EndIf
							Else
								If SFP->( dbSeek( xFilial("SFP")+cFil+cSSerie+"6" ) )
									If lSer3 .And. !Empty(SFP->FP_YSERIE)
										cSSerie := Alltrim(SFP->FP_YSERIE)
									Else
										If 	lSerie2 .And. !Empty(SFP->FP_SERIE2)
											cSSerie := Alltrim(SFP->FP_SERIE2)
										EndIF
									EndIf
								EndIf
							EndIf

							If Len(cSSerie)<=3
								cSSerie := Replicate("0",4-Len(cSSerie))+cSSerie
							EndIf
								olReport:PrintText(Trim(cSSerie)        ,olReport:Row(),olReport:Col()+0015)//21
								olReport:PrintText(Trim(SD1->D1_NFORI)  ,olReport:Row(),olReport:Col()+0065)//22
								lNotOri:=.T.
								FLinR011(olReport,nCol,nlTotReg,nReg,.F.)
							Else
								FLinR011(olReport,nCol,nlTotReg,nReg,.F.)
							Endif

							If PER->(!Eof())
								lNotOri:=.F.
							EndIf
						Endif

					nlTotReg++

					If lNotOri
						olReport:Box(olReport:Row()-005,olReport:Col()-0005,olReport:Row()-005,olReport:Col()+4850,)
					Else
						FLinR011(olReport,nCol,nlTotReg,nReg,.T.)
					Endif
				Else
					nlTotReg++
					If !(nlTotReg > nlTotPag .or. nReg == nlTotRel) .Or. PER->(!EOF())
						FLinR011(olReport,nCol,nlTotReg,nReg,.T.)
					EndIf
				Endif

				If nReg == nlTotRel
					nLinP := olReport:Row()+32
					nColP := olReport:Col()-1810

					olReport:SetPageFooter(1,{|| olReport:PrintText(STR0006,nLinP,olReport:Col()+1800),; //TOTAIS GERAIS:
					olReport:PrintText(Transform(nlExpo,"@E 999,999,999.99"),nLinP,olReport:Col()+0270),;  //0098
					olReport:PrintText(Transform(nlBase,"@E 999,999,999.99"),nLinP,olReport:Col()+0020),;  //0116
					olReport:PrintText(Transform(nlExon,"@E 999,999,999.99"),nLinP,olReport:Col()+0015),;  //0326
					olReport:PrintText(Transform(nlInaf,"@E 999,999,999.99"),nLinP,olReport:Col()+0015),;  //0535
					olReport:PrintText(Transform(nlIsc ,"@E 999,999,999.99"),nLinP,olReport:Col()+0015),;  //0742
					olReport:PrintText(Transform(nlIgv ,"@E 999,999,999.99"),nLinP,olReport:Col()+0010),;  //0958
					olReport:PrintText(Transform(nlTrib,"@E 999,999,999.99"),nLinP,olReport:Col()+0010),;  //1190
					olReport:PrintText(Transform(nlValC,"@E 999,999,999.99"),nLinP,olReport:Col()+0050),;  //1438
					nlExpoPar := nlBasePar := nlExonPar := nlInafPar := nlIscPar := nlIgvPar := ;
					nlTribPar := nlValCPar := 0,olReport:ThinLine(),;
					olReport:Box(olReport:Row()-005,olReport:Col()+1625,olReport:Row()+030,olReport:Col()+3940,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+1625,olReport:Row()+030,olReport:Col()+3940,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+1625,olReport:Row()+030,olReport:Col()+1625,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+2210,olReport:Row()+030,olReport:Col()+2210,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+2415,olReport:Row()+030,olReport:Col()+2415,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+2620,olReport:Row()+030,olReport:Col()+2620,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+2825,olReport:Row()+030,olReport:Col()+2825,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+3040,olReport:Row()+030,olReport:Col()+3040,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+3245,olReport:Row()+030,olReport:Col()+3245,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+3465,olReport:Row()+030,olReport:Col()+3465,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+3700,olReport:Row()+030,olReport:Col()+3700,)})
				Else
					nLinP := olReport:Row()+32
					nColP := olReport:Col()-1810

					nlExpoPa:=nlExpoPar
					nlBasePa:=nlBasePar
					nlExonPa:=nlExonPar
					nlInafPa:=nlInafPar
					nlIscPa:=nlIscPar
					nlIgvPa:=nlIgvPar
					nlTribPa:=nlTribPar
					nlValCPa:=nlValCPar

					olReport:SetPageFooter(1,{|| olReport:PrintText(STR0005,nLinP,olReport:Col()+1800),; //TOTAIS PARCIAIS:
					olReport:PrintText(Transform(nlExpoPar,"@E 999,999,999.99"),nLinP,nColP-0050),;
					olReport:PrintText(Transform(nlBasePar,"@E 999,999,999.99"),nLinP,nColP+0116),;
					olReport:PrintText(Transform(nlExonPar,"@E 999,999,999.99"),nLinP,nColP+0325),;
					olReport:PrintText(Transform(nlInafPar,"@E 999,999,999.99"),nLinP,nColP+0535),;
					olReport:PrintText(Transform(nlIscPar ,"@E 999,999,999.99"),nLinP,nColP+0742),;
					olReport:PrintText(Transform(nlIgvPar ,"@E 999,999,999.99"),nLinP,nColP+0963),;
					olReport:PrintText(Transform(nlTribPar,"@E 999,999,999.99"),nLinP,nColP+1198),;
					olReport:PrintText(Transform(nlValCPar,"@E 999,999,999.99"),nLinP,nColP+1438),;
					olReport:ThinLine(),;
					olReport:Box(olReport:Row()-005,olReport:Col()+1625,olReport:Row()+030,olReport:Col()+3940,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+1625,olReport:Row()+030,olReport:Col()+3940,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+1625,olReport:Row()+030,olReport:Col()+1625,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+2210,olReport:Row()+030,olReport:Col()+2210,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+2415,olReport:Row()+030,olReport:Col()+2415,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+2620,olReport:Row()+030,olReport:Col()+2620,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+2825,olReport:Row()+030,olReport:Col()+2825,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+3040,olReport:Row()+030,olReport:Col()+3040,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+3245,olReport:Row()+030,olReport:Col()+3245,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+3465,olReport:Row()+030,olReport:Col()+3465,),;
					olReport:Box(olReport:Row()-005,olReport:Col()+3700,olReport:Row()+030,olReport:Col()+3700,)})
				EndIf

				olReport:OnPageBreak({|| FCabR011(olReport,nCol,nlExpoPa,nlBasePa,nlExonPa,nlInafPa,nlIscPa,nlIgvPa,nlTribPa,nlValCPa)})

				If nlTotReg > nlTotPag
					olReport:EndPage()
					nlTotReg :=0
				EndIf

				nlExpoPar:=0
				nlF3Base:=0
				nlExonPar:=0
				nlInafPar:=0
				nValcont:=0

			EndIf
			olReport:IncMeter()
		EndDo
   EndIf //corte impresion grafica

	If alltrim(STR(MV_PAR06)) $ "2|3"
		Processa({|| GerArq(AllTrim(MV_PAR07))},,STR0063)
	EndIf

	If nReg == 0
		olReport:PrintText(STR0004,olReport:Row(),olReport:Col()+0010)

		DbSelectArea("PER")
		PER->(DbCloseArea())

		DbSelectArea("TRIB")
		TRIB->(DbCloseArea())

	Else
		PER->(DbCLoseArea())

		If oTmpTable <> Nil
			oTmpTable:Delete()
			oTmpTable := Nil
		EndIf
	Endif

Return olReport

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FCabR011  ³ Autor ³ Rodrigo M. Pontes     ³ Data | 30/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cabeçalho do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FCabR011(ExpC1,ExpN1)        				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Objeto tReport                                      ³±±
±±³          ³ExpN1 = Posição da coluna de impressão                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      |FisR011                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function FCabR011(olReport,nCol,nlExpoPa,nlBasePa,nlExonPa,nlInafPa,nlIscPa,nlIgvPa,nlTribPa,nlValCPa)
Local olReport1  := olReport
DEFAULT nlExpoPa := 0
DEFAULT nlBasePa := 0
DEFAULT nlExonPa := 0
DEFAULT nlInafPa := 0
DEFAULT nlIscPa  := 0
DEFAULT nlIgvPa  := 0
DEFAULT nlTribPa := 0
DEFAULT nlValCPa := 0

	nCol := olReport:Col() + 10
	olReport:PrintText(STR0062)
	olReport:PrintText(STR0007+AllTrim(Str(Month(MV_PAR01)))+"/"+AllTrim(Str(Year(MV_PAR01))) +" - " +	AllTrim(Str(Month(MV_PAR02)))+"/"+AllTrim(Str(Year(MV_PAR02))),olReport:Row()   ,nCol) //Periodo
	olReport:PrintText(STR0008+AllTrim(SM0->M0_CGC)				 ,olReport:Row()+35,nCol) //RUC
	olReport:PrintText(STR0009+AllTrim(Capital(SM0->M0_NOMECOM)) ,olReport:Row()+40,nCol) //Nome Contribuinte
	If mv_par03 == 1
		olReport:PrintText(STR0010+AllTrim(Str(npPag)),olReport:Row()+40,nCol) //Pagina
	Endif
	olReport:SkipLine(2)

	olReport:Box(olReport:Row()-005	,olReport:Col()-0005,olReport:Row()-005,olReport:Col()+4850,)
	olReport:Box(olReport:Row()-005	,olReport:Col()-0005,olReport:Row()+192,olReport:Col()-0005,)
	olReport:Box(olReport:Row()-005	,olReport:Col()+4850,olReport:Row()+192,olReport:Col()+4850,)

	olReport:Box(olReport:Row()-005,olReport:Col()+0215,olReport:Row()+155,olReport:Col()+0215,)
	olReport:Box(olReport:Row()-005,olReport:Col()+0425,olReport:Row()+155,olReport:Col()+0425,)
	olReport:Box(olReport:Row()-005,olReport:Col()+0610,olReport:Row()+155,olReport:Col()+0610,)
	olReport:Box(olReport:Row()-005,olReport:Col()+1210,olReport:Row()+155,olReport:Col()+1210,)
	olReport:Box(olReport:Row()+060,olReport:Col()+0610,olReport:Row()+060,olReport:Col()+1210,)
	olReport:Box(olReport:Row()+060,olReport:Col()+0690,olReport:Row()+155,olReport:Col()+0690,)
	olReport:Box(olReport:Row()+060,olReport:Col()+1000,olReport:Row()+155,olReport:Col()+1000,)
	olReport:Box(olReport:Row()-005,olReport:Col()+2210,olReport:Row()+155,olReport:Col()+2210,)
	olReport:Box(olReport:Row()+060,olReport:Col()+1210,olReport:Row()+060,olReport:Col()+2210,)
	olReport:Box(olReport:Row()+090,olReport:Col()+1210,olReport:Row()+090,olReport:Col()+1625,)
	olReport:Box(olReport:Row()+060,olReport:Col()+1625,olReport:Row()+155,olReport:Col()+1625,)
	olReport:Box(olReport:Row()+090,olReport:Col()+1375,olReport:Row()+155,olReport:Col()+1375,)
	olReport:Box(olReport:Row()-005,olReport:Col()+2415,olReport:Row()+155,olReport:Col()+2415,)
	olReport:Box(olReport:Row()-005,olReport:Col()+2620,olReport:Row()+155,olReport:Col()+2620,)
	olReport:Box(olReport:Row()+060,olReport:Col()+2620,olReport:Row()+060,olReport:Col()+3040,)
	olReport:Box(olReport:Row()+060,olReport:Col()+2825,olReport:Row()+155,olReport:Col()+2825,)
	olReport:Box(olReport:Row()-005,olReport:Col()+3040,olReport:Row()+155,olReport:Col()+3040,)
	olReport:Box(olReport:Row()-005,olReport:Col()+3245,olReport:Row()+155,olReport:Col()+3245,)
	olReport:Box(olReport:Row()-005,olReport:Col()+3465,olReport:Row()+155,olReport:Col()+3465,)
	olReport:Box(olReport:Row()-005,olReport:Col()+3700,olReport:Row()+155,olReport:Col()+3700,)
	olReport:Box(olReport:Row()-005,olReport:Col()+3940,olReport:Row()+155,olReport:Col()+3940,)
	olReport:Box(olReport:Row()-005,olReport:Col()+4120,olReport:Row()+155,olReport:Col()+4120,)
	olReport:Box(olReport:Row()+060,olReport:Col()+4120,olReport:Row()+060,olReport:Col()+4850,)
	olReport:Box(olReport:Row()+060,olReport:Col()+4295,olReport:Row()+155,olReport:Col()+4295,)
	olReport:Box(olReport:Row()+060,olReport:Col()+4400,olReport:Row()+155,olReport:Col()+4400,)
	olReport:Box(olReport:Row()+060,olReport:Col()+4500,olReport:Row()+155,olReport:Col()+4500,)

	olReport:Box(olReport:Row()+155,olReport:Col()+0215,olReport:Row()+192,olReport:Col()+0215,)
	olReport:Box(olReport:Row()+155,olReport:Col()+0425,olReport:Row()+192,olReport:Col()+0425,)
	olReport:Box(olReport:Row()+155,olReport:Col()+0610,olReport:Row()+192,olReport:Col()+0610,)
	olReport:Box(olReport:Row()+155,olReport:Col()+0690,olReport:Row()+192,olReport:Col()+0690,)
	olReport:Box(olReport:Row()+155,olReport:Col()+1000,olReport:Row()+192,olReport:Col()+1000,)
	olReport:Box(olReport:Row()+155,olReport:Col()+1210,olReport:Row()+192,olReport:Col()+1210,)
	olReport:Box(olReport:Row()+155,olReport:Col()+1375,olReport:Row()+192,olReport:Col()+1375,)
	olReport:Box(olReport:Row()+155,olReport:Col()+1625,olReport:Row()+192,olReport:Col()+1625,)
	olReport:Box(olReport:Row()+155,olReport:Col()+2210,olReport:Row()+192,olReport:Col()+2210,)
	olReport:Box(olReport:Row()+155,olReport:Col()+2415,olReport:Row()+192,olReport:Col()+2415,)
	olReport:Box(olReport:Row()+155,olReport:Col()+2620,olReport:Row()+192,olReport:Col()+2620,)
	olReport:Box(olReport:Row()+155,olReport:Col()+2825,olReport:Row()+192,olReport:Col()+2825,)
	olReport:Box(olReport:Row()+155,olReport:Col()+3040,olReport:Row()+192,olReport:Col()+3040,)
	olReport:Box(olReport:Row()+155,olReport:Col()+3245,olReport:Row()+192,olReport:Col()+3245,)
	olReport:Box(olReport:Row()+155,olReport:Col()+3465,olReport:Row()+192,olReport:Col()+3465,)
	olReport:Box(olReport:Row()+155,olReport:Col()+3700,olReport:Row()+192,olReport:Col()+3700,)
	olReport:Box(olReport:Row()+155,olReport:Col()+3940,olReport:Row()+192,olReport:Col()+3940,)
	olReport:Box(olReport:Row()+155,olReport:Col()+4120,olReport:Row()+192,olReport:Col()+4120,)
	olReport:Box(olReport:Row()+155,olReport:Col()+4295,olReport:Row()+192,olReport:Col()+4295,)
	olReport:Box(olReport:Row()+155,olReport:Col()+4400,olReport:Row()+192,olReport:Col()+4400,)
	olReport:Box(olReport:Row()+155,olReport:Col()+4500,olReport:Row()+192,olReport:Col()+4500,)

	olReport:PrintText(STR0011,olReport:Row(),nCol+0060) //Número
	olReport:PrintText(STR0012,olReport:Row(),nCol+0265) //Data de
	olReport:PrintText(STR0013,olReport:Row(),nCol+0480) //Data
	olReport:PrintText(STR0014,olReport:Row(),nCol+0770) //Comprovante de pago
	olReport:PrintText(STR0015,olReport:Row(),nCol+1525) //Informação do cliente
	olReport:PrintText(STR0016,olReport:Row(),nCol+2280) //Valor
	olReport:PrintText(STR0017,olReport:Row(),nCol+2485) //Base
	olReport:PrintText(STR0018,olReport:Row(),nCol+2625) //Importe total da operação
	olReport:PrintText(STR0019,olReport:Row(),nCol+3480) //Outros tributos
	olReport:PrintText(STR0020,olReport:Row(),nCol+3770) //Importe
	olReport:PrintText(STR0021,olReport:Row(),nCol+4220) //Referencia do comprovante pago
	olReport:SkipLine(1)
	olReport:PrintText(STR0022,olReport:Row(),nCol+0030) //Correlativo
	olReport:PrintText(STR0023,olReport:Row(),nCol+0245) //Emissão do
	olReport:PrintText(STR0024,olReport:Row(),nCol+0500) //de
	olReport:PrintText(STR0025,olReport:Row(),nCol+0830) //O documento
	olReport:PrintText(STR0026,olReport:Row(),nCol+2250) //Faturado
	olReport:PrintText(STR0027,olReport:Row(),nCol+2450) //Imponible
	olReport:PrintText(STR0028,olReport:Row(),nCol+2685) //Exonerada ou Inafecta
	olReport:PrintText(STR0029,olReport:Row(),nCol+3495) //e cargos que
	olReport:PrintText(STR0030,olReport:Row(),nCol+3785) //Total
	olReport:PrintText(STR0031,olReport:Row(),nCol+4005) //Tipo
	olReport:PrintText(STR0032,olReport:Row(),nCol+4205) //o documento original que se modifica
	olReport:SkipLine(1)
	olReport:PrintText(STR0033,olReport:Row(),nCol+0010) //do registro
	olReport:PrintText(STR0034,olReport:Row(),nCol+0245) //comprovante
	olReport:PrintText(STR0035,olReport:Row(),nCol+0440) //Vencimento
	olReport:PrintText(STR0036,olReport:Row(),nCol+0780) //Nº serie o
	olReport:PrintText(STR0037,olReport:Row(),nCol+1265) //Documento de identidade
	olReport:PrintText(STR0038,olReport:Row(),nCol+1765) //Nome e sobrenome,
	olReport:PrintText(STR0039,olReport:Row(),nCol+2280) //da
	olReport:PrintText(STR0039,olReport:Row(),nCol+2480) //da
	olReport:PrintText(STR0040,olReport:Row(),nCol+3120) //ISC
	olReport:PrintText(STR0041,olReport:Row(),nCol+3270) //IGV e/ou IPM
	olReport:PrintText(STR0042,olReport:Row(),nCol+3475) //não formam parte
	olReport:PrintText(STR0043,olReport:Row(),nCol+3800) //do
	olReport:PrintText(STR0024,olReport:Row(),nCol+4020) //de
	olReport:PrintText(STR0044,olReport:Row(),nCol+4625) //Nº do
	olReport:SkipLine(1)
	olReport:PrintText(STR0045,olReport:Row(),nCol+0020) //codigo unico
	olReport:PrintText(STR0046,olReport:Row(),nCol+0275) //de pago
	olReport:PrintText(STR0047,olReport:Row(),nCol+0465) //e/ou pago
	olReport:PrintText(STR0031,olReport:Row(),nCol+0620) //Tipo
	olReport:PrintText(STR0048,olReport:Row(),nCol+0730) //Nº de serie da
	olReport:PrintText(STR0011,olReport:Row(),nCol+1060) //Número
	olReport:PrintText(STR0031,olReport:Row(),nCol+1265) //Tipo
	olReport:PrintText(STR0011,olReport:Row(),nCol+1450) //Número
	olReport:PrintText(STR0049,olReport:Row(),nCol+1820) //denominação
	olReport:PrintText(STR0050,olReport:Row(),nCol+2240) //exportação
	olReport:PrintText(STR0051,olReport:Row(),nCol+2450) //operação
	olReport:PrintText(STR0052,olReport:Row(),nCol+2660) //Exonerada
	olReport:PrintText(STR0053,olReport:Row(),nCol+2880) //Inafecta
	olReport:PrintText(STR0039,olReport:Row(),nCol+3540) //da
	olReport:PrintText(STR0034,olReport:Row(),nCol+3745) //comprovante
	olReport:PrintText(STR0054,olReport:Row(),nCol+3990) //cambio
	olReport:PrintText(STR0013,olReport:Row(),nCol+4170) //Data
	olReport:PrintText(STR0031,olReport:Row(),nCol+4315) //Tipo
	olReport:PrintText(STR0055,olReport:Row(),nCol+4415) //serie
	olReport:PrintText(STR0034,olReport:Row(),nCol+4590) //comprovante
	olReport:SkipLine(1)
	olReport:PrintText(STR0056,olReport:Row(),nCol     ) //da operação
	olReport:PrintText(STR0025,olReport:Row(),nCol+0245) //o documento
	olReport:PrintText(STR0057,olReport:Row(),nCol+0710) //maquina registradora
	olReport:PrintText(STR0058,olReport:Row(),nCol+1805) //razão social
	olReport:PrintText(STR0059,olReport:Row(),nCol+2465) //gravada
	olReport:PrintText(STR0060,olReport:Row(),nCol+3480) //base imponible
	olReport:PrintText(STR0046,olReport:Row(),nCol+3770) //de pago
	olReport:PrintText(STR0061,olReport:Row(),nCol+4535) //de pago o documento
	olReport:SkipLine(1.2)
	olReport:Box(olReport:Row()	,olReport:Col()-0005,olReport:Row(),olReport:Col()+4850,)
	npPag++
	If nlExpoPa+nlBasePa+nlExonPa+nlInafPa+nlIscPa+nlIgvPa+nlTribPa+nlValCPa > 0
		nLinP := olReport:Row()
		olReport1:ThinLine()
		olReport1:PrintText(STR0066,nLinP,olReport:Col()+1800) // Carrega valores da pagina anterior
		olReport1:PrintText(Transform(nlExpoPa,"@E 999,999,999.99"),nLinP,olReport:Col()+290)  //360
		olReport1:PrintText(Transform(nlBasePa,"@E 999,999,999.99"),nLinP,olReport:Col()+8)   //12
		olReport1:PrintText(Transform(nlExonPa,"@E 999,999,999.99"),nLinP,olReport:Col()+8)   //12
		olReport1:PrintText(Transform(nlInafPa,"@E 999,999,999.99"),nLinP,olReport:Col()+8)   //12
		olReport1:PrintText(Transform(nlIscPa ,"@E 999,999,999.99"),nLinP,olReport:Col()+8)   //17
		olReport1:PrintText(Transform(nlIgvPa ,"@E 999,999,999.99"),nLinP,olReport:Col()+12)   //23
		olReport1:PrintText(Transform(nlTribPa,"@E 999,999,999.99"),nLinP,olReport:Col()+36)
		olReport1:PrintText(Transform(nlValCPa,"@E 999,999,999.99"),nLinP,olReport:Col()+46)
		olReport:SkipLine(1)
	 	olReport1:Box(olReport:Row()-005,olReport:Col()-0005,olReport:Row()+030,olReport:Col()-0005,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+0215,olReport:Row()+030,olReport:Col()+0215,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+0425,olReport:Row()+030,olReport:Col()+0425,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+0610,olReport:Row()+030,olReport:Col()+0610,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+0690,olReport:Row()+030,olReport:Col()+0690,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+1000,olReport:Row()+030,olReport:Col()+1000,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+1210,olReport:Row()+030,olReport:Col()+1210,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+1375,olReport:Row()+030,olReport:Col()+1375,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+1625,olReport:Row()+030,olReport:Col()+1625,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+2210,olReport:Row()+030,olReport:Col()+2210,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+2415,olReport:Row()+030,olReport:Col()+2415,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+2620,olReport:Row()+030,olReport:Col()+2620,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+2825,olReport:Row()+030,olReport:Col()+2825,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+3040,olReport:Row()+030,olReport:Col()+3040,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+3245,olReport:Row()+030,olReport:Col()+3245,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+3465,olReport:Row()+030,olReport:Col()+3465,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+3700,olReport:Row()+030,olReport:Col()+3700,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+3940,olReport:Row()+030,olReport:Col()+3940,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+4120,olReport:Row()+030,olReport:Col()+4120,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+4295,olReport:Row()+030,olReport:Col()+4295,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+4400,olReport:Row()+030,olReport:Col()+4400,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+4500,olReport:Row()+030,olReport:Col()+4500,)
		olReport1:Box(olReport:Row()-005,olReport:Col()+4850,olReport:Row()+030,olReport:Col()+4850,)
		olReport:ThinLine()
	EndIf

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FCabR011  ³ Autor ³ Rodrigo M. Pontes     ³ Data | 30/11/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cabeçalho do relatorio.								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FCabR011(ExpC1,ExpN1)        				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Objeto tReport                                      ³±±
±±³          ³ExpN1 = Posição da coluna de impressão                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      |FisR011                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function FLinR011(olReport,nCol,nlTotReg,nReg,lRet)

	If nlTotReg <= nReg - 1
		olReport:SkipLine(1.2)
		If nlTotReg < nReg //- 1
			If lRet
				olReport:Box(olReport:Row()-005,olReport:Col()-0005,olReport:Row()-005,olReport:Col()+4850,)
			Endif
			olReport:Box(olReport:Row()-005,olReport:Col()-0005,olReport:Row()+030,olReport:Col()-0005,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4850,olReport:Row()+030,olReport:Col()+4850,)
			olReport:Box(olReport:Row()-005,olReport:Col()+0215,olReport:Row()+030,olReport:Col()+0215,)
			olReport:Box(olReport:Row()-005,olReport:Col()+0425,olReport:Row()+030,olReport:Col()+0425,)
			olReport:Box(olReport:Row()-005,olReport:Col()+0610,olReport:Row()+030,olReport:Col()+0610,)
			olReport:Box(olReport:Row()-005,olReport:Col()+0690,olReport:Row()+030,olReport:Col()+0690,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1000,olReport:Row()+030,olReport:Col()+1000,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1210,olReport:Row()+030,olReport:Col()+1210,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1375,olReport:Row()+030,olReport:Col()+1375,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1625,olReport:Row()+030,olReport:Col()+1625,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2210,olReport:Row()+030,olReport:Col()+2210,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2415,olReport:Row()+030,olReport:Col()+2415,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2620,olReport:Row()+030,olReport:Col()+2620,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2825,olReport:Row()+030,olReport:Col()+2825,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3040,olReport:Row()+030,olReport:Col()+3040,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3245,olReport:Row()+030,olReport:Col()+3245,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3465,olReport:Row()+030,olReport:Col()+3465,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3700,olReport:Row()+030,olReport:Col()+3700,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3940,olReport:Row()+030,olReport:Col()+3940,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4120,olReport:Row()+030,olReport:Col()+4120,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4295,olReport:Row()+030,olReport:Col()+4295,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4400,olReport:Row()+030,olReport:Col()+4400,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4500,olReport:Row()+030,olReport:Col()+4500,)
		Elseif nlTotReg == nReg - 1
			olReport:Box(olReport:Row()-005	,olReport:Col()-0005,olReport:Row()+030,olReport:Col()-0005,)
			olReport:Box(olReport:Row()-005	,olReport:Col()+0215,olReport:Row()+030,olReport:Col()+0215,)
			olReport:Box(olReport:Row()-005,olReport:Col()+0425,olReport:Row()+030,olReport:Col()+0425,)
			olReport:Box(olReport:Row()-005,olReport:Col()+0610,olReport:Row()+030,olReport:Col()+0610,)
			olReport:Box(olReport:Row()-005,olReport:Col()+0690,olReport:Row()+030,olReport:Col()+0690,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1000,olReport:Row()+030,olReport:Col()+1000,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1210,olReport:Row()+030,olReport:Col()+1210,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1375,olReport:Row()+030,olReport:Col()+1375,)
			olReport:Box(olReport:Row()-005,olReport:Col()+1625,olReport:Row()+030,olReport:Col()+1625,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2210,olReport:Row()+030,olReport:Col()+2210,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2415,olReport:Row()+030,olReport:Col()+2415,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2620,olReport:Row()+030,olReport:Col()+2620,)
			olReport:Box(olReport:Row()-005,olReport:Col()+2825,olReport:Row()+030,olReport:Col()+2825,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3040,olReport:Row()+030,olReport:Col()+3040,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3245,olReport:Row()+030,olReport:Col()+3245,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3465,olReport:Row()+030,olReport:Col()+3465,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3700,olReport:Row()+030,olReport:Col()+3700,)
			olReport:Box(olReport:Row()-005,olReport:Col()+3940,olReport:Row()+030,olReport:Col()+3940,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4120,olReport:Row()+030,olReport:Col()+4120,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4295,olReport:Row()+030,olReport:Col()+4295,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4400,olReport:Row()+030,olReport:Col()+4400,)
			olReport:Box(olReport:Row()-005,olReport:Col()+4500,olReport:Row()+030,olReport:Col()+4500,)
			olReport:Box(olReport:Row()-005	,olReport:Col()+4850,olReport:Row()+030,olReport:Col()+4850,)
		Endif
	Endif
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao     ³ GerArq   ³ Autor ³ Ivan Haponczuk      ³ Data ³ 15.03.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao  ³ Gera o arquivo magnético do livro de venda.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cDir - Diretorio de criacao do arquivo.                    ³±±
±±³            ³ cArq - Nome do arquivo com extensao do arquivo.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno    ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Fiscal Peru - Livro de venda - Arquivo Magnetico           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GerArq(cDir)
Local nHdl      := 0
Local nSinal    := 0
Local nlF3Bas   := 0
Local cLin      := ""
Local cSep      := "|"
Local cTipDoc   := ""
Local cSerie    := ""
Local cSerFre   := ""
Local cNumDoc   := ""
Local dEmiss    := CTOD("  /  /  ")
Local nCont     := 0
Local cArq      := ""
Local nT        := 1
Local nInd      := 0
Local nValorC   := 0
Local nTot1     := 1
Local cSerieSF3 := ""
Local cFil     := ""
Local nValcont  := 0
Local nTxMoeda  := 0
Local nExporta  := 0
Local nExonera  := 0
Local nInafecta := 0
Local nValimp2  := 0
Local nValimp1  := 0
Local nBase1    := 0
Local nBase2    := 0
Local cSer2     := ""
Local cSerOri   := ""
Local dVenctoRe := CTOD("  /  /  ")
Local nlBasePar := 0
Local nlBase    := 0
Local nlF3Base  := 0
Local nlExpoPar := 0 //Total parcial
Local nlExpo    := 0 //Total geral
Local nlExonPar := 0 //Total parcial
Local nlExon    := 0 //Total geral
Local nlInafPar := 0 //Total parcial
Local nlInaf    := 0  //Total geral
Local nlIscPar  := 0 //Total parcial
Local nlIsc     := 0 //Total geral
Local nlIgvPar  := 0 //Total parcial
Local nlIgv     := 0 //Total geral
Local nlValCPar := 0
Local nlValC    := 0
Local cCorrela  := ""
Local nlTotRel  := 0

	FOR nCont := LEN(ALLTRIM(cDir)) TO 1 STEP -1
		IF SUBSTR(cDir,nCont,1)=='\'
			cDir:=Substr(cDir,1,nCont)
			EXIT
		ENDIF

	NEXT

	 // AJUSTE NO NOME ANTONIO 20/03/2013
	cArq += "LE"                            // Fixo  'LE'
	cArq +=  AllTrim(SM0->M0_CGC)           // Ruc
	cArq +=  AllTrim(Str(Year(MV_PAR02)))   // Ano
	cArq +=  AllTrim(Strzero(Month(MV_PAR02),2))  // Mes
	cArq +=  "00"                            // Fixo '00'
	cArq += "140100"                         // Fixo '140100'
	cArq += "00"                             // Fixo '00'
	cArq += "1"
	PER->(dbGoTop())
	dbSelectArea("PER")
	If PER->(!EOF())
		cArq += "1"
	Else
		cArq += "0"
	EndIf
	cArq += "1"
	cArq += "1"
	cArq += ".TXT" // Extensao

	// Alteração realizada em 11/02/13 para atender OAS - Regiane
	//Nome do arquivo TXT conforme layout (7_2Nombres) - SUNAT
	nHdl := fCreate(cDir+cArq,nil,nil,.f.)

	If nHdl <= 0
		ApMsgStop("Ocorreu um erro ao criar o arquivo.")
	Else
		dbSelectArea("PER")
		PER->(dbGoTop())
		Do While PER->(!EOF())

			nSinal:= Iif(("NC"$PER->F3_ESPECIE .OR. PER->CCL_CODGOV=='25' ),-1,1)

			cFil    :=PER->F3_FILIAL
			cNFiscal :=PER->F3_NFISCAL
		    cSerie   :=PER->F3_SERIE
		    cClifor  :=PER->F3_CLIEFOR
		    cLoja    :=PER->F3_LOJA
		    cEspecie :=PER->F3_ESPECIE
		    cNome    :=PER->A1_NOME
		    cCGC     :=PER->A1_CGC
		    cPessFis :=PER->A1_PFISICA
		    cTipoDoc :=PER->A1_TIPDOC
		    cCodGov  :=PER->CCL_CODGOV
		    dEmissao :=PER->F3_EMISSAO

			cCorrela := Iif(alltrim(PER->F3_ESPECIE) $ "NF|NDC|NCE|NCP|NDI",PER->F2_NODIA,PER->F1_NODIA)

	        IF EMPTY(cCorrela)
	            cCorrela := BuscaCorre(cFil,cNFiscal,cSerie,cClifor,cLoja,dEmissao)
	        ENDIF
	        cSerieSF3 := (PER->&(SerieNfId("SF3",3,"F3_SERIE")))
			cTipoDoc_Anu:=''	
		    If lCpDoc
		    	cTipoDoc_Anu:=PER->F3_TPDOC
		    EndIf

		    lBrinde:= .F.

			IF ALLTRIM( cCGC)<>'Anulado'
				nValcont1 :=PER->F3_VALCONT-(PER->EXONERADA+PER->F3_BASIMP1+PER->F3_BASIMP2+PER->F3_VALIMP2+PER->F3_VALIMP1+PER->EXPORTACAO+PER->INAFECTA)
				nTxMoeda  :=PER->F2_TXMOEDA
				nExporta  :=PER->EXPORTACAO
				nExonera  :=PER->EXONERADA
				nInafecta :=PER->INAFECTA
				nValimp2  :=PER->F3_VALIMP2
				nValimp1  :=PER->F3_VALIMP1
				nBase1    :=PER->F3_BASIMP1
				nBase2    :=PER->F3_BASIMP2
				nValcont  :=0
			Else
				nValcont  :=0
				nTxMoeda  :=0
				nExporta  :=0
				nExonera  :=0
				nInafecta :=0
				nValimp2  :=0
				nValimp1  :=0
				nBase1    :=0
				nBase2    :=0
				cCorrela  := "0000"
			EndIf

		    dVenctoRe:=PER->E1_VENCREA

			cSer2:=""
			cSerOri:=""

			If lSerie2
				cSer2:=PER->F3_SERIE2
			EndIf
			If lSerOri
				cSerOri:=PER->F3_SERORI
		    EndIf

		    lImprime:=.T.

		    If PER->(Eof())
		    	lImprime:=.F.
		    EndIf

	        cSerieSF3:= (PER->&(SerieNfId("SF3",3,"F3_SERIE")))

			DbSelectArea("PER")
			PER->(DbSkip())

		    If PER->(!Eof())
		    	nlTotRel++
		    EndIf

			If lBrinde
	    		nBase1		:= 0
	        	nBase2		:= 0
	        	nValimp1	:= 0
	        	nValimp2	:= 0
	    	EndIf

			If nBase1 > 0 .And. nBase2 = 0
				nlBasePar	+= nBase1* nSinal //Total parcial
				nlBase		+= nBase1* nSinal //Total geral
				nlF3Base	:= nBase1* nSinal //Campo para a impressão
			Elseif nBase1 = 0 .And. nBase2 > 0
				nlBasePar	+= nBase2* nSinal //Total parcial
				nlBase		+= nBase2* nSinal //Total geral
				nlF3Base	:= nBase2* nSinal //Campo para a impressão
			Elseif nBase1 > 0 .And. nBase2 > 0
				nlBasePar	+= (nBase1 - nBase2)* nSinal //Total parcial
				nlBase		+= (nBase1 - nBase2)* nSinal //Total geral
				nlF3Base	:= (nBase1 - nBase2)* nSinal //Campo para a impressão
			Else
				nlBasePar	+= 0
				nlBase		+= 0
				nlF3Base	:= 0
			Endif

			IF ALLTRIM( cCGC)<>'Anulado'
				nlExpoPar += nExporta * nSinal //Total parcial
				nlExpo	  +=  nExporta * nSinal //Total geral
				nlExonPar += nExonera * nSinal //Total parcial
				nlExon    += nExonera * nSinal//Total geral

				nlInafPar += nInafecta* nSinal //Total parcial
				nlInaf    += nInafecta* nSinal //Total geral

				nlIscPar += nValimp2* nSinal //Total parcial
				nlIsc	 += nValimp2* nSinal //Total geral

				nlIgvPar += nValimp1* nSinal //Total parcial
				nlIgv	 += nValimp1* nSinal //Total geral

				nValcont := nValcont+nValcont1+nlExpoPar+nlBasePar+nlExonPar+nlInafPar+nlIscPar+nlIgvPar

	    		If lBrinde
	    			nValcont:=0
	    		EndIf

				nlValCPar +=  (nValcont1+nExporta+Abs(nlF3Base)+nExonera+nInafecta+nValimp2+nValimp1)* nSinal //Total parcial
				nlValC    +=  (nValcont1+nExporta+Abs(nlF3Base)+nExonera+nInafecta+nValimp2+nValimp1)* nSinal //Total geral

				If(cFil==PER->F3_FILIAL .And. cNFiscal==PER->F3_NFISCAL .And.    cSerie==PER->F3_SERIE  .And.     cClifor==PER->F3_CLIEFOR  .And.     cLoja==PER->F3_LOJA .And.  cEspecie==PER->F3_ESPECIE   )  .And. PER->(!Eof())
	  				lImprime:=.F.
				EndIf

			EndIf


		    lImprime:=.T.
		    If(cFil==PER->F3_FILIAL .And. cNFiscal==PER->F3_NFISCAL .And.    cSerie==PER->F3_SERIE  .And.     cClifor==PER->F3_CLIEFOR  .And.     cLoja==PER->F3_LOJA .And.  cEspecie==PER->F3_ESPECIE   )  .And. PER->(!Eof())
				lImprime:=.F.
		    EndIf

			If lImprime
				nSinal := Iif(("NC"$cEspecie .OR. cCodGov=='25' ),-1,1)
				cLin   := ""

				//01 - Periodo
				cLin += SubStr(DTOS(dEmissao),1,6)+"00"
				cLin += cSep

				//02 - Num correlativo
				cLin += AllTrim(cCorrela)
				cLin += cSep

				//03 - Numero correlativo del registro
				//cLin += "M"+StrZero(++nInd,9)
				If  AllTrim(cCorrela) == "0000"
					cLin += "M"+StrZero(nInd++,3)
				Else
					cLin += "M"+StrZero(1,3)
				EndIF

				//cLin += "M"+Right(AllTrim(cCorrela),9)
				cLin += cSep

				//04 - Fecha de emisión del Comprobante de Pago
				cLin += SubStr(DTOC(dEmissao),1,6)+SubStr(DTOS(dEmissao),1,4)
				cLin += cSep

				//05 - Fecha de Vencimiento o Fecha de Pago (1)
				// Alteração realizada em 08/02/13 para atender OAS - Regiane
				// Para NFs canceladas o campo 5 - tipo de documento = "00", sendo assim, este campo não é obrigatório
				cTpDoc:=""
				If Alltrim(cEspecie) $ "NDP|NDE|NCI|NCC"
					dbSelectArea("SF1")
					SF1->(DbSetOrder(1))
					If SF1->(dbSeek(cFil+cNFiscal+cSerie+cClifor+cLoja))
						cTpDoc := AllTrim(SF1->F1_TPDOC)
					Else
					    cTpDoc := AllTrim(cTipoDoc_Anu)
					EndIf
				Else
		           IF ! EMPTY(cCodGov)
		 	          cTpDoc := cCodGov
		    	   ELSE
		              cTpDoc :=BuscaTpDoc(cFil,cNFiscal,cSerie,cClifor,cLoja)
				   ENDIF
				ENDIF

				cSerieNf :=Alltrim(Iif(lSerOri .and. !Empty(cSerOri),RetNewSer(cSerOri),Iif(lSerie2 .and. !Empty(cSer2),RetNewSer(cSer2),RetNewSer(cSerie)) ))
				If AllTrim(cTpDoc) == "14" .AND. ALLTRIM( cCGC) <> 'Anulado'
					If !Empty(AllTrim(cCodGov)) .AND. ! EMPTY(dVenctoRe)
						cLin += SubStr(DTOC(dVenctoRe),1,6)+SubStr(DTOS(dVenctoRe),1,4)
					Else
						cLin += "01/01/0001"
					EndIf
				Else
			        cLin += "01/01/0001"
				EndIf

				cLin += cSep

				//06 Tipo de Comprobante de Pago o Documento tabela 10
				// ----------------------------------------------------------------------------------- //
				// Adicionado por SISTHEL para impresion de la serie 2 ( factura electrocnica - Peru ) //
				// ----------------------------------------------------------------------------------- //
				SFP->( dbSetOrder(5) )	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE, R_E_C_N_O_, D_E_L_E_T_
				IF Alltrim(cEspecie) == "NF"
					If SFP->( dbSeek( xFilial("SFP")+cFil+cSerie+"1" ) )
						cEspSFP := "1"
					Elseif SFP->( dbSeek( xFilial("SFP")+cFil+cSerie+"6" ) )
						cEspSFP := "6"
					EndIF
				ElseIf Alltrim(cEspecie) == "NCC"
					cEspSFP := "2"
				ElseIf Alltrim(cEspecie) == "NDC"
					cEspSFP := "3"
				ElseIf Alltrim(cEspecie) == "NCI"
					cEspSFP := "4"
				ELSEIF Alltrim(cEspecie) == "NDI"
					cEspSFP := "5"
				EndIf



				If SFP->( dbSeek( xFilial("SFP")+ cFil + cSerie+cEspSFP ) )
					If lSer3 .And. !Empty(SFP->FP_YSERIE)
						cSerieNf := Alltrim(SFP->FP_YSERIE)
						If Len( Alltrim(SFP->FP_YSERIE) ) > 4
							cTpDoc := "12"
						EndIf
					EndIf
				EndIf

				If !EMPTY(cCodGov) .And. AllTrim(cCGC) <> 'Anulado'
					cTpDoc:= Trim(cCodGov)
				ElseIf cTpDoc <> "12" .And. AllTrim(cCGC) <> 'Anulado'
					cTpDoc:= Trim(BuscaTpDoc(cFil,cNFiscal,cSerie,cClifor,cLoja))
				ElseIf  AllTrim(cCGC) == 'Anulado' .and. lCpDoc
					cTpDoc := AllTrim(cTipoDoc_Anu)
				EndIf

				cLin += AllTrim(cTpDoc)
				cLin += cSep

				//07 Número serie del comprobante de pago o documento o número de serie de la maquina registradora
				nT:=Len(cSerieNf)+1

				// ----------------------------------------------------------------------------------- //
				// Adicionado por SISTHEL para impresion de la serie 2 ( factura electrocnica - Peru ) //
				// ----------------------------------------------------------------------------------- //
				SFP->( dbSetOrder(5) )	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE, R_E_C_N_O_, D_E_L_E_T_
				If SFP->( dbSeek( xFilial("SFP")+cFil+cSerieNf+"1" ) )
					If lSer3 .And. !Empty(SFP->FP_YSERIE)
						cSerieNf := Alltrim(SFP->FP_YSERIE)
					EndIf
				Else
					If SFP->( dbSeek( xFilial("SFP")+cFil+cSerieNf+"6" ) )
						If lSer3 .And. !Empty(SFP->FP_YSERIE)
							cSerieNf := Alltrim(SFP->FP_YSERIE)
						EndIf
					EndIf
				EndIf

				If Len(cSerieNf)<=3
					cSerieNf := Replicate("0",4-Len(cSerieNf))+cSerieNf
				EndIf
				// -------------------------------------------------------------------------[ Fim ]-- //

				If lSer3 .AND. LEN(ALLTRIM(cSerieNf))<=3
					If !Empty(cSer2) .And. Subs(cSer2,1,1) $ "B|E|F"
						cSerieNf := Alltrim(cSer2)
					Else
						cSerieNf := AllTrim(RetNewSer(cSerie))
					EndIf

					nTam:= TamSX3("F3_SERIE")[1]

					If nTam <= 3 .And. Subs(cSerie,1,1) $ "B|E|F"
						For nT := Len(cSerieNf)+1 to 4
							cSerieNf:= cSerieNf + "0"
						Next
					Else
						cSerieNf := Replicate("0",4-Len(cSerieNf))+cSerieNf
					EndIf
				EndIf

				If AllTrim(cTpDoc) $ ('05')
					cLin +=  "4"
				Else
					cLin += AllTrim(cSerieNf)
				EndIf

				cLin += cSep
				//08 Número del comprobante de pago o documento.
				If AllTrim(cTpDoc) $ "01|03|04|06|07|08|36"
					cLin += Right(AllTrim(cNFiscal),8)
				elseIf AllTrim(cTpDoc) $ "00|12|13|14|15|16|17|18|19|21|24|26|27|28|29|30|32|37|43|44|45|49|87|88"
					cLin += Right(AllTrim(cNFiscal),20)
				elseIf AllTrim(cTpDoc) $ "05|55|56|"
					cLin += Right(AllTrim(cNFiscal),11)
				elseIf AllTrim(cTpDoc) $ "11"
					cLin += Right(AllTrim(cNFiscal),15)
				elseIf AllTrim(cTpDoc) $ "23|25|34|35|48"
					cLin += Right(AllTrim(cNFiscal),7)
				Else
					cLin += AllTrim(cNFiscal)
				EndIF

				cLin += cSep
				//09   1. Para efectos del registro de tickets o cintas emitidos por máquinas registradoras que no otorguen
				//			derecho a crédito fiscal de acuerdo a las normas de Comprobantes de Pago y opten por anotar el importe total
				//			de las operaciones realizadas por día y por máquina registradora, registrar el número final (2).
				//		2. Se permite la consolidación diaria de las Boletas de Venta emitidas de manera electrónica
				// 			Alteração realizada em 08/02/13 para atender OAS - Regiane
				//			Peru trabalha de forma analitica não consolidada por isto registrar "0"
				cLin += ""
				cLin += cSep

				//10 Tipo de Documento de Identidad del cliente
				If AllTrim(cTpDoc) $ "00|05|06|07|08|11|12|13|14|15|16|18|19|23|26|28|30|34|35|36|37|55|56|87|88";
					.Or. ALLTRIM( cCGC)=='Anulado';
					.Or. (AllTrim(StrTran(Transform( nlExpoPar,"@E 999999999.99"),",",".")) > AllTrim(StrTran(Transform(0 * nSinal,"@E 999999999.99"),",",".")));
					.Or. (AllTrim(StrTran(Transform( nValcont,"@E 999999999.99"),",",".")) < AllTrim(StrTran(Transform(0 * nSinal,"@E 999999999.99"),",",".")) .And. AllTrim(cTpDoc)$ "03|12");
					.Or. (AllTrim(cTpDoc)) == ""//.Or. (AllTrim(cTpDoc)) <> ""
					cLin += "0"
				Else
					cLin += IIF(!Empty(AllTrim(cTipoDoc)),strzero(Val(cTipoDoc),1),"0")
				EndIf
				cLin += cSep


				//11 - Número de Documento de Identidad del cliente
				If AllTrim(cTipoDoc) $ "06";
					.Or. ALLTRIM( cCGC)=='Anulado';
					.Or. (AllTrim(StrTran(Transform( nlExpoPar,"@E 999999999.99"),",",".")) > AllTrim(StrTran(Transform(0 * nSinal,"@E 999999999.99"),",",".")));
					.Or. (AllTrim(StrTran(Transform( nValcont,"@E 999999999.99"),",",".")) < AllTrim(StrTran(Transform(0 * nSinal,"@E 999999999.99"),",",".")) .And. AllTrim(cTpDoc)$ "03|12")
					cLin += IIF(!Empty(AllTrim( cCGC)),AllTrim( cCGC),"1")
				ELSE
				    cLin += IIF(!Empty(AllTrim(cPessFis)),AllTrim(cPessFis),"1")
				ENDIF
				cLin += cSep


				//12 Apellidos y nombres, denominación o razón social  del cliente.
				If AllTrim(cTpDoc) $ "00|05|06|07|08|11|12|13|14|15|16|18|19|23|26|28|30|34|35|36|37|55|56|87|88";
					.Or. ALLTRIM( cCGC)=='Anulado';
					.Or. (AllTrim(StrTran(Transform( nlExpoPar,"@E 999999999.99"),",",".")) > AllTrim(StrTran(Transform(0 * nSinal,"@E 999999999.99"),",",".")));
					.Or. (AllTrim(StrTran(Transform( nValcont,"@E 999999999.99"),",",".")) < AllTrim(StrTran(Transform(0 * nSinal,"@E 999999999.99"),",",".")) .And. AllTrim(cTpDoc)$ "03|12");
					.Or. (AllTrim(cTpDoc)) <> ""
					cLin += AllTrim(cNome)
				Else
					cLin += ""
				EndIF
				cLin += cSep

				//13 Valor facturado de la exportación
	  			cLin += AllTrim(StrTran(Transform( nlExpoPar,"@E 999999999.99"),",","."))
				cLin += cSep

				//14 Base imponible de la operación gravada (4)
				cLin += AllTrim(StrTran(Transform(nlBasePar,"@E 999999999.99"),",","."))
				cLin += cSep

				//15 Descuento de la Base Imponible
				cLin += ""
				cLin += cSep

				//16 Impuesto General a las Ventas y/o Impuesto de Promoción Municipal
				cLin += AllTrim(StrTran(Transform(nlIgvPar,"@E 999999999.99"),",","."))
				cLin += cSep

				//17 Descuento del Impuesto General a las Ventas y/o Impuesto de Promoción Municipal
				cLin += ""
				cLin += cSep

				//18 Importe total de la operación exonerada
				cLin += AllTrim(StrTran(Transform(nlExonPar,"@E 999999999.99"),",","."))
				cLin += cSep

				//19 Importe total de la operación inafecta
				cLin += AllTrim(StrTran(Transform(nlInafPar,"@E 999999999.99"),",","."))
				cLin += cSep

				//20 Impuesto Selectivo al Consumo, de ser el caso.
				cLin += AllTrim(StrTran(Transform(nlIscPar,"@E 999999999.99"),",","."))
				cLin += cSep

				//21 Base imponible de la operación gravada con el Impuesto a las Ventas del Arroz Pilado
				cLin += ""
				cLin += cSep

				//22 Impuesto a las Ventas del Arroz Pilado
				cLin += ""
				cLin += cSep

				//23 - Otros conceptos, tributos y cargos que no forman parte de la base imponible
				dbSelectArea("TRIB")
				TRIB->(dbSetOrder(1))
				If TRIB->(dbSeek(cNFiscal+cSerie+cClifor+cLoja))
					cLin += AllTrim(StrTran(Transform(TRIB->TRIBUTO * nSinal,"@E 999999999.99"),",","."))
				Else
					cLin += "0.00"
				Endif
				cLin += cSep

				//24 - Importe total del comprobante de pago nlValC
				cLin += AllTrim(StrTran(Transform( nValcont ,"@E 999999999.99"),",","."))
				cLin += cSep

				// Tratamento para as notas "NDC|NCE|NCP|NDI"
				cSerFre := cSerie
				cTipDoc := ""
				cNumDoc := ""
				dEmiss  := CTOD("  /  /  ")
				cSSerie := ""
				If Alltrim(cEspecie) $ "NDC|NCE|NCP|NDI"

					dbSelectArea("SF2")
					SF2->(dbSetOrder(1))
					If SF2->(dbSeek(cFil+cNFiscal+cSerie+cClifor+cLoja))

						If Len(Trim(SF2->F2_SERREF)) > 0

							dbSelectArea("SF2")
							SF2->(DbSetOrder(1))
							If SF2->(dbSeek(cFil+AvKey(SF2->F2_NFREF,"F2_DOC")+AvKey(SF2->F2_SERREF,"F2_SERIE")+AvKey(cClifor,"F2_CLIENTE")+AvKey(cLoja,"D2_LOJA")))
								dEmiss  := SF2->F2_EMISSAO
								cTipDoc := SF2->F2_TPDOC
								cSerie  := SF2->F2_SERIE
								cNumDoc := SF2->F2_DOC
								cSSerie := SF2->F2_SERIE

								SFP->( dbSetOrder(5) )	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE, R_E_C_N_O_, D_E_L_E_T_
								If SFP->( dbSeek( xFilial("SFP")+cFil+cSSerie+"1" ) )
									If lSer3 .And. !Empty(SFP->FP_YSERIE)
										cSSerie := Alltrim(SFP->FP_YSERIE)
									Else
										If 	lSerie2 .And. !Empty(SFP->FP_SERIE2)
											cSSerie := Alltrim(SFP->FP_SERIE2)
										EndIF
									EndIf
								Else
									If SFP->( dbSeek( xFilial("SFP")+cFil+cSSerie+"6" ) )
										If lSer3 .And. !Empty(SFP->FP_YSERIE)
											cSSerie := Alltrim(SFP->FP_YSERIE)
										Else
											If 	lSerie2 .And. !Empty(SFP->FP_SERIE2)
												cSSerie := Alltrim(SFP->FP_SERIE2)
											EndIF
										EndIf
									EndIf
								EndIf

								If Len(cSSerie)<=3
									cSSerie := Replicate("0",4-Len(cSSerie))+cSSerie
								EndIf
							EndiF
						EndIf
					EndIf

				ElseIf Alltrim(cEspecie) $ "NDP|NDE|NCI|NCC"

					dbSelectArea("SD1")
					SD1->(dbSetOrder(1))
					If SD1->(dbSeek(cFil+cNFiscal+cSerie+cClifor+cLoja))
						SF2->(dbSelectArea("SF2"))
						SF2->(dbSetOrder(1))
						If SF2->(dbSeek(cFil+AvKey(SD1->D1_NFORI,"F2_DOC")+AvKey(SD1->D1_SERIORI,"F2_SERIE")+AvKey(SD1->D1_FORNECE,"D2_CLIENTE")+AvKey(SD1->D1_LOJA,"D2_LOJA")))
							dEmiss  := SF2->F2_EMISSAO
							cTipDoc := SF2->F2_TPDOC
						EndIf
						Do While SD1->(!Eof()) .And. ALLTRIM(SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA) == ALLTRIM(cNFiscal+cSerie+cClifor+cLoja)
							If !Empty(SD1->D1_NFORI+SD1->D1_SERIORI)
								cSerie  := SD1->D1_SERIORI
								cNumDoc := SD1->D1_NFORI
							Endif

							cSSerie := SD1->D1_SERIORI
							SFP->( dbSetOrder(5) )	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE, R_E_C_N_O_, D_E_L_E_T_
							If SFP->( dbSeek( xFilial("SFP")+cFil+cSSerie+"1" ) )
								If lSer3 .And. !Empty(SFP->FP_YSERIE)
									cSSerie := Alltrim(SFP->FP_YSERIE)
								Else
									If 	lSerie2 .And. !Empty(SFP->FP_SERIE2)
										cSSerie := Alltrim(SFP->FP_SERIE2)
									EndIF
								EndIf
							Else
								If SFP->( dbSeek( xFilial("SFP")+cFil+cSSerie+"6" ) )
									If lSer3 .And. !Empty(SFP->FP_YSERIE)
										cSSerie := Alltrim(SFP->FP_YSERIE)
									Else
										If 	lSerie2 .And. !Empty(SFP->FP_SERIE2)
											cSSerie := Alltrim(SFP->FP_SERIE2)
										EndIF
									EndIf
								EndIf
							EndIf

							If Len(cSSerie)<=3
								cSSerie := Replicate("0",4-Len(cSSerie))+cSSerie
							EndIf

							SD1->(DbSkip())
						EndDo
					EndIf
				EndIf

				//25 - Código  de la Moneda (Tabla 4)
				cLin += ""
				cLin += cSep

				//26 - Tipo de cambio (5)
				cLin += ""
				cLin += cSep

				//27 - Fecha de emisión del comprobante de pago o documento original que se modifica (6)
				//		o documento referencial al documento que sustenta el crédito fiscal
				If AllTrim(cTpDoc) $ "07|08|87|88" .And. ALLTRIM( cCGC)<>'Anulado'
					If !Empty(dEmiss)
						cLin += SubStr(DTOC(dEmiss),1,6)+SubStr(DTOS(dEmiss),1,4)
					Else
						cLin += "01/01/0001"
					EndIf
				EndIf
				cLin += cSep

				//28 - Tipo del comprobante de pago que se modifica (6)
				If AllTrim(cTpDoc) $ "07|08|87|88" .And. ALLTRIM( cCGC)<>'Anulado'
					If !Empty(cTipDoc)
						cLin += AllTrim(cTipDoc)
					Else
						cLin += "00"
					EndIf
				EndIf
				cLin += cSep

				//29 - Número de serie del comprobante de pago que se modifica (6) o Código de la Dependencia Aduanera
				If AllTrim(cTpDoc) $ "07|08|87|88" .And. ALLTRIM(cCGC)<>'Anulado'
					// ----------------------------------------------------------------------------------- //
					// Adicionado por SISTHEL para impresion de la serie 2 ( factura electrocnica - Peru ) //
					// ----------------------------------------------------------------------------------- //
					SFP->( dbSetOrder(5) )	//FP_FILIAL, FP_FILUSO, FP_SERIE, FP_ESPECIE, R_E_C_N_O_, D_E_L_E_T_
					If SFP->( dbSeek( xFilial("SFP")+cFil+cSerie+"1" ) )
						If lSer3 .And. !Empty(SFP->FP_YSERIE)
							cSerie := Alltrim(SFP->FP_YSERIE)
						EndIf
					Else
						If SFP->( dbSeek( xFilial("SFP")+cFil+cSerie+"6" ) )
							If lSer3 .And. !Empty(SFP->FP_YSERIE)
								cSerie := Alltrim(SFP->FP_YSERIE)
							EndIf
						EndIf
					EndIf
					If Len(cSerie)<=3
						cSerie := Replicate("0",4-Len(cSerie))+cSerie
					EndIf
					// -------------------------------------------------------------------------[ Fim ]-- //
					If !Empty(cSSerie)
						cSerF := ""
						cSer  := Alltrim(cSSerie)
						nTot1 := Len(cSer)+1
							For nTot1 := Len(cSer)+1 to 4
								cSerF+="0"
							Next
						cSerF += cSSerie
						cLin += AllTrim(cSerF)
					Else
						cLin += "-"
					EndIf
				EndIf
				cLin += cSep

				//30 - Número del comprobante de pago que se modifica (6) o Número de la DUA, de corresponder
				If AllTrim(cTpDoc) $ "07|08|87|88" .And. ALLTRIM( cCGC)<>'Anulado'
					If !Empty(cNumDoc)
						cLin += Right(AllTrim(cNumDoc),8)
					Else
						cLin += "-"
					EndIf
				EndIF
				cLin += cSep

				//31 - Identificación del Contrato o del proyecto en el caso de los Operadores de las sociedades
				//     irregulares, consorcios, joint ventures u otras formas de contratos de colaboración empresarial,
				//     que no lleven contabilidad independiente.
				cLin += ""
				cLin += cSep

				//32 - Error tipo 1: inconsistencia en el tipo de cambio
				cLin += ""
				cLin += cSep

				//33 - Indicador de Comprobantes de pago cancelados con medios de pago
				cLin += ""
				cLin += cSep

				//34 - Estado que identifica la oportunidad de la anotación o indicación si ésta corresponde a alguna
				//     de las situaciones previstas en el inciso e del artículo 8°
				IF SubStr(DTOS(MV_PAR01),1,6)==SubStr(DTOS(dEmissao),1,6)
					IF ALLTRIM( cCGC)=='Anulado'
						cLin += "2"
					Else
				   		cLin += "1"
				   	EndIf
				ELSEIF dEmissao >= MV_PAR01-365
					IF ALLTRIM( cCGC)=='Anulado'
						cLin += "2"
					Else
				   		cLin += "8"
				   	EndIf
				ENDIF

				cLin += cSep
				cLin += chr(13)+chr(10)
				fWrite(nHdl,cLin)

				nValorC   := 0
				nlExpoPar := 0
				nlF3Base  := 0
				nlExonPar := 0
				nlInafPar := 0
				nValcont  := 0
				nlIgvPar  := 0
				nlBasePar := 0

			EndIf
		EndDo
		fClose(nHdl)
		MsgAlert(STR0064) //  ANTONIO 20/03/2013
	EndIf

Return Nil

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³BuscaCorre³ Autor ³ Totvs                 ³ Data | Jan/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Busca Correlativo Caso em Branco                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³BuscaCorre(ExpA1,ExpA2,ExpA3,ExpA4,ExpA5 )                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 = Tabela                                              ³±±
±±³          ³ExpA2 = Recno de Origem                                     ³±±
±±³          ³ExpA3 = Nr. Ordem de recebimento                            ³±±
±±³          ³ExpA6 = Fiilal                                              ³±±
±±³          ³ExpA7 = Numero                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BuscaCorre(cFil,cDoc,cSer,cForn,cLoj,dEmis)
Local nRecno1 := 0
Local cNodia  := "  "
Local aArea   := GetArea()

	If alltrim(PER->F3_ESPECIE) $ "NF|NDC|NCE|NCP|NDI"
		///COLOCAR CONDICION PARA BUSCAR LA NODIA DE LAS NOTAS DE CREDITO.
		cSql003 := " SELECT MAX(R_E_C_N_O_) RECNO1  "
		cSql003 += " FROM "+ RetSqlName("SF2") + " SF2 "
		cSql003 += " WHERE SF2.F2_FILIAL  = '"+cFil+"' "
		cSql003 += "   AND SF2.F2_DOC     = '"+cDoc+"' "
		cSql003 += "   AND SF2.F2_SERIE   = '"+cSer+"' "
		cSql003 += "   AND SF2.F2_CLIENTE = '"+cForn+"' "
		cSql003 += "   AND SF2.F2_LOJA    = '"+cLoj+"' "

		cAliasCor := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasCor,.T.,.T.)
		(cAliasCor)->(dBGotop())
	Else
		cSql003 := " SELECT MAX(R_E_C_N_O_) RECNO1  "
		cSql003 += " FROM "+ RetSqlName("SF1") + " SF1 "
		cSql003 += " WHERE SF1.F1_FILIAL  = '"+cFil+"' "
		cSql003 += "   AND SF1.F1_DOC     = '"+cDoc+"' "
		cSql003 += "   AND SF1.F1_SERIE   = '"+cSer+"' "
		cSql003 += "   AND SF1.F1_FORNECE = '"+cForn+"' "
		cSql003 += "   AND SF1.F1_LOJA    = '"+cLoj+"' "

		cAliasCor := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasCor,.T.,.T.)
		(cAliasCor)->(dBGotop())
	EndIf

	IF ! EOF()
		nRecno1 := (cAliasCor)->RECNO1
		(cAliasCor)->(DbCLoseArea())
		cSql003 := " SELECT CT2_SEGOFI  "
		cSql003 += " FROM "+ RetSqlName("CV3") + " CV3, "+ RetSqlName("CT2") + " CT2 "
		cSql003 += " WHERE CV3.CV3_FILIAL = '"+cFil+"' "

		If PER->F3_ESPECIE $ "NF|NDC"
			cSql003 += "   AND CV3.CV3_TABORI  = 'SF2' "
		Else
			cSql003 += "   AND CV3.CV3_TABORI  = 'SF1' "
		EndIf

		cSql003 += "   AND CV3.CV3_RECORI  = '"+ALLTRIM(str(nRecno1,17))+"' "
		cSql003 += "   AND CV3.D_E_L_E_T_ = ' ' "
		cSql003 += "   AND CV3.CV3_FILIAL  = CT2.CT2_FILIAL  "
		cSql003 += "   AND CV3.CV3_DTSEQ   = CT2.CT2_DATA  "
		cSql003 += "   AND CV3.CV3_SEQUEN  = CT2.CT2_SEQUEN  "
		cSql003 += "   AND CT2.CT2_SEGOFI <> '        '  "
		cSql003 += "   AND CT2.D_E_L_E_T_ = ' ' "

		cAliasCor := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasCor,.T.,.T.)
		(cAliasCor)->(dBGotop())
		IF (cAliasCor)->(! EOF()) .AND. !Empty((cAliasCor)->CT2_SEGOFI)
			cNodia := (cAliasCor)->CT2_SEGOFI
		ENDIF
	ENDIF
	RestArea(aArea)
	(cAliasCor)->(DbCLoseArea())

Return(cNodia)

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³BuscaTpDoc³ Autor ³ Totvs                 ³ Data | JUN/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Busca Tipo de documento de nota cancelada                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³BuscaCorre(ExpA1,ExpA2,ExpA3,ExpA4,ExpA5 )                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 = Filial                                              ³±±
±±³          ³ExpA2 = Doc                                                 ³±±
±±³          ³ExpA3 = Serie                                               ³±±
±±³          ³ExpA6 = Cliente/Fornecedor                                  ³±±
±±³          ³ExpA7 = Loja                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BuscaTpDoc(cFil,cDoc,cSer,cForn,cLoj)
Local cTpDoc := SPACE(2)
Local aArea  := GetArea()

	cSql004 := " SELECT F2_TPDOC  "
	cSql004 += " FROM "+ RetSqlName("SF2") + " SF2 "
	cSql004 += " WHERE SF2.F2_FILIAL  = '"+cFil+"' "
	cSql004 += "   AND SF2.F2_DOC     = '"+cDoc+"' "
	cSql004 += "   AND SF2.F2_SERIE   = '"+cSer+"' "
	cSql004 += "   AND SF2.F2_CLIENTE = '"+cForn+"' "
	cSql004 += "   AND SF2.F2_LOJA    = '"+cLoj+"' "
	cSql004 += "   AND SF2.D_E_L_E_T_ <> '*' "

	cAliasTpd := GetNextAlias()
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql004 ), cAliasTpd,.T.,.T.)
	(cAliasTpd)->(dBGotop())
	IF ! EOF()
	   cTpDoc :=(cAliasTpd)->F2_TPDOC
	ENDIF
	RestArea(aArea)

Return(cTpDoc)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³VerFrete   ³ Autor ³ Marco Aurelio - Mano    ³ Data ³28/07/14  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Verifica se consta valor de frete(FOB) calculado na Nota       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³VerFrete()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Localizacao Peru                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerFrete(cDoc,cSerie,cCli,cLoja)
Local aArea     := GetArea()		// Salva area atual para posterior restauracao
Local cAliasTrb := GetNextAlias()	// Pega proxima area temporaria disponivel
Local cQuery    := ""				// Auxiliar para execucao de query
Local nFrete    := 0 				// Valor do frete

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Colunas a serem exibidas como resultado da query ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "SELECT SUM(D2_VALFRE) FRETE "

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tabela do filtro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery += "FROM "+RetSqlName("SD2")+" SD2 "	// Itens da Nota

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Condicoes para filtro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery += "WHERE "
	cQuery += "D2_FILIAL  = '"+xFilial("SD2")+"' AND "
	cQuery += "D2_DOC     = '"+cDoc+"' AND "
	cQuery += "D2_SERIE   = '"+cSerie+"' AND "
	cQuery += "D2_CLIENTE = '"+cCli+"' AND "
	cQuery += "D2_LOJA    = '"+cLoja+"' AND "
	cQuery += "SD2.D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTRB,.T.,.T.)

	TcSetField(cAliasTrb,"FRETE","N",14,2)

	nFrete := (cAliasTRB)->FRETE

RestArea(aArea)
Return(nFrete)

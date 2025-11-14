
#Include "MATR540.CH"
#Include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSR540  ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 07.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Comissoes.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLSR540(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsR540(cPerg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnrel
LOCAL titulo 	:= STR0001  //"Relatorio de Comissäes"
LOCAL cDesc1 	:= STR0002  //"Emiss„o do relatorio de Comissäes."
LOCAL tamanho	:= "M"
LOCAL limite 	:= 132
LOCAL cString	:="SE3"
LOCAL cExt 	 	:= ""
LOCAL cAliasAnt := Alias()
LOCAL cOrdemAnt := IndexOrd()
LOCAL nRegAnt   := Recno()
Local lPerg		:= cPerg = Nil

DEFAULT cPerg := "PLR540"

PRIVATE aReturn := { OemToAnsi(STR0003), 1,OemToAnsi(STR0004), 1, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE nomeprog:="PLSR540"
PRIVATE aLinha  := { },nLastKey := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Mes Base Movimento                               ³
//³ mv_par02 // Ano Base Movimento                               ³
//³ mv_par03 // Codigo da Operadora                              ³
//³ mv_par04 // Aliquota de IR                                   ³
//³ mv_par05 // Considera quais ? Abertas/Pagas/Ambas            ³
//³ mv_par06 // Relatorio ? Analitico/Sintetico                  ³
//³ mv_par07 // Detalha ate o nivel ? Empresa/Familia/Usuario    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lPerg
	Pergunte(cPerg,.f.)
Endif

wnrel := "PLSR540"
wnrel := SetPrint(cString,wnrel,cPerg,titulo,cDesc1,"","",.F.,"",.F.,Tamanho)

If nLastKey==27
	Set Filter to
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey ==27
	Set Filter to
	Return
Endif

RptStatus({|lEnd| C540Imp(@lEnd,wnRel,cString)},Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C540IMP  ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 07.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSR540			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function C540Imp(lEnd,WnRel,cString)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL CbCont,cabec1,cabec2
LOCAL tamanho 	:= "M"
LOCAL limite  	:= 132
LOCAL nomeprog	:= "PLSR540"
LOCAL nAc1		:=0,nAc2:=0,nAg1:=0,nAg2:=0,nAc3:=0,nAg3:=0
LOCAL lContinua	:=.T.
LOCAL cBase  	:= ""
Local nDecs    	:= GetMv("MV_CENT")
Local lPula 	:= .F.
Local cCodVen 	:= cEquipe := cCodPla := cCodEmp := cCodFam := cCodUsu := "", lCab := .F.
Local cTipCal   := ""
Local cFolMes	:= GetMv("MV_FOLMES")	// Mes Atual do calculo da folha
Local nVlNiv1	:= nVlNiv2 := 0
Local bChave	:= { || .T. }
Local cAtuEmp 	:= cAtuFam := cTipReg := ""
Local aVlrDet	:= {}, nVlrDet := 1
Local cMvVLRETIR := GetMV("MV_VLRETIR")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Imporessao do Cabecalho e Rodape   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt    := Space(10)
cbcont   := 00
li       := 80
m_pag    := 01
imprime  := .T.

nTipo := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos cabecalhos                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo := OemToAnsi(STR0008)+ " - Mes " + mv_par01 + "/" + mv_par02  //"RELATORIO DE COMISSOES"

cabec1:="EMPRESA / DESCRICAO                   PRODUTO / DESCRICAO                VALOR BASE   % VLR  VLR COMISSAO E/B NIVEL/FORMA DE CALCULO"
If mv_par06 = 1 .And. mv_par07 > 1
	cabec2:="                                      FAMILIA / USUARIO"
Else
	cabec2:=""
Endif

BA1->(DbSetOrder(2))

DbSelectArea("BMZ")
DbSetOrder(2)
cFiltro := 	"SELECT COUNT(*) CONTADOR FROM " + RetSqlName("BMZ") + " BMZ "+;
			"WHERE BMZ_FILIAL = '" + xFilial("BMZ") + "' AND "+;
			"BMZ_CODINT = '" + mv_par03 + "' AND " +;
			"BMZ_ANOPAG = '" + mv_par02 + "' AND " +;
			"BMZ_MESPAG = '" + mv_par01 + "' AND BMZ_BASE > 0 AND D_E_L_E_T_ <> '*'"

If mv_par05 = 1			// Somente em aberto
	If cFolMes <= mv_par02 + mv_par01
		cFiltro += 	" AND ((BMZ_MAT <> '') OR ("
	Else		
		cFiltro += 	" AND "
	Endif
	cFiltro +=	"EXISTS(SELECT R_E_C_N_O_ FROM " +	RetSqlName("SE3") + " WHERE "+;
				"E3_FILIAL = '" + xFilial("SE3") + "' AND " +;
				"E3_VEND = BMZ.BMZ_CODVEN AND E3_BAIEMI = BMZ.BMZ_BAIEMI AND "+;
				"E3_PREFIXO = BMZ.BMZ_PREFIX AND E3_NUM = BMZ.BMZ_NUMTIT AND "+;
				"E3_PARCELA = BMZ.BMZ_PARCEL AND E3_TIPO = BMZ.BMZ_TIPTIT AND "+;
				"BMZ.BMZ_MAT = '' AND E3_ORIGEM = 'P' AND E3_DATA = ' ' AND " +;
				"E3_SEQ = BMZ.BMZ_SEQSE3 AND D_E_L_E_T_ <> '*')"
	If cFolMes <= mv_par02 + mv_par01
		cFiltro += 	"))"
	Endif
ElseIf mv_par05 = 2		// Somente Pagas
	If cFolMes >= mv_par02 + mv_par01
		cFiltro += 	" AND ((BMZ_MAT <> '') OR ("
	Else		
		cFiltro += 	" AND "
	Endif
	cFiltro += 	"EXISTS(SELECT R_E_C_N_O_ FROM " +	RetSqlName("SE3") + " WHERE "+;
				"E3_FILIAL = '" + xFilial("SE3") + "' AND " +;
				"E3_VEND = BMZ.BMZ_CODVEN AND E3_BAIEMI = BMZ.BMZ_BAIEMI AND "+;
				"E3_PREFIXO = BMZ.BMZ_PREFIX AND E3_NUM = BMZ.BMZ_NUMTIT AND "+;
				"E3_PARCELA = BMZ.BMZ_PARCEL AND E3_TIPO = BMZ.BMZ_TIPTIT AND "+;
				"BMZ.BMZ_MAT = '' AND E3_ORIGEM = 'P' AND E3_DATA <> ' ' AND " +;
				"E3_SEQ = BMZ.BMZ_SEQSE3 AND D_E_L_E_T_ <> '*')"
	If cFolMes >= mv_par02 + mv_par01
		cFiltro += 	"))"
	Endif
Endif

cFiltro := ChangeQuery(cFiltro)
	
dbUseArea(.T., "TOPCONN", TCGenQry(,,cFiltro), "BMZQRY", .F., .T.)
SetRegua(CONTADOR)		// Total de Elementos da regua
DbCloseArea()

cFiltro := 	"SELECT * FROM " + RetSqlName("BMZ") + " BMZ "+;
			"WHERE BMZ_FILIAL = '" + xFilial("BMZ") + "' AND "+;
			"BMZ_CODINT = '" + mv_par03 + "' AND " +;
			"BMZ_ANOPAG = '" + mv_par02 + "' AND " +;
			"BMZ_MESPAG = '" + mv_par01 + "' AND BMZ_BASE > 0 AND D_E_L_E_T_ <> '*' "

If mv_par05 = 1			// Somente em aberto
	If cFolMes <= mv_par02 + mv_par01
		cFiltro += 	" AND ((BMZ_MAT <> '') OR ("
	Else		
		cFiltro += 	" AND "
	Endif
	cFiltro +=	"EXISTS(SELECT R_E_C_N_O_ FROM " +	RetSqlName("SE3") + " WHERE "+;
				"E3_FILIAL = '" + xFilial("SE3") + "' AND " +;
				"E3_VEND = BMZ.BMZ_CODVEN AND E3_BAIEMI = BMZ.BMZ_BAIEMI AND "+;
				"E3_PREFIXO = BMZ.BMZ_PREFIX AND E3_NUM = BMZ.BMZ_NUMTIT AND "+;
				"E3_PARCELA = BMZ.BMZ_PARCEL AND E3_TIPO = BMZ.BMZ_TIPTIT AND "+;
				"BMZ.BMZ_MAT = '' AND E3_ORIGEM = 'P' AND E3_DATA = ' ' AND " +;
				"E3_SEQ = BMZ.BMZ_SEQSE3 AND D_E_L_E_T_ <> '*')"
	If cFolMes <= mv_par02 + mv_par01
		cFiltro += 	"))"
	Endif
ElseIf mv_par05 = 2		// Somente Pagas
	If cFolMes >= mv_par02 + mv_par01
		cFiltro += 	" AND ((BMZ_MAT <> '') OR ("
	Else		
		cFiltro += 	" AND "
	Endif
	cFiltro += 	"EXISTS(SELECT R_E_C_N_O_ FROM " +	RetSqlName("SE3") + " WHERE "+;
				"E3_FILIAL = '" + xFilial("SE3") + "' AND " +;
				"E3_VEND = BMZ.BMZ_CODVEN AND E3_BAIEMI = BMZ.BMZ_BAIEMI AND "+;
				"E3_PREFIXO = BMZ.BMZ_PREFIX AND E3_NUM = BMZ.BMZ_NUMTIT AND "+;
				"E3_PARCELA = BMZ.BMZ_PARCEL AND E3_TIPO = BMZ.BMZ_TIPTIT AND "+;
				"BMZ.BMZ_MAT = '' AND E3_ORIGEM = 'P' AND E3_DATA <> ' ' AND " +;
				"E3_SEQ = BMZ.BMZ_SEQSE3 AND D_E_L_E_T_ <> '*')"
	If cFolMes >= mv_par02 + mv_par01
		cFiltro += 	"))"
	Endif
Endif

cFiltro += "ORDER BY " + BMZ->(IndexKey())
cFiltro := ChangeQuery(cFiltro)
	
dbUseArea(.T., "TOPCONN", TCGenQry(,,cFiltro), "BMZQRY", .F., .T.)
cCodVen := BMZ_CODVEN

nAc1 := nAc2 := nAc3 := 0
	
While !Eof()
	IF lEnd
		@Prow()+1,001 PSAY OemToAnsi(STR0011)  //"CANCELADO PELO OPERADOR"
		lContinua := .F.
		Exit
	EndIF
	
	IncRegua()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa condicao do filtro do usuario                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lCab := .F.
	If li > 55
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		lCab := .T.
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona o Codigo do Vendedor e Imprime o seu Nome          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lPula := lCab
	If ! Empty(BMZQRY->BMZ_EQUIPE) .And. (BMZQRY->BMZ_EQUIPE <> cEquipe .Or. lCab)
		BWN->(dbSeek(xFilial("BWN")+BMZQRY->BMZ_EQUIPE))
		If ! lPula
			li ++
		Endif
		@li ++, 00 PSAY "Equipe   : " + BMZQRY->BMZ_EQUIPE + " " + BWN->BWN_NOME
		lPula := .T.
	Endif
	If ! Empty(BMZQRY->BMZ_CODVEN) .And. (BMZQRY->BMZ_CODVEN <> cCodVen .Or. lCab)
		SA3->(dbSeek(xFilial("SA3")+BMZQRY->BMZ_CODVEN))
		If ! lPula
			li ++
		Endif
		@li ++, 00 PSAY OemToAnsi(STR0012) + BMZQRY->BMZ_CODVEN + " " +;
						AllTrim(SA3->A3_NOME) + If(! Empty(BMZQRY->BMZ_MAT),;
						" - Matricula " + BMZQRY->BMZ_MAT, "")//"Vendedor : "
		lPula := .T.
	Endif
	
    nVlNiv1 := 0
    nVlNiv2 := 0
	If mv_par06 = 2
		cCodVen := BMZ_CODVEN
		cEquipe := BMZ_EQUIPE
		While ! BMZQRY->(Eof()) .And. 	BMZQRY->BMZ_EQUIPE = cEquipe .And.;	
										BMZQRY->BMZ_CODVEN = cCodVen
			nVlNiv1 += BMZQRY->BMZ_BASE
			nVlNiv2 += BMZQRY->BMZ_COMIS
			nAc1 += BMZQRY->BMZ_BASE
			nAc2 += BMZQRY->BMZ_COMIS
			BMZQRY->(DbSkip())
		EndDo
		@ li,072 PSAY nVlNiv1	Picture tm(0,13,nDecs)
		@ li,093 PSAY nVlNiv2	Picture tm(0,12,nDecs)
	Else
		cCodVen := BMZ_CODVEN
		cEquipe := BMZ_EQUIPE
		cAtuEmp := BMZQRY->BMZ_CODEMP
		cAtuFam := Subs(BMZQRY->BMZ_MATUSU, 9, 6)
		cTipReg := Right(BMZQRY->BMZ_MATUSU, 2)
		bChave  := { || ! BMZQRY->(Eof()) .And. BMZQRY->BMZ_CODEMP = cAtuEmp .And.;
						BMZQRY->BMZ_EQUIPE = cEquipe .And. BMZQRY->BMZ_CODVEN = cCodVen  }
		If ! Empty(BMZQRY->BMZ_CODEMP) .And. (BMZQRY->BMZ_CODEMP <> cCodEmp .Or. lCab)
			BG9->(dbSeek(xFilial("BG9")+BMZQRY->BMZ_CODINT+BMZQRY->BMZ_CODEMP))
			@li, 00 PSAY BMZQRY->BMZ_CODEMP + " - " + Left(BG9->BG9_DESCRI, 30)
		Endif

		lPula := .F.
		If ! Empty(BMZQRY->BMZ_CODPLA) .And. (BMZQRY->BMZ_CODPLA <> cCodPla .Or. lCab)
			BI3->(dbSeek(xFilial("BI3")+BMZQRY->BMZ_CODINT+BMZQRY->BMZ_CODPLA+;
			BMZQRY->BMZ_VERSAO))
			@li, 38 PSAY BMZQRY->BMZ_CODPLA + " " + Left(BI3->BI3_DESCRI, 26)
			lPula := .T.
		Endif
		If mv_par07 > 1		// Nivel de Familia
			bChave  := { || ! BMZQRY->(Eof()) .And. BMZQRY->BMZ_CODEMP = cAtuEmp .And.;
							Subs(BMZQRY->BMZ_MATUSU, 9, 6) = cAtuFam .And.;
							BMZQRY->BMZ_EQUIPE = cEquipe .And. BMZQRY->BMZ_CODVEN = cCodVen }
			If ! Empty(Subs(BMZ_MATUSU, 9, 6)) .And. (Subs(BMZ_MATUSU, 9, 6) <> cCodFam .Or. lCab)
				BA3->(DbSeek(	xFilial("BA3") + BMZQRY->BMZ_CODINT + BMZQRY->BMZ_CODEMP +;
								Subs(BMZQRY->BMZ_MATUSU, 9, 6)))
				If lPula
					li ++
				Endif
				If Empty(BMZ_CONEMP) .And. ! Empty(BA3->BA3_NUMCON)
					@li, 38 PSAY 	"Familia : " + Subs(BMZ_MATUSU, 9, 6) +;
										" - " + BA3->BA3_NUMCON
				Else
					@li, 38 PSAY "Familia : " + Subs(BMZ_MATUSU, 9, 6)
				Endif
				lPula := .T.
			Endif
		Endif
		
		If mv_par07 = 3		// Nivel de Usuario
			bChave  := { || ! BMZQRY->(Eof()) .And. BMZQRY->BMZ_CODEMP = cAtuEmp .And.;
							Subs(BMZQRY->BMZ_MATUSU, 9, 6) = cAtuFam .And.;
							Right(BMZQRY->BMZ_MATUSU, 2) = cTipReg .And.;
							BMZQRY->BMZ_EQUIPE = cEquipe .And. BMZQRY->BMZ_CODVEN = cCodVen }
			If ! Empty(BMZ_MATUSU) .And. (BMZ_MATUSU <> cCodUsu .Or. lCab)
				BA1->(DbSeek(xFilial("BA1") + BMZQRY->BMZ_MATUSU))
				If lPula
					li ++
				Endif
				If Empty(BMZ_CONEMP) .And. ! Empty(BA1->BA1_NUMCON) 
					@li, 38 PSAY "Usuario : " + BMZ_MATUSU + " - " + BA1->BA1_NUMCON
				Else
					@li, 38 PSAY "Usuario : " + BMZ_MATUSU
				Endif
			Endif
		Endif
		
        aVlrDet := {}
        While Eval(bChave)
			If BMZQRY->BMZ_QTDPAR = "1"
				cTipCal := "Parcela"
			Else
				cTipCal := "Qtd/" + QA_CBOX("BMZ_QTDVLR",BMZQRY->BMZ_QTDVLR)
			Endif
			cTipCal := Left(AllTrim(QA_CBOX("BMZ_NIVCAL",BMZQRY->BMZ_NIVCAL)) + "/" +;
									 cTipCal, 22)
			If mv_par07 < 3 .And. (nPos := Ascan(aVlrDet, {|x| x[4] = BMZQRY->BMZ_BAIEMI .And.;
																x[5] = cTipCal })) > 0
				aVlrDet[nPos][1] += BMZQRY->BMZ_BASE
				aVlrDet[nPos][3] += BMZQRY->BMZ_COMIS
				aVlrDet[nPos][2] := (aVlrDet[nPos][3] / aVlrDet[nPos][1]) * 100
			Else
	        	Aadd(aVlrDet, { 	BMZQRY->BMZ_BASE, BMZQRY->BMZ_PORC, BMZQRY->BMZ_COMIS,;
									BMZQRY->BMZ_BAIEMI, cTipCal })
			Endif
			nVlNiv1 += BMZQRY->BMZ_BASE
			nVlNiv2 += BMZQRY->BMZ_COMIS
			nAc1 += BMZQRY->BMZ_BASE
			nAc2 += BMZQRY->BMZ_COMIS
    	
			cCodVen := BMZ_CODVEN
			cEquipe := BMZ_EQUIPE
			cCodPla := BMZ_CODPLA+BMZ_VERSAO
			cCodEmp := BMZ_CODEMP
			cCodFam := Subs(BMZ_MATUSU, 9, 6)
			cCodUsu := BMZ_MATUSU 
			BMZQRY->(dbSkip())
		EndDo
		For nVlrDet := 1 To Len(aVlrDet)
			@ li,072 PSAY aVlrDet[nVlrDet][1]	Picture tm(0,13,nDecs)
			@ li,086 PSAY aVlrDet[nVlrDet][2]	Picture tm(0,6)
			@ li,093 PSAY aVlrDet[nVlrDet][3]	Picture tm(0,12,nDecs)
			@ li,107 PSAY aVlrDet[nVlrDet][4]	
			@ li,110 PSAY aVlrDet[nVlrDet][5]
			If nVlrDet < Len(aVlrDet)
				li ++
			Endif
		Next
	Endif
		
	If (nAc1+nAc2+nAc3) != 0 .And. (BMZ_CODVEN # cCodVen .Or. Eof())
		If mv_par06 = 1
			li++
			If li > 55
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
			EndIF
			@ li,000 PSAY "VENDEDOR -->"
			@ li,071 PSAY nAc1 	PicTure tm(nAc1,14,nDecs)
			@ li,086 PSAY (nAc2/nAc1)*100   PicTure "999.99"
			@ li,092 PSAY nAc2 	PicTure tm(nAc2,13,nDecs)
		Endif
		li++

		If mv_par04 > 0 .And. (nAc2 * mv_par04 / 100) > cMvVLRETIR //IR
			@ li, 000 PSAY OemToAnsi(STR0015)  //"TOTAL DO IR       --> "
			@ li, 092 PSAY (nAc2 * mv_par04 / 100) PicTure tm(nAc2 * mv_par04 / 100,13,nDecs)
			li ++
			@ li, 000 PSAY OemToAnsi(STR0017)  //"TOTAL (-) IR      --> "
			@ li, 092 PSAY nAc2 - (nAc2 * mv_par04 / 100) PicTure tm(nAc2,13,nDecs)
			li ++
		EndIf
		@ li, 00  PSAY __PrtThinLine()

		If mv_par06 = 1
			li := 60
		Endif
		nAg1 += nAc1
		nAg2 += nAc2
		nAc1 := nAc2 := nAc3 := 0
	EndIF
	li++
EndDo

IF (nAg1+nAg2+nAg3) != 0
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)

	@li, 000 PSAY "GERAL -->"
	@li, 071 PSAY nAg1	Picture tm(nAg1,14,nDecs)
	@li, 086 PSAY (nAg2/nAg1)*100 Picture "999.99"	
	@li, 092 PSAY nAg2	Picture tm(nAg2,13,nDecs)
	If mv_par04 > 0 .And. (nAg2 * mv_par04 / 100) > GetMV("MV_VLRETIR")//IR
		li ++
		@ li, 000 PSAY OemToAnsi(STR0015)  //"TOTAL DO IR       --> "
		@ li, 092 PSAY (nAg2 * mv_par04 / 100) PicTure tm((nAg2 * mv_par04 / 100),13,nDecs)
		li ++
		@ li, 000 PSAY OemToAnsi(STR0017)  //"TOTAL (-) IR       --> "
		@ li, 092 PSAY nAg2 - (nAg2 * mv_par04 / 100) Picture tm(nAg2,13,nDecs)
	EndIf
	roda(cbcont,cbtxt,tamanho)
EndIF

DbSelectArea("BMZQRY")
DbCloseArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se em disco, desvia para Spool                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()


Return

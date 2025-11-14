#INCLUDE "PROTHEUS.CH"
#INCLUDE "FINR325.CH"

#DEFINE _DELETED_ "*"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FINR325  ³ Autor ³ Cristiano D. Alarcon   ³ Data ³ 02.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Relatorio da lista de Clientes X Cobrador                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINR325( void )                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR ³ DATA   ³   BOPS  ³  MOTIVO DA ALTERACAO                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Paulo Augusto³18/07/06³         ³Conversao release 8.11 R.4             ³±±
±±³   Marco A.  ³08/12/16³SERINN001³Se aplica CTREE para evitar la creacion³±±
±±³             ³        ³-138     ³de tablas temporales de manera fisica  ³±±
±±³             ³        ³         ³en system.                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FINR325()

	Local oReport

	If TRepInUse()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport	:= ReportDef()
		oReport:PrintDialog()
	Else
		FINR325R3()
	EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Paulo Augusto          ³ Data ³18/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

	Local oReport	:= Nil
	Local oSection1	:= Nil
	Local oSection2	:= Nil
	Local cReport	:= "FINR325"
	Local cTitulo	:= OemToAnsi(STR0004)
	Local cDescri	:= OemToAnsi(STR0001) + " " + OemToAnsi(STR0002) + OemToAnsi(STR0003)
	Local oBreak1	:= Nil

	Pergunte("FIR325", .F.)

	oReport  := TReport():New(cReport, cTitulo, "FIR325", {|oReport| ReportPrint(oReport, "TRB")}, cDescri)
	oReport:SetTotalInLine(.F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define a 1a. secao do relatorio Valores nas Moedas   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSection1 := TRSection():New( oReport,STR0010 , {"TRB","SAQ"},{STR0008,STR0009},/*Campos do SX3*/,/*Campos do SIX*/)
	TRCell():New(oSection1, "AQ_COD"	, "SAQ", /*X3Titulo*/, /*Picture*/, /*Tamanho*/, /*lPixel*/, {||SAQ->AQ_COD})
	TRCell():New(oSection1, "AQ_NOME"	, "SAQ", /*X3Titulo*/, /*Picture*/, 25, /*lPixel*/, {||SAQ->AQ_NOME})

	Trposition():New(oSection1,"SAQ",1,{|| xFilial('SAQ')+ TRB->TRB_CODCOB})

	oBreak1 := TRBreak():New( oSection1,oSection1:Cell("AQ_COD") ,"")
	oSection1:SetTotalInLine(.T.)

	oSection2 := TRSection():New( oSection1, STR0004, {"TRB","SAR","SA1"} )

	TRCell():New(oSection2, "AR_SEQUENC"	, "SAR"	, /*X3Titulo*/	, /*Picture*/, 8			, /*lPixel*/, {||TRB->TRB_SEQUEN })
	TRCell():New(oSection2, "AR_CODCLI"		, "SAR"	, /*X3Titulo*/	, /*Picture*/, /*Tamanho*/	, /*lPixel*/, {||TRB->TRB_CODCLI})
	TRCell():New(oSection2, "AR_LOJCLI"		, "SAR"	, /*X3Titulo*/	, /*Picture*/, /*Tamanho*/	, /*lPixel*/, {||TRB->TRB_LOJCLI })
	TRCell():New(oSection2, "A1_NOME"		, "SA1"	, /*X3Titulo*/	, /*Picture*/, /*Tamanho*/	, /*lPixel*/)
	TRCell():New(oSection2, "QTD"			, ""	, STR0011		, /*Picture*/, 8			, /*lPixel*/, {||1})

	Trposition():New(oSection2, "SA1", 1, {|| xFilial('SA1') + TRB->TRB_CODCLI + TRB->TRB_LOJCLI})
	Trposition():New(oSection2, "SAR", 1, {|| xFilial('SAR') + TRB->TRB_CODCOB + TRB->TRB_CODCLI + TRB->TRB_LOJCLI})
	oSection2:SetParentFilter({|cParam| TRB->TRB_CODCOB == cParam }, {||SAQ->AQ_COD})

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint ³ Autor ³Paulo Augusto          ³ Data ³18/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao a ReportPrint devera ser criada para todos os        ³±±
±±³          ³relatorios urilizam relatorios configuraveis                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint( oReport )
	
	Local oSection1		:= oReport:Section(1)
	Local oSection2		:= oSection1:Section(1)
	
	Private cAreaTRB	:= "TRB"
	Private	 cQuery		:= "" // String SQL
	Private cArqTemp	:= ""
	Private lQuery		:= .F.
	Private nOrdem		:= oReport:Section(1):GetOrder()
	Private oTmpTable	:= Nil

	#IFDEF TOP
		If TcSrvType() != "AS/400"
			lQuery := .T.
		EndIf
	#ENDIF

	FIR325Arq(oReport)
	If !lQuery
		oSection1:SetOrder(1)
	EndIf

	dbGoTop()

	oSection2:Cell("QTD"):Hide()

	oSection1:Print()

	dbSelectArea(cAreaTRB)
	dbCloseArea()
	If !lQuery
		If oTmpTable <> Nil
			oTmpTable:Delete()
			oTmpTable := Nil
		EndIf
	EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FIR325Arq ³ Autor ³ Cristiano D. Alarcon  ³ Data ³ 02.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cria a tabela temporaria com a mesma estrutura, usando      ³±±
±±³          ³TOP ou DBF.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINR325A ( void )                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINR000                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³        ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FIR325Arq(oReport)

	Local cKey		:= ""
	Local aTam		:= {}
	Local aCampos	:= {}
	Local aOrdem	:= {}

	If lQuery
		If ( nOrdem == 1 )
			cKey:="SAR.AR_CODCOBR, SAR.AR_SEQUENC "
		Else
			cKey:="SAQ.AQ_NOME, SAR.AR_SEQUENC"
		EndIf
		cKey := "%" + cKey + "%"
		oReport:Section(1):BeginQuery()
		BeginSql alias "TRB"
			// Query de consulta ao Banco Relacional
			SELECT	SAR.AR_FILIAL TRB_XFILIAL, SAR.AR_CODCOBR TRB_CODCOB ,
					SAR.AR_SEQUENC TRB_SEQUEN, SAR.AR_CODCLI TRB_CODCLI,
					SAR.AR_LOJCLI TRB_LOJCLI,
					SAQ.AQ_NOME TRB_NOMCOB,
					SA1.A1_NOME TRB_NOMCLI
			FROM	%table:SAR% SAR, %table:SA1% SA1, %table:SAQ% SAQ
			WHERE	SAR.AR_CODCOBR  = SAQ.AQ_COD
					and SAR.AR_CODCLI   = SA1.A1_COD
					and SAR.AR_LOJCLI   = SA1.A1_LOJA
					and SAR.AR_FILIAL   = %xfilial:SAR%
					and SAQ.AQ_FILIAL   = %xfilial:SAQ%
					and SA1.A1_FILIAL   = %xfilial:SA1%
					and SA1.%notDel%
					and SAQ.%notDel%
					and SAR.%notDel%
					and SAR.AR_CODCOBR >= %exp:mv_par01%
					and SAR.AR_CODCOBR <= %exp:mv_par02%
			ORDER BY %Exp:cKey%
		EndSql
		
		oReport:Section(1):EndQuery()

	Else

		// Seleciona areas utilizadas
		dbSelectArea("SAR")
		dbSetOrder(3) // Cobrador+Sequenc -> Ordem pela sequencia de atendimento
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSelectArea("SAQ")
		dbSetOrder(1)

		// Cria estrutura de TRB
		aTam := TamSX3("AR_FILIAL" )
		aAdd(aCampos, {"TRB_FILIAL", "C", aTam[1], aTam[2]})
		aTam := TamSX3("AR_CODCOBR")
		aAdd(aCampos, {"TRB_CODCOB", "C", aTam[1], aTam[2]})
		aTam := TamSX3("AR_SEQUENC")
		aAdd(aCampos, {"TRB_SEQUEN", "C", aTam[1], aTam[2]})
		aTam := TamSX3("AR_CODCLI")
		aAdd(aCampos, {"TRB_CODCLI", "C", aTam[1], aTam[2]})
		aTam := TamSX3("AR_LOJCLI")
		aAdd(aCampos, {"TRB_LOJCLI", "C", aTam[1], aTam[2]})
		aTam := TamSX3("AQ_NOME")
		aAdd(aCampos, {"TRB_NOMCOB", "C", aTam[1], aTam[2]})
		aTam := TamSX3("A1_NOME")
		aAdd(aCampos, {"TRB_NOMCLI", "C", aTam[1], aTam[2]})
		
		If nOrdem == 1
			aOrdem := {"TRB_CODCOB", "TRB_SEQUEN"}
		Else
			aOrdem := {"TRB_NOMCOB", "TRB_SEQUEN"}
		EndIf
		
		oTmpTable := FWTemporaryTable():New(cAreaTRB)
		oTmpTable:SetFields(aCampos)
		oTmpTable:AddIndex("IN1", aOrdem)
		
		oTmpTable:Create()

		dbSelectArea("SAR")
		dbGoTop()

		If (!Empty(mv_par01))
			dbSeek( xFilial()+mv_par01, .F. )
		EndIf


		While (!Eof()) .And. (xFilial() == SAR->AR_FILIAL)

			If (SAR->AR_CODCOBR < mv_par01) .Or. (SAR->AR_CODCOBR > mv_par02)
				dbSkip()
				Loop
			EndIf

			dbSelectArea( "SA1" )
			dbSeek( xFilial()+SAR->AR_CODCLI+SAR->AR_LOJCLI, .F. )

			dbSelectArea( "SAQ" )
			dbSeek( xFilial()+SAR->AR_CODCOBR, .F. )

			// Grava no TRB
			dbSelectArea( cAreaTRB )
			RecLock(cAreaTRB,.T.)
			Replace TRB_FILIAL	with SAR->AR_FILIAL
			Replace TRB_CODCOB	with SAR->AR_CODCOBR
			Replace TRB_SEQUEN 	with SAR->AR_SEQUENC
			Replace TRB_CODCLI	with SAR->AR_CODCLI
			Replace TRB_LOJCLI 	with SAR->AR_LOJCLI
			Replace TRB_NOMCOB	with SAQ->AQ_NOME
			Replace TRB_NOMCLI	with SA1->A1_NOME

			dbSelectArea("SAR")
			dbSkip()
		EndDo
	EndIf

Return

Function FINR325R3()
	
	Local cDesc1	:= OemToAnsi( STR0001 )
	Local cDesc2	:= OemToAnsi( STR0002 )
	Local cDesc3	:= OemToAnsi( STR0003 )
	Local titulo	:= OemToAnsi( STR0004 )
	Local Cabec1	:= OemToAnsi( STR0005 ) // Cabecalho de campos
	Local Cabec2	:= OemToAnsi( STR0006 ) // Cabecalho de campos
	Local cPict		:= ""
	Local imprime	:= .T.
	Local aOrd		:= {"Codigo do cobrador","Nome do cobrador"}
	Local nLin		:= 80
	
	Private limite		:= 80
	Private tamanho		:= "P"
	Private aReturn		:= { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
	Private nTipo		:= 15
	Private lEnd		:= .F.
	Private lAbortPrint	:= .F.
	Private nomeprog	:= "FINR325" // Coloque aqui o nome do programa para impressao no cabecalho
	Private nLastKey	:= 0
	Private cPerg		:= "FIR325"
	Private cbtxt		:= Space(10)
	Private cbcont		:= 00
	Private CONTFL		:= 01
	Private m_pag		:= 01
	Private wnrel		:= "FINR325" // Coloque aqui o nome do arquivo usado para impressao em disco
	Private cAreaTRB	:= "TRB"
	Private	 cQuery		:= "" // String SQL
	Private	 cArqTemp	:= ""
	Private nOrdem		:= 0
	Private lQuery		:= .F.

	#IFDEF TOP
		If TcSrvType() != "AS/400"
			lQuery := .T.
		EndIf
	#ENDIF

	/*------------------------------------
	|Variaveis utilizadas para parametros |
	|mv_par01  -> De  Cobrador ?          |
	|mv_par02  -> Ate Cobrador ?          |
	-------------------------------------*/
	If !Pergunte(cPerg, .T.)
		Return
	EndIf

	// Monta a interface padrao com o usuario...
	wnrel := SetPrint("SAR", NomeProg, cPerg, @titulo, cDesc1, cDesc2, cDesc3, .F., aOrd, .T., Tamanho, , .F.)

	If nLastKey == 27
		Return
	EndIf

	SetDefault(aReturn, cAreaTRB)

	If nLastKey == 27
		Return
	EndIf

	nTipo  := If(aReturn[4] == 1, 15, 18)
	nOrdem := aReturn[8]

	// Cria e seleciona Area de arquivo Temporario
	FINR325A()
	DbSelectArea(cAreaTRB)

	// Processamento. RPTSTATUS monta janela com a regua de processamento
	RptStatus({|| FINR325R(Cabec1,Cabec2,Titulo,nLin)}, Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FINR325A ³ Autor ³ Cristiano D. Alarcon  ³ Data ³ 02.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cria a tabela temporaria com a mesma estrutura, usando      ³±±
±±³          ³TOP ou DBF.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINR325A ( void )                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINR000                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³        ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FINR325A( )

	Local cKey		:= ""
	Local cQuery	:= ""
	Local aTam		:= {}
	Local aCampos	:= {}

	If lQuery

		// Query de consulta ao Banco Relacional
		cQuery := " SELECT SAR.AR_FILIAL TRB_XFILIAL, SAR.AR_CODCOBR TRB_CODCOB, "	;
				+	     " SAR.AR_SEQUENC TRB_SEQUEN, SAR.AR_CODCLI TRB_CODCLI, "	;
				+	     " SAR.AR_LOJCLI TRB_LOJCLI, "	;
				+	     " SAQ.AQ_NOME TRB_NOMCOB, "	;
				+	     " SA1.A1_NOME TRB_NOMCLI "		;
				+ "	FROM " + RetSqlName( "SAR" ) + " SAR, "	;
				+	        RetSqlName( "SAQ" ) + " SAQ, "	;
				+	        RetSqlName( "SA1" ) + " SA1  "	;
				+ "	WHERE SAR.AR_CODCOBR  = SAQ.AQ_COD "	;
				+	" and SAR.AR_CODCLI   = SA1.A1_COD "	;
				+	" and SAR.AR_LOJCLI   = SA1.A1_LOJA "	;
				+   " and SAR.AR_FILIAL   = '" + xFilial("SAR") + "' " ;
				+   " and SAQ.AQ_FILIAL   = '" + xFilial("SAQ") + "' " ;
				+   " and SA1.A1_FILIAL   = '" + xFilial("SA1") + "' " ;
				+   " and SAR.D_E_L_E_T_ != '" + _DELETED_      + "' " ;
				+   " and SAQ.D_E_L_E_T_ != '" + _DELETED_      + "' " ;
				+   " and SA1.D_E_L_E_T_ != '" + _DELETED_      + "' " ;
				+	" and SAR.AR_CODCOBR >= '" + mv_par01       + "' " ;
				+	" and SAR.AR_CODCOBR <= '" + mv_par02       + "' "
		
		If (nOrdem == 1)
			cQuery += "	Order By SAR.AR_CODCOBR, SAR.AR_SEQUENC "
		Else
			cQuery += "	Order By SAQ.AQ_NOME, SAR.AR_SEQUENC "
		EndIf

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGENQRY( , , cQuery), cAreaTRB, .F., .T.)

	Else
	
		// Seleciona areas utilizadas
		dbSelectArea("SAR")
		dbSetOrder(3) // Cobrador+Sequenc -> Ordem pela sequencia de atendimento
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSelectArea("SAQ")
		dbSetOrder(1)

		// Cria estrutura de TRB
		aTam := TamSX3("AR_FILIAL" )
		aAdd(aCampos, {"TRB_FILIAL", "C", aTam[1], aTam[2]})
		aTam := TamSX3("AR_CODCOBR")
		aAdd(aCampos, {"TRB_CODCOB", "C", aTam[1], aTam[2]})
		aTam := TamSX3("AR_SEQUENC")
		aAdd(aCampos, {"TRB_SEQUEN", "C", aTam[1], aTam[2]})
		aTam := TamSX3("AR_CODCLI")
		aAdd(aCampos, {"TRB_CODCLI", "C", aTam[1], aTam[2]})
		aTam := TamSX3("AR_LOJCLI")
		aAdd(aCampos, {"TRB_LOJCLI", "C", aTam[1], aTam[2]})
		aTam := TamSX3("AQ_NOME")
		aAdd(aCampos, {"TRB_NOMCOB", "C", aTam[1], aTam[2]})
		aTam := TamSX3("A1_NOME")
		aAdd(aCampos, {"TRB_NOMCLI", "C", aTam[1], aTam[2]})

		cArqTemp :=  CriaTrab( aCampos)
		dbUseArea(.T., , cArqTemp, cAreaTRB, , .F.)

		If (nOrdem == 1)
			cKey := "TRB_CODCOB+TRB_SEQUEN"
		Else
			cKey := "TRB_NOMCOB+TRB_SEQUEN"
		EndIf
		
		IndRegua(cAreaTRB,cArqTemp,cKey,,,STR0007 ) //"Selecionando Registros..."
		dbSetIndex(cArqTemp+OrdBagExt())
		dbSetOrder(1)

		dbSelectArea("SAR")
		dbGoTop()

		If (!Empty(mv_par01))
			dbSeek( xFilial()+mv_par01, .F. )
		EndIf

		While (!Eof()) .And. ( xFilial() == SAR->AR_FILIAL  )

			If ( SAR->AR_CODCOBR < mv_par01 ) .Or. ( SAR->AR_CODCOBR > mv_par02 )
				dbSkip()
				Loop
			EndIf

			dbSelectArea( "SA1" )
			dbSeek( xFilial()+SAR->AR_CODCLI+SAR->AR_LOJCLI, .F. )

			dbSelectArea( "SAQ" )
			dbSeek( xFilial()+SAR->AR_CODCOBR, .F. )

			// Grava no TRB
			dbSelectArea( cAreaTRB )
			RecLock(cAreaTRB,.T.)
			Replace TRB_FILIAL	with SAR->AR_FILIAL
			Replace TRB_CODCOB	with SAR->AR_CODCOBR
			Replace TRB_SEQUEN 	with SAR->AR_SEQUENC
			Replace TRB_CODCLI	with SAR->AR_CODCLI
			Replace TRB_LOJCLI 	with SAR->AR_LOJCLI
			Replace TRB_NOMCOB	with SAQ->AQ_NOME
			Replace TRB_NOMCLI	with SA1->A1_NOME

			dbSelectArea("SAR")
			dbSkip()
		EndDo
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FINR325R ³ Autor ³ Cristiano D. Alarcon  ³ Data ³ 07.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao contendo a logica de impressao, usa o arquivo TRB    ³±±
±±³          ³temporario criado pela funcao FINR325A()                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINR325R(ExpC1,ExpC2,ExpC3,ExpN1)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Cabecalho superior                                 ³±±
±±³          ³ ExpC2 = Cabecalho inferior                                 ³±±
±±³          ³ ExpC3 = Titulo do relatorio                                ³±±
±±³          ³ ExpN1 = Qtde de linhas que cabem no relatorio              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINR000                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³        ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FINR325R(Cabec1, Cabec2, Titulo, nLin)

	Local 	cCodCobr	:= ""
	Local 	nQtdeLin	:= 55 // Quantidade de linhas do Rel.
	
	Private cbTxt    	:= Space(10)
	Private cbCont   	:= 0

	dbSelectArea( cAreaTRB )
	#IFDEF TOP
		dbSetOrder(0)
	#ELSE
		dbSetOrder(1)
	#ENDIF
	dbGoTop()

	// SETREGUA -> Indica quantos registros serao processados para a regua
	SetRegua( RecCount() )


	While !Eof()

		// Verifica o cancelamento pelo usuario...
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		EndIf


		nLin++
		If (nLin > nQtdeLin) // Salto de Pagina.
			Cabec(Titulo, Cabec1, Cabec2, NomeProg, Tamanho, nTipo)
			nLin := 8
		EndIf

		// imprime dados do Cobrador executa uma vez por Cob.
		If (cCodCobr != TRB->TRB_CODCOB)
			nLin++
			If ( nLin > nQtdeLin ) // Salto de Pagina.
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 8
			EndIf

			@nLin,004 PSAY "(" + Pad( TRB->TRB_CODCOB, 06 ) + ")"
			@nLin,013 PSAY TRB->TRB_NOMCOB
			nLin++
			If ( nLin > nQtdeLin ) // Salto de Pagina.
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 8
			EndIf
		EndIf

		cCodCobr := TRB->TRB_CODCOB

		@nLin,013 PSAY Pad( TRB->TRB_SEQUEN, 10 )
		@nLin,024 PSAY Pad( TRB->TRB_CODCLI, 06 ) + "-"
		@nLin,031 PSAY Pad( TRB->TRB_LOJCLI, 02 )
		@nLin,034 PSAY TRB->TRB_NOMCLI

		dbSkip()

		If (nLin > nQtdeLin)
			Roda( CbCont, cbtxt, Tamanho)
		EndIf
		If (Eof())
			Roda(CbCont, cbtxt, Tamanho)
		EndIf

	EndDo

	// Finaliza a execucao do relatorio
	SET DEVICE TO SCREEN

	// Fecha Area de Arq. Temporario e Apaga DBF temporario
	dbSelectArea(cAreaTRB)
	dbCloseArea()
	Ferase(cArqTemp + GetDBExtension())
	Ferase(cArqTemp + OrdBagExt())

	// Se impressao em disco, chama o gerenciador de impressao
	If aReturn[5] == 1
		dbCommitAll()
		SET PRINTER TO
		OurSpool(wnrel)
	EndIf

	MS_FLUSH()

Return

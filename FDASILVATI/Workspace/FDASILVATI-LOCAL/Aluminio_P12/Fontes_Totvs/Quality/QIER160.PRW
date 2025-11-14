#INCLUDE "QIER160.CH"
#INCLUDE "PROTHEUS.CH" 
#INCLUDE "REPORT.CH"


#DEFINE TAMANHO_ATUAL 1
#DEFINE TAMANHO_MIN   3
#DEFINE TAMANHO_MAX   4


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIER160   ºAutor  ³Telso Carneiro      º Data ³  08/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio Listagem dos Indices Mensais                     º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function QIER160()
Local oReport	

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("QER160",.F.)
	oReport := ReportDef()
	oReport:PrintDialog()
Else	
	 QIER160R3()	// Executa versão anterior do fonte
Endif                


Return




Static Function ReportDef()
Local wnrel 	:= "QIER160"
Local cDesc1	:= OemToAnsi(STR0001)	//"Serao relacionados os Indices Mensais"
Local cTitulo	:= OemToAnsi(STR0002) 	//"Indices Mensais"
Local cPerg	  	:= "QER160"
Local oReport
Local oSection1 
Local oSection2 
Local nLargInd	:= TamSX3("QE0_INDICE")[1]+TamSX3("QF1_DESCRI")[1]+1
Local nLargFor	:= TamSX3("QE0_FORNEC")[1]+TamSX3("A2_NOME")[1]+1
Local nLargPro	:= TamSX3("QE0_PRODUT")[1]+TamSX3("QE6_DESCPO")[1]+1

DEFINE REPORT oReport NAME wnrel TITLE cTitulo PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1)

DEFINE SECTION oSection1 OF oReport TITLE STR0007 TABLES "QE0","QF1" //"Indices"
DEFINE CELL NAME "QE0_INDICE" OF oSection1 ALIAS "QE0" SIZE nLargInd BLOCK {|| QE0_INDICE+"-"+POSICIONE("QF1",1,xFilial("QF1")+QE0_INDICE,"QF1_DESCRI") }

DEFINE SECTION oSection2 OF oSection1 TITLE STR0008 TABLES "QE0","SA2","QE6" //"Valores"
DEFINE CELL NAME "QE0_ANO"    OF oSection2 ALIAS "QE0"
DEFINE CELL NAME "QE0_MES"    OF oSection2 ALIAS "QE0"
DEFINE CELL NAME "QE0_FORNEC" OF oSection2 ALIAS "QE0" SIZE nLargFor BLOCK {|| QE0_FORNEC+"-"+POSICIONE("SA2",1,xFilial("SA2")+QE0_FORNEC,"A2_NOME") }
DEFINE CELL NAME "QE0_PRODUT" OF oSection2 ALIAS "QE0" SIZE nLargPro BLOCK {|| QE0_PRODUT+"-"+POSICIONE("QE6",1,xFilial("QE6")+QE0_PRODUT,"QE6_DESCPO") }
DEFINE CELL NAME "QE0_VALOR"  OF oSection2 ALIAS "QE0"
 
Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrintReporºAutor  ³Telso Carneiro      º Data ³  08/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relatorio Personalizavel                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³QIER160()                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                  
Static Function PrintRepor(oReport) 
#IFNDEF TOP  
	Local cFiltro   := "" 
#ENDIF
Local cAliasQE0	:= "QE0"
Local oSection2 := oReport:Section(1):Section(1)  


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtragem do relatório                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr(oReport:uParam)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query do relatório da secao 1                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:Section(1):BeginQuery()	
	
	cAliasQE0 := GetNextAlias()
	
	BeginSql Alias cAliasQE0
	SELECT * FROM %table:QE0% QE0
	WHERE QE0_FILIAL = %xFilial:QE0% AND 
		QE0_ANO BETWEEN %Exp:Str(mv_par01,4)% AND %Exp:Str(mv_par02,4)% AND
		QE0_MES BETWEEN %Exp:StrZero(mv_par03,2)% AND %Exp:StrZero(mv_par04,2)% AND
		QE0_FORNEC BETWEEN %Exp:mv_par05% AND %Exp:mv_par06% AND
		QE0_PRODUT BETWEEN %Exp:mv_par07% AND %Exp:mv_par08% AND
		QE0.%notDel%                  

	ORDER BY QE0_FILIAL,QE0_INDICE,QE0_ANO,QE0_MES
			
	EndSql 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Metodo EndQuery ( Classe TRSection )                                    ³
	//³                                                                        ³
	//³Prepara o relatório para executar o Embedded SQL.                       ³
	//³                                                                        ³
	//³ExpA1 : Array com os parametros do tipo Range                           ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)
  
	TRPosition():New(oReport:Section(1),"QF1",1,{|| xFilial("QF1")+(cAliasQE0)->QE0_INDICE })
	TRPosition():New(oReport:Section(1):Section(1),"SA2",1,{|| xFilial("SA2")+(cAliasQE0)->QE0_FORNEC})
	TRPosition():New(oReport:Section(1):Section(1),"QE6",1,{|| xFilial("QE6")+(cAliasQE0)->QE0_PRODUT})

	oSection2:SetParentQuery()	
	oSection2:SetParentFilter( { |cParam| (cAliasQE0)->QE0_INDICE == cParam },{ || (cAliasQE0)->QE0_INDICE })
	
#ELSE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao Advpl                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr(oReport:uParam)

	dbSelectArea("QE0")
	dbSetOrder(2)

	cFiltro := 'QE0_FILIAL == "'+xFilial("QE0") +'"'
	cFiltro += '.And. QE0_ANO+QE0_MES >= "'+Str(mv_par01,4)+StrZero(mv_par03,2)+'"'                      
	cFiltro += '.And. QE0_ANO+QE0_MES <= "'+Str(mv_par02,4)+StrZero(mv_par04,2)+'"'
	cFiltro += '.And. QE0_FORNEC >= "' + mv_par05 +'"'
	cFiltro += '.And. QE0_FORNEC <= "' + mv_par06 +'"'
	cFiltro += '.And. QE0_PRODUT >= "' + mv_par07 +'"'
	cFiltro += '.And. QE0_PRODUT <= "' + mv_par08 +'"'
	
	oReport:Section(1):SetFilter(cFiltro,"QE0_FILIAL+QE0_INDICE+QE0_ANO+QE0_MES")

	TRPosition():New(oReport:Section(1),"QF1",1,{|| xFilial("QF1")+QE0->QE0_INDICE })
	TRPosition():New(oReport:Section(1):Section(1),"SA2",1,{|| xFilial("SA2")+QE0->QE0_FORNEC})
	TRPosition():New(oReport:Section(1):Section(1),"QE6",1,{|| xFilial("QE6")+QE0->QE0_PRODUT})

	oSection2:SetParentQuery()	
	oSection2:SetParentFilter( { |cParam| QE0->QE0_INDICE == cParam },{ || QE0->QE0_INDICE })
	
#ENDIF		


oReport:Section(1):Print()

Return NIL



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIER160  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 07.08.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Listagem dos Indices Mensais                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIER160(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Antonio     ³08/12/99³------³Alterada a condi‡Æo de filtro (cCond) p/  ³±±
±±³            ³        ³------³ Ano+Mˆs e Str(mv_par) para um n§ de      ³±±
±±³            ³        ³------³ d¡gitos espec¡ficos.                     ³±±
±±³Antonio     ³10/01/00³------³Ajustar Lay-out para mudan‡as de tam. no  ³±±
±±³            ³        ³------³  c¢digo do fornecedor.                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QIER160R3()
Local wnrel
Local cDesc1	:= STR0001	//"Serao relacionados os Indices Mensais"
Local cDesc2	:= ""
Local cDesc3	:= ""
Local cString	:= "QEA"
Local cTitulo	:= STR0002 	//"Indices Mensais"

Private cTamanho  := "G"
Private cPerg	  := "QER160"
Private aReturn	  := { STR0003, 1,STR0004, 1, 2, 1, "",1 }	//"Zebrado"###"Administracao"
Private cNomeprog := "QIER160"
Private nLastKey  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "QIER160"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("QER160",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01             // Do Ano                  	         ³
//³ mv_par02             // Ate Ano                 	         ³
//³ mv_par03             // Do Mes                               ³
//³ mv_par04             // Ate Mes                              ³
//³ mv_par05             // Fornecedor De                        ³
//³ mv_par06             // Fornecedor Ate                       ³
//³ mv_par07             // Produto De                           ³
//³ mv_par08             // Produto Ate                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",.T.,cTamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

RptStatus({|lEnd| R160Imp(@lEnd,wnrel,cString,cTitulo)},cTitulo)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R160IMP  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 07.08.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER160			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R160Imp(lEnd,wnrel,cString,cTitulo)

Local cCbTxt   := Space(10)
Local nCbCont  := 00
Local cNomArq1 := ""
Local Cabec1	:= ""
Local Cabec2	:= ""
Local cCond		:= ""
Local cIndice 	:= ""
Local cAnoMes	:= ""
Local lCab 		:= .F.

Local cDetalhe := ""
Local nPosMes  := 0
Local nPosForn := 0
Local nPosProd := 0
Local nPosValor:= 0
Local nTamUsado:= 0
Local aTamSXG  := aTamSXG := TamSXG("001")  // Grupo do Fornecedor no SXG
Local cReplica := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li       := 80
m_pag    := 1
nTipo 	:= IIF(aReturn[04]==1,15,18)

dbSelectArea("QE0")
dbSetOrder(2)
cCond := 'QE0_FILIAL == "'+xFilial("QE0") +'"'
cCond += '.And. QE0_ANO+QE0_MES >= "'+Str(mv_par01,4)+StrZero(mv_par03,2)+'"'                      
cCond += '.And. QE0_ANO+QE0_MES <= "'+Str(mv_par02,4)+StrZero(mv_par04,2)+'"'
cCond += '.And. QE0_FORNEC >= "' + mv_par05 +'"'
cCond += '.And. QE0_FORNEC <= "' + mv_par06 +'"'
cCond += '.And. QE0_PRODUT >= "' + mv_par07 +'"'
cCond += '.And. QE0_PRODUT <= "' + mv_par08 +'"'

cNomArq1 := CriaTrab(NIL,.F.)
IndRegua("QE0",cNomArq1,"QE0_FILIAL+QE0_INDICE+QE0_ANO+QE0_MES",,cCond,STR0005)		//"Selecionando Registros..."
nIndex := RetIndex("QE0")
#IFNDEF TOP
	dbSetIndex(cNomArq1+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)
dbGoTop()

SetRegua(RecCount())

While !Eof() .And. QE0_FILIAL == xFilial("QE0")

	If lEnd
		@PRow()+1,001 PSAY STR0006	//"CANCELADO PELO OPERADOR"
		Exit
	Endif

	IncRegua()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona em Registros de outros arquivos                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	QE6->(dbSetOrder(1))
	QE6->(dbSeek(xFilial("QE6")+QE0->QE0_PRODUT))
	SA2->(dbSetOrder(1))
	SA2->(dbSeek(xFilial("SA2")+QE0->QE0_FORNEC))
	QF1->(dbSetOrder(1))
	QF1->(dbSeek(xFilial("QF1")+QE0->QE0_INDICE))

	If Li > 60
		cabec(cTitulo,cabec1,cabec2,cNomeprog,ctamanho,GetMV("MV_COMP"))
		If aTamSXG[TAMANHO_ATUAL] != aTamSXG[TAMANHO_MIN]
			cReplica := Replicate("*",148)
		Else
			cReplica := Replicate("*",144)
		Endif
		@Li,00 PSAY cReplica
		Li++
		lCab := .T.
	EndIf
	
	If aTamSXG[TAMANHO_ATUAL] != aTamSXG[TAMANHO_MIN]
		//	0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
		//	   		 1			  2			3			 4			  5			6			 7			  8			9    	   10			 11        12        13
		//  Ano Mes Fornecedor                                                  Produto                                                                 Valor"
		// ---- --- ----------------------------------------------------------- ----------------------------------------------------------------------- ------
		// 9999 99  01234567890123456789-01234567890123454678901234567890123456 012345678901234567890123456789-0123456789012345678901234567890123456789 999.99
		nPosMes   := 05
		nPosForn  := 09 
		nPosProd  := 69
		nPosValor := 142
		cDetalhe  := "---- --- ----------------------------------------------------------- -----------------------------------------------------------------------  ------"
		nTamUsado := 56
	Else
		//	0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
		//	   		 1			  2			3			 4			  5			6			 7			  8			9    	   10			 11        12        13
		//  Ano   Mes   Fornecedor                                        Produto                                                                   Valor"
		// ----   ---   ------------------------------------------------  -----------------------------------------------------------------------   ------"
		// 9999    99   012345-01234567890123456789012345467890123456789  012345678901234567890123456789-0123456789012345678901234567890123456789   999.99
		nPosMes   := 07
		nPosForn  := 13 
		nPosProd  := 63
		nPosValor := 138
		cDetalhe  := "----   ---   ------------------------------------------------  ------------------------------------------------------------------------   ------"
		nTamUsado := 47
	EndIf
	
	If cIndice != QE0->QE0_INDICE .Or. lCab
		cIndice := QE0->QE0_INDICE
		lCab := .F.
		
		Li+=2
		@Li,000 PSAY TitSX3("QE0_INDICE")[1] +": " + QE0->QE0_INDICE + " - " + QF1->QF1_DESCRI
		Li+=2
		@Li,000			 PSAY AllTrim(TitSX3("QE0_ANO")[1])
		@Li,nPosMes     PSAY AllTrim(TitSX3("QE0_MES")[1])
		@Li,nPosForn    PSAY TitSX3("QE0_FORNEC")[1]
		@Li,nPosProd    PSAY TitSX3("QE0_PRODUT")[1]
		@Li,nPosValor+1 PSAY AllTrim(TitSX3("QE0_VALOR")[1])
		Li++
		@Li,000 PSAY cDetalhe
		Li++
	EndIf
	
	If cAnoMes != QE0->QE0_ANO+QE0->QE0_MES
		cAnoMes := QE0->QE0_ANO+QE0->QE0_MES
		Li++
	EndIf
	@Li,000		  PSAY QE0->QE0_ANO
	@Li,nPosMes+1 PSAY QE0->QE0_MES
	@Li,nPosForn  PSAY Substr(AllTrim(QE0->QE0_FORNEC)+"-"+SA2->A2_NOME,1,nTamUsado) //  Trunco se for maior que nTamUsado
	@Li,nPosProd  PSAY AllTrim(QE0->QE0_PRODUT)+"-"+QE6->QE6_DESCPO
	@Li,nPosValor PSAY Str(QE0->QE0_VALOR,6,2)
	Li++

	dbSkip()

EndDo

If Li != 80
	roda(nCbCont,cCbTxt)
EnDif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura o QE0                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("QE0")
cNomArq1 += OrdBagExt()
RetIndex("QE0")
Set Filter To
Ferase(cNomArq1)

Set device to Screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ R160CkMes  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 27/05/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica o mes                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ X1_VALID                        	 						    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function R160CkMes(nParam)
Local lRet := .F.,cCpo :=""

If naovazio()
	cCpo := "mv_par"+StrZero(nParam,2)
	cCpo := &cCpo
	If cCpo > 0 .And. cCpo <=12
		lRet := .T.
	EndIf
EndIf

Return(lRet)

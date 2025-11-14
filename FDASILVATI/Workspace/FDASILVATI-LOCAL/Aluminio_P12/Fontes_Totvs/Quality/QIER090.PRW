#Include "QIER090.Ch"
#Include "PROTHEUS.CH"
#Include "REPORT.CH"
#define Confirma 1
#define Redigita 2
#define Abandona 3

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё QIER090  Ё Autor Ё     Marcelo Pimentel  Ё Data Ё 19.03.98 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Avalia┤фo Ultimos Lotes Recebidos.                         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SigaQie                                                    Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё			ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.			  Ё╠╠
╠╠цддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data	Ё BOPS Ё  Motivo da Alteracao 					  Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁVera        Ё19/04/99Ё------Ё Inclusao da Loja do Fornecedor           Ё╠╠
╠╠ЁCesarValadaoЁ01/09/99ЁPROTHEЁRetirada funcao FClose() apos MemoWrite() Ё╠╠
╠╠ЁVera        Ё17/11/99Ё------Ё Acerto picture para versao TOP           Ё╠╠
╠╠ЁPaulo EmidioЁ29/09/00Ё------ЁAlteracao na exibiciao de caracteres inva-Ё╠╠
╠╠Ё            Ё        Ё      Ёlidos.                                    Ё╠╠
╠╠ЁRobson RamirЁ25/04/01ЁFNC   ЁAlteracao para cabecalho grafico          Ё╠╠
╠╠ЁPaulo EmidioЁ28/05/01ЁMETA  Ё Alterado programa para que possa ser seleЁ╠╠
╠╠Ё       	   Ё		Ё	   Ё cionado o Tipo da Nota Fiscal de Entrada Ё╠╠
╠╠Ё       	   Ё		Ё	   Ё sendo a mesma 1)Normal 2)Beneficiamento  Ё╠╠
╠╠Ё       	   Ё		Ё	   Ё 3)Devolucao.							  Ё╠╠
╠╠юддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function Qier090()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva a Integridade dos dados de Entrada                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local aArea := GetArea()
Local oReport

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define variaveis                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local nOpc    :=0 
Local oDlg
Local cTitulo :=""
Local cText1  :=""

Private lEnd  :=.F.
Private lEdit := .t.	// Para editar os textos

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para montar Get.                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private aListBox  := {}
Private aMsg      := {}
Private aSel      := {}
Private aValid    := {}
Private aConteudo := {}
Private cPerg1    := "QER031"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Janela Principal                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTitulo := OemToAnsi(STR0001)	//"Avaliacao dos Ultimos Lotes Recebidos"
cText1	:= OemToAnsi(STR0002)	//"Sera impressa a Avaliacao dos Ultimos Lotes Recebidos"

DEFINE MSDIALOG oDlg TITLE cTitulo FROM  165,115 TO 315,525 PIXEL OF oMainWnd
@ 03, 10 TO 43, 195 LABEL "" OF oDlg  PIXEL
@ 10, 15 SAY cText1 SIZE 180, 8 OF oDlg PIXEL
DEFINE SBUTTON FROM 50, 112 TYPE 5 ACTION (nOpc:=2,oDlg:End()) ENABLE OF oDlg
DEFINE SBUTTON FROM 50, 141 TYPE 1 ACTION (nOpc:=1,oDlg:End()) ENABLE OF oDlg
DEFINE SBUTTON FROM 50, 170 TYPE 2 ACTION (nOpc:=3,oDlg:End()) ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg

Do Case
	Case nOpc==1
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Relat╒rio de Avaliacao dos Ultimos Lotes                     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If FindFunction("TRepInUse") .And. TRepInUse()
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁInterface de impressao                                                  Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			Pergunte("QER090",.F.)	
			oReport := ReportDef()
			oReport:PrintDialog()	
		Else
			R090IMP()// Executa versЦo anterior do fonte
		Endif                
	
	Case nOpc==2
		R090Processa()
EndCase

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Restaura area                                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RestArea(aArea)
Return
   
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё ReportDef Ё Autor Ё Cleber Souza         Ё Data Ё 14/07/06 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё DefiniГЦo dos Sections                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function ReportDef()

Local cPrograma   := "QIER090"
Local cString     := "QEK"
Local cDesc1      := STR0007 //"Neste relatorio sera impresso a Avaliacao dos Ultimos Lotes Recebidos"

Private cPerg     := "QER090"
Private cTitulo   := STR0008 //"AVALIACAO ULTIMOS LOTES RECEBIDOS"

DEFINE REPORT oReport NAME cPrograma TITLE cTitulo PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1)
                     
DEFINE SECTION oSection OF oReport TITLE STR0043 TABLES "QEK","QEU"//Data
DEFINE CELL NAME "cData"     OF oSection  ALIAS NIL TITLE ""  SIZE 400

DEFINE SECTION oSection1 OF oSection TITLE STR0025 
DEFINE CELL NAME "cEnsaio"   OF oSection1 ALIAS NIL TITLE TitSX3("QE7_ENSAIO")[1] SIZE TamSx3("QE7_DESENS")[1] +1  
DEFINE CELL NAME "cNumEns"   OF oSection1 ALIAS NIL TITLE ""					   SIZE 4  // para corrigir erro q estava aparecendo
DEFINE CELL NAME "cEspec"    OF oSection1 ALIAS NIL TITLE STR0025  		 		   SIZE 40  //"Especificado" 
DEFINE CELL NAME "cResult"   OF oSection1 ALIAS NIL TITLE STR0026 			       SIZE 40  //"Resultados"

DEFINE SECTION oSection2 OF oSection1 TITLE STR0029
DEFINE CELL NAME "cNumEns"   OF oSection2 ALIAS NIL TITLE ""					   SIZE 4  
DEFINE CELL NAME "cNaoConf"  OF oSection2 ALIAS NIL TITLE STR0027    			   SIZE TamSx3("QEU_DESNCO")[1] +1  //"Nao Conformidade(s) encontrada(s)"
DEFINE CELL NAME "cNumNConf" OF oSection2 ALIAS NIL TITLE STR0028    			   SIZE TamSx3("QEU_NUMNC")[1] +1  //"No."   
DEFINE CELL NAME "cClasse"   OF oSection2 ALIAS NIL TITLE STR0029    			   SIZE TamSx3("QEU_CLASSE")[1] +1  //"Classe"
DEFINE CELL NAME "cFatorC"   OF oSection2 ALIAS NIL TITLE STR0030    			   SIZE TamSx3("QEL_HRDILA")[1] +1  //"Fator Criticidade"
DEFINE CELL NAME "cReinc"    OF oSection2 ALIAS NIL TITLE STR0031    			   SIZE TamSx3("QEL_HRDILA")[1] +1  //"Reincidencia"

DEFINE SECTION oSection3 OF oSection2 TITLE TitSX3("QEK_DTENTR")[1]
DEFINE CELL NAME "cDtEntr"    OF oSection3 ALIAS NIL TITLE Subs(TitSX3("QEK_DTENTR")[1],1,10)    SIZE TamSx3("QEK_DTENTR")[1] +1  
DEFINE CELL NAME "cLote"      OF oSection3 ALIAS NIL TITLE TitSX3("QEK_LOTE")[1]  			      SIZE TamSx3("QEK_LOTE")[1] +1  
DEFINE CELL NAME "cTamLote"   OF oSection3 ALIAS NIL TITLE TitSX3("QEK_TAMLOT")[1]  			  SIZE TamSx3("QEK_TAMLOT")[1] +1  
DEFINE CELL NAME "cNtFisc"    OF oSection3 ALIAS NIL TITLE TitSX3("QEK_NTFISC")[1]  			  SIZE TamSx3("QEK_NTFISC")[1] +1  
DEFINE CELL NAME "cDiasat"    OF oSection3 ALIAS NIL TITLE Subs(TitSX3("QEK_DIASAT")[1],1,10)    SIZE TamSx3("QEK_DIASAT")[1] +1  
DEFINE CELL NAME "cVerifica"  OF oSection3 ALIAS NIL TITLE STR0040  							  SIZE 10  //"Verifica"
DEFINE CELL NAME "cLaudo"     OF oSection3 ALIAS NIL TITLE STR0041 							      SIZE 10  //Laudo 
DEFINE CELL NAME "cDtLaudo"   OF oSection3 ALIAS NIL TITLE TitSX3("QEL_DTLAUD")[1] 			  	  SIZE TamSx3("QEL_DTLAUD")[1] +1
DEFINE CELL NAME "cSHLF"      OF oSection3 ALIAS NIL TITLE TitSX3("QE6_SHLF")[1] 			      SIZE TamSx3("QE6_SHLF")[1] +1
DEFINE CELL NAME "cNNC"       OF oSection3 ALIAS NIL TITLE TitSX3("QEK_NNC")[1] 			      SIZE TamSx3("QEK_NNC")[1] +1
DEFINE CELL NAME "cQtRej"     OF oSection3 ALIAS NIL TITLE TitSX3("QEL_QTREJ")[1] 			      SIZE TamSx3("QEL_QTREJ")[1] +1
DEFINE CELL NAME "cJUSTLA"    OF oSection3 ALIAS NIL TITLE TitSX3("QEL_JUSTLA")[1] 			      SIZE 20
oSection3:Cell("cJUSTLA"):SeTLineBREAK(.T.)

Return oReport

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPrintReport╨Autor  ЁCleber Souza       ╨ Data Ё  07/15/06   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё Funcao de immpressao do relatorio R4.			          ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё QIER090                                                    ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function PrintReport(oReport)
Local aLinha    := {}
Local cImpTxt   := ""
Local cImpLinha := ""
Local cTexto    := ""
Local cArqTxt   := ""
Local cData     := ""
Local cAcentos  := "─З┤З▌З▐З┘З├З┐З═З░З┬З┌З║З⌠З■З╒З≥ЗёЗ"
Local cAcSubst  := "C,c,A~A'a`a~a^a'E'e^e'i'o^o~o'O~U'"
Local aMeses    := {	STR0011,STR0012,STR0013,STR0014,STR0015,STR0016,STR0017,STR0018,STR0019,STR0020,STR0021,STR0022}		//"Janeiro"###"Fevereiro"###"Marco"###"Abril"###"Maio"###"Junho"###"Julho"###"Agosto"###"Setembro"###"Outubro"###"Novembro"###"Dezembro"
Local aTxt      := {}
Local nCont     := 0
Local cTxt      := ""
Local cVerif
Local cProduto
Local cFor
Local cLojFor
Local cChaveQEL
Local nRecQEK
Local cFatRep    := " "
Local cChaveQa2	 := ""
Local nCount     := 0
Local nC         := 0
Local nP         := 0
Local oSection   :=oReport:Section(1)
Local oSection1  :=oReport:Section(1):Section(1)
Local oSection2  :=oReport:Section(1):Section(1):Section(1)
Local oSection3  :=oReport:Section(1):Section(1):Section(1):Section(1) 
Local cSeek      := ""
Local lNFQEL     := IIF(QEL->(FieldPos('QEL_NISERI')) > 0,.t.,.f.)
Local nPos       := 1
Local nCol       := 0
Local cNiseri    := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chamada da funcao onde armazenar═ array's com NConformidades.Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private aEnsaio := {}
Private nEns	:= 1
Private aNConf	:= {}
Private aResTXT := {}
Private aResult := {}
Private cChave	:= ""  

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁFiltragem do relatСrio                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
#IFDEF TOP  
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁTransforma parametros Range em expressao SQL                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	MakeSqlExpr(oReport:uParam) 
#ELSE
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁTransforma parametros Range em expressao Advpl                          Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	MakeAdvplExpr(oReport:uParam)
#ENDIF

dbSelectArea("QEK")
dbSetOrder(1)
If !dbSeek(xFilial("QEK")+mv_par01+mv_par02+mv_par03+Inverte(mv_par04)+Inverte(mv_par05))
	Set Device to Screen
	Help(" ",1,"QE_NAOENTR")	// "Entrada nao cadastrada."
	dbSelectArea("QEK")
	dbSetOrder(1)
	Return
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define o Fator Reprovado                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
QED->(dbSetOrder(1))
QED->(dbSeek(xFilial("QED")))
While !QED->(Eof())
	If QED->QED_CATEG == "3"
		cFatRep := QED->QED_CODFAT
		Exit
	EndIf
	QED->(dbSkip())
EndDo

dbSelectArea("SA5")
dbSetOrder(2)
dbSeek(xFilial("SA5")+QEK->QEK_PRODUT+QEK->QEK_FORNEC+QEK->QEK_LOJFOR)

dbSelectArea("QE6")
dbSetOrder(1)
dbSeek(xFilial("QE6")+QEK->QEK_PRODUT+Inverte(QEK->QEK_REVI))

If lNFQEL
	cNiseri := QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
	QEL->(dbSetOrder(3))
	cSeek := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+cNiseri+QEK->QEK_TIPONF+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE
Else
	QEL->(dbSetOrder(1))
	cSeek := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE
EndIf
If QEL->(dbSeek(xFilial("QEL")+cSeek+Space(TamSX3("QEL_LAUDO")[1])))
	If QEL->QEL_LAUDO != cFatRep
		Set Device to Screen
		Help(" ",1,"QE_ENTNREP")	//	"Entrada nao tem Laudo Reprovado."
		dbSelectArea("QEK")
		dbSetOrder(1)
		Return
	EndIf	
Endif

R090NNC(.T.,oReport)

oSection:Init()  
cData := AllTrim(SM0->M0_CIDENT)+","+ Alltrim(Str(day(dDataBase))) + STR0023 + aMeses[month(dDataBase)] + STR0023 + Alltrim(Str(year(dDataBase)))		//" de "###" de "
oSection:Cell("cData"):SetValue(cData)
oSection:PrintLine()
oSection:Finish()  

oReport:SkipLine ( )
oReport:SkipLine ( )

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz a Impressфo do Texto superior da Capa        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
cArqTxt := "QER0902"+".TXT"
If File(cArqTxt)
	cTexto:=MemoRead(cArqTxt)
	For nC := 1 To MLCOUNT(cTexto,130)
		aLinha := MEMOLINE(cTexto,130,nC)
		cImpTxt   := ""
		cImpLinha := ""
		For nCount := 1 To Len(aLinha)
			cImpTxt := Substr(aLinha,nCount,1)
			If AT(cImpTxt,cAcentos)>0
				cImpTxt:=Substr(cAcSubst,AT(cImpTxt,cAcentos),1)
			EndIf
			cImpLinha := cImpLinha+cImpTxt
		Next nCount
		oReport:PrintText (cImpLinha, oReport:ROW(),010)
		oReport:SkipLine ( )
	Next nC
EndIf

oReport:SkipLine ( )

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё	Faz a Impressao dos dados da Entrada             	 		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё	Seleciona os dados referentes a Fornecedores/Cliente		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !(QEK->QEK_TIPONF $"DB")
	dbSelectArea("SA2")
	dbSetOrder(1)
	dbSeek(xFilial("SA2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR)

	oReport:PrintText (AllTrim(TitSX3("QEK_FORNEC")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_FORNEC")[1])))+":", oReport:ROW(),010)
	oReport:PrintText (AllTrim(QEK->QEK_FORNEC)+"/"+QEK->QEK_LOJFOR+" - "+SA2->A2_NOME, oReport:ROW(),370)

	oReport:SkipLine ( )

	oReport:PrintText (AllTrim(TitSX3("A2_END")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A2_END")[1])))+":", oReport:ROW(),010)
	oReport:PrintText (SA2->A2_END, oReport:ROW(),370)
	oReport:SkipLine ( )

	oReport:PrintText (AllTrim(TitSX3("A2_MUN")[1]) + "/" + AllTrim(TitSX3("A2_EST")[1])+Replicate(".",23-(Len(AllTrim(TitSX3("A2_MUN")[1]))+Len(AllTrim(TitSX3("A2_EST")[1])))-1)+":", oReport:ROW(),010)
	oReport:PrintText (SA2->A2_MUN + " - " + SA2->A2_EST, oReport:ROW(),370)
	oReport:SkipLine ( )

	oReport:PrintText (AllTrim(TitSX3("A2_CEP")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A2_CEP")[1])))+":", oReport:ROW(),010)
	oReport:PrintText (Subs(SA2->A2_CEP,1,5)+"-"+Subs(SA2->A2_CEP,6,8), oReport:ROW(),370)
	oReport:SkipLine ( )

Else
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR)

	oReport:PrintText (AllTrim(TitSX3("A7_CLIENTE")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A7_CLIENTE")[1])))+":", oReport:ROW(),010)
	oReport:PrintText (AllTrim(QEK->QEK_FORNEC)+"/"+QEK->QEK_LOJFOR+" - "+SA1->A1_NOME, oReport:ROW(),370)
	oReport:SkipLine ( )

	oReport:PrintText (AllTrim(TitSX3("A1_END")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A1_END")[1])))+":", oReport:ROW(),010)
	oReport:PrintText (SA1->A1_END, oReport:ROW(),370)
	oReport:SkipLine ( )
	
	oReport:PrintText (AllTrim(TitSX3("A1_MUN")[1]) + "/" + AllTrim(TitSX3("A1_EST")[1])+Replicate(".",23-(Len(AllTrim(TitSX3("A1_MUN")[1]))+Len(AllTrim(TitSX3("A1_EST")[1])))-1)+":", oReport:ROW(),010)
	oReport:PrintText (SA1->A1_MUN + " - " + SA1->A1_EST, oReport:ROW(),370)
	oReport:SkipLine ( )
	
	oReport:PrintText (AllTrim(TitSX3("A1_CEP")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A1_CEP")[1])))+":", oReport:ROW(),010)
	oReport:PrintText (Subs(SA1->A1_CEP,1,5)+"-"+Subs(SA1->A1_CEP,6,8), oReport:ROW(),370)
	oReport:SkipLine ( )
	
EndIf	

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz a Impressфo dos dados da Entrada             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
oReport:PrintText (AllTrim(TitSX3("QEK_PRODUT")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_PRODUT")[1])))+":", oReport:ROW(),010)
oReport:PrintText (AllTrim(QEK->QEK_PRODUT) + " - " + Alltrim(QE6->QE6_DESCPO) + " - " + QEK->QEK_REVI, oReport:ROW(),370)
oReport:SkipLine ( )

oReport:PrintText (AllTrim(TitSX3("QEK_DTENTR")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_DTENTR")[1])))+":", oReport:ROW(),010)
oReport:PrintText (DTOC(QEK->QEK_DTENTR), oReport:ROW(),370)
oReport:PrintText (AllTrim(TitSX3("QEK_LOTE")[1])+Replicate(".",19-Len(AllTrim(TitSX3("QEK_LOTE")[1])))+":" ,oReport:ROW(),1220)
oReport:PrintText (QEK->QEK_LOTE, oReport:ROW(),1520)
oReport:SkipLine ( )

oReport:PrintText (AllTrim(TitSX3("QEK_NTFISC")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_NTFISC")[1])))+":", oReport:ROW(),010)
oReport:PrintText (QEK->QEK_NTFISC, oReport:ROW(),370)
oReport:PrintText (AllTrim(TitSX3("QEK_DTNFIS")[1])+Replicate(".",19-Len(AllTrim(TitSX3("QEK_DTNFISC")[1])))+":", oReport:ROW(),1220)
oReport:PrintText (DTOC(QEK->QEK_DTNFIS), oReport:ROW(),1520)
oReport:SkipLine ( )

oReport:PrintText (AllTrim(TitSX3("QEK_PEDIDO")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_PEDIDO")[1])))+":", oReport:ROW(),010)
oReport:PrintText (QEK->QEK_PEDIDO, oReport:ROW(),370)
oReport:PrintText (AllTrim(TitSX3("QEK_DOCENT")[1])+Replicate(".",19-Len(AllTrim(TitSX3("QEK_DOCENT")[1])))+":", oReport:ROW(),1220)
oReport:PrintText (QEK->QEK_DOCENT, oReport:ROW(),1520)
oReport:SkipLine ( )

oReport:PrintText (AllTrim(TitSX3("QEK_CERFOR")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_CERFOR")[1])))+":", oReport:ROW(),010)
oReport:PrintText (QEK->QEK_CERFOR, oReport:ROW(),370)
oReport:PrintText (AllTrim(TitSX3("QEK_TAMLOT")[1])+Replicate(".",19-Len(AllTrim(TitSX3("QEK_TAMLOT")[1])))+":", oReport:ROW(),1220)
SAH->(dbSetOrder(1))
SAH->(dbSeek(xFilial("SAH")+QEK->QEK_UNIMED))
oReport:PrintText (QEK->QEK_TAMLOT + "  " + SAH->AH_UMRES, oReport:ROW(),1520)
oReport:SkipLine ( )
oReport:SkipLine ( )
 
//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se existe medi┤Дes <> TXT               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aEnsaio) > 0 .And. Len(aEnsaio) <> Len(aResTxt)  
//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se existe medi┤Дes <> TXT               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aEnsaio) > 0 .And. Len(aEnsaio) <> Len(aResTxt)
	//здддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Faz a impressao do cabe┤alho                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддды

	oReport:SkipLine(1) 
	oReport:ThinLine()
	oReport:SkipLine(1)	
	oReport:PrintText(TitSX3("QE7_ENSAIO")[1],oReport:Row(),005)
 	oReport:PrintText(AllTrim(TitSX3("QE7_LIE")[1]),oReport:Row(),750)
	oReport:PrintText(AllTrim(TitSX3("QE7_LSE")[1]),oReport:Row(),950)
	oReport:PrintText(Subs(TitSX3("QE7_UNIMED")[1],1,10),oReport:Row(),1100)
	oReport:PrintText(STR0024,oReport:Row(),1500)		//"Resultados"
	oReport:SkipLine(1)
	oReport:ThinLine()
	//здддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Faz a impressao dos resultados                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддды
	For nC := 1 to Len(aEnsaio)
		oReport:SkipLine(1)
		If aEnsaio[nC,6] != "TXT"
			dbSelectArea("QE1")
			QE1->(dbSetOrder(1))
			dbSeek(xFilial("QE1")+aEnsaio[nC,2])
			oReport:PrintText(QE1_DESCPO,oReport:Row(),005)
			oReport:PrintText("(" + StrZero(aEnsaio[nC,1],2) + ")",oReport:Row(),600)
			
			If QE7->QE7_MINMAX == "1"
				oReport:PrintText(aEnsaio[nC,3],oReport:Row(),700)
				oReport:PrintText(aEnsaio[nC,4],oReport:Row(),900)
			ElseIf QE7->QE7_MINMAX == "2"	
				oReport:PrintText(aEnsaio[nC,3],oReport:Row(),700)
				oReport:PrintText(">>>",oReport:Row(),900)
			ElseIf QE7->QE7_MINMAX == "3"
				oReport:PrintText("<<<",oReport:Row(),700)
				oReport:PrintText(aEnsaio[nC,4],oReport:Row(),900)
			EndIf
			
			// Identifica a Descricao resumida da Unidade Medida
			SAH->(dbSetOrder(1))
			SAH->(dbSeek(xFilial("SAH")+aEnsaio[nC,5]))
			oReport:PrintText(SAH->AH_UMRES,oReport:Row(),1100)
		
			nCol:= 1500
			
			For nCont := 1 to Len(aResult)
				If nC == aResult[nCont,1]
					If nPos == 6
						oReport:SkipLine(1)
						nCol := 1500
						nPos:= 1
					EndIf
					oReport:PrintText(aResult[nCont,2],oReport:Row(),nCol)
					nCol+=170
					nPos++
				EndIf
			Next nCont
			nPos:= 1			
		EndIf	
	Next nC
EndIf

EndIf
oReport:SkipLine(1)
//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё CABECALHO DOS RESULTADOS NAO ENCONTRADOS  - TXT  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aResTxt) > 0
	x:= 1
	cTxt := ""
	For nP:= 1 to Len(aResTxt)
		//здддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta array de acordo com o tamanho do texto.    Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддды
		                         
		oReport:SetMeter(Len(aTxt))
		oSection1:Init()  
		dbSelectArea("QE1")
		QE1->(dbSetOrder(1))
		dbSeek(xFilial("QE1")+aResTxt[nP,3])
		oSection1:Cell("cEnsaio"):SetValue(Alltrim(QE1_DESCPO))
		oSection1:Cell("cNumEns"):SetValue("(" + StrZero(aResTxt[nP,4],2) + ")")
		oSection1:Cell("cEspec"):SetValue(aResTxt[nP,1])
		oSection1:Cell("cResult"):SetValue(aResTxt[nP,2])
		oSection1:PrintLine()
		oReport:IncMeter()
	Next nP
EndIf	
oSection1:Finish()


If Len(aNConf) > 0
	oReport:SetMeter(Len(aNConf))
	oSection2:Init()  
	For nC := 1 to Len(aNConf)
		If AllTrim(aNConf[nC,6]) == "0"
			Loop
		EndIf
		oSection2:Cell("cNumEns"):SetValue( "("+StrZero(aNConf[nC,1],2)+")")
		oSection2:Cell("cNaoConf"):SetValue(aNConf[nC,2])
		oSection2:Cell("cNumNConf"):SetValue(Str( aNConf[nC,3],5 ))
		oSection2:Cell("cClasse"):SetValue(AllTrim(aNConf[nC,4]))
		If aNConf[nC,8] == "S"
			oSection2:Cell("cFatorC"):SetValue(STR0033 + AllTrim(aNConf[nC,6]) +STR0034)
		Else
			oSection2:Cell("cFatorC"):SetValue(STR0035)
		EndIf
		If aNConf[nC,7] > 1
			oSection2:Cell("cReinc"):SetValue(AllTrim(Str(aNConf[nC,7] - 1)) + " a.")
		Else
			oSection2:Cell("cReinc"):SetValue("")
		EndIf
		oSection2:PrintLine()
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  CRONICA                                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("QA2")
		dbSetOrder(1)
		cChaveQa2 := aNConf[nC,Len(aNConf[nC])]
		If	dbSeek(xFilial("QA2")+"QIEA210C"+cChaveQa2)
			While !Eof() .and.	xFilial("QA2") == QA2->QA2_FILIAL .And. ;
			QA2->QA2_ESPEC = "QIEA210C" .And. QA2->QA2_CHAVE == cChaveQa2
				oReport:PrintText (StrTran(QA2_TEXTO, "\13\10", ""), oReport:ROW(),100)
				oReport:SkipLine ( )
				dbSkip()
			EndDo
		EndIf
	Next nC
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё  LAUDO                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
oReport:SkipLine ( )
dbSelectArea("QEL")
If lNFQEL
	cNiseri := 	QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
	QEL->(dbSetOrder(3))
	cSeek := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+cNiseri+QEK->QEK_TIPONF+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE
Else
	QEL->(dbSetOrder(1))
	cSeek := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE
EndIf
If dbSeek(xFilial("QEL")+cSeek+Space(TamSX3("QEL_LAUDO")[1]))
	oReport:PrintText (AllTrim(TitSX3("QEL_LAUDO")[1])+Replicate(".",30-Len(AllTrim(TitSX3("QEL_LAUDO")[1])))+":", oReport:ROW(),70)
	dbSelectArea("QED")
	dbSetOrder(1)
	If dbSeek(xFilial("QED")+QEL->QEL_LAUDO)
		oReport:PrintText (QEL->QEL_LAUDO +" - "+QED_DESCPO, oReport:ROW(),520)
		oReport:SkipLine ( )
	EndIf
	oReport:PrintText (AllTrim(TitSX3("QEL_JUSTLA")[1])+Replicate(".",30-Len(AllTrim(TitSX3("QEL_JUSTLA")[1])))+":", oReport:ROW(),70)
	oReport:PrintText (QEL->QEL_JUSTLA, oReport:ROW(),520)
	oReport:SkipLine ( )
	If !Empty(QEL->QEL_QTREJ)
		SAH->(dbSetOrder(1))
		SAH->(dbSeek(xFilial("SAH")+QEK->QEK_UNIMED))
		oReport:PrintText (AllTrim(TitSX3("QEL_QTREJ")[1])+Replicate(".",30-Len(AllTrim(TitSX3("QEL_QTREJ")[1])))+":", oReport:ROW(),70)
		oReport:PrintText (AllTrim(QEL->QEL_QTREJ) +" "+ SAH->AH_UMRES, oReport:ROW(),520)
		oReport:SkipLine ( )
	EndIf	
	oReport:SkipLine ( )
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ARMAZENA NO ARRAY AS ULTIMAS ENTRADAS      			 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
cProduto := QEK->QEK_PRODUT
cFor	 := QEK->QEK_FORNEC
cLojFor	 := QEK->QEK_LOJFOR
nCont 	 := 0

dbSelectArea("QEK")

nRecQEK:=Recno()
dbSetOrder(2)
oReport:SetMeter(RecCount())
oSection3:Init()  

While	!QEK->(Eof()) .And. QEK->QEK_FILIAL+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+;
	QEK->QEK_PRODUTO == xFilial("QEK")+cFor+cLojFor+cProduto .and. nCont < 5
	cNiseri := QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
	If lNFQEL
		cChaveQEL := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+cNiseri+QEK->QEK_TIPONF+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE+Space(TamSX3("QEL_LABOR")[1])
	Else
		cChaveQEL := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE+Space(TamSX3("QEL_LABOR")[1])
	EndIf
	cVerif :=IIF(QEK->QEK_VERIFI == 1,STR0037,IIF(QEK->QEK_VERIFI == 2,STR0038,STR0039))	//"Inspec."###"Certifi."###"Lib.Urg."

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Filtra o Tipo de Nota Fiscal de Entrada				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If mv_par06 == 1    
		If !(QEK->QEK_TIPONF == "N" .Or. QEK_TIPONF == " ")
			dbSelectArea("QEK")
			dbSkip()
		EndIf
	ElseIf mv_par06 == 2
 		If !(QEK->QEK_TIPONF == "B") 
			dbSelectArea("QEK")
			dbSkip()
		EndIf
	ElseIf mv_par06 == 3
 		If !(QEK->QEK_TIPONF == "D") 
			dbSelectArea("QEK")
			dbSkip()
		EndIf
	EndIF
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁPosiciona em registros de outros Arquivos                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("QEL")
	If lNFQEL
		QEL->(dbSetOrder(3))
	Else
		QEL->(dbSetOrder(1))
	EndIf
	dbSeek(xFilial("QEL")+cChaveQEL)
	dbSelectArea("QE6")
	QE6->(dbSetOrder(1))
	dbSeek(xFilial("QE6")+QEK->QEK_PRODUT+Inverte(QEK->QEK_REVI))

	oSection3:Cell("cDtEntr"):SetValue(DTOC(QEK->QEK_DTENTR))
	oSection3:Cell("cLote"):SetValue(QEK->QEK_LOTE)
	oSection3:Cell("cTamLote"):SetValue(QEK->QEK_TAMLOT)
	oSection3:Cell("cNtFisc"):SetValue(QEK->QEK_NTFISC)
	oSection3:Cell("cDiasat"):SetValue(QEK->QEK_DIASAT)
	oSection3:Cell("cVerifica"):SetValue(cVerif)
	oSection3:Cell("cLaudo"):SetValue(QEL->QEL_LAUDO)
	oSection3:Cell("cDtLaudo"):SetValue(DTOC(QEL->QEL_DTLAUD))
	oSection3:Cell("cSHLF"):SetValue(QE6->QE6_SHLF)
	oSection3:Cell("cNNC"):SetValue(QEK->QEK_NNC)
	oSection3:Cell("cQtRej"):SetValue(QEL->QEL_QTREJ)
	oSection3:Cell("cJUSTLA"):SetValue(QEL->QEL_JUSTLA)
	oSection3:PrintLine()
	
	nCont++  
	oReport:IncMeter()
	dbSelectArea("QEK")
	QEk->(dbSkip())
Enddo
oSection3:Finish()                         

dbSelectArea("QEK")
dbGoTo(nRecQEK)

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz a Impressфo do Texto inferior da Capa        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
oReport:SkipLine ( )
oReport:SkipLine ( )
cArqTxt := "QER0903"+".TXT"
If File(cArqTxt)
	cTexto:=MemoRead(cArqTxt)
	For nC := 1 To MLCOUNT(cTexto,130)
		aLinha := MEMOLINE(cTexto,130,nC)
		cImpTxt   := ""
		cImpLinha := ""
		For nCount := 1 To Len(aLinha)
			cImpTxt := Substr(aLinha,nCount,1)
			If AT(cImpTxt,cAcentos)>0
				cImpTxt:=Substr(cAcSubst,AT(cImpTxt,cAcentos),1)
			EndIf
			cImpLinha := cImpLinha+cImpTxt
		Next nCount
		oReport:PrintText (cImpLinha, oReport:ROW(),010)
		oReport:SkipLine ( )
	Next nC
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Restaura a Integridade dos dados                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("QEK")
Set Filter To
dbSetOrder(1)
dbSelectArea("SA2")
dbSetOrder(1)
dbSelectArea("SA5")
dbSetOrder(1)
dbSelectArea("QE6")
dbSetOrder(1)
dbSelectArea("QEL")
dbSetOrder(1)
dbSelectArea("QE1")
dbSetOrder(1)
dbSelectArea("QED")
dbSetOrder(1)

Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё R090Processa Ё Autor Ё  Marcelo Pimentel Ё Data Ё 19/03/98 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Processamento do QIER090                                   Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function R090Processa()

//здддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta tela para digitacao de itens.        Ё
//юдддддддддддддддддддддддддддддддддддддддддддды
lEnd:=A090Mont()

Return
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддддбдддддддбдддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё   A090Mont   Ё Autor Ё   Marcelo PimentelЁ Data Ё 19/03/98 Ё╠╠
╠╠цддддддддддеддддддддддддддадддддддадддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Monta Tela para digitacao dos textos.                      Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function A090Mont()

Local i        :=1
Local oListBox
Local nOpcA    :=2
Local oDlgGet

AADD(aListBox," ")
AADD(aListBox,STR0003)		//" Texto Superior Capa "
AADD(aListBox,STR0004)		//" Texto Inferior Capa "
AADD(aListBox," ")

For i:= 1 To Len(aListBox)
	aListBox[i] := aListBox[i]
Next

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ativa ListBox com opcoes para o array da configuracao          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE MSDIALOG oDlgGet TITLE OemToAnsi(STR0001) FROM  63,1	TO 275,399 PIXEL OF oMainWnd		//"Avaliacao dos Ultimos Lotes Recebidos"

@ 12, 21 SAY OemToAnsi(STR0042)	SIZE 67, 7 OF oDlgGet PIXEL		//"Itens de Configuracao"
@ 20, 21 TO 72, 181 OF oDlgGet PIXEL
@ 31, 28 LISTBOX oListBox VAR cVar FIELDS HEADER "" ON DBLCLICK (R090GetList(oListBox)) SIZE 147,36 PIXEL

oListBox:SetArray(aListBox)
oListBox:bLine := { ||{aListBox[oListBox:nAt]}}

DEFINE SBUTTON FROM 85, 101 TYPE 1 ACTION (nOpca:=1,oDlgGet:End()) ENABLE OF oDlgGet
DEFINE SBUTTON FROM 85, 145 TYPE 2 ACTION (nOpca:=2,oDlgGet:End()) ENABLE OF oDlgGet

ACTIVATE MSDIALOG oDlgGet CENTERED

If nOpca == 1
	QIER090() 		//Janela Principal
EndIf
	
Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁR090GetList ЁAutorЁ Marcelo Pimentel      Ё Data Ё 19.03.98 Ё╠╠
╠╠цддддддддддеддддддддддддадддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁAtiva Get para edicao de Elemento relacionado ao ListBox    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      ЁQIER090                                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function R090GetList(oListBox)
Local nAt := oListBox:nAt

If nAt == 2 .Or. nAt == 3
	R090TEXT(oListBox)
Endif	

Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁR090Text    ЁAutorЁ Marcelo Pimentel      Ё Data Ё 19.03.98 Ё╠╠
╠╠цддддддддддеддддддддддддадддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁAtiva Tela para preenchimento do conteudo relacionado com o Ё╠╠
╠╠Ё          ЁListBox.                                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      ЁQIER090                                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function R090Text(oListBox)

Local cTexto   := ""
Local nOpca    :=2
Local oFontMet := TFont():New("Courier New",6,0)
Local oDlgGet2 
Local oTexto
Local oFontDialog := TFont():New("Arial",6,15,,.T.)
Local oBox

nAt      := oListBox:nAt
cNomeArq := CriaTrab(NIL,.F.)

nHdl:=MSFCREATE(cNomeArq,0)
If nHdl <= -1
	HELP(" ",1,"NODIRCQ")
	Return .T.
Else
	If File(cNomeArq)
		FCLOSE(nHdl)
		FERASE(cNomeArq)
	Endif
Endif

cNomeArq := "QER090"+Str(nAt,1)+".TXT"

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Le arquivo                                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
cTexto:=MemoRead(cNomeArq)
	
DEFINE MSDIALOG oDlgGet2 FROM	62,100 TO 345,610 TITLE  OemToAnsi(STR0042) PIXEL FONT oFontDialog		//"Itens de Configuracao"
@ 003, 004 TO 027, 250 LABEL "" 	OF oDlgGet2 PIXEL
@ 040, 004 TO 110, 250				OF oDlgGet2 PIXEL
	
@ 013, 010 MSGET oBox VAR aListBox[nAt]	 SIZE 235, 010 OF oDlgGet2 PIXEL
oBox:lReadOnly := .t.
@ 050, 010 GET oTexto VAR cTexto MEMO NO VSCROLL WHEN lEdit SIZE 235, 051 OF oDlgGet2 PIXEL
	
oTexto:oFont := oFontMet
	
DEFINE SBUTTON FROM 120,190 TYPE 1 ACTION (nOpca := 1,oDlgGet2:End()) ENABLE OF oDlgGet2
DEFINE SBUTTON FROM 120,220 TYPE 2 ACTION (nOpca := 2,oDlgGet2:End()) ENABLE OF oDlgGet2
	
ACTIVATE MSDIALOG oDlgGet2 CENTERED

If nOpca == Confirma
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Efetua gravacao do arquivo                                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	MemoWrit( cNomeArq,cTexto )

EndIf
Return .T.

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё R090IMP  Ё Autor Ё Marcelo Pimentel      Ё Data Ё 20.03.98 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Ficha de Entrada de produtos                               Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe e Ё R090IMP()                                                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SigaQie                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function R090IMP()

// здддддддддддддддддддддддддддддддддддддд©
// Ё Par└metros para a fun┤└o SetPrint () Ё
// юдддддддддддддддддддддддддддддддддддддды
LOCAL wnrel   := "QIER090"
LOCAL cString := "QEK"
LOCAL cDesc1  := STR0007		//"Neste relatorio sera impresso a Avaliacao dos Ultimos Lotes Recebidos"
LOCAL cDesc2  := ""
LOCAL cDesc3  := ""

//зддддддддддддддддддддддддддддддддддд©
//Ё Par└metros para a fun┤└o Cabec()  Ё
//юддддддддддддддддддддддддддддддддддды
PRIVATE cTitulo    := STR0008	//"AVALIACAO ULTIMOS LOTES RECEBIDOS"
PRIVATE cRelatorio := "QIER090"
PRIVATE cTamanho   := "M"
PRIVATE nlimite    := 132

//здддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Vari═veis utilizadas pela fun┤└o SetDefault () Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддды
Private aReturn   := {STR0009, 1,STR0010,  1, 2, 1, "",1 }		//"Zebrado"###"Administrativo"
Private nLastKey  := 0  
Private cPerg     := "QER090"
Private nTipo     := Iif(aReturn[4] == 1, 15, 18)

Pergunte("QER090",.F.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para parametros                         Ё
//Ё mv_par01           // Fornecedor                 	         Ё
//Ё mv_par02           // Loja do Fornecedor        	         Ё
//Ё mv_par03           // Produto                                Ё
//Ё mv_par04           // Data de Entrada                        Ё
//Ё mv_par05           // Lote                                   Ё
//Ё mv_par06           // Considera Entradas? 1)Normal			 Ё
//Ё 										  2)Beneficiamento   Ё
//Ё 										  3)Devolucao        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Envia controle para a funcao SETPRINT                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
wnrel := SetPrint(cString,wnrel,cPerg,@ctitulo,cDesc1,cDesc2,cDesc3,.F.,"",,cTamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| A090Imp(@lEnd,wnRel,cString)},cTitulo)

Return
/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A090Imp  Ё Autor Ё Marcelo Pimentel      Ё Data Ё 20.03.98 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Avalia┤фo Ultimos Lotes Recebidos                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe e Ё A090Imp(lEnd,wnRel,cString)                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ lEnd     -  A┤фo do CodeBlock                              Ё╠╠
╠╠Ё          Ё wnRel    -  T║tulo do relat╒rio                            Ё╠╠
╠╠Ё          Ё cString  -  Mensagem                                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SigaQie                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function A090Imp(lEnd,wnRel,cString,aDest)
Local aLinha    := {}
Local cImpTxt   := ""
Local cImpLinha := ""
Local cTexto    := ""
Local CbTxt
Local cbCont    := 00
Local cArqTxt   := ""
Local cData     := ""
Local cAcentos  := "─З┤З▌З▐З┘З├З┐З═З░З┬З┌З║З⌠З■З╒З≥ЗёЗ"
Local cAcSubst  := "C,c,A~A'a`a~a^a'E'e^e'i'o^o~o'O~U'"
Local aMeses    := {	STR0011,STR0012,STR0013,STR0014,STR0015,STR0016,STR0017,STR0018,STR0019,STR0020,STR0021,STR0022}		//"Janeiro"###"Fevereiro"###"Marco"###"Abril"###"Maio"###"Junho"###"Julho"###"Agosto"###"Setembro"###"Outubro"###"Novembro"###"Dezembro"
Local aTxt      := {}
Local nPos      := 1
Local nCont     := 0
Local nCol      := 85
Local cTxt      := ""
Local cVerif
Local cProduto
Local cFor
Local cLojFor
Local cChaveQEL
Local nRecQEK
Local lCab      := .T.
Local cFatRep   := " "
Local cChaveQa2	:= ""
Local nCount    := 0
Local nC        := 0
Local nP        := 0
Local nA        := 0
Local nT        := 0
Local cSeek     := ""
Local lNFQEL    := IIF(QEL->(FieldPos('QEL_NISERI')) > 0,.t.,.f.)
Local cNiseri   := ""

Private cChave	:= ""

dbSelectArea("QEK")
dbSetOrder(1)
If !dbSeek(xFilial("QEK")+mv_par01+mv_par02+mv_par03+Inverte(mv_par04)+;
		Inverte(mv_par05))
	Set Device to Screen
	Help(" ",1,"QE_NAOENTR")	// "Entrada nao cadastrada."
	dbSelectArea("QEK")
	dbSetOrder(1)
	Return
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define o Fator Reprovado                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
QED->(dbSetOrder(1))
QED->(dbSeek(xFilial("QED")))
While !QED->(Eof())
	If QED->QED_CATEG == "3"
		cFatRep := QED->QED_CODFAT
		Exit
	EndIf
	QED->(dbSkip())
EndDo

dbSelectArea("SA5")
dbSetOrder(2)
dbSeek(xFilial("SA5")+QEK->QEK_PRODUT+QEK->QEK_FORNEC+QEK->QEK_LOJFOR)

dbSelectArea("QE6")
dbSetOrder(1)
dbSeek(xFilial("QE6")+QEK->QEK_PRODUT+Inverte(QEK->QEK_REVI))

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para Impressao do Cabecalho e Rodape    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Li       := 80
m_pag    := 1
Cabec1   := ""
Cabec2   := ""
nomeprog := "QIER090"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chamada da funcao onde armazenar═ array's com NConformidades.Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Private aEnsaio := {}
Private nEns	:= 1
Private aNConf	:= {}
Private aResTXT := {}
Private aResult := {}

If lNFQEL
	cNiseri := QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
	QEL->(dbSetOrder(3))
	cSeek := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+cNiseri+QEK->QEK_TIPONF+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE
Else
	QEL->(dbSetOrder(1))
	cSeek := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE
EndIf
If QEL->(dbSeek(xFilial("QEL")+cSeek+Space(TamSX3("QEL_LAUDO")[1])))
	If QEL->QEL_LAUDO != cFatRep
		Set Device to Screen
		Help(" ",1,"QE_ENTNREP")	//	"Entrada nao tem Laudo Reprovado."
		dbSelectArea("QEK")
		dbSetOrder(1)
		Return
	EndIf	
Endif

R090NNC()

If li > 55
	Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
EndIf

cData := AllTrim(SM0->M0_CIDENT)+","+ Str(day(dDataBase)) + STR0023 + aMeses[month(dDataBase)] + STR0023 + Str(year(dDataBase))		//" de "###" de "
@ Li,nLimite-Len(cData) PSAY cData
Li++

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz a Impressфo do Texto superior da Capa        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
cArqTxt := "QER0902"+".TXT"
If File(cArqTxt)
	cTexto:=MemoRead(cArqTxt)
	For nC := 1 To MLCOUNT(cTexto,130)
		aLinha := MEMOLINE(cTexto,130,nC)
		cImpTxt   := ""
		cImpLinha := ""
		For nCount := 1 To Len(aLinha)
			cImpTxt := Substr(aLinha,nCount,1)
			If AT(cImpTxt,cAcentos)>0
				cImpTxt:=Substr(cAcSubst,AT(cImpTxt,cAcentos),1)
			EndIf
			cImpLinha := cImpLinha+cImpTxt
		Next nCount
		@Li,01 PSAY cImpLinha
		Li++
		If li > 55
			Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
		EndIf
	Next nC
EndIf
Li++

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё	Faz a Impressao dos dados da Entrada             	 		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё	Seleciona os dados referentes a Fornecedores/Cliente		 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If !(QEK->QEK_TIPONF $"DB")
	dbSelectArea("SA2")
	dbSetOrder(1)
	dbSeek(xFilial("SA2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR)

	@Li,001 PSAY AllTrim(TitSX3("QEK_FORNEC")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_FORNEC")[1])))+":"
	@Li,027 PSAY AllTrim(QEK->QEK_FORNEC)+"/"+QEK->QEK_LOJFOR+" - "+SA2->A2_NOME
	Li++
	@Li,001 PSAY AllTrim(TitSX3("A2_END")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A2_END")[1])))+":"
	@Li,027 PSAY SA2->A2_END
	Li++
	@Li,001 PSAY AllTrim(TitSX3("A2_MUN")[1]) + "/" + AllTrim(TitSX3("A2_EST")[1])+Replicate(".",23-(Len(AllTrim(TitSX3("A2_MUN")[1]))+Len(AllTrim(TitSX3("A2_EST")[1])))-1)+":"
	@Li,027 PSAY SA2->A2_MUN + " - " + SA2->A2_EST
	Li++
	@Li,001 PSAY AllTrim(TitSX3("A2_CEP")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A2_CEP")[1])))+":"
	@Li,027 PSAY Subs(SA2->A2_CEP,1,5)+"-"+Subs(SA2->A2_CEP,6,8)
	Li++

Else
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR)

	@Li,001 PSAY AllTrim(TitSX3("A7_CLIENTE")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A7_CLIENTE")[1])))+":"
	@Li,027 PSAY AllTrim(QEK->QEK_FORNEC)+"/"+QEK->QEK_LOJFOR+" - "+SA1->A1_NOME
	Li++
	@Li,001 PSAY AllTrim(TitSX3("A1_END")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A1_END")[1])))+":"
	@Li,027 PSAY SA1->A1_END
	Li++
	@Li,001 PSAY AllTrim(TitSX3("A1_MUN")[1]) + "/" + AllTrim(TitSX3("A1_EST")[1])+Replicate(".",23-(Len(AllTrim(TitSX3("A1_MUN")[1]))+Len(AllTrim(TitSX3("A1_EST")[1])))-1)+":"
	@Li,027 PSAY SA1->A1_MUN + " - " + SA1->A1_EST
	Li++
	@Li,001 PSAY AllTrim(TitSX3("A1_CEP")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A1_CEP")[1])))+":"
	@Li,027 PSAY Subs(SA1->A1_CEP,1,5)+"-"+Subs(SA1->A1_CEP,6,8)
	Li++
	
EndIf	

If li > 55
	Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz a Impressфo dos dados da Entrada             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
@Li,01 PSAY AllTrim(TitSX3("QEK_PRODUT")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_PRODUT")[1])))+":"
@Li,27 PSAY AllTrim(QEK->QEK_PRODUT) + " - " + QE6->QE6_DESCPO + " - " + QEK->QEK_REVI
Li++
@Li,01 PSAY AllTrim(TitSX3("QEK_DTENTR")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_DTENTR")[1])))+":"
@Li,27 PSAY QEK->QEK_DTENTR
@Li,62 PSAY AllTrim(TitSX3("QEK_LOTE")[1])+Replicate(".",19-Len(AllTrim(TitSX3("QEK_LOTE")[1])))+":"
@Li,85 PSAY QEK->QEK_LOTE
Li++
@Li,01 PSAY AllTrim(TitSX3("QEK_NTFISC")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_NTFISC")[1])))+":"
@Li,27 PSAY QEK->QEK_NTFISC
@Li,62 PSAY AllTrim(TitSX3("QEK_DTNFIS")[1])+Replicate(".",19-Len(AllTrim(TitSX3("QEK_DTNFISC")[1])))+":"
@Li,85 PSAY QEK->QEK_DTNFIS
Li++
@Li,01 PSAY AllTrim(TitSX3("QEK_PEDIDO")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_PEDIDO")[1])))+":"
@Li,27 PSAY QEK->QEK_PEDIDO
@Li,62 PSAY AllTrim(TitSX3("QEK_DOCENT")[1])+Replicate(".",19-Len(AllTrim(TitSX3("QEK_DOCENT")[1])))+":"
@Li,85 PSAY QEK->QEK_DOCENT
Li++
@Li,01 PSAY AllTrim(TitSX3("QEK_CERFOR")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_CERFOR")[1])))+":"
@Li,27 PSAY QEK->QEK_CERFOR
@Li,62 PSAY AllTrim(TitSX3("QEK_TAMLOT")[1])+Replicate(".",19-Len(AllTrim(TitSX3("QEK_TAMLOT")[1])))+":"
SAH->(dbSetOrder(1))
SAH->(dbSeek(xFilial("SAH")+QEK->QEK_UNIMED))
@Li,85 PSAY QEK->QEK_TAMLOT + "  " + SAH->AH_UMRES
Li+=2

If li > 55
	Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se existe medi┤Дes <> TXT               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aEnsaio) > 0 .And. Len(aEnsaio) <> Len(aResTxt)
	//здддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё CABECALHO DOS RESULTADOS NAO ENCONTRADOS      	 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддды
	//Ensaio                                               LIE       LSE    Un.Med.   Resultados
	//XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXX   XXXXXXXX  XXXXXXXX  XXXXXXXXX   XXXXXXXX XXXXXXXX XXXXXXXX XXXXXXXX
	//     																					   	       XXXXXXXX XXXXXXXX XXXXXXXX XXXXXXXX
	//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
	//          1         2         3         4         5         6         7         8         9        10        11        12        13
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Faz a impressao do cabe┤alho                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддды
	@ Li,00 PSAY Replicate("=",132)
	Li++
	@ Li,01 PSAY TitSX3("QE7_ENSAIO")[1]
	@ Li,56 PSAY AllTrim(TitSX3("QE7_LIE")[1])
	@ Li,65 PSAY AllTrim(TitSX3("QE7_LSE")[1])
	@ Li,72 PSAY Subs(TitSX3("QE7_UNIMED")[1],1,10)
	@ Li,85 PSAY STR0024		//"Resultados"
	Li++
	@ Li,00 PSAY Replicate("=",132)
	Li++
	            
	If li > 55
		Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Faz a impressao dos resultados                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддды
	For nC := 1 to Len(aEnsaio)
		If aEnsaio[nC,6] != "TXT"
			dbSelectArea("QE1")
			QE1->(dbSetOrder(1))
			dbSeek(xFilial("QE1")+aEnsaio[nC,2])
			@Li,01 PSAY QE1_DESCPO
			@Li,41 PSAY "(" + StrZero(aEnsaio[nC,1],2) + ")"
			
			If QE7->QE7_MINMAX == "1"
				@Li,51 PSAY aEnsaio[nC,3]
				@Li,60 PSAY aEnsaio[nC,4]
			ElseIf QE7->QE7_MINMAX == "2"	
				@Li,51 PSAY aEnsaio[nC,3]
				@Li,65 PSAY ">>>"
			ElseIf QE7->QE7_MINMAX == "3"
				@Li,56 PSAY "<<<"
				@Li,60 PSAY aEnsaio[nC,4]
			EndIf
			
			// Identifica a Descricao resumida da Unidade Medida
			SAH->(dbSetOrder(1))
			SAH->(dbSeek(xFilial("SAH")+aEnsaio[nC,5]))
			@Li,72 PSAY SAH->AH_UMRES
		
			For nCont := 1 to Len(aResult)
				If nC == aResult[nCont,1]
					If nPos == 6
						Li++
						nCol := 85
						nPos:= 1
					EndIf
					@Li,nCol PSAY aResult[nCont,2]
					nCol+=9
					nPos++
				EndIf
				If li > 55
					Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
				EndIf
			Next nCont
			nCol:= 85
			nPos:= 1
			Li++
			@ Li,00 PSAY Replicate("-",132)
			Li++
		EndIf	
		If li > 55
			Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
		EndIf

	Next nC
EndIf
Li++
	
If li > 55
	Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё CABECALHO DOS RESULTADOS NAO ENCONTRADOS  - TXT  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
//Ensaio                                        ESPECIFICADO                        RESULTADOS
//XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
//XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXX
//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se existe medi┤Дes no formato TXT       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aResTxt) > 0
	//здддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Faz a impressao do cabe┤alho                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддды
	@ Li,00 PSAY Replicate("=",132)
	Li++
	@ Li,01 PSAY TitSX3("QE7_ENSAIO")[1]
	@ Li,46 PSAY STR0025	//"Especificado"
	@ Li,82 PSAY STR0026	//"Resultados"
	Li++
	@ Li,00 PSAY Replicate("=",132)
	Li++
	x:= 1
	cTxt := ""
	For nP:= 1 to Len(aResTxt)
		//здддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta array de acordo com o tamanho do texto.    Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддды
		For nA := 1 to 100
			cTxt += Substr(aResTxt[nP,1],nA,1)
			x++
			If x == 34
				While x >= 0
					x--
					If Substr(cTxt , x , 1 ) == " "
						AADD(aTxt,cTxt)
						cTxt := ""
						x:= 1
						Exit
					EndIf
				EndDo
				If x < 0
					AADD(aTxt,cTxt)
					cTxt := ""
					x:= 1
				EndIf
			EndIf
		Next nA
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Imprime a medi┤фo no formato txt de acordo com o Ё
		//Ё o array aTxt.                                    Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддды
		For nT := 1 to Len(aTxt)
			If nT == 1
				@Li,01 PSAY aResTxt[nP,3]
				@Li,41 PSAY "(" + StrZero(aResTxt[nP,4],2) + ")"
				@Li,46 PSAY aTxt[nT]
				@Li,82 PSAY aResTxt[nP,2]
				Li++
			Else
				@Li,46 PSAY aTxt[nT]
				Li++
			Endif
			If li > 55
				Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
			EndIf

		Next nT
		aTxt := {}
	Next nP
EndIf	
Li+=2

If li > 55
	Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Relacionamento com as Nao Conformidades encontradas          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё CABECALHO DAS NAO CONFORMIDADES ENCONTRADAS      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды

//Nao Conformidade(s) encontrada(s)              No.       Classe                 Fator Criticidade    Reincidencia
//---------------------------------------------  -----     --------------------   -----------------    ------------

@ Li,000 PSAY STR0027	//"Nao Conformidade(s) encontrada(s)"
@ Li,047 PSAY STR0028	//"No."
@ Li,057 PSAY STR0029	//"Classe"
@ Li,083 PSAY STR0030	//"Fator Criticidade"
@ Li,104 PSAY STR0031	//"Reincidencia"
Li++
@ Li,000 PSAY Replicate("-",45)
@ Li,047 PSAY "-----"
@ Li,057 PSAY Replicate("-",23)
@ Li,083 PSAY Replicate("-",17)
@ Li,104 PSAY Replicate("-",12)
Li++

If li > 55
	Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
	@ Li,50 PSAY STR0032		//"(  Continuacao dos Resultados encontrados  )"
	Li+=2
	@ Li,000 PSAY STR0027	//"Nao Conformidade(s) encontrada(s)"
	@ Li,047 PSAY STR0028	//"No."
	@ Li,057 PSAY STR0029	//"Classe"
	@ Li,083 PSAY STR0030	//"Fator Criticidade"
	@ Li,104 PSAY STR0031	//"Reincidencia"
	Li++
	@ Li,00 PSAY Replicate("-",45)
	@ Li,47 PSAY "-----"
	@ Li,57 PSAY Replicate("-",23)
	@ Li,083 PSAY Replicate("-",17)
	@ Li,104 PSAY Replicate("-",12)
	Li++
EndIf
If Len(aNConf) > 0
	For nC := 1 to Len(aNConf)
		If AllTrim(aNConf[nC,6]) == "0"
			Loop
		EndIf
		@Li,00 PSAY "("+StrZero(aNConf[nC,1],2)+")"
		@Li,05 PSAY aNConf[nC,2]
		@Li,47 PSAY Str( aNConf[nC,3],5 )
		@Li,57 PSAY AllTrim(aNConf[nC,4])
		If aNConf[nC,8] == "S"
			@Li,083 PSAY STR0033 + AllTrim(aNConf[nC,6]) +STR0034		//"Sim -"###" pontos"
		Else
			@Li,083 PSAY STR0035		//"Nao"
		EndIf
		If aNConf[nC,7] > 1
			@Li,104 PSAY AllTrim(Str(aNConf[nC,7] - 1)) + " a."
		EndIf
		Li++
		If li > 55
			Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
			@ Li,50 PSAY STR0036		//"(  Continuacao dos Resultados encontrados  )"
			Li+=2
			@ Li,000 PSAY STR0027	//"Nao Conformidade(s) encontrada(s)"
			@ Li,047 PSAY STR0028	//"No."
			@ Li,057 PSAY STR0029	//"Classe"
			@ Li,083 PSAY STR0030	//"Fator Criticidade"
			@ Li,104 PSAY STR0031	//"Reincidencia"
			Li++
			@ Li,00 PSAY Replicate("-",45)
			@ Li,47 PSAY "-----"
			@ Li,57 PSAY Replicate("-",23)
			@ Li,083 PSAY Replicate("-",17)
			@ Li,104 PSAY Replicate("-",12)
			Li++
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё  CRONICA                                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("QA2")
		dbSetOrder(1)
		cChaveQa2 := aNConf[nC,Len(aNConf[nC])]
		If	dbSeek(xFilial("QA2")+"QIEA210C"+cChaveQa2)
			While !Eof() .and.	xFilial("QA2") == QA2->QA2_FILIAL .And. ;
			QA2->QA2_ESPEC = "QIEA210C" .And. QA2->QA2_CHAVE == cChaveQa2
				@Li,05 PSAY StrTran(QA2_TEXTO, "\13\10", "")
				Li++
				If li > 55
					Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
				EndIf
				dbSkip()
			EndDo
			Li++
		EndIf
	Next nC
EndIf

Li+=2
If li > 55
	Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
EndIf
//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё  LAUDO                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("QEL")
If lNFQEL
	cNiseri := QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
	QEL->(dbSetOrder(3))
	cSeek := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+cNiseri+QEK->QEK_TIPONF+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE
Else
	QEL->(dbSetOrder(1))
	cSeek := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE
EndIf
If dbSeek(xFilial("QEL")+cSeek+Space(TamSX3("QEL_LAUDO")[1]))
	@Li,05 PSAY AllTrim(TitSX3("QEL_LAUDO")[1])+Replicate(".",30-Len(AllTrim(TitSX3("QEL_LAUDO")[1])))+":"
	dbSelectArea("QED")
	dbSetOrder(1)
	If dbSeek(xFilial("QED")+QEL->QEL_LAUDO)
		@Li,42 PSAY QEL->QEL_LAUDO +" - "+QED_DESCPO
	EndIf
	Li++
	@Li,05 PSAY AllTrim(TitSX3("QEL_JUSTLA")[1])+Replicate(".",30-Len(AllTrim(TitSX3("QEL_JUSTLA")[1])))+":"
	@Li,42 PSAY QEL->QEL_JUSTLA
	Li++
	If !Empty(QEL->QEL_QTREJ)
		@Li,05 PSAY AllTrim(TitSX3("QEL_QTREJ")[1])+Replicate(".",30-Len(AllTrim(TitSX3("QEL_QTREJ")[1])))+":"
		SAH->(dbSetOrder(1))
		SAH->(dbSeek(xFilial("SAH")+QEK->QEK_UNIMED))
		@Li,42 PSAY AllTrim(QEL->QEL_QTREJ) +" "+ SAH->AH_UMRES
		Li++
	EndIf	
EndIf

Li+=2
If li > 55
	Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё ARMAZENA NO ARRAY AS ULTIMAS ENTRADAS      			 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
cProduto := QEK->QEK_PRODUT
cFor	 := QEK->QEK_FORNEC
cLojFor	 := QEK->QEK_LOJFOR
nCont 	 := 0

dbSelectArea("QEK")

nRecQEK:=Recno()
dbSetOrder(2)

While	!QEK->(Eof()) .And. QEK->QEK_FILIAL+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+;
	QEK->QEK_PRODUTO == xFilial("QEK")+cFor+cLojFor+cProduto .and. nCont < 5
	If lNFQEL
		cNiseri := QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
		cChaveQEL := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+cNiseri+QEK->QEK_TIPONF+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE+Space(TamSX3("QEL_LABOR")[1])
	Else
		cChaveQEL := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE+Space(TamSX3("QEL_LABOR")[1])
	EndIf
	cVerif :=IIF(QEK->QEK_VERIFI == 1,STR0037,IIF(QEK->QEK_VERIFI == 2,STR0038,STR0039))	//"Inspec."###"Certifi."###"Lib.Urg."

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Filtra o Tipo de Nota Fiscal de Entrada				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If mv_par06 == 1    
		If !(QEK->QEK_TIPONF == "N" .Or. QEK_TIPONF == " ")
			dbSelectArea("QEK")
			dbSkip()
		EndIf
	ElseIf mv_par06 == 2
 		If !(QEK->QEK_TIPONF == "B") 
			dbSelectArea("QEK")
			dbSkip()
		EndIf
	ElseIf mv_par06 == 3
 		If !(QEK->QEK_TIPONF == "D") 
			dbSelectArea("QEK")
			dbSkip()
		EndIf
	EndIF

	If lCab
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁImprime o Cabe┤alho das ultimas Entradas              Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
		@Li,000 PSAY Subs(TitSX3("QEK_DTENTR")[1],1,10)
		@Li,011 PSAY TitSX3("QEK_LOTE")[1]
		@Li,027 PSAY Subs(TitSX3("QEK_TAMLOT")[1],1,9)
		@Li,037 PSAY TitSX3("QEK_NTFISC")[1]
		@Li,058 PSAY Subs(TitSX3("QEK_DIASAT")[1],1,10)
		@Li,069 PSAY STR0040	//"Verifica"
		@Li,078 PSAY STR0041	//"Laudo"
		@Li,084 PSAY Subs(TitSX3("QEL_DTLAUD")[1],1,10)
		@Li,095 PSAY Subs(TitSX3("QE6_SHLF")[1],1,10)
		@Li,106 PSAY TitSX3("QEK_NNC")[1]
		@Li,119 PSAY Subs(TitSX3("QEL_QTREJ")[1],1,10)
		Li++
		@Li,000 PSAY TitSX3("QEL_JUSTLA")[1]
		Li++
		@Li,000 PSAY "---------- --------------- --------- -------------------- ---------- -------- ----- ---------- ---------- ------------ ----------"
		Li++
		lCab := .F.
	EndIf
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁPosiciona em registros de outros Arquivos                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("QEL")
	If lNFQEL
		QEL->(dbSetOrder(3))
	Else
		QEL->(dbSetOrder(1))
	EndIf
	dbSeek(xFilial("QEL")+cChaveQEL)
	dbSelectArea("QE6")
	QE6->(dbSetOrder(1))
	dbSeek(xFilial("QE6")+QEK->QEK_PRODUT+Inverte(QEK->QEK_REVI))
	@Li,000 PSAY QEK->QEK_DTENTR
	@Li,011 PSAY QEK->QEK_LOTE
	@Li,027 PSAY QEK->QEK_TAMLOT
	@Li,037 PSAY QEK->QEK_NTFISC
	@Li,058 PSAY QEK->QEK_DIASAT
	@Li,069 PSAY cVerif
	@Li,080 PSAY QEL->QEL_LAUDO
	@Li,084 PSAY QEL->QEL_DTLAUD
	@Li,095 PSAY QE6->QE6_SHLF
	@Li,106 PSAY QEK->QEK_NNC
	@Li,119 PSAY QEL->QEL_QTREJ
	Li++
	@Li,000 PSAY QEL->QEL_JUSTLA
	Li++
	nCont++
	dbSelectArea("QEK")
	dbSkip()
	If li > 55
		Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
	EndIf
Enddo

dbSelectArea("QEK")
dbGoTo(nRecQEK)

Li+=2
//здддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Faz a Impressфo do Texto inferior da Capa        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддды
cArqTxt := "QER0903"+".TXT"
If File(cArqTxt)
	cTexto:=MemoRead(cArqTxt)
	For nC := 1 To MLCOUNT(cTexto,130)
		aLinha := MEMOLINE(cTexto,130,nC)
		cImpTxt   := ""
		cImpLinha := ""
		For nCount := 1 To Len(aLinha)
			cImpTxt := Substr(aLinha,nCount,1)
			If AT(cImpTxt,cAcentos)>0
				cImpTxt:=Substr(cAcSubst,AT(cImpTxt,cAcentos),1)
			EndIf
			cImpLinha := cImpLinha+cImpTxt
		Next nCount
		@Li,01 PSAY cImpLinha
		Li++
		If li > 55
			Cabec(cTitulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
		EndIf

	Next nC
EndIf

If Li != 80
	roda(CbCont,cbtxt)
EnDif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Restaura a Integridade dos dados                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("QEK")
Set Filter To
dbSetOrder(1)
dbSelectArea("SA2")
dbSetOrder(1)
dbSelectArea("SA5")
dbSetOrder(1)
dbSelectArea("QE6")
dbSetOrder(1)
dbSelectArea("QEL")
dbSetOrder(1)
dbSelectArea("QE1")
dbSetOrder(1)
dbSelectArea("QED")
dbSetOrder(1)

Set device to Screen
If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()
Return .T.


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁR090NNC     ЁAutorЁ Marcelo Pimentel      Ё Data Ё 19.03.98 Ё╠╠
╠╠цддддддддддеддддддддддддадддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o ЁVerifica se existe Nao Conformidade.                        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      ЁQIER090                                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function R090NNC(lR4,oReport)
Local nOcor:= 0
Local aAreaQEU := NIL
Local aAreaQEK := NIL
Local aAreaQER := NIL
Default lR4  			:= .F.
Default oReport			:= Nil

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fun┤фo que verificar h═ ligacao com Nao Conformidades        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("QEK")
aAreaQEK := { Alias(),IndexOrd(),Recno()}	

dbSelectArea("QER")
dbSetOrder(1)
dbSeek(xFilial("QER")+QEK->QEK_PRODUT+QEK->QEK_REVI+QEK->QEK_FORNEC+;
		QEK->QEK_LOJFOR+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE)

While !QER->(Eof()) .And. QER->QER_FILIAL == xFilial("QER") .And.;
	QER->QER_PRODUT+QER->QER_REVI+QER->QER_FORNEC+QER->QER_LOJFOR+;
	Dtos(QER->QER_DTENTR)+QER->QER_LOTE == QEK->QEK_PRODUT+QEK->QEK_REVI+;
	QEK->QEK_FORNEC+QEK->QEK_LOJFOR+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE
	
	aAreaQER := { Alias(),IndexOrd(),Recno()}


	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Chave de ligacao com o QEU - Nao Conformidade das Entradas   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cChave := QER->QER_CHAVE
	
	QE1->(dbSetOrder(1))
	If QE1->(dbSeek(xFilial("QE1")+QER->QER_ENSAIO))
		
		dbSelectArea("QEU")
		dbSetOrder(1)
		If dbSeek(xFilial("QEU")+cChave)
			aAreaQEU1 := { Alias(),IndexOrd(),Recno() }
			While !Eof() .And. xFilial("QEU") == 	QEU_FILIAL .And. ;
				cChave == QEU_CODMED

			    If lR4 
					If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QEU")))
						If !QEU->(&(oReport:Section(1):GetAdvplExp("QEU")))
							QEU->(DbSkip())
							loop
						Endif
					Endif				
				Endif
		
				aAreaQEU := { Alias(),IndexOrd(),Recno() }
				cNConf:= QEU_NAOCON
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Monta array com nao conformidades encontradas                Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				SAG->(dbSetOrder(1))
				If SAG->(dbSeek(xFilial("SAG")+cNConf))
					QEE->(dbSetOrder(1))
					If QEE->(dbSeek(xFilial("QEE")+QEU->QEU_CLASSE))
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Ser═ Calculado o nr. de ocorrencias encontradas              Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						nOcor := R090OCOR(QEU->QEU_NAOCON)
						DbSelectArea(aAreaQEU[1]);DbSetOrder(aAreaQEU[2]);DbGoto(aAreaQEU[3])
						AADD(aNConf,{nENS,SAG->AG_DESCPO,QEU->QEU_NUMNC,QEE->QEE_DESCPO,CCHAVE,Str(QEE->QEE_PONTOS,2),nOcor,QEU->QEU_DEMIQI,QEU->QEU_CHAVE})
					EndIf
				Endif
				QEU->(DbSkip())
			EndDo
			nOcor := 0
		
			dbSelectArea(aAreaQEK[1]);dbSetOrder(aAreaQEK[2]);dbGoTo(aAreaQEK[3])
			dbSelectArea(aAreaQER[1]);dbSetOrder(aAreaQER[2]);dbGoTo(aAreaQER[3])
		
			If QE1->QE1_CARTA <> "TXT"
				QES->(dbSetOrder(1))
				If QES->(dbSeek(xFilial("QES")+cChave))
					While !QES->(EOF()) .And. QES->QES_FILIAL == xFilial("QES") .and.;
						QES->QES_CODMED == cChave
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Monta array c/ os valores de medicoes mensur═veis(QES)    Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						AADD(aResult,{nEns,QES->QES_MEDICA})
						QES->(dbSkip())
					EndDo
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Monta array c/ os ensaios mensur═veis dos produtos(QE7)      Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					QE7->(dbSetOrder(1))
					QE7->(dbSeek(xFilial("QE7")+QER->QER_PRODUT+QER->QER_REVI+QER->QER_ENSAIO))
					AADD(aEnsaio,{nEns,QER->QER_ENSAIO,QE7->QE7_LIE,QE7->QE7_LSE,QE7->QE7_UNIMED,"NTXT"})
				EndIf
				nEns++
			Else
				QE8->(dbSetOrder(1))
				QE8->(dbSeek(xFilial("QE8")+QER->QER_PRODUT+QER->QER_REVI+QER->QER_ENSAIO))
				cTxt := QE8->QE8_TEXTO
				QEQ->(dbSetOrder(1))
				QEQ->(dbSeek(xFilial("QEQ")+cChave))
				cTxtRes := QEQ->QEQ_MEDICA
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Monta ёnico array com Ensaios textos e valores de medic.(QEQ)Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				AADD(aResTXT,{QE8->QE8_TEXTO,QEQ->QEQ_MEDICA,QER->QER_ENSAIO,nEns})
				AADD(aEnsaio,{nEns,,,,,"TXT" })
				nEns++
			Endif
		EndIf
	EndIf
	dbSelectArea(aAreaQER[1]);dbSetOrder(aAreaQER[2]);dbGoTo(aAreaQER[3])
	QER->(dbSkip())
EndDo

Return .T.

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё R090OCOR Ё Autor Ё Marcelo Pimentel      Ё Data Ё 26/03/98 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Calcula a reicidencia da NC para o Produto e Fornecedor    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё R090OCOR()                                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё QIER090                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function R090OCOR(cNConf)
Local nOcor     := 0
Local dDtLimite
Local cFornec   := QEK->QEK_FORNEC
Local cLojFor   := QEK->QEK_LOJFOR
Local cProdut   := QEK->QEK_PRODUT
Local cCh       :=""

nDias	  := GetMv("MV_QDIREIN")
dDtLimite := QEK->QEK_DTENTR - nDias

While !QEK->(Eof()) .And. QEK->QEK_FILIAL == xFilial("QEK") .And. ;
	QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT == cFornec+cLojFor+cProdut

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Filtra o Tipo de Nota Fiscal de Entrada				 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If mv_par06 == 1    
		If !(QEK->QEK_TIPONF == "N" .Or. QEK->QEK_TIPONF == " ")
			dbSelectArea("QEK")
			dbSkip()
		EndIf
	ElseIf mv_par06 == 2
 		If !(QEK->QEK_TIPONF == "B") 
			dbSelectArea("QEK")
			dbSkip()
		EndIf
	ElseIf mv_par06 == 3
 		If !(QEK->QEK_TIPONF == "D") 
			dbSelectArea("QEK")
			dbSkip()
		EndIf
	EndIF

	If QEK->QEK_DTENTR < dDtLimite
		Exit
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Seleciona os resultados da Entrada                           Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	QER->(dbSetOrder(1))
	If QER->(dbSeek(xFilial("QER")+QEK->QEK_PRODUT+QEK->QEK_REVI+;
		QEK->QEK_FORNEC+QEK->QEK_LOJFOR+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE))
		While !QER->(Eof()) .And. QER->QER_FILIAL == xFilial("QER") .And.;
			QER->QER_PRODUT+QER->QER_REVI+QER->QER_FORNEC+QER->QER_LOJFOR+;
			Dtos(QER->QER_DTENTR)+QER->QER_LOTE == QEK->QEK_PRODUT+QEK->QEK_REVI+;
			QEK->QEK_FORNEC+QEK->QEK_LOJFOR+Dtos(QEK->QEK_DTENTR)+QEK->QEK_LOTE

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Obtem chave de ligacao da medicao com os outros arquivos     Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cCh := QER->QER_CHAVE

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se a medicao tem NC                                 Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			QEU->(dbSetOrder(1))
			QEU->(dbSeek(xFilial("QEU")+cCh))
			While !QEU->(eof()) .And. QEU->QEU_FILIAL == xFilial("QEU") .And.;
				QEU->QEU_CODMED == cCh
				If QEU->QEU_NAOCON == cNConf
					nOcor++
				EndIf	
				QEU->(dbSkip())
			EndDo
			QER->(dbSkip())
		EndDo
	EndIf
	QEK->(dbSkip())
EndDo

Return(nOcor)

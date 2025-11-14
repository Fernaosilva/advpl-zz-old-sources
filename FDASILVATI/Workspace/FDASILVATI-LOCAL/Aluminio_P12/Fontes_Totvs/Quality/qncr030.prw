#Include "PROTHEUS.CH"
#INCLUDE "QNCR030.CH"
#INCLUDE "Report.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QNCR030   ºAutor  ³Leandro Sabino      º Data ³  21/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de Follow-Up 		                              º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                            
Function QNCR030(nRegImp)
Local oReport

Private	cFilAte  := ""
Private	cAnoDe   := ""
Private	cAnoAte  := ""
Private	cAcaoDe  := ""
Private	cAcaoAte := ""
Private	cRevDe   := ""
Private	cRevAte  := ""
Private	cMatDe   := ""
Private	cMatAte  := ""
Private	nEtapa   := ""
Private lTMKPMS   := If(GetMv("MV_QTMKPMS",.F.,1) == 1,.F.,.T.)//Integracao do QNC com TMK e PMS: 1-Sem integracao,2-TMKxQNC,3-QNCxPMS,4-TMKxQNCxPMS ³
Default nRegImp := 0

If FindFunction("TRepInUse") .And. TRepInUse()
	Pergunte("QNR030",.F.) 	
    oReport := ReportDef(nRegImp)
    oReport:PrintDialog()
   	If nRegImp <> 0
		oReport:ParamReadOnly()
	EndIf   	
Else
    QNCR030R3(nRegImp)	// Executa versão anterior do fonte
EndIf                          

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 21/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCR030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef(nRegImp)
Local aPerSit 	:= {"  0 %"," 25 %"," 50 %"," 75 %","100 %","REPROV"}
Local cTitulo	:= OemToAnsi(STR0001) // "LISTA AUSENCIA TEMPORARIA"
Local cDesc1 	:= STR0001		//"Relatorio de Follow-UP de Plano de Acao."
Local cDesc2 	:= STR0002		//"Ser  impresso de acordo com os parametros solicitados pelo usuario."
Local oSection1 
Local oSection2

Private aOrdem  := {}

DEFINE REPORT oReport NAME "QNCR030" TITLE cTitulo PARAMETER "QNR030" ACTION {|oReport| PrintReport(oReport,nRegImp)} DESCRIPTION (cDesc1+cDesc2)
oReport:SetLandscape(.T.)

aOrdem := {	STR0003,; 	// "Codigo+Rev+Sequencia"
		    STR0004} 	// "Fil.Usuario+Mat.Usuario"

DEFINE SECTION oSection1 OF oReport TABLES "QI5" TITLE STR0012 ORDERS aOrdem // "Acao"
DEFINE CELL NAME "cCODIGO"    OF oSection1 ALIAS "QI5"  TITLE TitSX3("QI5_CODIGO")[1] SIZE 19 BLOCK {|| TRANSFORM(QI5->QI5_CODIGO,X3PICTURE("QI5_CODIGO"))+"-"+QI5->QI5_REV}
DEFINE CELL NAME "cMAT"       OF oSection1 ALIAS "QI5"  TITLE OemToAnsi(STR0011)      SIZE 35 BLOCK {|| QI5->QI5_FILMAT+"-"+alltrim(QI5->QI5_MAT)+" "+QA_NUSR(QI5->QI5_FILMAT,QI5->QI5_MAT,.F.,"A")}//"Responsavel"
DEFINE CELL NAME "cTPACAO"    OF oSection1 ALIAS "QI5"  TITLE TitSX3("QI5_TPACAO")[1] SIZE 20 BLOCK {|| QI5->QI5_TPACAO+"-"+Left(FQNCDSX5("QD",QI5->QI5_TPACAO),20)}
DEFINE CELL NAME "cSTATUS"    OF oSection1 ALIAS "QI5"  TITLE TitSX3("QI5_STATUS")[1] SIZE 06 BLOCK {|| aPerSit[Val(QI5->QI5_STATUS)+1]}
DEFINE CELL NAME "QI5_PRAZO"  OF oSection1 ALIAS "QI5" 
DEFINE CELL NAME "QI5_REALIZ" OF oSection1 ALIAS "QI5" 
DEFINE CELL NAME "cDESCRE"    OF oSection1 ALIAS "QI5"  TITLE TitSX3("QI5_DESCRE")[1] SIZE 50 BLOCK{|| Alltrim(QI5->QI5_DESCRE)+Replicate("_",50-Len(Alltrim(QI5->QI5_DESCRE)))}
DEFINE CELL NAME "cCodFNC"    OF oSection1 ALIAS "   "  TITLE TitSX3("QI9_FNC")[1] SIZE 20 

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 21/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprimir os campos do relatorio                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpO1)  	     	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCR030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Static Function PrintReport(oReport,nRegImp) 
Local oSection1 := oReport:Section(1)
Local nTamanho  
Local nOrdem    := 0
Local cParam    := ""

MakeAdvplExpr(oReport:uParam)

If nRegImp <> 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O Relatorio devera se  comportar como o botao  Follow-up³
	//³ou seja devera todos  os  dados                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//esse passo vem pelo cadastro de ocorrencia de nao conformidade botao Folow up e esta entrando em loop
	mv_par01 := QI2->QI2_FILIAL
	mv_par02 := QI2->QI2_FILIAL
	mv_par03 := QI2->QI2_ANO //Ano de Inclusao da FNC 
	mv_par04 := STR(VAL(QI2->QI2_ANO)+1,4)//Ano de Inclusao da FNC + 1
	mv_par05 := QI2->QI2_CODACA
	mv_par06 := QI2->QI2_CODACA
	mv_par07 := QI2->QI2_REVACA 
	mv_par08 := QI2->QI2_REVACA
	mv_par09 := "          "    // Imprimo todos os usuarios
	mv_par10 := "ZZZZZZZZZZ"
	mv_par11 := 3
	mv_par12 := 1

EndIf
                                                                                        
cFilDe   := mv_par01
cFilAte  := mv_par02
cAnoDe   := mv_par03
cAnoAte  := mv_par04
cAcaoDe  := mv_par05
cAcaoAte := mv_par06
cRevDe   := mv_par07
cRevAte  := mv_par08
cMatDe   := mv_par09
cMatAte  := mv_par10
nEtapa   := mv_par11

Do Case
	Case oSection1:GetOrder() == 1
		nOrdem := 1
   	Case oSection1:GetOrder() == 2
		nOrdem := 2
EndCase
IF( mv_par12 == 1 )
	nTamanho  :="M"
Else
	nTamanho  :="G"
Endif

dbSelectArea("QI9")
dBSetOrder(1)

dbSelectArea("QI5")
dbGoTop()
If nOrdem == 1
	dbSetOrder( 1 )
	dbSeek(IF((FWModeAccess("QI5") == "C"),xFilial("QI5"),cFilDe) + cAcaoDe + cRevDe,.T.)
	cInicio  := "QI5->QI5_FILIAL + QI5->QI5_CODIGO + QI5->QI5_REV"
	cFim     := IF((FWModeAccess("QI5") == "C"),xFilial("QI5"),cFilAte) + cAcaoAte + cRevAte
ElseIf nOrdem == 2
	dbSetOrder( 2 )
	dbSeek(cFilDe + cMatDe,.T.)
	cInicio  := "QI5->QI5_FILMAT + QI5->QI5_MAT"
	cFim     := cFilAte + cMatAte
Endif

While !oReport:Cancel() .And. QI5->(!Eof()) 
    If &cInicio <= cFim
		oSection1:Init()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 	//³ Consiste Parametrizacao do Intervalo de Impressao            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cParam:= (Right(QI5->QI5_CODIGO,4)+Left(QI5->QI5_CODIGO,15)) < (Right(cAcaoDe,4)+Left(cAcaoDe,15)) .Or. ;
			 (Right(QI5->QI5_CODIGO,4)+Left(QI5->QI5_CODIGO,15)) > (Right(cAcaoAte,4)+Left(cAcaoAte,15))  
 
		If 	cParam .Or. ;
		  	(Right(QI5->QI5_CODIGO,4) < cAnoDe) .Or. ( Right(QI5->QI5_CODIGO,4) > cAnoAte ) .Or. ;
			(QI5->QI5_REV < cRevDe ) .Or. ( QI5->QI5_REV > cRevAte ) .Or. ;
			(QI5->QI5_FILIAL < cFilDe ) .Or. ( QI5->QI5_FILIAL > cFilAte ) .Or. ;
			(QI5->QI5_MAT < cMatDe ) .Or. ( QI5->QI5_MAT > cMatAte )
			QI5->(dbSkip()) 
			Loop
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 	//³ Consiste o Status dos Plano de Acao                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nEtapa <> 3 .And. ((nEtapa == 1 .And. QI5->QI5_STATUS == "4").Or. (nEtapa == 2 .And. QI5->QI5_STATUS <> "4") )
			QI5->(dbSkip())
			Loop
		Endif
	
		IF nTamanho=="M"  //Sintetico
			oSection1:CELL("cCODIGO"):Hide()
			oSection1:CELL("cCODIGO"):HideHeader()
		    oSection1:CELL("cCodFNC"):Hide() 
		    oSection1:CELL("cCodFNC"):HideHeader()
		Else
			IF QI9->(DBSeek(xFilial("QI9")+QI5->QI5_CODIGO+QI5->QI5_REV))
				oSection1:CELL("cCodFNC"):SetValue(TRANSFORM(QI9->QI9_FNC,X3PICTURE("QI9_FNC"))+"-"+QI9->QI9_REVFNC)
			Else
				oSection1:CELL("cCodFNC"):SetValue(SPACE(TAMSX3("QI9_CODIGO")[1]+	2+TAMSX3("QI9_REV")[1]))
			ENDIF
		Endif
		 
		oSection1:PrintLine()
	 Endif
 	QI5->(dbSkip()) 
Enddo

oSection1:Finish()

QI9->(DbCloseArea())
QI5->(DbCloseArea())

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QNCR030r3³ Autor ³ Aldo Marini Junior    ³ Data ³ 29.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Follow-Up                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QNCR030(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aldo        ³22/08/01³ 9495 ³ Alterado para imprimir cabecalho grafico ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function QNCR030R3(nRegImp)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Locais (Basicas)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1 	:= STR0001		//"Relatorio de Follow-UP de Plano de Acao."
Local cDesc2 	:= STR0002		//"Ser  impresso de acordo com os parametros solicitados pelo usuario."
Local cDesc3 	
Local cString	:= "QI5"       				// alias do arquivo principal (Base)
Local aOrd      := {STR0003,STR0004}		//"Codigo+Rev+Sequencia"###"Fil.Usuario+Mat.Usuario"
Local wnRel
Default nRegImp := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Private(Basicas)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn  := { STR0005, 1,STR0006, 2, 2, 1,"",1 }	//"Zebrado"###"Administra‡„o"
Private nomeprog := "QNCR030"
Private aLinha   := {}
Private nLastKey := 0
Private cPerg    := "QNR030"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Utilizadas na funcao IMPR                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private Titulo	 := STR0007		//"FOLLOW-UP PLANO DE ACAO"
Private cCabec
Private AT_PRG  := "QNCR030"
Private wCabec0 := 3
Private WCabec1	:= "|-"+OemToAnsi(STR0008)+Replicate("-",123)+"|"			// "Etapas"
Private wCabec2	:= Padr("| ",131)+"|"
Private WCabec3	:= Padr("| "+OemToAnsi(STR0009),131)+"|"	// "Responsavel               Tipo Acao            % Acao  Previsao   Conclusao   Descricao Resumida" 
Private CONTFL  := 1
Private LI      := 0
Private nTamanho:= "M"
Private lFirst := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Private(Programa)                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nOrdem

INCLUI := .F.	// Utilizado devido algumas funcoes de retorno de descricao/nome

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01        //  Filial  De                               ³
//³ mv_par02        //  Filial  Ate                              ³
//³ mv_par03        //  Ano De                                   ³
//³ mv_par04        //  Ano Ate                                  ³
//³ mv_par05        //  Plano de Acao De                         ³
//³ mv_par06        //  Plano de Acao Ate                        ³
//³ mv_par07        //  Revisao De                               ³
//³ mv_par08        //  Revisao Ate                              ³
//³ mv_par09        //  Usuario De                               ³
//³ mv_par10        //  Usuario Ate                              ³
//³ mv_par11        //  Etapas 1-Pendentes/2-Baixadas/3-Ambas    ³
//³ mv_par12        //  Sintetico / Analitico                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nRegImp == 0
	pergunte("QNR030",.F.)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O Relatorio devera se  comportar como o botao  Follow-up³
	//³ou seja devera todos  os  dados                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mv_par01 := QI2->QI2_FILIAL
	mv_par02 := QI2->QI2_FILIAL
	mv_par03 := QI2->QI2_ANO //Ano de Inclusao da FNC 
	mv_par04 := STR(VAL(QI2->QI2_ANO)+1,4)//Ano de Inclusao da FNC + 1
	mv_par05 := QI2->QI2_CODACA
	mv_par06 := QI2->QI2_CODACA
	mv_par07 := QI2->QI2_REVACA 
	mv_par08 := QI2->QI2_REVACA
	mv_par09 := "          "    // Imprimo todos os usuarios
	mv_par10 := "ZZZZZZZZZZ"
	mv_par11 := 3
	mv_par12 := 1
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="QNCR030"            //Nome Default do relatorio em Disco
If nRegImp == 0
	wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,nTamanho)
Else 
	wnrel:=SetPrint(cString,wnrel,"",@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,nTamanho,,.F.)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOrdem   := aReturn[8]
cFilDe   := mv_par01
cFilAte  := mv_par02
cAnoDe   := mv_par03
cAnoAte  := mv_par04
cAcaoDe  := mv_par05
cAcaoAte := mv_par06
cRevDe   := mv_par07
cRevAte  := mv_par08
cMatDe   := mv_par09
cMatAte  := mv_par10
nEtapa   := mv_par11
nTamanho := IF(mv_par12==1,"M","G")

IF nTamanho=="G"
	WCabec1	:= "|-"+OemToAnsi(STR0008)+Replicate("-",211)+"|"			// "Etapas"
	wCabec2	:= Padr("| ",219)+"|"
	WCabec3	:= Padr("| "+OemToAnsi(STR0010 ),219)+"|"	  //"Codigo Acao          Responsavel                                  Tipo Acao            % Acao   Previsao   Conclusao   Descricao Resumida                                   Codigo FNC"
Endif	                                                                                                                                              
If	nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString,,,nTamanho)

If	nLastKey == 27
	Return
Endif

RptStatus({|lEnd| QNCR030Imp(@lEnd,wnRel,cString)},Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QNCR030Imp³ Autor ³ Aldo Marini Junior    ³ Data ³ 29.03.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Follow-Up                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³QNCR030Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd        - A‡Æo do Codelock                             ³±±
±±³          ³ wnRel       - T¡tulo do relat¢rio                          ³±±
±±³Parametros³ cString     - Mensagem                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCR030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QNCR030Imp(lEnd,WnRel,cString)

Local aPerSit := {"  0 %"," 25 %"," 50 %"," 75 %","100 %","REPROV"}
Local cCodFNC := ""
Local cImp    := ""

Local cParam  := ""

dbSelectArea("QI9")
dBSetOrder(1)

dbSelectArea("QI5")
dbGoTop()

If nOrdem == 1
	dbSetOrder( 1 )
	dbSeek(IF((FWModeAccess("QI5") == "C"),xFilial("QI5"),cFilDe) + cAcaoDe + cRevDe,.T.)
	cInicio  := "QI5->QI5_FILIAL + QI5->QI5_CODIGO + QI5->QI5_REV"
	cFim     := IF((FWModeAccess("QI5") == "C"),xFilial("QI5"),cFilAte) + cAcaoAte + cRevAte
ElseIf nOrdem == 2
	dbSetOrder( 2 )
	dbSeek(cFilDe + cMatDe,.T.)
	cInicio  := "QI5->QI5_FILMAT + QI5->QI5_MAT"
	cFim     := cFilAte + cMatAte
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Regua de Processamento                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua(QI5->(RecCount()))

While !EOF() .And. &cInicio <= cFim
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Movimenta Regua de Processamento                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncRegua()

	If lEnd
		@Prow()+1,0 PSAY cCancel
		Exit
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 	//³ Consiste Parametrizacao do Intervalo de Impressao            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	cParam:= (Right(QI5->QI5_CODIGO,4)+Left(QI5->QI5_CODIGO,15)) < (Right(cAcaoDe,4)+Left(cAcaoDe,15)) .Or. ;
			 (Right(QI5->QI5_CODIGO,4)+Left(QI5->QI5_CODIGO,15)) > (Right(cAcaoAte,4)+Left(cAcaoAte,15)) 
		 

	If 	cParam .Or. ;
	  	(Right(QI5->QI5_CODIGO,4) < cAnoDe) .Or. ( Right(QI5->QI5_CODIGO,4) > cAnoAte ) .Or. ;
		(QI5->QI5_REV < cRevDe ) .Or. ( QI5->QI5_REV > cRevAte ) .Or. ;
		(QI5->QI5_FILIAL < cFilDe ) .Or. ( QI5->QI5_FILIAL > cFilAte ) .Or. ;
		(QI5->QI5_MAT < cMatDe ) .Or. ( QI5->QI5_MAT > cMatAte )
		dbSkip()
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 	//³ Consiste o Status dos Plano de Acao                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nEtapa <> 3 .And. ((nEtapa == 1 .And. QI5->QI5_STATUS == "4").Or. (nEtapa == 2 .And. QI5->QI5_STATUS <> "4") )
		dbSkip()
		Loop
	Endif

	IF nTamanho=="M"  //Sintetico
		cImp:="| "+PADR(QA_NUSR(QI5->QI5_FILMAT,QI5->QI5_MAT,.F.,"A"),25)+" "+;
		Left(FQNCDSX5("QD",QI5->QI5_TPACAO),20)+"  "+aPerSit[Val(QI5->QI5_STATUS)+1]+"  "+ ;
		Padr(DtoC(QI5->QI5_PRAZO),10)+ " " + Padr(DtoC(QI5->QI5_REALIZ),10)+"  "+ ;
		Alltrim(QI5->QI5_DESCRE)+Replicate("_",50-Len(Alltrim(QI5->QI5_DESCRE)))+" |"
	Else
		IF QI9->(DBSeek(xFilial("QI9")+QI5->QI5_CODIGO+QI5->QI5_REV))
			cCodFNC:= TRANSFORM(QI9->QI9_FNC,X3PICTURE("QI9_FNC"))+"-"+QI9->QI9_REVFNC
		Else
			cCodFNC:=SPACE(TAMSX3("QI9_CODIGO")[1]+	2+TAMSX3("QI9_REV")[1])
		ENDIF
		cImp:=PADR("| "+TRANSFORM(QI5->QI5_CODIGO,X3PICTURE("QI5_CODIGO"))+"-"+QI5->QI5_REV+SPACE(5)+ ;
		QI5->QI5_FILMAT+"-"+alltrim(QI5->QI5_MAT)+" "+PADR(QA_NUSR(QI5->QI5_FILMAT,QI5->QI5_MAT,.F.,"A"),30)+" "+ ;
		QI5->QI5_TPACAO+"-"+Left(FQNCDSX5("QD",QI5->QI5_TPACAO),20)+"  "+aPerSit[Val(QI5->QI5_STATUS)+1]+"  "+ ;
		Padr(DtoC(QI5->QI5_PRAZO),10)+ " " + Padr(DtoC(QI5->QI5_REALIZ),10)+"  "+ ;
		Alltrim(QI5->QI5_DESCRE)+Replicate("_",50-Len(Alltrim(QI5->QI5_DESCRE)))+"  "+cCodFNC,219)+"|"
	Endif
	
	QImpr(cImp,"C")  
	dbSkip()
Enddo

IF  Li!=0  .and.  Li < 60
	QImpr("|"+Space(Len(cImp)-2)+"|","C")	
	QImpr(" "+Replicate("-",Len(cImp)-2)+" ","C")	    
	QImpr("","P")
Endif

If !lFirst
	Roda(0," ",nTamanho)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Termino do relatorio                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QI5")
Set Filter to
dbSetOrder(1)
Set Device To Screen
If aReturn[5] == 1
	Set Printer To
	dbCommit()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return Nil

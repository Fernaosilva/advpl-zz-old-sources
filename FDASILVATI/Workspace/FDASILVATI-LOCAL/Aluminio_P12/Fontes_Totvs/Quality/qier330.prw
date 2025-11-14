#Include "QIER330.CH"
#Include "PROTHEUS.CH"
#Include "REPORT.CH"  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIER330  ³ Autor ³ Leandro S. Sabino     ³ Data ³ 30/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Amarracao Produto X Cliente     			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Obs:      ³ (Versao Relatorio Personalizavel) 		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER330	                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function QIER330()
Local oReport
Private cPerg	:= "QER330"

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//³ mv_par01             // Cliente De               	         ³
	//³ mv_par02             // Loja do Cliente de                   ³
	//³ mv_par03             // Cliente Ate               	         ³
	//³ mv_par04             // Loja do Cliente ate                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte(cPerg,.F.) 
    oReport := ReportDef()
    oReport:PrintDialog()
Else
	Return QIER330R3() //Executa versão anterior do fonte
EndIf
           
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 30.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER330                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local oReport                                             
Local oSection1 
Local oSection2 

oReport   := TReport():New("QIER330",OemToAnsi(STR0003),"QER330",{|oReport| PrintReport(oReport)},OemToAnsi(STR0001)+OemToAnsi(STR0002))
oReport:SetLandscape(.T.)
//"Amarracao Produto x Cliente"##"Serao relacionados os Clientes com seus "##"respectivos Produtos."

oSection1 := TRSection():New(oReport,OemToAnsi(TitSX3("A7_PRODUTO")[1]),{"SA7","SA1"})
TRCell():New(oSection1,"A7_PRODUTO" ,"SA7") 
TRCell():New(oSection1,"cDESCPO"    ,"   ",TitSX3("QE6_DESCPO")[1] ,,40,,{|| })
TRPosition():New(oReport:Section(1),"SA1", 1, {|| xFilial("SA1")+SA7->A7_CLIENTE+SA7->A7_LOJA})


oSection2 := TRSection():New(oSection1,OemToAnsi(TitSX3("QF6_PLAMO")[1]),{"QE6","QF6","SB1"}) //"Amarracao Produto x Cliente"
TRCell():New(oSection2,"cOP"  	  ,"QF6",TitSX3("QF6_ENSAIO")[1] ,,08,,{|| })//"ENSAIO"
TRCell():New(oSection2,"cTIPAMO" ,"QF6",TitSX3("QF6_TIPAMO")[1] ,,14,,{|| })//"DESCR.PL. AMOSTRAGEM"
TRCell():New(oSection2,"cPLAMO"  ,"QF6",TitSX3("QF6_PLAMO")[1]  ,,02,,{|| })//"PLANO AMOSTRAGEM"
TRCell():New(oSection2,"cNQA"  	  ,"QF6",TitSX3("QF6_NQA")[1]    ,,05,,{|| })//"NQA"
TRCell():New(oSection2,"cNIVEL"  ,"QF6",TitSX3("QF6_NIVEL")[1]  ,,02,,{|| })//"NIVEL"
TRPosition():New(oReport:Section(1):Section(1),"SB1", 1, {|| xFilial("SB1")+SA7->A7_PRODUTO})

Return oReport


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ RF080Imp      ³ Autor ³ Leandro Sabino   ³ Data ³ 22.05.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprimir os campos do relatorio                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RF080Imp(ExpO1)   	     	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QADR080                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PrintReport( oReport )
Local oSection1  := oReport:Section(1)
Local oSection2  := oReport:Section(1):Section(1)
Local cUltRev    := " "
Local cPlano     := " "  
Local cCli       := " "
Local lFirst 	 := .T.

MakeAdvplExpr(oReport:uParam)

cFiltro:= 'A7_FILIAL==   "' +xFilial("SA7")+'" .And. '
cFiltro+= 'A7_CLIENTE >= "' +mv_par01      +'" .And. A7_CLIENTE <= "' +mv_par03+'".And. '
cFiltro+= 'A7_LOJA >=    "' +mv_par02      +'" .And. A7_LOJA <=    "' +mv_par04+'"'

oSection1:SetFilter(cFiltro,"A7_FILIAL+A7_CLIENTE+A7_LOJA+A7_PRODUTO")

dbSelectArea("SA7")
SA7->(DbGOTOP())

While !oReport:Cancel() .And. SA7->(!Eof())

	//Primeira Secao	
	If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("SA7")))
		If !SA7->(&(oReport:Section(1):GetAdvplExp("SA7")))
			SA7->(dbSkip())   
			cCli := SA7->A7_CLIENTE
			Loop
		Endif
	EndIf

	If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("SA1")))
		If !SA1->(&(oReport:Section(1):GetAdvplExp("SA1")))
			SA7->(dbSkip())       
			cCli := SA7->A7_CLIENTE
			Loop
		Endif
	EndIf

	//Segunda Secao
	If !Empty(AllTrim(oReport:Section(1):Section(1):GetAdvplExp("SB1")))
		If !SB1->(&(oReport:Section(1):Section(1):GetAdvplExp("SB1")))
			SA7->(dbSkip())       
			cCli := SA7->A7_CLIENTE			
			Loop
		Endif
	EndIf


	If !Empty(AllTrim(oReport:Section(1):Section(1):GetAdvplExp("QE6")))
		If !QE6->(&(oReport:Section(1):Section(1):GetAdvplExp("QE6")))
			SA7->(dbSkip())       
			cCli := SA7->A7_CLIENTE			
			Loop
		Endif
	EndIf


	If !Empty(AllTrim(oReport:Section(1):Section(1):GetAdvplExp("QF6")))
		If !QF6->(&(oReport:Section(1):Section(1):GetAdvplExp("QF6")))
			SA7->(dbSkip())       
			cCli := SA7->A7_CLIENTE			
			Loop
		Endif
	EndIf

	If 	cCli <> SA7->A7_CLIENTE
		oSection1:Finish()
		oSection1:Init()
		oReport:SkipLine(1) 
		oReport:ThinLine()
		dbSelectArea("SA1")
		SA1->(dbSetOrder(1))
		SA1->(dbSeek(xFilial("SA1")+SA7->A7_CLIENTE+SA7->A7_LOJA))
		oReport:PrintText((TitSx3("A7_CLIENTE")[1])+": "+SA7->A7_CLIENTE+ " - " + AllTrim(SA7->A7_LOJA) +" - " + SA1->A1_NOME,oReport:Row(),025) 
		oReport:SkipLine(1)	
		oReport:ThinLine()
	Endif
	
	cCli := SA7->A7_CLIENTE	

	cCliAnt := SA7->A7_CLIENTE+SA7->A7_LOJA
	
	While !Eof() .and. SA7->A7_FILIAL+SA7->A7_CLIENTE+SA7->A7_LOJA == xFilial("SA7")+cCliAnt

		dbSelectArea("QE6")
		QE6->(dbSetOrder(1))
		If QE6->(dbseek(xFilial("QE6") + SA7->A7_PRODUTO))
			oSection1:Cell("cDESCPO"):SetValue(QE6->QE6_DESCPO)
 	    Else 
 	    	oSection1:Cell("cDESCPO"):SetValue("")
 	    EndIf
        
		oSection1:PrintLine()

   		lFirst  := .T.
		cUltRev	:= QA_UltRevEsp(SA7->A7_PRODUTO,dDataBase,.F.,,"QIE")

		dbSelectArea("QF6")
		QF6->(dbSetOrder(1))
		QF6->(dbSeek(xFilial("QF6")+SA7->A7_CLIENTE+SA7->A7_LOJA+SA7->A7_PRODUTO+cUltRev,.T.))   
		
		While QF6->(!Eof()) .And. xFilial("QF6") == QF6->QF6_FILIAL .And.;
			(QF6->QF6_CLIENT+QF6->QF6_LOJCLI+QF6->QF6_PRODUT+QF6->QF6_REVI) ==;
			(SA7->A7_CLIENTE+SA7->A7_LOJA+SA7->A7_PRODUTO+cUltRev)
         
       	    //Descricao do plano de Amostragem	
			If QF6->QF6_TIPAMO=="1"			
				cPlano := STR0018 //"NBR5426"
			ElseIf QF6->QF6_TIPAMO=="2"			
			    cPlano := STR0019 //"Zero Defeito"
			ElseIf QF6->QF6_TIPAMO=="3"			
				cPlano := STR0020 //"Plano Interno"
			ElseIf QF6->QF6_TIPAMO=="4"			
				cPlano := STR0020 //"Plano Interno"
			Else          
				cPlano := STR0022 //"NBR5429"
			EndIf              
			
			If lFirst
				oSection2:Finish()
				oSection2:Init()  
				lFirst := .F.
			Endif
	
			oSection2:Cell("cOP"):SetValue(QF6->QF6_ENSAIO)
			oSection2:Cell("cTIPAMO"):SetValue(cPlano)
			oSection2:Cell("cPLAMO"):SetValue(QF6->QF6_PLAMO)
			oSection2:Cell("cNQA"):SetValue(QF6->QF6_NQA)
			oSection2:Cell("cNIVEL"):SetValue(QF6->QF6_NIVEL)			
			oSection2:PrintLine() 
		
			QF6->(dbSkip())			
		EndDo

		dbSelectArea("SA7")
		SA7->(dbSkip())
	EndDo	
EndDo

dbSelectArea("SA7")
Set Filter To
dbSetOrder(1)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIER330R3³ Autor ³ Cleber L. Souza       ³ Data ³ 21.05.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emiss„o da Amarracao Produto X Cliente                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIER330(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QIER330R3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnrel
LOCAL cDesc1  := STR0001	//"Serao relacionados os Clientes com seus "
LOCAL cDesc2  := STR0002	//"respectivos Produtos."
LOCAL cDesc3  := ""
LOCAL cString := "SA7" 
LOCAL lRet    := .t.

PRIVATE titulo   := STR0003	//"Amarracao Produto x Cliente"
PRIVATE ctamanho := "M"
PRIVATE cPerg    := "QER330"
PRIVATE aReturn  := { STR0004, 1,STR0005, 1, 2, 1, "",1 }		//"Zebrado"###"Administracao"
PRIVATE nomeprog := "QIER330"
PRIVATE nLastKey := 0
Private limite  := 132
Private Li      := 80
Private nTipo   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := "QIER330"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01             // Cliente De               	         ³
//³ mv_par02             // Loja do Cliente de                   ³
//³ mv_par03             // Cliente Ate               	         ³
//³ mv_par04             // Loja do Cliente ate                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("QER330",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",.T.,cTamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif
	
SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se ha' dados a imprimir c/ a opcao selecionada      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA7")
dbSetOrder(1)
dbSeek(xFilial("SA7")+mv_par01+mv_par02,.T.)

If Eof() .Or. (A7_FILIAL+A7_CLIENTE+A7_LOJA) > (xFilial("SA7")+mv_par03+mv_par04)
	Help(" ",1,"QA_NAOIMP") //Nao existem dados para essa pesquisa.
	lRet := .f.
EndIf

If lRet
	RptStatus({|lEnd| R330Imp(@lEnd,wnrel,cString)},Titulo)
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R330IMP  ³ Autor ³ Cleber L. Souza       ³ Data ³ 21.05.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER330			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R330Imp(lEnd,wnrel,cString)
Local CbTxt   := Space(10)
Local cbCont  := 00
Local nCount  := 0
Local cCliAnt := " "
Local lFirst  := .T.
Local cUltRev := " "
Local cPlano  := ''  
Local cabec1  := STR0006 // "CLIENTE"
Local cabec2  := STR0007 // "COD. DO PRODUTO  DESCRICAO DO PRODUTO"

nTipo := IF(aReturn[04]==1,15,18)
m_pag := 1

dbSelectArea("SA7")
dbSetOrder(1)
dbSeek(xFilial("SA7")+mv_par01+mv_par02,.T.)

SetRegua(RecCount())

While !Eof() .And. (A7_FILIAL+A7_CLIENTE+A7_LOJA) <= (xFilial("SA7")+mv_par03+mv_par04)

	If lEnd
		@PROW()+1,001 PSAY STR0008	//"CANCELADO PELO OPERADOR"		
		Exit
	Endif

	IncRegua()

	If m_pag <> 1	// Na 1a. vez imprime depois do cabecalho
		SA1->(dbSetOrder(1))
		SA1->(dbSeek(xFilial("SA1")+SA7->A7_CLIENTE+SA7->A7_LOJA))
		@Li , 00 PSAY STR0009 + AllTrim(SA7->A7_CLIENTE) + " - " + AllTrim(SA7->A7_LOJA) +;	// "CLIENTE: "
				 " - " + SA1->A1_NOME
		Li+=2
	EndIf

	nCount  := 0
	cCliAnt := A7_CLIENTE+A7_LOJA

	dbSelectArea("SA7")
	While !eof() .and. A7_FILIAL+A7_CLIENTE+A7_LOJA == xFilial("SA7")+cCliAnt
	
		If lEnd
			@PROW()+1,001 PSAY STR0008	//"CANCELADO PELO OPERADOR"
			Exit
		Endif 
		
	       
		If Li > 55
			cabec(titulo,cabec1,cabec2,nomeprog,ctamanho,nTipo)
		
			SA1->(dbSetOrder(1))
			SA1->(dbSeek(xFilial("SA1")+cCliant))
			@Li , 00 PSAY STR0009 + AllTrim(SA7->A7_CLIENTE) + " - " + AllTrim(SA7->A7_LOJA) +;	// "CLIENTE: "
					 " - " + SA1->A1_NOME
			Li+=2
		Endif

		// Descricao Produto
		QE6->(DBSeek(xFilial("SA7")+SA7->A7_PRODUTO))
		@Li , 00 PSAY Alltrim(A7_PRODUTO)+" - "+Left(QE6->QE6_DESCPO,30)
		Li++         
		
		lFirst  := .T.
		cUltRev	:= QA_UltRevEsp(SA7->A7_PRODUTO,dDataBase,.F.,,"QIE")
		
		QF6->(dbSetOrder(1))
		QF6->(dbSeek(xFilial("QF6")+SA7->A7_CLIENTE+SA7->A7_LOJA+SA7->A7_PRODUTO+cUltRev,.T.))
		While QF6->(!Eof()) .And. xFilial("QF6") == QF6->QF6_FILIAL .And.;
			(QF6->QF6_CLIENT+QF6->QF6_LOJCLI+QF6->QF6_PRODUT+QF6->QF6_REVI) ==;
			(SA7->A7_CLIENTE+SA7->A7_LOJA+SA7->A7_PRODUTO+cUltRev)
            
            //Descricao do plano de Amostragem	
			If QF6->QF6_TIPAMO=="1"			
				cPlano := "NBR5426"
			ElseIf QF6->QF6_TIPAMO=="2"			
			    cPlano := "Zero Defeito"
			ElseIf QF6->QF6_TIPAMO=="3"			
				cPlano := "Plano Interno"
			ElseIf QF6->QF6_TIPAMO=="4"			
				cPlano := "Plano Interno"
			Else          
				cPlano := "NBR5429"
			EndIf              
			
			If lFirst
				Li++
				@Li , 00 PSAY STR0013	//"ENSAIO"
				@Li , 11 PSAY STR0014	//"DESCR.PL. AMOSTRAGEM"
				@Li , 36 PSAY STR0015	//"PLANO AMOSTRAGEM"
				@Li , 56 PSAY STR0016	//"NQA"
				@Li , 65 PSAY STR0017	//"NIVEL"
			  	Li++
				@Li , 00 PSAY Repl("-",Len(STR0013))	
				@Li , 11 PSAY Repl("-",Len(STR0014))	
				@Li , 36 PSAY Repl("-",Len(STR0015))	
				@Li , 56 PSAY Repl("-",Len(STR0016))	
				@Li , 65 PSAY Repl("-",Len(STR0017))	
				Li++
				lFirst := .F.
			EndIf
			
			@Li, 00 PSAY QF6->QF6_ENSAIO
			@Li, 11 PSAY cPlano
			@Li, 36 PSAY QF6->QF6_PLAMO
			@Li, 56 PSAY QF6->QF6_NQA
			@Li, 65 PSAY QF6->QF6_NIVEL
			Li++
			QF6->(dbSkip())
		EndDo

		Li+=2
		nCount++
		SA7->(dbSkip())
	EndDo

	If nCount > 0
		@Li , 00 PSAY Replicate("-",Limite)
		Li++
	Endif

EndDo

If Li != 80
	roda(CbCont,cbtxt)
EnDif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a Integridade dos dados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SA7")
Set Filter To
dbSetOrder(1)

Set device to Screen

If aReturn[5] == 1
	Set Printer To 
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return .T.
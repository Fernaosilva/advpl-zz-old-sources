#Include "Ctbr310.Ch"
#Include "PROTHEUS.Ch"

// 17/08/2009 -- Filial com mais de 2 caracteres

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr310  ³ Autor ³ Simone Mie Sato       ³ Data ³ 09.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete Comparativo de Cl.Vlr  x Item s/ 6 meses. 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr310				      											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 		 ³ SIGACTB      											  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum									  								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbr310()

If TRepInUse()
	CTBR310R4()
Else
    Return CTBR310R3() // Executa versão anterior do fonte
Endif

//Limpa os arquivos temporários 
CTBGerClean()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR310R4 ºAutor  ³Paulo Carnelossi    º Data ³  06/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Construcao Release 4                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ctbr310R4()

Local aArea 		:= GetArea()
Local cSayItem		:= CtbSayApro("CTD")
Local cSayClVl		:= CtbSayApro("CTH")
LOCAL cString		:= "CTH"
Local lAtSlComp	:= Iif(GETMV("MV_SLDCOMP") == "S",.T.,.F.)
Local cMensagem	:= ""
Local cTitulo 		:= OemToAnsi(STR0003)+Upper(Alltrim(cSayClVl))+" / "+ Upper(Alltrim(cSayItem)) 	//"Comparativo de"
Private aoTotCal, aoTotImp, _NORMAL, _CLVL
Private aoTotGerCal, aoTotGerImp
Private NomeProg := FunName()

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra tela de aviso - processar exclusivo					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMensagem := OemToAnsi(STR0021)+chr(13)  		//"Caso nao atualize os saldos compostos na"
cMensagem += OemToAnsi(STR0022)+chr(13)  		//"emissao dos relatorios(MV_SLDCOMP ='N'),"
cMensagem += OemToAnsi(STR0023)+chr(13)  		//"rodar a rotina de atualizacao de saldos "

IF !lAtSlComp
	IF !MsgYesNo(cMensagem,OemToAnsi(STR0009))	//"ATEN€O"
		Return
	Endif
EndIF

Pergunte("CTR310",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					       ³
//³ mv_par01				// Data Inicial              	       ³
//³ mv_par02				// Data Final                          ³
//³ mv_par03				// Cl.Valor Inicial     		       ³
//³ mv_par04				// Cl.Valor Final				   ³
//³ mv_par05				// Item Inicial                        ³
//³ mv_par06				// Item Final   					   ³
//³ mv_par07				// Imprime Itens:Sintet/Analit/Ambas   ³
//³ mv_par08				// Set Of Books				    	   ³
//³ mv_par09				// Saldos Zerados?			     	   ³
//³ mv_par10				// Moeda?          			     	   ³
//³ mv_par11				// Pagina Inicial  		     		   ³
//³ mv_par12				// Saldos? Reais / Orcados/Gerenciais  ³
//³ mv_par13				// Imprimir ate o Segmento?			   ³
//³ mv_par14				// Filtra Segmento?					   ³
//³ mv_par15				// Conteudo Inicial Segmento?		   ³
//³ mv_par16				// Conteudo Final Segmento?		       ³
//³ mv_par17				// Conteudo Contido em?				   ³
//³ mv_par18				// Pula Pagina                         ³
//³ mv_par19				// Imprime Cod. Cl.Vlr ? Normal/Red.   ³
//³ mv_par20				// Imprime Cod. Item? Normal/Reduzido  ³
//³ mv_par21				// Salta linha sintetica?              ³
//³ mv_par22 				// Imprime Valor 0.00?                 ³
//³ mv_par23 				// Divide por?                         ³
//³ mv_par24				// Posicao Ant. L/P? Sim / Nao         ³
//³ mv_par25				// Data Lucros/Perdas?                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := ReportDef( cSayItem, cSayClVl, cString, cTitulo)

If !Empty(oReport:uParam)
	Pergunte(oReport:uParam,.F.)
EndIf	

oReport:PrintDialog()

RestArea(aArea)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR310R4 ºAutor  ³Paulo Carnelossi    º Data ³  06/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Construcao Release 4                                       º±±
±±º          ³ Definicao das colunas do relatorio                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef( cSayItem, cSayClVl, cString, cTitulo)

Local cPerg			:= "CTR310"
Local cDesc1 		:= OemToAnsi(STR0001)			//"Este programa ira imprimir o Balancete Comparativo "
Local cDesc2 		:= Upper(Alltrim(cSayClVl)) +" / "+ Upper(Alltrim(cSayItem))
Local cDesc3 		:= OemToansi(STR0002)  //"de acordo com os parametros solicitados pelo Usuario"
Local oReport
Local oItemCtb
Local oBreak
Local aOrdem := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oReport := TReport():New("CTBR310",cTitulo, cPerg, ;
			{|oReport| If(!ct040Valid(mv_par08), oReport:CancelPrint(), ReportPrint(oReport, cSayItem, cSayClVl, cString, cTitulo))},;
			cDesc1+CRLF+cDesc2+CRLF+cDesc3 )

oReport:SetLandScape()
oReport:SetTotalInLine(.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//adiciona ordens do relatorio

oClValor := TRSection():New(oReport, cSayClVl, {"CTH"}, aOrdem /*{}*/, .F., .F.)

TRCell():New(oClValor,	"CTH_CLVL"	,"CTH",STR0024/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"CODIGO"
TRCell():New(oClValor,	"CTH_DESC01","CTH",STR0025/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"DESCRICAO"

oClValor:SetLineStyle()

oItemCtb := TRSection():New(oClValor, cSayItem,, aOrdem /*{}*/, .F., .F.)

TRCell():New(oItemCtb,	"CTD_ITEM"	,"CTD",STR0024/*Titulo*/,/*Picture*/,20/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oItemCtb,	"CTD_DESC01","CTD",STR0025/*Titulo*/,/*Picture*/,25/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oItemCtb,	"VALOR_COL01",""	,STR0026+" 01"/*Titulo*/,/*Picture*/,17/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/) //"MOV. PERIODO"
TRCell():New(oItemCtb,	"VALOR_COL02",""	,STR0026+" 02"/*Titulo*/,/*Picture*/,17/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/) //"MOV. PERIODO"
TRCell():New(oItemCtb,	"VALOR_COL03",""	,STR0026+" 03"/*Titulo*/,/*Picture*/,17/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/) //"MOV. PERIODO"
TRCell():New(oItemCtb,	"VALOR_COL04",""	,STR0026+" 04"/*Titulo*/,/*Picture*/,17/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/) //"MOV. PERIODO"
TRCell():New(oItemCtb,	"VALOR_COL05",""	,STR0026+" 05"/*Titulo*/,/*Picture*/,17/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/) //"MOV. PERIODO"
TRCell():New(oItemCtb,	"VALOR_COL06",""	,STR0026+" 06"/*Titulo*/,/*Picture*/,17/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/) //"MOV. PERIODO"
TRCell():New(oItemCtb,	"VALOR_TOTAL",""	,STR0027/*Titulo*/,/*Picture*/,17/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"TOTAL GERAL"

oItemCtb:SetHeaderPage()
oItemCtb:Cell("CTD_DESC01"):SetLineBreak()

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor ³Paulo Carnelossi   º Data ³  06/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Construcao Release 4                                       º±±
±±º          ³ Funcao de impressao do relatorio acionado pela execucao    º±±
±±º          ³ do botao <OK> da PrintDialog()                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport, cSayItem, cSayClVl, cString, cTitulo)

Local oClValor 	:= oReport:Section(1)
Local oItemCtb 	:= oReport:Section(1):Section(1)
Local nX
Local aSetOfBook
Local aCtbMoeda	:= {}
Local nDivide		:= 1
Local aColunas		:= {}
Local CbTxt			:= Space(10)
Local CbCont		:= 0
Local limite		:= 220
Local cabec1  		:= ""
Local cabec2		:= ""
Local cPicture
Local cDescMoeda
Local cCodMasc
Local cMascItem	:= ""
Local cMascClVl	:= ""           
Local cSepara1		:= ""
Local cSepara2		:= ""
Local cGrupo		:= ""
Local lFirstPage	:= .T.
Local nDecimais
Local cClVlAnt		:= ""
Local cCVResAnt	:= ""
Local nTamConta	:= Len(CriaVar("CT1_CONTA"))
Local cCtaIni		:= Space(nTamConta)
Local cCtaFim		:= Repl('Z',nTamConta)            
Local nDigitAte	:= 0
Local cSegAte   	:= mv_par13
Local cArqTmp   	:= ""
Local lPula			:= Iif(mv_par21==1,.T.,.F.) 
Local lPrintZero	:= Iif(mv_par22==1,.T.,.F.)
Local lImpAntLP	:= Iif(mv_par24 == 1,.T.,.F.)
Local lVlrZerado	:= Iif(mv_par09==1,.T.,.F.)
Local dDataLP  	:= mv_par25
Local aMeses		:= {}          
Local dDataFim 	:= mv_par02
Local lJaPulou		:= .F.
Local nMeses		:= 1
Local aTotCol		:= {0,0,0,0,0,0}
Local aTotClVl		:= {0,0,0,0,0,0}	
Local nTotLinha	:= 0
Local nCont			:= 0
Local lImpSint 	:= If(mv_par07==2,.F.,.T.)
Local nVezes		:= 0
Local nDigitos 	:= 0
Local nPos 			:= 0
Local cTipoLanc   //na quebra de sintetica pular uma linha

//montar filtro para impressao da linha
Local bLineCondition := {|| R310FiltroLinha(lVlrZerado, cSegAte, nDigitAte, nPos, nDigitos) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSetOfBook := CTBSetOf(mv_par08)

If mv_par23 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par23 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par23 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	

aCtbMoeda  	:= CtbMoeda(mv_par10,nDivide)
If Empty(aCtbMoeda[1])                        
	Help(" ",1,"NOMOEDA")
	oReport:CancelPrint()
	Return
Endif

cDescMoeda 	:= aCtbMoeda[2]
nDecimais 	:= DecimalCTB(aSetOfBook,mv_par10)

aPeriodos := ctbPeriodos(mv_par10, mv_par01, mv_par02, .T., .F.)

For nCont := 1 to len(aPeriodos)       
	//Se a Data do periodo eh maior ou igual a data inicial solicitada no relatorio.
	If aPeriodos[nCont][1] >= mv_par01 .And. aPeriodos[nCont][2] <= mv_par02 
		If nMeses <= 6
			AADD(aMeses,{StrZero(nMeses,2),aPeriodos[nCont][1],aPeriodos[nCont][2]})	
		EndIf
		nMeses += 1           					
	EndIf
Next                                                                   

//Se o periodo solicitado for maior que 6 meses, eh exibido uma mensagem que sera im-
//presso somente de 6 meses
If nMeses > 7                  
	cMensagem := OemToAnsi(STR0019)+OemToAnsi(STR0020)			
	MsgAlert(cMensagem)
EndIf                                                      

// Mascara do Item Contabil
If Empty(aSetOfBook[7])
	cMascItem := ""
Else
	cMascItem := RetMasCtb(aSetOfBook[7],@cSepara1)
EndIf

//Mascara da Classe de Valor
If !Empty(aSetOfBook[8])
	cMascClVl:= RetMasCtb(aSetOfBook[8],@cSepara2)
EndIf

cPicture 		:= aSetOfBook[4]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega titulo do relatorio: Analitico / Sintetico			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF mv_par07 == 1
	cTitulo	:=	OemToAnsi(STR0006) + Upper(Alltrim(cSayClVl)) + " / "+ Upper(Alltrim(cSayItem))	//"COMPARATIVO SINTETICO DE  "
ElseIf mv_par07 == 2
	cTitulo	:=	OemToAnsi(STR0005)+ Upper(Alltrim(cSayClVl)) + " / "+Upper(Alltrim(cSayItem)) 		//"COMPARATIVO ANALITICO DE  "
ElseIf mv_par07 == 3
	cTitulo	:=	OemToAnsi(STR0007) + Upper(Alltrim(cSayClVl)) + " / "+ Upper(Alltrim(cSayItem))	//"COMPARATIVO DE  "
EndIf

cTitulo += 	OemToAnsi(STR0008) + DTOC(mv_par01) + OemToAnsi(STR0009) + Dtoc(mv_par02) + ;
				OemToAnsi(STR0010) + cDescMoeda

If mv_par12 > "1"			
	cTitulo += " (" + Tabela("SL", mv_par12, .F.) + ")"
Endif

oReport:SetTitle(cTitulo)
oReport:SetPageNumber(mv_par11)
oReport:SetCustomText( {|| CtCGCCabTR(,,,,,dDataFim,oReport:Title(),,,,,oReport) } )

For nCont := 1 to Len(aMeses)
    oItemCtb:Cell("VALOR_COL"+StrZero(nCont,2)):SetTitle(oItemCtb:Cell("VALOR_COL"+StrZero(nCont,2)):Title()+CRLF+DTOC(aMeses[nCont][2])+"-"+DTOC(aMeses[nCont][3])) 
Next

// Verifica Se existe filtragem Ate o Segmento
If !Empty(cSegAte)
	nDigitAte := CtbRelDig(cSegAte,cMascItem) 	
EndIf		

//// VALIDA FILTRAGEM DE SEGMENTOS
If !Empty(mv_par14)			//// FILTRA O SEGMENTO Nº
	If Empty(mv_par08)		//// VALIDA SE O CÓDIGO DE CONFIGURAÇÃO DE LIVROS ESTÁ CONFIGURADO
		HELP("",1,"CTN_CODIGO")
		oReport:CancelPrint()
		Return
	Else
		If !Empty(aSetOfBook[5])
			MsgInfo("O plano gerencial ainda não está disponível para este relatório."+CHR(10)+"Altere a configuração de livros...","Config. de Livros...")
			oReport:CancelPrint()
			Return
		Endif
	Endif
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+aSetOfBook[7])
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == aSetOfBook[7]
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == STRZERO(val(mv_par14),2)
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)
				Exit
			EndIf
			dbSkip()
		EndDo
	Else
		HELP("",1,"CTM_CODIGO")
		oReport:CancelPrint()
		Return
	EndIf
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
				CTGerComp(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
				mv_par01,mv_par02,"CTX","",,,,,mv_par05,mv_par06,mv_par03,mv_par04,mv_par10,;
				mv_par12,aSetOfBook,mv_par14,mv_par15,mv_par16,mv_par17,;
				.F.,.F.,,"CTH",lImpAntLP,dDataLP,nDivide,"M",.F.,,.T.,aMeses,lVlrZerado,,,lImpSint,cString,oClValor:GetAdvplExp()/*aReturn[7]*/)},;
				OemToAnsi(OemToAnsi(STR0013)),;  //"Criando Arquivo Tempor rio..."
				OemToAnsi(STR0003)+Upper(Alltrim(cSayClVl)) +" / " +  Upper(Alltrim(cSayItem)) )     //"Balancete Verificacao CL.VALOR /ITEM				

If Select("cArqTmp") == 0
	oReport:CancelPrint()
	Return
EndIf							
							
dbSelectArea("cArqTmp")
dbSetOrder(1)
dbGoTop()

//Se tiver parametrizado com Plano Gerencial, exibe a mensagem que o Plano Gerencial 
//nao esta disponivel e sai da rotina.
If RecCount() == 0 .And. !Empty(aSetOfBook[5])                                       
	dbCloseArea()
	FErase(cArqTmp+GetDBExtension())
	FErase("cArqInd"+OrdBagExt())
	oReport:CancelPrint()
	Return
Endif

dbSelectArea("cArqTmp")
dbSetOrder(1)
dbGoTop()

TRPosition():New( oClValor, "CTH", 1, {|| xFilial("CTH") + cArqTmp->CLVL  })
TRPosition():New( oClValor, "CTD", 1, {|| xFilial("CTD") + cArqTmp->ITEM  })

If mv_par19 == 2 	//Se Imprime Cod Reduzido da Cl.Valor
	oClValor:Cell("CTH_CLVL"):SetBlock({||EntidadeCTB(cArqTmp->CLVLRES,,,20,.F.,cMascClVl,cSepara2,/*cAlias*/,/*nOrder*/,.F./*lGraf*/,/*oPrint*/,.F./*lSay*/)})
Else //Se Imprime Cod. Normal da Cl.Valor
	oClValor:Cell("CTH_CLVL"):SetBlock({||EntidadeCTB(cArqTmp->CLVL,,,20,.F.,cMascClVl,cSepara2,/*cAlias*/,/*nOrder*/,.F./*lGraf*/,/*oPrint*/,.F./*lSay*/)})
Endif          
oClValor:Cell("CTH_DESC01"):SetBlock({|| cArqTMP->DESCCLVL})

If mv_par20 == 1       //Codigo Normal Item
	If TIPOITEM == '1'
		oItemCtb:Cell("CTD_ITEM"):SetBlock({|| EntidadeCTB(cArqTmp->ITEM,,,20,.F.,cMascItem,cSepara1,/*cAlias*/,/*nOrder*/,.F./*lGraf*/,/*oPrint*/,.F./*lSay*/)})
	Else //desloca 2 posicoes                                                                        
		oItemCtb:Cell("CTD_ITEM"):SetBlock({|| Space(2)+EntidadeCTB(cArqTmp->ITEM,,,20,.F.,cMascItem,cSepara1,/*cAlias*/,/*nOrder*/,.F./*lGraf*/,/*oPrint*/,.F./*lSay*/)})
	EndIf
Else //Codigo Reduzido
	If 	TIPOITEM == '1'
		oItemCtb:Cell("CTD_ITEM"):SetBlock({|| EntidadeCTB(cArqTmp->ITEMRES,,,20,.F.,cMascItem,cSepara1,/*cAlias*/,/*nOrder*/,.F./*lGraf*/,/*oPrint*/,.F./*lSay*/)})
	Else //desloca 2 posicoes
		oItemCtb:Cell("CTD_ITEM"):SetBlock({|| Space(2)+EntidadeCTB(cArqTmp->ITEMRES,,,20,.F.,cMascItem,cSepara1,/*cAlias*/,/*nOrder*/,.F./*lGraf*/,/*oPrint*/,.F./*lSay*/)})
	EndIf		
Endif

oItemCtb:Cell("CTD_DESC01"):SetBlock({|| Substr(cArqTmp->DESCITEM,1,31)})
oItemCtb:Cell("VALOR_COL01"):SetBlock({|| ValorCTB(cArqTmp->COLUNA1,,,17,nDecimais,CtbSinalMov(),cPicture, cArqTmp->NORMAL, , , , , ,lPrintZero,.F./*lSay*/) } )
oItemCtb:Cell("VALOR_COL02"):SetBlock({|| ValorCTB(cArqTmp->COLUNA2,,,17,nDecimais,CtbSinalMov(),cPicture, cArqTmp->NORMAL, , , , , ,lPrintZero,.F./*lSay*/) } )
oItemCtb:Cell("VALOR_COL03"):SetBlock({|| ValorCTB(cArqTmp->COLUNA3,,,17,nDecimais,CtbSinalMov(),cPicture, cArqTmp->NORMAL, , , , , ,lPrintZero,.F./*lSay*/) } )
oItemCtb:Cell("VALOR_COL04"):SetBlock({|| ValorCTB(cArqTmp->COLUNA4,,,17,nDecimais,CtbSinalMov(),cPicture, cArqTmp->NORMAL, , , , , ,lPrintZero,.F./*lSay*/) } )
oItemCtb:Cell("VALOR_COL05"):SetBlock({|| ValorCTB(cArqTmp->COLUNA5,,,17,nDecimais,CtbSinalMov(),cPicture, cArqTmp->NORMAL, , , , , ,lPrintZero,.F./*lSay*/) } )
oItemCtb:Cell("VALOR_COL06"):SetBlock({|| ValorCTB(cArqTmp->COLUNA6,,,17,nDecimais,CtbSinalMov(),cPicture, cArqTmp->NORMAL, , , , , ,lPrintZero,.F./*lSay*/) } )
oItemCtb:Cell("VALOR_TOTAL"):SetBlock({|| ValorCTB(cArqTmp->(COLUNA1+COLUNA2+COLUNA3+COLUNA4+COLUNA5+COLUNA6),,,17,nDecimais,CtbSinalMov(),cPicture, cArqTmp->NORMAL, , , , , ,lPrintZero,.F./*lSay*/) } )

//criacao da quebra para imprimir apos finish da secao
oBreak:= TRBreak():New(oReport, {|| _CLVL }, {||STR0018+ Upper(cSayClVl)+ " : "+cClVlAnt} )//"T O T A I S  D O  "

If mv_par18 == 2			
	oBreak:SetPageBreak(.F.)
Else
	oBreak:SetPageBreak(.T.)
EndIf

oBreak1:= TRBreak():New(oReport, {|| .T. }, STR0017 )  //"T O T A I S  D O  P E R I O D O: "

//criacao dos totalizadores 
aoTotCal := {}
aoTotImp := {}
aoTotGerCal := {0,0,0,0,0,0,0}
aoTotGerImp := {}

For nX := 1 TO 6
	aAdd(aoTotCal, TRFunction():New(oItemCtb:Cell("VALOR_COL"+StrZero(nX,2)),STR0028+" "+StrZero(nX,2)	,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/))  //"TOTAL DA COLUNA"
	aoTotCal[Len(aoTotCal)]:Disable()
	aAdd(aoTotImp, TRFunction():New(oItemCtb:Cell("VALOR_COL"+StrZero(nX,2)),STR0028+" "+StrZero(nX,2)	,"ONPRINT",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/))  //"TOTAL DA COLUNA"
	aAdd(aoTotGerImp, TRFunction():New(oItemCtb:Cell("VALOR_COL"+StrZero(nX,2)),STR0028+" "+StrZero(nX,2)	,"ONPRINT",oBreak1,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/))  //"TOTAL DA COLUNA"
	aoTotGerImp[Len(aoTotGerImp)]:Disable()

Next
aAdd(aoTotCal, TRFunction():New(oItemCtb:Cell("VALOR_TOTAL"),STR0028+" "+StrZero(nX,2)	,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/))  //"TOTAL DA COLUNA"
aoTotCal[Len(aoTotCal)]:Disable()
aAdd(aoTotImp, TRFunction():New(oItemCtb:Cell("VALOR_TOTAL"),STR0028+" "+StrZero(nX,2)	,"ONPRINT",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/))  //"TOTAL DA COLUNA"
aAdd(aoTotGerImp, TRFunction():New(oItemCtb:Cell("VALOR_TOTAL"),STR0028+" "+StrZero(nX,2)	,"ONPRINT",oBreak1,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/))  //"TOTAL DA COLUNA"
aoTotGerImp[Len(aoTotGerImp)]:Disable()

//setar as formulas para trfunction
aoTotCal[01]:SetFormula({||R310RetVlrCol(01)})
aoTotCal[02]:SetFormula({||R310RetVlrCol(02)})
aoTotCal[03]:SetFormula({||R310RetVlrCol(03)})
aoTotCal[04]:SetFormula({||R310RetVlrCol(04)})
aoTotCal[05]:SetFormula({||R310RetVlrCol(05)})
aoTotCal[06]:SetFormula({||R310RetVlrCol(06)})
aoTotCal[07]:SetFormula({||R310RetVlrCol(01)+R310RetVlrCol(02)+R310RetVlrCol(03)+R310RetVlrCol(04)+R310RetVlrCol(05)+R310RetVlrCol(06)})

aoTotImp[01]:SetFormula({||aoTotGerCal[01] += aoTotCal[01]:GetValue() ,ValorCTB(aoTotCal[01]:GetValue(),,,17,nDecimais,.F.,cPicture,_NORMAL, , , , , ,lPrintZero,.F./*lSay*/)})
aoTotImp[02]:SetFormula({||aoTotGerCal[02] += aoTotCal[02]:GetValue() ,ValorCTB(aoTotCal[02]:GetValue(),,,17,nDecimais,.F.,cPicture,_NORMAL, , , , , ,lPrintZero,.F./*lSay*/)})
aoTotImp[03]:SetFormula({||aoTotGerCal[03] += aoTotCal[03]:GetValue() ,ValorCTB(aoTotCal[03]:GetValue(),,,17,nDecimais,.F.,cPicture,_NORMAL, , , , , ,lPrintZero,.F./*lSay*/)})
aoTotImp[04]:SetFormula({||aoTotGerCal[04] += aoTotCal[04]:GetValue() ,ValorCTB(aoTotCal[04]:GetValue(),,,17,nDecimais,.F.,cPicture,_NORMAL, , , , , ,lPrintZero,.F./*lSay*/)})
aoTotImp[05]:SetFormula({||aoTotGerCal[05] += aoTotCal[05]:GetValue() ,ValorCTB(aoTotCal[05]:GetValue(),,,17,nDecimais,.F.,cPicture,_NORMAL, , , , , ,lPrintZero,.F./*lSay*/)})
aoTotImp[06]:SetFormula({||aoTotGerCal[06] += aoTotCal[06]:GetValue() ,ValorCTB(aoTotCal[06]:GetValue(),,,17,nDecimais,.F.,cPicture,_NORMAL, , , , , ,lPrintZero,.F./*lSay*/)})
aoTotImp[07]:SetFormula({||aoTotGerCal[07] += aoTotCal[07]:GetValue() ,ValorCTB(aoTotCal[07]:GetValue(),,,17,nDecimais,.F.,cPicture,_NORMAL, , , , , ,lPrintZero,.F./*lSay*/)})

aoTotGerImp[01]:SetFormula({||ValorCTB(aoTotGerCal[01] ,,,17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero,.F./*lSay*/)})
aoTotGerImp[02]:SetFormula({||ValorCTB(aoTotGerCal[02] ,,,17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero,.F./*lSay*/)})
aoTotGerImp[03]:SetFormula({||ValorCTB(aoTotGerCal[03] ,,,17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero,.F./*lSay*/)})
aoTotGerImp[04]:SetFormula({||ValorCTB(aoTotGerCal[04] ,,,17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero,.F./*lSay*/)})
aoTotGerImp[05]:SetFormula({||ValorCTB(aoTotGerCal[05] ,,,17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero,.F./*lSay*/)})
aoTotGerImp[06]:SetFormula({||ValorCTB(aoTotGerCal[06] ,,,17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero,.F./*lSay*/)})
aoTotGerImp[07]:SetFormula({||ValorCTB(aoTotGerCal[07] ,,,17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero,.F./*lSay*/)})


oItemCtb:OnPrintLine({||(If( (mv_par21==1)/*lPula*/.And. (cTipoLanc=="1".Or. (cArqTmp->TIPOITEM == "1" .And. cTipoLanc == "2")), oReport:SkipLine(),NIL), cTipoLanc := cArqTmp->TIPOITEM) })

oReport:SetMeter(RecCount())

oClValor:Init()

_CLVL := cArqTmp->CLVL 
_NORMAL := cArqTmp->NORMAL

While !Eof()

	cClVlAnt		:= cArqTmp->CLVL

	If oReport:Cancel()
		Exit
	EndIF

	oReport:IncMeter()

	If Eval(bLineCondition)

		oClValor:PrintLine()
		oReport:FatLine()
		oReport:SkipLine()
	
		oItemCtb:Init()
		
		While ! Eof() .And. cArqTmp->CLVL == cClVlAnt
		
			oItemCtb:PrintLine()
	
		    dbSelectArea("cArqTmp")
			dbSkip()
		
		EndDo

		oItemCtb:Finish()
		

    Else

	    dbSelectArea("cArqTmp")
		dbSkip()
    
	EndIf
	
	_NORMAL := cArqTmp->NORMAL
	_CLVL   := cArqTmp->CLVL
	
EndDO
oClValor:Finish()

For nX := 1 TO 7
	aoTotGerImp[nX]:Enable()
Next

dbSelectArea("cArqTmp")
dbClearFilter()
dbCloseArea()
Ferase(cArqTmp+GetDBExtension())
Ferase("cArqInd"+OrdBagExt())
dbselectArea("CT2")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³R310FiltroLinha ºAutor³Paulo Carnelossi  º Data ³ 06/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Construcao Release 4                                       º±±
±±º          ³ Filtro da Linha a ser impressa                             º±±
±±º          ³ Retorno : .F. - nao imprime    .T. - imprime linha         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R310FiltroLinha(lVlrZerado, cSegAte, nDigitAte, nPos, nDigitos)
Local lRet := .T.

If lRet
	If mv_par07 == 1					// So imprime Sinteticas
		If cArqTmp->TIPOITEM == "2"
			lRet := .F.
		EndIf
	ElseIf mv_par07 == 2				// So imprime Analiticas
		If cArqTmp->TIPOITEM == "1"
			lRet := .F.
		EndIf
	EndIf
EndIf

If lRet	
	If lVlrZerado	.And. cArqTmp->(Abs(COLUNA1)+Abs(COLUNA2)+Abs(COLUNA3)+Abs(COLUNA4)+Abs(COLUNA5)+Abs(COLUNA6)) == 0	    
		If CtbExDtFim("CTH")  
			dbSelectArea("CTH")
			dbSetOrder(1)
			If MsSeek(xFilial()+ cArqTmp->CLVL)			
				If !CtbVlDtFim("CTH",mv_par01) 
					lRet := .F.
				EndIf			
			EndIf
		EndIf			
	EndIf			
EndIf

If lRet			
	If CtbExDtFim("CTD")
		dbSelectArea("CTD")
		dbSetOrder(1)
		If MsSeek(xFilial()+ cArqTmp->ITEM)					
			If !CtbVlDtFim("CTD",mv_par01) 
				lRet := .F.
			EndIf						
		EndIf
	EndIf
EndIf

If lRet		
	//Filtragem ate o Segmento ( antigo nivel do SIGACON)		
	If !Empty(cSegAte)
		If Len(Alltrim(cArqTmp->ITEM)) > nDigitAte
			lRet := .F.
		Endif
	EndIf
EndIf

/*If lRet	
	//Caso faca filtragem por segmento de item,verifico se esta dentro 
	//da solicitacao feita pelo usuario. 
	If !Empty(mv_par14)
		If Empty(mv_par15) .And. Empty(mv_par16) .And. !Empty(mv_par17)
			If  !(Substr(cArqTMP->ITEM,nPos,nDigitos) $ (mv_par17) ) 
				lRet := .F.
			EndIf	
		Else
			If Substr(cArqTMP->ITEM,nPos,nDigitos) < Alltrim(mv_par15) .Or. Substr(cArqTMP->ITEM,nPos,nDigitos) > Alltrim(mv_par16)
				lRet := .F.
			EndIf	
		Endif
	EndIf	                                      
EndIf*/	                                      
	
dbSelectArea("cArqTmp")

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³R310RetVlrCol ºAutor ³Paulo Carnelossi   º Data ³ 06/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Construcao Release 4                                       º±±
±±º          ³ Retorna o valor da coluna para trfunction                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function R310RetVlrCol(nColuna)
Local cCampo 	:= "COLUNA"+If(nColuna<10, Str(nColuna,1), StrZero(nColuna,2))
Local nRetorno 	:= 0
Local nPosCpo  	:= cArqTmp->(FieldPos(cCampo))

If nPosCpo > 0
	If mv_par07 == 1					// So imprime Sinteticas - Soma Sinteticas
		If cArqTmp->TIPOITEM == "1"
			If cArqTmp->NIVEL1
				nRetorno := cArqTmp->(FieldGet(nPosCpo))
			EndIf
		EndIf
	Else								// Soma Analiticas
		If Empty(mv_par13)				//Se nao tiver filtragem ate o nivel
			If cArqTmp->TIPOITEM == "2"
				nRetorno := cArqTmp->(FieldGet(nPosCpo))
			EndIf
		Else							//Se tiver filtragem, somo somente as sinteticas
			If cArqTmp->TIPOITEM == "1"
				If cArqTmp->NIVEL1
					nRetorno := cArqTmp->(FieldGet(nPosCpo))
				EndIf
			EndIf
	   	Endif
	EndIf                     
EndIf                     
	
Return(nRetorno)

//----------------------------------RELEASE 3----------------------------------------//

#DEFINE 	COL_SEPARA1			1
#DEFINE 	COL_ITEM  			2
#DEFINE 	COL_SEPARA2			3
#DEFINE 	COL_DESCRICAO		4
#DEFINE 	COL_SEPARA3			5
#DEFINE 	COL_COLUNA1      	6
#DEFINE 	COL_SEPARA4			7
#DEFINE 	COL_COLUNA2      	8
#DEFINE 	COL_SEPARA5			9
#DEFINE 	COL_COLUNA3      	10
#DEFINE 	COL_SEPARA6			11
#DEFINE 	COL_COLUNA4   		12
#DEFINE 	COL_SEPARA7			13
#DEFINE 	COL_COLUNA5   		14
#DEFINE 	COL_SEPARA8			15
#DEFINE 	COL_COLUNA6   		16
#DEFINE 	COL_SEPARA9			17
#DEFINE 	COL_TOTAL  			18
#DEFINE 	COL_SEPARA10		19

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Ctbr310R3³ Autor ³ Simone Mie Sato   	³ Data ³ 09.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Balancete Comparativo de Cl.Vlr  x Item s/ 6 meses. 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ctbr310R3      											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       							  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 		 ³ SIGACTB      							  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum									  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctbr310R3()

Local aSetOfBook
Local aCtbMoeda		:= {}
Local cSayItem		:= CtbSayApro("CTD")
Local cSayClVl		:= CtbSayApro("CTH")
Local cDesc1 		:= OemToAnsi(STR0001)			//"Este programa ira imprimir o Balancete Comparativo "
Local cDesc2 		:= Upper(Alltrim(cSayClVl)) +" / "+ Upper(Alltrim(cSayItem))
Local cDesc3 		:= OemToansi(STR0002)  //"de acordo com os parametros solicitados pelo Usuario"
LOCAL wnrel
LOCAL cString		:= "CTH"
Local titulo 		:= OemToAnsi(STR0003)+Upper(Alltrim(cSayClVl))+" / "+ Upper(Alltrim(cSayItem)) 	//"Comparativo de"
Local lRet			:= .T.    
Local cMensagem		:= ""
Local lAtSlComp		:= Iif(GETMV("MV_SLDCOMP") == "S",.T.,.F.)
Local nDivide		:= 1

PRIVATE nLastKey 	:= 0
PRIVATE cPerg	 	:= "CTR310"
PRIVATE aReturn 	:= { OemToAnsi(STR0015), 1,OemToAnsi(STR0016), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE aLinha		:= {}
PRIVATE nomeProg  	:= "CTBR310"
PRIVATE Tamanho		:="G"

li 		:= 80
m_pag		:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra tela de aviso - processar exclusivo					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMensagem := OemToAnsi(STR0021)+chr(13)  		//"Caso nao atualize os saldos compostos na"
cMensagem += OemToAnsi(STR0022)+chr(13)  		//"emissao dos relatorios(MV_SLDCOMP ='N'),"
cMensagem += OemToAnsi(STR0023)+chr(13)  		//"rodar a rotina de atualizacao de saldos "

IF !lAtSlComp
	IF !MsgYesNo(cMensagem,OemToAnsi(STR0009))	//"ATEN€O"
		Return
	Endif
EndIF

Pergunte("CTR310",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros					       ³
//³ mv_par01				// Data Inicial              	       ³
//³ mv_par02				// Data Final                          ³
//³ mv_par03				// Cl.Valor Inicial     		       ³
//³ mv_par04				// Cl.Valor Final				   ³
//³ mv_par05				// Item Inicial                        ³
//³ mv_par06				// Item Final   					   ³
//³ mv_par07				// Imprime Itens:Sintet/Analit/Ambas   ³
//³ mv_par08				// Set Of Books				    	   ³
//³ mv_par09				// Saldos Zerados?			     	   ³
//³ mv_par10				// Moeda?          			     	   ³
//³ mv_par11				// Pagina Inicial  		     		   ³
//³ mv_par12				// Saldos? Reais / Orcados/Gerenciais  ³
//³ mv_par13				// Imprimir ate o Segmento?			   ³
//³ mv_par14				// Filtra Segmento?					   ³
//³ mv_par15				// Conteudo Inicial Segmento?		   ³
//³ mv_par16				// Conteudo Final Segmento?		       ³
//³ mv_par17				// Conteudo Contido em?				   ³
//³ mv_par18				// Pula Pagina                         ³
//³ mv_par19				// Imprime Cod. Cl.Vlr ? Normal/Red.   ³
//³ mv_par20				// Imprime Cod. Item? Normal/Reduzido  ³
//³ mv_par21				// Salta linha sintetica?              ³
//³ mv_par22 				// Imprime Valor 0.00?                 ³
//³ mv_par23 				// Divide por?                         ³
//³ mv_par24				// Posicao Ant. L/P? Sim / Nao         ³
//³ mv_par25				// Data Lucros/Perdas?                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel	:= "CTBR310"            //Nome Default do relatorio em Disco
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books + Plano Gerencial (Se usar Plano³
//³ Gerencial -> montagem especifica para impressao)				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ct040Valid(mv_par08)
	lRet := .F.
Else
   aSetOfBook := CTBSetOf(mv_par08)
Endif

If mv_par23 == 2			// Divide por cem
	nDivide := 100
ElseIf mv_par23 == 3		// Divide por mil
	nDivide := 1000
ElseIf mv_par23 == 4		// Divide por milhao
	nDivide := 1000000
EndIf	

If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par10,nDivide)
	If Empty(aCtbMoeda[1])                        
      Help(" ",1,"NOMOEDA")
      lRet := .F.
   Endif
Endif

If !lRet
	dbClearFilter()
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

RptStatus({|lEnd| CTR310Imp(@lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,cSayItem,cSayClVl,nDivide)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTR310IMP ³ Autor ³ Simone Mie Sato       ³ Data ³ 09.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime relatorio -> Balancete Cl.valor / Item             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTR27OImp(lEnd,wnRel,cString,aSetOfBook,aCtbMoeda,cSayItem,³±±
±±³          ³ cSayClVl)												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd 		= Acao do CodeBlock                           ³±±
±±³			 ³ WnRel 		= Titulo do Relatorio				          ³±±
±±³			 ³ cString		= Mensagem						              ³±±
±±³			 ³ aSetOfBook 	= Registro de Config. Livros   		          ³±±
±±³			 ³ aCtbMoeda	= Registro ref. a moeda escolhida             ³±±
±±³			 ³ cSayItem		= Descric.Item Contab.utilizado pelo uuario.  ³±±
±±³			 ³ cSayClVl		= Descric.Cl.Vlr. utilizado pelo usuario. 	  ³±±
±±³			 ³ nDivide		= Fator de div.dos valores a serem impressos. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR310Imp(lEnd,WnRel,cString,aSetOfBook,aCtbMoeda,cSayItem,cSayClVl,nDivide)

Local aColunas		:= {}
Local CbTxt			:= Space(10)
Local CbCont		:= 0
Local limite		:= 220
Local cabec1  		:= ""
Local cabec2		:= ""
Local cPicture
Local cDescMoeda
Local cCodMasc
Local cMascItem		:= ""
Local cMascClVl		:= ""           
Local cSepara1		:= ""
Local cSepara2		:= ""
Local cGrupo		:= ""
Local lFirstPage	:= .T.
Local nDecimais
Local cClVlAnt		:= ""
Local cCVResAnt		:= ""
Local l132			:= .T.
Local nTamConta		:= Len(CriaVar("CT1_CONTA"))
Local cCtaIni		:= Space(nTamConta)
Local cCtaFim		:= Repl('Z',nTamConta)            
Local nDigitAte	:= 0
Local cSegAte   := mv_par13
Local cArqTmp   := ""
Local lPula			:= Iif(mv_par21==1,.T.,.F.) 
Local lPrintZero	:= Iif(mv_par22==1,.T.,.F.)
Local lImpAntLP		:= Iif(mv_par24 == 1,.T.,.F.)
Local lVlrZerado	:= Iif(mv_par09==1,.T.,.F.)
Local dDataLP  		:= mv_par25
Local aMeses		:= {}          
Local dDataFim 		:= mv_par02
Local lJaPulou		:= .F.
Local nMeses		:= 1
Local aTotCol		:= {0,0,0,0,0,0}
Local aTotClVl		:= {0,0,0,0,0,0}	
Local nTotLinha		:= 0
Local nCont			:= 0
Local lImpSint := If(mv_par07==2,.F.,.T.)
Local nVezes		:= 0
Local nDigitos := 0
Local nPos := 0

cDescMoeda 	:= aCtbMoeda[2]
nDecimais 	:= DecimalCTB(aSetOfBook,mv_par10)

aPeriodos := ctbPeriodos(mv_par10, mv_par01, mv_par02, .T., .F.)

For nCont := 1 to len(aPeriodos)       
	//Se a Data do periodo eh maior ou igual a data inicial solicitada no relatorio.
	If aPeriodos[nCont][1] >= mv_par01 .And. aPeriodos[nCont][2] <= mv_par02 
		If nMeses <= 6
			AADD(aMeses,{StrZero(nMeses,2),aPeriodos[nCont][1],aPeriodos[nCont][2]})	
		EndIf
		nMeses += 1           					
	EndIf
Next                                                                   

//Se o periodo solicitado for maior que 6 meses, eh exibido uma mensagem que sera im-
//presso somente de 6 meses
If nMeses > 7                  
	cMensagem := OemToAnsi(STR0019)+OemToAnsi(STR0020)			
	MsgAlert(cMensagem)
EndIf                                                      

// Mascara do Item Contabil
If Empty(aSetOfBook[7])
	cMascItem := ""
Else
	cMascItem := RetMasCtb(aSetOfBook[7],@cSepara1)
EndIf

//Mascara da Classe de Valor
If !Empty(aSetOfBook[8])
	cMascClVl:= RetMasCtb(aSetOfBook[8],@cSepara2)
EndIf

cPicture 		:= aSetOfBook[4]
cabec1 := OemToAnsi(STR0004)  //"|  CODIGO                     |   D  E  S  C  R  I  C  A  O    |   MOV. PERIODO 01   |   MOV. PERIODO 02   |   MOV. PERIODO 03   |   MOV. PERIODO 04   |   MOV. PERIODO 05   |   MOV. PERIODO 06   |      TOTAL  GERAL      |"
tamanho := "G"
limite	:= 220        
l132	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega titulo do relatorio: Analitico / Sintetico			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF mv_par07 == 1
	Titulo:=	OemToAnsi(STR0006) + Upper(Alltrim(cSayClVl)) + " / "+ Upper(Alltrim(cSayItem))	//"COMPARATIVO SINTETICO DE  "
ElseIf mv_par07 == 2
	Titulo:=	OemToAnsi(STR0005)+ Upper(Alltrim(cSayClVl)) + " / "+Upper(Alltrim(cSayItem)) 		//"COMPARATIVO ANALITICO DE  "
ElseIf mv_par07 == 3
	Titulo:=	OemToAnsi(STR0007) + Upper(Alltrim(cSayClVl)) + " / "+ Upper(Alltrim(cSayItem))	//"COMPARATIVO DE  "
EndIf

Titulo += 	OemToAnsi(STR0008) + DTOC(mv_par01) + OemToAnsi(STR0009) + Dtoc(mv_par02) + ;
				OemToAnsi(STR0010) + cDescMoeda

If mv_par12 > "1"			
	Titulo += " (" + Tabela("SL", mv_par12, .F.) + ")"
Endif

cabec2 := "|                             |                                |" 
For nCont := 1 to Len(aMeses)
	cabec2+=SPACE(2)+DTOC(aMeses[nCont][2])+"-"+DTOC(aMeses[nCont][3]) +SPACE(2)+"|"
Next

For nCont:= Len(aMeses) to 6
	If nCont < 6
		cabec2+=SPACE(21)+"|"
	ElseIf nCont == 6
		cabec2 += SPACE(23)+"|"
	EndIf
Next         

aColunas := { 000, 001, 030, 032, 063, 065, 085, 087, 107, 109, 129, 131, 151, 153, 173, 175, 195, 197, 219}

m_pag := mv_par11

// Verifica Se existe filtragem Ate o Segmento
If !Empty(cSegAte)
	nDigitAte := CtbRelDig(cSegAte,cMascara) 	
EndIf		

//// VALIDA FILTRAGEM DE SEGMENTOS
If !Empty(mv_par14)			//// FILTRA O SEGMENTO Nº
	If Empty(mv_par08)		//// VALIDA SE O CÓDIGO DE CONFIGURAÇÃO DE LIVROS ESTÁ CONFIGURADO
		HELP("",1,"CTN_CODIGO")
		Return
	Else
		If !Empty(aSetOfBook[5])
			MsgInfo("O plano gerencial ainda não está disponível para este relatório."+CHR(10)+"Altere a configuração de livros...","Config. de Livros...")
			Return
		Endif
	Endif
	dbSelectArea("CTM")
	dbSetOrder(1)
	If MsSeek(xFilial()+aSetOfBook[7])
		While !Eof() .And. CTM->CTM_FILIAL == xFilial() .And. CTM->CTM_CODIGO == aSetOfBook[7]
			nPos += Val(CTM->CTM_DIGITO)
			If CTM->CTM_SEGMEN == STRZERO(val(mv_par14),2)
				nPos -= Val(CTM->CTM_DIGITO)
				nPos ++
				nDigitos := Val(CTM->CTM_DIGITO)
				Exit
			EndIf
			dbSkip()
		EndDo
	Else
		HELP("",1,"CTM_CODIGO")
		Return
	EndIf
EndIf 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
				CTGerComp(oMeter, oText, oDlg, @lEnd,@cArqTmp,;
				mv_par01,mv_par02,"CTX","",,,,,mv_par05,mv_par06,mv_par03,mv_par04,mv_par10,;
				mv_par12,aSetOfBook,mv_par14,mv_par15,mv_par16,mv_par17,;
				.F.,.F.,,"CTH",lImpAntLP,dDataLP,nDivide,"M",.F.,,.T.,aMeses,lVlrZerado,,,lImpSint,cString,aReturn[7])},;
				OemToAnsi(OemToAnsi(STR0013)),;  //"Criando Arquivo Tempor rio..."
				OemToAnsi(STR0003)+Upper(Alltrim(cSayClVl)) +" / " +  Upper(Alltrim(cSayItem)) )     //"Balancete Verificacao CL.VALOR /ITEM				

If Select("cArqTmp") == 0
	Return
EndIf							
							
dbSelectArea("cArqTmp")
dbSetOrder(1)
dbGoTop()

//Se tiver parametrizado com Plano Gerencial, exibe a mensagem que o Plano Gerencial 
//nao esta disponivel e sai da rotina.
If RecCount() == 0 .And. !Empty(aSetOfBook[5])                                       
	dbCloseArea()
	FErase(cArqTmp+GetDBExtension())
	FErase("cArqInd"+OrdBagExt())
	Return
Endif


SetRegua(RecCount())

While !Eof()

	If lEnd
		@Prow()+1,0 PSAY OemToAnsi(STR0016)   //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIF

	IncRegua()

	******************** "FILTRAGEM" PARA IMPRESSAO *************************

	If mv_par07 == 1					// So imprime Sinteticas
		If TIPOITEM == "2"
			dbSkip()
			Loop
		EndIf
	ElseIf mv_par07 == 2				// So imprime Analiticas
		If TIPOITEM == "1"
			dbSkip()
			Loop
		EndIf
	EndIf
	
	If lVlrZerado	.And. cArqTmp->(Abs(COLUNA1)+Abs(COLUNA2)+Abs(COLUNA3)+Abs(COLUNA4)+Abs(COLUNA5)+Abs(COLUNA6)) == 0	    
		If CtbExDtFim("CTH")  
			dbSelectArea("CTH")
			dbSetOrder(1)
			If MsSeek(xFilial()+ cArqTmp->CLVL)			
				If !CtbVlDtFim("CTH",mv_par01) 
					dbSelectArea("cArqTmp")
					dbSkip()
					Loop
				EndIf			
			EndIf
		EndIf			
			
		If CtbExDtFim("CTD")
			dbSelectArea("CTD")
			dbSetOrder(1)
			If MsSeek(xFilial()+ cArqTmp->ITEM)					
				If !CtbVlDtFim("CTD",mv_par01) 
					dbSelectArea("cArqTmp")
					dbSkip()			
					Loop
				EndIf						
			EndIf
		EndIf
		dbSelectArea("cArqTmp")
	EndIf
		

	//Filtragem ate o Segmento ( antigo nivel do SIGACON)		
	If !Empty(cSegAte)
		If Len(Alltrim(ITEM)) > nDigitAte
			dbSkip()
			Loop
		Endif
	EndIf
	
	//Caso faca filtragem por segmento de item,verifico se esta dentro 
	//da solicitacao feita pelo usuario. 
	If !Empty(mv_par14)
		If Empty(mv_par15) .And. Empty(mv_par16) .And. !Empty(mv_par17)
			If  !(Substr(cArqTMP->ITEM,nPos,nDigitos) $ (mv_par17) ) 
				dbSkip()
				Loop
			EndIf	
		Else
			If Substr(cArqTMP->ITEM,nPos,nDigitos) < Alltrim(mv_par15) .Or. Substr(cArqTMP->ITEM,nPos,nDigitos) > Alltrim(mv_par16)
				dbSkip()
				Loop
			EndIf	
		Endif
	EndIf	                                      
	
	************************* ROTINA DE IMPRESSAO *************************
	If li > 58 
		If !lFirstPage 
			@ Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.		
	Endif                 

	If (cClVlAnt <> cArqTmp->CLVL) .And. ! Empty(cClVlAnt)
		@li,00 PSAY	Replicate("-",limite)
		li++
		@li,aColunas[COL_SEPARA1] PSAY "|"
		@li,aColunas[COL_ITEM] PSAY OemToAnsi(STR0018)+ Upper(cSayClVl)+ " : " //"T O T A I S  D O  "			
		If mv_par19 == 2		//Se Imprime cod. reduzido da Classe de Valor
			EntidadeCTB(cCVResAnt,li,aColunas[COL_ITEM]+23,20,.F.,cMascClVl,cSepara2)			
		Else //Se Imprime cod. normal da Classe de Valor
			EntidadeCTB(cClVlAnt,li,aColunas[COL_ITEM]+23,20,.F.,cMascClVl,cSepara2)					
		Endif 		                                       
		@ li,aColunas[COL_SEPARA3] PSAY "|"
		ValorCTB(aTotClVl[1],li,aColunas[COL_COLUNA1],17,nDecimais,.F.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA4]		PSAY "|"
		ValorCTB(aTotClVl[2],li,aColunas[COL_COLUNA2],17,nDecimais,.F.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA5]		PSAY "|"
		ValorCTB(aTotClVl[3],li,aColunas[COL_COLUNA3],17,nDecimais,.F.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA6]		PSAY "|"
		ValorCTB(aTotClVl[4],li,aColunas[COL_COLUNA4],17,nDecimais,.F.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA7] PSAY "|"	
		ValorCTB(aTotClVl[5],li,aColunas[COL_COLUNA5],17,nDecimais,.F.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA8] PSAY "|"
		ValorCTB(aTotClVl[6],li,aColunas[COL_COLUNA6],17,nDecimais,.F.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA9] PSAY "|"
		ValorCTB(nTotLinha,li,aColunas[COL_TOTAL],17,nDecimais,.F.,cPicture,NORMAL, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA10] PSAY "|"		
		aTotClVl 	:= {0,0,0,0,0,0}
		li++                             
	Endif	  
	
	If mv_par18 == 1 .And. ! Empty(cClVlAnt)
		If cClVlAnt <> cArqTmp->CLVL //Se a Cl.Valor atual for diferente da Cl.Valor anterior
			li 	:= 60
		EndIf
	Endif
	
	If li > 58 
		If !lFirstPage 
			@ Prow()+1,00 PSAY	Replicate("-",limite)
		EndIf
		CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
		lFirstPage := .F.		
	Endif                        
	
	//Se mudar de Classe de Valor
	If CLVL <> cClVlAnt
		//Imprime titulo da Classe de Valor
		@li,00 PSAY REPLICATE("-",limite)					
		li++
		@ li,aColunas[COL_SEPARA1] PSAY "|"
		@ li,aColunas[COL_ITEM]+4 PSAY Upper(cSayClVl)+" : "
		If mv_par19 == 2 	//Se Imprime Cod Reduzido da Cl.Valor
			EntidadeCTB(CLVLRES,li,aColunas[COL_ITEM]+20,20,.F.,cMascClVl,cSepara2)			
		Else //Se Imprime Cod. Normal da Cl.Valor
			EntidadeCTB(CLVL,li,aColunas[COL_ITEM]+20,20,.F.,cMascClVl,cSepara2)			
		Endif          
		@ li,aColunas[COL_ITEM]+ Len(CriaVar("CTT_DESC01")) PSAY " - " +cArqTMP->DESCCLVL
		@ li,aColunas[COL_SEPARA10] PSAY "|"		
		li++                                               
		@li,00 PSAY REPLICATE("-",limite)					
		li++
	Endif
	
	//Total da Linha
	nTotLinha	:= COLUNA1+COLUNA2+COLUNA3+COLUNA4+COLUNA5+COLUNA6
	
	@ li,aColunas[COL_SEPARA1] PSAY "|"
	If mv_par20 == 1       //Codigo Normal
		If TIPOITEM == '1'
			EntidadeCTB(ITEM,li,aColunas[COL_ITEM],20,.F.,cMascItem,cSepara1)	
		Else //desloca 2 posicoes                                                                        
			EntidadeCTB(ITEM,li,aColunas[COL_ITEM]+2,20,.F.,cMascItem,cSepara1)			
		EndIf
	Else //Codigo Reduzido
		If 	TIPOITEM == '1'
			EntidadeCTB(ITEMRES,li,aColunas[COL_ITEM],20,.F.,cMascItem,cSepara1)		
		Else //desloca 2 posicoes
			EntidadeCTB(ITEMRES,li,aColunas[COL_ITEM]+2,20,.F.,cMascItem,cSepara1)		
		EndIf		
	Endif
	@ li,aColunas[COL_SEPARA2] PSAY "|"
	@ li,aColunas[COL_DESCRICAO] PSAY Substr(DESCITEM,1,31)
	@ li,aColunas[COL_SEPARA3] PSAY "|"
	ValorCTB(COLUNA1,li,aColunas[COL_COLUNA1],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA4]		PSAY "|"
	ValorCTB(COLUNA2,li,aColunas[COL_COLUNA2],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5]		PSAY "|"
	ValorCTB(COLUNA3,li,aColunas[COL_COLUNA3],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA6]		PSAY "|"
	ValorCTB(COLUNA4,li,aColunas[COL_COLUNA4],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA7] PSAY "|"	
	ValorCTB(COLUNA5,li,aColunas[COL_COLUNA5],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA8] PSAY "|"
	ValorCTB(COLUNA6,li,aColunas[COL_COLUNA6],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA9] PSAY "|"
	ValorCTB(nTotLinha,li,aColunas[COL_TOTAL],17,nDecimais,CtbSinalMov(),cPicture,NORMAL, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA10] PSAY "|"

	lJaPulou := .F.
	If lPula .And. TIPOITEM == "1"				// Pula linha entre sinteticas
		li++
		@ li,aColunas[COL_SEPARA1] PSAY "|"
		@ li,aColunas[COL_SEPARA2] PSAY "|"
		@ li,aColunas[COL_SEPARA3] PSAY "|"	
		@ li,aColunas[COL_SEPARA4] PSAY "|"
		@ li,aColunas[COL_SEPARA5] PSAY "|"
		@ li,aColunas[COL_SEPARA6] PSAY "|"
		@ li,aColunas[COL_SEPARA7] PSAY "|"
		@ li,aColunas[COL_SEPARA8] PSAY "|"
		@ li,aColunas[COL_SEPARA9] PSAY "|"
		@ li,aColunas[COL_SEPARA10] PSAY "|"
		li++
		lJaPulou := .T.
	Else
		li++
	EndIf			

	************************* FIM   DA  IMPRESSAO *************************

	If mv_par07 == 1					// So imprime Sinteticas - Soma Sinteticas
		If TIPOITEM == "1"
			If NIVEL1
				For nVezes := 1 to Len(aMeses)
					aTotCol[nVezes]		+=&("COLUNA"+Str(nVezes,1))				
					aTotClVl[nVezes]	+=&("COLUNA"+Str(nVezes,1))									
				Next	
			EndIf
		EndIf
	Else								// Soma Analiticas
		If Empty(cSegAte)				//Se nao tiver filtragem ate o nivel
			If TIPOITEM == "2"
				For nVezes := 1 to Len(aMeses)
					aTotCol[nVezes] 	+=&("COLUNA"+Str(nVezes,1))
					aTotClVl[nVezes] 	+=&("COLUNA"+Str(nVezes,1))									
				Next							
			EndIf
		Else							//Se tiver filtragem, somo somente as sinteticas
			If TIPOITEM == "1"
				If NIVEL1
					For nVezes := 1 to Len(aMeses)
						aTotCol[nVezes] 	+=&("COLUNA"+Str(nVezes,1))				
						aTotClVl[nVezes] 	+=&("COLUNA"+Str(nVezes,1))										
					Next							
				EndIf
			EndIf
    	Endif
	EndIf                     
	cClVlAnt	:= cArqTmp->CLVL
	cCVResAnt 	:= cArqTmp->CLVLRES	

	dbSkip()	
	If lPula .And. TIPOITEM == "1" 			// Pula linha entre sinteticas
		If !lJaPulou
			@ li,aColunas[COL_SEPARA1] PSAY "|"
			@ li,aColunas[COL_SEPARA2] PSAY "|"
			@ li,aColunas[COL_SEPARA3] PSAY "|"	
			@ li,aColunas[COL_SEPARA4] PSAY "|"
			@ li,aColunas[COL_SEPARA5] PSAY "|"
			@ li,aColunas[COL_SEPARA6] PSAY "|"
			@ li,aColunas[COL_SEPARA7] PSAY "|"
			@ li,aColunas[COL_SEPARA8] PSAY "|"
			@ li,aColunas[COL_SEPARA9] PSAY "|"			
			@ li,aColunas[COL_SEPARA10] PSAY "|"
			li++
		EndIf	
	EndIf	
EndDO

If li > 50
	If !lFirstPage 
		@ Prow()+1,00 PSAY	Replicate("-",limite)
	EndIf
	CtCGCCabec(,,,Cabec1,Cabec2,dDataFim,Titulo,,"2",Tamanho)
Endif                        

//Imprime o total do ultimo item a ser impresso.
		@li,00 PSAY	Replicate("-",limite)
		li++
		@li,aColunas[COL_SEPARA1] PSAY "|"
		@li,aColunas[COL_ITEM] PSAY OemToAnsi(STR0018)+ Upper(cSayClVl)+ " : " //"T O T A I S  D O  "			
		If mv_par19 == 2	.And. cArqTmp->TIPOCC == '2'//Se Imprime cod. reduzido da Classe de Valor e eh analitico
			EntidadeCTB(cCVResAnt,li,aColunas[COL_ITEM]+23,.F.,cMascClVl,cSepara2)			
		Else //Se Imprime cod. normal da Classe de Valor
			EntidadeCTB(cClVlAnt,li,aColunas[COL_ITEM]+23,20,.F.,cMascClVl,cSepara2)					
		Endif 		                                       
		@ li,aColunas[COL_SEPARA3] PSAY "|"
		ValorCTB(aTotClVl[1],li,aColunas[COL_COLUNA1],17,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA4]		PSAY "|"
		ValorCTB(aTotClVl[2],li,aColunas[COL_COLUNA2],17,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA5]		PSAY "|"
		ValorCTB(aTotClVl[3],li,aColunas[COL_COLUNA3],17,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA6]		PSAY "|"
		ValorCTB(aTotClVl[4],li,aColunas[COL_COLUNA4],17,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA7] PSAY "|"	
		ValorCTB(aTotClVl[5],li,aColunas[COL_COLUNA5],17,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA8] PSAY "|"
		ValorCTB(aTotClVl[6],li,aColunas[COL_COLUNA6],17,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA9] PSAY "|"
		ValorCTB(nTotLinha,li,aColunas[COL_TOTAL],17,nDecimais,.F.,cPicture,, , , , , ,lPrintZero)
		@ li,aColunas[COL_SEPARA10] PSAY "|"		
		aTotClVl 	:= {0,0,0,0,0,0}
		li++

IF li != 80 .And. !lEnd
	@li,00 PSAY REPLICATE("-",limite)
	li++
	@li,00 PSAY REPLICATE("-",limite)	
	li++
	@li,aColunas[COL_SEPARA1] PSAY "|"
	@li,aColunas[COL_ITEM]   PSAY OemToAnsi(STR0017)  		//"T O T A I S  D O  P E R I O D O : "
	@ li,aColunas[COL_SEPARA3]		PSAY "|"
	ValorCTB(aTotCol[1],li,aColunas[COL_COLUNA1],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA4]		PSAY "|"
	ValorCTB(aTotCol[2],li,aColunas[COL_COLUNA2],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA5]		PSAY "|"
	ValorCTB(aTotCol[3],li,aColunas[COL_COLUNA3],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA6]		PSAY "|"
	ValorCTB(aTotCol[4],li,aColunas[COL_COLUNA4],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA7] PSAY "|"	
	ValorCTB(aTotCol[5],li,aColunas[COL_COLUNA5],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA8] PSAY "|"
	ValorCTB(aTotCol[6],li,aColunas[COL_COLUNA6],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)
	@ li,aColunas[COL_SEPARA9] PSAY "|"                                                                       
	
	//TOTAL GERAL
	nTotGeral	:= aTotCol[1]+aTotCol[2]+aTotCol[3]+aTotCol[4]+aTotCol[5]+aTotCol[6]
	ValorCTB(nTotGeral,li,aColunas[COL_TOTAL],17,nDecimais,CtbSinalMov(),cPicture,, , , , , ,lPrintZero)	
	nTotGeral	:= 0
		
	@ li,aColunas[COL_SEPARA10] PSAY "|"
	li++
	@li,00 PSAY REPLICATE("-",limite)	
	li++
	@li,0 PSAY " "	
	roda(cbcont,cbtxt,"M")
	dbClearFilter()
EndIF

If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
EndIf

dbSelectArea("cArqTmp")
dbClearFilter()
dbCloseArea()
Ferase(cArqTmp+GetDBExtension())
Ferase("cArqInd"+OrdBagExt())
dbselectArea("CT2")

MS_FLUSH()


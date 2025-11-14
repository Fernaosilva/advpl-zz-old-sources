#INCLUDE "SM3C020.ch"
#Include "Protheus.ch"
#Include "SDIC.ch"                     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm3c020  ³ Autor ³ Marcelo Pimentel      ³ Data ³15.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio da Estrutura de Produtos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function sm3c020()

Local aArea		:= GetArea()
Local aAreaSG1	:= SG1->(GetArea())
Local aPerg     := {;
{"M3C020","01",STR0027,STR0027,STR0027,"mv_ch1","C",15,0,0,"G","","mv_par01" ,"","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
{"M3C020","02",STR0028,STR0028,STR0028,"mv_ch2","C",15,0,0,"G","","mv_par02","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"},;
{"M3C020","03",STR0029,STR0029,STR0029,"mv_ch3","C",1,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"M3C020","04",STR0030,STR0030,STR0030,"mv_ch4","C",1,0,0,"G","","mv_par04","","","","Z","","","","","","","","","","","","","","","","","","","","","","",""},;
{"M3C020","05",STR0031,STR0031,STR0031,"mv_ch5","N",1,0,2,"C","","mv_par05","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","",""},;
{"M3C020","06",STR0032,STR0032,STR0032,"mv_ch6","N",1,0,2,"C","","mv_par06","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","",""},;
{"M3C020","07",STR0033,STR0033,STR0033,"mv_ch7","N",1,0,1,"C","","mv_par07","Custo Médio","Custo Médio","Custo Médio","","","Ultima Compra","Ultima Compra","Ultima Compra"," "," ","","Pedido Parcial","Order Partial"," "," ","Pedido Atendido","Pedido Atendido","Order Attend","","","","","","",""}}

Private cFilSG1 := xFilial("SG1")

CreateSX1(aPerg)

Pergunte("M3C020",.F.) 

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M3C020")
	oReport:PrintDialog()
Else
	SetPrint("sm3c020",STR0001,"M3C020",220,.F.,.T.) //"Relacao das Estruturas"
	
	SetDefault()
	
	RptStatus({|lEnd| M3C020IMP(@lEnd)},STR0001)  //"Relacao das Estruturas"
	
	EndPrint()
	
	RestArea(aAreaSG1)
	RestArea(aArea)
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  26/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição do objeto do relatório personalizável e das      º±±
±±º          ³ seções que serão utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg)
Local oReport
Local oSection1

oReport:= TReport():New("sm3c020",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Relacao das Estruturas"

oReport:SetLandScape()     //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Produto                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0010,{"SG1"},,,,,,.T.)//"Dados do Produto"
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,"cNivel"      ,"SG1",STR0011           ,/*Picture*/                     ,10              ,/*lPixel*/,{|| })
TRCell():New(oSection1,"cCodigo"     ,"SG1",STR0012           ,PesqPict("SG1","G1_COMP")       ,15              ,/*lPixel*/,{|| })
TRCell():New(oSection1,"cSeq"        ,"SG1",STR0013           ,PesqPict("SG1","G1_TRT")        ,3               ,/*lPixel*/,{|| })
TRCell():New(oSection1,"cTipo"       ,"SG1",STR0014           ,"!@"                            ,2               ,/*lPixel*/,{|| })
TRCell():New(oSection1,"cDescr"      ,"SB1",STR0015           ,PesqPict("SB1","B1_DESCRI")     ,34              ,/*lPixel*/,{|| })
TRCell():New(oSection1,"cObserv"     ,"SG1",STR0016           ,PesqPict("SG1","G1_OBSERV")     ,45              ,/*lPixel*/,{|| },,.T.)
TRCell():New(oSection1,"nQuanti"     ,"SG1",STR0017           ,PesqPict("SG1","G1_QUANT")      ,14              ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cUni"        ,"SB1",STR0018           ,PesqPict("SB1","B1_CODUM")      ,3               ,/*lPixel*/,{|| })
TRCell():New(oSection1,"cPerda"      ,"SG1",STR0019           ,/*Picture*/                     ,3               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cQuant"      ,"SG1",STR0020           ,PesqPict("SG1","G1_QUANT")      ,17              ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cQuantBase"  ,"SG1",STR0021           ,/*Picture*/                     ,10              ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cTipoQtd"    ,"SG1",STR0022           ,"!@"                            ,8               ,/*lPixel*/,{|| })
TRCell():New(oSection1,"cInicio"     ,"SG1",STR0023           ,PesqPictQt("SG1","G1_INI")      ,10              ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cFim"        ,"SG1",STR0024           ,PesqPictQt("SG1","G1_FIM")      ,10              ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cValor"      ,"SG1",STR0025           ,PesqPictQt("SG1","G1_QUANT")    ,17              ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  26/06/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local oSec1      := oReport:Section(1)
Local cProduto   := ""
Local nCntImpr   := 0
Local nNivel     := 0
Local nPosCnt    := 0
Local nPosOld    := 0
Local nPrimeiro  := 0
Local cTpProd    := ''
Local aAreSG1    := {}        

Private nTotEst  := 0

If MV_par07 == 1
	oSec1:Cell("cValor"):SetTitle(STR0026)
Elseif MV_par07 == 2
	oSec1:Cell("cValor"):SetTitle(STR0025)
EndIf

If mv_par06 == 2
	oSec1:Cell("cValor"):Disable()
EndIf

dbSelectArea("SG1")
SG1->( DbSetOrder(3) )  
DbGoTo(LastRec())
dbSeek(xFilial("SG1")+mv_par01, .T.)
While !Eof() .And. G1_CODPROD <= mv_par02 .And. cFilSG1 == SG1->G1_FILIAL
	
	oSec1:init()
	
	cProduto := G1_CODPROD
	nNivel   := 2
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+cProduto)
	If EOF() .Or. B1_TIPO < mv_par03 .Or. B1_TIPO > mv_par04
		dbSelectArea("SG1")
		While !EOF() .And. cProduto == G1_CODPROD .And. cFilSG1 == SG1->G1_FILIAL
			dbSkip()
		EndDo
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona 1 ao contador de registros impressos         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nCntImpr++
		dbSelectArea("SB1")
		oSec1:Cell("cCodigo"):SetValue(cProduto)       
		oSec1:Cell("cUni"):SetValue(SB1->B1_CODUM)
		oSec1:Cell("cDescr"):SetValue(SB1->B1_DESCRI)
		cTpProd := 	Iif(SB1->B1_TIPO=="1","MC",Iif(SB1->B1_TIPO=="2","MP",Iif(SB1->B1_TIPO=="3","PA",;
					Iif(SB1->B1_TIPO=="4","PI","OU"))))
		oSec1:Cell("cTipo"):SetValue(cTpProd)
		oSec1:Cell("cQuantBase"):SetValue(If(SB1->B1_QB==0,'      1',SB1->B1_QB))
		If mv_par06 == 1 // Verifica se insere os valores no realtorio
			dbSelectArea("SG1")
			aAreSG1 := GetArea()
			oSec1:Cell("cValor"):SetValue(M3C020TOTE(cProduto,IF(SB1->B1_QB==0,1,SB1->B1_QB)))
			RestArea(aAreSG1)
		EndIf                           
		oSec1:Cell("cNivel" ):SetValue()
		oSec1:Cell("cSeq"):SetValue()
		oSec1:Cell("cObserv"):SetValue()    
		oSec1:Cell("nQuanti"):SetValue()
		oSec1:Cell("cPerda"):SetValue()
		oSec1:Cell("cQuant"):SetValue()
		oSec1:Cell("cInicio"):SetValue()
		oSec1:Cell("cFim"):SetValue()
		oSec1:Cell("cTipoQtd"):SetValue()
		nPosOld:=nPosCnt 
		//-- Verifica se salta ou nao pagina	
		If nPrimeiro > 0
			If mv_par05 == 1
				oReport:EndPage()
				oReport:StartPage()
			Else
				oReport:ThinLine()//imprime uma linha
			EndIf      
		EndIf
		nPrimeiro++
		oSec1:PrintLine()
		oSec1:Finish() 
		oSec1:Init()
		nPosCnt+=M3C020ExTR(cProduto,IF(SB1->B1_QB==0,1,SB1->B1_QB),nNivel,PesqPictQt("SG1","G1_QUANT"),PesqPictQt("SG1","G1_PERDA",6),IF(SB1->B1_QB==0,1,SB1->B1_QB),STR0001) //"Relacao das Estruturas"
		oSec1:Finish()

	EndIf
	dbSelectArea("SG1")   
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SG1")
Set Filter To
dbSetOrder(1)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³M3C020ExTR³ Autor ³ Guilherme Spadaccia   ³ Data ³ 06/07/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Faz a explosao de uma estrutura                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ M3C020Expl(ExpC1,ExpN1,ExpN2,ExpC2,ExpC3,ExpC4)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do produto a ser explodido                  ³±±
±±³          ³ ExpN1 = Quantidade do pai a ser explodida                  ³±±
±±³          ³ ExpN2 = Nivel a ser impresso                               ³±±
±±³          ³ ExpC2 = Picture da quantidade                              ³±±
±±³          ³ ExpC3 = Picture da perda                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM3C020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function M3C020ExTR(cProduto,nQuantPai,nNivel,cPictQuant,cPictPerda,nQtdBase,Titulo)
Local oSec1         := oReport:Section(1)
Local nReg			:= 0
Local nReg2 		:= 0
Local nQuantItem	:= 0
Local nCntItens 	:= 0
Local nPrintNivel	:= 0
Local cTpProd		:= ''
Local aAreSG1_2     := {}
Local lAchou        := .F.


dbSelectArea("SG1") 
While !Eof() .And. G1_CODPROD == cProduto .And. cFilSG1 == SG1->G1_FILIAL
	nReg       := Recno()
	nQuantItem := ExplEstr(nQuantPai,,.F.)
	dbSelectArea("SG1")

	nPrintNivel:=IIF(nNivel>17,17,nNivel-2)
	oSec1:Cell("cNivel" ):SetValue(Replicate("-",nPrintNivel)+StrZero(nNivel,3))
   
	SB1->(dbSeek(xFilial("SB1")+SG1->G1_COMP))
	oSec1:Cell("cCodigo"):SetValue(G1_COMP)
	oSec1:Cell("cSeq"):SetValue(G1_TRT)
	cTpProd := 	Iif(SB1->B1_TIPO=="1","MC",Iif(SB1->B1_TIPO=="2","MP",Iif(SB1->B1_TIPO=="3","PA",;
				Iif(SB1->B1_TIPO=="4","PI","OU"))))
	oSec1:Cell("cTipo"):SetValue(cTpProd)
	oSec1:Cell("cDescr"):SetValue(SB1->B1_DESCRI)
	oSec1:Cell("cObserv"):SetValue(G1_OBSERV)    
	oSec1:Cell("nQuanti"):SetValue(nQuantItem)
	oSec1:Cell("cUni"):SetValue(SB1->B1_CODUM)
	oSec1:Cell("cPerda"):SetValue(G1_PERDA)
	oSec1:Cell("cQuant"):SetValue(G1_QUANT)
	oSec1:Cell("cQuantBase"):SetValue(If(SB1->B1_QB==0,1,SB1->B1_QB)) 
	oSec1:Cell("cTipoQtd"):SetValue(If(G1_FIXVAR == '1',STR0005,STR0006))
	oSec1:Cell("cInicio"):SetValue(G1_INI)
	oSec1:Cell("cFim"):SetValue(G1_FIM)
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe sub-estrutura                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotEst  := 0
	dbSelectArea("SG1")
	dbSeek(xFilial("SG1")+G1_COMP)
	IF Found()
		nReg2 = Recno()
		If mv_par06 == 1 // Verifica se insere os valores no realtorio
			aAreSG1_2 := GetArea()			
			oSec1:Cell("cValor"):SetValue(M3C020TOTE(G1_CODPROD,nQuantItem))
			RestArea(aAreSG1_2)     
		EndIf
		lAchou := .T.
	Else
		dbGoto(nReg)
		If mv_par06 == 1 // Verifica se insere os valores no realtorio 
			oSec1:Cell("cValor"):SetValue(nQuantItem * Iif(mv_par07 == 1,M3C020CM(G1_COMP),Posicione("SB1",1,G1_COMP,"B1_UPRC")))
		EndIf
		lAchou := .F.
	EndIf    
    
	If lAchou
		DbGoTo(nReg)
		oSec1:PrintLine()
		DbGoTo(nReg2)
	Else
		oSec1:PrintLine()
	EndIf
	
	//Chama novamente a funcao para imprimir o restante da estrutura
	If lAchou
		aAreSG1_2 := GetArea()
		M3C020ExTR(G1_CODPROD,nQuantItem,nNivel+1,cPictQuant,cPictPerda,IF(SB1->B1_QB==0,1,SB1->B1_QB),titulo)
		RestArea(aAreSG1_2)
	EndIf
	
	//Volta pro registro inicial	
	dbGoto(nReg)	

	dbSkip()
	nCntItens++
EndDo
nCntItens--

Return nCntItens


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M3C020IMP ³ Autor ³ Marcelo Pimentel     ³ Data ³15.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio das Estruturas                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function  M3C020IMP(lEnd)
Local nCntImpr := 0
Local cProduto ,nNivel ,nPosCnt:=nPosOld:=0
Local cTpProd   := ''
Local i			:= 0
Local oSetPrint := GetObjPrinter()
Local aAreSG1   := {}

Private nTotEst  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private li := 80 ,m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Cabecalhos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cabec1   := STR0003 //"NIVEL                CODIGO          SEQ TP DESCRICAO                          OBSERVACAO                                       QUANTIDADE   UM   PERDA       QUANTIDADE   QTD. BASE    TIPO DE       INICIO        FIM"
cabec2   := STR0004 //"                                                                                                                                NECESSARIA          %           UNITARIA   ESTRUTURA   QUANTIDADE    VALIDADE     VALIDADE"
//           99999999999999999999 999999999999999 999 99 9999999999999999999999999999999999 XXXXXXXXX1XXXXXXXXX2XXXXXXXXX3XXXXXXXXX4XXXXX 9999999.999999   XX   99.99   9999999.999999     9999999    XXXXXXXX    99/99/9999   99/99/9999
//           0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//           01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

If mv_par06 == 1 // Verifica se insere os valores no realtorio
	cabec1   += STR0007
	cabec2   += Iif(mv_par07 == 1,STR0008,STR0009)
EndIf

oSetPrint:SendPrtInfo()


dbSelectArea("SG1")
SG1->( DbSetOrder(3) )
SetRegua(LastRec())
Set SoftSeek On
dbSeek(xFilial("SG1")+mv_par01)
Set SoftSeek Off
While !Eof() .And. G1_CODPROD <= mv_par02 .And. cFilSG1 == SG1->G1_FILIAL
	If lEnd
		@ PROW()+1,001 PSAY STR0002 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	IncRegua()
	cProduto := G1_CODPROD
	nNivel   := 2
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+cProduto)
	If EOF() .Or. B1_TIPO < mv_par03 .Or. B1_TIPO > mv_par04
		dbSelectArea("SG1")
		While !EOF() .And. cProduto == G1_CODPROD .And. cFilSG1 == SG1->G1_FILIAL
			dbSkip()
			IncRegua()
		EndDo
	Else
		If li > 58
			Cabec(STR0001,cabec1,cabec2,"SM3C020") //"Relacao das Estruturas"
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Adiciona 1 ao contador de registros impressos         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nCntImpr++
		dbSelectArea("SB1")
		@ li,021 PSAY cProduto
		cTpProd := 	Iif(SB1->B1_TIPO=="1","MC",Iif(SB1->B1_TIPO=="2","MP",Iif(SB1->B1_TIPO=="3","PA",;
					Iif(SB1->B1_TIPO=="4","PI","OU"))))
		@ li,041 PSAY cTpProd
		@ li,044 PSAY SubStr(SB1->B1_DESCRI,1,34)
		@ li,136 PSAY SB1->B1_CODUM
		@ li,162 PSAY If(SB1->B1_QB==0,'      1',SB1->B1_QB) Picture PesqPictQt("SB1","B1_QB",7)
		If mv_par06 == 1 // Verifica se insere os valores no realtorio
			dbSelectArea("SG1")
			aAreSG1 := GetArea()
			@ li,Iif(mv_par07 == 1,199,202) PSAY M3C020TOTE(cProduto,IF(SB1->B1_QB==0,1,SB1->B1_QB)) Picture Iif(mv_par07 == 1,PesqPict("SB2","B2_CM1"),PesqPict("SB1","B1_UPRC"))
			RestArea(aAreSG1)
		EndIf
		Li += 2
		nPosOld:=nPosCnt
		nPosCnt+=M3C020Expl(cProduto,IF(SB1->B1_QB==0,1,SB1->B1_QB),nNivel,PesqPictQt("SG1","G1_QUANT"),PesqPictQt("SG1","G1_PERDA",6),IF(SB1->B1_QB==0,1,SB1->B1_QB),STR0001,cabec1,cabec2) //"Relacao das Estruturas"
		For i:=nPosOld to nPosCnt
			IncRegua()
		Next I
		//-- Verifica se salta ou nao pagina	
		If mv_par05 == 1
		    Li:= 90
		Else    
	 		@ li,000 PSAY __PrtThinLine()
	 		Li +=2
	 	EndIf	 
	EndIf
	dbSelectArea("SG1")
EndDo

Roda()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SG1")
Set Filter To
dbSetOrder(1)

Return 

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³M3C020Expl³ Autor ³ Eveli Morasco         ³ Data ³ 08/09/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Faz a explosao de uma estrutura                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ M3C020Expl(ExpC1,ExpN1,ExpN2,ExpC2,ExpC3,ExpC4)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do produto a ser explodido                  ³±±
±±³          ³ ExpN1 = Quantidade do pai a ser explodida                  ³±±
±±³          ³ ExpN2 = Nivel a ser impresso                               ³±±
±±³          ³ ExpC2 = Picture da quantidade                              ³±±
±±³          ³ ExpC3 = Picture da perda                                   ³±±
±±³          ³ As outras 6 variaveis sao utilizadas pela funcao Cabec     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function M3C020Expl(cProduto,nQuantPai,nNivel,cPictQuant,cPictPerda,nQtdBase,Titulo,cabec1,cabec2)
Local nReg			:= 0
Local nQuantItem	:= 0
Local nCntItens 	:= 0
Local nPrintNivel	:= 0
Local nX        	:= 0
Local aObserv   	:= {}
Local aAreaSB1		:= {}
Local cTpProd		:= ''
Local aAreSG1_2  := {}
Local lAchou     := .F.

dbSelectArea("SG1")
While !Eof() .And. G1_CODPROD == cProduto .And. cFilSG1 == SG1->G1_FILIAL
	nReg       := Recno()
	nQuantItem := ExplEstr(nQuantPai,,.F.)
	dbSelectArea("SG1")

	If li > 58
		Cabec(titulo,cabec1,cabec2,"SM3C020")
		dbSelectArea("SB1")
		aAreaSB1:=GetArea()
		dbSeek(xFilial("SB1")+cProduto)
		@ li,004 PSAY cProduto
		cTpProd := 	Iif(SB1->B1_TIPO=="1","MC",Iif(SB1->B1_TIPO=="2","MP",Iif(SB1->B1_TIPO=="3","PA",;
					Iif(SB1->B1_TIPO=="4","PI","OU"))))
		@ li,024 PSAY cTpProd
		@ li,044 PSAY SubStr(SB1->B1_DESCRI,1,34)
		@ li,141 PSAY SB1->B1_CODUM
		@ li,173 PSAY If(SB1->B1_QB==0,'      1',SB1->B1_QB) Picture PesqPictQt("SB1","B1_QB",7)
		RestArea(aAreaSB1)
		Li += 2
		dbSelectArea("SG1")
	EndIf
	
	//-- Divide a Observa‡„o em Sub-Arrays com 45 posi‡”es
	aObserv := {}
	For nX := 1 to MlCount(AllTrim(G1_OBSERV),40)
		aAdd(aObserv, MemoLine(AllTrim(G1_OBSERV),40,nX))
	Next nX
	
	nPrintNivel:=IIF(nNivel>17,17,nNivel-2)
	@ li,nPrintNivel PSAY StrZero(nNivel,3)
	SB1->(dbSeek(xFilial("SB1")+SG1->G1_COMP))
	@ li,21  PSAY G1_COMP
	@ li,37  PSAY G1_TRT
	cTpProd := 	Iif(SB1->B1_TIPO=="1","MC",Iif(SB1->B1_TIPO=="2","MP",Iif(SB1->B1_TIPO=="3","PA",;
				Iif(SB1->B1_TIPO=="4","PI","OU"))))

	@ li,41  PSAY cTpProd
	@ li,44  PSAY SubStr(SB1->B1_DESCRI,1,34)
	@ li,79  PSAY If(Len(aObserv)>0,aObserv[1],Left(G1_OBSERV,40))
	@ li,121 PSAY nQuantItem Picture cPictQuant
	@ li,136 PSAY SB1->B1_CODUM
	@ li,140 PSAY G1_PERDA   Picture cPictPerda
	@ li,147 PSAY G1_QUANT   Picture cPictQuant
	@ li,162 PSAY If(SB1->B1_QB==0,1,SB1->B1_QB) Picture PesqPictQt("SB1","B1_QB",7)
	@ li,171 PSAY If(G1_FIXVAR == '1',STR0005,STR0006) //"VARIAVEL"###"FIXA"
	@ li,180 PSAY G1_INI Picture PesqPictQt("SG1","G1_INI",10)
	@ li,190 PSAY G1_FIM Picture PesqPictQt("SG1","G1_FIM",10)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe sub-estrutura                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotEst  := 0
	dbSelectArea("SG1")
	dbSeek(xFilial("SG1")+G1_COMP)
	IF Found()
		If mv_par06 == 1 // Verifica se insere os valores no realtorio
			aAreSG1_2 := GetArea()			
			@ Li,Iif(mv_par07 == 1,199,202) PSAY M3C020TOTE(G1_CODPROD,nQuantItem) Picture Iif(mv_par07 == 1,PesqPict("SB2","B2_CM1"),PesqPict("SB1","B1_UPRC"))
			RestArea(aAreSG1_2)
		EndIf
		lAchou := .T.
	Else
		If mv_par06 == 1 // Verifica se insere os valores no realtorio 
			dbGoto(nReg)
			@ Li,Iif(mv_par07 == 1,199,202) PSAY nQuantItem * Iif(mv_par07 == 1,M3C020CM(G1_COMP),Posicione("SB1",1,G1_COMP,"B1_UPRC")) Picture Iif(mv_par07 == 1,PesqPict("SB2","B2_CM1"),PesqPict("SB1","B1_UPRC"))
		EndIf
		lAchou := .F.
	EndIf    

	//-- Caso existam, Imprime as outras linhas da Observa‡„o
	If Len(aObserv) > 1
		For nX := 2 to Len(aObserv)
			Li ++
			@ li,84 PSAY aObserv[nX]
		Next nX
	EndIf		

	Li++
    
	//Chama novamente a funcao para imprimir o restante da estrutura
	If lAchou
		aAreSG1_2 := GetArea()
		M3C020Expl(G1_CODPROD,nQuantItem,nNivel+1,cPictQuant,cPictPerda,IF(SB1->B1_QB==0,1,SB1->B1_QB),titulo,cabec1,cabec2)
		RestArea(aAreSG1_2)
	EndIf
	
	//Volta pro registro inicial	
	dbGoto(nReg)	

	dbSkip()
	nCntItens++
EndDo
nCntItens--
Return nCntItens

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M3C020TOTEºAutor  ³Fluvio              º Data ³  07/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Soma o valor dos itens da estrutura do Produto.             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM3C020                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M3C020TOTE(cProdT1,nQtdPaiT1)
Local nRegT1			:= 0
Local nQtdItemT1  	:= 0
Local lAchouT1     := .F.

While !Eof() .And. G1_CODPROD == cProdT1 .And. cFilSG1 == SG1->G1_FILIAL
	nRegT1       := Recno()
	nQtdItemT1 := ExplEstr(nQtdPaiT1)
	dbSelectArea("SG1")
	If nQtdItemT1 > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe sub-estrutura                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SG1")
		dbSeek(xFilial("SG1")+G1_COMP)
		IF Found()
			M3C020TOTE(G1_CODPROD,nQtdItemT1)
			lAchouT1 := .T.
		Else
			lAchouT1 := .F.
		EndIf			

		dbGoto(nRegT1)
		If !(lAchouT1)
			nTotEst +=  (nQtdItemT1) * Iif(mv_par07 == 1,M3C020CM(G1_COMP),Posicione("SB1",1,G1_COMP,"B1_UPRC"))
		EndIf			
		
	EndIf
	dbSkip()		
EndDo
	
Return nTotEst 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M3C020CM  ºAutor  ³WILSON JORGE TEDOKONº Data ³  06/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Soma o valor dos itens da estrutura do Produto.             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM3C020                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M3C020CM(cProd)
Local aArea      := GetArea()
Local aAreaSB1   := SB1->( GetArea() )
Local aAreaSB2   := SB2->( GetArea() )
Local cLocal     := ""
Local nQAtu      := 0
Local nVAtu      := 0
Local nRet       := 0

DbSelectArea("SB1")
DbSetOrder(1) // B1_FILIAL+B1_CODPROD

If DbSeek(xFilial("SB1")+cProd)
	cLocal := SB1->B1_LOCAL
EndIf

DbSelectArea("SB2")
DbSetOrder(1) //B2_FILIAL+B2_CODPROD+B2_LOCAL+B2_LOTE

If DbSeek(xFilial("SB2")+cProd+cLocal)
	While !Eof() .and. B2_FILIAL+B2_CODPROD+B2_LOCAL == xFilial("SB2")+cProd+cLocal
		If B2_QATU > 0 
			nQAtu += B2_QATU
			nVAtu += B2_QATU * B2_CM1
		EndIf
		DbSkip()
	EndDo
	nRet := nVAtu/nQAtu
EndIf

RestArea( aAreaSB2 )
RestArea( aAreaSB1 )
RestArea( aArea )
Return nRet

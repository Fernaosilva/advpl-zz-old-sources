#INCLUDE "sm1c030.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1C030  ³ Autor ³ Wanderley Goncalves   ³ Data ³04.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Extrato                                                    ³±±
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
Function SM1C030()

Local aPerg := {;
{"M1C030","01","Banco              ?","¨Banco             ?","Bank               ?","mv_ch1","C",03,0,1,"G","","MV_PAR01","","","","   ","","","","","","","","","","","","","","","","","","","","","SA6"},;
{"M1C030","02","Agencia            ?","¨Agencia           ?","Branch             ?","mv_ch2","C",05,0,1,"G","","MV_PAR02","","","","     ","","","","","","","","","","","","","","","","","","","","",""},;
{"M1C030","03","Conta              ?","¨Cuenta            ?","Account            ?","mv_ch3","C",10,0,1,"G","","MV_PAR03","","","","          ","","","","","","","","","","","","","","","","","","","","",""},;
{"M1C030","04","De Data            ?","¨De Fecha          ?","From Date          ?","mv_ch4","D",08,0,0,"G","","MV_PAR04","","","","01/01/02","","","","","","","","","","","","","","","","","","","","",""},;
{"M1C030","05","Até Data           ?","¨A  Fecha          ?","To Date            ?","mv_ch5","D",08,0,0,"G","","MV_PAR05","","","","31/12/05","","","","","","","","","","","","","","","","","","","","",""},; 
{"M1C030","06","Qual moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_ch6","N",1,0,1,"C"," ","mv_par06","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""}}
Private nSaldoFin  := 0  

CreateSX1(aPerg)

Pergunte("M1C030",.F.) 

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M1C030")
	oReport:PrintDialog()
Else
	SetPrint("SM1C030",STR0025,"M1C030",220,.F.,.T.) //'Extrato Bancario'
	
	SetDefault()
	
	RptStatus({|lEnd| C030IMP(@lEnd)},STR0025)  //'Extrato Bancario'
	
	EndPrint()
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  08/02/12   º±±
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
Local oSection2
Local oSection3
Local oSection4
Local nTotEnt   := 0
Local nTotSai   := 0

DbSelectArea("SE5")
oReport:= TReport():New("SM1C030",STR0025,cPerg, {|oReport| ReportPrint(oReport)},STR0025,,,,,.F.)//"Extrato Bancário"

oReport:SetLandscape()      //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.                                                                                                                                      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados do Banco         |       
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1 := TRSection():New(oReport,STR0031,{"SA6"},,,,,,.F.)//"Dados do Banco"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)

TRCell():New(oSection1,"cBanco"        ,"SA6",STR0032                 ,PesqPict("SA6","A6_NOME")   ,TamSX3("A6_NOME")[1]+2    ,/*lPixel*/,{|| " " + MV_PAR01 + " - " + POSICIONE("SA6",1,mv_par01+mv_par02+mv_par03,"A6_NOME")})
TRCell():New(oSection1,"cAgenc"        ,"SA6",STR0033                 ,PesqPict("SA6","A6_AGENCIA"),TamSX3("A6_AGENCIA")[1]+2 ,/*lPixel*/,{|| " " + MV_PAR02})
TRCell():New(oSection1,"cConta"        ,"SA6",STR0034                 ,PesqPict("SA6","A6_CONTA")  ,TamSX3("A6_CONTA")[1]+2   ,/*lPixel*/,{|| " " + MV_PAR03})
oSection1:Cell("cConta"):SetCellBreak(.T.)
TRCell():New(oSection1,"nDistancia"    ,"SA6",STR0035                 ,PesqPict("SA6","A6_NOME")   ,TamSX3("A6_NOME")[1]+62    ,          ,/*lPixel*/,,/*"RIGHT"*/,,/*"RIGHT"*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Saldo Atual            |       
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2 := TRSection():New(oReport,STR0021,{"SA6"},,,,,,.T.)//"Saldo atual"
oSection2:SetTotalInLine(.F.)

TRCell():New(oSection2,"cEspaco"      ,"SE5",""      			 ,PesqPict("SE5","E5_DTCRED")   ,TamSX3("E5_DTCRED")[1]+2    ,/*lPixel*/,{|| })
TRCell():New(oSection2,"cEspaco1"      ,"SE5",""                  ,PesqPict("SE5","E5_NUMCHEQ"),TamSX3("E5_NUMCHEQ")[1]+2 ,/*lPixel*/,{|| })
TRCell():New(oSection2,"cEspaco2"      ,"SE5",""   				 ,PesqPict("SE5","E5_HISTORI"),TamSX3("E5_HISTORI")[1]-80,/*lPixel*/,{|| })
If SE5->E5_TPMOV == "4"
	TRCell():New(oSection2,"cEspaco3"  ,"SE5",""               ,PesqPict("SE5","E5_NUMCHEQ"),TamSX3("E5_NUMCHEQ")[1]+2 ,/*lPixel*/,{|| })
Else
	TRCell():New(oSection2,"cEspaco4"  ,"SE5",""               ,PesqPict("SE5","E5_NUM")    ,TamSX3("E5_NUM")[1]+7     ,/*lPixel*/,{|| })
Endif
TRCell():New(oSection2,"cTitulo"      ,"SE5",""                  ,PesqPict("SA1","A1_NOME")   ,TamSX3("A1_NOME")[1]-60   ,/*lPixel*/,{|| STR0022})
TRCell():New(oSection2,"cEspaco5"      ,"SE5",""    				 ,PesqPict("SE5","E5_CODCAT") ,TamSX3("E5_CODCAT")[1]+7  ,/*lPixel*/,{|| })
TRCell():New(oSection2,"cEspaco6"      ,"SE5",""                  ,PesqPict("SE5","E5_VALPAG") ,TamSX3("E5_VALPAG")[1]+2  ,/*lPixel*/,{|| })
TRCell():New(oSection2,"cEspaco7"      ,"SE5",""                  ,PesqPict("SE5","E5_VALPAG") ,TamSX3("E5_VALPAG")[1]+2  ,/*lPixel*/,{|| }) 
TRCell():New(oSection2,"nSaldo"       ,"SE5",""                  ,PesqPict("SE5","E5_VALPAG") ,TamSX3("E5_VALPAG")[1]+2  ,/*lPixel*/,{|| ProcSaldo()})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados do Extrato Bancário |    
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection3 := TRSection():New(oReport,STR0028,{"SE5"},,,,,,.T.)//"Dados do Extrato Bancário"
oSection3:SetTotalInLine(.F.) 

TRCell():New(oSection3,"dData"        ,"SE5",RetTitle("E5_DTCRED")      ,PesqPict("SE5","E5_DTCRED")   ,TamSX3("E5_DTCRED")[1]+2    ,/*lPixel*/,{|| SE5->E5_DTCRED})
TRCell():New(oSection3,"cNumChk"      ,"SE5",STR0036                  ,PesqPict("SE5","E5_NUMCHEQ"),TamSX3("E5_NUMCHEQ")[1]+2 ,/*lPixel*/,{|| SE5->E5_NUMCHEQ})
TRCell():New(oSection3,"cOperacao"    ,"SE5",STR0042                  ,PesqPict("SE5","E5_HISTORI"),TamSX3("E5_HISTORI")[1]-80,/*lPixel*/,{|| Substr(SE5->E5_HISTORI,1,40)})
If SE5->E5_TPMOV == "4"
	TRCell():New(oSection3,"cDocumento"  ,"SE5",STR0037               ,PesqPict("SE5","E5_NUMCHEQ"),TamSX3("E5_NUMCHEQ")[1]+2 ,/*lPixel*/,{|| SE5->E5_NUMCHEQ})
Else
	TRCell():New(oSection3,"cDocumento"  ,"SE5",STR0037               ,PesqPict("SE5","E5_NUM")    ,TamSX3("E5_NUM")[1]+7     ,/*lPixel*/,{|| SE5->E5_NUM + "-" + SE5->E5_SERIE + "-" + SE5->E5_PARCELA})
Endif
TRCell():New(oSection3,"cPessoa"      ,"SE5",STR0038                  ,PesqPict("SA1","A1_NOME")   ,TamSX3("A1_NOME")[1]-60   ,/*lPixel*/,{|| Substr(Posicione("SA1", 1, SE5->E5_PESSOA, "A1_NOME"),1,40) })
TRCell():New(oSection3,"cCategoria"   ,"SE5",RetTitle("E5_CODCAT")    ,PesqPict("SE5","E5_CODCAT") ,TamSX3("E5_CODCAT")[1]+7  ,/*lPixel*/,{|| Posicione("SED",1,SE5->E5_CODCAT,"ED_DESCRI")})
TRCell():New(oSection3,"nValEntr"     ,"SE5",STR0029                  ,PesqPict("SE5","E5_VALPAG") ,TamSX3("E5_VALPAG")[1]+2  ,/*lPixel*/,{|| Iif( SE5->E5_RECPAG == "R",xMoeda(SE5->E5_VALPAG,1,MV_PAR06,SE5->E5_DTCRED),0)},"RIGHT",,"RIGHT")
TRCell():New(oSection3,"nValSaida"    ,"SE5",STR0030                  ,PesqPict("SE5","E5_VALPAG") ,TamSX3("E5_VALPAG")[1]+2  ,/*lPixel*/,{|| Iif( SE5->E5_RECPAG == "P",xMoeda(SE5->E5_VALPAG,1,MV_PAR06,SE5->E5_DTCRED),0)},"RIGHT",,"RIGHT") 
TRCell():New(oSection3,"nSaldo"       ,"SE5",STR0039                  ,PesqPict("SE5","E5_VALPAG") ,TamSX3("E5_VALPAG")[1]+2  ,/*lPixel*/,{|| nSaldoFin},"RIGHT",,"RIGHT")
//Totalizadores
oSection3:SetTotalText(STR0041)//"Totais de Entrada e Saída"
TRFunction():New(oSection3:Cell("nValEntr")	    ,/* cID */,"SUM",,"",PesqPict("SE5","E5_VALPAG"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection3:Cell("nValSaida")	,/* cID */,"SUM",,"",PesqPict("SE5","E5_VALPAG"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total do Saldo         |       
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection4 := TRSection():New(oReport,STR0040,{"SA6"},,,,,,.T.)//"Total do Saldo"
oSection4:SetTotalInLine(.F.)

TRCell():New(oSection4,"cEspaco"      ,"SE5",""      			 ,PesqPict("SE5","E5_DTCRED")   ,TamSX3("E5_DTCRED")[1]+2    ,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco1"      ,"SE5",""                  ,PesqPict("SE5","E5_NUMCHEQ"),TamSX3("E5_NUMCHEQ")[1]+2 ,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco2"      ,"SE5",""   				 ,PesqPict("SE5","E5_HISTORI"),TamSX3("E5_HISTORI")[1]-80,/*lPixel*/,{|| })
If SE5->E5_TPMOV == "4"
	TRCell():New(oSection4,"cEspaco3"  ,"SE5",""               ,PesqPict("SE5","E5_NUMCHEQ"),TamSX3("E5_NUMCHEQ")[1]+2 ,/*lPixel*/,{|| })
Else
	TRCell():New(oSection4,"cEspaco4"  ,"SE5",""               ,PesqPict("SE5","E5_NUM")    ,TamSX3("E5_NUM")[1]+7     ,/*lPixel*/,{|| })
Endif
TRCell():New(oSection4,"cTitulo"      ,"SE5",""                  ,PesqPict("SA1","A1_NOME")   ,TamSX3("A1_NOME")[1]-60   ,/*lPixel*/,{|| STR0040})
TRCell():New(oSection4,"cEspaco5"      ,"SE5",""    				 ,PesqPict("SE5","E5_CODCAT") ,TamSX3("E5_CODCAT")[1]+7  ,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco6"      ,"SE5",""                  ,PesqPict("SE5","E5_VALPAG") ,TamSX3("E5_VALPAG")[1]+2  ,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco7"      ,"SE5",""                  ,PesqPict("SE5","E5_VALPAG") ,TamSX3("E5_VALPAG")[1]+2  ,/*lPixel*/,{|| }) 
TRCell():New(oSection4,"nSaldo"       ,"SE5",""                  ,PesqPict("SE5","E5_VALPAG") ,TamSX3("E5_VALPAG")[1]+2  ,/*lPixel*/,{|| nSaldoFin})

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  13/02/12   º±±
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
Local oSec1 := oReport:Section(1)
Local oSec2 := oReport:Section(2)
Local oSec3 := oReport:Section(3)
Local oSec4 := oReport:Section(4)
Local nMoedaBco:= 1

Private cFilSE5 := ""

dbSelectArea("SA6")
dbSetOrder(1)
If DbSeek(xFilial("SA6")+mv_par01+mv_par02+mv_par03)
	If cPaisLoc != "BRA"
		nMoedaBco := Max(Val(SA6->A6_MOEDA),1)
	Endif
EndIf
dbSelectArea("SE5")
               
oSec1:Init()
oSec1:PrintLine()
oSec1:Finish()

// Procura saldo no SE8
DbSelectArea("SE8")
DbSetOrder(1)
DbSeek(xFilial("SE8")+MV_PAR01+MV_PAR02+MV_PAR03+DTOS(MV_PAR04),.T.)
DbSkip(-1) 
If Bof()
	nSaldoFin := 0
Else
	If xFilial("SE8")+MV_PAR01+MV_PAR02+MV_PAR03 == ;
		SE8->E8_FILIAL+SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA
		nSaldoFin := xMoeda(SE8->E8_VALOR,nMoedaBco,MV_PAR06,SE8->E8_DATA)
	EndIf
EndIf

oSec2:init()
oSec2:PrintLine()
oSec2:Finish()
	
DbSelectArea("SE5")                     
DbSetOrder(13)
DbSeek(xFilial("SE5")+MV_PAR01+MV_PAR02+MV_PAR03+DTOS(MV_PAR04),.t.)

cFilSE5 := xFilial("SE5")

oSec3:Init()
While SE5->E5_FILIAL == cFilSE5 .And. SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA ==;
 	  MV_PAR01+MV_PAR02+MV_PAR03 .and.;
 	  SE5->E5_DTCRED <= MV_PAR05 .and.;
 	  !Eof()  

	If SE5->E5_MOVBCO != "2"
		If SE5->E5_RECPAG == "R" //Recebimento = Entradas
			nSaldoFin += xMoeda(SE5->E5_VALPAG,1,MV_PAR06,SE5->E5_DTCRED)
		Else // Pagamentos = Saidas
			nSaldoFin -= xMoeda(SE5->E5_VALPAG,1,MV_PAR06,SE5->E5_DTCRED)
		EndIf
	
		oSec3:PrintLine()
	EndIf

	
	dbSkip()
EndDo
oSec3:Finish()
dbSelectArea("SE5")
dbSetOrder(1)

oSec4:Init()
If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
	oSec4:lEnabled:=.F.
EndIf
oSec4:PrintLine()
oSec4:Finish()

Roda()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C030IMP  ³ Autor ³ Wanderley Goncalves   ³ Data ³04.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio - Extrato                                        ³±±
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
Function  C030IMP()
                    
Local nLin 	   := 0
Local cBanco   := Criavar("SE5","E5_BANCO")
Local nSaldo   := nTotEnt := nTotSai := 0               
Local cCabec1  := STR0013+dtoc(MV_PAR04)+STR0014+dtoc(MV_PAR05)  //'Extrato Bancario entre '###' e '
Local nMoedaBco:= 1
Local oSetPrint := GetObjPrinter()
Private cFilSE5 := ""

//BANCO 999 - 1234567891123456789212345678931234567894    AGENCIA 99999    CONTA 1234567890              
//DATA         NUM.CHEQUE    OPERACAO                                DOCUMENTO             PESSOA                                   CATEGORIA                                ENTRADAS             SAIDAS               SALDO
//99/99/9999 123456789012345 123456789112345678921234567893123456789 1234567890123-123-12  1234567890123456789012345678901234567890 123456789012345678901234567890  99,999,999,999.99  99,999,999,999.99   99,999,999,999.99

dbSelectArea("SA6")
dbSetOrder(1)
If DbSeek(xFilial("SA6")+mv_par01+mv_par02+mv_par03)
	cBanco := SA6->A6_NOME
	If cPaisLoc != "BRA"
		nMoedaBco := Max(Val(SA6->A6_MOEDA),1)
	Endif
EndIf
dbSelectArea("SE5")

oSetPrint:SendPrtInfo()
               
nLin := Cabec(cCabec1,{||M1030CAB()},"","SM1C030")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "

@ nLin, 001 PSay STR0003  //'BANCO'
@ nLin, 007 PSay MV_PAR01
@ nLin, 011 PSay '-'
@ nLin, 013 PSay cBanco
@ nLin, 057 PSay STR0004  //'AGENCIA'
@ nLin, 065 PSay MV_PAR02
@ nLin, 080 PSay STR0005  //'CONTA'
@ nLin, 087 PSay MV_PAR03

nLin+= 2

// Procura saldo no SE8
DbSelectArea("SE8")
DbSetOrder(1)
DbSeek(xFilial("SE8")+MV_PAR01+MV_PAR02+MV_PAR03+DTOS(MV_PAR04),.t.)
DbSkip(-1) 
If Bof()
	nSaldo := 0
Else
	If xFilial("SE8")+MV_PAR01+MV_PAR02+MV_PAR03 == ;
		SE8->E8_FILIAL+SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA
		nSaldo := xMoeda(SE8->E8_VALOR,nMoedaBco,MV_PAR06,SE8->E8_DATA)
	EndIf
EndIf

// Imprime Saldo encontrado no SE8	            
@ nLin, 131 PSay STR0022 //"SALDO ATUAL.............:"
@ nLin, 202 PSay Transform(nSaldo,"@E 99,999,999,999.99")
nLin++
	
DbSelectArea("SE5")                     
DbSetOrder(13)
DbSeek(xFilial("SE5")+MV_PAR01+MV_PAR02+MV_PAR03+DTOS(MV_PAR04),.t.)

cFilSE5 := xFilial("SE5")
While SE5->E5_FILIAL == cFilSE5 .And. SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA ==;
 	  MV_PAR01+MV_PAR02+MV_PAR03 .and.;
 	  SE5->E5_DTCRED <= MV_PAR05 .and.;
 	  !Eof()  

//....o....1....o....2....o....3....o....4....o....5....o....6....o....7....o....8....o....9....o....0....o....1....o....2....o....3....o....4....o....5....o....6....o....7....o....8....o....9....o....2....o....1....
//DATA         NUM.CHEQUE    OPERACAO                                DOCUMENTO             PESSOA                                   CATEGORIA                                ENTRADAS             SAIDAS               SALDO
//99/99/9999 123456789012345 123456789112345678921234567893123456789 1234567890123-123-12  1234567890123456789012345678901234567890 123456789012345678901234567890  99,999,999,999.99  99,999,999,999.99   99,999,999,999.99
	If SE5->E5_MOVBCO != "2"
		nLin++
		If nLin > 60
			nLin := Cabec(cCabec1,{||M1030CAB()},"","SM1C030")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "	
		EndIf
		@ nLin, 001 PSay SE5->E5_DTCRED
	    
		If SE5->E5_TPMOV == "4"
			@ nLin, 012 PSay Space(15)
		Else
			@ nLin, 012 PSay Substr(SE5->E5_NUMCHEQ,1,15)
		Endif
		
		@ nLin, 028 PSay Substr(SE5->E5_HISTORI,1,40)
	
		If SE5->E5_TPMOV == "4"
			@ nLin, 068 PSay Substr(SE5->E5_NUMCHEQ,1,15)
		Else
			@ nLin, 068 PSay SE5->E5_NUM+"-"+SE5->E5_SERIE+"-"+SE5->E5_PARCELA
		Endif
	
		If !Empty(SE5->E5_PESSOA)
			SA1->(dbSetOrder(1))
			SA1->(dbSeek(xFilial("SA1")+SE5->E5_PESSOA))
			@ nLin, 090 PSay Substr(SA1->A1_NOME,1,40)
		EndIf 
		
		If !Empty(SE5->E5_CODCAT)
			SED->(dbSetOrder(1))
			SED->(dbSeek(xFilial("SED")+SE5->E5_CODCAT))
			@ nLin, 131 PSay Substr(SED->ED_DESCRI,1,30)
		EndIf  
		
		If SE5->E5_RECPAG == "R" //Recebimento = Entradas
			@ nLin, 163 PSay Transform(xMoeda(SE5->E5_VALPAG,1,MV_PAR06,SE5->E5_DTCRED),"@E 99,999,999,999.99")
			nSaldo += xMoeda(SE5->E5_VALPAG,1,MV_PAR06,SE5->E5_DTCRED)
			nTotEnt += xMoeda(SE5->E5_VALPAG,1,MV_PAR06,SE5->E5_DTCRED)
		Else // Pagamentos = Saidas
			@ nLin, 182 PSay Transform(xMoeda(SE5->E5_VALPAG,1,MV_PAR06,SE5->E5_DTCRED),"@E 99,999,999,999.99")
			nSaldo -= xMoeda(SE5->E5_VALPAG,1,MV_PAR06,SE5->E5_DTCRED)
			nTotSai += xMoeda(SE5->E5_VALPAG,1,MV_PAR06,SE5->E5_DTCRED)
		EndIf
		// Imprime saldo
		@ nLin, 202 PSay Transform(nSaldo,"@E 99,999,999,999.99")
	EndIf
	dbSkip()
EndDo
              
dbSelectArea("SE5")
dbSetOrder(1)
nLin += 3
If nLin > 60
	nLin := Cabec(cCabec1,{||M1030CAB()},"","SM1C030")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "	
EndIf

@ nLin, 131 PSay STR0023 //"ENTRADAS NO PERIODO.....:"
@ nLin, 163 PSay Transform(nTotEnt,"@E 99,999,999,999.99")
nLin++
If nLin > 60
	nLin := Cabec(cCabec1,{||M1030CAB()},"","SM1C030")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "	
EndIf
@ nLin, 131 PSay STR0024 //"SAIDAS NO PERIODO.......:"
@ nLin, 182 PSay Transform(nTotSai,"@E 99,999,999,999.99")
nLin++
nLin++

// Imprime Saldo Final
@ nLin, 131 PSay STR0027 //"SALDO FINAL.............:"
@ nLin, 202 PSay Transform(nSaldo,"@E 99,999,999,999.99")
nLin++
nLin++


Roda()                           

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M1030CAB ³ Autor ³ Wanderley Goncalves Jr³ Data ³ 20.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime linha detalhe                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M1030CAB()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function M1030CAB()
cString := " " + STR0026 //"DATA         NUM.CHEQUE    OPERACAO                                DOCUMENTO             PESSOA                                   CATEGORIA                                ENTRADAS             SAIDAS               SALDO"
//                    99/99/9999 123456789012345 123456789112345678921234567893123456789 1234567890123-123-12  1234567890123456789012345678901234567890 123456789012345678901234567890  99,999,999,999.99  99,999,999,999.99   99,999,999,999.99
Return (cString)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcSaldo ºAutor  ³Guilherme Spadaccia º Data ³  13/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Procura o saldo bancario atual                              ³±±
±±³          ³                                                            ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcSaldo()
Local nSaldo := 0

DbSelectArea("SE8")
DbSetOrder(1)
DbSeek(xFilial("SE8")+MV_PAR01+MV_PAR02+MV_PAR03+DTOS(MV_PAR04),.T.)
DbSkip(-1) 
If Bof()
	nSaldo := 0
Else
	If xFilial("SE8")+MV_PAR01+MV_PAR02+MV_PAR03 == ;
		SE8->E8_FILIAL+SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA
		nSaldo := xMoeda(SE8->E8_VALOR,1,MV_PAR06,SE8->E8_DATA)
	EndIf
EndIf
Return nSaldo
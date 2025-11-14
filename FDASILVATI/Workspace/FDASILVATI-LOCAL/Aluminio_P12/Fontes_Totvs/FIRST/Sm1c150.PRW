#INCLUDE "sm1c150.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1C150  ³ Autor ³ Marcelo Custodio      ³ Data ³09.10.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Titulos - Bordero                                          ³±±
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
Function SM1C150()
Local aPerg := {;
					{"M1C150","01","De Bordero         ?","¿De Bordero        ?","From Bordero       ?","mv_ch1","C",6,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""},;
					{"M1C150","02","Ate Bordero        ?","¿A  Bordero        ?","From Bordero       ?","mv_ch2","C",6,0,0,"G","","mv_par02","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","",""},;
					{"M1C150","03","Origem             ?","¿Orige             ?","Source             ?","mv_ch3","N",1,0,0,"C","","mv_par03","Ambos","Ambos","Ambos","","","Pagamento","Pagamento","Pagamento","","","Cobrança","Cobrança","Cobrança","","","","","","","","","","","",""},;
					{"M1C150","04","De Filial Origem   ?","¿De Fil. Orig.     ?","To Fil. Orig.      ?","mv_ch4","C",4,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","CAD"},;
					{"M1C150","05","Ate Filial Origem  ?","¿A  Fil. Orig.     ?","From Fil. Orig.    ?","mv_ch5","C",4,0,0,"G","","mv_par05","","","","ZZ","","","","","","","","","","","","","","","","","","","","","CAD"},;
					{"M1C150","06","Imprimir Detalhes  ?","¨Imprimir Detalhes ?","Print Details      ?","mv_ch6","N",1,0,1,"C","","mv_par06","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""},;
					{"M1C150","07","Agrupar por Banco  ?","Agrupar por Banco  ?","Agrupar por Banco  ?","mv_ch7","N",1,0,2,"C","","mv_par07","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""}}
				
CreateSX1(aPerg)

Private nLimite:= 190

Pergunte("M1C150",.F.)


If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M1C150")
	oReport:PrintDialog()
Else 
	
	SetPrint("SM1C150",STR0001,"M1C150",220,.F.,.T.) //'Titulos a Receber - Bordero'
	
	SetDefault()
	
	RptStatus({|lEnd| C150IMP(@lEnd)},STR0001)  //'Titulos a Receber - Bordero'
	
	EndPrint()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  08/03/12   º±±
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
Local oSection5

oReport:= TReport():New("SM1C150",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Titulos a Receber - Bordero"

oReport:SetLandscape()      //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados Bordero                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1)
oSection1 := TRSection():New(oReport,STR0017,{""},,,,,,.F.)//"Dados Bordero" 
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)

TRCell():New(oSection1,"cPagaReceb"     ,"",""                           ,/*Picture*/             ,10                ,/*lPixel*/,{|| "" })
TRCell():New(oSection1,"cBordero"       ,"",StrTran(STR0009,":","")      ,/*Picture*/             ,10                ,/*lPixel*/,{|| "" })
TRCell():New(oSection1,"dData"          ,"",StrTran(STR0010,":","")      ,/*Picture*/             ,18                ,/*lPixel*/,{|| "" })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados da Empresa             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(2)
oSection2 := TRSection():New(oReport,STR0018,{""},,,,,,.F.)//"Dados da Empresa" 
oSection2:SetTotalInLine(.F.)
oSection2:SetLineStyle(.T.)

TRCell():New(oSection2,"cEmpresa"       ,"",""                           ,/*Picture*/             ,80                ,/*lPixel*/,{|| "" })
oSection2:Cell("cEmpresa"):SetCellBreak(.T.)
oSection2:Cell("cEmpresa"):HideHeader()
TRCell():New(oSection2,"cEndereco"      ,"",""                           ,/*Picture*/             ,80                ,/*lPixel*/,{|| "" })
oSection2:Cell("cEndereco"):SetCellBreak(.T.)
oSection2:Cell("cEndereco"):HideHeader()
TRCell():New(oSection2,"cBairroEst"     ,"",""                           ,/*Picture*/             ,80                ,/*lPixel*/,{|| "" })
oSection2:Cell("cBairroEst"):SetCellBreak(.T.)
oSection2:Cell("cBairroEst"):HideHeader()
TRCell():New(oSection2,"cCNPJ"          ,"",""                           ,/*Picture*/             ,80                ,/*lPixel*/,{|| "" })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados do Banco               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(3)
oSection3 := TRSection():New(oReport,STR0019,{"SA6"},,,,,,.F.)//"Dados do banco" 
oSection3:SetTotalInLine(.F.)
oSection3:SetLineStyle(.T.)

TRCell():New(oSection3,"cBanco"         ,"SA6",StrTran(STR0012,":","")       ,PesqPict("SA6","A6_BANCO")   ,TamSX3("A6_BANCO")[1]+1   ,/*lPixel*/,{|| SEN->EN_BANCO })
TRCell():New(oSection3,"cAgencia"       ,"SA6",StrTran(STR0013,":","")       ,PesqPict("SA6","A6_AGENCIA") ,TamSX3("A6_AGENCIA")[1]+1 ,/*lPixel*/,{|| SEN->EN_AGENCIA })
TRCell():New(oSection3,"cConta"         ,"SA6",StrTran(STR0014,":","")       ,PesqPict("SA6","A6_CONTA")   ,TamSX3("A6_CONTA")[1]+1   ,/*lPixel*/,{|| SEN->EN_CONTA })
TRCell():New(oSection3,"cNomeBanc"      ,"SA6",""                            ,PesqPict("SA6","A6_NOME")    ,TamSX3("A6_NOME")[1]+1    ,/*lPixel*/,{|| POSICIONE("SA6",1,SEN->EN_BANCO+SEN->EN_AGENCIA,"A6_NOME") })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Título a Receber             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(4)
oSection4 := TRSection():New(oReport,STR0020,{"SE1"},,,,,,.T.)//"Título a Receber" 
oSection4:SetTotalInLine(.F.)
oSection4:SetLineBreak(.T.)

TRCell():New(oSection4,"cNum"           ,"SE1",STR0022                       ,PesqPict("SE1","E1_NUM")    ,TamSX3("E1_NUM")[1]     ,/*lPixel*/,{|| SE1->E1_NUM},)
TRCell():New(oSection4,"cParc"          ,"SE1",STR0023                       ,PesqPict("SE1","E1_PARCELA"),TamSX3("E1_PARCELA")[1] ,/*lPixel*/,{|| SE1->E1_PARCELA },)
TRCell():New(oSection4,"cNome"          ,"SE1",STR0024                       ,PesqPict("SE1","E1_NOME")   ,TamSX3("E1_NOME")[1]    ,/*lPixel*/,{|| SE1->E1_NOME },)
TRCell():New(oSection4,"cCategoria"     ,"SE1",STR0025                       ,PesqPict("SE1","E1_CODCAT") ,TamSX3("E1_CODCAT")[1]  ,/*lPixel*/,{|| Mascara(SE1->E1_CODCAT) },"RIGHT",,"RIGHT")
TRCell():New(oSection4,"dEmissao"       ,"SE1",STR0026                       ,PesqPict("SE1","E1_EMISSAO"),TamSX3("E1_CODCAT")[1]  ,/*lPixel*/,{|| SE1->E1_EMISSAO },"RIGHT",,"RIGHT")
TRCell():New(oSection4,"dVencto"        ,"SE1",STR0027                       ,PesqPict("SE1","E1_VENCTO") ,TamSX3("E1_VENCTO")[1]  ,/*lPixel*/,{|| SE1->E1_VENCTO },"RIGHT",,"RIGHT")
TRCell():New(oSection4,"dVenctoR"       ,"SE1",STR0028                       ,PesqPict("SE1","E1_VENCREA"),TamSX3("E1_VENCREA")[1] ,/*lPixel*/,{|| SE1->E1_VENCREA },"RIGHT",,"RIGHT")
TRCell():New(oSection4,"nValor"         ,"SE1",STR0029                       ,PesqPict("SE1","E1_VALOR"  ),TamSX3("E1_VALOR")[1]   ,/*lPixel*/,{|| SE1->E1_VALOR },"RIGHT",,"RIGHT")
TRCell():New(oSection4,"nSaldo"         ,"SE1",STR0030                       ,PesqPict("SE1","E1_SALDO"  ),TamSX3("E1_SALDO")[1]   ,/*lPixel*/,{|| SE1->E1_SALDO },"RIGHT",,"RIGHT")
TRCell():New(oSection4,"cFilOri"        ,"SE1",STR0031                       ,PesqPict("SE1","E1_FILORIG"),TamSX3("E1_FILORIG")[1] ,/*lPixel*/,{|| SE1->E1_FILORIG },"RIGHT",,"RIGHT")
If MV_PAR06 == 1
	oSection4:Cell("cFilOri"):SetCellBreak(.T.)
	TRCell():New(oSection4,"cEspacop"        ,"SA1",""                            ,/*Picture*/               ,80                           ,/*lPixel*/,{||""})
	TRCell():New(oSection4,"cEspaco"        ,"SA1",""                            ,/*Picture*/               ,14                           ,/*lPixel*/,)
	TRCell():New(oSection4,"cCGC"           ,"SA1",STR0032                       ,PesqPict("SA1","A1_CGC")  ,TamSX3("A1_CGC")[1]+1        ,/*lPixel*/,)
	oSection4:Cell("cCGC"):HideHeader()
	TRCell():New(oSection4,"cTel"           ,"SA1",STR0033                       ,PesqPict("SA1","A1_FONE") ,TamSX3("A1_FONE")[1]+1       ,/*lPixel*/,)
	oSection4:Cell("cTel"):HideHeader()
	TRCell():New(oSection4,"cEndereco"      ,"SA1",STR0034                       ,PesqPict("SA1","A1_END")  ,Len(Alltrim(SA1->A1_END))+5  ,/*lPixel*/,)
	oSection4:Cell("cEndereco"):HideHeader()
	TRCell():New(oSection4,"cMunUf"         ,"SA1",STR0035                       ,PesqPict("SA1","A1_MUN")  ,Len(Alltrim(SA1->A1_MUN))+3  ,/*lPixel*/,)
	oSection4:Cell("cMunUf"):HideHeader()
	TRCell():New(oSection4,"cEst"           ,"SA1","Estado"                      ,PesqPict("SA1","A1_EST")  ,TamSX3("A1_EST")[1]+3        ,/*lPixel*/,)
	oSection4:Cell("cEst"):HideHeader()
	TRCell():New(oSection4,"cCEP"           ,"SA1",STR0036                       ,PesqPict("SA1","A1_CEP")  ,TamSX3("A1_CEP")[1]          ,/*lPixel*/,)
	oSection4:Cell("cCEP"):HideHeader()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Título a Pagar               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(5)
oSection5 := TRSection():New(oReport,STR0037,{"SE2"},,,,,,.T.)//"Título a Pagar" 
oSection5:SetTotalInLine(.F.)
oSection5:SetLineBreak(.T.)

TRCell():New(oSection5,"cNum"           ,"SE2",STR0022                       ,PesqPict("SE1","E1_NUM")      ,TamSX3("E1_NUM")[1]    ,/*lPixel*/,{|| SE2->E2_NUM},)
oSection5:Cell("cNum"):HideHeader()
TRCell():New(oSection5,"cParc"          ,"SE2",STR0023                       ,PesqPict("SE1","E1_PARCELA") ,TamSX3("E1_PARCELA")[1] ,/*lPixel*/,{|| SE2->E2_PARCELA },)
oSection5:Cell("cParc"):HideHeader()
TRCell():New(oSection5,"cNome"          ,"SE2",STR0024                       ,PesqPict("SE1","E1_NOME")    ,TamSX3("E1_NOME")[1]    ,/*lPixel*/,{|| SE2->E2_NOME },)
oSection5:Cell("cNome"):HideHeader()
TRCell():New(oSection5,"cCategoria"     ,"SE2",STR0025                       ,PesqPict("SE1","E1_CODCAT") ,TamSX3("E1_CODCAT")[1]   ,/*lPixel*/,{|| Mascara(SE2->E2_CODCAT) },"RIGHT",,"RIGHT")
oSection5:Cell("cCategoria"):HideHeader()
TRCell():New(oSection5,"dEmissao"       ,"SE2",STR0026                       ,PesqPict("SE1","E1_EMISSAO"),TamSX3("E1_CODCAT")[1]   ,/*lPixel*/,{|| SE2->E2_EMISSAO},"RIGHT",,"RIGHT")
oSection5:Cell("dEmissao"):HideHeader()
TRCell():New(oSection5,"dVencto"        ,"SE2",STR0027                       ,PesqPict("SE1","E1_VENCTO") ,TamSX3("E1_VENCTO")[1]   ,/*lPixel*/,{|| SE2->E2_VENCTO },"RIGHT",,"RIGHT")
oSection5:Cell("dVencto"):HideHeader()
TRCell():New(oSection5,"dVenctoR"       ,"SE2",STR0028                       ,PesqPict("SE1","E1_VENCREA"),TamSX3("E1_VENCREA")[1]  ,/*lPixel*/,{|| SE2->E2_VENCREA },"RIGHT",,"RIGHT")
oSection5:Cell("dVenctoR"):HideHeader()
TRCell():New(oSection5,"nValor"         ,"SE2",STR0029                       ,PesqPict("SE1","E1_VALOR"  ),TamSX3("E1_VALOR")[1]    ,/*lPixel*/,{|| SE2->E2_VALOR },"RIGHT",,"RIGHT")
oSection5:Cell("nValor"):HideHeader()
TRCell():New(oSection5,"nSaldo"         ,"SE2",STR0030                       ,PesqPict("SE1","E1_SALDO"  ),TamSX3("E1_SALDO")[1]    ,/*lPixel*/,{|| SE2->E2_SALDO },"RIGHT",,"RIGHT")
oSection5:Cell("nSaldo"):HideHeader()
TRCell():New(oSection5,"cFilOri"        ,"SE2",STR0031                       ,PesqPict("SE1","E1_FILORIG"),TamSX3("E1_FILORIG")[1]  ,/*lPixel*/,{|| SE2->E2_FILORIG },"RIGHT",,"RIGHT")
oSection5:Cell("cFilOri"):HideHeader()
If MV_PAR06 == 1
	oSection5:Cell("cFilOri"):SetCellBreak(.T.)
	TRCell():New(oSection5,"cEspacop"        ,"SA1",""                            ,/*Picture*/               ,80                           ,/*lPixel*/,{||""})
	TRCell():New(oSection5,"cEspaco"        ,"SA1",""                            ,/*Picture*/               ,14                           ,/*lPixel*/,)	
	TRCell():New(oSection5,"cCGC"           ,"SA1",STR0032                       ,PesqPict("SA1","A1_CGC")  ,TamSX3("A1_CGC")[1]+1       ,/*lPixel*/,)
	oSection5:Cell("cCGC"):HideHeader()
	TRCell():New(oSection5,"cTel"           ,"SA1",STR0033                       ,PesqPict("SA1","A1_FONE") ,TamSX3("A1_FONE")[1]+1      ,/*lPixel*/,)
	oSection5:Cell("cTel"):HideHeader()
	TRCell():New(oSection5,"cEndereco"     ,"SA1",STR0034                       ,PesqPict("SA1","A1_END")   ,Len(Alltrim(SA1->A1_END))+4 ,/*lPixel*/,)
	oSection5:Cell("cEndereco"):HideHeader()
	TRCell():New(oSection5,"cMunUf"         ,"SA1",STR0035                       ,PesqPict("SA1","A1_MUN")  ,Len(Alltrim(SA1->A1_MUN))+3 ,/*lPixel*/,)
	oSection5:Cell("cMunUf"):HideHeader()
	TRCell():New(oSection5,"cEst"           ,"SA1",STR0038                        ,PesqPict("SA1","A1_EST")  ,TamSX3("A1_EST")[1]+3      ,/*lPixel*/,)
	oSection5:Cell("cEst"):HideHeader()
	TRCell():New(oSection5,"cCEP"           ,"SA1",STR0036                       ,PesqPict("SA1","A1_CEP")   ,TamSX3("A1_CEP")[1]        ,/*lPixel*/,)
	oSection5:Cell("cCEP"):HideHeader()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totais                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(6)
oSection6 := TRSection():New(oReport,STR0021,{""},,,,,,.F.)//"Totais" 
oSection6:SetTotalInLine(.F.)
oSection6:SetLineStyle(.T.)

TRCell():New(oSection6,"nTotValBord"    ,"",StrTran(STR0002,":","")     ,PesqPict("SE1","E1_VALOR")  ,TamSX3("E1_VALOR")[1]     ,/*lPixel*/,{|| "" })
oSection6:Cell("nTotValBord"):SetCellBreak(.T.)
TRCell():New(oSection6,"nTotSalBord"    ,"",StrTran(STR0003,":","")     ,PesqPict("SE1","E1_SALDO")  ,TamSX3("E1_SALDO")[1]     ,/*lPixel*/,{|| "" })

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  08/03/12   º±±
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
Local oSec2      := oReport:Section(2)
Local oSec3      := oReport:Section(3)
Local oSec4      := oReport:Section(4)//Recebimento
Local oSec5      := oReport:Section(5)//Pagamento
Local oSec6      := oReport:Section(6)
Local aCadFil    := {}
Local cFilter    := ""
Local cOrdem     := ""
Local cContaAtu  := ""
Local cContaNew  := ""
Local lRet       := .T.
Local cFilSEN    := ""
Local cNumBord   := ""
Local nTotValBor := 0
Local nTotSalBor := 0
Local nTotVal    := 0
Local nTotSal    := 0
Local lPrimer    := .T.

If MV_PAR06 == 1
	dbSelectArea("SA1")
	dbSetOrder(1)
	
	aCadFil := FWFilManut(cFilAnt) //Array com dados da filial.

EndIf

dbSelectArea("SEN")
dbSetorder(3)//EN_FILIAL+EN_NUMBOR+EN_PESSOA+EN_NUM+EN_PARCELA+EN_TIPO+EN_SERIE
cFilter:= "EN_FILIAL =='"+xFilial("SEN")+"'" + ".And. EN_NUMBOR>= '"+MV_PAR01+"' .And. EN_NUMBOR<='"+MV_PAR02+"'"

ApplyFilter(cFilter, "SEN")
dbGoTop()

If MV_PAR07 == 1 .And. MV_PAR06 == 2// SIM
	lRet    := .F.
	cOrdem  := "EN_BANCO+EN_AGENCIA+EN_CONTA"
	cNomArq := CriaTrab(,.F.)
EndIf

oSec4:Init()
cFilSEN := xFilial("SEN")
While SEN->EN_FILIAL == cFilSEN .And. SEN->( !Eof() ) .And. SEN->EN_NUMBOR <= MV_PAR02 

	If MV_PAR03 != 1 
		If SEN->EN_CART == If(MV_PAR03==2,"1","2")
			SEN->(dbSkip())
			Loop
		EndIf
	EndIf
	
	If (SEN->EN_FILORIG >= mv_par04 .And. SEN->EN_FILORIG <= mv_par05)	
		If cNumBord != SEN->EN_NUMBOR .And. lRet 
			If  nTotSalBor != 0 .OR. nTotValBor != 0 
				oSec6:Init()
				If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
					oSec6:lEnabled:=.F.
				EndIf
				oSec6:Cell("nTotValBord"):SetValue(nTotValBor)
				oSec6:Cell("nTotSalBord"):SetValue(nTotSalBor)
				oSec6:PrintLine()
				oSec6:Finish()
				oReport:ThinLine()
				nTotValBor := 0
				nTotSalBor := 0
			EndIF
			cNumBord := SEN->EN_NUMBOR
			lPrimer  := .T.
		EndIf
	
		If  MV_PAR06 == 2 .And. MV_PAR07 == 1//Agrupar por banco
		
			cContaNew := SEN->(EN_BANCO+EN_AGENCIA+EN_CONTA)
			If cNumBord != SEN->EN_NUMBOR
				If ((nTotValBor != 0 .OR. nTotValBor != 0) .And. cContaAtu <> cContaNew)  .Or. !lPrimer
					oSec6:Init()
					If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
						oSec6:lEnabled:=.F.
					EndIf
					oSec6:Cell("nTotValBord"):SetValue(nTotValBor)
					oSec6:Cell("nTotSalBord"):SetValue(nTotSalBor)
					oSec6:PrintLine()
					oSec6:Finish()
					oReport:ThinLine()
				EndIf

				If  (nTotVal != 0 .OR. nTotSal != 0) .And. cContaAtu <> cContaNew							
					If MV_PAR07 == 1                                             
						oSec6:Init()
						If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
							oSec6:lEnabled:=.F.
						EndIf
						oSec6:Cell("nTotValBord"):SetTitle(StrTran(STR0015,":",""))
						oSec6:Cell("nTotValBord"):SetValue(nTotVal)
						oSec6:Cell("nTotSalBord"):SetTitle(StrTran(STR0016,":",""))
						oSec6:Cell("nTotSalBord"):SetValue(nTotSal)
						oSec6:PrintLine()
						oSec6:Cell("nTotValBord"):SetTitle(StrTran(STR0002,":",""))
						oSec6:Cell("nTotSalBord"):SetTitle(StrTran(STR0003,":",""))
						oSec6:Finish()
						oReport:ThinLine()
					EndIf
					nTotVal := 0
					nTotSal := 0
				EndIF
				If cNumBord <> SEN->EN_NUMBOR
					nTotValBor := 0
					nTotSalBor := 0
				EndIf				
				cNumBord := SEN->EN_NUMBOR
				lPrimer  := .T.		
			EndIf
			If cContaAtu <> cContaNew	 
	
				oSec3:Init()
				oSec3:PrintLine()
				oSec3:Finish()				
			EndIf	
			cContaAtu  := SEN->(EN_BANCO+EN_AGENCIA+EN_CONTA)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Título a Receber             |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SEN->EN_CART == "1" 
			SE1->(dbSetOrder(1))
			If SE1->(dbSeek(xFilial("SE1")+SEN->EN_NUM+SEN->EN_PARCELA+SEN->EN_TIPO+SEN->EN_PESSOA+SEN->EN_SERIE))
				If lPrimer
					oSec1:Init()
					oSec1:Cell("cPagaReceb"):SetValue(StrTran(STR0004,":",""))
					oSec1:Cell("cBordero"):SetValue(SEN->EN_NUMBOR)
					If MV_PAR06 == 1
						oSec1:Cell("dData"):SetValue(Iif(MV_PAR06 == 1, DTOC(SEN->EN_DATABOR), ""))
					Else
						oSec1:Cell("dData"):Disable()
					EndIf
					oSec1:PrintLine()
					oSec1:Finish()
					
					If MV_PAR06 == 1 //Detalhe
						oSec2:Init()
						oSec2:Cell("cEmpresa"):SetValue(aCadFil[3][1][1])
						oSec2:Cell("cEndereco"):SetValue(aCadFil[3][1][3])
						oSec2:Cell("cBairroEst"):SetValue(AllTrim(aCadFil[3][1][7]) + " - " + aCadFil[3][1][8])
						oSec2:Cell("cCNPJ"):SetValue(STR0039 + ": " + aCadFil[3][1][4])
						oSec2:PrintLine()
						oSec2:Finish()
						
						oSec3:Init()						
						oSec3:PrintLine()
						oSec3:Finish()
					EndIf
					lPrimer := .F.
				EndIf
				nTotVal    += SE1->E1_VALOR
				nTotSal    += SE1->E1_SALDO
				nTotValBor += SE1->E1_VALOR				
				nTotSalBor += SE1->E1_SALDO
				If MV_PAR06 == 1
					If SA1->( DbSeek(xFilial("SA1")+SE1->E1_PESSOA))
						oSec4:Cell("cCGC"):SetValue(SA1->A1_CGC +"/")
						oSec4:Cell("cTel"):SetValue(SA1->A1_FONE +"/")
						oSec4:Cell("cEndereco"):SetValue(SA1->A1_END +"/")
						oSec4:Cell("cMunUf"):SetValue(AllTrim(SA1->A1_MUN) + "-" )
						oSec4:Cell("cEst"):SetValue(SA1->A1_EST +"/")
						oSec4:Cell("cCEP"):SetValue(SA1->A1_CEP)
					EndIf
				EndIf
			
				oSec4:PrintLine()			
		   EndIf
		Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Título a Pagar               |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oSec5:Init()
			SE2->(dbSetOrder(1))
			If SE2->(dbSeek(xFilial("SE2")+SEN->EN_NUM+SEN->EN_PARCELA+SEN->EN_TIPO+SEN->EN_PESSOA+SEN->EN_SERIE))
				If lPrimer
					oSec1:Init()
					oSec1:Cell("cPagaReceb"):SetValue(StrTran(STR0007,":",""))
					oSec1:Cell("cBordero"):SetValue(SEN->EN_NUMBOR)
					If MV_PAR06 == 1
						oSec1:Cell("dData"):SetValue(Iif(MV_PAR06 == 1, DTOC(SEN->EN_DATABOR), ""))
					Else
						oSec1:Cell("dData"):Disable()
					EndIf
					oSec1:PrintLine()
					oSec1:Finish()
				
					If MV_PAR06 == 1
						oSec2:Init()
						oSec2:Cell("cEmpresa"):SetValue(aCadFil[3][1][1])
						oSec2:Cell("cEndereco"):SetValue(aCadFil[3][1][3])
						oSec2:Cell("cBairroEst"):SetValue(AllTrim(aCadFil[3][1][7]) + " - " + aCadFil[3][1][8])
						oSec2:Cell("cCNPJ"):SetValue(STR0039 + ": " + aCadFil[3][1][4])
						oSec2:PrintLine()
						oSec2:Finish()
						
						oSec3:Init()
						oSec3:Cell("cBanco"    ):SetValue(SEN->EN_BANCO)
						oSec3:Cell("cAgencia"  ):SetValue(SEN->EN_AGENCIA)
						oSec3:Cell("cConta"    ):SetValue(SEN->EN_CONTA)
						oSec3:Cell("cNomeBanc"):SetValue(POSICIONE("SA6",1,SEN->EN_BANCO+SEN->EN_AGENCIA,"A6_NOME"))
						oSec3:PrintLine()
						oSec3:Finish()
					EndIf
					lPrimer := .F.
				EndIf
	
				nTotVal    += SE2->E2_VALOR
				nTotSal    += SE2->E2_SALDO
				nTotValBor += SE2->E2_VALOR				
				nTotSalBor += SE2->E2_SALDO
				
				If MV_PAR06 == 1
					If SA1->( DbSeek(xFilial("SA1")+SE2->E2_PESSOA))
						oSec5:Cell("cCGC"):SetValue(SA1->A1_CGC +"/")
						oSec5:Cell("cTel"):SetValue(SA1->A1_FONE +"/")
						oSec5:Cell("cEndereco"):SetValue(SA1->A1_END +"/")
						oSec5:Cell("cMunUf"):SetValue(AllTrim(SA1->A1_MUN) + "-" )
						oSec5:Cell("cEst"):SetValue(SA1->A1_EST +"/")
						oSec5:Cell("cCEP"):SetValue(SA1->A1_CEP)
					EndIf
				EndIf
		
				oSec5:PrintLine()
		   EndIf
		EndIf
	EndIf
	SEN->(dbSkip())
EndDo
oSec5:Finish()
oSec4:Finish()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totais                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTotVal != 0 .OR. nTotSal != 0	
	oSec6:Init()
	If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
		oSec6:lEnabled:=.F.
	EndIf
	oSec6:Cell("nTotValBord"):SetValue(nTotValBor)
	oSec6:Cell("nTotSalBord"):SetValue(nTotSalBor)
	oSec6:PrintLine()
	oSec6:Finish()
	oReport:ThinLine()
    If MV_PAR06 == 2 .And. MV_PAR07 == 1
	    oSec6:Init()
	    If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec6:lEnabled:=.F.
		EndIf
	    oSec6:Cell("nTotValBord"):SetTitle(StrTran(STR0015,":",""))
		oSec6:Cell("nTotValBord"):SetValue(nTotVal)
		oSec6:Cell("nTotSalBord"):SetTitle(StrTran(STR0016,":",""))
		oSec6:Cell("nTotSalBord"):SetValue(nTotSal)
		oSec6:PrintLine()
		oSec6:Cell("nTotValBord"):SetTitle(StrTran(STR0002,":",""))
		oSec6:Cell("nTotSalBord"):SetTitle(StrTran(STR0003,":",""))
		oSec6:Finish()
		oReport:ThinLine()
	EndIf	
	nTotVal := 0
	nTotSal := 0
EndIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C150IMP  ³ Autor ³ Marcelo Custodio      ³ Data ³09.10.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Titulos por Bordero              ³±±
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
Function  C150IMP()

Local nLin       := 80             
Local nTotVal    := 0
Local nTotSal    := 0
Local nTotValBor := 0//Valor total do Borderô
Local nTotSalBor := 0//Saldo total do Borderô
Local cNumBord   := ""
Local cConta     := ""
Local lPrimer    := .T.
Local aCadFil    := {}
Local cContaAtu  := ""//Conta Atual
Local cContaNew  := ""//Conta Nova
Local cOrdem     := ""//"EN_BANCO+EN_AGENCIA+EN_CONTA"
Local cFilter    := ""
Local lRet       := .T.

Private cFilSEN    := ""

//Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo      Fil.Origem  
//XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXX  99/99/9999 99/99/9999 99/99/9999  99,999,999,999.99 99,999,999,999.99      XX

If MV_PAR06 == 1
	dbSelectArea("SA1")
	dbSetOrder(1)

	aCadFil		:= FWFilManut( cFilAnt )								//Array com dados da filial.
EndIf

dbSelectArea("SEN")
dbSetorder(3)//EN_FILIAL+EN_NUMBOR+EN_PESSOA+EN_NUM+EN_PARCELA+EN_TIPO+EN_SERIE
cFilter:= "EN_FILIAL =='"+xFilial("SEN")+"'"
cFilter+= ".And. EN_NUMBOR>= '"+MV_PAR01+"' .And. EN_NUMBOR<='"+MV_PAR02+"'"
SEN->( dbSetFilter({|| &cFilter },cFilter)  ) 
SEN->( dbGoTop() )

If MV_PAR07 == 1 .And. MV_PAR06 == 2// SIM
	lRet    := .F.
	cOrdem  := "EN_BANCO+EN_AGENCIA+EN_CONTA"
	cNomArq := CriaTrab(,.F.)

	IndRegua('SEN',cNomArq,cOrdem,,,"Seleccionando Registros...")
EndIf

cFilSEN := xFilial("SEN")
While SEN->EN_FILIAL == cFilSEN .And. SEN->( !Eof() ) .And. SEN->EN_NUMBOR <= MV_PAR02 
	If MV_PAR03 != 1 
		If SEN->EN_CART == If(MV_PAR03==2,"1","2")
			SEN->(dbSkip())
			Loop
		EndIf
	EndIf

	If (SEN->EN_FILORIG >= mv_par04 .And. SEN->EN_FILORIG <= mv_par05)
		If nLin > 60
			nLin := Cabec(,STR0006,"","SM1C150")+1//" Numero            Parc   Nome                                         Categoria                Emissao      Vencto.      Vencto.Real              Valor                  Saldo      Fil.Origem"
	    EndIf
	    
	   If cNumBord != SEN->EN_NUMBOR .And. lRet 
			If  nTotSalBor != 0 .OR. nTotValBor != 0 
				nLin++
				@ nLin,001 PSay STR0002 + Transform(nTotValBor,"@E 99,999,999,999.99")//"Valor Total do Bordero: "
				nLin++
				@ nLin,001 PSay STR0003 + Transform(nTotSalBor,"@E 99,999,999,999.99")//"Saldo Total do Bordero: "
				nTotValBor := 0
				nTotSalBor := 0
				nLin++
				@ nLin,001 PSAY Replicate("-",nLimite)
				nLin++
			EndIF
			cNumBord := SEN->EN_NUMBOR
			lPrimer  := .T.			
		EndIf 
		
		If  MV_PAR06 == 2 .And. MV_PAR07 == 1//Agrupar por banco
			cContaNew := SEN->(EN_BANCO+EN_AGENCIA+EN_CONTA)
			If cNumBord != SEN->EN_NUMBOR
				If ((nTotValBor != 0 .OR. nTotValBor != 0) .And. cContaAtu <> cContaNew)  .Or. !lPrimer
					nLin++
					@ nLin,001 PSay STR0002 + Transform(nTotValBor,"@E 99,999,999,999.99")//"Valor Total do Bordero: "
					nLin++
					@ nLin,001 PSay STR0003 + Transform(nTotSalBor,"@E 99,999,999,999.99")//"Saldo Total do Bordero: " 
					nLin++
				EndIf

				If  (nTotVal != 0 .OR. nTotSal != 0) .And. cContaAtu <> cContaNew							
					If MV_PAR07 == 1                                             
						nLin++
						@ nLin,001 PSay STR0015 +Space(3)+ Transform(nTotVal,"@E 99,999,999,999.99")//"Valor Total do Banco: "
						nLin++
						@ nLin,001 PSay STR0016 +Space(3)+ Transform(nTotSal,"@E 99,999,999,999.99")//"Saldo Total do Banco: "			
					EndIf
					nTotVal := 0
					nTotSal := 0
					nLin++
					@ nLin,001 PSAY Replicate("-",nLimite)
					nLin++
				EndIF
				If cNumBord <> SEN->EN_NUMBOR
					nTotValBor := 0
					nTotSalBor := 0
				EndIf				
				cNumBord := SEN->EN_NUMBOR
				lPrimer  := .T.				
			EndIf 
			If cContaAtu <> cContaNew	 
				cConta := 	STR0012 + SEN->EN_BANCO + STR0013 + SEN->EN_AGENCIA + STR0014 + SEN->EN_CONTA
	   			If SA6->( DbSeek(xFilial("SA6")+SEN->(EN_BANCO+EN_AGENCIA+EN_CONTA)))
					cConta += " " + SA6->A6_NOME
				EndIf		
				nLin++
				@ nLin,001 PSay cConta
				nLin++				
			EndIf	
			cContaAtu  := SEN->(EN_BANCO+EN_AGENCIA+EN_CONTA)	
		EndIf		
							
		If SEN->EN_CART == "1" 
			SE1->(dbSetOrder(1))
			If SE1->(dbSeek(xFilial("SE1")+SEN->EN_NUM+SEN->EN_PARCELA+SEN->EN_TIPO+SEN->EN_PESSOA+SEN->EN_SERIE))
				If lPrimer
					nLin++
					@ nLin,001 PSay 	STR0004 + " - " + STR0009 + SEN->EN_NUMBOR + ;
										Iif(MV_PAR06 == 1, STR0010 + DTOC(SEN->EN_DATABOR), "")//"COBRANÇA - Bordero: ""Data: "
					
					If MV_PAR06 == 1 //Detalhe
						nLin++
						nLin++
						@ nLin,001 PSay aCadFil[3][1][1]									//Nome 
						nLin++
						@ nLin,001 PSay aCadFil[3][1][3]									//Endereco 
						nLin++
						@ nLin,001 PSay AllTrim(aCadFil[3][1][7]) + " - " + aCadFil[3][1][8]//Cidade - Estado 
						nLin++
						@ nLin,001 PSay STR0011 + aCadFil[3][1][4]							//CNPJ 
						
						cConta := 	STR0012 + SEN->EN_BANCO + STR0013 + SEN->EN_AGENCIA + ;
									STR0014 + SEN->EN_CONTA

						If SA6->( DbSeek(xFilial("SA6")+SEN->(EN_BANCO+EN_AGENCIA+EN_CONTA)))
							cConta += " " + SA6->A6_NOME
						EndIf
						
						nLin++
						nLin++
						@ nLin,001 PSay cConta
					EndIf
					
					nLin++
					nLin++
					lPrimer := .F.
				EndIf
				@ nLin,001 PSay SE1->E1_NUM
				@ nLin,019 PSay SE1->E1_PARCELA
				@ nLin,026 PSay SE1->E1_NOME
				@ nLin,071 PSay Mascara(SE1->E1_CODCAT)
				@ nLin,096 PSay SE1->E1_EMISSAO
				@ nLin,109 PSay SE1->E1_VENCTO
				@ nLin,122 PSay SE1->E1_VENCREA
				@ nLin,135 PSay Transform(SE1->E1_VALOR,"@E 99,999,999,999.99")
				@ nLin,158 PSay Transform(SE1->E1_SALDO,"@E 99,999,999,999.99")
				@ nLin,181 PSay SE1->E1_FILORIG				
				nTotVal    += SE1->E1_VALOR
				nTotSal    += SE1->E1_SALDO
				nTotValBor += SE1->E1_VALOR				
				nTotSalBor += SE1->E1_SALDO
				nLin++
				If MV_PAR06 == 1
					If SA1->( DbSeek(xFilial("SA1")+SE1->E1_PESSOA))
						@ nLin,026 PSay 	SA1->A1_CGC + " / " + SA1->A1_FONE  + " / " + SA1->A1_END + " / " + ;
											AllTrim(SA1->A1_MUN) + " - " +SA1->A1_EST + " / " + Transform(SA1->A1_CEP,"@r 99999-999")
						nLin++
					EndIf
				EndIf
		   EndIf
		Else
			SE2->(dbSetOrder(1))
			If SE2->(dbSeek(xFilial("SE2")+SEN->EN_NUM+SEN->EN_PARCELA+SEN->EN_TIPO+SEN->EN_PESSOA+SEN->EN_SERIE))
				If lPrimer
					nLin++
					@ nLin,001 PSay 	STR0007 + " - " + STR0009 + SEN->EN_NUMBOR + ;
										Iif(MV_PAR06 == 1, STR0010 + DTOC(SEN->EN_DATABOR), "")//"PAGAMENTO - Bordero: ""Data: "

					If MV_PAR06 == 1
						nLin++
						nLin++
						aCadFil		:= FWFilManut( cFilAnt )								//Array com dados da filial.
						@ nLin,001 PSay aCadFil[3][1][1]									//Nome 
						nLin++
						@ nLin,001 PSay aCadFil[3][1][3]									//Endereco 
						nLin++
						@ nLin,001 PSay AllTrim(aCadFil[3][1][7]) + " - " + aCadFil[3][1][8]//Cidade - Estado 
						nLin++
						@ nLin,001 PSay "CNPJ " + aCadFil[3][1][4]							//CNPJ 

						cConta := 	STR0012 + SEN->EN_BANCO + STR0013 + SEN->EN_AGENCIA + ;
									STR0014 + SEN->EN_CONTA

						If SA6->( DbSeek(xFilial("SA6")+SEN->(EN_BANCO+EN_AGENCIA+EN_CONTA)))
							cConta += " " + SA6->A6_NOME
						EndIf
						
						nLin++
						nLin++
						@ nLin,001 PSay cConta
					EndIf

					nLin++
					nLin++
					lPrimer := .F.
				EndIf
				@ nLin,001 PSay SE2->E2_NUM
				@ nLin,019 PSay SE2->E2_PARCELA
				@ nLin,026 PSay SE2->E2_NOME
				@ nLin,071 PSay Mascara(SE2->E2_CODCAT)
				@ nLin,096 PSay SE2->E2_EMISSAO
				@ nLin,109 PSay SE2->E2_VENCTO
				@ nLin,122 PSay SE2->E2_VENCREA
				@ nLin,135 PSay Transform(SE2->E2_VALOR,"@E 99,999,999,999.99")
				@ nLin,158 PSay Transform(SE2->E2_SALDO,"@E 99,999,999,999.99")
				@ nLin,181 PSay SE2->E2_FILORIG			
				nTotVal    += SE2->E2_VALOR
				nTotSal    += SE2->E2_SALDO
				nTotValBor += SE2->E2_VALOR				
				nTotSalBor += SE2->E2_SALDO
				nLin++
				If MV_PAR06 == 1
					If SA1->( DbSeek(xFilial("SA1")+SE2->E2_PESSOA))
						@ nLin,026 PSay 	SA1->A1_CGC + " / " + SA1->A1_FONE  + " / " + SA1->A1_END + " / " + ;
											AllTrim(SA1->A1_MUN) + " - " +SA1->A1_EST + " / " + Transform(SA1->A1_CEP,"@r 99999-999")
						nLin++
					EndIf
				EndIf		
		   EndIf
		EndIf
	EndIf
   
	SEN->(dbSkip())
End

If nTotVal != 0 .OR. nTotSal != 0
	nLin++
	@ nLin,001 PSay STR0002 + Transform(nTotValBor,"@E 99,999,999,999.99")
	nLin++
	@ nLin,001 PSay STR0003 + Transform(nTotSalBor,"@E 99,999,999,999.99")
    If MV_PAR06 == 2 .And. MV_PAR07 == 1
		nLin+=2
		@ nLin,001 PSay STR0015+ Transform(nTotVal,"@E 99,999,999,999.99")//"Valor Total do Banco: "
		nLin++
		@ nLin,001 PSay STR0016+ Transform(nTotSal,"@E 99,999,999,999.99")//"Saldo Total do Banco: "			
	EndIf	
	nLin+=4
	nTotVal := 0
	nTotSal := 0
EndIF

Roda()

Return
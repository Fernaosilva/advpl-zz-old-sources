#Include "Protheus.ch" 
#INCLUDE "sm1c060.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…ão    ³ SM1C060  ³ Autor ³ Wanderley Goncalves   ³ Data ³22.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ã…o ³ Impressao do relatorio de Baixas                           ³±±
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
Function SM1C060()

Local aPerg     := {} 
aadd(aPerg,{"M1C060","01",STR0057,STR0057,STR0057,"mv_ch1","N",1,0,1,"C","","mv_par01","Data","Fecha","Date","","","Banco/Agencia","Banco/Agencia","Bank/Branch","","","Numero Titulo","Numero Titulo","Title Number","","","Cat.Financeira","Cat.Financeira","Cat.Financeira","","","","","","",""})
aadd(aPerg,{"M1C060","02",STR0058,STR0058,STR0058,"mv_ch2","D",8,0,0,"G","","mv_par02","","","","01/01/02","","","","","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","03",STR0059,STR0059,STR0059,"mv_ch3","D",8,0,0,"G","","mv_par03","","","","31/12/05","","","","","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","04",STR0060,STR0060,STR0060,"mv_ch4","C",3,0,0,"G","","mv_par04","","","","   ","","","","","","","","","","","","","","","","","","","","","A61"})
aadd(aPerg,{"M1C060","05",STR0061,STR0061,STR0061,"mv_ch5","C",3,0,0,"G","","mv_par05","","","","ZZZ","","","","","","","","","","","","","","","","","","","","","A61"})
aadd(aPerg,{"M1C060","06",STR0062,STR0062,STR0062,"mv_ch6","C",5,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","07",STR0063,STR0063,STR0063,"mv_ch7","C",5,0,0,"G","","mv_par07","","","","ZZZZZ","","","","","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","08",STR0064,STR0064,STR0064,"mv_ch8","C",10,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","09",STR0065,STR0065,STR0065,"mv_ch9","C",10,0,0,"G","","mv_par09","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","10",STR0066,STR0066,STR0066,"mv_chA","C",6,0,0,"G","","mv_par10","","","","      ","","","","","","","","","","","","","","","","","","","","","SA1"})
aadd(aPerg,{"M1C060","11",STR0067,STR0067,STR0067,"mv_chB","C",6,0,0,"G","","mv_par11","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"})
aadd(aPerg,{"M1C060","12",STR0068,STR0068,STR0068,"mv_chC","C",1,0,0,"G","","mv_par12","","",""," ","","","","","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","13",STR0069,STR0069,STR0069,"mv_chD","C",1,0,0,"G","","mv_par13","","","","Z","","","","","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","14",STR0070,STR0070,STR0070,"mv_chE","D",8,0,0,"G","","mv_par14","","","","01/01/02","","","","","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","15",STR0071,STR0071,STR0071,"mv_chF","D",8,0,0,"G","","mv_par15","","","","31/12/05","","","","","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","16",STR0072,STR0072,STR0072,"mv_chG","N",1,0,1,"C","","mv_par16","Pagamentos","Pagos","Payments","","","Recebimentos","Cobros","Receipts","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","17",STR0073,STR0073,STR0073,"mv_chH","N",1,0,1,"C","","mv_par17","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
aadd(aPerg,{"M1C060","18",STR0074,STR0074,STR0074,"mv_chI","N",1,0,1,"C","","mv_par18","Converter","Convertir","Convert","","","Nao Imprimir","No Imprimir","Do Not Print","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","19",STR0075,STR0075,STR0075,"mv_chJ","C",10,0,0,"G","","mv_par19","","","","","","","","","","","","","","","","","","","","","","","","","SED"})
aadd(aPerg,{"M1C060","20",STR0076,STR0076,STR0076,"mv_chK","C",10,0,0,"G","","mv_par20","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SED"})
aadd(aPerg,{"M1C060","21",STR0077,STR0077,STR0077,"mv_chL","C",4,0,0,"G","","mv_par21","","","","","","","","","","","","","","","","","","","","","","","","","CAD"})
aadd(aPerg,{"M1C060","22",STR0078,STR0078,STR0078,"mv_chM","C",4,0,0,"G","","mv_par22","","","","ZZ","","","","","","","","","","","","","","","","","","","","","CAD"})
aadd(aPerg,{"M1C060","23",STR0079,STR0079,STR0079,"mv_chN","N",1,0,0,"C","","mv_par23","Nao","Nao","Nao","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","24",STR0080,STR0080,STR0080,"mv_chO","C",4,0,0,"G","","mv_par24","","","","","","","","","","","","","","","","","","","","","","","","","CAD"})
aadd(aPerg,{"M1C060","25",STR0081,STR0081,STR0081,"mv_chP","C",4,0,0,"G","","mv_par25","","","","","","","","","","","","","","","","","","","","","","","","","CAD"})
aadd(aPerg,{"M1C060","26",STR0082,STR0082,STR0082,"mv_chQ","N",1,0,0,"C","","mv_par26","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","27","Filtrar Vendedor 1 ?","Filtrar Vendedor 1 ?","Filtrar Vendedor 1 ?","mv_chR","N",1,0,1, "C","" ,"mv_par27","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","28","Filtrar Vendedor 2 ?","Filtrar Vendedor 2 ?","Filtrar Vendedor 2 ?","mv_chS","N",1,0,1, "C","" ,"mv_par28","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","29","Filtrar Vendedor 3 ?","Filtrar Vendedor 3 ?","Filtrar Vendedor 3 ?","mv_chT","N",1,0,1, "C","" ,"mv_par29","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","30",STR0091,STR0091,STR0091,"mv_chU","N",1,0,0,"C","","mv_par30","Não imprimir","Não imprimir","Não imprimir","","","Imprimir","Imprimir","Imprimir","","","","","","","","","","","","","","","","",""})
aadd(aPerg,{"M1C060","31",STR0092,STR0092,STR0092,"mv_chV","N",1,0,0,"C","","mv_par31","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""})

CreateSX1(aPerg)

Pergunte("M1C060",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressão                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:= ReportDef("M1C060")
oReport:PrintDialog()
/*/COMENTADO PARA NÃO USAR SetPrint
If FindFunction("TRepInUse") .And. TRepInUse()
Else
	SetPrint("SM1C060",STR0030,"M1C060",220,.F.,.T.) //"Relatorio de Baixas - "
	
	SetDefault()
	
	RptStatus({|lEnd| C060IMP(@lEnd)},STR0030) //"Relatorio de Baixas - "
	
	EndPrint()
EndIf/*/

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} M1C060Temp
Constroi arquivo temporário
@author David Moraes
@since 08/11/2012
/*/
//-------------------------------------------------------------------
Static Function M1C060Temp(aArqTemp)
Local cIndE5     := ""
Local cIndice    := ""

cTemp      := CriaTrab(,.F.)
AAdd(aArqTemp,{"FILIAL"     ,"C",04,0})
AAdd(aArqTemp,{"NUM"        ,"C",09,0})
AAdd(aArqTemp,{"PARCELA"    ,"C",02,0})
AAdd(aArqTemp,{"TIPO"       ,"C",01,0})
AAdd(aArqTemp,{"PESSOA"     ,"C",06,0})
AAdd(aArqTemp,{"RECPAG"     ,"C",01,0})
AAdd(aArqTemp,{"SERIE"      ,"C",03,0})
AAdd(aArqTemp,{"BANCO"      ,"C",03,0})
AAdd(aArqTemp,{"AGENCIA"    ,"C",05,0})
AAdd(aArqTemp,{"CONTA"      ,"C",10,0})
AAdd(aArqTemp,{"DTBAIXA"    ,"D",08,0})
AAdd(aArqTemp,{"NUMCHEQ"    ,"C",15,0})
AAdd(aArqTemp,{"CODCAT"     ,"C",10,0})
AAdd(aArqTemp,{"VEND1"      ,"C",06,0})
AAdd(aArqTemp,{"VEND2"      ,"C",06,0})
AAdd(aArqTemp,{"VEND3"      ,"C",06,0})
AAdd(aArqTemp,{"HIST"       ,"C",120,0})
AAdd(aArqTemp,{"RECNO"      ,"N",12,0})
AAdd(aArqTemp,{"ORIGEM"     ,"C",7,0})
AAdd(aArqTemp,{"VALOR"      ,"N",17,0})
AAdd(aArqTemp,{"DTDIGIT"    ,"D",08,0})

//-- Cria Arquivo de Trabalho
DbCreate(cTemp,aArqTemp)
DbUseArea(.T.,,cTemp,cTemp,.F.,.F.)

//Prepara variáveis que compõem o índice
If MV_PAR26 == 1 .Or. MV_PAR16 == 1 
	cIndice := "FILIAL+"
ElseIf MV_PAR16 == 2
	cIndice := "FILIAL+VEND1+VEND2+VEND3+"
EndIf

If mv_par01 == 3
	cIndE5 := cIndice+"NUM+PARCELA+TIPO+PESSOA+RECPAG+SERIE"
ElseIf mv_par01 == 2
	cIndE5 := cIndice+"BANCO+AGENCIA+CONTA+NUM+PARCELA+TIPO+DTOS(DTBAIXA)"
ElseIf mv_par01 == 1
	cIndE5 := cIndice+"DTOS(DTBAIXA)+BANCO+AGENCIA+CONTA+NUMCHEQ"
Else
	cIndE5	:= cIndice+"CODCAT"
EndIf

IndRegua(cTemp,cTemp,cIndE5,,,STR0031)  //"Selecionando Registros..."

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PopTemp
Popula o temporário
@author David Moraes
@since 08/11/2012
/*/
//-------------------------------------------------------------------
Static Function PopTemp(lReport,oReport)
Local cFilter    := RetFiltro(lReport,oReport)
Local cCodVend1  := ""
Local cCodVend2  := ""
Local cCodVend3  := ""
Local cFiltChq   := ""
Local cCodCat    := ""
Local lImpChq    := mv_par30 == 2

DbSelectArea("SE1")
DbSetOrder(1)

DBSelectArea("SE5")
Set Filter To &cFilter
DBGoTop()

While SE5->(!EOF())
	
	RecLock(cTemp,.T.)
	(cTemp)->FILIAL   := SE5->E5_FILIAL
	(cTemp)->NUM      := SE5->E5_NUM
	(cTemp)->PARCELA  := SE5->E5_PARCELA
	(cTemp)->TIPO     := SE5->E5_TIPO
	(cTemp)->PESSOA   := SE5->E5_PESSOA
	(cTemp)->RECPAG   := SE5->E5_RECPAG
	(cTemp)->SERIE    := SE5->E5_SERIE
	(cTemp)->BANCO    := SE5->E5_BANCO
	(cTemp)->AGENCIA  := SE5->E5_AGENCIA
	(cTemp)->CONTA    := SE5->E5_CONTA
	(cTemp)->DTBAIXA  := SE5->E5_DATA
	(cTemp)->NUMCHEQ  := SE5->E5_NUMCHEQ
	(cTemp)->CODCAT   := SE5->E5_CODCAT
	(cTemp)->VEND1    := POSICIONE('SE1',1,SE5->(E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_SERIE),'E1_VEND1')
	(cTemp)->VEND2    := POSICIONE('SE1',1,SE5->(E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_SERIE),'E1_VEND2')
	(cTemp)->VEND3    := POSICIONE('SE1',1,SE5->(E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_SERIE),'E1_VEND3')
	
	If IsCobDesc() .And. SE5->E5_MOVBCO=="2"
		(cTemp)->HIST := STR0087//"BAIXADO APÓS RECEB DE COB DESC"
	Else
		(cTemp)->HIST     := SE5->E5_HISTORI
	EndIf
	(cTemp)->RECNO    := SE5->(Recno())//Guarda a posição do Registro atual	
	MsUnlock()

	SE5->(DbSkip())
EndDo

If lImpChq
	DBSelectArea("Z28")
	
	cFiltChq := "(Z28_STATUS != '7' .And. Z28_STATUS != '8') .And. "
	cFiltChq += "Z28_PESSOA >= '" + mv_par10 + "' .And. Z28_PESSOA <= '" + mv_par11 + "'"

	Set Filter To &(cFiltChq)
	DBGoTop()
	
	DBSelectArea("Z29")
	Set Filter To &(IIF(mv_par16 == 1, "(Z29_RECPAG $ 'P')", "(Z29_RECPAG $ 'R')"))
	DBSetOrder(1)
	
	While Z28->(!EOF())
		
		Z29->(DbSeek(Z28->(Z28_FILIAL+Z28_DOC)))
		
		While Z29->Z29_DOC == Z28->Z28_DOC
			cCodCat := GetCatSE(IIF(mv_par16 == 1, "SE2", "SE1"), AllTrim(Z29->(Z29_FILIAL+Z29_NUM+Z29_PARCEL+Z29_TIPO+Z29_PESSOA+Z29_SERIE+Z29_FILORIG)))
			If Z29->Z29_TIPO >= mv_par12 .And. Z29->Z29_TIPO <= mv_par13 .And. ;
				DtoS(Z29_DATA) >= DtoS(mv_par14) .And. DtoS(Z29_DATA) <= DtoS(mv_par15) .And. ;
				cCodCat >= mv_par19 .And. cCodCat <= mv_par20

				RecLock(cTemp,.T.)
				(cTemp)->FILIAL   := Z29->Z29_FILIAL
				(cTemp)->NUM      := Z29->Z29_NUM
				(cTemp)->PARCELA  := Z29->Z29_PARCEL
				(cTemp)->TIPO     := Z29->Z29_TIPO
				(cTemp)->PESSOA   := Z29->Z29_PESSOA
				(cTemp)->RECPAG   := Z29->Z29_RECPAG
				(cTemp)->SERIE    := Z29->Z29_SERIE
				(cTemp)->ORIGEM   := "CHEQUES"
				(cTemp)->VALOR    := Z29->Z29_VALOR
				(cTemp)->CODCAT   := cCodCat
				(cTemp)->DTDIGIT  := Z29->Z29_DATA
				(cTemp)->HIST     := "CHEQUE NÃO COMPENSADO"

			EndIf
			Z29->(DbSkip())
		EndDo
		
		Z28->(DbSkip())
	EndDo
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  28/02/12   º±±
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
Local oSec1	//Empresa
Local oSec2	//Titulos
Local oSec21	//Totais Parciais
Local oSec22	//Totais Filial
Local oSec23	//Totais Empresa
Local oSec24	//Totais Gerais
Local oSec3	//Vendedor
Local cTitulo    := STR0030+If(mv_par16==1,STR0019,STR0020)

oReport:= TReport():New("SM1C060",cTitulo,cPerg, {|oReport| ReportPrint(oReport)},cTitulo,,,,,.F.)//"Títulos a Receber"

oReport:SetLandscape()      //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Empresa                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1)
oSec1 := TRSection():New(oReport,STR0051,{},,,,,,.F.)//"Empresa"
oSec1:SetTotalInLine(.F.)
oSec1:SetLineStyle(.T.)
oSec1:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oSec1,"cEmpresa"	,"SE5","Empresa"		,PesqPict("SE5","E5_FILIAL")   ,TamSX3("E5_FILIAL")[1]+30	,/*lPixel*/,)//"Empresa"
oSec1:Cell("cEmpresa"  ):SetCellBreak(.T.)
TRCell():New(oSec1,"cFilial"	,"SE5","Filial"		,PesqPict("XX2","XX2_DSCFIL")	,TamSX3("XX2_DSCFIL" )[1]	,/*lPixel*/,)//"Filial"
oSec1:Cell("cFilial"  ):SetCellBreak(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Títulos                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1):section(1):section(1)
oSec2 := TRSection():New(oReport,STR0055,{"SE5"},,,,,,.T.)//"Títulos"
oSec2:SetTotalInLine(.F.)

TRCell():New(oSec2,"cNumTit"		,"SE5",STR0034						,PesqPict("SE5","E5_NUM")      ,9          ,/*lPixel*/,{|| (cTemp)->NUM})
TRCell():New(oSec2,"cParcela"		,"SE5",STR0053						,PesqPict("SE5","E5_PARCELA")  ,2          ,/*lPixel*/,{|| (cTemp)->PARCELA})
TRCell():New(oSec2,"cTipo"			,"SE5",STR0035						,PesqPict("SE5","E5_TIPO")     ,1          ,/*lPixel*/,{|| (cTemp)->TIPO})
TRCell():New(oSec2,"cPessoa"		,"SE5",STR0036						,PesqPict("SE5","E5_PESSOA")   ,6          ,/*lPixel*/,{|| (cTemp)->PESSOA})
TRCell():New(oSec2,"cNomPessoa"		,"SA1",STR0054						,PesqPict("SA1","A1_NOME")     ,35         ,/*lPixel*/,{|| Posicione("SA1",1,(cTemp)->PESSOA,"A1_NOME")})
TRCell():New(oSec2,"dVencto"		,"SE1",STR0038						,PesqPict("SE1","E1_VENCTO")   ,8          ,/*lPixel*/,{|| })
TRCell():New(oSec2,"cHistorico"		,"SE5",RetTitle("E5_HISTORI")		,PesqPict("SE5","E5_HISTORI")  ,30         ,/*lPixel*/,{|| Alltrim((cTemp)->HIST)})
oSec2:Cell("cHistorico"):SetCellBreak(.T.)
TRCell():New(oSec2,"dBaixa"			,"SE5",STR0040						,PesqPict("SE5","E5_DATA")     ,8          ,/*lPixel*/,{|| (cTemp)->DTBAIXA})
TRCell():New(oSec2,"nValOrig"		,"SE5",STR0048						,PesqPict("SE5","E5_VALPAG")   ,15         ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSec2,"nValPag"		,"SE5",STR0041						,PesqPict("SE5","E5_VALPAG")   ,15         ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSec2,"nIRRF"			,"SE5",STR0047						,PesqPict("SE5","E5_VALPAG")   ,15         ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSec2,"nAcrescimos"	,"SE5",STR0042						,PesqPict("SE5","E5_VALPAG")   ,15         ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSec2,"nDesconto"		,"SE5",STR0043						,PesqPict("SE5","E5_VALPAG")   ,15         ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSec2,"dDigit"			,"SE5",STR0044						,PesqPict("SE5","E5_DTDIGIT")  ,8          ,/*lPixel*/,{|| })
TRCell():New(oSec2,"cCodCat"		,"SE5",STR0045						,PesqPict("SE5","E5_CODCAT")   ,10         ,/*lPixel*/,{|| (cTemp)->CODCAT}) 
TRCell():New(oSec2,"cFilial"		,"SE5",RetTitle("E5_FILIAL")		,PesqPict("SE5","E5_FILORIG")  ,4          ,/*lPixel*/,{|| })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Parcial                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(2)
oSec21 := TRSection():New(oSec2,STR0056,{"SE5"},,,,,,.T.)//"Total Parcial"
oSec21:SetTotalInLine(.F.)

TRCell():New(oSec21,"cEspaco0"		,"SE5",""						,PesqPict("SE5","E5_NUM")		,10			,/*lPixel*/,{|| STR0032})
TRCell():New(oSec21,"cEspaco1"		,"SE5",""						,PesqPict("SE5","E5_PARCELA")	,2			,/*lPixel*/,{|| })
TRCell():New(oSec21,"cEspaco2"		,"SE5",""						,PesqPict("SE5","E5_TIPO")		,1			,/*lPixel*/,{|| })
TRCell():New(oSec21,"cEspaco3"		,"SE5",""						,PesqPict("SE5","E5_PESSOA")	,6			,/*lPixel*/,{|| })
TRCell():New(oSec21,"cEspaco4"		,"SA1",""						,PesqPict("SE5","A1_NOME")		,35			,/*lPixel*/,{|| })
TRCell():New(oSec21,"cEspaco5"		,"SE1",""						,PesqPict("SE1","E1_VENCTO")	,8			,/*lPixel*/,{|| })
TRCell():New(oSec21,"cEspaco6"		,"SE5",""						,PesqPict("SE5","E5_HISTORI")	,30			,/*lPixel*/,{|| })
TRCell():New(oSec21,"cEspaco7"		,"SE5",""						,PesqPict("SE5","E5_DATA")		,8			,/*lPixel*/,{|| })
TRCell():New(oSec21,"cTotPOrig"		,"SE5","			"			,PesqPict("SE5","E5_VALPAG")	,15			,/*lPixel*/,{||  })
TRCell():New(oSec21,"nTotPValPag"	,"SE5","			"			,PesqPict("SE5","E5_VALPAG")	,15			,/*lPixel*/,{||  })
TRCell():New(oSec21,"nTotPIRRF"		,"SE5","			"			,PesqPict("SE5","E5_VALPAG")	,15			,/*lPixel*/,{||  })
TRCell():New(oSec21,"nTotPAcresc"	,"SE5","         "			,PesqPict("SE5","E5_VALPAG")	,15			,/*lPixel*/,{||  })
TRCell():New(oSec21,"nTotPDesc"		,"SE5","         "			,PesqPict("SE5","E5_VALPAG")	,15			,/*lPixel*/,{||  })
TRCell():New(oSec21,"cEspaco8"		,"SE5","         "			,/*Picture*/					,8			,/*lPixel*/,{|| " " })
TRCell():New(oSec21,"cEspaco9"		,"SE5","         "			,/*Picture*/   				 	,10			,/*lPixel*/,{|| " " })
TRCell():New(oSec21,"cEspaco10"		,"SE5","         "			,/*Picture*/   				 	,4			,/*lPixel*/,{|| " " })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total da Filial              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(2)
oSec22 := TRSection():New(oSec2,STR0049,{"SE5"},,,,,,.T.)//"Total Filial"
oSec22:SetTotalInLine(.F.)

TRCell():New(oSec22,"cTitulo"		,"SE5",""                          ,PesqPict("SE5","E5_NUM")		,25			,/*lPixel*/,{|| STR0049})
TRCell():New(oSec22,"cEspaco1"		,"SE5",""                          ,PesqPict("SE5","E5_PARCELA")	,2			,/*lPixel*/,{|| })
TRCell():New(oSec22,"cEspaco2"		,"SE5",""                          ,PesqPict("SE5","E5_TIPO")		,1			,/*lPixel*/,{|| })
TRCell():New(oSec22,"cEspaco3"		,"SE5",""                          ,PesqPict("SE5","E5_PESSOA")		,6			,/*lPixel*/,{|| })
TRCell():New(oSec22,"cEspaco4"		,"SA1",""                          ,PesqPict("SE5","A1_NOME")		,20			,/*lPixel*/,{|| })
TRCell():New(oSec22,"cEspaco5"		,"SE1",""                          ,PesqPict("SE1","E1_VENCTO")		,8			,/*lPixel*/,{|| })
TRCell():New(oSec22,"cEspaco6"		,"SE5",""                          ,PesqPict("SE5","E5_HISTORI")	,30		,/*lPixel*/,{|| })
TRCell():New(oSec22,"cEspaco7"		,"SE5",""                          ,PesqPict("SE5","E5_DATA")		,8			,/*lPixel*/,{|| })
TRCell():New(oSec22,"cTotFOrig"		,"SE5","            "              ,PesqPict("SE5","E5_VALPAG")		,15			,/*lPixel*/,{|| })
TRCell():New(oSec22,"nTotFValPag"	,"SE5","            "              ,PesqPict("SE5","E5_VALPAG")		,15			,/*lPixel*/,{|| })
TRCell():New(oSec22,"nTotFIRRF"		,"SE5","            "              ,PesqPict("SE5","E5_VALPAG")		,15			,/*lPixel*/,{|| })
TRCell():New(oSec22,"nTotFAcresc"	,"SE5","            "              ,PesqPict("SE5","E5_VALPAG")		,15			,/*lPixel*/,{|| })
TRCell():New(oSec22,"nTotFDesc"		,"SE5","            "              ,PesqPict("SE5","E5_VALPAG")		,15			,/*lPixel*/,{|| })
TRCell():New(oSec22,"cEspaco8"		,"SE5","            "              ,/*Picture*/						,8			,/*lPixel*/,{|| " " })
TRCell():New(oSec22,"cEspaco9"		,"SE5","            "              ,/*Picture*/						,10			,/*lPixel*/,{|| " " })
TRCell():New(oSec22,"cEspaco10"		,"SE5","            "				,/*Picture*/					,4			,/*lPixel*/,{|| " " })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total da Empresa             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(2)
oSec23 := TRSection():New(oSec2,STR0050,{"SE5"},,,,,,.T.)//"Total Empresa"
oSec23:SetTotalInLine(.F.)

TRCell():New(oSec23,"cTitulo"		,"SE5",""                          ,PesqPict("SE5","E5_NUM")		,25			,/*lPixel*/,{|| STR0050 + " - " + cPCodEmp})
TRCell():New(oSec23,"cEspaco1"		,"SE5",""                          ,PesqPict("SE5","E5_PARCELA")	,2			,/*lPixel*/,{|| })
TRCell():New(oSec23,"cEspaco2"		,"SE5",""                          ,PesqPict("SE5","E5_TIPO")		,1			,/*lPixel*/,{|| })
TRCell():New(oSec23,"cEspaco3"		,"SE5",""                          ,PesqPict("SE5","E5_PESSOA")		,6			,/*lPixel*/,{|| })
TRCell():New(oSec23,"cEspaco4"		,"SA1",""                          ,PesqPict("SE5","A1_NOME")		,20			,/*lPixel*/,{|| })
TRCell():New(oSec23,"cEspaco5"		,"SE1",""                          ,PesqPict("SE1","E1_VENCTO")		,8			,/*lPixel*/,{|| })
TRCell():New(oSec23,"cEspaco6"		,"SE5",""                          ,PesqPict("SE5","E5_HISTORI")	,30			,/*lPixel*/,{|| })
TRCell():New(oSec23,"cEspaco7"		,"SE5",""                          ,PesqPict("SE5","E5_DATA")		,8			,/*lPixel*/,{|| })
TRCell():New(oSec23,"cTotEOrig"		,"SE5","            "              ,PesqPict("SE5","E5_VALPAG")		,15			,/*lPixel*/,{|| nTotEOrig })
TRCell():New(oSec23,"nTotEValPag"	,"SE5","            "              ,PesqPict("SE5","E5_VALPAG")		,15			,/*lPixel*/,{|| nTotEValPag })
TRCell():New(oSec23,"nTotEIRRF"		,"SE5","            "              ,PesqPict("SE5","E5_VALPAG")		,15			,/*lPixel*/,{|| nTotEIRRF })
TRCell():New(oSec23,"nTotEAcresc"	,"SE5","            "              ,PesqPict("SE5","E5_VALPAG")		,15			,/*lPixel*/,{|| nTotEAcresc })
TRCell():New(oSec23,"nTotEDesc"		,"SE5","            "              ,PesqPict("SE5","E5_VALPAG")		,15			,/*lPixel*/,{|| nTotEDesc })
TRCell():New(oSec23,"cEspaco8"		,"SE5","            "				,/*Picture*/					,8			,/*lPixel*/,{|| " " })
TRCell():New(oSec23,"cEspaco9"		,"SE5","            "				,/*Picture*/					,10			,/*lPixel*/,{|| " " })
TRCell():New(oSec23,"cEspaco10"		,"SE5","            "				,/*Picture*/					,4			,/*lPixel*/,{|| " " })


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Geral                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(5)
oSec24:= TRSection():New(oSec2,STR0033,{"SE5"},,,,,,.T.)//"Total Geral"
oSec24:SetTotalInLine(.F.)

TRCell():New(oSec24,"cEspaco0"      ,"SE5",""                          ,PesqPict("SE5","E5_NUM")		,14			,/*lPixel*/,{|| STR0033})
TRCell():New(oSec24,"cEspaco1"      ,"SE5",""                          ,PesqPict("SE5","E5_PARCELA")	,2			,/*lPixel*/,{|| })
TRCell():New(oSec24,"cEspaco2"      ,"SE5",""                          ,PesqPict("SE5","E5_TIPO")		,2			,/*lPixel*/,{|| })
TRCell():New(oSec24,"cEspaco3"      ,"SE5",""                          ,PesqPict("SE5","E5_PESSOA")	,1			,/*lPixel*/,{|| })
TRCell():New(oSec24,"cEspaco4"      ,"SA1",""                          ,PesqPict("SE5","A1_NOME")		,35			,/*lPixel*/,{|| })
TRCell():New(oSec24,"cEspaco5"      ,"SE1",""                          ,PesqPict("SE1","E1_VENCTO")	,8			,/*lPixel*/,{|| })
TRCell():New(oSec24,"cEspaco6"      ,"SE5",""                          ,PesqPict("SE5","E5_HISTORI")	,30			,/*lPixel*/,{|| })
TRCell():New(oSec24,"cEspaco7"		,"SE5",""							,PesqPict("SE5","E5_DATA")		,8			,/*lPixel*/,{|| })
TRCell():New(oSec24,"cTotEOrig"		,"SE5","            "				,PesqPict("SE5","E5_VALPAG")	,15			,/*lPixel*/,{|| })
TRCell():New(oSec24,"nTotEValPag"	,"SE5","            "				,PesqPict("SE5","E5_VALPAG")	,15			,/*lPixel*/,{|| })
TRCell():New(oSec24,"nTotEIRRF"		,"SE5","            "				,PesqPict("SE5","E5_VALPAG")	,15			,/*lPixel*/,{|| })
TRCell():New(oSec24,"nTotEAcresc"	,"SE5","            "				,PesqPict("SE5","E5_VALPAG")	,15			,/*lPixel*/,{|| })
TRCell():New(oSec24,"nTotEDesc"		,"SE5","            "				,PesqPict("SE5","E5_VALPAG")	,15			,/*lPixel*/,{|| })
TRCell():New(oSec24,"cEspaco8"		,"SE5","            "				,/*Picture*/					,8			,/*lPixel*/,{|| " " })
TRCell():New(oSec24,"cEspaco9"		,"SE5","            "				,/*Picture*/					,10			,/*lPixel*/,{|| " " })
TRCell():New(oSec24,"cEspaco10"		,"SE5","            "				,/*Picture*/					,4			,/*lPixel*/,{|| " " })

oSec25:= TRSection():New(oSec2,STR0006,{"SE5"},,,,,,.T.)//"Banco/Agencia"
TRCell():New(oSec25,"cBanco1"      ,"SE5",""                          ,/*Picture*/					,6			,/*lPixel*/,{|| STR0088})
TRCell():New(oSec25,"cBanco2"      ,"SE5",""                          ,/*Picture*/					,3			,/*lPixel*/,{|| })
TRCell():New(oSec25,"cAge1"        ,"SE5",""                          ,/*Picture*/					,8			,/*lPixel*/,{|| STR0089})
TRCell():New(oSec25,"cAge2"        ,"SE5",""                          ,/*Picture*/					,5			,/*lPixel*/,{|| })
TRCell():New(oSec25,"cConta1"      ,"SE5",""                          ,/*Picture*/					,6			,/*lPixel*/,{|| STR0090})
TRCell():New(oSec25,"cConta2"      ,"SE5",""                          ,/*Picture*/					,10			,/*lPixel*/,{|| })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Agrupar por Vendedor          |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec3 := TRSection():New(oReport,STR0085,{"SA1"},,,,,,.F.)//Vendedor
oSec3:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSec3,"cVend1"    ,"SA1",RetTitle("E1_VEND1" ),PesqPict("SA1","E1_VEND1"   ),TamSX3("E1_VEND1")[1]   ,/*lPixel*/,)//"Vendedor1"
TRCell():New(oSec3,"cDescri1"  ,"SA1",RetTitle("A1_NOME"  ),PesqPict("SA1","A1_NOME"    ),TamSX3("A1_NOME" )[1]   ,/*lPixel*/,)//"Descrição"
oSec3:Cell("cDescri1"  ):SetCellBreak(.T.)
TRCell():New(oSec3,"cVend2"    ,"SA1",RetTitle("E1_VEND2" ),PesqPict("SA1","E1_VEND2"   ),TamSX3("E1_VEND2")[1]   ,/*lPixel*/,)//"Vendedor2"
TRCell():New(oSec3,"cDescri2"  ,"SA1",RetTitle("A1_NOME"  ),PesqPict("SA1","A1_NOME"    ),TamSX3("A1_NOME" )[1]   ,/*lPixel*/,)//"Descrição"
oSec3:Cell("cDescri2"  ):SetCellBreak(.T.)
TRCell():New(oSec3,"cVend3"    ,"SA1",RetTitle("E1_VEND3" ),PesqPict("SA1","E1_VEND3"   ),TamSX3("E1_VEND3")[1]   ,/*lPixel*/,)//"Vendedor3"
TRCell():New(oSec3,"cDescri3"  ,"SA1",RetTitle("A1_NOME"  ),PesqPict("SA1","A1_NOME"    ),TamSX3("A1_NOME" )[1]   ,/*lPixel*/,)//"Descrição"

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  28/02/12   º±±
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
Local aAreaXX1   := XX1->( GetArea() )  	
Local aAreaXX2   := XX2->( GetArea() )
Local aArqTemp   := {}
Local oSec1      := oReport:Section(1)
Local oSec2      := oReport:Section(2)
Local oSec21     := oReport:Section(2):Section(1)
Local oSec22     := oReport:Section(2):Section(2)//Total Filial
Local oSec23     := oReport:Section(2):Section(3)//Total Empresa
Local oSec24     := oReport:Section(2):Section(4)
Local oSec25     := oReport:Section(2):Section(5)//Banco/Agencia
Local oSec3      := oReport:Section(3)
Local cPessoa    := Criavar("SE5","E5_PESSOA")
Local cMoedaBco  := "1"
Local cChave     := ""          
Local cAgrEmp    := "" // Agrupamento da empresa
Local cAgrFil    := "" // Agrupamento da filial
Local cEmpBak    := cEmpAnt
Local cFilBak    := cFilAnt
Local cMascNat   := GetMv("MV_MASCNAT")
Local cFilFilial := "" // Filtro da filial
Local cVend1     := ""
Local cVend2     := ""
Local cVend3     := ""
Local cFilSE5    := ""
Local nTotAcr    := 0
Local nTotDesc   := 0
Local nTotGer    := 0
Local nTotIrrf   := 0
Local nTotGerO   := 0
Local nSbTotAcr  := 0
Local nSbTotDesc := 0
Local nSbTotGer  := 0
Local nSbTotIrrf := 0
Local nSbTotGerO := 0
Local nValor     := 0
Local nMulta     := 0
Local nDesc      := 0
Local nIrrf      := 0
Local nValorO    := 0
Local nFilValSub := 0
Local nFilValOri := 0
Local nFilValPag := 0
Local nFilValImp := 0
Local nFilValAcr := 0
Local nFilValDsc := 0
Local nEmpValSub := 0
Local nEmpValOri := 0
Local nEmpValPag := 0
Local nEmpValImp := 0
Local nEmpValAcr := 0
Local nEmpValDsc := 0
Local nValPag    := 0
Local nValorOri  := 0
Local nParcGer   := 0
Local nParcGerO  := 0
Local nParcAcr   := 0
Local nParcDesc  := 0
Local nMoeda
Local dDtVcto    := Criavar("SE1","E1_VENCTO")
Local lImpSbTot  := .F.            
Local lFlag      := .T.
Local lFilVend   := .T.
Local lFilTit    := .T. 
Local aDocAnt    := {}
Local lDocAnt    := .F.
Local cCodVend   := ""
Local cCompVend1 := ""
Local cCompVend2 := ""
Local cCompVend3 := ""
Local cBankAnt   := ""
Local cBankAtu   := ""
Local cAuxTipo   := ""
Local cTipoDoc   := ""
Local aArea
Local lVends	   := .T.	//Usado para que os showsets apareçam apenas uma vez
Local lPrint	   := .F.	//Usado para que os agrupamentos não fiquem duplicados
Local lSkip	   := .F.	//Usado para que o "próximo" IF de cFiltro saiba se o Skip é necessário ou não
Local cPrint	   := ""  	//Usado para guardar o último agrupamento gerado
Local cCompPrint := ""	//Usado para comparar o último agrupamento gerado
Local aVendBs    := {}	//Guarda os vendedores da SA1 
Local aVendAux   := {}	//Auxiliar para não alterar o valor de aVendBs
Local aVendRec   := {}	//Guarda os vendedores selecionados pelo cliente no showset
Local cFiltro1   := ""
Local cFiltro2   := ""
Local cFiltro3   := ""
Local nX
Local cAgrup	   := ""
Private cTemp    := ""

M1C060Temp(@aArqTemp)

If MV_PAR26 == 2 .And. (MV_PAR27 + MV_PAR28 + MV_PAR29) == 3
	SmHelp(2,"Agrupar por Vendedor","Você deixou o parâmetro como SIM mas não definiu quais vendedores seriam agrupados.","O relatório a seguir irá desconsiderar o parâmetro.")
	MV_PAR26 := 1
EndIf

PopTemp(.T.,oReport)

(cTemp)->(DbGoTop())

oReport:SetTitle(STR0030+If(mv_par16==1,STR0019,STR0020))

//Numero        P  TP Pessoa Nome Pessoa                              Vencto     Historico 										    Dt.Baixa   Valor              Acrescimos         Descontos          Dt.Digitacao
//1234567890123 12  1 123456 1234567890123456789012345678901234567890 99/99/9999 12345678901234567890123456789012345678901234567890 99/99/9999 999,999,999,999.99 999,999,999,999.99 999,999,999,999.99 99/99/9999
        
If mv_par01 == 3   // por numero
	cChave := (cTemp)->NUM
ElseIf mv_par01 == 2
	cChave := (cTemp)->(BANCO+AGENCIA+CONTA)
ElseIf mv_par01 == 1
	cChave := (cTemp)->DTBAIXA
Else 
	cChave := (cTemp)->CODCAT
EndIf

If MV_PAR26 == 2//Agrupar por Vendedor
	If MV_PAR27 == 2
		cAgrup     := "(cTemp)->VEND1"
	EndIf
	If MV_PAR28 == 2 .And. !Empty(cAgrup)
		cAgrup     += "+(cTemp)->VEND2"
	ElseIf MV_PAR28 == 2
		cAgrup     := "(cTemp)->VEND2"
	EndIf
	If MV_PAR29 == 2 .And. !Empty(cAgrup)
		cAgrup     += "+(cTemp)->VEND3"
	ElseIf MV_PAR29 == 2
		cAgrup     := "(cTemp)->VEND3"
	EndIf
Else 
	cAgrup     := "(cTemp)->FILIAL"
EndIf

While (cTemp)->(!Eof())
	
	cQuebra := &cAgrup

	While (cTemp)->(!EOF()) .And. cQuebra == &cAgrup
		//Filtra Vendedor - Apenas uma vez pelo lVends caso seja relatório de recebimentos
		If (MV_PAR27 == 2 .OR. MV_PAR28 == 2 .OR. MV_PAR29 == 2) .AND. lVends .And. MV_PAR16 == 2
			lVends := .F.
			aArea := GetArea()
			DbSelectArea("SA1")
			DBSetOrder(1)
			DbGoTop()
			DbSeek(xFilial("SA1") + SPACE(6), .T.)
			AADD(aVendBs, {SPACE(6), "TÍTULOS SEM VENDEDOR"})
			While !(EOF()) .AND. SA1->A1_FILIAL == xFilial("SA1") 
				If SA1->A1_VEND == "S"
					AADD(aVendBs, {SA1->A1_PESSOA, A1_NOME})
				EndIf
				SA1->(DbSkip())
			EndDo
			
			If MV_PAR27 == 2
				aVendAux := ACLONE(aVendBs)
				aVendRec := ShowSet(aVendAux, { "Codigo", "Nome"}, "Selecione os Vendedores 1", 1) //Mostrar vendedores para seleção 
				For nX := 1 to LEN(aVendRec)
					cFiltro1 += aVendRec[nX][1] + "|"
				Next
				If Empty(cFiltro1) .Or. cFiltro1 == "      |"
					cFiltro1 := SPACE(6)
				EndIf
				aVendAux := {}
				aVendRec := {}
			EndIf
			If MV_PAR28 == 2
				aVendAux := ACLONE(aVendBs)
				aVendRec := ShowSet(aVendAux, { "Codigo", "Nome"}, "Selecione os Vendedores 2", 1)
				For nX := 1 to LEN(aVendRec)
					cFiltro2 += aVendRec[nX][1] + "|"
				Next
				If Empty(cFiltro2) .Or. cFiltro2 == "      |"
					cFiltro2 := SPACE(6)
				EndIf
				aVendAux := {}
				aVendRec := {}
			EndIf
			If MV_PAR29 == 2
				aVendAux := ACLONE(aVendBs)
				aVendRec := ShowSet(aVendAux, { "Codigo", "Nome"}, "Selecione os Vendedores 3", 1)
				For nX := 1 to LEN(aVendRec)
					cFiltro3 += aVendRec[nX][1] + "|"
				Next
				If Empty(cFiltro3) .Or. cFiltro3 == "      |"
					cFiltro3 := SPACE(6)
				EndIf
			EndIf
			RestArea(aArea)
	
		EndIf
		If MV_PAR16 == 2
			lSkip := .T.
			IF !EMPTY(cFiltro1)
				IF !((cTemp)->VEND1 $ cFiltro1)
					If Empty(cFiltro2+cFiltro3)
						(cTemp)->(DbSkip())
						Loop
					EndIf
				Else
					lSkip := .F. //O V1 está contido em cFiltro1 então lSkip := .F.
				EndIf
			Else
				If !((cTemp)->VEND1 == SPACE(6)) .And. cFiltro1 == SPACE(6)
					(cTemp)->(DbSkip())
					Loop
				EndIf
			EndIf
			
			If !EMPTY(cFiltro2)
				IF !((cTemp)->VEND2 $ cFiltro2)
					If Empty(cFiltro3)
						(cTemp)->(DbSkip())
						Loop
					EndIf
				Else
					lSkip := .F. //O V2 está contido em cFiltro2 então lSkip := .F.
				EndIf
			Else
				If !((cTemp)->VEND2 == SPACE(6)) .And. cFiltro2 == SPACE(6)
					(cTemp)->(DbSkip())
					Loop
				EndIf
			EndIf
			
			If !EMPTY(cFiltro3)
				IF !((cTemp)->VEND3 $ cFiltro3) .And. lSkip
					(cTemp)->(DbSkip())
					Loop
				EndIf
			Else
				If !((cTemp)->VEND3 == SPACE(6)) .And. cFiltro3 == SPACE(6)
					(cTemp)->(DbSkip())
					Loop
				EndIf
			EndIF
		EndIf
		// *********************************************** //
			
		cBankAtu := (cTemp)->BANCO
		If MV_PAR01 == 2 .And. cBankAnt != cBankAtu .And. oReport:nDevice != 4
			oSec25:Init()
			oSec25:Cell("cBanco2"	):SetValue((cTemp)->BANCO)
			oSec25:Cell("cAge2"	):SetValue((cTemp)->AGENCIA)
			oSec25:Cell("cConta2"	):SetValue((cTemp)->CONTA)
			oSec25:PrintLine()
			oSec25:Finish()
			oReport:ThinLine()
			cBankAnt := (cTemp)->BANCO
		EndIf
		
		//desativa os campos de vendedor
		oSec3:Cell("cVend1"	 ):Disable()
		oSec3:Cell("cDescri1" ):Disable()
		oSec3:Cell("cVend2"	 ):Disable()
		oSec3:Cell("cDescri2" ):Disable()
		oSec3:Cell("cVend3"	 ):Disable()
		oSec3:Cell("cDescri3" ):Disable()
			
		oSec2:Init()
		
		//TRPosition():New(oSec2,"SE5",3,{|| (cTemp)->(FILIAL+NUM+PARCELA+TIPO+PESSOA+RECPAG+SERIE)})
		
		SE5->(DBGoTo((cTemp)->RECNO))
		DbSelectArea(cTemp)
		cTipoDoc   := SE5->E5_TIPODOC
		cAuxTipo   := (cTemp)->TIPO
		If MV_PAR16 == 2 .And. cAuxTipo != "B"//Recebimento
			SE1->( DbSetOrder(1) )
			SE1->( DbSeek((cTemp)->(FILIAL+NUM+PARCELA+TIPO+PESSOA+SERIE)))
			
			cCompVend1 := SE1->E1_VEND1
			cCompVend2 := SE1->E1_VEND2
			cCompVend3 := SE1->E1_VEND3
			
			SA1->( MsSeek(xFilial("SA1") +cCodVend))
			lFilVend  := IIF(!Empty(oSec3:GetAdvplExp("SA1")),&('SA1->('+oSec3:GetAdvplExp('SA1')+')'),.T.)
			
			If !lFilVend
				(cTemp)->(DbSkip())
		   		Loop
		   	EndIf
			
			//-----------------------------------------------------------------
			// Caso não respeite a seleção de vendedor, NÃO imprime o título.
			//-----------------------------------------------------------------
			If !(SE1->E1_VEND1 $ cFiltro1 .Or. SE1->E1_VEND2 $ cFiltro2 .Or. SE1->E1_VEND3 $ cFiltro3) .And.;
				!(Empty(cFiltro1) .And. Empty(cFiltro2) .And. Empty(cFiltro3))
				//Total filial
				(cTemp)->(DbSkip())
				If MV_PAR23 == 2 // SIM
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ "Total Filial "              |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !Empty(cAgrFil)
						If (cTemp)->(Eof())	.Or. ((cAgrEmp+cAgrFil) <> (cTemp)->FILIAL .And. (!Empty(nFilValOri);
									 		.Or. (!Empty(nFilValPag)) .Or. (!Empty(nFilValImp)) .Or. (!Empty(nFilValAcr)) .Or. (!Empty(nFilValDsc))))
								oSec22:Init()
								If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
									oSec22:lEnabled:=.F.
								EndIf
								oSec22:Cell("cTitulo"		):SetValue(STR0049 + cAgrFil)
								oSec22:Cell("cTotFOrig"		):SetValue(nFilValOri)
								oSec22:Cell("nTotFValPag"	):SetValue(nFilValPag)
								oSec22:Cell("nTotFIRRF"		):SetValue(nFilValImp)
								oSec22:Cell("nTotFAcresc"	):SetValue(nFilValAcr)
								oSec22:Cell("nTotFDesc"		):SetValue(nFilValDsc)
								oSec22:PrintLine()
								oSec22:Finish()
	
								nFilValOri := 0
								nFilValPag := 0
								nFilValImp := 0
								nFilValAcr := 0
								nFilValDsc := 0							 
						EndIf
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ "Total Empresa "             |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
					If !Empty(cAgrEmp)		
						If  (!Empty(nEmpValOri)	.Or. (!Empty(nEmpValPag)) .Or. (!Empty(nEmpValImp));
				 									.Or. (!Empty(nEmpValAcr)) .Or. (!Empty(nEmpValDsc)))
							If (cTemp)->(Eof()) .Or. (cAgrEmp <> Left((cTemp)->FILIAL,2)) 
								oSec23:Init()
								If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
									oSec23:lEnabled:=.F.
								EndIf
								oSec23:Cell("cTitulo"   ):SetValue(STR0050 + cAgrEmp)
								oSec23:Cell("cTotEOrig"		):SetValue(nEmpValOri)
								oSec23:Cell("nTotEValPag"	):SetValue(nEmpValPag)
								oSec23:Cell("nTotEIRRF"		):SetValue(nEmpValImp)
								oSec23:Cell("nTotEAcresc"	):SetValue(nEmpValAcr)
								oSec23:Cell("nTotEDesc"		):SetValue(nEmpValDsc)
								oSec23:PrintLine()
								oSec23:Finish()
							
								nEmpValOri := 0
								nEmpValPag := 0
								nEmpValImp := 0
								nEmpValAcr := 0
								nEmpValDsc := 0
							EndIf						
						EndIf
					EndIf		
				EndIf
				Loop // Faz o Loop caso não respeite o filtro.			
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime  Empresa/Filial                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M1C060Emp(oReport,@cAgrEmp,@cAgrFil,@cVend1,@cVend2,@cVend3)

		nMoeda := 1
		If cPaisLoc != "BRA"
		   If !Empty((cTemp)->(BANCO+AGENCIA+CONTA))
			  SA6->(DbSetOrder(1))
			  If SA6->(DbSeek(xFilial("SA6")+(cTemp)->(BANCO+AGENCIA+CONTA)))
		   	     cMoedaBco := Str(Max(Val(SA6->A6_MOEDA),1))
			     nMoeda  := Val(cMoedaBco)
		      EndIf
		   EndIf   
		Endif
	
	    If !(mv_par18 == 2 .And. nMoeda != MV_PAR17)
	
			If !Empty((cTemp)->NUM)		// Movto Bancario Manual

			    If mv_par16 == 1 .And. cAuxTipo != "A"// Pagamentos
					SE2->( DbSetOrder(1) )
					SE2->( DbSeek(xFilial("SE5")+(cTemp)->(NUM+PARCELA+TIPO+PESSOA+SERIE)))
				Else							
					If MV_PAR16 == 2 .And. cAuxTipo != "B" .And. MV_PAR26 == 2//Vendedor						
						
						cCompVend1 := SE1->E1_VEND1
						cCompVend2 := SE1->E1_VEND2
						cCompVend3 := SE1->E1_VEND3
						
						oSec3:Cell("cVend1"	 ):Disable()
						oSec3:Cell("cDescri1" ):Disable()
						oSec3:Cell("cVend2"	 ):Disable()
						oSec3:Cell("cDescri2" ):Disable()
						oSec3:Cell("cVend3"	 ):Disable()
						oSec3:Cell("cDescri3" ):Disable()
						
						If !(cVend1 == cCompVend1 .And. cVend2 == cCompVend2 .And. cVend3 == cCompVend3)
							lPrint := .F.
							If !Empty(cFiltro1) .And. !Empty(cFiltro2) .And. !Empty(cFiltro3) //Se todos os cFiltros foram preenchidos == .T.
								If 	cCompVend1 $ cFiltro1 .And. !Empty(cCompVend1)
									oSec3:Cell("cDescri1"):lHeaderVisible:= .F.
									oSec3:Cell("cVend1"	):Enable()
									oSec3:Cell("cDescri1"):Enable()						
									oSec3:Cell("cVend1"	):SetValue(cCompVend1)
									oSec3:Cell("cDescri1"):SetValue(POSICIONE("SA1",1,cCompVend1,"A1_NOME"))
									lPrint := .T.
								EndIf
								If 	cCompVend2 $ cFiltro2 .And. !Empty(cCompVend2)
									oSec3:Cell("cDescri2"):lHeaderVisible:= .F.
									oSec3:Cell("cVend2"	):Enable()
									oSec3:Cell("cDescri2"):Enable()
									oSec3:Cell("cVend2"	):SetValue(cCompVend2)
									oSec3:Cell("cDescri2"):SetValue(POSICIONE("SA1",1,cCompVend2,"A1_NOME"))
									lPrint := .T.
								EndIf
								If 	cCompVend3 $ cFiltro3 .And. !Empty(cCompVend3)
									oSec3:Cell("cDescri3"):lHeaderVisible:= .F.
									oSec3:Cell("cVend3"	):Enable()
									oSec3:Cell("cDescri3"):Enable()
									oSec3:Cell("cVend3"	):SetValue(cCompVend3)
									oSec3:Cell("cDescri3"):SetValue(POSICIONE("SA1",1,cCompVend3,"A1_NOME"))
									lPrint := .T.
								EndIf
							Else //Se um dos cFiltros estiver vazio é feita validação de mudança para cada um dos vendedores
								cPrint := ""
								If 	cCompVend1 $ cFiltro1 .And. !Empty(cCompVend1) .And. (!Empty(cFiltro1) .Or. cFiltro1 == SPACE(6))
									cPrint += "1|"
								EndIf
								If 	cCompVend2 $ cFiltro2 .And. !Empty(cCompVend2) .And. (!Empty(cFiltro2) .Or. cFiltro2 == SPACE(6))
									cPrint += "2|"
								EndIf
								If 	cCompVend3 $ cFiltro3 .And. !Empty(cCompVend3) .And. (!Empty(cFiltro3) .Or. cFiltro3 == SPACE(6))
									cPrint += "3|"
								EndIf
								
								If !(cPrint == cCompPrint) .And. !Empty(cPrint) //Se cPrint mudou e não está vazio
									If "1" $ cPrint
										oSec3:Cell("cDescri1"):lHeaderVisible:= .F.
										oSec3:Cell("cVend1"	):Enable()
										oSec3:Cell("cDescri1"):Enable()
										oSec3:Cell("cVend1"	):SetValue(cCompVend1)
										oSec3:Cell("cDescri1"):SetValue(POSICIONE("SA1",1,cCompVend1,"A1_NOME"))							
										lPrint := .T.
									EndIf
									
									If "2" $ cPrint
										oSec3:Cell("cDescri2"):lHeaderVisible:= .F.
										oSec3:Cell("cVend2"	):Enable()
										oSec3:Cell("cDescri2"):Enable()
										oSec3:Cell("cVend2"	):SetValue(cCompVend2)
										oSec3:Cell("cDescri2"):SetValue(POSICIONE("SA1",1,cCompVend2,"A1_NOME"))	
										lPrint := .T.
									EndIf
								
									If "3" $ cPrint
										oSec3:Cell("cDescri3"):lHeaderVisible:= .F.
										oSec3:Cell("cVend3"	):Enable()
										oSec3:Cell("cDescri3"):Enable()
										oSec3:Cell("cVend3"	):SetValue(cCompVend3)
										oSec3:Cell("cDescri3"):SetValue(POSICIONE("SA1",1,cCompVend3,"A1_NOME"))
										lPrint := .T.
									EndIf
									cCompPrint := cPrint
								EndIf
							EndIf
							
							If lPrint
								oReport:ThinLine()
								oSec3:Init()
								oSec3:PrintLine()
								oSec3:Finish()
								
								cVend1 := cCompVend1
								cVend2 := cCompVend2
								cVend3 := cCompVend3
							EndIf
						EndIf
					EndIf
					
				EndIf

				SE5->(DbSetOrder(3))
				SE5->(DbSeek(xFilial("SE5")+(cTemp)->(NUM+PARCELA+TIPO+PESSOA+RECPAG+SERIE)))

				SE5->(DbGoTo((cTemp)->RECNO))

				//Caso seja cobrança descontada que não atualiza financeiro, imprime valor zerado.
				If AllTrim((cTemp)->ORIGEM) == "CHEQUES"
					nValPag :=  xMoeda((cTemp)->VALOR, 1, MV_PAR17, Date())
				Else
					nValPag :=  Iif(IsCobDesc().And.SE5->E5_MOVBCO=="2",0,xMoeda(SE5->E5_VALPAG,1,MV_PAR17,(cTemp)->DTBAIXA))
				EndIf
				If MV_PAR31 == 1
					nValor  := Iif(cAuxTipo $ "B|O|P|A|N|M", CompBxVal(), nValPag)
				Else
					nValor  := Iif(cAuxTipo $ "O|P|N|M" .Or. cTipoDoc == "CMP", CompBxVal(), nValPag)
				EndIf
				nMulta  :=  xMoeda(SE5->E5_MULTA+SE5->E5_JUROS,nMoeda,MV_PAR17,SE5->E5_DATA)
				nDesc   :=  xMoeda(SE5->E5_DESC,nMoeda,MV_PAR17,(cTemp)->DTBAIXA)
				nIrrf   :=  xMoeda(SE5->E5_VALIRRF,nMoeda,MV_PAR17,(cTemp)->DTBAIXA)
					
				DbSelectArea("SA1")
				DbSetOrder(1)
				If DbSeek(xFilial("SA1")+(cTemp)->PESSOA)
					cPessoa := A1_NOME
					If len(cPessoa) > 35
						cPessoa := substr(cPessoa, 1, 35)
					EndIf
				EndIf
								
				// Posiciono no contas a receber ou pagar para retornar a data de vencimento.
				If mv_par16 == 1 // Pagamentos
					DbSelectArea("SE2")
					DbSetOrder(1)
					DbSeek((cTemp)->(FILIAL+NUM+PARCELA+TIPO+PESSOA+SERIE))
					dDtVcto := SE2->E2_VENCTO
					nValorOri := SE2->E2_VALOR
					If MV_PAR31 == 1
						nValorO := Iif(cAuxTipo $ "B|O|P|A|N|M", SE2->E2_SALDO, nValorOri)
					Else
						nValorO := Iif(cAuxTipo $ "O|P|N|M" .Or. cTipoDoc == "CMP", SE2->E2_SALDO, nValorOri)
					EndIf
				Else
					DbSelectArea("SE1")
					DbSetOrder(1)
					DbSeek((cTemp)->(FILIAL+NUM+PARCELA+TIPO+PESSOA+SERIE))
					dDtVcto := SE1->E1_VENCTO
					nValorOri:= Iif(IsCobDesc().And.SE5->E5_MOVBCO=="2",0,SE1->E1_VALOR)
					If MV_PAR31 == 1
						nValorO := Iif(cAuxTipo $ "B|O|P|A|N|M", SE1->E1_SALDO, nValorOri)
					Else
						nValorO := Iif(cAuxTipo $ "O|P|N|M" .Or. cTipoDoc == "CMP", SE1->E1_SALDO, nValorOri)
					EndIf
				EndIF
				DbSelectArea(cTemp)
				
				//Títulos
				If (mv_par16 == 1 .And. cAuxTipo != "A") .Or. (mv_par16 == 2 .And. cAuxTipo != "B")
					oSec2:Cell("dVencto"		):SetValue(dDtVcto)
					oSec2:Cell("nValOrig"	):SetValue(nValorOri)
					oSec2:Cell("nValPag"		):SetValue(nValPag)
					oSec2:Cell("nIRRF"		):SetValue(nIrrf)
					oSec2:Cell("nAcrescimos"	):SetValue(nMulta)
					oSec2:Cell("nDesconto"	):SetValue(nDesc)
					
					If (cTemp)->ORIGEM == "CHEQUES"
						oSec2:Cell("cFilial"):SetValue((cTemp)->FILIAL)
						oSec2:Cell("dDigit"):SetValue((cTemp)->DTDIGIT)
					Else
						oSec2:Cell("cFilial"):SetValue(POSICIONE("SE5",3,(cTemp)->(NUM+PARCELA+TIPO+PESSOA+RECPAG+SERIE),"E5_FILORIG"))
						oSec2:Cell("dDigit"):SetValue(POSICIONE("SE5",3,(cTemp)->(NUM+PARCELA+TIPO+PESSOA+RECPAG+SERIE),"E5_DTDIGIT"))
					EndIf
					oSec2:PrintLine()
							
					nSbTotAcr  += nMulta
					nParcAcr   += nMulta
					nSbTotDesc += nDesc
					nParcDesc  += nDesc
					nSbTotGer  += nValor
					nParcGer   += nValor
					nSbTotIrrf += nIrrf
					
					If 	Empty(aDocAnt) .Or.  aScan(aDocAnt,(cTemp)->(NUM+PARCELA+TIPO+PESSOA+SERIE)) == 0
						nEmpValOri += nValorO
						nSbTotGerO += nValorO
						nParcGerO  += nValorO
						aAdd(aDocAnt, (cTemp)->(NUM+PARCELA+TIPO+PESSOA+SERIE))
						lDocAnt := .F.
					Else
						lDocAnt    := .T.  
					EndIf
	
					//Valor total Empresa 
					nEmpValPag  += nValor
					nEmpValImp  += nIrrf
					nEmpValAcr  += nMulta
					nEmpValDsc  += nDesc
					
					//Valor total Filial
					If !Empty(cAgrFil)
						nFilValOri += nValorO
						nFilValPag += nValor
						nFilValImp += nIrrf				
						nFilValAcr += nMulta
						nFilValDsc += nDesc														
					Endif
				EndIf
			lFlag := .T.
			EndIf
		Else
    		lFlag := .F.		//Indica que não existe titulo referente a essa movimentacao.
		EndIf
				
		(cTemp)->(DbSkip())
		If lFlag// Se falso, movimento gerado pela movimentacao bancaria (Nao possui titulo a pagar ou receber)
			If mv_par01 == 3 // Numero 
		  			lImpSbTot := .F.
					nTotAcr  += nMulta
					nTotDesc += nDesc
					nTotGer  += nValor
					nTotIrrf += nIrrf  
					If !lDocAnt					
						nTotGerO += nValorO
					EndIf
			ElseIf mv_par01 == 2  // Banco+Agencia+Conta
				If cChave <> (cTemp)->(BANCO+AGENCIA+CONTA)
					cChave    := (cTemp)->(BANCO+AGENCIA+CONTA)
					lImpSbTot := .T.
				EndIf
			ElseIf mv_par01 == 1 //
				If cChave <> (cTemp)->DTBAIXA
					cChave    := (cTemp)->DTBAIXA
					lImpSbTot := .T.
				EndIf
			ElseIf mv_par01 == 4 //Categoria financeira
				If cChave <> (cTemp)->CODCAT
					cChave    := (cTemp)->CODCAT
					lImpSbTot := .T.
				EndIf
			EndIf			
		EndIf		
		                            
		If lImpSbTot .Or. (cTemp)->(Eof())	.Or. ((cAgrEmp+cAgrFil)    <> (cTemp)->FILIAL        .And. (!Empty(nFilValOri);
												.Or. (!Empty(nFilValPag)) .Or. (!Empty(nFilValImp)) .Or. (!Empty(nFilValAcr)) .Or. (!Empty(nFilValDsc))))

		       If (mv_par16 == 1 .And. cAuxTipo != "A") .Or. (mv_par16 == 2 .And. cAuxTipo != "B")                                  
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Total Parcial    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											
					oSec21:Init()
					If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
						oSec21:lEnabled:=.F.
					EndIf
					
					If oReport:nDevice == 4
						oSec21:lEnabled:=.F.
					Else
						oSec21:Cell("cEspaco0"		):SetValue(STR0032)
						oSec21:Cell("cTotPOrig"		):SetValue(nSbTotGerO)
						oSec21:Cell("nTotPValPag"	):SetValue(nSbTotGer)
						oSec21:Cell("nTotPIRRF"		):SetValue(nSbTotIrrf)
						oSec21:Cell("nTotPAcresc"	):SetValue(nSbTotAcr)
						oSec21:Cell("nTotPDesc"		):SetValue(nSbTotDesc)
						
						If mv_par26 != 2
							oSec21:PrintLine()
							oSec21:Cell("cEspaco0"		):SetValue()
							oSec21:Cell("cTotPOrig"		):SetValue()
							oSec21:Cell("nTotPValPag"	):SetValue()
							oSec21:Cell("nTotPIRRF"		):SetValue()
							oSec21:Cell("nTotPAcresc"	):SetValue()
							oSec21:Cell("nTotPDesc"		):SetValue()
							oSec21:PrintLine()
							oSec21:Finish()
							oReport:ThinLine()
						EndIf
					EndIf					
						
					/*/Cálculo de total passado para fora do While/*/
					
					lImpSbTot := .F.
					
					nSbTotGer  := 0
					nSbTotGerO := 0
					nSbTotAcr  := 0
					nSbTotDesc := 0
				EndIf					
		EndIf
		
		If MV_PAR23 == 2 // SIM
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ "Total Filial "              |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cAgrFil)
				If (cTemp)->(Eof())	.Or. ((cAgrEmp+cAgrFil) <> (cTemp)->FILIAL .And. (!Empty(nFilValOri);
						 		.Or. (!Empty(nFilValPag)) .Or. (!Empty(nFilValImp)) .Or. (!Empty(nFilValAcr)) .Or. (!Empty(nFilValDsc))))
						oSec22:Init()
						If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
							oSec22:lEnabled:=.F.
						EndIf
						oSec22:Cell("cTitulo"		):SetValue(STR0049 + cAgrFil)
						oSec22:Cell("cTotFOrig"		):SetValue(nFilValOri)
						oSec22:Cell("nTotFValPag"	):SetValue(nFilValPag)
						oSec22:Cell("nTotFIRRF"		):SetValue(nFilValImp)
						oSec22:Cell("nTotFAcresc"	):SetValue(nFilValAcr)
						oSec22:Cell("nTotFDesc"		):SetValue(nFilValDsc)
						oSec22:PrintLine()
						oSec22:Finish()
	
						nFilValOri := 0
						nFilValPag := 0
						nFilValImp := 0
						nFilValAcr := 0
						nFilValDsc := 0							 
					EndIf
				Endif
			EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ "Total Empresa "             |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If !Empty(cAgrEmp)		
			If  (!Empty(nEmpValOri)	.Or. (!Empty(nEmpValPag)) .Or. (!Empty(nEmpValImp));
	 									.Or. (!Empty(nEmpValAcr)) .Or. (!Empty(nEmpValDsc)))
				If (cTemp)->(Eof()) .Or. (cAgrEmp <> Left((cTemp)->FILIAL,2)) 
					oSec23:Init()
					If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
						oSec23:lEnabled:=.F.
					EndIf
					oSec23:Cell("cTitulo"   ):SetValue(STR0050 + cAgrEmp)
					oSec23:Cell("cTotEOrig"		):SetValue(nEmpValOri)
					oSec23:Cell("nTotEValPag"	):SetValue(nEmpValPag)
					oSec23:Cell("nTotEIRRF"		):SetValue(nEmpValImp)
					oSec23:Cell("nTotEAcresc"	):SetValue(nEmpValAcr)
					oSec23:Cell("nTotEDesc"		):SetValue(nEmpValDsc)
					oSec23:PrintLine()
					oSec23:Finish()
				
					nEmpValOri := 0
					nEmpValPag := 0
					nEmpValImp := 0
					nEmpValAcr := 0
					nEmpValDsc := 0
				EndIf						
			EndIf					
		EndIf	
	EndDo
	oSec2:Finish()
EndDo
If mv_par01 <> 3 .And. (cTemp)->(Eof())
	nTotAcr  += nParcAcr
	nTotDesc += nParcDesc
	nTotGer  += nParcGer
	nTotIrrf += nSbTotIrrf
	nTotGerO += nParcGerO
EndIf 
nSbTotGer  := 0
nSbTotAcr  := 0
nSbTotDesc := 0					
nSbTotIrrf := 0
nSbTotGerO := 0
nParcGer   := 0
nParcGerO  := 0
nParcAcr   := 0
nParcDesc  := 0

oReport:ThinLine()
oSec24:Init()
oSec24:Cell("cTotEOrig"		):SetValue(nTotGerO)
oSec24:Cell("nTotEValPag"	):SetValue(nTotGer)
oSec24:Cell("nTotEIRRF"		):SetValue(nTotIrrf)
oSec24:Cell("nTotEAcresc"	):SetValue(nTotAcr)
oSec24:Cell("nTotEDesc"		):SetValue(nTotDesc)

oSec24:PrintLine()
oSec24:Finish()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	
cEmpAnt	:= cEmpBak
cFilAnt	:= cFilBak
cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First	

RestArea( aAreaXX2 )
RestArea( aAreaXX1 )	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1C040Emp ºAutor ³David Moraes			º Data ³  27/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o cabelalho multi-empresa	 							³±±
±±³          ³																	³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1C060Emp(oReport,cAgrEmp,cAgrFil,cVend1,cVend2,cVend3)
Local oSec1      := oReport:Section(1)
Local cNovaPag   := cAgrEmp

If MV_PAR23 == 2
	If cNovaPag <> Left((cTemp)->FILIAL,2)
		oReport:EndPage()//Fim da Página
		oReport:SetStartPage(.T.)//Nova Página
		cNovaPag := Left((cTemp)->FILIAL,2) 
	EndIf
	If cAgrEmp <> Left((cTemp)->FILIAL,2) .Or. cAgrEmp <> Right((cTemp)->FILIAL,2)
		oSec1:Init()
		oSec1:Cell("cFilial"):Enable()
		If cAgrEmp <> Left((cTemp)->FILIAL,2)
			oSec1:Cell("cEmpresa" ):Enable()
			cAgrEmp   := Left((cTemp)->FILIAL,2)
			cEmpAnt   := cAgrEmp //Altera empresa corrente
			cAgrFil   := ""
			cVend1    := Space(Len(SA1->A1_PESSOA))
			cVend2    := Space(Len(SA1->A1_PESSOA))
			cVend3    := Space(Len(SA1->A1_PESSOA))

			oSec1:Cell("cEmpresa" ):SetValue(cAgrEmp + "-" +Posicione("XX1", 1,Left((cTemp)->FILIAL,2), "XX1_DESC"))					
		EndIf

		If !Empty(Right((cTemp)->FILIAL,2))
			If cAgrEmp+cAgrFil <> (cTemp)->FILIAL
				cAgrFil  := Right((cTemp)->FILIAL,2)	
				cFilAnt  := cEmpAnt+cAgrFil //Altera filial corrente
				cVend1    := Space(Len(SA1->A1_PESSOA))
				cVend2    := Space(Len(SA1->A1_PESSOA))
				cVend3    := Space(Len(SA1->A1_PESSOA))

				DbSelectArea("XX2")
				DbSetOrder(1)
				If DbSeek((cTemp)->FILIAL)
					oSec1:Cell("cFilial" ):SetValue(cAgrFil + "-" + XX2_DSCFIL)
				EndIf
			Else
				oSec1:Cell("cFilial"):Disable()
			DbSelectArea(cTemp)
			EndIf	
		Else
			oSec1:Cell("cFilial"):Disable()			
		EndIf
		oSec1:PrintLine()
		oSec1:Cell("cEmpresa" ):Disable()
		
		oSec1:Finish()
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C060IMP ³ Autor ³ Wanderley Goncalves    ³ Data ³26.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Baixas                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M1060IMP()	                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Parametros (perguntas)                             ³±±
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
Static Function C060IMP()
Local aAreaXX1   := XX1->( GetArea() )  	
Local aAreaXX2   := XX2->( GetArea() )
Local aArqTemp   := {}
Local cPessoa    := Criavar("SE5","E5_PESSOA")
Local cMoedaBco  := "1"
Local cChave     := ""          
Local cAgrEmp    := "" // Agrupamento da empresa
Local cAgrFil    := "" // Agrupamento da filial
Local cEmpBak    := cEmpAnt
Local cFilBak    := cFilAnt
Local cMascNat   := GetMv("MV_MASCNAT")
Local cFilFilial := "" // Filtro da filial
Local cVend1     := Space(Len(SA1->A1_PESSOA))
Local cVend2     := Space(Len(SA1->A1_PESSOA))
Local cVend3     := Space(Len(SA1->A1_PESSOA))
Local nTotAcr    := 0
Local nTotDesc   := 0
Local nTotGer    := 0
Local nTotIrrf   := 0
Local nTotGerO   := 0
Local nSbTotAcr  := 0
Local nSbTotDesc := 0
Local nSbTotGer  := 0
Local nSbTotIrrf := 0
Local nSbTotGerO := 0
Local nValor     := 0
Local nMulta     := 0
Local nDesc      := 0
Local nIrrf      := 0
Local nValorO    := 0
Local nFilValSub := 0
Local nFilValOri := 0
Local nFilValPag := 0
Local nFilValImp := 0
Local nFilValAcr := 0
Local nFilValDsc := 0
Local nEmpValSub := 0
Local nEmpValOri := 0
Local nEmpValPag := 0
Local nEmpValImp := 0
Local nEmpValAcr := 0
Local nEmpValDsc := 0
Local nX         := 0
Local nValPag    := 0
Local nValorOri  := 0
Local nMoeda
Local dDtVcto    := Criavar("SE1","E1_VENCTO")
Local lImpSbTot  := .F.            
Local lFlag      := .T.          
Local oSetPrint  := GetObjPrinter()
Local aDocAnt    := {}
Local lDocAnt    := .F.
Local cHist      := ""
Local cCompVend1 := ""
Local cCompVend2 := ""
Local cCompVend3 := ""
Local cAuxTipo   := ""

Private nlin       := 80
Private cFilSE5    := ""
Private cTemp      := ""
Private aHistorico :={}

M1C060Temp(@aArqTemp)

PopTemp(.F.)

(cTemp)->(DbGoTop())

//Numero        P  TP Pessoa Nome Pessoa                              Vencto     Historico 										    Dt.Baixa   Valor              Acrescimos         Descontos          Dt.Digitacao
//1234567890123 12  1 123456 1234567890123456789012345678901234567890 99/99/9999 12345678901234567890123456789012345678901234567890 99/99/9999 999,999,999,999.99 999,999,999,999.99 999,999,999,999.99 99/99/9999
        
If mv_par01 == 3   // por numero
	cChave := (cTemp)->NUM
ElseIf mv_par01 == 2
	cChave := (cTemp)->(BANCO+AGENCIA+CONTA)
ElseIf mv_par01 == 1
	cChave := (cTemp)->DTBAIXA
Else 
	cChave := (cTemp)->CODCAT
EndIf

If MV_PAR26 == 2//Agrupar por Vendedor?
	cAgrup     := "(cTemp)->VEND1+(cTemp)->VEND2+(cTemp)->VEND3"
Else
	cAgrup     := "(cTemp)->FILIAL"
EndIf

While (cTemp)->(!Eof())

	cQuebra := &cAgrup
	
	If nLin > 60
		nLin := Cabec(STR0030+If(mv_par16==1,STR0019,STR0020),{|| M1C060CB()} ,"","SM1C060",220)+1 //"Relatorio de Baixas - "###"Pagamentos"###"Recebimentos"
	EndIf	
	
	cAuxTipo := (cTemp)->TIPO
	While (cTemp)->(!EOF()) .And. cQuebra == &cAgrup
		
		If MV_PAR16 == 2 .And. cAuxTipo != "B"//Recebimento		
			SE1->( DbSetOrder(1) )
			SE1->( DbSeek((cTemp)->(FILIAL+NUM+PARCELA+TIPO+PESSOA+SERIE)))			

			If SE1->E1_VEND1 >= MV_PAR27 .And. SE1->E1_VEND1 <= MV_PAR28
				cCompVend1 := SE1->E1_VEND1
			EndIf
			If SE1->E1_VEND2 >= MV_PAR27 .And. SE1->E1_VEND2 <= MV_PAR28
				cCompVend2 := SE1->E1_VEND2
			EndIf
			If SE1->E1_VEND3 >= MV_PAR27 .And. SE1->E1_VEND3 <= MV_PAR28
				cCompVend3 := SE1->E1_VEND3
			EndIf
			
			If (SE1->E1_VEND1 < MV_PAR27 .Or. SE1->E1_VEND1 > MV_PAR28)  .And.;
			   (SE1->E1_VEND2 < MV_PAR27 .Or. SE1->E1_VEND2 > MV_PAR28) .And.;
			   (SE1->E1_VEND3 < MV_PAR27 .Or. SE1->E1_VEND3 > MV_PAR28)

				(cTemp)->(DbSkip())
				If MV_PAR23 == 2 // SIM
					//Total filial
					If !Empty(cAgrFil)
							If (cTemp)->(Eof()) 	.Or. ((cAgrEmp+cAgrFil) <> (cTemp)->FILIAL .And. (!Empty(nFilValOri);
											 		.Or. (!Empty(nFilValPag)) .Or. (!Empty(nFilValImp)) .Or. (!Empty(nFilValAcr)) .Or. (!Empty(nFilValDsc))))
								@ nLin, 004 PSay STR0049 + cAgrFil 
								@ nLin, 123 PSay Transform(nFilValOri,"@E 99,999,999.99")
								@ nLin, 137 PSay Transform(nFilValPag,"@E 99,999,999.99")
								@ nLin, 151 PSay Transform(nFilValImp,"@E 99,999,999.99")
								@ nLin, 166 PSay Transform(nFilValAcr,"@E 99,999,999.99")
								@ nLin, 179 PSay Transform(nFilValDsc,"@E 99,999,999.99")
								nLin++
								nLin++
								nFilValOri := 0
								nFilValPag := 0
								nFilValImp := 0
								nFilValAcr := 0
								nFilValDsc := 0
							EndIf
						EndIf
			            
					 	If  (!Empty(nEmpValOri)	.Or. (!Empty(nEmpValPag)) .Or. (!Empty(nEmpValImp));
					 							.Or. (!Empty(nEmpValAcr)) .Or. (!Empty(nEmpValDsc)))
							If (cTemp)->(Eof())    .Or. (cAgrEmp <> Left((cTemp)->FILIAL,2)) 
								@ nLin,001 PSay STR0050 + cAgrEmp	
								@ nLin, 123 PSay Transform(nEmpValOri,"@E 99,999,999.99")
								@ nLin, 137 PSay Transform(nEmpValPag,"@E 99,999,999.99")
								@ nLin, 151 PSay Transform(nEmpValImp,"@E 99,999,999.99")
								@ nLin, 166 PSay Transform(nEmpValAcr,"@E 99,999,999.99")
								@ nLin, 179 PSay Transform(nEmpValDsc,"@E 99,999,999.99")
								nLin++
								nEmpValOri := 0
								nEmpValPag := 0
								nEmpValImp := 0
								nEmpValAcr := 0
								nEmpValDsc := 0				
					   			// ao imprimir o total da empresa executar uma quebra de pagina			
							EndIf
						EndIf
					EndIF
				
				Loop
			EndIf
		EndIf

		If MV_PAR23 == 2 // SIM 
		
			If !Empty(cAgrEmp)
				If (cTemp)->(!Eof()) .And. (cAgrEmp <> Left((cTemp)->FILIAL,2))
					nLin := Cabec(STR0030+If(mv_par16==1,STR0019,STR0020),{|| M1C060CB()} ,"","SM1C060",220)+1 //"Relatorio de Baixas - "###"Pagamentos"###"Recebimentos"					 
				EndIf
	  		EndIf
		
			If cAgrEmp <> Left((cTemp)->FILIAL,2)
				cAgrEmp    := Left((cTemp)->FILIAL,2)
				cEmpAnt    := cAgrEmp //Altera empresa corrente 
				cAliasEsp  := GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
				nEmpValOri := 0
				nEmpValPag := 0
				nEmpValImp := 0
				nEmpValAcr := 0
				nEmpValDsc := 0 
				cAgrFil    := ""
				@ nLin,001 PSay STR0051 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cTemp)->FILIAL,2), "XX1_DESC")
				nLin++
			EndIf
												
			If !Empty(Right((cTemp)->FILIAL,2))
				If cAgrEmp+cAgrFil <> (cTemp)->FILIAL 
					cAgrFil     := Right((cTemp)->FILIAL,2)
					cFilAnt     := cEmpAnt+cAgrFil //Altera filial corrente 
					nFilValOri  := 0
					nFilValPag  := 0
					nFilValImp  := 0
					nFilValAcr  := 0
					nFilValDsc  := 0 
					DbSelectArea("XX2")
					DbSetOrder(1)
	
					If DbSeek((cTemp)->FILIAL)
						@ nLin,004 PSay STR0052 + cAgrFil + "-" + XX2_DSCFIL
					EndIf
					nLin++
				EndIf
				DbSelectArea(cTemp)
			EndIf
		EndIf
	

		nMoeda := 1
		If cPaisLoc != "BRA"				
		   If !Empty((cTemp)->(BANCO+AGENCIA+CONTA))
			  SA6->(DbSetOrder(1))
			  If SA6->(DbSeek(xFilial("SA6")+(cTemp)->(BANCO+AGENCIA+CONTA)))
		   	     cMoedaBco := Str(Max(Val(SA6->A6_MOEDA),1))
			     nMoeda  := Val(cMoedaBco)
		      EndIf
		   EndIf   
		Endif
	
	    If !(mv_par18 == 2 .And. nMoeda != MV_PAR17)
	
			If !Empty((cTemp)->NUM)		// Movto Bancario Manual

				If nLin > 60
					nLin := Cabec(STR0030+If(mv_par16==1,STR0019,STR0020),{|| M1C060CB()} ,"","SM1C060",220)+1 //"Relatorio de Baixas - "###"Pagamentos"###"Recebimentos" 
			    EndIf

			    If mv_par16 == 1 .And. cAuxTipo != "A"// Pagamentos
					SE2->( DbSetOrder(1) )
					SE2->( DbSeek(xFilial("SE5")+(cTemp)->(NUM+PARCELA+TIPO+PESSOA+SERIE)))					
				Else					
					If MV_PAR16 == 2 .And. MV_PAR26 == 2 .And. cAuxTipo != "B"//Vendedores	
					
						If SE1->E1_VEND1 >= MV_PAR27 .And. SE1->E1_VEND1 <= MV_PAR28
							cCompVend1 := SE1->E1_VEND1
						EndIf
						If SE1->E1_VEND2 >= MV_PAR27 .And. SE1->E1_VEND2 <= MV_PAR28
							cCompVend2 := SE1->E1_VEND2
						EndIf
						If SE1->E1_VEND3 >= MV_PAR27 .And. SE1->E1_VEND3 <= MV_PAR28
							cCompVend3 := SE1->E1_VEND3
						EndIf
					
						If cVend1 <> cCompVend1 .Or. cVend2 <> cCompVend2 .Or. cVend3 <> cCompVend3
									
							If !Empty(SE1->E1_VEND1) .Or. !Empty(SE1->E1_VEND2) .Or. !Empty(SE1->E1_VEND3)
								@ nLin, 001 PSay __PrtThinLine()
								nLin += 1
							EndIf	
							
							If !Empty(SE1->E1_VEND1) .And. (SE1->E1_VEND1 >= MV_PAR27 .And. SE1->E1_VEND1 <= MV_PAR28)
						   		@ nLin,001 PSay RetTitle("E1_VEND1" )+": " + SE1->E1_VEND1 +Space(2)+ POSICIONE("SA1",1,SE1->E1_VEND1,"A1_NOME")//Vendedor 1
								nLin += 1
								cVend1 := SE1->E1_VEND1
							EndIf
							If !Empty(SE1->E1_VEND2) .And. (SE1->E1_VEND2 >= MV_PAR27 .And. SE1->E1_VEND2 <= MV_PAR28)
								@ nLin,001 PSay RetTitle("E1_VEND2" )+": " + SE1->E1_VEND2 +Space(2)+ POSICIONE("SA1",1,SE1->E1_VEND2,"A1_NOME")//Vendedor 2
								nLin += 1
								cVend2 := SE1->E1_VEND2 
							EndIf
							If !Empty(SE1->E1_VEND3) .And. (SE1->E1_VEND3 >= MV_PAR27 .And. SE1->E1_VEND3 <= MV_PAR28)
								@ nLin,001 PSay RetTitle("E1_VEND3" )+": " + SE1->E1_VEND3 +Space(2)+ POSICIONE("SA1",1,SE1->E1_VEND3,"A1_NOME")//Vendedor 3
								nLin += 1
								cVend3 := SE1->E1_VEND3
 							EndIf

							
							If !Empty(SE1->E1_VEND1) .Or. !Empty(SE1->E1_VEND2) .Or. !Empty(SE1->E1_VEND3)
							nLin += 1
							EndIf
						EndIf
						
						cVend1 := cCompVend1
						cVend2 := cCompVend2
						cVend3 := cCompVend3
					EndIf				
				EndIF
				
				SE5->(DbGoTo((cTemp)->RECNO))
				
				nValPag := Iif(IsCobDesc().And.SE5->E5_MOVBCO=="2",0,xMoeda(SE5->E5_VALPAG,1,MV_PAR17,(cTemp)->DTBAIXA))
				If MV_PAR31 == 1
					nValor  := Iif(cAuxTipo $ "B|O|P|A|N|M", CompBxVal(), nValPag)
				Else
					nValor  := Iif(cAuxTipo $ "O|P|N|M" .Or. cTipoDoc == "CMP", CompBxVal(), nValPag)
				EndIf
				nMulta  :=  xMoeda(SE5->E5_MULTA+SE5->E5_JUROS,nMoeda,MV_PAR17,SE5->E5_DATA)
				nDesc   :=  xMoeda(SE5->E5_DESC,nMoeda,MV_PAR17,(cTemp)->DTBAIXA)
				nIrrf   :=  xMoeda(SE5->E5_VALIRRF,nMoeda,MV_PAR17,(cTemp)->DTBAIXA)

				DbSelectArea("SA1")
				DbSetOrder(1)
				If DbSeek(xFilial("SA1")+(cTemp)->PESSOA)
					cPessoa := A1_NOME
					If len(cPessoa) > 35
						cPessoa := substr(cPessoa, 1, 35)
					EndIf
				EndIf
								
				// Posiciono no contas a receber ou pagar para retornar a data de vencimento.
				If mv_par16 == 1 // Pagamentos
					DbSelectArea("SE2")
					DbSetOrder(1)
					DbSeek(xFilial("SE2")+(cTemp)->(NUM+PARCELA+TIPO+PESSOA+SERIE))
					dDtVcto := SE2->E2_VENCTO
					nValorOri := SE2->E2_VALOR
					If MV_PAR31 == 1
						nValorO := Iif(cAuxTipo $ "B|O|P|A|N|M", SE2->E2_SALDO, nValorOri)
					Else
						nValorO := Iif(cAuxTipo $ "O|P|N|M" .Or. cTipoDoc == "CMP", SE2->E2_SALDO, nValorOri)
					EndIf
				Else
					DbSelectArea("SE1")
					DbSetOrder(1)
					DbSeek(xFilial("SE1")+(cTemp)->(NUM+PARCELA+TIPO+PESSOA+SERIE))
					dDtVcto := SE1->E1_VENCTO		
					nValorOri:= Iif(IsCobDesc().And.SE5->E5_MOVBCO=="2",0,SE1->E1_VALOR)
					If MV_PAR31 == 1
						nValorO := Iif(cAuxTipo $ "B|O|P|A|N|M", SE1->E1_SALDO, nValorOri)
					Else
						nValorO := Iif(cAuxTipo $ "O|P|N|M" .Or. cTipoDoc == "CMP", SE1->E1_SALDO, nValorOri)
					EndIf
				EndIF
				DbSelectArea("SE5")
				If(mv_par16 == 1 .And. cAuxTipo != "A") .Or. (mv_par16 == 2 .And. cAuxTipo != "B")
					@ nLin, 001 PSay (cTemp)->NUM
					@ nLin, 012 PSay (cTemp)->PARCELA
					@ nLin, 015 PSay (cTemp)->TIPO
					@ nLin, 017 PSay (cTemp)->PESSOA
					@ nLin, 025 PSay cPessoa
					@ nLin, 063 PSay dDtVcto
					      
					If IsCobDesc() .And. SE5->E5_MOVBCO=="2"
						cHist := STR0087//"BAIXADO APÓS RECEB DE COB DESC"
					Else
						cHist := SE5->E5_HISTORI
					EndIf          
					aHistorico:=QuebraStr(cHist,31," ")
					
					For nX:=2 to len(aHistorico)		                                 
			  			nLin++
			  			@ nLin, 075 PSay aHistorico[nX]				
			  	
					Next
					
					nLin++
				
					nSbTotAcr  += nMulta
					nSbTotDesc += nDesc
					nSbTotGer  += nValor
					nSbTotIrrf += nIrrf
					
					If 	Empty(aDocAnt) .Or. aScan(aDocAnt,(cTemp)->(NUM+PARCELA+TIPO+PESSOA+SERIE)) == 0
						nEmpValOri  += nValorO
						nSbTotGerO += nValorO
						aAdd(aDocAnt ,(cTemp)->(NUM+PARCELA+TIPO+PESSOA+SERIE))					
						lDocAnt := .F.
					Else
						lDocAnt := .T.
					EndIf
					
	
					//Valor total Empresa
					nEmpValPag  += nValor
					nEmpValImp  += nIrrf
					nEmpValAcr  += nMulta
					nEmpValDsc  += nDesc
					
					//Valor total Filial
					If !Empty(cAgrFil)
						nFilValOri += nValorO
						nFilValPag += nValor
						nFilValImp += nIrrf				
						nFilValAcr += nMulta
						nFilValDsc += nDesc														
					Endif
				EndIf
			lFlag := .T.
		Else
    		lFlag := .F.		//Indica que não existe titulo referente a essa movimentacao.
		EndIf
				
		(cTemp)->(DbSkip())
		If lFlag// Se falso, movimento gerado pela movimentacao bancaria (Nao possui titulo a pagar ou receber)
			If mv_par01 == 3 // Numero 
				lImpSbTot := .F.
					nTotAcr  += nMulta
					nTotDesc += nDesc
					nTotGer  += nValor
					nTotIrrf += nIrrf
					If !lDocAnt					
				  		nTotGerO += nValorO
			   		EndIf
			ElseIf mv_par01 == 2  // Banco+Agencia+Conta
				If cChave <> (cTemp)->(BANCO+AGENCIA+CONTA)
					cChave := (cTemp)->(BANCO+AGENCIA+CONTA)
					lImpSbTot := .T.
				EndIf
			ElseIf mv_par01 == 1 //
				If cChave <> (cTemp)->DTBAIXA
					cChave := (cTemp)->DTBAIXA
					lImpSbTot := .T.
				EndIf
			ElseIf mv_par01 == 4 //Categoria financeira
				If cChave <> (cTemp)->CODCAT
					cChave := (cTemp)->CODCAT
					lImpSbTot := .T.
				EndIf
			EndIf
		EndIf
		If lImpSbTot .Or. (cTemp)->(Eof())	.Or. ((cAgrEmp+cAgrFil)    <> (cTemp)->FILIAL        .And. (!Empty(nFilValOri);
												.Or. (!Empty(nFilValPag)) .Or. (!Empty(nFilValImp)) .Or. (!Empty(nFilValAcr)) .Or. (!Empty(nFilValDsc))))
			If mv_par26 != 2									
				@ nLin, 001 PSay __PrtThinLine()
				nLin++
				@ nLin, 001 PSay STR0032  //"SubTotal"	
				@ nLin, 123 PSay Transform(nSbTotGerO,"@E 99,999,999.99")
				@ nLin, 137 PSay Transform(nSbTotGer,"@E 99,999,999.99")
				@ nLin, 151 PSay Transform(nSbTotIrrf,"@E 99,999,999.99")
				@ nLin, 166 PSay Transform(nSbTotAcr,"@E 99,999,999.99")
				@ nLin, 179 PSay Transform(nSbTotDesc,"@E 99,999,999.99")	
				nLin ++
				@ nLin, 001 Psay __PrtThinLine()
				nLin += 2
			EndIf	
				
			If MV_PAR01 <> 3
				nTotAcr  += nSbTotAcr
				nTotDesc += nSbTotDesc
				nTotGer  += nSbTotGer
				nTotIrrf += nSbTotIrrf
				nTotGerO += nSbTotGerO
			EndIf
				
			nSbTotGer  := 0
			nSbTotAcr  := 0
			nSbTotDesc := 0
			nSbTotIrrf := 0
			nSbTotGerO := 0
				
			lImpSbTot := .F.
		EndIF
		
		If MV_PAR23 == 2 // SIM
	        
			If !Empty(cAgrFil)
				If (cTemp)->(Eof()) 	.Or. ((cAgrEmp+cAgrFil) <> (cTemp)->FILIAL .And. (!Empty(nFilValOri);
								 		.Or. (!Empty(nFilValPag)) .Or. (!Empty(nFilValImp)) .Or. (!Empty(nFilValAcr)) .Or. (!Empty(nFilValDsc))))
					@ nLin, 004 PSay STR0049 + cAgrFil 
					@ nLin, 123 PSay Transform(nFilValOri,"@E 99,999,999.99")
					@ nLin, 137 PSay Transform(nFilValPag,"@E 99,999,999.99")
					@ nLin, 151 PSay Transform(nFilValImp,"@E 99,999,999.99")
					@ nLin, 166 PSay Transform(nFilValAcr,"@E 99,999,999.99")
					@ nLin, 179 PSay Transform(nFilValDsc,"@E 99,999,999.99")
					nLin++
					nLin++
					nFilValOri := 0
					nFilValPag := 0
					nFilValImp := 0
					nFilValAcr := 0
					nFilValDsc := 0
				EndIf
			EndIf
            
		 	If  (!Empty(nEmpValOri)		.Or. (!Empty(nEmpValPag)) .Or. (!Empty(nEmpValImp));
		 									.Or. (!Empty(nEmpValAcr)) .Or. (!Empty(nEmpValDsc)))
				If (cTemp)->(Eof())    	.Or. (cAgrEmp <> Left(SE5->E5_FILIAL,2)) 
					@ nLin,001 PSay STR0050 + cAgrEmp	
					@ nLin, 123 PSay Transform(nEmpValOri,"@E 99,999,999.99")
					@ nLin, 137 PSay Transform(nEmpValPag,"@E 99,999,999.99")
					@ nLin, 151 PSay Transform(nEmpValImp,"@E 99,999,999.99")
					@ nLin, 166 PSay Transform(nEmpValAcr,"@E 99,999,999.99")
					@ nLin, 179 PSay Transform(nEmpValDsc,"@E 99,999,999.99")
					nLin++
					nEmpValOri := 0
					nEmpValPag := 0
					nEmpValImp := 0
					nEmpValAcr := 0
					nEmpValDsc := 0				
		   			// ao imprimir o total da empresa executar uma quebra de pagina			
				EndIf
			EndIf
		EndIF
		
		EndIf
		
	EndDo
		
EndDo

@ nLin, 001 PSay __PrtFatLine()
nLin++
@ nLin, 001 PSay STR0033  //"Total Geral"
@ nLin, 123 PSay Transform(nTotGerO,"@E 99,999,999.99")//122
@ nLin, 137 PSay Transform(nTotGer,"@E 99,999,999.99")//122
@ nLin, 151 PSay Transform(nTotIrrf,"@E 99,999,999.99")//141
@ nLin, 166 PSay Transform(nTotAcr,"@E 99,999,999.99")//156
@ nLin, 179 PSay Transform(nTotDesc,"@E 99,999,999.99")//171

nLin++
@ nLin, 001 PSay __PrtFatLine()


Roda()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cTemp)
DbCloseArea()
FErase(cTemp+GetDbExtension())
FErase(cTemp+OrdBagExt())

cEmpAnt    := cEmpBak
cFilAnt    := cFilBak
cAliasEsp  := GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First	

RestArea( aAreaXX2 )
RestArea( aAreaXX1 )	

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M1C060CB ³ Autor ³ Wanderley Goncalves   ³ Data ³26.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cabecalho Relatorio de Baixas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M1C060CB()        						                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³               				                              ³±±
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
Static Function  M1C060CB()

//Numero        P  TP Pessoa Nome Pessoa                              Vencto     Historico                                          Dt.Baixa                Valor         Acrescimos          Descontos Dt.Digitacao
//1234567890123 12  1 123456 1234567890123456789012345678901234567890 99/99/9999 12345678901234567890123456789012345678901234567890 99/99/9999 999,999,999,999.99 999,999,999,999.99 999,999,999,999.99 99/99/9999

Local cString :=	" "+STR0034 + Space(11-Len(STR0034))+;  //"Numero"
					"P"+Space(01)+;
					STR0035 + Space(03-Len(STR0035))+; //"TP"
					STR0036 + Space(07-Len(STR0036))+; //"Pessoa"
					STR0037 + Space(39-Len(STR0037))+; //"Nome Pessoa"
					STR0038 + Space(09-Len(STR0038))+; //"Vencto"
					STR0039 + Space(41-Len(STR0039))+; //"Historico"
					STR0040 + Space(12-Len(STR0040))+; //"Dt.Baixa"
					STR0048 + Space(13-Len(STR0040))+; //"Valor Orig."
					STR0041 + Space(19-Len(STR0041))+; //"Valor Pag"
					STR0047 + Space(9-Len(STR0047))+; //"IRRF"
					STR0042 + Space(14-Len(STR0042))+; //"Acrescimos"
					STR0043 + Space(11-Len(STR0043))+; //"Descontos"
					STR0044 + Space(10-Len(STR0044))+; //"Digitacao"
					STR0045 + Space(9-Len(STR0045))+; //"Cat.Fin"
					STR0046                            //"Filial"

Return cString
                          
Function QuebraStr(cString,nTamanho, cQuebra)
Local aString := {}
Local nX
Local cStrAux
DEFAULT cQuebra := Space(1)

While Len(cString) > 0
	cString := AllTrim(cString)
	cStrAux := Subs(cString, 1, nTamanho)
	
	If Len(cString) > 0 .And. Len(cStrAux) >= nTamanho
		nX := nTamanho
		While nX > 0 .And. Subs(cStrAux, Len(cStrAux), 1) != cQuebra
			nX--
			cStrAux := Subs(cStrAux, 1, nX)
		End
	
		If nX > 0
			cString := Subs(cString, nX+1)
		Else
			cStrAux := Subs(cString, 1, nTamanho)	
		   cString := Subs(cString, nTamanho+1)
		EndIf
	Else
		cStrAux := Subs(cString, 1, nTamanho)	
	   cString := Subs(cString, nTamanho+1)
	EndIf	
	aAdd(aString, Padr(cStrAux,nTamanho))
End

Return aString

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetFiltro ºAutor  ³Guilherme Spadaccia º Data ³  25/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³Retorna o filtro a ser executado pelo reltorio TReport      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetFiltro(lReport,oReport)
Local cFiltroE5   := ""

cFiltroE5 := 'DtoS(E5_DATA)>="'+DtoS(mv_par02)+'".And.DtoS(E5_DATA)<="'+DtoS(mv_par03)+'".And.'
cFiltroE5 += 'E5_BANCO>="'+mv_par04+'".And.E5_BANCO<="'+mv_par05+'".And.'
cFiltroE5 += 'E5_AGENCIA>="'+mv_par06+'".And.E5_AGENCIA<="'+mv_par07+'".And.'
cFiltroE5 += 'E5_CONTA>="'+mv_par08+'".And.E5_CONTA<="'+mv_par09+'".And.'
cFiltroE5 += 'E5_PESSOA>="'+mv_par10+'".And.E5_PESSOA<="'+mv_par11+'".And.'
cFiltroE5 += 'E5_TIPO>="'+mv_par12+'".And.E5_TIPO<="'+mv_par13+'".And.'
cFiltroE5 += 'E5_CODCAT>="'+mv_par19+'".And.E5_CODCAT<="'+mv_par20+'".And.'
cFiltroE5 += 'DtoS(E5_DTDIGIT)>="'+DtoS(mv_par14)+'".And.DtoS(E5_DTDIGIT)<="'+DtoS(mv_par15)+ '".And.'
cFiltroE5 += 'E5_RECPAG=="'+If(mv_par16==1,"P","R")+'" .And. '

If MV_PAR23 == 1 // NAO
	cFiltroE5 += 'E5_FILIAL == "'+xFilial("SE5")+'".And. '
Else
	cFiltroE5 += SmFiltrFil(MV_PAR24, MV_PAR25, "SE5")
EndIf

cFiltroE5 += 'E5_FILORIG>="'+mv_par21+'".And.E5_FILORIG<="'+mv_par22+'".And.'
cFiltroE5 += 'E5_NUM<>" "'

If lReport
	If(!Empty(oReport:Section(2):GetAdvplExp('SE5')))
		cFiltroE5+= " .And. "+oReport:Section(2):GetAdvplExp('SE5')
	EndIf
EndIf

Return cFiltroE5

/*/{Protheus.doc} M1C060Temp
Calcula valor ainda não compensado de pagamentos/recebimentos antecipados, ou outros tipos de títulos de compensação

@author Paulo Barbosa
@since 18/05/2016
/*/
Static Function CompBxVal()
Local nRet    := 0
If mv_par16 == 1 // Pagamentos
	DbSelectArea("SE2")
	DbSetOrder(1)
	DbSeek((cTemp)->(FILIAL+NUM+PARCELA+TIPO+PESSOA+SERIE))
	nRet := SE2->E2_SALDO
Else
	DbSelectArea("SE1")
	DbSetOrder(1)
	DbSeek((cTemp)->(FILIAL+NUM+PARCELA+TIPO+PESSOA+SERIE))
	nRet := SE1->E1_SALDO
EndIf

nRet := xMoeda(nRet,1,MV_PAR17,(cTemp)->DTBAIXA)

Return nRet

/*/{Protheus.doc} GetCatSE
Verifica filtro de categoria diretamente no título.
Usado para impressão de baixas por cheques, onde a categoria da baixa ainda não foi definida.

@author Paulo Barbosa
@since 18/11/2016
/*/
Static Function GetCatSE(cTab, cChave)
Local cRet      := ""
Local aArea     := GetArea()
Local cPrefix   := FPrefix(cTab)
DbSelectArea(cTab)
DbSetOrder(1)

If DbSeek(cChave)
	cRet := &((cTab)->(cPrefix+"_CODCAT"))
EndIf

RestArea(aArea)
Return AllTrim(cRet)
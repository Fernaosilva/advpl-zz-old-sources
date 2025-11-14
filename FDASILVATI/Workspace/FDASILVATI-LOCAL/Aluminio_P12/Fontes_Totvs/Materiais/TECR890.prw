#include "protheus.ch"
#INCLUDE "REPORT.CH"
#INCLUDE "TECR890.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTECR890   บAutor  ณMicrosiga           บ Data ณ  24/03/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Realizar a listagem dos funcionแrios que estใo Afastados   บฑฑ
ฑฑบ          ณ pelo INSS para controle do ๓rgใo regulamentador da แrea de บฑฑ
ฑฑบ          ณ seguran็a (Policia Federal)                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function TECR890()

Local oReport	:= Nil

Private cPerg	:= "TECR890"

//Cria็ใo das Perguntas
CriaSx1()

Pergunte(cPerg,.F.)

oReport	:= ReportDef()
oReport:PrintDialog()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportDef บAutor  ณMicrosiga           บ Data ณ  24/03/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Impressใo do relat๓rio TECR890                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportDef()

Local oReport	:= Nil
Local oSection1	:= Nil
Local oSection2	:= Nil

Private cAliasSRA	:= "SRA"

oReport := TReport():New("TECR890",STR0001,cPerg,{|oReport| PrintReport(oReport)},STR0002) //"Relatorio de Afastados INSS" "Afastados INSS"

oSection1 := TRSection():New(oReport,STR0003,"SRJ") //"Fun็๕es"

TRCell():New(oSection1,"RJ_FUNCAO","SRJ")
TRCell():New(oSection1,"RJ_DESC","SRJ",STR0004) //"Nome da Fun็ใo"

oSection2 := TRSection():New(oSection1,STR0005,"SRA") //"Funcionแrios"

TRCell():New(oSection2,"RA_MAT","SRA",STR0006) //"C๓digo"
TRCell():New(oSection2,"RA_NOME","SRA",STR0007) //"Funcionแrio"
TRCell():New(oSection2,"ABS_LOCAL" ,/*Tabela*/,"Local",PesqPict("ABS","ABS_LOCAL"),TamSX3("ABS_LOCAL")[1],/*lPixel*/,{||Getlocal()})
TRCell():New(oSection2,"SITUAC",/*Tabela*/,STR0008,"@"						 ,15					,/*lPixel*/,{||STR0011})	// "Situa็ใo" "Afastado INSS"
TRCell():New(oSection2,"R8_TIPO","SR8")
TRCell():New(oSection2,"R8_DATAINI","SR8")
TRCell():New(oSection2,"R8_DATAFIM","SR8")
TRCell():New(oSection2,"RA_TNOTRAB","SRA")
TRCell():New(oSection2,"ENTRA1" ,/*Tabela*/,STR0009,PesqPict("SPJ","PJ_ENTRA1"),TamSX3("PJ_ENTRA1")[1],/*lPixel*/,{||GetSPJ("ENTRA1")}) //"Inํcio Turno"
TRCell():New(oSection2,"SAIDA2" ,/*Tabela*/,STR0010,PesqPict("SPJ","PJ_SAIDA2"),TamSX3("PJ_SAIDA2")[1],/*lPixel*/,{||GetSPJ("SAIDA2")}) //"Fim Turno"

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPrintReportบAutor  ณMicrosiga          บ Data ณ  24/03/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PrintReport(oReport)

Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local cFiltro   := ""
Local cSeek		:= ""
Local cTpResc	:= iif(MV_PAR02==1,"O","P")

Private cAliasSRA	:= GetNextAlias()


cPart	:= "%"
cPart	+= " AND R8_TIPO = '"+cTpResc+"'"
cPart	+= " AND R8_DATAINI < '"+Dtos(dDatabase-14)+"'"
If !Empty(MV_PAR01)
	cPart	+= " AND RJ_FUNCAO = '"+MV_PAR01+"'"
EndIf
cPart	+= "%"

oSection1:BeginQuery()

BeginSql Alias cAliasSRA
	
	SELECT RA_FILIAL, RJ_FUNCAO, RJ_DESC, RA_MAT, RA_NOME, RA_TNOTRAB, R8_TIPO, R8_DATAINI, R8_DATAFIM,
	RA_VIEMRAI, RA_TIPOADM, RA_CATFUNC
	FROM %table:SRJ% SRJ, %table:SRA% SRA, %table:SR8% SR8
	WHERE SRJ.%notDel%
	AND SRA.%notDel%
	AND SR8.%notDel%
	AND RJ_FILIAL = %xfilial:SRJ%
	AND RA_FILIAL = %xfilial:SRA%
	AND R8_FILIAL = %xfilial:SR8%
	AND RJ_FUNCAO = RA_CODFUNC
	AND RA_MAT = R8_MAT
	%Exp:cPart%
	ORDER BY RJ_FUNCAO, RA_MAT
	
EndSql

oSection1:EndQuery()

oSection2:SetParentQuery()
oSection2:SetParentFilter({|cParam| (cAlias)->RJ_FUNCAO == cParam .and. Fm400Filtro() },{|| (cAlias)->RJ_FUNCAO})


oSection1:Print()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetlocal  บAutor  ณMicrosiga           บ Data ณ  30/03/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca o ๚ltimo local de aloca็ใo do funcionแrio            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function Getlocal

Local aArea	:= GetArea()
Local cRet	:= ""
Local cMatric	:= (cAliasSRA)->RA_MAT
Local dDataIni	:= (cAliasSRA)->R8_DATAINI
Local cAliasTmp	:= GetNextAlias()
Local cFilter	:= ""

cFilter	+= "%"
cFilter	+= " AND AA1_CDFUNC = '"+cMatric+"'
cFilter	+= " AND ABB_DTINI <= '"+Dtos(dDataIni)+"'
cFilter	+= "%"


BeginSql Alias cAliasTmp
	
	SELECT ABB_CODTEC, ABB_DTINI, ABB_HRINI, ABB_DTFIM, ABB_HRFIM, ABS_LOCAL, ABS_DESCRI
	FROM %table:ABB% ABB, %table:ABS% ABS, %table:AA1% AA1
	WHERE ABB.%notDel%
	AND ABS.%notDel%
	AND AA1.%notDel%
	AND ABB_FILIAL = %xfilial:ABB%
	AND ABS_FILIAL = %xfilial:ABS%
	AND AA1_FILIAL = %xfilial:AA1%
	AND ABB.ABB_LOCAL = ABS.ABS_LOCAL
	AND ABB.ABB_CODTEC = AA1.AA1_CODTEC
	%Exp:cFilter%
	ORDER BY ABB_DTINI DESC, ABB_HRINI DESC
	
EndSql

cRet	:= (cAliasTmp)->ABS_LOCAL

RestArea(aArea)

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGetlocal  บAutor  ณMicrosiga           บ Data ณ  30/03/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca o ๚ltimo local de aloca็ใo do funcionแrio            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GetSPJ(cEntSai)

Local aArea	:= GetArea()
Local aAreaSPJ	:= SPJ->(GetArea())
Local dRet	:= ctod("  /  /  ")
Local cTnotrab	:= (cAliasSRA)->RA_TNOTRAB
Local cAliasTmp	:= GetNextAlias()
Local cFilter	:= ""


//Posiciona no registro da tabela SPJ - Turno de trabalho
SPJ->(DbsetOrder(1))
SPJ->(DbSeek(xFilial("SPJ")+cTnotrab))
While SPJ->(!Eof()) .and. SPJ->PJ_FILIAL == xFilial("SPJ") .and. SPJ->PJ_TURNO == cTnotrab
	If SPJ->PJ_TPDIA == "S"
		If cEntSai == "ENTRA1"
			dRet	:= SPJ->PJ_ENTRA1
		Else
			dRet	:= SPJ->PJ_SAIDA2
		EndIf
		Exit
	EndIf
	SPJ->(Dbskip())
End

RestArea(aAreaSPJ)
RestArea(aArea)

Return dRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaSX1   บAutor  ณMicrosiga           บ Data ณ  24/03/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo para criar/ajustar o arquivo de perguntas SX1       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CriaSX1()

Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}


aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, "C๓digo da fun็ใo que serแ")				//"C๓digo da fun็ใo que serแ considerada para emissใo do relat๓rio"
Aadd (aHelpPor, "considerada para emissใo do relat๓rio")
Aadd (aHelpEng, "C๓digo da fun็ใo que serแ")				//"C๓digo da fun็ใo que serแ considerada para emissใo do relat๓rio"
Aadd (aHelpEng, "considerada para emissใo do relat๓rio")
Aadd (aHelpSpa, "C๓digo da fun็ใo que serแ")				//"C๓digo da fun็ใo que serแ considerada para emissใo do relat๓rio"
Aadd (aHelpSpa, "considerada para emissใo do relat๓rio")

PutSx1(cPerg,"01","C๓digo da Fun็ใo","C๓digo da Fun็ใo","C๓digo da Fun็ใo","mv_ch1","C",05,0,0,"G",'Vazio() .or. ExistCpo("SRJ")',"SRJ","","","MV_PAR01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, "Tipo de Afastamento que serแ")	//"Tipo de afastamento que serแ considerado para emissใo do relat๓rio"
Aadd (aHelpPor, "considerado para emissใo do relat๓rio")
Aadd (aHelpEng, "Tipo de Afastamento que serแ")	//"Tipo de afastamento que serแ considerado para emissใo do relat๓rio"
Aadd (aHelpEng, "considerado para emissใo do relat๓rio")
Aadd (aHelpSpa, "Tipo de Afastamento que serแ")	//"Tipo de afastamento que serแ considerado para emissใo do relat๓rio"
Aadd (aHelpSpa, "considerado para emissใo do relat๓rio")

PutSx1(cPerg,"02","Tipo do Afastamento","Tipo do Afastamento","Tipo do Afastamento","mv_ch2","C",1,,1,"C","","","","","MV_PAR02","Acidente de Trabalho","","","","Doen็a","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

Return Nil



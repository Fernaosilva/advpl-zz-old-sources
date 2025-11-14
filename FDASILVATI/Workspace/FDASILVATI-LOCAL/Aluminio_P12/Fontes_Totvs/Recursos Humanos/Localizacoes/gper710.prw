#Include "PROTHEUS.CH"
#INCLUDE "GPER710.CH" 
#Include "REPORT.CH"
#DEFINE   nColMax	3050
#DEFINE   nLinMax  2900

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออออัออออออออออออออออออออหอออออออัอออออออออออออออปฑฑ
ฑฑบPrograma  ณGPER710    บAutor   ณErika Kanamori      บ Data  ณ  03/19/08     บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออออฯออออออออออออออออออออสอออออออฯอออออออออออออออนฑฑ
ฑฑบDesc.     ณGera็ใo da Planilla de Aportes AFPดs                             บฑฑ
ฑฑบ          ณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                              บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS      ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑ|Luciana     |03/08/09|18153/2009 |Ajuste no Relatorio Aportes AFP para      |ฑฑ 
ฑฑ|            |        |           |considerar os dias proporcionais em caso  |ฑฑ 
ฑฑ|            |        |           |admissao e demissao no mes que esta sendo |ฑฑ 
ฑฑ|            |        |           |gerado o relatorio                        |ฑฑ 
ฑฑ|Luciana     |21/09/09|22681/2009 |Tratamento para considerar os dias propor-|ฑฑ 
ฑฑ|            |        |           |cionais em caso de faltas sem justificati-|ฑฑ 
ฑฑ|            |        |           |vas.                                      |ฑฑ 
ฑฑ|Luciana     |04/12/09|28462/2009 |Tratamento para considerar os dias propor-|ฑฑ 
ฑฑ|            |        |           |cionais baseados no campo R9_Desc da tabe-|ฑฑ 
ฑฑ|            |        |           |la SR9 nos casos de admissao e demissao.  |ฑฑ 
ฑฑ|Alex        |29/12/09|30658/2009 |Adapta็ใo para a Gestใo corporativa       |ฑฑ 
ฑฑ|            |        |           |respeitar o grupo de campos de filiais.   |ฑฑ 
ฑฑ|L.Trombini  |20/06/11|006600/2011|Inclusao e ajustes de colunas de acordo   |ฑฑ 
ฑฑ|            |        |           |com o novo layout do relatorio            |ฑฑ  
ฑฑ|Claudinei S.|09/01/12|022252/2011|Ajuste para a padroniza็ใo da impressใo em|ฑฑ 
ฑฑ|            |        |     TDPBYP|paisagem e do cabe็alho em Ano/Mes/Dia.   |ฑฑ 
ฑฑ|Claudinei S.|31/10/12|027383/2012|Ajuste nas colunas 21,22,23 e 24 conforme |ฑฑ 
ฑฑ|            |        |     TG2014|leiaute.                                  |ฑฑ 
ฑฑ|M.Silveira  |19/02/13|     TGJFA1|Ajustes p/disponibilizar os campos NUA/CUA|ฑฑ
ฑฑ|            |        |           |EXT e DEPTO que sao exigidos por lei.     |ฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GPER710()
/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Define Variaveis Private(Basicas)                            ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
Private nomeprog	:= "GPER710"
Private aReturn 	:={ , 1,, 2, 2, 1,"",1 }
Private nLastKey 	:= 0
Private cPerg   	:= "GPR710"

/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Variaveis Utilizadas na funcao IMPR                          ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
Private Titulo     := STR0024		//"Planilla de Aportes AFPดs"
Private nTamanho   := "G"                        
Private nTipo      := 1
Private cFilialDe  := "" 
Private cFilialAte := ""
Private cMes       := ""
Private cAno       := ""
Private cMatDe     := ""
Private cMatAte    := ""
Private cCustoDe   := ""
Private cCustoAte  := ""
Private cNomeDe    := ""
Private cNomeAte   := ""
Private cSit       := ""
Private cCat       := "" 
Private nQtdDias   := 0
Private oPrint
Private oReport
Private lCpoAlfNum := IIf(SRA->(Fieldpos("RA_ALFANUM")) > 0, .T., .F.)  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjetos para Impressao Grafica - Declaracao das Fontes Utilizadas.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private  oFont06, oFont07, oFont08, oFont10, oFont12n  
                  
oFont06  := TFont():New("Courier New",6.5,6.6,,.F.,,,,.T.,.F.)
oFont07  := TFont():New("Courier New",07,07,,.F.,,,,.T.,.F.)
oFont08  := TFont():New("Courier New",08,08,,.F.,,,,.T.,.F.)
oFont10  := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)  
oFont12n := TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.)     /*Negrito*/ 

AjustaSX1T()
pergunte(cPerg,.F.)

/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Variaveis utilizadas para parametros                         ณ
ณ mv_par01        //  Tipo de Relatorio(AFP Prevision ou Futuroณ
ณ mv_par02        //  Filial De						           ณ 
ณ mv_par03        //  Filial Ate					           ณ
ณ mv_par04        //  Mes/Ano Competencia Inicial?             |
ณ mv_par05        //  Matricula De                             ณ
ณ mv_par06        //  Matricula Ate                            ณ
ณ mv_par07        //  Centro de Custo De                       ณ
ณ mv_par08        //  Centro de Custo Ate                      ณ
ณ mv_par09        //  Nome De                                  ณ
ณ mv_par10        //  Nome Ate                                 ณ
ณ mv_par11        //  Situa็๕es a imp?                         ณ
ณ mv_par12        //  Categorias a imp?                        ณ 
ณ mv_par13        //  Quantidade de dias cotados?              ณ    
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Carregando variaveis mv_par?? para Variaveis do Sistema.     ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
nOrdem   := aReturn[8]


	oReport := ReportDef()
	oReport:lParamPage:=.F.
	oReport:PrintDialog()
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportDef บAutor  ณLuis Samaniego      บ Data ณ  04/08/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportDef()
/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Define Variaveis Locais (Basicas)                            ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
Local cTitulo 	:= STR0024 //"Planilla de Aportes AFPดs"
Local cDesc1 		:= STR0024 //"Planilla de Aportes AFPดs"

Local oReport    
Local oSection1	//Section Cabecalho
Local oSection2	//Section Cabecalho

	oReport := TReport():New(cTitulo,cTitulo,cPerg,{|oReport| IMPFUT()},cDesc1)
	oReport:nFontBody := 6
	oReport:lBold := .T.
	oReport:SetLandscape(.T.)
	oReport:SetTotalInLine(.F.)
	oReport:lPageBreak := .F.
	oReport:lHeaderVisible := .F.
	oReport:lFooterVisible := .F.

Return (oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportPrevบAutor  ณLuis Samaniego      บ Data ณ  04/08/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportPrev(oReport)
/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Define Variaveis Locais (Basicas)                            ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
Local cTitulo 	:= STR0024 //"Planilla de Aportes AFPดs"
Local cDesc1 		:= STR0024 //"Planilla de Aportes AFPดs"
 
Local oSection1	//Section Cabecalho
Local oSection2	//Section Cabecalho
	
	oSection1 := TRSection():New(oReport,"HOJA1",,,,,,,,,,,,,,,,,,,)
	oSection1:SetTotalInLine(.F.)  
	oSection1:SetHeaderSection(.F.)
	oSection1:SetHeaderPage(.T.)	
	oSection1:SetLineStyle(.F.)   	

	TRCell():New(oSection1, "TIPODOC"     , "", "TIPO DOC."	                 , , 05,.F.)
	TRCell():New(oSection1, "NUMDOC"      , "", "NUMERO DOCUMENTO"           , , 10,.F.)
	TRCell():New(oSection1, "ALFADOC"     , "", "ALFANUMERICO DEL DOCUMENTO" , , 10,.F.)
	TRCell():New(oSection1, "NUACUA"      , "", "NUA / CUA"                  , , 06,.F.)
	TRCell():New(oSection1, "PATERNO"     , "", "AP. PATERNO"                , , 20,.F.)
	TRCell():New(oSection1, "MATERNO"     , "", "AP. MATERNO"                , , 20,.F.)
	TRCell():New(oSection1, "CASADA"      , "", "AP. CASADA"                 , , 20,.F.)
	TRCell():New(oSection1, "PRINOMBRE"   , "", "PRIMER NOMBRE"              , , 15,.F.)
	TRCell():New(oSection1, "SEGNOMBRE"   , "", "SEG. NOMBRE"                , , 15,.F.)
	TRCell():New(oSection1, "NOVEDAD"     , "", "NOVEDAD"                    , , 02,.F.)
	TRCell():New(oSection1, "FECNOVEDAD"  , "", "FECHA NOVEDAD"              , , 08,.F.)
	TRCell():New(oSection1, "DIAS"        , "", "DIAS"                       , , 03,.F.)
	TRCell():New(oSection1, "TOTALGANADO" , "", "TOTAL GANADO"               , , 12,.F.)
	TRCell():New(oSection1, "TIPCOTI"     , "", "TIPO COTIZANTE"             , , 12,.F.)
	TRCell():New(oSection1, "TIPASEG"     , "", "TIPO ASEGURADO"             , , 12,.F.)
	
	oSection2 := TRSection():New(oReport,"HOJA2",,,,,,,,,,,,,,,,,,,)
	oSection2:SetTotalInLine(.F.)  
	oSection2:SetHeaderSection(.F.)
	oSection2:SetHeaderPage(.T.)	
	oSection2:SetLineStyle(.F.)

	TRCell():New(oSection2, "TIPODOC"     , "", "TIPO DOC."	                 , , 05,.F.)
	TRCell():New(oSection2, "NUMDOC"      , "", "NUMERO DOCUMENTO"           , , 10,.F.)
	TRCell():New(oSection2, "ALFADOC"     , "", "ALFANUMERICO DEL DOCUMENTO" , , 10,.F.)
	TRCell():New(oSection2, "NUACUA"      , "", "NUA / CUA"                  , , 06,.F.)
	TRCell():New(oSection2, "PATERNO"     , "", "AP. PATERNO"                , , 20,.F.)
	TRCell():New(oSection2, "MATERNO"     , "", "AP. MATERNO"                , , 20,.F.)
	TRCell():New(oSection2, "CASADA"      , "", "AP. CASADA"                 , , 20,.F.)
	TRCell():New(oSection2, "PRINOMBRE"   , "", "PRIMER NOMBRE"              , , 15,.F.)
	TRCell():New(oSection2, "SEGNOMBRE"   , "", "SEG. NOMBRE"                , , 15,.F.)
	TRCell():New(oSection2, "NOVEDAD"     , "", "NOVEDAD"                    , , 02,.F.)
	TRCell():New(oSection2, "FECNOVEDAD"  , "", "FECHA NOVEDAD"              , , 08,.F.)
	TRCell():New(oSection2, "DIAS"        , "", "DIAS"                       , , 03,.F.)
	TRCell():New(oSection2, "TOTALGANADO" , "", "TOTAL GANADO"               , , 12,.F.)
	TRCell():New(oSection2, "TIPCOTI"     , "", "TIPO COTIZANTE"             , , 12,.F.)
	TRCell():New(oSection2, "TIPASEG"     , "", "TIPO ASEGURADO"             , , 12,.F.)
		
Return (oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportFutuบAutor  ณLuis Samaniego      บ Data ณ  04/08/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportFutu()
/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Define Variaveis Locais (Basicas)                            ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
Local cTitulo 	:= STR0024 //"Planilla de Aportes AFPดs"
Local cDesc1 		:= STR0024 //"Planilla de Aportes AFPดs"

Local oSection1	//Section Cabecalho
Local oSection2	//Section Cabecalho
	
	oSection1 := TRSection():New(oReport,"HOJA1",,,,,,,,,,,,,,,,,,,)
	oSection1:SetTotalInLine(.F.)  
	oSection1:SetHeaderSection(.F.)
	oSection1:SetHeaderPage(.T.)	
	oSection1:SetLineStyle(.F.)   	

	TRCell():New(oSection1, "NO1"      , "", "No"                 ,"" , 05,.F.)
	TRCell():New(oSection1, "TIPO"     , "", "TIPO"               ,"@!" , 10,.F.)
	TRCell():New(oSection1, "NO2"      , "", "No"                 ,"" , 10,.F.)
	TRCell():New(oSection1, "EXT"      , "", "EXTENSIำN"          ,"@!" , 06,.F.)
	TRCell():New(oSection1, "NAUCAU"   , "", "NUA/CUA"            ,"@!" , 20,.F.)
	TRCell():New(oSection1, "PATERNO"  , "", "APELLIDO (PATERNO)" ,"" , 20,.F.)
	TRCell():New(oSection1, "MATERNO"  , "", "APELLIDO (MATERNO)" ,"" , 20,.F.)
	TRCell():New(oSection1, "CASADA"   , "", "APELLIDO (CASADA)"  ,"@!" , 15,.F.)
	TRCell():New(oSection1, "NOMBRE1"  , "", "PRIMER NOMBRE"      ,"@!" , 15,.F.)
	TRCell():New(oSection1, "NOMBRE2"  , "", "SEGUNDO NOMBRE"     ,"@!" , 02,.F.)
	TRCell():New(oSection1, "DEPTO"    , "", "DEPARTAMENTO"       ,"@!" , 08,.F.)
	TRCell():New(oSection1, "NOVEDAD"  , "", "NOVEDAD"            ,"@!" , 03,.F.)
	TRCell():New(oSection1, "FCHNOV"   , "", "FECHA NOVEDAD"      ,"" , 12,.F.)
	TRCell():New(oSection1, "DIAS"     , "", "DIAS COTIZADOS"     ,"@!" , 12,.F.)
	TRCell():New(oSection1, "TIPASEG"  , "", "TIPO ASEGURADO"     ,"@!" , 12,.F.)
	TRCell():New(oSection1, "TOTAL1"   , "", "TOTAL GANADO (21)"  ,"@!" , 12,.F.)
	TRCell():New(oSection1, "TOTAL2"   , "", "TOTAL GANADO (22)"  ,"@!" , 12,.F.)
	TRCell():New(oSection1, "TOTAL3"   , "", "TOTAL GANADO (23)"  ,"@!" , 12,.F.)
	TRCell():New(oSection1, "TOTAL4"   , "", "TOTAL GANADO (24)"  ,"@!" , 12,.F.)
	TRCell():New(oSection1, "COTIZ"    , "", "COTIZ ADIC."        ,"@!" , 12,.F.)
	TRCell():New(oSection1, "TOTGFVIV" , "", "TOTAL GAN VIVIENDA" ,"@!" , 12,.F.)
	TRCell():New(oSection1, "TOTALSOL" , "", "FONDO SOLIDARIO"    ,"@!" , 12,.F.)
	TRCell():New(oSection1, "TOTALSM"  , "", "FONDO SOL. MINERO"  ,"@!" , 12,.F.)
	
	oSection2 := TRSection():New(oReport,"HOJA2",,,,,,,,,,,,,,,,,,,)
	oSection2:SetTotalInLine(.F.)  
	oSection2:SetHeaderSection(.F.)
	oSection2:SetHeaderPage(.T.)	
	oSection2:SetLineStyle(.F.)

	TRCell():New(oSection2, "NO1"      , "", "No"                 ,"@!" , 05,.F.)
	TRCell():New(oSection2, "TIPO"     , "", "TIPO"               ,"@!" , 10,.F.)
	TRCell():New(oSection2, "NO2"      , "", "No"                 ,"@!" , 10,.F.)
	TRCell():New(oSection2, "EXT"      , "", "EXTENSIำN"          ,"@!" , 06,.F.)
	TRCell():New(oSection2, "NAUCAU"   , "", "NUA/CUA"            ,"@!" , 20,.F.)
	TRCell():New(oSection2, "PATERNO"  , "", "APELLIDO (PATERNO)" ,"@!" , 20,.F.)
	TRCell():New(oSection2, "MATERNO"  , "", "APELLIDO (MATERNO)" ,"@!" , 20,.F.)
	TRCell():New(oSection2, "CASADA"   , "", "APELLIDO (CASADA)"  ,"@!" , 15,.F.)
	TRCell():New(oSection2, "NOMBRE1"  , "", "PRIMER NOMBRE"      ,"@!" , 15,.F.)
	TRCell():New(oSection2, "NOMBRE2"  , "", "SEGUNDO NOMBRE"     ,"@!" , 02,.F.)
	TRCell():New(oSection2, "DEPTO"    , "", "DEPARTAMENTO"       ,"@!" , 08,.F.)
	TRCell():New(oSection2, "NOVEDAD"  , "", "NOVEDAD"            ,"@!" , 03,.F.)
	TRCell():New(oSection2, "FCHNOV"   , "", "FECHA NOVEDAD"      ,"@!" , 12,.F.)
	TRCell():New(oSection2, "DIAS"     , "", "DIAS COTIZADOS"     ,"@!" , 12,.F.)
	TRCell():New(oSection2, "TIPASEG"  , "", "TIPO ASEGURADO"     ,"@!" , 12,.F.)
	TRCell():New(oSection2, "TOTAL1"   , "", "TOTAL GANADO (21)"  ,"@!" , 12,.F.)
	TRCell():New(oSection2, "TOTAL2"   , "", "TOTAL GANADO (22)"  ,"@!" , 12,.F.)
	TRCell():New(oSection2, "TOTAL3"   , "", "TOTAL GANADO (23)"  ,"@!" , 12,.F.)
	TRCell():New(oSection2, "TOTAL4"   , "", "TOTAL GANADO (24)"  ,"@!" , 12,.F.)
	TRCell():New(oSection2, "COTIZ"    , "", "COTIZ ADIC."        ,"@!" , 12,.F.)
	TRCell():New(oSection2, "TOTGFVIV" , "", "TOTAL GAN VIVIENDA" ,"@!" , 12,.F.)
	TRCell():New(oSection2, "TOTALSOL" , "", "FONDO SOLIDARIO"    ,"@!" , 12,.F.)
	TRCell():New(oSection2, "TOTALSM"  , "", "FONDO SOL. MINERO"  ,"@!" , 12,.F.)
		
Return (oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIMPFUT    บAutor  ณErika Kanamori      บ Data ณ  03/19/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
 

Static Function IMPFUT() 
                                                                                     
Local cAcessaSRA	:= &( " { || " + ChkRH( "GPERFUT" , "SRA" , "2" ) + " } " )     
Local cInicio		:= ""  
Local cFim 			:= ""
Local nSavRec
Local nSavOrdem      
Local nLin  		:= 380	
Local aInfo 		:= {}
Local aPerAberto 	:= {}
Local aPerFechado	:= {}
Local aPerTodos		:= {}
Local aCodFol		:= {}
Local cFilAnt 		:= ""    
Local cFilAux
/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ Variaveis para controle em ambientes TOP.                    ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/ 
Local cAlias   	:= ""   
Local cQuery        
Local aStruct  	:= {}      
Local lQuery  	:= .F.
Local lJubilac	:= .F.
Local lMaior	:= .F.
lOCAL lVerba	:= .F. 
Local cQryOrd 	:= ""       
Local cCateg  	:= ""
Local cSitu   	:= ""
Local nAux     
Local cPeriodos 
Local nDiasProp := 0 
Local nDias 	:= 0
Local nTotDias	:= 0
Local dAdmissa	:= ""
Local dDemissa	:= ""
Local cAliasSR9 := "QSR9"
Local nPage			:= 0

Local oCNew09     := TFont():New("Courier New",09,09,,.F.,,,,.T.,.F.)
Local oCNew12n    := TFont():New("Courier New",12,12,,.T.,,,,.T.,.F.) //Negrito//   
Local oSection1
Local oSection2
Local dData  := CTOD("")

Private cQrySRA := "SRA" 
Private cQrySRD	:= "SRD"

//Private nBaseCot	:= 0 Mudan็a de Layout gravado por coluna  
//Private nTotBaseCot := 0  Mudan็a de Layout gravado por coluna 

//variaveis para impressใo
Private nFunc 		:= 0           
Private cIRLS 		:= ""
Private cFechNovedad:= ""
Private cTipoCI		:= ""			      
Private cNumNua		:= ""
Private nVCol21     := 0
Private nVCol22     := 0
Private nVCol23     := 0
Private nVCol24     := 0
Private nVCol25     := 0
Private nVCol26     := 0
Private nVCol27     := 0
Private nVCol28     := 0
Private nCol21Tot   := 0
Private nCol22Tot   := 0
Private nCol23Tot   := 0
Private nCol24Tot   := 0
Private nCol25Tot   := 0
Private nCol26Tot   := 0
Private nCol27Tot   := 0
Private nCol28Tot   := 0
Private lReg		:= .F. 
Private aSR9    	:= {}  // Centro de Custo

	nTipo 		:= mv_par01
	cFilialDe 	:= mv_par02
	cFilialAte  := mv_par03 
	cMes	 	:= Left(mv_par04,02)
	cAno		:= Right(mv_par04,04)  
	cMatDe		:= mv_par05
	cMatAte     := mv_par06
	cCustoDe    := mv_par07
	cCustoAte   := mv_par08
	cNomeDe     := mv_par09
	cNomeAte    := mv_par10
	cSit        := mv_par11
	cCat        := mv_par12 
	cMesAno		:= mv_par04
	
	If nTipo == 1
		oReport := ReportPrev(oReport)
	Else
		oReport := ReportFutu(oReport)
	EndIf
	
	oSection1 := oReport:Section(1)
	oSection2 := oReport:Section(2)

//Inicializa o mnemonico que ira armazenar as verbas de faltas a serem consideradas no tratamento.
SetMnemonicos(NIL,NIL,.T.,"P_DESCFALT")


#IFDEF TOP 
	lQuery := .T.   	
#ELSE
    cQrySRA:= "SRA"
	dbSelectArea("SRA")
	nSavRec   := RecNo()
	nSavOrdem := IndexOrd() 	
#ENDIF   

If nOrdem == 1   
	If lQuery
		cQueryOrd := "RA_FILIAL, RA_MAT"		
	Else
		dbSetOrder(1)
		SRA->( dbSeek( cFilialDe + cMatDe, .T. ) )
	Endif   
	cInicio  := "(cQrySRA)->RA_FILIAL + (cQrySRA)->RA_MAT"
	cFim     := cFilialAte + cMatAte
Else
	If nOrdem == 2
		If lQuery
			cQueryOrd := "RA_FILIAL, RA_CC, RA_MAT"
		Else
			dbSetOrder(2)
			SRA->( dbSeek( cFilialDe + cCustoDe + cMatDe, .T. ) )
		Endif
		cInicio  := "(cQrySRA)->RA_FILIAL + (cQrySRA)->RA_CC + (cQrySRA)->RA_MAT"         
		cFim     := cFilialAte + cCustoAte + cMatAte
	Elseif nOrdem == 3  
		If lQuery
			cQueryOrd := "RA_FILIAL + RA_NOME + RA_MAT"
		Else
			dbSetOrder(3)
			SRA->( dbSeek( cFilialDe + cNomeDe + cMatDe, .T.) )
		Endif
		cInicio	:= "(cQrySRA)->RA_FILIAL + (cQrySRA)->RA_NOME + (cQrySRA)->RA_MAT"
		cFim	:= cFilialAte + cNomeAte + cMatAte
	Endif
Endif

If lQuery    			
	//Filtra do SRA: filial, matricula de/ate, centro de custo de/ate, categoria e situacoes   
	cAlias := "SRA"
	cQrySRA := "QSRA"
   		       
	/*
	ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	ณ Buscar Situacao e Categoria em formato para SQL              ณ
	ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/ 
	cSitu   := "(" 
	For nAux := 1 To (Len( cSit )-1)
		cSitu += "'" + Substr( cSit, nAux, 1) + "',"
	Next nAux
	cSitu 	+= "'" + Substr( cSit, len(cSit)-1, 1) + "')" 
			          
	cCateg   := "("
	For nAux := 1 To (Len( cCat )-1)
		cCateg += "'" + Substr( cCat, nAux, 1) + "',"
	Next nAux
	cCateg	+= "'" + Substr( cCat, len(cCat)-1, 1) + "')" 
					
	//montagem da query
	cQuery := "SELECT "
 	cQuery += " RA_FILIAL, RA_MAT, RA_PRISOBR, RA_SECSOBR, RA_PRINOME, RA_SECNOME, RA_NOME, RA_RG, RA_TIPODOC, RA_NRNUA, RA_NATURAL,"
 	cQuery += " RA_ADMISSA, RA_DEMISSA, RA_NASC, RA_TPAFP, RA_AFPOPC, RA_HRSMES, RA_CATFUNC, RA_JUBILAC, RA_TPSEGUR, RA_APELIDO, RA_ESTADO"		
	If lCpoAlfNum
		cQuery += " , RA_ALFANUM"
	EndIf
	cQuery += " FROM " + RetSqlName(cAlias)
	cQuery += " WHERE "
	cQuery += " RA_FILIAL BETWEEN '" + cFilialDe + "' AND '" + cFilialAte + "'"
	cQuery += "  AND "
	cQuery += " RA_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'"
	cQuery += "  AND "
	cQuery += " RA_NOME BETWEEN '" + cNomeDe + "' AND '" + cNomeAte + "'"
	cQuery += "  AND "
	cQuery += " RA_CC BETWEEN '" + cCustoDe + "' AND '" + cCustoAte + "'"
	cQuery += "  AND "              
	cQuery += " RA_TPAFP = '" + If(nTipo = 1, "1", "2") + "'"
	cQuery += "  AND "
	cQuery += " RA_SITFOLH IN " + cSitu 
	cQuery += "  AND "                
	cQuery += " RA_CATFUNC IN " + cCateg 
	cQuery += " AND "
	cQuery += " D_E_L_E_T_ <> '*' 
	cQuery += " ORDER BY " + cQueryOrd
  
	cQuery := ChangeQuery(cQuery)      
	aStruct := (cAlias)->(dbStruct())  
			
	If  MsOpenDbf(.T.,"TOPCONN",TcGenQry(, ,cQuery),cQrySRA,.T.,.T.)
		For nAux := 1 To Len(aStruct)
			If ( aStruct[nAux][2] <> "C" )
				TcSetField(cQrySRA,aStruct[nAux][1],aStruct[nAux][2],aStruct[nAux][3],aStruct[nAux][4])
			EndIf
		Next nAux                                   '
	Endif  

	dbSelectArea(cQrySRA)
	(cQrySRA)->(dbGoTop())		 
Endif

	 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Carrega Regua de Processamento                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	oSection1:Init()
	If nTipo == 1
		ImpEncap1(oSection1)
	Else
		ImpEncap2(oSection1)
	EndIf
	oSection1:Finish()
	oSection2:Init()  		
	
While (cQrySRA)->( !Eof() .And. &cInicio <= cFim )
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Movimenta Regua de Processamento                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	cFil	:= (cQrySRA)->RA_FILIAL
	cMat	:= (cQrySRA)->RA_MAT
	dAdmissa :=(cQrySRA)->RA_ADMISSA
	dDemissa :=(cQrySRA)->RA_DEMISSA
	
	If cFilAnt <> (cQrySRA)->RA_FILIAL       //se a filial eh diferente da q acabou de imprimir, imprime rodape e         		   				    
		
		//carrega periodo da competencia selecionada                                            
		cFilAux:= (cQrySRA)->RA_FILIAL
		fRetPerComp( cMes , cAno , , , , @aPerAberto , @aPerFechado , @aPerTodos ) 
		If len(aPerFechado) < 1
			cFilAux:= Space(FwGetTamFilial)
			fRetPerComp( cMes , cAno , cFilAux , , , @aPerAberto , @aPerFechado , @aPerTodos ) 
		Endif
		If len(aPerFechado) < 1        //Relat๓rio s๓ pode contemplar periodos fechados
			Return
		Endif
		
		/*
		ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		ณ Carrega Variaveis Codigos Da Folha                           ณ
		ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
		If !fP_CodFol(@aCodFol,(cQrySRA)->RA_FILIAL)
			Return
		Endif 
		
//		nTotBaseCot := 0 
		nCol21Tot   :=0
		nCol22Tot   :=0
		nCol23Tot   :=0
		nCol24Tot   :=0
		nCol25Tot   :=0
		nCol26Tot   :=0
		nCol27Tot   :=0
		nCol28Tot   :=0
		nFunc:= 0
		cFilAnt := (cQrySRA)->RA_FILIAL 
	
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Consiste Parametrizacao do Intervalo de Impressao            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If  !lQuery .And. ((SRA->RA_MAT < cMatDe)   .Or. (SRA->RA_MAT > cMatAte)    .Or. ;
		(SRA->RA_CC  < cCustoDe) .Or. (SRA->RA_CC  > cCustoAte)  .Or. ;
		(SRA->RA_NOME < cNomeDe) .Or. (SRA->RA_NOME > cNomeAte)  .Or. ;
		!(SRA->RA_CATFUNC $ cCat) .Or. !(SRA->RA_SITFOLH $ cSit))
			SRA->(dbSkip(1))		
			Loop
	EndIf      
		
		//-- Buscar a maior data dos registros para retornar os registros
		cDelet := Iif(TcSrvType() != "AS/400", "%D_E_L_E_T_ = ' '%", "%@DELETED@ = ' '%" )
		BeginSql ALIAS cAliasSR9
			SELECT R9_FILIAL, R9_MAT, R9_CAMPO, R9_DESC
			FROM %table:SR9%
			WHERE R9_FILIAL = %exp:cFil%
			  AND R9_MAT = %exp:cMat%
			  AND ( R9_CAMPO = 'RA_ADMISSA' OR R9_CAMPO = 'RA_DEMISSA')
			  AND %exp:cDelet% 
	  
		EndSql
 
   		aSR9 := {}
		While (cAliasSR9)-> (!EOF()) 		 
			rFil	:= (cAliasSR9)->R9_FILIAL
			rMat	:= (cAliasSR9)->R9_MAT
			dCampo	:= (cAliasSR9)->R9_CAMPO
   		 	dData	:= cTod(Substr((cAliasSR9)->R9_DESC,1,2)+"/"+Substr((cAliasSR9)->R9_DESC,4,2)+"/"+Substr((cAliasSR9)->R9_DESC,7,4))
   		   
	    	Aadd (aSR9,{rFil,rMat,dCampo,dData})  
	
		(cAliasSR9)-> (dbSkip())
		Enddo
		(cAliasSR9)->(DbCloseArea()) 
		    
		For nAux = 1 to Len(aSR9)
   			If MesAno(aSR9[nAux][4]) == cAno+cMes 
				If aSR9[nAux][3] == "RA_ADMISSA" 
					dAdmissa := aSR9[nAux][4]
				Endif
				If aSR9[nAux][3] == "RA_DEMISSA" 
					dDemissa := aSR9[nAux][4]					
				Endif
           	Endif
   		Next nAux	
				
				
	/*  
	ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	ณConsiste Filiais e Acessos                                             ณ
	ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
	IF !( (cQrySRA)->RA_FILIAL $ fValidFil() ) .or. !Eval( cAcessaSRA ) 
		dbSelectArea(cQrySRA)
		(cQrySRA)->( dbSkip() )
   		Loop
	Endif  
	
	//zera variaveis para cada funcionario
//		nBaseCot	:= 0
		nDiasProp	:= 0
		nTotDias	:= 0
		nVCol21     := 0
		nVCol22     := 0
		nVCol23     := 0
		nVCol24     := 0
		nVCol25     := 0
		nVCol26     := 0
		nVCol27     := 0
		nVCol28     := 0
		
	//quantidade de dias padrao para todos os funcionarios
   		nQtdDias:= 30 
		                                    

	If lQuery
		cAlias := "SRD"                                                         
		cQrySRD := "QSRD"   
								
		//busca periodos para formato Query
		cPeriodos   := "(" 
		For nAux:= 1 to (len(aPerFechado)-1)
			cPeriodos += "'" + aPerFechado[nAux][1] + "',"
		Next nAux
		cPeriodos += "'" + aPerFechado[len(aPerFechado)][1]+"')"
									
		//montagem da query
		cQuery := "SELECT "
		cQuery += " RD_FILIAL, RD_MAT, RD_PROCES, RD_ROTEIR, RD_PERIODO, RD_SEMANA, RD_HORAS, RD_VALOR, RD_PD, RD_TIPO1 "			
		cQuery += " FROM " + RetSqlName(cAlias)
		cQuery += " WHERE "
		cQuery += " RD_FILIAL = '" + cFilAnt + "'"
		cQuery += " AND "
		cQuery += " RD_MAT ='" + (cQrySRA)->RA_MAT + "'"
		cQuery += " AND "
		cQuery += " RD_PERIODO IN " + cPeriodos
		cQuery += " AND "
		cQuery += " D_E_L_E_T_ <> '*' 
		cQuery += " ORDER BY RD_FILIAL, RD_MAT, RD_PROCES, RD_ROTEIR, RD_PERIODO, RD_SEMANA"			
		
		cQuery := ChangeQuery(cQuery)      
		aStruct := (cAlias)->(dbStruct())  
		If  MsOpenDbf(.T.,"TOPCONN",TcGenQry(, ,cQuery),cQrySRD,.T.,.T.)
			For nAux := 1 To Len(aStruct)
				If ( aStruct[nAux][2] <> "C" )
					TcSetField(cQrySRD,aStruct[nAux][1],aStruct[nAux][2],aStruct[nAux][3],aStruct[nAux][4])
				EndIf
			Next nAux
		Endif  	
	Else 
		dbSelectArea(cQrySRD)
		dbSetOrder(5)			                        
	Endif 
					                                                                                   
	nIdade := 0
	
	For nAux:=1 to Len(aPerFechado)                
		(cQrySRD)->(dbGoTop())                    
		If !lQuery
			dbSeek((cQrySRA)->(RA_FILIAL+RA_MAT)+ aPerFechado[nAux][7]) 
		Else
			While (cQrySRD)->(!Eof()) .And. !((cQrySRA)->(RA_FILIAL+RA_MAT)+aPerFechado[nAux][7]== (cQrySRD)->(RD_FILIAL+RD_MAT+RD_PROCES))
		   		(cQrySRD)->(dbSkip())
			End
		Endif
		nIdade:= Calc_Idade( aPerFechado[len(aPerfechado)][6] , (cQrySRA)->RA_NASC ) 				
		While (cQrySRD)->(!Eof()) .And.  (cQrySRA)->(RA_FILIAL+RA_MAT)+aPerFechado[nAux][7]== (cQrySRD)->(RD_FILIAL+RD_MAT+RD_PROCES)
		
		  /*ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			ณContribuinte de APF o campo RA_APFOPC=1 e obrigatorio, nao sendo aposentado a opcao 2 tambem se torna   ณ
			ณobrigatoria, aposentado e <65 anos o valor vai para a coluna 24 sendo >=65 anos vai para a coluna 23    ณ
			ณcaso nao seja aposentado e >=65 anos vai para a coluna 22 sendo <65 vai para a coluna 21                ณ
			ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
			lJubilac := (cQrySRA)->RA_JUBILAC == "1"
			lMaior := nIdade >= 65
			lVerba := (cQrySRD)->RD_PD == aCodFol[731,1]
		    
		    If lVerba
				If lJubilac .AND. "1" $ (cQrySRA)->RA_AFPOPC
					If !lMaior
						nVCol23 := (cQrySRD)->RD_VALOR
						lReg	:= .T.
					Elseif lMaior
						nVCol24 := (cQrySRD)->RD_VALOR
						lReg	:= .T.	  
			        EndIF
			    ElseiF !lJubilac .AND. "2" $ (cQrySRA)->RA_AFPOPC
					If !lMaior
						nVCol21 := (cQrySRD)->RD_VALOR
						lReg	:= .T.
					Elseif lMaior
						nVCol22 := (cQrySRD)->RD_VALOR
						lReg	:= .T.
					EndIf	
				EndIf
			EndIf
			                                                  
			If(cQrySRD)->RD_PD == aCodFol[1112,1] .or. (cQrySRD)->RD_PD == aCodFol[1113,1] //armazena a verba de Contribuicao Adicional
					nVCol25 := (cQrySRD)->RD_VALOR
					lReg	:= .T.	            
			Endif
			
			If(cQrySRD)->RD_PD == aCodFol[0737,1]       // armazena Vivienda
					nVCol26 := (cQrySRD)->RD_VALOR
					lReg	:= .T.	            
			Endif
			If(cQrySRD)->RD_PD == aCodFol[1227,1]  .and. (cQrySRA)->RA_TPSEGUR == "E"     // armazena Fondo Solidario
					nVCol27 := (cQrySRD)->RD_VALOR
					lReg	:= .T.			
			Endif     
			If(cQrySRD)->RD_PD == aCodFol[1227,1]  .and. (cQrySRA)->RA_TPSEGUR <> "E"     // armazena Fondo Solidario MINEROS
					nVCol28 := (cQrySRD)->RD_VALOR
					lReg	:= .T.			
			Endif     
			If  Month(dAdmissa) == Val(cMes) .OR. Month(dDemissa)== Val(cMes)  .And. Year(dAdmissa) == Val(cAno) .Or. Year(dDemissa) == Val(cAno) 
				If (cQrySRD)->RD_PD == aCodFol[0031,1]   //=Tratamento para mensalistas admissao
					nDiasProp := (cQrySRD)->RD_HORAS
				Elseif (cQrySRD)->RD_PD == aCodFol[0032,1] //=Tratamento para horistas admissao
					nDias:= (cQrySRA)->RA_HRSMES / 30
					nDiasProp := (cQrySRD)->RD_HORAS / nDias
				Elseif (cQrySRD)->RD_PD == aCodFol[0048,1] //=Tratamento para mensalistas e horistas na rescisao
					nDiasProp := (cQrySRD)->RD_HORAS
				Elseif (cQrySRD)->RD_PD == aCodFol[0165,1] .OR. (cQrySRA)->RA_CATFUNC == "C"  //=Tratamento para comissionados admissao e rescisao
					If Month(dAdmissa) == Val(cMes)
						nDiasProp := ( f_UltDia(aPerFechado[nAux][6]) -  Day(dAdmissa) + 1 )
					Else
						nDiasProp := Day( dDemissa )
					Endif
				Endif
			Endif
			//Verifica se a verba esta contida no mnemonico que armazena as verbas de Falta
			If (cQrySRD)->RD_PD $ P_DESCFALT
				If  (cQrySRD)->RD_TIPO1 $ "VD"
					nTotDias :=  (cQrySRD)->RD_HORAS
					nQtdDias := 30 - nTotDias 	
				Else
					nDias:= (cQrySRA)->RA_HRSMES / 30 
					nTotDias := ((cQrySRD)->RD_HORAS / nDias )
					nQtdDias := 30 - nTotDias
				Endif
				If nDiasProp > 0
					nQtdDias := nDiasProp - nTotDias
				Endif
			Endif											
			(cQrySRD)->(dbSkip())
		End   
	Next nAux 
	(cQrySRD)->(dbCloseArea())	 

	If lReg
		nFunc+=1 
		nCol21Tot +=  nVCol21
		nCol22Tot +=  nVCol22
		nCol23Tot +=  nVCol23
		nCol24Tot +=  nVCol24
		nCol25Tot +=  nVCol25
		nCol26Tot +=  nVCol26
		nCol27Tot +=  nVCol27
		nCol28Tot +=  nVCol28

		cTipoCI := If( Empty((cQrySRA)->RA_TIPODOC) .Or. (cQrySRA)->RA_TIPODOC=="1", "CI", "PAS" )
		cNumNua := (cQrySRA)->RA_NRNUA
		
	  	//Funcionarios admitidos e demitidos no Mes/Ano de referencia	
	 	If ( Month(dDemissa)== Val(cMes) .And.  Year(dDemissa) == Val(cAno) ) .And. ( Month(dAdmissa) == Val(cMes) .And. Year(dAdmissa) == Val(cAno) )
			cIRLS:= "R"    
			cFechNovedad:= Iif(nTipo==1,DtoS(dDemissa),DtoC(dDemissa)) //DtoC(dDemissa)
			nQtdDias := nDiasProp
		//Funcionarios admitidos no Mes/Ano de referencia
		ElseIf Month(dAdmissa) == Val(cMes) .And. Year(dAdmissa) == Val(cAno) 
			cIRLS := "I"      
		   	cFechNovedad:= Iif(nTipo==1,DtoS(dAdmissa),DtoC(dAdmissa)) //DtoC(dAdmissa)
			nQtdDias := nDiasProp
		//Funcionarios demitidos no Mes/Ano de referencia		
		Elseif Month(dDemissa)== Val(cMes) .And.  Year(dDemissa) == Val(cAno) 
			cIRLS:= "R"    
			cFechNovedad:= Iif(nTipo==1,DtoS(dDemissa),DtoC(dDemissa)  ) //DtoC(dDemissa)     
			nQtdDias := nDiasProp
		Else 
			cIRLS := "" 
			cFechNovedad:= ""
		Endif    

		If nTipo == 1
			ImpInfPrev(@oSection2)			
		Else
			ImpInfFutu(@oSection2)
		EndIf
		lReg:= .F.			   
		           
	Endif
			
	(cQrySRA)->(dbSkip())
End		

oSection2:Finish()
     
If !lQuery		
	dbSelectArea("SRA")
	dbSetOrder(nSavOrdem)
	dbGoTo(nSavRec)                
Endif   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Retorna o alias padrao                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lQuery
	If Select(cQrySRA) > 0
		(cQrySRA)->(dbCloseArea())
	Endif
EndIf		

oReport := Nil
oSection1 := Nil
oSection2 := Nil	
Return                             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpEncap1 บAutor  ณLuis Samaniego      บ Data ณ  04/08/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ImpEncap1(oSection1)
 
	oSection1:Cell("TIPODOC"):SetValue("TIPO DOC.")	
	oSection1:Cell("NUMDOC"):SetValue("NUM.DOC.")
	oSection1:Cell("ALFADOC"):SetValue("ALFANUMERICO")
	oSection1:Cell("NUACUA"):SetValue("NUA/CUA")
	oSection1:Cell("PATERNO"):SetValue("AP. PATERNO")
	oSection1:Cell("MATERNO"):SetValue("AP. MATERNO")
	oSection1:Cell("CASADA"):SetValue("AP. CASADA")
	oSection1:Cell("PRINOMBRE"):SetValue("PRIMER NOM.")
	oSection1:Cell("SEGNOMBRE"):SetValue("SEG. NOM.")
	oSection1:Cell("NOVEDAD"):SetValue("NOVEDAD")
	oSection1:Cell("FECNOVEDAD"):SetValue("FEC. NOVEDAD")
	oSection1:Cell("DIAS"):SetValue("DIAS")
	oSection1:Cell("TOTALGANADO"):SetValue("TOT. GANADO")
	oSection1:Cell("TIPCOTI"):SetValue("TIPO COTIZANTE")
	oSection1:Cell("TIPASEG"):SetValue("TIPO ASEGURADO")
	oSection1:PrintLine()
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpInfPrevบAutor  ณLuis Samaniego      บ Data ณ  04/08/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ImpInfPrev(oSection2)

Local cApelPat	:= SubStr((cQrySRA)->RA_PRISOBR,1,10)
Local cApelMat	:= SubStr((cQrySRA)->RA_SECSOBR,1,10)
Local cApelCas	:= SubStr((cQrySRA)->RA_APELIDO,1,10)
Local cPriNom	:= SubStr((cQrySRA)->RA_PRINOME,1,10)
Local cSegNom	:= SubStr((cQrySRA)->RA_SECNOME,1,10)
 
	oSection2:Cell("TIPODOC"):SetValue(cTipoCI)	
	oSection2:Cell("NUMDOC"):SetValue((cQrySRA)->RA_RG)
	oSection2:Cell("ALFADOC"):SetValue(IIf(lCpoAlfNum, (cQrySRA)->RA_ALFANUM, ""))
	oSection2:Cell("NUACUA"):SetValue(cNumNua)
	oSection2:Cell("PATERNO"):SetValue(cApelPat)
	oSection2:Cell("MATERNO"):SetValue(cApelMat)
	oSection2:Cell("CASADA"):SetValue(cApelCas)
	oSection2:Cell("PRINOMBRE"):SetValue(cPriNom)
	oSection2:Cell("SEGNOMBRE"):SetValue(cSegNom)
	oSection2:Cell("NOVEDAD"):SetValue(cIRLS)
	oSection2:Cell("FECNOVEDAD"):SetValue(cFechNovedad)
	oSection2:Cell("DIAS"):SetValue(Transform(nQtdDias,"99"))
	oSection2:Cell("TOTALGANADO"):SetValue(nVCol21)
	oSection2:Cell("TIPCOTI"):SetValue("1")
	oSection2:Cell("TIPASEG"):SetValue("")
	oSection2:PrintLine()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpEncap2 บAutor  ณLuis Samaniego      บ Data ณ  04/08/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ImpEncap2(oSection1)
 
	oSection1:Cell("NO1"):SetValue("No")	
	oSection1:Cell("TIPO"):SetValue("(13) TIPO")
	oSection1:Cell("NO2"):SetValue("(14) No")
	oSection1:Cell("EXT"):SetValue("(14) EXTENSIำN")
	oSection1:Cell("NAUCAU"):SetValue("(15) NUA/CUA")
	oSection1:Cell("PATERNO"):SetValue("(A) 1er. APELLIDO (PATERNO)")
	oSection1:Cell("MATERNO"):SetValue("(B) 2do. APELLIDO (MATERNO)")
	oSection1:Cell("CASADA"):SetValue("(C) APELLIDO CASADA")
	oSection1:Cell("NOMBRE1"):SetValue("(D)  PRIMER NOMBRE ")
	oSection1:Cell("NOMBRE2"):SetValue("(E) SEGUNDO NOMBRE")
	oSection1:Cell("DEPTO"):SetValue("(F) DEPARTAMENTO")
	oSection1:Cell("NOVEDAD"):SetValue("(17) NOVEDAD I/R/L/S")
	oSection1:Cell("FCHNOV"):SetValue("(18) FECHA NOVEDAD dd/mm/aaaa")
	oSection1:Cell("DIAS"):SetValue("(19) DIAS COTIZADOS")
	oSection1:Cell("TIPASEG"):SetValue("(20) TIPO DE ASEGURADO (M/C/E)")
	oSection1:Cell("TOTAL1"):SetValue("(21)  TOTAL GANADO DEPENDIENTE < 65 AัOS O ASEGURADO CON PENSION DEL SIP < 65 AัOS QUE DECIDE APORTAR AL SIP")
	oSection1:Cell("TOTAL2"):SetValue("(22) TOTAL GANADO DEPENDIENTE > 65 AัOS O ASEGURADO CON PENSION DEL SIP > 65 AัOS QUE DECIDE APORTAR AL SIP")
	oSection1:Cell("TOTAL3"):SetValue("(23) TOTAL GANADO ASEGURADO CON PENSION DEL SIP < 65 AัOS QUE DECIDE NO APORTAR AL SIP")
	oSection1:Cell("TOTAL4"):SetValue("(24)  TOTAL GANADO ASEGURADO CON PENSION AL SIP > 65 AัOS QUE DECIDE NO APORTAR AL SIP")
	oSection1:Cell("COTIZ"):SetValue("(25) COTIZACION ADICIONAL")
	oSection1:Cell("TOTGFVIV"):SetValue("(26) TOTAL GANADO FONDO DE VIVIENDA")
	oSection1:Cell("TOTALSOL"):SetValue("(27) TOTAL GANADO FONDO SOLIDARIO")
	oSection1:Cell("TOTALSM"):SetValue("(28) TOTAL GANADO FONDO SOLIDARIO MINERO")
	oSection1:PrintLine()
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpInfFutuบAutor  ณLuis Samaniego      บ Data ณ  04/08/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ImpInfFutu(oSection2)

Local cApelPat	:= SubStr((cQrySRA)->RA_PRISOBR,1,10)
Local cApelMat	:= SubStr((cQrySRA)->RA_SECSOBR,1,10)
Local cApelCas	:= SubStr((cQrySRA)->RA_APELIDO,1,10)
Local cPriNom	:= SubStr((cQrySRA)->RA_PRINOME,1,10)
Local cSegNom	:= SubStr((cQrySRA)->RA_SECNOME,1,10)
Local nTFGanViv := IIf(nVCol21 > 0, nVCol21, IIf(nVCol22 > 0, nVCol22, IIf(nVCol23 > 0, nVCol23, nVCol24)))

	nVCol27 := IIf(nVCol21 > 0, nVCol21, IIf(nVCol22 > 0, nVCol22, IIf(nVCol23 > 0, nVCol23, nVCol24)))
	nVCol28 := IIf(nVCol21 > 0, nVCol21, IIf(nVCol22 > 0, nVCol22, IIf(nVCol23 > 0, nVCol23, nVCol24)))
	
	oSection2:Cell("NO1"):SetValue(nFunc)	
	oSection2:Cell("TIPO"):SetValue(cTipoCI)
	oSection2:Cell("NO2"):SetValue((cQrySRA)->RA_RG)
	oSection2:Cell("EXT"):SetValue((cQrySRA)->RA_NATURAL)
	oSection2:Cell("NAUCAU"):SetValue(cNumNua)
	oSection2:Cell("PATERNO"):SetValue(cApelPat)
	oSection2:Cell("MATERNO"):SetValue(cApelMat)
	oSection2:Cell("CASADA"):SetValue(cApelCas)
	oSection2:Cell("NOMBRE1"):SetValue(cPriNom)
	oSection2:Cell("NOMBRE2"):SetValue(cSegNom)
	oSection2:Cell("DEPTO"):SetValue(POSICIONE("SM0",1,(cQrySRA)->RA_FILIAL,"M0_ESTCOB")) 
	oSection2:Cell("NOVEDAD"):SetValue(cIRLS)
	oSection2:Cell("FCHNOV"):SetValue(cFechNovedad)
	oSection2:Cell("DIAS"):SetValue(Transform(nQtdDias,"99"))
	oSection2:Cell("TIPASEG"):SetValue((cQrySRA)->RA_TPSEGUR)
	oSection2:Cell("TOTAL1"):SetValue(Transform(nVCol21, "999,999.99"))
	oSection2:Cell("TOTAL2"):SetValue(Transform(nVCol22, "999,999.99"))
	oSection2:Cell("TOTAL3"):SetValue(Transform(nVCol23, "999,999.99"))
	oSection2:Cell("TOTAL4"):SetValue(Transform(nVCol24, "999,999.99"))
	oSection2:Cell("COTIZ"):SetValue(Transform(nVCol25, "999,999.99"))
	oSection2:Cell("TOTGFVIV"):SetValue(Transform(nTFGanViv, "999,999.99"))
	oSection2:Cell("TOTALSOL"):SetValue(Transform(nVCol27, "999,999.99"))
	oSection2:Cell("TOTALSM"):SetValue(Transform(IIf((cQrySRA)->RA_TPSEGUR == "M" , nVCol28, 0), "999,999.99"))
	oSection2:PrintLine()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ AjustaSX1บ Autor ณErika Kanamori      บ Data ณ  03/19/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Criacao de Perguntas no SX1                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GPER710                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿/*/

Static Function AjustaSx1T()

Local cPerg 	:= "GPR710"
Local aRegs 	:= {}
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local aHelp     := {}
Local nTamX1GRUPO	:= Len(SX1->X1_GRUPO)


aHelpPor := {{'Informe o tipo de relat๓rio desejado'},;
			{'Informe o m๊s e ano desejados'},;
			{'Informe a quantidade de dias cotados no relat๓rio'}}
aHelpSpa := {{'Informe el tipo de formulario desejado'},;
			{'Informe el mes e a๑o desejados'},;
			{'Informe la cuantidad de dias cotados en el formulario'}}
aHelpEng := {{'Inform the form type you wish to print'},;
			{'Inform the month and year you wish'},;
			{'Inform the quantity of days valuated in the form'}}
aHelp := {".GPR71001.",".GPR71003.",".GPR71012."}

/*
ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
ณ             Grupo   Ordem    Perg.Port.                            Perg.Esp.                               Perg.Ingles                      Variavel    Tipo		  Tamanho  				Decimal Presel   GSC    Valid         Var01        Def01  			DefSPA1    		DefEng1     	Cnt01    Var02    Def02                 DefSpa2  		             DefEng2	         Cnt02     Var03    Def03        DefSpa3   DefEng3    Cnt03    Var04    Def04    DefSpa4    DefEng4     Cnt04 	    Var05     Def05     DefSpa5     DefEng5     Cnt05  	  XF3      GrgSxg     cPyme    aHelpPor    aHelpEng	   aHelpSpa      cHelp      ณ
ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู*/
Aadd( aRegs,{ cPerg ,  '01'  , "Formulแrio Tipo?"                 , "ฟTipo de Formulario?"                , "Form Type?"                     ,  "mv_ch1" ,  "N" ,    1    				,   0   ,   0   , "C" , ""          , "MV_PAR01" ,"AFP Previsi๓n","AFP Previsi๓n","AFP Previsi๓n",  ""   ,  " "  ,"AFP Futuro"           ,"AFP Futuro"           ,"AFP Futuro"           ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , ""   ,     " "   ,   "S"   ,aHelpPor[1],aHelpEng[1] ,aHelpSpa[1], aHelp[1]   } ) 
Aadd( aRegs,{ cPerg ,  '02'  , "Filial De ?"                      , "ฟDe Sucursal?"                       , "From Brench?"                   ,  "mv_ch2" ,  "C" ,    FWGETTAMFILIAL    ,   0   ,   0   , "G" , ""          , "MV_PAR02" ,  ""    		 ,    ""   	     ,    ""   		 ,  ""   ,  " "  ,   ""          	 	  ,   ""   		  		  ,  ""   		  		  ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "XM0",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHFILDE."} )
Aadd( aRegs,{ cPerg ,  '03'  , "Filial At้ ?"                     , "ฟAte Sucursal?"                      , "To Brench?"                     ,  "mv_ch3" ,  "C" ,    FWGETTAMFILIAL    ,   0   ,   0   , "G" , "naovazio"  , "MV_PAR03" ,  ""    		 ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""          		  ,   ""   		  		  ,  ""   		  		  ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "XM0",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHFILAT."} )
Aadd( aRegs,{ cPerg ,  '04'  , "Mes/Ano Compet๊ncia Inicial?"     , "ฟMes/Ano Competencia Inicial?"       , "Starting Accrual Month/Year?"   ,  "mv_ch4" ,  "C" ,    6    				,   0   ,   0   , "G" , "FCHKCOMP()", "MV_PAR04" ,  ""    		 ,    ""   	     ,    ""   		 ,  ""   ,  " "  ,   ""          		  ,   ""   		  		  ,  ""   		  		  ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,aHelpPor[2],aHelpEng[2],aHelpSpa[2] , aHelp[2]  } )  
Aadd( aRegs,{ cPerg ,  '05'  , "Matrํcula De?"                    , "ฟDe Matricula?"                      , "From Registration?"             ,  "mv_ch5" ,  "C" ,    6    				,   0   ,   0   , "G" , ""          , "MV_PAR05" ,  ""    		 ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""          		  ,   ""   		  		  ,  ""   		  		  ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "SRA",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHMATD." } )
Aadd( aRegs,{ cPerg ,  '06'  , "Matrํcula At้?"                   , "ฟAte Matricula?"                     , "To Registration?"               ,  "mv_ch6" ,  "C" ,    6   				,   0   ,   0   , "G" , "naovazio"  , "MV_PAR06" ,  ""    		 ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""          		  ,   ""   		  		  ,  ""   		  		  ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "SRA",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHMATA." } )
Aadd( aRegs,{ cPerg ,  '07'  , "Centro de Custo De?"              , "ฟDe Centro de Costo?"                , "From Cost Center?"              ,  "mv_ch7" ,  "C" ,    9    				,   0   ,   0   , "G" , ""          , "MV_PAR07" ,  ""    		 ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""          		  ,   ""   		  		  ,  ""   		  		  ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "CTT",     "004" ,   "S"   ,  ""       ,   ""       , ""         ,".RHCCDE." } )
Aadd( aRegs,{ cPerg ,  '08'  , "Centro de Custo At้?"             , "ฟAte Centro de Costo?"               , "To Cost Center?"                ,  "mv_ch8" ,  "C" ,    9    				,   0   ,   0   , "G" , "naovazio"  , "MV_PAR08" ,  ""    		 ,    ""   	   	 ,    ""   		 ,  ""   ,  " "  ,   ""          		  ,   ""   		  		  ,  ""   		  		  ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "CTT",     "004" ,   "S"   ,  ""       ,   ""       , ""         ,".RHCCAT." } )
Aadd( aRegs,{ cPerg ,  '09'  , "Nome De?"                         , "ฟDe Nombre?"                         , "From Name?"                     ,  "mv_ch9" ,  "C" ,    30  				,   0   ,   0   , "G" , ""          , "MV_PAR09" ,  ""    		 ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""          		  ,   ""   		  		  ,  ""  		 		  ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "   ",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHNOMED."} )
Aadd( aRegs,{ cPerg ,  '10'  , "Nome At้?"                        , "ฟAte Nombre?"                        , "To Name?"                       ,  "mv_chA" ,  "C" ,    30   				,   0   ,   0   , "G" , "naovazio"  , "MV_PAR10" ,  ""    		 ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""          		  ,   ""   		  		  ,  ""   		  		  ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "   ",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHNOMEA."} )
Aadd( aRegs,{ cPerg ,  '11'  , "Situa็๕es a Imp.?"                , "ฟSituaciones p/ Imp.?"               , "Status to Print?"               ,  "mv_chB" ,  "C" ,    5    				,   0   ,   0   , "G" , "fSituacao" , "MV_PAR11" ,  ""    	     ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""          		  ,   ""   		  		  ,  ""   		  		  ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHSITUA."} )
Aadd( aRegs,{ cPerg ,  '12'  , "Categorias a Imp.?"               , "ฟCategorias p/ Imp.?"                , "Categories to Print?"           ,  "mv_chC" ,  "C" ,    15   				,   0   ,   0   , "G" , "fCategoria", "MV_PAR12" ,  ""    	     ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""          		  ,   ""   		  		  ,  ""   		  		  ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHCATEG."} ) 

//Exclui a pergunta Qtde de Dias Cotados
cPerg := Left(cPerg+Spac(nTamX1GRUPO), nTamX1GRUPO)
fDelSX1(cPerg,"Quantidade de dias cotados?","13","13", .T.)
ValidPerg(aRegs,cPerg,.T.)			//-- Inclui Pergunta    

Return

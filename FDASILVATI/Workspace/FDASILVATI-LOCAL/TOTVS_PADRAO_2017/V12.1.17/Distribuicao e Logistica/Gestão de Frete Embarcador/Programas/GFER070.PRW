#INCLUDE "GFER070.ch"
/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFER070
Relatório de Faturas de Frete
    
@sample
GFER070()

@author Fabiane Schulze
@since 07/06/2010
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFER070()
 
Local oReport                   //objeto que contém o relatório
Local aArea := GetArea()
				
	aConf :=   {{"DTINFORM","D",08,0},;
			    {"DTCALC"  ,"D",08,0},;
			    {"VLFATURA","N",TamSx3("GW6_VLFATU")[1],2},;
			    {"VLDOCTO" ,"N",TamSx3("GW6_VLFATU")[1],2},;
				{"VLVARDF" ,"N",TamSx3("GW6_VLFATU")[1],2},;
				{"VLPREFAT","N",TamSx3("GW6_VLFATU")[1],2},;
				{"VLVARPF" ,"N",TamSx3("GW6_VLFATU")[1],2},;
				{"VLCALC"  ,"N",TamSx3("GW6_VLFATU")[1],2},;
				{"DIFEREN" ,"N",TamSx3("GW6_VLFATU")[1],2}}	
                                
	
	cAliConf := GFECriaTab({ aConf,{"DTINFORM"} })



If FindFunction("TRepInUse") .And. TRepInUse() // teste padrão 
	//-- Interface de impressão
  	oReport := ReportDef()
 	oReport:PrintDialog()
EndIf  
 
GFEDelTab(cAliConf) 

RestArea( aArea )

Return      

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportDef
Relatório de Documentos de Frete

@sample
ReportDef()

@author Fabiane Schulze
@since 07/06/2010
@version 1.0
--------------------------------------------------------------------------------------------------/*/

Static Function ReportDef()
Local oReport, oSection1, oSection2, oSection3, oSection4
Local aOrdem    := {}      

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

oReport:= TReport():New("GFER070",STR0002,"GFER070", {|oReport| ReportPrint(oReport)},STR0003)  //"Faturas de Frete"###"Emite Faturas de Frete conforme os parâmetros informados."
oReport:SetLandscape()   // define se o relatorio saira deitado
oReport:HideParamPage()   // Desabilita a impressao da pagina de parametros.
oReport:SetTotalInLine(.F.)
Pergunte("GFER070",.F.)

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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 


Aadd( aOrdem, STR0004 ) // "Sequência" //"Codigo"

oSection1 := TRSection():New(oReport,STR0002,{"(cAliasQry)","GW6"},aOrdem)  //"Faturas de Frete"
oSection1:SetLineStyle() //Define a impressao da secao em linha
oSection1:SetTotalInLine(.F.)   

TRCell():New(oSection1," cFilEmit "	,""	,"Filial"			,/*Picture*/,		02		,/*lPixel*/,{||cFilEmit})   
TRCell():New(oSection1," cNumEmit "	,""	,"Emissor"			,/*Picture*/,		14		,/*lPixel*/,{||cNumEmit})   
TRCell():New(oSection1," cNomeEmit "	,""	,"Nome"			,/*Picture*/,		50		,/*lPixel*/,{||cNomeEmit})  
TRCell():New(oSection1," cSerFat "		,""	,"Série"			,/*Picture*/,		05		,/*lPixel*/,{||cSerFat})    
TRCell():New(oSection1," cNrFat "		,""	,"Nr. Fat"			,/*Picture*/,		16		,/*lPixel*/,{||cNrFat}) 	 
TRCell():New(oSection1," cDTEMIS "		,""	,"Data Emissão"	,/*Picture*/,		10		,/*lPixel*/,{||cDTEMIS}) 	 
TRCell():New(oSection1," cVLFATU "		,""	,"Vl Fatura"		,"@E 999,999.99",	10		,/*lPixel*/,{||cVLFATU})	 
TRCell():New(oSection1," cVLDESC "		,""	,"Vl Desconto"	,"@E 999,999.99",	10		,/*lPixel*/,{||cVLDESC})	 
TRCell():New(oSection1," cVLISS  "		,""	,"ISS "			,"@E 999,999.99",	10		,/*lPixel*/,{||cVLISS })	 
TRCell():New(oSection1," cVLICMS "		,""	,"ICMS"			,"@E 999,999.99",	10		,/*lPixel*/,{||cVLICMS})	 
TRCell():New(oSection1," cVLICRE "		,""	,"ICMS Ret"		,"@E 999,999.99",	10		,/*lPixel*/,{||cVLICRE})	 
TRCell():New(oSection1," cVLJURO "		,""	,"Juros"			,"@E 999,999.99",	10		,/*lPixel*/,{||cVLJURO})	 
TRCell():New(oSection1," cDTCRIA "		,""	,"Data Criação"	,/*Picture*/,		10		,/*lPixel*/,{||cDTCRIA})	 
TRCell():New(oSection1," cDTVENC "		,""	,"Data Venc"		,/*Picture*/,		10		,/*lPixel*/,{||cDTVENC})	 
TRCell():New(oSection1," cORIGEM "		,""	,"Origem"			,/*Picture*/,		10		,/*lPixel*/,{||cORIGEM})	 
TRCell():New(oSection1," cDTBLOQ "		,""	,"Dt Desbloqueio"	,/*Picture*/,		08		,/*lPixel*/,{||cDTBLOQ})	 
TRCell():New(oSection1," cUSUBLO "		,""	,"Usuário"			,/*Picture*/,		50		,/*lPixel*/,{||cUSUBLO})	 
TRCell():New(oSection1," cMotBloq "	,""	,"Motivo Bloq"	,/*Picture*/,		50		,/*lPixel*/,{||cMotBloq})   
TRCell():New(oSection1," cSITAPR " 		,""	,"Sit Aprovação"	,/*Picture*/,		50		,/*lPixel*/,{||cSITAPR})    
TRCell():New(oSection1," cDTAPR  " 		,""	,"Data Aprov"		,/*Picture*/,		10		,/*lPixel*/,{||cDTAPR })    
TRCell():New(oSection1," cUSUAPR " 		,""	,"Usuario Aprov"	,/*Picture*/,		50		,/*lPixel*/,{||cUSUAPR})    
TRCell():New(oSection1," cMotDBlo "	,""	,"Motivo Desbl"	,/*Picture*/,		50		,/*lPixel*/,{||cMotDBlo})   
TRCell():New(oSection1," cSITFIN " 		,""	,"Sit Financeiro"	,/*Picture*/,		10		,/*lPixel*/,{||cSITFIN})    
TRCell():New(oSection1," cDTFIN  " 		,""	,"Data Finan"		,/*Picture*/,		10		,/*lPixel*/,{||cDTFIN})     
TRCell():New(oSection1," cUSUFIN " 		,""	,"Usuário Finan"	,/*Picture*/,		50		,/*lPixel*/,{||cUSUFIN})    
TRCell():New(oSection1," cObs "			,""	,"Obsrvação"		,/*Picture*/,		50		,/*lPixel*/,{||cObs}) 	    
  

/***************************************************************************/      

oSection2 := TRSection():New(oSection1,STR0005,{"GW3","GU3"},aOrdem) //  //"Documentos de Frete"
oSection2:SetTotalInLine(.F.)
oSection2:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção  
TRCell():New(oSection2,"GW3_CDESP" ,"GW3",,/*cTitle*/,/*Picture*/,/*Tamanho*//*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"GW3_EMISDF","GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)   
TRCell():New(oSection2,"GW3_SERDF" ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"GW3_NRDF"  ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  
TRCell():New(oSection2,"GW3_DTEMIS","GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection2,"GW3_CDREM" ,"GW3",STR0016,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Rem"
TRCell():New(oSection2,"GW3_CDDEST","GW3",STR0017,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)             //"Dest"
TRCell():New(oSection2,"GW3_TPDF"  ,"GW3",/*cTitle*/,/*Picture*/,15,/*lPixel*/,/*{|| code-block de impressao }*/)         
TRCell():New(oSection2,"GW3_VLDF"  ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)        
TRCell():New(oSection2,"GW3_FRPESO","GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)        
TRCell():New(oSection2,"GW3_FRVAL","GW3" ,/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)        
TRCell():New(oSection2,"GW3_TAXAS" ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)    
          
oSection3 := TRSection():New(oSection1,STR0006,{"GWJ"},aOrdem) //  //"Pré-Faturas de Frete"
oSection3:SetTotalInLine(.F.)
oSection3:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção
TRCell():New(oSection3,"GWJ_NRPF"  ,"GWJ",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"GWJ_CDTRP" ,"GWJ",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)    
TRCell():New(oSection3,"GWJ_SIT"   ,"GWJ",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"GWJ_DTVCTO","GWJ",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  
TRCell():New(oSection3,"GWJ_DTIMPL","GWJ",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection3,"GWJ_USUIMP","GWJ",/*cTitle*/,/*Picture*/,40,/*lPixel*/,/*{|| code-block de impressao }*/)         
TRCell():New(oSection3,"GWJ_DTAPR" ,"GWJ",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)       
TRCell():New(oSection3,"GWJ_DTENV" ,"GWJ",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)               
TRCell():New(oSection3,"GWJ_DTCANC","GWJ",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)        

oSection4 := TRSection():New(oSection1,STR0007,{"(cAliConf)"},aOrdem)  //"Conferência"
oSection4:SetTotalInLine(.F.)
oSection4:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção
TRCell():New(oSection4,"(cAliConf)->DTINFORM","(cAliConf)",STR0008,		 						 		,08,/*lPixel*/,/*{|| code-block de impressao }*/)   //"Data Venc Inform"
TRCell():New(oSection4,"(cAliConf)->DTCALC"  ,"(cAliConf)",STR0009, 										,10,/*lPixel*/,/*{|| code-block de impressao }*/) //"Data Venc Calc"
TRCell():New(oSection4,"(cAliConf)->VLFATURA","(cAliConf)",STR0010,				"@E 999,999,999.99"	,14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Vl Fatura"
TRCell():New(oSection4,"(cAliConf)->VLDOCTO" ,"(cAliConf)","Vl Dctos Frete    ",	"@E 999,999,999.99"	,14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Vl Dctos Frete"
TRCell():New(oSection4,"(cAliConf)->VLVARDF" ,"(cAliConf)","Variação    ",		"@E 999,999,999.99"	,14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Variação"
TRCell():New(oSection4,"(cAliConf)->VLPREFAT","(cAliConf)",STR0013,				"@E 999,999,999.99"	,14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Vl Pré-faturas"
TRCell():New(oSection4,"(cAliConf)->VLVARPF" ,"(cAliConf)",STR0012,				"@E 999,999,999.99"	,14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Variação"
TRCell():New(oSection4,"(cAliConf)->VLCALC"  ,"(cAliConf)",STR0014,				"@E 999,999,999.99"	,14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Vl Cálculo"
TRCell():New(oSection4,"(cAliConf)->DIFEREN" ,"(cAliConf)",STR0015,				"@E 999,999,999.99"	,14,/*lPixel*/,/*{|| code-block de impressao }*/)        

oSection5 := TRSection():New(oSection1,"Rateio Contábil",{"GW7"},aOrdem)  //"Conferência"
oSection5:SetTotalInLine(.F.)
oSection5:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção
TRCell():New(oSection5,"GW7_SEQ","GW7",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)        
TRCell():New(oSection5,"GW7_CTACTB","GW7",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)        
TRCell():New(oSection5,"GW7_CCUSTO","GW7",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)        
TRCell():New(oSection5,"GW7_LANCTO","GW7",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)        
TRCell():New(oSection5,"GW7_TRANS","GW7",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)        
                                                                                                    
Return(oReport)                                                              

/*************************************************************************************************************************************/   


/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportPrint
Relatório de Faturas de Frete
Generico.

@sample
ReportPrint(oReport,cAliasQry)

@author Fabiane Schulze
@since 07/06/2010                              
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Static Function ReportPrint(oReport)
Local oSection1  := oReport:Section(1)
Local oSection2  := oReport:Section(1):Section(1)
Local oSection3  := oReport:Section(1):Section(2)
Local oSection4  := oReport:Section(1):Section(3) 
Local oSection5  := oReport:Section(1):Section(4) 
Local nVLPFat    := 0  
Local dDtVencM   := Date()  
Local dDtVencM1  := Date()
Local dDtVencC   := Date()
Local nVLDFret := 0
Local nVlImpDF   := 0
Local nVLDocF    := 0
Local lPF        := .F.
Local aArea      := GetArea()   
Local cFilialIni
Local cFilialFim
Local cTranspIni
Local cTranspFim
Local cSerieIni
Local cSerieFim
Local cNumeroIni
Local cNumeroFim
Local dDtEmisIni
Local dDtEmisFim
Local dDtCriaIni
Local dDtCriaFim 
Local lVLDocF := .T.
Local nI
Local cUserFilter := ""
Local cNrCalc := ""
Private cNomeEmit   
Private cMotBloq
Private cMotDBlo
Private cObs
Private cFilEmit	
Private cNumEmit
Private cSerFat		
Private cNrFat	
Private cDTEMIS		
Private cVLFATU		
Private cVLDESC		
Private cVLISS 		
Private cVLICMS		
Private cVLICRE		
Private cVLJURO		
Private cDTCRIA		
Private cDTVENC		
Private cORIGEM		
Private cDTBLOQ		
Private cUSUBLO		
Private cSITAPR 	
Private cDTAPR  	
Private cUSUAPR 	
Private cSITFIN 	
Private cDTFIN  	
Private cUSUFIN 	

	cFilialIni	:= MV_PAR01
	cFilialFim := MV_PAR02
	cSerieIni	:= MV_PAR03
	cSerieFim	:= MV_PAR04	
	cNumeroIni := MV_PAR05
	cNumeroFim	:= MV_PAR06	
	cTranspIni := MV_PAR07
	cTranspFim := MV_PAR08
	dDtEmisIni	:= MV_PAR09
	dDtEmisFim	:= MV_PAR10
	dDtCriaIni	:= MV_PAR11
	dDtCriaFim	:= MV_PAR12

cSit := ""   
DO CASE
	CASE MV_PAR13==1  
		cSit += "('1')" 
	CASE MV_PAR13==2  
		cSit += "('2')"
	CASE MV_PAR13==3  
		cSit += "('3')"		
	CASE MV_PAR13==4  
		cSit += "('4')"			

ENDCASE

oReport:SetMeter(GW6->(LastRec()))
//Secção 1
oSection1:Init()

cUserFilter := ""
If ValType(oSection1:aUserFilter) == "A"
	For nI := 1 To Len(oSection1:aUserFilter)
		If oSection1:aUserFilter[nI][1] == "GW6"
			If !Empty(cUserFilter)
				cUserFilter := " AND " + cUserFilter
			EndIf
			cUserFilter += oSection1:aUserFilter[nI][3]
		EndIf 				
	Next
EndIf

GFEConout("INFO",cUserFilter)
	cAliasQry := GetNextAlias()
		cQuery := " SELECT "
		cQuery += " 	GW6.GW6_FILIAL,"
		cQuery += " 	GW6.GW6_EMIFAT," 
		cQuery += " 	GW6.GW6_SERFAT," 
		cQuery += " 	GW6.GW6_NRFAT," 
		cQuery += " 	GW6.GW6_DTEMIS," 
		cQuery += " 	GW6.GW6_VLFATU," 
		cQuery += " 	GW6.GW6_VLDESC," 
		cQuery += " 	GW6.GW6_VLICMS," 
		cQuery += " 	GW6.GW6_VLICRE," 
		cQuery += " 	GW6.GW6_VLISS," 
		cQuery += " 	GW6.GW6_VLJURO," 
		cQuery += " 	GW6.GW6_DTCRIA,"
		cQuery += " 	GW6.GW6_DTVENC," 
		cQuery += " 	GW6.GW6_ORIGEM," 
		cQuery += " 	GW6.GW6_DTBLOQ," 
		cQuery += " 	GW6.GW6_USUBLO," 
		cQuery += " 	GW6.GW6_MOTBLO,"
		cQuery += " 	GW6.GW6_SITAPR,"
		cQuery += " 	GW6.GW6_DTAPR," 
		cQuery += " 	GW6.GW6_USUAPR," 
		cQuery += " 	GW6.GW6_MOTDES,"
		cQuery += " 	GW6.GW6_SITFIN," 
		cQuery += " 	GW6.GW6_DTFIN," 
		cQuery += " 	GW6.GW6_HRFIN," 
		cQuery += " 	GW6.GW6_USUFIN," 
		cQuery += " 	GW6_OBS,"
		cQuery += " 	GW6.GW6_VLISRE"		
		cQuery += " FROM "+RetSQLName("GW6")+" GW6 WHERE"
		cQuery += " 	GW6.GW6_FILIAL >= '" + cFilialIni        + "' AND GW6.GW6_FILIAL <= '" + cFilialFim        + "' AND "
		cQuery += " 	GW6.GW6_SERFAT >= '" + cSerieIni         + "' AND GW6.GW6_SERFAT <= '" + cSerieFim         + "' AND "
		cQuery += " 	GW6.GW6_NRFAT  >= '" + cNumeroIni        + "' AND GW6.GW6_NRFAT  <= '" + cNumeroFim        + "' AND "		
		cQuery += " 	GW6.GW6_EMIFAT >= '" + cTranspIni        + "' AND GW6.GW6_EMIFAT <= '" + cTranspFim        + "' AND "
		cQuery += " 	GW6.GW6_DTEMIS >= '" + DTOS(dDtEmisIni) + "' AND GW6.GW6_DTEMIS <= '" + DTOS(dDtEmisFim) + "' AND "
		cQuery += " 	GW6.GW6_DTCRIA >= '" + DTOS(dDtCriaIni) + "' AND GW6.GW6_DTCRIA <= '" + DTOS(dDtCriaFim) + "'"
	If !Empty(cUserFilter)
		cQuery += " AND (" + cUserFilter + ") " 
	EndIf

	If !empty(cSit)
		cQuery += " AND GW6_SITAPR  IN "+cSit
	Endif
	cQuery += " AND D_E_L_E_T_ <> '*'"

	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)


dbSelectArea(cAliasQry)
(cAliasQry)->(dbGoTop())

While !oReport:Cancel() .And. (cAliasQry)->(!Eof())
	
	oReport:IncMeter()	   
   				
	cFilEmit		:= (cAliasQry)->GW6_FILIAL
	cNumEmit		:= (cAliasQry)->GW6_EMIFAT 
	cNomeEmit		:= POSICIONE("GU3",1,xFilial("GU3")+(cAliasQry)->GW6_EMIFAT,"GU3_NMEMIT")     
	cSerFat		:= (cAliasQry)->GW6_SERFAT  
	cNrFat			:= (cAliasQry)->GW6_NRFAT   		
	cDTEMIS		:= STOD((cAliasQry)->GW6_DTEMIS)	  	
	cVLFATU  		:= (cAliasQry)->GW6_VLFATU
	cVLDESC		:= (cAliasQry)->GW6_VLDESC  
	cVLISS			:= (cAliasQry)->GW6_VLISS   
	cVLICMS		:= (cAliasQry)->GW6_VLICMS  
	cVLICRE		:= (cAliasQry)->GW6_VLICRE  
	cVLJURO		:= (cAliasQry)->GW6_VLJURO  
	cDTCRIA		:= STOD((cAliasQry)->GW6_DTCRIA)  
	cDTVENC		:= STOD((cAliasQry)->GW6_DTVENC)  
	lVLDocF		:= .T.

	//1=EDI;2=Usuario;3=Sistema
	cOrigem1       := (cAliasQry)->GW6_ORIGEM  
	If  cOrigem1 == '1'                                                                                               
		cORIGEM	:= "EDI"
	elseIf  cOrigem1 =='2'
	    cORIGEM	:= "Usuario"  
	else
		cORIGEM	:= "Sistema"  
	Endif

	cDTBLOQ		:= STOD((cAliasQry)->GW6_DTBLOQ)
	cUSUBLO		:= (cAliasQry)->GW6_USUBLO  
	
	//1=Recebida;2=Bloqueada;3=Aprovada Sistema;4=Aprovada Usuario                                                                    
	cSit:= (cAliasQry)->GW6_SITAPR  
	If cSit == '1'                                                                                               
		cSITAPR	:= "Recebida"
	elseIf cSit =='2'
	    cSITAPR	:= "Bloqueada"  
	elseIf cSit =='3'
		cSITAPR	:= "Aprovada Sistema"  
	else
		cSITAPR	:= "Aprovada Usuario"  
	Endif

	cDTAPR			:= STOD((cAliasQry)->GW6_DTAPR)  	 
	cUSUAPR		:= (cAliasQry)->GW6_USUAPR  
 
	//1=Nao Enviada;2=Pendente;3=Rejeitada;4=Atualizada;5=Pendente Desatualizacao                                                     
	cSitf 			:=(cAliasQry)->GW6_SITFIN
	If  cSitf =='1'                                                                                               
		cSITFIN	:= "Nao Enviada"
	elseIf cSitf =='2'
	    cSITFIN	:= "Pendente"  
	elseIf cSitf =='3'
		cSITFIN	:= "Rejeitada"  
	elseIf cSitf =='4'
		cSITFIN	:= "Atualizada"  
	else 
		cSITFIN	:= "Pendente Desatualizacao"  
	Endif

	cDTFIN			:= STOD((cAliasQry)->GW6_DTFIN)   
	cUSUFIN		:= (cAliasQry)->GW6_USUFIN  
	dbSelectArea("GW6") // FATURA DE FRETE
	GW6->( dbSetOrder(1) )
	GW6->(dbSeek((cAliasQry)->GW6_FILIAL + (cAliasQry)->GW6_EMIFAT + (cAliasQry)->GW6_SERFAT + (cAliasQry)->GW6_NRFAT))
	cMotBloq		:= GW6->GW6_MOTBLO
	cMotDBlo		:= GW6->GW6_MOTDES
   	cObs			:= GW6->GW6_OBS	
				  
	oSection1:PrintLine()
		//Secção 2  
		oSection2:Init()		    
		dbSelectArea("GW3")
		dbSetOrder(8)                                                                                                       		
		if dbSeek((cAliasQry)->GW6_FILIAL + (cAliasQry)->GW6_EMIFAT + (cAliasQry)->GW6_SERFAT + (cAliasQry)->GW6_NRFAT)

		While !GW3->( Eof() ) .And. ;
				GW3->GW3_FILFAT == (cAliasQry)->GW6_FILIAL 		.And. ;
				GW3->GW3_EMIFAT == (cAliasQry)->GW6_EMIFAT 		.And. ;
				GW3->GW3_SERFAT == (cAliasQry)->GW6_SERFAT 		.And. ;
				GW3->GW3_NRFAT  == (cAliasQry)->GW6_NRFAT  		.And. ;
   				DToS(GW3->GW3_DTEMFA) == (cAliasQry)->GW6_DTEMIS
               
               	nVLDFret   := nVLDFret + GW3->GW3_VLDF // valor documento de frete	  
				oSection2:PrintLine() 
				
			GW3->(dbSkip())    				
		EndDo 
		endif
		oSection2:Finish() 
				
		//Secção 3  
		oSection3:Init()		    
		dbSelectArea("GWJ")
		dbSetOrder(7)       		
		dbSeek((cAliasQry)->GW6_FILIAL + (cAliasQry)->GW6_EMIFAT + (cAliasQry)->GW6_SERFAT + (cAliasQry)->GW6_NRFAT)
		While !GWJ->( Eof() ) 						.And.;
			 (cAliasQry)->GW6_FILIAL == GWJ->GWJ_FILFAT 	.And.;
			 (cAliasQry)->GW6_EMIFAT == GWJ->GWJ_EMIFAT		.And.;
			 (cAliasQry)->GW6_SERFAT == GWJ->GWJ_SERFAT		.And.;
			 (cAliasQry)->GW6_NRFAT == GWJ->GWJ_NRFAT		.And.;
			 (cAliasQry)->GW6_DTEMIS == DToS(GWJ->GWJ_DTEMFA)
			                 
				oSection3:PrintLine() 
				   
			GWJ->(dbSkip(1))    				
		EndDo 

		oSection3:Finish()  
		
		//Secção 4  		
		oSection4:Init()   
		
		dbSelectArea(cAliConf)
		dbSetOrder(01)
		dbGoTop()		
		dbSelectArea("GWJ")
		dbSetOrder(7)
		dbSeek((cAliasQry)->GW6_FILIAL+(cAliasQry)->GW6_EMIFAT+(cAliasQry)->GW6_SERFAT+(cAliasQry)->GW6_NRFAT)
		
		While !Eof() .And. (cAliasQry)->GW6_FILIAL + (cAliasQry)->GW6_EMIFAT + (cAliasQry)->GW6_SERFAT + (cAliasQry)->GW6_NRFAT + (cAliasQry)->GW6_DTEMIS == ;
		                    GWJ->GWJ_FILFAT + GWJ->GWJ_EMIFAT + GWJ->GWJ_SERFAT + GWJ->GWJ_NRFAT + DtoS(GWJ->GWJ_DTEMFA) 
		    
		    lPF := .T. // verifica se existe pré-fatura relacionada
		     
		    dbSelectArea("GWJ")
		    dbSkip()
		EndDo 

		//Caso existam pré-faturas relacionadas à fatura, a data de vencimento da fatura deve ser 
		// igual ou posterior à menor das datas de vencimento das pré-faturas, caso contrário deve ser bloqueada.
		If lPF
			dbSelectArea("GWJ")
			dbSetOrder(7)
			dbSeek((cAliasQry)->GW6_FILIAL+(cAliasQry)->GW6_EMIFAT+(cAliasQry)->GW6_SERFAT+(cAliasQry)->GW6_NRFAT)
			While !Eof() .And. (cAliasQry)->GW6_FILIAL + (cAliasQry)->GW6_EMIFAT + (cAliasQry)->GW6_SERFAT + (cAliasQry)->GW6_NRFAT + (cAliasQry)->GW6_DTEMIS == ;
			                   GWJ->GWJ_FILFAT + GWJ->GWJ_EMIFAT + GWJ->GWJ_SERFAT + GWJ->GWJ_NRFAT + DtoS(GWJ->GWJ_DTEMFA)  
				If Empty(dDtVencM)
				   	dDtVencM := GWJ->GWJ_DTVCTO 
				   	dDtVencM1 := GWJ->GWJ_DTVCTO  // Data Venc inform
				ElseIf dDtVencM > GWJ->GWJ_DTVCTO    
					dDtVencM := GWJ->GWJ_DTVCTO
					dDtVencM1 := GWJ->GWJ_DTVCTO 
				EndIf 
				dbSelectArea("GWJ")	
				dbSkip()	
			EndDo  
		Else
			dDtVencM1 := STOD((cAliasQry)->GW6_DTVENC)
			dDtVencC  := GFECalcVc(STOD((cAliasQry)->GW6_DTEMIS), (cAliasQry)->GW6_EMIFAT) 		    
		EndIf		
              
		nVlImpDF   := 0
		nVLDFret := 0
		nVLDocF    := 0
		dbSelectArea("GW3")   
		dbSetOrder(8)
		dbSeek((cAliasQry)->GW6_FILIAL + (cAliasQry)->GW6_EMIFAT + (cAliasQry)->GW6_SERFAT + (cAliasQry)->GW6_NRFAT + (cAliasQry)->GW6_DTEMIS)
		While !Eof() .And. GW3->GW3_FILFAT + GW3->GW3_EMIFAT + GW3->GW3_SERFAT + GW3->GW3_NRFAT + DtoS(GW3->GW3_DTEMFA) == ;
  			   			   (cAliasQry)->GW6_FILIAL + (cAliasQry)->GW6_EMIFAT + (cAliasQry)->GW6_SERFAT + (cAliasQry)->GW6_NRFAT + (cAliasQry)->GW6_DTEMIS

								
			nVLDFret := nVLDFret + GW3->GW3_VLDF
			
			 	            
			dbSelectArea("GVT")
			dbSetOrder(1)
			If dbSeek(xFilial('GVT')+GW3->GW3_CDESP)
			   	cTpImp:= GVT->GVT_TPIMP
			EndIf
				
			nVlImpDF := nVlImpDF + GW3->GW3_VLIMP 
				
			dbSelectArea("GW4")
			dbSetOrder(1)				
			dbSeek(GW3->GW3_FILIAL+GW3->GW3_EMISDF+GW3->GW3_CDESP+GW3->GW3_SERDF+GW3->GW3_NRDF)
			While !Eof() .And. GW3->GW3_FILIAL == GW4->GW4_FILIAL .And. GW4->GW4_CDESP == GW3->GW3_CDESP;
			             .And. GW4->GW4_EMISDF == GW3->GW3_EMISDF .And. GW4->GW4_SERDF == GW3->GW3_SERDF;
			             .And. GW4->GW4_NRDF == GW3->GW3_NRDF .And. DtoS(GW4->GW4_DTEMIS) == DtoS(GW3->GW3_DTEMIS)
			    

				dbSelectArea("GWH")
				dbSetOrder(2)						
				dbSeek(GW4->GW4_FILIAL+GW4->GW4_TPDC+GW4->GW4_EMISDC+GW4->GW4_SERDC+GW4->GW4_NRDC)
				While !Eof() .And. GW4->GW4_FILIAL == GWH->GWH_FILIAL .And. GWH->GWH_CDTPDC == GW4->GW4_TPDC;
							 .And. GWH->GWH_EMISDC == GW4->GW4_EMISDC .And. GWH->GWH_SERDC == GW4->GW4_SERDC;
							 .And. GWH->GWH_NRDC == GW4->GW4_NRDC
							 
					If GWH->GWH_NRCALC != GWF->GWF_NRCALC .And. GW3->GW3_NRDF == GW4->GW4_NRDF
						lVLDocF := .T.
					Endif			   
				    dbSelectArea("GWF")
					dbSetOrder(1)						
					If dbSeek(GWH->GWH_FILIAL + GWH->GWH_NRCALC) .And. GWF->GWF_TPCALC <> '8' .And. GWF->GWF_TPCALC == GW3->GW3_TPDF .And. cNrCalc != Alltrim(GWH->GWH_NRCALC)
						If lVLDocF	
							nVLDocF += VLTOTFRET()
							cNrCalc := Alltrim(GWH->GWH_NRCALC)
						Endif		
					EndIf
					lVLDocF := .F.   
					dbSelectArea("GWH")														
					dbSkip()														
				EndDo
	
				dbSelectArea("GW4")
				dbSkip()
		    EndDo 		    
			dbSelectArea("GW3")
			dbSkip()  
		EndDo  

		dbSelectArea("GWJ")
		dbSetOrder(7)
		dbSeek((cAliasQry)->GW6_FILIAL + (cAliasQry)->GW6_EMIFAT + (cAliasQry)->GW6_SERFAT + (cAliasQry)->GW6_NRFAT)
		nVLPFat := 0
		While !Eof() .And. (cAliasQry)->GW6_FILIAL + (cAliasQry)->GW6_EMIFAT + (cAliasQry)->GW6_SERFAT + (cAliasQry)->GW6_NRFAT + (cAliasQry)->GW6_DTEMIS == ;
		                   GWJ->GWJ_FILFAT + GWJ->GWJ_EMIFAT + GWJ->GWJ_SERFAT + GWJ->GWJ_NRFAT + DtoS(GWJ->GWJ_DTEMFA)  		
		
    		
			dbSelectArea("GWF")
			GWF->( dbSetOrder(3) )
			GWF->( dbSeek(GWJ->GWJ_FILIAL + GWJ->GWJ_NRPF) )
			While !GWF->( Eof() ) .And. GWF->GWF_FILPRE == GWJ->GWJ_FILIAL .And. GWF->GWF_NRPREF == GWJ->GWJ_NRPF

				nVLPFat += VLTOTFRET()  //- valor pré-fatura
				
				GWF->( dbSkip() )
			EndDo
			
			GWJ->( dbSkip() )
		EndDo    

   	   	nVlFat := (cAliasQry)->GW6_VLFATU //valor total da fatura  - valor fatura
   	   	
	 	dbSelectArea(cAliConf)
		ZAP		
		
	 	RecLock((cAliConf),.T.)
	 	(cAliConf)->DTINFORM := dDtVencM1
	 	
	 	if !(Empty((cAliasQry)->GW6_DTVENC))
	 		(cAliConf)->DTCALC := STOD((cAliasQry)->GW6_DTVENC)
	 	else
	 		(cAliConf)->DTCALC := dDtVencC
	 	endif
	 	
	 	(cAliConf)->DTCALC   := dDtVencC
	 	(cAliConf)->VLFATURA := (cAliasQry)->GW6_VLFATU
	 	(cAliConf)->VLDOCTO  := nVLDFret
	 	(cAliConf)->VLVARDF  := (nVlFat-nVLDFret)			
	 	(cAliConf)->VLPREFAT := nVLPFat			
	 	(cAliConf)->VLVARPF  := (nVlFat-nVLPFat)
	 	(cAliConf)->VLCALC   := nVLDocF
	 	(cAliConf)->DIFEREN  :=	(nVLDFret-nVLDocF)  
		
	 	MsUnLock(cAliConf) 
			
	    oSection4:PrintLine()							
	    oSection4:Finish()	
	    
	    //Secção 5  
		dbselectarea("GW7")
		dbsetorder(1)
		If dbSeek((cAliasQry)->GW6_FILIAL+(cAliasQry)->GW6_EMIFAT+(cAliasQry)->GW6_SERFAT+(cAliasQry)->GW6_NRFAT)
			oSection5:Init()  	 
			oReport:PrintText("Rateio Contábil",,300)	/*Imprime o identificador dos Rateio Contábil*/ 	
			While !oReport:Cancel() .And. !EOF() .AND. GW7->GW7_FILIAL + GW7->GW7_EMIFAT + GW7->GW7_SERFAT + GW7->GW7_NRFAT + DtoS(GW7->GW7_DTEMIS) == ;
			      (cAliasQry)->GW6_FILIAL + (cAliasQry)->GW6_EMIFAT + (cAliasQry)->GW6_SERFAT + (cAliasQry)->GW6_NRFAT + (cAliasQry)->GW6_DTEMIS
				
				oSection5:PrintLine()
				
				DBSELECTAREA("GW7")
				DBSKIP()
			
			ENDDO
		
			oSection5:Finish()
		EndIf 
		dbSkip()   			     		   
  	
    dbSelectArea(cAliasQry)
	dbSkip()
    oReport:Skipline()

End

oSection1:Finish()


Return


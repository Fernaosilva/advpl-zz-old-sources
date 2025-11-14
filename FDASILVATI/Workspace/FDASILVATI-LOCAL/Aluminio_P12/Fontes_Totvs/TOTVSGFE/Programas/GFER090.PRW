#INCLUDE "GFER090.ch"
/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFER090
Relatorio de Diário Auxiliar
Generico.

@sample
GFER090()

@author Felipe M.
@since 22/12/09
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFER090()


Local oReport                   //objeto que contem o relatorio
Local aArea := GetArea()
Private dDtMovIni, dDtMovFim, cCtContaIni, cCtContaFim, SitERP, nTotDia, nTotGeral, nTotConta, nTotDiaD := 0, nTotDiaC := 0

//Programa precisa ser descontinuado até ser revisado.
Help(,,'HELP',, "Programa descontinuado.", 1, 0)
Return .F.

//----------------------------------------------
// Criacao da tabela temporaria 
//----------------------------------------------
		
aTT   :=  {{"GWA_DTMOV"     ,"D",08,0},;
			{"GUE_CTACTB"   ,"C",20,0},;
			{"GUE_TITULO"   ,"C",50,0},;
			{"GWA_TPDOC"    ,"C",15,0},;
			{"GWA_SERIE"    ,"C",05,0},;
			{"GWA_NRDOC"    ,"C",10,0},;
			{"CLIST    "    ,"C",10,0},;
			{"GWA_CDEMIT"   ,"C",TAMSX3("GU3_CDEMIT")[1],0},;
			{"GWA_DTEMIS"   ,"D",08,0},;
			{"GWA_CDTRAN"   ,"C",10,0},;
			{"GWA_ATUCTB"   ,"C",03,0},;
			{"VLMOVCRE"     ,"N",12,2},;
			{"VLMOVDEB"     ,"N",12,2}}
			                                  
/*
cTTARQ := CriaTrab(aTT)
cTTRELAT := GetNextAlias()
dbUseArea(.T.,,cTTARQ,(cTTRELAT),.F.)
cTTIndex := Left(cTTARQ,7)+"A"

IndRegua(cTTRELAT,cTTIndex,"DTOS(GWA_DTMOV)+GUE_CTACTB",,,STR0001) //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cTTIndex + OrdBagExt())        */
cTTRELAT := GFECriaTab({aTT,{"DTOS(GWA_DTMOV)+GUE_CTACTB"}})
//----------------------------------------------

If FindFunction("TRepInUse") .And. TRepInUse() // teste padrão 
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
EndIf     

//----------------------------------------------
GFEDelTab(cTTRELAT)     

RestArea( aArea )

Return      

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportDef
Relatorio de Documentos de Carga
Generico.

@sample
ReportDef()

@author Felipe M.
@since 22/12/09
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
oReport:= TReport():New("GFER090",STR0002,"GFER090", {|oReport| ReportPrint(oReport)},STR0003)  //"Diário Auxiliar"###"Emite Diário Auxiliar conforme os parametros informados."
oReport:SetLandscape()   // define se o relatorio saira deitado
oReport:HideParamPage()   // Desabilita a impressao da pagina de parametros.
oReport:SetTotalInLine(.F.)
Pergunte("GFER090",.F.)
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

/***************************************************************************/   

oSection1 := TRSection():New(oReport,STR0005,{"(cTTRELAT)"},aOrdem)  //"Data"
oSection1:SetLineStyle() //Define a impressao da secao em linha 
oSection1:SetTotalInLine(.F.)
oSection1:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção

TRCell():New(oSection1,"(cTTRELAT)->GWA_DTMOV"  ,"(cTTRELAT)",STR0006      ,    ,08,/*lPixel*/,/*{|| code-block de impressao }*/)    //"Data Mov"

/*************************************************************************************************************************************/   

oSection2 := TRSection():New(oSection1,STR0007,{"(cTTRELAT)"},aOrdem) // //"Contas"
oSection2:SetTotalInLine(.F.)
oSection2:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção        

TRCell():New(oSection2,"(cTTRELAT)->GUE_CTACTB" ,"(cTTRELAT)",STR0008      ,"@!",20,/*lPixel*/,/*{|| code-block de impressao }*/) //"Conta"
TRCell():New(oSection2,"(cTTRELAT)->GUE_TITULO" ,"(cTTRELAT)",STR0009     ,"@!",40,/*lPixel*/,/*{|| code-block de impressao }*/) //"Titulo"
TRCell():New(oSection2,"(cTTRELAT)->GWA_TPDOC"  ,"(cTTRELAT)",STR0010     ,"@!",15,/*lPixel*/,/*{|| code-block de impressao }*/)  //"TP Doc"
TRCell():New(oSection2,"(cTTRELAT)->GWA_SERIE"  ,"(cTTRELAT)",STR0011      ,"@!",05,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Serie"
TRCell():New(oSection2,"(cTTRELAT)->GWA_NRDOC"  ,"(cTTRELAT)",STR0012     ,"@!",10,/*lPixel*/,/*{|| code-block de impressao }*/)   //"Nr Doc"
TRCell():New(oSection2,"(cTTRELAT)->CLIST"      ,"(cTTRELAT)",STR0013 ,"@!",10,/*lPixel*/,/*{|| code-block de impressao }*/)   //"Notas Fisc"
TRCell():New(oSection2,"(cTTRELAT)->GWA_CDEMIT" ,"(cTTRELAT)",STR0014    ,"@!",TamSX3("GWA_CDEMIT")[1],/*lPixel*/,/*{|| code-block de impressao }*/)  //"Emissor"
TRCell():New(oSection2,"(cTTRELAT)->GWA_DTEMIS" ,"(cTTRELAT)",STR0015  ,    ,08,/*lPixel*/,/*{|| code-block de impressao }*/) //"Data Emis"
TRCell():New(oSection2,"(cTTRELAT)->GWA_CDTRAN" ,"(cTTRELAT)",STR0016     ,"@!",03,/*lPixel*/,/*{|| code-block de impressao }*/) //"Trans."
TRCell():New(oSection2,"(cTTRELAT)->GWA_ATUCTB" ,"(cTTRELAT)",STR0017       ,"@!",03,/*lPixel*/,/*{|| code-block de impressao }*/) //"Atu."
TRCell():New(oSection2,"(cTTRELAT)->VLMOVCRE"   ,"(cTTRELAT)",STR0018 ,"@E 999,999,999.99",14,/*lPixel*/, /*{|| code-block de impressao }*/) //"Vl Credito"
TRCell():New(oSection2,"(cTTRELAT)->VLMOVDEB"   ,"(cTTRELAT)",STR0019  ,"@E 999,999,999.99",14,/*lPixel*/, /*{|| code-block de impressao }*/) //"Vl Debito"
  
TRFunction():New(oSection2:Cell("(cTTRELAT)->VLMOVCRE"),"TOTCRED","SUM",,,,,.T.,.T.,,)
TRFunction():New(oSection2:Cell("(cTTRELAT)->VLMOVDEB"),"TOTCRED","SUM",,,,,.T.,.T.,,)                                                 
/*************************************************************************************************************************************/   

oSection3 := TRSection():New(oSection1,STR0020,{""},aOrdem) // //"Total do Dia"
oSection3:SetTotalInLine(.F.)
oSection3:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção        

TRCell():New(oSection3,"nTotDiaC" 				 ,""          ,STR0021 ,"@E 999,999,999.99",14, .T.     ,   {|| nTotDiaC} ) //"Valor Total Credito Do Dia"
TRCell():New(oSection3,"nTotDiaD"			     ,""          ,STR0022 ,"@E 999,999,999.99",14,/*lPixel*/,   {|| nTotDiaD} ) //"Valor Total Debito  Do Dia"


Return(oReport)
/*************************************************************************************************************************************/   


/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportPrint
Relatorio de Documentos de Carga
Generico.

@sample
ReportPrint(oReport,cAliasQry)

@author Felipe M.
@since 14/10/09                              
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Static Function ReportPrint(oReport)
Local oSection1  := oReport:Section(1)
Local oSection2  := oReport:Section(1):Section(1)
Local oSection3  := oReport:Section(1):Section(2)
Local dData
Local cConta
Local lFlag := .F.

GFER090TT()

oReport:SetMeter((cTTRELAT)->(LastRec()))

oSection1:Init()
oSection2:Init()

dbSelectArea(cTTRELAT)
dbSetOrder(1)
dbGoTop()  
While !oReport:Cancel() .And. !(cTTRELAT)->(EOF())
	oReport:IncMeter()
	
	If Empty(dData)
		dData  := (cTTRELAT)->GWA_DTMOV
		oSection1:PrintLine()
	EndIf
	
	If dData == (cTTRELAT)->GWA_DTMOV    
	
		If Empty(cConta)
			cConta := (cTTRELAT)->GUE_CTACTB
		EndIf       
		If cConta != (cTTRELAT)->GUE_CTACTB  .And. !lFlag
			
			oSection2:Finish()
			oSection2:Init()
		EndIf       
		lFlag:= .F.
		oSection2:PrintLine()
		nTotDiaC := (cTTRELAT)->VLMOVCRE + nTotDiaC
		nTotDiaD := (cTTRELAT)->VLMOVDEB + nTotDiaD
		cConta := (cTTRELAT)->GUE_CTACTB    
		
	EndIf
	
	If dData != (cTTRELAT)->GWA_DTMOV
		oSection2:Finish()
		
		oSection3:Init()
		oSection3:PrintLine()
		oSection3:Finish()
	   	
	   	oSection1:Finish()
	   	oSection1:Init()
	   	oSection1:PrintLine()
		
	   	oSection2:Init() 
		oSection2:PrintLine()
		nTotDiaD := 0
		nTotDiaC := 0
		dData := (cTTRELAT)->GWA_DTMOV
		lFlag := .T.
	EndIf
		     
	dbSkip()  
	
EndDo 

oSection2:Finish() 
oSection3:Init()
oSection3:PrintLine()
oSection3:Finish()
oSection1:Finish()
		
Return  

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFER090TT
Alimenta a Tabela Temporaria
Generico

@sample
GFER090TT()

@author Felipe M.
@since 14/10/09
@version 1.0
--------------------------------------------------------------------------------------------------/*/    
Function GFER090TT()
Local lRet := .T.
Local cList :=""
Local cTpDoc := ""

dbSelectArea("GWA")
dbSetOrder(1)
dbGoTop() 
While !GWA->(EOF())
	If GWA->GWA_DTMOV >= MV_PAR03 .And. GWA->GWA_DTMOV <= MV_PAR04 .And. (GWA->GWA_FILIAL >= MV_PAR01 .AND. GWA->GWA_FILIAL <= MV_PAR02) .AND.; //VALIDA DATA DO MOVIMENTO E FILIAL
	(( MV_PAR07 == 1 .AND. GWA->GWA_SITCTB == '4' ) .Or. ( MV_PAR07 == 2 .AND. GWA->GWA_SITCTB != '4' ) .OR. MV_PAR07 == 3 ) .And. ;   // VALIDA SITUAÇÃO DO MOVIMENTO
	((GWA->GWA_CTACRE >= MV_PAR05 .And. GWA->GWA_CTACRE <= MV_PAR06) .Or. (GWA->GWA_CTADEB >= MV_PAR05 .And. GWA->GWA_CTADEB <= MV_PAR06)) // VALIDA A CONTA CONTABIL DO MOVIMENTO
            
		cList := ""
		
		// Verifica o tipo de documento a que se refere o movimento contabil
		// Acessa do documento correspondente
		// Gera a lista dos documentos de carga relacionados
		If GWA->GWA_TPDOC == "1"    // Calculo de Frete
			dbSelectArea("GWF")
			dbSetOrder(1)
			If dbSeek(xFilial("GWF")+GWA->GWA_NRDOC)
				dbSelectArea("GWH")
				dbSetOrder(1)				
				While dbSeek(xFilial("GWH")+GWF->GWF_NRCALC)
					dbSelectArea("GW1")
					dbSetOrder(1)                                                                                                      													
					If dbSeek(xFilial("GW1")+GWH->GWH_CDTPDC+GWH->GWH_EMISDC+GWH->GWH_SERDC+GWH->GWH_NRDC)
						If ALLTRIM(cList) != ""
							cList+=","
						EndIf
						cList+=ALLTRIM(GW1->GW1_NRDC)
					EndIf
					GWH->(dbSkip())
				EndDo
			EndIf		
		ElseIf GWA->GWA_TPDOC == "2"	// CTRC/NFS
			dbSelectArea("GW3")
			dbSetOrder(1)
			If dbSeek(xFilial("GW3")+GWA->GWA_CDESP+GWA->GWA_CDEMIT+GWA->GWA_SERIE+GWA->GWA_NRDOC+DTOS(GWA->GWA_DTEMIS))
				dbSelectArea("GW4")
				dbSetOrder(1)				
				While dbSeek(xFilial("GW4")+GW3->GW3_EMISDF+GW3->GW3_CDESP+GW3->GW3_SERDF+GW3->GW3_NRDF+DTOS(GW3->GW3_DTEMIS))
					dbSelectArea("GW1")
					dbSetOrder(1)                                                                                                      													
					If dbSeek(xFilial("GW1")+GW4->GW4_TPDC+GW4->GW4_EMISDC+GW4->GW4_SERDC+GW4->GW4_NRDC)
						If ALLTRIM(cList) != ""
							cList+=","
						EndIf
						cList+=ALLTRIM(GW1->GW1_NRDC)
					EndIf
					GW4->(dbSkip())
				EndDo
			EndIf
		Else	// GWA->GWA_TPDOC = "3" Contrato com autonomo
			dbSelectArea("GW2")
			dbSetOrder(1)
			If dbSeek(xFilial("GW2")+GWA->GWA_NRDOC)
				dbSelectArea("GWF")                         
				dbSetOrder(2)
				While dbSeek(xFilial("GWF")+GW2->GW2_NRCONT)
					dbSelectArea("GWH")
					dbSetOrder(1)				
					While dbSeek(xFilial("GWH")+GWF->GWF_NRCALC)
						dbSelectArea("GW1")
						dbSetOrder(1)                                                                                                      													
						If dbSeek(xFilial("GW1")+GWH->GWH_CDTPDC+GWH->GWH_EMISDC+GWH->GWH_SERDC+GWH->GWH_NRDC)
							If ALLTRIM(cList) != ""
								cList+=","
							EndIf
							cList+=ALLTRIM(GW1->GW1_NRDC)
						EndIf
						GWH->(dbSkip())
					EndDo
					GWF->(dbSkip())
				EndDo
			EndIf
		EndIf
					 
		// Busca a descricao correspondente ao tipo de documento do movimento contabil					   	             
		cTpDoc = Substr(StrTokArr(Posicione("SX3",2,"GWA_TPDOC","X3_CBOX"),';')[Val(GWA->GWA_TPDOC)],3)
					   	
	   	If (GWA->GWA_CTACRE >= MV_PAR05 .And. GWA->GWA_CTACRE <= MV_PAR06)
			RecLock(cTTRELAT,.T.)
				(cTTRELAT)->GWA_DTMOV  := GWA->GWA_DTMOV 
				(cTTRELAT)->GUE_CTACTB	:= GWA->GWA_CTACRE
				(cTTRELAT)->GUE_TITULO	:= POSICIONE("GUE",1,XFILIAL("GUE")+GWA->GWA_CTACRE,"GUE_TITULO")
				(cTTRELAT)->GWA_TPDOC	:= cTpDoc
				(cTTRELAT)->GWA_SERIE	:= GWA->GWA_SERIE
				(cTTRELAT)->CLIST    	:= cList         
				(cTTRELAT)->GWA_NRDOC	:= GWA->GWA_NRDOC
				(cTTRELAT)->GWA_CDEMIT	:= GWA->GWA_CDEMIT
				(cTTRELAT)->GWA_DTEMIS	:= GWA->GWA_DTEMIS
				(cTTRELAT)->GWA_CDTRAN	:= GWA->GWA_CDTRAN
				(cTTRELAT)->GWA_ATUCTB	:= If(GWA->GWA_SITCTB=="4",STR0023,STR0024) //"Sim"###"Não"
				(cTTRELAT)->VLMOVCRE	:= GWA->GWA_VLMOV
				(cTTRELAT)->VLMOVDEB	:= 0
			MsUnLock(cTTRELAT)			
		EndIf
       	If (GWA->GWA_CTADEB >= MV_PAR05 .And. GWA->GWA_CTADEB <= MV_PAR06)
			RecLock(cTTRELAT,.T.)
				(cTTRELAT)->GWA_DTMOV  := GWA->GWA_DTMOV 
				(cTTRELAT)->GUE_CTACTB	:= GWA->GWA_CTADEB
				(cTTRELAT)->GUE_TITULO	:= POSICIONE("GUE",1,XFILIAL("GUE")+GWA->GWA_CTADEB,"GUE_TITULO")
				(cTTRELAT)->GWA_TPDOC	:= cTpDoc
				(cTTRELAT)->GWA_SERIE	:= GWA->GWA_SERIE
				(cTTRELAT)->CLIST    	:= cList         
				(cTTRELAT)->GWA_NRDOC	:= GWA->GWA_NRDOC
				(cTTRELAT)->GWA_CDEMIT	:= GWA->GWA_CDEMIT
				(cTTRELAT)->GWA_DTEMIS	:= GWA->GWA_DTEMIS
				(cTTRELAT)->GWA_CDTRAN	:= GWA->GWA_CDTRAN
				(cTTRELAT)->GWA_ATUCTB	:= If(GWA->GWA_SITCTB=="4",STR0023,STR0024) //"Sim"###"Não"
				(cTTRELAT)->VLMOVCRE	:= 0
				(cTTRELAT)->VLMOVDEB	:= GWA->GWA_VLMOV
			MsUnLock(cTTRELAT)			
       	EndIf
    EndIf
	dbSelectArea("GWA")
	dbSkip()
EndDo  

Return lRet

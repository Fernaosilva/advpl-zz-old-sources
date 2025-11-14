#INCLUDE "GFER091.ch"

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFER091
Relatorio de Demonstrativo Contábil
Generico.

@sample
GFER091()

@author Felipe M.
@since 22/12/09
@version 1.0
--------------------------------------------------------------------------------------------------/*/

Function GFER091()
Local oReport                   //objeto que contem o relatorio
Local aArea := GetArea()
Private dDtMovIni, dDtMovFim, cCtContaIni, cCtContaFim, SitERP, nTotCtD := 0, nTotCC := 0

//Programa precisa ser descontinuado até ser revisado.
Help(,,'HELP',, "Programa descontinuado.", 1, 0)
Return .F.
//----------------------------------------------
// Criacao da tabela temporaria 
//----------------------------------------------
		
aTT   :=  {{"GWA_DTMOV"     ,"D",08,0},;
			{"GUE_CTACTB"   ,"C",20,0},;
			{"GUE_TITULO"   ,"C",50,0},;
			{"GWA_SERIE"    ,"C",05,0},;
			{"GWA_NRDOC"    ,"C",10,0},;
			{"CLIST    "    ,"C",10,0},;
			{"GWA_CDEMIT"   ,"C",TAMSX3("GU3_CDEMIT")[1],0},;
			{"GWA_DTEMIS"   ,"D",08,0},;
			{"GWA_ATUCTB"   ,"C",03,0},;
			{"VLMOVDEB"     ,"N",12,2},;
			{"CCUSTO"       ,"C",20,0}}

cTTRELAT := GFECriaTab({ aTT,{"GUE_CTACTB+DTOS(GWA_DTMOV)","CCUSTO+GUE_CTACTB+DTOS(GWA_DTMOV)"} })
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
Relatorio de Demonstrativo Contábil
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
oReport:= TReport():New("GFER091",STR0002,"GFER091", {|oReport| ReportPrint(oReport)},STR0003)  //"Demonstrativo Contábil"###"Emite Demonstrativo Contábil conforme os parametros informados."
oReport:SetLandscape()   // define se o relatorio saira deitado
oReport:HideParamPage()   // Desabilita a impressao da pagina de parametros.
oReport:SetTotalInLine(.F.)

Pergunte("GFER091",.F.)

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

oSection := TRSection():New(oReport,STR0005,{"GUH"},aOrdem)   //"do Dia"
oSection:SetTotalInLine(.F.)
oSection:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção
TRCell():New(oSection,"GUH->GUH_CCUSTO","GUH","Centro de Custo" ,"@!",20,/*lPixel*/,/*{|| code-block de impressao }*/)   //"Centro de Custo"
TRCell():New(oSection,"GUH->GUH_DESC"  ,"GUH","Descrição" ,"@!",40,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Descrição"

oSection1 := TRSection():New(oReport,STR0005,{"(cTTRELAT)"},aOrdem)   //"do Dia"
oSection1:SetTotalInLine(.F.)
oSection1:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção

TRCell():New(oSection1,"(cTTRELAT)->GUE_CTACTB" ,"(cTTRELAT)",STR0006,"@!",20,/*lPixel*/,/*{|| code-block de impressao }*/)   //"Conta"
TRCell():New(oSection1,"(cTTRELAT)->GWA_DTMOV"  ,"(cTTRELAT)",STR0007,,08,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Data Mov"
TRCell():New(oSection1,"(cTTRELAT)->GUE_TITULO" ,"(cTTRELAT)",STR0008,"@!",50,/*lPixel*/,/*{|| code-block de impressao }*/) //"Titulo"
TRCell():New(oSection1,"(cTTRELAT)->GWA_SERIE"  ,"(cTTRELAT)",STR0009,"@!",05,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Serie"
TRCell():New(oSection1,"(cTTRELAT)->GWA_NRDOC"  ,"(cTTRELAT)",STR0010,"@!",10,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Nr Doc"
TRCell():New(oSection1,"(cTTRELAT)->CLIST"      ,"(cTTRELAT)",STR0011,"@!",10,/*lPixel*/,/*{|| code-block de impressao }*/)   //"Notas Fisc"
TRCell():New(oSection1,"(cTTRELAT)->GWA_CDEMIT" ,"(cTTRELAT)",STR0012,"@!",TamSX3("GWA_CDEMIT")[1],/*lPixel*/,/*{|| code-block de impressao }*/)  //"Emissor"
TRCell():New(oSection1,"(cTTRELAT)->GWA_DTEMIS" ,"(cTTRELAT)",STR0013,,12,/*lPixel*/,/*{|| code-block de impressao }*/) //"Data Emis"
TRCell():New(oSection1,"(cTTRELAT)->GWA_ATUCTB" ,"(cTTRELAT)",STR0014,"@!",03,/*lPixel*/,/*{|| code-block de impressao }*/) //"Atualiz."
TRCell():New(oSection1,"(cTTRELAT)->VLMOVDEB"   ,"(cTTRELAT)",STR0016,"@E 999,999,999.99",14,/*lPixel*/, /*{|| code-block de impressao }*/) //"Valor Debito"

//Detalhado  
If MV_PAR09 == 2
	TRFunction():New(oSection1:Cell("(cTTRELAT)->VLMOVDEB"),"TOTDEB","SUM",,,,,.T.,.T.,,) 
EndIf

/*************************************************************************************************************************************/   

oSection2 := TRSection():New(oReport,,{"(cTTRELAT)"},aOrdem)
oSection2:SetTotalInLine(.F.)
oSection2:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção

TRCell():New(oSection2, "(cTTRELAT)->GUE_CTACTB", "(cTTRELAT)", STR0006, "@!", 20,/*lPixel*/,/*{|| code-block de impressao }*/) //"Conta"
TRCell():New(oSection2, "(cTTRELAT)->GUE_TITULO", "(cTTRELAT)", STR0008, "@!", 50,/*lPixel*/,/*{|| code-block de impressao }*/) //"Titulo"
TRCell():New(oSection2, "(cTTRELAT)->VLMOVDEB"  , "(cTTRELAT)", STR0016, "@E 999,999,999.99", 14, /*lPixel*/, /*{|| code-block de impressao }*/) //"Valor Debito"

If MV_PAR09 == 1
	TRFunction():New(oSection2:Cell("(cTTRELAT)->VLMOVDEB"),"TOTDEB","SUM",,,,,.F.,.T.,,) 
EndIf

/*************************************************************************************************************************************/   

oSection4 := TRSection():New(oReport,STR0018,{""},aOrdem) // //"Total do Dia"
oSection4:SetTotalInLine(.F.)
oSection4:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção        

TRCell():New(oSection4, "nTotCtD", "", STR0020, "@E 999,999,999.99", 14, /*lPixel*/, {|| nTotCtD} ) //"Valor Total Debito  Da Conta"

/*************************************************************************************************************************************/

oSection5 := TRSection():New(oReport,"Total das Contas do Centro de Custo",{""},aOrdem)
oSection5:SetTotalInLine(.F.)
oSection5:SetHeaderSection(.T.)

TRCell():New(oSection5, "nTotCC", "", "Total das Contas do Centro de Custo", "@E 999,999,999.99", 14, /*lPixel*/, {|| nTotCC} )

Return(oReport)

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportPrint
Relatorio de Demonstrativo Contábil
Generico.

@sample
ReportPrint(oReport,cAliasQry)

@author Felipe M.
@since 14/10/09                              
@version 1.0
--------------------------------------------------------------------------------------------------/*/

Static Function ReportPrint(oReport)
Local oSection   := oReport:Section(1)
Local oSection1  := oReport:Section(2)
Local oSection2  := oReport:Section(3)
Local oSection4  := oReport:Section(4) 
Local oSection5  := oReport:Section(5)
Local dData
Local cConta
Local cCentroC := ""
Local lRdp     := .F.

// Alimenta a tabela temporária de acordo com o tipo de impressao (1-Resumido, 2-Detalhado)            
GFER091TT(MV_PAR09 == 2)

oReport:SetMeter((cTTRELAT)->(LastRec()))

//Detalhado  
If MV_PAR09 == 2

	dbSelectArea(cTTRELAT)
	(cTTRELAT)->( dbSetOrder(2) )
	(cTTRELAT)->( dbGoTop() )

	oSection1:Init()
	
	cConta := (cTTRELAT)->GUE_CTACTB
	dData := (cTTRELAT)->GWA_DTMOV
	
	While !oReport:Cancel() .And. !(cTTRELAT)->( Eof() )
    	    
    	lRdp := .T.
    	
    	oReport:IncMeter()
		
		If Empty(cCentroC)
    		
    		oSection:Init()
    		
    		dbSelectArea("GUH")
			GUH->( dbSetOrder(1) )
			If GUH->( dbSeek(xFilial("GUH") + (cTTRELAT)->CCUSTO) )
				oSection:PrintLine()
			EndIf
    	
    		cCentroC := (cTTRELAT)->CCUSTO
   		ElseIf cCentroC != (cTTRELAT)->CCUSTO
   			
   			oSection1:Finish()	
    		
    		oSection4:Init()
			oSection4:PrintLine()
			oSection4:Finish()
			
			oSection:Finish()
			
			oSection5:Init()
			oSection5:PrintLine()
			oSection5:Finish()
			
			oSection:Init()
			
			dbSelectArea("GUH")
			GUH->( dbSetOrder(1) )
			If GUH->( dbSeek(xFilial("GUH") + (cTTRELAT)->CCUSTO) )
				oSection:PrintLine()
			EndIf
   			
   			oSection1:Init()
    		
    		cCentroC := (cTTRELAT)->CCUSTO
    		cConta   := (cTTRELAT)->GUE_CTACTB
    		nTotCtD  := 0
    		nTotCC   := 0
   			
   		ElseIf cConta == (cTTRELAT)->GUE_CTACTB
    		
    		If dData != (cTTRELAT)->GWA_DTMOV
	    		oSection1:Finish()	    			
				
				oSection1:Init()
				dData := (cTTRELAT)->GWA_DTMOV	
    		EndIf
    	
    	ElseIf cConta != (cTTRELAT)->GUE_CTACTB
    	
    		oSection1:Finish()	
    		
    		oSection4:Init()
			oSection4:PrintLine()
			oSection4:Finish() 
    		
    		oSection1:Init()
    		
    		cConta  := (cTTRELAT)->GUE_CTACTB
    		nTotCtD := 0
    		
    	EndIf
    	
    	nTotCtD += (cTTRELAT)->VLMOVDEB
    	nTotCC += (cTTRELAT)->VLMOVDEB
		
    	oSection1:PrintLine()
		
    	dbSelectArea(cTTRELAT)
		(cTTRELAT)->( dbSkip() )
    EndDo

    oSection1:Finish()	
	oSection:Finish() 
	
	If lRdp
	    oSection4:Init()
		oSection4:PrintLine()
		oSection4:Finish()
		
		oSection5:Init()
		oSection5:PrintLine()
		oSection5:Finish()
	EndIf
    
//Resumido    		
ElseIf MV_PAR09 == 1 

	dbSelectArea(cTTRELAT)
	(cTTRELAT)->( dbSetOrder(2) )
	(cTTRELAT)->( dbGoTop() )
	
	oSection:Init()
	oSection2:Init()

 	While !oReport:Cancel() .And. !(cTTRELAT)->( Eof() )
    	
    	lRdp := .T.
    	
    	oReport:IncMeter()
    	
    	If Empty(cCentroC)
    	
    		dbSelectArea("GUH")
			GUH->( dbSetOrder(1) )
			If GUH->( dbSeek(xFilial("GUH") + (cTTRELAT)->CCUSTO) )
				oSection:PrintLine()
			EndIf
    		
    		cCentroC := (cTTRELAT)->CCUSTO
    		    		
   		ElseIf cCentroC != (cTTRELAT)->CCUSTO
   			
   			oSection2:Finish()
   			
   			oSection5:Init()
			oSection5:PrintLine()
			oSection5:Finish()   			
   			
   			oSection:Finish()
   			oSection:Init()
   			
   			dbSelectArea("GUH")
			GUH->( dbSetOrder(1) )
			If GUH->( dbSeek(xFilial("GUH") + (cTTRELAT)->CCUSTO) )
				oSection:PrintLine()
			EndIf			
			    		
    		oSection2:Init()
    		
    		cCentroC := (cTTRELAT)->CCUSTO
    		nTotCC   := 0
    	EndIf
    	
   		nTotCC += (cTTRELAT)->VLMOVDEB
    	
    	oSection2:PrintLine()
    	dbSelectArea(cTTRELAT)
		dbSkip()
    EndDo
    
    oSection2:Finish()            
    oSection:Finish()
    
    If lRdp		
		oSection5:Init()
		oSection5:PrintLine()
		oSection5:Finish()
	EndIf

EndIf
			
Return  

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFER091TT
Alimenta a Tabela Temporaria
Generico

@sample
GFER091TT(.F.)

@author Felipe M., Felipe W.
@since 14/10/09
@version 1.0
--------------------------------------------------------------------------------------------------/*/    

Function GFER091TT(lDetalhado)
Local lRet := .T.
Local cList :=""

dbSelectArea("GWA")
dbSetOrder(1)
dbGoTop() 
While !GWA->(EOF())
	If (GWA->GWA_FILIAL >= MV_PAR01 .AND. GWA->GWA_FILIAL <= MV_PAR02) .AND. GWA->GWA_DTMOV >= MV_PAR03 .And. GWA->GWA_DTMOV <= MV_PAR04 .And. ((GWA->GWA_CTACRE >= MV_PAR05 .And. GWA->GWA_CTACRE <= MV_PAR06) .Or. (GWA->GWA_CTADEB >= MV_PAR05 .And. GWA->GWA_CTADEB <= MV_PAR06))
	       
		If lDetalhado
	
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
		EndIf			
	   	
	 	If MV_PAR10 == 1 .Or. (MV_PAR10 == 2 .And. GWA->GWA_SITCTB == '1')
	       	
	       	If (GWA->GWA_CTADEB >= MV_PAR05 .And. GWA->GWA_CTADEB <= MV_PAR06) .And. GWA->GWA_CCDEB >= MV_PAR07 .And. ;
	       		IIf(Empty(MV_PAR08), .T., GWA->GWA_CCDEB <= MV_PAR08)
	       	
	       		// Se o relatorio for resumido, acumula os valores dos movimentos por conta
				If !lDetalhado
					dbSelectArea(cTTRELAT)
					dbSetOrder(2)
					If dbSeek(GWA->GWA_CCDEB+GWA->GWA_CTADEB)
						RecLock(cTTRELAT,.F.)
						(cTTRELAT)->VLMOVDEB += GWA->GWA_VLMOV
						MsUnLock(cTTRELAT)	
					Else
						RecLock(cTTRELAT,.T.)
						(cTTRELAT)->GUE_CTACTB	:= GWA->GWA_CTADEB
						(cTTRELAT)->GUE_TITULO	:= POSICIONE("GUE",1,XFILIAL("GUE")+GWA->GWA_CTACRE,"GUE_TITULO")
						(cTTRELAT)->VLMOVDEB	:= GWA->GWA_VLMOV
						(cTTRELAT)->CCUSTO	    := GWA->GWA_CCDEB
						MsUnLock(cTTRELAT)			
					EndIf
									     
				Else
					RecLock(cTTRELAT,.T.)
					(cTTRELAT)->GWA_DTMOV  := GWA->GWA_DTMOV 
					(cTTRELAT)->GUE_CTACTB	:= GWA->GWA_CTADEB
					(cTTRELAT)->GUE_TITULO	:= POSICIONE("GUE",1,XFILIAL("GUE")+GWA->GWA_CTADEB,"GUE_TITULO")
					(cTTRELAT)->GWA_SERIE	:= GWA->GWA_SERIE
					(cTTRELAT)->GWA_NRDOC	:= GWA->GWA_NRDOC  
					(cTTRELAT)->CLIST    	:= cList
					(cTTRELAT)->GWA_CDEMIT	:= GWA->GWA_CDEMIT
					(cTTRELAT)->GWA_DTEMIS	:= GWA->GWA_DTEMIS
					(cTTRELAT)->GWA_ATUCTB	:= If(GWA->GWA_SITCTB =="4",STR0021,STR0022) //"Sim"###"Não"
					(cTTRELAT)->VLMOVDEB	:= GWA->GWA_VLMOV
					(cTTRELAT)->CCUSTO	    := GWA->GWA_CCDEB
					MsUnLock(cTTRELAT)			
				EndIf
				RecLock("GWA",.F.) 
					GWA->GWA_DEMONS := "1"
				MsUnLock("GWA")
	       	EndIf  	       	
	 	Endif  	 	     	
    EndIf
    
	GWA->( dbSkip() )
EndDo  

Return lRet

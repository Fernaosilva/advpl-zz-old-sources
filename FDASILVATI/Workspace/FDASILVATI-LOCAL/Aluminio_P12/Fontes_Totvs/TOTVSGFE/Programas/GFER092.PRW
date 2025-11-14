#INCLUDE "GFER092.ch"
/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFER092
Relatorio de Provisões Pendentes
Generico.

@sample
GFER092()

@author Felipe M.
@since 22/12/09
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFER092()
Local oReport                   //objeto que contem o relatorio
Local aArea := GetArea()
Private dDtMovIni, dDtMovFim, cTdTransp, cCodTransp

//Programa precisa ser descontinuado até ser revisado.
Help(,,'HELP',, "Programa descontinuado.", 1, 0)
Return .F.

//----------------------------------------------
// Criacao da tabela temporaria p/ imprimir o relat
//----------------------------------------------
		
aTT   :=  {{"GWF_TRANSP"    ,"C",TAMSX3("GU3_CDEMIT")[1],0},;
			{"GWF_NMTRAN"   ,"C",50,0},;
			{"GWF_NRROM"    ,"C",08,0},;
			{"GWF_NRCALC"   ,"C",08,0},;
			{"GWF_TPCALC"   ,"C",20,0},;
			{"GWI_VLFRET"   ,"C",10,0},;
			{"GWA_DTMOV"    ,"D",08,0},;
			{"GWJ_NRPF"     ,"C",08,0},;
			{"GWJ_SIT"      ,"C",20,0},;
			{"GW6_NRFAT"    ,"C",03,0},;
			{"GW6_DTFIN"    ,"D",08,0},;
			{"GW3_NRDF"     ,"C",16,0},;
			{"GW3_DTEMIS"   ,"D",08,0},;
			{"GW3_DTFIS"    ,"D",08,0},;
			{"VLTOGFE"     ,"N",12,0}}
			                                  
/*
cTTARQ := CriaTrab(aTT)
cTTRELAT := GetNextAlias()
dbUseArea(.T.,,cTTARQ,(cTTRELAT),.F.)
cTTIndex := Left(cTTARQ,7)+"A"

IndRegua(cTTRELAT,cTTIndex,"GWF_TRANSP",,,STR0001) //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cTTIndex + OrdBagExt())
*/
cTTRELAT := GFECriaTab({aTT,{"GWF_TRANSP"}})
//----------------------------------------------
// Criacao da tabela temporaria dos mov que não posssuem estorno
//----------------------------------------------

	
aTT1   :=  {{"GWA_TPDOC"  ,"C",01,0},;
			{"GWA_CDESP"  ,"C",05,0},;
			{"GWA_CDEMIT" ,"C",TAMSX3("GU3_CDEMIT")[1],0},;
			{"GWA_SERIE"  ,"C",05,0},;
			{"GWA_NRDOC"  ,"C",10,0},;
			{"GWA_DTEMIS" ,"D",08,0},;
			{"GWA_CDTRAN" ,"C",10,0},;
			{"GWA_SEQ"    ,"C",TAMSX3("GWA_SEQ")[1],0},;  
			{"lSIT"       ,"C",01,0}}
			                                  
/*
cTTARQ1 := CriaTrab(aTT1)
cTTRELAT1 := GetNextAlias()
dbUseArea(.T.,,cTTARQ1,(cTTRELAT1),.F.)
cTTIndex1 := Left(cTTARQ1,7)+"A"

IndRegua(cTTRELAT1,cTTIndex1,"GWA_NRDOC",,,STR0001) //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cTTIndex1 + OrdBagExt())
*/  
cTTRELAT1 := GFECriaTab({aTT1,{"GWA_NRDOC"}})
//----------------------------------------------  

If FindFunction("TRepInUse") .And. TRepInUse() // teste padrão 
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
EndIf     

//----------------------------------------------
GFEDelTab(cTTRELAT) 
GFEDelTab(cTTRELAT1) 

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
oReport:= TReport():New("GFER092",STR0002,"GFER092", {|oReport| ReportPrint(oReport)},STR0003)  //"Provisões Pendentes"###"Emite Provisões Pendentes conforme os parametros informados."
oReport:SetLandscape()   // define se o relatorio saira deitado
oReport:HideParamPage()   // Desabilita a impressao da pagina de parametros.
oReport:SetTotalInLine(.F.)
Pergunte("GFER092",.F.)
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

/*--------------------------------------------------------------------------------------------------*/  

Aadd( aOrdem, STR0004 ) // "Sequência" //"Codigo"

oSection1 := TRSection():New(oReport,STR0005,{""},aOrdem)  //"Parâmetros"
oSection1:SetLineStyle() //Define a impressao da secao em linha
oSection1:SetTotalInLine(.F.)
TRCell():New(oSection1,"dDtMovIni"   ,""   ,STR0006   ,"@!", 8,/*lPixel*/, {||dDtMovIni} ) //"Da Data Movimento"
TRCell():New(oSection1,"dDtMovFim"   ,""   ,STR0007  ,"@!", 8,/*lPixel*/, {||dDtMovFim} ) //"Até Data Movimento"
TRCell():New(oSection1,"cTdTransp"   ,""   ,STR0008   ,"@!",20,/*lPixel*/, {||cTdTransp} ) //"Todos Transport.?"
TRCell():New(oSection1,"cCodTransp"  ,""   ,STR0009,"@!",20,/*lPixel*/, {||cCodTransp}) //"Codigo Transportador"

/*--------------------------------------------------------------------------------------------------*/

oSection2 := TRSection():New(oReport,STR0002,{"(cTTRELAT)"},aOrdem)   //"Provisões Pendentes"
oSection2:SetTotalInLine(.F.)
oSection2:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção

TRCell():New(oSection2,"(cTTRELAT)->GWF_TRANSP" ,"(cTTRELAT)",STR0010        ,"@!",TamSX3("GWF_TRANSP")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Transp"
TRCell():New(oSection2,"(cTTRELAT)->GWF_NMTRAN" ,"(cTTRELAT)",STR0011   ,"@!",20,/*lPixel*/,/*{|| code-block de impressao }*/) //"Nome Transp"
TRCell():New(oSection2,"(cTTRELAT)->GWF_NRROM " ,"(cTTRELAT)",STR0012        ,"@!",08,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Nr Rom"
TRCell():New(oSection2,"(cTTRELAT)->GWF_NRCALC" ,"(cTTRELAT)",STR0013       ,"@!",08,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Nr Cálc"
TRCell():New(oSection2,"(cTTRELAT)->GWF_TPCALC" ,"(cTTRELAT)",STR0014       ,"@!",12,/*lPixel*/,/*{|| code-block de impressao }*/)   //"Tp Cálc"
TRCell():New(oSection2,"(cTTRELAT)->GWA_DTMOV"  ,"(cTTRELAT)",STR0015      ,    ,11,/*lPixel*/,/*{|| code-block de impressao }*/) //"Dt Movto"
TRCell():New(oSection2,"(cTTRELAT)->GWJ_NRPF"   ,"(cTTRELAT)",STR0016         ,"@!",08,/*lPixel*/,/*{|| code-block de impressao }*/) //"Nr PF"
TRCell():New(oSection2,"(cTTRELAT)->GWJ_SIT"    ,"(cTTRELAT)",STR0017           ,"@!",12,/*lPixel*/,/*{|| code-block de impressao }*/) //"Sit"
TRCell():New(oSection2,"(cTTRELAT)->GW6_NRFAT"  ,"(cTTRELAT)",STR0018        ,"@!",03,/*lPixel*/,/*{|| code-block de impressao }*/) //"Nr Fat"
TRCell():New(oSection2,"(cTTRELAT)->GW6_DTFIN"  ,"(cTTRELAT)",STR0019    ,    ,11,/*lPixel*/,/*{|| code-block de impressao }*/) //"Dt Env Fin"
TRCell():New(oSection2,"(cTTRELAT)->GW3_NRDF"   ,"(cTTRELAT)",STR0020        ,"@!",16,/*lPixel*/,/*{|| code-block de impressao }*/) //"Nr Doc"
TRCell():New(oSection2,"(cTTRELAT)->GW3_DTEMIS" ,"(cTTRELAT)",STR0021       ,    ,11,/*lPixel*/,/*{|| code-block de impressao }*/) //"Dt Emis"
TRCell():New(oSection2,"(cTTRELAT)->GW3_DTFIS"  ,"(cTTRELAT)",STR0022       ,    ,11,/*lPixel*/,/*{|| code-block de impressao }*/) //"Dt Fisc"
TRCell():New(oSection2,"(cTTRELAT)->VLTOGFE"   ,"(cTTRELAT)",STR0023     ,"@E 999,999,999.99",12,/*lPixel*/, /*{|| code-block de impressao }*/) //"Vl de Frt"

TRFunction():New(oSection2:Cell("(cTTRELAT)->VLTOGFE"),"TOTDEB","SUM",,,,,.T.,.F.,,)  

/*--------------------------------------------------------------------------------------------------*/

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
Local oSection1  := oReport:Section(1)
Local oSection2  := oReport:Section(2)

GFER092TT()

dDtMovIni   := MV_PAR03
dDtMovFim   := MV_PAR04
cCodTransp  := MV_PAR06 

If MV_PAR05 == 1
	cTdTransp := STR0024 //"Sim"
ElseIf MV_PAR05 == 2
	cTdTransp := STR0025 //"Não"
EndIf         

oSection1:Init()
oSection1:PrintLine()
oSection1:Finish() 

dbSelectArea(cTTRELAT)
dbSetOrder(1)
dbGoTop() 
oReport:SetMeter((cTTRELAT)->(LastRec())) 

oSection2:Init()
While !oReport:Cancel() .And. !(cTTRELAT)->(EOF())       
	
	oReport:IncMeter()
	oSection2:PrintLine()
	
	dbSkip()
EndDo
oSection2:Finish()

Return  

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFER092TT
Alimenta a Tabela Temporaria
Generico

@sample
GFER092TT()

@author Felipe M.
@since 14/10/09
@version 1.0
--------------------------------------------------------------------------------------------------/*/    
Function GFER092TT()
Local lRet := .T.
Local nTotValFrt := 0 
Local cSit := "" ,	cGWJ_NRPF := "" 
Local GWF_TRANSP,GWF_NRROM,GWF_NRCALC,GWF_TPCALC,GWA_DTMOV,GW6_NRFAT,GW6_DTFIN,GW3_NRDF,GW3_DTEMIS,GW3_DTFIS  
  
dbSelectArea("GWA")
dbSetOrder(1)
dbGoTop() 
While !GWA->(EOF())
	If MV_PAR03 <= GWA->GWA_DTMOV .AND. MV_PAR04 >= GWA->GWA_DTMOV .AND. (ALLTRIM(GWA->GWA_CDTRAN) >= '300' .AND. ALLTRIM(GWA->GWA_CDTRAN) <= '303') .And. GWA->GWA_SITCTB == "4" .AND. (GWA->GWA_FILIAL >= MV_PAR01 .AND. GWA->GWA_FILIAL <= MV_PAR02) 
	    RecLock(cTTRELAT1,.T.)
			(cTTRELAT1)->GWA_TPDOC  := GWA->GWA_TPDOC                             
			(cTTRELAT1)->GWA_CDESP  := GWA->GWA_CDESP                             
			(cTTRELAT1)->GWA_CDEMIT := GWA->GWA_CDEMIT                             
			(cTTRELAT1)->GWA_SERIE  := GWA->GWA_SERIE                             
			(cTTRELAT1)->GWA_NRDOC  := GWA->GWA_NRDOC                             
			(cTTRELAT1)->GWA_DTEMIS := GWA->GWA_DTEMIS                             
			(cTTRELAT1)->GWA_CDTRAN := GWA->GWA_CDTRAN                             
			(cTTRELAT1)->GWA_SEQ    := GWA->GWA_SEQ                             
			(cTTRELAT1)->lSIT       := "1"                             
       MsUnLock(cTTRELAT1)
	EndIf		
	dbSelectArea("GWA")
	dbSkip()
EndDo                                  

dbSelectArea(cTTRELAT1)
dbSetOrder(1)
dbGoTop()
While !(cTTRELAT1)->(EOF())     
	dbSelectArea("GWA")
	dbSetOrder(1)
	dbGoTop() 
	While !GWA->(EOF())
		If (cTTRELAT1)->GWA_NRDOC == GWA->GWA_NRDOC .AND. (ALLTRIM(GWA->GWA_CDTRAN) >= '305' .AND. ALLTRIM(GWA->GWA_CDTRAN) <= '308')    
	  		RecLock(cTTRELAT1,.F.)
				(cTTRELAT1)->lSIT := "2"                             
       		MsUnLock(cTTRELAT1)
	    EndIf
	    dbSelectArea("GWA")
		dbSkip()
	EndDo
	dbSelectArea(cTTRELAT1)
	dbSkip()
EndDo                                  

dbSelectArea(cTTRELAT1)
dbSetOrder(1)
dbGoTop()
While !(cTTRELAT1)->(EOF())     
    dbSelectArea("GWA")
	dbSetOrder(1)
	dbGoTop() 
	While !GWA->(EOF())
		If (cTTRELAT1)->GWA_TPDOC+(cTTRELAT1)->GWA_CDESP+(cTTRELAT1)->GWA_CDEMIT+(cTTRELAT1)->GWA_SERIE+(cTTRELAT1)->GWA_NRDOC+DtoS((cTTRELAT1)->GWA_DTEMIS)+(cTTRELAT1)->GWA_CDTRAN ==; 
	        GWA->GWA_TPDOC+         GWA->GWA_CDESP+        GWA->GWA_CDEMIT+        GWA->GWA_SERIE+        GWA->GWA_NRDOC+       DtoS(GWA->GWA_DTEMIS)         +        GWA->GWA_CDTRAN   
			
			GWA_DTMOV  := GWA->GWA_DTMOV
			
			dbSelectArea("GWF")
			dbSetOrder(1)
			dbGoTop()
			dbSeek(xFilial("GWF") + GWA->GWA_NRDOC)
			While !GWF->(EOF())  	
			    If GWA->GWA_TPDOC == '1' .AND. ALLTRIM(GWA->GWA_NRDOC) + ALLTRIM(GWA->GWA_CDEMIT) == ALLTRIM(GWF->GWF_NRCALC) + ALLTRIM(GWF->GWF_TRANSP) .AND. (GWF->GWF_TRANSP == MV_PAR06 .OR. MV_PAR05 == 1)
			    	
    				GWF_TRANSP   := GWF->GWF_TRANSP              
					GWF_NRROM    := GWF->GWF_NRROM            
					GWF_NRCALC   := GWF->GWF_NRCALC             
				    GWF_TPCALC   := SubStr(StrTokArr(Posicione("SX3",2,"GWF_TPCALC","X3_CBOX"),';')[Val(GWF->GWF_TPCALC)],3,12)  
			    	
				    dbSelectArea("GWI")
					dbSetOrder(1)
					dbGoTop() 
					dbSeek(xFilial("GWI") + GWF->GWF_NRCALC)
				    While !GWI->(EOF())
				    	If ALLTRIM(GWI->GWI_NRCALC) == ALLTRIM(GWF->GWF_NRCALC)
				        	If GWI->GWI_TOTFRE == "1"
					        	nTotValFrt := nTotValFrt + GWI->GWI_VLFRET 
				            EndIf
				        EndIf
				    	dbSelectArea("GWI")
						dbSkip()
				    EndDo 
					
					dbSelectArea("GWJ")
					dbSetOrder(1)
					dbGoTop()
					dbSeek(xFilial("GWJ") + GWF->GWF_NRPREF)
				    While !GWJ->(EOF())
						If ALLTRIM(GWF->GWF_NRPREF) ==  ALLTRIM(GWJ->GWJ_NRPF)
						   
							cGWJ_NRPF := GWJ->GWJ_NRPF 
							
							If GWJ->GWJ_SIT == '1'
								cSit := STR0026 //"Pendente"
							ElseIf GWJ->GWJ_SIT == '2'
								cSit := STR0027 //"Enviada"
							ElseIf GWJ->GWJ_SIT == '3'
								cSit := STR0028 //"Confirmada"
							ElseIf GWJ->GWJ_SIT == '4'
								cSit := STR0029 //"Cancelada"
							EndIf 
						EndIf
						dbSelectArea("GWJ")
						dbSkip()
					EndDo 
					
					dbSelectArea("GWH")
					dbSetOrder(1)
					dbGoTop()
					While !Eof()
				    	If ALLTRIM(GWF->GWF_NRCALC) == ;
					       ALLTRIM(GWH->GWH_NRCALC)                                                                                          
							dbSelectArea("GW1")
							dbSetOrder(1)
							dbGoTop()
							While !Eof()
								If ALLTRIM(GWH->GWH_CDTPDC) + ALLTRIM(GWH->GWH_EMISDC) + ALLTRIM(GWH->GWH_SERDC) + ALLTRIM(GWH->GWH_NRDC) == ;
								   ALLTRIM(GW1->GW1_CDTPDC) + ALLTRIM(GW1->GW1_EMISDC) + ALLTRIM(GW1->GW1_SERDC) + ALLTRIM(GW1->GW1_NRDC)
									dbSelectArea("GW4")
									dbSetOrder(1)
									dbGoTop()
									While !Eof()
										If ALLTRIM(GW1->GW1_CDTPDC) + ALLTRIM(GW1->GW1_EMISDC) + ALLTRIM(GW1->GW1_SERDC) + ALLTRIM(GW1->GW1_NRDC) == ;
						   	               ALLTRIM(GW4->GW4_TPDC)   + ALLTRIM(GW4->GW4_EMISDC) + ALLTRIM(GW4->GW4_SERDC) + ALLTRIM(GW4->GW4_NRDC) 
			                    			dbSelectArea("GW3")
											dbSetOrder(1)
											dbGoTop()
											While !Eof()
												If ALLTRIM(GW4->GW4_FILIAL) + ALLTRIM(GW4->GW4_CDESP) + ALLTRIM(GW4->GW4_EMISDF) + ALLTRIM(GW4->GW4_SERDF) + ALLTRIM(GW4->GW4_NRDF) + ALLTRIM(DtoS(GW4->GW4_DTEMIS)) == ;
												   ALLTRIM(GW3->GW3_FILIAL) + ALLTRIM(GW3->GW3_CDESP) + ALLTRIM(GW3->GW3_EMISDF) + ALLTRIM(GW3->GW3_SERDF) + ALLTRIM(GW3->GW3_NRDF) + ALLTRIM(DtoS(GW3->GW3_DTEMIS))
										        	
										        	GW3_NRDF     := GW3->GW3_NRDF           
													GW3_DTEMIS   := GW3->GW3_DTEMIS         
													GW3_DTFIS    := GW3->GW3_DTFIS
										        	
										        	dbSelectArea("GW6")
													dbSetOrder(01)
													dbGoTop()
													While !Eof()  
													 	If ALLTRIM(GW3->GW3_FILFAT) + ALLTRIM(GW3->GW3_EMIFAT) + ALLTRIM(GW3->GW3_SERFAT) + ALLTRIM(GW3->GW3_NRFAT) + ALLTRIM(DtoS(GW3->GW3_DTEMFA)) == ;
														   ALLTRIM(GW6->GW6_FILIAL) + ALLTRIM(GW6->GW6_EMIFAT) + ALLTRIM(GW6->GW6_SERFAT) + ALLTRIM(GW6->GW6_NRFAT) + ALLTRIM(DtoS(GW6->GW6_DTEMIS))	 
												        	
												        	GW6_NRFAT := GW6->GW6_NRFAT           
															GW6_DTFIN := GW6->GW6_DTFIN
												        	
												        EndIf
											        	dbSelectArea("GW6")
													    dbSkip()
													EndDo 
										        EndIf 
												dbSelectArea("GW3")
												dbSkip()
											EndDo							
										EndIf
										dbSelectArea("GW4")
										dbSkip()
				                    EndDo
				                EndIf
								dbSelectArea("GW1")
								dbSkip()
				            EndDo
				        EndIf
						dbSelectArea("GWH")
			    		dbSkip()
				    EndDo
				    
				EndIf
				dbSelectArea("GWF")
				dbSkip()
			EndDo   	     	
		    
	    EndIf
		dbSelectArea("GWA")
		dbSkip()
	EndDo
		RecLock(cTTRELAT,.T.)
			(cTTRELAT)->GWF_TRANSP   := GWF_TRANSP              
			(cTTRELAT)->GWF_NMTRAN   := POSICIONE("GU3",1,XFILIAL("GU3")+GWF_TRANSP,"GU3_NMEMIT")            
			(cTTRELAT)->GWF_NRROM    := GWF_NRROM            
			(cTTRELAT)->GWF_NRCALC   := GWF_NRCALC             
			(cTTRELAT)->GWF_TPCALC   := GWF_TPCALC            
			(cTTRELAT)->GWA_DTMOV    := GWA_DTMOV                 
			(cTTRELAT)->GWJ_NRPF     := cGWJ_NRPF          
			(cTTRELAT)->GWJ_SIT      := cSit         
			(cTTRELAT)->GW6_NRFAT    := GW6_NRFAT           
			(cTTRELAT)->GW6_DTFIN    := GW6_DTFIN          
			(cTTRELAT)->GW3_NRDF     := GW3_NRDF           
			(cTTRELAT)->GW3_DTEMIS   := GW3_DTEMIS         
			(cTTRELAT)->GW3_DTFIS    := GW3_DTFIS
			(cTTRELAT)->VLTOGFE     := nTotValFrt   
		MsUnLock(cTTRELAT)			
	dbSelectArea(cTTRELAT1)
	dbSkip()
EndDo                                  

Return lRet
           


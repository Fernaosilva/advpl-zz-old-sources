/*/ -------------------------------------------------------------------------------------------------- 
{Protheus.doc} GFER060
Relatorio de Freight LeadTime Fact
Generico.

@sample 
GFER040()

@author Felipe M.
@since 21/12/11
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFER060()

Local oReport                   //objeto que contem o relatorio
Local aArea := GetArea()

cAliasPr := GFEBITtPr()
Pergunte("GFER060",.F.)
If FindFunction("TRepInUse") .And. TRepInUse() // teste padrão 
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
EndIf 

GFEDelTab(cAliasPr)  
 
RestArea( aArea )

Return     

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportDef
Relatorio de Freight LeadTime Fact
Generico.

@sample
ReportDef()

@author Felipe M.
@since 21/12/11
@version 1.0
--------------------------------------------------------------------------------------------------/*/     

Static Function ReportDef()
Local oReport, oSection1
Local aOrdem    := {}
Local oCell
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
oReport:= TReport():New("GFER060","Freight LeadTime Fact","GFER060", {|oReport| ReportPrint(oReport)},"BI - Freight LeadTime Fact.")  
oReport:SetLandscape()   // define se o relatorio saira deitado
oReport:HideParamPage()   // Desabilita a impressao da pagina de parametros.
oReport:SetTotalInLine(.F.)
oReport:nFontBody	:= 10 // Define o tamanho da fonte.
oReport:nLineHeight	:= 50 // Define a altura da linha.    
oReport:NDEVICE := 4    

Aadd( aOrdem, "Freight LeadTime Fact" ) // "Sequência" //"Codigo"

oSection1 := TRSection():New(oReport,"Freight LeadTime Fact",{"(cAliasPr)"},aOrdem)
//oSection1:SetLineStyle() //Define a impressao da secao em linha
//oSection1:SetTotalInLine(.F.) 

oCell := TRCell():New(oSection1,"(cAliasPr)->FILIAL"	  ,"(cAliasPr)","Empresa" 	  			,"@!",02,/*lPixel*/,{||If( "_" $ (cAliasPr)->FILIAL 	,"",(cAliasPr)->FILIAL  ) } )
oCell:Disable()
		 TRCell():New(oSection1,"(cAliasPr)->GW1_FILIAL"  ,"(cAliasPr)","Filial"   				,"@!",02,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_FILIAL ,"",(cAliasPr)->GW1_FILIAL )} )
		 TRCell():New(oSection1,"(cAliasPr)->GW1_SERDC"   ,"(cAliasPr)","Serie" 				,"@!",05,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_SERDC 	,"",(cAliasPr)->GW1_SERDC )})     
		 TRCell():New(oSection1,"(cAliasPr)->GW1_NRDC"    ,"(cAliasPr)","Nr Docto"				,"@!",16,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_NRDC 	,"",(cAliasPr)->GW1_NRDC )})     
		 TRCell():New(oSection1,"(cAliasPr)->GW1_CDTPDC"  ,"(cAliasPr)","Tp Doc" 				,"@!",05,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_CDTPDC ,"",(cAliasPr)->GW1_CDTPDC )})     
oCell := TRCell():New(oSection1,"(cAliasPr)->GV5_DSTPDC"  ,"(cAliasPr)","Des Tipo Doc" 			,"@!",50,/*lPixel*/,{||If( "_" $ (cAliasPr)->GV5_DSTPDC ,"",(cAliasPr)->GV5_DSTPDC )})     
oCell:Disable()
		 TRCell():New(oSection1,"(cAliasPr)->GW1_CDREM"   ,"(cAliasPr)","Cod Rem"     			,"@!",14,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_CDREM 	,"",(cAliasPr)->GW1_CDREM )})     
		 TRCell():New(oSection1,"(cAliasPr)->GW1_NMREM"   ,"(cAliasPr)","Nome Remetente"		,"@!",50,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_NMREM 	,"",(cAliasPr)->GW1_NMREM )})     
		 TRCell():New(oSection1,"(cAliasPr)->GW_CIDREM"	  ,"(cAliasPr)","Nr Cid Origem"			,"@!",07,/*lPixel*/,/*{||}*/)
		 TRCell():New(oSection1,"(cAliasPr)->GW_DSCIREM"  ,"(cAliasPr)","Cidade Origem"   	    ,"@!",50,/*lPixel*/,/*{||}*/)
		 TRCell():New(oSection1,"(cAliasPr)->GW_CDUFRE"	  ,"(cAliasPr)","UF"					,"@!",02,/*lPixel*/,/*{||}*/)    
		 TRCell():New(oSection1,"(cAliasPr)->GW1_CDDEST"  ,"(cAliasPr)","Cod Dest"     			,"@!",14,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_CDDEST ,"",(cAliasPr)->GW1_CDDEST )})     
		 TRCell():New(oSection1,"(cAliasPr)->GW1_NMDEST"  ,"(cAliasPr)","Nm Dest"     			,"@!",50,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_NMDEST ,"",(cAliasPr)->GW1_NMDEST )})     
oCell := TRCell():New(oSection1,"(cAliasPr)->GW_NRCIDD"	  ,"(cAliasPr)","Nr Cid Dest" 			,"@!",07,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW_NRCIDD 	,"",(cAliasPr)->GW_NRCIDD )})
oCell:Disable()
         TRCell():New(oSection1,"(cAliasPr)->GW_NMCIDD"   ,"(cAliasPr)","Cidade Destino"		,"@!",20,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW_NMCIDD 	,"",(cAliasPr)->GW_NMCIDD )})
		 TRCell():New(oSection1,"(cAliasPr)->GWU_UFD"     ,"(cAliasPr)","UF" 		   			,"@!",02,/*lPixel*/,{||If( "_" $ (cAliasPr)->GWU_UFD 	,"",(cAliasPr)->GWU_UFD )})
oCell := TRCell():New(oSection1,"(cAliasPr)->GW_PAIS"     ,"(cAliasPr)","Cod Pais" 	   			,"@!",03,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW_PAIS 	,"",(cAliasPr)->GW_PAIS )})
oCell:Disable()
		 TRCell():New(oSection1,"(cAliasPr)->GW1_TPFRET"  ,"(cAliasPr)","Tipo Frete"			,"@!",08,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_TPFRET ,"",(cAliasPr)->GW1_TPFRET )})     
		 TRCell():New(oSection1,"(cAliasPr)->GWN_CDTRP"	  ,"(cAliasPr)","Transp Romaneio"       ,"@!",14,/*lPixel*/,/*{||}*/)
		 TRCell():New(oSection1,"(cAliasPr)->GWN_DSTRP"   ,"(cAliasPr)","Nome Transportador"	,"@!",50,/*lPixel*/,/*{||}*/)
		 TRCell():New(oSection1,"(cAliasPr)->GW_REDESP"   ,"(cAliasPr)","Redp?"				    ,"@!",03,/*lPixel*/,{||If( (cAliasPr)->GW_REDESP==1 	,"Sim","Não") })     
		 TRCell():New(oSection1,"(cAliasPr)->GW1_DTEMIS"  ,"(cAliasPr)","Emissão" 		    	,""  ,10,/*lPixel*/,{||If((cAliasPr)->GW1_DTEMIS == CtoD("01/01/1800") ,CtoD("  /  /    "),(cAliasPr)->GW1_DTEMIS )})     
	     TRCell():New(oSection1,"(cAliasPr)->GW1_DTPSAI"  ,"(cAliasPr)","Dt Prev Saida" 		,"@!",10,/*lPixel*/,{||If((cAliasPr)->GW1_DTPSAI == CtoD("01/01/1800") ,CtoD("  /  /    "),(cAliasPr)->GW1_DTPSAI )})     
oCell := TRCell():New(oSection1,"(cAliasPr)->GW1_HRPSAI"  ,"(cAliasPr)","Hr Prev Saida" 		,"@!",05,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_HRPSAI ,"",(cAliasPr)->GW1_HRPSAI )})     
oCell:Disable()
		 TRCell():New(oSection1,"(cAliasPr)->GW1_DTSAI"   ,"(cAliasPr)","Dt Saida" 	   			,    ,10,/*lPixel*/,{||If((cAliasPr)->GW1_DTSAI == CtoD("01/01/1800") ,CtoD("  /  /    "),(cAliasPr)->GW1_DTSAI )})     
oCell := TRCell():New(oSection1,"(cAliasPr)->GW1_HRSAI"   ,"(cAliasPr)","Hr Saida" 				,"@!",05,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_HRSAI 	,"",(cAliasPr)->GW1_HRSAI )})     
oCell:Disable()
		 TRCell():New(oSection1,"(cAliasPr)->GW1_DTPENT"  ,"(cAliasPr)","Dt Prev Entr" 			,  ,10,/*lPixel*/,{||If((cAliasPr)->GW1_DTPENT == CtoD("01/01/1800") ,CtoD("  /  /    "),(cAliasPr)->GW1_DTPENT )})     
oCell := TRCell():New(oSection1,"(cAliasPr)->GW1_HRPENT"  ,"(cAliasPr)","Hr Prev Entr"			,"@!",05,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_HRPENT ,"",(cAliasPr)->GW1_HRPENT )})     
oCell:Disable()
		 TRCell():New(oSection1,"(cAliasPr)->GWU_DTENT"   ,"(cAliasPr)","Dt Entr" 				,   ,10,/*lPixel*/,{||If((cAliasPr)->GWU_DTENT == CtoD("01/01/1800") ,CtoD("  /  /    "),(cAliasPr)->GWU_DTENT )})     
oCell := TRCell():New(oSection1,"(cAliasPr)->GWU_HRENT"   ,"(cAliasPr)","Hr Entr" 				,"@!",05,/*lPixel*/,{||If( "_" $ (cAliasPr)->GWU_HRENT 	,"",(cAliasPr)->GWU_HRENT )})     
oCell:Disable()
oCell := TRCell():New(oSection1,"(cAliasPr)->GW1_DTIMPL"  ,"(cAliasPr)","Dt Impl" 				,   ,10,/*lPixel*/,{||If((cAliasPr)->GW1_DTIMPL == CtoD("01/01/1800") ,CtoD("  /  /    "),(cAliasPr)->GW1_DTIMPL )})     
oCell:Disable()
oCell := TRCell():New(oSection1,"(cAliasPr)->GW1_HRIMPL"  ,"(cAliasPr)","Hr Impl" 				,"@!",05,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_HRIMPL ,"",(cAliasPr)->GW1_HRIMPL )})     
oCell:Disable()
		 TRCell():New(oSection1,"(cAliasPr)->PREVEXP"	  ,"(cAliasPr)","Prev Exp"	  			,"999",03,/*lPixel*/,/*{||}*/)	//Prev Exp
		 TRCell():New(oSection1,"(cAliasPr)->TEMPOEFIC"   ,"(cAliasPr)","Real Exp"	  			,"999",03,/*lPixel*/,/*{||}*/)   
		 TRCell():New(oSection1,"(cAliasPr)->TEMPOPRSAI"  ,"(cAliasPr)","Atr Exp"	 			,"999",03,/*lPixel*/,/*{||}*/)     
         TRCell():New(oSection1,"(cAliasPr)->TEMPOPREV"   ,"(cAliasPr)","Prev Ent"				,"999",03,/*lPixel*/,/*{||}*/)     
	     TRCell():New(oSection1,"(cAliasPr)->TEMPOREAL"   ,"(cAliasPr)","Real Ent" 				,"999",03,/*lPixel*/,/*{||}*/)     
		 TRCell():New(oSection1,"(cAliasPr)->TEMPO"    	  ,"(cAliasPr)","Atr Ent" 				,"999",03,/*lPixel*/,/*{||}*/)         
		 TRCell():New(oSection1,"(cAliasPr)->PREVTOT"	  ,"(cAliasPr)","Prev Tot"	  			,"999",03,/*lPixel*/,/*{||}*/)	//Prev Tot
		 TRCell():New(oSection1,"(cAliasPr)->REALTOT"	  ,"(cAliasPr)","Real Tot"	  			,"999",03,/*lPixel*/,/*{||}*/)	//Real Tot
		 TRCell():New(oSection1,"(cAliasPr)->ATRTOT"	  ,"(cAliasPr)","Atr Tot"	  			,"999",03,/*lPixel*/,/*{||}*/)	//Atr Tot
		 TRCell():New(oSection1,"(cAliasPr)->GWN_CDTPVC"  ,"(cAliasPr)","Cod Tp Veic" 			,"@!",10,/*lPixel*/,{||If( "_" $ (cAliasPr)->GWN_CDTPVC ,"",(cAliasPr)->GWN_CDTPVC )})     
oCell := TRCell():New(oSection1,"(cAliasPr)->GV3_DSTPVC"  ,"(cAliasPr)","Des Tp Veic" 			,"@!",50,/*lPixel*/,{||If( "_" $ (cAliasPr)->GV3_DSTPVC ,"",(cAliasPr)->GV3_DSTPVC )})     
oCell:Disable()
	     TRCell():New(oSection1,"(cAliasPr)->GW1_REGCOM"  ,"(cAliasPr)","Reg Comer."   			,"@!",12,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_REGCOM ,"",(cAliasPr)->GW1_REGCOM )})
		 TRCell():New(oSection1,"(cAliasPr)->GW1_REPRES"  ,"(cAliasPr)","Repres." 	   			,"@!",20,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_REPRES	,"",(cAliasPr)->GW1_REPRES )})
		 TRCell():New(oSection1,"(cAliasPr)->GW1_NRROM"   ,"(cAliasPr)","Romaneio" 				,"@!",08,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_NRROM 	,"",(cAliasPr)->GW1_NRROM )})     
oCell := TRCell():New(oSection1,"(cAliasPr)->GW1_EMISDC"  ,"(cAliasPr)","Cod Emissor"  			,"@!",14,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW1_EMISDC ,"",(cAliasPr)->GW1_EMISDC )})
oCell:Disable()
oCell := TRCell():New(oSection1,"(cAliasPr)->GW_NMEMI"    ,"(cAliasPr)","Nm Emissor"  			,"@!",50,/*lPixel*/,{||If( "_" $ (cAliasPr)->GW_NMEMI 	,"",(cAliasPr)->GW_NMEMI )})
oCell:Disable()
		 TRCell():New(oSection1,"(cAliasPr)->GWN_CDTPOP"  ,"(cAliasPr)","Tipo Oper" 			,"@!",10,/*lPixel*/,{||If( "_" $ (cAliasPr)->GWN_CDTPOP ,"",(cAliasPr)->GWN_CDTPOP )})     
oCell := TRCell():New(oSection1,"(cAliasPr)->GV4_DSTPOP"  ,"(cAliasPr)","Des Tp Op"			 	,"@!",50,/*lPixel*/,{||If( "_" $ (cAliasPr)->GV4_DSTPOP ,"",(cAliasPr)->GV4_DSTPOP )})  
oCell:Disable()

            
Return(oReport) 
         

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportPrint
Relatorio de Freight LeadTime Fact
Generico.

@sample
ReportPrint(oReport)

@author Felipe M.
@since 14/10/09                              
@version 1.0                                           
--------------------------------------------------------------------------------------------------/*/
Static Function ReportPrint(oReport)
Local aParam    := {,,,}
Local oSection1  := oReport:Section(1)

	aParam[1] := If(Empty(MV_PAR03),CtoD("01/01/1800"),MV_PAR03)
	aParam[2] := If(Empty(MV_PAR04),CtoD("01/01/3000"),MV_PAR04)

	cAliasPr := GFEProcPr(aParam)
	
	dbSelectArea(cAliasPr)
	oReport:SetMeter((cAliasPr)->(LastRec()))
	(cAliasPr)->( dbgotop() )
	//Secção 1
	oSection1:Init()

	While !( (cAliasPr)->(eof()) )
	    oReport:IncMeter() 
	    If ( (cAliasPr)->GW1_FILIAL >= MV_PAR01 .AND. (cAliasPr)->GW1_FILIAL <= MV_PAR02 ) ;
	    .AND. ( (cAliasPr)->GW1_CDTPDC >= MV_PAR05 .AND. (cAliasPr)->GW1_CDTPDC <= MV_PAR06 );
	    .AND. ( (cAliasPr)->GWN_CDTPOP >= MV_PAR07 .AND. (cAliasPr)->GWN_CDTPOP <= MV_PAR08 ) ;
	    .AND. ( (cAliasPr)->GWN_CDTRP  >= MV_PAR10 .AND. (cAliasPr)->GWN_CDTRP  <= MV_PAR11 ) ;
	    .AND. ( (MV_PAR12 == 1 .AND. (cAliasPr)->GW_REDESP == 0 ) .OR. (MV_PAR12 == 2)      ) ;
	    .AND. ( (MV_PAR09 == 1 .AND. (cAliasPr)->GW1_TPFRET $ "1;2") .OR. (MV_PAR09 == 2 .AND. (cAliasPr)->GW1_TPFRET $ "3;4") .OR. (MV_PAR09 == 3) ); 
			
			dbSelectArea("GW1")
			GW1->( dbSetOrder(1) )
			GW1->( dbSeek((cAliasPr)->GW1_FILIAL+(cAliasPr)->GW1_CDTPDC+(cAliasPr)->GW1_EMISDC+(cAliasPr)->GW1_SERDC+(cAliasPr)->GW1_NRDC))
				
			If GW1->GW1_SIT == "5" .Or. GW1->GW1_SIT == "6"
				oSection1:PrintLine()
			EndIf
			
		EndIf
		(cAliasPr)->(dbSkip())
	EndDo
   
	oSection1:Finish() 
	
Return

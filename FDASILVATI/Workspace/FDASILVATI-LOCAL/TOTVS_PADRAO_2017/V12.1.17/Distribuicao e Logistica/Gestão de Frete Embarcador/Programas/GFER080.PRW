/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFERBI01
Relatorio de Freight Expenses Fact
Generico.

@sample
GFER040()

@author Felipe M.
@since 21/12/11
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFER080()

Local oReport                   //objeto que contem o relatorio
Local aArea := GetArea()

Private nFreteCalc := 0 ,nFretPrTon := 0 ,nFretPrVl := 0 ,nFretReal := 0 ,nFreRetTn := 0 ,nFretReVl := 0 ,nPrevReal := 0
Private aCacheGV3 := LoadGV3()
Private aCacheGV5 := LoadGV5()

cAliasDf := GFEBITtDF()

If FindFunction("TRepInUse") .And. TRepInUse() // teste padrão 
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
EndIf 

GFEDelTab(cAliasDf)  

RestArea( aArea )

Return     

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportDef
Relatorio de -------------------------------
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
oReport:= TReport():New("GFER080","Freight Expenses Fact","GFER080", {|oReport| ReportPrint(oReport)},"BI - Freight Expenses Fact.")  
oReport:SetLandscape()   // define se o relatorio saira deitado
oReport:HideParamPage()   // Desabilita a impressao da pagina de parametros.
oReport:SetTotalInLine(.F.)
oReport:nFontBody	:= 10 // Define o tamanho da fonte.
oReport:nLineHeight	:= 50 // Define a altura da linha.    
oReport:NDEVICE := 4     

Pergunte("GFER080",.F.)

Aadd( aOrdem, "Freight Expenses Fact" ) // "Sequência" //"Codigo"

oSection1 := TRSection():New(oReport,"Freight Expenses Fact",{"(cAliasDf)"},aOrdem) 
oSection1:SetLineStyle() //Define a impressao da secao em linha
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,"(cAliasDf)->FILIAL"      ,"(cAliasDf)","Filial"                ,"@!",02,/*lPixel*/,{|| If( "_" $ (cAliasDf)->FILIAL  ,"",(cAliasDf)->FILIAL  ) })
TRCell():New(oSection1,"(cAliasDf)->GW1_NRDC"    ,"(cAliasDf)","Numero Doc"            ,"@!",16,/*lPixel*/,{|| If( "_" $ (cAliasDf)->GW1_NRDC      ,"",(cAliasDf)->GW1_NRDC   ) })
TRCell():New(oSection1,"(cAliasDf)->GW1_SERDC"   ,"(cAliasDf)","Serie"                 ,"@!",05,/*lPixel*/,{|| If( "_" $ (cAliasDf)->GW1_SERDC  ,"",(cAliasDf)->GW1_SERDC  ) })
TRCell():New(oSection1,"(cAliasDf)->ROMANEIO"    ,"(cAliasDf)","Nm Romaneio"           ,"@!",16,/*lPixel*/,{|| If( "_" $ (cAliasDf)->ROMANEIO      ,"",(cAliasDf)->ROMANEIO   ) })
TRCell():New(oSection1,"(cAliasDf)->GW_NMEMI"    ,"(cAliasDf)","Nm Transportador"      ,"@!",50,/*lPixel*/,{|| If( "_" $ (cAliasDf)->GW_NMEMI      ,"",(cAliasDf)->GW_NMEMI   ) })
TRCell():New(oSection1,"(cAliasDf)->GV5_DSTPDC"  ,"(cAliasDf)","Des Tipo de Doc"       ,"@!",20,/*lPixel*/,{|| If( "_" $ (cAliasDf)->GV5_DSTPDC    ,"",(cAliasDf)->GV5_DSTPDC    ) })
TRCell():New(oSection1,"(cAliasDf)->GW1_DTEMIS"  ,"(cAliasDf)","Data de Emissão"		,"@!",12,/*lPixel*/,{|| If( (cAliasDf)->GW1_DTEMIS == CtoD("01/01/1800") ,"", (cAliasDf)->GW1_DTEMIS ) })
TRCell():New(oSection1,"(cAliasDf)->CLASSFRETE"   ,"(cAliasDf)","Class de Frete"			,"@!",04,/*lPixel*/,{|| If( "_" $ (cAliasDf)->CLASSFRETE 	,"",(cAliasDf)->CLASSFRETE 	) })
TRCell():New(oSection1,"(cAliasDf)->GUB_DSCLFR"  ,"(cAliasDf)","Des Class de Frete"		,"@!",20,/*lPixel*/,{|| If( "_" $ (cAliasDf)->GUB_DSCLFR 	,"",(cAliasDf)->GUB_DSCLFR 	) })
TRCell():New(oSection1,"(cAliasDf)->GWN_CDTPOP"  ,"(cAliasDf)","Tipo de Operação"		,"@!",10,/*lPixel*/,{|| If( "_" $ (cAliasDf)->GWN_CDTPOP 	,"",(cAliasDf)->GWN_CDTPOP 	) })
TRCell():New(oSection1,"(cAliasDf)->GV4_DSTPOP"  ,"(cAliasDf)","Des Tipo de Operação"	,"@!",20,/*lPixel*/,{|| If( "_" $ (cAliasDf)->GV4_DSTPOP 	,"",(cAliasDf)->GV4_DSTPOP 	) })
TRCell():New(oSection1,"(cAliasDf)->GV5_SENTID"  ,"(cAliasDf)","Sentido"				,"@!",15,/*lPixel*/,{|| If( "_" $ (cAliasDf)->GV5_SENTID 	,"",(cAliasDf)->GV5_SENTID 	) })
TRCell():New(oSection1,"cTpValor"                ,""          ,"Tipo Valor"           	,"@!",15,/*lPixel*/,{|| cTpValor := GFEFldInfo("GV5_FRCTB",Posicione("GV5",1,xFilial("GV5")+(cAliasDf)->TIPO_DC,"GV5_FRCTB"),2) } )
TRCell():New(oSection1,"(cAliasDf)->GW1_NMREM"   ,"(cAliasDf)","Nome Remetente"			,"@!",50,/*lPixel*/,{|| If( "_" $ (cAliasDf)->GW1_NMREM 	,"",(cAliasDf)->GW1_NMREM 	) })
TRCell():New(oSection1,"cCidRem"                 ,""          ,"Cid.Rem."           	,"@!",50,/*lPixel*/,{|| cCidRem := Posicione("GU7", 1, xFilial("GU7") + posicione("GU3",1,xFilial("GU3")+(cAliasDf)->REMETENTE,"GU3_NRCID"), "GU7_NMCID") } )
TRCell():New(oSection1,"cUfRem"                  ,""          ,"UF.Rem."             	,"@!",02,/*lPixel*/,{|| cUFRem  := Posicione("GU7", 1, xFilial("GU7") + posicione("GU3",1,xFilial("GU3")+(cAliasDf)->REMETENTE,"GU3_NRCID"), "GU7_CDUF")  } )
//TRCell():New(oSection1,"(cAliasDf)->DESTINATA"  ,"(cAliasDf)","Destinatario"			,"@!",14,/*lPixel*/,{|| If( "_" $ (cAliasDf)->DESTINATA 	,"",(cAliasDf)->DESTINATA 	) })
TRCell():New(oSection1,"(cAliasDf)->GW1_NMDEST"  ,"(cAliasDf)","Nome Destinatario"		,"@!",50,/*lPixel*/,{|| If( "_" $ (cAliasDf)->GW1_NMDEST 	,"",(cAliasDf)->GW1_NMDEST 	) })
TRCell():New(oSection1,"cCidDes"                 ,""          ,"Cid.Des."           	,"@!",50,/*lPixel*/,{|| cCidDes := Posicione("GU7", 1, xFilial("GU7") + posicione("GU3",1,xFilial("GU3")+(cAliasDf)->DESTINATA,"GU3_NRCID"), "GU7_NMCID") } )
TRCell():New(oSection1,"cUfDes"                  ,""          ,"UF.Des."             	,"@!",02,/*lPixel*/,{|| cUFDes  := Posicione("GU7", 1, xFilial("GU7") + posicione("GU3",1,xFilial("GU3")+(cAliasDf)->DESTINATA,"GU3_NRCID"), "GU7_CDUF")  } )
TRCell():New(oSection1,"cRegDes"                 ,""          ,"Região Geren. Des."             	,"@!",20,/*lPixel*/,{|| cRegDes := Posicione("GU7", 1, xFilial("GU7") + posicione("GU3",1,xFilial("GU3")+(cAliasDf)->DESTINATA,"GU3_NRCID"), "GU7_REGREL")  } )
TRCell():New(oSection1,"(cAliasDf)->GW1_REPRES"  ,"(cAliasDf)","Repres."                ,"@!",20,/*lPixel*/,{|| If( "_" $ (cAliasDf)->GW1_REPRES 	,"",(cAliasDf)->GW1_REPRES 	) })
TRCell():New(oSection1,"(cAliasDf)->REGIAOCOM"  ,"(cAliasDf)","Região Comercial"		,"@!",12,/*lPixel*/,{|| If( "_" $ (cAliasDf)->REGIAOCOM 	,"",(cAliasDf)->REGIAOCOM 	) })
TRCell():New(oSection1,"(cAliasDf)->GW1_USO"     ,"(cAliasDf)","Uso"					,"@!",15,/*lPixel*/,{|| If( "_" $ (cAliasDf)->GW1_USO 		,"",(cAliasDf)->GW1_USO 	) })
TRCell():New(oSection1,"(cAliasDf)->ITEM"    ,"(cAliasDf)","Item"					,"@!",16,/*lPixel*/,{|| If( "_" $ (cAliasDf)->ITEM 		,"",(cAliasDf)->ITEM 	) })
TRCell():New(oSection1,"cDesItem"                ,""          ,"Descrição"           	,"@!",20,/*lPixel*/,{|| cDesItem := posicione("GW8",1,(cAliasDf)->FILIAL+(cAliasDf)->TIPO_DC+(cAliasDf)->GW1_EMISDC+(cAliasDf)->GW1_SERDC+(cAliasDf)->GW1_NRDC+(cAliasDf)->ITEM,"GW8_DSITEM") } )
TRCell():New(oSection1,"(cAliasDf)->GW8_QTDE"    ,"(cAliasDf)","Quantidade"				,"@E 9,999,999.99999"	,18,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"(cAliasDf)->GW8_VALOR"   ,"(cAliasDf)","Valor"					,"@E 99,999,999.99"		,13,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"(cAliasDf)->GW8_PESOR"   ,"(cAliasDf)","Peso Real"				,"@E 9,999,999.99999"	,18,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"(cAliasDf)->GW8_PESOC"   ,"(cAliasDf)","Peso Cubado"			,"@E 9,999,999.99999"	,18,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"(cAliasDf)->GW8_VOLUME"  ,"(cAliasDf)","Volume"					,"@E 99,999,999.99"		,13,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection1,"nFreteCalc"   			 ,""		  ,"Frete Calculado"		,"@E 999,999.99",12,/*lPixel*/,{||nFreteCalc})
TRCell():New(oSection1,"nFretPrTon"              ,""          ,"Frete Calc/Ton"       	,"@E 999,999.99",12,/*lPixel*/,{||FretPrTon	:=   nFreteCalc /( (cAliasDf)->GW8_PESOR / 1000 )} )
TRCell():New(oSection1,"nFretPrVl"               ,""          ,"% Frete Calc/$"         ,"@E 999,999.99",12,/*lPixel*/,{||FretPrVl 	:= ( nFreteCalc /  (cAliasDf)->GW8_VALOR) * 100  } )
TRCell():New(oSection1,"nFretReal"   			 ,""		  ,"Frete Real"			    ,"@E 999,999.99",12,/*lPixel*/,{||nFretReal})
TRCell():New(oSection1,"nFreRetTn"               ,""          ,"Frete Real/Ton"       	,"@E 999,999.99",12,/*lPixel*/,{||FretReTon	:=   nFretReal /( (cAliasDf)->GW8_PESOR / 1000 )} )
TRCell():New(oSection1,"nFretReVl"               ,""          ,"% Frete Real/$"         ,"@E 999,999.99",12,/*lPixel*/,{||FretReVl 	:= ( nFretReal /  (cAliasDf)->GW8_VALOR) * 100  } )
TRCell():New(oSection1,"nPrevReal"               ,""          ,"% Real/Previsto"       	,"@E 999,999.99",12,/*lPixel*/,{||PrevReal 	:= ( nFretReal /  nFreteCalc) * 100  } )

Return(oReport)

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportPrint
Relatorio de Documentos de Carga
Generico.

@sample
ReportPrint(oReport)

@author Felipe M.
@since 14/10/09
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Static Function ReportPrint(oReport)
Local aParam    := Array(2,2)
Local oSection1 := oReport:Section(1)

	aParam[1][1] := MV_PAR01 //Filial de
	aParam[1][2] := MV_PAR02 //Filial até
	aParam[2][1] := MV_PAR03 //Data de emissão de
	aParam[2][2] := MV_PAR04 //Data de emissão até

	cAliasDf := GFEProcDF(aParam)//Recebe o nome da tabela temporaria

	dbSelectArea(cAliasDf)
	oReport:SetMeter((cAliasDf)->( LastRec() ))
	(cAliasDf)->( dbGoTop() )
	//Secção 1
	oSection1:Init()

	While !(cAliasDf)->( Eof() )

		oReport:IncMeter()
		nFreteCalc := 0
		nFretReal  := 0

		If (cAliasDf)->Re_VlAuto == 0 //Transportador (se for transportador o valor do campo referente a autonomo estará zerado)

			//Se descontar credito for sim
			If MV_PAR05 == 1
				//busca no calculo se Gera credito ICMS e PIS/COFINS
				dbSelectArea("GWH")
				GWH->( dbSetOrder(2) )
				If GWH->( dbSeek((cAliasDf)->FILIAL + (cAliasDf)->TIPO_DC + (cAliasDf)->GW1_EMISDC + IIf("_" $ (cAliasDf)->GW1_SERDC, "     ", (cAliasDf)->GW1_SERDC ) + (cAliasDf)->GW1_NRDC) )

					dbSelectArea("GWF")
					GWF->( dbSetOrder(1) )
					If GWF->( dbSeek(GWH->GWH_FILIAL+GWH->GWH_NRCALC) )

						nFreteCalc := (cAliasDf)->VALORFRETE

						If GWF->GWF_CRDICM == "1"
							nFreteCalc -= (cAliasDf)->VL_ICMS
						EndIf

						If GWF->GWF_CRDPC == "1"
							nFreteCalc -= (cAliasDf)->Pr_TotPisC
						EndIf

					EndIf

				EndIf

				dbSelectArea("GW4")
				GW4->( dbSetOrder(2) )
				If GW4->( dbSeek((cAliasDf)->FILIAL + (cAliasDf)->GW1_EMISDC + IIf("_" $ (cAliasDf)->GW1_SERDC, "     ", (cAliasDf)->GW1_SERDC ) + (cAliasDf)->GW1_NRDC + (cAliasDf)->TIPO_DC) )

					//busca no Doc frete se Gera credito ICMS e PIS/COFINS
					dbSelectArea("GW3")
					GW3->( dbSetOrder(1) )
					If GW3->( dbSeek(GW4->GW4_FILIAL + GW4->GW4_CDESP + GW4->GW4_EMISDF + GW4->GW4_SERDF + GW4->GW4_NRDF + DToS(GW4->GW4_DTEMIS)) )

						nFretReal := (cAliasDf)->Re_TotFrt

						If GW3->GW3_CRDICM == "1"
							nFretReal -= (cAliasDf)->Re_TotICMS
						EndIf

						If GW3->GW3_CRDPC == "1"
							nFretReal -= (cAliasDf)->Re_TotPisC
						EndIf

					EndIf

				EndIf
			Else
				nFreteCalc := (cAliasDf)->VALORFRETE
				nFretReal  := (cAliasDf)->Re_TotFrt
			EndIf

		Else //Autonomo

			nFreteCalc := (cAliasDf)->VALORFRETE    //No valor calculado não é acrescentado os impostos

			If MV_PAR06 == 1  //Liquido
				nFretReal  := (cAliasDf)->Re_VlAuto
			Else
				nFretReal  := (cAliasDf)->Re_VlAuto + (cAliasDf)->Re_TaxAuto + (cAliasDf)->Re_INSSAut
			EndIf

		EndIf

		oSection1:PrintLine()

		(cAliasDf)->( dbSkip() )
	EndDo

	oSection1:Finish()
Return
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MATR662A.CH"

#Define TAMLOBS 60
#Define TAMLITE 50

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณMATR662A 	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณRelatorio de Pedido de Venda localizado para Portugal.	 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro		                                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function MATR662A()
                                 
Local aSaveArea		:= GetArea()
Local cPerg			:= "MTA662A"

Private oRelDocFis
Private	nLinha	:= 3000
Private nColIni := 0100
Private nColFin := 2300
Private nLinIni := 0315
Private nLinFin := 3000
Private nCol1	:= nColIni + 200
Private nCol2	:= nColFin-1180
Private nCol3	:= nColIni + 60
Private nCol4	:= nCol3 + 650
Private nCol5	:= nCol4 + 650
Private nCol6	:= nCol5 + 300
Private nCol7	:= nCol6 + 300
Private nCol8	:= nCol7
Private nCol9	:= nCol8 + 300
Private nCol10	:= nCol3 + 400
Private nCol11	:= nCol10 + 600
Private nCol12	:= nCol11 + 670
Private nCol13	:= nCol12 + 230
Private nCol14	:= nCol13 + 230
Private nCol15	:= nCol14 + 230
Private nCol16	:= nColIni + 870
Private nCol17	:= nCol16 + 250
Private nCol18	:= nCol17 + 250
Private nCol19	:= nCol18 + 250
Private nCol20	:= nCol19 + 250
Private nCol21	:= nCol20 + 250
Private nCol22	:= nColIni + 1000
Private nCol23	:= nCol22  + 400
Private nCol24	:= nColIni + 300
Private nCol25	:= nColFin


//Parametros de perguntas para o relatorio
//+------------------------------+
//| mv_par01 - Do Pedido?        |
//| mv_par02 - Ate o Pedido?   	 |
//| mv_par05 - Nr. de duplicados |
//+------------------------------+
CriaSX1(cPerg)

If Pergunte(cPerg,.T.)
	
	oRelDocFis	:= TNewMsprinter():New(STR0001+" - "+DtoC(dDataBase))  //"Confirma็ใo de Encomenda"
	oRelDocFis:SetPortrait()
	If MV_PAR03 > 4
		MsgAlert("Informar o numero de copias menor que 4")
		Return
	EndIf
	If R662AVldP()
		R662AImp()
		oRelDocFis:Preview()
	EndIf
Endif

RestArea(aSaveArea)
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662AImp 	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImpressao do Pedido de Venda ( Confirmacao de Encomenda ). บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro		                                     บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R662AImp()

Local aSaveArea	:= GetArea()
Local cNumPed   := ''
Local cSerie    := ''
Local nLinha    := 0
Local nTotLiqu 	:= 0
Local nTotDesc 	:= 0
Local nTotInci 	:= 0
Local nTotIVA	:= 0
Local nTotTot	:= 0
Local nPosDoc   := 0
Local cArqTemp	:= ""
Local nCopias   := 0
Local cArqTmp 	:= ""
Local cArqIDX	:= ""
Local cTipoFre	:= ""
Local cTransp	:= ""
Local cChapa	:= ""
Local cLocCarga	:= ""
Local cMunCarga	:= ""
Local cCepCarga	:= ""
Local cDtSaida	:= ""
Local cLocDesc	:= ""
Local cMunDesc	:= ""
Local cCepDesc	:= ""
Local cB1Desc	:= ""
Local cC6Desc	:= ""
Local cC6Menp	:= "" 
Local cCondPgto := ""
Local aTotDoc   := {} 
Local nJ		:= 0 
Local nPesoL	:= 0 
Local nPesoB	:= 0
Local nMoeda	:= ""
Local nMenPad   := 1
Local cMenPad   := ""
Local cMsgNF    := ""
Local cPedCli   := ""
Local nItensPag := 0
Local lRef      := .F.
Local nPagDoc    := 0  
Local cMenObs	:= ""
Local nTaxa		:= 0
Local nTaxaP	:= 0
Local cPrcVen	:= 0
Local cTxtLote	:= ""

Private oFont08		:= TFont():New("Arial",07,07,,.F.,,,,.T.,.F.)
Private oFont10		:= TFont():New("Arial",8.5,8.5,,.F.,,,,.T.,.F.)
Private oFont10n	:= TFont():New("Arial",10,10,,.T.,,,,.T.,.F.)
Private oFont08n	:= TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Private oFont14N	:= TFont():New("Arial",14,14,,.T.,,,,.T.,.F.)
Private oFont16N	:= TFont():New("Arial",16,16,,.T.,,,,.T.,.F.)
Private oFont17N	:= TFont():New("Arial",14,14,,.T.,,,,.T.,.T.)
Private oBrR 		:= TBrush():New(,RGB(228,224,224),,)		//mesma cor usada no bitmap SOMBRA250.bmp
Private nLinDir		:= 0
Private nLinAlt		:= 0       
Private cVendedor	:= ""

cArqTemp := R662ADados(@cArqTmp,@cArqIdx)

DbSelectArea(cArqTemp)
DBSetIndex(cArqIdx)

While !((cArqTemp)->(Eof()))
	
	nPosDoc   := (cArqTemp)->(RECNO())
	For nCopias := 0 to MV_PAR03

		(cArqTemp)->(dbGoTo(nPosDoc))
		
		cNumPed   := C5_NUM
		cSerie    := ""
		nLinha    := nLinIni
		lPrtCli   := .T.
		nTotLiqu  := 0
		nTotDesc  := 0
		nTotInci  := 0
		nTotIVA	  := 0
		nTotTot	  := 0
		aTotDoc   := {}
		cTipoFre  := (cArqTemp)->TPFRET
		cTransp	  := (cArqTemp)->TRANSP
		cChapa	  := (cArqTemp)->CHAPA
		cLocCarga := (cArqTemp)->CARGA
		cMunCarga := (cArqTemp)->MUNCARG
		cCepCarga := (cArqTemp)->CEPCARG
		cLocDesc  := (cArqTemp)->LOCDESC
		cMunDesc  := (cArqTemp)->MUNDESC
		cCepDesc  := (cArqTemp)->CEPDESC
		cVendedor := POSICIONE("SA3",1,xFilial("SA3")+(cArqTemp)->C5_VEND1,"A3_NREDUZ")
		cDtSaida  := Iif(Empty((cArqTemp)->DTSAIDA),"",SubStr((cArqTemp)->DTSAIDA,1,4)+"-"+SubStr((cArqTemp)->DTSAIDA,5,2)+"-"+SubStr((cArqTemp)->DTSAIDA,7,2))
		nTxMoeda  := IIf( !((cArqTemp)->TXMOEDA > 0), 1, (cArqTemp)->TXMOEDA )

		nMoeda    := (cArqTemp)->C5_MOEDA
		cMenPad   := (cArqTemp)->C5_MENPAD
		nItensPag := 0

		If nCopias == 0 
			nPagDoc:=0  
		EndIf
		
		R662ACabec()
		
		If Empty(cLocDesc) .or. Empty(cMunDesc) .or. Empty(cCepDesc)
			SA1->(DbSetOrder(1))
			If SA1->(DbSeek(xFilial("SA1")+(cArqTemp)->C5_CLIENTE+(cArqTemp)->C5_LOJACLI))
				cLocDesc  := AllTrim(SA1->A1_ENDENT)+", "+AllTrim(SA1->A1_NENDENT)
				cMunDesc  := SA1->A1_MUNE
				cCepDesc  := SA1->A1_CEPE
			EndIf	
		EndIf	
		
		While (cArqTemp)->( !Eof() .AND. C6_NUM == cNumPed)
					
			// Impressao dos dados do cliente/fornecedor
			If lPrtCli
				
				R662ALayout(nCopias)//monta o layout do cabe็alho e colunas do relatorio
				
				cCondPgto := POSICIONE("SE4",1,xFilial("SE4")+(cArqTemp)->C5_CONDPAG,"E4_DESCRI")
				
				nLinha += 50
				nLinha := 780
				oRelDocFis :Say(nLinha,nCol1-50,(cArqTemp)->C5_NUM,oFont08N,2100,,,0)
				oRelDocFis :Say(nLinha,nCol4-45,SubSTR((cArqTemp)->C5_EMISSAO,1,4)+"-"+SubSTR((cArqTemp)->C5_EMISSAO,5,2)+"-"+SubSTR((cArqTemp)->C5_EMISSAO,7,2),oFont08N,2100,,,0)
				oRelDocFis :Say(nLinha,nCol11-54,(cArqTemp)->C5_CLIENTE+C5_LOJACLI,oFont08N,2100,,,0)				
				oRelDocFis :Say(nLinha,nCol8-100,cCondPgto,oFont08N,2100,,,0) 
				nLinha += 100
				lPrtCli := .F.                                   
				
			EndIf
			// Variแveis para tratar a descri็ใo do produto
			cB1Desc := AllTrim(POSICIONE("SB1",1,xFilial("SB1")+(cArqTemp)->C6_PRODUTO,"B1_DESC"))// descricao B1
			cC6Desc := AllTrim((cArqTemp)->C6_DESCRI)
            cC6Menp := AllTrim(&(POSICIONE("SM4",1,xFilial("SM4")+(cArqTemp)->C6_MENPAD,"M4_FORMULA")))
            cC6Entr := (cArqTemp)->C6_ENTREG

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณQuebra de Pagina ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			If nLinha > 2620 
			
				nItensPag :=  0   
				lPrtCli   := .t.
				nLinha    :=  nLinIni

				oRelDocFis:EndPage() 

				nPagDoc++  //Numero de Paginas do Documento
				Loop
			
			EndIf

			nLinha +=30

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณDestaca quebra de itens por pedido de cliente ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			If !Empty((cArqTemp)->PEDCLI)

				lRef := .F.

				If cPedCli <> (cArqTemp)->PEDCLI
				
					cPedCli := (cArqTemp)->PEDCLI
					
			  		nLinha += 10
					oRelDocFis :Say(nLinha+2,nCol11+10,STR0008+" "+(cArqTemp)->PEDCLI ,oFont08N,2100,,,0) 	//##"V/Ref.: "
					lRef := .T.

				EndIf
                
				If lRef
					nLinha += 30
					nItensPag++
				EndIf	

			EndIf
						
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณImpressใo dos itensณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู              
			cPrcVen := Iif(!Empty((cArqTemp)->C6_PRUNIT),(cArqTemp)->C6_PRUNIT,( ( (cArqTemp)->C6_VALOR+(cArqTemp)->C6_VALDESC ) / (cArqTemp)->C6_QTDVEN ))
			
			oRelDocFis :Say(nLinha,nCol1-20,(cArqTemp)->C6_PRODUTO,oFont08N,2100,,,0) 													// codigo do artigo
			oRelDocFis :Say(nLinha,nCol10+250,Transform((cArqTemp)->C6_QTDVEN ,PesqPict("SC6","C6_QTDVEN")),oFont08N,2100,,,0)
			
		   	If !Empty(AllTrim(cB1Desc))
				oRelDocFis :Say(nLinha,nCol11+50,AllTrim(cB1Desc),oFont08N,2100,,,0)			
			EndIf 
			   	
		   	If !Empty(AllTrim(cC6Desc)) .And. (AllTrim(cB1Desc) <> AllTrim(cC6Desc))
				nLinha += 30 
				nItensPag++
				oRelDocFis :Say(nLinha,nCol11+60,AllTrim(cC6Desc),oFont08,2100,,,0)
			EndIf  
			
		 	cMopc := POSICIONE("SC6",1,xFilial("SC6")+(cArqTemp)->C5_NUM+(cArqTemp)->C6_ITEM,"C6_MOPC")
			If !Empty(cMopc)
				If Len(AllTrim(cMopc)) > TAMLITE        
					nMenPad:=1
					While !Empty(MemoLine(cMopc,TAMLITE,nMenPad))
						nLinha += 30
						oRelDocFis :Say(nLinha,nCol11+60,MemoLine(cMopc,TAMLITE,nMenPad),oFont08,2100,,,0)
						nItensPag++
						nMenPad++
					EndDo	
				Else     
					nLinha += 30
					oRelDocFis :Say(nLinha,nCol11+60,cMopc,oFont08,2100,,,0)
					nItensPag++
				EndIf
			EndIf
			
			If !Empty(AllTrim(cC6Entr))
				If SB1->B1_RASTRO<> "N"
					nLinha   += 32  		// Lote	   	
					cTxtLote := 	STR0066 + " " + AllTrim((cArqTemp)->C6_LOTECTL)+ " "+;
									Iif(!Empty((cArqTemp)->C6_NUMLOTE),STR0068+" "+AllTrim((cArqTemp)->C6_NUMLOTE)+ " "," ") +;
									STR0067+" "+SubSTR(C6_DTVALID,1,4)+"-"+SubSTR(C6_DTVALID,5,2)+"-"+SubSTR(C6_DTVALID,7,2)
					oRelDocFis :Say(nLinha,nCol11+60,cTxtLote,oFont08,2100,,,0)

				EndIf 
				nLinha += 32 
				oRelDocFis :Say(nLinha,nCol11+60,STR0053 +" " + SubSTR(cC6Entr,1,4)+"-"+SubSTR(cC6Entr,5,2)+"-"+SubSTR(cC6Entr,7,2),oFont08,2100,,,0)
			
				nItensPag++
			EndIf                          
			
			If !Empty((cArqTemp)->C5_MOEDA) .And. ((cArqTemp)->C5_MOEDA <> Posicione("DA1",1,xFilial("DA1")+(cArqTemp)->C5_TABELA +(cArqTemp)->C6_PRODUTO,"DA1_MOEDA")) //DA1_FILIAL+DA1_CODTAB+DA1_CODPRO+DA1_INDLOT+DA1_ITEM 
					
					nMoed	:= Posicione("DA1",1,xFilial("DA1")+(cArqTemp)->C5_TABELA +(cArqTemp)->C6_PRODUTO,"DA1_MOEDA") // Retorna moeda do produto da tab de pre็os
					nLinha 	+= 30
					If nMoed > 0
						nTaxa	:= Posicione("SM2",1,(cArqTemp)->C5_EMISSAO ,"M2_MOEDA"+AllTrim(Str(nMoed)))
					EndIf	
					If (cArqTemp)->C5_MOEDA > 1
						nTaxaP	:= Posicione("SM2",1,(cArqTemp)->C5_EMISSAO ,"M2_MOEDA"+AllTrim(Str((cArqTemp)->C5_MOEDA)))
					Else
						nTaxaP	:= 1
					EndIf
						
					If nTaxa > 0
						nTotal	:= (nTaxa / nTaxaP)
						cTotal:= Str(ntotal)
						ctotal := Substr(ctotal,1,AT(".",ctotal)+4)
					    oRelDocFis:Say(nLinha,nCol11+60,STR0062+" 1 "+Alltrim(GetMV("MV_SIMB"+AllTrim(Str(nMoed))))+ " = " +AllTrim(cTotal)+" "+ Alltrim(GetMV("MV_SIMB"+AllTrim(Str((cArqTemp)->C5_MOEDA)))),oFont08,2100,,,0)

				   EndIf			   
			EndIf 

			nItensPag++
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAcumula o peso liquido e peso bruto dos itens da nota posicionada  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			If !Empty((cArqTemp)->PESBRUPROD) .Or. !Empty((cArqTemp)->PESLIQPROD)
	        	nPesoL += (cArqTemp)->C6_QTDVEN * (cArqTemp)->PESLIQPROD
	            nPesoB += (cArqTemp)->C6_QTDVEN * (cArqTemp)->PESBRUPROD 
			EndIf

			(cArqTemp)->(dbSkip())
			
		EndDo
		
		nLinha:= 2370 
		
		nLinha+=60
		
		oRelDocFis:EndPage()
	Next nCopias	
EndDo

(cArqTemp)->(DbCloseArea())
Ferase(cArqTmp)
Ferase(cArqIdx)

RestArea(aSaveArea)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662ALayout บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImpressao do Layout.										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                 บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro		                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R662ALayout(nDuplicado)

Local aSaveArea	 := GetArea()
Local nLinAux    := nLinIni
Local cDuplicado := '' 
Local cFileLogo	 := GetSrvProfString('Startpath','')+'LGDOCFAT.BMP' 
Local cDGCI      := GetNewPar("MV_NUMDGCI","0")

Do Case
	Case nDuplicado == 0
		cDuplicado := 'Original'
		
	Case nDuplicado == 1
		cDuplicado := 'Duplicado'
		
	Case nDuplicado == 2
		cDuplicado := 'Triplicado'
		
	Case nDuplicado == 3
		cDuplicado := 'Quadriplicado'
		
	Case nDuplicado == 4
		cDuplicado := 'Quintuplicado'
		
	OtherWise
		cDuplicado := 'Nao definido'
EndCase


oRelDocFis :StartPage()

//Impressao do LOGO
oRelDocFis :SayBitmap(50,100,cFileLogo,400,350)               		      // Logo da Empresa
oRelDocFis :Say(100,1700,STR0001+"( "+cDuplicado+" )",oFont16N,2100,,,2)   //"Confirma็ใo de Encomenda"

//Cabe็alho do relatorio
oRelDocFis :Box(nLinIni,nColFin-1200,nLinIni+300,nColFin)  		// Box 1
oRelDocFis :Say(nLinIni+20,nCol2,STR0005+":",oFont08N,2100,,,0)   	// "Exmo(s) Senhor(es): " 
oRelDocFis :Say(nLinIni+20,nCol2+110,A1_NREDUZ,oFont08N,2100,,,0)   	// "Exmo(s) Senhor(es): "
nLinAux    += 380

oRelDocFis:FillRect({nLinAux,nColIni,nLinAux+60,nColFin},oBrR)
oRelDocFis :Box(nLinAux,nColIni,nLinAux+60,nColFin) // Box 2
nLinAux    += 10
oRelDocFis :Say(nLinAux,nCol1,STR0003,oFont08N,2100,,,2)  				//##"Nบ Documento"		
oRelDocFis :Say(nLinAux,nCol4,STR0004,oFont08N,2100,,,2)          		//##"Data"
oRelDocFis :Say(nLinAux,nCol11,STR0005,oFont08N,2100,,,2)    			//##"Nบ Cliente"
oRelDocFis :Say(nLinAux,nCol8,STR0007,oFont08N,2100,,,2)				//##"Condi็ใo Pagamento"
nLinAux    += 55

oRelDocFis :Box(nLinAux,nColIni,nLinAux+60,nColFin) // Box 3
nLinAux    += 65

oRelDocFis:FillRect({nLinAux,nColIni,nLinAux+60,nColFin},oBrR)
oRelDocFis :Box(nLinAux,nColIni,nLinAux+60,nColFin) // Box 4
nLinAux    += 10
oRelDocFis :Say(nLinAux,nCol3+80 ,PadC(STR0009,20),oFont08N,2100,,,0)  	// "C๓digo"
oRelDocFis :Say(nLinAux,nCol10+160,PadC(STR0010,40),oFont08N,2100,,,0) 		// "Qtd"
oRelDocFis :Say(nLinAux,nCol11+250,PadC(STR0011,80),oFont08N,2100,,,0)  	// "Descri็ใo"
nLinAux    += 55

oRelDocFis :Box(nLinAux,nColIni,nLinAux+1950,nColFin) 	// Box 5          

oRelDocFis :line(nLinAux,nCol10,nLinAux+1950,nCol10)     //coluna divisoria 1
oRelDocFis :line(nLinAux,nCol11,nLinAux+1950,nCol11)     //coluna divisoria 2
nLinAux    += 1405
nLinAux    += 5
nLinAux    += 10
nLinAux    += 55
nLinAux    += 320

nLinAux    += 65                                                   	
nLinAux    += 5
nLinAux    += 120
oRelDocFis :Say(nLinAux,nCol18+100,UPPER(STR0024),oFont10N,2100,,,1)  	// "**Este documento nใo serve de Factura**"  
nLinAux    += 65
oRelDocFis :line(nLinAux,nColIni,nLinAux,nColFin)     				//linha
nLinAux    += 10
If nDuplicado< 3
	oRelDocFis :Say(nLinAux,nColIni,STR0026+cDGCI+"/AT "+cDuplicado,oFont10,2100,,,0) 	// STR0026 := "DO - MATR622A - Processado por programa certificado nบ  "  Original 
	oRelDocFis :Say(nLinAux,nCol25,STR0027,oFont10,2100,,,1)  							// "TOTVS - Microsiga Protheus - www.totvs.com"
Else  
	oRelDocFis :Say(nLinAux,nColIni,STR0026+cDGCI+"/AT "+cDuplicado,oFont10,2100,,,0) 	// STR0026 := "DO - MATR622A - Processado por programa certificado nบ  "  Original  
	oRelDocFis :Say(nLinAux,nCol25,STR0027,oFont10,2100,,,1)  							// "TOTVS - Microsiga Protheus - www.totvs.com"
	nLinAux    += 40	
	oRelDocFis :Say(nLinAux,nCol18+450,UPPER(STR0065),oFont10N,2100,,,1)
EndIf                                                                                         
RestArea(aSaveArea)
Return( .T. )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662ADados บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณCria uma tabela temporaria para impressao dos pedidos. 	 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpC: cAlias ( Tabela temporaria )		                 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R662ADados(cArqTmp,cArqIdx)

Local cAlias 	:= GetNextAlias()
Local nY := 0

#IFDEF TOP
	
	BeginSql Alias cAlias
		SELECT SC5.C5_FILIAL C5_FILIAL, SC5.C5_NUM C5_NUM, SC5.C5_CLIENTE C5_CLIENTE, SC5.C5_LOJACLI C5_LOJACLI, SC5.C5_CLIENT C5_CLIENT, 
		SC5.C5_LOJAENT C5_LOJAENT,SC5.C5_VEND1 C5_VEND1, SC5.C5_TIPOCLI C5_TIPOCLI, SC5.C5_CONDPAG C5_CONDPAG,SC5.C5_EMISSAO C5_EMISSAO,SC5.C5_MOEDA C5_MOEDA,SC5.C5_PESOL C5_PESOL, SC5.C5_PBRUTO C5_PBRUTO,SC5.C5_MENPAD C5_MENPAD, SC5.C5_DESC1 DESC1, SC5.C5_DESC2 DESC2,
		SC5.C5_DESC3 DESC3, SC5.C5_DESC4 DESC4, SC5.C5_TPFRETE TPFRET, SC5.C5_CHAPA CHAPA, SC5.C5_TRANSP TRANSP, SC5.C5_LOCCARG CARGA, SC5.C5_MUNCARG MUNCARG, SC5.C5_CEPCARG CEPCARG, SC5.C5_LOCDESC LOCDESC, SC5.C5_MUNDESC MUNDESC, SC5.C5_CEPCARG CEPDESC, C5_DTSAIDA DTSAIDA, SC5.C5_HORA HORA, SC5.C5_TXMOEDA TXMOEDA, SC5.C5_TABELA C5_TABELA,
		SA1.A1_NOME A1_NOME, SA1.A1_END A1_END, SA1.A1_TIPO A1_TIPO, SA1.A1_CBAIRRO A1_CBAIRRO, SA1.A1_BAIRRO  A1_BAIRRO,SA1.A1_COD_MUN A1_COD_MUN, SA1.A1_MUN A1_MUN, SA1.A1_PAIS PAIS, SA1.A1_NEND NUMPOL, SA1.A1_CONTATO CONTATO,SA1.A1_NREDUZ A1_NREDUZ,
		SA1.A1_EST A1_EST, SA1.A1_ESTADO A1_ESTADO, SA1.A1_CEP A1_CEP, SA1.A1_CGC A1_CGC,SA1.A1_COMPLEM COMPLEM, SA1.A1_NEND NUMPOL, SC6.C6_FILIAL C6_FILIAL, SC6.C6_NUM C6_NUM, SC6.C6_ITEM C6_ITEM, 
		SC6.C6_PRODUTO C6_PRODUTO, SC6.C6_UM C6_UM, SC6.C6_QTDVEN C6_QTDVEN, SC6.C6_PRUNIT C6_PRUNIT, SC6.C6_PRCVEN C6_PRCVEN, SC6.C6_DESCONT C6_DESCONT, SC6.C6_VALOR C6_VALOR, SC6.C6_VALDESC C6_VALDESC,SC6.C6_LOTECTL C6_LOTECTL,SC6.C6_NUMLOTE C6_NUMLOTE, SC6.C6_DTVALID C6_DTVALID, 
		SC6.C6_TES C6_TES, SC6.C6_PEDCLI PEDCLI, SC6.C6_MENPAD C6_MENPAD, SC6.C6_DESCRI C6_DESCRI, SC6.C6_ENTREG C6_ENTREG, SC6.C6_BASIMP1 BASEIVA, SC6.C6_VALIMP1 VALORIVA, SC6.C6_ALQIMP1 IVA,SB1.B1_PESO PESLIQPROD, SB1.B1_PESBRU PESBRUPROD
		FROM %Table:SC5% SC5 INNER JOIN %Table:SC6% SC6 ON SC5.C5_NUM = SC6.C6_NUM
		INNER JOIN %Table:SA1% SA1 ON SC5.C5_CLIENTE = SA1.A1_COD AND SC5.C5_LOJACLI = SA1.A1_LOJA
		INNER JOIN %Table:SB1% SB1 ON SC6.C6_PRODUTO = SB1.B1_COD
		WHERE
		SC5.C5_FILIAL = %xFilial:SC5% AND
		SC5.C5_NUM >= %Exp:mv_par01% AND
		SC5.C5_NUM <= %Exp:mv_par02% AND
		SC5.%notdel% AND
		SC6.C6_FILIAL = %xFilial:SC6% AND
		SC6.%notdel%  AND
		SA1.%notdel%  AND	
		SB1.%notdel%  	
		ORDER BY SC5.C5_NUM
	EndSql
	
	cArqTmp := CriaTrab(Nil,.F.)
	COPY TO &cArqTmp
	IIF(Select(cAlias) > 0,(cAlias)->(DbCloseArea()),Nil)
	DbUseArea(.T.,,cArqTmp,cAlias,.F.,.F.)
	cArqIdx := cArqTmp+OrdBagExt()
	cChave  := "C5_NUM+C5_CLIENTE+C5_LOJACLI+C6_ITEM+C6_PRODUTO"
	DBCreateIndex(cArqIdx,cChave,{ || &cChave },.T.)
	cArqTmp := cArqTmp+GetDbExtension()
	
#ENDIF


Return(cAlias)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662AEmpr	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณRetorna os dados da empresa posicionada					 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro				                             บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R662AEmpr()
Local aSaveArea	:= GetArea()
Local aDadosEmp	:= {}

DbSelectArea("SM0")
DbSetOrder(1)
DbSeek(cEmpAnt+cFilAnt)
Aadd(aDadosEmp,ALLTRIM(SM0->M0_NOMECOM)) 											// Nome da Empresa
Aadd(aDadosEmp, Capital(SM0->(ALLTRIM(M0_ENDCOB)+' '+ALLTRIM(M0_BAIRCOB))) ) 		// Endere็o cobranca
Aadd(aDadosEmp, SM0->(M0_CEPCOB+' '+ALLTRIM(M0_CIDCOB))) 							// Codigo postal + Concelho cobranca
Aadd(aDadosEmp, SUBSTR(SM0->M0_CGC,1,9)) 											// Identifica็ใo Fiscal
Aadd(aDadosEmp, ALLTRIM(SM0->M0_TEL) ) 												// Telefone
Aadd(aDadosEmp, ALLTRIM(SM0->M0_FAX) ) 												// Fax

RestArea(aSaveArea)
Return (aDadosEmp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณCriaSX1	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณRotina para criacao da(s) pergunta(s) no SX1. 			 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro		                                     บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบParametrosณExpC: Pergunta							 				 บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaSX1( cPergunta )

Local aSaveArea	:= GetArea()
Local nI		:= 0
Local nJ		:= 0
Local lSX1		:= .F.
Local aPergs	:= {}
Local aEstrut	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local aHelpPor	:= {}
Local aTam      := {}

//				X1_GRUPO   X1_ORDEM   X1_PERGUNT X1_PERSPA X1_PERENG  X1_VARIAVL X1_TIPO    X1_TAMANHO X1_DECIMAL X1_PRESEL
//				X1_GSC     X1_VALID   X1_VAR01   X1_DEF01  X1_DEFSPA1 X1_DEFENG1 X1_CNT01   X1_VAR02   X1_DEF02
//				X1_DEFSPA2 X1_DEFENG2 X1_CNT02   X1_VAR03  X1_DEF03   X1_DEFSPA3 X1_DEFENG3 X1_CNT03   X1_VAR04   X1_DEF04
// 				X1_DEFSPA4 X1_DEFENG4 X1_CNT04   X1_VAR05  X1_DEF05   X1_DEFSPA5 X1_DEFENG5 X1_CNT05   X1_F3      X1_GRPSXG X1_PYME

aEstrut:= { "X1_GRUPO"  ,"X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG" ,"X1_VARIAVL","X1_TIPO" ,"X1_TAMANHO","X1_DECIMAL","X1_PRESEL" ,;
"X1_GSC"    ,"X1_VALID","X1_VAR01"  ,"X1_DEF01" ,"X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02"  ,"X1_DEF02"  ,"X1_DEFSPA2",;
"X1_DEFENG2","X1_CNT02","X1_VAR03"  ,"X1_DEF03" ,"X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04"  ,"X1_DEF04"  ,"X1_DEFSPA4",;
"X1_DEFENG4","X1_CNT04","X1_VAR05"  ,"X1_DEF05" ,"X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3"     ,"X1_GRPSXG" ,"X1_PYME"}

/*
"Do Pedido?"
"Ate o Pedido?"
"Nบ Dupl.?"
*/

aTam := TamSx3("C5_NUM")    
Aadd(aPergs,{cPergunta,"01",STR0038,STR0038	,STR0038,"mv_ch1","C",aTam[1],aTam[2],1,"C","","mv_par01","","","","","","","",""	,"","","","",""	,"","","","",""	,"","","","",""	,"","","","S"})
Aadd(aPergs,{cPergunta,"02",STR0039	,STR0039,STR0039,"mv_ch2","C",aTam[1],aTam[2],1,"C","","mv_par02","","","","","","","",""	,"","","","",""	,"","","","",""	,"","","","",""	,"","","","S"})
Aadd(aPergs,{cPergunta,"03",STR0040	,STR0040,STR0040,"mv_ch3","N",1	,0,1,"G","","mv_par03","","","","","","","","","","","","",""	,"","","","",""	,"","","","",""	,"","","","S"})

ProcRegua(Len(aPergs))
dbSelectArea("SX1")
dbSetOrder(1)
IF ! dbSeek(cPergunta)
	For nI:= 1 To Len(aPergs)
		If !Empty(aPergs[nI][1])
			If !dbSeek(aPergs[nI,1]+aPergs[nI,2])
				lSX1 := .T.
				RecLock("SX1",.T.)
				For nJ:=1 To Len(aPergs[nI])
					If !Empty(FieldName(FieldPos(aEstrut[nJ])))
						FieldPut(FieldPos(aEstrut[nJ]),aPergs[nI,nJ])
					EndIf
				Next nJ
				dbCommit()
				MsUnLock()
				IncProc(STR0030+ "...") //"Adicionando Parametros"
			EndIf
		EndIf
	Next nI
Endif

AHelpPor	:= {STR0031,STR0032}   	// "Informe o n๚mero do pedido inicial a ser "/"considerado na sele็ใo."
AHelpSpa	:= {STR0031,STR0032}	// "Informe o n๚mero do pedido inicial a ser "/"considerado na sele็ใo."
AHelpEng	:= {STR0031,STR0032}	// "Informe o n๚mero do pedido inicial a ser "/"considerado na sele็ใo."

PutSX1Help("P." + cPergunta + "01.",aHelpPor,aHelpEng,aHelpSpa,.T.) 
 
AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}

AHelpPor	:= {STR0033,STR0034}	// "Informe o n๚mero do pedido final a ser "/"considerado na sele็ใo."
AHelpSpa	:= {STR0033,STR0034}	// "Informe o n๚mero do pedido final a ser "/"considerado na sele็ใo."
AHelpEng	:= {STR0033,STR0034}	// "Informe o n๚mero do pedido final a ser "/"considerado na sele็ใo."

PutSX1Help("P." + cPergunta + "02.",aHelpPor,aHelpEng,aHelpSpa,.T.)

AHelpPor := {}
AHelpEng := {}
AHelpSpa := {}

AHelpPor	:= {STR0035,STR0036,STR0037}	// "Informe a quantidade de duplicados "/"de cada documento fiscal deseja "/"imprimir."
AHelpSpa 	:= {STR0035,STR0036,STR0037} 	// "Informe a quantidade de duplicados "/"de cada documento fiscal deseja "/"imprimir."
AHelpEng	:= {STR0035,STR0036,STR0037} 	// "Informe a quantidade de duplicados "/"de cada documento fiscal deseja "/"imprimir."


PutSX1Help("P." + cPergunta + "03.",aHelpPor,aHelpEng,aHelpSpa,.T.)

RestArea(aSaveArea)

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662AVldP	 บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณValidacao do grupo de pergutas.							 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro / Falso		                             บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function  R662AVldP()

Local aSaveArea	:= GetArea()
Local lRet := .T.

If Empty(MV_PAR01) .And. Empty(MV_PAR02)
	lRet := .F.
	Help(" ",1,"NONFIN",,STR0041,1,0)	 // "Nao indicado o numero do pedido inicial e final. Para todos indicar '       ' e 'ZZZZZZ'"
EndIf

RestArea(aSaveArea)

Return( lRet ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณR662ACabec บAutor  ณVendas CRM          บ Data ณ  03/09/11 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณImpressao do Cabecalho.									 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFaturamento                                                บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤบฑฑ
ฑฑบRetorno   ณExpL: Verdadeiro				                             บฑฑ  
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function R662ACabec()

Local aSaveArea	 := GetArea()
Local aDadosEmp  := {}
Local aAuxString := {}
Local nI		 := 0
Local nLinhaAux	 := nLinIni+100
Local cCapSoc    := GetNewPar("MV_CAPSOC","")
Local cMatCRC    := GetNewPar("MV_MATCRC","")
Local nPosCidade := At(  "/", cMatCRC )
Local cCidade	 := SubStr(cMatCRC,nPosCidade+1,Len(cMatCRC))
Local cCRC		 := SubStr(cMatCRC,1,nPosCidade-1)

nLinhaAux += 20  
oRelDocFis :Say(nLinhaAux,nColIni,"Departamento Comercial",oFont14N)								// Depto Comercial
If !Empty(cVendedor)
	nLinhaAux += 50  
	oRelDocFis :Say(nLinhaAux,nColIni,"Responsแvel: " + AllTrim(cVendedor),oFont14N)								// Responsแvel Encomenda
EndIf	

RestArea(aSaveArea)
Return  

#include "TOTVS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FACCOS    ºAutor     ³Vendas CRM                   ³Microsiga | Data 11/04/11º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impresion Facturas Costa Rica                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Impresion Facturas Costa Rica                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FACCOS()
	Private nCol1 		:= 0
	Private nCol2 		:= 0
	Private nCol3 		:= 0
	Private nColFim		:= 0
	Private nLinFim1 	:= 0
	Private nLinFim2 	:= 0
	Private oFont1
	Private oPrint
	
	cPerg:="FACCOS"
	PERGUNTE(cPerg)
	                
	oPrint 		:= TMSPrinter():New("FACTURAS")
	nCol1 		:= 300
	nColFim 	:= oPrint:nHorzRes()-100
	nCol2 		:= nColFim - 600
	nCol3 		:= nCol2 + 300
	nLinFim 	:= oPrint:nVertRes()
	nLinFim1 	:= nLinFim-350
	nLinFim2 	:= nLinFim1+100
	nLinFim3	:= nLinFim2+100
	
	oFont1 := TFont():New('Courier New',,-12,,.T.,,,,,.F.,.F.)
	  
	oPrint:SetPortrait()
	oPrint:Setup()                         

	DbSelectArea("SF2")
	DbSetOrder(1)
	DbSeek(xFilial("SF2")+MV_PAR01)
	While SF2->F2_DOC >= MV_PAR01 .AND. SF2->F2_DOC <= MV_PAR02 .AND. .NOT. EOF()
		If AllTrim(SF2->F2_SERIE) <> AllTrim(MV_PAR03)
			SF2->(DbSkip())
			LOOP
		EndIf
		
		If (MV_PAR04 == 1 .AND. SF2->F2_ESPECIE != "NF") .OR. ;
			(MV_PAR04 == 2 .AND. SF2->F2_ESPECIE != "NCE") .OR. ;
			(MV_PAR04 == 3 .AND. SF2->F2_ESPECIE != "NDC")
	    	SF2->(DbSkip())
	    	LOOP
    	EndIf  	  

		u_FacCosINota(SF2->F2_DOC)

		SF2->(DbSkip())
	End
	oPrint:Preview() 
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACCOSCAB   ³ Autor ³Vendas CRM           ³ Data ³12/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cabecera de Facturas                                       ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacCosCab()
Local oFontNomeEmpresa	:= TFont():New('Courier New',,-18,,.T.,,,,,.F.,.F.)
Local oFontNormal 		:= TFont():New('Courier New',,-10,,.F.,,,,,.F.,.F.)
Local cTipoNota	:= ""
Local aArea

	If MV_PAR04 == 1
 		cTipoNota := "FACTURA No. "
	ElseIf MV_PAR04 == 2
		cTipoNota := "NOTA CRÉDITO No. "
	Else
		cTipoNota := "NOTA DÉBITO No. "
	EndIF
                
	oPrint:Say(50, oPrint:nHorzRes()/2,Trim(FWFilRazSocial()), oFontNomeEmpresa,50,CLR_BLUE,,2)
	oPrint:Say(120, oPrint:nHorzRes()/2,Trim(FWFilialName()), oFontNomeEmpresa,50,CLR_BLACK,,2)
	aArea := GetArea()
	DbSelectArea("SM0")
	MsSeek(cEmpAnt+cFilAnt)
	oPrint:Say(200, oPrint:nHorzRes()/2,"Céd. Jur. : "+SM0->M0_CGC, oFontNormal,50,CLR_BLACK,,2)
	oPrint:Say(250, oPrint:nHorzRes()/2,"Tel: "+SM0->M0_TEL+" Fax: "+SM0->M0_FAX, oFontNormal,50,CLR_BLACK,,2)
	oPrint:Say(300, oPrint:nHorzRes()/2,Trim(SM0->M0_ENDENT)+", "+Trim(SM0->M0_CIDENT)+", "+Trim(SM0->M0_ESTENT), oFontNormal,50,CLR_BLACK,,2)
	oPrint:Say(350, 110,"CLIENTE : " + POSICIONE("SA1",1,xFilial("SA1")+SF2->F2_CLIENTE,"A1_NOME"), oFontNormal,50,CLR_BLACK,,0)
	oPrint:Say(350, nColFim,cTipoNota + SF2->F2_DOC, oFontNormal,50,CLR_BLACK,,1)
	oPrint:Say(450, nCol2,"Fecha:", oFontNormal,50,CLR_BLACK,,2)
	oPrint:Say(450, nCol3,DtoC(SF2->F2_EMISSAO), oFontNormal,50,CLR_BLACK,,2)
	restArea(aArea)
Return                                                                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FacCosINotaºAutor     ³Vendas CRM                   ³Microsiga | Data 11/04/11º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime a Factura da Costa Rica                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Impresion Facturas Costa Rica                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacCosINota(cNota)
	Local nCount	:= 0	//Contador de Loop
	Local nQtd		:= 1	//Contador de itens que são impressos na Nota Fiscal
	Local aItens	:= {}	// [1] = Quantidade | [2] = Desc Produto | [3] = Prc Venda | [4] = Total
	local nLinhaAt	:= 650	//linha inicial para ser impresso os itens da Nota Fiscal
	Local nMaxQtd	:= 50	//Indica a quantidade maxima de itens a serem impressos na nota (50 - Paisagem | 29 - retrato)
	Local nTotItens	:= 0	//Indica quantos itens contem a nota que esta sendo impressa
	Local nPageAt	:= 0	//Numero da Pagina que esta sendo impressa
	Local nLastPage	:= 0	//Indica qual e a ultima pagina da Nota (para colocar o rodape so na ultima pagina)
	
	oPrint:StartPage()
	nPageAt += 1

	u_FacCosLoadItens(SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_CLIENTE, SF2->F2_LOJA, @aItens)
	nTotItens := Len(aItens)

	If oPrint:GetOrientation() == 2
		If nTotItens % 29 <> 0
			nLastPage := int(nTotItens / 29) + 1
		Else
			nLastPage := nTotItens / 29
		EndIf
		nMaxQtd := 29
	Else
		If nTotItens % 50 <> 0
			nLastPage := int(nTotItens / 50) + 1
		Else
			nLastPage := nTotItens / 50
		EndIf
		nMaxQtd := 50
	EndIf	

	u_FacCosIFixo(If((nPageAt == nLastPage),.T.,.F.))

	For nCount = 1 to nTotItens

	If nQtd > nMaxQtd
		oPrint:EndPage()
		nQtd := 1
		nLinhaAT := 650
		oPrint:StartPage()
		nPageAt += 1
		u_FacCosIFixo(If((nPageAt == nLastPage),.T.,.F.))
	EndIf

		oPrint:Say(nLinhaAt,nCol1-10,cValToChar(aItens[nCount][1]),oFont1,,CLR_BLACK,,1)
		oPrint:Say(nLinhaAt,nCol1+10,aItens[nCount][2],oFont1,,CLR_BLACK,,0)
		oPrint:Say(nLinhaAt,nCol3-10,Transform(aItens[nCount][3],PesqPict("SD2","D2_PRCVEN")),oFont1,,CLR_BLACK,,1)
		oPrint:Say(nLinhaAt,nColFim-10,Transform(aItens[nCount][4],PesqPict("SD2","D2_TOTAL")),oFont1,,CLR_BLACK,,1)
		
		nQtd += 1
		nLinhaAt += 50
	Next

	oPrint:Box( nLinFim1,100,nLinFim2,nColFim)
	oPrint:Box( nLinFim2,nCol2,nLinFim3,nColFim)

	oPrint:Say(nLinFim1+30,110,"Importe en letras:",oFont1,,CLR_BLACK,,0)
	oPrint:Say(nLinFim1+30,nCol2+10,"Sub-total",oFont1,,CLR_BLACK,,0)
	oPrint:Say(nLinFim2+30,nCol2+10,"Impuesto",oFont1,,CLR_BLACK,,0)
	oPrint:Say(nLinFim3+30,nCol2+10,"TOTAL",oFont1,,CLR_BLACK,,0)

	nValImp := SF2->F2_VALBRUT - SF2->F2_VALMERC
	oPrint:Say(nLinFim1+30,nColFim-10,TransForm(SF2->F2_VALMERC,PesqPict("SF2","F2_VALMERC")),oFont1,,CLR_BLACK,,1)
	oPrint:Say(nLinFim2+30,nColFim-10,TransForm(nValImp,PesqPict("SF2","F2_VALBRUT")),oFont1,,CLR_BLACK,,1)
	oPrint:Say(nLinFim3+30,nColFim-10,TransForm(SF2->F2_VALBRUT,PesqPict("SF2","F2_VALBRUT")),oFont1,,CLR_BLACK,,1)
	
	oPrint:EndPage()
Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FacCosIFixo    ºAutor     ³Vendas CRM                   ³Microsiga | Data 11/04/11º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime a parte fixa das Notas Fiscais (Linhas e cabecalhos)                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Impresion Facturas Costa Rica                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacCosIFixo(lFinalPage)
	Default lFinalPage := .T.

	u_FacCosCab()

	oPrint:Box( 500,100,oPrint:nVertRes()-50,nColFim)//Box total
	oPrint:Box( 500,100,650,nColFim)//Primeira linha (linha do cabeçalho)
	oPrint:Box( 500,100,If((lFinalPage),nLinFim1,nLinFim-50),nCol1)//Primeira Coluna
	oPrint:Box( 500,nCol2,oPrint:nVertRes()-50,nCol3)//Segunda e terceira Coluna

	oPrint:Say(530,110,"CANTIDAD",oFont1,,CLR_BLACK,,0)
	oPrint:Say(580,110,"Quantity",oFont1,,CLR_BLACK,,0)
	oPrint:Say(530,(nCol2+300)/2,"DESCRIPCION",oFont1,,CLR_BLACK,,2)
	oPrint:Say(580,(nCol2+300)/2,"Description",oFont1,,CLR_BLACK,,2)
	oPrint:Say(530,(nCol2+nCol3)/2,"P. UNITARIO",oFont1,,CLR_BLACK,,2)
	oPrint:Say(580,(nCol2+nCol3)/2,"Unit. Price",oFont1,,CLR_BLACK,,2)
	oPrint:Say(530,(nCol3+nColFim)/2,"IMPORTE",oFont1,,CLR_BLACK,,2)
	oPrint:Say(580,(nCol3+nColFim)/2,"Amount",oFont1,,CLR_BLACK,,2)
	
	If !lFinalPage
		oPrint:Say(oPrint:nVertRes()-40,(nCol1+nCol2)/2,"Continua...",oFont1,,CLR_BLACK,,0)
	EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FacCosLoadItensºAutor     ³Vendas CRM                   ³Microsiga | Data 11/04/11º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega itens da nota fiscal que esta sendo impressa                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Impresion Facturas Costa Rica                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacCosLoadItens(cDoc,cSerie,cCliente, cLoja, aItens)
	Local aItem		:= {}	// Array contendo todos os dados do Item da NF
	DbSelectArea("SD2")
	DbSetOrder(3)
	DbSeek(xFILIAL("SD2")+cDoc+cSerie+cCliente+cLoja)
	
	WHILE SD2->D2_DOC == cDoc .AND. SD2->D2_SERIE == cSerie .AND. SD2->D2_CLIENTE == cCliente ;
	     .AND. SD2->D2_LOJA == cLoja .AND. .NOT. EOF()

		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFILIAL("SB1")+SD2->D2_COD)
        
		aItem := {}
		aADD(aItem,SD2->D2_QUANT)
		aADD(aItem,SB1->B1_DESC)
		aADD(aItem,SD2->D2_PRCVEN)
		aADD(aItem,SD2->D2_TOTAL)
		
		aADD(aItens,aItem)
	
   		SD2->(DbSkip())
	End
Return aItens
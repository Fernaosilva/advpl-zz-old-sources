/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FACAUS    ºAutor     ³Vendas CRM                   ³Microsiga | Data 19/10/11º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Invoice / Adjustment Note Printing                                          º±±
±±º          ³                                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Invoice / Adjustment Note Printing                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#include "TOTVS.CH"              


CLASS FACAUS

METHOD NEW() CONSTRUCTOR

METHOD ParamInv()

METHOD SelectInv()     

METHOD Run()    

METHOD printNF()
METHOD printNCC()
METHOD printNDC()

METHOD initialize()      
METHOD printType(cEsp)  
METHOD note()
METHOD printItems()
METHOD header()    
METHOD subTotals()
METHOD totals(lLast)
METHOD footer(lLast)

DATA oPrint
DATA nFatorCampo
DATA nPagina   
DATA nIniItens
DATA nFimItens
DATA nEspLinha
DATA nLinhasPag  
DATA oCorNew10B
DATA oCorNew10
DATA aFilial
DATA cDocType   

DATA cDocDe
DATA cDocAte
DATA cSerie
                
DATA cAliasCab
DATA cAliasIt 
DATA cPfxCab
DATA cPfxIt    
DATA nPos		//Vertical Line Position

DATA nSubTotal	//Subtotal Excluding GST
DATA nTotalGST	//Total GST
DATA nTotal		//Total Inc. GST


ENDCLASS

//Creates a new instance

METHOD NEW() CLASS FACAUS		    
	self:paramInv()
	
	self:oPrint := TMSPrinter():New("FACTURAS") 		
	  
	self:oPrint:SetPortrait()
	self:oPrint:Setup()                         
	
	//Positioning based on 2550 horizontal
	//Proportional Adjustment  x = 10 * newres / 2550
	//To 2550 - 10 = 1 division         	
	self:nEspLinha  := 35
	self:nFatorCampo:= Int((self:oPrint:nHorzRes() * 10 )/ 2550) 
	self:nFimItens  := self:oPrint:nVertRes() - 200

	//Document Type
	self:cDocType	:= "NF|NDC|NCC"      
   
	//Font Initialize
	self:oCorNew10B := TFont():New('Courier New',,-10,,.T.,,,,,.F.,.F.)
	self:oCorNew10  := TFont():New('Courier New',,-10,,.F.,,,,,.F.,.F.)	

	self:aFilial 	:= FWArrFilAtu()
    
    self:selectInv()   
    
    self:run() 
    
    ::oPrint:Preview()
        	
Return SELF 

//Initialize Parameters according user answer
METHOD paramInv() CLASS FACAUS

	PERGUNTE("FACAUS",.T.)
	self:cDocDe := Pad(MV_PAR01,TAMSX3("F2_DOC")[1])
	self:cDocAte:= Pad(MV_PAR02,TAMSX3("F2_DOC")[1])
	self:cSerie := Pad(MV_PAR03,TAMSX3("F2_SERIE")[1])		

RETURN        

//Selects Inflow/Outflow Invoices
METHOD selectInv() CLASS FACAUS

	DbSelectArea("SF2")
	DbSetOrder(1)
	DbSeek(xFilial("SF2")+self:cDocDe,.T.)	

	DbSelectArea("SF1")
	DbSetOrder(1)
	DbSeek(xFilial("SF1")+self:cDocDe,.T.)			

RETURN

//Runs generation
METHOD run() CLASS FACAUS

	//Outflow Invoice       
	::cAliasCab	:= "SF2"
	::cAliasIt	:= "SD2" 
	::cPfxCab	:= PrefixoCpo("SF2")		
	::cPfxIt	:= PrefixoCpo("SD2")		
	DbSelectArea("SF2")	
	WHILE SF2->F2_DOC >= self:cDocDe .AND. SF2->F2_DOC <= self:cDocAte .AND. .NOT. EOF()
		IF SF2->F2_SERIE <> self:cSerie
			SELECT SF2
			SKIP
			LOOP
		END         
		
		//Only Supported Document Types		
	    If ! TRIM(SF2->F2_ESPECIE)$self:cDocType	       
	    	SKIP
	    	LOOP        	    	
	    EndIf  	     
	    
	    ::initialize()
	    EVAL(&("{|| self:print"+TRIM(SF2->F2_ESPECIE)+"() }"))                                                                  
		
		SELECT SF2
		SKIP
	END

	//Inflow Invoice	               
	::cAliasCab	:= "SF1"
	::cAliasIt	:= "SD1"
	::cPfxCab	:= PrefixoCpo("SF1")	
	::cPfxIt	:= PrefixoCpo("SD1")			
	DbSelectArea("SF1")
	WHILE SF1->F1_DOC >= self:cDocDe .AND. SF1->F1_DOC <= self:cDocAte .AND. .NOT. EOF()
		IF SF1->F1_SERIE <> self:cSerie
			SELECT SF1
			SKIP
			LOOP
		END         
		
		//Only Supported Document Types
	    If ! TRIM(SF1->F1_ESPECIE)$self:cDocType	       
	    	SKIP
	    	LOOP        	    	
	    EndIf  	  
	    
	    ::initialize()
	    EVAL(&("{|| self:print"+TRIM(SF1->F1_ESPECIE)+"() }"))    	                                                                         
		
		SELECT SF1
		SKIP
	END	

RETURN                       
                 
//Prints invoice type document
METHOD printNF() CLASS FACAUS
	
	self:header()	    	       	
	self:printItems()	
	self:footer(.T.) 		
		
RETURN

//prints adjustment note debit
METHOD printNDC() CLASS FACAUS
	
	self:header()	    	       	
	self:note()
	self:printItems()	
	self:footer(.T.) 		
		
RETURN  

//prints adjustment note credit
METHOD printNCC() CLASS FACAUS
	
	self:header()
	self:note()	    	       	
	self:printItems()	
	self:footer(.T.) 		
		
RETURN    

//initialize common variables from invoice being generated
METHOD initialize() CLASS FACAUS
		
	Local cCostumer	:= Iif(::cPfxCab=="F2",SF2->F2_CLIENTE,SF1->F1_FORNECE) 
	Local cUnit		:= &(::cAliasCab+"->"+::cPfxCab+"_LOJA")

	//Costumer Data	
	DbSelectArea("SA1")
	DbSetOrder(1)
	If !MsSeek(XFilial("SA1")+cCostumer+cUnit)
		msgAlert("Couldn't Find Costumer/Unit: "+cCostumer+"/"+cUnit+" For Document: "+&(::cAliasCab+"->"+::cPfxCab+"_DOC")+"/"+&(::cAliasCab+"->"+::cPfxCab+"_SERIE"))	
	EndIf        

	//Company Data	
	DbSelectArea("SM0")
	MsSeek(cEmpAnt+cFilAnt)		

	//Initialize
	::nSubTotal	:= 0
	::nTotalGST	:= 0
	::nTotal	:= 0 
	::nPagina	:= 1 
	
	//For Adjustment Notes there's some space for "notes" field
	If Trim(&(::cAliasCab+"->"+::cPfxCab+"_ESPECIE")) $ "NCC|NDC"
		::nIniItens  := 1000		
	Else
		::nIniItens  := 700	
	EndIf           
	::nLinhasPag := Int((self:nFimItens - self:nIniItens) / self:nEspLinha) - 1 	
	
RETURN  

//Prints Document type
METHOD printType(cEsp) CLASS FACAUS

	Local cText
	
	Do Case
		Case cEsp == "NF"
			cText := Iif(&(::cAliasCab+"->"+::cPfxCab+"_BASIMP1") > 0,"TAX ","")+"Invoice No. "				
		Case cEsp == "NDC"
			cText := "Adjustment Note Debit No."							
		Case cEsp == "NCC"
			cText := "Adjustment Note Credit No."									
	EndCase    
	::oPrint:Say(150, 210*::nFatorCampo,cText,::oCorNew10B,,CLR_BLACK,,2)     
	
RETURN

//prints note field for adjustment notes.
METHOD note() CLASS FACAUS   
//User Function FacDomObs(oPrinter,cStr,oFont,nTop,nLeft,nBottom,nRight,lBox,lTrunc,nEsp,nEspLinha,nCorText,nAlign)
    
    Local nTop		:= 750 
    Local nLeft		:= ::nFatorCampo*15
    Local nBottom	:= ::nIniItens - ::nEspLinha
    Local nRight	:= ::nFatorCampo*240
	Local nWidth
	Local nHeight
	Local nWfont
	Local nHfont                       
	Local nPosW
	Local nPosH    
	Local aWords
	Local nI      
	Local cLinStr	:= ""
	Local nLenC 	:= 0
	Local cStr		:= &(::cAliasCab+"->"+::cPfxCab+"_OBS")
	Local lTrunc	:= .T.                                             
	Local nEsp		:= 15 //default space        
	Local nEspLinha	:= 15 //default space
	Local nCorText	:= CLR_BLACK 
	Local nAlign	:= 0
		
	::oPrint:Say(700,::oPrint:nHorzRes()/2,"NOTE", ::oCorNew10B,50,CLR_BLUE,,2)	
//	U_FacDomObs(oPrint,&(cAliasSF+"->"+cPfxSF+"_OBS"),oFont1,nIniItens + 350 ,200 ,nIniItens + 750 , oPrint:nHorzRes() -200)

	::oPrint:Box(nTop,nLeft,nBottom,nRight)	 

	nWidth := nRight - nLeft - (nEsp*2)
	nHeight:= nBottom - nTop - (nEspLinha*2) 	
	aWords := StrTokArr(cStr," ")
	nPosW := nLeft  + nEsp
	nPosH := nTop + nEsp

	nLenC := Int(nWidth/18)	

	For nI :=1 to len(aWords)	                     	
		nWfont := Len(cLinStr+iif(nI!=1," ","")+aWords[nI])
		nHfont := nEspLinha
		If (nWfont >= nLenC)		
			::oPrint:Say(nPosH,nPosW,cLinStr,::oCorNew10,nWidth,nCorText,,nAlign)					
			nPosH += nHfont + nEspLinha			
			If (lTrunc .AND. nPosH > nTop+nHeight)
				Exit
			EndIf					
			cLinStr := aWords[nI]				
		Else
			cLinStr += " "+aWords[nI]		
			If (nI == len(aWords))
				::oPrint:Say(nPosH,nPosW,cLinStr,::oCorNew10,,nCorText,,nAlign)									
			EndIf
		EndIf	 		
	Next		
	
RETURN

//print items of invoices/adjustment notes
METHOD printItems() CLASS FACAUS  

	Local cCostumer	:= Iif(::cPfxCab=="F2","_CLIENTE","_FORNECE") 
	Local cVlrUnit	:= Iif(::cPfxCab=="F2","_PRCVEN","_VUNIT")	
	Local nLinha 	:= 1           
	Local nVlrUnit
	Local nVlrSubt
	Local nVlrGST 
	Local nVlrTotal 
	 
	DbSelectArea(::cAliasIt)
	DbSetOrder(IIf(::cAliasIt == "SD1",1,3))
	MsSeek(xFILIAL(::cAliasIt)+&(::cAliasCab+"->"+::cPfxCab+"_DOC")+&(::cAliasCab+"->"+::cPfxCab+"_SERIE")+&(::cAliasCab+"->"+::cPfxCab+cCostumer)+&(::cAliasCab+"->"+::cPfxCab+"_LOJA"))	
	
	WHILE &(::cAliasIt+"->"+::cPfxIt+"_DOC") == &(::cAliasCab+"->"+::cPfxCab+"_DOC") .AND. &(::cAliasIt+"->"+::cPfxIt+"_SERIE") == &(::cAliasCab+"->"+::cPfxCab+"_SERIE") .AND. &(::cAliasIt+"->"+::cPfxIt+cCostumer) == &(::cAliasCab+"->"+::cPfxCab+cCostumer) ;
	.AND. &(::cAliasIt+"->"+::cPfxIt+"_LOJA") == &(::cAliasCab+"->"+::cPfxCab+"_LOJA") .AND. .NOT. EOF()  

		// 7 Lines for totals      
		If (nLinha == (::nLinhasPag -7))
			::footer() 					            						
			nLinha := 1	
			::nPagina++           			
			::header()	    	       							
		EndIf               
		
		//Items Header			
		If nLinha == 1
			::oPrint:Say(::nIniItens	,::nFatorCampo*015,"CODE",::oCorNew10B,,CLR_BLACK,,)  //150 - 300
			::oPrint:Say(::nIniItens	,::nFatorCampo*059,"QTY",::oCorNew10B,,CLR_BLACK,,1)    //450 - 150
			::oPrint:Say(::nIniItens	,::nFatorCampo*060,"MEASURE",::oCorNew10B,,CLR_BLACK,,)  //600  150  
			::oPrint:Say(::nIniItens+30,::nFatorCampo*060,"UNIT",::oCorNew10B,,CLR_BLACK,,)        
			::oPrint:Say(::nIniItens	,::nFatorCampo*110,"DESCRIPTION",::oCorNew10B,,CLR_BLACK,,2) //1125 - 800      
			::oPrint:Say(::nIniItens	,::nFatorCampo*175,"PRICE",::oCorNew10B,,CLR_BLACK,,1)       //1500 - 200  
			::oPrint:Say(::nIniItens+30,::nFatorCampo*175,"(INC. GST)",::oCorNew10B,,CLR_BLACK,,1)  
			::oPrint:Say(::nIniItens	,::nFatorCampo*200,"SUBTOTAL",::oCorNew10B,,CLR_BLACK,,1)      //1750 - 250
			::oPrint:Say(::nIniItens	,::nFatorCampo*220,"GST",::oCorNew10B,,CLR_BLACK,,1)        //2000 - 200
			::oPrint:Say(::nIniItens	,::nFatorCampo*240,"TOTAL",::oCorNew10B,,CLR_BLACK,,1)        //2250 - 200
			    
			::oPrint:Line(::nIniItens+80,::nFatorCampo*15,::nIniItens+80,::nFatorCampo*240)		
		EndIf
		
			
		::nPos := ::nIniItens+120+((nLinha-1)*::nEspLinha) 
	
		//Search Description at Products Table	
		DbSelectArea("SB1")
		DbSetOrder(1)
		MsSeek(xFILIAL("SB1")+&(::cAliasIt+"->"+::cPfxIt+"_COD"))
	    	  
		::oPrint:Say(::nPos,::nFatorCampo*15,&(::cAliasIt+"->"+::cPfxIt+"_COD"),::oCorNew10,,CLR_BLACK,,)
		::oPrint:Say(::nPos,::nFatorCampo*59,TransForm(&(::cAliasIt+"->"+::cPfxIt+"_QUANT"),PesqPict(::cAliasIt,::cPfxIt+"_QUANT")),::oCorNew10,,CLR_BLACK,,1)    
		::oPrint:Say(::nPos,::nFatorCampo*60,&(::cAliasIt+"->"+::cPfxIt+"_UM"),::oCorNew10,,CLR_BLACK,,)      
		::oPrint:Say(::nPos,::nFatorCampo*75,SB1->B1_DESC,::oCorNew10,,CLR_BLACK,,)  
		
		nVlrUnit := &(::cAliasIt+"->"+::cPfxIt+cVlrUnit)      
		::oPrint:Say(::nPos,::nFatorCampo*175,TransForm(nVlrUnit,PesqPict(::cAliasIt,::cPfxIt+cVlrUnit)),::oCorNew10,,CLR_BLACK,,1)  
		
		nVlrSubt := &(::cAliasIt+"->"+::cPfxIt+"_BASIMP1") 
		If nVlrSubt ==0
			nVlrSubt := &(::cAliasIt+"->"+::cPfxIt+"_TOTAL")		
		EndIf
		::oPrint:Say(::nPos,::nFatorCampo*200,TransForm(nVlrSubt,PesqPict("SD2","D2_PRCVEN")),::oCorNew10,,CLR_BLACK,,1)
	
		nVlrGST := &(::cAliasIt+"->"+::cPfxIt+"_VALIMP1")      	      	
		::oPrint:Say(::nPos,::nFatorCampo*220,iif(nVlrGST==0," ",TransForm(nVlrGST,PesqPict("SD2","D2_PRCVEN"))),::oCorNew10,,CLR_BLACK,,1)
	
		nVlrTotal := &(::cAliasIt+"->"+::cPfxIt+"_TOTAL") 
		::oPrint:Say(::nPos,::nFatorCampo*240,TransForm(nVlrTotal,PesqPict(::cAliasIt,::cPfxIt+"_TOTAL")),::oCorNew10,,CLR_BLACK,,1)
		nLinha++   		
  
		//SubTotais  	
		::nSubTotal	+= nVlrSubt
		::nTotalGST	+= nVlrGST
		::nTotal	+= nVlrTotal	               
		(::cAliasIt)->(DbSkip())	                            
	End

DbSelectArea(::cAliasCab)

RETURN

//prints header
METHOD header() CLASS FACAUS 
	Local oFontNomeEmpresa	:= TFont():New('Courier New',,-18,,.T.,,,,,.F.,.F.)
	Local aArea				:= getArea()   
	Local nLinCost			:= 350		             	
	
	::oPrint:StartPage()
	                
	//Cabecalho
	::oPrint:Say(50,  ::oPrint:nHorzRes()/2,Trim(FWFilRazSocial()), oFontNomeEmpresa,50,CLR_BLUE,,2)
	::oPrint:Say(120, ::oPrint:nHorzRes()/2,Trim(FWFilialName())  , oFontNomeEmpresa,50,CLR_BLACK,,2)
	::oPrint:Say(200, 15*::nFatorCampo,"ORIGINAL", ::oCorNew10,50,CLR_BLACK,,0)
	::oPrint:Say(200, ::oPrint:nHorzRes()/2,Trim(SM0->M0_ENDENT)+","+Trim(SM0->M0_CIDENT)+","+Trim(SM0->M0_ESTENT)+" "+Trim(SM0->M0_CEPENT), ::oCorNew10,50,CLR_BLACK,,2)
	::oPrint:Say(250, ::oPrint:nHorzRes()/2,"Tel: "+SM0->M0_TEL+" Fax: "+SM0->M0_FAX, ::oCorNew10,50,CLR_BLACK,,2)
	::oPrint:Say(300, ::oPrint:nHorzRes()/2,Trim(RetTitle("A1_CGC"))+": "+SM0->M0_CGC, oFontNomeEmpresa,50,CLR_BLACK,,2)
	restArea(aArea)
	//::oPrint:Say(150, 210*::nFatorCampo,"Invoice Number",::oCorNew10B,,CLR_BLACK,,2)      
	//Print Type on header
    ::printType(TRIM(&(::cAliasCab+"->"+::cPfxCab+"_ESPECIE")))
    	
	::oPrint:Say(200, 210*::nFatorCampo,&(::cAliasCab+"->"+::cPfxCab+"_DOC")+" "+&(::cAliasCab+"->"+::cPfxCab+"_SERIE"),::oCorNew10B,100,CLR_BLACK,,2)
	::oPrint:Say(350, 240*::nFatorCampo,"Date: "+dToC(&(::cAliasCab+"->"+::cPfxCab+"_EMISSAO")), ::oCorNew10,50,CLR_BLACK,,1)
	::oPrint:Say(350, 15*::nFatorCampo,"To: ", ::oCorNew10,50,CLR_BLACK,,2)  	
	
	::oPrint:Say(nLinCost, 20*::nFatorCampo,Trim(SA1->A1_NOME), ::oCorNew10,50,CLR_BLACK,,0)  		
	nLinCost += ::nEspLinha	
	If !Empty(SA1->A1_CGC)
		::oPrint:Say(nLinCost, 20*::nFatorCampo,"ABN: "+TransForm(Trim(SA1->A1_CGC),PesqPict("SA1","A1_CGC")), ::oCorNew10,50,CLR_BLACK,,0)	
		nLinCost += ::nEspLinha
	EndIf			  
	::oPrint:Say(nLinCost, 20*::nFatorCampo,TRIM(SA1->A1_END), ::oCorNew10,50,CLR_BLACK,,0)		
	nLinCost += ::nEspLinha
	::oPrint:Say(nLinCost, 20*::nFatorCampo,TRIM(SA1->A1_MUN)+", "+TRIM(SA1->A1_EST)+", "+TRIM(SA1->A1_CEP), ::oCorNew10,50,CLR_BLACK,,0)							
		
RETURN
               
//prints subtotals

METHOD subTotals() CLASS FACAUS    
	Local nSubTotal	:= 0
	Local nTotalGST	:= 0
	Local nTotal	:= 0
	Local aRet		:= {NIL,NIL,NIL}
	                                                            
	nTotal		:= &(::cAliasCab+"->"+::cPfxCab+"_VALBRUT")
	nSubTotal	:= &(::cAliasCab+"->"+::cPfxCab+"_BASIMP1")
	If nSubTotal == 0
		nSubTotal := nTotal	
	Else
		nTotalGST := &(::cAliasCab+"->"+::cPfxCab+"_VALIMP1")		
	EndIf                                                   	

	::nPos := ::nPos + ::nEspLinha
	  
	::oPrint:Say(::nPos,::nFatorCampo*200,TransForm(nSubTotal	,PesqPict("SD2","D2_PRCVEN")),::oCorNew10,,CLR_BLACK,,1)  
	::oPrint:Say(::nPos,::nFatorCampo*220,TransForm(nTotalGST	,PesqPict("SD2","D2_PRCVEN")),::oCorNew10,,CLR_BLACK,,1)
	::oPrint:Say(::nPos,::nFatorCampo*240,TransForm(nTotal		,PesqPict("SD2","D2_PRCVEN")),::oCorNew10,,CLR_BLACK,,1)
	                 
	aRet[1] := nSubTotal
	aRet[2] := nTotalGST		
	aRet[3] := nTotal
	  
RETURN aRet

//prints totals
METHOD totals(lLast) CLASS FACAUS       

	Local aRet := ::subTotals()

	//Just print totals at the last page.
	If lLast	   
	
		::nPos := ::nPos + ::nEspLinha + ::nEspLinha
			  
		::oPrint:Say(::nPos,::nFatorCampo*220,"SubTotal",::oCorNew10B,,CLR_BLACK,,1)
		::oPrint:Say(::nPos,::nFatorCampo*240,TransForm(aRet[1],PesqPict("SD2","D2_PRCVEN")),::oCorNew10,,CLR_BLACK,,1)  
		::nPos := ::nPos + ::nEspLinha            
		::oPrint:Say(::nPos,::nFatorCampo*220,"GST",::oCorNew10B,,CLR_BLACK,,1)
		::oPrint:Say(::nPos,::nFatorCampo*240,TransForm(aRet[2],PesqPict("SD2","D2_PRCVEN")),::oCorNew10,,CLR_BLACK,,1)  
		::nPos := ::nPos + ::nEspLinha              
		::oPrint:Say(::nPos,::nFatorCampo*220,"Total Incl. GST",::oCorNew10B,,CLR_BLACK,,1)  
		::oPrint:Say(::nPos,::nFatorCampo*240,TransForm(aRet[3],PesqPict("SD2","D2_PRCVEN")),::oCorNew10,,CLR_BLACK,,1)
	
		If aRet[2] == 0
			::nPos := ::nPos + ::nEspLinha              
			::nPos := ::nPos + ::nEspLinha              	
			::oPrint:Say(::nPos,::nFatorCampo*240,"No GST has been charged",::oCorNew10B,,CLR_BLACK,,1)  
		EndIf
	EndIf
			
RETURN
               
//footer
METHOD footer(lLast) CLASS FACAUS
	Default lLast := .F.

    ::totals(lLast)
	::oPrint:EndPage()
	
RETURN

//user function called by menu that initiates generation
USER FUNCTION FACAUS
	oPrt := FACAUS():New() 
Return
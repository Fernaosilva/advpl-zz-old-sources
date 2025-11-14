/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FACDOM    ºAutor     ³Vendas CRM                   ³Microsiga | Data 03/03/11º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impresion Facturas Rep. Dom.                                                º±±
±±º          ³                                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Impresion Facturas Rep. Dom.                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#include "TOTVS.CH"

User Function FacDomObs(oPrinter,cStr,oFont,nTop,nLeft,nBottom,nRight,lBox,lTrunc,nEsp,nEspLinha,nCorText,nAlign)
Local nWidth
Local nHeight
Local nWfont
Local nHfont                       
Local nPosW
Local nPosH    
Local aWords
Local nI      
Local cLinStr := ""
Local nLenC := 0

Default lBox := .T.
Default lTrunc := .T.                                             
Default nEsp := 15 //Espacamiento padrao        
Default nEspLinha := 15 //Espacamiento padrao
Default nCorText := CLR_BLACK 
Default nAlign := 0

If lBox
	oPrinter:Box(nTop,nLeft,nBottom,nRight)
EndIf		 

nWidth := nRight - nLeft - (nEsp*2)
nHeight:= nBottom - nTop - (nEspLinha*2) 	
aWords := StrTokArr(cStr," ")
nPosW := nLeft  + nEsp
nPosH := nTop + nEsp

nLenC := 95	

For nI :=1 to len(aWords)	                     	
	nWfont := Len(cLinStr+iif(nI!=1," ","")+aWords[nI])
	nHfont := nEspLinha
	If (nWfont >= nLenC)		
		oPrinter:Say(nPosH,nPosW,cLinStr,oFont,nWidth,nCorText,,nAlign)					
		nPosH += nHfont + nEspLinha			
		If (lTrunc .AND. nPosH > nTop+nHeight)
			Exit
		EndIf					
		cLinStr := aWords[nI]				
	Else
		cLinStr += " "+aWords[nI]		
		If (nI == len(aWords))
			oPrinter:Say(nPosH,nPosW,cLinStr,oFont,,nCorText,,nAlign)									
		EndIf
	EndIf	 		
Next	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACDOM      ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada para Impresion Facturas Rep. Dom                    ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FACDOM()  
Private oPrint
Private oFont1
Private oFont2
Private oFont3
Private oFont4  
Private aFilial 
Private nPagina   
Private nIniItens := 700
Private nFimItens
Private nEspLinha := 35
Private nLinhasPag   
Private aItens
Private aSubTot             
Private aTot
Private nPos          
Private nFatorCampo := 0
Private lISC := .F.
Private lCliente := .T.
Private lDebito := .F.
Private lCredito := .F.
Private cTipo
Private aNCFrelnum	
    
cPerg:="FACDOM"
PERGUNTE(cPerg,.T.)                   
	
DbSelectArea("SF2")
DbSetOrder(1)
DbSeek(xFilial("SF2")+mv_par01,.T.)

oPrint := TMSPrinter():New("FACTURAS") 		
  
oPrint:SetPortrait()
oPrint:Setup()                         

//Posicionamento baseado em 2550 de horizontal
//Ajuste Proporcional  x = 10 * novares / 2550
//Para 2550 - 10 = 1 divisao         
nFatorCampo := Int((oPrint:nHorzRes() * 10 )/ 2550) 
nFimItens := oPrint:nVertRes() - 200
nLinhasPag := Int((nFimItens - nIniItens) / nEspLinha) - 1 

oFont1 := TFont():New('Courier New',,-10,,.T.,,,,,.F.,.F.)
oFont2 := TFont():New('Courier New',,-10,,.F.,,,,,.F.,.F.)    
oFont3 := TFont():New('Courier New',,-20,,.T.,,,,,.F.,.F.)  
oFont4 := TFont():New('Courier New',,-18,,.T.,,,,,.F.,.F.)
    oFont5 := TFont():New('Courier New',,-12,,.T.,,,,,.F.,.F.)	  
  
    
aFilial := FWArrFilAtu()    	

WHILE SF2->F2_DOC >= MV_PAR01 .AND. SF2->F2_DOC <= MV_PAR02 .AND. .NOT. EOF()
	IF SF2->F2_SERIE <> MV_PAR03
		SELECT SF2
		SKIP
		LOOP
	END         
	
        //Filtro Para Imprimir apenas o Tipo de Nota Correto
    If (MV_PAR04 == 3 .AND. SF2->F2_ESPECIE != "NDC") .OR. ;
       (MV_PAR04 == 4 .AND. SF2->F2_ESPECIE != "NCE") .OR. ;
       (MV_PAR04 != 3 .AND. MV_PAR04 != 4 .AND. TRIM(SF2->F2_ESPECIE)$'NDC|NCE')	       
    	SKIP
    	LOOP        	    	
    EndIf  	  
    	                                                                         
	U_FACDOMPRT(MV_PAR04) 	    
	
	SELECT SF2
	SKIP				
END 

   
If mv_par04 == 4
	DbSelectArea("SF1")
	DbSetOrder(1)
	DbSeek(xFilial("SF1")+mv_par01,.T.)
	
	WHILE SF1->F1_DOC >= MV_PAR01 .AND. SF1->F1_DOC <= MV_PAR02 .AND. .NOT. EOF()
        //Filtro Para Imprimir apenas o Tipo de Nota Correto
		IF SF1->F1_SERIE <> MV_PAR03 .OR. TRIM(SF1->F1_ESPECIE) <> 'NCC'
			SELECT SF1
			SKIP
			LOOP
		END         
	    	                                                                         
		U_FACDOMPRT(MV_PAR04) 	    
		
		SELECT SF1
		SKIP				
	End 
EndIf

oPrint:Preview() 	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACDOMPRT   ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime facturas en funcion del tipo                       ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function FACDOMPRT(nTipoNota)  
Local cITBIS := ""
Local nISC := 0
Local cVar
aItens := {}
aTot := {0,0,0,0,0,0}
aNCFrelnum := {}
cNumArea   := Iif(GetArea()[1]=='SF1',"1","2")
cPfxSD     := "D"+cNumArea                     
cPfxSF     := "F"+cNumArea                     
cAliasSD   := "S"+cPfxSD
cAliasSF   := "S"+cPfxSF
cCpoCli    := Iif(cNumArea=="1","_FORNECE","_CLIENTE")

Do Case
	Case nTipoNota == 1
	    //ISC soh para nota com credito fiscal
	  	lISC := .T.		
	  	cTipo := "FACTURA VALIDA PARA CRÉDITO FISCAL"
	Case nTipoNota == 2
	    //Cliente nao imprime em cons. final
	  	lCliente := .F.
	  	cTipo := "FACTURA PARA CONSUMIDOR FINAL"		  	
	Case nTipoNota == 3
	  	cTipo := "NOTA DE DEBITO"
	  	lDebito := .T.		  			  	
	Case nTipoNota == 4
	  	cTipo := "NOTA DE CREDITO"		  			  	
	  	lCredito := .T.
	Case nTipoNota == 5
	  	cTipo := "GUBERNAMENTAL"		  			  			  	
EndCase 
//Itens da Nota  

If cAliasSD == "SD1"
	SELECT SD1
	SET ORDER TO 1
Else 
	SELECT SD2
	SET ORDER TO 3
EndIf
SEEK xFILIAL(cAliasSD)+&(cAliasSF+"->"+cPfxSF+"_DOC")+&(cAliasSF+"->"+cPfxSF+"_SERIE")+&(cAliasSF+"->"+cPfxSF+cCpoCli)+&(cAliasSF+"->"+cPfxSF+"_LOJA")

WHILE &(cAliasSD+"->"+cPfxSD+"_DOC") == &(cAliasSF+"->"+cPfxSF+"_DOC") .AND. &(cAliasSD+"->"+cPfxSD+"_SERIE") == &(cAliasSF+"->"+cPfxSF+"_SERIE") .AND. &(cAliasSD+"->"+cPfxSD+cCpoCli) == &(cAliasSF+"->"+cPfxSF+cCpoCli) ;
     .AND. &(cAliasSD+"->"+cPfxSD+"_LOJA") == &(cAliasSF+"->"+cPfxSF+"_LOJA") .AND. .NOT. EOF()  	        

	If lDebito .OR. lCredito   									    
		If (Trim(&(cAliasSD+"->"+cPfxSD+"_NFORI")) != "" .AND. AScanX(aNCFrelnum, {|x,y|x[1]==&(cAliasSD+"->"+cPfxSD+"_NFORI") .And. x[2]==&(cAliasSD+"->"+cPfxSD+"_SERIORI")})==0)
			Aadd(aNCFrelnum,{&(cAliasSD+"->"+cPfxSD+"_NFORI"),&(cAliasSD+"->"+cPfxSD+"_SERIORI"),&(cAliasSF+"->"+cPfxSF+"_NCF")})							
		EndIF
	Else 			  		   
		SELECT SB1
		SET ORDER TO 1
		SEEK xFILIAL("SB1")+&(cAliasSD+"->"+cPfxSD+"_COD")

		cITBIS := U_FacDOMIMP(&(cAliasSD+"->"+cPfxSD+"_TES"),'ITB')		          
		cVar := cPfxSD+"_PRCVEN" //cPfxSD+"_PRUNIT"
		If (!lISC)
		    //1 - Cod, 2 - "E" para exento ITBIS, 3 - Cant, 4 - UM, 5 - Desc, 6 - Precio Sin ITBIS, 7 - Importe, 8 - ITBIS, 9 - TOTAL			    			    
			Aadd(aItens,{&(cAliasSD+"->"+cPfxSD+"_COD"),iif(cITBIS=="","E",""),&(cAliasSD+"->"+cPfxSD+"_QUANT"),&(cAliasSD+"->"+cPfxSD+"_UM"),SB1->B1_DESC,&(cAliasSD+"->"+cVar),(&(cAliasSD+"->"+cVar)*&(cAliasSD+"->"+cPfxSD+"_QUANT")),Val(cITBIS),&(cAliasSD+"->"+cPfxSD+"_TOTAL")+Val(cITBIS)})  
		Else 
			nISC := Val(U_FacDOMIMP(&(cAliasSD+"->"+cPfxSD+"_TES"),'ISC'))		          
		    //1 - Cod, 2 - "E" para exento ITBIS, 3 - Cant,4 - Desc, 5 - Precio Sin ITBIS, 6 - Importe, 7 - ISC, 8 - ITBIS, 9 - TOTAL		
			Aadd(aItens,{&(cAliasSD+"->"+cPfxSD+"_COD"),iif(cITBIS=="","E",""),&(cAliasSD+"->"+cPfxSD+"_QUANT"),SB1->B1_DESC,&(cAliasSD+"->"+cVar),(&(cAliasSD+"->"+cVar)*&(cAliasSD+"->"+cPfxSD+"_QUANT")),nISC,Val(cITBIS),&(cAliasSD+"->"+cPfxSD+"_TOTAL")+Val(cITBIS)+nISC})
		EndIf
	EndIf
					
	SELECT &cAliasSD
	SKIP
END                  

U_FacPag(1)
             
U_FacEndPg(.T.)
  
Return          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACPAG      ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Nueva Pagina                                               ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacPag(nPag)
nPagina := nPag
                           
    
oPrint:StartPage()
      
//Cabecalho da Nota  
U_FacCab()          

//Tipo da Nota  
U_FacTipo()
   
//Rodape
U_FacRod() 
  
//Cab Itens
If (lDebito .OR. lCredito)
	U_FacDc()		
Else
	If (lISC)
		U_FacCItIsc()  
	Else
		U_FacCIt()
	EndIf
    
	aSubTot := {0,0,0,0}
  
	if (nPag == 1)
		//Itens da Nota 	  
		If (lISC)
			U_FacItIsc()  
		Else
			U_FacIt()		  
		EndIf          	  	        	  
	EndIf
EndIf
		  	       
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACDC       ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cuerpo de notas de debito y credito                        ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacDc()
Local nRegSF
Local nCt     
Local nLinha := 1 
nEspLinha := 50
oPrint:Say(nIniItens + 300 ,200 ,"DESCRIPCION", oFont5,50,CLR_BLACK,,0)
U_FacDomObs(oPrint,&(cAliasSF+"->"+cPfxSF+"_OBS"),oFont1,nIniItens + 350 ,200 ,nIniItens + 750 , oPrint:nHorzRes() -200)

oPrint:Say(nIniItens + 850 ,oPrint:nHorzRes() -500 ,"TOTAL", oFont1,50,CLR_BLACK,,1)
oPrint:Say(nIniItens + 850 ,oPrint:nHorzRes() -200 ,TransForm(&(cAliasSF+"->"+cPfxSF+"_VALBRUT"),PesqPict(cAliasSF,cPfxSF+"_VALBRUT")), oFont1,50,CLR_BLACK,,1)	

oPrint:Box(nIniItens + 900 ,200 ,nIniItens + 900 + nEspLinha, oPrint:nHorzRes()/2)			
oPrint:Line(nIniItens+ 900, Int(oPrint:nHorzRes()/4), nIniItens + 900 + nEspLinha, Int(oPrint:nHorzRes()/4))
oPrint:Say(nIniItens + 915 ,210,"NCF ATECTADO", oFont1,50,CLR_BLACK,,0)	
oPrint:Say(nIniItens + 910 ,oPrint:nHorzRes()/4 + 110,"FECHA", oFont1,50,CLR_BLACK,,0)                                        	

nRegSF := SF2->(RecNo())	
DbSelectArea("SF2")
DbSetOrder(1)

If Len(aNCFrelnum) >= 1 
	For nCt:=1 to Len(aNCFrelnum)                                       
		oPrint:Box(nIniItens + 900 + (nEspLinha * nCt) * nLinha,200 ,nIniItens + 900 + (nEspLinha * (nCt+1))  * nLinha, oPrint:nHorzRes()/2)//Cria "tabela" com meia paginda de largura			
		oPrint:Line(nIniItens+ 900 + (nEspLinha * nCt) * nLinha, Int(oPrint:nHorzRes()/4), nIniItens + 900 + (nEspLinha * (nCt+1))  * nLinha, Int(oPrint:nHorzRes()/4))						
		IF MsSeek(xFilial("SF2")+aNCFrelnum[nCt][1]+aNCFrelnum[nCt][2]+&(cAliasSF+"->"+cPfxSF+cCpoCli)+&(cAliasSF+"->"+cPfxSF+"_LOJA"))                                                                                                                       
			oPrint:Say(nIniItens + 910 + (nEspLinha * nCt) * nLinha,210,SF2->F2_NCF, oFont1,50,CLR_BLACK,,0)						
			oPrint:Say(nIniItens + 910 + (nEspLinha * nCt) * nLinha,oPrint:nHorzRes()/4 + 110,dToC(SF2->F2_EMISSAO), oFont1,50,CLR_BLACK,,0)				
		Else
			Alert("No se ha encontrado NCF Afectado "+aNCFrelnum[nCt][1]+" "+aNCFrelnum[nCt][2])			
		EndIf
	Next
Else
	Alert("No se ha encontrado NCF Afectado para "+&(cAliasSF+"->"+cPfxSF+"_SERIE")+" "+&(cAliasSF+"->"+cPfxSF+"_DOC"))
EndIf 
SF2->(MsGoTo(nRegSF))      

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACCAB      ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cabecera de Facturas                                       ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacCab()
Local oFontNomeEmpresa	:= TFont():New('Courier New',,-18,,.T.,,,,,.F.,.F.)
Local oFontNormal 		:= TFont():New('Courier New',,-10,,.F.,,,,,.F.,.F.)
Local aArea
                
//Cabecalho
oPrint:Say(50, oPrint:nHorzRes()/2,Trim(FWFilRazSocial()), oFontNomeEmpresa,50,CLR_BLUE,,2)
oPrint:Say(120, oPrint:nHorzRes()/2,Trim(FWFilialName()), oFontNomeEmpresa,50,CLR_BLACK,,2)
oPrint:Say(200, 15*nFatorCampo,"ORIGINAL", oFontNormal,50,CLR_BLACK,,0) 
aArea := GetArea()
DbSelectArea("SM0")
MsSeek(cEmpAnt+cFilAnt)
oPrint:Say(200, oPrint:nHorzRes()/2,Trim(SM0->M0_ENDENT)+","+Trim(SM0->M0_CIDENT)+","+Trim(SM0->M0_ESTENT)+", R.D.", oFontNormal,50,CLR_BLACK,,2)
oPrint:Say(250, oPrint:nHorzRes()/2,"Tel: "+SM0->M0_TEL+" Fax: "+SM0->M0_FAX, oFontNormal,50,CLR_BLACK,,2)
oPrint:Say(300, oPrint:nHorzRes()/2,"RNC: "+SM0->M0_CGC, oFontNormal,50,CLR_BLACK,,2)
restArea(aArea)
oPrint:Say(150, 210*nFatorCampo,"No. de Factura",oFont1,,CLR_BLACK,,2)     
oPrint:Say(200, 210*nFatorCampo,iif(lCredito .OR. lDebito,&(cAliasSF+"->"+cPfxSF+"_SERIE"),"")+&(cAliasSF+"->"+cPfxSF+"_DOC"),oFont1,100,CLR_BLACK,,2)   
oPrint:Say(350, 240*nFatorCampo,"Fecha de Emision: "+dToC(&(cAliasSF+"->"+cPfxSF+"_EMISSAO")), oFontNormal,50,CLR_BLACK,,1)
oPrint:Say(400, 240*nFatorCampo,"NCF: "+&(cAliasSF+"->"+cPfxSF+"_NCF"), oFontNormal,50,CLR_BLACK,,1)  
  
Return                                                                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACTIPO     ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tipo y informacion del cliente para impresion             ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacTipo()
oPrint:Say(450,Int(oPrint:nHorzRes()/2),cTipo,oFont1,,CLR_BLACK,,2)
If lCliente                                                             
	SELECT SA1  // CLIENTES
	SEEK xFILIAL("SA1")+&(cAliasSF+"->"+cPfxSF+cCpoCli)+&(cAliasSF+"->"+cPfxSF+"_LOJA")  
	oPrint:Say(500,15*nFatorCampo,"NOMBRE O RAZÓN SOCIAL DEL CLIENTE: "+SA1->A1_NOME,oFont2,,CLR_BLACK,,)     
	oPrint:Say(530,15*nFatorCampo,"RNC CLIENTE: "+SA1->A1_CGC,oFont2,,CLR_BLACK,,) 
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACIT       ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Items de Factura sin ISC                                   ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacIt()
Local nLinha := 1  
Local nI
 
U_FacCIt()

For nI := 1 to Len(aItens) 
	nPos := nIniItens+((nLinha-1)*nEspLinha)
    	  
	oPrint:Say(nPos,nFatorCampo*15,aItens[nI][1],oFont2,,CLR_BLACK,,)
	oPrint:Say(nPos,nFatorCampo*40,aItens[nI][2],oFont2,,CLR_BLACK,,2)    	  
	oPrint:Say(nPos,nFatorCampo*59,TransForm(aItens[nI][3],PesqPict(cAliasSD,cPfxSD+"_QUANT")),oFont2,,CLR_BLACK,,1)    
	oPrint:Say(nPos,nFatorCampo*60,aItens[nI][4],oFont2,,CLR_BLACK,,)      
	oPrint:Say(nPos,nFatorCampo*75,aItens[nI][5],oFont2,,CLR_BLACK,,)        
	oPrint:Say(nPos,nFatorCampo*175,TransForm(aItens[nI][6],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont2,,CLR_BLACK,,1)  
	oPrint:Say(nPos,nFatorCampo*200,TransForm(aItens[nI][7],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont2,,CLR_BLACK,,1)
	oPrint:Say(nPos,nFatorCampo*220,iif(aItens[nI][2]=="E","-",TransForm(aItens[nI][8],PesqPict(cAliasSD,cPfxSD+"_PRCVEN"))),oFont2,,CLR_BLACK,,1)
	oPrint:Say(nPos,nFatorCampo*240,TransForm(aItens[nI][9],PesqPict(cAliasSD,cPfxSD+"_TOTAL")),oFont2,,CLR_BLACK,,1)
	nLinha++	 
      
	//SubTotais
	aSubTot[1] := aSubTot[1] + aItens[nI][7]
	aSubTot[2] := aSubTot[2] + aItens[nI][8]
	aSubTot[3] := aSubTot[3] + aItens[nI][9] 

	//Totais 	  	  
	If (aItens[nI][2] == "E")             	  
		//Total Exento ITBIS
		aTot[1] := aTot[1] + aItens[nI][7]	  
	Else     
		//Total Gravado ITBIS
		aTot[2] := aTot[2] + aItens[nI][7]
	EndIf                
	//Total ITBIS
	aTot[3] := aTot[3] + aItens[nI][8]
	//Total Incl ITBIS
	aTot[4] := aTot[4] + aItens[nI][9] 	       
                        
	// 7 Linhas para subtotais e totais      
	If (nLinha == (nLinhasPag -7) .AND. Len(aItens) != nI)
		U_FacEndPg()   	                       
		nLinha := 1	      
		U_FacPag(++nPagina)		  
	EndIf            
Next                
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACITISC    ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Items de Factura con ISC                                   ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacItIsc()
Local nLinha := 1  
Local nI
 
U_FacCItIsc()

For nI := 1 to Len(aItens) 
	nPos := nIniItens+((nLinha-1)*nEspLinha)

    //1 - Cod, 2 - "E" para exento ITBIS, 3 - Cant,4 - Desc, 5 - Precio Sin ITBIS, 6 - Importe, 7 - ISC, 8 - ITBIS, 9 - TOTAL
	Aadd(aItens,{&(cAliasSD+"->"+cPfxSD+"_COD"),"E",cValToChar(&(cAliasSD+"->"+cPfxSD+"_QUANT")),SB1->B1_DESC,&(cAliasSD+"->"+cPfxSD+"_PRCVEN"),(&(cAliasSD+"->"+cPfxSD+"_PRCVEN")*&(cAliasSD+"->"+cPfxSD+"_QUANT")),0,0,&(cAliasSD+"->"+cPfxSD+"_TOTAL")})
  	  
	oPrint:Say(nPos,nFatorCampo*15,aItens[nI][1],oFont2,,CLR_BLACK,,)
	oPrint:Say(nPos,nFatorCampo*40,aItens[nI][2],oFont2,,CLR_BLACK,,2)    	  
	oPrint:Say(nPos,nFatorCampo*59,TransForm(aItens[nI][3],PesqPict(cAliasSD,cPfxSD+"_QUANT")),oFont2,,CLR_BLACK,,1)          
	oPrint:Say(nPos,nFatorCampo*60,aItens[nI][4],oFont2,,CLR_BLACK,,)        
	oPrint:Say(nPos,nFatorCampo*160,TransForm(aItens[nI][5],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont2,,CLR_BLACK,,1)  
	oPrint:Say(nPos,nFatorCampo*180,TransForm(aItens[nI][6],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont2,,CLR_BLACK,,1)  	  
	oPrint:Say(nPos,nFatorCampo*200,TransForm(aItens[nI][7],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont2,,CLR_BLACK,,1)
	oPrint:Say(nPos,nFatorCampo*220,iif(aItens[nI][2]=="E","-",TransForm(aItens[nI][8],PesqPict(cAliasSD,cPfxSD+"_PRCVEN"))),oFont2,,CLR_BLACK,,1)
	oPrint:Say(nPos,nFatorCampo*240,TransForm(aItens[nI][9],PesqPict(cAliasSD,cPfxSD+"_TOTAL")),oFont2,,CLR_BLACK,,1)
	nLinha++	 
      
	//SubTotais
	aSubTot[1] := aSubTot[1] + aItens[nI][6]
	aSubTot[2] := aSubTot[2] + aItens[nI][7]
	aSubTot[3] := aSubTot[3] + aItens[nI][8]
	aSubTot[4] := aSubTot[4] + aItens[nI][9]       
      
	//Totais                                        	  
	If (aItens[nI][2] == "E")
		//Total Exento ITBIS
		aTot[1] := aTot[1] + aItens[nI][6]	  
	Else     
		//Total Gravado ITBIS	        
		aTot[2] := aTot[2] + aItens[nI][6]
		//Base Cal. ITBIS
		aTot[5] := aTot[5] + aItens[nI][6] + aItens[nI][7]		  
	EndIf                
	//Total ITBIS
	aTot[3] := aTot[3] + aItens[nI][8]
	//Total Selectivo Al Consumo
	aTot[4] := aTot[4] + aItens[nI][7]      	  
  
	//Total Incl. ITBIS e ISC
	aTot[6] := aTot[6] + aItens[nI][9] 	       
                        
	// 7 Linhas para subtotais e totais      
	If (nLinha == (nLinhasPag -9) .AND. Len(aItens) != nI)
		U_FacEndPg()   	                       
		nLinha := 1	      
		U_FacPag(++nPagina)		  
	EndIf            
Next                
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACIT       ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cabecera de Items de Factura sin ISC                       ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacCIt()  
oPrint:Say(600,nFatorCampo*15,"CODIGO",oFont1,,CLR_BLACK,,)  //150 - 300
oPrint:Say(600,nFatorCampo*59,"CANT",oFont1,,CLR_BLACK,,1)    //450 - 150
oPrint:Say(600,nFatorCampo*60,"UNIDAD",oFont1,,CLR_BLACK,,)  //600  150  
oPrint:Say(630,nFatorCampo*60,"MEDIDA",oFont1,,CLR_BLACK,,)        
oPrint:Say(600,nFatorCampo*110,"DESCRIPCIÓN",oFont1,,CLR_BLACK,,2) //1125 - 800      
oPrint:Say(600,nFatorCampo*175,"PRECIO",oFont1,,CLR_BLACK,,1)       //1500 - 200  
oPrint:Say(630,nFatorCampo*175,"SIN ITBIS",oFont1,,CLR_BLACK,,1)  
oPrint:Say(600,nFatorCampo*200,"IMPORTE",oFont1,,CLR_BLACK,,1)      //1750 - 250
oPrint:Say(600,nFatorCampo*220,"ITBIS",oFont1,,CLR_BLACK,,1)        //2000 - 200
oPrint:Say(600,nFatorCampo*240,"TOTAL",oFont1,,CLR_BLACK,,1)        //2250 - 200
    
oPrint:Line(680,nFatorCampo*15,680,nFatorCampo*240) 
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACITISC    ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cabecera de Items de Factura con ISC                       ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacCItIsc()  
oPrint:Say(600,nFatorCampo*15,"CODIGO",oFont1,,CLR_BLACK,,)  //150 - 300
oPrint:Say(600,nFatorCampo*59,"CANT",oFont1,,CLR_BLACK,,1)    //350 - 150    
oPrint:Say(600,nFatorCampo*112.5,"DESCRIPCIÓN",oFont1,,CLR_BLACK,,2) //1125 - 800
oPrint:Say(600,nFatorCampo*160,"PRECIO",oFont1,,CLR_BLACK,,1)       //1400 - 200  
oPrint:Say(630,nFatorCampo*160,"SIN ITBIS",oFont1,,CLR_BLACK,,1)  
oPrint:Say(600,nFatorCampo*180,"IMPORTE",oFont1,,CLR_BLACK,,1)      //1600 - 200
oPrint:Say(600,nFatorCampo*200,"SELECTIVO",oFont1,,CLR_BLACK,,1) //1800 - 200  
oPrint:Say(630,nFatorCampo*200,"AL CONSUMO",oFont1,,CLR_BLACK,,1)          
oPrint:Say(600,nFatorCampo*220,"ITBIS",oFont1,,CLR_BLACK,,1)        //2000 - 200
oPrint:Say(600,nFatorCampo*240,"TOTAL",oFont1,,CLR_BLACK,,1)        //2200 - 200
    
oPrint:Line(680,nFatorCampo*15,680,nFatorCampo*240) 
Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACSUB      ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Subtotales sin ISC                                         ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacSub()    
nPos := nPos + nEspLinha
           
oPrint:Say(nPos,nFatorCampo*200,TransForm(aSubTot[1],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)  
oPrint:Say(nPos,nFatorCampo*220,TransForm(aSubTot[2],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)
oPrint:Say(nPos,nFatorCampo*240,TransForm(aSubTot[3],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)    
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACSUBISC   ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Subtotales con ISC                                         ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacSubIsc()    
nPos := nPos + nEspLinha
  
oPrint:Say(nPos,nFatorCampo*180,TransForm(aSubTot[1],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)          
oPrint:Say(nPos,nFatorCampo*200,TransForm(aSubTot[2],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)  
oPrint:Say(nPos,nFatorCampo*220,TransForm(aSubTot[3],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)
oPrint:Say(nPos,nFatorCampo*240,TransForm(aSubTot[4],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)    
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACTOT      ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Totales sin ISC                                            ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacTot()
nPos := nPos + nEspLinha + nEspLinha
  
oPrint:Say(nPos,nFatorCampo*220,"Total Exento",oFont1,,CLR_BLACK,,1)
oPrint:Say(nPos,nFatorCampo*240,TransForm(aTot[1],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)  
nPos := nPos + nEspLinha            
oPrint:Say(nPos,nFatorCampo*220,"Total Gravado",oFont1,,CLR_BLACK,,1)  
oPrint:Say(nPos,nFatorCampo*240,TransForm(aTot[2],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)    
nPos := nPos + nEspLinha              
oPrint:Say(nPos,nFatorCampo*220,"ITBIS",oFont1,,CLR_BLACK,,1)
oPrint:Say(nPos,nFatorCampo*240,TransForm(aTot[3],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)  
nPos := nPos + nEspLinha              
oPrint:Say(nPos,nFatorCampo*220,"Total Incl. ITBIS",oFont1,,CLR_BLACK,,1)  
oPrint:Say(nPos,nFatorCampo*240,TransForm(aTot[4],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)   
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACTOTISC   ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Totales con ISC                                            ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacTotIsc()
nPos := nPos + nEspLinha + nEspLinha
  
oPrint:Say(nPos,nFatorCampo*220,"Total Exento ITBIS",oFont1,,CLR_BLACK,,1)
oPrint:Say(nPos,nFatorCampo*240,TransForm(aTot[1],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)  
nPos := nPos + nEspLinha            
oPrint:Say(nPos,nFatorCampo*220,"Total Gravado ITBIS",oFont1,,CLR_BLACK,,1)  
oPrint:Say(nPos,nFatorCampo*240,TransForm(aTot[2],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)    
nPos := nPos + nEspLinha              
oPrint:Say(nPos,nFatorCampo*220,"Selectivo Al Consumo",oFont1,,CLR_BLACK,,1)  
oPrint:Say(nPos,nFatorCampo*240,TransForm(aTot[4],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)   
nPos := nPos + nEspLinha                                     
oPrint:Say(nPos,nFatorCampo*220,"Base Calculo ITBIS",oFont1,,CLR_BLACK,,1)  
oPrint:Say(nPos,nFatorCampo*240,TransForm(aTot[5],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)    
nPos := nPos + nEspLinha         
oPrint:Say(nPos,nFatorCampo*220,"ITBIS",oFont1,,CLR_BLACK,,1)
oPrint:Say(nPos,nFatorCampo*240,TransForm(aTot[3],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)  
nPos := nPos + nEspLinha              
oPrint:Say(nPos,nFatorCampo*220,"Total Incl. S.C. e ITBIS",oFont1,,CLR_BLACK,,1)  
oPrint:Say(nPos,nFatorCampo*240,TransForm(aTot[6],PesqPict(cAliasSD,cPfxSD+"_PRCVEN")),oFont1,,CLR_BLACK,,1)    
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACTOT      ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pie de Pagina                                              ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacRod() 
oPrint:Say( nFimItens,Int(oPrint:nHorzRes()/2),"Imprenta ABC",oFont2,,CLR_BLACK,,2)		     
oPrint:Say( nFimItens+30,Int(oPrint:nHorzRes()/2),"RNC: 1-01-02020-2",oFont2,,CLR_BLACK,,2)		       
oPrint:Say( nFimItens+60,Int(oPrint:nHorzRes()/2),"No. Autorización: 01501",oFont2,,CLR_BLACK,,2)		         
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FACENDPG    ³ Autor ³Vendas CRM           ³ Data ³03/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Fin de Pagina                                              ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function FacEndPg(lUltima)
Default lUltima := .F.

//Subtotais - Totais
If (lISC)
	U_FacSubIsc()
	If (lUltima)
		U_FacTotIsc()
	EndIf
ElseIf (!lDebito .AND. !lCredito)
	U_FacSub()
	If (lUltima)
		U_FacTot()
	EndIf	  	      
EndIf 
  
oPrint:EndPage() 	      
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FacDOMIMP   ³ Autor ³Vendas CRM           ³ Data ³22/03/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra Valor do Imposto da Tabela SD2 posicionada conforme ³±±
±±³          | TES                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Para executar essa função, é necessário estar com Alias SD2³±±
±±³          |aberto e o registro posicionado.                            ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/        
User Function FacDOMIMP(cTES,cIMP)
Local aTesImpInf := {}
Local nPosImp	:= 0
Local nI		:= 0
Local cRet		:= ""
Local cField	:= ""
aTesImpInf := TESIMPINF(cTES)
For nI = 1 To Len(aTesImpInf)
	nPosImp := aScan(aTesImpInf[nI], cIMP)
	If nPosImp > 0
		Exit
	EndIf
Next
If nPosImp > 0
	cField := aTesImpInf[nI][2]//Campo onde está gravado o ITBIS
	cRet := cValTochar(&(cAliasSD+"->"+cField))
Else
	cRet := ""
EndIf
return cRet 


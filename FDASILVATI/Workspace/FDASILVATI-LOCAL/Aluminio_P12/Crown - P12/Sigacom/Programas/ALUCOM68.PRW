#include "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUCOM68³ Autor ³ Alex Borges           ³ Data ³ 28/04/16  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Tela de resumo da cotação.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACOM - PROJETO A009/16 . CHAMADO 346533                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador    ³ Data   ³Chamado³ Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³08/06/16³348606 ³Correção do valor do bloqueio.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM68()

Local aArea := GetArea()

Private cEOL      := CHR(13)+CHR(10)

Processa({||COM68FIL()}, "Resumo da Cotação", "Selecionando registros...")

RestArea(aArea)

Return
      

Static Function COM68FIL

Local aCotItem  := {}
Local oDlg      := Nil
Local cTitulo   := "Resumo Cotação"
Local i         := 0
Local cLine     := "" 
Local nTotalMer := 0
Local nValFrete := 0
Local nValDesc  := 0
Local nValDesp  := 0
Local nValSegur := 0
Local nValIPI   := 0
Local nValICMS  := 0
Local nValTotal := 0  
Local oGroup
Local oGroup1
Local oGroup2
Local oFechar

Private oLbx   := Nil
   
If (Select("TSC8") <> 0 )
	dbSelectArea ("TSC8")
	TSC8->(dbCloseArea())
Endif

cQuery := "SELECT C8_FILIAL,C8_FORNECE, C8_LOJA,C8_ITEM,C8_PRODUTO,C8_QUANT,C8_PRECO,C8_TOTAL,C8_OBS, C8_PRAZO, C8_NUMSC,C8_ITEMSC,C8_NUMPAR, " +cEOL
cQuery += "       C8_DESPESA,C8_VALFRE,C8_VLDESC,C8_VALIPI, C8_VALICM,C8_SEGURO,C8_MOEDA,C8_COND,C8_TXMOEDA,C8_TPFRETE,C8_A_TPCP, C8_A_TPTRA " +cEOL
cQuery += "  FROM " +Retsqlname("SC8")+" " +cEOL
cQuery += " WHERE C8_FILIAL   = '"+xFilial("SC8")+"' " +cEOL
cQuery += "   AND C8_NUM      = '"+SC8->C8_NUM+"' " +cEOL
cQuery += "   AND C8_FORNECE  = '"+SC8->C8_FORNECE+"' " +cEOL
cQuery += "   AND C8_LOJA     = '"+SC8->C8_LOJA+"' " +cEOL
cQuery += "   AND C8_NUMPED   = ' ' " +cEOL
cQuery += "   AND C8_PRECO    > 0 " +cEOL
cQuery += "   AND D_E_L_E_T_  <> '*' "

memowrite("ALUCOM68.SQL",cQuery)
			
cQuery  := ChangeQuery(cQuery) 
			
DBUseArea(.T., "TOPCONN", TCGENQRY(,,cQuery), "TSC8", .F.)       
DBSelectArea("TSC8")
TSC8->(DBGotop())
While !TSC8->(EOF())

	cForn    := TSC8->C8_FORNECE
	cLoja    := TSC8->C8_LOJA 
	cNomFor  := GetAdvFVal("SA2","A2_NOME",XFILIAL("SA2")+cForn+cLoja,1,"") 
	nTx      := TSC8->C8_TXMOEDA
	cMoeda   := GetNewPar("MV_MOEDA"+Alltrim(Str(TSC8->C8_MOEDA)),"REAL")
	cCondPg  := TSC8->C8_COND +"-"+Alltrim(GetAdvFVal("SE4","E4_DESCRI",XFILIAL("SE4")+TSC8->C8_COND,1,"")) 
	cTpFrete := Iif(TSC8->C8_TPFRETE = "C","CIF","FOB")
	cTpComp  := Alltrim(TSC8->C8_A_TPCP)+"-"+Alltrim(GetAdvFVal("SX5","X5_DESCRI",xFilial("SX5") + "ZS" + TSC8->C8_A_TPCP , 1 ,"" ))
	cTpTran  := Alltrim(TSC8->C8_A_TPTRA)+"-"+Alltrim(GetAdvFVal("SX5","X5_DESCRI",xFilial("SX5") + "ZT" + TSC8->C8_A_TPTRA , 1 ,"" ))
	
	
	dbSelectArea("SC1")
	dbSetorder(1)
	dbSeek(xFilial("SC1")+TSC8->C8_NUMSC+TSC8->C8_ITEMSC)  //Posiciona a Solicitacao
	
	aAdd(aCotItem,{Alltrim(TSC8->C8_ITEM),Alltrim(TSC8->C8_PRODUTO),Alltrim(SC1->C1_DESCRI),Alltrim(Transform(TSC8->C8_QUANT,X3Picture("C8_QUANT"))),Alltrim(Transform(TSC8->C8_PRECO,X3Picture("C8_PRECO")));
	,Alltrim(Transform(TSC8->C8_TOTAL,X3Picture("C8_TOTAL"))),Alltrim(TSC8->C8_OBS),DTOC(dDatabase+TSC8->C8_PRAZO),Alltrim(TSC8->C8_NUMSC),Alltrim(TSC8->C8_ITEMSC),Alltrim(SC1->C1_CC),Alltrim(TSC8->C8_NUMPAR) }) 
	
	nTotalMer += TSC8->C8_TOTAL
	nValFrete += TSC8->C8_VALFRE
	nValDesc  += TSC8->C8_VLDESC
	nValDesp  += TSC8->C8_DESPESA
	nValSegur += TSC8->C8_SEGURO
	nValIPI   += TSC8->C8_VALIPI
	nValICMS  += TSC8->C8_VALICM
	
	//nValTotal += nTotalMer - nValDesc + nValDesp+ nValSegur + nValIPI + nValICMS // Alex Borges - 08/06/16 - Chamado 348606
	
	If TSC8->C8_MOEDA > 1
		nValTotal := nValTotal * nTx 
	EndIf 
	
	// nValTotal := round(nValTotal,2)   // Alex Borges - 08/06/16 - Chamado 348606
	
	TSC8->(dbSkip())
EndDo 

// Alex Borges - 08/06/16 - Chamado 348606
nValTotal += nTotalMer - nValDesc + nValDesp+ nValSegur + nValIPI + nValICMS 
nValTotal := round(nValTotal,2)

If Len(aCotItem) > 0
	cLine := "{aCotItem[oLbx:nAt][1]"
	For i:=2 To 12
	   cLine += ",aCotItem[oLbx:nAt]["+AllTrim(Str(i))+"]"
	Next 
	
	cLine += "}"
	bLine := &("{|| "+cLine+"}")
	
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 470,1150 PIXEL
	    
	    @ 005, 005 GROUP oGroup TO 25, 565 OF oDlg COLOR 0, 16777215 PIXEL 
	    
	    @ 010,010 Say "Cotação:    " Size 50,09 Of oDlg pixel 
		@ 010,040 Msget SC8->C8_NUM Size 50,07 Of oDlg pixel when .f.
	   
	   	cDescForn := cForn+"-"+cLoja+" - "+cNomFor
	 	@ 010,100 Say "Fornecedor:    " Size 50,09 Of oDlg pixel 
		@ 010,140 Msget cDescForn Size 250,07 Of oDlg pixel when .f.
	    
	    @ 030, 005 GROUP oGroup1 TO 130, 565 OF oDlg COLOR 0, 16777215 PIXEL 
    	   
	   	@ 35,10 LISTBOX oLbx FIELDS HEADER "Item SC","Produto","Descricao", "Qtd.","Preço Unit", "Preço Total","Observações","Prazo Entrega","Num SC","Item SC","Centro Custo","PAR" SIZE 550,090 OF oDlg PIXEL 
	   	oLbx:SetArray(aCotItem)
	   	oLbx:bLine := bLine  
	   	oLbx:GoBottom()
	   	oLbx:Refresh() 
		
		@ 135, 005 GROUP oGroup2 TO 185, 460 OF oDlg COLOR 0, 16777215 PIXEL 
		
        @ 140,010 Say "Frete:    " Size 50,07 Of oDlg pixel 
    	@ 140,040 Msget nValFrete PICTURE PesqPict("SC8","C8_VALFRE") Size 50,07 Of oDlg pixel when .f.
    	
    	@ 155,010 Say "Descontos:" Size 50,09 Of oDlg pixel 
    	@ 155,040 Msget nValDesc  PICTURE PesqPict("SC8","C8_VLDESC") Size 50,07 Of oDlg pixel when .f.
    	
   		@ 170,010 Say "Despesas:" Size 50,09 Of oDlg pixel 
    	@ 170,040 Msget nValDesp  PICTURE PesqPict("SC8","C8_DESPESA") Size 50,07 Of oDlg pixel when .f.
    	
    	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD 
    	
    	@ 190, 005 GROUP oGroup2 TO 225, 460 OF oDlg COLOR 0, 16777215 PIXEL 
    	
    	@ 195,010 Say "Valor Mercadoria:    " Size 50,09 Of oDlg pixel 
    	@ 195,060 Msget nTotalMer PICTURE PesqPict("SC8","C8_TOTAL") Size 60,07 Of oDlg pixel when .f.
		
		@ 210,010 Say "Total:    " Size 50,09 FONT oBold Of oDlg pixel 
    	@ 210,060 Msget nValTotal PICTURE PesqPict("SC8","C8_TOTAL") Size 60,07 FONT oBold Of oDlg pixel Color CLR_BLUE when .f.
        	
    	@ 140,100 Say "Seguro:" Size 50,09 Of oDlg pixel 
    	@ 140,130 Msget nValSegur PICTURE PesqPict("SC8","C8_SEGURO") Size 50,07 Of oDlg pixel when .f.  
    	
    	@ 155,100 Say "IPI:" Size 50,09 Of oDlg pixel 
    	@ 155,130 Msget nValIPI PICTURE PesqPict("SC8","C8_VALIPI") Size 50,07 Of oDlg pixel when .f.
    	
    	@ 170,100 Say "ICMS:" Size 50,09 Of oDlg pixel 
    	@ 170,130 Msget nValICMS PICTURE PesqPict("SC8","C8_VALICM") Size 50,07 Of oDlg pixel when .f.
        
		@ 140,190 Say "Moeda:" Size 50,09 Of oDlg pixel 
    	@ 140,230 Msget cMoeda Size 70,07 Of oDlg pixel when .f.  
    	
    	@ 155,190 Say "Taxa Moeda:" Size 50,09 Of oDlg pixel 
    	@ 155,230 Msget nTx PICTURE PesqPict("SC8","C8_TXMOEDA") Size 70,07 Of oDlg pixel when .f.
    	
    	@ 170,190 Say "Cond. Pgto.:" Size 50,09 Of oDlg pixel 
    	@ 170,230 Msget cCondPg PICTURE Size 70,07 Of oDlg pixel when .f.
    	
    			
		@ 140,310 Say "Tipo Frete:" Size 50,09 Of oDlg pixel 
    	@ 140,350 Msget cTpFrete Size 100,07 Of oDlg pixel when .f.  
    	
    	@ 155,310 Say "Tipo Compra:" Size 50,09 Of oDlg pixel 
    	@ 155,350 Msget cTpComp PICTURE Size 100,07 Of oDlg pixel when .f.
    	
    	@ 170,310 Say "Tipo Transp.:" Size 50,09 Of oDlg pixel 
    	@ 170,350 Msget cTpTran Size 100,07 Of oDlg pixel when .f.
	
		@ 135,465 GROUP oGroup2 TO 225, 565 OF oDlg COLOR 0, 16777215 PIXEL 
		
	    @ 170,495 BUTTON oFechar  PROMPT "&Fechar"   SIZE 040,12 ACTION oDlg:End()  OF oDlg PIXEL    
	    
	ACTIVATE MSDIALOG oDlg CENTER
Else
	MsgAlert("O preço desta cotação foi atualizado!")
EndIf	


Return 
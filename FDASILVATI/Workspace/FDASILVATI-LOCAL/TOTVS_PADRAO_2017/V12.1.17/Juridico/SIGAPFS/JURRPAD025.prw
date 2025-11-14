#INCLUDE "JURRPAD025.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWPrintSetup.ch'
#INCLUDE "RPTDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURRPAD025
Rotina para o processamento do relatorio em FWMSPRINTER.

@author Mauricio Canalle
@since 03/05/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURRPAD025(dDtIni, dDtFim, cEscritorio, cQuebra, cRelatorio)
Local aArea := Getarea()

Local oFont14N := TFont():New("Times New Roman", 9, 14, .T., .T.)
Local oFont10  := TFont():New("Times New Roman", 9, 10, .T., .F.)
Local oFont09  := TFont():New("Courier New", 9, 07, .T., .F.)
Local oFont09N := TFont():New("Courier New", 9, 07, .T., .T.)
Local oFont10N := TFont():New("Times New Roman", 9, 08, .T., .T.)
Local oFont12N := TFont():New("Times New Roman", 9, 12, .T., .T.)

Local oPrint2
Local lAdjustToLegacy := .F. // Inibe legado de resolução com a TMSPrinter
Local nLargTxt 		  := 900 // largura em pixel para alinhamento da funcao sayalign
Local nLin            := 03
Local lNewPage        := .T. // controla pagina nova - salto de pagina
Local nCntPage        := 1  // contador de pagina     
Local cEscrit         := ''  // controle de quebra por escritorio
Local cDtEmis         := '' // controle de quebra por data de emissao
Local aTotEsc         := {0,0,0,0,0,0,0,0,0,0,0} // Total por escritorio
Local aTotGer         := {0,0,0,0,0,0,0,0,0,0,0} // Total Geral
Local nHonor          := 0
Local nHonorLiq       := 0
Local nTotGeral       := 0
Local nI              := 0
Local nCol            := 0

   	JA025QryRel(dDtIni, dDtFim, cEscritorio)   // query principal do relatório
	
	If !TMP->(Eof())		
	  	oPrint2 := FWMsPrinter():New( cRelatorio, IMP_PDF, lAdjustToLegacy,, .T.,,, "PDF" ) 
					
		oPrint2:SetResolution(78) // Tamanho estipulado
		oPrint2:SetLandscape()
		oPrint2:SetPaperSize(0, 210, 297 )   // tamanho da folha 
		oPrint2:SetMargin(10,10,10,10)
			
		While !TMP->(Eof())
		    If lNewpage  // NOVA PAGINA - cabecalho
		    	JA025NewPage(@nLin, oPrint2, oFont10N, oFont10, nLargTxt, oFont14N, dDtIni, dDtFim)
		    	
		    	lNewPage := .F.
		    Endif	

	        If cEscrit <> TMP->NXA_CESCR   // controle de quebra por escritorio     	
	        	oPrint2:Say(nlin, 001, STR0001+": "+TMP->NXA_CESCR+' - '+alltrim(Posicione('NS7', 1, xFilial('NS7')+TMP->NXA_CESCR, 'NS7_NOME')), oFont12N) // Escritório
			
		       	nLin += 20
	        	
	        	cEscrit := TMP->NXA_CESCR
	        	cDtEmis := ''  // sempre que quebra o escritorio forço a impressao da data de emissao
	        Endif
	        
	        If cDtEmis <> TMP->NXA_DTEMI   // controle de quebra por data de emissao     	
	        	oPrint2:Say(nlin, 001, STR0017+' '+dtoc(stod(TMP->NXA_DTEMI)), oFont10N) // Data de emissão:
			
		       	nLin += 15
	        	
	        	cDtEmis := TMP->NXA_DTEMI 
	        Endif	
	        	
			// detalhe			
			nHonor    := (TMP->NXA_FATHMN+TMP->NXA_ACREMN)-TMP->NXA_DESCMN
			nHonorLiq := nHonor-(TMP->NXA_IRRF+TMP->NXA_CSLL+TMP->NXA_PIS+TMP->NXA_COFINS)
			nTotGeral := nHonorLiq+TMP->NXA_FATDMN
			
			oPrint2:Say(nlin, 010, TMP->NXA_COD, oFont09) 								
			oPrint2:Say(nlin, 055, alltrim(TMP->NXA_CCLIEN)+'/'+alltrim(TMP->NXA_CLOJA)+'-'+alltrim(Posicione('SA1', 1, xFilial('SA1')+TMP->NXA_CCLIEN+TMP->NXA_CLOJA, 'A1_NREDUZ')), oFont09)
			oPrint2:Say(nlin, 215, Transform(TMP->NXA_FATHMN, '@e 999,999,999.99'), oFont09) // Honor. Bruto
			oPrint2:Say(nlin, 275, Transform(TMP->NXA_ACREMN, '@e 999,999,999.99'), oFont09) // Acréscimo
			oPrint2:Say(nlin, 335, Transform(TMP->NXA_DESCMN, '@e 999,999,999.99'), oFont09) // Desconto 
			oPrint2:Say(nlin, 395, Transform(nHonor, '@e 999,999,999.99'), oFont09) // Honorário
			oPrint2:Say(nlin, 455, Transform(TMP->NXA_IRRF, '@e 999,999,999.99'), oFont09) // IRRF
			oPrint2:Say(nlin, 515, Transform(TMP->NXA_PIS, '@e 999,999,999.99'), oFont09) // PIS
			oPrint2:Say(nlin, 575, Transform(TMP->NXA_COFINS, '@e 999,999,999.99'), oFont09) // COFINS 
			oPrint2:Say(nlin, 635, Transform(TMP->NXA_CSLL, '@e 999,999,999.99'), oFont09) //CSLL
			oPrint2:Say(nlin, 695, Transform(nHonorLiq, '@e 999,999,999.99'), oFont09)  // Honor. Líquido 
			oPrint2:Say(nlin, 755, Transform(TMP->NXA_FATDMN, '@e 999,999,999.99'), oFont09)  // DESPESAS
			oPrint2:Say(nlin, 815, Transform(nTotGeral, '@e 999,999,999.99'), oFont09) // Total Líquido
			
			aTotEsc[01] += TMP->NXA_FATHMN
			aTotEsc[02] += TMP->NXA_ACREMN
			aTotEsc[03] += TMP->NXA_DESCMN
			aTotEsc[04] += nHonor
			aTotEsc[05] += TMP->NXA_IRRF
			aTotEsc[06] += TMP->NXA_PIS
			aTotEsc[07] += TMP->NXA_COFINS
			aTotEsc[08] += TMP->NXA_CSLL
			aTotEsc[09] += nHonorLiq
			aTotEsc[10] += TMP->NXA_FATDMN
			aTotEsc[11] += nTotGeral
						
			nLin += 15		
				
			TMP->(DbSkip())			
			
			If cEscrit <> TMP->NXA_CESCR   // total do escritorio
			   nLin += 5
			   
			   oPrint2:Line( nLin, 01, nLin, nLargTxt, CLR_BLACK, "-1")
			   
			   nLin += 15			   
			   nCol := 215
			   
			   For nI := 1 to Len(aTotEsc)
			       oPrint2:Say(nlin, nCol, Transform(aTotEsc[nI], '@e 999,999,999.99'), oFont09)
			       
			      nCol += 60
			       
			       aTotGer[nI] += aTotEsc[nI] 
			   Next
			   
			   aTotEsc := {0,0,0,0,0,0,0,0,0,0,0}		
			   
			   nLin += 15
			   
			   If !TMP->(Eof()) .and. cQuebra == '1'   // quebra pagina por escritorio
			   		oPrint2:SayAlign(If(nLin > 580, nLin, 580), 01, Strzero(nCntPage, 3), oFont10, nLargTxt, 200, CLR_BLACK, 1, 0)  // numero da pagina
			   		oPrint2:EndPage() // Finaliza a página
  		   
			   		nLin     := 03
			   		lNewPage := .T.
			   		nCntPage++			   
			   Endif    
			Endif
			
			// CONTROLE DE SALTO DE PAGINA
			If nLin >= 500 .or. TMP->(Eof()) 
			    If TMP->(Eof())  .and.  cQuebra == '2'  // total geral - sem quebra por escritorio
		           JA025ImpTot(@nLin, oPrint2, aTotGer, oFont09N, nLargTxt)   // imprime o total geral
			    Endif
			
				oPrint2:SayAlign(If(nLin > 580, nLin, 580), 01, Strzero(nCntPage, 3), oFont10, nLargTxt, 200, CLR_BLACK, 1, 0)  // numero da pagina
	       	
				oPrint2:EndPage() // Finaliza a página
  		   
				nLin     := 03
				lNewPage := .T.
				nCntPage++			
				
				// total geral - quebra por escritorio
				If TMP->(Eof()) .and. cQuebra == '1'
				   JA025NewPage(@nLin, oPrint2, oFont10N, oFont10, nLargTxt, oFont14N, dDtIni, dDtFim)
				   
				   JA025ImpTot(@nLin, oPrint2, aTotGer, oFont09N, nLargTxt)   // imprime o total geral
				   
				   oPrint2:SayAlign(If(nLin > 580, nLin, 580), 01, Strzero(nCntPage, 3), oFont10, nLargTxt, 200, CLR_BLACK, 1, 0)  // numero da pagina
				   
				   oPrint2:EndPage() // Finaliza a página
				Endif
			Endif
		End
		
		oPrint2:Preview()			
	Endif
	
	TMP->(DbCloseArea())
	
	RestArea(aArea)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA025QryRel
Rotina para o processamento da query principal do relatorio em FWMSPRINTER.

@author Mauricio Canalle
@since 03/05/16
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function JA025QryRel(dDtIni, dDtFim, cEscritorio)
Local cQuery := ""
Local aArea  := GetArea() 
Local TMP    := GetNextAlias()
 
 	cQuery := "SELECT NXA_CESCR, NXA_COD, NXA_CCLIEN, NXA_CLOJA, NXA_FATHMN, NXA_ACREMN, NXA_DESCMN, NXA_IRRF, NXA_PIS, NXA_COFINS, NXA_CSLL, NXA_FATDMN, NXA_DTEMI"
 	cQuery += " FROM "+RetSqlName('NXA')
 	cQuery += " WHERE  NXA_FILIAL = '"+xFilial("NXA")+"' AND NXA_DTEMI >= '"+dtos(dDtIni)+"' AND NXA_DTEMI <= '"+dtos(dDtFim)+"' AND NXA_TIPO = 'FT' AND D_E_L_E_T_ = ' '"
 	
 	If !empty(cEscritorio)
       cQuery += " AND NXA_CESCR = '"+cEscritorio+"'"	
 	Endif
 	
 	cQuery += " ORDER BY NXA_CESCR, NXA_DTEMI, NXA_COD"
    
    DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMP",.T.,.T.)
     
	RestArea(aArea)
  
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA025NewPage
Rotina para impressão de nova página (cabeçalho) do relatorio em FWMSPRINTER.

@author Mauricio Canalle
@since 03/05/16
@version 1.0
/*/
//------------------------------------------------------------------- 
 Static Function JA025NewPage(nLin, oPrint2, oFont10N, oFont10, nLargTxt, oFont14N, dDtIni, dDtFim)
    oPrint2:StartPage() // Inicia uma nova página      
    
    nLin := 03
			
   	oPrint2:Say(nlin, 001, dtoc(dDataBase), oFont10) 
			
   	nLin += 15
			 
   	oPrint2:SayAlign( nLin, 01,  STR0002+" "+Posicione("CTO",1,xFilial("CTO")+SuperGetMv("MV_JMOENAC",,"01"),"CTO_SIMB"), oFont14N, nLargTxt, 200, CLR_BLACK, 2, 0 )  // FATURAS EMITIDAS EM
		    	
   	nLin += 15

   	oPrint2:Say(nLin+10, 001, STR0003+" "+ dtoc(dDtIni) + ' a ' + dtoc(dDtFim), oFont10) // Periodo:
		    			    	
   	nLin += 15
		    	
   	oPrint2:Line( nLin, 01, nLin, nLargTxt, CLR_BLACK, "-1") 
		    	
   	nLin += 12
		    	
   	// Cabecalho
		    	
   	oPrint2:Say(nlin, 010, STR0004, oFont10N) // Fatura
   	oPrint2:Say(nlin, 055, STR0005, oFont10N) // Cliente
   	oPrint2:Say(nlin, 230, STR0006, oFont10N) // Honor. Bruto
   	oPrint2:Say(nlin, 298, STR0007, oFont10N) // Acréscimo
   	oPrint2:Say(nlin, 360, STR0008, oFont10N) // Desconto
   	oPrint2:Say(nlin, 418, STR0009, oFont10N) // Honorário
   	oPrint2:Say(nlin, 490, STR0010, oFont10N) // IRRF
   	oPrint2:Say(nlin, 560, STR0011, oFont10N) // PIS
   	oPrint2:Say(nlin, 605, STR0012, oFont10N) // COFINS
   	oPrint2:Say(nlin, 672, STR0013, oFont10N) // CSLL
   	oPrint2:Say(nlin, 703, STR0014, oFont10N) // Honor. Líquido
   	oPrint2:Say(nlin, 784, STR0015, oFont10N) // Despesas
   	oPrint2:Say(nlin, 828, STR0016, oFont10N) // Total Líquido
		    	
   	nLin += 12
		    	
   	oPrint2:Line( nLin, 01, nLin, nLargTxt, CLR_BLACK, "-1") 
		    	
   	nLin += 12

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} JA025ImpTot
Rotina para impressão dos totais do relatorio em FWMSPRINTER.

@author Mauricio Canalle
@since 03/05/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA025ImpTot(nLin, oPrint2, aTotGer, oFont09N, nLargTxt)
Local nI
Local nCol := 215

    nLin += 20
			   
	oPrint2:Say(nlin, 055, STR0018, oFont09N)  // TOTAL GERAL
	For nI := 1 to Len(aTotGer)
		oPrint2:Say(nlin, nCol, Transform(aTotGer[nI], '@e 999,999,999.99'), oFont09N)
       
		nCol += 60
	Next
			   		
	nLin += 6	
	oPrint2:Line( nLin, 215, nLin, nLargTxt, CLR_BLACK, "-1")
	nLin += 3
	oPrint2:Line( nLin, 215, nLin, nLargTxt, CLR_BLACK, "-1")
	
 Return
#INCLUDE "JURR069.CH"
#include 'protheus.ch'
#INCLUDE 'FWPrintSetup.ch'
#INCLUDE "RPTDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURR069()
Função que irá imprimir o recibo do Adiantamento (FWMsPrinter)

@author Mauricio Canalle
@since 02/05/16
@version 1.0
/*/
//-------------------------------------------------------------------    
     
Function JURR069()
Local aArea := Getarea()
Local lRet  := .T.

Local oFont18N := TFont():New("Times New Roman", 9, 18, .T., .T.)
Local oFont15N := TFont():New("Times New Roman", 9, 15, .T., .T.)
Local oFont14  := TFont():New("Times New Roman", 9, 14, .T., .F.)
Local oFont14N := TFont():New("Times New Roman", 9, 14, .T., .T.)
Local oFont12N := TFont():New("Times New Roman", 9, 12, .T., .T.)
Local oFont10N := TFont():New("Times New Roman", 9, 10, .T., .T.)
Local oFont10  := TFont():New("Times New Roman", 9, 10, .T., .F.)

Local oPrint2
Local lAdjustToLegacy := .F. // Inibe legado de resolução com a TMSPrinter
Local nI              := 0
Local nLin            := 40

Local cRecibo   := Upper(STR0001)   // Recibo de adiantamento
Local cTexto    := STR0002  // "Recebemos de @nome, a importância de R$  @valor nesta data, a título de adiantamento de honorários e/ou despesas, dando plena e geral quitação do montante recebido."
Local cLocData  := ''
Local nLargTxt  := 620  // largura em pixel para alinhamento da funcao sayalign

// Posiciona cliente e escritorio do adiantamento
SA1->(DbSetOrder(1))
NS7->(DbSetOrder(1))

If !SA1->(DbSeek(xFilial('SA1')+NWF->NWF_CCLIEN+NWF->NWF_CLOJA))
   lRet := .F.
Endif

If !NS7->(DbSeek(xFilial('NS7')+NWF->NWF_CESCR))
   lRet := .F.
Endif

// fazer a substituição no texto do recibo do nome do cliente
cTexto := StrTran(cTexto, '@nome', Alltrim(SA1->A1_NOME))

// fazer a substituição no texto do recibo do valor pago
cTexto := StrTran(cTexto, '@valor', Alltrim(Transform(NWF->NWF_VALOR, '@e 999,999,999.99'))+" ("+Extenso(NWF->NWF_VALOR)+")") 


cLocData := alltrim(POSICIONE('CC2', 1, xFilial('CC2')+NS7->NS7_ESTADO+NS7->NS7_CMUNIC, 'CC2_MUN'))+', '+Substr(dtos(dDataBase), 7, 2)+' de '+MesExtenso(dDataBase)+' de '+Substr(dtos(dDataBase), 1, 4)+'.'  

If lRet
	oPrint2 := FWMsPrinter():New( 'JU069', IMP_PDF,lAdjustToLegacy,, .T.,,, "PDF" ) 
			
	oPrint2:SetResolution(78) // Tamanho estipulado
	oPrint2:SetPortrait()
	oPrint2:SetPaperSize(0, 297, 210)   // tamanho da folha 
	oPrint2:SetMargin(10,10,10,10)
		
	oPrint2:StartPage() // Inicia uma nova página			
	
	// CABECALHO
	oPrint2:SayAlign( NLIN, 01, alltrim(NS7->NS7_RAZAO), oFont18N, nLargTxt, 200, CLR_BLACK, 2, 0 )
	
	nLin += 80
	
	oPrint2:SayAlign(nLin, 01, cRecibo, oFont15N, nLargTxt, 200, CLR_BLACK, 2, 0)
			
	// DETALHE		
	nLin += 140
	
	aTexto := JustificaTXT(cTexto, 102)
	
	For nI := 1 to len(aTexto)
		oPrint2:Say(nlin, 20, aTexto[nI], oFont14)
		nLin += 25
	Next
	
	nLin += 90	
	
	oPrint2:SayAlign(nLin, 01, cLocData, oFont14, nLargTxt, 200, CLR_BLACK, 1, 0)
	
	nLin += 70	
	
	oPrint2:SayAlign(nLin, 01, alltrim(NS7->NS7_RAZAO), oFont14N, nLargTxt, 200, CLR_BLACK, 1, 0)
	
	// RODAPE DO RELATORIO
	nLin += 140
	
	oPrint2:Say(nLin, 20, SA1->A1_NOME, oFont12N)
	
	nLin += 15
	
	oPrint2:Say(nLin, 20, SA1->A1_END, oFont12N)
	
	nLin += 15
	
	oPrint2:Say(nLin, 020, SA1->A1_CEP, oFont12N)
	oPrint2:Say(nLin, 090, SA1->A1_MUN, oFont12N)
	oPrint2:Say(nLin, 190, SA1->A1_EST, oFont12N)
	
	nLin += 15
	
	oPrint2:Say(nLin, 20, 'At.: '+SA1->A1_CONTATO, oFont12N)

    // RODAPE DA PAGINA	
	nLin += 110
	
	oPrint2:Say(nLin, 20, NS7->NS7_RAZAO, oFont10N)
	
	nLin += 15
	
	oPrint2:Say(nLin, 20, NS7->NS7_END, oFont10)
	
	nLin += 15
	
	oPrint2:Say(nLin, 020, NS7->NS7_CEP, oFont10)
	oPrint2:Say(nLin, 090, POSICIONE('CC2', 1, xFilial('CC2')+NS7->NS7_ESTADO+NS7->NS7_CMUNIC, 'CC2_MUN'), oFont10)
	oPrint2:Say(nLin, 190, NS7->NS7_ESTADO, oFont10)
	
	nLin += 15
	
	oPrint2:Say(nLin, 20, NS7->NS7_TEL, oFont10)
	
	nLin += 15
	
	oPrint2:Say(nLin, 20, POSICIONE('SYA', 1, xFilial('SYA')+NS7->NS7_CPAIS, 'YA_DESCR'), oFont10)
	
	
	oPrint2:EndPage() // Finaliza a página
	oPrint2:Preview()
	      
Endif
	
Restarea(aArea)

Return lRet
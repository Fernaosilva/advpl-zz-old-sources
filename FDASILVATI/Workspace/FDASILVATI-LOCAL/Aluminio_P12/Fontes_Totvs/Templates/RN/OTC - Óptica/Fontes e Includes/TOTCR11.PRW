#INCLUDE "PROTHEUS.CH" 
#INCLUDE "AUTODEF.CH"
#INCLUDE "FWMVCDEF.CH"   
#INCLUDE "TOTCR11.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ConjGlas  ºAutor  ³Vendas Clientes     º Data ³  03/12/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao executada apos verificacao do Tipo de Produto OG    º±±
±±º          ³ para a inclusao dos produtos referentes ao oculos vendido  º±± 
±±º          ³ Armacao, Lente Esquerda e Lente Direita.			          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TOTCR11                                                    º±± 
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/     
Template Function ConjGlas(aCols)  

Local aArea := GetArea()				


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis de caracteres da MSDIALOG³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCadastro 	:= STR0001  														// Titulo da MSDIALOG "Conjunto Oculos"
Local cDesArm  		:= Space(08)     	
Local cCodLenE		:= Space(15)
Local cDesLenE		:= Space(08)
Local cCodLenD		:= Space(15)
Local cDesLenD		:= Space(08)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objectos Get Fixo da MSDIALOG³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oCodArm
Local oDesArm
Local oCodLenE
Local oDesLenE
Local oCodLenD    
Local oDesLenD
Local oDlg

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis Numericas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
Local nTamCols		:= Len( aCols )																// Variavel para tamanho do aCols
Local nPosProd		:= aScan(aHeader,{|x| Alltrim( Upper( x[2] ) ) == "LR_PRODUTO" })			// Posicao do campo Codigo de produto
Local nPosVenAvu	:= aScan(aHeader,{|x| Alltrim( Upper( x[2] ) ) == "LR_VENDAVU" })			// Posicao do campo Venda avulsa
Local nPosConju		:= aScan(aHeader,{|x| Alltrim( Upper( x[2] ) ) == "LR_CONJUNT" })			// Posicao do campo Conjunto
Local nOpcD			:= 0																		// Variavel para controle de opcao da enchoice
Local nCount 		:= 0																		// Variavel para controle do For itens incluidos no aCols
Local nCont			:= 0																		// Variavel para controle do For valor do LR_CONJUNT
Local nConju		:= 0																		// Variavel que sera atribuido ao campo LR_CONJUNT
Local nMaxConj		:= 0																		// Variavel que recebe o maior valor do campo LR_CONJUNT
Local aProdutos 	:= {}																		// Array para atribuir os valores das variaveis cCodArm, cCodLenE e cCodLenD.


Static cCodArm  	:= Space(15)																// Variavel Static para funcionalidade da consulta padrão criada para esta MSDIALOG

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coord Gets Fixos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCol1 := 10 + 25
nCol2 := nCol1 + 95
nCol3 := nCol1 + 95
nLin1 := 01 + 15
nLin2 := nLin1 + 15
nLin3 := nLin2 + 20
nLin4 := nLin3 + 15
nLin5 := nLin4 + 20
nLin6 := nLin5 + 15 

DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro) From 150,0 TO 500,550 OF oMainWnd PIXEL

									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//Informacoes Referentes a Armacao³ 
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ nLin1,nCol1 SAY STR0002	SIZE 80,7 PIXEL OF oDlg 
	@ nLin2,nCol1 SAY STR0003 	SIZE 80,7 PIXEL OF oDlg    
                                          
	@ nLin1, nCol2 MSGET oCodArm    VAR cCodArm  VALID VaidProd(cCodArm) 	SIZE 50,7 PIXEL WHEN .T. F3 "SB1AR" OF oDlg 
	@ nLin2, nCol2 MSGET oDesArm   	VAR cDesArm := POSICIONE("SB1",1, XFILIAL("SB1")+cCodArm, "B1_DESC") SIZE 100,7 PIXEL WHEN .F. OF oDlg 

									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//Informacoes Referentes ao Olho Esquerdo³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	@ nLin3,nCol1 SAY STR0004 	SIZE 80,7 PIXEL OF oDlg 
	@ nLin4,nCol1 SAY STR0005 SIZE 80,7 PIXEL OF oDlg 
	
	@ nLin3, nCol2 MSGET oCodLenE   VAR cCodLenE VALID VaidProd(cCodLenE)	SIZE 50,7 PIXEL WHEN .T. F3 "MEWOE" OF oDlg 
	@ nLin4, nCol2 MSGET oDesLenE  	VAR cDesLenE := POSICIONE("SB1",1, xFILIAL("SB1")+cCodLenE, "B1_DESC")	SIZE 100,7 PIXEL WHEN .F. OF oDlg    

									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//Informacoes Referentes ao Olho Direito³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			  	    
	@ nLin5,nCol1 SAY STR0006 	SIZE 80,7 FONT PIXEL OF oDlg 
	@ nLin6,nCol1 SAY STR0007	SIZE 80,7 PIXEL OF oDlg 
	
	@ nLin5, nCol2 MSGET oCodLenD  VAR cCodLenD  VALID VaidProd(cCodLenD)	SIZE 50,7 PIXEL WHEN .T. F3 "MEWOD" OF oDlg 
	@ nLin6, nCol2 MSGET oDesLenD  VAR cDesLenD := POSICIONE("SB1",1, xFILIAL("SB1")+cCodLenD, "B1_DESC") SIZE 100,7 PIXEL WHEN .F. OF oDlg 
           
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg,{||nOpcD := 1, oDlg:End()},{||nOpcD := 0, oDlg:End()},.F.) CENTERED

If nOpcD == 1
	DbSelectArea("MEW")
	DbSetOrder(1)
	If !DbSeek(xFilial("MEW")+ cCodArm + cCodLenE) .OR. !DbSeek(xFilial("MEW") + cCodArm + cCodLenD)
		Alert(STR0008)  				//"Verifique se a Armação e as Lentes possuem Armarração."
		cCodArm  		:= Space(15)
		cCodLenE		:= Space(15)
		cCodLenD		:= Space(15)
		nOpcD			:= 0
		DbCloseArea()
		T_ConjGlas(aCols)
	EndIf
	DbCloseArea()
EndIf 

If !Empty(cCodArm)
AADD( aProdutos, cCodArm )									// Adiciona ao Array aProdutos o valor da variavel cCodArm
EndIf    

If !Empty(cCodLenE)
AADD( aProdutos, cCodLenE )									// Adiciona ao Array aProdutos o valor da variavel cCodLenE
EndIf    

If !Empty(cCodLenD)
AADD( aProdutos, cCodLenD )									// Adiciona ao Array aProdutos o valor da variavel cCodLenD
EndIf

If nOpcD == 1 
	DBSelectArea("SB1")
	DbSetOrder(1)

    For nCont := 1 to nTamCols								// Verifica em todas as linhas do aCols se possui outros Conjuntos de Oculos.

		If aCols [ nCont, nPosConju ] > nMaxConj
   			nMaxConj := aCols [ nCont, nPosConju ]      	// Atualiza a variavel com o maior valor da posição do campo LR_CONJUNT
		EndIf		
		
	Next nCont
       
	nConju:= nMaxConj + 1
	
	For nCount := 1 to  Len( aProdutos ) 
	
		If DBSeeK( xFilial( "SB1" )+ aProdutos[ nCount ])	// erifico se o ultimo item do aCols esta preenchido ou se esta deletado, nesse caso incluo uma linha nova
			If !Empty( aCols [ nTamCols, nPosProd ] )
				Eval( oGetVA:oBrowse:bAdd )
			EndIf
				   
			nTamCols:= Len( aCols )							// Atualizo o tamanho do aCols
			M->LR_PRODUTO := aProdutos[ nCount ]			// Atribui novo valor a variavel de memoria.
			aCols[ nTamCols ][ nPosVenAvu ]	:= "2"			// Atribui o valor "2" ao campo LR_VENDAVU para identificar se é uma venda Avulsa ou nao.
			aCols[ nTamCols ][ nPosConju ]	:= nConju		
			LJ7Prod()										// Chama a funcao para validar o produto inserido no aCols.
			
			If nCount < Len(aProdutos)						// Verifica se eh o primeiro e o segundo item do array aProduto para chamar a funcao para buscar
				T_TOTCM02()									//o codigo de lente ou bloco que corresponde ao codigo generico digitado.
			EndIf	
		
		EndIf						    

	Next nCount

DbCloseArea()

EndIf

RestArea(aArea) 

cCodArm  := Space(15)

Return  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VaidProd  ºAutor  ³Vendas Clientes     º Data ³  28/12/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida os Produtos do Kit           						  º±±
±±º          ³ 												              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TOTCR11                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VaidProd(cProd)
Local lRet := .T.  // Recebe o Retorno   
 
SB1->(dbSetOrder(1))

If !SB1->(dbSeek(xFilial("SB1")+cProd)) .AND. !Empty(cProd) 
	Alert(STR0009) //Produto não encontrado!
	lRet := .F.  
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TG11GCdArmºAutor  ³Vendas Clientes     º Data ³  03/12/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao executada na busca padrão feita para a MSDialog	  º±±
±±º          ³ Conjunto Oculos.								              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ConjGlas                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TG11GCdArm()   

Local cCodigo := ""											// Recebe o codigo da Armacao

If !Empty(cCodArm)
	cCodigo := "MEW->MEW_CODARM == '"+SubStr( cCodArm, 1, TamSx3( 'MEW_CODARM' )[ 1 ] )+"'"
Else
	cCodigo := ".T."
EndIf  

Return AllTrim(cCodigo) 
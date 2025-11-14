#INCLUDE "rwmake.ch"
#INCLUDE "KEXR110.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR110	³ Autor ³ Humberto S. Favero    ³ Data ³ 19.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio Diario de Descontos                         	  ³±±
±±³Alteracao ³ Refeito em 02/01/2001 - por Ronaldo Ricardo             	  ³±±
±±³			 ³                                                         	  ³±±
±±³Alteracao ³ Vanderlei Piasse - 11/05/04                             	  ³±±
±±³			 ³ Adaptado para Guatemala as mesmas condicoes de Venezuela	  ³±±
±±³			 ³ pelo fato da NF ter o mesmo tamanho.                   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 							      		           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR110()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cString			:= "SD2"
Local aOrd 				:= {}
Local cDesc1   		:= OemToAnsi(STR0001)
Local cDesc2   		:= OemToAnsi(STR0002)
Local cDesc3   		:= ""
Local imprime      	:= .T.
Private _aArea       := GetArea()
Private aCampos		:= {}
Private cArq,cInd
Private CbTxt  		:= ""
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 220
Private ctamanho     := "G"
Private cnomeprog    := "KEXR110"
Private nTipo        := 15
Private aOrdem    	:= {STR0030,STR0031,STR0032,STR0033,STR0034}   
Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey     := 0
Private cPerg        := "KEX110"
Private ctitulo      := OemToAnsi(STR0003)  //"Relatorio de Descontos" 
Private cbtxt      	:= Space(10)
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "KEXR110" // Coloque aqui o nome do arquivo usado para impressao em disco
Private aImpostos   := {}

ValidPerg()

pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Wnrel := SetPrint(cString,Wnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,,cTamanho,,)

If nLastKey == 27
	RestArea(_aArea)	
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	RestArea(_aArea)	
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({|| LJK110TRB() }, OemToAnsi(STR0043))  //"Criando Arquivo Temporario para Impressao... "

RptStatus({|| RunReport() },cTitulo)  //"Relatorio de Descontos" 

RestArea(_aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Ronaldo Ricardo    º Data ³  02/01/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport()

Local cCabec1
Local cCabec2
Private dData        := Date()
Private cLoja        := ""
Private cVend        := ""
Private cGrupo       := ""
Private cCod         := ""
Private cNF          := ""
Private li           := 80
Private nContdata    := 0
Private nContCod	   := 0
Private nContVend  	:= 0	
Private nContLoja  	:= 0	
Private nContGrupo 	:= 0	
Private nContreg     := 0 
Private nContNF      := 0
Private aTotais      := {}    //Matriz para calcular totais por quebra

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia Matriz para Acumular os Totais                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Posicoes na Matriz aTotais 
// Coluna:	1-Qtd/2-Perc/3-Vlr Desc/4-Vlr IPI/5-Vlr Total/6 - Total s/ Desconto/ 7 - Valor do IVI 
// Linha:	1-Grupo Produto/2-Data/3-Filial/4-Vendedor/5-Produto/6-NF/7-Total Geral
AADD(aTotais,{0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0})

If aReturn[8]=1
    Do Case  
       Case cPaisLoc == "BRA" 
	    	cCabec1                := STR0047	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"
    		cCabec2                := STR0048	//"Dt Fl  Vend  Produto         Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc."
       Case cPaisLoc $ "CHI|SAL|NIC"  
	    	cCabec1                := STR0058	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"
    		cCabec2                := STR0059	//"Dt Fl  Vend  Produto         Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc."    
       Case cPaisLoc $ "MEX|VEN|GUA"
	    	cCabec1                := STR0068	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"
    		cCabec2                := STR0069	//"Dt Fl  Vend  Produto         Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc."        		
       OtherWise
	    	cCabec1                := STR0068	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"
    		cCabec2                := STR0069	//"Dt Fl  Vend  Produto         Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc."        		
    EndCase
    	
	cTitulo := cTitulo + " - " + STR0030		//"Por Data/Filial/vendedor/Grupo de Produto"
ElseIf aReturn[8]=2                            
    Do Case 
       Case cPaisLoc == "BRA" 
	    	 cCabec1                := STR0049	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"
		    cCabec2                := STR0050	//"Dt Fl  Vend  Produto         Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc."
       Case cPaisLoc $ "CHI|SAL"
       	cCabec1                := STR0060	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"
	    	cCabec2                := STR0061	//"Dt Fl  Vend  Produto         Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc."
       Case cPaisLoc $ "MEX|VEN|GUA"
       	cCabec1                := STR0070	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"
	    	cCabec2                := STR0071	//"Dt Fl  Vend  Produto         Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc."	    	
    EndCase 	                                   
    
	cTitulo := cTitulo + " - " + STR0031		//"Por Data/Filial/Grupo de Produto/vendedor"
ElseIf aReturn[8]=3
    Do Case
       Case cPaisLoc == "BRA"
	    	cCabec1                := STR0051	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"   //STR0025
       	cCabec2                := STR0052	//"Dt Fl  Produto        Vend   Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc." //STR0026
       Case cPaisLoc $ "CHI|SAL"
	    	cCabec1                := STR0062	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"   //STR0025
    	 	cCabec2                := STR0063	//"Dt Fl  Produto        Vend   Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc." //STR0026    
       Case cPaisLoc $ "MEX|VEN|GUA"
       	cCabec1                := STR0072	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"
	    	cCabec2                := STR0073	//"Dt Fl  Vend  Produto         Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc."    	 	
    EndCase
     	
	cTitulo := cTitulo + " - " + STR0032		//"Por Data/Filial/produto/Grupo de Produto"
ElseIf aReturn[8]=4                            
    Do Case
       Case cPaisLoc == "BRA"
	   	cCabec1                := STR0053	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"   //STR0025
			cCabec2                := STR0054	//"Dt Fl  Produto        Vend   Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc." //STR0026
	   Case	cPaisLoc $ "CHI|SAL"			
	   	cCabec1                := STR0064	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"   //STR0025
			cCabec2                := STR0065	//"Dt Fl  Produto        Vend   Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc." //STR0026	
       Case cPaisLoc $ "MEX|VEN|GUA"
       	cCabec1                := STR0074	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"
	    	cCabec2                := STR0075	//"Dt Fl  Vend  Produto         Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc."			
	EndCase
		
	cTitulo := cTitulo + " - " + STR0033		//"Por Data/Filial/Grupo de Produto/produto"
ElseIf aReturn[8]=5                            
    Do Case 
       Case cPaisLoc == "BRA"
			cCabec1                := STR0055	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"
    		cCabec2                := STR0056	//"Dt Fl  Vend  Produto         Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc."
	   Case cPaisLoc $ "CHI|SAL" 
	   	cCabec1                := STR0066	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"   //STR0025
			cCabec2                := STR0067	//"Dt Fl  Produto        Vend   Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc." //STR0026	  
	   Case cPaisLoc $ "MEX|VEN|GUA"
	   	cCabec1                := STR0076	//"                                                       Preco         Preco      Valor   Qtde.    %         Valor           Valor          Total"   //STR0025
			cCabec2                := STR0077	//"Dt Fl  Produto        Vend   Ser/Docum.  Cliente     de Lista      Aplicado    de IPI Vendida Descto.    do Descto        da Venda       s/ Desc." //STR0026	  			
	EndCase
	
	cTitulo := cTitulo + " - " + STR0034		//"Por Data/Filial/Documento/produto"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice de Acordo com a Ordem Escolhida                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[8]=1
	cCond2   := "DTOS(EMISSA)+FILIAL+VEND1+GRUPO+COD"
ElseIf aReturn[8]=2
   cCond2   := "DTOS(EMISSA)+FILIAL+GRUPO+VEND1"
ElseIf aReturn[8]=3
   cCond2   := "DTOS(EMISSA)+FILIAL+COD+GRUPO"
ElseIf aReturn[8]=4
   cCond2   := "DTOS(EMISSA)+FILIAL+GRUPO+COD"
ElseIf aReturn[8]=5
   cCond2   := "DTOS(EMISSA)+FILIAL+SERIE+DOC+COD"
EndIf

cInd := CriaTrab(NIL,.F.)
IndRegua("TRB",cInd,cCond2,,,STR0045)  //"Selecionando Registros..."

dbSelectArea("TRB")
SetRegua(RecCount())
dbGoTop()

If	RecCount()	==	0
	MsgInfo(OemToAnsi(STR0044))	//	"Nao existem Dados para os Parametros Selecionados. Verifique."
	SET DEVICE TO SCREEN
	TRB->(DbCloseArea())	// Fecha Arquivo de Trabalho
   Ferase(cInd+OrdBagExt())
   Ferase(cArq)      
   Return
EndIf

cLoja  		:= TRB->FILIAL
cVend  		:= TRB->VEND1
dData  		:= TRB->EMISSA 
cGrupo 		:= TRB->GRUPO
cCod      	:= TRB->COD
cNF         := TRB->SERIE+"/"+TRB->DOC
		 	  
//INICIO DO BLOCO DE IMPRESSAO DAS LINHAS COM CHAMADAS PARA AS FUNCOES DE SUBTOTAIS
While !EOF()

	IncRegua()
	
   If lAbortPrint
      @Li,00 PSAY STR0057		//"*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   If Li > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
	   If 	M_pag <> 1
  	  			Roda(0,"","G")
  	   Endif
     	cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,nTipo)
      Li := pRow()+1   //9
   Endif
   
   @ li , 000 PSAY SUBSTR(DTOC(dData),1,2)
	@ li , pCol()+1 PSAY TRB->FILIAL
	If aReturn[8] = 1 .or. aReturn[8] = 2 .or. aReturn[8] = 5
      @ li , pCol()+1 PSAY TRB->VEND1
	   @ li , pCol()+1 PSAY TRB->COD
	ElseIf aReturn[8] = 3 .or. aReturn[8] = 4
	   @ li , pCol()+1 PSAY TRB->COD
	   @ li , pCol()+1 PSAY TRB->VEND1
	EndIf	  
	@ li , pCol()+1 PSAY TRB->SERIE+"/"+TRB->DOC
	@ li , pCol()+1 PSAY TRB->CLIENTE+"/"+TRB->LOJA
	@ li , pCol()+1 PSAY TRB->PRUNIT  picture PesqPict("SD2","D2_PRUNIT") //picture "9999,999.99"
	@ li , pCol()+1 PSAY TRB->PRCVEN  picture PesqPict("SD2","D2_PRUNIT") //picture "9999,999.99"
	                                           
	If cPaisLoc == "BRA" 
   			@ li , pCol()+1 PSAY TRB->VALIPI picture "9999,999.99"
   Else 																										//  cPaisLoc == "CHI|MEX|VEN|GUA"
   	   		@ li , pCol()+1 PSAY TRB->VALIVD  picture PesqPict("SD2","D2_VALIMP1") //picture "9999,999.99"
   Endif
   		
	@ li , pCol()+1 PSAY TRB->QUANT   picture "999999.99"
	@ li , pCol()+1 PSAY TRB->PERDESC picture "99.99"
	@ li , pCol()+1 PSAY TRB->DESCON  picture PesqPict("SD2","D2_DESCON")
	@ li , pCol()+1 PSAY TRB->TOTAL   picture PesqPict("SD2","D2_TOTAL") //picture "9999,999,999.99"
	@ li , pCol()+1 PSAY TRB->SDESC   picture PesqPict("SD2","D2_TOTAL") //picture "9999,999,999.99"
	nContreg   := nContreg   + 1
	nContdata  := nContdata  + 1
	nContCod	  := nContCod   + 1
	nContVend  := nContVend  +	 1
	nContLoja  := nContLoja  + 1
	nContGrupo := nContGrupo + 1	
	nContNF    := nContNF    + 1
 
	Totaliza()
	  
	li := li + 1
	
   DbSkip()
     
   VerQuebra("")
	     
End

li:=li+1

Quebra("GERAL")	//TOTALIZADOR GERAL        

Roda(0,"","G")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

TRB->(DbCloseArea())	// Fecha Arquivo de Trabalho
Ferase(cInd+OrdBagExt())
Ferase(cArq)      

MS_FLUSH()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK110TRB³ Autor ³ Humberto              ³ Data ³ 04.08.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Elaboracao do Arquivo de Trabalho para Impressao           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK110TRB

Local nPrUnit := 0
Local i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo Temporario                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("D2_FILIAL");		AADD(aCampos,{"FILIAL" ,"C",aTam[1],aTam[2]})   //Filial
aTam:=TamSX3("D2_COD");			AADD(aCampos,{"COD" ,"C",aTam[1],aTam[2]})		//Produto
aTam:=TamSX3("F2_VEND1");			AADD(aCampos,{"VEND1" ,"C",aTam[1],aTam[2]})		//Vendedor
aTam:=TamSX3("D2_QUANT");			AADD(aCampos,{"QUANT" ,"N",aTam[1],aTam[2]})		//Quantidade
aTam:=TamSX3("D2_UM");				AADD(aCampos,{"UM" ,"C",aTam[1],aTam[2]})			//Unidade
aTam:=TamSX3("D2_PRCVEN");		AADD(aCampos,{"PRCVEN" ,"N",aTam[1],aTam[2]})	//Preco de Venda
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"TOTAL" ,"N",aTam[1],aTam[2]})		//Total
aTam:=TamSX3("D2_DOC");			AADD(aCampos,{"DOC" ,"C",aTam[1],aTam[2]})   	//Numero da NF.
aTam:=TamSX3("D2_EMISSAO");		AADD(aCampos,{"EMISSA" ,"D",aTam[1],aTam[2]})	//Data de Emissao
aTam:=TamSX3("D2_GRUPO");			AADD(aCampos,{"GRUPO" ,"C",aTam[1],aTam[2]})		//Grupo de Produto
aTam:=TamSX3("D2_SERIE");			AADD(aCampos,{"SERIE" ,"C",aTam[1],aTam[2]})		//Serie da NF.
aTam:=TamSX3("D2_CUSTO1");		AADD(aCampos,{"CUSTO1" ,"N",aTam[1],aTam[2]})	//Custo
aTam:=TamSX3("D2_PRUNIT");		AADD(aCampos,{"PRUNIT" ,"N",aTam[1],aTam[2]})	//Preco Unitatio
aTam:=TamSX3("D2_DESCON");		AADD(aCampos,{"DESCON" ,"N",aTam[1],aTam[2]})	//Valor do Desconto
aTam:=TamSX3("D2_DESC");			AADD(aCampos,{"PERDESC" ,"N",aTam[1],aTam[2]})	//Percentual de Desconto
aTam:=TamSX3("D2_VALIPI");		AADD(aCampos,{"VALIPI" ,"N",aTam[1],aTam[2]}) 	//Valor do IPI
aTam:=TamSX3("D2_CLIENTE");		AADD(aCampos,{"CLIENTE" ,"C",aTam[1],aTam[2]}) 	//Codigo do Cliente
aTam:=TamSX3("D2_LOJA");			AADD(aCampos,{"LOJA" ,"C",aTam[1],aTam[2]}) 		//Loja do Cliente
aTam:=TamSX3("D2_TOTAL");			AADD(aCampos,{"SDESC" ,"N",aTam[1],aTam[2]})	//Total sem Desconto
aTam:=TamSX3("D2_VALIMP1");			AADD(aCampos,{"VALIVD" ,"N",aTam[1],aTam[2]})	//Total do imposto incidente

cArq := CriaTrab(aCampos,.T.)
dbUseArea(.T.,,cArq,"TRB",.T.)

//TRANSFERE OS DADOS NECESSARIOS PARA A AREA DE TRABALHO

dbSelectArea("SD2")
dbSetOrder(5)   //FILIAL+EMISSAO
ProcRegua(RecCount())
dbGoTop()

Set SoftSeek On
dbSeek(mv_par03+Dtos(mv_par09))
Set SoftSeek Off

While !SD2->(Eof()) .And. SD2->D2_FILIAL <= mv_par04

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra Parametros                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If (SD2->D2_CLIENTE+SD2->D2_LOJA < mv_par13+mv_par14 .or. ;
   	 SD2->D2_CLIENTE+SD2->D2_LOJA > mv_par15+mv_par16) .Or. ;
		(DTOS(SD2->D2_EMISSAO) < DTOS(mv_par09) .or. DTOS(SD2->D2_EMISSAO) > DTOS(mv_par10))
		IncProc()
		DbSelectArea("SD2")				
    	DbSkip()
    	Loop
	EndIf

	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+SD2->D2_COD)

	//Filtra grupo	e produto
	If (SB1->B1_GRUPO < mv_par01 .OR. SB1->B1_GRUPO > mv_par02) .OR. ;
		(SB1->B1_COD   < mv_par05 .OR. SB1->B1_COD   > mv_par06)
		IncProc()
		DbSelectArea("SD2")		
		DbSkip()
    	Loop
	EndIf	
		
	DbSelectArea("SB0")
	DbSetOrder(1)
	DbSeek(xFilial("SB0")+SD2->D2_COD)
	
	nPrUnit:= VERTAB(0)       // Retorna o Preco da Tabela Padrao de Acordo
                                // com parametro MV_TABPAD que define tabela Padrao.
    
	IncProc()

   DbSelectArea("SF2")
   DbSetOrder(4) // FILIAL+SERIE+EMISSAO+DOC+CLIENTE+LOJA
   DbGoTop()
   DbSeek(SD2->D2_FILIAL+SD2->D2_SERIE+DTOS(SD2->D2_EMISSAO)+SD2->D2_DOC)
	
 	IF SF2->F2_VEND1 >= mv_par07 .And. SF2->F2_VEND1 <= mv_par08 .And.;  
  	    SD2->D2_DESC >= mv_par11 .And. SD2->D2_DESC  <= mv_par12

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Dados no Arquivo Temporario                                   ³
	//³ Os campos numericos estao utilizando o comando "Round" para forcar  ³
	//³ o arredondamento dos campos, levando em consideracao que as infor-  ³
	//³ macoes vindas de uma Base Betrieve podem possuir mais casas  deci-  ³
	//³ mais do que o padrao definido no SX3.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		If cPaisLoc != "BRA"	
           aImpostos := {}	       
           dbSelectArea("SF4")
    	   dbSetOrder(1)
    	   dbSeek(xFilial("SF4")+SD2->D2_TES)  //TES

	      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	      //³ Armazena no array aImpostos todos os impostos cadastrados na TES do ³
    	   //³ item 															   ³
	      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
    	   aImpostos := TesImpInf(SD2->D2_TES)	   
	    EndIf   
	
	   DbSelectArea("TRB")
		Reclock("TRB",.T.)
		TRB->FILIAL  := SD2->D2_FILIAL
    	TRB->COD     := SD2->D2_COD   
    	TRB->DOC     := SD2->D2_DOC   
    	TRB->EMISSA  := SD2->D2_EMISSAO
    	TRB->GRUPO   := SD2->D2_GRUPO 
    	TRB->SERIE   := SD2->D2_SERIE 
 		TRB->VEND1   := SF2->F2_VEND1    	
 		TRB->CLIENTE := SD2->D2_CLIENTE
 		TRB->LOJA    := SD2->D2_LOJA
		aTam:= TamSX3("D2_QUANT")    	
    	TRB->QUANT  := Round(SD2->D2_QUANT ,aTam[2])
	   aTam:=TamSX3("D2_PRCVEN")
    	TRB->PRCVEN := Round(SD2->D2_PRCVEN,aTam[2])
	   aTam:=TamSX3("D2_CUSTO1")
    	TRB->CUSTO1 := Round(SD2->D2_CUSTO1,aTam[2])
	   aTam:=TamSX3("D2_PRUNIT")
    	TRB->PRUNIT := IIF(nPrUnit == 0, Round(SD2->D2_PRUNIT,aTam[2]), nPrUnit)
	   aTam:=TamSX3("D2_DESCON")
    	TRB->DESCON := Round(SD2->D2_DESCON,aTam[2])
	   aTam:=TamSX3("D2_TOTAL")    	
    	TRB->TOTAL  := Round(SD2->D2_TOTAL ,aTam[2])
	   aTam:=TamSX3("D2_VALIPI")
      TRB->VALIPI := Round(SD2->D2_VALIPI,aTam[2])
	   aTam:=TamSX3("D2_DESC")      
      TRB->PERDESC:= Round(SD2->D2_DESC,aTam[2])
    	TRB->SDESC  := TRB->TOTAL + TRB->DESCON
    	                        
 	    If cPaisLoc <> "BRA" .And. Len(aImpostos) > 0
	      For i:=1 to Len(aImpostos)
	         cCampo := aImpostos[i][2]  //Nome do campo onde grava os impostos
	         aTam:=TamSX3(cCampo)
	         cCampo := "SD2->"+cCampo
             If aImpostos[i][3]=="1"  
	            TRB->VALIVD	+=	Round(&(cCampo),aTam[2])	         
	         EndIf   
	      Next i   
        Endif          	
    	
    	MSUnlock()     
	EndIF
	dbSelectArea("SD2")
	dbSkip()
End   	

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³VALIDPERG º Autor ³ AP5 IDE            º Data ³  27/10/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Verifica a existencia das perguntas criando-as caso seja   º±±
±±º          ³ necessario (caso nao existam).                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg

Local _sAlias := Alias()
Local aRegs := {}
Local i,j

dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)

//         +-----+-----+-------+------+------+--------+----+----+---+----+---+-------				+----------+----------------+-------+-------+-------+---+-------+-------+-------+---+---+---+-------+-------+---+---+---+-------+-------+---+---+---+-------+-------+---+-------+------+
//      	  |GRUPO|ORDEM|PERGUNT|PERSPA|PERENG|VARIAVL |TIPO|TAMA|DEC |PRE|GSC|VALID  				|   VAR01  |DEF01           |DEFSPA1|DEFENG1|CNT01	|VAR|DEF02	|DEFSPA2|DEFENG2|CNT|VAR|DEF|DEFSPA3|DEFENG3|CNT|VAR|DEF|DEFSPA4|DEFENG4|CNT|VAR|DEF|DEFSPA5|DEFENG5|CNT| F3 	|GRPSXG|
//   	     |     |     |       |      |      |        |    |NHO |    |SEL|   |       				|          |                |       |       |01     |02	|       |       |       |02	|03 |03 |       |       |03 |04 |04 |       |       |04	|05 |05 |       |       |05 |		|      |
 AADD(aRegs,{cPerg,"01",STR0006 ,"",""			,"mv_ch1","C",4		,0	,0	,"G",""						,"mv_par01",""				,""		,""		,""		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SBM",""})
 AADD(aRegs,{cPerg,"02",STR0007 ,"",""	  		,"mv_ch2","C",4		,0	,0	,"G","(mv_par02>=mv_par01)"	,"mv_par02",""				,""		,""		,"ZZZZ"	,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SBM",""})
 AADD(aRegs,{cPerg,"03",STR0008 ,"",""			,"mv_ch3","C",2		,0	,0	,"G",""						,"mv_par03",""				,""		,""		,""		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
 AADD(aRegs,{cPerg,"04",STR0009 ,"",""			,"mv_ch4","C",2		,0	,0	,"G","(mv_par04>=mv_par03)"	,"mv_par04",""				,""		,""		,"ZZ"	,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
 AADD(aRegs,{cPerg,"05",STR0010 ,"",""	      ,"mv_ch5","C",15	,0	,0	,"G",""						,"mv_par05",""				,""		,""		,""		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SB1"	,""})
 AADD(aRegs,{cPerg,"06",STR0011 ,"",""			,"mv_ch6","C",15	,0	,0	,"G","(mv_par06>=mv_par05)"	,"mv_par06",""				,""		,""		,"ZZZZZZZZZZZZZZZ"		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SB1"	,""})
 AADD(aRegs,{cPerg,"07",STR0012 ,"",""			,"mv_ch7","C",6		,0	,0	,"G",""						,"mv_par07",""				,""		,""		,""		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA3"	,""})
 AADD(aRegs,{cPerg,"08",STR0013 ,"",""			,"mv_ch8","C",6		,0	,0	,"G","(mv_par08>=mv_par07)"	,"mv_par08",""				,""		,""		,"ZZZZZZ"		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA3"	,""})
 AADD(aRegs,{cPerg,"09",STR0035 ,"",""			,"mv_ch9","D",8		,0	,0	,"G",""						,"mv_par09",""				,""		,""		,""		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
 AADD(aRegs,{cPerg,"10",STR0036 ,"",""			,"mv_cha","D",8		,0	,0	,"G",""						,"mv_par10",""				,""		,""		,""		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
 AADD(aRegs,{cPerg,"11",STR0037 ,"",""			,"mv_chb","N",8		,2	,0	,"G",""						,"mv_par11",""				,""		,""		,""		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
 AADD(aRegs,{cPerg,"12",STR0038 ,"",""			,"mv_chc","N",8		,2	,0	,"G",""						,"mv_par12",""				,""		,""		,""		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""			,""})	
 AADD(aRegs,{cPerg,"13",STR0039 ,"",""			,"mv_chd","C",6		,0	,0	,"G",""                ,"mv_par13",""				,""		,""		,""		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA1"		,""})
 AADD(aRegs,{cPerg,"14",STR0041 ,"",""			,"mv_che","C",2		,0	,0	,"G",""						,"mv_par14",""				,""		,""		,""		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""		,""})
 AADD(aRegs,{cPerg,"15",STR0040 ,"",""			,"mv_chf","C",6		,0	,0	,"G","(mv_par15>=mv_par13)","mv_par15",""				,""		,""		,""		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,"SA1"		,""})
 AADD(aRegs,{cPerg,"16",STR0042 ,"",""			,"mv_chg","C",2		,0	,0	,"G",""  					,"mv_par16",""				,""		,""		,""		,""	,""		,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""	,""	,""		,""		,""	,""			,""})	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³mv_par01        - Grupo Produto de   ?³
//³mv_par02        - Grupo Produtio ate ?³
//³mv_par03        - Filial   de        ?³
//³mv_par04        - Filial   ate       ?³
//³mv_par05        - Produto de         ?³
//³mv_par06        - Produto ate        ?³
//³mv_par07        - Vendedor de			 ?³
//³mv_par08        - Vendedor ate		 ?³
//³mv_par09        - Data de				 ?³
//³mv_par10        - Data ate			    ?³
//³mv_par11        - Desconto(%) de     ?³
//³mv_par12        - Desconto(%) ate    ?³
//³mv_par13        - Do Cliente         ?³
//³mv_par14        - Da Loja            ?³
//³mv_par15        - Ate o Cliente      ?³
//³mv_par16        - Ate a Loja         ?³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i:=1 to Len(aRegs)
    If !dbSeek(cPerg+aRegs[i,2])
        RecLock("SX1",.T.)
        For j:=1 to FCount()
            If j <= Len(aRegs[i])
                FieldPut(j,aRegs[i,j])
            Endif
        Next
        MsUnlock()
    Endif
Next

dbSelectArea(_sAlias)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VerQuebra º Autor ³ Kelly Christine    º Data ³  18/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica o Tipo de Quebra a Ser Realizada                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerQuebra(cParam)  

Local	cTipo:=	cParam

If	cTipo $ "GERAL"
	Quebra("GERAL")
Else
	If aReturn[8] == 1         
		If	TRB->GRUPO	<>	cGrupo
			Quebra("GRUPO")
		Endif
		If	TRB->VEND1	<>	cVend
			Quebra("VENDEDOR")
		Endif
		If	TRB->FILIAL 	<>	cLoja
			Quebra("FILIAL")
		Endif
		If	TRB->EMISSA <> dData
			Quebra("DATA")
		Endif
	ElseIf aReturn[8] == 2	
		If	TRB->GRUPO		<>	cGrupo
			Quebra("GRUPO")
		Endif
		If	TRB->FILIAL	<>	cLoja
			Quebra("FILIAL")
		Endif
		If	TRB->EMISSA <> dData
			Quebra("DATA")
		Endif
	ElseIf aReturn[8] == 3	
		If	TRB->COD		<>	cCod
			Quebra("PRODUTO")
		Endif			
		If	TRB->FILIAL	<>	cLoja
			Quebra("FILIAL")
		Endif
		If	TRB->EMISSA <> dData
			Quebra("DATA")
		Endif
	ElseIf aReturn[8] == 4
		If	TRB->GRUPO	<>	cGrupo
			Quebra("GRUPO")
		Endif
		If	TRB->FILIAL	<>	cLoja
			Quebra("FILIAL")
		Endif
		If	TRB->EMISSA <> dData
			Quebra("DATA")
		Endif
	ElseIf aReturn[8] == 5
		If TRB->SERIE+"/"+TRB->DOC <> cNF
			Quebra("NF")
		EndIf
		If	TRB->FILIAL	<>	cLoja
			Quebra("FILIAL")
		Endif
		If	TRB->EMISSA <> dData
			Quebra("DATA")
		Endif
	Endif
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Quebra   º Autor ³ Kelly Christine    º Data ³  18/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Efetua as Quebras no Relatorio                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Quebra(cTipo)  

Local	cTipoQuebra	:=	cTipo
Local	nPos,nCont  := 0,nTotDes     := 0
Local   I

li := li + 1

If	cTipoQuebra	$	"DATA"
	nCont := nContData
	nPos := 2
	@ li , 000 PSAY STR0021    // "Sub-Total Data"
	@ li , pCol()+1 PSAY DTOC(dData)
	dData := TRB->EMISSA
	nContData := 0
ElseIf	cTipoQuebra	$	"FILIAL"
	nCont := nContLoja
	nPos := 3
	@ li , 000 PSAY STR0020    // "Sub-Total Filial"
	@ li , pCol()+1 PSAY cLoja
	cLoja := TRB->FILIAL
	nContLoja := 0
ElseIf	cTipoQuebra	$	"PRODUTO"
	nCont := nContCod
	nPos := 5
	@ li , 000 PSAY STR0029     // "Sub-Total Produto"
	@ li , pCol()+1 PSAY cCod
	cCod := TRB->COD
	nContCod := 0
ElseIf	cTipoQuebra	$	"GRUPO"
	nCont := nContGrupo
	nPos := 1
   @ li , 000 PSAY STR0018      // "Sub-Total Grupo de Produto"
   @ li , pCol()+1 PSAY cGrupo
   cGrupo := TRB->GRUPO
   nContGrupo := 0
ElseIf	cTipoQuebra	$	"VENDEDOR"
	nCont := nContVend
	nPos := 4
	@ li , 000 PSAY STR0019       // "Sub-Total Vendedor"
	@ li , pCol()+1 PSAY cVend
	cVend := TRB->VEND1
	nContVend := 0
ElseIf	cTipoQuebra	$	"NF"
	nCont := nContNF
	nPos := 6
	@ li , 000 PSAY STR0046        //"Sub-Total NF "
	@ li , pCol()+1 PSAY cNF
	cNF := TRB->SERIE+"/"+TRB->DOC
	nContNF := 0
ElseIf	cTipoQuebra	$	"GERAL"
	nCont := nContReg
	nPos := 7
	@ li , 000 PSAY STR0022     // "Total Geral "
	nContReg := 0
Endif

// Posicoes na Matriz aTotais 
// Coluna:	1-Qtd/2-Perc/3-Vlr Desc/4-Vlr IPI/5-Vlr Total/6 - Total s/ Desconto
// Linha:	1-Grupo Produto/2-Data/3-Filial/4-Vendedor/5-Produto/6-NF/7-Total Geral
                   
Do Case
   Case cPaisLoc == "BRA" 
	    @ li , 080       PSAY aTotais[nPos,4] picture "9999,999.99" 
   Case cPaisLoc $ "CHI|SAL"  
   		@ li , 088       PSAY aTotais[nPos,7] picture PesqPict("SD2","D2_VALIMP1") //picture "9999,999.99" 
   Case cPaisLoc == "MEX|VEN|GUA"
   		@ li , 080       PSAY aTotais[nPos,7] picture PesqPict("SD2","D2_VALIMP1") //picture "9999,999.99" 
EndCase
   
@ li , pCol()+1 PSAY aTotais[nPos,1] picture "999999.99"
nTotDes := (1-(aTotais[nPos,5]/aTotais[nPos,6]))
If nTotDes == 1
	nTotDes := 0
EndIf
aTam:=TamSX3("D2_DESCON")
// 
//@ li , pCol()+1 PSAY Round(nTotDes*100,aTam[2]) picture //picture "99.99" 
@ li , pCol()+7 PSAY aTotais[nPos,3] picture PesqPict("SD2","D2_DESCON") //picture "99999,999.99"
@ li , pCol()+1 PSAY aTotais[nPos,5] picture PesqPict("SD2","D2_TOTAL") //picture "9999,999,999.99"
@ li , pCol()+1 PSAY aTotais[nPos,6] picture PesqPict("SD2","D2_TOTAL") //picture "9999,999,999.99"

li := li + 2

// Zera Totais para iniciar uma Nova Quebra
FOR I:=	1	To	7
	aTotais[nPos,I]	:=	0
Next

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Totaliza º Autor ³ Kelly Christine    º Data ³  18/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Totaliza Totais para Quebra.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Totaliza()

Local	N

// Posicoes na Matriz aTotais 
// Coluna:	1-Qtd/2-Perc/3-Vlr Desc/4-Vlr IPI/5-Vlr Total/6 - Total s/ Desconto
// Linha:	1-Grupo Produto/2-Data/3-Filial/4-Vendedor/5-Produto/6-NF/7-Total Geral
For N:= 1 To	7
	aTotais[N,1]	:=	aTotais[N,1] + TRB->QUANT 
//  aTotais[N,2]	:=	aTotais[N,2] + TRB->PERDESC
	aTotais[N,3]	:=	aTotais[N,3] + TRB->DESCON
	aTotais[N,4]	:=	aTotais[N,4] + TRB->VALIPI
	aTotais[N,5]	:=	aTotais[N,5] + TRB->TOTAL 
	aTotais[N,6]	:=	aTotais[N,6] + TRB->SDESC
    aTotais[N,7]	:=	aTotais[N,7] + TRB->VALIVD	
Next

Return
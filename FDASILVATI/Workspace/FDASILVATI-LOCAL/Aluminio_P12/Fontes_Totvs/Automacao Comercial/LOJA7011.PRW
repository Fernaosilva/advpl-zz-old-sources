#INCLUDE "MSOBJECT.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA7011.CH"      

#Define __L4_DATA    01
#Define __L4_FORMA   02
#Define __L4_VALOR   03
#Define __PORTE      04 
#Define __L4_CHEQID  05
#Define __L4_NUMCART 06 
#Define __L4_ADMINIS 07 
#Define __L4_AGENCIA 08
#Define __L4_CONTA   09  
#Define __L4_COMP 	  10
#Define __L4_MOEDA   11
#Define __L4DATA     12 
#Define __L4_DOCTEF  13
#Define __L4_FORMAID 14 
#Define __L4lEstorn  15 
#Define __L4_DATATEF 16
#Define __L4_NSUTEF  17
#Define __L4_DOCCANC 18
#Define __L4_HORCANC 19
#Define __L4_DATCANC 20
#Define __E1_PARCELA 21 
#Define __L4_RECNO	 22 
#Define __L4_TAMANHO 22
#Define USADO CHR(0)+CHR(0)+CHR(1)

Static lTEFPag := .F. 	//pagamento em TEF?
Static oGet2 := nil 	//Get da Janela Pagamentos dos orcamento
Static aLinhasPg := {}  //Pagamentos do orcamento
Static oGetdTRC		:= Nil //Objeto da grid
Static lCenVenda 		:= SuperGetMv("MV_LJCNVDA",,.F.) //Se utiliza cenario de vendas
Static cCodCli		:= Padr(SuperGetMV("MV_CLIPAD",,""),Len(CriaVar("A1_COD",.F.)),'') //Codigo do cliente
Static cLojaCli		:= Padr(SuperGetMV("MV_LOJAPAD"),Len(CriaVar("A1_LOJA",.F.)),'') //Codigo da loja
Static cNomeCliente 	:= Padr('',Len(CriaVar("A1_NOME",.F.)),'') //Nome do cliente
Static cCodVen		:=	SuperGetMV( "MV_VENDPAD" ) 		//Codigo do Vendedor 	
Static cProduto		:= Padr('',Len(CriaVar("B1_COD",.F.)),'') //Codigo do produto
Static cQtde			:= Space(3) //Quantidade na get
Static nValor			:= 0	//Valor unitario do produto 
Static cDescProd		:= '' //Descricao do produto
Static oProduto		:= Nil	//Objeto do get do codigo do produto
Static oQtde			:= Nil //Objeto do get de quantidade
Static oValor			:= Nil	//Valor unitario do produto
Static oDescProd		:= Nil
Static oListProd		:= Nil
Static oVendedor		:= Nil

Static nPrcTot		:= 0
Static nTotalVenda	:= 0	//Guarda o Total da venda 
Static cUm 			:= ''
Static cTesPad		:= ''

Static cSeriOri		:= "XX"
Static cNFOri		:= "XXXXXX"
Static cItemOri		:= ""


Static aItens 		:= {} 	//Itens da list box
Static aItensTab	:= {}	//Itens que sera repassado para a nota fiscal

Static nItem		:= 0	//Numero do item

Function LOJA7011 ; Return  // "dummy" function - Internal Use

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºClasse    |LJEstFrmVenda    ºAutor  ³Fabiana Cristina    ?Data ? 24/11/2010 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Janela para Confirmacao das informacoes da Venda 	                 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaLoja / FrontLoja                                        		 º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Class LJEstFrmVenda  	
   	Data oDlgOrc														//Objeto Dialog do Orcamento												    //Numero da Serie 		   	   			
	Data nOpcX                                                         //Opcao da Operacao
	Data oEstVenda                                                     //Objeto LjClEstVen
	Data lProssegue                                                    //Prossegue execucao da função
	Data aHeaderIt                                                     //Header dos Itens
	Data aColsIt                                                       //Colunas dos Itens 
	Data aHeaderPg                                                     //Header dos Pagamentos
	Data aColsPg                                                       //Itens dos Pagamentos
	Data nPosEst                                                       //Posicao da coluna estornado
	Data lIsTroca													//E central de PDV 
	Method New()								                       //colunas dos pagamentos
	Method Show()													   //Posicao do Pagamento estornado
	Method Confirma()                                                  //Mostra a janela
	Method CarregaItens()								               //Carrega os Itens do Browse
	Method CarregaPagto()                                              //Carrega os Pagamentos do Browse 
	Method ValidaCliente()                                             //Valida o cliente informado para estorno. 
	Method ShowTroca()												//tela para rotina de troca 
EndClass

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºMetodo    ³New   	       ºAutor  ³Vendas Clientes     ?Data ? 24/11/10   º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Metodo construtor da classe LJEstFrmVenda.  			    	     º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaLoja / FrontLoja                                        		 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³EXPO1 (1 - oEstVenda) - Objeto do tipo LjClEstVen            		 º±?
±±ºParametros³EXPO2 (2 - nOpcX) - Opcao selecionada                     		 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³Objeto														     º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Method New(oEstVenda, nOpcX, lTroca) Class LJEstFrmVenda
 
Default lTroca := .F.
   
    Self:oEstVenda  := oEstVenda                                                      //Objeto Estorno
    Self:nOpcX      := nOpcX
    Self:lProssegue := .F.
    Self:oDlgOrc 	:= nil														//Objeto Dialog do Orcamento
    Self:nPosEst    := 0
    Self:aHeaderIt  := {}                                                      //Header dos Itens
	Self:aColsIt    := {}
    Self:aHeaderPg	:= {}
    Self:aColsPg	:= {}                                                             
    Self:lIsTroca := lTroca                                                           
    
Return Self

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºMetodo    ³Show  	       ºAutor  ³Vendas Clientes     ?Data ?24/11/2010  º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Responsavel em exibir a tela.							    	     º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaLoja / FrontLoja                                        		 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros?																 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³String														     º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Method Show() Class LJEstFrmVenda
	
Local nOpca			:= 0								// Variavel com a opcao da tela
Local oDlg          := nil                              //Janela 
Local oObj			:= Self                             //Objeto da janela
Local oGet			:= nil                              //Get da Janela Itens do orcamento
Local lCliPadr      := .T.                              //Indica que a venda foi realizada para o cliente padrao. 
Local cCliente      := Space(TamSX3("A1_COD")[1])       //Cliente para o estorno.
Local cLoja         := Space(TamSx3("A1_LOJA")[1])      //Loja para o estorno.
Local lRet          := .T.

Local aObjects		:= {}
Local aInfo		:= {}
Local aPosObj		:= {}
Local aSize		:= MsAdvSize()

Private aRotina     := { { STR0001,'Loja7006()',0,2}, {STR0002 ,'Loja7006()',0,4} } //Visualizar, Alterar  

	Self:CarregaItens()   
	Self:CarregaPagtos()       
	lTEFPag := !Empty(Self:oEstVenda:cOrc_DocTEF) 
	lCliPadr:= Self:oEstVenda:lCliPad
	cCliente:= Self:oEstVenda:cOrc_Cli
	cLoja   := Self:oEstVenda:cOrc_Loja
	
	aLinhasPg := aClone(Self:aColsPg)   
	
   	Self:nPosEst := aScan(Self:aHeaderPg, {|c| AllTrim(c[2]) == "L4lEstorn"})
   	
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
	//?Calcula as posicoes da tela		  ?
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?                                	 
	aObjects := {}
	AADD(aObjects,{100,050,.T.,.T.})
	AADD(aObjects,{200,200,.T.,.T.})
	AADD(aObjects,{200,200,.T.,.T.})
	AADD(aObjects,{100,100,.T.,.T.})

	aInfo 	:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
	aPosObj := MsObjSize(aInfo,aObjects,.T.)  

	DEFINE MSDIALOG oDlg TITLE STR0003 From aSize[1],aSize[1] To aSize[6],aSize[5] of oMainWnd PIXEL  //Estornar
	
		@ aPosObj[1,1],aPosObj[1,2] TO aPosObj[1,3],aPosObj[1,4] OF oDlg PIXEL
		
		@1.4,01 Say STR0004														// Orcamento
		@1.4, 05 MSGet Self:oEstVenda:cOrcamento When .F. SIZE 36, 07
	
		@1.4,10 Say STR0005														//Documento 
		@1.4,14 MSGet Self:oEstVenda:cOrc_Cupom When .F.  SIZE 65, 07
	
		@1.4,23 Say STR0006													//Serie: 
		@1.4,25 MSGet Self:oEstVenda:cSerie When .F. SIZE 15, 07
		
		@1.4,29 Say STR0007														// PDV:
		@1.4,31 MSGet Self:oEstVenda:cOrc_Pdv When .F. SIZE 18, 7

		@1.4,33.5 Say STR0008													//Operador: 
		@1.4,37 MSGet Self:oEstVenda:cOrc_Opera When .F. SIZE 36, 7
		
		oGet := MSNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],self:nOpcx ,,,,,,,,,,oDlg,Self:aHeaderIt,Self:aColsIt) 
		
		oGet2 := MSNewGetDados():New(aPosObj[3,1],aPosObj[3,2],aPosObj[3,3],aPosObj[3,4],self:nOpcx ,IIF(!Self:oEstVenda:lOrc_MovFe , {|| Lj600VlPr(lTEFPag, aLinhasPg)}, {|| .t.}),"AlwaysTrue",,{"L4lEstorn","PORTE"},,Len(Self:aColsPg),,,,oDlg,Self:aHeaderPg,Self:aColsPg)
		
		oGet2:lInsert := .F.
		oGet2:lDelete := .F.
		
		If Self:nOpcx = 4 .and. !Self:oEstVenda:lOrc_MovFe 
			oGet2:lUpdate := .T.
		Else
			oGet2:lUpdate := .F.
		EndIf
			
		@ aPosObj[4,1],aPosObj[4,2] TO aPosObj[4,3],aPosObj[4,4] OF oDlg PIXEL
	
		@ aPosObj[4,1]+5, 008 SAY xPadL( STR0009, 36 )		 SIZE 36, 7		OF oDlg PIXEL	//Seu Pedido: 
		@ aPosObj[4,1]+5, 038 MSGET Self:oEstVenda:cOrc_PedCli  When .F.	 SIZE 30, 08	OF oDlg PIXEL
		@ aPosObj[4,1]+17, 008 SAY xPadL( STR0010, 24 )		 SIZE 30, 7		OF oDlg PIXEL	// Cliente:
		@ aPosObj[4,1]+29, 008 SAY xPadL( STR0029, 31 )		 SIZE 31, 7		OF oDlg PIXEL	// Loja:
		
		If lCliPadr  //Trata cliente padrao.     
			@ aPosObj[4,1]+17, 038 MSGET cCliente SIZE 85,08 Picture "@!" F3 "SA1" OF oDlg PIXEL 
		   	@ aPosObj[4,1]+29, 038 MSGET cLoja 	  SIZE 30, 08 OF oDlg PIXEL	
		Else
			@ aPosObj[4,1]+17, 038 MSGET cCliente When .F. SIZE 85, 08	OF oDlg PIXEL
		  	@ aPosObj[4,1]+29, 038 MSGET cLoja    When .F. SIZE 30, 08	OF oDlg PIXEL
		EndIf 
			 			 	
		@ aPosObj[4,1]+29, 068 SAY xPadL( STR0011, 31 )		 SIZE 31, 7		OF oDlg PIXEL	//Vendedor: 
		@ aPosObj[4,1]+29, 093 MSGET Self:oEstVenda:cOrc_Ven  When .F.	 SIZE 30, 08	OF oDlg PIXEL
	
		@ aPosObj[4,1]+5, 130 SAY xPadL( STR0012, 66 ) SIZE 66, 7 OF oDlg PIXEL	// Total de Mercadorias:
		@ aPosObj[4,1]+17, 130 SAY xPadL( STR0013, 36 ) SIZE 36, 7 OF oDlg PIXEL	//Desconto: 
	
		If cPaisLoc == "BRA"
			@ aPosObj[4,1]+17, 185 MSGET Self:oEstVenda:nOrc_Desc When .F. Picture "@E 999,999.99" SIZE 46, 08 OF oDlg PIXEL
		Else
			@ aPosObj[4,1]+17, 185 MSGET Self:oEstVenda:nOrc_Desc When .F. Picture PesqPict("SL1","L1_DESCONT") SIZE 50, 08 OF oDlg PIXEL
		EndIf
	
		If cPaisLoc == "BRA"
		
			@ aPosObj[4,1]+5, 240 SAY xPadL(  STR0014, 25 ) SIZE 25, 7 OF oDlg PIXEL	//L¡quido:
			@ aPosObj[4,1]+17, 240 SAY xPadL( STR0015, 28 ) SIZE 25, 7 OF oDlg PIXEL	//'Validade:' 
				
			@ aPosObj[4,1]+5, 185 MSGET Self:oEstVenda:nOrc_VlTot When .F. Picture "@E 999,999.99"	SIZE 46, 08 OF oDlg PIXEL
			@ aPosObj[4,1]+5, 270 MSGET Self:oEstVenda:nOrc_VlLiq When .F. Picture "@E 999,999.99"	SIZE 46, 08 OF oDlg PIXEL
			@ aPosObj[4,1]+17, 270 MSGET Self:oEstVenda:dOrc_Valid  When .F.							SIZE 46, 08 OF oDlg PIXEL
			@ aPosObj[4,1]+29, 130 SAY xPadL( STR0016, 66 ) 						SIZE 66, 07 OF oDlg PIXEL   ///Abatimentos 
			@ aPosObj[4,1]+29, 185 MSGET Self:oEstVenda:nOrc_Abat When .F. Picture "@E 999,999.99"	SIZE 50, 08 OF oDlg PIXEL
		
		Else
		
			@ aPosObj[4,1]+5, 240 SAY xPadL( STR0015, 28) SIZE 28, 7 OF oDlg PIXEL	//Validade 
			@ aPosObj[4,1]+29, 130 SAY xPadL( STR0014, 25) SIZE 25, 7 OF oDlg PIXEL	// Liquido
			
			@ aPosObj[4,1]+5, 185 MSGET Self:oEstVenda:nOrc_VlLiq	When .F. Picture PesqPict("SL1","L1_VLRLIQ") SIZE 50, 08 OF oDlg PIXEL
			@ aPosObj[4,1]+29, 185 MSGET Self:oEstVenda:nOrc_VlTot	When .F. Picture PesqPict("SL1","L1_VLRTOT") SIZE 50, 08 OF oDlg PIXEL
			@ aPosObj[4,1]+5, 267 MSGET Self:oEstVenda:dOrc_Valid	When .F. SIZE 49, 08 OF oDlg PIXEL
			
			@ aPosObj[4,1]+17, 240 SAY xPadL( STR0017, 28 ) SIZE 28, 7 OF oDlg PIXEL	//Imp. Inc.: 
			@ aPosObj[4,1]+17, 267 MSGET Self:oEstVenda:nOrc_ImpIn	 When .F. Picture PesqPict("SL1","L1_VALIMP1") SIZE 49, 08 OF oDlg PIXEL
			@ aPosObj[4,1]+29, 240 SAY xPadL( STR0018, 28 ) SIZE 28, 7 OF oDlg PIXEL 	//Imp. Disc. 
			@ aPosObj[4,1]+29, 267 MSGET Self:oEstVenda:nOrc_Imp When .F. Picture PesqPict("SL1","L1_VALIMP1") SIZE 49, 08 OF oDlg PIXEL
			
		EndIf
		
	
		ACTIVATE MSDIALOG oDlg VALID IIF(lCliPadr, lRet := oObj:ValidaCliente(Self,cCliente,cLoja), .T.) ON INIT EnchoiceBar( oDlg ,;
					{||oObj:Confirma(oGet2:aHeader, oGet2:aCols, aLinhasPg, lTEfPag),Lj600TdOk(Self:aColsPg, oGet2:aHeader, oGet2:aCols,; 
					Self:oEstVenda:lOrc_MovFe) , oDlg:End()},{|| oDlg:End()})
                                                                              
 
Return Nil    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºMetodo    ³Confirma 	       ºAutor  ³Vendas Clientes     ?Data ?24/11/2010  º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Confirma a Janela.	             					    	     º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaLoja / FrontLoja                                        		 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros?																 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³String														     º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Method Confirma(aHeader, aCols, aLinhas, lTEfPag) Class LJEstFrmVenda      
Local nPosPorte := aScan(aHeader, {|c| AllTrim(c[2]) == "PORTE"})  //Posicao do porte do titulo
Local nPosForma := aScan(aHeader, {|c| AllTrim(c[2]) == "L4_FORMA"})   //Posicao da forma do titulo
Local nPosEst := aScan(aHeader, {|c| AllTrim(c[2]) == "L4lEstorn"})   //Posicao do pagamento estornado

If oGet2:oBrowse:nAT    > 0
	
	If nPosEst > 0 .AND. !lTEfPag .and. ( AllTrim(aCols[oGet2:oBrowse:nAT, nPosForma]) $ "CD/CC")
		aLinhas[oGet2:oBrowse:nAT, nPosEst] := aCols[oGet2:oBrowse:nAT, nPosEst]
	Else
		
		If !(AllTrim(aCols[oGet2:oBrowse:nAT, nPosForma]) $ "CD/CC") .And.  !IsMoney(aCols[oGet2:oBrowse:nAT, nPosForma])
		    aLinhas[oGet2:oBrowse:nAT, nPosPorte] := aCols[oGet2:oBrowse:nAT, nPosPorte] 	    
		EndIf 
	EndIf
EndIf
    
   If Self:nOpcX = 4 .and. LjProfile(Self:oEstVenda:nAcesso)
      Self:aColsPg := {}
      Self:aColsPg := aClone(aLinhas)
	  Self:lProssegue := .T.  
   EndIf 
      
Return  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºMetodo    ³CarregaItens     ºAutor  ³Vendas Clientes     ?Data ?25/11/2010  º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     | Alimenta os Arrays aHeader e ACols do Browse de Itens    	     º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaLoja / FrontLoja                                        		 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros?																 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³String														     º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Method CarregaItens() Class LJEstFrmVenda  
Local aArea := GetArea() //workarea ativa
Local aAreaSX3 := SX3->(GetArea()) //Area SX3
Local aCampos := {"L2_PRODUTO","L2_DESCRI", "L2_QUANT", "L2_VRUNIT", "L2_VLRITEM"} //Campos dos itens do orcamento
Local nC  := 0  //Variavel contadora
Local nC2 := 0  //Variavel contadora
Local nCampos := Len(aCampos)   //Tamanho dos campos
	
DbSelectArea("SX3")
SX3->(DbSetOrder(2))

For nC := 1 To nCampos
	SX3->(DbSeek(aCampos[nC]))
	SX3->( aAdd( Self:aHeaderIt, {	X3TITULO()		,;	//01 Titulo
									X3_CAMPO		,;	//02 Campo	
									X3_PICTURE		,;	//03 Picture
									X3_TAMANHO		,;	//04 Tamanho
									X3_DECIMAL		,;	//05 Decimal
									.t.	,;	//06 Valid
									Nil				,;	//07 Usado
									X3_TIPO			,;	//08 Tipo
									X3_ARQUIVO		,;	//09 Arquivo
									"R"		}) )	//10 Contexto //vITUAL
		
Next nC	 

If !Self:lIsTroca
	For nC2 := 1 to Len(Self:oEstVenda:aOrc_Itens)
	    aAdd(Self:aColsIt, Array(nCampos +1))
	    For nC := 1 To nCampos  
	       If Self:Self:aHeaderIt[nC, 10]  = "V" 
	       	  Self:aColsIt[nC2, nC]  :=	CriaVar(aHeader[nC,2],.T.)	
	       Else
	       	  Self:aColsIt[nC2, nC]  := Self:oEstVenda:aOrc_Itens[nC2, nC]  	
	       EndIf	 
	    Next
	    Self:aColsIt[nC2, nCampos + 1] := .F.
	Next nC2  
Else
	aAdd(Self:aColsIt, Array(nCampos +1))
	For nC := 1 To nCampos  
		Self:aColsIt[1, nC]  :=	&("SL2"+"->"+Self:aHeaderIt[nC,2])	
	Next
	Self:aColsIt[1, nCampos + 1] := .F.
EndIf

RestArea(aAreaSX3)
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºMetodo    ³CarregaPagto     ºAutor  ³Vendas Clientes     ?Data ?26/11/2010  º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     | Alimenta os Arrays aHeader e ACols do Browse dos Pagamentos 	     º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaLoja / FrontLoja                                        		 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros?																 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³String														     º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Method CarregaPagto() Class LJEstFrmVenda 

Local aArea := GetArea() //workarea ativa
Local aAreaSX3 := SX3->(GetArea()) //workarea SX3
Local aCampos := {  ; 
					{"L4_DATA", STR0019,nil, "R",nil, __L4_DATA},; //Data
 					{"L4_FORMA", STR0020,nil, "R",nil, __L4_FORMA}, ;//"Forma"
 					{"L4_VALOR",STR0021, PesqPict("SL1","L1_VLRTOT"),"R",nil, __L4_VALOR},; //"Valor"
 					{"PORTE",STR0022, "@!", "R", STR0025, __PORTE},; //Porte
 					{"L4_NUMCART",STR0023, nil, "R",nil, __L4_NUMCART },;   //Cheque
 					{"L4_ADMINIS",STR0024, nil, "R", nil, __L4_ADMINIS},; //Banco/Admin.
 					{"L4_AGENCIA",nil, nil, "R", nil,__L4_AGENCIA},;
 					{"L4_CONTA",nil, nil, "R", nil,__L4_CONTA},;
 					{"L4_COMP", nil, nil, "R", nil, __L4_COMP},;
 					{"L4_DOCTEF",STR0026,nil, "R",nil,  __L4_DOCTEF};
 					}  //Campos do mbrowse

Local nC  := 0  //Variavel contadora
Local nC2 := 0  //Variavel contadora
Local nCampos := 0  //Variavel de campos
Local lSx3 := .f.  //Procura SX3	 

If !Self:oEstVenda:lOrc_MovFe .and. !lTEFPag
	aAdd(aCampos,	{"L4lEstorn", STR0027, nil, "V",STR0028, __L4lEstorn} ) //TEF EStornado 
EndIf			
 					
If cPaisLoc <> "BRA"
 aAdd(aCampos, {"L4_MOEDA", nil, nil, "R", nil, __L4_MOEDA})
 aAdd(aCampos, {"L4_DATA", nil, nil, "R", nil,__L4DATA})
EndIf  
                                                                         

If cPaisLoc == "ARG" .AND. (SL4->(FieldPos("L4_CHEQID")) > 0) 
  aAdd(aCampos, {"L4_CHEQID", nil, nil, "R", nil, __L4_CHEQID})
EndIf 

nCampos := Len(aCampos)

aSort(aCampos,,, {|a, b|, a[6] < b[6]}	)				
	
DbSelectArea("SX3")
SX3->(DbSetOrder(2)) 

For nC := 1 To nCampos 
	lSx3 := SX3->(DbSeek(aCampos[nC, 01]))
	SX3->( aAdd( Self:aHeaderPg, {	IIF(aCampos[nC,02] <> nil, aCampos[nC,02], X3TITULO()	),;	//01 Titulo
									IIF(lSx3, X3_CAMPO, aCampos[nC, 01]),;	//02 Campo	
									IIF(aCampos[nC,03] <> nil, aCampos[nC,03], IIF(lSx3, X3_PICTURE,"")),;	//03 Picture
									IIF(lSx3,X3_TAMANHO, 1),;	//04 Tamanho
									IIF(lSx3,X3_DECIMAL,0)	,;	//05 Decimal
									"",;	//06 Valid
									""	,;	//07 Usado
									IIF(lSx3,X3_TIPO,IIF(Len(Self:oEstVenda:aOrc_Pagtos) > 0, ValType(Self:oEstVenda:aOrc_Pagtos[1, 06]),"C")),;	//08 Tipo
									""	,;	//09 Arquivo
									"",;        //10 Contexto
									IIF(aCampos[nC,05]<> nil, aCampos[nC,05],"")}))	//11 CBOX

Next nC	 

For nC2 := 1 to Len(Self:oEstVenda:aOrc_Pagtos)
    aAdd(Self:aColsPg, Array(nCampos +1))
    For nC := 1 To nCampos        
       If aCampos[nC, 04] = "R"
       	Self:aColsPg[nC2, nC]  := Self:oEstVenda:aOrc_Pagtos[nC2, aCampos[nC, 06]]  
       Else 
       	Self:aColsPg[nC2, nC] := space(Self:aHeaderPg[nC, 4])
       EndIf	
    Next
    Self:aColsPg[nC2, nCampos + 1] := .F.
Next nC2  

RestArea(aArea)
RestArea(aAreaSX3)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±?
±±ºPrograma  ³Lj600ValCliºAutor  ³Vendas Clientes     ?Data ?26/07/12   º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºDesc.     ³Valida o cliente informado pelo usuario                     º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºUso       ³LOJA600                                                     º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
*/
Method ValidaCliente(oEstVenda, cCliente , cLoja )  Class LJEstFrmVenda

Local aArea		:= GetArea()						// Salva posicionamento atual
Local aAreaSA1	:= SA1->(GetArea())					// Salva posicionamento do SA1
Local lRet		:= .T.								// Retorno da funcao
Local cCliPad	:= SuperGetMV("MV_CLIPAD")			// Cliente padrao

DbSelectArea("SA1")
DbSetOrder(1)   

lRet := DbSeek(xFilial("SA1") + cCliente + cLoja ) //Valida se o codigo informado pelo usuario existe.

If !lRet         
	MsgStop(STR0030) //"O cliente selecionado n?o est¨¢ cadastrado!"
Else
	//Valida se e cliente padrao.
	lRet := (AllTrim(cCliente) <> AllTrim(cCliPad)) 
	If !lRet
		Self:lProssegue := .F.
		MsgStop( STR0031 , STR0032 )//"A venda foi realizada para o cliente padrão. Favor informar um cliente diferente do padrão para o estorno."### "Atencao"
	Else
		Self:oEstVenda:lCliPad	 := .F.
		Self:oEstVenda:cOrc_Cli	 := cCliente
		Self:oEstvenda:cOrc_Loja := cLoja
	EndIf 
EndIf

If lRet .AND. ExistBlock("LJ7102") // PE para validar o estorno no PDV
	lRet := ExecBlock("LJ7102",.F., .F.,{Self:oEstVenda})
EndIf 

If !lRet //Caso o ponto de entrada retorne falso o sistema nao pode prosseguir.
	Self:lProssegue := .F.
EndIf
RestArea(aAreaSA1)
RestArea(aArea)

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±?
±±ºPrograma  ³Lj600ValCliºAutor  ³Vendas Clientes     ?Data ?26/07/12   º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºDesc.     ³Valida o cliente informado pelo usuario                     º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºUso       ³LOJA600                                                     º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
*/
Method ShowTroca() Class LJEstFrmVenda

Local oDlg			:= Nil //Objeto da dialog
Local aInfo		:= {} //Guarda informacoes de dimensionamento da tela
Local aSize		:= MsAdvSize() //Dimensionamento da tela
Local aObjects		:= {} //Array com informacao a serem repassadas ao MsObjSize
Local oFont		:= TFont():New('Courier new',,-16,.T.) //Tipo e tamanho da fonte do ListBox
Local aButtons		:= {}
Local oButton1 := Nil

nTotalVenda := 0 
aInfo 	:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}

aObjects := {}
AADD(aObjects,{100,050,.T.,.T.})
AADD(aObjects,{200,200,.T.,.T.})
AADD(aObjects,{200,200,.T.,.T.})
AADD(aObjects,{100,100,.T.,.T.})

aPosObj := MsObjSize(aInfo,aObjects,.T.)

//Cliente padrao
L602ChgCli( "CODCLI", @cCodCli, @cLojaCli, @cNomeCliente)

DEFINE MSDIALOG oDlg TITLE STR0034 From aSize[1],aSize[1] To aSize[6],aSize[5] of oMainWnd PIXEL //'Troca' 

@ aPosObj[1,1],aPosObj[1,2] TO aPosObj[1,3] * 1.7,aPosObj[1,4] OF oDlg PIXEL

//Cliente
@aPosObj[1,1] * 0.3,01 Say STR0010 //'Cliente: '														
@aPosObj[1,1] * 0.3,05 MSGET cCodCli	 SIZE 75,08 Picture "@!" F3 "SA1" VALID L602ChgCli( "CODCLI", @cCodCli, @cLojaCli, @cNomeCliente) 

//Loja
@aPosObj[1,1] * 0.3,15 MSGET cLojaCli SIZE 30, 08 Picture "@!" VALID L602ChgCli( "CODLOJA", @cCodCli, @cLojaCli, @cNomeCliente) 

//Nome do cliente
@aPosObj[1,1] * 0.3,20 MSGET cNomeCliente SIZE 95,08 WHEN .F. Picture "@!"

If (SF1->(FieldPos("F1_VEND1")) > 0)
	@aPosObj[1,1] * 0.3,36 Say STR0050 //"Vendedor: "														
	@aPosObj[1,1] * 0.3,41 MSGET cCodVen	 SIZE 75,08 Picture "@!" F3 "SA3" VALID ExistCpo( "SA3",cCodVen,1 )
EndIf	 

@aPosObj[1,1] * 0.9,01 Say STR0035 //'Cod. Prod: '	
@aPosObj[1,1] * 0.9,05 MSGET oProduto VAR cProduto SIZE 75, 08 Picture "@!" F3 "SB1" VALID Lj7011VldProd(cProduto, 1)

@aPosObj[1,1] * 0.9,15 Say STR0036 //'Produto: '
@aPosObj[1,1] * 0.9,20 MSGET oDescProd VAR cDescProd SIZE 90, 08 WHEN .F. Picture "@!" 

@aPosObj[1,1] * 0.9,33 Say STR0037 //'Qtde: '
@aPosObj[1,1] * 0.9,35 MSGET oQtde VAR cQtde SIZE 30, 08 Picture "@!" VALID Lj7011Trigger('TRB_QUANT',,Val(cQtde)) 

@aPosObj[1,1] * 0.9,41 Say STR0038 //'Valor: '
@aPosObj[1,1] * 0.9,44 MSGET oValor VAR nValor SIZE 50, 08 Picture "@E 999,999.99" VALID Lj7011Trigger('TRB_PRCVEN',,Val(cQtde)) .AND. Lj7011InsProd()

oListProd := TListBox():Create(oDlg, aPosObj[2,1] * 1.9, aPosObj[2,2], Nil, aItens, aPosObj[2,4], aPosObj[2,3],,,,,.T.,,{||.T.},oFont,,,)

Aadd(aButtons,{STR0039,{|| Lj7011DelItem(.F.), oProduto:SetFocus() }, OemToAnsi(STR0039)}) //"Excluir Item"

//Total:
@aPosObj[3,1] * 0.11,01 Say STR0049 //'Total: '
//Total
@aPosObj[3,1] * 0.11,05 MSGET oVendedor VAR nTotalVenda SIZE 75,08 WHEN .F. Picture "@E 999,999.99"

//Botao para incluir devolucao com documento de entrada  
@aPosObj[3,1] * 0.16, 005 BUTTON oButton1 PROMPT STR0051 SIZE 100, 014  ACTION	Eval({ || LJ7011DE(cCodCli,cLojaCli) })  //"Com Documento de Entrada"

//Valido
ACTIVATE MSDIALOG oDlg VALID .T. ON INIT EnchoiceBar( oDlg ,;
					{||Lj7011ExecDev(), oDlg:End()},{|| Lj7011FimClear(), oDlg:End()},,aButtons)

//Para Testes internos pode-se usar a funcao abaixo e comentar a de cima
/*
	ACTIVATE MSDIALOG oDlg VALID .T. ON INIT EnchoiceBar( oDlg ,;
			{||Lj602Dev(cCodCli, cLojaCli , cCodVen),oDlg:End()},{|| Lj7011FimClear(), oDlg:End()},,aButtons)
*/

Return .T.

//--------------------------------------------------------------
/*/{Protheus.doc} LJ7011DE
Tela para pesquisa por documento de entrada

@param xParam Parameter Description
@return xRet Return Description
@author Ricardo Mansano - mansano@totvs.com.br
@since 15/05/2014
/*/
//--------------------------------------------------------------
Function LJ7011DE( cCliente , cLoja )
			
Local aArea		:= GetArea()				// Area Corrente
Local oDlg			:= Nil						// Objeto de tela
Local oMark		:= Nil						// Objeto Markbrowse
Local oGroup1		:= Nil						// Gropo 1
Local oGroup2		:= Nil						// Grupo 2
Local oRadMenu1	:= Nil						// Menu Radio
Local oButton1	:= Nil						// Botao 1
Local oButton2	:= Nil						// Botao 2
Local oButton3	:= Nil						// Botao 3
Local oSay1		:= Nil						// Labels da tela
Local oSay2		:= Nil						// Labels da tela
Local oSay3		:= Nil						// Labels da tela
Local oSay4		:= Nil						// Labels da tela
Local oGet1		:= Nil						// Get da tela
Local oGet2		:= Nil						// Get da tela
Local oGetDoc		:= Nil						// Get da tela doc
Local oGetSerie	:= Nil						// Get da tela serie
Local cGetDI		:= dDataBase		// Data Inicio
Local cGetDF		:= dDataBase		// Data Final
Local cGetDoc		:= Space(TamSx3("L2_DOC")[1])	// Get DOC
Local cGetSerie	:= Space(TamSx3("L2_SERIE")[1])	// Get SERIE
Local nRadMenu1 	:= 1				// Opcaoo Radio
Local nPorVerBtn 	:= 195				// Posicao vertical botoes
Local nLargBotao 	:= 59				// Largua botoes
Local nDistBtn	:= 20				// Distancia das laterais
Local aCpoBrw 	:= {}				// Campos da tabela SL2 que serao exibidos na MsSelect
Local bLDblClick 	:= {|| }			// Bloco de codigo do duplo clique do objeto.
Local cMarca  	:= GetMark()     	// Marca da MsSelect
Local cAliasTemp 	:= GetNextAlias()	// Armazena Proximo alias dispon?el
Local aSL1			:= {}				// Retorno da funcao
Local nI			:= 0				// Contador
Local cNumExp		:= ""				// Expressao L1_NUM
Local cAddSELECT	:= ""				// Expressao com campos adicionais a buscar
Static oBrowser	:= Nil				// Objeto Browser
Local aHeadear  	:= {}   			// Titulo dos campos no cabecalho. 
Local aColSize   	:= {}				// Tamanho das colunas
Static aItensDe  := {}				// Itens
Local oOk 			:= LoadBitmap( GetResources(), "LBOK") 			//Objeto de selecao marcado
Local oNo 			:= LoadBitmap( GetResources(), "LBNO")			//Objeto de selecao desmarcado 
Local cCoCliente	:= Padr(SuperGetMV("MV_CLIPAD",,""),Len(CriaVar("A1_COD",.F.)),'') //Codigo do cliente
Local cLoCliente	:= Padr(SuperGetMV("MV_LOJAPAD"),Len(CriaVar("A1_LOJA",.F.)),'') //Codigo da loja 

Default cCliente 	:= ""
Default cLoja 	:= ""  

If (Empty(cCliente) .OR. Empty(cLoja)) .OR. (	cCliente == cCoCliente	.AND.	cLoja == cLoCliente)		 
	MsgAlert(STR0052)	//"O campo Cliente e Loja são de preenchimento obrigatórios"
	Return Nil
EndIf	

DEFINE MSDIALOG oDlg TITLE STR0053 FROM 000, 000  TO 480, 610 COLORS 0, 16777215 PIXEL //"Pesquisa Troca"

@ 003, 004 GROUP oGroup1 TO 041, 299 PROMPT STR0054 OF oDlg COLOR 0, 16777215 PIXEL //"Buscar Venda Por"
    
@ 014, 013 RADIO oRadMenu1 VAR nRadMenu1 ITEMS STR0055 , STR0056 SIZE 056, 017 ON CHANGE LjChange(nRadMenu1,oSay1,oSay2,oGet1,oGet2,oGetDoc,oGetSerie,oDlg) OF oDlg COLOR 0, 16777215 PIXEL  //"Cliente e Data" ### "No. Cupom / Nota"
    
@ 010, 089 SAY oSay1 PROMPT STR0057 SIZE 059, 007 OF oDlg COLORS 0, 16777215 PIXEL //"Data Inicial Compra:"
@ 025, 089 SAY oSay2 PROMPT STR0058 SIZE 052, 007 OF oDlg COLORS 0, 16777215 PIXEL   // "Data Final Compra:"
    
@ 010, 161 MSGET oGet1 VAR cGetDI SIZE 068, 010 OF oDlg COLORS 0, 16777215 PIXEL
@ 025, 161 MSGET oGet2 VAR cGetDF SIZE 068, 010 OF oDlg COLORS 0, 16777215 PIXEL
@ 010, 161 MSGET oGetDoc VAR cGetDoc SIZE 068, 010 OF oDlg COLORS 0, 16777215 PIXEL
@ 025, 161 MSGET oGetSerie VAR cGetSerie SIZE 068, 010 OF oDlg COLORS 0, 16777215 PIXEL
    
@ 015, 248 BUTTON oButton2 PROMPT STR0059 SIZE 040, 013  OF oDlg PIXEL ; //"Pesquisar"
    									ACTION	Eval({ || LjMsgRun(STR0060,, LJ7011Pesq( nRadMenu1 , cCliente , cLoja ,  cGetDI , cGetDF , cGetDoc , cGetSerie  )   )}) 				//"Aguarde Pesquisando..."
    
@ 048, 004 GROUP oGroup2 TO 184, 302 PROMPT "" OF oDlg COLOR 0, 16777215 PIXEL
            
@ nPorVerBtn, (610/2)-nDistBtn-nLargBotao BUTTON oButton1 PROMPT STR0061 SIZE nLargBotao, 028 OF oDlg PIXEL ACTION {|| Lj7SelDocEnt(aItensDe) ,oDlg:End()}//"Ok"
		
		
@ nPorVerBtn, nDistBtn BUTTON oButton3 PROMPT STR0062 SIZE nLargBotao, 028  ACTION {|| oDlg:End()} OF oDlg PIXEL //"Cancelar"

oGetdoc:Hide()
oGetSerie:Hide()
	
//Monta cabecalho e tamanhos da Grid
aHeadear  	:=	{	""				,STR0063			,STR0064			,STR0065			,;  //"Item"			,"Código"			,"Descrição"
					STR0066			,STR0067			,STR0068			,STR0069			,;	//"Quant."			,"Valor Uni."		,"Valor Item"		,"UM"
					STR0070			,STR0071			,STR0072								} 	//"TES"				,"Série"			,"Doc"		
						 		 
aColSize	:=	{25		,15		,70		,75		;
				,20		,40		,40		,15		;
				,20		,35		,35  	} 	
				
aItensDe      := {}			
		
Aadd(aItensDe,	{.F.	,""		,""		,""		,;
				 ""		,""		,""		,""		,;
				 ""		,""		,""		} )

oBrowser := TCBrowse():New( 050				,006			,294			,131			,;
							  /*bLine*/		,aHeadear		,aColSize		,oGroup2		,;
							  /*cField*/		,/*uValue1*/	,/*uValue2*/	,/*bChange*/	,;
							  bLDblClick		,/*bRClick*/	,/*oFont*/		,/*oCursor*/	,;
							  /*nClrFore*/	,/*nClrBack*/	,/*cMsg*/		,.F.			,;
							  /*cAlias*/		, .T.			,/*bWhen*/		,.F.			,;
							  /*bValid*/		,/*lHScroll*/	,/*lVScroll*/					)
							
If(Len(aItensDe) > 0)
    oBrowser:SetArray(aItensDe) 
    oBrowser:bLine := {|| { 	If(	aItensDe[oBrowser:nAT,1],oOk,oNo),;
		                   			aItensDe[oBrowser:nAt,2],;
		      							aItensDe[oBrowser:nAt,3],;
	      								aItensDe[oBrowser:nAt,4],;
	      								aItensDe[oBrowser:nAt,5],;    
	      								aItensDe[oBrowser:nAt,6],;
		      							aItensDe[oBrowser:nAt,7],;
	      								aItensDe[oBrowser:nAt,8],;
	      								aItensDe[oBrowser:nAt,9],;
	      								aItensDe[oBrowser:nAt,10],;
	      								aItensDe[oBrowser:nAt,11]}}        
EndIf    							

//Evento do Duplo Clique
oBrowser:bLDblClick := {|| 	aItensDe[oBrowser:nAt,1] := !aItensDe[oBrowser:nAt,1],;
		    						aItensDe[oBrowser:nAt,1] :=  aItensDe[oBrowser:nAt,1],;
      								oBrowser:DrawSelect(),;
      								oBrowser:Refresh()}

ACTIVATE MSDIALOG oDlg CENTERED

RestArea(aArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±?
±±ºPrograma  ³LJ7011Pesq  ?Vendas Cliente     ?Data ? 05/15/14 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºDesc.     ? Pesquisa documento de entrada	 				           º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºUso       ?LOJA7011                                                   º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
*/
Static Function LJ7011Pesq( 	nRadMenu1 	, cCliente 	, cLoja 		,  cGetDI ,;
								 	cGetDF 	, cGetDoc 		, cGetSerie  				) 
								 	
Local aArea 			:= GetArea()		// Armazena alias corrente
Local oOk 				:= LoadBitmap( GetResources(), "LBOK") 			//Objeto de selecao marcado
Local oNo 				:= LoadBitmap( GetResources(), "LBNO")				//Objeto de selecao desmarcado
Local cOptionsTemp 	:= GetNextAlias()		// Armazena Proximo alias disponível
Local cFieldExp		:= ""					// Expressao do campo preenchido
Local nI				:= 0						// Contador

Default nRadMenu1 	:= 1
Default cCliente 		:= "" 	 
Default cLoja  		:= ""		  
Default cGetDI  		:= ""
Default cGetDF  		:= ""	
Default cGetDoc  		:= ""
Default cGetSerie 	:= ""  		
								 	
//Limpa o Array para realizar consulta 
aItensDe := {} 

If nRadMenu1 == 1
	cFieldExp := "% L1_EMISSAO >= '" + Dtos(cGetDI) + "' AND L1_EMISSAO  <= '" + Dtos(cGetDF) + "' AND %" 
Else	
	cFieldExp := "% L1_DOC = '" + cGetDoc + "' AND L1_SERIE  = '" + cGetSerie + "' AND %" 
EndIf


BeginSql ALIAS cOptionsTemp  

		%NoParser%
		
		SELECT	 L2_DOC,L2_SERIE,L2_ITEM,L2_PRODUTO,L2_DESCRI,L2_QUANT,L2_VRUNIT,L2_VLRITEM,L2_UM,L2_TES   
	
		FROM %table:SL1% SL1
		INNER JOIN %table:SL2% SL2 ON 	L1_FILIAL 	= 	L2_FILIAL		AND
											L1_NUM		=	L2_NUM
		WHERE	
				L1_FILIAL		=	%xfilial:SL1%				AND	
				L2_FILIAL		=	%xfilial:SL2%				AND	
				L1_CLIENTE   	= 	%exp:cCliente%			AND
				L1_LOJA      	=  	%exp:cLoja%				AND
				L1_SERIE    	<>  " "						AND
				L1_DOC      	<>  " "						AND
				L1_STATUS    	<>  "T"       	       	AND
				%exp:cFieldExp%
				SL1.%notDel%									AND
				SL2.%notDel%
EndSql

DbSelectArea(cOptionsTemp)

While !(cOptionsTemp)->(EOF()) 

		Aadd(aItensDe,  { .F.						,;
				FieldGet(3)						,; //L2_ITEM
				FieldGet(4)						,; //L2_PRODUTO
				FieldGet(5)						,; //L2_DESCRI
				Transform(FieldGet(6)			, PesqPict("SL2","L2_QUANT"))	,; 	//L2_QUANT
				Transform(FieldGet(7)			, PesqPict("SL2","L2_VRUNIT")) 	,; 	//L2_VRUNIT
				Transform(FieldGet(8)			, PesqPict("SL2","L2_VLRITEM"))	,; 	//L2_VLRITEM
				FieldGet(9)						,; //L2_UM
				FieldGet(10)						,; //L2_TES
				FieldGet(2)						,; //L2_SERIE	
				FieldGet(1)						,; //L2_DOC
				}) 

	(cOptionsTemp)->(DbSkip())
	
EndDo

(cOptionsTemp)->( DbCloseArea() )

DbSelectArea( "SL1" ) // Seleção de tabela (preventiva)

		
//Se o Array estiver vazio Limpa tela
If Len(aItensDe) <= 0 
	aItensDe := {} 
					
	Aadd(aItensDe,	{.F.	,""		,""		,""		,;
					 ""		,""		,""		,""		,;
					 ""		,""		,""		} )
					 
	MsgAlert(STR0073)	//"Não encontrou vendas com o filtro selecionado!"
	
Else
	//Carrega o array para a grid 
    oBrowser:SetArray(aItensDe) 
    oBrowser:bLine := {|| { 	If(	aItensDe[oBrowser:nAT,1],oOk,oNo),;
		                   			aItensDe[oBrowser:nAt,2],;
		      							aItensDe[oBrowser:nAt,3],;
	      								aItensDe[oBrowser:nAt,4],;
	      								aItensDe[oBrowser:nAt,5],;    
	      								aItensDe[oBrowser:nAt,6],;
		      							aItensDe[oBrowser:nAt,7],;
	      								aItensDe[oBrowser:nAt,8],;
	      								aItensDe[oBrowser:nAt,9],;
	      								aItensDe[oBrowser:nAt,10],;
	      								aItensDe[oBrowser:nAt,11]}}    

EndIf

RestArea(aArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±?
±±ºPrograma  ³LjChange  ?Vendas Cliente     ?Data ? 05/15/14 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºDesc.     ? Muda os gets da tela	           º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºUso       ?LOJA7011                                                   º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
*/
Static Function LjChange(nRadMenu1		,oSay1			,oSay2		,oGet1	,;
							oGet2			,oGetDoc		,oGetSerie	,oDlg	)

Default nRadMenu1 	:= Nil
Default oSay1 		:= Nil
Default oSay2 		:= Nil
Default oGet1 		:= Nil
Default oGet2 		:= Nil
Default oGetDoc 		:= Nil
Default oGetSerie 	:= Nil
Default oDlg 			:= Nil

If nRadMenu1 == 1	
	oSay1:SetText(STR0057)	//"Data Inicial Compra"
	oSay2:SetText(STR0058)  //"Data Final Compra"
	oGetDoc:Hide()
	oGetSerie:Hide()
	oGet1:Show()
	oGet2:Show()	
Else
	oSay1:SetText(STR0056)//"No. Cupom / Nota"
	oSay2:SetText(STR0071)//"Série"
	oGet1:Hide()
	oGet2:Hide()
	oGetdoc:Show()
	oGetSerie:Show()
EndIf

oDlg:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±?
±±ºPrograma  ³Lj7SelDocEnt  ?Vendas Cliente     ?Data ? 05/15/14 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºDesc.     ? Seleciona Itens com documento de entrada		           º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºUso       ?LOJA7011                                                   º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
*/
Static Function Lj7SelDocEnt(aItensDoc)

Local nX				:= 0 			//Contador

Default aItensDoc     := {}

If Len(aItensDoc) > 0

		For nX := 1 to Len(aItensDoc)
		
		   If aItensDoc[nX][1]
				cProduto  		:= aItensDoc[nX][3]				//Codigo do produto
				cDescProd  	:= aItensDoc[nX][4]			 	//Descricao do produto
				cQtde  		:= aItensDoc[nX][5]				//Quantidade
				nValor  		:= Val(aItensDoc[nX][6])			//Valor unitario
				nPrcTot  		:= Val(aItensDoc[nX][7])			//Valor total Qtde x Preco Unitario
				cUm  			:= aItensDoc[nX][8]			  	//Unidade de medida
				cTesPad   		:= aItensDoc[nX][9]			  	//TES do produto
				cSeriOri		:= aItensDoc[nX][10]				//Serie Original
				cNFOri			:= aItensDoc[nX][11]   			//Nota fiscal original
				cItemOri		:= aItensDoc[nX][2]				//Numero do item original      

				//Insere o produto na lista
				Lj7011InsProd()
				
			EndIf	      
		Next nX		
	
EndIf	

aItens      := {}	  

Return .T.




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±?
±±³Fun‡„o    ³Lj720VldPro?Autor ?Vendas Cliente       ?Data ?16/09/05 ³±?
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±?
±±ºDescri‡„o ³Validacao do produto quando nao tem NF de origem   		  º±?
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
±±³Parametros?Lj720VldProd(ExpC1, ExpN2)                                 ³±?
±±?		 ?ExpC1 - Codigo do produto 							      ³±?
±±?		 ?ExpN2 - Quantidade devolvida							      ³±?
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±?
±±³Uso		 ?Automacao Comercial										  ³±?
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
*/
Function Lj7011VldProd(  cCodProd  ,nQuant   )
Local lRet := .T.   						//Variavel de retorno, controla se o produto foi validado

If !Empty(cCodProd)

	nQuant  := Max(nQuant,1)
	If lRet  := LJSB1SLK(  @cCodProd  ,@nQuant   ,.F.     ) 
		lRet  := Lj7011Trigger(  'TRB_CODPRO'  ,  cCodProd   ,nQuant   )  
		cProduto := cCodProd
	EndIf   

EndIf

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±?
±±ºPrograma  ³Lj720TriggerºAutor  ?Vendas Cliente     ?Data ? 08/24/05 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºDesc.     ? Gatilha o campo descricao do produto, UM e TES.           º±?
±±?         ? Executa o calculo do valor total do item baseado na       º±?
±±?         ?quantidade e no preco unitario digitado.                   º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºParametros³ExpC1 - Campo a ser tratado                                 º±?
±±?         ³ExpC2 - Valor referente ao campo                            º±?
±±?         ³ExpN3 - Quantidade referente ao campo                       º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºUso       ?SIGALOJA - VENDA ASSISTIDA.                                º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
*/
Function Lj7011Trigger( cCampo  ,cValor  ,nQuant )

Local lRet			:= 	.T.								// Retorno da funcao
Local cTesSai		:= SuperGetMV("MV_TESSAI")			// Pega do parametro o TES padrao para saida
Local cTesInt		:= ""								// Codigo do Tes de saida
Local cTabPrecos    := ""                               // Tabela de preco utilizada no caso de possuir cenario de venda
Local nPrcVenda     := ""                               // Preco de venda
Local cCliente      := ""                               // Cliente 
Local cLoja      	:= ""                               // Loja 
Local nMoeda        := 1                                // Moeda definada como 1 pois o cenario de venda somente existe para o Brasil

Default nQuant  		:= 1
     
If lRet
	
	Do Case
	
		Case cCampo $ "TRB_CODPRO"
	
			SB1->(DbSetOrder(1))
			SB1->(DbSeek(xFilial("SB1")+cValor))
			cCliente	:= SA1->A1_COD
			cLoja    	:= SA1->A1_LOJA
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
			//³Parametro da funcao MaTesInt               ?
			//³ExpN1 = Documento de 1-Entrada / 2-Saida   ?
			//³ExpC1 = Tipo de Operacao Tabela "DJ" do SX5?
			//³ExpC2 = Codigo do Cliente ou Fornecedor    ?
			//³ExpC3 = Codigo do gracao E-Entrada         ?
			//³ExpC4 = Tipo de Operacao E-Entrada         ?
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
			cTesInt := MaTesInt( 2	,Padr("6",2)	,cCliente	,cLoja	,;
							     "C",SB1->B1_COD	,NIL)
	
			If !Empty(cTesInt)
				cTesPad := cTesInt
			Else
				If Empty( SB1->B1_TS )
					cTesPad := cTesSai
				Else
					cTesPad := SB1->B1_TS					
				EndIf
			Endif
			
			cDescProd 	:= SB1->B1_DESC
			cQtde		:= 	StrZero(1,3)
					   	
		   	// No caso de utilizar o cenario de venda busca o preco da tabela de preco utilizada 
		   	If lCenVenda
				cTabPrecos := LjXETabPre(cCliente, cLoja) 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
				//³Retorna o valor da tabela de preco DA1 de acordo com a moeda utilizada.?
				//³caso nao encontre a tabela de preco retorna o valor do B0_PRV          ?
	   			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ?
		   		nPrcVenda := MaTabPrVen( cTabPrecos		,cValor		,nQuant			,cCliente	,; 
										cLoja			,nMoeda		, /*dDataVld*/	,/*nTipo*/	,;
										/*lExec*/	)
	   		Else                                                      
				nPrcVenda := Posicione("SB0",1,xFilial("SB0")+cValor,"B0_PRV1")
	   		EndIf 

			nValor		:= nPrcVenda
			nPrcTot	:= A410Arred(1 * nValor ,"D2_TOTAL")
			cUm 		:= SB1->B1_UM
			
	   		
		Case cCampo $ "TRB_QUANT"
	        		    
		    nPrcTot	:= A410Arred(nQuant * nValor ,"D2_TOTAL")
		
		Case cCampo $ "TRB_PRCVEN"
		
			nPrcTot	:= A410Arred(nQuant * nValor ,"D2_TOTAL")
			nTotalVenda += nPrcTot  
	
	EndCase
	
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±?
±±ºPrograma  ³Lj7011InsProdºAutor  ?Vendas Cliente     ?Data ? 08/24/05 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºDesc.     ? Insere o produto na listbox						           º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºUso       ?LOJA7011                                                   º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
*/
Function Lj7011InsProd()

If !Empty(cQtde) .AND. nValor > 0
	nItem += 1
	Aadd(aItens,Padl(nItem,3,'0') +; //Numero do item
						' -> ' +; //Seta
						Padr(AllTrim(cProduto),Len(CriaVar("B1_COD",.F.)),'') +; //Codigo do produto
						' - ' +; //Traco
						SubStr(Padr(AllTrim(cDescProd),Len(CriaVar("B1_DESC",.F.)),''),1,30) +; //Descricao do produto
						' - ' +; //Traco
						Padl(AllTrim(Str(Val(cQtde),7,2)),7,'') +; //Quantidade
						' x ' +; //Sinal de vezes
						Padl(AllTrim(Str(nValor, 10,2)),10,'') +; //Valor unitario
						' = ' +; //Igual
						Padl(AllTrim(Str(nPrcTot,10,2)),10,'')) //Valor total Qtde x Preco Unitario
	
	
	oListProd:Reset()    
	oListProd:SetArray(aItens)
		
		Aadd(aItensTab,{Padl(nItem,3,'0') + ' -> ' + Padr(AllTrim(cProduto),Len(CriaVar("B1_COD",.F.)),'') +;
		              ' - ' + SubStr(Padr(AllTrim(cDescProd),Len(CriaVar("B1_DESC",.F.)),''),1,30) +;
		              ' - ' + Padl(AllTrim(Str(Val(cQtde),7,2)),7,'') +;
		              ' x ' + Padl(AllTrim(Str(nValor, 10,2)),10,'') +;
		              ' = ' + Padl(AllTrim(Str(nPrcTot,10,2)),10,''),; //01 - Linha como esta no listbox
	                  Padl(nItem,3,'0')	,; 			//02 - Numero do item
	                  cProduto				,; 			//03 - Codigo do produto
	                  cDescProd				,; 			//04 - Descricao do produto
	                  cQtde					,; 			//05 - Quantidade
	                  nValor					,; 			//06 - Preco de venda
	                  nPrcTot				,; 			//07 - Preco total - quantidade x preco de venda
	                  cUm					,; 			//08 - Unidade
	                  cTesPad				,; 			//09 - Tes
	                  .F.					,; 			//10 - Produto excluido? .F. = Nao ou .T. = Sim
	                  cSeriOri				,;			//11 - Serie Original
	                  cNFOri				   	,;			//12 - Nota fiscal original
	                  cItemOri			   	 ;			//13 - Numero Item original
	                  }) 
	 
	                  
	Lj7011DelItem(.T.)
	Lj7011ClearSta()
EndIf

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±?
±±ºPrograma  ³Lj7011ClearStaºAutor  ?Vendas Cliente   ?Data ? 08/24/05 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºDesc.     ? Responsavel por limpar as variaveis Static   	           º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºUso       ?LOJA7011                                                   º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
*/
Static Function Lj7011ClearSta()
cProduto 	:= Padr('',Len(CriaVar("B1_COD",.F.)),'') //Codigo do produto
cDescProd	:= ''
cQtde 		:= Space(3)
nPrcTot 	:= 0
nValor		:= 0
cUm 		:= ''
cTesPad 	:= ''
cSeriOri	:= "XX"		//Serie Original
cNFOri		:= "XXXXXX"   //Nota fiscal original
cItemOri	:= ""			//Numero do item original




oProduto:SetFocus()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±?
±±ºPrograma  ³Lj7011ClearStaºAutor  ?Vendas Cliente   ?Data ? 08/24/05 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºDesc.     ? Responsavel por limpar as variaveis Static   	           º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºUso       ?LOJA7011                                                   º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
*/
Function Lj7011GetVar()
Return aItensTab

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±?
±±ºPrograma  ³Lj7011ExecDevºAutor  ?Varejo            ?Data ? 08/24/05 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºDesc.     ? Chama rotina de devolucao via STBRemoteExecute	           º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºUso       ?LOJA7011                                                   º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
*/
Function Lj7011ExecDev()

Local aRetDev 		:= {} //Retorno do remote execute
Local lContinue 	:= .F. //Retorno da execucao remota
Local lRet			:= .F. //Retorno da funcao
Local cCoCliente	:= Padr(SuperGetMV("MV_CLIPAD",,""),Len(CriaVar("A1_COD",.F.)),'') //Codigo do cliente
Local cLoCliente	:= Padr(SuperGetMV("MV_LOJAPAD"),Len(CriaVar("A1_LOJA",.F.)),'') //Codigo da loja 


If Len(aItensTab) > 0
	If AllTrim(cCoCliente) + AllTrim(cLoCliente) ==  AllTrim(cCodCli) + AllTrim(cLojaCli)
		MsgStop(STR0040,STR0041) //"Não ?permitida a troca/devolução de mercadorias para o cliente padrão" # "Atenção" 
	Else
	
		MsgRun(STR0042,STR0041,{|| lContinue := STBRemoteExecute( "Lj602Devol" , { cCodCli, cLojaCli, aItensTab , cCodVen } , Nil , .F. , @aRetDev ) }) //"Aguarde, gerando nota de devolução..." # "Atenção"
		
		If lContinue
		
			If Len(aRetDev) > 0 
			
				If aRetDev[1]
					lRet := .T.		
					Lj7011FimClear()
					MsgInfo(STR0043) //"Nota de devolução gerada com sucesso!"
				Else
					If !Empty(aRetDev[2])
						CoNout(aRetDev[2])
						Alert(aRetDev[2])
					Else
						Alert(STR0045) //"Erro na geração da nota de entrada!"
					EndIf
				EndIf
			
			Else			
				Alert(STR0045) //"Erro na geração da nota de entrada!"				
			EndIf	
			
		Else
			Alert( STR0074) //"Sem conexão com o servidor, tente novamente mais tarde."
		EndIf 
	
	EndIf
Else
	Alert(STR0048) //"Por favor, informe o(s) iten(s) para efetuar a devolução!"
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±?
±±ºPrograma  ³Lj7011FimClearºAutor  ?Varejo   ?Data ? 08/24/05 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºDesc.     ? Limpa dados da tela							   	           º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºUso       ?LOJA7011                                                   º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
*/
Static Function Lj7011FimClear()
cCodCli		:= Padr(SuperGetMV("MV_CLIPAD",,""),Len(CriaVar("A1_COD",.F.)),'') //Codigo do cliente
cLojaCli		:= Padr(SuperGetMV("MV_LOJAPAD"),Len(CriaVar("A1_LOJA",.F.)),'') //Codigo da loja
cNomeCliente 	:= Padr('',Len(CriaVar("A1_NOME",.F.)),'') //Nome do cliente
cProduto 	:= Padr('',Len(CriaVar("B1_COD",.F.)),'') //Codigo do produto
cCodVen		:=	SuperGetMV( "MV_VENDPAD" ) 
cDescProd	:= ''
cQtde 		:= Space(3)
nPrcTot 	:= 0
nValor		:= 0
cUm 		:= ''
cTesPad 	:= ''
aItensTab	:= {}
aItens		:= {}
nItem		:= 0
nTotalVenda := 0  
cSeriOri	:= "XX"		//Serie Original
cNFOri		:= "XXXXXX"   //Nota fiscal original
cItemOri	:= ""				//Numero do item original

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±?
±±ºPrograma  ³Lj7011DelItemºAutor  ?Varejo   ?Data ?          08/24/05 º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºDesc.     ? Exclui item do listbox							   	           º±?
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±?
±±ºUso       ?LOJA7011                                                   º±?
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±?
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±?
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß?
*/
Function Lj7011DelItem(lAtlz)

Local nI := 0 //Variavel de loop

Default lAtlz := .F.

If oListProd:Len() > 0
	If lAtlz
		For nI := 1 To Len(aItensTab)
			If aItensTab[nI][10]				
				oListProd:Modify(aItensTab[nI][1] + " - " + STR0047,nI)
			EndIf
		Next nI
	Else	
		If MsgNoYes(STR0046 + aItensTab[oListProd:GetPos()][2],STR0041) //"Confirma a exclusão do item: " # "Atenção"
			aItensTab[oListProd:GetPos()][10] := .T.
			oListProd:Modify(aItensTab[oListProd:GetPos()][1] + " - " + STR0047,oListProd:GetPos()) //"[Excluido]"
			nTotalVenda := ( nTotalVenda - aItensTab[oListProd:GetPos()][7] ) 
		EndIf
	EndIf
	oListProd:Refresh()				
EndIf

Return .T.



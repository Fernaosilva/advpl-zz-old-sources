#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA590.CH"   

Static aProdSC	        := {}  //Array com produtos a fazer solicitacao de compras
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLOJA590   บAutor  ณVendas Clientes     บ Data ณ  05/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Contem funcoes da Venda com reserva sem estoque            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaloja		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
                                                                                   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLA590VlEtqบAutor  ณ  Vendas Clientes   บ Data ณ  05/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida produtos sem estoque permitindo fazer reserva		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpA2 - Array com as informacoes do Listbox                 บฑฑ
ฑฑบ          ณ        ExpA2[1] - True ou False (para o ListBox)           บฑฑ
ฑฑบ          ณ        ExpA2[2] - Codigo da Loja                           บฑฑ
ฑฑบ          ณ        ExpA2[3] - Nome da Loja                             บฑฑ
ฑฑบ          ณ        ExpA2[4] - Codigo do Produto                        บฑฑ
ฑฑบ          ณ        ExpA2[5] - Array com a qtd em Estoque               บฑฑ
ฑฑบ          ณ        			    [1]-Local                             บฑฑ
ฑฑบ          ณ                      [2]-Qtde Estoque                      บฑฑ
ฑฑบ          ณ        ExpA2[6] - Quantidade a Reservar                    บฑฑ
ฑฑบ          ณ        ExpA2[7] - Texto para ser mostrado no ListBox       บฑฑ
ฑฑบ          ณ        ExpA2[8] - Numero do item na aCols                  บฑฑ
ฑฑบ          ณ        ExpA2[9] - Armazem                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณExpN3 - Numero da linha do listbox em que o usuario esta    บฑฑ
ฑฑบ          ณ        posicionado.                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1 - Logico. Se .T. - Faz a reserva sem estoque          บฑฑ
ฑฑบ          ณ                Se .F. - Nao faz a reserva sem estoque      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SigaLoja/FrontLoja	                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 										         
Function LA590VlEtq(aEstoque, nLinha) 

Local lRet 	   		:= .F.																				 // Retorno da funcao
Local aSalIni   	:= {}        																		 // Array com produto a fazer execauto dos saldos iniciais
Local cStartPath    := GetSrvProfString("Startpath","")													 // Startpath
Local cFilBk		:= cFilAnt																			 // Backup da Falial
Local cFilEnt 		:= Iif(Len(aEstoque[nLinha]) >= 10 .AND. !Empty(aEstoque[nLinha][10]), aEstoque[nLinha][10] , cFilAnt ) // Filial desejada para reserva

Default aEstoque 	:= {}       	// Arraay de estoque
Default nLinha		:= 0        	// Numero da linha 

PRIVATE lMsErroAuto	:= .F.			//Determina se houve algum tipo de erro durante a execucao do ExecAuto

If  (Type("lAutoExec") == "U")
 	lAutoExec   := .F.
EndIf 	
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o produto existe fisicamente na tabela de estoque  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู					  
If Len(aEstoque) > 0 .AND. (nLinha > 0) .AND. ValType(aEstoque[nLinha][5]) == "A"
	cFilAnt := cFilEnt //Seleciono a Filial desejada para reserva
	
	DbSelectArea("SB2")
	DbSetOrder(1) // B2_FILIAL+B2_COD+B2_LOCAL
	If !(DbSeek(xFilial("SB2")+aEstoque[nLinha][4]+aEstoque[nLinha][5][1][1],.T.))
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPara o produto que nao existe fisicamente no SB2, e paraณ
		//ณnao parar o processo no ato da geracao da venda, entao  ณ
		//ณsera criado um registro "zerado" no SB2                 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If  lAutoExec .OR. MsgYesNo(STR0001) //"Faltam informacoes deste produto. Deseja gerar Saldo Inicial para este produto com valor zerado automaticamente?"
			Aadd(aSalIni,{"B9_FILIAL"  	,xFilial("SB9")  				,Nil })		//01 - Filial do sistema
			Aadd(aSalIni,{"B9_COD"    	,aEstoque[nLinha][4]			,Nil })		//02 - Codigo do produto
			Aadd(aSalIni,{"B9_LOCAL" 	,aEstoque[nLinha][5][1][1]		,Nil })		//01 - Local do produto
			Aadd(aSalIni,{"B9_QINI"    	,0								,Nil })		//02 - Quantidade Inicial
			
			MSExecAuto({|x,y| MATA220(x,y)},aSalIni,3)	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se houveram erros durante a execucao da rotina automatica.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If lMsErroAuto
				DisarmTransaction()               
				If  lAutoExec
					ConOut(MostraErro(cStartPath))
				Else	
					MostraErro()
				EndIf
			Else
				lRet := .T.			
			Endif	
	   	Endif
	EndIf	                	
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณParametro de verificacao se ira ser a solicitacao de compraณ
	//ณautomatica ou nao (se ira fazer a pergunta)                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If SuperGetMv("MV_LJGERSC",,1) == 3    
   		If  lAutoExec .OR. MsgYesNo(STR0002) //"Saldo insuficiente em estoque. Deseja gerar uma solicitacao de compras ao gerar o orcamento?"
    		lRet := .T.	             
    	Else
    		lRet := .F.	
   		Endif
	
   	ElseIf SuperGetMv("MV_LJGERSC",,1) == 4 
   		//Caso 4 Permite vender sem estoque e nใo gera solicitacao de compras
   		//neste caso a empresa assume o risco de trabalhar com estoque negativo
   	  	lRet := .T.	
   	Else
   	 	MsgAlert(STR0003)//"Saldo insuficiente em estoque. Sera gerada uma solicita็ใo de compras ao gerar o orcamento."	
   		lRet := .T.
   	EndIf	                	
	 											 					
	cFilAnt := cFilBk 											 				
Endif						

Return(lRet)
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLA590ProSC  บAutorณVendas Clientes     บ Data ณ  05/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega Array aProdSC com os Itens da reserva a gerar       บฑฑ 
ฑฑบ          ณsolicitacao de compras									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณExpC1 := LA590ProSC( ExpA1, ExpN1, ExpC2 ) 		          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpA1 - Array contendo                                      บฑฑ
ฑฑบ          ณ        [1] - Item do produto na aCols                      บฑฑ
ฑฑบ          ณ        [2] - Codigo do produto                             บฑฑ
ฑฑบ          ณ        [3] - Quantidade                                    บฑฑ
ฑฑบ          ณ        [4] - Array contendo                                บฑฑ
ฑฑบ          ณ              [1] - Local                                   บฑฑ
ฑฑบ          ณ              [2] - Quantidade em estoque                   บฑฑ
ฑฑบ          ณ        [5] - Armazem onde sera feita a reserva             บฑฑ
ฑฑบ          ณExpN1 - Numero da linha do laco em que o usuario esta    	  บฑฑ
ฑฑบ          ณExpC2 - Codigo da filial para ser efetuada a reserva        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Nil											              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaloja                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LA590ProSC( aReserva, nX, cFilRes )

Local nPosEntr		:= 0	// Posicao do tipo de Entrega
Local nPosDatEnt    	:= 0	// Posicao da data de Entrega
Local nPosDescPr		:= 0	// Posicao da descricao do produto
Local cDescPr			:= ""	// Descricao do produto
Local nPosUmProd    	:= 0	// Posicao da unidade de medida do produto
Local cUmProd    		:= ""	// Unidade de medida do produto
Local nPosLocal		:= 0	// Posicao do armazem onde sera feita a reserva
Local nQtdSolCom	:= 0    // Quantidade que sera utilizada na solicitacao de compra
Local lAutoExec		:= IsBlind() //execucao sem tela		

Default aReserva 	:= {}        // Array da reserva
Default nX			:= 0         // Numero da linha do laco
Default cFilRes		:= ""        // Filial da reserva

If lAutoExec .OR. Type("aHeader") == "U" //seiji
	cDescPr := POSICIONE("SB1", 1, xFilial("SB1") + aReserva[nX][2], "B1_DESC")
	cUmProd := POSICIONE("SB1", 1, xFilial("SB1") + aReserva[nX][2], "B1_UM")
Else
	nPosEntr		:= Ascan(aHeader, {|x| AllTrim(Upper(x[2])) == "LR_ENTREGA"})	// Posicao do tipo de Entrega
	nPosDatEnt    := Ascan(aHeader, {|x| AllTrim(Upper(x[2])) == "LR_FDTENTR"})	// Posicao da data de Entrega
	nPosDescPr	   	:= Ascan(aHeader, {|x| AllTrim(Upper(x[2])) == "LR_DESCRI"})	// Posicao da descricao do produto
	nPosUmProd    := Ascan(aHeader, {|x| AllTrim(Upper(x[2])) == "LR_UM"})		// Posicao da unidade de medida do produto
	cDescPr		:= aCols[VAL(aReserva[nX][1])][nPosDescPr]
	cUmProd		:= aCols[VAL(aReserva[nX][1])][nPosUmProd]
EndIf


If !Empty(cDescPr) .AND. !Empty(cUmProd) .AND. Len(aReserva) > 0 .AND. (nX > 0) .AND. ValType(aReserva[nX][4]) == "A"

	//Procuramos pelo armazem que foi realizado a reservada
	nPosLocal := Ascan( aReserva[nX][4], {|x| x[1] == aReserva[nX][5]} ) 

	//Verificamos se a quantidade requisitada eh maior que a quantidade presente no armazem escolhido
	If nPosLocal > 0 .AND. aReserva[nX][3] > aReserva[nX][4][nPosLocal][2]
       
		// se a quantidade do armazem escolhido for negativo
		If aReserva[nX][4][nPosLocal][2] < 0
			nQtdSolCom := aReserva[nX][3]	//geramos a SC somente com a quantidade da venda
		Else
			//caso contrario, ele soh gera a SC com a diferenca do saldo disponivel
			nQtdSolCom := aReserva[nX][3] - aReserva[nX][4][nPosLocal][2]
		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCarrega Array aProdSC para gerar solicitacao de compras  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Aadd(aProdSC, {	aReserva[nX][2]							  		,;	//01 - Codigo do Produto
						cDescPr												,;	//02 - Descricao do produto
						cUmProd												,;	//03 - Unidade de medida do produto
						aReserva[nX][4][nPosLocal][1]			 		,;	//04 - Armazen do produto
						nQtdSolCom										,;	//05 - Quantidade
						cFilRes		   							 		,;	//06 - Filial da reserva
						dDatabase + SuperGetMv("MV_LJDATSC",,0)			,;	//07 - Data da Entrega
						aReserva[nX][1]									})	//08 - Posicao do produto na aCols
		
		If (nPosEntr > 0) .AND. (nPosDatEnt > 0)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se esta usando entrega. Se es7tiver assume ณ
			//ณa database + dias do parametro MV_LJDATSC     	  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If  aCols[VAL(aReserva[nX][1])][nPosEntr] == "3" .AND. Type("bRefresh") <> "U"
				aCols[VAL(aReserva[nX][1])][nPosDatEnt] := dDatabase + SuperGetMv("MV_LJDATSC",,0) 
				Eval(bRefresh)
			EndIf
		EndIf

	EndIf
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLA590SetSCบAutor  ณ  Vendas Clientes   บ Data ณ  05/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Seta o valor do parametro para o array aProdSC		      บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametro ณ ExpA1 - Array com produtos a fazer solicitacao de compras  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Nil										                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SigaLoja				                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 		
Function LA590SetSC(aSC)

Default aSC := {}  // Array com produtos a fazer solicitacao de compras

aProdSC := aClone(aSC)          

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLA590GtaSCบAutor  ณ  Vendas Clientes   บ Data ณ  05/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o array aProdSC		      						  บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ ExpA1 - Retorna array aProdSC   		                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SigaLoja				                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Function LA590GtaSC()

Return aProdSC        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLA590GerSCบAutor  ณ  Vendas Clientes   บ Data ณ  05/01/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Faz solicitacao de compra para itens da reserva sem estoqueบฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Nil							   		                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SigaLoja				                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Function LA590GerSC()  

Local nX 			:= 1																//Contador do While, deve ser iniciado com 1
Local aSC1	        := {}  																//Array com as solicitacoes de compra a serem geradas
Local aCabSC1	    := {}  																//Array com cabecalho da solicitacao de compra
local aItSC1		:= {}																//Array com os itens da solicitacao de compra
Local aItOrig		:= {}																//Array com os valores da coluna Itens do aColsDet
Local nPosSolCom    := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_SOLCOM"})		//Posicao do numero da solicitacao de compra gerado para reserva sem estoque
Local cMsgSC        := ""																//Mensagem para o usuario informando que gerou SC(Solicitacao de Compras)
Local nPos			:= 0																//Posicao do aCols que se refere ao elemento do array aProdSC
Local nI			:= 0																//Contador do For
Local aAuxProdSc	:= {}																//Array auxiliar para armazenar os itens validos do array aProdSC
Local bOrdem		:= {}																//bloco de codigo que contem a ordenacao a ser usada
Local nTamSC1It		:= TamSX3("C1_ITEM")[1]												//tamanho do campo C1_ITEM
Local cFilAntBkp	:= xFilial("SC1")													//backup da filial corrente, pois ao gerar o ExecAuto, setamos CFILANT manualmente
Local cFilAux		:= ""																//variavel auxiliar para armazenar a filial onde a solicitacao de compra sera gerada
Local cC1Aprov		:= IIf(SuperGetMv("MV_LJAPRSC",,.F.),"L","")						//indica se a solicitacao de compra sera criada como aprovada
Local nIt			:= 0																//numero do item a ser utilizado pelos itens da solicitacao de compra
Local cStartPath    := GetSrvProfString("Startpath","")
Local nPosAux		:= 0																//Posicao dos itens na Solicitacao de Compras

PRIVATE lMsErroAuto	:= .F.																//Determina se houve algum tipo de erro durante a execucao do ExecAuto

If  (Type("lAutoExec") == "U")
 	lAutoExec   := .F.
EndIf 	

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณESTRUTURA DO VETOR aSC1 - Vetor de solicitacoes de compras   ณ
//ณ	aSC1[n][1] - cabecalho utilizado no MSAutoExec              ณ
//ณ	aSC1[n][2] - vetor com os itens utilizados no MSAutoExec    ณ
//ณ	aSC1[n][3] - vetor com o valor da coluna Item do aCols      ณ
//ณ	aSC1[n][4] - filial onde a solicitacao de compra sera geradaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerificamos se alguma linha foi deletada, pois se foi, teremos|
//|que a excluir do array que vai gerar as solicitacoes de compraณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nI := 1 to Len(aProdSC)
	//Busca no array aAuxProdSC itens iguais, considera sempre o ultimo pois o primeiro
	nPosAux := aScan( aAuxProdSC, {|x| x[8] == aProdSC[nI][8]} )
		
	If nPosAux > 0
		aDel(aAuxProdSC, nPosAux)
		aSize(aAuxProdSC, Len(aAuxProdSC)-1) 
	EndIf
	
	//buscamos no aCols, a linha que vai gerar a solicitacao de compra
	nPos := aScan( aCols, {|x| x[1] == aProdSC[nI][8]} )

	//se a linha do aCols nao foi deletada, adicionamos ao array de itens validos
	If nPos > 0 .AND. !Atail(aCols[nPos])
		Aadd(aAuxProdSC, aProdSC[nI])
	EndIf
Next nI

//restauramos o array aProdSC, mas agora com os itens validos
aProdSC := aClone(aAuxProdSC)


//Se aProdSC nao for vazio gera solicitacao de compras
If !Empty(aProdSC)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณOrganizamos o array aProdSC pelas filiais onde serao geradas as solicitacoes |
	//| de compra, pois com isso, criamos uma solicitacao de compra por Filial.		|
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	bOrdem := { |x,y| x[6] < y[6] }	//organizamos as filiais por ordem crescente
	ASort( aProdSC, Nil, Nil, bOrdem )
	
	While nX <= Len(aProdSC)

		cFilAux := aProdSC[nX][6]	//filial onde a solicitacao de compra sera criada
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//|Alimentamos o vetor com o cabecalho da solicitacao de compra|
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Aadd(aCabSC1,{"C1_EMISSAO"	, dDatabase					, Nil })	//01 - Database do sistema
		Aadd(aCabSC1,{"C1_SOLICIT"	, CriaVar('C1_SOLICIT',.T.)	, Nil })	//02 - Solicitante
		Aadd(aCabSC1,{"C1_FILENT"	, xFilial("SC1")			, Nil })	//03 - Filial Corrente
		
		//para cada solicitacao de compra, resetamos o numero do item
		nIt := 0

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//|Alimentamos o vetor com os itens da solicitacao de compra|
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		While nX <= Len(aProdSC) .AND. cFilAux == aProdSC[nX][6]
			nIt++	//a cada produto da solicitacao de compra, incrementamos o item(C1_ITEM)

			Aadd( aItSC1, {	{"C1_FILIAL"    ,cFilAux		 			,Nil },;	//01 - Filial onde sera gerada a solicitacao de compra
							{"C1_ITEM" 		,PadL(nIt,nTamSC1It,"0")	,Nil },;	//02 - Numero do item
							{"C1_PRODUTO" 	,aProdSC[nX][1] 			,Nil },;	//03 - Produto
							{"C1_UM"   		,aProdSC[nX][3]    			,Nil },;	//04 - Unidade de medida
							{"C1_QUANT"   	,aProdSC[nX][5]    			,Nil },;	//05 - Quantidade a ser feita SC
							{"C1_DATPRF"   	,DDATABASE 					,Nil },;	//06 - Database do sistema
							{"C1_LOCAL"   	,aProdSC[nX][4]    			,Nil },;	//07 - Armazen do produto
							{"C1_EMISSAO"   ,DDATABASE 					,Nil },;	//08 - Database do sistema
							{"C1_DESCRI"   	,aProdSC[nX][2]    			,Nil },;	//09 - Descricao do produto
							{"C1_QTDORIG"   ,aProdSC[nX][5] 			,Nil },;	//11 - Quantidade a ser feita SC
							{"C1_TIPO"   	,1 							,Nil },;	//12 - Tipo
							{"C1_APROV"   	,cC1Aprov					,Nil },;	//13 - Solicitacao de compra aprovada? "L" = Sim. "Vazio" = Nao
							{"C1_DATPRF" 	,aProdSC[nX][7]				,Nil },;	//14 - Database + Conteudo MV_LJDATSC
							{"C1_ORCAM" 	,M->LQ_NUM					,Nil }})	//15 - Numero do Orcamento

			//armazenamos o numero do Item no aCols, pois precisaremos dele para atualizar o campo LR_SOLCOM
			Aadd( aItOrig, Val(aProdSC[nX][8]) )
			nX++
		EndDo

		//armazenamos a solicitacao de compra no array aSC1
		Aadd( aSC1, {aCabSC1, aItSC1, aItOrig, cFilAux} )

		//resetamos os vetores auxiliares
		aCabSC1 := {}
		aItSC1	:= {}
		aItOrig	:= {}
	EndDo	

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//|Criamos as Solicitacoes de Compra, via MSExecAuto|
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nX := 1 to Len(aSC1)

		//setamos CFILANT, pois o MSExecAuto utiliza xFilial()
		CFILANT := aSC1[nX][4]	//filial onde a solicitacao de compra sera gerada

		MSExecAuto( {|x,y,z| MATA110(x,y,z)}, aSC1[nX][1], aSC1[nX][2], 3 )

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se houveram erros durante a execucao da rotina automatica.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lMsErroAuto
			DisarmTransaction()
			If  lAutoExec
				ConOut(MostraErro(cStartPath))
			Else	
				MostraErro()
			EndIf
		Else
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPosiciona na solicitacao de compras gerada. pois a rotina execauto	ณ
			//ณnao retorna posicionada e pode haver dois C1_ORCAM iguais porem com	ณ
			//ณC1_NUM diferente, devido ao fato de ter duas filiais com o mesmo		ณ
			//ณnumero de LQ_NUM e uma delas ter solicitado na outra filial			ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			DbSelectArea("SC1")
			SC1->( DbSetOrder(10) )		//C1_FILIAL + C1_ORCAM
			If !( SC1->(DbSeek(xFilial("SC1") + M->LQ_NUM)) )
				Loop
			Else
				Do While SC1->(!EOF()) .And. xFilial("SC1")+M->LQ_NUM == SC1->(C1_FILIAL+C1_ORCAM)
					If SC1->C1_FILENT == cFilAntBkp
						Exit
					EndIf
					SC1->(DBSkip())
				End
			Endif
			
			If nPosSolCom > 0	
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Monta mensagem   ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
				cMsgSC += STR0008 + aSC1[nX][4] + CHR(10)		//"Para a Filial: "

				//"Foi gerada a Solicita็ใo de Compras n๚mero: "	#" com os itens: "
				cMsgSC += STR0004 + SC1->C1_NUM + STR0005 + CHR(10)

				For nI := 1 To Len( aSC1[nX][2] )
					//buscamos a linha do aCols pelo numero do item, pois alimentamos o campo LR_SOLCOM
					aColsDet[ aSC1[nX][3][nI] ][nPosSolCom] := SC1->C1_NUM

					//"Produto: " + PRODUTO - DESCRICAO	#" Quantidade: " + QUANTIDADE
					cMsgSC +=	STR0006 + AllTrim(aSC1[nX][2][nI][3][2]) + " - " + aSC1[nX][2][nI][9][2] +;
								STR0007 + CValToChar( aSC1[nX][2][nI][5][2] ) + CHR(10)
				Next nI
			Endif

		Endif
	Next nX

	If  !( lAutoExec )
		//Mensagem ao usuario informando o numero e itens da SC gerada
		LA590Msg(,cMsgSC)
	EndIf	

	// Limpa array com produtos a fazer Solicitacao de compras 		
	LA590SetSC()

	//restauramos CFILANT
	CFILANT := cFilAntBkp	
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLA590CncSCบAutor  ณVendas Clientes     บ Data ณ  23/12/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua o Cancelamento da Solicitacao de Compra gerada      บฑฑ
ฑฑบ          ณ atraves da rotina de Reservas.                   		  บฑฑ  
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametro ณ ExpC1 - Numero orcamento com SC	                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ  
ฑฑบRetorno   ณ ExpL1 - Logico. Se .T. - Cancelou SC                       บฑฑ
ฑฑบ          ณ                 Se .F. - Nao Cancelou SC				      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaloja                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LA590CncSC(cNumOrcam,cFilSL1)

Local nX 			:= 0					//Variavel auxiliar
Local aCab			:= {}					//Cabecalho da Solicitacao de compras
Local aItem			:= {}					//Itens da solicitacao de compras 
Local lRet			:= .F.					//Variavel de Retorno da Funcao
Local aCancSC		:= {}             		//Solicitacao de compra ja canceladas
Local nPosNumSC   	:= 0	// Posicao da solicitacao de compra
Local nPosFil   	:= 0	// Posicao da FILIAL de Reserva
Local cFilBkp		:= ""                   // Utilizada para guardar o BKP da filial
Local cMsgSC		:= ""						//Mensagem para Solicita็ใo de Compra
Local aProduto	:= {}						//Variแvel para leitura de itens excluํdos
Local nI 			:= 0					//Variavel auxiliar

Default cNumOrcam	:= ""					//numero do orcamento
Default cFilSL1		:= cFilAnt

PRIVATE lMsErroAuto	:= .F.					//Determina se houve algum tipo de erro durante a execucao do ExecAuto

If  (Type("lAutoExec") == "U")
 	lAutoExec   := .F.
EndIf 	

If !(lAutoExec .OR. Type("aHeader") == "U") 
	nPosNumSC   	:= aScan(aHeader,{|x| Alltrim(Upper(x[2]))=="L2_SOLCOM"})
	nPosFil   	:= aScan(aHeader,{|x| Alltrim(Upper(x[2]))=="L2_FILRES"})
EndIf

If nPosNumSC > 0
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVarre o aCols para cancelar as solicitacaoes de compras  ณ    
	//ณpois em uma venda pode existir itens com SC diferentes   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nX := 1 to Len( aCols ) 
		If !Empty(aCols[nX][nPosNumSC]) .AND. aScan(aCancSC,{|x| x[1]==aCols[nX][nPosNumSC]}) == 0 
			If !Empty(aCols[nX][nPosFil])  	//Se tiver utiliza a filial do aCols 
				cFilSL1 := aCols[nX][nPosFil]
			EndIf
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณLimpa o campo C1_ORCAM para permitir a exclusao      ณ
			//ณda Solicita็ใo de Compra quando deletado um or็amentoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			DbSelectArea("SC1")
			DbSetOrder(1) //C1_FILIAL+C1_NUM+C1_ITEM
			If DbSeek(cFilSL1+aCols[nX][nPosNumSC])
				While !Eof() .AND. (SC1->C1_FILIAL == cFilSL1) .AND. (SC1->C1_NUM == aCols[nX][nPosNumSC])
					aAdd(aProduto,{ SC1->C1_PRODUTO, SC1->C1_DESCRI, SC1->C1_QUANT })
					RecLock('SC1',.F.)  
					REPLACE C1_ORCAM WITH ""
					MsUnLock()
					DbSkip()
				End
				
				cFilBkp := cFilAnt  // Troca a Filial pois a rotina automatica nao encontra
			    cFilAnt := cFilSL1 	// a exclusao em outra filial e nao exclui o pedido de compras
			    
				AADD(aCab ,{"C1_NUM"	,aCols[nX][nPosNumSC] ,Nil})
				AADD(aItem,{{"C1_NUM"	,aCols[nX][nPosNumSC] ,Nil}})
				
				MSExecAuto({|x,y,z| MATA110(x,y,z)},aCab,aItem,5)		
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณVerifica se houveram erros durante a execucao da rotina automatica.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If lMsErroAuto
					DisarmTransaction()
					MostraErro()
				Else	
					cMsgSC += STR0008 + cFilSL1 + CHR(10)						//"Para a Filial: "
					cMsgSC += STR0009 + aCols[nX][nPosNumSC] + STR0005 + CHR(10)		//"Foi excluํda a Solicita็ใo de Compras n๚mero: "	#" com os itens: "
					//"Produto: " + PRODUTO - DESCRICAO	#" Quantidade: " + QUANTIDADE
					For nI := 1 to Len(aProduto)
						cMsgSC +=	STR0006 + AllTrim(aProduto[nI][1]) + " - " + aProduto[nI][2] +;
									STR0007 + CValToChar( aProduto[nI][3] ) + CHR(10)
					Next
					lRet := .T.
				Endif 
				      
				AADD(aCancSC,{aCols[nX][nPosNumSC]})
				aCab	:= {}
				aItem	:= {}
				aProduto := {} 
				
				If  !( lAutoExec )
					//Mensagem ao usuario informando o numero e itens da SC excluํda
					LA590Msg(,cMsgSC)
				EndIf
				cMsgSC := ""
				
				cFilAnt := cFilBkp   // Volta o BKP da filial
			Endif
		Endif
	Next nX
Endif

Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ LA590Msg	บAutor  ณ  Vendas Clientes   บ Data ณ  05/01/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exibe mensagem em tela  									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametro ณ ExpC1 - Cabecalho da mensagem	                          บฑฑ
ฑฑบ			 ณ ExpC2 - Texto da mensagem                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ Nil								                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SigaLoja				                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 										         
Function LA590Msg(cCabec, cTexto)  

Local oFont		:= Nil				//Objeto para fonte apresentada na tela
Local oDlg		:= Nil				//Objeto para apresentacao da tela
Local oMemo		:= Nil				//Objeto para texto apresentada na tela

DEFAULT cTexto	:= ""				//Cabecalho da Mensagem
DEFAULT cTexto	:= ""				//Texto da Mensagem

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta tela com as informacoes dos parametros p exibicao  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE FONT oFont NAME "ARIAL" SIZE 6,16
DEFINE MSDIALOG oDlg TITLE cCabec From 3,0 to 340,417 PIXEL
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
oMemo:oFont:=oFont
DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL   
ACTIVATE MSDIALOG oDlg CENTER
		
Return(Nil)		


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLA590CncVAบAutor  ณVendas Clientes     บ Data ณ  23/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua o Cancelamento da Solicitacao de Compra gerada      บฑฑ
ฑฑบ          ณ atraves da rotina de Reservas, vinda do LOJA701       		  บฑฑ  
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametro ณ ExpC1 - Numero orcamento com SC	                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ  
ฑฑบRetorno   ณ ExpL1 - Logico. Se .T. - Cancelou SC                       บฑฑ
ฑฑบ          ณ                 Se .F. - Nao Cancelou SC				      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigaloja                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LA590CncVA(cNumOrcam,cFilSL1,cNumSolic,cFilSolic)

Local nX			:= 0					//Contador
Local aCab			:= {}					//Cabecalho da Solicitacao de compras
Local aItem			:= {}					//Itens da solicitacao de compras 
Local lRet			:= .F.					//Variavel de Retorno da Funcao
Local cFilBkp		:= ""                   // Utilizada para guardar o BKP da filial
Local cConteudo	:= ""						//Variแvel para conte๚do
Local cMsgSC		:= ""						//Mensagem para Solicita็ใo de Compra
Local aProduto	:= {}						//Variแvel para leitura de itens excluํdos

Default cFilSL1		:= cFilAnt			//Filial anterior
Default cNumSolic		:= ""				//Numero da Solicita็ใo gravada, vinda do loja701
Default cFilSolic		:= ""				//Filial da Solicita็ใo gravada, vinda do loja701 (opcional)

PRIVATE lMsErroAuto	:= .F.					//Determina se houve algum tipo de erro durante a execucao do ExecAuto

If  (Type("lAutoExec") == "U")
 	lAutoExec   := .F.
EndIf 	

If !Empty(cNumSolic)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVarre o SC1 para cancelar as solicitacaoes de compras  ณ    
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(cFilSolic)  	//Se tiver utiliza a filial do aCols 
		cFilSL1 := cFilSolic
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLimpa o campo C1_ORCAM para permitir a exclusao      ณ
	//ณda Solicita็ใo de Compra quando deletado um or็amentoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea("SC1")
	DbSetOrder(1) //C1_FILIAL+C1_NUM+C1_ITEM
	If DbSeek(cFilSL1+cNumSolic)		//Esta solicita็ใo pode ter sido deletada anteriormente. Se sim, nใo executar.
		While !Eof() .AND. (SC1->C1_FILIAL == cFilSL1) .AND. (SC1->C1_NUM == cNumSolic)
			aAdd(aProduto,{ SC1->C1_PRODUTO, SC1->C1_DESCRI, SC1->C1_QUANT })
			RecLock('SC1',.F.)  
			REPLACE C1_ORCAM WITH ""
			MsUnLock()
			DbSkip()
		End
		
		cFilBkp := cFilAnt  // Troca a Filial pois a rotina automatica nao encontra
		cFilAnt := cFilSL1 	// a exclusao em outra filial e nao exclui o pedido de compras
			    
		AADD(aCab ,{"C1_NUM"	,cNumSolic ,Nil})
		AADD(aItem,{{"C1_NUM"	,cNumSolic ,Nil}})
				
		MSExecAuto({|x,y,z| MATA110(x,y,z)},aCab,aItem,5)		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se houveram erros durante a execucao da rotina automatica.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lMsErroAuto
			DisarmTransaction()
			MostraErro()
		Else	
			cMsgSC += STR0008 + cFilSL1 + CHR(10)						//"Para a Filial: "
			cMsgSC += STR0009 + cNumSolic + STR0005 + CHR(10)		//"Foi excluํda a Solicita็ใo de Compras n๚mero: "	#" com os itens: "
					//"Produto: " + PRODUTO - DESCRICAO	#" Quantidade: " + QUANTIDADE
			For nX := 1 to Len(aProduto)
				cMsgSC +=	STR0006 + AllTrim(aProduto[nX][1]) + " - " + aProduto[nX][2] +;
							STR0007 + CValToChar( aProduto[nX][3] ) + CHR(10)
			Next
			lRet := .T.
		Endif 
				      
		If  !( lAutoExec )
			//Mensagem ao usuario informando o numero e itens da SC excluํda
			LA590Msg(,cMsgSC)
		EndIf
			
		cFilAnt := cFilBkp   // Volta o BKP da filial
	Endif
Endif


Return lRet 

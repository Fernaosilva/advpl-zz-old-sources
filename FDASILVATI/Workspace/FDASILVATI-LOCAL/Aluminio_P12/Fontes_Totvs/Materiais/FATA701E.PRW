#INCLUDE "LOJA701E.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"

#DEFINE IT_MARCADO		1    // Selecionado .T. ou .F.
#DEFINE IT_NITEM		2    // Numero do Item
#DEFINE IT_DESCR		3    // Descricao do Item
#DEFINE IT_DTENTR		4    // Data da Entrada
#DEFINE IT_TURNO 		5    // Turno de Entrega
#DEFINE IT_CONTATO		6    // Contato da Entrega

Static lR5 := GetRpoRelease("R5")	//Indica se o release e 11.5

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDBtnResบAutor  ณVendas Clientes     บ Data ณ  24/09/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua o processamento da reserva ou de consulta das reser- บฑฑ
ฑฑบ          ณvas                                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณvoid FTVDBtnRes( ExpN1 )                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpN1 - Tipo da Operacao                                    บฑฑ
ฑฑบ          ณ        1 - Reserva                                         บฑฑ
ฑฑบ          ณ        2 - Consulta de reserva                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑฬออออออออออุออออออออัออออออัออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDBtnRes( nOpcx )
Local aLojas		:= {}						// Contem a relacao de lojas que permitem reserva
Local aProdutos 	:= {}						// Contem a relacao de produtos para a rotina de reservas
Local aReserva		:= {}						// Contem as reservas efetuadas
Local aItens 		:= {}						// Array para pegar o resultado do P.E.FTVD7008
Local nX			:= 0						// Variavel auxiliar
Local nPos			:= 0 						// Variavel auxiliar
Local nPosItem		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ITEM"})][2]		// Posicao do numero do item
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao do codigo do produto
Local nPosDescri	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_DESCRI"})][2]	// Posicao da Descricao do produto
Local nPosQuant		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_QUANT"})][2]	// Posicao da Quantidade
Local nPosDtReserva	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_RESERVA"})  	  		// Posicao do codigo da reserva
Local nPosDtLojaRes	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOJARES"})	  		// Posicao do codigo da reserva
Local nPosDtFilRes 	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_FILRES"})				// Posicao do codigo da filial da empresa da reserva
Local nPosDtLocal  	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_LOCAL"})				// Posicao do local (armazem)
Local nPosDtTes		:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_TES"})				// Posicao do Codigo do TES
Local nPosEntr		:= Ascan(aHeader, {|x| AllTrim(Upper(x[2])) == "LR_ENTREGA"})				// Posicao do Tipo de Entrega
Local cCliPad		:= Padr(GetMv("MV_CLIPAD"),TamSx3("A1_COD")[1])
Local cLojaPad		:= GetMv("MV_LOJAPAD")
Local cMsg 			:= ""
Local lContinua 	:= .F.
Local lProdRes		:= .F.
Local lFTVD7008 		:= ExistBlock("FTVD7008")
Local lFTVD7025		:= ExistBlock("FTVD7025") 
Local lFTVD7025T  	:= ExistTemplate("FTVD7025")
Local aFTVD7025		:= {}  	// Retorno do P.E. FTVD7025
Local nPosDel		:= Len(aHeader) + 1															//Posicao que determina se o item foi deletado
Local lPedVen		:= .T.																		//Verifica se pode utilizar emissao de Pedidos de Venda
Local lVassConc 	:=	SuperGetMV("MV_LJVACC",,.F.)  											//Indica se a venda e concomitante.
Local lRet			:= .T.   																	// Indica se Produto configurado com Enderecamento foi enderecado
Local aProdSemEnd	:= {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Nao executa rotina de reserva quando for Protheus Start   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If __lPyme
	Aviso(STR0008, STR0057, {STR0009}) // "Aten็ใo", "Rotina nใo disponํvel para o Protheus Start." , "Ok"
	Return
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNao executa reserva, se houver selecao de 'Entrega'   ณ
//ณe alguma condicao impeca a utilizacao desta opcao.    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpcx == 1
	If Ascan(aCols, {|x| !x[nPosDel] .AND. x[nPosEntr] == "3" }) > 0 .AND. !FTVDPedVen()
    	lPedVen := .F.
 	EndIf
EndIf

If lPedVen
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Ponto de entrada para tratamento do c๓digo e descricao do produto             ณ
	//ณ Retorno a posicao da aCols que contem o codigo e a descricao do produto       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lFTVD7025T
		aFTVD7025 := ExecTemplate("FTVD7025",.F.,.F.,{nPosProd,nPosDescri} )
		If ValType(aFTVD7025) == "A" .And. Len(aFTVD7025) >= 2
			nPosProd	:= aFTVD7025[1]
			nPosDescri	:= aFTVD7025[2]
		Endif
	Endif
	
	If lFTVD7025
		aFTVD7025 := ExecBlock("FTVD7025",.F.,.F.,{nPosProd,nPosDescri} )
		If ValType(aFTVD7025) == "A" .And. Len(aFTVD7025) >= 2
			nPosProd	:= aFTVD7025[1]
			nPosDescri	:= aFTVD7025[2]
		Endif
	EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Estrutura do array aLojas                                                ณ
	//ณฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤณ
	//ณ[1] - .T. ou .F.                                                          ณ
	//ณ[2] - Codigo da loja (LJ_CODIGO)                                          ณ
	//ณ[3] - Nome da loja (LJ_NOME)                                              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Estrutura do array aProdutos                                             ณ
	//ณฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤณ
	//ณ[1] - .T. ou .F.                                                          ณ
	//ณ[2] - Item do produto na aCols                                            ณ
	//ณ[3] - Codigo do Produto                                                   ณ
	//ณ[4] - Descricao                                                           ณ
	//ณ[5] - Quantidade                                                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Estrutura do array aReserva                                              ณ
	//ณฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤณ
	//ณ[1] - Item do produto na aCols                                            ณ
	//ณ[2] - Codigo do produto                                                   ณ
	//ณ[3] - Quantidade reservada                                                ณ
	//ณ[4] - Codigo da Loja                                                      ณ
	//ณ[5] - Codigo da reserva                                                   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Desabilita as teclas de atalho                                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	FTVDSetKeys(.F.)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Nao permite efetuar reservas para o cliente padrใo                       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If M->LQ_CLIENTE + M->LQ_LOJA == cCliPad + cLojaPad
	
		cMsg := STR0006 //"Nใo ้ permitido efetuar reservas para o cliente padrใo."
		IF nOpcx == 2
			cMsg := cMsg + STR0007 //" Escolha outro cliente para consulta."
		Endif
	
		Aviso( STR0008, cMsg, {STR0009} )  //"Aten็ใo"###"Ok"
		
	Else 
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Pega o codigo da loja local                                              ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Empty(cLojaLocal)
			dbSelectArea("SLJ")
			dbSetOrder(3)	// Filial + RpcEmp + RpcFil
			If dbSeek(xFilial("SLJ")+SM0->M0_CODIGO+FWGETCODFILIAL)
				cLojaLocal := SLJ->LJ_CODIGO
			Endif
		Endif
		
		If !Empty(cLojaLocal)
		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Varre o cadastro de lojas (SLJ) e monta um array de pesquisa             ณ
			//ณ So ira checar as lojas que permitirem reservas (LJ_RESERVA = 1)          ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea("SLJ")
			dbSetOrder(2)	// filial + nome + codigo
			dbSeek(xFilial("SLJ"))
			While !Eof() .And. SLJ->LJ_FILIAL == xFilial("SLJ")
				If SLJ->LJ_RESERVA == "1"
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//| Verifica se a empresa eh a mesma que a empresa local |
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If SM0->M0_CODIGO == SLJ->LJ_RPCEMP
						aAdd( aLojas, { .F., SLJ->LJ_CODIGO, SLJ->LJ_NOME } )
					Endif
				Endif
				dbSkip()
			End
			
			If !Empty( aLojas )
				
				If nOpcx == 1	// Reserva
					If lVassConc
						Aviso( STR0008, STR0056, {STR0009} )  //"Aten็ใo"## "Nao e permitido efetuar reserva quando a venda e concomitante" #"Ok"
        	        Else
						aItens := {}
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณ Chama o ponto de entrada FTVD7008 para checar quais os produtos da acols   ณ
						//ณ deverao aparecer para fazer a reserva.                                   ณ
						//ณฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤณ
						//ณ Ponto de entrada: FTVD7008                                                 ณ
						//ณ Parametros: Nenhum                                                       ณ
						//ณ Retorno: Array com o numero do item na aCols que devera aparecer para o  ณ
						//ณ          usuario escolher se faz a reserva.                              ณ
						//ณ          Exemplo: { "01","03","04" }                                     ณ
						//ณ          Ira incluir na consulta os itens 01, 03 e 04.                   ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						If lFTVD7008
							aItens := ExecBlock("FTVD7008",.F.,.F.)
							If ValType(aItens) <> "A"
								aItens := {}
							Endif
						Endif
					
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณ Varre o aCols e monta array com os produtos do acols, mas verifica se    ณ
						//ณ ainda nao foram reservados                                               ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						If lFTVD7025T .or. lFTVD7025 // Se utilizar o TPL - Optica
							For nX := 1 to Len(aCols)
								If !aCols[nX][Len(aCols[nX])]
									If !Empty(aColsDet[nX][nPosProd]) .And. Empty(aColsDet[nX][nPosDtReserva])
										If !lFTVD7008
											//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
											//| Se nao existe o ponto de entrada FTVD7008 somente checa se o produto movimenta estoque    |
											//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
											lProdRes := .T.
										Else
											lProdRes := (aScan( aItens, aCols[nX][nPosItem] ) > 0)
										Endif
										If lProdRes
											aAdd( aProdutos, { .F., aCols[nX][nPosItem], aColsDet[nX][nPosProd], aCols[nX][nPosDescri], aCols[nX][nPosQuant] } )
										Endif
									Endif
								Endif
							Next nX
							
							If !Empty( aProdutos )
								
								//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
								//ณ Faz a reserva dos produtos 												 ณ
								//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
								aReserva := FTVDReserva( aLojas, aProdutos )
								lContinua := !Empty(aReserva)
								
							Else
								If ( Len(aCols) <= 1 ) .And. ( aTail( aCols[1] ) .Or. Empty(aColsDet[1][nPosProd]) )
									Aviso( STR0008, STR0010, {STR0009} ) //"Aten็ใo"###"Nใo hแ produtos para reservar."###"Ok"
								Else
									Aviso( STR0008, STR0011, {STR0009} ) //"Aten็ใo"###"Os produtos atuais estใo reservados."###"Ok"
								EndIf
							Endif
						Else // Padrao
							For nX := 1 to Len(aCols)
								If !aCols[nX][Len(aCols[nX])]
									If !Empty(aCols[nX][nPosProd]) .And. Empty(aColsDet[nX][nPosDtReserva])
										If !lFTVD7008
											//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
											//|Se nao existe o ponto de entrada FTVD7008 somente checa se o produto movimenta estoque |
											//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
											lProdRes := (Posicione("SF4",1,xFilial("SF4")+aColsDet[nX][nPosDtTes],"SF4->F4_ESTOQUE") == "S")
										Else
											lProdRes := (aScan( aItens, aCols[nX][nPosItem] ) > 0)
										Endif
										If lProdRes
											aAdd( aProdutos, { .F., aCols[nX][nPosItem], PadR(aCols[nX][nPosProd], TamSx3("B1_COD")[1]), aCols[nX][nPosDescri], aCols[nX][nPosQuant] } )
											// Verifica se Produto foi enderecado antes de fazer a reserva
											If !FTVDSerial(.F.,nX)
												Aadd(aProdSemEnd,aProdutos[nX])
									        Endif
								        Endif                
									Endif
								Endif
							Next nX
							If Len(aProdSemEnd) > 0								   
							   	cMsg := STR0079 //"Para que o Produto seja Reservado corretamente, sera necessario preencher o campo Endereco na Tela de Detalhes dos Itens, tecla <F8> para os seguinte(s) Produto(s):"
							   	For nX = 1 to Len(aProdSemEnd)
									cMsg := cMsg + Chr(13)+Chr(10) + aProdSemEnd[nX][2] + " - " + Alltrim(aProdSemEnd[nX][3]) + " - " + aProdSemEnd[nX][4]
								Next nX
								MsgInfo( cMsg ) 
							Endif	
						
							If !Empty( aProdutos )
							
								//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
								//ณ Faz a reserva dos produtos 												 ณ
								//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
								If lRet
									aReserva := FTVDReserva( aLojas, aProdutos )
									lContinua := !Empty(aReserva)
								Endif	
								
							Else
								If ( Len(aCols) <= 1 ) .And. ( aTail( aCols[1] ) .Or. Empty(aCols[1][nPosProd]) )
									Aviso( STR0008, STR0010, {STR0009} ) //"Aten็ใo"###"Nใo hแ produtos para reservar."###"Ok"
								Else
									Aviso( STR0008, STR0011, {STR0009} ) //"Aten็ใo"###"Os produtos atuais estใo reservados."###"Ok"
								EndIf
							Endif
						Endif
					EndIf
				Else
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Faz a consulta das reservas												 ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					FTVDConsRes( aLojas, M->LQ_CLIENTE, M->LQ_LOJA )
						
				Endif
							
			Else
				Aviso( STR0008, STR0012,{STR0009} ) //"Aten็ใo"###"Nใo foi encontrada nenhuma loja cadastrada que permita reserva. Verifique o cadastro de lojas (SLJ)."###"Ok"
			Endif
			
		Else
			Aviso( STR0008, STR0013+SM0->M0_CODIGO+STR0014+FWGETCODFILIAL+STR0015,{STR0009} ) //"Aten็ใo"###"A loja local (empresa: "###", filial: "###") nใo foi encontrada no cadastro de lojas (SLJ). Fa็a o seu cadastro antes de efetuar uma reserva."###"Ok"
		Endif
	
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Faz o tratamento dos dados da reserva                                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cMsg := ""
	If lContinua .and. nOpcx == 1	// Reserva
		For nX := 1 to Len( aReserva )
		    If lFTVD7025T .or. lFTVD7025
			    nPos := aScan( aColsDet, { |x| x[1]+x[nPosProd] == aReserva[nX][1]+aReserva[nX][2] } )
			Else
				nPos := aScan( aColsDet, { |x| x[1]+x[2] == aReserva[nX][1]+PadR(aReserva[nX][2], TamSx3("LR_PRODUTO")[1]) } )
			Endif
			If nPos > 0
				aColsDet[nPos][nPosDtLojaRes]	:= aReserva[nX][4]
				aColsDet[nPos][nPosDtReserva]	:= aReserva[nX][5]
				aColsDet[nPos][nPosDtFilRes]	:= Posicione("SLJ",1,xFilial("SLJ")+aReserva[nX][4],"LJ_RPCFIL")
				aColsDet[nPos][nPosDtLocal]	:= aReserva[nX][6]
			Else
				Conout("01. FATA701E - FTVDBtnRes: O array aColsDet nao foi atualizado com os dados da reserva.")
			Endif
			cMsg := cMsg + Chr(10) + aReserva[nX][1] + "-" + aReserva[nX][2] + " " + Posicione("SB1",1,xFilial("SB1")+aReserva[nX][2],"SB1->B1_DESC")
		Next nX
		
		If IsBlind()
			Conout( STR0016+cMsg ) //"Foram realizadas as reservas dos produtos:"
		Else
			MsgInfo( STR0016+cMsg ) //"Foram realizadas as reservas dos produtos:"
		EndIf
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Habilita as teclas de atalho                                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	FTVDSetKeys(.T.)
	
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDReservaบAutor ณVendas Clientes     บ Data ณ  24/09/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a consulta e a reserva dos produtos e tambem cria os    บฑฑ
ฑฑบ          ณorcamentos para a emissao da venda na outra loja            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณExpA1 := FTVDReserva( aExpA2, aExpA3 )                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpA2 - Array contendo:                                     บฑฑ
ฑฑบ          ณ        [1] - .F.                                           บฑฑ
ฑฑบ          ณ        [2] - Codigo da loja                                บฑฑ
ฑฑบ          ณ        [3] - Nome da loja                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณExpA3 - Array contendo:                                     บฑฑ
ฑฑบ          ณ        [1] - .F.                                           บฑฑ
ฑฑบ          ณ        [2] - Item do produto na aCols                      บฑฑ
ฑฑบ          ณ        [3] - Codigo do produto                             บฑฑ
ฑฑบ          ณ        [4] - Descricao do produto                          บฑฑ
ฑฑบ          ณ        [5] - Quantidade                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpA1 - Array contendo:                                     บฑฑ
ฑฑบ          ณ        [1] - Item do produto na aCols                      บฑฑ
ฑฑบ          ณ        [2] - Codigo do produto                             บฑฑ
ฑฑบ          ณ        [3] - Quantidade reservada                          บฑฑ
ฑฑบ          ณ        [4] - Codigo da loja                                บฑฑ
ฑฑบ          ณ        [5] - Codigo da reserva                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFTVDBtnRes  (FATA701)                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDReserva( aLojas, aProdutos )
Local aArea			:= Lj7GetArea({"SA1","SA2","SL1","SL2","SL4"})
Local aRet 			:= {}
Local aEstoque 		:= {}
Local aLocais 		:= {}
Local aSldEst		:= {}
Local aReserva 		:= {}
Local aCliente		:= {}

Local cMsg 			:= ""
Local cArmazem 		:= ""

Local nX 			:= 0
Local nY 			:= 0
Local nZ 			:= 0
Local nCont 		:= 0
Local nQuant 		:= 0
Local nPos 			:= 0

Local lTodasLojas	:= .F.
Local lTodosProds	:= .F.
Local lContinua 	:= .F.
Local lReserva 		:= .F.

Local oOk 			:= LoadBitmap(GetResources(), "LBOK")
Local oNo 			:= LoadBitmap(GetResources(), "LBNO")
Local oWhite		:= LoadBitmap(GetResources(), "BR_BRANCO")
Local oDlgConsulta
Local oLojas
Local oTodasLojas
Local oProdutos
Local oTodosProds
Local oDlgEstoque
Local oEstoque
Local aLjSemArmazem := {}		// Array que contem as lojas sem armazem cadastrado
Local cLjSemArmazem := ""		// Variavel que contem as lojas sem armazem cadastrado ( Eh o label mostrado ao usuario )
Local nLjSemArmazem := 0		// Contador do for next para alimentacao e leitura da array

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta tela para o usuario selecionar os produtos/lojas para reserva      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Empty(aProdutos) .And. !Empty(aLojas)
	If isBlind()
		For nX := 1 To Len(aLojas)
			If aLojas[nX][2] == M->AUTRESERVA
				aLojas[nX][1] := .T.                
				lContinua     := .T.
			EndIf
		Next
		If !lContinua
			Final(STR0077) //"A Loja Informada para reserva nใo foi encontrada."
		EndIf         
		//Escolhe todos os produtos de acols
		For nX := 1 To Len(aProdutos)
			aProdutos[nX][1] := .T.
		Next		
	Else	
		DEFINE MSDIALOG oDlgConsulta TITLE STR0017 FROM 0,0 TO 300,490 PIXEL OF oDlgVA //"Consulta de Estoques / Identifica็ใo de lojas"
		
		@ 08,08 LISTBOX oLojas FIELDS HEADER "",STR0018 FIELDSIZES 14,130 SIZE 230,55 PIXEL FONT aFontes[3] OF oDlgConsulta //"Loja"
		oLojas:SetArray(aLojas)
		oLojas:bLDblClick := {|| (aLojas[oLojas:nAt,1] := !aLojas[oLojas:nAt,1]) }
		oLojas:bLine := {|| {If(aLojas[oLojas:nAt,1],oOk,oNo),aLojas[oLojas:nAt,3] }}
		
		@ 65,12 CHECKBOX oTodasLojas VAR lTodasLojas PROMPT STR0019 SIZE 53,8 PIXEL OF oDlgConsulta; //"Selecionar Todas"
		ON CHANGE {|| aEval(aLojas,{|x| x[1]:= lTodasLojas }),oLojas:Refresh() }
		
		@ 75,08 LISTBOX oProdutos FIELDS HEADER "",STR0020,STR0021,STR0022 FIELDSIZES 14,40,123,40 SIZE 230,55 PIXEL FONT aFontes[3] OF oDlgConsulta  //"Codigo"###"Descri็ใo"###"Quant."
		oProdutos:SetArray(aProdutos)
		oProdutos:bLDblClick := {|| (aProdutos[oProdutos:nAt,1] := !aProdutos[oProdutos:nAt,1])}
		oProdutos:bLine := {|| {If(aProdutos[oProdutos:nAt,1],oOk,oNo),;
		aProdutos[oProdutos:nAt,3],aProdutos[oProdutos:nAt,4],;
		Transform(aProdutos[oProdutos:nAt,5],PesqPict("SL2","L2_QUANT")) }}
		
		@ 133,12 CHECKBOX oTodosProds VAR lTodosProds PROMPT STR0023 SIZE 53,8 PIXEL OF oDlgConsulta; //"Selecionar Todos"
		ON CHANGE {|| aEval(aProdutos,{|x| x[1]:= lTodosProds }),oProdutos:Refresh() }
		
		DEFINE SBUTTON FROM 133, 180 TYPE 1 ACTION (lContinua:=.T.,oDlgConsulta:End()) ENABLE PIXEL OF oDlgConsulta
		DEFINE SBUTTON FROM 133, 210 TYPE 2 ACTION oDlgConsulta:End() ENABLE PIXEL OF oDlgConsulta
		
		ACTIVATE MSDIALOG oDlgConsulta CENTERED
	EndIf
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Limpa os arrays aLojas e aProdutos. Deixa so os que foram selecionados   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nCont := 0
For nX := Len(aLojas) to 1 Step -1
	If !aLojas[nX][1]
		aDel( aLojas, nX )
		nCont ++
	Endif
Next nX
aSize( aLojas, Len(aLojas)-nCont )

nCont := 0
For nX := Len(aProdutos) to 1 Step -1
	If !aProdutos[nX][1]
		aDel( aProdutos, nX )
		nCont ++
	Endif
Next nX
aSize( aProdutos, Len(aProdutos)-nCont )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se foi selecionada alguma loja ou produto para a pesquisa       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lContinua .And. aScan(aLojas,{ |x| x[1] }) == 0 
	Aviso( STR0008, STR0024, {STR0009} ) //"Aten็ใo"###"Nใo foi selecionada nenhuma loja para consulta"###"Ok"
	lContinua := .F.
Endif
If lContinua .And. aScan(aProdutos,{ |x| x[1] }) == 0
	Aviso( STR0008, STR0025, {STR0009} ) //"Aten็ใo"###"Nใo foi selecionado nenhum produto para consulta"###"Ok"
	lContinua := .F.
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEstrutura do array aEstoque                                               ณ
//ณ(Utilizada para mostrar os saldos dos estoques das outras lojas)          ณ
//ณ                                                                          ณ
//ณaEstoque[1] - True ou False (para o ListBox)                              ณ
//ณaEstoque[2] - Codigo da Loja                                              ณ
//ณaEstoque[3] - Nome da Loja                                                ณ
//ณaEstoque[4] - Codigo do Produto                                           ณ
//ณaEstoque[5] - Array com a qtd em Estoque                                  ณ
//ณ              [1]-Local                                                   ณ
//ณ              [2]-Qtde Estoque                                            ณ
//ณaEstoque[6] - Quantidade a Reservar                                       ณ
//ณaEstoque[7] - Texto para ser mostrado no ListBox                          ณ
//ณaEstoque[8] - Numero do item na aCols                                     ณ
//ณaEstoque[9] - Armazem                                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEstrutura do array aSldEst                                                ณ
//ณ                                                                          ณ
//ณaSldEst[1] - Numero do item                                               ณ
//ณaSldEst[2] - Codigo do produto                                            ณ
//ณaSldEst[3] - Descricao do produto                                         ณ
//ณaSldEst[4] - Quantidade solicitada para reserva                           ณ
//ณaSldEst[5] - Array contendo:                                              ณ
//ณ             [1] - Local                                                  ณ
//ณ             [2] - Qtde Estoque                                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Faz a consulta dos estoques das lojas da rede via RPC                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEstoque 	:= {}
aSldEst 	:= {}
cMsg 		:= ""
If lContinua
	For nX := 1 to Len(aLojas)
		SLJ->(dbSetOrder(1))
		If SLJ->(dbSeek(xFilial("SLJ")+aLojas[nX][2]))
			aLocais := Lj080Local( Alltrim(SLJ->LJ_LOCAL), 2 )
			If empty( aLocais )
				aadd( aLjSemArmazem , SLJ->LJ_RPCFIL )
			endif
			
				aSldEst := FTVDSldEst( aProdutos, aLocais, SLJ->LJ_RPCFIL )
				
				If ValType( aSldEst ) == "A"
					aAdd( aEstoque, { .F., SLJ->LJ_CODIGO, Trim(SLJ->LJ_NOME), "", 0, 0, Trim(SLJ->LJ_NOME), "" } )
					For nY := 1 to Len( aSldEst )

						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//|soma as quantidades de todos os locais (almoxarifados)                               |
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//						nQuant := 0
//						aEval( aSldEst[nY][5], { |x| nQuant += x[2] } )

						For nZ := 1 to Len( aSldEst[nY][5] )
						
							cArmazem 	:= aSldEst[nY][5][nZ][1]
							nQuant 		:= aSldEst[nY][5][nZ][2]
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//| Alimenta a array aEstoque para montar a tela com os resultados                      |
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							aAdd( aEstoque, { .F.,; 					// True ou False (para o ListBox)
											SLJ->LJ_CODIGO,;           // Codigo da Loja
											Trim(SLJ->LJ_NOME),; 		// Nome da Loja 
											aSldEst[nY][2],;			// Codigo do Produto
											aSldEst[nY][5],; 			// Array com a qtd em Estoque | [1]-Local | [2]-Qtde Estoque 
											aSldEst[nY][4],;			// Quantidade a Reservar
											Subst(aSldEst[nY][2],1,20)+" "+Subst(aSldEst[nY][3],1,25)+" "+cArmazem+"  "+Transform(nQuant,PesqPict("SB2","B2_QATU")),;		// Texto para ser mostrado no ListBox
											aSldEst[nY][1],;			// Numero do item na aCols
											aSldEst[nY][5][nZ][1] } )	// Armazem
											
						Next nZ
					Next nY
				Endif
				
		Endif
	Next nX
	
	If !Empty( cMsg )
		Aviso( STR0008, STR0026 + Substr(cMsg,1,Len(cMsg)-2),{STR0009} ) //"Aten็ใo"###"Nใo foi possํvel estabelecer comuni็ใo com as lojas: "###"Ok"
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Se existir alguma loja sem o armazem cadastrado eh mostrada a mensagem abaixo como aviso ao usuario.  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if !empty(aLjSemArmazem)
		For nLjSemArmazem := 1 to len( aLjSemArmazem )
			cLjSemArmazem += aLjSemArmazem[nLjSemArmazem]  + " , "
		Next
		if len(cLjSemArmazem) > 5  // Tem mais de um elemento 
		
			cLjSemArmazem := Substr(cLjSemArmazem,1,Len(cLjSemArmazem)-8) + " e " + Substr(cLjSemArmazem,Len(cLjSemArmazem)-4 , 2 )
			// Substituo o penultimo " , " por  " e "  alem de Retirar o ultimo " , "
		else
			cLjSemArmazem := Substr(cLjSemArmazem,1,Len(cLjSemArmazem)-3)  // Retiro o ultimo " , "
		Endif
		Aviso( STR0008, STR0051 + space(1) + cLjSemArmazem + space(1) + STR0052 ,{STR0009} ) //"Aten็ใo"###"Os produtos da(s) loja(s)" + xx, yy, zz + "Nao serใo visualizados porque os seus armazens nใo foram informados." ###"Ok"		
	endif

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta a tela com o resultado da consulta do estoque para o usuario       ณ
	//ณ escolher onde fazer a reserva                                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	lReserva := .F.
	If !Empty(aEstoque)	    
		If IsBlind()             
			//Reserva do primeiro local de estoque encontrado para a loja escolhida que possua saldo
			lContinua:=.F.
			For nX := 1 To Len(aEstoque)
				aEstoque[nX][1] := If(Empty(aEstoque[nX][4]),.F.,FTVDVldRes( aEstoque, nX ))
				If aEstoque[nX][1]                                
					lReserva :=.T.
					lContinua:=.T.					
					Exit
				EndIf
			Next
			If !lContinua
				Final(STR0078) //"A Loja Informada para reserva nใo possui local/estoque suficiente."
			EndIf				
		Else
			lContinua := .T.
			While lContinua
				DEFINE MSDIALOG oDlgEstoque TITLE STR0027 FROM 0,0 TO 300,530 PIXEL OF oDlgVA //"Consulta de Estoques"
			
				@ 08,08 LISTBOX oEstoque FIELDS HEADER "",STR0028 FIELDSIZES 14,100 SIZE 250,118 PIXEL FONT aFontes[3] OF oDlgEstoque  //"Loja Codigo          Descri็ใo                Local      Saldo"
				oEstoque:SetArray(aEstoque)
				oEstoque:bLine := {|| { If(Empty(aEstoque[oEstoque:nAt][4]),oWhite,If(aEstoque[oEstoque:nAt,1],oOk,oNo)),;
										aEstoque[oEstoque:nAt,7] }}
				oEstoque:bLDblClick := {|| aEstoque[oEstoque:nAt,1] := If(Empty(aEstoque[oEstoque:nAt][4]),.F.,FTVDVldRes( aEstoque, oEstoque:nAt )) }
									
				@ 133,180 BUTTON STR0029 PIXEL SIZE 32,14 ACTION (lReserva:=.T.,oDlgEstoque:End()) OF oDlgEstoque //"Reservar"
				@ 133,215 BUTTON STR0030 PIXEL SIZE 32,14 ACTION (lContinua:=.F.,oDlgEstoque:End()) OF oDlgEstoque //"Cancelar"
				
				ACTIVATE MSDIALOG oDlgEstoque CENTERED
		
				If lReserva
					aEval( aEstoque, { |x| If(x[1].And.!Empty(x[4]),lContinua:=.F.,Nil) } )
				Endif		
			End
		EndIf
	Else
		Aviso( STR0008, STR0031, {STR0009} ) //"Aten็ใo"###"Nใo hแ informa็๕es para serem consultadas."###"Ok"
	Endif                                         

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEstrutura do array aReserva                                               ณ
	//ณฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤณ
	//ณaReserva[1]-Codigo da Loja                                                ณ
	//ณaReserva[2]-Array contendo:                                               ณ
	//ณ            [1] - Item do produto na aCols                                ณ
	//ณ            [2] - Codigo do produto                                       ณ
	//ณ            [3] - Quantidade                                              ณ
	//ณ            [4] - Array contendo                                          ณ
	//ณ                  [1] - Local                                             ณ
	//ณ                  [2] - Quantidade em estoque                             ณ
	//ณ            [5] - Armazem                                                 ณ
	//ณaReserva[3]-Codigo da reserva (SC0)                                       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aReserva := {}
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Se o usuario pressionou o botao "Reservar" verifica se hah alguma reservaณ
	//ณ selecionada                                                              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lReserva
		For nX := 1 to Len(aEstoque)
			If aEstoque[nX][1] .And. !Empty(aEstoque[nX][4])
				nPos := aScan( aReserva, { |x| x[1] == aEstoque[nX][2] } )
				If nPos == 0		
					aAdd( aReserva, { aEstoque[nX][2], {{aEstoque[nX][8], aEstoque[nX][4], aEstoque[nX][6], aEstoque[nX][5], aEstoque[nX][9]}}, ""  } )
				Else
					aAdd( aReserva[nPos][2], {aEstoque[nX][8], aEstoque[nX][4], aEstoque[nX][6], aEstoque[nX][5], aEstoque[nX][9]} )
				Endif
			Endif
		Next nX
	Endif
	
	cMsg := ""
	If !Empty(aReserva)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Armazenas os dados do cliente em um array para enviar via RPC para cadas-ณ
		//ณ tra-lo na outra loja se necessario                                       ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea("SA1")
		For nX:=1 to FCount()
			aAdd(aCliente,{Field(nX),FieldGet(nX)})
		Next nX
	
		For nX := 1 to Len(aReserva) 
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//| Posiciona o arquivo de lojas (SLJ)                                                  |
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			SLJ->(dbSetOrder(1))
			SLJ->(dbSeek(xFilial("SLJ")+aReserva[nX][1]))

			cReserva := FTVDGeraSC0( aReserva[nX][2], dDatabase+SLJ->LJ_DIASRES, aCliente, SLJ->LJ_RPCFIL )
			
			If ValType(cReserva) == "C" .and. !Empty(cReserva)
				aReserva[nX][3] := cReserva
			Else
				cMsg += Trim(SLJ->LJ_NOME)
			Endif	
		
		Next nX
	
		If !Empty(cMsg)
			Aviso( STR0008, STR0032 + Substr(cMsg,1,Len(cMsg)-2), {STR0009} ) //"Aten็ใo"###"Nใo foi possํvel estabelecer comunica็ใo com a(s) loja(s): "###"Ok"
		Endif
	
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta o array de retorno com as informacoes da reserva                   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aRet := {}
	For nX := 1 to Len( aReserva )
		SLJ->(dbSetOrder(1))
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//| Verifica se retornou um numero de reserva                                           |
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If SLJ->(dbSeek(xFilial("SLJ")+aReserva[nX][1])) .And. !Empty(aReserva[nX][3])
			For nY := 1 to Len( aReserva[nX][2] )
				aAdd( aRet, { aReserva[nX][2][nY][1],;		// Item do produto na aCols
							aReserva[nX][2][nY][2],;			// Codigo do produto
							aReserva[nX][2][nY][3],;			// Quantidade reservada
							aReserva[nX][1],;					// Codigo da loja
							aReserva[nX][3],;					// Codigo da reserva
							aReserva[nX][2][nY][5] } )		// Armazem da reserva
			Next nY
		Endif
	Next nX
Endif

FTVDRestArea(aArea)
Return aRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDVldRes บAutor ณVendas Clientes     บ Data ณ  11/11/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a validacao no dblclick no ListBox da escolha dos       บฑฑ
ฑฑบ          ณprodutos/lojas. Valida se o produto tem saldo em estoque e  บฑฑ
ฑฑบ          ณnao permite escolher o mesmo item em duas lojas diferentes  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณExpL1 := FTVDVldRes( ExpA2, ExpN3 )                         บฑฑ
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
ฑฑบRetorno   ณExpL1 - Logico. Se .T. - Faz a selecao da linha             บฑฑ
ฑฑบ          ณ                Se .F. - Nao faz a selecao da linha         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FTVDVldRes( aEstoque, nLinha )
Local lRet 		:= !aEstoque[nLinha][1]
Local nPos		:= 0
Local lTemSaldo	:= .F.
Local cMvLjGerSC:= cValToChar( SuperGetMv("MV_LJGERSC",,1) ) //conteudo do parametro MV_LJGERSC

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Soh faz a validacao se o usuario estiver selecionando o produto          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !aEstoque[nLinha][1]
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se o produto esta sendo selecionado em duplicidade              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nPos := aScan( aEstoque, { |x| ( x[1] .And. x[8]+x[4] == aEstoque[nLinha][8]+aEstoque[nLinha][4] ) } )
	If nPos > 0 
		Aviso( STR0008, STR0033, {STR0009} ) //"Aten็ใo"###"Nใo poderแ ser selecionado o mesmo item em 2 lojas."###"Ok"
		lRet := .F.
	Endif

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica o saldo em estoque                                              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet
		nPos := aScan( aEstoque[nLinha][5], { |x| x[1] == aEstoque[nLinha][9] } )
		If nPos > 0 
			If aEstoque[nLinha][5][nPos][2] >= aEstoque[nLinha][6]
				lTemSaldo := .T.
			Endif	
		Endif
		
		If !lTemSaldo
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica se usa reserva sem estoque. Se usar chama funcao para validar   ณ
   			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   
   			If lR5 .AND. ( (IsBlind() .AND. cMvLjGerSC == "2") .OR. (!IsBlind() .AND. cMvLjGerSC $ "2|3") )
				If  FindFunction("LA590VlEtq")
			    	lRet := LA590VlEtq(aEstoque, nLinha)
			    EndIf
			ElseIf !IsBlind() //Type("lAutoExec") <> "L" .OR. !lAutoExec		
				Aviso( STR0008, STR0034, {STR0009} ) //"Aten็ใo"###"Saldo insuficiente."###"Ok"
				lRet := .F.
			Else
				Conout(STR0008 + " - " + STR0034) //"Aten็ใo"###"Saldo insuficiente."###"Ok"
				lRet := .F.
		    EndIf
		EndIf
	EndIf

EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDSldEst บAutor  ณVendas Clientes     บ Data ณ  26/09/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a consulta de saldo em estoque dos produtos             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณExpA1 := FTVDSldEst( ExpA2, ExpA3, ExpC1 )                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpA2 - Array contendo:                                     บฑฑ
ฑฑบ          ณ        [1] - .F.                                           บฑฑ
ฑฑบ          ณ        [2] - Item do produto na aCols                      บฑฑ
ฑฑบ          ณ        [3] - Codigo do produto                             บฑฑ
ฑฑบ          ณ        [4] - Descricao do produto                          บฑฑ
ฑฑบ          ณ        [5] - Quantidade                                    บฑฑ
ฑฑบ          ณExpA3 - Array com os locais (almoxarifados)                 บฑฑ
ฑฑบ          ณExpC1 - Codigo da filial para pesquisa do estoque           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpA1 - Array contendo:                                     บฑฑ
ฑฑบ          ณ        [1] - Numero do item                                บฑฑ
ฑฑบ          ณ        [2] - Codigo do produto                             บฑฑ
ฑฑบ          ณ        [3] - Descricao do produto                          บฑฑ
ฑฑบ          ณ        [4] - Quantidade solicitada para reservar           บฑฑ
ฑฑบ          ณ        [5] - Array contendo:                               บฑฑ
ฑฑบ          ณ              [1] - Local                                   บฑฑ
ฑฑบ          ณ              [2] - Qtde Estoque                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDSldEst( aProdutos, aLocais, cFilEst )
Local aRet 		:= {}
Local nX 		:= 0
Local nY 		:= 0
Local nSaldo	:= 0

Default cFilEst	:= xFilial("SB2")

dbSelectArea("SB2")
dbSetOrder(1)	// filial + cod + local 

For nX := 1 to Len(aProdutos)
	aAdd( aRet, { aProdutos[nX][2], aProdutos[nX][3], aProdutos[nX][4],aProdutos[nX][5], {} } )
	For nY := 1 to Len(aLocais)
		If dbSeek(cFilEst+aProdutos[nX][3]+aLocais[nY])
			nSaldo := SaldoSb2()
		Else
			nSaldo := 0
		Endif
		aAdd( aRet[Len(aRet)][5], { aLocais[nY], nSaldo } )
	Next nY	
Next nX

Return aRet 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDGeraSC0  บAutorณVendas Clientes    บ Data ณ  29/09/01   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a reserva no SC0                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณExpC1 := FTVDGeraSC0( ExpA1, ExpD1, ExpA2, ExpC2 )          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpA1 - Array contendo                                      บฑฑ
ฑฑบ          ณ        [1] - Item do produto na aCols                      บฑฑ
ฑฑบ          ณ        [2] - Codigo do produto                             บฑฑ
ฑฑบ          ณ        [3] - Quantidade                                    บฑฑ
ฑฑบ          ณ        [4] - Array contendo                                บฑฑ
ฑฑบ          ณ              [1] - Local                                   บฑฑ
ฑฑบ          ณ              [2] - Quantidade em estoque                   บฑฑ
ฑฑบ          ณ        [5] - Armazem onde sera feita a reserva             บฑฑ
ฑฑบ          ณExpD1 - Data de validade da reserva                         บฑฑ
ฑฑบ          ณExpA2 - Array com os dados do cliente (SA1)                 บฑฑ
ฑฑบ          ณ        [1] - Campo                                         บฑฑ
ฑฑบ          ณ        [2] - Conteudo do campo                             บฑฑ
ฑฑบ          ณExpC2 - Codigo da filial para ser efetuada a reserva        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpC1 - Numero da reserva gerada (SC0->C0_NUM)              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDGeraSC0( aReserva, dValidade, aCliente, cFilRes )
Local aOperacao := {}							// Variavel para utilizacao da funcao de reservas
Local aLote 	:= {"","","",""}				// Variavel para utilizacao da funcao de reservas
Local nPosCGC	:= aScan(aCliente,{|x| Alltrim(Upper(x[1]))=="A1_CGC" })
Local nPosCod	:= aScan(aCliente,{|x| Alltrim(Upper(x[1]))=="A1_COD" })
Local nPosLoja	:= aScan(aCliente,{|x| Alltrim(Upper(x[1]))=="A1_LOJA" })
Local nPosFil	:= aScan(aCliente,{|x| Alltrim(Upper(x[1]))=="A1_FILIAL"})
Local nX 		:= 0
Local nUso		:= 0
Local cFilSc0	:= cFilAnt
Local cFilAux	:= ""
Local cCGC		:= ""
Local cNumero 	:= ""
Local lRet 		:= .F.
Local nSaveSx8 	:= 0
Local cMvLjGerSC:= cValToChar( SuperGetMv("MV_LJGERSC",,1) ) //conteudo do parametro MV_LJGERSC
Local nPosSublote	:= aScan(aHeaderDet,{|x| Alltrim(Upper(x[2]))=="LR_NLOTE" })
Local nPosLote		:= aScan(aHeaderDet,{|x| Alltrim(Upper(x[2]))=="LR_LOTECTL" })
Local nPosEndereco	:= aScan(aHeaderDet,{|x| Alltrim(Upper(x[2]))=="LR_LOCALIZ" })
Local nPosNumSerie	:= aScan(aHeaderDet,{|x| Alltrim(Upper(x[2]))=="LR_NSERIE" })
Local nPosaCols		:= 0
Local lLA590PSC		:= FindFunction("LA590ProSC")	//Verifica se existe a funcao LA590ProSC (LOJA590.PRW)

Private aHeaderAux 
Private aColsAux 

Default cFilRes	:= xFilial("SC0")
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEstrutura do array aLote:              ณ
//ณ---------------------------------------ณ
//ณ[1] - Sublote                          ณ
//ณ[2] - Lote                             ณ
//ณ[3] - Endereco                         ณ
//ณ[4] - Numero Serie                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Altera o valor de cFilAnt para gerar a reserva na filial correta        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cFilAux := cFilAnt
cFilAnt := cFilRes

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta array com aHeader e aCols somente com os dados necessarios para a ณ
//ณ rotina de reserva                                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeaderAux := {}
dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("C0_VALIDA ")
		nUso++
		AADD(aHeaderAux,{ TRIM(X3Titulo()),;
		SX3->X3_CAMPO,;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		SX3->X3_VALID,;
		SX3->X3_USADO,;
		SX3->X3_TIPO,;
		SX3->X3_ARQUIVO,;
		SX3->X3_CONTEXT }	)
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializa as variaveis da acols                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aColsAux := Array(nUso+1)
aColsAux[1] := dValidade
aColsAux[nUso+1] := .F.

cCGC := aCliente[nPosCGC][2]

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe SA1 for exclusiva e o cliente nao existir na filial onde esta sendo feita a reserva, incluimos eleณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("SA1")
SA1->( dbSetOrder(3) )

If !SA1->( DbSeek(xFilial("SA1") + cCGC) )
	nSaveSx8 := GetSx8Len()	
	aCliente[nPosCod][2] := GetSx8Num("SA1","A1_COD")
	aCliente[nPosLoja][2]:= "01"

	While (GetSX8Len() > nSaveSx8)
		ConfirmSx8()
	End

	aCliente[nPosFil][2] := xFilial("SA1")

	Begin Transaction 

	RecLock("SA1",.T.)
	For nX := 1 To Len(aCliente)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//| Os dicionarios das empresas deverao estar identicos, mas foi colocado esse fieldPos |
		//| para garantir que o sistema nao vai 'abendar' caso essa premissa seja falsa.        |
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If FieldPos(aCliente[nX][1]) > 0
			FieldPut( FieldPos(aCliente[nX][1]), aCliente[nX][2] )
		Endif

	Next nX

	MsUnlock()

	End Transaction 

Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณReposiciono no SA1 como seguranca para a possibilidade de haver registros com A1_CGC duplicado na base.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SA1")
dbSetOrder(1)
DbSeek(xFilial("SA1")+aCliente[nPosCod][2] +aCliente[nPosLoja][2] )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAjusta a variavel para o controle da a430Reserv()                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aOperacao := {1,"LJ",SA1->A1_COD,cUserName,cFilSc0,STR0035 + M->LQ_NUM + STR0036 + cFilAux} //"Pedido:"###" Filial:"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEfetua a Reserva  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len(aReserva)
	nSaveSx8 := GetSx8Len()
	If nX == 1
		cNumero := GetSx8Num("SC0","C0_NUM")
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//|Atualizando o array aLote                                                            |
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If IsBlind() 
		aLote := {aColsDet[nX][nPosSublote] ,;
				  aColsDet[nX][nPosLote]    ,;
				  aColsDet[nX][nPosEndereco],;
				  aColsDet[nX][nPosNumSerie]}		
	Else
		nPosaCols	:= Val(aReserva[nX][1])
		aLote := {aColsDet[nPosaCols][nPosSublote] ,;
				  aColsDet[nPosaCols][nPosLote]    ,;
				  aColsDet[nPosaCols][nPosEndereco],;
				  aColsDet[nPosaCols][nPosNumSerie]}
	EndIf
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Cria a reserva no SC0                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	lRet := a430Reserv(aOperacao,;
						cNumero,;				// Numero da reserva 
						aReserva[nX][2],;		// Produto da reserva
						aReserva[nX][5],; 		// Armazem da reserva 
						aReserva[nX][3],;		// Quantidade a ser reservada
						aLote,;
						aHeaderAux,;
						aColsAux,;
						Nil,;
						.T.)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Vincula a reserva ao or็amento para que nao seja manipulada   ณ
	//ณ pelo programa Controle de Reservas (MATA340).                 ณ
	//ณ Procedimento tambem utilizado para amarracoes entre pedidos   ณ
	//ณ (SC6) e reservas (SC0) no modulo de faturamento               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet
		SC0->(DbSetOrder(1))	// C0_FILIAL+C0_NUM+C0_PRODUTO+C0_LOCAL
		If SC0->(MsSeek( xFilial("SC0")+cNumero+aReserva[nX][2]+aReserva[nX][5] ))
			RecLock("SC0",.F.) 
			SC0->C0_QUANT  -= aReserva[nX][3]
			SC0->C0_QTDPED += aReserva[nX][3]
	    	SC0->(MsUnLock())
	  	EndIf
  	Endif

	If lRet .And. nX == 1
		While (GetSX8Len() > nSaveSx8)
			ConfirmSx8()
		End
	Endif

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se usa reserva sem estoque    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                                        
	If lR5 .AND. lLA590PSC .AND. cMvLjGerSC $ "2|3"
		//Chama funcao para incluir o produto na SC
    	LA590ProSC(aReserva, nX, cFilRes)
    EndIf
	
Next nX

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Volta o valor original de cFilAnt                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cFilAnt := cFilAux

Return cNumero

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDConsResบAutor ณVendas Clientes     บ Data ณ  01/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a consulta das reservas nas lojas da rede            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณvoid FTVDConsRes( ExpA1, ExpC1, ExpC2 )                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpA2 - Array contendo:                                     บฑฑ
ฑฑบ          ณ        [1] - .F.                                           บฑฑ
ฑฑบ          ณ        [2] - Codigo da loja                                บฑฑ
ฑฑบ          ณ        [3] - Nome da loja                                  บฑฑ
ฑฑบ          ณExpC1 - Codigo do cliente                                   บฑฑ
ฑฑบ          ณExpC2 - Codigo da loja do cliente                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA701                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDConsRes( aLojas, cCliente, cLoja )
Local nX			:= 0
Local lCancelar		:= .F.
Local cGetCliente	:= ""
Local cMsg 			:= ""
Local cObs			:= ""
Local aConsulta		:= {}
Local aReservas 	:= {}
Local aRet 			:= {}

Local oOk 			:= LoadBitmap(GetResources(), "LBOK")
Local oNo 			:= LoadBitmap(GetResources(), "LBNO")
Local oDlgConsulta
Local oConsulta

Default cCliente 	:= SA1->A1_COD
Default cLoja		:= SA1->A1_LOJA

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Consulta as reservas                                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SC0->(dbSetOrder(1))
SLJ->(dbSetOrder(1))
For nX := 1 to Len( aLojas )
	If SLJ->(dbSeek(xFilial("SLJ")+aLojas[nX][2]))
		dbSelectArea("SC0")
		dbSeek(SLJ->LJ_RPCFIL)
		While !Eof() .And. SC0->C0_FILIAL == SLJ->LJ_RPCFIL
			If SC0->C0_TIPO == "LJ" .And. AllTrim( SC0->C0_DOCRES ) == AllTrim( cCliente )
				cObs := SC0->C0_OBS
				aAdd( aConsulta, { .F.,; 						// Controle do listbox
									SLJ->LJ_CODIGO,;			// Codigo da loja
									Trim(SLJ->LJ_NOME),;		// Nome da loja
									SC0->C0_PRODUTO,;			// Codigo do produto
									Posicione("SB1",1,xFilial("SB1")+SC0->C0_PRODUTO,"B1_DESC"),;	// Descricao do produto
									SC0->C0_QTDORIG,;			// Quantidade da reserva
									SC0->C0_NUM,;				// Codigo da reserva
									SC0->C0_EMISSAO,;			// Data de emissao da reserva
									SC0->C0_VALIDA,;			// Data da validade do orcamento
									SC0->C0_LOCAL,; 			// Local (armazem) onde esta reservado o produto
									cObs } )					// Observacao 
			Endif
			SC0->(dbSkip())
		End
    Endif
Next nX

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta tela para informar ao usuario as reservas para o cliente           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Empty(aConsulta)
	cGetCliente := SA1->A1_COD + " - " + SA1->A1_NOME
	DEFINE MSDIALOG oDlgConsulta TITLE STR0037 FROM 0,0 TO 300,490 PIXEL OF oDlgVA  //"Consulta Reservas"
	@ 10,8 SAY OemToAnsi(STR0038) PIXEL OF oDlgConsulta //"Cliente:"
	@ 10,30 MSGET oCliente VAR cGetCliente WHEN .F. SIZE 130,08 PIXEL OF oDlgConsulta

	@ 25,8 LISTBOX oConsulta FIELDS HEADER "",STR0018,STR0039,STR0040,STR0041,STR0042,STR0043,STR0044; //"Loja"###"Produto"###"Qtd"###"Reserva"###"Emissใo"###"Validade"###"Observa็ใo"
	FIELDSIZES 14,60,90,30,40,35,40,40,120 SIZE 230,100 PIXEL FONT aFontes[3] OF oDlgConsulta
	
	oConsulta:SetArray(aConsulta)      
	oConsulta:bLDblClick := {|| (aConsulta[oConsulta:nAt,1] := !aConsulta[oConsulta:nAt,1]) }
	oConsulta:bLine := {|| { Iif(aConsulta[oConsulta:nAt,1],oOk,oNo),aConsulta[oConsulta:nAt,3],;
	Alltrim(aConsulta[oConsulta:nAt,4])+"-"+Alltrim(aConsulta[oConsulta:nAt,5]),;
	aConsulta[oConsulta:nAt,6],aConsulta[oConsulta:nAt,7],;
	aConsulta[oConsulta:nAt,8],aConsulta[oConsulta:nAt,9],;
	aConsulta[oConsulta:nAt,11] }}

	@ 133,210 BUTTON STR0045     PIXEL SIZE 32,14 ACTION oDlgConsulta:End() OF oDlgConsulta //"Sair"

	ACTIVATE MSDIALOG oDlgConsulta CENTERED
Else
	Aviso( STR0008, STR0046, {STR0009} ) //"Aten็ใo"###"Nใo hแ reservas para este cliente."###"Ok"
Endif	

If lCancelar
	aReservas := {}
	For nX := 1 To Len(aConsulta)
		If aConsulta[nX][1]
			aAdd(aReservas, {	aConsulta[nX][7],;		// Codigo da reserva 
								aConsulta[nX][2],;		// Codigo da loja
								aConsulta[nX][4],;		// Codigo do produto
								aConsulta[nX][10] })	// Local (armazem) da reserva
		Endif
	Next nX
	
	If !Empty(aReservas)
		aRet := FTVDCancRes( aReservas )
		cMsg := ""
		For nX := 1 to Len(aRet)
			If !aRet[nX][2]
				cMsg := cMsg + aRet[nX][1] + ", "
			Endif		
		Next nX
		
		If !Empty(cMsg)
			Aviso( STR0008, STR0047 + Substr(cMsg,1,Len(cMsg)-2) + STR0048, {STR0009} ) //"Aten็ใo"###"A reserva "###" nใo puderam ser canceladas."###"Ok"
		Else
			Aviso( STR0008, STR0049, {STR0009} ) //"Aten็ใo"###"A reserva foi cancelada."###"Ok"
		Endif
	Else
		Aviso( STR0008, STR0050, {STR0009} )  //"Aten็ใo"###"Nใo foi escolhida nenhuma reserva para cancelamento."###"Ok"
	Endif
Endif

Return( Nil )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDCancResบAutor  ณVendas Clientes     บ Data ณ  17/08/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz o cancelamento das reservas.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณExpA1 := FTVDCancRes( ExpA2 )                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpA2 - Array contendo:                                     บฑฑ
ฑฑบ          ณ        [1]-Numero da Reserva                               บฑฑ
ฑฑบ          ณ        [2]-Codigo da Loja                                  บฑฑ
ฑฑบ          ณ        [3]-Codigo do Produto                               บฑฑ
ฑฑบ          ณ        [4]-Local (Armazem)                                 บฑฑ
ฑฑบ          ณ        [5]-Filial da reserva (Obrigat๓rio se nao informar  บฑฑ
ฑฑบ          ณ            o codigo da loja                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpA1 - Array contendo:                                     บฑฑ
ฑฑบ          ณ        [1]-Numero da reserva                               บฑฑ
ฑฑบ          ณ        [2]-.T./.F. Se consegiu ou nao fazer o cancelamento บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณFATA701                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDCancRes( aReserva ,lJob )
Local aArea 		:= GetArea()
Local aAreaSl2		:= SL2->(GetArea())
Local aRet 			:= {}
Local aOperacao 	:= {3,"LJ","",cUserName,cFilAnt}	// Variavel para utilizacao da funcao de reservas
Local aLote 		:= {"","","",""}							// Variavel para utilizacao da funcao de reservas
Local nX 			:= 0
Local lCancela 		:= .F.
Local cFilAux 		:= cFilAnt
Local cFilTrab		:= ""
Local nPosSublote	:= 0
Local nPosLote		:= 0
Local nPosEndereco	:= 0
Local nPosNumSerie	:= 0  
DEFAULT lJob		:= .F.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEstrutura do array aLote:              ณ
//ณ---------------------------------------ณ
//ณ[1] - Sublote                          ณ
//ณ[2] - Lote                             ณ
//ณ[3] - Endereco                         ณ
//ณ[4] - Numero Serie                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lJob
	nPosSublote	 := aScan(aHeaderDet,{|x| Alltrim(Upper(x[2]))=="LR_NLOTE" })
	nPosLote	 := aScan(aHeaderDet,{|x| Alltrim(Upper(x[2]))=="LR_LOTECTL" })
	nPosEndereco := aScan(aHeaderDet,{|x| Alltrim(Upper(x[2]))=="LR_LOCALIZ" })
	nPosNumSerie := aScan(aHeaderDet,{|x| Alltrim(Upper(x[2]))=="LR_NSERIE" })	
Endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColoca o array em ordem de lojas                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSort(aReserva,,,{|a,b| a[2]<b[2]})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVarre o array de reservas e faz o cancelamento                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SLJ->(dbSetOrder(1))
For nX :=1  to Len( aReserva )
	cFilTrab := ""
	If Len(aReserva[nX]) >= 5 .And. !Empty(aReserva[nX][5])
		cFilTrab := aReserva[nX][5]
	Else
		If SLJ->(dbSeek(xFilial("SLJ")+aReserva[nX][2]))
			cFilTrab := SLJ->LJ_RPCFIL
		Endif
	Endif
	
	If !Empty(cFilTrab)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//| Altera o valor de cFilAnt para o cancelamento da reserva na filial correta          |
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cFilAnt := cFilTrab
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Vincula a reserva ao or็amento para que nao seja manipulada   ณ
		//ณ pelo programa Controle de Reservas (MATA340).                 ณ
		//ณ Procedimento tambem utilizado para amarracoes entre pedidos   ณ
		//ณ (SC6) e reservas (SC0) no modulo de faturamento               ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		SC0->(dbSetOrder(1))	// C0_FILIAL+C0_NUM+C0_PRODUTO+C0_LOCAL
		If SC0->(dbSeek( xFilial("SC0")+aReserva[nX][1]+aReserva[nX][3]+aReserva[nX][4] ))
			SC0->(RecLock("SC0",.F.))
			SC0->C0_QUANT  += SC0->C0_QTDPED
			SC0->C0_QTDPED -= SC0->C0_QUANT
			SC0->(MsUnlock())
		Endif 
		If lJob
			SL2->(DbSetOrder(4))
			If SL2->(DbSeek(xFilial("SL2")+ aReserva[nX][1])) //FILIAL+RESERVA
				aLote := {SL2->L2_NLOTE,;
						  SL2->L2_LOTECTL,;
						  SL2->L2_LOCALIZ,;
						  SL2->L2_NSERIE}
			Endif		
		Else
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//|Atualizando o array aLote                                                            |
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			aLote := {aColsDet[nX][nPosSublote] ,;
					  aColsDet[nX][nPosLote]    ,;
					  aColsDet[nX][nPosEndereco],;
					  aColsDet[nX][nPosNumSerie]}
	  	Endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//|Chama a funcao de cancelamento                                                       |
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		lCancela 	:= a430Reserv(aOperacao,aReserva[nX][1],aReserva[nX][3],aReserva[nX][4],0,aLote,{},{})
		aAdd( aRet, { aReserva[nX][1], lCancela } )
        SC0->(MsUnLock())
	Endif
Next nX

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColoca o array em ordem de lojas                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cFilAnt := cFilAux

RestArea(aArea)
RestArea(aAreaSl2)
Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFATA701E  บAutor  ณVendas Clientes     บ Data ณ  08/01/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ira limpar os dados do orcamento quando nใo tiver mais  re-บฑฑ
ฑฑบ          ณ serva                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณExpA1 := FTVDAtuResOrc( ExpN1 )                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpN1 - Numero do orcamento a ser verificado                บฑฑ
ฑฑบ          ณExpL1 - Define se deleta todos as reservas                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDAtuResOrc (cOrcamento, lApaga)

Local nConta		:= 0
Local aArea			:= FTVDGetArea({"SL1","SL2","SL4"})
Local nPosItem		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_ITEM"})][2]				// Posicao do numero do item
Local nPosProd		:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]			// Posicao do codigo do produto
Local nPosDtReserva	:= Ascan(aPosCpoDet,{|x| Alltrim(Upper(x[1])) == "LR_RESERVA"})	// Posicao do codigo da reserva
Local lReserva	:= .F. 

DEFAULT cOrcamento 	:= M->LQ_NUM
DEFAULT lApaga		:= .F.

DBSelectArea("SL1")
DbSetOrder(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ0ฟ
//ณVerifica se o orcamento ja foi Salvoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ0ู
If !DbSeek(xFilial("SL1")+cOrcamento)
	FTVDRestArea(aArea)
	Return .T.
EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se existe reserva no orcamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Empty(SL1->L1_RESERVA)
	FTVDRestArea(aArea)
	Return .T.
EndIf


For nConta := 1 to Len(aCols)
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se o produto foi informado e se possui reservaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(aColsDet[nConta][nPosProd]) .And. (Empty(aColsDet[nConta][nPosDtReserva]) .OR. lApaga)

		DbSelectArea("SL2")
		DbSetOrder(1)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณProcura o item ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If DbSeek(xFilial("SL2") + cOrcamento + AllTrim(aColsDet[nConta][nPosItem]))
			If !Empty(SL2->L2_RESERVA)

				RecLock("SL2", .F.)
					Replace SL2->L2_RESERVA With ""
					Replace SL2->L2_LOJARES With ""
					Replace SL2->L2_ENTREGA With ""					
				SL2->(MsUnlock())

			EndIf
		EndIf
	Else
		lReserva := .T.
	EndIf
	
	
Next nConta

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤLฟ
//ณCaso tenha sido identificado que nao existem reservas nos itens ณ
//ณdevera limpar a reserva do pai                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤLู
If !lReserva           
	If DbSeek(xFilial("SL1")+cOrcamento)	
		RecLock("SL1", .F.)
			Replace SL1->L1_RESERVA With ""
		SL1->(MsUnLock())
	EndIf	
EndIf

FTVDRestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDPedVen  บAutor  ณVendas Clientes     บ Data ณ  18/01/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se esta preparado para gerar Pedidos de Venda.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ ExpL1 - Valida a utilizacao dos Pedidos de Venda.          บฑฑ
ฑฑบ		 	 ณ ExpL2 - Indica se foi chamado do Update UPDLOJ13.	      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDPedVen(lScreen , lUpdate)
Local lLjPedVe		:= SuperGetMV("MV_LJPEDVE", NIL, .F.)			//Verifica se utiliza geracao de PV
Local lPL2PedRes	:= SL2->(FieldPos("L2_PEDRES")) > 0				//Verifica posicao do campo L2_PEDRES
Local lPLRPedRes	:= SLR->(FieldPos("LR_PEDRES")) > 0				//Verifica posicao do campo LR_PEDRES
Local lPL1PedRes	:= SL1->(FieldPos("L1_PEDRES")) > 0				//Verifica posicao do campo L1_PEDRES
Local lPLQPedRes	:= SLQ->(FieldPos("LQ_PEDRES")) > 0				//Verifica posicao do campo LQ_PEDRES
Local lPC5OrcRes	:= SC5->(FieldPos("C5_ORCRES")) > 0				//Verifica posicao do campo C5_ORCRES
Local lCondPed		:= !Empty(SuperGetMV("MV_LJCONDP", NIL, ""))	//Condicao de Pagamento para geracao do Pedido de Venda
Local lTESPed		:= !Empty(SuperGetMV("MV_LJTESPE", NIL, ""))	//TES padrao para geracao do Pedido de Venda
Local lRet			:= .F.											//Retorno da Funcao
Local xRet															//Retorno do Parametro 

DEFAULT lScreen		:= .T.											//Determina se deve exibir a tela de Erro
DEFAULT lUpdate		:= .F.
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe for chamado do Update vai validar se o     ณ
//ณparametro existir independente do seu conteudoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lLjPedVe .AND. lUpdate
	xRet := GetMV("MV_LJPEDVE", .T. , "") 		
	If Valtype(xRet) == "L"
		lLjPedVe :=  .T.
	EndIf	
EndIf	


If lLjPedVe .AND. lPL2PedRes .AND. lPLRPedRes .AND. lPL1PedRes .AND. lPLQPedRes .AND. lPC5OrcRes .AND. lTESPed .AND. lCondPed
	lRet	:= .T.
EndIf

If !lRet .AND. lScreen
	//"Para utilizar a Op็ใo 'Entrega' do campo LR_ENTREGA, efetue os procedimentos para implementa็ใo da 'Emissใo de Pedido de Vendas na Venda Assistida'."
	If Type("lAutoExec") <> "L" .OR. !lAutoExec 
		MsgAlert(STR0054)
	Else
		Conout(STR0054)	
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDVldEntบAutor  ณVendas Clientes     บ Data ณ  21/01/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se o tipo de Entrega pode ser alterado.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ ExpL1 - Valida se pode alterar o tipo de Entrega           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDVldEnt()
Local nPosReser	:= Ascan(aPosCpoDet, {|x| Alltrim(Upper(x[1])) == "LR_RESERVA"})	// Posicao do Codigo da Reserva
Local nPosProd	:= Ascan(aHeader, {|x| AllTrim(Upper(x[2])) == "LR_PRODUTO" })		// Posicao do Produto
Local nPosCont	:= Ascan(aHeader, {|x| AllTrim(Upper(x[2])) == "LR_CODCONT" })		// Posicao do Contato
Local lRet		:= .T.																// Retorno da Funcao
Local lLjAltEn	:= SuperGetMV("MV_LJALTEN", NIL, .F.)								// Verifica se deve permitir a alteracao do Tipo de Entrega apos a Reserva dos Produtos

If FTVDPedVen()
	If !Empty(aCols[n][nPosProd])
		If !lLjAltEn .AND. !Empty(aColsDet[n][nPosReser])
			//Este campo nใo pode ser alterado ap๓s a confirma็ใo da Reserva. Para excluir a reserva efetue a exclusใo do item.
			MsgAlert(STR0055)
			lRet := .F.
		EndIf
		If lRet .AND. nPosCont > 0 .AND. !Empty(aCols[n][nPosCont])
			aCols[n][nPosCont] := Space(TamSX3("LR_CODCONT")[1])
		EndIf
	EndIf
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDTurno บAutor  ณVendas Clientes     บ Data ณ  21/11/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exibe a tela para a escolha do dia e turno de entrega.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ -														  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDTurno()

Local nPosTurn	 := Ascan(aPosCpoDet,{|x| AllTrim(Upper(x[1])) == "LR_TURNO"})			// Posicao do codigo da reserva
Local nPosCont	 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_CODCONT" })][2]	// Posicao do Contato
Local nPosDtEntr := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_FDTENTR"	})][2] 	// Posicao do Contato
Local nPosDescri := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_DESCRI"	})][2]	// Posicao da codigo do produto
Local nPosItem 	 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_ITEM"	})][2]	// Posicao do Item
Local nPosProd	 := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao do codigo do produto
Local nPosEntr 	 := aPosCpo[Ascan(aPosCpo,{|x| AllTrim(Upper(x[1])) == "LR_ENTREGA"	})][2]	// Posicao do Item
Local aProds	 := {}
Local nX		 := 0
Local nY		 := 0
Local lRet		 := .T.

If ( Len(aCols) == 1 ) .And. ( aTail( aCols[1] ) .Or. Empty(aCols[1][nPosProd]) )
	Aviso( STR0008, STR0058, {STR0009} ) //"Aten็ใo"###"Nใo hแ produtos lan็ados."###"Ok"
	lRet		 := .F.
Else									
	For nX := 1 to Len(aCols)
		If !aCols[nX][Len(aCols[nX])] .AND. aCols[nX][nPosEntr] == "3"
		    aAdd( aProds, { .F.						,;
	   	    	aCols[nX][nPosItem]	 				,;		// ITEM
		    	aCols[nX][nPosDescri]				,;      // DESCRICAO
		    	aCols[nX][nPosDtEntr]				,;      // ENTREGA
	   	    	FTVDGetTurn(aColsDet[nX][nPosTurn])	,; 	    // TURNO
	    		aCols[nX][nPosCont]	   				})      // CONTATO
		EndIf
	Next nX
EndIf	

If Len(aProds) > 0
	FTVDSelTurn(@aProds)
ElseIf lRet	
	Aviso( STR0008, STR0059, {STR0009} ) //"Aten็ใo"###"Nใo hแ produtos lan็ados."###"Ok"	
EndIf

For nX := 1 to Len(aCols)
	For nY := 1 to Len(aProds)
	    If aCols[nX][nPosItem] == aProds[nY][IT_NITEM]
		  	aCols[nX][nPosDtEntr]	:= aProds[nY][IT_DTENTR] 	// ENTREGA
	   		aColsDet[nX][nPosTurn]	:= aProds[nY][IT_TURNO]		// TURNO
	   		If !Empty(aProds[nY][IT_CONTATO])
	   			aCols[nX][nPosCont]	   	:= aProds[nY][IT_CONTATO] 	// CONTATO
	   		EndIf	
   		EndIf	
   	Next nY
Next nX

Return()
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDSelTurnบAutor ณVendas Clientes     บ Data ณ  21/11/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exibe a tela para a escolha do dia e turno de entrega.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ -														  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FTVDSelTurn(aProds)

Local oDlgPeriodo
Local oListPro
Local oOk 			:= LoadBitmap(GetResources(), "LBOK")
Local oNo 			:= LoadBitmap(GetResources(), "LBNO")
Local lTodosProd	:= .F.
Local nVarQ			:= 0
Local dNewData 		:= dDatabase	
Local cTurno		:= Space(10)
Local aTurnos		:= {STR0060,STR0061,STR0062} //"Manha"#"Tarde"#"Noite"
Local oTodosProd 			// Objeto CheckBox
Local oComboList			// Objeto ComboBox dos Turnos
Local oFnt1					// Fonte do texto
Local cContato		:= Space(10)// Contato para a entrega
Local oBtRef				// Botao atualizar na tela
Local olbl					// Label da tela
Local oPanel1				// Painel do botao Refresh
Local oddata
Local oCont

		DEFINE FONT oFnt1 NAME "Arial" SIZE 8.5,14 BOLD // Largura x Altura

		DEFINE MSDIALOG oDlgPeriodo TITLE STR0063 FROM 0,0 TO 330,500 PIXEL OF oDlgVA 

		@ 5,07 TO 35, 247 LABEL "" OF oDlgPeriodo PIXEL	
		@08,19 SAY STR0064 PIXEL COLOR CLR_BLUE FONT oFnt1 OF oDlgPeriodo // "Selecione os Produtos abaixo para depois altera-los"

		SET DATE FORMAT "dd/mm/yy"
		@21,11 SAY STR0065 PIXEL // "DATA :"
		@20,28 MSGET oddata VAR dNewData PIXEL SIZE 40,09 CENTER

		@21,72 SAY STR0066 PIXEL // "PERIODO:"
		@20,97 COMBOBOX oComboList VAR cTurno ITEMS aTurnos SIZE 35,27	OF oDlgPeriodo PIXEL 
		
		@21,134 SAY STR0067 PIXEL // "Contato :" 		
		@20,157 MSGET oCont VAR cContato F3 "CNTLJ" SIZE 36,09 PICTURE PesqPict("SLR","LR_CODCONT") OF oDlgPeriodo PIXEL
		
	    oBtRef := TButton():New( 19, 199, STR0076,oDlgPeriodo,{||FTVDAtualDt(dNewData,@aProds,cTurno,cContato),oListPro:Refresh()},;
                   40,11.5,,,.F.,.T.,.F.,,.F.,,,.F. )

		@ 34,07 TO 145, 247 LABEL "" OF oDlgPeriodo PIXEL	// "% Desconto"
		
		@ 39,12 LISTBOX oListPro VAR nVarQ FIELDS HEADER "",STR0069,STR0070,STR0071,STR0072,STR0073 FIELDSIZES 14,15,100,30,24 SIZE 230,100 PIXEL OF oDlgPeriodo //"Loja" //
		
		oListPro:SetArray(aProds)
		oListPro:bLDblClick := {|| (aProds[oListPro:nAt,1] := !aProds[oListPro:nAt,1] , dNewData := aProds[oListPro:nAt,4] ,oddata:Refresh() )}
		oListPro:bLine := {|| {If(aProds[oListPro:nAt,1],oOk,oNo),aProds[oListPro:nAt,2],aProds[oListPro:nAt,3],;
								  aProds[oListPro:nAt,4]	, aProds[oListPro:nAt,5]	,aProds[oListPro:nAt,6] }}
				                                                                  
		@ 149,12 CHECKBOX oTodosProd VAR lTodosProd PROMPT STR0074 SIZE 53,8 PIXEL OF oDlgPeriodo; //"Selecionar Todas"
		ON CHANGE {|| aEval(aProds,{|x| x[1]:= lTodosProd }),oListPro:Refresh() }
		

		DEFINE SBUTTON FROM 150, 175 TYPE 1 ACTION ( FTVDAtualDt(dNewData,@aProds,cTurno,cContato),oDlgPeriodo:End()) ENABLE PIXEL OF oDlgPeriodo
		DEFINE SBUTTON FROM 150, 205 TYPE 2 ACTION oDlgPeriodo:End() ENABLE PIXEL OF oDlgPeriodo
		
		ACTIVATE MSDIALOG oDlgPeriodo CENTERED
		
Return(aProds)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDAtualDtบAutor  ณVendas Clientes     บ Data ณ  21/11/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exibe a tela para a escolha do dia e turno de entrega.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ -														  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FTVDAtualDt(dDataEnt,aProds,cTurno,cContato)
  
Local lRet 	:= .T.
Local nX	:= 0

If !Empty(dDataEnt) .AND. !Empty(cTurno)
	If dDataEnt < dDatabase		// Verifica a integridade da data
		MsgStop(STR0075)	// "Data para Entrega Invalida"
		lRet 	:= .F.
   	EndIf                           
   
   	If lRet
		For nX := 1 to Len(aProds)
			If aProds[nX][IT_MARCADO]
				aProds[nX][IT_MARCADO] 	:= .F.	            
				aProds[nX][IT_DTENTR] 	:= dDataEnt	// ENTREGA
				aProds[nX][IT_TURNO] 	:= cTurno   // TURNO
				If !Empty(cContato)
					aProds[nX][IT_CONTATO] 	:= cContato	// CONTATO
				EndIf	
	 		EndIf
		Next nX
		aProds := aSort(aProds,,,{|x,y| x[4]<y[4]})
	Endif
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFTVDGetTurnบAutor  ณVendas Clientes     บ Data ณ  21/11/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Pega a descricao do turno escolhido para a entrega   .     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Venda Assistida                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FTVDGetTurn(cTurno)

Local cDescTurn	:= ""

DEFAULT cTurno	:= "M"

Do Case
	Case AllTrim(cTurno) == "M"
		cDescTurn	:= STR0060 //"Manhใ"
	Case AllTrim(cTurno) == "T"
		cDescTurn	:= STR0061 //Tarde
	Case AllTrim(cTurno) == "N"
    	cDescTurn	:= STR0062 //"Noite"
Endcase

Return(cDescTurn)



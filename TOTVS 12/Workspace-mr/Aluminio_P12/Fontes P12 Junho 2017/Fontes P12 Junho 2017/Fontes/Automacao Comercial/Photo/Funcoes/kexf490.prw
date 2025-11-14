#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXF490.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXF490  ºAutor  ³Sergio Morilo       º Data ³  24/05/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada acionado antes de efetuar a gravacao do    º±±
±±º          ³orcamento na venda balcao, para impedir que vendas sejam    º±±
±±º          ³gravadas com data diferente da data do sistema, quando ha   º±±
±±º          ³emissao do cupom fiscal.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³14/09/05³085221³Validação do Saldo Disponivel em Caixa    ³±±
±±³            ³        ³      ³quando se tratar de uma Troca de Mercado- ³±±
±±³            ³        ³      ³rias e For Cliente Padrao.                ³±±
±±³            ³        ³      ³                                          ³±± 
±±³Magh Moura  ³20/09/05³003059³O ponto KEXF240 muda lTroca para .T. se  ³±±
±±³            ³        ³200500³o nfolder == 2, FunName() == Loja010 e    ³±± 
±±³            ³        ³      ³_nKodCre > 0 - mesmo nao sendo troca -    ³±±
±±³            ³        ³      ³entrou no KEXF240 depois do KEGX040 na   ³±±   
±±³            ³        ³      ³finalização da venda balcao.              ³±±
±±³            ³        ³      ³Neste momento o ccliente e cloja estao nil³±± 
±±³            ³        ³      ³e para evitar erro de variavel nao existe ³±± 
±±³            ³        ³      ³foram criadas var. ccliente1 e cloja1.    ³±±
±±³Danilo Calil³20/09/05³093258³Criado o Ponto de Entrada "LJNFCNFFIM"    ³±±
±±³            ³        ³      ³para o cliente Oticas Maria Jose          ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function KEXF490(lFinalVend,cNumOrc)

Local lRet        := .T.                                                          	// variavel de retorno
Local aArea       := GetArea()                                                    	// GetArea
Local aAreaSF4    := SF4->(GetArea())                                              // GetArea SF4
Local _nX                                                                          	// Cotrole de For
Local nPosICM    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_VALICM"})	// Posicao para Valor de ICM
Local nPosBASE   := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BASEICM"})	// Posicao para Base de ICM	
Local nPosTes    := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_TES"})		// Posicao para TES
Local _nEnvelope := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_ENVELO"})	// Posicao para Envelope
Local _nCliente  := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_CLIENV"})	// Posicao para Cliente Envelope
Local _nLoja     := Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_LOJENV"})	// Posicao para Loja do Envelope
Local _nY 																			// Cotrole de For
Local _aEnvel 	 := {}																// Arry com dados de Envelope	
Local nSaldo     := 0                                                              	// Armazena Saldo
Local cCodnum 	 := SuperGetMv("MV_SIMB1")                                      	// Codigo de Caixa para Saldo
Local cCliente1																		// Codigo de Cliente
Local cLoja1                                                                       	// Loja do Cliente
Local lLjNfCnfFim := ExistBlock("LJNFCNFFIM") 										// Ponto de Entrada
Local lAlterSL2   := KLJGetSet("lVerOrc")											// Verifica o MV_KZERAIT esta habilitado e codigo de cliente alterado

If cPaisLoc == "BRA"

	If LJProfile(3) .AND. lFinalVend  // caixa fiscal e emissao de cupom fiscal
		If dDataBase # Date()
			MsgBox(STR0001 + Chr(13) + STR0002, STR0003, "Stop")  // "Nao e possivel emitir cupons fiscais em data diferente da data atual." "Verifique essa situacao e reinicie a operacao." "Emissao Fiscal"
			lRet := .F.    // impede o fechamento da venda
		EndIf
	EndIf
	
	//Acerto na gravacao da base de ICM devido uma nao conformidade na gravacao do padrao,
	//portanto estamos zerando quando necessario a BaseICM
	dbSelectArea( "SF4" )
	DbSetOrder(1)
	For _nX := 1 to Len(aCols)
		MsSeek( xFilial("SF4")+aCols[_nX][nPosTes])
		If SF4->F4_ICM <> "S" .AND. SF4->F4_ISS <> "S"
			aCols[_nX][nPosBASE] := 0
		Endif
	Next _nX
	
EndIf


//Verifica se os envelopes nao foram incluidos em 2 vendas ao mesmo tempo
For _nY := 1 to Len(aCols)
	
	If !aCols[_nY][Len(aHeader)+1]	.AND. !Empty(aCols[_nY,_nEnvelope])	//se nao estiver deletado
		
		If Ascan(_aEnvel, { |x| x[1] == aCols[_nY,_nEnvelope]+aCols[_nY,_nCliente]+aCols[_nY,_nLoja] }) == 0
			AADD(_aEnvel,{aCols[_nY,_nEnvelope]+aCols[_nY,_nCliente]+aCols[_nY,_nLoja]})
			DbSelectArea("PA1")
			DbSetOrder(1)
			If MsSeek(xFilial("PA1")+aCols[_nY,_nEnvelope]+aCols[_nY,_nCliente]+aCols[_nY,_nLoja])
				If PA1->PA1_FLGSTA $ "F/T/A/E/U/D/C"
					MsgInfo(OemToAnsi(STR0004+aCols[_nY,_nEnvelope]+STR0005+aCols[_nY,_nCliente]+"/"+aCols[_nY,_nLoja]+;
					STR0006+Status(PA1->PA1_FLGSTA)+CHR(13)+STR0007),OemToAnsi(STR0008))
					//"O envelope " ### " do cliente " ### " esta com a condicao : " ###
					//"Nesta condicao nao pode ser vendido." ### "Atencao!"
					lRet:= .F.
				EndIf
			EndIf
		EndIf
		
	EndIf
	
Next _nY
            
If lRet
	If TYPE("cCLiente") <> "U"
	   cCliente1:= cCliente
	Else
	   cCliente1:= SA1->A1_COD
	Endif
	   
	If TYPE("cLoja") <> "U"
	   cLoja1:= cLoja
	Else
	   cLoja1:= SA1->A1_LOJA
	Endif
   
	//Se for Troca de Mercadoria, Verifica o Saldo do Caixa se Cliente Padrao
	If lTroca .AND. ((SuperGetMv("MV_CLIPAD") + SuperGetMv("MV_LOJAPAD")) == cCliente1+cLoja1)
    	xNumCaixa() 
	    nSaldo:= KSldCaixa(SA6->A6_COD, SA6->A6_AGENCIA, dDataBase, cCodNum) 

	    //Se o Saldo em Caixa for menor que o total a ser Devolvido nao deixa finalizar a troca
	    If nSaldo < nNccGerada
	        //Nao foi possivel realizar a Troca. O Saldo disponivel em Caixa eh Menor que:             
	        MsgInfo(STR0008,STR0009+" "+STR0010+" "+SuperGetMV("MV_SIMB1")+" "+Alltrim(Transform(nNccGerada,PesqPict("SE1","E1_VALOR"))))
  
   	        lRet:= .F.
	    Endif  
	Endif    
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada para Ponto de Entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lLjNfCnfFim
	Execblock("LJNFCNFFIM",.F.,.F.,{lFinalVend})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica no KEXF690 se o parametro MV_KZERAIT esta  ³
//³habilitado e o codigo do cliente alterado. Caso sim³
//³Executa a funcao.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAlterSL2
	KAlterSL2()
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KAlterSL2 ºAutor  ³Danilo Calil        º Data ³  21/02/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Caso o parametro MV_KZERAIT estiver habilitado e ja tenha  º±±
±±º			 ³ sido gerado orcamento no SL2, marca os itens como deletadosº±±
±±º          ³ e grava (no SL2) os novos itens conforme o aCols           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                         
Static Function KAlterSL2()

Local aArea   := GetArea()				// GetArea do SL2
Local cOrcSL1 := SL1->L1_NUM 			// Armazena o Numero do Orcamento corrente
Local cCliSL1 := SL1->L1_CLIENTE		// Armazena o Codigo do Cliente corrente
Local cLojSL1 := SL1->L1_LOJA			// Armazena a Loja do Cliente corrente

DbSelectArea("SL2")
DbSetOrder(1)
If MsSeek(xFilial("SL2")+ cOrcSL1 )
	While !EOF() .AND. xFilial("SL2") == SL2->L2_FILIAL .AND. cOrcSL1 == SL2->L2_NUM .AND.;
		SA1->A1_COD + SA1->A1_LOJA <> cCliSL1 + cLojSL1
		RecLock("SL2",.F.)		    
		DbDelete()
		MsUnlock()
		DbSkip()
	End
EndIf

RestArea(aArea)

Return
#INCLUDE "KEXFA50.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ORCAM    ³ Autor ³    Alexandro tieppo   ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao do Orcamento                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                       ALTERACAO PARA KODAK                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±º                       ATUALIZACOES SOFRIDAS                           º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±º  Analista   ³ Data   ³ BOPS ³          Motivo da Alteracao            º±±
±±ºÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºCladia Gusmao³22/12/00³      ³exclusao de campos l1_placa, l1_codobs   º±±
±±º				³		 ³		³nao existentes no sl1                    º±±
±±º       		³		 ³		³alteracao do campo l1_tipven para l1_tipoº±±
±±º 			³		 ³		³alteracao de coluna preco unitario		  º±±
±±º	     		³		 ³		³e nome da empresa						  º±±
±±º			  	³		 ³		³inclusao da coluna total do item 		  º±±
±±º				³		 ³		³inclusao da selecao por parametro F3     º±±
±±ºMagh Moura	³13/07/05³83974 ³Coluna Total calculada errada quando os  º±±
±±º				³		 ³		³itens têm desconto.					  º±±
±±ºDanilo Calil	³11/04/06³095971³Retirado o Eject, pois estava fazendo	  º±±
±±º				³		 ³		³pular linha desnecessariamente		  	  º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function KEXFA50()
Local lContinua := .T.
Local cNomArq:=""
Local aArea
Local aPgtos := {}
Local _nDescIt := 0
Local nCont , nCount

Private lCabec   
Private aCondicoes
Private aFormaPgto
Private lImpOrc  := .F.
Private cRodaTxt := ""
Private nCntImpr := 0
Private Tamanho  := "M"
Private titulo   := STR001		//"Emissao de Orcamentos"
Private cDesc1   := STR002		//"O objetivo deste relatorio e' exibir detalhadamente os orcamentos"
Private cDesc2   := ""
Private cDesc3   := ""
Private cString  := "SL1"
Private nTipo    := 0
Private nomeprog := "ORCAM1"
Private cPerg    := "ORCAM1"
Private nCount   := 1		// contador para impressao da forma de pagto.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis tipo Private padrao de todos os relatorios          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn := { STR003, 1,STR004, 2, 2, 1, "",1 }	//"Zebrado"		"Administracao"
Private nLastKey := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis para controle do cursor de progressao do relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTotRegs := 0 ;nMult := 1 ;nPosAnt := 4 ;nPosAtu := 4 ;nPosCnt := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private li := 80 ;m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva a Integridade dos dados de Entrada                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aArea := GetArea()  // Grava a area atual

//Prepara os parametros com o numero do orcamento que estiver posicionado
DbSelectArea("SX1")
DbSetOrder(1)
If DbSeek("ORCAM1")
	While !SX1->(Eof()) .And. SX1->X1_GRUPO == "ORCAM1"
		RecLock("SX1",.F.)
		X1_CNT01 := SL1->L1_NUM
		MsUnlock()
		SX1->(DbSkip())
	End
EndIf

RestArea(aArea)

dbSelectArea("SL1")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01      // Orcamento Inicial                                ³
//³ mv_par02      // Orcamento Final                                  ³
//³ mv_par03      // TIPO                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint("SL1",NomeProg,cPerg,titulo,cDesc1,cDesc2,cDesc3,.F.,"")

If LastKey() == 27 .or. nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
If LastKey() == 27 .or. nLastKey == 27
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se deve comprimir ou nao                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,GetMV("MV_COMP"),GetMV("MV_NORM"))

li        := 65
lCabec    := .T.
aCondicoes := {}
aFormaPgto := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no arquivo cabe‡alho                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SL1")
DBSetOrder(1)
dbSeek(xFilial("SL1") + mv_par01,.T.)
While !Eof() .AND. SL1->L1_NUM >= mv_par01 .and. SL1->L1_NUM <= mv_par02 .And. SL1->L1_FILIAL == xFilial("SL1")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no arquivo de Clientes                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "SA1" )
	dbSeek( xFilial("SA1")+SL1->L1_CLIENTE+SL1->L1_LOJA )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no arquivo de Vendedores                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "SA3" )
	dbSeek( xFilial("SA3")+SL1->L1_VEND )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Array da Condi‡„o de Pagamento                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCondicoes := lj010Cond( )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta Array com tipo de Forma de Pagamento                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "SX5" )
	dbSeek( xFilial("SX5")+"06" )
	
	While !Eof() .and. SX5->X5_FILIAL == xFilial("SX5") .and. SX5->X5_TABELA = "06"
		
		If Trim(SX5->X5_CHAVE) == "CC"
			SAE->(DbSeek(xFilial("SX5")+Chr(0),.T.))
		EndIf
		
		If SX5->X5_CHAVE != "CC" .or. !SAE->(Eof())
			Aadd( aFormaPgto, SubStr( SX5->X5_DESCRI, 1, 13 ) + SubStr(SX5->X5_CHAVE , 1, 3 ) )
		EndIf
		
		dbSkip( )
		
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no arquivo de Itens                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SL2")
	DBSetOrder(1)
	dbSeek( xFilial("SL2") + SL1->L1_NUM)
	
	While !Eof() .and. SL2->L2_NUM == SL1->L1_NUM .And. SL2->L2_FILIAL == SL1->L1_FILIAL

		If !(Alltrim(FunName()) $ "LOJA010|LOJA220|LOJA020|LOJA021"	)
			If SL2->L2_VENDIDO == "S"		//Se o Orcamento ja foi faturam nao e possivel emitir o Orcamento
				dbSkip()
				Loop
			EndIf
		EndIf
	
		If li > 57
			lCabec := .T.
		EndIf
		
		If lCabec
			@ 01,00 PSAY "+-------------------------------------------------------------------------------------------+"
			@ 02,00 PSAY "|                   " + SM0->M0_NOMECOM	//Kodak Brasileira Com. "
			@ 02,92 PSAY "|"
			// VERIFICAR AQUI PARA COLOCAR NOME DA FILIAL
			@ 03,00 PSAY "|"
			@ 03,92 PSAY "|"
			@ 04,00 PSAY STR006		//"| Orcamento de Venda de Produtos/Servicos - No.:"
			@ 04,49 PSAY SL1->L1_NUM
			@ 04,56 PSAY DATE()
			@ 04,64 PSAY STR007				//" Hora: "
			@ 04,71 PSAY TIME()
			@ 04,92 PSAY "|"
			@ 05,00 PSAY "|"
			@ 05,92 PSAY "|"
			@ 06,00 PSAY STR008		//"| Cliente      :"
			@ 06,17 PSAY SL1->L1_CLIENTE
			@ 06,25 PSAY "-"
			@ 06,28 PSAY SA1->A1_NOME
			IF (SL1->L1_TIPO=="A")
				@ 06,80 PSAY STR009			//"Atacado"
			ELSE
				@ 06,80 PSAY STR010			//"Varejo"
			ENDIF
			@ 06,92 PSAY "|"
			@ 07,00 PSAY "|"
			@ 07,92 PSAY "|"
			@ 08,00 PSAY STR011		//"| Em Atencao a :"
			@ 08,17 PSAY SA1->A1_CONTATO
			@ 08,92 PSAY "|"
			@ 09,00 PSAY "|"
			@ 09,92 PSAY "|"
			@ 10,00 PSAY STR012		//"| Vendedor     :"
			@ 10,17 PSAY SL1->L1_VEND
			@ 10,25 PSAY "-"
			@ 10,28 PSAY SA3->A3_NOME
			@ 10,92 PSAY "|"
			@ 11,00 PSAY "|-------------------------------------------------------------------------------------------|"
			@ 12,00 PSAY STR013			//"|It Codigo           Qtde. Descricao                                Pr.Unitario     Total   |"
			@ 13,00 PSAY "|-- --------------- ------ ---------------------------------------- ---------- -------------|"
			Li := 14
			lCabec := .F.
		endIf
		
		// PROCURA FORNECEDOR NO ARQUIVO DE PRODUTOS E IMPRIME NOME REDUZIDO
		dbSelectArea( "SB1" )
		dbSeek( xFilial("SB1")+SL2->L2_PRODUTO)
		
		@ li,00 PSAY "|"+SL2->L2_ITEM+" "+SL2->L2_PRODUTO+ " "+;
		TRAN(SL2->L2_QUANT,"@E 99,999")+" "+subs(SB1->B1_DESC,1,40)+;
		"           " + TRAN(SL2->L2_VRUNIT,"@E 999,999.99")+ "   "+ TRAN(SL2->L2_QUANT*SL2->L2_VRUNIT,"@E 999,999.99")+" |"
		li:=li+1

		//Soma do desconto no item
		_nDescIt := _nDescIt + SL2->L2_VALDESC
		
		//Marca que os itens foram impressos
		lImpOrc := .T.		

		dbSelectArea( "SL2" )
		dbSkip()
		
	End
	
	If lImpOrc	//Se os itens foram impressos imprime o total do orcamento
		
		@ li,00 PSAY "|                                                                                ---------- |"
		Li:=Li+1
		@ li,00 PSAY "|"+space(69)+"Total : "+tran(SL1->L1_VLRTOT,"@E 99,999,999.99")+" |" //Magh 12/07/05
		Li:=Li+1
		@ li,00 PSAY "|-------------------------------------------------------------------------------------------|"
		li:=li+1
		@ li,00 PSAY STR014			//"| Validade da Proposta..:"
		@ li,26 PSAY SL1->L1_DTLIM
		@ LI,92 PSAY "|"
		li:=li+1
		@ li,00 PSAY "|"
		@ LI,92 PSAY "|"
		li:=li+1
		@ LI,00 PSAY "|"
		
		If !Empty( SL1->L1_CONDPG )	//Busca condicao de pagamento
			dbSelectArea( "SE4" )
			dbSeek( xFilial("SE4")+SL1->L1_CONDPG)
			@li, 02 PSAY STR015 + SL1->L1_CONDPG + " " + SE4->E4_DESCRI			//"Cond. Pagamento.......: "
			dbSelectArea( "SL1" )
		EndIf
		
		@ li,92 PSAY "|"
		li:=li+1
		@ li,00 PSAY "|"
		@ LI,92 PSAY "|"
		li:=li+1
		@ li,00 PSAY STR016			//"| Forma de Pagamento....:"
		
		// Carrega matriz de parcelas e imprime-as com valores
		dbSelectArea("SL4")
		dbSetOrder(1)
		If dbSeek(xFilial("SL4")+ SL1->L1_NUM)
			aPgtos := {}
			While !Eof() .And. xFilial("SL4") == SL4->L4_FILIAL .And. SL1->L1_NUM ==SL4->L4_NUM
				Aadd(aPgtos,{SL4->L4_DATA,SL4->L4_VALOR,SL4->L4_FORMA})
				dbSkip()
			end
		EndIf
		
		for nCont:=1 to len(aPgtos)
			@ li,26 PSAY aPgtos[nCont][1]
			@ li,36 PSAY aPgtos[nCont][2] picture "@E 999,999,999.99"
			@ li,92 PSAY "|"
			li:=li+1
			@ li,00 PSAY "|"
		next
		
		@ li,92 PSAY "|"
		li:=li+1

		@ li,00 PSAY "|"

		for nCount:=1 to 2
			dbSelectArea( "SM4" )
			dbSeek( xFilial("SM4")+"OR"+STR(nCount,1,0))
			@ li,02 PSAY substr(SM4->M4_FORMULA,1,69)
			@ LI,92 PSAY "|"
			
			if len(SM4->M4_FORMULA)>69
				li:=li+1
				@ li,00 PSAY "|"
				@ li,08 PSAY substr(SM4->M4_FORMULA,69,55)
				@ li,92 PSAY "|"
			endif
			
			li:=li+1
			@ li,00 PSAY "|"
		next
		
		@ li,92 PSAY "|"
		li:=li+1
		
		//Mensagem que o documento nao fiscal para atender legislacao de MG e AM - ficou para 
		// todos os Estados
		If cPaisLoc == "BRA"
			@ li,00 PSAY "|"
			@ li,26 PSAY "********************************************"
			@ li,92 PSAY "|"
			li:=li+1			
			@ li,00 PSAY "|"			
			@ li,26 PSAY "*         NAO E DOCUMENTO FISCAL           *"
			@ li,92 PSAY "|"			
			li:=li+1						
			@ li,00 PSAY "|"						
			@ li,26 PSAY "* NAO E VALIDO COMO GARANTIA DE MERCADORIA *"
			@ li,92 PSAY "|"						
			li:=li+1						
			@ li,00 PSAY "|"									
			@ li,26 PSAY "********************************************"					
			@ li,92 PSAY "|"
			li:=li+1									
			@ li,00 PSAY "|"												
			@ li,92 PSAY "|"			
			li:=li+1						
			@ li,00 PSAY "|"												
			@ li,92 PSAY "|"			
			li:=li+1									
		EndIf
		
		
		@ li,00 PSAY STR017		//"| Assinatura............:"
		@ li,92 PSAY "|"
		li:=li+1
		@ li,00 PSAY "|-------------------------------------------------------------------------------------------|"
		li:=li+1

	 	lCabec  := .T.
		lImpOrc := .F.
		
	EndIf		

	_nDescIt	:= 0
		
	dbSelectArea( "SL1" )
	dbSkip()
	
End

RestArea( aArea ) // Restaura a area atual

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
EndIf

Set Printer To

DbCommitAll()

//Comando para nao pular linhas apos impressao da ultima pagina 
SetPgEject(.F.)    

Ms_Flush()

Return nil
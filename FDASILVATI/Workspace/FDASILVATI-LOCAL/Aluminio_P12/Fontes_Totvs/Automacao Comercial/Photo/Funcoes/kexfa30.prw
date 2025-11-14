#INCLUDE "FIVEWIN.CH"
#INCLUDE "SIGA.CH"  
#Include "TCBROWSE.CH"
#INCLUDE "KEXFA30.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ KEXFA30    ³ Autor ³                       ³ Data ³ 01/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³                                                              ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak                                                        ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Alteracoes³ 		   					                                     ³ ±±
±±³ 07/11/00 ³Ronaldo - Inclusao da verificacao do campo A1_DIAFIX2         ³ ±±
±±³          ³                                                              ³ ±±
±±³Alteracao ³Kelly Christine Lopes                                         ³ ±±
±±³          ³- Inclusao da Gravacao dos Campos D2_CLIENV e D2_LOJENV.      ³ ±±
±±³          ³                                                              ³ ±±
±±³Alteracao ³27/12/00 - Ronaldo                                            ³ ±±
±±³          ³ - Foi alterado onde era feita a pesquisa por "CORRENTE'      ³ ±±
±±³          ³no E4_DESCRI para E4_CORRENT = "S"                            ³ ±±
±±³          ³                                                              ³ ±±
±±³Cuidado   ³Nao disposicione o SF2 sem depois possiciona-lo               ³ ±±
±±³          ³pois ao entrar no KEXFA30 ele ja esta posicionado e nos nao   ³ ±±
±±³          ³estamos reposicinado  - almeida                               ³ ±±
±±³          ³                                                              ³ ±±
±±³Alteracao ³31/07/01 - Marcelo L. Hruschka                                ³ ±±
±±³          ³Inclusao da variavel _nVTotPg (Public),contendo o valor pago  ³ ±±
±±³          ³pelo cliente, e utilizado para calcular o troco.              ³ ±±
±±³Alteracao ³29/11/01 - Almeida                                            ³ ±±
±±³          ³-Restruturacao do KEXFA30 - retirado a gravacao de troco com  ³ ±±
±±³          ³tipos -AB.                                                    ³ ±±
±±³          ³-Incluido tela de sangria caso nao seja possivel efetuar a    ³ ±±
±±³          ³sangria o cliente continua com saldo em Ncc.                  ³ ±±
±±³          ³-Todos os processos que envolvem tela devem estar no final    ³ ±±
±±³          ³de todas as gravacoes. Evitando que o usuario durante um      ³ ±± 
±±³          ³processo de abertura de tela de but na maquina  perca os dados³ ±± 
±±³          ³                                                              ³ ±±
±±³          ³Para tanto foram definidos 3 niveis de execucao.              ³ ±±
±±³          ³                                                              ³ ±±
±±³          ³a) Nivel 1 - Definicao de Todas as Variaveis do Sistema       ³ ±±
±±³          ³b) Nivel 2 - Efetua todas as rotinas especificas de cada      ³ ±±
±±³          ³             Modulo.(visando deixar todas as gravacoes        ³ ±±
±±³          ³             nas bases iguais)                                ³ ±±
±±³          ³c) Nivel 3 - Efetua rotinas comuns (neste momento as bases    ³ ±±
±±³          ³             estao gravadas iguais para qualquer modulo)      ³ ±±
±±³          ³b) Nivel 4 - Resonsavel pela abertura de novas janelas e      ³ ±±
±±³          ³             impressoes no caso de Ncc                        ³ ±±
±±³Alteracao ³12/09/02 - Fabio Fongaro                                      ³ ±±
±±³          ³Atualizar a variavel _nVTotPg (Public),para a funcao KEXA010  ³ ±±
±±³          ³                                                              ³ ±±
±±³Alteracao ³05/05/04 - Vanderlei Piasse                                   ³ ±±
±±³          ³Atualiza a variavel _cCodLib (Public) para a funcao  KEXA010  ³ ±±
±±³Alteracao ³22/09/06 - Danilo Calil                                       ³ ±±
±±³          ³Corrigido o nome do campo E1_CORRENT. Antes estava como       ³ ±±
±±³          ³E1_CORRENTE (COM "E" A MAIS).                                 ³ ±±
±±³Alteracao ³25/09/06 - Danilo Calil - BOPS 108098                         ³ ±±
±±³          ³Criado o array para controle de gravacao de envelopes fatura- ³ ±±
±±³          ³dos (aCtrlEnve) nas tabelas PA1 e PA5. Nao considera mais o   ³ ±±
±±³          ³aItensGeral, para evitar que o mesmo venha em branco.         ³ ±±
±±³Alteracao ³04/05/07 - Danilo Calil - BOPS 124547                         ³ ±±
±±³          ³Criada a funcao KAtuAcols. Realiza a atualizao do vendedor do ³ ±±
±±³          ³aCols de acordo com a variavel cVendLoja da Venda Balcao.     ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXFA30(cNumOrc, cNumNota, cSerie)

/*
============================= Nivel  1 =================================

                      Definicao de Variaveis de Ambiente

======================================================================
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declara as Variaveis                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local     aSetKey  	 := GetTecla() 				// Grava teclas
Local     cParcela 	 := "" 							// Parcelas
Local     _lTrocoVR  := .F.							// Valor troca
Local     _nRecTroca := 0 							// Recno da Troca
Local 	  _nBxE		 := 0							// Baixa
Local     nValorDif  := 0							// Valor de diferenca
Local     _nSalCred  := 0							// Variavel para controle o credito quando tiver brinde - somente para El Salvador
Local     aFatCred   := {}							// Fatura de credito
Local     nTam       := 0							// Tamanho
Local 	  lKVabe001A := ExistBlock("KVABE001A") 	// Ponto de Entrada para quando chamado o KEXA010
Local     lKVabe001B := ExistBlock("KVABE001B") 	// Ponto de Entrada para quando finalizado normal
Local 	  aCtrlEnve  := {}							// Array com os envelopes para serem gravados como "F".
Local 	  nPos		 := 0							// Posicao do array aCtrlEnve
Local     nX		 := 0
Local     nI ,yn ,i       
Local     _nI ,_nJ,_nK

Private   aArea    := GetArea()
Private   aAreaSL1 := SL1->(GetArea())
Private   aAreaSL2 := SL2->(GetArea())
Private   aAreaPA2 := PA2->(GetArea())
Private   aAreaSE1 := SE1->(GetArea())
Private   aAreaSE4 := SE4->(GetArea())
Private   aAreaSF1 := SF1->(GetArea())
Private   aAreaSF2 := SF2->(GetArea())
Private   aAreaSF4 := SF4->(GetArea())
Private   aAreaSD1 := SD1->(GetArea())
Private   aAreaSD2 := SD2->(GetArea())
Private   aAreaSA3 := SA3->(GetArea())
Private   cEnvGrPa1
Private   cCodGrPa1
Private   cLojGrPa1

Private   xrec
Private   nDupli    := 0
Private   lOk       := .F.
Private   lDuplCS   := .F.
Private   I,_i
Private   cNumNotaT := SL1->L1_DOC
Private   cSerieT   := SL1->L1_SERIE
Private   cCliNota  := SL1->L1_CLIENTE
Private   cLojNota  := SL1->L1_LOJA
Private   cL1Num    := SL1->L1_NUM
Private   aRegSE1   := {}
Private   nK, nL, nI
Private   cEnvelo
Private   cDoc       := SL1->L1_DOC
Private   cSer       := SL1->L1_SERIE
Private   lDbSkipSL2 := .F.
Private   nNota      := 0
Private   aNota      := {}
Private   yn
Private   xC,xK,nExcl := 0
Private   _nVerSinal, _cVnd

Private   nTotVen   := 0
Private   nE, nP, cVal
Private   lDelItens := .T.
Private   aNewItens := {}
Private   nVend     := 0
Private   nBase     := 0
Private   nValCom   := 0
Private   cNum      := ""
Private   cCapVen   := ""
Private   cEncEnv   := ""
Private   cOrcOld   := ""
Private   lPrimEnv  := .T.
Private   nCont     := 0
Private   _cAreaSB1
Private   aEncEnv    := {}
Private   aVendedor  := {}
Private   nContSE1   := 1
Private   aComVend   := {}					//Guarda Valor Base e Valor da Comissao do Vendedor
Private   aSomaComis := {{0,0},{0,0},{0,0},{0,0},{0,0}}		//Guarda Somatorio dos valores base e do valor de comissao dos vendedores
Private   cDesaRapida:= GetNewPar("MV_TPCOMLJ","B")   // Desativa Calculo do Sistema Venda Rapida
Private   cItem      := "00"
Private   cFatKits   := GetMv("MV_FATKITS")
Private   _cCliPad   := PadR(GetNewPar("MV_CLIPAD","999999"),TamSX3("PA1_CODCLI")[1])
Private   _cLojaPad  := PadR(GetNewPar("MV_LOJAPAD","01"),2)
Private   nRecnoCR   :=0
Private   nRecno     := 0
PRIVATE   nSaldoCR   :=0 
Private   aNccClone  :={}  
Private   nAlteracao := 0
Private   nVrSangria := 0
Private   cCliente
Private   nCredNCC   := 0   // Sera usada para abater o credito usado na venda rapida do campo L1_OUTROS
                            // para compatibilizar com a venda balcao   
KLJGetSet("lVerOrc",.F.)	// Reinicializa a variável lVerOrc (LOJCLI.PRW) como .F.

If Type("_lAplifid")#"L"
   Private _lAplifid  := .F.
EndIf
Public   _nVTotPg    := 0

// Ha situacoes em que o valor base esta chegando alterado
// quando utilizamos varias formas de pagamentos.
nValorBase:=SL1->L1_VLRTOT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a condicao de pagto for Conta Corrente, grava no campo E1_CORRENT     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nRecnoCR:= SE1->(Recno())

If SE4->E4_CORRENT <> "S"
	DbSelectArea("SF2")
	DbSetOrder(1)
	If DbSeek(xFilial("SF2") + cNumNotaT + cSerieT)
		DbSelectArea("SE4")
		DbSetOrder(1)
		DbSeek(xFilial("SE4") + SF2->F2_COND)
	EndIf
EndIf

DbSelectArea("SE1")
DbSetOrder(1)
DbSeek(xFilial("SE1")+cSerieT+cNumNotaT)
While !Eof() .AND. xFilial("SE1") == SE1->E1_FILIAL .AND. SE1->E1_PREFIXO == cSerieT .AND. SE1->E1_NUM == cNumNotaT
	
	If SE4->E4_CORRENT == "S" .AND. !(SE1->E1_TIPO $ "CR |NCC")
		Reclock("SE1",.F.)
		SE1->E1_CORRENT := "S"
		MsUnlock()
	Endif
	
	DbSelectArea("SE1")
	SE1->(DbSkip())
	
End
SE1->(dbgoto(nRecno))

// Credito derivado do uso de Uma Ncc do Cliente, Logo a Ncc e baixa parcialmente ou total
// e em contra partida e gerado um credito.
// Na Venda Balcao isto e feito internamente
// Na venda Rapida estamos fazendo isto mais abaixo dentro do VABE001
DbSelectArea("SE1")
DbSetOrder(1)
DbSeek(xFilial("SE1")+cSerieT+cNumNotaT)
While !Eof() .AND. xFilial("SE1") == SE1->E1_FILIAL .AND. SE1->E1_PREFIXO == cSerieT .AND. SE1->E1_NUM == cNumNotaT
	
	// Neste momento sera desmembrado o valor do credito que pode ser Ncc ou Fidelidade.
	// Este primeiro credito se refere ao total de NccUsada.
	If ALLTRIM(SE1->E1_TIPO) == "CR"
		nRecnoCR:= (Recno())
		
		If Alltrim(FunName()) $ ("LOJA010")
         // A venda Balcao e o unico local do sigaloja que grava o
         // "CR" mas por apresentar certos erros estamos corrigindo
         // neste ponto.
			
			// Ajusta a parcela visto estar sendo gravada incorretamente
			// na venda Balcao.
			DbSelectArea("SE1")
			DbSetOrder(1)
			nRecno:=SE1->(RECNO())
			Reclock( "SE1",.F.)
			SE1->E1_PARCELA 	:= "Z"
			msUnlock()
			
			cParcela := GetMV("MV_1DUP")

			While SE1->(DbSeek(xFilial("SE1")+SL1->L1_SERIE+SL1->L1_DOC+cParcela))
				cParcela := CHR(ASC(cParcela)+1)
			End
			SE1->(dbgoto(nRecno))
			
			Reclock( "SE1",.F.)
			SE1->E1_PARCELA 	:= cParcela
			msUnlock()
			
			If (SE1->E1_VALOR - SE1->E1_SALDO) # 0  // Logo nao ha ncc.
																	// Atualiza SL4 - Somente Venda Balcao
				DbSelectArea("SL4")        			   // Grava SL4 para o caso de Fidelidade - Venda Balcao.
				RecLock("SL4",.T.)            		   // As gravacoes do SL4 para Venda Rapida estao corretas.
				SL4->L4_FILIAL  := xFilial("SL4")
				SL4->L4_NUM     := SL1->L1_NUM
				SL4->L4_DATA    := dDataBase
				SL4->L4_VALOR   := SE1->E1_VALOR - SE1->E1_SALDO   // Valor ja Baixado que ficou
				SL4->L4_FORMA   := "CR"                             // sem lancar L4
				MsUnlock()
			Endif
			
		Endif

	Endif

	DbSelectArea("SE1")
	SE1->(DbSkip())
	
End
ResT()  // Restaura a Integridade dos dados de Entrada


/*
============================= Nivel  2 =================================

                      Efetua funcoes especificas de cada Modulo

======================================================================
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a baixa do envelope como T (entregue) qdo sinal maior que o servico ³
//³e MV_IMFISC $ "D/E".																		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Alltrim(FunName()) $ ("LOJA010") .AND. GetMv("MV_IMFISC") $ "DE" 
	For _nBxE := 1 To Len(_aBxEnve)
		DbSelectArea("PA1")
		DbSetOrder(1)
		If DbSeek(xFilial("PA1")+_aBxEnve[_nBxE,1])
			RecLock("PA1",.F.)
			PA1->PA1_FLGSTA := "T"
			MsUnlock()	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava historico no PA5 como "T" - Entregue	   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			GravaPA5(dDataBase,Substr(_aBxEnve[_nBxE,1],1,10),"T",SubStr(cUsuario,7,13),SubStr(_aBxEnve[_nBxE,1],11,6),SubStr(_aBxEnve[_nBxE,1],17,2),xFilial("PA5"),Time())	         								
		EndIf
	Next _nBxE
	_aBxEnve := {}
EndIf	

/* RAFAEL
If Alltrim(FunName()) $("LOJA010")		//Venda Balcao 
	_nCheckTr := 1            //A venda balcao somente devolve troco em NCC
Endif                         //Exccao quando Cliente padrao caso tradado mais a frente
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Alimenta" a variavel _nVTotPg; com o valor da variavel nPago³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Alltrim(FunName()) $("KEXA010|LOJA220|LOJA010") // Captacao/Venda Rapida/Venda Balcao 
	_nVTotPg:=ValTotPag()
	ResT()  // Restaura a Integridade dos dados de Entrada
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamentos para Captacao                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Alltrim(FunName()) $("KEXA010")                   // Captacao
	CapTacao()
	ResT()             // Restaura a Integridade dos dados de Entrada
   GetTecla(aSetKey)// Restaura as Teclas de Atalho

	// Ponto de Entrada para cuando chamado o KEXA010
	If lKVabe001A
		ExecBlock("KVABE001A",.F.,.F.)
	EndIf

   Return(.t.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Trata mater a Integridade do financeiro quando estou ³
//³vindo da Venda Rapida e foi utilizado uma NCC para   ³
//³venda.                                               ³
//³Este trexo foi copiado do loja010d para manter a     ³
//³integridade entre as bases.                          ³
//³Atraves da variavel nRecnoCR e possivel verificar se ³
//³foi utilizada NCC durante o processo de Venda.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Observe que sera gravado apenas um "CR" desta sera   ³
//³abatido as ncc e fidelidade.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abatimento do "CR" da "NCC" com base na nNccUsada    ³
//³a Matriz aNccItens possui todas as ncc utilizadas    ³
//³que deveram fechar o E1 que esta com o "CR"          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Alltrim(FunName()) $ ("LOJA220") 
   If cPaisLoc != "BRA"
      _nValFid  := Round(_nValFid,nDecimais)
   EndIf

   If nNccUsada+_nValFid # 0.AND. nRecnoCR # 0                // Venda Rapida (LANCA CREDITO CONTRA NCC)

		dbgoto(nRecnoCR)
		SA1->(DbSetOrder(1))
		SA1->(DbSeek(xFilial("SA1")+SL1->L1_CLIENTE+SL1->L1_LOJA))
		
		CreditoSE1(nNccUsada+_nValFid , nValorBase , "" ,aNccItens)
                                         				   //  [1] Valor do Credito
                                                      //  [2] Valor Total da Venda
                                                      //  [3] "A" APPENDA "CR" NO SE1 
                                                      //  [4] Matriz com as Ncc Usadas
	   ResT()                                         // Restaura a Integridade dos dados de Entrada
   Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abatimento do "CR" da "NCC" com base na Fidelidade   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Alltrim(FunName()) $("LOJA010|LOJA220") 
    If cPaisLoc != "BRA"
       _nValFid  := Round(_nValFid,nDecimais)
    EndIf

	If _nValFid # 0.AND. nRecnoCR # 0
		
		// Gero uma Ncc para o cliente esta Ncc tem como origem a Fidelidade
		// Em contra partida efetuo a baixa do Credito que o cliente recebeu
		// na Venda.  (Pois o cliente recebeu um credito durante o processo
		// de Venda o qual deve ser baixado com NCC. (Observe Operacao Inversa da
		// Ncc, onde Ncc Gera CR agora CR gera NCC.
		
		// Ncc e Lanco CREDITO para o Cliente.
		// Todo este processo visa manter a integridade do financeiro.

   	    // define STR0011 "Gerada pela Fidelidade"
		KGeraNcc("1", GetMv("MV_NATSIN") , STR0011 , "VABE001" , "" , _nValFid,SL1->L1_NUM,SL1->L1_SERIE)	//include
                  
      // Esta Ncc ira ser baixada com o credito
		aadd(aNccClone,{.T.,SE1->E1_SALDO,SE1->E1_NUM,SE1->E1_EMISSAO,SE1->(Recno())})

      //                                                 
      // A estategia abaixo se deve ao fato que o E1 sempre vem trazendo
      // fidelidade + nNccUsada. Mas quando chega no vabe somente vai 
      // carregar a nNccUsada que em algumas ocasioes pode estar zerada.
      //
      
      // Define se ira ser alterado ou se sera gerado um novo.
      // Pois caso esteja zerado podera ser reaproveitado 
      // isto ocorre quando e usado somente a fidelidade.
  		dbgoto(nRecnoCR)
		CreditoSE1( _nValFid , _nValFid , "" , aNccClone) 
                                          				   //  [1] Valor do Credito
                                                           //  [2] Valor Total da Venda
	                                                       //  [3] "A" APPENDA "CR" NO SE1 
	                                                       //  [4] Matriz com as Ncc Usadas
	   ResT()                                              //   Restaura a Integridade dos dados de Entrada

	Endif
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a gravacao dos campos cliente loja e numero   ³
//³do envelope para a venda rapida visto estas informa- ³           
//³coes nao virem no acols como ocorre na Venda Balcao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
/* RAFAEL - LOJA701C JA FAZ ISSO
If Alltrim(FunName()) $("LOJA010|LOJA220|LOJA020|LOJA021")   // Venda Rapida  e Venda Balcao  
	CorriGrav()
	ResT()  // Restaura a Integridade dos dados de Entrada
Endif
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acertar o registro gerado no SE1 para o Credito no caso de brinde, ou    ³
//³brinde da fidelidade. - Somente para (El Salvador e Guatemala) porque o  ³
//³brinde nao pode influenciar no valor da venda.							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc $ ("SAL|GUA") .AND. SL1->L1_CREDITO > 0 .AND. Alltrim(FunName()) $("LOJA701")  //RAFAEL

	DbSelectArea("SL2")
	DbSetOrder(1)
	DbSeek(xFilial("SL2")+SL1->L1_NUM)
	While !SL2->(Eof()) .AND. SL2->L2_FILIAL == xFilial("SL2") .AND. SL2->L2_NUM == SL1->L1_NUM

		If !Empty(SL2->L2_BRINDE) .OR. !Empty(SL2->L2_BRINFID)
			_nSalCred := _nSalCred + SL2->L2_VLRITEM		
		EndIf		

		SL2->(DbSkip())	
	End

	//Ajusta registro no SE1	
	If _nSalCred > 0
		DbSelectArea("SE1")
		DbSetOrder(1)
		DbSeek(xFilial("SE1")+cSerieT+cNumNotaT)
		While !SE1->(Eof()) .AND. xFilial("SE1") == SE1->E1_FILIAL .AND. SE1->E1_PREFIXO == cSerieT .AND. SE1->E1_NUM == cNumNotaT

			If Alltrim(SE1->E1_TIPO) == "CR"		
				RecLock("SE1",.F.)
				SE1->E1_VALOR  := SE1->E1_VALOR - _nSalCred
				SE1->E1_SALDO  := SE1->E1_SALDO - _nSalCred
				SE1->E1_VALLIQ := SE1->E1_VALLIQ - _nSalCred
				SE1->E1_BASCOM1:= SE1->E1_BASCOM1 - _nSalCred
				If SE1->E1_SALDO <= 0
					DbDelete()
				EndIf				
				MsUnlock()				
				Exit
			EndIf
			
			SE1->(DbSkip())
		End
	EndIf

	RestArea(aAreaSL2)
	RestArea(aAreaSE1)	
	
EndIf 

/*
============================= Nivel  3 =================================

                      Rotinas usadas por todos os modulos

======================================================================
*/


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava o numero da Nota no SL2 e SD2										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SL2")
//DbSetOrder(6)  // Filial + L2_serie + L2_DOC + L2_ITEM
DbOrderNickName("KEXSL22")
If DbSeek(xFilial("SL2")+SL1->L1_SERIE+SL1->L1_DOC)
	
	While !Eof() .AND. SL2->L2_FILIAL == xFilial("SL2") .AND. SL2->L2_NUM == SL1->L1_NUM
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona no SD2³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SD2")
		DbOrderNickName("KEXSD27")
		If DbSeek(xFilial("SD2")+SL2->L2_SERIE+SL2->L2_DOC+SL2->L2_ITEM)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gera uma matriz com todas as notas fiscais, quando o numero de itens     ³
			//³ultrapassar o conteudo do paramete MV_NUMITEN						    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SF2")
			DbSetOrder(1)
			If DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
				nNota := Ascan(aNota, { |x| x[1] = SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA } )
				If !nNota > 0
					Aadd(aNota, {SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA,SD2->D2_DOC,SD2->D2_SERIE,SD2->D2_CLIENTE,SD2->D2_LOJA} )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Esta variavel esta sendo utilizada na emissao do cupom nao fiscal³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nTotVen := nTotVen + SF2->F2_VALBRUT
				EndIf
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava no SD2 o Cliente, Loja, Numero do Envelope e o Vendedor			³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SD2")
			RecLock("SD2",.F.)
			SD2->D2_ENVELO := SL2->L2_ENVELO
			SD2->D2_CLIENV := SL2->L2_CLIENV
			SD2->D2_LOJENV := SL2->L2_LOJENV
			SD2->D2_VEND1  := SL2->L2_VEND
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Estes campos sao zerados para desabilitar a gravacao feita pela rotina	³
			//³LOJA220D e LOJA010D.														³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SD2->D2_COMIS1 := 0
			SD2->D2_COMIS2 := 0

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se tiver criado o campo D2_BRINDE e na venda for incluido algum item de	³
			//³brinde ou brinde da fidelidade, marca o campo D2_BRINDE com "S".		    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If FieldPos("D2_BRINDE") > 0 .AND. (!Empty(SL2->L2_BRINDE) .OR. !Empty(SL2->L2_BRINFID))
				SD2->D2_BRINDE := "S"
			EndIf
									
			MsUnlock()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os campos PA2_NOTA e PA2_SERIE                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(SL2->L2_ENVELO)
				nPos := Ascan(aCtrlEnve, { |x| x[1] == SL2->L2_ENVELO .AND. x[2] == SL2->L2_CLIENV .AND. x[3] == SL2->L2_LOJENV  } )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Estrutura - aCtrlEnve    ³
				//³[1] - Envelope           ³
				//³[2] - Cliente do Envelope³
				//³[3] - Loja do Envelope   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nPos == 0
					Aadd(aCtrlEnve,{SL2->L2_ENVELO,SL2->L2_CLIENV,SL2->L2_LOJENV})
				EndIf
				
				DbSelectArea("PA2")
				DbSetOrder(1)
				If DbSeek(xFilial("PA2")+SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV+SL2->L2_PA2ITEM)
					RecLock("PA2",.F.)
					PA2->PA2_NOTA  	:= SL2->L2_DOC
					PA2->PA2_SERIE 	:= SL2->L2_SERIE
					MsUnlock()
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Pontera o PA1 e Grava o Captador em D2_VEND2                             ³
				//³devido ser um envelope para futuramente na rotina em batch kexa490. poder³
				//³efetivar o calculo da comissao do Captador caso tenha comissao           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				PA1->(DbSeek(xFilial("PA1")+SD2->D2_ENVELO+SD2->D2_CLIENV+SD2->D2_LOJENV))
				DbSelectArea("SD2")
				RecLock("SD2",.F.)
				SD2->D2_VEND2  := PA1->PA1_VEND
				MsUnlock()
				
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Baixa de estoque dos componentes do Kit quando o mesmo nao for explodido ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("PB5")
			DbSetOrder(1)
			DbSeek(xFilial("PB5")+ SD2->D2_COD)
			If Found() .AND. Empty(SD2->D2_ENVELO)	//Nao e Envelope
				While !PB5->(Eof()) .AND. PB5->PB5_CODKIT == SD2->D2_COD
					DbSelectArea("SB1")
					_cAreaSB1 := GetArea()
					DbSetOrder(1)
					DbSeek(xFilial("SB1")+PB5->PB5_CODPRO)
					If 	B1_PROD == "P" .AND. cFatKits == "N"
						BxKit(PB5->PB5_CODPRO,(-1) * (IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->PB5_QUANT)) )
						SD3Estoq(PB5->PB5_CODPRO,(-1) * (IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->PB5_QUANT)),.F.,.F.) 	// Gera SD3 para recomposicao de entradas/saidas						
					Else						//Baixa estruturas
						bEstru(PB5->PB5_CODPRO,(-1) * (IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->PB5_QUANT)) )
					EndIf
					RestArea(_cAreaSB1)
					DbSelectArea("PB5")
					PB5->(DbSkip())
				End
			ElseIf Found() .AND. !Empty(SD2->D2_ENVELO)	//E Envelope
				While !PB5->(Eof()) .AND. PB5->PB5_CODKIT == SD2->D2_COD
					DbSelectArea("SB1")
					_cAreaSB1 := GetArea()
					DbSetOrder(1)
					DbSeek(xFilial("SB1")+PB5->PB5_CODPRO)
					If SB1->B1_PROD <> "R"  .AND. SB1->B1_PROD <> "C"			//Ja foi baixado na precificacao
						If SB1->B1_PROD == "P" .AND. cFatKits == "N"
							BxKit(PB5->PB5_CODPRO,(-1) * (IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->PB5_QUANT)) )
							SD3Estoq(PB5->PB5_CODPRO,(-1) * (IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->PB5_QUANT)),.F.,.F.) 	// Gera SD3 para recomposicao de entradas/saidas													
						Else								//Baixa estruturas
							bEstru(PB5->PB5_CODPRO,(-1) * (IIF(PB5->PB5_FIXVAR == "V",SD2->D2_QUANT*PB5->PB5_QUANT,PB5->Pb5_QUANT)) )
						EndIf
					EndIf
					RestArea(_cAreaSB1)
					DbSelectArea("PB5")
					PB5->(DbSkip())
				End
			ElseIf !Found() .AND. Empty(SD2->D2_ENVELO)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Explodiu o Kit ou NAO e' um Kit e NAO veio de um Envelope.  ³
				//³Se for de envelope, a baixa ja foi efetuada na Precificacao.³
				//³O SIGALOJA PADRAO nao trata baixa de Estruturas. Portanto,  ³
				//³estamos efetuando as baixas de estruturas abaixo.           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				bEstru(SD2->D2_COD, (-1) * SD2->D2_QUANT)
			EndIf
			
		EndIf
		
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Guatemala - Guarda Nota Fiscal e Serie para gravar na fatura de credito. ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If cPaisLoc $ "GUA|NIC" .AND. FunName() # "LOJA701" //rafael
         If SE4->E4_CORRENT == "S"
            If !Empty(_cCodLib)
               If Ascan(aFatCred,{ |x| x[1]+x[2] == SL2->L2_DOC+SL2->L2_SERIE}) == 0
                  Aadd(aFatCred,{SL2->L2_DOC,SL2->L2_SERIE})
               Endif
            Endif
         Endif
      Endif

	  DbSelectArea("SL2")
	  DbSkip()
		
   End
	
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Guatemala - Guarda Nota Fiscal e Serie para gravar a fatura de credito.  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If cPaisLoc $ "GUA|NIC" .AND. Len(aFatCred) > 0

      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³Grava o flag de conta corrente no Orcamento. ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      DbSelectArea("SL1")
     	RecLock("SL1",.F.)
      SL1->L1_CORRENT := "S"
      msUnlock()
      
      nTam := Len(aFatCred)
      For nX := 1 To nTam

          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Grava o flag correspodente a fatura de credito.    ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          DbSelectArea("SF2")
          DbSetOrder(1)
          If DbSeek(xFilial("SF2")+aFatCred[nX][1]+aFatCred[nX][2])
             While !Eof() .AND. SF2->F2_FILIAL == xFilial("SF2") .AND. SF2->F2_DOC+SF2->F2_SERIE == aFatCred[nX][1]+aFatCred[nX][2]
                If Alltrim(SF2->F2_TIPODOC) == "01"
                   RecLock("SF2",.F.)
                   SF2->F2_CORRENT := "S"
                   msUnlock()
                Endif
                dbSkip()
             End
          Endif
          //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
          //³Grava o flag correspodente a fatura de credito.    ³
          //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
          DbSelectArea("SF3")
          DbSetOrder(6)
          If DbSeek(xFilial("SF3")+aFatCred[nX][1]+aFatCred[nX][2])
             While !Eof() .AND. SF3->F3_FILIAL == xFilial("SF3") .AND. SF3->F3_NFISCAL+SF3->F3_SERIE == aFatCred[nX][1]+aFatCred[nX][2]
                If Alltrim(SF3->F3_ESPECIE) == "NF"
                   RecLock("SF3",.F.)
                   SF3->F3_CORRENT := "S"
                   msUnlock()
                Endif                   
                dbSkip()
             End
          Endif
      Next nX
   Endif
Endif                      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava o historico do Envelope no PA5 e o Status "F" - faturado no PA1	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nI := 1 to Len(aCtrlEnve)

	DbSelectArea("PA1")
	DbSetOrder(1)     
	If DbSeek(xFilial("PA1") + aCtrlEnve[nI][1] + aCtrlEnve[nI][2] + aCtrlEnve[nI][3])
	   Reclock("PA1",.F.)
	   PA1->PA1_FLGSTA   := "F"
	   MsUnlock()
	EndIf   

	GravaPA5(dDataBase,aCtrlEnve[nI][1],"F",SubStr(cUsuario,7,13),aCtrlEnve[nI][2],aCtrlEnve[nI][3],xFilial("PA5"),Time())

Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a Integridade dos dados de Entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ResT()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula a comissao durante a Venda Rapida ou Balcao se o parametro COMIKOD  = .T.	 ³
//³Para tanto o SF2 deve estar ponteirado                                 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GETMV("MV_COMIKOD")
	For yn := 1 to len(aNota)
		DbSelectArea("SF2")
		DbSetOrder(1)
		If DbSeek(xFilial("SF2")+aNota[yn,1])
			KxCalcComis()
		EndIf
	Next yn
	ResT()  // Restaura a Integridade dos dados de Entrada
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O trecho abaixo e utilizado para zerar o titulo gerado quando³
//³ o sinal e maior do que a venda no Chile, Mexico e Venezuela. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para a troca nao zerar o titulo de credito porque o saldo do mesmo serah utilizado para³
//³a compensacao com a NCC                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc <> "BRA"  .AND. !lTroca //Chile, Mexico e Venezuela
	DbSelectArea("SE1")
	If Alltrim(SE1->E1_TIPO) == "CR"  .AND. SE1->E1_SALDO > 0
		RecLock("SE1",.F.)
		SE1->E1_SALDO  := 0
		SE1->E1_BAIXA  := dDataBase
		SE1->E1_STATUS := "B"
		MsUnlock()
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aplica fidelidade para o cliente                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lAplifid
	DbSelectArea("SL1")
	RecLock("SL1",.F.)
	SL1->L1_CODFIDE := _cCodFid
	MsUnlock()
Endif
//Atualiza dados da Fidelidade
AtuFide(cSerieT,cNumNotaT)
//Reinicia variaveis publicas de controle da Fidelidade
_lAplifid := .F.
_nSomaPto := 0
_nPtoUtil := 0
_cCodFid  := Space(6)
ResT()  // Restaura a Integridade dos dados de Entrada

/*
============================= Nivel  4 =================================

      Abertura de Telas para outras transacoes e Impressao de Relatorio
  Neste Momento todos os dados responsaveis pela venda ja estao gravados

========================================================================
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o Cliente Resolva a receber a diferenca de NCC  ³
//³em dinheiro	(casos em que o valor valor da venda e  ³
//³menor que o total de ncc).                           ³
//³Na venda Rapida existe uma janela em que o cliente   ³
//³pode optar entre troco em dinheiro ou Ncc ja na venda³
//³balcao nao existe esta janela loco o defaul e NCC e  ³
//³somente para para dinheiro quando for cliente padrao ³
//³o mesmo ocorre na Venda Rapida onde  Cliente sendo   ³
//³Padrao  somente fica disponivel troco em dinheiro    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Alltrim(FunName()) $ "LOJA010|LOJA020|LOJA021"	

   // Existe troco para o Cliente
   If nNccGerada > 0 .AND. IIf(cPaisLoc=="GUA" .AND. FunName()=="LOJA021",.F.,.T.)
      
      // Define Troco em Dinheiro ou Ncc
   	_nCheckTr := TrocoNCC()
	
   Endif

   _lTrocoVR := IIF(nNccGerada > 0 ,.T.,.F.)	
	
ElseIf Alltrim(FunName()) $ "LOJA220" 
   If IIf(cPaisLoc == "BRA",_nCheckTr == 2,.T.)
	  _lTrocoVR := IIF((nNccUsada <> 0 .AND. nNccUsada > nTotVen) .OR. (nTotVen < 0),.T.,.F.)
   EndIf	  
   nValorDif := nNccUsada - nTotVen  //Diferenca entre a soma das NCCs usadas na compensacao e o valor da venda
   If nValorDif <= 0
      nValorDif := Abs(nTotVen)   //Diferenca entre o valor do sinal e a precificacao do envelope
   EndIf
Endif

//
//_lTrocoVR ==> Atraves desta variavel e indentificado se existe algum troco para 
//              o cliente

//
//_nCheckTr ==> Atraves desta variavel e indentificado se o troco sera em Ncc ou
//              Dinheiro
            

If _nCheckTr == 2  .AND. _lTrocoVR	
	nSaldoNcc:=0
	For i := 1 to Len(aNccItens)
		If aNccItens[i][1] 
			DbSelectArea("SE1")
			SE1->(DbGoto(aNccItens[i][5]))
			nSaldoNcc += SE1->E1_SALDO
			aNccItens[i][2] := SE1->E1_SALDO
		Endif
	Next i
  
  	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rotina chamada pela kexa261.prw             ³
	//³Sangria Simplificada.                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
    If Alltrim(FunName()) $ "LOJA020|LOJA021"	//Se for na troca deve considerar a variavel nNccGerada
		nVrSangria:=nNccGerada   
    ElseIf Alltrim(FunName()) $ "LOJA010|LOJA220"    
	   nVrSangria:=nSaldoNcc
	   //BOPS 77966 - prever situacao em que a precificacao eh menor que o valor do sinal
	   If nVrSangria == 0 .AND. Alltrim(FunName()) == "LOJA010"
  	      nVrSangria  := nNccGerada   
	   EndIf
	   If cPaisLoc != "BRA"
	      If nSaldoNCC == 0
	         If Alltrim(FunName()) == "LOJA010"
	            nVrSangria  := nNccGerada   
	         Else 
	            nVrSangria  := Abs(nTotVen)
	         EndIf   
	      EndIf
          If Alltrim(FunName()) == "LOJA220"        
             //A Venda Rapida gera titulo tipo CR porque nOutros > 0 devido a diferenca
             //entre o sinal e o envelope precificado
	         DbSelectArea("SE1")
	         DbSetOrder(1)
	         If DbSeek( xFilial("SE1") + SL1->L1_SERIE + SL1->L1_DOC )
	            While !Eof() .AND. xFilial("SE1") == SE1->E1_FILIAL .AND. SE1->E1_PREFIXO == SL1->L1_SERIE ;
	         	    		  .AND. SE1->E1_NUM == SL1->L1_DOC
	               If Alltrim(SE1->E1_TIPO) == "CR"
	                  If RecLock("SE1",.F.)
	                     DbDelete()
	                     MsUnlock()
	                  Endif
	               Endif
	               SE1->( DbSkip() )
	            End
	         Endif   			       	   
	      EndIf   
       EndIf    
    EndIf   
    cCliente := SA1->A1_COD
    
	 //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	 //³Inibe a tela de Sangria somente quando for Guatemala ³
	 //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If cPaisLoc <> "GUA"

	    If Kx261Sang(@nVrSangria,.F.)	//O 2o. parametro define que nao podera ser alterado o valor que sera dado como troco

          //      If nVrSangria > nSaldoNcc
          //		   nVrSangria := nSaldoNcc
          //      endif
      
		    // Efetua a Baixa de Todas as Ncc's
		    For i := 1 to Len(aNccItens)
			     If aNccItens[i][1] 
                 // Efetua a Baixa do Credito do SE1  - (LANCA CREDITO CONTRA NCC)

				     CreditoSE1(nVrSangria,nVrSangria,"A",aNccItens)
                                             				   //  [1] Valor do Credito
                                                            //  [2] Valor Total da Venda
		                                                      //  [3] "A" APPENDA "CR" NO SE1 
                                                            //  [4] Matriz com as Ncc Usadas
			     Endif
		    Next i

		    //Na troca tenho que zerar as variaveis nNccGerada e nCredito para nao gerar uma NCC quando
		    //for feita a sangria, tambem tenho que apagar o titulo tipo CR que foi gerado pelo padrao.
		    If Alltrim(FunName()) $ "LOJA020|LOJA021"
			    nNccGerada := 0
			    nCredito   := 0
			    //Apago titulo tipo CR da troca
			    DbSelectArea("SE1")
			    _nRecTroca := SE1->(RECNO())
	          DbSetOrder(1)
	          If DbSeek( xFilial("SE1") + SL1->L1_SERIE + SL1->L1_DOC )
	             While !Eof() .AND. xFilial("SE1") == SE1->E1_FILIAL .AND. SE1->E1_PREFIXO == SL1->L1_SERIE ;
	         				  .AND. SE1->E1_NUM == SL1->L1_DOC
	                If Alltrim(SE1->E1_TIPO) == "CR"
	                   If RecLock("SE1",.F.)
	                      DbDelete()
	                      MsUnlock()
	                   Endif
	                Endif
	                SE1->( DbSkip() )
	             End
	          Endif   			
	          //Setar NIL as variaveis para naum gerar NCC nem fazer a compensacao da NCC com o titulo CR
	          If AllTrim(FunName()) == "LOJA021"
	             Lj021Saida(NIL,NIL)
	          EndIf
			    SE1->(dbgoto(_nRecTroca))	  //retorno para a posicao no SE1
		    EndIf
		
	    Else

		    //		#define STR0018 "A sangria nao foi efetuada."		
		    //		#define STR0019 "Sera efetuado um credito para o cliente,"
		    //		#define STR0020 "atraves de uma NCC no valor de : "
	   
	       MsgInfo(STR0018+chr(13)+;
           	  STR0019+chr(13)+; 
	           STR0020+Transform(IIF(Alltrim(FunName())$"LOJA220",nSaldoNCC,nNCCGerada),"@E 999,999,999.99"))
	
          _nCheckTr:=1		
	    Endif
    
    Endif

    ResT()  // Restaura a Integridade dos dados de Entrada

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Trata Ncc atraves de Emissao de Cupom³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _nCheckTr == 1  .AND. _lTrocoVR
	TrataNcc()
	//Gera NCC pela diferenca 
	If cPaisLoc != "BRA" .AND. _lSinalMaior  //_lSinalMaior eh criado no KEXF610(V.Balcao)
	   If Alltrim(FunName()) == "LOJA010"
          KGERANCC("1","",STR0027,"VABE001","",nNCCGerada)  //"Dif. sinal e preco calc."				
       ElseIf Alltrim(FunName()) == "LOJA220"        
          //A Venda Rapida gera titulo tipo CR porque nOutros > 0 quando usuario seleciona para gerar NCC devido a diferenca
          //entre o sinal e o envelope precificado
	      DbSelectArea("SE1")
	      DbSetOrder(1)
	      If DbSeek( xFilial("SE1") + SL1->L1_SERIE + SL1->L1_DOC )
	         While !Eof() .AND. xFilial("SE1") == SE1->E1_FILIAL .AND. SE1->E1_PREFIXO == SL1->L1_SERIE ;
	         			  .AND. SE1->E1_NUM == SL1->L1_DOC
	             If Alltrim(SE1->E1_TIPO) == "CR"
	                If RecLock("SE1",.F.)
	                   DbDelete()
	                   MsUnlock()
	                Endif
	             Endif
	             SE1->( DbSkip() )
	         End
	      Endif   			       
          KGERANCC("1","",STR0027,"VABE001","",nValorDif)  //"Dif. sinal e preco calc."				       
       EndIf   
	   For i := 1 to Len(aNccItens)
	      If aNccItens[i][1] 
             // Efetua a Baixa do Credito do SE1  - (LANCA CREDITO CONTRA NCC)
	         CreditoSE1(nNccUsada,nValorDif,"A",aNccItens)
                                             				   //  [1] Valor do Credito
                                                            //  [2] Valor Total da Venda
		                                                      //  [3] "A" APPENDA "CR" NO SE1 
                                                            //  [4] Matriz com as Ncc Usadas
	      Endif
	   Next i      
	EndIf
	ResT()  // Restaura a Integridade dos dados de Entrada
Endif

//A rotina de troco foi incorporada ao padrao
/*
If Alltrim(FunName()) =="LOJA220"
	If _nUsaNCC <> 1
		IIf(cPaisloc # "BRA",KEXA710(),)
	EndIf
Else
	IIf(cPaisloc # "BRA",KEXA710(),)
EndIf
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Somente joga uma mensagem em tela apos ter efetuado ³
//³todas as gravacoes referentes a venda.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cDesaRapida # "B" //	.OR. cDesaBalcao # "B" // Retirado - Sergio Morilo - RETES
	// STR0003 "O sistema nao ira calcular a comissao corretamente favor"
	// STR0004 "alterar o Parametro MV_TPCOMLJ para <B> e MV_TPCOMIS para <B>"
	MsgInfo(OemToAnsi(STR0003)+chr(13)+OemToAnsi(STR0004))
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel Publica Comum ao LOJA010 e LOJA220 -        ³
//³nDescAlm - Tras o Valor do Sinal                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTroco := 0

If Alltrim(FunName()) == "LOJA010"              //Alteracao Cleber (05/10/2000)
	If lVabe == Nil .OR. !lVabe
		lVabe := .T.
	EndIf
	aBalcItens := {}
	nCredito    := 0
	nNccUsada   := 0
	nDescAlm    := 0
	_cKcliente  := PadR(GetMv("MV_CLIPAD"),TamSx3("A1_COD")[1])		//variavel para controle se o cliente foi alterado
	_cKloja     := PadR(GetMv("MV_LOJAPAD"),2)								//variavel para controle se o cliente foi alterado
   _PrimDesc   := .f.                 // Indica se e a primeira vez que incluo um item
	_lLibCred   := .F.	//variavel para controla liberacao da venda para clientes reprovados na analise de credito   
   _cCodLib    := ""    // Limpa a variavel que controla a liberacao da venda caso o cliente for diferente do padrao.
EndIF

If Alltrim(FunName()) == "LOJA220"              //Zera as Variaveis de Desconto
	nDescAlm    := 0
	nDesconto   := 0
	ntotalDesc  := 0
	nDescBr     := 0
	nNccUsada   := 0
	aNccItens   := {}
	aItensPA2   := {}
Endif

If Alltrim(FunName()) $ "LOJA020|LOJA021"              //Troca - para nao entrar no PE KEXF170
	If lVabe == Nil .OR. !lVabe
		lVabe := .T.
	EndIf
	_cKcliente  := PadR(GetMv("MV_CLIPAD"),TamSx3("A1_COD")[1])		//variavel para controle se o cliente foi alterado
	_cKloja     := PadR(GetMv("MV_LOJAPAD"),2)								//variavel para controle se o cliente foi alterado
EndIf

//Zera o valor aplicado da Fidelidade
_nValFid := 0

//Apaga pedidos que contenham envelopes que foram 
//faturados pelas vendas rapidao e balcao
ExcPedEnv(aItensGeral)

ResT()             // Restaura a Integridade dos dados de Entrada

GetTecla(aSetKey)// Restaura as Teclas de Atalho

// Marcelo L. Hruschka em 10/01/03
// 
// 

If Alltrim(FunName()) $ "LOJA010" .AND. !Empty(SL1->L1_DOC+SL1->L1_SERIE) .AND. GetNewPar("MV_SF2DUPL",.F.)
   _xAreaSF2 := SF2->(GetArea())
   _xAreaSL2 := SL2->(GetArea())
   _xAreaPA2 := PA2->(GetArea())
   _nCont    := 0
   _xNotas   := {}
   DbSelectArea("SF2")
   DbGoTop()
   DbSetOrder(1)
   DbSeek(xFilial("SF2")+SL1->L1_DOC+SL1->L1_SERIE)
   While !SF2->(Eof()) .AND. SF2->F2_FILIAL == xFilial("SF2") .AND. SF2->F2_DOC == SL1->L1_DOC .AND. SF2->F2_SERIE == SL1->L1_SERIE
      _nCont++
      SF2->(DbSkip())
   End
   // Faz a verificacao da numeracao das notas fiscais
   If _nCont > 1       
      // Gera a numeracao correta
      _xDocTmp := SL1->L1_DOC
      For _nI := 1 to _nCont
          AADD(_xNotas,_xDocTmp)
          _xDocTmp := Soma1(_xDocTmp)
      Next _nI
      // Acerta SD2 e soma variaveis de imposto 
      _nCont     := 1
      _nItens    := 1
      _nTotItens := GetMv("MV_SER"+SL1->L1_SERIE,.F.,GETMV("MV_NUMITEN"))
      _aSD2      := {}
      _aImposto  := {}
      DbSelectArea("SD2")
      DbGoTop()
//      DbSetOrder(15)  // FILIAL + SERIE + DOC + ITEMPV
		DbOrderNickName("KEXSD27")
      DbSeek(xFilial("SD2")+SL1->L1_SERIE+SL1->L1_DOC)
      While !SD2->(Eof()) .AND. SD2->D2_FILIAL == xFilial("SD2") .AND. SD2->D2_DOC == SL1->L1_DOC .AND. SD2->D2_SERIE == SL1->L1_SERIE
         AADD(_aSD2,SD2->(Recno()))
         SD2->(DbSkip())
      End
      For _nI := 1 To Len(_aSD2)
          DbSelectArea("SD2")
          SD2->(DbGoTo(_aSD2[_nI]))
          If RecLock("SD2",.F.)
             Replace SD2->D2_DOC  with _xNotas[_nCont]
             Replace SD2->D2_ITEM with StrZero(_nItens,2)
             SD2->(MsUnlock())
          Endif
          // Grava numero da nota correta no SL2
          DbSelectArea("SL2")
          DbSetOrder(1) // FILIAL + NUM + ITEM
          DbGoTop()
          If DbSeek(xFilial("SL2")+SL1->L1_NUM+SD2->D2_ITEMPV)
             If RecLock("SL2",.F.)
                Replace SL2->L2_DOC with _xNotas[_nCont]
                SL2->(MsUnlock())
             Endif
             // Grava numero da nota correta no PA2
             If !Empty(SD2->D2_ENVELO)
                DbSelectArea("PA2")
                DbSetOrder(1) // FILIAL + ENVELO + CLIENT + LOJA + ITEM
                DbGoTop()
                If DbSeek(xFilial("PA2")+SD2->D2_ENVELO+SD2->D2_CLIENV+SD2->D2_LOJENV+SL2->L2_PA2ITEM)
                   If RecLock("PA2",.F.)
                      Replace PA2->PA2_NOTA with _xNotas[_nCont]
                      PA2->(MsUnlock())
                   Endif   
                Endif
             Endif   
          Endif   
          // Alimenta array de totais e imposto
          _nPos := ASCAN(_aImposto,{|x| x[1] = _xNotas[_nCont]})
          If _nPos <= 0
             AADD(_aImposto,{_xNotas[_nCont],SD2->D2_TOTAL,;
                  IIF(Empty(SD2->D2_CODISS),SD2->D2_BASEICM,0),;
                  IIF(Empty(SD2->D2_CODISS),SD2->D2_VALICM,0),;
                  SD2->D2_BASEISS,;
                  SD2->D2_VALISS,;
                  SD2->D2_BRICMS,;
                  SD2->D2_ICMSRET})
          Else
             _aImposto[_nPos,2] += SD2->D2_TOTAL
             _aImposto[_nPos,3] += IIF(Empty(SD2->D2_CODISS),SD2->D2_BASEICM,0)
             _aImposto[_nPos,4] += IIF(Empty(SD2->D2_CODISS),SD2->D2_VALICM,0)
             _aImposto[_nPos,5] += SD2->D2_BASEISS
             _aImposto[_nPos,6] += SD2->D2_VALISS
             _aImposto[_nPos,7] += SD2->D2_BRICMS
             _aImposto[_nPos,8] += SD2->D2_ICMSRET
          Endif   
          // Controle da numeracao
          _nItens++
          If _nItens > _nTotItens
             _nItens := 1
             _nCont  ++
          Endif   
      Next _nItens
      // Acerta SF2, grava impostos corretamente
      _nCont := 0
      _aSF2  := {}
      DbSelectArea("SF2")
      DbGoTop()
      DbSetOrder(1)
      DbSeek(xFilial("SF2")+SL1->L1_DOC+SL1->L1_SERIE)
      While !SF2->(Eof()) .AND. SF2->F2_FILIAL == xFilial("SF2") .AND. SF2->F2_DOC == SL1->L1_DOC .AND. SF2->F2_SERIE == SL1->L1_SERIE
         AADD(_aSF2,SF2->(Recno()))
         SF2->(DbSkip())
      End               
      For _nI := 1 To Len(_aSF2)
          _nCont++
          DbSelectArea("SF2")
          SF2->(DbGoTo(_aSF2[_nI]))
          _cPrefixo := SF2->F2_PREFIXO
          If RecLock("SF2",.F.)
             Replace SF2->F2_DOC     with _xNotas[_nCont]
             Replace SF2->F2_DUPL    with _xNotas[_nCont]             
             Replace SF2->F2_NEXTDOC with IIF(Len(_xNotas)==_nCont,"",_xNotas[_nCont+1])
             If _nCont <= Len(_aImposto)
                Replace SF2->F2_VALBRUT with _aImposto[_nCont,2] ,;
                        SF2->F2_BASEICM with _aImposto[_nCont,3] ,;
                        SF2->F2_VALICM  with _aImposto[_nCont,4] ,;
                        SF2->F2_VALMERC with _aImposto[_nCont,2] ,;
                        SF2->F2_ICMSRET with _aImposto[_nCont,8] ,;
                        SF2->F2_BASEISS with _aImposto[_nCont,5] ,;
                        SF2->F2_VALISS  with _aImposto[_nCont,6] ,;
                        SF2->F2_VALFAT  with _aImposto[_nCont,2] ,;
                        SF2->F2_BRICMS  with _aImposto[_nCont,7]
             Endif   
             SF2->(MsUnlock())
          Endif   
      Next _nI
      // Forca a gravacao das tabelas
      SF2->(DbCommit())
      SD2->(DbCommit())
      // Corrige valores no SE1 a partir do(s) registros gravados
      DbSelectArea("SE1")
      _aEstrSE1 := SE1->(DbStruct())
      _aRegsSE1 := {}
      _aContSE1 := {}
      _aContTmp := {}
      DbSetOrder(1) // FILIAL + PREFIXO + NUM
      DbGoTop()
      DbSeek(xFilial("SE1")+_cPrefixo+SL1->L1_DOC)
      While !SE1->(Eof()) .AND. SE1->E1_PREFIXO == _cPrefixo .AND. SE1->E1_NUM == SL1->L1_DOC
         AADD(_aRegsSE1,SE1->(Recno()))
         For _nI := 1 To Len(_aEstrSE1)
             _xVar := &("SE1->"+AllTrim(_aEstrSE1[_nI,1]))
             AADD(_aContTmp,_xVar)
         Next _nI                    
         AADD(_aContSE1,_aContTmp)
         SE1->(DbSkip())
      End   
      // Cria SE1 a partir dos SF2 utilizando a base do SE1 errado
      _nRegistro := 0
      For _nI := 1 To Len(_aSF2)
          DbSelectArea("SF2")
          SF2->(DbGoTo(_aSF2[_nI]))
          // Grava SE1
          For _nJ := 1 To Len(_aContSE1)
              If RecLock("SE1",.T.)
                 For _nK := 1 To Len(_aEstrSE1)
                     Do Case
                        Case "E1_VALOR" $ _aEstrSE1[_nK,1]
                            Replace SE1->E1_VALOR   with SF2->F2_VALMERC
                        Case "E1_ISS" $ _aEstrSE1[_nK,1]
                            Replace SE1->E1_ISS     with SF2->F2_VALISS
                        Case "E1_SALDO" $ _aEstrSE1[_nK,1]  
                            If _aContSE1[_nJ,_nK] <> 0
                               Replace SE1->E1_SALDO   with SF2->F2_VALMERC
                            Endif   
                        Case "E1_VLCRUZ" $ _aEstrSE1[_nK,1]
                            Replace SE1->E1_VLCRUZ  with SF2->F2_VALMERC
                        Case "E1_NUMNOTA" $ _aEstrSE1[_nK,1]
                            Replace SE1->E1_NUMNOTA with SF2->F2_DOC
                        Case "E1_NUM" $ _aEstrSE1[_nK,1]
                            Replace SE1->E1_NUM     with SF2->F2_DOC
                        OtherWise
                            Replace &("SE1->"+AllTrim(_aEstrSE1[_nK,1])) with _aContSE1[_nJ,_nK]
                     EndCase
                 Next _nK
                 SE1->(MsUnlock())
                 If _nRegistro == 0
                    _nRegistro := SE1->(Recno())
                 Endif   
              Endif   
          Next _nJ
      Next _nI
      // Exclui titulo do SE1
      For _nI := 1 to Len(_aRegsSE1)
          DbSelectArea("SE1")
          SE1->(DbGoTo(_aRegsSE1[_nI]))
          If RecLock("SE1",.F.)
             Delete
             SE1->(MsUnlock())
          Endif   
      Next _nI
      SE1->(DbCommit())
      SE1->(DbGoTo(_nRegistro))
      // Retorna tabelas para posicao inicial
      RestArea(_xAreaPA2)
      RestArea(_xAreaSL2)
      // Posiciona na primeira nota
      DbSelectArea("SD2")
      SD2->(DbGoTo(_aSD2[1]))
      DbSelectArea("SF2")
      SF2->(DbGoTo(_aSF2[1]))
   Else
      RestArea(_xAreaSF2)
   Endif
Endif

//Torna .F. para que na proxima venda esteja inicializada corretamente
If cPaisLoc != "BRA" .AND. Type("lTroca")=="L" .AND. FunName() != "LOJA021"
   lTroca  := .F.
EndIf            

// Ponto de Entrada para qualquer situacao
If lKVabe001B
	ExecBlock("KVABE001B",.F.,.F.)
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ CreditoSE1 ³ Autor ³   Almeida             ³ Data ³ 01/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Esta funcao tenta manter a integridade da base quando vendas ³ ±±
±±³          ³ sao efetuadas atraves de Venda Balcao ou Venda Rapida.       ³ ±±
±±³          ³ Objetivo: Gera um "CREDITO" como contra partido da baixa     ³ ±±
±±³          ³           nas Ncc e gera SE5 para cada ncc Baixa             ³ ±±
±±³          ³ Ela ira ser chamada no final da Venda Rapida e no Final da   ³ ±±
±±³          ³ Venda Balcao.                                                ³ ±±
±±³          ³                                                              ³ ±±
±±³          ³ Esta rotina esta sendo chamada tambem no cancelamento do     ³ ±±
±±³          ³ sinal efetuado pelo kexa020a durante o processo de sangria   ³ ±±
±±³          ³ onde a sangria ocorre da baixa de uma ncc                    ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak                                                        ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CreditoSE1(_nNccUsada,_nValorBase,cOpcao,aNccItens)

Local nRecno   := 0
Local cPrefixo := ""
Local cDoc     := ""
Local	cSerie   := ""
Local	cOrigem  := ""
Local	cHist    := ""
Local	cVend    := ""
Local nVrISS   := 0
Local nTaxaMod := 0
Local cEnvelo  := "" 
Local i

Private nRndMoed1 	:= MsDecimais(1)
Private nRndFat     := MsDecimais(nMoedaCor)
//Private nVlrliq     := SL1->L1_VLRLIQ
//Private nDescloj    := SL1->L1_DESCONT
//Private cNumOrc     := SL1->L1_NUM
Private lFinalVend  := .T.  // Somente utilizada pelo fonte para verificar se a venda foi finalizada estando no vabe001 nao a duvidas.
Private aRegSE1     := {}
Private cNatureza   := ""
Private cDocNCC     := ""
Private cparcela    := ""
Private nCredito    := 0     // Somente utilizado no caso Troca como estamos tratando apenas venda fica como zero
Private nCredLj     := 0
Private i           := 0
If _nNccUsada > _nValorBase   
	Private nValorCred  := _nValorBase    
Else
	Private nValorCred  := _nNccUsada
EndIf
Private cCliente    := SA1->A1_COD
Private cLoja       := SA1->A1_LOJA

If nValorCred > 0
	
	If Alltrim(FunName()) $("LOJA010")         // Atualiza SL4 - Somente Venda Balcao
		DbSelectArea("SL4")             // Grava SL4 para o caso de Fidelidade - Venda Balcao.
		RecLock("SL4",.T.)             // As gravacoes do SL4 para Venda Rapida estao corretas.
		SL4->L4_FILIAL  := xFilial("SL4")
		SL4->L4_NUM     := SL1->L1_NUM
		SL4->L4_DATA    := dDataBase
		SL4->L4_VALOR   := nValorCred
		SL4->L4_FORMA   := "CR"
		MsUnlock()
	Endif
	
	
	//If cOpcao == "A"
	
	SX5->(DbSeek(xFilial("SX5")+"24"+PADR("CR",6)))
	cNatureza := If(Empty(SX5->X5_DESCRI),"CREDITO",SX5->X5_DESCRI)
	
	
	If Alltrim(FunName()) $("LOJA010|LOJA220")
		
		cPrefixo:=  SL1->L1_SERIE
		cDoc    :=  SL1->L1_DOC
        cNum    :=  SL1->L1_NUM
		cSerie  :=  SL1->L1_SERIE
		cOrigem :=  "VABE001"
		cHist   :=  STR0016          // "Baixa Ncc + Fidelidade"
		cVend   := 	 SL1->L1_VEND
		nVrISS  :=  SL1->L1_VALISS
		nTaxaMod:=  SL1->L1_TXMOEDA
		cEnvelo :=  ""
		
	Else
		
		// Os dados Estao vindo da Propria NCC que ira
		// ser estornada.
		
		cPrefixo := SE1->E1_PREFIXO
		cDoc     := SE1->E1_NUM
        cNum    :=  SE1->E1_NUMNOTA
		cSerie   := SE1->E1_SERIE
		cOrigem  := "KEXA020"
		cHist    := STR0017       // "Bx.Sinal Envelope Estornado"
		cVend    := PA1->PA1_VEND
		nVrISS   := 0
		nTaxaMod := 0
		cEnvelo :=  PA1->PA1_ENVELO
		
	Endif
	
	// Esta mudanca e apenas para o sistema  logo abaixo
	// determinar a parcela correta do campo visto nesta
	// situacao o "CR" ja estar gravado.
	If cOpcao <> "A"
		DbSelectArea("SE1")
		Reclock( "SE1",.F.)
		SE1->E1_PARCELA 	:= "Z"
		msUnlock()
	Endif
	
	
	DbSelectArea("SE1")
	DbSetOrder(1)
	nRecno:=SE1->(RECNO())
	cParcela := GetMV("MV_1DUP")
	While SE1->(DbSeek(xFilial("SE1")+cPrefixo+cDoc+cParcela))
		cParcela := CHR(ASC(cParcela)+1)
	End
	SE1->(dbgoto(nRecno))
	
	
	DbSelectArea("SE1")
	If cOpcao == "A"
		Reclock( "SE1",.T.)
	Else
		Reclock( "SE1",.F.)
	Endif
	
	SE1->E1_FILIAL 	:= xFilial("SE1")
	SE1->E1_PREFIXO 	:= cPrefixo
	SE1->E1_NUM 		:= cDoc
	SE1->E1_PARCELA 	:= cParcela
	SE1->E1_TIPO 		:= "CR"
	SE1->E1_NUMNOTA 	:= cNum
	SE1->E1_SERIE 		:= cSerie
	SE1->E1_FILORIG 	:= cFilAnt
	SE1->E1_NATUREZ 	:= cNatureza
	SE1->E1_PORTADO 	:= xNumCaixa()
	SE1->E1_AGEDEP 		:= "."
	SE1->E1_CONTA 		:= "."
	SE1->E1_MOEDA 		:= 1
	SE1->E1_CLIENTE 	:= SA1->A1_COD
	SE1->E1_LOJA 		:= SA1->A1_LOJA
	SE1->E1_NOMCLI 	    := SA1->A1_NREDUZ
	SE1->E1_EMISSAO 	:= dDataBase
	SE1->E1_EMIS1 		:= dDataBase
	SE1->E1_VENCTO 	:= dDataBase
	SE1->E1_VENCREA 	:= DataValida(SE1->E1_VENCTO,.T.)
	SE1->E1_VENCORI	:= dDataBase
	SE1->E1_MOVIMEN 	:= SE1->E1_BAIXA
	SE1->E1_VALOR 		:= nValorCred
	SE1->E1_SALDO 		:= SE1->E1_VALOR
	SE1->E1_STATUS 	:= "A"
	SE1->E1_VLCRUZ 	:= Round(xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,1,SE1->E1_EMISSAO,nRndMoed1+1,If(nMoedaCor == SE1->E1_MOEDA,nTaxaMoeda,0)),nRndMoed1)
	SE1->E1_ISS 		:= nVrISS
	SE1->E1_VALLIQ 	:= SE1->E1_VALOR
	SE1->E1_SITUACA 	:= "0"
	SE1->E1_ORIGEM 	:= cOrigem
	SE1->E1_MULTNAT	:= "2"
	SE1->E1_FLUXO		:= "S"
	SE1->E1_BASCOM1 	:= SE1->E1_VLCRUZ
	SE1->E1_VLRREAL  := 0
	SE1->E1_HIST     := cHist
	SE1->E1_VEND1 	   := cVend
	SE1->E1_ENVELO    := cEnvelo
	/*
	For nVend := 1 To Len(aVendedor)
	If SE1->(FieldPos("E1_VEND"+Str(nVend,1))) > 0 .AND. SE1->(FieldPos("E1_COMIS"+Str(nVend,1))) > 0
	&("SE1->E1_VEND"+Str(nVend,1))   := aVendedor[nVend][1]
	&("SE1->E1_COMIS"+Str(nVend,1)) := aVendedor[nVend][2]
	EndIf
	Next
	*/
	// Sera baixado logo abaixo contra as ncc's em aberto.
	/*
	SE1->E1_SALDO  := 0
	SE1->E1_BAIXA  := dDataBase
	SE1->E1_STATUS := "B"
	*/
	
	SE1->( dbCommit() )
	msUnlock()
	
	
	//Endif
	
	
	cDocCred := SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_LOJA
	nRecnoSE1 := SE1->(Recno())
	
	/*
	// Alimenta uma Static no LOJA020B com a Chave do titulo acima para compensa-lo ao lancar a NCC da Troca
	If lTroca .AND. nCredito > 0
	nValorCred -= nCredito
	Lj020Saida(cDocCred,nRecnoSE1)
	EndIf
	*/
	
	aadd( aRegSE1, SE1->(Recno()) )
	lj010Naturez( )
	
	
	If cPaisLoc <> "BRA"
		If !Empty(SE1->E1_PORTADO)
			SA6->(DbSetOrder(1))
			If SA6->(DbSeek( xFilial("SA6")+SE1->E1_PORTADO+SE1->E1_AGEDEP+SE1->E1_CONTA))
				nMoedaBco := Max(SA6->A6_MOEDA,1)
				nRndBco := MsDecimais(nMoedaBco)
			EndIf
		EndIf
	EndIf
	For i := 1 to Len(aNccItens)
		If aNccItens[i][1] .AND. nValorCred > 0
			SE1->(DbGoto(aNccItens[i][5]))
			
			cDocNCC := SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_LOJA
			
			aNccItens[i][2] := Min(aNccItens[i][2],nValorCred)
			nValorCred -= aNccItens[i][2]
			
			RecLock("SE5",.T.)
			SE5->E5_FILIAL  := xFilial("SE5")
			SE5->E5_DATA	 := dDataBase
			SE5->E5_TIPODOC := "BA"
			If cPaisLoc == "BRA"
				SE5->E5_VALOR	 := xMoeda(aNccItens[i][2],SE1->E1_MOEDA,1)
			Else
				SE5->E5_VALOR	 := Round(xMoeda(aNccItens[i][2],SE1->E1_MOEDA,nMoedaBco,dDataBase,nRndBco+1,If(SE1->E1_MOEDA==nMoedaCor,nTaxaMod,0)),nRndBco)
				SE5->E5_MOEDA	 :=	StrZero(nMoedaBco,2)
			EndIf
			SE5->E5_VLMOED2	 :=	aNccItens[i][2]
			SE5->E5_DTDIGIT := dDataBase
			SE5->E5_NATUREZ := SE1->E1_NATUREZ
			SE5->E5_DTDISPO := SE5->E5_DATA
			SE5->E5_BANCO	 := SE1->E1_PORTADO
			SE5->E5_DOCUMEN := cDocCred
			SE5->E5_RECPAG  := "R"
			SE5->E5_MOTBX	 := "CMP"
			SE5->E5_PREFIXO := SE1->E1_PREFIXO
			SE5->E5_NUMERO  := SE1->E1_NUM
			SE5->E5_PARCELA := SE1->E1_PARCELA
			SE5->E5_TIPO	 := SE1->E1_TIPO
			SE5->E5_CLIFOR  := SE1->E1_CLIENTE
			SE5->E5_LOJA    := SE1->E1_LOJA
			SE5->E5_HISTOR  := OemToAnsi(STR0010) // #define STR0010 "COMP.P/ VENDA LOJA"
			MsUnLock()
			
			// Baixa a "NCC"  do SE1
			RecLock("SE1",.F.)
			SE1->E1_SALDO := SE1->E1_SALDO - aNccItens[i][2]
			If SE1->E1_SALDO = 0
				SE1->E1_STATUS := "B"
				SE1->E1_BAIXA := dDataBase
			Endif
			MsUnLock()
			
			SE1->(DbGoto(nRecnoSE1))
			
			RecLock("SE5",.T.)
			SE5->E5_FILIAL  := xFilial("SE5")
			SE5->E5_DATA	 := dDataBase
			SE5->E5_TIPODOC := "CP"
			If cPaisLoc == "BRA"
				SE5->E5_VALOR	 := xMoeda(aNccItens[i][2],SE1->E1_MOEDA,1)
			Else
				SE5->E5_VALOR	 := Round(xMoeda(aNccItens[i][2],SE1->E1_MOEDA,nMoedaBco,dDataBase,nRndBco+1,If(SE1->E1_MOEDA==nMoedaCor,SL1->L1_TXMOEDA,0)),nRndBco)
				SE5->E5_MOEDA	 :=	StrZero(nMoedaBco,2)
			EndIf
			SE5->E5_VLMOED2	 :=	aNccItens[i][2]
			SE5->E5_DTDIGIT := dDataBase
			SE5->E5_NATUREZ := SE1->E1_NATUREZ
			SE5->E5_DTDISPO := SE5->E5_DATA
			SE5->E5_BANCO	 := SE1->E1_PORTADO
			SE5->E5_DOCUMEN := cDocNCC
			SE5->E5_RECPAG  := "R"
			SE5->E5_MOTBX	 := "CMP"
			SE5->E5_PREFIXO := SE1->E1_PREFIXO
			SE5->E5_NUMERO  := SE1->E1_NUM
			SE5->E5_PARCELA := SE1->E1_PARCELA
			SE5->E5_TIPO	 := SE1->E1_TIPO
			SE5->E5_CLIFOR  := SE1->E1_CLIENTE
			SE5->E5_LOJA    := SE1->E1_LOJA
			SE5->E5_HISTOR  := OemToAnsi(STR0010) //#define STR0030 "COMP.P/ VENDA LOJA"
			MsUnLock()
			
			// Baixa o "CR"  do SE1
			RecLock("SE1",.F.)
			SE1->E1_SALDO := SE1->E1_SALDO - aNccItens[i][2]
			If SE1->E1_SALDO = 0
				SE1->E1_STATUS := "B"
				SE1->E1_BAIXA := dDataBase
			EndIf
			MsUnlock()
			
		Endif
	Next i
EndIf

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ TotaPg     ³       ³    Husca/Ronaldo      ³ Data ³ 01/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descricao ³Gera uma uma variavel com o total pago pelo cliente           ³ ±±
±±³          ³                                                              ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak                                                        ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValTotPag()

Local _i
_nVTotPg := 0                              
nCredNCC := 0

// Observacao: Rever para outros paises pois parece que esta fazendo difentes
//             calculos para venda rapida e venda balcao utilizando ncc.

If cPaisloc == "BRA"

	If Alltrim(FunName()) $("LOJA220")		//Venda Rapida
		For _i := 1 to Len(aParcelas)
			If (Trim(aParcelas[_i,3]) $ "CR") // Creditos do Cliente
			    nCredNCC += aParcelas[_i,2]
			Else
				_nVTotPg := _nVTotPg + aParcelas[_i,2]				
			Endif
		Next _i
	ElseIf Alltrim(FunName()) $("LOJA010")		// Venda Balcao
		For _i := 1 to Len(aReceb)
			If !(Trim(aReceb[_i,3]) $ "CR")  // Creditos do Cliente
				If aReceb[_i,11] == 1
					_nVTotPg  := _nVTotPg + aReceb[_i,2]
				Endif
			Endif
		Next _i
	ElseIf Alltrim(FunName()) $("KEXA010")		// Captacao de Envelopes
		For _i := 1 to Len(aReceb)
			If !(Trim(aParcelas[_i,3]) $ "CR") // Creditos do Cliente
				_nVTotPg  := _nVTotPg + aReceb[_i,2]
			Endif
		Next _i
	Endif


Else  // # Brasil (Chile/Venezuela)


	If Alltrim(FunName()) $("LOJA220")		//Venda Rapida
		
		For _i := 1 to Len(aParcelas)			
			
			If (Trim(aParcelas[_i,3]) $ "CR") // Creditos do Cliente
			    nCredNCC += aParcelas[_i,2]
			Else
				//nPago vem alimentada do KEXF420 e nao soma o valor pago na variavel _nVTotPg
				If Trim(aParcelas[_i,3]) == "$" 
				   If nPago == 0
					  If aParcelas[_i,11] == 1
						 _nVTotPg := _nVTotPg + aParcelas[_i,2]
					  Else
						 _cCampo   := "SM2->M2_MOEDA" + AllTrim(Str(Int(aParcelas[_i,11])))
						 _nTxMoeda := &(_cCampo)
						 _nVTotPg  := _nVTotPg + ( aParcelas[_i,2] * _nTxMoeda )
					  Endif
				   Else 
				      _nVTotPg  := nPago   
				   EndIf	  
				ElseIf Trim(aParcelas[_i,3]) <> "$"
					If aParcelas[_i,11] == 1
						_nVTotPg  := _nVTotPg + aParcelas[_i,2]
					Else
						_cCampo   := "SM2->M2_MOEDA" + AllTrim(Str(Int(aParcelas[_i,11])))
						_nTxMoeda := &(_cCampo)
						_nVTotPg  := _nVTotPg + ( aParcelas[_i,2] * _nTxMoeda )
					Endif
				Endif
				
			Endif
		Next _i
		
	ElseIf Alltrim(FunName()) $("LOJA010")		// Venda Balcao
		
		For _i := 1 to Len(aReceb)
			If !(Trim(aReceb[_i,3]) $ "CR")  // Creditos do Cliente
				
				If aReceb[_i,11] == 1
					_nVTotPg  := _nVTotPg + aReceb[_i,2]
				Else
					_cCampo   := "SM2->M2_MOEDA" + AllTrim(Str(Int(aReceb[_i,11])))
					_nTxMoeda := &(_cCampo)
					_nVTotPg  := _nVTotPg + ( aReceb[_i,2] * _nTxMoeda )
				Endif
			Endif
		Next _i
		
	ElseIf Alltrim(FunName()) $("KEXA010")		// Captacao de Envelopes
		
		//For _i := 1 to Len(aReceb)
		//	If aReceb[_i,11] == 1
		//		_nVTotPg  := _nVTotPg + aReceb[_i,2]
		//	Else
		//		_cCampo   := "SM2->M2_MOEDA" + AllTrim(Str(Int(aReceb[_i,11])))
		//		_nTxMoeda := &(_cCampo)
		//		_nVTotPg  := _nVTotPg + ( aReceb[_i,2] * _nTxMoeda )
		//	Endif
		//Next

      _nVTotPg := nPago
      For _i := 1 to Len(aReceb)
          If Trim(aReceb[_i,3]) == "$" .AND. nPago == 0
             If aReceb[_i,11] == 1
                _nVTotPg := _nVTotPg + aReceb[_i,2]
             Else                
                 _cCampo   := "SM2->M2_MOEDA" + AllTrim(Str(Int(aReceb[_i,11])))
                 _nTxMoeda := &(_cCampo)
                 _nVTotPg  := _nVTotPg + ( aReceb[_i,2] * _nTxMoeda )
	          Endif
          ElseIf Trim(aReceb[_i,3]) <> "$" 
             If aReceb[_i,11] == 1
                _nVTotPg  := _nVTotPg + aReceb[_i,2]
             Else
                _cCampo   := "SM2->M2_MOEDA" + AllTrim(Str(Int(aReceb[_i,11])))
                _nTxMoeda := &(_cCampo)
	             _nVTotPg  := _nVTotPg + ( aReceb[_i,2] * _nTxMoeda )
             Endif
          Endif
      Next _i
	Endif
Endif
Return(_nVTotPg)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ CapTacao   ³       ³                       ³ Data ³ 01/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³          ³                                                              ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak                                                        ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CapTacao()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Este trecho do KEXFA30.prw apenas atualiza o D2 com os ³
//³dados do envelope pois este trecho e chamado pelo      ³
//³KEXA020D.PRW durante o processo de gravacao do fiscal  ³
//³para emissao fiscal do Sinal.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Alltrim(FunName()) $("KEXA010") // Captacao
	
	DbSelectArea("SE4")
	DbSetOrder(1)
	DbSeek(xFilial("SE4")+cCondicao)
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava no SD2 o Cliente, Loja, Numero do Envelope e o Vendedor				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//Posiciona no SL2
	nCont:=0
	DbSelectArea("SL2")
//	DbSetOrder(6)  // Filial + L2_serie + L2_DOC + L2_ITEM
	DbOrderNickName("KEXSL22")
	If DbSeek(xFilial("SL2")+SL1->L1_SERIE+SL1->L1_DOC)
		While !Eof() .AND. SL2->L2_FILIAL == xFilial("SL2") .AND. SL2->L2_NUM == SL1->L1_NUM
			
			nCont:=nCont + 1
			If nCont == 1
				cEnvGrPa1   := cEnvelope
				cCodGrPa1   := cCodCli
				cLojGrPa1   := cLoja
				_nVerSinal  := nGMatriz
			Else
				cEnvGrPa1   := aEnvelope[nCont-1,1]
				cCodGrPa1   := aEnvelope[nCont-1,6]
				cLojGrPa1   := aEnvelope[nCont-1,10]
				_nVerSinal  := aEnvelope[nCont-1,9]
			Endif
			
			If _nVerSInal # 0
				RecLock("SL2",.F.)
				SL2->L2_ENVELO  := cEnvGrPa1
				SL2->L2_CLIENV  := cCodGrPa1
				SL2->L2_LOJENV  := cLojGrPa1
				SL2->L2_PA2ITEM := "01"
				MsUnlock()
				SL2->(DBSKIP())
			EndIf
			
			If nCont-1 > Len(aEnvelope)
				Exit
			EndIf
			
		End
	Endif
	
	
	//Posiciona no SL2
	nCont:=0
	DbSelectArea("SD2")
//	DbSetOrder(15)		// Filial + D2_SERIE + D2_DOC + D2_ITEMPV
	DbOrderNickName("KEXSD27")
	If DbSeek(xFilial("SD2")+SL1->L1_SERIE+SL1->L1_DOC)
		
		While !Eof() .AND. SD2->D2_FILIAL == xFilial("SD2") .AND. SD2->D2_SERIE == SL1->L1_SERIE .AND. ;
			SD2->D2_DOC == SL1->L1_DOC
			
			// As seguintes variaveis vem do kexa020a e tem os seguintes objetivos
			// lGMatriz         // Define se os itens gerados pela matriz serao gravados.
			// nGMatriz         // Valor do Sinal utilizado quando teclou F12
			// aEnvelope        // Envelopes gerados atraves de F11 do Kexa020a.
			// Estou levando em consideracao que o Primeiro item gravado foi o da tela F12
			// e os itens seguinte correspondem ao da Matriz e a ordem de gravacao e a
			// mesma ordem da matriz.
			// nCont -1 => Devido o 1 elemento gravado nao pertencer a matriz.
			
			nCont:=nCont + 1
			If nCont == 1
				cEnvGrPa1   := cEnvelope
				cCodGrPa1   := cCodCli
				cLojGrPa1   := cLoja
				_cVnd       := cVend
				_nVerSinal   := nGMatriz
			Else
				cEnvGrPa1   := aEnvelope[nCont-1,1]
				cCodGrPa1   := aEnvelope[nCont-1,6]
				cLojGrPa1   := aEnvelope[nCont-1,10]
				_cVnd       := aEnvelope[nCont-1,5]
				_nVerSinal   := aEnvelope[nCont-1,9]
			Endif               
			
			If _nVerSInal # 0
				RecLock("SD2",.F.)
				SD2->D2_ENVELO := cEnvGrPa1
				SD2->D2_CLIENV := cCodGrPa1
				SD2->D2_LOJENV := cLojGrPa1
				SD2->D2_VEND1  := _cVnd
				SD2->D2_VEND2  := _cVnd
				SD2->D2_COMIS1 := 0
				SD2->D2_COMIS2 := 0
				MsUnlock()
				SD2->(DBSKIP())
			EndIf
			
			If nCont-1 > Len(aEnvelope)
				Exit
			EndIf
			
		End
		
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Programa Responsavel pela Troco na Venda Rapida              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IIf(cPaisloc # "BRA",KEXA710(),)
	
Endif




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ TrataNcc   ³       ³       Almeida         ³ Data ³ 01/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descricao ³ Emissao de Comprovante de Credito do Cliente                 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak                                                        ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TrataNcc()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³         Parametros utilizados para emissao do Cupom N Fiscal.      ³
//³                                                                    ³
//³[1]  nSinal -> Valor do Cupom                                       ³
//³[2]  aReceb -> Forma de Pagamento (Matriz com as formas de pagamento³
//³            [1,1]  ""                                               ³
//³            [1,2]  valor                                            ³
//³            [1,3]  Formas de Pagamento "CH,GetMv("MV_SIMB1")"       ³
//³                                                                    ³
//³[3]  Terceiro Pagamento -> 1 Concomitancia   KEXA580                ³
//³                           2 Sinal           KEXA550                ³
//³                           3 Autenticacao    KEXA020                ³
//³                           4 Vale            KEXFA30                ³
//³[4]  Autenticacao      ->  "" nao Utiliza  ou o Conteudo da Autent. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Gera uma forma de Pagamento apenas para fechar o Cupom Nao fiscal.
// AADD(aReceb,{"",nValorAcols,GetMv("MV_SIMB1")})

// #define STR0008 "Aguarde a impressao do Cupom Nao Fiscal..."
If	Alltrim(FunName()) $("LOJA010")	//	Venda Balcao
	LjMsgRun(OemToAnsi(STR0008),,{ || lRet := KEXF970(nNccUsada-nTotVen,{},"2","",STR0009,SA1->A1_COD+" - "+SA1->A1_NREDUZ)})
ElseIf	Alltrim(FunName()) $("LOJA220")	//	Venda Rapida
	LjMsgRun(OemToAnsi(STR0008),,{ || lRet := KEXF970(nNccUsada-nTotVen,{},"2","",STR0009,SA1->A1_COD+" - "+SA1->A1_NREDUZ)})
Endif

Return(Nil)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CorriGrav  ³     ³      almeida          ³ Data ³ 01/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Correcao de Erros de Gravacao do Padrao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Kodak                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³21.07.05³081084³Gravava  erradamente o valor Total do Cre-³±±
±±³            ³        ³      ³to que o cliente possui em L1_CREDITO mes-³±±
±±³            ³        ³      ³mo quando o valor total da venda era menor³±±
±±³            ³        ³      ³do que o valor total do credito.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CorriGrav()

Local _nL, _nDel := 0
Local xK , xC , i
Local nE , nP , nx, nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existem itens que foram marcados para delecao para remontar a³
//³numeracao dos brindes, no caso de cancelar a venda e utilizar a Venda    ³
//³Balcao.																    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ              
For _nL := 1 To Len(aItensPA2)
	//Verifica se o item esta marcado para delecao
	If Upper(Alltrim(aItensPA2[_nL,8])) == "S"
		_nDel := _nDel + 1
	EndIf
	//Se tiver excluido algum item altera o numeracao dos brindes
	If _nDel # 0 .AND. !Empty(aItensPA2[_nL,10])
		aItensPA2[_nL,10] := SubStr(aItensPA2[_nL,10],1,15)+StrZero(Val(Right(aItensPA2[_nL,10],3))-_nDel,3)
	EndIf
		
Next _nL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica e remonta aItensGeral dos envelopes excluidos quando vier da 	 ³
//³Venda Rapida																		       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Verifica os itens excluidos da venda rapida e remonta a matriz aItensPA2
For xK := Len(aItensPA2) To 1 STEP -1
	If Upper(Alltrim(aItensPA2[xK,8])) == "S"
		ADel(aItensPA2,xK)		// Deleta o Envelope Cancelado do Array
		nExcl := nExcl + 1
	Endif
Next xK
If nExcl > 0
	Asize(aItensPA2,(Len(aItensPA2)-nExcl)) 	//Remonta o tamanho da Matriz
Endif
//Remonta a numeracao do Item conforme funcao SOMAIT() usada no padrao MATXFUNB.PRX
For xC := 1 To Len(aItensPA2)
	cItem := SomaIt(cItem)
	aItensPA2[xC][7] := cItem
Next xC
ResT()  // Restaura a Integridade dos dados de Entrada


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a utilizacao do Sinal, igualando o tratamento da NCC com a Venda Balcao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	nNccUsada+_nValFid # 0 

	//	Houve utilizacao de NCC
	// Todas as Ncc Utilizadas terao o campo E1_ENVELO limpo para poder ser
	// utilizado por outro item.
	RecLock("SL1",.F.)
    //	BOPS 75633 - quando utiliza NCC, nao aparece no Mapa de Vendas a diferenca entre o credito e o valor da venda
    //  quando a forma de pagamento for diferente das padroes(dinheiro, cheque, cartao etc.)           
    
    // Abate do L1_OUTROS os creditos de NCC. Para compatibilizacao com a venda balcao.             
    // No L1_OUTROS alem dos creditos de NCC esta somado tb os pagamentos diferentes das formas padrao
    // por isso foi tomado o cuidado de abater apenas os creditos de NCC, preservando o restante do valor.
    If Alltrim(FunName()) $("LOJA220") .AND. nCredNCC > 0 
       If SL1->L1_OUTROS >= nCredNCC  // faco essa validacao para que o L1_OUTROS nao fique negativo
		  SL1->L1_OUTROS := SL1->L1_OUTROS - nCredNCC      
       Else
          SL1->L1_OUTROS   := 0  
       Endif 	       
 	Endif                              
 	
 	SL1->L1_ENTRADA  := _nVTotPg
 	               
 	
 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Bops 81084 - O valor do credito em ncc podera ser maior³
	//³que o valor total da venda. Logo, devera armazenar no  ³
	//³L1_credito apenas o valor total da venda               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

    If nNccUsada > SL1->L1_VLRTOT
        SL1->L1_CREDITO  :=  SL1->L1_VLRTOT + IIf(cPaisLoc=="BRA",_nValFid,0)
    Else
    	SL1->L1_CREDITO  :=	nNccUsada  + IIf(cPaisLoc=="BRA",_nValFid,0)
 	Endif
 	
 	
	MsUnlock()
  

	If nNccUsada # 0

		DbSelectArea("SE1")
		For i := 1 to Len(aNccItens)
			If aNccItens[i][1]
				SE1->(DbGoto(aNccItens[i][5]))
				RecLock("SE1",.F.)
				SE1->E1_ENVELO:=SPACE(10)
				MsUnlock()
			Endif
		Next i
		
	Endif


	If _nValFid # 0 
	   
	   If Alltrim(FunName()) $("LOJA220") // Venda Balcao grava correto Venda Rapida estava gravando Errada.
			DbSelectArea("SL1")
			RecLock("SL1",.F.)
     		SL1->L1_VLRTOT := SL1->L1_VLRTOT - _nValFid
     	 	SL1->L1_VLRLIQ := SL1->L1_VLRLIQ - _nValFid
     	 	SL1->L1_VALBRUT:= SL1->L1_VALBRUT - _nValFid
      	    SL1->L1_VALMERC:= SL1->L1_VALMERC - _nValFid
			MsUnlock()
      Endif
      
	Endif

Endif






If Alltrim(FunName()) $("LOJA220")		//Venda Rapida

	DbSelectArea("SL1")
	RecLock("SL1",.F.)
	SL1->L1_CONDPG   := SE4->E4_CODIGO
   SL1->L1_FORMPG   := SE4->E4_FORMA 
 	MsUnlock()     

	aNewItens := {}
	For nE := 1 to Len(aItensGeral)
		For nP := 1 to Len(aItensPA2)
			If !Empty(aItensPA2[nP,1])
				If Substr(aItensGeral[nE],2,10)+Substr(aItensGeral[nE],15,8) == aItensPA2[nP,1]+aItensPA2[nP,2]+aItensPA2[nP,3]
					lDelItens := .F.
				EndIf
			EndIf
		Next nP
		If !lDelItens		//Se encontrou no aItensPA2 grava no aNewItens
			lDelItens := .T.
			cVal := aItensGeral[nE]
			AADD(aNewItens,cVal)
		EndIf
	Next nE
	
	aItensGeral := aClone(aNewItens)
	aNewItens   := {}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava o numero da Nota no SL2 quando vier da Venda Rapida			       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to Len(aItensPA2)
		DbSelectArea("SL2")
		DbSetOrder(1)	// Filial + Num. Orcamento + Item + Produto
		If DbSeek(xFilial("SL2")+SL1->L1_NUM+aItensPA2[nX,7])		
			RecLock("SL2",.F.)		
			If !Empty(aItensPA2[nX,1])
				SL2->L2_ENVELO  := aItensPA2[nX,1]
				SL2->L2_CLIENV  := aItensPA2[nX,2]
				SL2->L2_LOJENV  := aItensPA2[nX,3]
				SL2->L2_PA2ITEM := aItensPA2[nX,6]
			EndIf
			//Grava o brinde no L2_BRINDE		
			If !Empty(aItensPA2[nX,10])		
				SL2->L2_BRINDE  := aItensPA2[nX,10]+"S"
			EndIf	
			MsUnlock()			
		EndIf
	Next nX

EndIf


Return(nil)





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ ResT       ³       ³      Almeida          ³ Data ³ 01/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descricao ³ Restaura as Areas                                            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak                                                        ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ResT()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a Integridade dos dados de Entrada                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaSL1)
RestArea(aAreaSL2)
RestArea(aAreaPA2)
RestArea(aAreaSE1)
RestArea(aAreaSE4)
RestArea(aAreaSF1)
RestArea(aAreaSF2)
RestArea(aAreaSF4)
RestArea(aAreaSD1)
RestArea(aAreaSD2)
RestArea(aAreaSA3)
RestArea(aArea)
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ TrocoNCC   ³ Autor ³   Almeida             ³ Data ³ 01/08/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ O Cliente pode optar por Ncc ou Dinheiro                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak                                                        ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TrocoNcc()

Local oDlg1
Local cSimbMoeda  := ALLTRIM(GetMv("MV_SIMB1"))
Local oFntFecha5,oFntFecha2
Local oCheckTr
Local _lCheckTr   := .F.
Local lRetTela    := .F.
Local lRetTroco   := .T.
Local _lTrocaSAL  := cPaisLoc == "SAL" .AND. AllTrim(FunName()) == "LOJA021" .AND. lTroca
Local _nSinal   := nNccGerada + nTotVen
Local _nTroco   := nNccGerada
Local _nMoeda   := IIf(Type("nMoedaCor")#"U",nMoedaCor,1)                   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Fontes para esta janela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFntFecha2 NAME "TIMES NEW ROMAN" SIZE 11.5,22 BOLD
DEFINE FONT oFntFecha5 NAME "TIMES NEW ROMAN" SIZE 6,15 BOLD


If (SA1->A1_COD == _cCliPad .AND. SA1->A1_LOJA == _cLojaPad .AND. cPaisloc == "BRA") .OR.;
   (_lTrocaSal)
	_lCheckTr := .T.
Endif


DEFINE MSDIALOG oDlg1 FROM 39,85 TO 310,390 TITLE OemToAnsi(STR0021) PIXEL OF oMainWnd 	//	"Troco"

@ 010,7  	SAY OemToAnsi(STR0022)										SIZE 88, 10 OF oDlg1 PIXEL ;  //"Valor da Venda "                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
FONT oFntFecha5
@ 010,77 	SAY Transform(nTotVen,PesqPict("SL1","L1_VLRTOT",15,_nMoeda))	SIZE 68, 10 OF oDlg1 PIXEL ;
FONT oFntFecha5
@ 020,7  	SAY IIf(_lTrocaSAL,OemToAnsi(STR0028),OemToAnsi(STR0023))	SIZE 88, 10 OF oDlg1 PIXEL ;  //"Credito do Cliente"###"Valor do Sinal "
FONT oFntFecha5
@ 020,77  	SAY Transform(_nSinal,PesqPict("SL1","L1_VLRTOT",15,_nMoeda))  SIZE 68, 10 OF oDlg1 PIXEL ;
FONT oFntFecha5
@ 030,7  	SAY OemToAnsi(STR0021) + cSimbMoeda		  				SIZE 88, 10 OF oDlg1 PIXEL ;  //"Troco "                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         
FONT oFntFecha5
@ 030,52 	SAY Transform(_nTroco,PesqPict("SL1","L1_VLRTOT",15,_nMoeda))  SIZE 68, 10 OF oDlg1 PIXEL ;
COLOR CLR_HRED FONT oFntFecha2

//	"Qual Tipo de Operacao sera Efetuada para o Troco?"
@ 048,7  	SAY IIf(_lTrocaSAL,"",OemToAnsi(STR0024))			SIZE 168, 10 	OF oDlg1 PIXEL

@ 63,37 		TO  101, 122   LABEL OemtoAnsi(STR0021)   	OF oDlg1 PIXEL

If _lCheckTr     // Troco somente em dinheiro
	@ 70, 45  RADIO oCheckTr VAR _nCheckTr ITEMS OemtoAnsi(STR0026);
	SIZE 65,10 OF oDlg1 PIXEL
Else
	@ 70, 45  RADIO oCheckTr VAR _nCheckTr ITEMS OemtoAnsi(STR0025),;
	OemtoAnsi(STR0026)	SIZE 65,10 OF oDlg1 PIXEL
Endif

DEFINE SBUTTON FROM 110,117  TYPE 1 	ENABLE OF oDlg1	ACTION ((lRetTroco := .T., lRetTela := .T.), oDlg1:End())

//	  DEFINE SBUTTON FROM 110,117 TYPE 2 	ENABLE OF oDlg1	ACTION ((lRetTroco := .F., lRetTela := .T.), oDlg1:End())

ACTIVATE MSDIALOG oDlg1 CENTERED Valid lRetTela

If _lCheckTr
	_nCheckTr := 2  // Forca Troco somente em dinheiro
Endif

If _nCheckTr	==	1	//	Troco em Ncc
	_nTroco   := 0
	_nUsaNCC  := 1
Endif

Return(_nCheckTr)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ KAtuAcols  ³AP710  ³ Danilo Calil          ³ Data ³ 04/05/04 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descricao ³ Atualiza o aCols com o vendedor informado no cVendLoja,      ³ ±±
±±³          ³ informado na Venda Balcao.                                   ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Ap7 Photo                                                    ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KAtuAcols(cVendLoja)

Local nPosProd  	:= AScan( aHeader, { |x| UPPER (Alltrim (x[2]) ) == "L2_PRODUTO" } )		// Posicao do produto
Local nPosVend  	:= AScan( aHeader, { |x| UPPER (Alltrim (x[2]) ) == "L2_VEND" } )       	// Posicao do vendedor
Local nPosEnvelo  	:= Ascan( aHeader, { |x| UPPER (Alltrim (x[2]) ) == "L2_ENVELO"})			// Posicao do envelope
Local nX			:= 0																		// Contador de For

If Len(aCols) > 0
	
	For nX := 1 To Len(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Desconside envelopes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aCols[nX][nPosEnvelo])
			aCols[nX][nPosVend] := cVendLoja
		EndIf    
	Next nX

	oGet:oBrowse:Refresh()

EndIf

Return .T.
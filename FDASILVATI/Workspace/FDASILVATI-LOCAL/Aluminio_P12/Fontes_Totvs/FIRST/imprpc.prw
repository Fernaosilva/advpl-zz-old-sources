#INCLUDE "IMPRPC.ch"
#INCLUDE "PROTHEUS.CH"

User Function IMPRPC(cAlias, nReg)

Local cTitulo := OemToAnsi(STR0001) //"Emissao dos pedidos de compras"
Local cPerg   := "IMPRPC"
Local Tamanho := "M"
Local lAuto   := (nReg != Nil)
Local aPerg   := {}

Alert("Voce esta utilizando o programa customizado de Impressão de PC")

Aadd(aPerg,{"IMPRPC","01","Do Pedido          ?","¨De Pedido         ?","From Order         ?","mv_ch1","C",6,0,0,"G"," ","mv_par01"," "," "," ","000001"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"IMPRPC","02","At‚ o Pedido       ?","¨A  Pedido         ?","To Order           ?","mv_ch2","C",6,0,0,"G"," ","mv_par02"," "," "," ","999999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"IMPRPC","03","A partir da Data   ?","¨De Fecha          ?","From Date          ?","mv_ch3","D",8,0,0,"G"," ","mv_par03"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"IMPRPC","04","At‚ a Data         ?","¨A  Fecha          ?","To Date            ?","mv_ch4","D",0,0,0,"G"," ","mv_par04"," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"IMPRPC","05","Numero de Vias     ?","¨Numero de Copias  ?","Number of Copies   ?","mv_ch5","N",2,0,0,"G"," ","mv_par05"," "," "," "," 1"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"IMPRPC","06","Imprime Pedidos    ?","¨Imprime Pedidos   ?","Print Orders       ?","mv_ch6","N",1,0,4,"C"," ","mv_par06","Pendentes","Pendiente","Pending"," "," ","Atend. Parcial","Atend. Parcial","Attend. Partial"," "," ","Atendido","Atendido","Attended"," "," ","Todos","Todos","All"," "," "," "," "," "," "," "})
If cPaisLoc != "BRA"
   Aadd(aPerg,{"IMPRPC","07","Qual moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_ch7","N",1,0,1,"C"," ","mv_par07","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
   Aadd(aPerg,{"IMPRPC","08","Outras moedas      ?","Otras monedas      ?","Other currencies   ?","mv_ch8","N",1,0,1,"C"," ","mv_par08","Converter","Convertir","Convert"," "," ","Nao Imprimir","No Imprimir","Do Not Print"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
EndIf
CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01               Do Pedido                             ³
//³ mv_par02               Ate o Pedido                          ³
//³ mv_par03               A partir da data de emissao           ³
//³ mv_par04               Ate a data de emissao                 ³
//³ mv_par05               Numero de vias                        ³
//³ mv_par06               Pedidos? (Pendente/Parcial/Atendido)  ³
//³ mv_par07               Qual moeda                            ³
//³ mv_par08               Outras moedas                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("IMPRPC",.F.)

If lAuto
	mv_par01 := (cAlias)->C7_NUMPED             //Do Pedido
	mv_par02 := (cAlias)->C7_NUMPED             //Ate o Pedido
	mv_par03 := (cAlias)->C7_EMISSAO            //A partir da data de emissao
	mv_par04 := (cAlias)->C7_EMISSAO            //Ate a data de emissao
	mv_par05 := 1							            //Numero de vias
	mv_par06 := 4											//Pedidos? (Pendente/Parcial/Atendido)
	If cPaisLoc != "BRA"
		mv_par07 := (cAlias)->C7_MOEDA	            //Qual moeda
		mv_par08 := 1              						//Outras moedas
	EndIf	
EndIf

wnRel:= SetPrint("IMPRPC",cTitulo,If(lAuto,Nil,cPerg),Tamanho,.F.,.T.)

SetDefault()

RptStatus({|lEnd| IMPRPC(@lEnd,cTitulo,wnRel,Tamanho)},cTitulo)

EndPrint()

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ IMPRPC   ³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ IMPRPC(ExpL1,ExpC1,ExpC2,ExpC3)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±³          ³ ExpC1 - Titulo do Relatorio                                ³±±
±±³          ³ ExpC2 - Nome do Relatorio                                  ³±±
±±³          ³ ExpC3 - Tamanho do Relatorio (P/M/G)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function IMPRPC(lEnd,cTitulo,wnRel,Tamanho)

Local nMoeda	:= 1
Local nCw 		:= 0
Local oSetPrint:= GetObjPrinter()


Private nTotal := 0
Private nLin   := 80
Private nLimite:= 130
Private nOrdem := 1

DbSelectArea("SC7")
DbSetOrder(1)
SC7->(DbSeek(mv_par01,.t.))

SetRegua(RecCount())

oSetPrint:SendPrtInfo()

While SC7->(!Eof()) .And. SC7->C7_NUMPED >= mv_par01 .And. SC7->C7_NUMPED <= mv_par02
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra Data de Emissao             			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (SC7->C7_EMISSAO < mv_par03) .Or. (SC7->C7_EMISSAO > mv_par04)
		SC7->(DbSkip())
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra Status do Pedido de Compra					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SC7->C7_STATUS <> AllTrim(Str(mv_par06)) .And. mv_par06 <> 4
		SC7->(DbSkip())
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra pela moeda                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc != "BRA"
       nMoeda := Max(Val(SC7->C7_MOEDA),1)
       If mv_par08 == 2
          If nMoeda != mv_par07
             SC7->(dbSkip())
             Loop
          EndIf
       EndIf       
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime o numero de vias informadas					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCw := 1 To mv_par05

		ImpCabec( nCw )
		nTotal   := 0
		
		If SC8->(DbSeek(SC7->C7_NUMPED))
			While SC8->(!Eof()) .And. SC8->C8_NUMPED == SC7->C7_NUMPED
	
				If lEnd
					nLin++
					@PROW()+1,001 PSAY OemToAnsi(STR0002) //"CANCELADO PELO OPERADOR"
					Exit
				Endif
				
				IncRegua()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se havera salto de formulario                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nLin > 56
					nOrdem++
					ImpRodape()			// Imprime rodape do formulario e salta para a proxima folha
                                        ImpCabec( nCw )
				Endif
				
				nLin++
				@ nLin,001 PSAY "|"
				@ nLin,002 PSAY SC8->C8_ITEM Picture PesqPict("SC8","C8_ITEM")
				@ nLin,005 PSAY "|"
				@ nLin,006 PSAY SC8->C8_CODPROD Picture PesqPict("SC8","C8_CODPROD")
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Imprime Descricao do Produto                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ImpProd()
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Inicializacao da Observacao do Pedido.                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SC8->C8_ITEM < "05"
					cVar:= "cObs" + SC8->C8_ITEM
					Eval(MemVarBlock(cVar),SC8->C8_OBS)
				Endif
				SC8->(DbSkip())
			EndDo
      EndIf
      
		If nLin > 38
			nOrdem++
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime rodape do formulario e salta para a proxima folha³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ImpRodape()
                        ImpCabec( nCw )
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os dados complementares do PC			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FinalPed()
	Next nCw
	SC7->(DbSkip())
EndDo

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpProd  ³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Pesquisar e imprimir  dados Cadastrais do Produto.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpProd(Void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpProd()

Local nBegin  := 0
Local aDescri 
Local cDescri := Alltrim(SC8->C8_DESCRI)
Local nLinha  := MLCount(cDescri,29)

If Empty(cDescri)			//carrega descricao do produto,se vazio do pedido
	dbSelectArea("SB1")
	dbSeek(SC8->C8_CODPROD)
	cDescri := Alltrim(SB1->B1_DESCRI)
	dbSelectArea("SC8")
Endif

aDescri := QuebraTexto(cDescri, 29, Space(1))

@ nLin,021 PSAY "|"
@ nLin,022 PSAY aDescri[1]  //MemoLine(cDescri,29,1)

ImpCampos()
For nBegin := 2 To nLinha
	nLin++
	@ nLin,001 PSAY "|"
	@ nLin,005 PSAY "|"
	@ nLin,021 PSAY "|"
	@ nLin,022 PSAY aDescri[nBegin]//Memoline(cDescri,38,nBegin)
	@ nLin,051 PSAY "|"
	@ nLin,054 PSAY "|"
	@ nLin,068 PSAY "|"
	@ nLin,085 PSAY "|"
	@ nLin,103 PSAY "|"
	@ nLin,114 PSAY "|"
	@ nLin,132 PSAY "|"
Next nBegin

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpCampos³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprimir dados Complementares do Produto no Pedido.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpCampos(Void)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpCampos()

Local nMoeda   := IIf(cPaisLoc=="BRA",1,Max(Val(SC7->C7_MOEDA),1))
Local nTxMoeda := IIf(cPaisLoc=="BRA",0,IIf(SC7->C7_TXMOEDA > 0,SC7->C7_TXMOEDA,0))
Local nPrUnit  := 0
Local nPrTotal := 0

If cPaisLoc == "BRA"
   nPrUnit  := SC8->C8_PRCUNI
   nPrTotal := SC8->C8_TOTAL
   nTotal  := nTotal + SC8->C8_TOTAL
Else
   nPrUnit  := xMoeda(SC8->C8_PRCUNI,nMoeda,mv_par07,SC8->C8_DATPRF,,nTxMoeda)
   nPrTotal := xMoeda(SC8->C8_TOTAL,nMoeda,mv_par07,SC8->C8_DATPRF,,nTxMoeda)   
   nTotal   := nTotal + xMoeda(SC8->C8_TOTAL,nMoeda,mv_par07,SC8->C8_DATPRF,,nTxMoeda)    
EndIf

@ nLin,051 PSAY "|"
@ nLin,052 PSAY SC8->C8_CODUM Picture PesqPict("SC8","C8_CODUM")
@ nLin,054 PSAY "|"
@ nLin,056 PSAY SC8->C8_QUANT Picture PesqPict("SC8","C8_QUANT")
@ nLin,068 PSAY "|"
@ nLin,069 PSAY nPrUnit Picture PesqPict("SC8","C8_PRCUNI")
@ nLin,085 PSAY "|"
@ nLin,086 PSAY nPrTotal Picture PesqPict("SC8","C8_TOTAL")
@ nLin,103 PSAY "|"
@ nLin,104 PSAY SC8->C8_DATPRF Picture PesqPict("SC8","C8_DATPRF")
@ nLin,114 PSAY "|"
@ nLin,115 PSAY SC8->C8_NUMSC
@ nLin,132 PSAY "|"

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ FinalPed ³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime os dados complementares do Pedido de Compra        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FinalPed(Void)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FinalPed()
Local nk 		 := 1
Local cEnderEnt  := alltrim(CompanyInfo("M0_LE_END"))
Local cEstadoEnt := alltrim(CompanyInfo("M0_LE_EST"))
Local cCEPEnt    := CompanyInfo("M0_LE_CEP")
Local cEnderCob  := CompanyInfo("M0_LC_END")
Local cEstadoCob := CompanyInfo("M0_LC_EST")
Local cCEPCob    := CompanyInfo("M0_LC_CEP")

DbSelectArea("SE6")
DbSetOrder(1)

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,132 PSAY "|"
nLin++

While nLin < 39
	@ nLin,001 PSAY "|"
	@ nLin,005 PSAY "|"
	@ nLin,021 PSAY "|"
	@ nLin,021 + nk PSAY "*"
	nk := If(nk == 42,1,nk+1)
	@ nLin,051 PSAY "|"
	@ nLin,054 PSAY "|"
	@ nLin,068 PSAY "|"
	@ nLin,085 PSAY "|"
	@ nLin,103 PSAY "|"
	@ nLin,114 PSAY "|"
	@ nLin,132 PSAY "|"
	nLin++
EndDo

@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
If len(cEnderEnt) > 60
	@ nLin,003 PSAY OemToAnsi(STR0003) + left( cEnderEnt ,60)
	@ nLin,132 PSAY "|"
	nLin++
	@ nLin,001 PSAY "|"
	@ nLin,023 PSAY substr(cEnderEnt,61,60)
Else
	@ nLin,003 PSAY OemToAnsi(STR0003) + cEnderEnt //"Local de Entrega  : "
Endif
@ nLin,083 PSAY " - " + cEstadoEnt
@ nLin,088 PSAY " - " + OemToAnsi(STR0004) + " " + cCEPEnt	//"CEP :"
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
If len(cEnderCob) > 60
	@ nLin,003 PSAY OemToAnsi(STR0005) + left( cEnderCob ,60)
	@ nLin,132 PSAY "|"
	nLin++         
	@ nLin,001 PSAY "|"
	@ nLin,023 PSAY substr(cEnderCob ,61,60)
Else
	@ nLin,003 PSAY OemToAnsi(STR0005) + cEnderCob //"Local de Cobranca : "
Endif

@ nLin,083 PSAY " - " + cEstadoCob
@ nLin,088 PSAY " - " + OemToAnsi(STR0004) + " " + cCEPCob //"CEP :"
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,132 PSAY "|"

SE6->(DbSeek(SC7->C7_COND))
nLin++
@ nLin,001 PSAY "|"
@ nLin,003 PSAY OemToAnsi(STR0006)+SubStr(SE6->E6_COND,1,15)		//"Condicao de Pagto "
@ nLin,038 PSAY OemToAnsi(STR0007) //"|Data de Emissao|"
@ nLin,056 PSAY OemToAnsi(STR0008)	//"Total das Mercadorias : "
@ nLin,084 PSAY nTotal Picture PesqPict("SC8","C8_TOTAL")
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,003 PSAY SubStr(SE6->E6_DESCRI,1,34)
@ nLin,038 PSAY "|"
@ nLin,043 PSAY SC7->C7_EMISSAO
@ nLin,054 PSAY "|"
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",36)
@ nLin,038 PSAY "|"
@ nLin,039 PSAY Replicate("-",15)
@ nLin,054 PSAY "|"
@ nLin,055 PSAY Replicate("-",77)
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY OemToAnsi(STR0009)	//"| Observacoes"
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY OemToAnsi(STR0010) //"|   NOTA: So aceitaremos a mercadoria se na sua Nota Fiscal constar o numero do nosso Pedido de Compras."
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,132 PSAY "|"	

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpRodape³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o rodape do formulario e salta para a proxima folha³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpRodape(Void)   			         					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpRodape()

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,070 PSAY OemToAnsi(STR0011) //"Continua ..."
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,132 PSAY "|"

nLin:= 0

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpCabec ³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o Cabecalho do Pedido de Compra                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpCabec( nCw )                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nCw - Numero da via impressa                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpCabec( nCw )

Local cEndereco := AllTrim(CompanyInfo("M0_LE_END"))

DEFAULT nCW := 1

DbSelectArea("SA2")
DbSetOrder(1)

DbSelectArea("SA1")
DbSetOrder(1)

@ 001,001 PSAY "|"
@ 001,002 PSAY Replicate("-",nLimite)
@ 001,132 PSAY "|"

@ 002,001 PSAY "|" 
@ 002,003 PSAY PadR(CompanyInfo("COMPANY"),40)
@ 002,029 PSAY If(nOrdem > 1,OemToAnsi(STR0012)," ") //" - Continuacao"
@ 002,045 PSAY "|" + OemToAnsi(STR0013) //" P E D I D O  D E  C O M P R A S"
@ 002,096 PSAY "|"
@ 002,101 PSAY SC7->C7_NUMPED Picture PesqPict("SC7","C7_NUMPED")
@ 002,107 PSAY "/"+Str(nOrdem,1)
@ 002,112 PSAY Str(nCw,2)+OemToAnsi(STR0014) // "a.VIA"
@ 002,132 PSAY "|"

nLin := 3
@ nLin,001 PSAY "|"

@ nLin,003 PSAY Left(cEndereco ,41 )
@ nLin,045 PSAY "|" + Replicate("-",86)
@ nLin,132 PSAY "|"

nLin++

If len(cEndereco) > 41
	@ nLin,001 PSAY "|"	
	@ nLin,003 PSAY SubStr( cEndereco ,42,41)
	@ nLin,045 PSAY "|" 
	@ nLin,132 PSAY "|" 

	nLin++	
EndIf

If len(cEndereco) > 82

	@ nLin,001 PSAY "|"	
	@ nLin,003 PSAY SubStr( cEndereco ,83,41)
	@ nLin,045 PSAY "| " 
	
	SA1->(DbSeek(SC7->C7_PESSOA))
	@ nLin,047 PSAY Substr(SA1->A1_NOME,1,35)+" - "+SA1->A1_PESSOA+" "+OemToAnsi(STR0015)+" "+ SA1->A1_INSCR // " I.E.: "
	@ nLin,132 PSAY "|"
	
	nLin++
	@ nLin,001 PSAY "|"
	@ nLin,003 PSAY (STR0004) + " " + CompanyInfo("M0_LE_CEP") +" - "+CompanyInfo("M0_LE_EST")  //"CEP :"
	@ nLin,045 PSAY "|"

	@ nLin,047 PSAY SA1->A1_END Picture PesqPict("SA1","A1_END")
	@ nLin,099 PSAY "-  "+Trim(SA1->A1_BAIRRO)	Picture "@!"
	@ nLin,132 PSAY "|"
     
	nLin++
	@ nLin,001 PSAY "|"
	@ nLin,003 PSAY OemToAnsi(STR0016) + CompanyInfo("M0_LE_TEL")  //"TEL: "
	@ nLin,023 PSAY OemToAnsi(STR0017) + CompanyInfo("M0_LE_FAX") //"FAX: "
	@ nLin,045 PSAY "|"
	@ nLin,132 PSAY "|"
	
Else
	@ nLin,001 PSAY "|"
	@ nLin,003 PSAY (STR0004) + " " + CompanyInfo("M0_LE_CEP") +" - "+CompanyInfo("M0_LE_EST")  //"CEP :"
	@ nLin,045 PSAY "|"

	SA1->(DbSeek(SC7->C7_PESSOA))
	@ nLin,047 PSAY Substr(SA1->A1_NOME,1,35)+" - "+SA1->A1_PESSOA+" "+OemToAnsi(STR0015)+" "+ SA1->A1_INSCR // " I.E.: "
	@ nLin,132 PSAY "|"

	nLin++
	@ nLin,001 PSAY "|"
	@ nLin,003 PSAY OemToAnsi(STR0016) + CompanyInfo("M0_LE_TEL")  //"TEL: "
	@ nLin,023 PSAY OemToAnsi(STR0017) + CompanyInfo("M0_LE_FAX") //"FAX: "
	@ nLin,045 PSAY "|"

	@ nLin,047 PSAY SA1->A1_END Picture PesqPict("SA1","A1_END")
	@ nLin,099 PSAY "-  "+Trim(SA1->A1_BAIRRO)	Picture "@!"
	@ nLin,132 PSAY "|"
     
EndIf

nLin++
@ nLin,001 PSAY "|"
@ nLin,003 PSAY OemToAnsi(STR0018)               // "CNPJ: "
@ nLin,008 PSAY CompanyInfo("M0_CNPJ")
@ nLin,045 PSAY "|" 

@ nLin,047 PSAY Padr(SA1->A1_MUN,22) Picture "@!"
@ nLin,069 PSAY SA1->A1_EST Picture PesqPict("SA1","A1_EST")
@ nLin,074 PSAY OemToAnsi(STR0004) //"CEP.:"
@ nLin,080 PSAY SA1->A1_CEP Picture PesqPict("SA1","A1_CEP")
@ nLin,093 PSAY OemToAnsi(STR0018) // "CNPJ: "
@ nLin,099 PSAY SA1->A1_CGC Picture PesqPict("SA1","A1_CGC")
@ nLin,132 PSAY "|"
     
nLin++
@ nLin,001 PSAY "|"     
@ nLin,003 PSAY OemToAnsi(STR0015) // "I.E.: "
@ nLin,009 PSAY CompanyInfo("M0_IE")

@ nLin,045 PSAY "|" 
@ nLin,047 PSAY SC7->C7_CONTATO
@ nLin,089 PSAY OemToAnsi(STR0016) // "TEL: "
@ nLin,095 PSAY Substr(SA1->A1_FONE,1,15) Picture PesqPict("SA1","A1_FONE")
@ nLin,132 PSAY "|"
     
nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,132 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY OemToAnsi(STR0019) //"Itm|   Codigo       Descricao do Material         |UM|  Quant.     |Valor Unitario|  Valor Total   |Entrega   |S.C. |"
     
nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,132 PSAY "|"


//nLin:= 10

Return( .T. )


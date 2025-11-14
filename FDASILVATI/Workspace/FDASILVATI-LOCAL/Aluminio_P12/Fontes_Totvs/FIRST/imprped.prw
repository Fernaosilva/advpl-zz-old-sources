#INCLUDE "imprPed.ch"
#Include "Protheus.ch"
#INCLUDE "SDIC.CH"       
#include "smlprt.ch"
#DEFINE SEPARADOR Space(1)  

Static cDescCFOP := ""

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IMPRPED  ³ Autor ³ Paulo Carnelossi      ³ Data ³10.10.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Pedido de Venda                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PROTHEUS FIRST                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function IMPRPED(cAlias, nReg)
Local lAuto   := (nReg != Nil)  //nao excluir esta linha pois e utilizado
											// para imprimir PV a partir do mBrowse
Local aArea		:= GetArea()
Local aAreaSA1	:= SA1->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaSC5	:= SC5->(GetArea())
Local aAreaSC6	:= SC6->(GetArea())
Local nCont 	:= 0

Local aPerg := {;
{"IMPPED","01","Pedido de       ?","¿De Pedido      ?","From Order      ?","mv_ch1","C",Len(SC5->C5_NUM),0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
{"IMPPED","02","Ate o Pedido    ?","¿A  Pedido      ?","To Order        ?","mv_ch2","C",Len(SC5->C5_NUM),0,0,"G","","mv_par02","","","",Replicate("Z",Len(SC5->C5_NUM)),"","","","","","","","","","","","","","","","","","","","",""},;
{"IMPPED","03","De Emissao      ?","¨De Emision     ?","From Issue      ?","mv_ch3","D",8,0,0,"G","","mv_par03","","","","01/01/10","","","","","","","","","","","","","","","","","","","","",""},;
{"IMPPED","04","Ate Emissao     ?","¨A Emision      ?","To Issue        ?","mv_ch4","D",8,0,0,"G","","mv_par04","","","","31/12/10","","","","","","","","","","","","","","","","","","","","",""},;
{"IMPPED","05","Imprime Impostos?","¿Impr. Impuestos?","Print Taxes     ?","mv_ch5","N",1,0,1,"C","","mv_par05","Imprime","Imprime","Print","","","Nao Imprime","No Imprime","Do Not Print","","","","","","","","","","","","","","","","",""},;
{"IMPPED","06","Dados da Empresa?","Dados da Empresa?","Dados da Empresa?","mv_ch6","N",1,0,1,"C","","mv_par06","Imprime","Imprime","Print","","","Nao Imprime","No Imprime","Do Not Print","","","","","","","","","","","","","","","","",""},; 
{"IMPPED","07","Tipo de Impressão?","Tipo de Impressão?","Tipo de Impressão?","mv_ch7","N",1,0,1,"C","","mv_par07","Caracter","Caracter","Caracter","","","Gráfica","Gráfica","Gráfica","","","","","","","","","","","","","","","","",""},;
{"IMPPED","08","Imprime Auxiliar?","Imp. Complemetario?","Print Complement.?","mv_ch8","N",1,0,1,"C","","mv_par08","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","",""} ,;
{"IMPPED","09","Unidade de Medida  ?","¨Unidade de Medida ?","Unidade de Medida  ?","mv_ch9","N",1,0,1,"C"," ","mv_par09","Primeira","Primeira","Primeira"," "," ","Segunda","Segunda","Segunda"," "," ","","",""," "," ","","",""," "," "," "," "," "," "," "}}
CreateSX1(aPerg)

If Pergunte("IMPPED",.T.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao retirar este bloco pois e utilizado para imprimir PV a partir do mbrowse³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAuto
		mv_par01 := SC5->C5_NUM
		mv_par02 := SC5->C5_NUM
		mv_par03 := SC5->C5_EMISSAO
		mv_par04 := SC5->C5_EMISSAO
//		mv_par05 := 1
	EndIf
	
	If mv_par07 == 1
		//nao retirar a instrucao If(lAuto, Nil, "IMPPED") pois e utilizado Impr PV mBrowse
		SetPrint("IMPPED",STR0001,If(lAuto, Nil, "IMPPED"),080,.F.,.T.) //"Impressao da Nota Fiscal"
		
		SetDefault()
		
		RptStatus({|lEnd| PEDIMPRES(@lEnd)},STR0001) //"Impressao da Nota Fiscal"
		
		EndPrint()
	Else
		SM4C090(mv_par01,mv_par02,mv_par03,mv_par04,mv_par05,mv_par06,lAuto,mv_par08)
	EndIf
	
EndIf

RestArea(aAreaSC5)
RestArea(aAreaSC6)
RestArea(aAreaSA1)
RestArea(aAreaSB1)
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PEDIMPRES ³ Autor ³ Paulo Carnelossi     ³ Data ³10.10.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Pedido de Venda                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  PEDIMPRES(lEnd)

Local nz
Local cCodNCM		:= " "
Local aNCM			:= {}
Local aIss			:= {}
Local lContinua 	:= .T.
Local aRefNCM		:= {"A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","X","Y","Z"}
Local cAliasCab		:= "SC5"
Local cAliasIt		:= "SC6"
Local cPrefixCab	:= "C5"
Local cPrefixIt		:= "C6"
Local aInfImps  	:= {}
Local nI        	:= 0
Local nX 			:= 0
Local nCont 		:= 0
Local oSetPrint		:= GetObjPrinter()
Local nNCM          := 1
Local cCodNCM2      := ""
Local cMsg          := ""
Local aMsg          := {}
Private cArray   := {}
Private aImpsInc := {0,0}
Private aImpsDisc:= {0,0}
Private nLin

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta as configuracoes da impressora                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSetPrint:SendPrtInfo()

(cAliasCab)->(SetRegua(LastRec()))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta a ordem utilizada no processamento              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SA1->(dbSetOrder(1))
SB1->(dbSetOrder(1))
(cAliasIt)->(dbSetOrder(1))

dbSelectArea(cAliasCab)
dbSetOrder(1)
dbSeek(xFilial(cAliasCab)+mv_par01,.T.)
While !Eof() .And. lContinua .And. RetVal(cAliasCab,cPrefixCab+"_NUM") <= mv_par02 .And. RetVal(cAliasCab,cPrefixCab+"_FILIAL") == xFilial(cAliasCab)
	
	IncRegua()
	If SC5->C5_EMISSAO < mv_par03 .Or. SC5->C5_EMISSAO > mv_par04
		(cAliasCab)->( DbSkip() )
		Loop
	EndIf
	
	aNCM := {}
	aIss := {}
    aImpsInc := {0,0}
    aImpsDisc:= {0,0}	
    cDescCFOP:= ""
	SA1->(dbSeek(xFilial("SA1")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no primeiro item da Pedido de Venda        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cAliasIt)->(dbSeek(xFilial(cAliasIt)+RetVal(cAliasCab,cPrefixCab+"_NUM")))
	
	SF4->(dbSeek(xFilial("SF4")+RetVal(cAliasIt,cPrefixIt+"_TES")))
	If lEnd
		@ 00,01 PSAY STR0002 //"** CANCELADO PELO OPERADOR **"
		lContinua := .F.
		Exit
	EndIf
	
	Cabecalho(cAliasCab, cPrefixCab)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao dos itens do Pedido Venda         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAliasIt)
	dbSetOrder(1)
	dbSeek(xFilial(cAliasIt)+RetVal(cAliasCab,cPrefixCab+"_NUM"))
	
	While !Eof() .And. lContinua .And. RetVal(cAliasCab,cPrefixCab+"_NUM") == RetVal(cAliasIt,cPrefixIt+"_NUM") .And. ;
										RetVal(cAliasCab,cPrefixCab+"_FILIAL") == xFilial(cAliasIt)
		If cPaisLoc == "BRA"								
		   aAdd(aIss,RetVal(cAliasIt,cPrefixIt+"_ALIQISS"))		
		EndIf   
		If lEnd
			@ 00,01 PSAY STR0002 //"** CANCELADO PELO OPERADOR **"
			lContinua := .F.
			Exit
		Endif
		If nLin > 55
		   @ nLin+2,000 PSAY __PrtThinLine()
			@ nLin+3,003 PSAY Padl(STR0034, 77)                   // "Pedido Continua na Proxima Pagina"
  			@ nLin+4,000 PSAY __PrtThinLine()
			Cabecalho(cAliasCab, cPrefixCab)
		EndIf
		SB1->(dbSeek(xFilial("SB1")+RetVal(cAliasIt,cPrefixIt+"_CODPROD")))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o codigo da NCM para impressao              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SB1->B1_NCM)
			If (nz := aScan(aNCM,{|x|x[2]==SB1->B1_NCM})) > 0
				cCodNCM := aNCM[nz][1]
			Else
				If nNCM > 25
					If Len(cCodNCM2) == 0
						cCodNCM2 := cCodNCM2 + aRefNCM[1]
					ElseIf Len(cCodNCM2) == 1
						nPos     := aScan(aRefNCM,{|x|x == cCodNCM2 }) > 0
						cCodNCM2 := aRefNCM[nPos + 1]
					EndIf
					
					nNCM := 1
					cCodNCM := aRefNCM[nNCM]
				Else
					cCodNCM := aRefNCM[nNCM]
				EndIf
				cCodNCM := cCodNCM2 + cCodNCM
				aAdd(aNCM,{cCodNCM,SB1->B1_NCM})
				nNCM++
			EndIf
		Else
			cCodNCM	:= " "
		EndIf
		
		If mv_par08 == 1 //Imprime Auxiliar
			aDescPro := QuebraTexto(SC6->C6_DESCRI+" "+SB1->B1_DESCAUX, 19, Space(1))
		Else
			aDescPro := QuebraTexto(SC6->C6_DESCRI, 19, Space(1))		
		EndIf

		@ nLin,003  PSAY RetVal(cAliasIt,cPrefixIt+"_CODPROD") // CODIGO PRODUTO
		@ nLin,019  PSAY aDescPro[1]			// Descricao do Produto
		@ nLin,039 - Len(cCodNCM) PSAY cCodNCM				// Codigo da NCM
		If MV_PAR09 == 2 .And. !Empty(SB1->B1_SEGUM)
			@ nLin,041  PSAY AllTrim(RetVal(cAliasIt,cPrefixIt+"_SEGUM")) //UNIDADE MEDIDA
		   	@ nLin,045  PSAY RetVal(cAliasIt,cPrefixIt+"_UNSVEN") Picture "@E 99,999.99" // Quantidade
		
			If SB1->B1_TIPCONV == "M"	                              
				@ nLin,054  PSAY RetVal(cAliasIt,cPrefixIt+"_PRCUNI")/SB1->B1_CONV Picture "@E 999,999.9999" // Preco Unitario
			Else
				@ nLin,054  PSAY RetVal(cAliasIt,cPrefixIt+"_PRCUNI")*SB1->B1_CONV Picture "@E 999,999.9999" // Preco Unitario
			EndIf                  
			
		Else
			@ nLin,041  PSAY RetVal(cAliasIt,cPrefixIt+"_CODUM") //UNIDADE MEDIDA
			@ nLin,045  PSAY RetVal(cAliasIt,cPrefixIt+"_QUANT") Picture "@E 99,999.99" // Quantidade
			@ nLin,054  PSAY RetVal(cAliasIt,cPrefixIt+"_PRCUNI") Picture "@E 999,999.9999" // Preco Unitario
				
		EndIf

		@ nLin,067  PSAY RetVal(cAliasIt,cPrefixIt+"_TOTAL") Picture "@E 99,999,999.99" // Total da mercadoria

		If Len(aDescPro) > 1
			nLin++
			@ nLin,019  PSAY aDescPro[2]
		EndIf	
		
		If cPaisLoc == "BRA"
		   If mv_par05 == 1
		      nLin += If(Len(aDescPro) > 1 , 0, 1)
				@ nLin,052  PSAY RetVal(cAliasIt,cPrefixIt+"_IPI") Picture "99"  // Aliq. IPI
				@ nLin,064  PSAY RetVal(cAliasIt,cPrefixIt+"_PICM") Picture "99" // Aliq.ICMS
				@ nLin,068  PSAY RetVal(cAliasIt,cPrefixIt+"_VALIPI") Picture "@E 9,999,999.99" // Valor do IPI
			EndIf	
			
			nLin++
			
			For nX := 3 TO Len(aDescPro)
				@ nLin,019  PSAY aDescPro[nX]
				nLin++
				If mv_par08 == 1 //Imprime Auxiliar
					If nLin > 55
						@ nLin+2,000 PSAY __PrtThinLine()
						@ nLin+3,003 PSAY Padl(STR0034, 77)                   // "Pedido Continua na Proxima Pagina"
				  		@ nLin+4,000 PSAY __PrtThinLine()
						Cabecalho(cAliasCab, cPrefixCab)
					EndIf	
				EndIf
			Next	
		Else 
			aInfImps := TesImpInf(&(cPrefixIt+"_TES"))
			For nI := 1 To Len(aInfImps)
				cArray   := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
				&(cArray)[01] += RetVal(cAliasIt,cPrefixIt+"_BASIMP"+aInfImps[nI][5])
				&(cArray)[02] += RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5])
				If RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5]) > 0
					nLin++	
					@ nLin,019  PSAY aInfImps[nI][1]
					If(aInfImps[nI][2]=="1")
						@ nLin,047  PSAY RetVal(cAliasIt,cPrefixIt+"_ALQIMP"+aInfImps[nI][5]) Picture PesqPict("SD1","D1_ALQIMP1")  // Aliq. Imposto Discriminado
						@ nLin,065  PSAY RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5]) Picture "@E 9,999,999.99" // Valor do Imposto Discriminado
					Else
						@ nLin,052  PSAY RetVal(cAliasIt,cPrefixIt+"_ALQIMP"+aInfImps[nI][5]) Picture PesqPict("SD1","D1_ALQIMP1") // Aliq.Imposto Incluido
					EndIf
				EndIf
			Next nI
			nLin := nLin + 2			
		EndIf
		dbSelectArea(cAliasIt)
		dbSkip()
	End
	If nLin > 34
		@ nLin+2,000 PSAY __PrtThinLine()
		@ nLin+3,003 PSAY Padl(STR0034, 77)                   // "Pedido Continua na Proxima Pagina"
  		@ nLin+4,000 PSAY __PrtThinLine()
		Cabecalho(cAliasCab, cPrefixCab)
	EndIf		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime a mensagem na Nota Fiscal ( Saida )          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	Empty(aIss) .or.	cPaisLoc <> "BRA"
		@ 34,003 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),1,150))
		@ 35,003 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),151,150))
		@ 36,003 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),301,150))
	EndIf

	If !Empty(aIss) 
		cMsg := RetVal(cAliasCab,cPrefixCab+"_MENNOTA")

		If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD1"))
			cMsg += " " + Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD1"))
		EndIf
		
		If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD2"))
			cMsg += " " + Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD2"))
		EndIf
		
		If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD3"))
			cMsg += " " + Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD3"))
		EndIf

		If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD4"))
			cMsg += " " + Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD4"))
		EndIf
		
		If !Empty(RetVal(cAliasCab,cPrefixCab+"_MENPAD5"))
			cMsg += " " + Formula(RetVal(cAliasCab,cPrefixCab+"_MENPAD5"))
		EndIf
		
		aMsg := QuebraTexto(cMsg, 75, Space(1))
		
		If nLin < 43 - Len(aMsg)
			nLin := 43 - Len(aMsg)
		EndIf
		
		For nI := 1 to Len(aMsg)
			@ nLin,003 PSAY UPPER(aMsg[nI])			
			
			nLin++
			If nLin > 43
				@ nLin+2,000 PSAY __PrtThinLine()
				@ nLin+3,003 PSAY Padl(STR0034, 77)                   // "Pedido Continua na Proxima Pagina"
		  		@ nLin+4,000 PSAY __PrtThinLine()
				Cabecalho(cAliasCab, cPrefixCab)
			EndIf
		Next nI

		@ 44,003 PSAY Padl(STR0025+Transform(RetVal(cAliasCab,cPrefixCab+"_VALBRUT"),"@E@Z 999,999,999.99"),77)   // Valor do Servico
	EndIf

	If cPaisLoc == "BRA" .And. mv_par05 == 1
		@ 47,003  PSAY STR0026+Transform(RetVal(cAliasCab,cPrefixCab+"_BASEICM"), "@E@Z 999,999,999.99")  //  "Base ICMS: "
		@ 47,047  PSAY STR0027+Transform(RetVal(cAliasCab,cPrefixCab+"_VALICM"), "@E@Z 999,999,999.99")  //  "Valor ICMS: "
		@ 48,003  PSAY STR0028+Transform(RetVal(cAliasCab,cPrefixCab+"_BRICMS"), "@E@Z 999,999,999.99")  // "Base ICMS Retido: "
		@ 48,047  PSAY STR0029+Transform(RetVal(cAliasCab,cPrefixCab+"_ICMSRET"),"@E@Z 999,999,999.99")  //  "Valor ICMS Retido: "
	EndIf
	@ 49,003 PSAY STR0030 + Transform(RetVal(cAliasCab,cPrefixCab+"_VALMERC"), "@E@Z 999,999,999.99")  //  "Valor Mercadorias: "
	@ 49,047 PSAY STR0040 + Transform(RetVal(cAliasCab,cPrefixCab+"_VALDESC"), "@E@Z 999,999,999.99")  //  "Valor Descto. : "
	
	@ 50,003 PSAY STR0031 + Transform(RetVal(cAliasCab,cPrefixCab+"_FRETE"), "@E@Z 999,999,999.99")  //  "Valor Frete: "
	@ 50,047 PSAY STR0043 + Transform(RetVal(cAliasCab,cPrefixCab+"_DESPESA"), "@E@Z 999,999,999.99")  //  "Valor Descto. : "

	If cPaisLoc == "BRA"
		If mv_par05 == 1
			@ 51,003  PSAY STR0032+Transform(RetVal(cAliasCab,cPrefixCab+"_VALIPI"), "@E@Z 999,999,999.99")  //  "Valor IPI: "
		EndIf	
	   @ 52,003  PSAY Padl(STR0025+Transform(RetVal(cAliasCab,cPrefixCab+"_VALBRUT"), "@E@Z 999,999,999.99"),77)  //  "Valor Total: "		
	Else 
		@ 51,003  PSAY STR0039+Transform(aImpsDisc[2],"@E@Z 999,999,999.99")  // Total Imp. Discr.:
		@ 52,003  PSAY STR0038+Transform(aImpsInc[2],"@E@Z 999,999,999.99")   // Valor Imp. Incl.:		
	   @ 53,003  PSAY Padl(STR0025+Transform(RetVal(cAliasCab,cPrefixCab+"_VALBRUT"), "@E@Z 999,999,999.99"),77)  //  "Valor Total: "				
	EndIf
	nLin := 55	
	If !Empty(aNCM)
		If Len(aNCM) > 3
			@ nLin+2,000 PSAY __PrtThinLine()
			@ nLin+3,003 PSAY Padl(STR0034, 77)                   // "Pedido Continua na Proxima Pagina"
			@ nLin+4,000 PSAY __PrtThinLine()
			nLin := CabNCM(cAliasCab, cPrefixCab)
		Else
			@ nLin,003 PSAY STR0033 //"Classificacao Fiscal"
			nLin++         
		EndIf
		For nCont := 1 to Len(aNCM) Step 3
			nCol := 7 - Len( aNCM[nCont][1] )
			@ nLin, nCol   PSAY aNCM[nCont][1] + "-"
			@ nLin, nCol+05 + Len( aNCM[nCont][1] ) PSAY Transform(aNCM[nCont][2],"@R 9999.99.99")
		   
			If nCont+1 <= Len(aNCM)
				nCol := 7 - Len( aNCM[nCont+1][1] )
			   nCol+=5
			   @ nLin, nCol   PSAY aNCM[nCont+1][1] + "-"
			   @ nLin, nCol+05 + Len( aNCM[nCont+1][1] ) PSAY Transform(aNCM[nCont+1][2],"@R 9999.99.99")
			EndIf
			
			If nCont+2 <= Len(aNCM)
				nCol := 7 - Len( aNCM[nCont+2][1] )
			   nCol+=5
			   @ nLin, nCol   PSAY aNCM[nCont+2][1] + "-"
			   @ nLin, nCol+05 + Len( aNCM[nCont+2][1] ) PSAY Transform(aNCM[nCont+2][2],"@R 9999.99.99")
			EndIf
			nLin++                  
		Next
	EndIf

   @ nLin+2,000 PSAY __PrtThinLine()
	@ nLin+3,003 PSAY Padl(Iif(RetVal(cAliasCab,cPrefixCab+"_STATUS") $ '7/8',STR0041,STR0003)+RetVal(cAliasCab,cPrefixCab+"_NUM"), 77)                   // "Pedido de Venda: "
   @ nLin+4,000 PSAY __PrtThinLine()
    
/*  
	@ nLin+5,000 PSAY "0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"+"0123456789"
   @ nLin+6,000 PSAY "0         "+"1         "+"2         "+"3         "+"4         "+"5         "+"6         "+"7         " 
*/
    
	dbSelectArea(cAliasCab)
	dbSkip()
End

Return

Static Function Cabecalho(cAliasCab, cPrefixCab)
Local cCab1, cCab2
Local cDescCNPJ  := FieldDic("A1_CGC",SD_FTITLE,"SA1")

If Empty(cDescCFOP)
	cDescCFOP:=FDescCfIt("SC6",xFilial("SC5")+RetVal(cAliasCab,cPrefixCab+"_NUM"),"SC6->C6_FILIAL+SC6->C6_NUM",81,2)
EndIf

nLin := 0
			
If mv_par06 == 1
	nLin++
	aCadFil := FWFilManut( cFilAnt )
	@ nLin, 000 PSay PadC(AllTrim(aCadFil[3][1][1]),80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim(aCadFil[3][1][3])+" "+;
								 AllTrim(aCadFil[3][1][9]),80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim(aCadFil[3][1][7])+"/"+;
								 AllTrim(aCadFil[3][1][8])+" "+;
								 AllTrim("CEP: "+aCadFil[3][1][10]),80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim("CNPJ/CPF: "+aCadFil[3][1][4])+" "+"INSC.EST.: "+aCadFil[3][1][11],80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim("TEL: "+aCadFil[3][1][5])+" "+AllTrim("FAX: "+aCadFil[3][1][12])+" "+AllTrim("EMAIL: "+POSICIONE("XX2",1,cFilAnt,"XX2_MAIL",.F.)),80)
	nlin++
EndIf

@ nLin+01, 000 PSay __PrtThinLine()
@ nLin+02, 000 PSAY Iif(RetVal(cAliasCab,cPrefixCab+"_STATUS") $ '7/8',STR0041,STR0003)+RetVal(cAliasCab,cPrefixCab+"_NUM")	//  "Pedido de Venda: "
@ nLin+02, 050 PSAY STR0004+DTOC(RetVal(cAliasCab,cPrefixCab+"_EMISSAO"))	// "Emissao: "
                                                                                                       
@ nLin+03, 000 PSAY STR0005
@ nLin+04, 000 PSAY cDescCFOP//SF4->F4_DESCRI							//  "Class. Fiscal: "
//@ nLin+04, 050 PSAY SF4->F4_CF Picture PesqPict("SF4","F4_CF")	// Codigo da Natureza de Operacao

@ nLin+06, 000 PSAY STR0006+SA1->A1_NOME	        						// "Razao Social: "
@ nLin+07, 000 PSAY STR0007+SA1->A1_END									// "Endereco: "
@ nLin+08, 000 PSAY STR0042+SA1->A1_BAIRRO						// "Bairro: "
@ nLin+09, 000 PSAY STR0008+SA1->A1_MUN                         //  "Cidade: "
@ nLin+09, 050 PSAY STR0009+Transform(SA1->A1_EST, PesqPict("SA1","A1_EST")) //  "UF: "
@ nLin+10, 000 PSAY STR0010+Transform(SA1->A1_CEP, PesqPict("SA1","A1_CEP"))  // "Cep: "
@ nLin+10, 050 PSAY STR0011+Transform(SA1->A1_FONE, PesqPict("SA1","A1_FONE")) //  "Telefone: "

@ nLin+11, 000 PSAY cDescCNPJ+": "+Transform(SA1->A1_CGC,PesqPict("SA1","A1_CGC"))//  "CNPJ"/CPF
If cPaisLoc == "BRA"
   @ nLin+11, 050 PSAY STR0013+Transform(SA1->A1_INSCR, PesqPict("SA1","A1_INSCR"))	//  "Inscr.Est.: "
EndIf
@ nLin+12,000 PSay __PrtThinLine()
nLin+=13

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao das Previsoes de Duplicatas  			     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SF4->F4_DUPLIC = "1"
	dbSelectArea("SEA")
	dbSetOrder(1)
	dbSeek(xFilial("SEA")+RetVal(cAliasCab,cPrefixCab+"_NUM"))
	@ nLin,07 PSAY STR0014 //"Duplicatas: "
	nLin++
	While !Eof() .And. SEA->EA_NUM ==	RetVal(cAliasCab,cPrefixCab+"_NUM") .And. ;
										RetVal(cAliasCab,cPrefixCab+"_FILIAL") == xFilial("SEA")
		@ nLin, 07 PSAY SEA->EA_NUM + "/" + SEA->EA_PARCELA
		@ nLin, 23 PSAY SEA->EA_VENCREA
		@ nLin, 38 PSAY SEA->EA_VALOR Picture "@E 9,999,999.99"
		nLin++
		dbSelectArea("SEA")
		dbSkip()
	End
EndIf
@ nLin,000 PSay __PrtThinLine()
nLin++
cCab1 := Padr(STR0015, LEN(SB1->B1_CODPROD))+SEPARADOR  //  "CODIGO"
cCab1 += Padr(STR0016, 17)+SEPARADOR  							// "DESCRICAO"
cCab1 += Padr(STR0017, 3)+SEPARADOR  							//  "NCM"
cCab1 += Padr(STR0018, 6)											//	 "UM"
cCab1 += Padl(STR0019, 7)											//  "QTDE"
cCab1 += Padl(STR0020, 13)											//  "PRC.UNIT."
cCab1 += Padl(STR0021, 13)											//  "PRC.TOTAL"

cCab2 := Space(LEN(SB1->B1_CODPROD)+20+3)
If cPaisLoc == "BRA"
   cCab2 += Padl(STR0022,14)+SEPARADOR								//	 "Aliq.IPI "
   cCab2 += Padl(STR0023,10)											//  "Aliq.ICMS"
   cCab2 += Padl(STR0024,14)											//  "Valor IPI"
Else
   cCab2 += Padl(STR0035,14)+SEPARADOR								    //"Aliq. Imposto"   
   cCab2 += Padl(STR0036,22)											//"Valor Imposto"   
EndIf   
@ nLin,003 PSAY cCab1
nLin++
   
If mv_par05 = 1
   @ nLin,003 PSAY cCab2
	nLin++
EndIf	

@ nLin,000 PSAY __PrtThinLine()
nLin++                                             


Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   RetVal   ³ Autor ³ Edson Maricate      ³ Data ³09.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o conteudo do campo.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RetVal(cAlias,cCampo)

Return (cAlias)->(FieldGet(FieldPos(cCampo)))


Static Function CabNCM(cAliasCab, cPrefixCab)
Local cDescCNPJ  := FieldDic("A1_CGC",SD_FTITLE,"SA1")

If Empty(cDescCFOP)
	cDescCFOP:=FDescCfIt("SC6",xFilial("SC5")+RetVal(cAliasCab,cPrefixCab+"_NUM"),"SC6->C6_FILIAL+SC6->C6_NUM",81,2)
EndIf

nLin := 0
			
If mv_par06 == 1
	nLin++
	aCadFil := FWFilManut( cFilAnt )
	@ nLin, 000 PSay PadC(AllTrim(aCadFil[3][1][1]),80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim(aCadFil[3][1][3])+" "+;
								 AllTrim(aCadFil[3][1][9]),80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim(aCadFil[3][1][7])+"/"+;
								 AllTrim(aCadFil[3][1][8])+" "+;
								 AllTrim("CEP: "+aCadFil[3][1][10]),80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim("CNPJ/CPF: "+aCadFil[3][1][4])+" "+"INSC.EST.: "+aCadFil[3][1][11],80)
	nlin++
	@ nLin, 000 PSay PadC(AllTrim("TEL: "+aCadFil[3][1][5])+" "+AllTrim("FAX: "+aCadFil[3][1][12])+" "+AllTrim("EMAIL: "+POSICIONE("XX2",1,cFilAnt,"XX2_MAIL",.F.)),80)
	nlin++
EndIf

@ nLin+01, 000 PSay __PrtThinLine()
@ nLin+02, 000 PSAY Iif(RetVal(cAliasCab,cPrefixCab+"_STATUS") $ '7/8',STR0041,STR0003)+RetVal(cAliasCab,cPrefixCab+"_NUM")	//  "Pedido de Venda: "
@ nLin+02, 050 PSAY STR0004+DTOC(RetVal(cAliasCab,cPrefixCab+"_EMISSAO"))	// "Emissao: "
                                                                                                       
@ nLin+03, 000 PSAY STR0005
@ nLin+04, 000 PSAY cDescCFOP//SF4->F4_DESCRI							//  "Class. Fiscal: "
//@ nLin+04, 050 PSAY SF4->F4_CF Picture PesqPict("SF4","F4_CF")	// Codigo da Natureza de Operacao

@ nLin+06, 000 PSAY STR0006+SA1->A1_NOME	        						// "Razao Social: "
@ nLin+07, 000 PSAY STR0007+SA1->A1_END									// "Endereco: "
@ nLin+08, 000 PSAY STR0042+SA1->A1_BAIRRO						// "Bairro: "
@ nLin+09, 000 PSAY STR0008+SA1->A1_MUN                         //  "Cidade: "
@ nLin+09, 050 PSAY STR0009+Transform(SA1->A1_EST, PesqPict("SA1","A1_EST")) //  "UF: "
@ nLin+10, 000 PSAY STR0010+Transform(SA1->A1_CEP, PesqPict("SA1","A1_CEP"))  // "Cep: "
@ nLin+10, 050 PSAY STR0011+Transform(SA1->A1_FONE, PesqPict("SA1","A1_FONE")) //  "Telefone: "

@ nLin+11, 000 PSAY cDescCNPJ+": "+Transform(SA1->A1_CGC,PesqPict("SA1","A1_CGC"))//  "CNPJ"/CPF
If cPaisLoc == "BRA"
   @ nLin+11, 050 PSAY STR0013+Transform(SA1->A1_INSCR, PesqPict("SA1","A1_INSCR"))	//  "Inscr.Est.: "
EndIf
@ nLin+12,000 PSay __PrtThinLine()
nLin+=13
@ nLin,003 PSAY STR0033 //"Classificacao Fiscal"
@ nLin+1,000 PSay __PrtThinLine()

Return (nLin+2)

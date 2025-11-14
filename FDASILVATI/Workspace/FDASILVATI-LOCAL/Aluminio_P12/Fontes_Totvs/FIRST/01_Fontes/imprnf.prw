#INCLUDE "imprnf.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IMPRNF   ³ Autor ³ Edson Maricate        ³ Rev. ³20.05.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de Notas Fiscais modelo 1A                       ³±±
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
User Function IMPRNF(cAlias, nReg ,cLayOut)
Local lAuto    := (nReg != Nil)  // nao retirar esta linha pois server para 
                                  // imprimir NF a partir do mBrowse Doc.Saida  
                                  
Local aArea		:= GetArea()
Local aAreaSA1	:= SA1->(GetArea())
Local aAreaSA2	:= SA2->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSF2	:= SF2->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())

Local aPerg := {;
{"IMPRNF","01","Documento de       ?","¨De Factura        ?","From Document      ?","mv_ch1","C",Len(SF1->F1_DOC),0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
{"IMPRNF","02","Ate o Documento    ?","¨A  Factura        ?","To Document        ?","mv_ch2","C",Len(SF1->F1_DOC),0,0,"G","","mv_par02","","","",Replicate("Z",Len(SF1->F1_DOC)),"","","","","","","","","","","","","","","","","","","","",""},;
{"IMPRNF","03","Serie              ?","¨Serie             ?","Series             ?","mv_ch3","C",Len(SF1->F1_SERIE),0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"IMPRNF","04","Tipo de NF         ?","Tipo               ?","Invoice Type       ?","mv_ch4","N",1,0,1,"C","","mv_par04","Entrada","Entrada","Inflow","","","Saida","Salida","Outflow","","","","","","","","","","","","","","","","",""} }


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ATENCAO!!!!!                                                                 ³
//³ Desvia a Chamada do programa para a impressao por Lay-Out do sistema.        ³
//³ Caso o cliente deseja utilizar o programa customizado, este desvio devera    ³
//³ ser retirado do programa e o layout devera ser customizado neste fonte ADVPL ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//--> INICIO DO DESVIO
Return SMIMPRNF(cAlias, nReg , cLayOut)
//--> FIM DO DESVIO

CreateSX1(aPerg)

Pergunte("IMPRNF",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao retirar este bloco pois serve para Imprimir NF Saida a partir do Mbrowse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAuto
	mv_par01 := SF2->F2_DOC
	mv_par02 := SF2->F2_DOC
	mv_par03 := SF2->F2_SERIE
	mv_par04 := 2 //Saida
EndIf
// nao retirar instrucao  If(lAuto, Nil, "IMPRNF")- objetiva imprimir NF no mBrowse
SetPrint("IMPRNF",STR0001,If(lAuto, Nil, "IMPRNF"),220,.F.,.T.,,.T.) //"Impressao da Nota Fiscal"



SetDefault()

RptStatus({|lEnd| NFIMPRESS(@lEnd)},STR0001) //"Impressao da Nota Fiscal"

EndPrint()


RestArea(aAreaSF1)
RestArea(aAreaSF2)
RestArea(aAreaSD1)
RestArea(aAreaSD2)
RestArea(aAreaSA1)  
RestArea(aAreaSA2)
RestArea(aAreaSB1)
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NFIMPRESS ³ Autor ³ Edson Maricate       ³ Rev. ³20.05.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao das Notas Fiscais                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PROTHEUS FIRST                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  NFIMPRESS(lEnd)

Local nz
Local cCodNCM	:= ""
Local aNCM		:= {}
Local aIss		:= {}
Local lContinua := .T.
Local aRefNCM	:= {"A","B","C","D","E","F","G"}
Local cAliasCab	:= If(mv_par04=1,"SF1","SF2")
Local cAliasIt	:= If(mv_par04=1,"SD1","SD2")
Local cPrefixCab:= If(mv_par04=1,"F1","F2")
Local cPrefixIt	:= If(mv_par04=1,"D1","D2")
Local aInfImps  := {}
Local nI        := 0
Local nCont 	:= 0
Local oSetPrint	:= GetObjPrinter()

Private cArray   := {}
Private aImpsInc := {0,0}
Private aImpsDisc:= {0,0}

(cAliasCab)->(SetRegua(LastRec()))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta as configuracoes da impressora                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSetPrint:SendPrtInfo()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta a ordem utilizada no processamento              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SA1->(dbSetOrder(1))
SB1->(dbSetOrder(1))
(cAliasIt)->(dbSetOrder(1))



dbSelectArea(cAliasCab)
dbSetOrder(1)
dbSeek(xFilial(cAliasCab) + mv_par01,.T.)
While !Eof() .And. lContinua .And. RetVal(cAliasCab,cPrefixCab+"_DOC") <= mv_par02 .And. RetVal(cAliasCab,cPrefixCab+"_FILIAL") == xFilial(cAliasCab)
	IncRegua()
	If RetVal(cAliasCab,cPrefixCab+"_SERIE")!=mv_par03
		dbSkip()
		Loop
	EndIf
	
	If cPaisLoc != "BRA"
	   If RetVal(cAliasCab,cPrefixCab+"_TIPO")!="1" //Imprimir somente NFs normais
	      dbSkip()
		  Loop	
	   EndIf	  
	EndIf
	
	aNCM := {}
	aIss := {}
    aImpsInc := {0,0}
    aImpsDisc:= {0,0}	
	SA1->(dbSeek(xFilial("SA1")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no primeiro item da Nota                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cAliasIt)->(dbSeek(xFilial(cAliasIt)+RetVal(cAliasCab,cPrefixCab+"_DOC")+RetVal(cAliasCab,cPrefixCab+"_SERIE")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")+RetVal(cAliasCab,cPrefixCab+"_TIPO")))
	SF4->(dbSeek(xFilial("SF4")+RetVal(cAliasIt,cPrefixIt+"_TES")))
	If lEnd
		@ 00,01 PSAY STR0002 //"** CANCELADO PELO OPERADOR **"
		lContinua := .F.
		Exit
	Endif
	@ 02,146 PSAY RetVal(cAliasCab,cPrefixCab+"_DOC")	// Numero da Nota Fiscal
	If mv_par04 == 1									// Entrada ou Saida
	   @ 03, 120 PSAY "X"
	Else
	   @ 03, 108 PSAY "X"
	Endif
	@ 08, 006 PSAY SF4->F4_DESCRI							// Texto da Natureza de Operacao
    @ 08, 050 PSAY SF4->F4_CF Picture PesqPict("SF4","F4_CF")	// Codigo da Natureza de Operacao
	@ 11, 006 PSAY SA1->A1_NOME	        						//Nome da Pessoa
	@ 11, 110 PSAY SA1->A1_CGC Picture PesqPict("SA1","A1_CGC")// CNPJ/CPF
	@ 11, 143 PSAY RetVal(cAliasCab,cPrefixCab+"_EMISSAO")		// Data da Emissao do Documento
	@ 13, 006 PSAY SA1->A1_END									// Endereco
	@ 13, 123 PSAY SA1->A1_CEP	Picture "@R 99999-999"
	@ 15, 006 PSAY SA1->A1_MUN 
	@ 15, 065 PSAY SA1->A1_FONE Picture PesqPict("SA1","A1_FONE")// Telefone
	@ 15, 097 PSAY SA1->A1_EST Picture PesqPict("SA1","A1_EST")// U.F.
	@ 15, 108 PSAY SA1->A1_INSCR Picture PesqPict("SA1","A1_INSCR")	// Insc. Estadual
	@ 15, 143 PSAY " "												// Reservado p/Hora da Saida
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao das Duplicatas                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par04 == 2
		dbSelectArea("SE1")
		dbSetOrder(2)
		dbSeek(xFilial("SE1")+SF2->F2_PESSOA+SF2->F2_DOC)
		nAjuste := 0
		While ( !Eof() .And. ;
			SF2->F2_PESSOA == SE1->E1_PESSOA .And.;
			SF2->F2_DOC == SE1->E1_NUM .And.;
			SF2->F2_FILIAL == xFilial("SE1") )
			If SE1->E1_TIPO == '2' .And. SE1->E1_SERIE == SF2->F2_SERIE
				@ 19, 07+ nAjuste PSAY SE1->E1_NUM + "/" + SE1->E1_PARCELA
				@ 19, 23+ nAjuste PSAY SE1->E1_VENCREA
				@ 19, 38+ nAjuste PSAY SE1->E1_VALOR Picture "@E 9,999,999.99"
				nAjuste += 50
			EndIf
			dbSelectArea("SE1")
			dbSkip()
		End
	EndIf

	nLin := 23
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao dos itens da NF                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAliasIt)
	dbSetOrder(1)
	dbSeek(xFilial(cAliasIt)+RetVal(cAliasCab,cPrefixCab+"_DOC")+RetVal(cAliasCab,cPrefixCab+"_SERIE")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")+RetVal(cAliasCab,cPrefixCab+"_TIPO"))
	While !Eof() .And. lContinua .And. RetVal(cAliasCab,cPrefixCab+"_DOC")+RetVal(cAliasCab,cPrefixCab+"_SERIE")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")+RetVal(cAliasCab,cPrefixCab+"_TIPO")==;
										RetVal(cAliasIt,cPrefixIt+"_DOC")+RetVal(cAliasIt,cPrefixIt+"_SERIE")+RetVal(cAliasIt,cPrefixIt+"_PESSOA")+RetVal(cAliasIt,cPrefixIt+"_TIPO") .And. ;
										RetVal(cAliasIt,cPrefixIt+"_FILIAL") == xFilial(cAliasIt)
		If cPaisLoc == "BRA"								
		   aAdd(aIss,RetVal(cAliasIt,cPrefixIt+"_ALIQISS"))		
		EndIf   
		If lEnd
			@ 00,01 PSAY STR0002 //"** CANCELADO PELO OPERADOR **"
			lContinua := .F.
			Exit
		Endif
		SB1->(dbSeek(xFilial("SB1")+RetVal(cAliasIt,cPrefixIt+"_CODPROD")))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o codigo da NCM para impressao              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SB1->B1_NCM)
			If (nz := aScan(aNCM,{|x|x[2]==SB1->B1_NCM})) > 0
				cCodNCM := aNCM[nz][1]
			Else
				cCodNCM := aRefNCM[Len(aNCM)+1]
				aAdd(aNCM,{cCodNCM,SB1->B1_NCM})
			EndIf
		Else
			cCodNCM	:= ""
		EndIf
		@ nLin,005  PSAY RetVal(cAliasIt,cPrefixIt+"_CODPROD") 
		@ nLin,017  PSAY Substr(SB1->B1_DESCRI,1,42)	// Descricao do Produto
		@ nLin,060  PSAY cCodNCM				// Codigo da NCM
		@ nLin,071  PSAY RetVal(cAliasIt,cPrefixIt+"_CODUM") 
		@ nLin,075  PSAY RetVal(cAliasIt,cPrefixIt+"_QUANT") Picture "@E 999.999" // Quantidade
		@ nLin,092  PSAY RetVal(cAliasIt,cPrefixIt+"_PRCUNI") Picture "@E 99,999,999.99" // Preco Unitario
		@ nLin,112  PSAY RetVal(cAliasIt,cPrefixIt+"_TOTAL") Picture "@E 99,999,999.99" // Total da mercadoria
		If cPaisLoc == "BRA"
			@ nLin,131  PSAY RetVal(cAliasIt,cPrefixIt+"_IPI") Picture "99"  // Aliq. IPI
			@ nLin,136  PSAY RetVal(cAliasIt,cPrefixIt+"_PICM") Picture "99" // Aliq.ICMS
			@ nLin,143  PSAY RetVal(cAliasIt,cPrefixIt+"_VALIPI") Picture "@E 9,999,999.99" // Valor do IPI
			nLin++	
		Else 
			aInfImps := TesImpInf(&(cPrefixIt+"_TES"))
			For nI := 1 To Len(aInfImps)
				cArray   := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
				&(cArray)[01] += RetVal(cAliasIt,cPrefixIt+"_BASIMP"+aInfImps[nI][5])
				&(cArray)[02] += RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5])
				If RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5]) > 0
					nLin++	
					If(aInfImps[nI][2]=="1")
						@ nLin,131  PSAY RetVal(cAliasIt,cPrefixIt+"_ALQIMP"+aInfImps[nI][5]) Picture PesqPict("SD1","D1_ALQIMP1")  // Aliq. Imposto Discriminado
						@ nLin,143  PSAY RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5]) Picture "@E 9,999,999.99" // Valor do Imposto Discriminado
					Else
						@ nLin,136  PSAY RetVal(cAliasIt,cPrefixIt+"_ALQIMP"+aInfImps[nI][5]) Picture PesqPict("SD1","D1_ALQIMP1") // Aliq.Imposto Incluido
					EndIf
				EndIf
			Next nI
			nLin++			
		EndIf
		dbSelectArea(cAliasIt)
		dbSkip()
	End
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime a mensagem na Nota Fiscal ( Saida )          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	(mv_par04 == 2 .And. Empty(aIss)) .or.	(mv_par04 == 2 .And. cPaisLoc <> "BRA")	
		@ 34,05 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),1,150))
		@ 35,05 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),151,150))
		@ 36,05 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),301,150))
	EndIf

	If !Empty(aIss) .and. mv_par04 == 2
		@ 41,005 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),1,150))
		@ 42,005 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),151,150))
		@ 43,005 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),301,150))
		@ 44,142 PSAY RetVal(cAliasCab,cPrefixCab+"_VALBRUT")  Picture "@E@Z 999,999,999.99"   // Valor do Servico
	EndIf

	If cPaisLoc == "BRA"
		@ 47,010  PSAY RetVal(cAliasCab,cPrefixCab+"_BASEICM") Picture "@E@Z 999,999,999.99"  // Base do ICMS
		@ 47,038  PSAY RetVal(cAliasCab,cPrefixCab+"_VALICM") Picture "@E@Z 999,999,999.99"  // Valor do ICMS
		@ 47,067  PSAY RetVal(cAliasCab,cPrefixCab+"_BRICMS") Picture "@E@Z 999,999,999.99"  // Base ICMS Ret.
		@ 47,096  PSAY RetVal(cAliasCab,cPrefixCab+"_ICMSRET") Picture "@E@Z 999,999,999.99"  // Valor  ICMS Ret.
	Else 
		@ 47,010  PSAY aImpsInc[1] Picture "@E@Z 999,999,999.99"  // Base do Imposto Incluido
		@ 47,038  PSAY aImpsInc[2] Picture "@E@Z 999,999,999.99"  // Valor do Imposto Incluido
	EndIf
	@ 47,128  PSAY RetVal(cAliasCab,cPrefixCab+"_VALMERC") Picture "@E@Z 999,999,999.99"  // Valor Tot. Prod.
	
	@ 49,010  PSAY RetVal(cAliasCab,cPrefixCab+"_FRETE")  Picture "@E@Z 999,999,999.99"  // Valor do Frete
	@ 49,038  PSAY 0 Picture "@E@Z 999,999,999.99"  // Valor Seguro
	If cPaisLoc == "BRA"
		@ 49,096  PSAY RetVal(cAliasCab,cPrefixCab+"_VALIPI") Picture "@E@Z 999,999,999.99"  // Valor do IPI
	Else 
		@ 49,096  PSAY aImpsDisc[2] Picture "@E@Z 999,999,999.99"  // Valor do Imposto Discriminado
	EndIf
	@ 49,128  PSAY RetVal(cAliasCab,cPrefixCab+"_VALBRUT") Picture "@E@Z 999,999,999.99"  // Valor Total NF
	
	@ 52,088 PSAY "1"                              // Frete pago pelo Emitente (1)
		
		
	If !Empty(aNCM)
		@ 59,006 PSAY "Classificacao Fiscal"
		nLin := 60
		For nCont := 1 to Min(Len(aNCM),12)
		   nCol := If(Mod(nCont,2) != 0, 06, 33)
		   @ nLin, nCol   PSAY aNCM[nCont][1] + "-"
		   @ nLin, nCol+ 05 PSAY Transform(aNCM[nCont][2],"@R 9999.99.99")
		   nLin := nLin + If(Mod(nCont,2) != 0, 0, 1)
		Next
	EndIf
	@ 69, 134 PSAY RetVal(cAliasCab,cPrefixCab+"_DOC")                   // Numero da Nota Fiscal
	dbSelectArea(cAliasCab)
	dbSkip()
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³   RetVal   ³ Autor ³ Edson Maricate      ³ Data ³09.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o conteudo do campo.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Protheus First                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetVal(cAlias,cCampo)

Return (cAlias)->(FieldGet(FieldPos(cCampo)))
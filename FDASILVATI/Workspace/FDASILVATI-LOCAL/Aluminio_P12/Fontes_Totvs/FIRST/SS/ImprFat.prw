#INCLUDE "ImprFat.ch"
#Include "Protheus.ch"
#Include "Sdic.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³IMPRFAT   ³ Autor ³ Fernando Machima      ³ Data ³20.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do documento Nota de Credito/Debito de Saida     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP(Localizacoes)                                     ³±±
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
User Function IMPRFAT()
                            
Local cPerg     := "IMPFAT"
Local aArea		:= GetArea()
Local aAreaSA1	:= SA1->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSF2	:= SF2->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())

Local aPerg := {;
{cPerg,"01","Nota Cred./Deb. de ?","Nota Cred./Deb. De ?","From Cred/Debit Not?","mv_ch1","C",Len(SF1->F1_DOC),0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
{cPerg,"02","Nota Cred./Deb. ate?","Nota Cred/Deb.Hasta?","To Cred/Debit Note ?","mv_ch2","C",Len(SF1->F1_DOC),0,0,"G","","mv_par02","","","",Replicate("Z",Len(SF1->F1_DOC)),"","","","","","","","","","","","","","","","","","","","",""},;
{cPerg,"03","Serie              ?","Serie              ?","Series             ?","mv_ch3","C",Len(SF1->F1_SERIE),0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{cPerg,"04","Tipo de Documento  ?","Tipo de Documento  ?","Document Type      ?","mv_ch4","N",1,0,1,"C","","mv_par04","Nota de Debito","Nota de Debito","Debit Note","","","Nota de Credito","Nota de Credito","Credit Note","","","","","","","","","","","","","","","","",""} }

CreateSX1(aPerg)

Pergunte(cPerg,.F.)

SetPrint("IMPRFAT",STR0001,cPerg,220,.F.,.T.) //"Impressao da Nota de Credito/Debito"

SetDefault()

RptStatus({|lEnd| Imprime(@lEnd)},STR0001) //"Impressao da Nota de Credito/Debito"

EndPrint()


RestArea(aAreaSF1)
RestArea(aAreaSF2)
RestArea(aAreaSD1)
RestArea(aAreaSD2)
RestArea(aAreaSA1)
RestArea(aAreaSB1)
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Imprime   ³ Autor ³ Fernando Machima     ³ Data ³20.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao das Notas de Credito/Debito de Saida             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Imprime(lEnd)

Local nz
Local cCodNCM	:= ""
Local aNCM		:= {}
Local lContinua := .T.
Local aRefNCM	:= {"A","B","C","D","E","F","G"}
Local cAliasCab	:= If(mv_par04=1,"SF2","SF1")
Local cAliasIt	:= If(mv_par04=1,"SD2","SD1")
Local cPrefixCab:= If(mv_par04=1,"F2","F1")
Local cPrefixIt	:= If(mv_par04=1,"D2","D1")
Local aInfImps  := {}
Local nI        := 0
Local nCont 	:= 0
Local nLin		:= 0

Private aImpsInc  := {0,0}
Private aImpsDisc := {0,0}
Private cArray    := {}
Private cFilAlCab := ""
Private cFilSE1   := ""
Private cFilAlIt  := ""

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
cFilAlCab := xFilial(cAliasCab)
While cAliasCab->cPrefixCab_FILIAL == cFilAlCab .And.; 
	  !Eof() .And. lContinua .And. RetVal(cAliasCab,cPrefixCab+"_DOC") <= mv_par02
	IncRegua()
	If RetVal(cAliasCab,cPrefixCab+"_SERIE")!=mv_par03
		dbSkip()
		Loop
	EndIf
	
	If mv_par04 == 1  //Nota de Debito
	   If RetVal(cAliasCab,cPrefixCab+"_TIPO") != "3"  //Complemento
		  dbSkip()
		  Loop
	   EndIf	    
	Else   //Nota de Credito
	   If RetVal(cAliasCab,cPrefixCab+"_TIPO") != "2"  //Devolucao
		  dbSkip()
		  Loop
	   EndIf	    	
	EndIf	
	aNCM := {}
	aImpsInc  := {0,0}
    aImpsDisc := {0,0}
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
	@ 02,140 PSAY RetVal(cAliasCab,cPrefixCab+"_SERIE")	        // Serie da Nota 	
	@ 02,146 PSAY RetVal(cAliasCab,cPrefixCab+"_DOC")	        // Numero da Nota 
	@ 11, 006 PSAY SA1->A1_NOME	        						//Nome da Pessoa
	@ 11, 110 PSAY SA1->A1_CGC Picture PesqPict("SA1","A1_CGC")// CNPJ/CPF
	@ 11, 143 PSAY RetVal(cAliasCab,cPrefixCab+"_EMISSAO")		// Data da Emissao do Documento
	@ 13, 006 PSAY SA1->A1_END									// Endereco
	@ 13, 123 PSAY SA1->A1_CEP	Picture FieldDic("A1_CEP",SD_FPICTURE,"SA1")
	@ 15, 006 PSAY SA1->A1_MUN 
	@ 15, 065 PSAY SA1->A1_FONE Picture PesqPict("SA1","A1_FONE")// Telefone
	@ 15, 097 PSAY SA1->A1_EST Picture PesqPict("SA1","A1_EST")// U.F.
	@ 15, 108 PSAY SA1->A1_INSCR Picture PesqPict("SA1","A1_INSCR")	// Insc. Estadual
	@ 15, 143 PSAY " "												// Reservado p/Hora da Saida
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao das Duplicatas                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE1")
	dbSetOrder(2)
	dbSeek(xFilial("SE1")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")+RetVal(cAliasCab,cPrefixCab+"_DOC"))
	nAjuste := 0
	cFilSE1 := xFilial("SE1")
	While SE1->E1_FILIAL == cFilSE1 .And. ( !Eof() .And. ;
	      RetVal(cAliasCab,cPrefixCab+"_PESSOA") == SE1->E1_PESSOA .And.;
			RetVal(cAliasCab,cPrefixCab+"_DOC") == SE1->E1_NUM )
	   If IIf(mv_par04==1,SE1->E1_TIPO == "6",SE1->E1_TIPO == "5") .And. SE1->E1_SERIE == RetVal(cAliasCab,cPrefixCab+"_SERIE")
	      @ 19, 07+ nAjuste PSAY SE1->E1_NUM + "/" + SE1->E1_PARCELA
		  @ 19, 23+ nAjuste PSAY SE1->E1_VENCREA
		  @ 19, 38+ nAjuste PSAY SE1->E1_VALOR Picture "@E 9,999,999.99"
		  nAjuste += 50
	   EndIf
	   dbSelectArea("SE1")
	   dbSkip()
	End

	nLin := 23
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao dos itens da Nota                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAliasIt)
	dbSetOrder(1)
	dbSeek(xFilial(cAliasIt)+RetVal(cAliasCab,cPrefixCab+"_DOC")+RetVal(cAliasCab,cPrefixCab+"_SERIE")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")+RetVal(cAliasCab,cPrefixCab+"_TIPO"))
	cFilAlIt := xFilial(cAliasIt)
	While cAliasIt->cPrefixIt_FILIAL == cFilAlIt .And. !Eof() .And. lContinua .And. ;
	      RetVal(cAliasCab,cPrefixCab+"_DOC")+RetVal(cAliasCab,cPrefixCab+"_SERIE")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")+RetVal(cAliasCab,cPrefixCab+"_TIPO")==;
										RetVal(cAliasIt,cPrefixIt+"_DOC")+RetVal(cAliasIt,cPrefixIt+"_SERIE")+RetVal(cAliasIt,cPrefixIt+"_PESSOA")+RetVal(cAliasIt,cPrefixIt+"_TIPO")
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
		@ nLin,067  PSAY RetVal(cAliasIt,cPrefixIt+"_TES") 		
		@ nLin,071  PSAY RetVal(cAliasIt,cPrefixIt+"_CODUM") 
		@ nLin,075  PSAY RetVal(cAliasIt,cPrefixIt+"_QUANT") Picture "@E 999,999.99" // Quantidade
		@ nLin,092  PSAY RetVal(cAliasIt,cPrefixIt+"_PRCUNI") Picture "@E 99,999,999.99" // Preco Unitario
		@ nLin,112  PSAY RetVal(cAliasIt,cPrefixIt+"_TOTAL") Picture "@E 99,999,999.99" // Total da mercadoria
		aInfImps := TesImpInf(&(cPrefixIt+"_TES"))
		For nI := 1 To Len(aInfImps)
		   cArray   := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
		   &(cArray)[01] += RetVal(cAliasIt,cPrefixIt+"_BASIMP"+aInfImps[nI][5])
		   &(cArray)[02] += RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5])
		   If RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5]) > 0
		      nLin++	
			  @ nLin,131  PSAY RetVal(cAliasIt,cPrefixIt+"_ALQIMP"+aInfImps[nI][5]) Picture "99.99"            // Aliq. Imposto 
			  @ nLin,143  PSAY RetVal(cAliasIt,cPrefixIt+"_VALIMP"+aInfImps[nI][5]) Picture "@E 9,999,999.99"  // Valor do Imposto 
		   EndIf
		Next nI
		nLin++			
		dbSelectArea(cAliasIt)
		dbSkip()
	End
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime a mensagem na Nota                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	mv_par04 == 1 
		@ 34,05 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),1,150))
		@ 35,05 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),151,150))
		@ 36,05 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),301,150))
	EndIf

    @ 47,010  PSAY aImpsInc[1] Picture "@E@Z 999,999,999.99"  // Base do Imposto Incluido
	@ 47,038  PSAY aImpsInc[2] Picture "@E@Z 999,999,999.99"  // Valor do Imposto Incluido

	@ 47,128  PSAY RetVal(cAliasCab,cPrefixCab+"_VALMERC") Picture "@E@Z 999,999,999.99"  // Valor Tot. Prod.
	
	@ 49,010  PSAY RetVal(cAliasCab,cPrefixCab+"_FRETE")  Picture "@E@Z 999,999,999.99"  // Valor do Frete
	@ 49,038  PSAY 0 Picture "@E@Z 999,999,999.99"  // Valor Seguro
	@ 49,096  PSAY aImpsDisc[2] Picture "@E@Z 999,999,999.99"  // Valor do Imposto Discriminado
	@ 49,128  PSAY RetVal(cAliasCab,cPrefixCab+"_VALBRUT") Picture "@E@Z 999,999,999.99"  // Valor Total 		
		
	If !Empty(aNCM)
		@ 59,006 PSAY OemToAnsi(STR0003)  //"Classificacao Fiscal"
		nLin := 60
		For nCont := 1 to Min(Len(aNCM),12)
		   nCol := If(Mod(nCont,2) != 0, 06, 33)
		   @ nLin, nCol   PSAY aNCM[nCont][1] + "-"
		   @ nLin, nCol+ 05 PSAY Transform(aNCM[nCont][2],"@R 9999.99.99")
		   nLin := nLin + If(Mod(nCont,2) != 0, 0, 1)
		Next
	EndIf
	@ 69, 134 PSAY RetVal(cAliasCab,cPrefixCab+"_DOC")                   // Numero da Nota 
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
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetVal(cAlias,cCampo)

Return (cAlias)->(FieldGet(FieldPos(cCampo)))
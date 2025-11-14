#INCLUDE "ImprRem.ch"
#Include "Protheus.ch"
#Include "SDIC.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IMPRREM  ³ Autor ³ Fernando Machima      ³ Data ³17.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de Remitos                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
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
User Function IMPRREM()

Local cPerg     := "IMPRRM"
Local cNomeRem  := FieldDIC("D2_REMITO",SD_FTITLE,"SD2")
Local cTipo     := ""
Local aArea		:= GetArea()
Local aAreaSA1	:= SA1->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSF2	:= SF2->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())

Local aPerg := {;
{cPerg,"01",cNomeRem+"de       ?","De "+cNomeRem+" ?","From "+cNomeRem+" ?","mv_ch1","C",Len(SF1->F1_DOC),0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
{cPerg,"02","Ate " +cNomeRem+ "?","A  "+cNomeRem+" ?","To "  +cNomeRem+" ?","mv_ch2","C",Len(SF1->F1_DOC),0,0,"G","","mv_par02","","","",Replicate("Z",Len(SF1->F1_DOC)),"","","","","","","","","","","","","","","","","","","","",""},;
{cPerg,"03","Tipo              ?","Tipo             ?","Type              ?","mv_ch3","N",1,0,1,"C","","mv_par03","Entrada","Entrada","Inflow","","","Saida","Salida","Outflow","","","","","","","","","","","","","","","","",""} }

CreateSX1(aPerg)

Pergunte(cPerg,.F.)

SetPrint("IMPRREM",STR0001+cNomeRem+cTipo,cPerg,220,.F.,.T.) //"Impressao do(a) "+cNomeRem+cTipo

SetDefault()

cTipo  := IIf(mv_par03==1,STR0004,STR0005)  //" de Entrada"###" de Saida"         

RptStatus({|lEnd| RemImpres(@lEnd)},STR0001+cNomeRem+cTipo) //"Impressao do(a) "+cNomeRem+cTipo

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
±±³Fun‡…o    ³RemImpres  ³ Autor ³ Fernando Machima     ³ Data ³17.05.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao dos Remitos                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RemImpres(lEnd)

Local nz
Local cCodNCM	:= ""
Local aNCM		:= {}
Local lContinua := .T.
Local aRefNCM	:= {"A","B","C","D","E","F","G"}
Local cAliasCab	:= If(mv_par03=1,"SF1","SF2")
Local cAliasIt	:= If(mv_par03=1,"SD1","SD2")
Local cPrefixCab:= If(mv_par03=1,"F1","F2")
Local cPrefixIt	:= If(mv_par03=1,"D1","D2")
Local nI        := 0
Local nCont 	:= 0
Local nLin 		:= 0

Private cArray   := {}

(cAliasCab)->(SetRegua(LastRec()))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta a ordem utilizada no processamento              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SA1->(dbSetOrder(1))
SB1->(dbSetOrder(1))
(cAliasIt)->(dbSetOrder(1))

dbSelectArea(cAliasCab)
dbSetOrder(1)
dbSeek(mv_par01,.T.)
While !Eof() .And. lContinua .And. RetVal(cAliasCab,cPrefixCab+"_DOC") <= mv_par02    
	IncRegua()                                                                     
	
	If RetVal(cAliasCab,cPrefixCab+"_TIPO") != "4"  //_TIPO = "4" - Remito
	   DbSkip()
	   Loop
	EndIf
	
	aNCM := {}
	SA1->(dbSeek(RetVal(cAliasCab,cPrefixCab+"_PESSOA")))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no cabecalho do remito                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cAliasIt)->(dbSeek(RetVal(cAliasCab,cPrefixCab+"_DOC")+RetVal(cAliasCab,cPrefixCab+"_SERIE")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")+RetVal(cAliasCab,cPrefixCab+"_TIPO")))
	SF4->(dbSeek(RetVal(cAliasIt,cPrefixIt+"_TES")))
	If lEnd
		@ 00,01 PSAY STR0002 //"** CANCELADO PELO OPERADOR **"
		lContinua := .F.
		Exit
	Endif
	@ 02, 140 PSAY RetVal(cAliasCab,cPrefixCab+"_SERIE")	    //Serie do Remito	
	@ 02, 146 PSAY RetVal(cAliasCab,cPrefixCab+"_DOC")	        //Numero do Remito
	@ 11, 006 PSAY SA1->A1_NOME	        						//Nome da Pessoa
	@ 11, 110 PSAY SA1->A1_CGC Picture PesqPict("SA1","A1_CGC")// RUT, RUC, CUIT, etc
	@ 11, 143 PSAY RetVal(cAliasCab,cPrefixCab+"_EMISSAO")		// Data da Emissao do Documento
	@ 13, 006 PSAY SA1->A1_END									// Endereco
	@ 13, 123 PSAY SA1->A1_CEP	Picture PesqPict("SA1","A1_CEP")
	@ 15, 006 PSAY SA1->A1_MUN 
	@ 15, 065 PSAY SA1->A1_FONE Picture PesqPict("SA1","A1_FONE")  // Telefone
	@ 15, 097 PSAY SA1->A1_EST Picture PesqPict("SA1","A1_EST")    // U.F.
	@ 15, 143 PSAY " "												// Reservado p/Hora da Saida
		
	nLin := 23
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao dos itens do Remito               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(cAliasIt)
	dbSetOrder(1)
	dbSeek(RetVal(cAliasCab,cPrefixCab+"_DOC")+RetVal(cAliasCab,cPrefixCab+"_SERIE")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")+RetVal(cAliasCab,cPrefixCab+"_TIPO"))
	While !Eof() .And. lContinua .And. RetVal(cAliasCab,cPrefixCab+"_DOC")+RetVal(cAliasCab,cPrefixCab+"_SERIE")+RetVal(cAliasCab,cPrefixCab+"_PESSOA")+RetVal(cAliasCab,cPrefixCab+"_TIPO")==;
										RetVal(cAliasIt,cPrefixIt+"_DOC")+RetVal(cAliasIt,cPrefixIt+"_SERIE")+RetVal(cAliasIt,cPrefixIt+"_PESSOA")+RetVal(cAliasIt,cPrefixIt+"_TIPO")
		If lEnd
			@ 00,01 PSAY STR0002 //"** CANCELADO PELO OPERADOR **"
			lContinua := .F.
			Exit
		Endif
		
		SB1->(dbSeek(RetVal(cAliasIt,cPrefixIt+"_CODPROD")))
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
		@ nLin,060  PSAY cCodNCM				        // Codigo da NCM
		@ nLin,065  PSAY RetVal(cAliasIt,cPrefixIt+"_TES") 		
		@ nLin,071  PSAY RetVal(cAliasIt,cPrefixIt+"_CODUM") 
		@ nLin,075  PSAY RetVal(cAliasIt,cPrefixIt+"_QUANT") Picture "@E 999,999.99" // Quantidade
		@ nLin,092  PSAY RetVal(cAliasIt,cPrefixIt+"_PRCUNI") Picture "@E 99,999,999.99" // Preco Unitario
		@ nLin,112  PSAY RetVal(cAliasIt,cPrefixIt+"_TOTAL") Picture "@E 99,999,999.99" // Total da mercadoria
		nLin++			
	    dbSelectArea(cAliasIt)
	    dbSkip()
	End
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime a mensagem no Remito ( Saida )               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (mv_par03 == 2)
		@ 34,05 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),1,150))
		@ 35,05 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),151,150))
		@ 36,05 PSAY UPPER(SUBSTR(RetVal(cAliasCab,cPrefixCab+"_MENNOTA"),301,150))
	EndIf

	@ 47,124  PSAY RetVal(cAliasCab,cPrefixCab+"_VALMERC") Picture "@E@Z 999,999,999.99"  // Valor Tot. Prod.
	
	@ 49,010  PSAY RetVal(cAliasCab,cPrefixCab+"_FRETE")  Picture "@E@Z 999,999,999.99"  // Valor do Frete
	@ 49,038  PSAY 0 Picture "@E@Z 999,999,999.99"  // Valor Seguro

	@ 49,124  PSAY RetVal(cAliasCab,cPrefixCab+"_VALBRUT") Picture "@E@Z 999,999,999.99"  // Valor Total Remito
					
	If !Empty(aNCM)
		@ 59,006 PSAY STR0003 //"Classificacao Fiscal"
		nLin := 60
		For nCont := 1 to Min(Len(aNCM),12)
		   nCol := If(Mod(nCont,2) != 0, 06, 33)
		   @ nLin, nCol   PSAY aNCM[nCont][1] + "-"
		   @ nLin, nCol+ 05 PSAY Transform(aNCM[nCont][2],"@R 9999.99.99")
		   nLin := nLin + If(Mod(nCont,2) != 0, 0, 1)
		Next
	EndIf
	@ 69, 128 PSAY RetVal(cAliasCab,cPrefixCab+"_SERIE")                   // Serie do Remito	
	@ 69, 134 PSAY RetVal(cAliasCab,cPrefixCab+"_DOC")                   // Numero do Remito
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
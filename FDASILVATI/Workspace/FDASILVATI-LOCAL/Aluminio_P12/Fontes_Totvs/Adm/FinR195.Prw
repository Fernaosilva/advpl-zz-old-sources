#INCLUDE "finr195.ch"
#Include "PROTHEUS.CH"

Static lFWCodFil := FindFunction("FWCodFil")
Static lIsIssBx := FindFunction("IsIssBx")
/*                                                                                    
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FINR195    ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 05.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Contas a Pagar Realizadas por Centro de Custo                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±                  
±±³ Uso      ³ SIGAATF                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINR195()
                                                               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

LOCAL cString 	:= "SE2"
LOCAL cDesc1    := STR0001 //"Este programa ira demonstrar os rateio gerenciais"
LOCAL cDesc2    := STR0002 //"dentro do periodo informado nos parametros."
LOCAL cDesc3    := ""
LOCAL wnrel

PRIVATE aReturn  := { STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
PRIVATE aLinha   := { }
PRIVATE cPerg    := "FIN195"
PRIVATE nomeprog := "FINR195"
PRIVATE nLastKey := 0
PRIVATE tamanho  := "M"

PRIVATE cabec0	:= ""
PRIVATE cabec1	:= ""
PRIVATE cabec2	:= ""
PRIVATE nTamanho    

AjusteSX1()

AjustaSx(cPerg)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros       					³
//³ mv_par01            Fornecedor De          					³
//³ mv_par02            Fornecedor Ate         					³
//³ mv_par03            Titulo De              					³
//³ mv_par04            Titulo Ate             					³
//³ mv_par05            Prefixo    De          					³
//³ mv_par06            Prefixo    Ate         					³
//³ mv_par07            Emissao Ate            					³
//³ mv_par08            Emissao De             					³
//³ mv_par09            Vencimento De          					³
//³ mv_par10            Vencimento Ate         					³
//³ mv_par11            Natureza De            					³
//³ mv_par12            Natureza Ate         					³
//³ mv_par13            Nivel Gerencial        					³
//³ mv_par14            Quebra - Somente o Nivel/Ate o Nivel	³
//³ mv_par15            Salta pagina por Nivel 					³
//³ mv_par16            Centro de Custo De     					³
//³ mv_par17            Centro de Custo Ate  					³
//³ mv_par18            Item Contabil   De     					³
//³ mv_par19            Item Contabil   Ate  					³
//³ mv_par20            Classe de Valor De     					³
//³ mv_par21            Classe de Valor Ate  					³
//³ mv_par22            Considera ? Previsto/Realizado			³
//³ mv_par23            Qual Moeda           					³
//³ mv_par24            Imprime - Analitico/Sintetico			³
//³ mv_par25            Considera Rateio ? Financeiro/Compras/Ambos	³
//³ mv_par26            Cons.Filiais Abaixo?                       	³
//³ mv_par27            Da Filial    ?                            	³
//³ mv_par28            Ate a Filial ?                            	³
//³ mv_par29            Quebra por Filial?                         	³
//³ mv_par30		 	Outras Moedas   ?  							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cPerg,.F.)

If mv_par13 = 1
	Titulo := STR0005 + CtbSayApro("CTT") //"Mapa Rateio - "
	Titulo0 := STR0005 + CtbSayApro("CTT") + STR0017 //"Mapa Rateio - (Filiais selecionadas para o relatorio)"
ElseIf mv_par13 = 2
	Titulo := STR0005 + CtbSayApro("CTD") //"Mapa Rateio - "
	Titulo0 := STR0005 + CtbSayApro("CTD") + STR0017 //"Mapa Rateio - (Filiais selecionadas para o relatorio)"
ElseIf mv_par13 = 3
	Titulo := STR0005 + CtbSayApro("CTH") //"Mapa Rateio - "
	Titulo0 := STR0005 + CtbSayApro("CTH") + STR0017 //"Mapa Rateio - (Filiais selecionadas para o relatorio)"
ElseIf mv_par13 = 4
	Titulo := STR0005 + STR0015 //"Mapa Rateio - "	
	Titulo0 := STR0005 + STR0015 + STR0017 //"Mapa Rateio - (Filiais selecionadas para o relatorio)"
Endif

wnrel := NomeProg
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)

If mv_par13 = 1
	Titulo := STR0005 + CtbSayApro("CTT") //"Mapa Rateio - "
	Titulo0 := STR0005 + CtbSayApro("CTT") + STR0017 //"Mapa Rateio - (Filiais selecionadas para o relatorio)"
ElseIf mv_par13 = 2
	Titulo := STR0005 + CtbSayApro("CTD") //"Mapa Rateio - "
	Titulo0 := STR0005 + CtbSayApro("CTD") + STR0017 //"Mapa Rateio - (Filiais selecionadas para o relatorio)"
ElseIf mv_par13 = 3
	Titulo := STR0005 + CtbSayApro("CTH") //"Mapa Rateio - "
	Titulo0 := STR0005 + CtbSayApro("CTH") + STR0017 //"Mapa Rateio - (Filiais selecionadas para o relatorio)"
ElseIf mv_par13 = 4
	Titulo := STR0005 + STR0015 //"Mapa Rateio - "	
	Titulo0 := STR0005 + STR0017 //"Mapa Rateio - (Filiais selecionadas para o relatorio)"
Endif

If nLastKey == 27
	Return
End
                                   
SetDefault( aReturn,cString )

nTamanho:=IIf(aReturn[4]==1,15,18)

/*

Prf Numero     Prc TP  Fornecedor           Emissao    Vencimento Realizado 1234
123 1234567890 001 12  12345678901234567890 99/99/9999 99/99/9999 999.999.999,99

*/

cabec0 := STR0016 // "Código         Empresa                                           Unidade de Negócio                                Filial"

If mv_par24 == 1
	cabec1  := STR0006 //"Prf Numero     Prc TP  Fornecedor           Emissao    Vencimento "
	cabec1  += Space(10) + If(mv_par22 == 1, STR0013, STR0014) + GetMv("MV_SIMB" + Str(If(mv_par23 <= 0, 1, mv_par23),1))
Endif

cabec2  := ""
	
#DEFINE COL_PREFIXO		000        
#DEFINE COL_TITULO		004
#DEFINE COL_PARCELA		035
#DEFINE COL_TIPO       	020
#DEFINE COL_FORNECEDOR	027
#DEFINE COL_EMISSAO		058
#DEFINE COL_VENCIMENTO	072
#DEFINE COL_RATEADO		087

If nLastKey == 27
   Return
Endif

RptStatus({|lEnd| Fir195Imp(@lEnd,wnRel,cString)},Titulo)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³Fir195Imp ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 05/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Imprime o relatorio de Contas a Pagar realizada por CC     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e  ³Fir195Imp(lEnd,wnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ FINR195                                                    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º   Data    ³    Autor   ³ BOPS ³        Manutencao Efetuada             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º14/11/2007 ³Pedro P Lima³135367³O relatorio apresentava valores errados º±±
±±º           ³   TI6434   ³ P-10 ³quando os centros de custo selecionados º±±
±±º           ³            ³      ³continham porcentagem de rateio         º±±
±±º           ³            ³      ³diferente dos outros centros de custo,  º±±
±±º           ³            ³      ³imprimindo os valores incorretos, em    º±±
±±º           ³            ³      ³todas as linhas.                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Fir195Imp(lEnd,wnRel,cString)

LOCAL CbTxt
LOCAL CbCont
LOCAL aCampos, cArqTmp
Local lGestao   := ( FWSizeFilial() > 2 )
Local lSE2Excl  := Iif( lGestao, FWModeAccess("SE2",1) == "E", FWModeAccess("SE2",3) == "E")
Local lSE1Excl  := Iif( lGestao, FWModeAccess("SE1",1) == "E", FWModeAccess("SE1",3) == "E")
Local cRngFilSE2 := ""
Local cTmpSE2Fil := ""
Local aSelFil := {}
Local cFilialAnt := cFilAnt
Local lPrtFil := .T.
Local aTmpFil := {}
Local aRateios	:= {}
Local nDecs		:= MsDecimais(mv_par23), cCC, cItem, cClVl, cNatur, nLin
Local nTotNat	:= nTotCC := nTotIt := nTotCl := nTotGeral := nTotGeralF := 0.00
Local cDescNat, cDescCC, cDescIt, cDescCl
Local nTamanho		:= 100, nPerc, nSomado, nRateio, nTotal, cFiltro, cFil195
Local nRateios 		:= 0 
Local nRegAtu  		:= 0 
Local nRegEmp		:= SM0->(Recno())
Local lD1FilOrig	:= SD1->(FieldPos("D1_FILORIG")) > 0
Local bWhile
Local bFor
Local cAlias
Local cChaveCV4       
Local cFilAtu  		:= "" 
Local lArqRat
Local lIrfMp232		:= .F.
Local lCalcIssBx 	:= .F.
Local lPCCBaixa		:= .F.
Local lSest			:= .F.
Local nValSE2 		:= 0
Local nValSE5 		:= 0      
Local nI	 		:= 0
Local aAreaSE2 
Local aAreaSE5 
Local aFiliais		:= {}
Local aTps 
Local aParc 
Local nX
Local lCb10925 		:= GetNewPar("MV_CB10925","2") == "1"
Local lNovoRat		:= .F.
Local lExcSE2		:= !Empty(FwFilial("SE2"))
Local lExcSD1		:= !Empty(FwFilial("SD1"))
Local lProcFil		:= .T.
Local lTemDupl		:= .T.
Local lTemSDE		:= .T. // Para verificar se tem rateio do produto.
Local nARatear		:= 0
Local cItemNF	    := ''   
Local lRatBaixa		:= .F.
Local lBxCanc	
Local nRegSE5 
Local lSeq			:= .F.
Local nSaldo		:= 0
Local nInc			:= 0
Local aSM0			:= AdmAbreSM0()
Local aFil			:= {}
Local cFilterUser := Iif(Type("aReturn[7]") == "U"," ",aReturn[7]) //Filtro do Usuario
                          
aCampos:={	{"FILIAL" 		, "C" , IIf( lFWCodFil, FWGETTAMFILIAL, 2 ), 0 },;		// Codigo da Filial
			{"NATUR"  		, "C" , Len(SED->ED_CODIGO),0},;	// Cod. da Natureza
			{"DESCNAT" 	, "C" , 25,0},;						// Descricao
			{"CC"     		, "C" , Len(CTK->CTK_CCD),0},;		// Centro de Custo
			{"DESCCC"  	, "C" , 35, 0},;					// Descricao
			{"ITEM"   		, "C" , Len(CTK->CTK_ITEMD),0},;	// Item Contabil
			{"DESCIT"  	, "C" , 35, 0},;					// Descricao
			{"CLVL"   		, "C" , Len(CTK->CTK_CLVLDB),0},;	// Classe de Valor
			{"DESCCL"  	, "C" , 35, 0},;					// Descricao
			{"PREFIXO"		, "C" , Len(SE2->E2_PREFIXO),0},;	// Prefixo do Titulo
			{"NUMERO" 		, "C" , Len(SE2->E2_NUM),0},;		// Numero do Titulo
			{"PARCELA"		, "C" , Len(SE2->E2_PARCELA),0},;	// Parcela
			{"TIPO"   		, "C" , Len(SE2->E2_TIPO),0},;		// Tipo do Titulo
			{"FORNECE"		, "C" , Len(SE2->E2_FORNECE),0},;	// Codigo do Fornecedor
			{"LOJA"   		, "C" , Len(SE2->E2_LOJA),0},;		// Loja do Fornecedor
			{"NOMFOR"		, "C" , Len(SE2->E2_NOMFOR),0},;	// Nome do Fornecedor
			{"EMISSAO"   	, "D" ,  8, 0},;                 	// Emissao
			{"VENCIMENTO"	, "D" ,  8, 0},;                 	// Vencimento
			{"RATEADO" 	, "N" , 17, 4},;                 	// Valor Realizado/Previsto
			{"ITEMNF" 		, "C" ,  4, 0}}                 	// Item da NF

cArqTmp := CriaTrab(aCampos)
dbUseArea( .T.,, cArqTmp, "cArqTmp",.F.,.F.)
If mv_par13 = 1
	IndRegua ( "cArqTmp",cArqTmp,"FILIAL + CC + NATUR",,,STR0007) //"Selecionando Registros..."
ElseIf mv_par13 = 2 .And. mv_par14 = 2
	IndRegua ( "cArqTmp",cArqTmp,"FILIAL + ITEM + CC + NATUR",,,STR0007) //"Selecionando Registros..."
ElseIf mv_par13 = 2
	IndRegua ( "cArqTmp",cArqTmp,"FILIAL + ITEM + NATUR",,,STR0007) //"Selecionando Registros..."
ElseIf mv_par13 = 3 .And. mv_par14 = 2
	IndRegua ( "cArqTmp",cArqTmp,"FILIAL + CLVL + ITEM + CC + NATUR",,,STR0007) //"Selecionando Registros..."
ElseIf mv_par13 = 3
	IndRegua ( "cArqTmp",cArqTmp,"FILIAL + CLVL + NATUR",,,STR0007) //"Selecionando Registros..."
ElseIf mv_par13 = 4
	IndRegua ( "cArqTmp",cArqTmp,"FILIAL + NATUR",,,STR0007) //"Selecionando Registros..."
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbTxt   := SPACE(10)
cbCont  := 0
nLin    := 80
m_pag   := 1

CTK->(DbSetOrder(1))
CV4->(DbSetOrder(1))
CTT->(DbSetOrder(1))
SEV->(DbSetOrder(1))
SEZ->(DbSetOrder(1))
If MV_MULNATP 
	SEZ->(Dbgotop())
Endif

dbSelectArea("SE5")
dbSetOrder(7)

dbSelectArea("SE2")
dbSetOrder(3)           

#IFNDEF TOP
	If mv_par26 == 1 
		For nInc := 1 To Len( aSM0 )
			If aSM0[nInc][1] == cEmpAnt
				Aadd( aFiliais,{ aSM0[nInc][2], aSM0[nInc][1], nInc } )
			EndIf
		Next
	Else
		Aadd(aFiliais,{IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL ),SM0->M0_CODIGO,SM0->(Recno())})
	EndIf
#ENDIF

#IFDEF TOP
	If (lSE2Excl .and. mv_par32 == 1)
		aAreaSM0 := SM0->(GetArea())
		If FindFunction("FwSelectGC") .AND. lGestao
			aSelFil := FwSelectGC()
		Else
			aSelFil := AdmGetFil(.F.,.F.,"SE2")
		Endif
		RestArea(aAreaSM0)
	Endif

	If Len(aSelFil) > 1
		aSort(aSelFil)
		nTamEmp := Len(FWSM0LayOut(,1))
		nTamUnNeg := Len(FWSM0LayOut(,2))
		For nX := 1 To Len(aSelFil)
			If nLin > 58
				nLin := cabec(titulo0,cabec0,"",nomeprog,tamanho,GetMv("MV_COMP"))
				nLin++
			EndIf
			nLinha := Ascan(aSM0,{|sm0|,sm0[SM0_CODFIL] == aSelFil[nX]})
			If nLinha > 0
				cFilSel := Substr(aSM0[nLinha,SM0_CODFIL],1,nTamEmp)
				cFilSel += " "
				cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + 1,nTamUnNeg)
				cFilSel += " "
				cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + nTamUnNeg + 1)
				Aadd(aFiliais,{aSM0[nLinha][2],aSM0[nLinha][1],nLinha})
				@ nLin,0 PSAY cFilSel
				@ nLin,15 PSAY aSM0[nLinha,SM0_DESCEMP]
				@ nLin,60 PSAY aSM0[nLinha,SM0_DESCUN]
				@ nLin++,90 PSAY aSM0[nLinha,SM0_NOMRED]
			Endif
		Next
		cRngFilSE2 := GetRngFil( aSelFil, "SE2", .T., @cTmpSE2Fil )
		aAdd(aTmpFil, cTmpSE2Fil)
		cFilSE2 := "E2_FILIAL "+ cRngFilSE2
		nLin := 80
	Else
		aSelFil := {cFilAnt}
		nLinha := Ascan(aSM0,{|sm0|,sm0[SM0_CODFIL] == aSelFil[1]})
		Aadd(aFiliais,{aSM0[nLinha][2],aSM0[nLinha][1],nLinha})
		cFilSE2 := "E2_FILIAL = '"+ xFilial("SE2",aSelFil[1])
	EndIf
#ENDIF

If mv_par25 == 1 .Or. mv_par25 == 3		// Financeiro ou Ambos

	For nI := 1 to Len(aFiliais)
		cFilAtu := aFiliais[nI,1]
		cEmpAnt := aFiliais[nI,2]
		nRegAtu := aFiliais[nI,3]
		
#IFNDEF TOP
		If mv_par26 == 1
		  lProcFil := (cFilAtu >= mv_par27 .And. cFilAtu <= mv_par28)
		EndIf	
		                                                                				
		If lProcFil
			If !Empty(FwFilial("SE2")) // SE2 exclusivo procurar no E2_FILIAL
#ENDIF
				cAliasQry := SelDados(	"SE2" /*cAlias*/, "E2_FILIAL = '"+ xFilial("SE2",cFilAtu) +"' .And. " +;
								 		"DTOS(E2_VENCREA) >= '" + Dtos(mv_par09) + "' .And. " +;
										"DTOS(E2_VENCREA) <= '" + Dtos(mv_par10) + "' .And. " +;
										"E2_FORNECE >= '" + mv_par01 + "' .And. " +;
										"E2_FORNECE <= '" + mv_par02 + "' .And. " +;
										"E2_NUM >= '" + mv_par03 + "' .And. " +;
										"E2_NUM <= '" + mv_par04 + "' .And. " +;
										"E2_PREFIXO >= '" + mv_par05 + "' .And. " +;
										"E2_PREFIXO <= '" + mv_par06 + "' .And. " +;
										"DTOS(E2_EMISSAO) >= '" + Dtos(mv_par07) + "' .And. " +;
										"DTOS(E2_EMISSAO) <= '" + Dtos(mv_par08) + "' .And. " +;
										"E2_NATUREZ >= '" + mv_par11 + "' .And. " +;
										"E2_NATUREZ <= '" + mv_par12 + "'" +;
										If(mv_par22 = 1, " .And. E2_SALDO <> E2_VALOR", "") +;
										If(mv_par22 = 2, " .And. E2_SALDO = E2_VALOR", "") +;
										If(mv_par30 == 2, " .And. E2_MOEDA = " + Str(mv_par23, 1), ""))      
#IFNDEF TOP
			Else //SE2 compartilhado procurar no E2_FILORIG
				cAliasQry := SelDados(	"SE2" /*cAlias*/, "E2_FILORIG = '"+ cFilAtu +"' .And. " +;
									 		"DTOS(E2_VENCREA) >= '" + Dtos(mv_par09) + "' .And. " +;
											"DTOS(E2_VENCREA) <= '" + Dtos(mv_par10) + "' .And. " +;
											"E2_FORNECE >= '" + mv_par01 + "' .And. " +;
											"E2_FORNECE <= '" + mv_par02 + "' .And. " +;
											"E2_NUM >= '" + mv_par03 + "' .And. " +;
											"E2_NUM <= '" + mv_par04 + "' .And. " +;
											"E2_PREFIXO >= '" + mv_par05 + "' .And. " +;
											"E2_PREFIXO <= '" + mv_par06 + "' .And. " +;
											"DTOS(E2_EMISSAO) >= '" + Dtos(mv_par07) + "' .And. " +;
											"DTOS(E2_EMISSAO) <= '" + Dtos(mv_par08) + "' .And. " +;
											"E2_NATUREZ >= '" + mv_par11 + "' .And. " +;
											"E2_NATUREZ <= '" + mv_par12 + "'" +;
											If(mv_par22 = 1, " .And. E2_SALDO <> E2_VALOR", "") +;
											If(mv_par22 = 2, " .And. E2_SALDO = E2_VALOR", "") +;
											If(mv_par30 == 2, " .And. E2_MOEDA = " + Str(mv_par23, 1), ""))                                    
		Endif
#ENDIF
					If (cAliasQry)->(!EoF())
	
						Do While (mv_par25 = 1 .Or. mv_par25 = 3) .And. !Eof() //Financeiro ou Ambos
							
							CarregaSel("SE2")
							
							//Permite que o filtro de usuario seja utilizado.
							If !Empty(cFilterUser).and.!(&cFilterUser)
							  DbSelectArea(cAliasQry)
							  DbSkip()										
						     Loop							
							Endif
														
							If mv_par22 = 2 //Considera ? Previsto
								If ((SE2->E2_RATEIO = 'S' .And. SE2->E2_ARQRAT <> ' ') .Or.;
									(SE2->E2_MULTNAT = "1"))	
								
									If SE2->E2_SALDO > 0 .And. SE2->E2_MULTNAT = "1" .And. Select("SEZ") > 0      //multiplas naturezas
										SEV->(DbSeek(xFilial("SEV",cFilAtu) + SE2->E2_PREFIXO + SE2->E2_NUM +;
										SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA))
	
										While 	SEV->(	EV_FILIAL + EV_PREFIXO + EV_NUM +;
											EV_PARCELA + EV_TIPO + EV_CLIFOR + EV_LOJA) ==;
											xFilial("SEV",cFilAtu) + SE2->E2_PREFIXO + SE2->E2_NUM +;
											SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA .And.;
											! SEV->(Eof())
										    
										    If SEV->EV_IDENT == "1" //INCLUSAO
												nSaldo := SEV->EV_VALOR 
											
												SEZ->(DbSeek(	xFilial("SEZ",cFilAtu) + SE2->E2_PREFIXO + SE2->E2_NUM +;
												SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE +;
												SE2->E2_LOJA + SEV->EV_NATUREZ))
												SED->(DbSeek(xFilial("SED",cFilAtu) + SEV->EV_NATUREZ))
		
												
												While 	SEZ->(	EZ_FILIAL + EZ_PREFIXO + EZ_NUM +;
													EZ_PARCELA + EZ_TIPO + EZ_CLIFOR + EZ_LOJA + EZ_NATUREZ ) ==;
													xFilial("SEZ",cFilAtu) + SE2->E2_PREFIXO + SE2->E2_NUM +;
													SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE +;
													SE2->E2_LOJA + SEV->EV_NATUREZ .And. ! SEZ->(Eof()) 
							                        
													If SEZ->EZ_IDENT == "1"	//INCLUSAO										
														cCc 	:= 	SEZ->EZ_CCUSTO
														cItem 	:= 	SEZ->EZ_ITEMCTA
														cClVl 	:= 	SEZ->EZ_CLVL
														If 	(cCC >= mv_par16 .And. cCc <= mv_par17) 		.And.;
															(cItem >= mv_par18 .And. cItem <= mv_par19) 	.And.;
															(cClVl >= mv_par20 .And. cClVl <= mv_par21)
															If 	(mv_par13 = 1 .And. ! Empty(cCc)) .Or.;
																(mv_par13 = 2 .And. ! Empty(cItem)) .Or.;
																(mv_par13 = 3 .And. ! Empty(cClVl))  .Or.;
																(mv_par13 = 4)	
														
																CTT->(DbSeek(xFilial("CTT",cFilAtu) + cCC))
																CTD->(DbSeek(xFilial("CTD",cFilAtu) + cItem))
																CTH->(DbSeek(xFilial("CTH",cFilAtu) + cClVl))
															
																DbSelectArea("cArqTmp")
																RecLock("cArqTmp", .T.)
																cArqTmp->NATUR 		:= SEV->EV_NATUREZ
																cArqTmp->DESCNAT	:= SED->ED_DESCRIC
															
																// Centro de Custo
															
																cArqTmp->CC    		:= cCC
																cArqTmp->DESCCC  	:= &("CTT->CTT_DESC" + StrZero(mv_par23,2))
																If Empty(cArqTmp->DESCCC)
																	cArqTmp->DESCCC := CTT->CTT_DESC01
																Endif
														
																// Item Contabil
															
																cArqTmp->ITEM  		:= cItem
																cArqTmp->DESCIT  	:= &("CTD->CTD_DESC" + StrZero(mv_par23,2))
																If Empty(cArqTmp->DESCIT)
																	cArqTmp->DESCIT := CTD->CTD_DESC01
																Endif
														
																// Classe de Valor
														
																cArqTmp->CLVL  		:= cClVl
																cArqTmp->DESCCL  	:= &("CTH->CTH_DESC" + StrZero(mv_par23,2))
																If Empty(cArqTmp->DESCCL)
																	cArqTmp->DESCCL := CTH->CTH_DESC01
																Endif
														
																If mv_par29 = 1
																	cArqTmp->FILIAL	:= SE2->E2_FILIAL                        
																Endif
																cArqTmp->PREFIXO	:= SE2->E2_PREFIXO
																cArqTmp->NUMERO 	:= SE2->E2_NUM
																cArqTmp->PARCELA	:= SE2->E2_PARCELA
																cArqTmp->TIPO   	:= SE2->E2_TIPO
																cArqTmp->NOMFOR		:= SE2->E2_NOMFOR
																cArqTmp->EMISSAO    := SE2->E2_EMISSAO
																cArqTmp->VENCIMENTO := SE2->E2_VENCREA
																cArqTmp->RATEADO  	:= xMoeda(nSaldo * SEZ->EZ_PERC, SE2->E2_MOEDA, mv_par23, SE2->E2_EMISSAO, nDecs + 1)
																MsUnLock()
															Endif
														Endif
													Endif
													SEZ->(DbSkip())
												EndDo      
											Endif
											SEV->(DbSkip())
										EndDo
									Else
										SED->(DbSeek(xFilial("SED",cFilAtu) + SE2->E2_NATUREZ))
										CTK->(DbSeek(xFilial("CTK",cFilAtu) + SE2->E2_ARQRAT + "511"))
										
										bWhile := { || CTK->CTK_SEQUEN = SE2->E2_ARQRAT .And. ! CTK->(Eof()) }
										bFor	 := { || CTK->CTK_CONTAB = "4" }
										cAlias := "CTK"
										// Se nao encontrou no CTK, pesquisa no CV4
										If CTK->(!Found())
											cChaveCV4 := RTrim(SE2->E2_ARQRAT)
											CV4->(MsSeek(cChaveCV4)) // Chave jah contem filial
											bWhile := { || CV4->(!Eof()) .And. CV4->CV4_FILIAL+DTOS(CV4->CV4_DTSEQ)+CV4->CV4_SEQUEN == cChaveCV4 }
											bFor	 := { || .T. }
											cAlias := "CV4"
										Endif	
										While Eval(bWhile)
											If Eval(bFor)
												cCc	:= If(Empty((cAlias)->&(cAlias+"_CCD")), (cAlias)->&(cAlias+"_CCC"), (cAlias)->&(cAlias+"_CCD"))
												cItem	:= If(Empty((cAlias)->&(cAlias+"_ITEMD")), (cAlias)->&(cAlias+"_ITEMC"), (cAlias)->&(cAlias+"_ITEMD"))
												cClVl := If(Empty((cAlias)->&(cAlias+"_CLVLDB")), (cAlias)->&(cAlias+"_CLVLCR"), (cAlias)->&(cAlias+"_CLVLDB"))
												If (cCC >= mv_par16 .And. cCc <= mv_par17) 		.And.;
													(cItem >= mv_par18 .And. cItem <= mv_par19) 	.And.;
													(cClVl >= mv_par20 .And. cClVl <= mv_par21)
													If (mv_par13 = 1 .And. ! Empty(cCc)) .Or.;
														(mv_par13 = 2 .And. ! Empty(cItem)) .Or.;
														(mv_par13 = 3 .And. ! Empty(cClVl)) .Or.;
														(mv_par13 = 4)							
														
														CTT->(DbSeek(xFilial("CTT",cFilAtu) + cCC))
														CTD->(DbSeek(xFilial("CTD",cFilAtu) + cItem))
														CTH->(DbSeek(xFilial("CTH",cFilAtu) + cClVl))
														
														DbSelectArea("cArqTmp")
														RecLock("cArqTmp", .T.)
														cArqTmp->NATUR 		:= SE2->E2_NATUREZ
														cArqTmp->DESCNAT	:= SED->ED_DESCRIC
														
														// Centro de Custo
														
														cArqTmp->CC    		:= cCC
														cArqTmp->DESCCC  	:= &("CTT->CTT_DESC" + StrZero(mv_par23,2))
														If Empty(cArqTmp->DESCCC)
															cArqTmp->DESCCC := CTT->CTT_DESC01
														Endif
														
														// Item Contabil
													
														cArqTmp->ITEM  		:= cItem
														cArqTmp->DESCIT  	:= &("CTD->CTD_DESC" + StrZero(mv_par23,2))
														If Empty(cArqTmp->DESCIT)
															cArqTmp->DESCIT := CTD->CTD_DESC01
														Endif
														
														// Classe de Valor
														
														cArqTmp->CLVL  		:= cClVl
														cArqTmp->DESCCL  	:= &("CTH->CTH_DESC" + StrZero(mv_par23,2))
														If Empty(cArqTmp->DESCCL)
															cArqTmp->DESCCL := CTH->CTH_DESC01
														Endif
													
														If mv_par29 = 1
															cArqTmp->FILIAL	:= SE2->E2_FILIAL
														Endif
														cArqTmp->PREFIXO	:= SE2->E2_PREFIXO
														cArqTmp->NUMERO 	:= SE2->E2_NUM
														cArqTmp->PARCELA	:= SE2->E2_PARCELA
														cArqTmp->TIPO   	:= SE2->E2_TIPO
														cArqTmp->NOMFOR	:= SE2->E2_NOMFOR
														cArqTmp->EMISSAO    := SE2->E2_EMISSAO
														cArqTmp->VENCIMENTO := SE2->E2_VENCREA
														If cAlias == "CTK"
															cArqTmp->RATEADO := xMoeda(SE2->E2_VALOR * (CTK->CTK_VLR01 / SE2->E2_VALOR), SE2->E2_MOEDA, mv_par23, SE2->E2_EMISSAO, nDecs + 1)
														Else
															cArqTmp->RATEADO := xMoeda(CV4->CV4_VALOR, SE2->E2_MOEDA, mv_par23, SE2->E2_EMISSAO, nDecs + 1)
														EndIf
														MsUnLock()
													Endif
												Endif
											Endif
											(cAlias)->(DbSkip())
										EndDo
									Endif
								EndIf  																	
							ElseIf SE5->(DbSeek(xFilial("SE5",cFilAtu) + SE2->E2_PREFIXO + SE2->E2_NUM + SE2->E2_PARCELA +; //mv_par22 <> 2 -> Considera ? Realizado
								SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA))
								//No caso do SE5 ser compartilhado devo verificar o campo E5_FILORIG.
								If Empty(xFilial("SE5",cFilAtu)) .and. Alltrim(SE5->E5_FILORIG) <> Alltrim(cFilAtu)
									(cAliasQry)->(dbSkip())										
						        	Loop														
								Endif
								
								aRateios := {}
	
								If ((SE5->E5_MULTNAT = "1") .Or. ;
									(SE2->E2_RATEIO = 'S' .And. SE2->E2_ARQRAT <> ' ') .Or.;
									(SE2->E2_MULTNAT = "1"))
									
									If  SE2->E2_MULTNAT = "1" .And. Select("SEZ") > 0
										SEV->(DbSetOrder(2))                          
	
										// verifica se teve rateio de multiplas naturezas na baixa (EV_IDENT == 2), caso nao tenha, 
										// considera o rateio informado na emissao do titulo (EV_IDENT == 1)
										If SEV->(DbSeek(	xFilial("SEV",cFilAtu) + SE2->E2_PREFIXO + SE2->E2_NUM +;
											SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA + '2'))
											If SEV->EV_SITUACA == " "
												lRatBaixa := .T.
											Else
												While SEV->(EV_FILIAL + EV_PREFIXO + EV_NUM + EV_PARCELA + EV_TIPO + EV_CLIFOR + EV_LOJA) ==;
													xFilial("SEV",cFilAtu)+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA .and.;
													!SEV->(Eof()) .and. SEV->EV_IDENT == '2' .and. lRatBaixa == .F.
													SEV->(DbSkip())
													If 	SEV->(EV_FILIAL + EV_PREFIXO + EV_NUM + EV_PARCELA + EV_TIPO + EV_CLIFOR + EV_LOJA) == xFilial("SEV",cFilAtu) +;
														SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA .and.;
														SEV->EV_SITUACA == " "
														lRatBaixa := .T.
													EndIf
												EndDo
	                                        EndIf
										EndIf
										If !lRatBaixa
											SEV->(DbSeek(	xFilial("SEV",cFilAtu) + SE2->E2_PREFIXO + SE2->E2_NUM +;
											SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA + '1'))
										EndIf
										
										While 	SEV->(	EV_FILIAL + EV_PREFIXO + EV_NUM +;
											EV_PARCELA + EV_TIPO + EV_CLIFOR + EV_LOJA) ==;
											xFilial("SEV",cFilAtu) + SE2->E2_PREFIXO + SE2->E2_NUM +;
											SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA .And.;
											! SEV->(Eof())
											//Validação para considerar os registros ativos.
											If SEV->EV_SITUACA <> " "    
												SEV->(DbSkip())
												Loop
											EndIf
										
											SEZ->(DbSeek(	xFilial("SEZ",cFilAtu) + SE2->E2_PREFIXO + SE2->E2_NUM +;
											SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE +;
											SE2->E2_LOJA + SEV->EV_NATUREZ))
																	
											While 	SEZ->(	EZ_FILIAL + EZ_PREFIXO + EZ_NUM +;
												EZ_PARCELA + EZ_TIPO + EZ_CLIFOR + EZ_LOJA + EZ_NATUREZ) ==;
												xFilial("SEZ",cFilAtu) + SE2->E2_PREFIXO + SE2->E2_NUM +;
												SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE +;
												SE2->E2_LOJA + SEV->EV_NATUREZ .And. ! SEZ->(Eof())
	
												//Validação para considerar os registros ativos.
												If SEZ->EZ_SITUACA <> " "  .or. SEZ->EZ_IDENT<>SEV->EV_IDENT
													SEZ->(DbSkip())
													Loop
												EndIf
												
												If SEZ->EZ_SEQ == SEV->EV_SEQ //Mesma sequencia de baixa.
													cCc 	:= 	SEZ->EZ_CCUSTO
													cItem 	:= 	SEZ->EZ_ITEMCTA
													cClVl 	:= 	SEZ->EZ_CLVL
													
													If 	(cCC >= mv_par16 .And. cCc <= mv_par17) 		.And.;
														(cItem >= mv_par18 .And. cItem <= mv_par19) 	.And.;
														(cClVl >= mv_par20 .And. cClVl <= mv_par21)
														If 	(mv_par13 = 1 .And. ! Empty(cCc)) .Or.;
															(mv_par13 = 2 .And. ! Empty(cItem)) .Or.;
															(mv_par13 = 3 .And. ! Empty(cClVl)) .Or.;
															(mv_par13 = 4)	
															Aadd(aRateios, { SEZ->EZ_VALOR, cCC, cItem, cClVl,;
															SEV->EV_NATUREZ, SEZ->EZ_PERC, SEV->EV_PERC, SEV->EV_SEQ })
														Endif
													Endif
												Endif
												SEZ->(DbSkip())
											EndDo
											SEV->(DbSkip())
										EndDo
									Else
										CTK->(DbSeek(xFilial("CTK",cFilAtu) + SE2->E2_ARQRAT + "511"))
										SED->(DbSeek(xFilial("SED",cFilAtu) + SE2->E2_NATUREZ))
										bWhile := { || CTK->CTK_SEQUEN = SE2->E2_ARQRAT .And. ! CTK->(Eof()) }
										bFor	 := { || CTK->CTK_CONTAB = "4" }
										cAlias := "CTK"
										// Se nao encontrou no CTK, pesquisa no CV4
										If CTK->(!Found())
											cChaveCV4 := RTrim(SE2->E2_ARQRAT)
											CV4->(MsSeek(cChaveCV4)) // Chave jah contem filial
											bWhile := { || CV4->(!Eof()) .And. CV4->CV4_FILIAL+DTOS(CV4->CV4_DTSEQ)+CV4->CV4_SEQUEN == cChaveCV4 }
											bFor	 := { || .T. }
											cAlias := "CV4"
										Endif	
									
										While Eval(bWhile)
											If Eval(bFor)
												cCc	:= If(Empty((cAlias)->&(cAlias+"_CCD")), (cAlias)->&(cAlias+"_CCC"), (cAlias)->&(cAlias+"_CCD"))
												cItem	:= If(Empty((cAlias)->&(cAlias+"_ITEMD")), (cAlias)->&(cAlias+"_ITEMC"), (cAlias)->&(cAlias+"_ITEMD"))
												cClVl := If(Empty((cAlias)->&(cAlias+"_CLVLDB")), (cAlias)->&(cAlias+"_CLVLCR"), (cAlias)->&(cAlias+"_CLVLDB"))
									
												If (cCC >= mv_par16 .And. cCc <= mv_par17) 		.And.;
													(cItem >= mv_par18 .And. cItem <= mv_par19) 	.And.;
													(cClVl >= mv_par20 .And. cClVl <= mv_par21)
													If (mv_par13 = 1 .And. ! Empty(cCc)) .Or.;
														(mv_par13 = 2 .And. ! Empty(cItem)) .Or.;
														(mv_par13 = 3 .And. ! Empty(cClVl)) .Or.;
														(mv_par13 = 4)	
														Aadd(aRateios, { If(cAlias == "CTK",CTK->CTK_VLR01,CV4->CV4_VALOR), cCC, cItem, cClVl })
													Endif
												Endif
											Endif
											(cAlias)->(DbSkip())
										EndDo
									Endif
								EndIf
								
								If Len(aRateios) = 0
									DbSelectArea(cAliasQry)
									DbSkip()
									Loop
								Endif
								
								While 	SE5->E5_FILIAL + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA +;
									SE5->E5_TIPO + SE5->E5_CLIFOR + SE5->E5_LOJA ==;
									xFilial("SE5",cFilAtu) + SE2->E2_PREFIXO + SE2->E2_NUM + SE2->E2_PARCELA +;
									SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA .And. ! SE5->(Eof())

									//No caso do SE5 ser compartilhado devo verificar o campo E5_FILORIG.								
									If Empty(FwFilial("SE5")) .and. Alltrim(cFilAtu) <> Alltrim(SE5->E5_FILORIG)
										SE5->(dbSkip())
										Loop
									Endif
									
									IF 	SE5->E5_SITUACA == "C" .Or.;
										SE5->E5_TIPODOC $ "CH/DC/D2/JR/J2/TL/MT/M2/CM/C2"
										SE5->(dbSkip())
										Loop
									Endif
									
									If 	! (SE5->E5_DATA >= mv_par09 .And. SE5->E5_DATA <= mv_par10)
										SE5->(dbSkip())
										Loop
									Endif
									
									If TemBxCanc(SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ))
										SE5->(DbSkip())
										Loop
									EndIf
									
									For nRateios := 1 To Len(aRateios)
										
										If Len(aRateios[nRateios]) <= 4
											lSeq := .T.		               
										ElseIf aRateios[nRateios, 8] == SE5->E5_SEQ	// Verifica se possui a mesma sequencia de baixa
											lSeq := .T.
										Endif
										
										If lSeq
											nValSE2 := 0
											nValSE5 := 0
							
											CTT->(DbSeek(xFilial("CTT",cFilAtu) + aRateios[nRateios, 2]))
											CTD->(DbSeek(xFilial("CTD",cFilAtu) + aRateios[nRateios, 3]))
											CTH->(DbSeek(xFilial("CTH",cFilAtu) + aRateios[nRateios, 4]))   
												
											DbSelectArea("cArqTmp")
											RecLock("cArqTmp", .T.)
											If Len(aRateios[nRateios]) > 4
												cArqTmp->NATUR 	:= aRateios[nRateios][5]
											Else
												cArqTmp->NATUR 	:= SE2->E2_NATUREZ
											Endif
											SED->(DbSeek(xFilial("SED",cFilAtu) + cArqTmp->NATUR))
											cArqTmp->DESCNAT	:= SED->ED_DESCRIC
											
											// Centro de Custo
											
											cArqTmp->CC    		:= aRateios[nRateios, 2]
											cArqTmp->DESCCC  	:= &("CTT->CTT_DESC" + StrZero(mv_par23,2))
											If Empty(cArqTmp->DESCCC)
												cArqTmp->DESCCC := CTT->CTT_DESC01
											Endif
											
											// Item Contabil
											
											cArqTmp->ITEM  		:= aRateios[nRateios, 3]
											cArqTmp->DESCIT  	:= &("CTD->CTD_DESC" + StrZero(mv_par23,2))
											If Empty(cArqTmp->DESCIT)
												cArqTmp->DESCIT := CTD->CTD_DESC01
											Endif
											
											// Classe de Valor
											
											cArqTmp->CLVL  		:= aRateios[nRateios, 4]
											cArqTmp->DESCCL  	:= &("CTH->CTH_DESC" + StrZero(mv_par23,2))
											If Empty(cArqTmp->DESCCL)
												cArqTmp->DESCCL := CTH->CTH_DESC01
											Endif      
											
											lIrfMp232	:= !Empty( SA2->( FieldPos( "A2_CALCIRF" ) ) ) .and. SA2->A2_CALCIRF == "2" .and. ;
											 	   !Empty( SE2->( FieldPos( "E2_VRETIRF" ) ) ) .And. !Empty( SE2->( FieldPos( "E2_PRETIRF" ) ) ) .And. ;
											 	   !Empty( SE5->( FieldPos( "E5_VRETIRF" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETIRF" ) ) )			 
							
											lCalcIssBx := IIF(lIsIssBx, IsIssBx("P"), SuperGetMv("MV_MRETISS",.F.,"1") == "2" ) 
											
											lPCCBaixa	:= 	SuperGetMv("MV_BX10925",.T.,"2") == "1"  .and. (!Empty( SE5->( FieldPos( "E5_VRETPIS" ) ) ) .And.;
												   !Empty( SE5->( FieldPos( "E5_VRETCOF" ) ) ) .And. ; 
												   !Empty( SE5->( FieldPos( "E5_VRETCSL" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETPIS" ) ) ) .And. ;
												   !Empty( SE5->( FieldPos( "E5_PRETCOF" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETCSL" ) ) ) .And. ;
												   !Empty( SE2->( FieldPos( "E2_SEQBX"   ) ) ) .And. !Empty( SFQ->( FieldPos( "FQ_SEQDES"  ) ) ) )
							
											lSest		:= SE2->(FieldPos("E2_SEST"))	> 0  //Verifica campo de SEST				 					   
											nValSE2 += SE2->E2_VALOR + SE2->(If(!lIrfMP232,E2_IRRF,0)+E2_INSS+If(!lCalcIssBx,E2_ISS,0)+If(lSest,E2_SEST,0))
											nValSE5 += SE5->E5_VALOR + SE5->E5_VLDESCO + SE5->E5_VLACRES + SE5->E5_VLDECRE
							
											aAreaSE5 := SE5->(GetArea())      
											If !Fa050Filho(.T.)
												aAreaSe2 := SE2->(GetArea())
												aTps := {"TX ","INS","ISS","SES"}
												aParc := {SE2->E2_PARCIR,SE2->E2_PARCINS,SE2->E2_PARCISS,SE2->E2_PARCSES}
												Aadd(aParc, SE2->E2_PARCPIS)
												Aadd(aParc, SE2->E2_PARCCOF)
												Aadd(aParc, SE2->E2_PARCSLL)
												Aadd(aTps , "TX ")
												Aadd(aTps , "TX ")
												Aadd(aTps , "TX ") // aTps deve ter o mesmo tamanho de aParc
							
												SE2->(DbSetOrder(1))
							
												For nX := 1 to Len(aTps)
													// Se encontrou o titulo filho (titulo de tributo) e este sofreu baixa
													// Não permite a exclusao do titulo pai (titulo principal).
													If !Empty(aParc[nx]) .And. SE2->(Msseek(xFilial("SE2",cFilAtu)+SE5->(E5_PREFIXO+E5_NUMERO)+aParc[nX]+aTps[nX])) .And.;
													(SE2->E2_SALDO != SE2->E2_VALOR) .And. !lCb10925
														nValSE5 += SE2->E2_VALOR - SE2->E2_SALDO				
													Endif
												Next
												RestArea(aAreaSE2)									
											EndIf            						
											RestArea(aAreaSE5)
							
											If !lPccBaixa
												nValSE2 += SE2->(E2_PIS+E2_COFINS+E2_CSLL)
											EndIf
											
											If mv_par29 = 1
												cArqTmp->FILIAL	:= SE2->E2_FILIAL
											Endif
											cArqTmp->PREFIXO	:= SE2->E2_PREFIXO
											cArqTmp->NUMERO 	:= SE2->E2_NUM
											cArqTmp->PARCELA	:= SE2->E2_PARCELA
											cArqTmp->TIPO   	:= SE2->E2_TIPO
											cArqTmp->NOMFOR		:= SE2->E2_NOMFOR
											cArqTmp->EMISSAO    := SE2->E2_EMISSAO
											cArqTmp->VENCIMENTO := SE5->E5_DATA
											If Len(aRateios[nRateios]) > 5
												cArqTmp->RATEADO := xMoeda(aRateios[nRateios][6] *;
												aRateios[nRateios][7] * SE5->E5_VALOR, SE2->E2_MOEDA, mv_par23, SE2->E2_EMISSAO, nDecs + 1)
											Else
												cArqTmp->RATEADO := xMoeda(Round(NoRound(nValSE5 * (aRateios[nRateios, 1] / nValSE2 ), 3), 2), SE2->E2_MOEDA, mv_par23, SE2->E2_EMISSAO, nDecs + 1)
											Endif
											MsUnLock()
											lSeq := .F.
										Endif
									Next
									SE5->(DbSkip())
								EndDo
							Endif
							
							DbSelectArea(cAliasQry)
							DbSkip()
						EndDo
			        
			        EndIf
			        
					dbSelectArea("SE2")
		            
					// O alias alternativo para o SE2 sera aberto apenas quando solicitada a opcao 
					// Considera Rateio for igual a Financeiro ou ambos
					RemoveSel("SE2")
#IFNDEF TOP
		EndIf
#ENDIF
		//Se o SE2 for compartilhado, deve percorrer apenas uma vez.
		If !lExcSE2
			Exit
		Endif
		
	Next nI

EndIf

If mv_par25 = 2 .Or. mv_par25 = 3			// Compras ou Ambos

	For nI := 1 to Len(aFiliais)
	
		cFilAtu := aFiliais[nI,1]
		cEmpAnt := aFiliais[nI,2]
		nRegAtu := aFiliais[nI,3]
			
#IFNDEF TOP
		If mv_par26 == 1
			lProcFil := (cFilAtu >= mv_par27 .And. cFilAtu <= mv_par28)
		EndIf	
		                                                                
		If lProcFil
#ELSE
					cFilAnt := cFilAtu
#ENDIF

#IFNDEF TOP
			For nInc := 1 To Len( aSM0 )
				If aSM0[nInc][1] == cEmpAnt .AND. aSM0[nInc][2] <= cFilAtu
					cFilAnt := aSM0[nInc][2]
#ENDIF
					cFiltro := "D1_FILIAL = '" + xFilial("SD1") + "'"
					If lD1FilOrig
						cFiltro := " D1_FILORIG = '" + cFilAnt + "'"
					Endif
				
					cAliasQry := SelDados(	"SD1", cFiltro +;
											 " .And. D1_FORNECE >= '" + mv_par01 + "' .And. " +;
													"D1_FORNECE <= '" + mv_par02 + "' .And. " +;
													"D1_DOC >= '" + mv_par03 + "' .And. " +;
													"D1_DOC <= '" + mv_par04 + "' .And. " +;
													"D1_SERIE >= '" + mv_par05 + "' .And. " +;
													"D1_SERIE <= '" + mv_par06 + "' .And. " +;
													"DTOS(D1_EMISSAO) >= '" + Dtos(mv_par07) + "' .And. " +;
													"DTOS(D1_EMISSAO) <= '" + Dtos(mv_par08) + "'" +;
													Iif( mv_par31 # 1, "  .And. D1_RATEIO = '1'", "" ))
					
					If (cAliasQry)->(!EoF())
							
						SF4->( dbSetOrder(1) )            
							
						Do While (mv_par25 = 2 .Or. mv_par25 = 3) .And. (cAliasQry)->(!Eof())  	// Compras ou Ambos
							
							CarregaSel("SD1")
						 	
							// Verifica se a TES gera duplicata
							SF4->( MsSeek( xFilial("SF4") + SD1->D1_TES ) )
	
							SF1->(DbSeek( xFilial("SF1") + SD1->D1_DOC + SD1->D1_SERIE +	SD1->D1_FORNECE + SD1->D1_LOJA))
							
							nSomado  := nTotal := nPerc := nRateio := 0.00
							aRateios := {}
							lTemSDE	:= .F. // Se nao tiver rateio do produto, o total rateado sera 100% para o centro de custo
												 // por item da NF
							
							// Posiciona rateio item no documento de entrada
							If SDE->( MsSeek( xFilial("SDE") + SD1->D1_DOC + SD1->D1_SERIE +	SD1->D1_FORNECE + SD1->D1_LOJA + SD1->D1_ITEM))
								If (mv_par25 = 3) .AND. SEZ->(DbSeek(xFilial("SDE",cFilAtu) + SE2->E2_PREFIXO + SE2->E2_NUM +SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE +SE2->E2_LOJA ))
									DbSkip()										
								Endif		
								lTemSDE := .T.
								While SDE->DE_FILIAL = xFilial("SDE")		.And.;
										SDE->DE_DOC = SD1->D1_DOC				.And.;
										SDE->DE_SERIE = SD1->D1_SERIE   		.And.;
										SDE->DE_FORNECE = SD1->D1_FORNECE 	.And.;
										SDE->DE_LOJA = SD1->D1_LOJA      	.And.;
										SDE->DE_ITEMNF = SD1->D1_ITEM    	.And.;
										! SDE->(Eof())
										
									cCc 	:= 	SDE->DE_CC
									cItem 	:= 	SDE->DE_ITEMCTA
									cClVl 	:= 	SDE->DE_CLVL
									If (cCC >= mv_par16 .And. cCc <= mv_par17) 		.And.;
										(cItem >= mv_par18 .And. cItem <= mv_par19) 	.And.;
										(cClVl >= mv_par20 .And. cClVl <= mv_par21)
										
										If (mv_par13 = 1 .And. ! Empty(cCc)) .Or.;
											(mv_par13 = 2 .And. ! Empty(cItem)) .Or.;
											(mv_par13 = 3 .And. ! Empty(cClVl)) .Or.;
											(mv_par13 = 4)							
								
											nPerc 	+= SDE->DE_PERC
											If SDE->(FieldPos("DE_CUSTO1"))>0
												nRateio	:= SDE->DE_CUSTO1
												nTotal	+= nRateio
												nSomado  += SDE->DE_CUSTO1
											Else
												nRateio	:= Round(NoRound(SD1->D1_TOTAL * SDE->DE_PERC / 100, 3), 2)
												nTotal	+= nRateio
												nSomado  += SD1->D1_TOTAL * SDE->DE_PERC / 100
											EndIf
												
											If nPerc = 100 .And. nSomado <> nTotal
												nRateio += nTotal - nSomado
											Endif
								
											Aadd(aRateios, { cCc, cItem, cClVl, nRateio, (SF4->F4_DUPLIC == "S") })
											cItemNF := SDE->DE_ITEMNF
											MsUnLock()
										Endif
										
									Endif		
										
									SDE->(DbSkip())
										
								EndDo
							Else
								nTotal := SF1->F1_VALBRUT
								lTemSDE := .F.
								// Considera Rateio no Produto somente se deve considerar rateio previsto 
								If mv_par31 == 1
		
									cCc   := SD1->D1_CC
									cItem := SD1->D1_ITEMCTA
									cClVl := SD1->D1_CLVL
									
									If (cCC >= mv_par16 .And. cCc <= mv_par17)	.And.;
										(cItem >= mv_par18 .And. cItem <= mv_par19) .And.;
										(cClVl >= mv_par20 .And. cClVl <= mv_par21)
											
										If	(mv_par13 == 1 .And. ! Empty(cCc)) .Or.;
											(mv_par13 == 2 .And. ! Empty(cItem)) .Or.;
											(mv_par13 == 3 .And. ! Empty(cClVl)) .Or.;
											(mv_par13 == 4)
										                                                      
											Aadd(aRateios, { cCc, cItem, cClVl, SD1->D1_TOTAL, (SF4->F4_DUPLIC == "S") })
										
										EndIf		
										
									EndIf		
		
								EndIf
							Endif	
							
							If Len(aRateios) = 0
								DbSelectArea(cAliasQry)
								DbSkip()
								Loop
							Endif
	
							// Ajusta valor total para fazer a proporcao do rateio corretamento quando existe filtro por cc/item/clvl.
							If lTemSDE .And. nTotal != SF1->F1_VALBRUT
								nTotal := SF1->F1_VALBRUT
							EndIf
						
							If mv_par26 = 1
								cFiltro := "E2_FILIAL >= '" + mv_par27 + "' .And. E2_FILIAL <= '" + mv_par28 + "'"
							Else
								cFiltro := "E2_FILIAL = '" + xFilial("SE2") + "'"
							Endif
						
							SE2->(DbSetOrder(6))
							SA2->(DbSetOrder(1))
							
							SE2->(DbSeek( xFilial("SE2") + SF1->F1_FORNECE + SF1->F1_LOJA + SF1->F1_PREFIXO + SF1->F1_DUPL))
							SED->(DbSeek( xFilial("SED") + SE2->E2_NATUREZ))
							SEV->(DbSeek( xFilial("SEV") + SF1->F1_PREFIXO + SF1->F1_DUPL + SE2->E2_NATUREZ))	
							SA2->(DbSeek( xFilial("SA2") + SD1->D1_FORNECE + SD1->D1_LOJA ) )
						
							If mv_par22 = 2 .Or.;
								SE2->E2_TIPO == MVNOTAFIS .And. 	SE2->E2_FORNECE + SE2->E2_LOJA = SF1->F1_FORNECE + SF1->F1_LOJA .And.;
								SE2->E2_EMISSAO >= mv_par07 .And. SE2->E2_EMISSAO <= mv_par08 .And.;
								SE2->E2_NATUREZ >= mv_par11 .And. SE2->E2_NATUREZ <= mv_par12
						          
								Do While mv_par22 = 2 .Or.; 
									(SE2->( !EoF() .And. E2_FILIAL + E2_FORNECE + E2_LOJA + E2_PREFIXO + E2_NUM == xFilial("SE2") + SF1->( F1_FORNECE + F1_LOJA + F1_PREFIXO + F1_DUPL )))
						
								    If SE2->E2_VENCREA >= mv_par09 .And. SE2->E2_VENCREA <= mv_par10
										//Verifica se tem registro de baixa no SE5
										If SE5->(DbSeek(	xFilial("SE5") + SE2->E2_PREFIXO + SE2->E2_NUM + SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA))
											//Se considera Previsto, so podera imprimir caso a baixa (SE5) esteja cancelada.
											If mv_par22 == 2
												nRegSE5		:= SE5->(Recno())    
												lBxCanc 	:= .T.
												While SE5->(!EoF()) .And. lBxCanc .And.;
													SE5->(E5_FILIAL + E5_PREFIXO + E5_NUMERO + E5_PARCELA + E5_TIPO + E5_FORNECE + E5_LOJA) = xFilial("SE5") + SE2->(E2_PREFIXO + SE2->E2_NUM + SE2->E2_PARCELA + SE2->E2_TIPO + E2_FORNECE + E2_LOJA)
													If (TemBxCanc(SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)) .or. SE5->E5_SITUACA == "C")
														lBxCanc := .T.
													Else
														lBxCanc := .F.
													EndIf			
													SE5->(DbSkip())
												EndDo  
												SE5->(DbGoto(nRegSE5))
												If lBxCanc == .F.
													aRateios := {}									
												EndIf
											EndIf
										Endif							                                                    									
											
										Do While mv_par22 = 2 .Or.; 
											(SE5->(!EoF()) .And. SE5->(E5_FILIAL + E5_PREFIXO + E5_NUMERO + E5_PARCELA + E5_TIPO + E5_FORNECE + E5_LOJA) = xFilial("SE5") + SE2->(E2_PREFIXO + SE2->E2_NUM + SE2->E2_PARCELA + SE2->E2_TIPO + E2_FORNECE + E2_LOJA))
													 
											If mv_par22 = 1
								
												If	! (SE5->E5_DATA >= mv_par09 .And. SE5->E5_DATA <= mv_par10) .Or.;
													! (SE5->E5_CLIFOR >= mv_par01 .And. SE5->E5_CLIFOR <= mv_par02)				
													SE5->(dbSkip())
													Loop
												Endif    
												
												IF SE5->E5_SITUACA == "C" .Or.;
													SE5->E5_TIPODOC $ "CH/DC/D2/JR/J2/TL/MT/M2/CM/C2"
													SE5->(dbSkip())
													Loop
												Endif
										
												If TemBxCanc(SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ))
													SE5->(DbSkip())
													Loop                                                                                                           
												EndIf
								
											Endif
											nSomado := 0.00
											nARatear := 0
											For nRateios := 1 To Len(aRateios)
								
												CTT->(DbSeek(xFilial("CTT") + aRateios[nRateios][1]))
												CTD->(DbSeek(xFilial("CTD") + aRateios[nRateios][2]))
												CTH->(DbSeek(xFilial("CTH") + aRateios[nRateios][3]))
		                                                                            
												// Se verdadeiro, deve checar a duplicada gerada para o rateio, caso contratio, nao faz a verificacao mas grava
												// os dados do rateio a partir do documento de entrada
												lTemDupl := aRateios[nRateios][5]
												
												If lTemDupl
													IndRegua ( "cArqTmp",cArqTmp,"FILIAL + FORNECE + LOJA + PREFIXO + NUMERO + PARCELA + CC + ITEMNF",,,STR0007) //"Selecionando Registros..."
													If mv_par29 == 1 //Quebra por Filial?
														lArqRat := cArqTmp->(DbSeek(SE2->E2_FILIAL+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+aRateios[nRateios][1]+ cItemNF))
													Else
														lArqRat := cArqTmp->(DbSeek(xFilial(cArqTmp)+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+aRateios[nRateios][1]+ cItemNF))
													EndIf
												EndIf
												
												
													DbSelectArea("cArqTmp")
													RecLock("cArqTmp", !lArqRat)
													cArqTmp->NATUR		:= Iif( lTemDupl, SE2->E2_NATUREZ, "" )
													cArqTmp->DESCNAT	:= Iif( lTemDupl, SED->ED_DESCRIC, "" )
									     	        
													// Centro de Custo
													cArqTmp->CC    		:= aRateios[nRateios][1]
													cArqTmp->DESCCC  	:= &("CTT->CTT_DESC" + StrZero(mv_par23,2))
													If Empty(cArqTmp->DESCCC)
														cArqTmp->DESCCC := CTT->CTT_DESC01
													Endif
											
													// Item Contabil
													cArqTmp->ITEM  		:= aRateios[nRateios][2]
													cArqTmp->DESCIT  	:= &("CTD->CTD_DESC" + StrZero(mv_par23,2))
													If Empty(cArqTmp->DESCIT)
														cArqTmp->DESCIT := CTD->CTD_DESC01
													Endif
										
													// Classe de Valor
													cArqTmp->CLVL  		:= aRateios[nRateios][3]
													cArqTmp->DESCCL  	:= &("CTH->CTH_DESC" + StrZero(mv_par23,2))
													If Empty(cArqTmp->DESCCL)
														cArqTmp->DESCCL := CTH->CTH_DESC01
													Endif
											
													If mv_par29 = 1
														cArqTmp->FILIAL	:= Iif( lTemDupl, SE2->E2_FILIAL, SD1->D1_FILIAL )
													Endif
									  	         
													cArqTmp->PREFIXO	:= Iif( lTemDupl, SE2->E2_PREFIXO,SF1->F1_PREFIXO )
													cArqTmp->NUMERO		:= Iif( lTemDupl, SE2->E2_NUM,SD1->D1_DOC )
													cArqTmp->PARCELA	:= Iif( lTemDupl, SE2->E2_PARCELA, "" )
													cArqTmp->TIPO		:= Iif( lTemDupl, SE2->E2_TIPO, MVNOTAFIS )
													cArqTmp->FORNECE	:= Iif( lTemDupl, SE2->E2_FORNECE, SD1->D1_FORNECE )
													cArqTmp->LOJA		:= Iif( lTemDupl, SE2->E2_LOJA, SD1->D1_LOJA )
													cArqTmp->NOMFOR		:= Iif( lTemDupl, SE2->E2_NOMFOR, SA2->A2_NREDUZ )
													cArqTmp->EMISSAO	:= Iif( lTemDupl, SE2->E2_EMISSAO, SD1->D1_EMISSAO )
													cArqTmp->VENCIMENTO	:= Iif( lTemDupl, SE2->E2_VENCREA, CtoD("  /  /  ") )    
													cArqTmp->ITEMNF 	:= cItemNF
													If mv_par22 = 1
														cArqTmp->RATEADO += xMoeda(Round(NoRound(SE5->E5_VALOR * (aRateios[nRateios, 4] / nTotal), 3), 2), SE2->E2_MOEDA, mv_par23, SE2->E2_EMISSAO, nDecs + 1)
													Else
														cArqTmp->RATEADO += xMoeda(aRateios[nRateios][4], SE2->E2_MOEDA, mv_par23, SE2->E2_EMISSAO, nDecs + 1)
													Endif
													// Verifica o total a ratear conforme o rateio efetuado, para efetuar o ajuste do rateio
													// e nao ocorrer diferencao de centavos.
													If lTemSDE
														nARatear := xMoeda(SE5->E5_VALOR, SE2->E2_MOEDA, mv_par23, SE2->E2_EMISSAO, nDecs + 1)
													Else
														nARatear	+= aRateios[nRateios, 4]	       
													Endif
													nSomado 	+= cArqTmp->RATEADO   
													lNovoRat := .T.									
											Next
								
											If mv_par13 = 1
												IndRegua ( "cArqTmp",cArqTmp,"FILIAL + CC + NATUR",,,STR0007) //"Selecionando Registros..."
											ElseIf mv_par13 = 2 .And. mv_par14 = 2
												IndRegua ( "cArqTmp",cArqTmp,"FILIAL + ITEM + CC + NATUR",,,STR0007) //"Selecionando Registros..."
											ElseIf mv_par13 = 2
												IndRegua ( "cArqTmp",cArqTmp,"FILIAL + ITEM + NATUR",,,STR0007) //"Selecionando Registros..."
											ElseIf mv_par13 = 3 .And. mv_par14 = 2
												IndRegua ( "cArqTmp",cArqTmp,"FILIAL + CLVL + ITEM + CC + NATUR",,,STR0007) //"Selecionando Registros..."
											ElseIf mv_par13 = 3
												IndRegua ( "cArqTmp",cArqTmp,"FILIAL + CLVL + NATUR",,,STR0007) //"Selecionando Registros..."
											ElseIf mv_par13 = 4
												IndRegua ( "cArqTmp",cArqTmp,"FILIAL + NATUR",,,STR0007) //"Selecionando Registros..."
											Endif
											
											If mv_par22 = 2
												Exit                                                   
											Else
												lNovoRat		:= .F.	   
												SE5->(DbSkip())
											Endif
										EndDo          
										If mv_par22 = 2
											Exit
										EndIf
									EndIf
									SE2->(dbSkip())
								EndDo
							Endif
							
							DbSelectArea(cAliasQry)
							DbSkip()        
					
						EndDo
	                         
					EndIf
	
					dbSelectArea("SD1")
		            
					// O alias alternativo para o SD1 sera aberto apenas quando solicitada a opcao 
					// Considera Rateio for igual a Financeiro ou ambos
					RemoveSel("SD1")			
#IFNDEF TOP
				EndIf
			Next
		EndIf
#ENDIF
		//Se o SD1 for compartilhado, deve percorrer apenas uma vez.
		If !lExcSD1
			Exit
		Endif
	Next nI
Endif

#IFNDEF TOP
// Restaura ambiente da tabela SM0
cFilAnt := IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )
#ENDIF

#IFDEF TOP
  	For nX := 1 TO Len(aTmpFil)
		CtbTmpErase(aTmpFil[nX])   
    Next
#ENDIF

DbSelectArea("cArqTmp")
DbGoTop()

cCC		:= ""
cItem	:= ""
cClVl	:= ""
cNatur	:= ""
cFil195 := ""

While cArqTmp->(!Eof())

	If lEnd
		@PROW()+1,001 PSAY STR0008 //"CANCELADO PELO OPERADOR"
		Exit
	End
    
	If nLin > 58
		nLin := cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTamanho)
		nLin ++
	End
	
	If ! Empty(FILIAL) .And. cFil195 <> FILIAL
#IFNDEF TOP
		SM0->(DbSeek(cEmpAnt + cArqTmp->FILIAL))
		aFil := IIf( FindFunction( "FWArrFilAtu" ), FWArrFilAtu( cEmpAnt, cArqTmp->FILIAL ), {} )
#ELSE
		SM0->(DbSeek(cArqTmp->FILIAL))
		aFil := IIf( FindFunction( "FWArrFilAtu" ), FWArrFilAtu( cEmpAnt, cArqTmp->FILIAL ), {} )
#ENDiF

		If nTotGeralF <> 0 .And. cFil195 <> "" .And. mv_par32 == 1
			If nLin > 58
				nLin := cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTamanho)
			End
			nLin ++
			@ nLin,COL_PREFIXO 	PSAY STR0018 //"Total Filial"
			@ nLin ++,COL_RATEADO PSAY Trans(nTotGeralF, Tm(0, 14, 2))
			@ nLin ++,00 PSAY __PrtfatLine()
			nTotGeralF := 0
			nLin ++
		Endif

		If Len( aFil ) > 0
			@ nLin ++,00 PSay Padc(	AllTrim(RetTitle("E2_FILIAL")) + " - " + FILIAL +;
									" - " + AllTrim(aFil[6]), 80)
			@ nLin ++,00 PSAY __PrtfatLine()
		EndIf
	Endif
	If 	(mv_par13 = 1 .And. ! Empty(cCC) .And. CC <> cCC) .Or.;
		(mv_par13 = 2 .And. ! Empty(cItem) .And. ITEM <> cItem) .Or.;
		(mv_par13 = 3 .And. ! Empty(cClVl) .And. CLVL <> cClVl)
		nLin ++
	Endif

	If mv_par13 = 2 .And. mv_par24 = 1 .And. ITEM <> cItem
		@ nLin ++,00 PSay CtbSayApro("CTD") + " - " + ITEM + " - " +;
		DESCIT
		@ nLin ++,00 PSAY __PrtfatLine()
	Endif

	If mv_par13 = 3 .And. mv_par24 = 1 .And. CLVL <> cClVl
		@ nLin ++,00 PSay CtbSayApro("CTH") + " - " + CLVL + " - " +;
		DESCCL
		@ nLin ++,00 PSAY __PrtfatLine()
	Endif

	If mv_par24 = 1 .And. CC <> cCC .And. (mv_par13 = 1 .Or. mv_par14 = 2)
		@ nLin ++,00 PSay CtbSayApro("CTT") + " - " + MascaraCtb(CC,,, "","CTT") + " - " +;
		DESCCC
		If mv_par13 = 1
			@ nLin ++,00 PSAY __PrtfatLine()
		Else
			@ nLin ++,00 PSAY Repl("-", nTamanho)
		Endif
	Endif

	If 	(mv_par24 = 1 .And. NATUR <> cNatur) .Or.;
		(mv_par24 = 1 .And. CC <> cCC .And. (mv_par13 = 1 .Or. mv_par14 = 2))
		@ nLin ++,COL_TITULO PSay STR0009 + MascNat(NATUR,,, "") + " - " +; //"Natureza - "
		DESCNAT
		@ nLin ++,00 PSAY Repl("-", nTamanho)
	Endif

    If mv_par24 = 1
		@ nLin,COL_PREFIXO 		PSAY PREFIXO
		@ nLin,COL_TITULO  		PSAY NUMERO
		@ nLin,COL_PARCELA 		PSAY PARCELA
		@ nLin,COL_TIPO    		PSAY TIPO
		@ nLin,COL_FORNECEDOR 	PSAY NOMFOR
		@ nLin,COL_EMISSAO    	PSAY EMISSAO
		@ nLin,COL_VENCIMENTO 	PSAY VENCIMENTO
		@ nLin ++,COL_RATEADO PSAY Trans(RATEADO, Tm(0, 14, 2))
	Endif

	cNatur	 	:= NATUR
	cCC       	:= CC
	cItem     	:= ITEM
	cClVl     	:= ITEM
	nTotNat	+= RATEADO	
	nTotCC 		+= RATEADO	
	nTotIT 		+= RATEADO	
	nTotCL 		+= RATEADO	
	nTotGeral	+= RATEADO	
	nTotGeralF	+= RATEADO
	cDescNat	:= 	STR0009 + MascNat(NATUR,,, "") + " - " +; //"Natureza - "
					DESCNAT
	cDescCC		:= 	"Tot " + CtbSayApro("CTT") + " - " +;
					MascaraCtb(CC,,, "","CTT") + " - " + DESCCC
	cDescIt		:= 	"Tot " + CtbSayApro("CTD") + " - " +;
					ITEM + " - " + DESCIT
	cDescCl		:= 	"Tot " + CtbSayApro("CTH") + " - " +;
					CLVL + " - " + DESCCL
	
	DbSelectArea("cArqTmp")
	cFil195 := FILIAL
	DbSkip()

	lTraco := mv_par24 = 1	
	If NATUR <> cNatur .Or. 	If(mv_par13 = 1, CC <> cCC,;
								If(mv_par13 = 2, ITEM <> cItem .Or. CC <> cCC,;
								CLVL <> cClVl .Or. ITEM <> cItem .Or. CC <> cCC))
		If lTraco
			@ nLin ++,00 PSAY Repl("-", nTamanho)
			lTraco := .F.
		Endif
		If mv_par24 = 1
			@ nLin,COL_TITULO 	PSAY STR0010 + MascNat(cNatur,,, "") //"Total da Natureza - "
		Else
			@ nLin,COL_TITULO PSay cDescNat
		Endif
		@ nLin ++,COL_RATEADO PSAY Trans(nTotNat, Tm(0, 14, 2))
		@ nLin ++,00 PSAY Repl("-", nTamanho)
		nTotNat := 0.00
	Endif

	If CC <> cCC .And. (mv_par13 = 1 .Or. mv_par14 = 2)
		If lTraco
			If mv_par13 = 1
				@ nLin ++,00 PSAY __PrtfatLine()
			Else
				@ nLin ++,00 PSAY Repl("-", nTamanho)
			Endif
		Endif
		If nLin > 58
			nLin := cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTamanho)
			nLin ++
		End

		If mv_par24 = 1
			@ nLin,COL_PREFIXO 	PSAY STR0011 + CtbSayApro("CTT") + " - " +; //"Total "
								MascaraCtb(cCC,,, "","CTT")
		Else
			@ nLin,00 PSay cDescCC
		Endif
		@ nLin ++,COL_RATEADO PSAY Trans(nTotCc, Tm(0, 14, 2))
		If mv_par13 = 1
			@ nLin ++,00 PSAY __PrtfatLine()
		Else
			@ nLin ++,00 PSAY Repl("-", nTamanho)
		Endif
		nTotCC := 0.00
		If mv_par15 = 1 .And. mv_par13 = 1
			nLin := 60
		Endif
	Endif

	If ITEM <> cItem .And. (mv_par13 = 2 .Or. (mv_par14 = 2 .And. mv_par13 = 3))
		If lTraco
			If mv_par13 = 1
				@ nLin ++,00 PSAY __PrtfatLine()
			Else
				@ nLin ++,00 PSAY Repl("-", nTamanho)
			Endif
		Endif
		If nLin > 58
			nLin := cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTamanho)
			nLin ++
		End

		If mv_par24 = 1
			@ nLin,COL_PREFIXO 	PSAY STR0011 + CtbSayApro("CTD") + " - " + cItem //"Total "
		Else
			@ nLin,00 PSay cDescIt
		Endif
		@ nLin ++,COL_RATEADO PSAY Trans(nTotIt, Tm(0, 14, 2))
		If mv_par13 = 2
			@ nLin ++,00 PSAY __PrtfatLine()
		Else
			@ nLin ++,00 PSAY Repl("-", nTamanho)
		Endif
		nTotIt := 0.00
		If mv_par15 = 1 .And. mv_par13 = 2
			nLin := 60
		Endif
	Endif

	If CLVL <> cClVl .And. mv_par13 = 3
		If lTraco
			@ nLin ++,00 PSAY __PrtfatLine()
		Endif
		If nLin > 58
			nLin := cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTamanho)
			nLin ++
		End

		If mv_par24 = 1
			@ nLin,COL_PREFIXO 	PSAY STR0011 + CtbSayApro("CTH") + " - " + cClVl //"Total "
		Else
			@ nLin,00 PSay cDescCl
		Endif
		@ nLin ++,COL_RATEADO PSAY Trans(nTotCl, Tm(0, 14, 2))
		@ nLin ++,00 PSAY __PrtfatLine()
		nTotCl := 0.00
		If mv_par15 = 1 .And. mv_par13 = 3
			nLin := 60
		Endif
	Endif
EndDo

If nTotGeral <> 0
	If nTotGeralF <> 0 .And. mv_par32 == 1
		If nLin > 58
			nLin := cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTamanho)
		End
		nLin ++
		@ nLin,COL_PREFIXO 	PSAY STR0018 //"Total Filial"
		@ nLin ++,COL_RATEADO PSAY Trans(nTotGeralF, Tm(0, 14, 2))
		@ nLin ++,00 PSAY __PrtfatLine()
		nTotGeralF := 0
		nLin ++
	Endif
	If nLin > 58
		nLin := cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTamanho)
	End
	nLin ++
	@ nLin,COL_PREFIXO 	PSAY STR0012 //"Total Geral"
	@ nLin ++,COL_RATEADO PSAY Trans(nTotGeral, Tm(0, 14, 2))
	@ nLin ++,00 PSAY __PrtfatLine()
	nLin ++
Endif
       
If nLin != 80 .And. nLin < 59
	Roda(cbcont,cbtxt,Tamanho)
End

DbSelectArea("cArqTmp")
DbCloseArea()
Ferase(cArqTmp+GetDBExtension())
Ferase(cArqTmp+OrdBagExt())

If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	Ourspool(wnrel)
End

MS_FLUSH()

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSx  ³ Autor ³ Gustavo Henrique      ³ Data ³ 10/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui a perguntas no grupo de perguntas do relatorio      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ AjustaSX(cPerg)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINR195                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx(cPerg)
Local cAlias	:= Alias()
Local aHelpPor  := {}
Local aHelpSpa  := {}
Local aHelpEng  := {}
Local aPergs    := {}

Aadd( aHelpPor, 'Selecione "Sim" para que sejam         ' )
Aadd( aHelpPor, 'considerados como 100% de rateio no    ' )
Aadd( aHelpPor, 'relatório, produtos com centro de custo' )
Aadd( aHelpPor, ', item ou classe de valor preenchidos  ' )
Aadd( aHelpPor, 'no documento de entrada, ou "Não" em   ' )
Aadd( aHelpPor, 'caso contrário'                          )
                   
Aadd( aHelpSpa, 'Seleccione "Si" para que se considere  ' )
Aadd( aHelpSpa, 'en el informe como el 100% de prorrateo' )
Aadd( aHelpSpa, ', productos com centro de costos, item ' )
Aadd( aHelpSpa, 'o clase de valor ingresados en el      ' )
Aadd( aHelpSpa, 'documento de entra, o seleccione "No"  ' )
Aadd( aHelpSpa, 'en caso contrario.'                      ) 

Aadd( aHelpEng, 'Click "Yes" to consider 100% of        ' )
Aadd( aHelpEng, 'proration, products with the cost      ' )
Aadd( aHelpEng, 'center, item or value class mentioned  ' )
Aadd( aHelpEng, 'in the inflow document in the report,  ' )
Aadd( aHelpEng, 'otherwise "No".'                         )
																	   
Aadd(aPergs, {"Cons. Rateio no Produto?","¿Cons.Prorrateo Producto?","Cons.Apport. in Product?","mv_chy","N",1,0,2,"C","","mv_par31","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa})
AjustaSx1("FIN195",aPergs)	

DbSelectArea(cAlias)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Raphael Zampieri    º Data ³11.06.2008   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta perguntas da tabela SX1                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINR195                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjusteSX1()

Local aArea := GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local aRegs		:= {}
Local aTamTit   := {}  
Local nTamTitSX3:= 0       
Local cGrupoSX3	:= ""

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("A2_COD")     
nTamTitSX3	:= SX3->X3_TAMANHO
cGrupoSX3	:= SX3->X3_GRPSXG  
dbSetOrder(1)

// Verifica tamanho do campo E2_NUM e atualiza as perguntas ref. a Titulos
aTamTit := TamSX3("E2_NUM")


//            cPerg	Ordem	PergPort                   cPerSpa        cPerEng               cVar    Tipo   nTam	 1 2 3    4   cVar01  cDef01  cDefSpa1    cDefEng1    cCont01	        cVar02	   cDef02           cDefSpa2         cDefEng2   cCnt02 cVar03 cDef03   cDefSpa3  cDefEng3  	cCnt03	cVar04	cDef04  cDefSpa4  cDefEng4  cCnt04 	cVar05 	 cDef05	 cDefSpa5  cDefEng5	 cCnt05	 cF3	cGrpSxg  cPyme	 aHelpPor aHelpEng	aHelpSpa  cHelp
AAdd(aRegs,{"FIN195", "01","Do Fornecedor?"   ,"¿De Proveedor  ?","From Supplier  ?",  "MV_CH1", "C",nTamTitSX3,0,0,"G","","mv_par01","",      "",         "", 		        "",        	  "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",      "",   "SA2",   cGrupoSX3, "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FIN195", "02","Ate o Fornecedor?","¿A Proveedor  ?" ,"To Supplier  ?"  ,  "MV_CH2", "C",nTamTitSX3,0,0,"G","","mv_par02","",      "",         "",    "ZZZZZZZZZZ",          "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",      "",   "SA2",   cGrupoSX3, "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FIN195", "03","Do Titulo ?"      ,"?De Titulo ?"    ,"From Bill ?"     ,  "MV_CH3", "C",aTamTit[1],0,0,"G","","mv_par03","",      "",         "", 		        "",        	  "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",      "",   "",            , "S",     "",      "",        "",     ""})
AAdd(aRegs,{"FIN195", "04","Ate o Titulo ?"   ,"?A Titulo ?"     ,"To Bill ?"       ,  "MV_CH4", "C",aTamTit[1],0,0,"G","","mv_par04","",      "",         "",    "ZZZZZZZZZZ",          "",        "",              "",              "",       "",    "",   "",        "",      "",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",      "",   "",               , "S",     "",      "",        "",     ""})
If SX1->(dbSeek(Padr("FIN195",Len(SX1->X1_GRUPO))+"13"))
	If SX1->X1_DEF04!="Natureza - "
		RecLock("SX1",.F.)
		SX1->X1_DEF04:=STR0009
		SX1->X1_DEFSPA4:=STR0009
		SX1->X1_DEFENG4:=STR0009
	EndIf
Endif 


//AAdd(aRegs,{"FIN195", "13","Nivel Gerencial ?","¿Nivel de gestion ?"     ,"Management Level ?"       ,  "MV_CHD", "N",1,0,1,"C","","mv_par13" ,"Centro de Custo",      "Centro de Costo",         "Cost Center",    "ZZZZZZZZZZ",          "",        "Item Contabil",              "Item Contable",              "Accounting Item",       "",    "",   "Classe de Valor",        "Clase de Valor",      "Value Class",       "",     "",    "",      "",        "",      "",     "",      "",     "",       "",      "",   "",               , "S",     "",      "",        "",     ""})


ValidPerg(aRegs,"FIN195",.T.)

// Gestão Corporativa - Início
If !MsSeek(PadR("FIN195",Len(SX1->X1_GRUPO))+"32")
	//Pergunta 32 - Seleciona Filiais ?
	aHelpPor := {"Escolha Sim se deseja selecionar ","as filiais. ","(Esta pergunta somente terá efeito em ","ambiente TOTVSDBACCESS (TOPCONNECT) / ","TReport)"}
	aHelpSpa := {"La opción Sí, permite seleccionar ","las sucursales. ","(Esta pregunta solo tendra efecto en el ","entorno TOTVSDBACCESS (TOPCONNECT) / ","TReport)"}
	aHelpEng := {"Enter Yes if you want to select ","the branches. ","(This question affects TOTVSDBACCESS ","(TOPCONNECT) / TReport environment only)"}
	PutSx1( "FIN195", "32", "Seleciona Filiais?" ,"¿Selecciona sucursales?" ,"Select Branches?","MV_CHZ","N",1,0,2,"C","","","","S","mv_par32","Sim","Si ","Yes","","Nao","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P.FIN19532.",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

Return
// Gestão Corporativa - Fim

RestArea( aArea )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AdmAbreSM0³ Autor ³ Orizio                ³ Data ³ 22/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna um array com as informacoes das filias das empresas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AdmAbreSM0()
	Local aArea			:= SM0->( GetArea() )
	Local aAux			:= {}
	Local aRetSM0		:= {}
	Local lFWLoadSM0	:= FindFunction( "FWLoadSM0" )
	Local lFWCodFilSM0 	:= FindFunction( "FWCodFil" )

	If lFWLoadSM0
		aRetSM0	:= FWLoadSM0()
	Else
		DbSelectArea( "SM0" )
		SM0->( DbGoTop() )
		While SM0->( !Eof() )
			aAux := { 	SM0->M0_CODIGO,;
						IIf( lFWCodFilSM0, FWGETCODFILIAL, SM0->M0_CODFIL ),;
						"",;
						"",;
						"",;
						SM0->M0_NOME,;
						SM0->M0_FILIAL }

			aAdd( aRetSM0, aClone( aAux ) )
			SM0->( DbSkip() )
		End
	EndIf

	RestArea( aArea )
Return aRetSM0

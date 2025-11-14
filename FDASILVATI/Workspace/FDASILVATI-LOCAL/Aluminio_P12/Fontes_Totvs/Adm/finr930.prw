#INCLUDE "finr930.ch"
#INCLUDE "Protheus.ch"
 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³finr930   º Autor ³ Nilton Pereira     º Data ³  22/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relacao de titulos aglutinados (pis, cofins e csll).       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Financeiro                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function finr930()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1      := STR0001 //"Imprime relacao de titulos a pagar de impostos "
Local cDesc2      := STR0002 //"(Pis, Cofins e Csll), exibindo os titulos que "
Local cDesc3      := STR0003 //"originaram aglutinacao e o titulo aglutinador."
Local cPict       := ""
Local titulo      := STR0004 //"Aglutinacao de Impostos a Pagar"
Local titulo0     := ""
Local nLin        := 80
Local Cabec0      := "" 
Local Cabec1      := "" 
Local Cabec2      := ""
Local imprime		:= .T.

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 210
Private tamanho      := "G"
Private nomeprog     := "finr930"
Private nTipo        := 18
Private aReturn      := { STR0005, 1, STR0006, 2, 2, 1, "", 1}  //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "finr930"
Private cString      := "SE5"
Private cPerg			:= "FIN930"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey (VK_F12,{|a,b| AcessaPerg(cPerg,.T.)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                  ³
//³ mv_par01		 // Do Processo?                        ³
//³ mv_par02		 // Ate Processo?                       ³
//³ mv_par03		 // De Emissao?                         ³
//³ mv_par04		 // Ate Emissao?                        ³
//³ mv_par05		 // Selecionar Filiais ?                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()
Pergunte(cPerg,.F.)

dbSelectArea("SE5")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,,.F.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| Fr930Imp(Cabec0,Cabec1,Cabec2,Titulo,Titulo0,nLin) },Titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³Fr930Imp  º Autor ³ Nilton Pereira     º Data ³  22/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Fr930Imp(Cabec0,Cabec1,Cabec2,Titulo,Titulo0,nLin)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cArqTRB		:= ""                         
Local nValSub		:= 0
Local nValTot		:= 0
Local aCamposSE5	:= {}      
Local cProcesso		:= ""
Local lQuebraPro	:= .T.
Local cChaveAGP		:= ""
Local nTamProc		:= TamSX3( "E5_AGLIMP"  )[1]
Local nTamNat 		:= TamSX3( "E5_NATUREZ" )[1]
Local nTamTipo		:= TamSX3( "E5_TIPO"    )[1]
Local nTamCF		:= TamSX3( "E5_CLIFOR"  )[1]
Local nTamLoja  	:= TamSX3( "E5_LOJA"    )[1]  
Local cCodRet       := ""
Local nCol			:= TamSX3( "E5_FILIAL"  )[1] + 1 

Local cCabA := ""
Local cCabB := ""
Local cCabC := ""
Local cCabD := ""
Local nCabA := 0
Local nCabB := 0
Local nCabC := 0
Local nCabD := 0

#IFDEF TOP
	Local nX:= 1
#ENDIF

Local aSelFil := {}
Local nC := 0
Local lPrtFil
Local cFilialAtu := cFilAnt
Local aAreaSM0
Local lGestao   := ( FWSizeFilial() > 2 )
Local lSE5Excl  := Iif( lGestao, FWModeAccess("SE5",1) == "E", FWModeAccess("SE5",3) == "E")
Local aSM0 := {}
Local aFilAux := {}

Private cUniao   := PADR(GetMV("MV_UNIAO"),Len(SA2->A2_COD))     
Private cNatPis  := GetMv("MV_PISNAT",.F.,"PIS")
Private cNatCof  := GetMv("MV_COFINS",.F.,"COF")
Private cNatCsl  := GetMv("MV_CSLL",.F.,"CSL")
Private cNatIrf  := &(GetMv("MV_IRF"))

titulo0 := STR0008 + " (" + STR0022	+ ")"	//"Relação de Titulos Movimentados por Aglutinação ### (Filiais selecionadas para o relatorio)"
//Cabec0 := "Código         Empresa                                      Unidade de Negócio           Filial"

#IFDEF TOP
	If mv_par05 == 1
		If lSE5Excl
			aAreaSM0 := SM0->(GetArea())
			If lGestao .And. FindFunction("FwSelectGC")
				aSelFil := FwSelectGC()
			Else
				aSelFil := AdmGetFil(.F.,.F.,"SE5")
			Endif
			RestArea(aAreaSM0)

			If Empty( aSelFil )
				aAdd( aSelFil , cFilAnt )
			EndIf
		Else
			mv_par05 := 2
		EndIf
	Endif

	If mv_par05 == 1
		aSort(aSelFil)
		aSM0 := FWLoadSM0()
		nTamEmp := Len(FWSM0LayOut(,1))
		nTamUnNeg := Len(FWSM0LayOut(,2))
		cCabA := PadR(STR0018,Max(Len(STR0018),20) + 1) //"Código"
		cCabB := PadR(STR0019,Max(Len(STR0019),60) + 1) //"Empresa"
		cCabC := PadR(STR0020,Max(Len(STR0020),60) + 1) //"Unidade de Negócio"
		cCabD := PadR(STR0021,Max(Len(STR0021),60) + 1) //"Filial"
		nCabA := Len(cCabA)
		nCabB := nCabA + Len(cCabB)
		nCabC := nCabB + Len(cCabC)
		nCabD := nCabC + Len(cCabD)
		Cabec0 := cCabA+cCabB+cCabC+cCabD
		For nC := 1 To Len(aSelFil)
			If nLin > 58
				nLin := cabec(titulo0,cabec0,"",nomeprog,tamanho,GetMv("MV_COMP"))
				nLin++
			EndIf
			nLinha := Ascan(aSM0,{|sm0|,sm0[SM0_CODFIL] == aSelFil[nC] .And. sm0[SM0_GRPEMP] == cEmpAnt})
			If nLinha > 0
				cFilSel := Substr(aSM0[nLinha,SM0_CODFIL],1,nTamEmp)
				cFilSel += " "
				cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + 1,nTamUnNeg)
				cFilSel += " "
				cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + nTamUnNeg + 1)
				@ nLin,0 PSAY cFilSel
				@ nLin,nCabA PSAY aSM0[nLinha,SM0_DESCEMP]
				@ nLin,nCabB PSAY aSM0[nLinha,SM0_DESCUN]
				@ nLin++,nCabC PSAY aSM0[nLinha,SM0_NOMRED]
			Endif
		Next
		nLin := 80
	Else
		aSelFil := {cFilAnt}
	EndIf
#ENDIF

For nC := 1 To Len(aSelFil) Step 1
	cFilAnt := aSelFil[nC]

	//Evita a duplicidade de dados na gestão corporativa com a filial parcialmente compartilhada
	If aScan( aFilAux , xFilial( "SE5" ) ) > 0
		Loop
	EndIf

	lPrtFil := .T.
	cArqTRB		:= ""                         
	nValSub		:= 0
	nValTot		:= 0
	aCamposSE5	:= {}      
	cProcesso		:= ""
	lQuebraPro	:= .T.
	cChaveAGP		:= ""
	cCodRet       := ""
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta estrutura do arquivo temporario (CodeBase)                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCamposSE5	:= {	    {"FILIAL"   ,"C",TamSx3("E5_FILIAL") [1] ,0 },;
							{"PREFIXO"  ,"C",TamSx3("E5_PREFIXO") [1] ,0 },;
				   			{"NUM"		,"C",TamSx3("E5_NUMERO")  [1] ,0 },;
							{"PARCELA"	,"C",TamSx3("E5_PARCELA") [1] ,0 },;
							{"TIPO"		,"C",TamSx3("E5_TIPO")    [1] ,0 },;
							{"CODIGO"	,"C",TamSx3("E5_CLIFOR")  [1] ,0 },;
							{"LOJA"	   ,"C",TamSx3("E5_LOJA")    [1] ,0 },;
							{"NOMEFOR"	,"C",TamSx3("E2_NOMFOR")  [1] ,0 },;
							{"EMISSAO"	,"D",TamSx3("E5_DTDIGIT") [1] ,0 },;
							{"VENCTO"	,"D",TamSx3("E5_VENCTO")  [1] ,0 },;
							{"PROCESSO"	,"C",TamSx3("E5_AGLIMP")  [1] ,0 },;
							{"NATUREZA"	,"C",TamSx3("E5_NATUREZ") [1] ,0 },;
							{"CODRET"	,"C",TamSx3("E2_CODRET") [1] ,0 },;
							{"VALOR"	   ,"N",TamSx3("E5_VALOR")   [1] ,2 },;
							{"GERADOR"	,"C",1,0 }}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o arquivo temporario com a soma dos titulos das filiais       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cArqTRB := CriaTrab( aCamposSE5 )
	dbUseArea( .T.,, cArqTRB, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )  
	IndRegua("TRB",cArqTRB,"PROCESSO+CODRET+NATUREZA+GERADOR+PREFIXO+NUM+PARCELA+TIPO",,,)
	dbSetIndex( cArqTRB+OrdBagExt())
	
	#IFDEF TOP //Processa filtro para TopConnect
	                                                                     
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta condicao de query para execucao no SE5.                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		cQuery := "SELECT A2_COD CODIGO,A2_LOJA LOJA,A2_NOME NOMEFOR,E5_PREFIXO PREFIXO,"
		cQuery += "E5_NUMERO NUM,E5_PARCELA PARCELA,E5_TIPO TIPO,E5_DTDIGIT EMISSAO,E5_VENCTO VENCTO,"
		cQuery += "E5_VALOR VALOR,E5_AGLIMP PROCESSO, E5_NATUREZ NATUREZA, "
		cQuery += "E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_FORNECE,E2_LOJA, E2_EMISSAO, E2_CODRET CODRET, E2_FILIAL FILIAL "
		cQuery += "FROM " + RetSqlName("SE5")+" SE5 "
		cQuery += "INNER JOIN " + RetSqlName("SE2")+ " SE2 ON "
		cQuery += " SE5.E5_FILIAL = SE2.E2_FILIAL"
		cQuery += " AND SE5.E5_PREFIXO = SE2.E2_PREFIXO"
		cQuery += " AND SE5.E5_NUMERO  = SE2.E2_NUM"
		cQuery += " AND SE5.E5_PARCELA = SE2.E2_PARCELA"
		cQuery += " AND SE5.E5_TIPO    = SE2.E2_TIPO,"
		cQuery += 		    RetSqlName("SA2")+" SA2 "
		cQuery += " WHERE SA2.A2_FILIAL   = '" + xFilial("SA2") + "'"
	
		cQuery += " AND SE5.D_E_L_E_T_  <> '*' "
		cQuery += " AND SA2.D_E_L_E_T_  <> '*' "
		cQuery += " AND SE2.D_E_L_E_T_  <> '*' "
		cQuery += " AND SE5.E5_SITUACA  <> 'C' "
		cQuery += " AND SE5.E5_CLIFOR  =  SA2.A2_COD"
		cQuery += " AND SE5.E5_LOJA	  =  SA2.A2_LOJA"
		cQuery += " AND SE5.E5_DATA  between '" + DTOS(mv_par03)  + "' AND '" + DTOS(mv_par04) + "'"
		cQuery += " AND SE5.E5_TIPODOC IN ('VL','BA','CP','V2') "
		cQuery += " AND SE5.E5_AGLIMP <> '"+Space(Len(SE5->E5_AGLIMP))+"' "
		cQuery += " AND SE5.E5_AGLIMP>='"+mv_par01+"' "
		cQuery += " AND SE5.E5_AGLIMP<='"+mv_par02+"' "
		cQuery += " AND SE5.E5_TIPO IN ('"+MVPAGANT+"','"+MV_CPNEG+"','"+MVISS+"','"+MVTAXA+"','"+MVTXA+"','"+MVINSS +"','SES') "
		cQuery := ChangeQuery(cQuery)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera temporario com o resultado da query do SE5                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TR1', .F., .T.)
		TcSetField("TR1","EMISSAO"   ,"D", 08,0) 
		TcSetField("TR1","E2_EMISSAO","D", 08,0)
		TcSetField("TR1","VENCTO"    ,"D", 08,0)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta condicao de query para execucao no SE2.                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		cQuery := "SELECT A2_COD CODIGO,A2_LOJA LOJA,A2_NOME NOMEFOR,E2_PREFIXO PREFIXO, "
		cQuery += "E2_NUM NUM,E2_NUM PROCESSO,E2_PARCELA PARCELA,E2_TIPO TIPO,E2_EMISSAO EMISSAO, "
		cQuery += "E2_VENCTO VENCTO,E2_VALOR VALOR,E2_NATUREZ NATUREZA,E2_CODRET CODRET, E2_FILIAL FILIAL "
		cQuery += "FROM "+RetSqlName("SE2")+" SE2,"
		cQuery +=         RetSqlName("SA2")+" SA2 "
		cQuery += "WHERE SE2.D_E_L_E_T_ <> '*' AND SA2.D_E_L_E_T_ <> '*' "
		cQuery += "AND SE2.E2_FILIAL = '" + xFilial("SE2") + "' "
		cQuery += "AND SA2.A2_FILIAL = '" + xFilial("SA2") + "' "
		cQuery += "AND SE2.E2_FORNECE = SA2.A2_COD "
		cQuery += "AND SE2.E2_LOJA = SA2.A2_LOJA "
		cQuery += "AND SE2.E2_FORNECE LIKE '"+Alltrim(cUniao)+"%' "
		cQuery += "AND SE2.E2_TIPO IN "+ FORMATIN(MVTAXA,,3)+" "
		cQuery += "AND SE2.E2_SALDO > 0 "
		cQuery += "AND (SE2.E2_NATUREZ LIKE '"+ cNatPIS +"%' "
		cQuery += "OR SE2.E2_NATUREZ LIKE '"+ cNatCOF +"%' "
		cQuery += "OR SE2.E2_NATUREZ LIKE '"+ cNatIRF +"%' "	
		cQuery += "OR SE2.E2_NATUREZ LIKE '"+ cNatCSL +"%' ) "
		cQuery += "AND SE2.E2_EMISSAO between '" + DTOS(mv_par03)  + "' AND '" + DTOS(mv_par04) + "'"
		cQuery += "AND SE2.E2_NUM>='"+mv_par01+"' "
		cQuery += "AND SE2.E2_NUM<='"+mv_par02+"' "
		cQuery += "AND (SE2.E2_NUMTIT LIKE 'FINA378%' " 
		cQuery += "OR SE2.E2_NUMTIT LIKE 'FINA376%' "
		cQuery += "OR SE2.E2_NUMTIT LIKE 'FINA381%') 	
		cQuery := ChangeQuery(cQuery)        
		                                     
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera temporario com o resultado da query do SE2                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TR2', .F., .T.)
		TcSetField("TR2","EMISSAO"   ,"D", 08,0)
		TcSetField("TR2","VENCTO"    ,"D", 08,0)
	
	#ELSE	//Processa filtro CodeBase
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A fun‡„o SomaAbat reabre o SE2 com outro nome pela ChkFile, pois ³
		//³ o filtro do SE2, desconsidera os abatimentos							|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SomaAbat("","","","P")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Filtra arquivo SE5 conforme condicoes parametrizadas                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SE5")
		dbSetOrder(1)
		cChaveSE5 := IndexKey()
		cIndexSE5 := CriaTrab(nil,.f.)
		IndRegua("SE5",cIndexSE5,cChaveSE5,,FR930IndR(.T.),STR0007) //"Selecionando Registros..."
		nIndexSE5 := RetIndex("SE5")
		dbSetIndex(cIndexSE5+OrdBagExt())
		dbSetOrder(nIndexSE5+1)
		dbSeek(xFilial("SE5"))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Filtra arquivo SE2 conforme condicoes parametrizadas                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SE2")
		dbSetOrder(1)
		cChaveSE2 := IndexKey()
		cIndexSE2 := CriaTrab(nil,.f.)
		IndRegua("SE2",cIndexSE2,cChaveSE2,,FR930IndR(.F.),STR0007) //"Selecionando Registros..."
		nIndexSE2 := RetIndex("SE2")
		dbSetIndex(cIndexSE2+OrdBagExt())
		dbSetOrder(nIndexSE2+1)
		dbSeek(xFilial("SE2"))
	
	#ENDIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava TRB com os arquivos resultates do filtro do SE5 e SE2         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF TOP 
		
		TR2->( dbGotop() )
		Do While TR2->( !EoF() )
	
			RecLock("TRB",.T.)
				TRB->FILIAL		:= TR2->FILIAL	   
				TRB->CODIGO		:= TR2->CODIGO
				TRB->LOJA		:= TR2->LOJA
				TRB->NOMEFOR	:= TR2->NOMEFOR
				TRB->PREFIXO	:= TR2->PREFIXO
				TRB->NUM		:= TR2->NUM
				TRB->PARCELA	:= TR2->PARCELA
				TRB->TIPO		:= TR2->TIPO
				TRB->EMISSAO	:= TR2->EMISSAO
				TRB->PROCESSO	:= TR2->PROCESSO
				TRB->NATUREZA	:= TR2->NATUREZA 
				TRB->VALOR		:= TR2->VALOR   
				TRB->VENCTO		:= TR2->VENCTO 
				TRB->GERADOR	:= "2"
				TRB->CODRET		:= TR2->CODRET		
			TRB->( MsUnlock() )
	                   
			cChaveAGP := PadR( TR2->PROCESSO, nTamProc ) + TR2->NATUREZA + TR2->TIPO + TR2->CODIGO + TR2->LOJA + TR2->CODRET
	
			TR1->( dbGoTop() )
			Do While TR1->( !EoF() )           
	
				// Somente grava o TX aglutinado se corresponder ao titulo aglutinador
				If PadR( TR1->PROCESSO, nTamProc ) + TR1->NATUREZA + TR1->TIPO + TR1->CODIGO + TR1->LOJA + TR1->CODRET  == cChaveAGP
				    
						If	RecLock("TRB",.T.)
								TRB->FILIAL		:= TR1->FILIAL					
								TRB->CODIGO		:= TR1->CODIGO
								TRB->LOJA		:= TR1->LOJA
								TRB->NOMEFOR	:= TR1->NOMEFOR
								TRB->PREFIXO	:= TR1->PREFIXO
								TRB->NUM		:= TR1->NUM
								TRB->PARCELA	:= TR1->PARCELA
								TRB->TIPO		:= TR1->TIPO
								TRB->EMISSAO	:= TR1->E2_EMISSAO
								TRB->PROCESSO	:= TR1->PROCESSO
								TRB->NATUREZA	:= TR1->NATUREZA 
								TRB->VALOR		:= TR1->VALOR   
								TRB->VENCTO		:= TR1->VENCTO 
								TRB->GERADOR	:= "5"
								TRB->CODRET		:= TR1->CODRET //RetCodRet(TR1->(PREFIXO+NUM+PARCELA+TIPO+CODIGO+LOJA))
							TRB->( MsUnlock() ) 
						EndIf 			
				EndIf		
				TR1->(dbSkip())	
				
			EndDo
			TR2->( dbSkip() )
	
		EndDo	       
	
	#ELSE
		dbSelectArea("SE2")
		dbGotop()
		While !EOF()
			RecLock("TRB",.T.)
				TRB->CODIGO		:= SE2->E2_FORNECE
				TRB->LOJA		:= SE2->E2_LOJA
				TRB->NOMEFOR	:= SE2->E2_NOMFOR
				TRB->PREFIXO	:= SE2->E2_PREFIXO
				TRB->NUM		:= SE2->E2_NUM
				TRB->PARCELA	:= SE2->E2_PARCELA
				TRB->TIPO		:= SE2->E2_TIPO
				TRB->EMISSAO	:= SE2->E2_EMISSAO
				TRB->PROCESSO	:= SE2->E2_NUM
				TRB->NATUREZA	:= SE2->E2_NATUREZ
				TRB->VALOR		:= SE2->E2_VALOR   
				TRB->VENCTO		:= SE2->E2_VENCTO 
				TRB->GERADOR	:= "2"
				TRB->CODRET		:= SE2->E2_CODRET
			MsUnlock() 
	
			cChaveAGP := PadR( SE2->E2_NUM, nTamProc ) + SE2->( E2_NATUREZ + E2_TIPO + E2_FORNECE + E2_LOJA )
			
			dbSelectArea("SE5")
			dbGotop()
			While !EOF()
	
				// Somente grava o TX aglutinado se corresponder ao titulo aglutinador
				If PadR( SE5->E5_AGLIMP, nTamProc ) + SE5->( E5_NATUREZ + E5_TIPO + E5_CLIFOR + E5_LOJA ) == cChaveAGP
		
					RecLock("TRB",.T.)
						TRB->CODIGO		:= SE5->E5_CLIFOR
						TRB->LOJA		:= SE5->E5_LOJA
						TRB->NOMEFOR	:= SE5->E5_BENEF
						TRB->PREFIXO	:= SE5->E5_PREFIXO
						TRB->NUM		:= SE5->E5_NUMERO
						TRB->PARCELA	:= SE5->E5_PARCELA
						TRB->TIPO		:= SE5->E5_TIPO
						TRB->EMISSAO	:= SE5->E5_DTDIGIT
						TRB->PROCESSO	:= SE5->E5_AGLIMP
						TRB->NATUREZA	:= SE5->E5_NATUREZ
						TRB->VALOR		:= SE5->E5_VALOR   
						TRB->VENCTO		:= SE5->E5_DATA 
						TRB->GERADOR	:= "5"
						TRB->CODRET		:= RetCodRet(SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA))
					MsUnlock() 
				
				EndIf
					
				dbSelectArea("SE5")
				dbSkip()
			EndDo	       
			
			dbSelectArea("SE2")
			dbSkip()
		EndDo	       
	#ENDIF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seta a regua com a quantidade de arquivos resultantes               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetRegua(TRB->(RecCount()))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apaga arquivos temporarios gerados no filtro                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFDEF TOP        
		TR1->(dbCloseArea())
		TR2->(dbCloseArea())
	#ENDIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta cabec e titulo conforme ordem selecionada                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	titulo      := STR0008 //"Relação de Titulos Movimentados por Aglutinação"
	
	If TamSX3( "E5_FILIAL"  )[1] > 2 //Gestao Corporativa
		Cabec1		:= Padr(STR0016,nCol+1)
		Cabec1      += STR0009 //"Prf. Num.   Pc.Tipo  Cd.For.Lj Nome Fornecedor      Nat.       Dt.Emissao Dt.Vencto.  Cod.Ret.           Valor"
	Else
		Cabec1		:= Padr(STR0017,nCol+1)
		Cabec1      += STR0009 //"Prf. Num.   Pc.Tipo  Cd.For.Lj Nome Fornecedor      Nat.       Dt.Emissao Dt.Vencto.  Cod.Ret.           Valor"
	Endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa o arquivo temporario gerado efetuando a impressao          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TRB")
	dbGoTop()
	cProcesso := TRB->PROCESSO
	While !EOF()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o cancelamento pelo usuario...                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lAbortPrint
			@nLin,00 PSAY STR0010 //"*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		If lPrtFil .And. mv_par05 == 1
			If nLin > 58
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 8
			Endif
			nLin += 2
			@nLin,0 PSAY STR0021 + " " + cFilAnt
			nLin++
			lPrtFil := .F.
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao do cabecalho do relatorio. . .                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > 58
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Incrementa regua de processamento                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IncRegua(TRB->(PREFIXO+NUM+PARCELA+TIPO))
		
	//	cProcesso := TRB->PROCESSO
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime a quebra por processo                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If lQuebraPro == .T.
			lQuebraPro := .F.
			nLin    := nLin + 1
			@nLin,000 PSAY __PrtThinLine()
			nLin    := nLin + 1
			@nLin, 001 PSAY STR0011 + TRB->PROCESSO  //"Processo : "
			nLin    := nLin + 1
			@nLin,000 PSAY __PrtThinLine()
			nLin    := nLin + 2
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime primeiro titulo aglutinado                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		@nLin, 001 PSAY STR0012 //"Titulo Aglutinado : "
		nLin    := nLin + 1  
	   	@nLin, 001      PSAY TRB->FILIAL
		@nLin, nCol+001 PSAY TRB->PREFIXO
		@nLin, nCol+005 PSAY TRB->NUM
		@nLin, nCol+015 PSAY TRB->PARCELA
		@nLin, nCol+020 PSAY TRB->TIPO
		@nLin, nCol+025 PSAY TRB->CODIGO
		@nLin, nCol+036 PSAY TRB->LOJA
		@nLin, nCol+041 PSAY Substr(TRB->NOMEFOR,1,20)
		@nLin, nCol+062 PSAY TRB->NATUREZA
		@nLin, nCol+073 PSAY TRB->EMISSAO
		@nLin, nCol+084 PSAY TRB->VENCTO
		@nLin, nCol+096 PSAY TRB->CODRET
		@nLin, nCol+105 PSAY TRB->VALOR PICTURE Tm(TRB->VALOR ,15)
		nLin    := nLin + 2
		@nLin, 001 PSAY STR0013 //"Titulos Baixados  : "
		nLin    := nLin + 1
		
		TRB->(DbSkip())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa todas as baixas que geraram a aglutinacao                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		DbSelectArea("TRB")
		While !Eof() .And. cProcesso == TRB->PROCESSO  .And. TRB->GERADOR <> "2"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao do cabecalho do relatorio. . .                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLin > 58
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 8
			Endif    
		   	@nLin, 001      PSAY TRB->FILIAL
			@nLin, nCol+001 PSAY TRB->PREFIXO
			@nLin, nCol+005 PSAY TRB->NUM
			@nLin, nCol+015 PSAY TRB->PARCELA
			@nLin, nCol+020 PSAY TRB->TIPO
			@nLin, nCol+025 PSAY TRB->CODIGO
			@nLin, nCol+036 PSAY TRB->LOJA
			@nLin, nCol+041 PSAY Substr(TRB->NOMEFOR,1,20)
			@nLin, nCol+062 PSAY TRB->NATUREZA
			@nLin, nCol+073 PSAY TRB->EMISSAO
			@nLin, nCol+084 PSAY TRB->VENCTO
			@nLin, nCol+096 PSAY TRB->CODRET
			@nLin, nCol+105 PSAY TRB->VALOR PICTURE Tm(TRB->VALOR ,15)
	
			nLin    := nLin + 1
			nValSub += TRB->VALOR
			DbSkip()
		Enddo
		nLin    := nLin + 1
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso seja outro processo, efetua a quebra e imprime o sub-total     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cProcesso <> TRB->PROCESSO
			lQuebraPro := .T.
			@nLin, 067 PSAY STR0014 + cProcesso + " :"  //"Sub-Total (Processo) "
			@nLin, nCol+105 PSAY nValSub PICTURE Tm(TRB->VALOR ,15)
			nLin       := nLin + 1
			nValTot    += nValSub
			nValSub    := 0
			cProcesso := TRB->PROCESSO
		Endif
	Enddo       
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime totalizar do relatorio. . .                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nValTot > 0
		nLin    := nLin + 1 
		@nLin,000 PSAY __PrtThinLine()
		nLin    := nLin + 1 
		@nLin, 083 PSAY STR0015 //"Total Geral :"
		@nLin, nCol+105 PSAY nValTot PICTURE Tm(TRB->VALOR ,15)		
		nLin    := nLin + 1 
		@nLin,000 PSAY __PrtThinLine()
		nLin    := nLin + 1              
	Endif
			   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua limpeza dos filtros e dos arquivos temporarios...            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	#IFNDEF TOP
		dbSelectArea("SE5")
		dbClearFil()
		RetIndex( "SE5" )
		If !Empty(cIndexSE5)
			FErase(cIndexSE5+OrdBagExt())
		Endif
		dbSetOrder(1)
		dbSelectArea("SE2")
		dbClearFil()
		RetIndex( "SE2" )
		If !Empty(cIndexSE2)
			FErase(cIndexSE2+OrdBagExt())
		Endif
		dbSetOrder(1)
		
		TRB->(dbCloseArea())
		fErase( cArqTRB + GetDBExtension() )
		fErase( cArqTRB + OrdBagExt() )
	#ELSE
		dbSelectArea("SE2")
		dbCloseArea()
		ChKFile("SE2")
		dbSelectArea("SE2")
		dbSetOrder(1)
		dbSelectArea("SE5")
		dbCloseArea()
		ChKFile("SE5")
		dbSelectArea("SE5")
		dbSetOrder(1)
		TRB->(dbCloseArea())
	#ENDIF

	aAdd( aFilAux , xFilial( "SE5" ) )
Next

cFilAnt := cFilialAtu

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()
aSize( aFilAux , 0 )
aFilAux := Nil

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetCodRet ºAutor  ³Mauricio Pequim Jr. º Data ³  20/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Localizo no SE2 o codigo de retencao do titulo que foi     º±±
±±º          ³ baixado pela aglutinacao                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Finr930                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RetCodRet(cChave)

Local aArea		:= GetArea()
Local cCodRet	:= ""

dbSelectArea("__SE2")
__SE2->(dbSetOrder(1))	
If __SE2->(MsSeek(xFilial("SE2")+cChave))	
	cCodRet := __SE2->E2_CODRET
Endif

RestArea(aArea)

Return cCodRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FR930IndR ºAutor  ³Nilton Pereira      º Data ³  02/24/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta expressao de filtro a ser executado pela Indregua.   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Funcao Principal                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#IFNDEF TOP
	Static Function FR930IndR(lSE5)
	
	Local cFiltro    
	If lSE5
		cFiltro := "DTOS(E5_DATA)>='"+Dtos(mv_par03)+"'.And."
		cFiltro += "DTOS(E5_DATA)<='"+Dtos(mv_par04)+"'.And."
		cFiltro += "E5_TIPODOC $ 'VL#BA#CP#V2'.And."
		cFiltro += "E5_SITUACA <> 'C'.And."		
		cFiltro += "!Empty(E5_AGLIMP) .And."                 
		cFiltro += "E5_AGLIMP>='"+mv_par01+"'.And."
		cFiltro += "E5_AGLIMP<='"+mv_par02+"'.And."
		cFiltro += "(E5_TIPO $	'"+MVPAGANT+"/"+MV_CPNEG+"/"+MVISS+"/"+MVTAXA+"/"+MVTXA+"/"+MVINSS +"/SES')"
	Else
		cFiltro := "DTOS(E2_EMISSAO)>='"+Dtos(mv_par03)+"'.And."
		cFiltro += "DTOS(E2_EMISSAO)<='"+Dtos(mv_par04)+"'.And."
		cFiltro += "Alltrim(cUniao) $ E2_FORNECE .And."   
		cFiltro += FORMATIN(MVTAXA,,3)+" $ E2_TIPO .And. "
		cFiltro += "E2_SALDO > 0.And."
		cFiltro += "E2_NUM >= '"+mv_par01+"'.And."
		cFiltro += "E2_NUM <= '"+mv_par02+"'.And."    
		cFiltro += "(('"+cNatPis +"'$E2_NATUREZ).or."
		cFiltro += "('"+cNatCof +"'$E2_NATUREZ).or."
		cFiltro += "('"+cNatCsl +"'$E2_NATUREZ)) "
		cFiltro += ".And. 'FINA378' $ E2_NUMTIT "
		cFiltro += ".or. 'FINA381' $ E2_NUMTIT "
	Endif 

	Return cFiltro
#ENDIF 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³TOTVS               º Data ³  20/06/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza o pergunte FIN930 utilizado pelo relatório        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Finr930                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aHelpSpa:={}
Local aHelpPor:={}
Local aHelpEng:={}
Local aArea 	:= GetArea()
Local aAreaSX1 := SX1->(GetArea())

// Perguntas 1 e 2 = "De/Até Processo"
DbSelectarea("SX1")
SX1->(DbSetOrder(1))
If SX1->(DbSeek(PadR("FIN930",Len(SX1->X1_GRUPO)) + "01"))
	While !SX1->(Eof()) .And. SX1->X1_GRUPO == PadR("FIN930",Len(SX1->X1_GRUPO))
		If SX1->X1_ORDEM $ '01/02'
			RecLock("SX1",.F.)
			SX1->X1_TAMANHO := 9
			SX1->(MsUnlock())
		EndIf
	SX1->(DbSkip())
	EndDo
Endif

SX1->(RestArea(aAreaSX1))

If !MsSeek(PadR("FIN930",Len(SX1->X1_GRUPO))+"05")
	//Pergunta 05 - Seleciona Filiais ?
	aHelpPor := {"Escolha Sim se deseja selecionar ","as filiais. ","(Esta pergunta somente terá efeito em ","ambiente TOTVSDBACCESS (TOPCONNECT) / ","TReport)"}
	aHelpSpa := {"La opción Sí, permite seleccionar ","las sucursales. ","(Esta pregunta solo tendra efecto en el ","entorno TOTVSDBACCESS (TOPCONNECT) / ","TReport)"}
	aHelpEng := {"Enter Yes if you want to select ","the branches. ","(This question affects TOTVSDBACCESS ","(TOPCONNECT) / TReport environment only)"}
	PutSx1( "FIN930", "05", "Seleciona Filiais?" ,"¿Selecciona sucursales?" ,"Select Branches?","MV_CH5","N",1,0,2,"C","","","","S","mv_par05","Sim","Si ","Yes","","Nao","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P.FIN93005.",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

RestArea(aArea)

Return

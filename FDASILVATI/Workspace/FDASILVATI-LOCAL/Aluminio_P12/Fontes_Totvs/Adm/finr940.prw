#INCLUDE "PROTHEUS.CH"
#INCLUDE "FINR940.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FINR940	³ Autor ³ Nilton Pereira        ³ Data ³ 02.08.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relacao de titulos a receber com rentencao PIS/Cofins/CSLL ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FINR940(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FINR940()

Local cDesc1    := STR0001 //"Imprime a relacao dos titulos a receber que sofreram retencao de Impostos"
Local cDesc2    := ""
Local cDesc3    := ""
Local wnrel
Local cString   := "SE1" //Contas a Receber
Local nRegEmp   := SM0->(RecNo())
Local aTam	    := TAMSX3("E1_NUM")
Local aArea01 := GetArea()

Private titulo  := ""
Private cabec0  := "" //Gestão Corporativa
Private cabec1  := ""
Private cabec2  := ""
Private aLinha  := {}
Private aReturn := { STR0002, 1,STR0003, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private aOrd    := { STR0031,STR0032} //"Por Codigo Cliente"###"Por Nome Cliente"
Private cPerg	 := "FIN940"
Private nJuros  := 0
Private nLastKey:= 0
Private nomeprog:= "FINR940"
Private tamanho := "G"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey (VK_F12,{|a,b| AcessaPerg("FIN940",.T.)})

AjustaSX1()
pergunte("FIN940",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defini‡„o dos cabe‡alhos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
titulo := STR0004 //"Titulos a Receber com retencao de Impostos"
titulo0 := STR0033 //"Titulos a Receber com retencao de Impostos (Filiais selecionadas para o relatorio)"

cabec0 := STR0005+"               "+STR0026
cabec1 := STR0005+"         "+STR0007+"                "+STR0008
cabec2 := "     "+STR0011+" "+STR0012+"      "+STR0013+"  "+STR0014+"  "+STR0015+" "+STR0016+"   "+STR0017+"                      "+;
			STR0018+"       "+STR0019+"      "+STR0020+"       "+STR0021+"    "+STR0022+"      "+STR0023+"   "+STR0024
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros    ³
//³ mv_par01       // Do Cliente            ³
//³ mv_par02       // Ate o Cliente         ³
//³ mv_par03       // Da loja               ³
//³ mv_par04       // Ate a loja            ³
//³ mv_par05       // Da DaTa               ³
//³ mv_par06       // Ate Data              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a fun‡„o SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="FINR940"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,"",.F.)

If nLastKey == 27
	Return
Endif
SetDefault(aReturn,cString)
If nLastKey == 27
	Return
Endif
RptStatus({|lEnd| FA940Imp(@lEnd,wnRel,cString)},titulo)  // Chamada do Relatorio

RestArea(aArea01)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FA940Imp ³ Autor ³ Nilton Pereira        ³ Data ³ 29.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de impressao dos titulos com rentecao de impostos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FA940Imp(lEnd,WnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd	  - A‡Æo do Codeblock                                ³±±
±±³			 ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³			 ³ cString - Mensagem                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FA940Imp(lEnd,WnRel,cString)

Local CbCont
Local CbTxt
Local cCGCAnt
Local cChaveSe1
Local lContinua	:= .T.
Local nTitCli	:= 0
Local nTitRel	:= 0
Local nVlCliOri	:= 0
Local nVlCliIns	:= 0
Local nVlCliLiq	:= 0
Local nVlTotOri	:= 0
Local nVlTotIns	:= 0
Local nVlTotPis	:= 0
Local nVlTotCof	:= 0
Local nVlTotCsl	:= 0
Local nVlTotIrf	:= 0 
Local nVlCliIrf	:= 0
Local nVlTotIss	:= 0 
Local nVlCliIss	:= 0
Local nVlTotSes	:= 0 
Local nVlCliSes	:= 0
Local nVlCliPis	:= 0
Local nVlCliCof	:= 0
Local nVlCliCsl	:= 0
Local nVlTotLiq	:= 0
Local aCampos	:= {}                                   
Local cCodCli	:= ""
Local cLojCli	:= ""
Local cNomCli	:= ""                       
Local aTamNum	:= TAMSX3("E1_NUM")
Local nOrdem	:= aReturn[8]
Local bSearchSA1 := nil   
Local nValBase := 0
Local lPendRet := .F.
Local lTitRtImp:= .F.
Local lContrAbt := !Empty( SE1->( FieldPos( "E1_SABTPIS" ) ) ) .And. !Empty( SE1->( FieldPos( "E1_SABTCOF" ) ) ) .And. ; 
						 !Empty( SE1->( FieldPos( "E1_SABTCSL" ) ) ) 
Local nValorLiq := 0

//Controla o Pis Cofins e Csll na baixa (1-Retem PCC na Baixa ou 2-Retem PCC na Emissão(default))
Local lPccBxCr	:= If (FindFunction("FPccBxCr"),FPccBxCr(),.F.)
Local nPis		:= 0
Local nCofins	:= 0
Local nCsll		:= 0		
Local lQuery	:= .F.
Local lTxIss	:= .F.

//Controla o Pis Cofins e Csll na RA (1 = Controla retenção de impostos no RA; ou 2 = Não controla retenção de impostos no RA(default))
Local lRaRtImp  := If (FindFunction("FRaRtImp"),FRaRtImp(),.F.)

//Gestão Corporativa - Início
Local aAreaSM0
Local lGestao   := ( FWSizeFilial() > 2 )
Local lSE1Excl  := Iif( lGestao, FWModeAccess("SE1",1) == "E", FWModeAccess("SE1",3) == "E")
Local cSE1Fil  := FWModeAccess("SE1",3)
Local cSE1UN   := FWModeAccess("SE1",2)
Local cSE1Emp  := FWModeAccess("SE1",1)
Local cRngFilSE1 := ""
Local cTmpSE1Fil := ""
Local cRngFilSA1 := ""
Local cTmpSA1Fil := ""
Local cFilSA1    := ""
Local cFilSE1    := ""
Local nX 	:= 1
Local nC := 1
Local nRegSM0	:= SM0->(Recno())
Local aSelFil := {}
Local cUNold := ""
Local cEmpOld := ""
Local cFilialAnt := cFilAnt
Local lPrtFil := .T.
Local aTmpFil := {}
Local aTamNumF	:= TAMSX3("E1_FILIAL")
Local nTitRel2	:= 0
Local nVlTotOri2 := 0
Local nVlTotLiq2 := 0
Local nVlTotIns2 := 0       
Local nVlTotPis2 := 0
Local nVlTotCof2 := 0
Local nVlTotCsl2 := 0
Local nVlTotIrf2 := 0
Local nVlTotIss2 := 0
Local nVlTotSes2 := 0
Local nIrrf := 0
Local nIss := 0
Local cLenA1Fil  := ''
Local cLenEdFil  := ''
//Gestão Corporativa - Fim

#IFDEF TOP
	lQuery	:= .T.
#ELSE
	Local nIndexSE1
#ENDIF

aCampos	:= {	{"FILIAL","C",aTamNumF[1],0},;
				{"CODIGO"	,"C",06,0 },;
				{"LOJA"	,"C",02,0 },;
				{"NOMECLI"	,"C",40,0 },;
				{"CGC"		,"C",14,0 },;
				{"PREFIXO"	,"C",03,0 },;
				{"NUM"		,"C",aTamNum[1],0 },;
				{"PARCELA"	,"C",TamSx3("E1_PARCELA")[1],0 },;
				{"RECISS"	,"C",03,0 },;
				{"TIPO"		,"C",03,0 },;
				{"EMISSAO"	,"D",08,0 },;
				{"VENCTO"	,"D",08,0 },;
				{"VALBASE"  ,"N",17,2 },;
				{"VALINSS"	,"N",17,2 },;
				{"VALPIS"	,"N",17,2 },;
				{"VALCOF"	,"N",17,2 },;
				{"VALCSLL"	,"N",17,2 },;
				{"VALIRRF"	,"N",17,2 },;
				{"VALISS"	,"N",17,2 },;
				{"SABTCOF"	,"N",17,2 },;
				{"SABTCSL"	,"N",17,2 },;
				{"SABTPIS"	,"N",17,2 },;
				{"BAIXA"    ,"D",08,0 },;
				{"MOEDA"    ,"N",02,0 }}
				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para Impress„o do Cabe‡alho e Rodap‚ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt 	:= ""
cbcont	:= 1
li 		:= 80
m_pag 	:= 1

cLenA1Fil := AllTrim(Str( Len(AllTrim(SA1->A1_FILIAL)) ))
cLenEdFil := AllTrim(Str( Len(AllTrim(SED->ED_FILIAL)) ))

dbSelectArea("SE1")

If nOrdem == 1  //Por Codigo
	dbSetOrder(6)
Else            //Por Nome
	dbSetOrder(2)
Endif

cChaveSe1 := IndexKey()

If lQuery

//Gestão Corporativa - Início
	aAreaSM0 := SM0->(GetArea())
	nRegSM0 := SM0->(Recno())

	If (lSE1Excl .and. mv_par09 == 1)
		If lGestao
			If FindFunction("FwSelectGC")
				aSelFil := FwSelectGC()
			Else
				aSelFil := AdmGetFil(.F.,.F.,"SE1")
			Endif
		Else		// Se nao for gestao, usa AdmGetFil()
			aSelFil := AdmGetFil(.F.,.F.,"SE5")
		EndIf
	Endif

	RestArea(aAreaSM0)

	If Empty(aSelFil)
		aSelFil := {cFilAnt}
		cFilSE1 := " SE1.E1_FILIAL = '"+ xFilial("SE1",aSelFil[1]) + "' AND "
		cFilSA1 := " SA1.A1_FILIAL = '"+ xFilial("SA1",aSelFil[1]) + "' AND "
	Else
		//TABELA SE1
		cRngFilSE1 := GetRngFil( aSelFil, "SE1", .T., @cTmpSE1Fil )
		aAdd(aTmpFil, cTmpSE1Fil)
		cFilSE1 := " SE1.E1_FILIAL "+ cRngFilSE1 + " AND "
		//TABELA SA1
		cRngFilSA1 := GetRngFil( aSelFil, "SA1", .T., @cTmpSA1Fil )
		aAdd(aTmpFil, cTmpSA1Fil)
		cFilSA1 := " SA1.A1_FILIAL "+ cRngFilSA1 + " AND "
	Endif

	If nOrdem == 1  //Por Codigo
		cOrder := "FILIAL,CODIGO,LOJA,PREFIXO,NUM,PARCELA,TIPO"
	Else            //Por Nome
		cOrder := "FILIAL,NOMECLI,PREFIXO,NUM,PARCELA,TIPO"
	Endif
	
	cQuery := "SELECT A1_COD CODIGO,A1_LOJA LOJA,A1_NOME NOMECLI,A1_CGC CGC,A1_RECISS RECISS,E1_FILIAL FILIAL,E1_PREFIXO PREFIXO,"
	cQuery += " E1_NUM NUM,E1_PARCELA PARCELA,E1_TIPO TIPO,E1_NATUREZ NATUREZ,E1_EMISSAO EMISSAO,E1_VENCREA VENCTO,"
	cQuery += " E1_IRRF VALIRRF,E1_ISS VALISS,E1_INSS VALINSS,"
	cQuery += " E1_PIS VALPIS,E1_COFINS VALCOF,E1_CSLL VALCSLL,E1_BAIXA BAIXA, E1_MOEDA MOEDA,"	
	cQuery += " E1_VALOR VALBASE,E1_SALDO VALSALDO, E1_ORIGEM, ED_CODIGO SEDCOD, ED_PCCINDV PCCINDV "

	If lContrAbt
		cQuery += " ,E1_SABTPIS SABTPIS,E1_SABTCOF SABTCOF, E1_SABTCSL SABTCSL"
	Endif

	cQuery += " FROM "+RetSqlName("SE1")+" SE1 INNER JOIN "
	cQuery +=         RetSqlName("SA1")+" SA1 "
	cQuery += " ON SE1.E1_CLIENTE  =  SA1.A1_COD"
	cQuery += " AND SE1.E1_LOJA  =  SA1.A1_LOJA"

	If VAL(cLenA1Fil) > 0
		cQuery += " AND SUBSTRING(SA1.A1_FILIAL,1," + cLenA1Fil + ") = SUBSTRING(SE1.E1_FILORIG,1," + cLenA1Fil + ")"
	EndIf
	
	cQuery += " AND SA1.D_E_L_E_T_ = '' "
	
	cQuery += " INNER JOIN " + RETSQLNAME("SED") + " SED  "
	cQuery += " ON ( SE1.E1_NATUREZ = SED.ED_CODIGO "

	
	If VAL(cLenEdFil) > 0
		cQuery += " AND SUBSTRING(SED.ED_FILIAL,1," + cLenEdFil + ") = SUBSTRING(SE1.E1_FILORIG,1," + cLenEdFil + ")"
	EndIf
	
	cQuery += " AND SED.D_E_L_E_T_ = ' ') "
	cQuery += " WHERE " + cFilSE1 + cFilSA1
	cQuery += " SE1.E1_CLIENTE  between '" + mv_par01 + "' AND '" + mv_par02 + "'"
	cQuery += " AND SE1.E1_LOJA     between '" + mv_par03 + "' AND '" + mv_par04 + "'"
	cQuery += " AND (E1_PIS > 0 OR E1_COFINS > 0"
	cQuery += " OR E1_CSLL > 0 OR E1_IRRF > 0 "
	cQuery += " OR E1_INSS > 0 OR E1_ISS > 0)"
	cQuery += " AND SE1.E1_VENCREA  between '" + DTOS(mv_par07)  + "' AND '" + DTOS(mv_par08) + "'"
	cQuery += " AND SE1.E1_EMISSAO  between '" + DTOS(mv_par05)  + "' AND '" + DTOS(mv_par06) + "'"
	cQuery += " AND SE1.E1_EMISSAO  <= '"      + DTOS(dDataBase) + "' AND SE1.D_E_L_E_T_<>'*'"

	cQuery += " ORDER BY "+ cOrder
	cQuery := ChangeQuery(cQuery) 
	
	dbSelectArea("SE1")
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TRB', .F., .T.)
ELSE
	cIndexSe1 := CriaTrab(nil,.f.)
	IndRegua("SE1",cIndexSe1,cChaveSe1,,FR940IndR(),STR0034)  //"Selecionando Registros..."
	nIndexSE1 := RetIndex("SE1")
	dbSetIndex(cIndexSe1+OrdBagExt())
	dbSetOrder(nIndexSE1+1)
	dbSeek(xFilial("SE1"))

	cArqTrab := CriaTrab( aCampos )
	dbUseArea( .T.,, cArqTrab, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )
	If nOrdem == 1  //Por Codigo
		IndRegua("TRB",cArqTrab,"FILIAL+CODIGO+LOJA",,,)
	Else            //Por Nome
		IndRegua("TRB",cArqTrab,"FILIAL+NOMECLI",,,)
	Endif
	dbSetIndex( cArqTrab +OrdBagExt())

	dbSelectArea("SE1")				

	While SE1->(!Eof())
	
		dbSelectArea("SA1")			
		dbSetOrder(1)
		
		bSearchSA1 := {|| If(VAL(cLenA1Fil) > 0,SUBSTR(SA1->A1_FILIAL,1,VAL(cLenA1Fil))==SUBSTR(SE1->E1_FILORIG,1,VAL(cLenA1Fil)),.T.) }
		
		If dbSeek(xFilial()+SE1->(E1_CLIENTE+E1_LOJA)) .AND. Eval(bSearchSA1)
			
			nValBase	:= SE1->E1_VALOR
			
			dbSelectArea("TRB")
			RecLock("TRB",.T.)	
			TRB->FILIAL		:= SE1->E1_FILIAL
			TRB->CODIGO		:= SA1->A1_COD
			TRB->LOJA		:= SA1->A1_LOJA
			TRB->NOMECLI	:= SA1->A1_NOME 
			TRB->CGC			:= SA1->A1_CGC
			TRB->RECISS		:= SA1->A1_RECISS
			TRB->PREFIXO	:= SE1->E1_PREFIXO
			TRB->NUM			:= SE1->E1_NUM
			TRB->PARCELA	:= SE1->E1_PARCELA
			TRB->TIPO		:= SE1->E1_TIPO
			TRB->EMISSAO	:= SE1->E1_EMISSAO
			TRB->VENCTO		:= SE1->E1_VENCREA
			TRB->VALBASE	:= nValBase
			TRB->VALINSS	:= SE1->E1_INSS

			If lPccBxCr
				//Funcao que retorna o valor dos impostos retidos
            FVPccBxCr(TRB->(PREFIXO+NUM+PARCELA+TIPO+CODIGO+LOJA),@nPis,@nCofins,@nCsll)
				TRB->VALPIS		:= nPis
				TRB->VALCOF		:= nCofins
				TRB->VALCSLL	:= nCsll
				TRB->SABTCOF   := 0
				TRB->SABTCSL   := 0
				TRB->SABTPIS   := 0
			Else
				TRB->VALPIS		:= SE1->E1_PIS
				TRB->VALCOF		:= SE1->E1_COFINS
				TRB->VALCSLL	:= SE1->E1_CSLL   
	
				If lContrAbt
					TRB->SABTCOF   := SE1->E1_SABTCOF
					TRB->SABTCSL   := SE1->E1_SABTCSL
					TRB->SABTPIS   := SE1->E1_SABTPIS	
				Else
					TRB->SABTCOF   := 0
					TRB->SABTCSL   := 0
					TRB->SABTPIS   := 0
				Endif
			Endif
						
			TRB->VALIRRF	:= SE1->E1_IRRF	
			TRB->VALISS	:= SE1->E1_ISS
			TRB->BAIXA		:= SE1->E1_BAIXA
			TRB->MOEDA		:= SE1->E1_MOEDA
			MSUnlock()             
		Endif
		dbSelectArea("SE1")
		SE1->(dbSkip())
	EndDo
	dbSelectArea("TRB")
	dbGoTop()
ENDIF

SetRegua(TRB->(Reccount()))

If TRB->(!EOF())
	If Len(aSelFil) > 1
		aAreaSM0 := SM0->(GetArea())
		SM0->(DbGoTo(nRegSM0))
		aSM0 := FWLoadSM0()
		nTamEmp := Len(FWSM0LayOut(,1))
		nTamUnNeg := Len(FWSM0LayOut(,2))
		cabec(titulo0,cabec0,"",nomeprog,tamanho,GetMv("MV_COMP"))
		For nX := 1 To Len(aSelFil)
			If li > 58
				li := 0
				cabec(titulo0,cabec0,"",nomeprog,tamanho,GetMv("MV_COMP"))
			EndIf
			nLinha := Ascan(aSM0,{|sm0|,sm0[SM0_CODFIL] == aSelFil[nX]})
			If nLinha > 0
				cFilSel := Substr(aSM0[nLinha,SM0_CODFIL],1,nTamEmp)
				cFilSel += " "
				cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + 1,nTamUnNeg)
				cFilSel += " "
				cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + nTamUnNeg + 1)
				@ ++li,0 PSAY cFilSel
				@ li,21 PSAY aSM0[nLinha,SM0_DESCEMP]
				@ li,82 PSAY aSM0[nLinha,SM0_DESCUN]
				@ li,143 PSAY aSM0[nLinha,SM0_NOMRED]
			Endif
		Next
		RestArea(aAreaSM0)
		li := 80
		aSort(aSelFil)
	Endif
	cFilAnt := aSelFil[nC]
	cUN  := FWUnitBusiness()
	cEmp := FWCodEmp()
	cUNold := cUN
	cEmpOld := cEmp
EndIf

For nC := 1 To Len(aSelFil) Step 1

	If aSelFil[nC] <> cFilAnt .And. mv_par09 == 1
		cFilAnt := aSelFil[nC]
		If cSE1Emp == "E" .And. cSE1UN == "E" .And. cSE1Fil == "C" .And. mv_par09 == 1
			While cUN == cUNold
				nC += 1
				If nC > Len(aSelFil)
					cUN := ""
				Else
					cFilAnt := aSelFil[nC]
					cUN := FWUnitBusiness()
				EndIf
			EndDo
		EndIf

		If cSE1Emp == "E" .And. cSE1UN == "C" .And. cSE1Fil == "C" .And. mv_par09 == 1
			While cEmp == cEmpOld
				nC += 1
				If nC > Len(aSelFil)
					cEmp := ""
				Else
					cFilAnt := aSelFil[nC]
					cEmp := FWCodEmp()
				EndIf
			EndDo
		EndIf 

		If cSE1Emp == "C" .And. cSE1UN == "C" .And. cSE1Fil == "C" .And. mv_par09 == 1
			nC := Len(aSelFil) + 1
			Loop
		EndIf
		cUN  := FWUnitBusiness()
		cEmp := FWCodEmp()
		cUNold := cUN
		cEmpOld := cEmp
		lPrtFil := .T.
	EndIf

	If TRB->(EOF())
		nC := Len(aSelFil) + 1
		Loop
	EndIf

	While !TRB->(EOF()) .And. xFilial("SE1",aSelFil[nC]) == TRB->FILIAL
		IF lEnd
			@PROW()+1,001 PSAY OemToAnsi(STR0035) //"CANCELADO PELO OPERADOR"
			lContinua := .F.
			Exit
		EndIF
		IncRegua()
		IF li > 58
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
		EndIF

		If TRB->RECISS == "2" .And. GetNewPar("MV_DESCISS",.F.) == .T. .And.;
			(TRB->VALIRRF+TRB->VALINSS+TRB->VALPIS+TRB->VALCOF+TRB->VALCSLL) == 0
			TRB->(dbSkip())
			Loop
		EndIf

		nTitCli		:= 0
		nVlCliOri	:= 0
		nVlCliIns	:= 0
		nVlCliLiq	:= 0
		nVlCliPis	:= 0
		nVlCliCof	:= 0
		nVlCliCsl	:= 0
		nVlCliSes	:= 0
		nVlCliIrf	:= 0
		nVlCliIss	:= 0
		nValBase		:= 0

		//Gestão Corporativa - Início
		If lPrtFil
			If mv_par09 == 1
				@li,0 PSAY STR0036 + xFilial("SE1") // "Filial : "
				li += 2
			EndIf
			lPrtFil := .F.
		EndIf
		//Gestão Corporativa - Fim

		@li,  0 PSAY Alltrim(TRB->CODIGO)+" - "+Alltrim(TRB->LOJA)
		@li, 15 PSAY Substr(TRB->NOMECLI,1,30)
		@li, 46 PSAY TRB->CGC Picture IIF(Len(Alltrim(TRB->CGC)) == 11 , "@R 999.999.999-99","@R 99.999.999/9999-99")
		li++

		cCodCli		:= TRB->CODIGO
		cLojCli		:= TRB->LOJA
		cNomCli		:= TRB->NOMECLI                       
		cCGCAnt		:= TRB->CGC
		li++

		While TRB->(!EOF()) .And. cCodCli+cLojCli == TRB->(CODIGO+LOJA) .And. 	cNomCli == TRB->NOMECLI .And.;
				xFilial("SE1",aSelFil[nC]) == TRB->FILIAL
			lPendRet  := .F. 
			lTitRtImp := .F.
			If ChkAbtImp(TRB->PREFIXO,TRB->NUM,TRB->PARCELA,TRB->MOEDA,"V",TRB->BAIXA) > 0
				lTitRtImp := .T.
			EndIf
			
			// IRRF MANUAL
			IF TRB->VALIRRF == 0
			   nIrrf := F940iriss(TRB->(PREFIXO+NUM+PARCELA+'IR-'))
			Else
			   nIrrf :=  TRB->VALIRRF
			Endif	
			
			//ISS MANUAL
			IF TRB->VALISS == 0
			   nIss := F940iriss(TRB->(PREFIXO+NUM+PARCELA+'IS-'))
			Else   				
				nIss := TRB->VALISS
			Endif				 			
			
			If	lContrAbt .And. (TRB->SABTCOF + TRB->SABTCSL +	TRB->SABTPIS) > 0 .and. TRB->PCCINDV <> "1"
				lPendRet := .T.
			Endif			
			If	lTitRtImp .and. !lPendRet
				nPis		:= TRB->VALPIS
				nCofins	:= TRB->VALCOF
				nCsll		:= TRB->VALCSLL			
				nValorLiq:= TRB->(VALBASE - nIrrf - VALINSS - VALPIS- VALCOF - VALCSLL - nIss)
			Else
				nPis		:= 0
				nCofins	:= 0
				nCsll		:= 0
				nValorLiq := TRB->(VALBASE - nIrrf - VALINSS - nIss)
			Endif			
			If lPccBxCr
				nPis		:= 0
				nCofins	:= 0
				nCsll		:= 0
				If TRB->VALSALDO == TRB->VALBASE //Ainda não houve baixa, exibo os valores que serão retidos através de AB-
					nPis		:= TRB->VALPIS
					nCofins	:= TRB->VALCOF
					nCsll		:= TRB->VALCSLL	
				Else
					FVPccBxCr (TRB->(PREFIXO+NUM+PARCELA+TIPO+CODIGO+LOJA),@nPis,@nCofins,@nCsll) 
					If lRaRtImp .AND. (TRB->TIPO $ MVRECANT)				
						nValorLiq:= TRB->(VALBASE - nIrrf - nIss )					
					Else
						nValorLiq:= TRB->(VALBASE - nIrrf - nIss - nPis - nCofins - nCsll)					
					EndIf
				EndIf	
			Endif
			If TRB->RECISS == "1" .And. GetNewPar("MV_DESCISS",.F.) == .T.				
				nValorLiq -= nIss	
			EndIf
			
			IF li > 58
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
			EndIF

			@li, 05 PSAY TRB->PREFIXO
			@li, 09 PSAY TRB->NUM
			@LI, 021 PSAY TRB->PARCELA
			@li, 025 PSAY TRB->TIPO
			#IFDEF TOP
				@li, 031 PSAY STOD(TRB->EMISSAO)
				@li, 042 PSAY STOD(TRB->VENCTO)
				@li, 053 PSAY TRB->VALBASE		Picture tm (TRB->VALBASE ,15)			
			#ELSE
				@li, 031 PSAY TRB->EMISSAO
				@li, 042 PSAY TRB->VENCTO
				@li, 053 PSAY TRB->VALBASE		Picture tm (TRB->VALBASE ,15)
			#ENDIF     
			@li, 085 PSAY nIrrf		Picture tm (TRB->VALIRRF ,15)
			
			DbSelectArea("SE2")
			SE2->(DbSetOrder(1))
			lTxIss := SE2->(DbSeek(TRB->(FILIAL+PREFIXO+NUM+PARCELA+PADR("TX",len(TRB->TIPO))+PADR("MUNIC",Len(TRB->CODIGO))+PADR("00", LEN(TRB->LOJA)))))
			
			If ( TRB->RECISS != "1" .Or. "MATA" $ TRB->E1_ORIGEM ) .And. lTxIss
				@li, 101 PSAY 0	Picture tm (TRB->VALISS  ,15)
			Else 
				@li, 101 PSAY IIf(TRB->RECISS=="2",0,nIss)			Picture tm (TRB->VALISS  ,15)
			EndIf
			
			@li, 117 PSAY TRB->VALINSS  	Picture tm (TRB->VALINSS ,15)
			@li, 133 PSAY nPis		Picture tm (nPis  ,15)
			@li, 149 PSAY nCofins	Picture tm (nCofins  ,15)
			@li, 165 PSAY nCsll		Picture tm (nCsll ,15)
			If ( TRB->RECISS != "1" .Or. "MATA" $ TRB->E1_ORIGEM ) .And. lTxIss
				@li, 181 PSAY (nValorLiq+nIss) Picture tm (nValorLiq  ,15)
			Else
				@li, 181 PSAY nValorLiq Picture tm (nValorLiq  ,15)
			EndIf
			If (nPis + nCofins + nCsll) > 0 .And. !lPendRet .And. !lTitRtImp
				@li, 197 PSAY "A"
			EndIf		
			li++
			nTitCli++
			nVlCliOri += TRB->VALBASE
			nVlCliLiq += nValorLiq
			nVlCliIns += TRB->VALINSS
			nVlCliPis += nPis
			nVlCliCof += nCofins
			nVlCliCsl += nCsll
			nVlCliIrf += nIrrf                  
			If ( TRB->RECISS != "1" .Or. "MATA" $ TRB->E1_ORIGEM ) .And. lTxIss
				nVlCliIss += 0
				nVlCliLiq += nIss
			Else
				nVlCliIss += IIf(TRB->RECISS=="2",0,nIss)
			EndIF
			
			TRB->(dbSkip())
		Enddo	
		li++
		IF nVlCliOri > 0 
			IF li > 58
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
			EndIf
			SubTot940(nTitCli,nVlCliOri,nVlCliIns,nVlCliLiq,cNomCli,cCgcAnt,nVlCliPis,nVlCliCof,nVlCliCsl,nVlCliSes,nVlCliIrf,nVlCliIss)
		Endif
		li += 2
		nTitRel	 += nTitCli
		nVlTotOri += nVlCliOri
		nVlTotLiq += nVlCliLiq
		nVlTotIns += nVlCliIns       
		nVlTotPis += nVlCliPis
		nVlTotCof += nVlCliCof
		nVlTotCsl += nVlCliCsl
		nVlTotIrf += nVlCliIrf
		nVlTotIss += nVlCliIss

		nTitRel2	 += nTitCli
		nVlTotOri2 += nVlCliOri
		nVlTotLiq2 += nVlCliLiq
		nVlTotIns2 += nVlCliIns       
		nVlTotPis2 += nVlCliPis
		nVlTotCof2 += nVlCliCof
		nVlTotCsl2 += nVlCliCsl
		nVlTotIrf2 += nVlCliIrf
		nVlTotIss2 += nVlCliIss
	EndDo

	If mv_par09 == 1 .And. nVlTotOri2 != 0
		IF li > 58
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
		Else
			li -= 2
		EndIF
		TotGeR940(nVlTotOri2,nVlTotIns2,nVlTotPis2,nVlTotCof2,nVlTotCsl2,nVlTotLiq2,nTitRel2,nVlTotIrf2,nVlTotIss2,nVlTotSes2,.F.)
		nTitRel2	:= 0
		nVlTotOri2 := 0
		nVlTotLiq2 := 0
		nVlTotIns2 := 0       
		nVlTotPis2 := 0
		nVlTotCof2 := 0
		nVlTotCsl2 := 0
		nVlTotIrf2 := 0
		nVlTotIss2 := 0
		nVlTotSes  := 0
		li += 2
	EndIf
Next

IF li != 80
	IF li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
	EndIF
	TotGeR940(nVlTotOri,nVlTotIns,nVlTotPis,nVlTotCof,nVlTotCsl,nVlTotLiq,nTitRel,nVlTotIrf,nVlTotIss,nVlTotSes,.T.)

	If lPendRet
		IF li > 58
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
		EndIF
		@li, 001 PSAY STR0037	 //"A = Os valores de Pis,Cofins e Csll deste titulo foram retidos em outro titulo."
		@li++
	Endif
	Roda(cbcont,cbtxt,"G")
EndIF

Set Device To Screen

If !lQuery
	dbSelectArea("SE1")
	dbClearFil()
	RetIndex( "SE1" )
	If !Empty(cIndexSE1)
		FErase (cIndexSE1+OrdBagExt())
	Endif
	dbSetOrder(1)
	TRB->(dbCloseArea())
	fErase( cArqTrab + GetDBExtension() )
	fErase( cArqTrab + OrdBagExt() )

ELSE
	dbSelectArea("SE1")
	dbCloseArea()
	ChKFile("SE1")
	dbSelectArea("SE1")
	dbSetOrder(1)
	TRB->(dbCloseArea())
ENDIF

cFilAnt := cFilialAnt //Gestão Corporativa

//Gestão Corporativa - Início
#IFDEF TOP
  	For nX := 1 TO Len(aTmpFil)
		CtbTmpErase(aTmpFil[nX])   
    Next
#ENDIF

If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	Ourspool(wnrel)
Endif
MS_FLUSH()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SubTot940 ³ Autor ³ Nilton Pereira        ³ Data ³ 02.08.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Imprimir SubTotal do Relatorio                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ SubTot940()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function SubTot940(nTitCli,nVlCliOri,nVlCliIns,nVlCliLiq,cNomCli,cCgcAnt,nVlCliPis,nVlCliCof,nVlCliCsl,nVlCliSes,nVlCliIrf,nVlCliIss)

@li,000 PSAY Replicate("-",220)                              
li+=1     
@li,000 PSAY STR0038 + Substr(cNomCli,1,09)  //"Total Cliente  - "

@li,030 PSAY " ("+ALLTRIM(STR(nTitCli))+" "+IiF(nTitCli > 1,STR0039,STR0040)+")" //"TITULOS"###"TITULO"

@li,053 PSAY nVlCliOri		Picture TM(nVlCliOri,15)
@li,085 PSAY nVlCliIrf		Picture TM(nVlCliIrf,15)
@li,101 PSAY nVlCliIss		Picture TM(nVlCliIss,15)
@li,117 PSAY nVlCliIns		Picture TM(nVlCliIns,15)
@li,133 PSAY nVlCliPis		Picture TM(nVlCliLiq,15)
@li,149 PSAY nVlCliCof		Picture TM(nVlCliLiq,15)
@li,165 PSAY nVlCliCsl		Picture TM(nVlCliLiq,15)
@li,181 PSAY nVlCliLiq		Picture TM(nVlCliLiq,15)

li++
@li,000 PSAY Replicate("-",220)
li++
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ TotGeR940³ Autor ³ Nilton Pereira        ³ Data ³ 02.08.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprimir total do relatorio                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ TotGeR940()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Finr940                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function TotGeR940(nVlTotOri,nVlTotIns,nVlTotPis,nVlTotCof,nVlTotCsl,nVlTotLiq,nTitRel,nVlTotIrf,nVlTotIss,nVlTotSes,lFim)

Default lFim := .T.

@li,000 PSAY Replicate("_",220)
li+= 2
If lFim
	@li,000 PSAY STR0041 //"TOTAL GERAL      ----> "
Else
	@li,000 PSAY STR0042 //TOTAL FILIAL    ----> "
EndIf
@li,030 PSAY "("+ALLTRIM(STR(nTitRel))+" "+IIF(nTitRel > 1,STR0039,STR0040)+")"	 //"TITULOS"###"TITULO"
@li,053 PSAY nVlTotOri	   Picture TM(nVlTotOri,15)
@li,085 PSAY nVlTotIrf		Picture TM(nVlTotIrf,15)
@li,101 PSAY nVlTotIss		Picture TM(nVlTotIss,15)
@li,117 PSAY nVlTotIns	   Picture TM(nVlTotIns,15)
@li,133 PSAY nVlTotPis		Picture TM(nVlTotPis,15)
@li,149 PSAY nVlTotCof		Picture TM(nVlTotCof,15)
@li,165 PSAY nVlTotCsl		Picture TM(nVlTotCsl,15)
@li,181 PSAY nVlTotLiq	   Picture TM(nVlTotLiq,15)
li++
@li,000 PSAY Replicate("_",220)
li++
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FR940IndR ³ Autor ³ Nilton Pereira        ³ Data ³ 01.08.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta Indregua para impressao do relat¢rio	                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Finr940                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#IFNDEF TOP
	Static Function FR940IndR()
	Local cFiltro
	
	cFiltro := ' E1_FILIAL=="'+xFilial("SE1")+'".AND.'
	cFiltro += ' E1_CLIENTE>="'+mv_par01+'" .AND. E1_CLIENTE<="'+mv_par02+'" .AND.'
	cFiltro += ' E1_LOJA>="'+mv_par03+'" .AND. E1_LOJA<="'+mv_par04+'" .AND.'
	cFiltro += ' (E1_PIS > 0 .OR. E1_COFINS > 0 .OR.' 
	cFiltro += ' E1_CSLL > 0 .OR. E1_IRRF > 0 .OR.'
	cFiltro += ' E1_INSS > 0 .OR. E1_ISS > 0) .AND.'                 
	cFiltro += ' DTOS(E1_VENCREA) >="'+DTOS(mv_par07)+'".And.DTOS(E1_VENCREA)<="'+DTOS(mv_par08)+'".AND.'
	cFiltro += ' DTOS(E1_EMISSAO) >="'+DTOS(mv_par05)+'".And.DTOS(E1_EMISSAO)<="'+DTOS(mv_par06)+'".AND.'
	cFiltro += ' DTOS(E1_EMISSAO) <="'+DTOS(dDataBase)+'"'

	Return cFiltro
#ENDIF

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChkAbtImp ³ Autor ³ Ricardo A. Canteras   ³ Data ³10/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Soma titulos de abatimento relacionado aos impostos         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ChkAbtImp()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Prefixo,Numero,Parcela,Moeda,Saldo ou Valor,Data            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³FINR940                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ChkAbtImp(cPrefixo,cNumero,cParcela,nMoeda,cCpo,dData)

Local cAlias:=Alias()
Local nRec:=RecNo()
Local nTotAbImp := 0

//Controla o Pis Cofins e Csll na baixa (1-Retem PCC na Baixa ou 2-Retem PCC na Emissão(default))
Local lPccBxCr	:= If (FindFunction("FPccBxCr"),FPccBxCr(),.F.)
Local nPccBxCr := 0

dData :=IIF(dData==NIL,dDataBase,dData)
nMoeda:=IIF(nMoeda==NIL,1,nMoeda)

cCampo	:= IIF( cCpo == "V", "E1_VALOR" , "E1_SALDO" )

If Select("__SE1") == 0
	ChkFile("SE1",.F.,"__SE1")
Else
	dbSelectArea("__SE1")
Endif

dbSetOrder( 1 )
dbSeek( xFilial("SE1")+cPrefixo+cNumero+cParcela )

While !Eof() .And. E1_FILIAL == xFilial("SE1") .And. E1_PREFIXO == cPrefixo .And.;
		E1_NUM == cNumero .And. E1_PARCELA == cParcela
	If E1_TIPO != 'AB-' .And. E1_TIPO $ MVCSABT+"/"+MVCFABT+"/"+MVPIABT
		nTotAbImp +=xMoeda(&cCampo,E1_MOEDA, nMoeda,dData) 
	Endif
	dbSkip()
Enddo

dbSetOrder( 1 )

dbSelectArea( cAlias )
dbGoTo( nRec )                     

Return ( nTotAbImp )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FPccBxCr	ºAutor  ³Mauricio Pequim Jr. º Data ³  03/09/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para obter valor total de PCC retido na baixa CR    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico - PCC Baixa CR                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    
Function FVPccBxCr(cChave,nPis,nCofins,nCsll)

Local aArea := GetArea()


DEFAULT cChave := ""
DEFAULT nPis	:= 0
DEFAULT nCofins:= 0
DEFAULT nCsll	:= 0		

If !Empty(cChave)
	dbSelectArea("SE5")
	dbSetOrder(7) //Prefixo+Numero+Parcela+Tipo+CliFor+Loja+SeqBx
	If MsSeek(xFilial("SE5")+cChave)
		While SE5->(!Eof()) .and. SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA) == xFilial("SE5")+cChave

			IF SE5->E5_SITUACA != 'C' .and. !TemBxCanc(SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)) 
				If Empty(SE5->E5_PRETPIS)
					nPis	+= SE5->E5_VRETPIS					
				Endif
				If Empty(SE5->E5_PRETCOF)
					nCofins	+= SE5->E5_VRETCOF					
				Endif
				If Empty(SE5->E5_PRETCSL)
					nCsll	+= SE5->E5_VRETCSL					
				Endif
			Endif
			SE5->(dbSkip())
		Enddo
	Else
		nPis		:= 0
		nCofins	:= 0
		nCsll		:= 0		
	Endif			
Endif

RestArea(aArea)

Return


// Gestão Corporativa - Início
Static Function AjustaSX1()

Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

If !MsSeek(PadR("FIN940",Len(SX1->X1_GRUPO))+"09")
	//Pergunta 09 - Seleciona Filiais ?
	aHelpPor := {"Escolha Sim se deseja selecionar ","as filiais. ","(Esta pergunta somente terá efeito em ","ambiente TOTVSDBACCESS (TOPCONNECT) / ","TReport)"}
	aHelpSpa := {"La opción Sí, permite seleccionar ","las sucursales. ","(Esta pregunta solo tendra efecto en el ","entorno TOTVSDBACCESS (TOPCONNECT) / ","TReport)"}
	aHelpEng := {"Enter Yes if you want to select ","the branches. ","(This question affects TOTVSDBACCESS ","(TOPCONNECT) / TReport environment only)"}
	PutSx1( "FIN940", "09", "Seleciona Filiais?" ,"¿Selecciona sucursales?" ,"Select Branches?","MV_CH9","N",1,0,2,"C","","","","S","mv_par09","Sim","Si ","Yes","","Nao","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P.FIN94009.",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

dbSelectArea("SX1")
SX1->( dbSetOrder( 1 ) )
If MsSeek(PadR("FIN940",Len(SX1->X1_GRUPO))+"03")
	While  SX1->(!EOF())
		If (Alltrim(SX1->X1_PERGUNT) == "Da Loja ?" .OR. Alltrim(SX1->X1_PERGUNT) == "Ate a Loja ?") .And. SX1->X1_F3 != ""
			Reclock("SX1", .F.)
			Replace SX1->X1_F3 With ""
			SX1->(MsUnlock())						
		EndIf
		If Alltrim(SX1->X1_PERGUNT) == "Ate a Loja ?"
			exit
		EndIf
		SX1->(dbSkip())	
	Enddo
EndIf

Return
// Gestão Corporativa - Fim

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao  	³F940iriss	ºAutor  ³Daniel Ferraz Lacerda. º Data ³	22/04/16º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para obter valor de IR- e ISS- incluso manualmente  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico - IR e ISS manual                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    
Function F940iriss(cChave)

Local aArea := GetArea()
Local nReturn := 0 
DEFAULT cChave := ""
		

If !Empty(cChave)
	dbSelectArea("SE1")
	dbSetOrder(1) //Prefixo+Numero+Parcela+Tipo
	If MsSeek(xFilial("SE1")+cChave)
		While SE1->(!Eof()) .and. SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO) == xFilial("SE1")+cChave

			IF SE1->E1_TIPO == 'IR-' 
					nReturn := SE1->E1_VALOR					
			Endif
			If SE1->E1_TIPO == 'IS-' 
					nReturn := SE1->E1_VALOR
			Endif		
			SE1->(dbSkip())
		Enddo
	Else
		nReturn := 0
	Endif				
Endif

RestArea(aArea)

Return nReturn

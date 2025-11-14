#INCLUDE "SM3M090.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "ISAMQRY.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM3M090

Fechamento mensal do Estoque  

@author Marcelo Pimentel
@since 21/03/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM3M090()

Local lRet		:= .T.
Local aPerg 	:= {}
Local aLogDec 	:= {}
Local nOpca		:= 0
Local dDataFec	:= GetMV("MV_ULMES")
Local oDados 	:= SmRestContent()
Local lCusEnt 	:= .F.
Local lCusMed 	:= .F.
Local lFechto 	:= .F.
Local cPerg		:= "MTA330"
Local aValParam	:= {}
Local cMensagem
Local nA
Local oDlg
Local oChkBox1,oChkBox2,oChkBox3
Local lInvent		:= CheckSB7()

SmPergunte(cPerg)

If EMPTY(oDados) //Chamada pelo First

	DEFINE MSDIALOG oDlg FROM  100,4 TO 280,525 TITLE STR0001 PIXEL //"Fechamento do Período no Estoque"
	@ 3, 4 TO 75, 258 LABEL "" 			OF oDlg PIXEL
	
	@ 8, 6	SAY STR0002 SIZE 300, 24 	OF oDlg PIXEL //"A rotina faz a transferência dos saldos finais, para os saldos iniciais do próximo período."
	@ 18,6	SAY STR0003 SIZE 300, 24 	OF oDlg PIXEL //"A data base é sugerida com a data do último fechamento como base para o processamento."
	@ 32,6	SAY STR0007 SIZE 97, 8 		OF oDlg PIXEL //"Processar: "
	
	@ 032, 050 CHECKBOX oChkBox1 VAR lCusEnt PROMPT STR0008 ON CHANGE M3M090_OK(lCusEnt, lCusMed, lFechto) OF oDlg SIZE 110,9 PIXEL //"Custo de Entrada"
	@ 042, 050 CHECKBOX oChkBox2 VAR lCusMed PROMPT STR0009 ON CHANGE (If((lCusMed :=M3M090_OK(lCusEnt, lCusMed, lFechto)),(lCusMed:=Pergunte("MTA330",.T.)),.F.),oChkBox1:refresh(),oChkBox2:refresh())	OF oDlg SIZE 110,9 PIXEL //"Custo Médio"		 
	@ 052, 050 CHECKBOX oChkBox3 VAR lFechto PROMPT STR0010 ON CHANGE (If(lFechto, lFechto:=M3M090_OK(lCusEnt, lCusMed, lFechto),.F.),oChkBox3:refresh()) OF oDlg SIZE 110,9 PIXEL //"Fechamento"		 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Avisa o usuario sobre campos faltantes com divergencias      ³
	//³ em decimais                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If M330AvlDec(aLogDec)
		@ 62, 15 SAY oSay VAR OemToAnsi(STR0013) SIZE 268, 8 OF oDlg PIXEL 	//"Existem campos com decimais divergentes, poderao ocorrer diferencas de arredondamento"
		oSay:SetColor(CLR_HRED,GetSysColor(15))
		@ 112,480 BTNBMP oBtn1 RESOURCE "BMPPERG" SIZE 25,25 DESIGN ACTION M330ShowDc(aLogDec) OF oDlg
	EndIf
	
	DEFINE SBUTTON FROM 078, 180 TYPE 1 ACTION If(M3M090_OK(lCusEnt, lCusMed, lFechto) .And. VldDataFec(MV_PAR01),(nOpca := 1,oDlg:End()),.F.) ENABLE OF oDlg
	DEFINE SBUTTON FROM 078, 210 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If nOpca == 1 .And. lInvent
		If MV_PAR01 > Date() .Or. MV_PAR01 == STOD("")
			If MsgYesno(STR0021 + " Data: "+ DTOS(MV_PAR01))
				M3M090FEC(lCusEnt, lCusMed, lFechto, MV_PAR01, oDados) 
			Else
				MsgInfo("Operação abortada.")
			EndIf
		Else
			M3M090FEC(lCusEnt, lCusMed, lFechto, MV_PAR01, oDados) 
		EndIf
	Else
		SmHelp(2,"INVENT","Não é possível fazer fechamento com inventários em aberto.","Processe os inventários em aberto.")
	Endif
	
Else
	
	AADD(aValParam, oDados[#"stockClosingDate"])
	AADD(aValParam, oDados[#"updateFileMovement"])
	AADD(aValParam, oDados[#"deleteReversal"])
	AADD(aValParam, oDados[#"settlementMethod"])
	AADD(aValParam, oDados[#"showCalculationSequence"])
			
	If WritePergunte(cPerg, aValParam, @cMensagem, @nA, .F.)	
	//	lRet := WritePergunte(cPerg, {nil, nil, nil,	oDados[#"stockClosingDate"], oDados[#"updateFileMovement"],;
													//oDados[#"deleteReversal"], oDados[#"settlementMethod"],;
													//oDados[#"showCalculationSequence"] }, @cMensagem, @nA) 
														
		lCusEnt		:= IIF (VALTYPE(oDados[#"inflowCost"]) == "L", oDados[#"inflowCost"], lCusEnt)
		lCusMed		:= IIF (VALTYPE(oDados[#"averageCost"]) == "L", oDados[#"averageCost"], lCusMed)
		lFechto		:= IIF (VALTYPE(oDados[#"stockClosing"]) == "L", oDados[#"stockClosing"], lFechto)

		If lRet .AND. M3M090_OK(lCusEnt, lCusMed, lFechto)
		
			Begin Transaction
		
//				MV_PAR01	:= IIF(TYPE(oDados[#"stockClosingDate"]) == "C", CTOD(oDados[#"stockClosingDate"]), oDados[#"stockClosingDate"])
//				MV_PAR02	:= oDados[#"updateFileMovement"]
//				MV_PAR03	:= oDados[#"deleteReversal"]
//				MV_PAR04	:= oDados[#"settlementMethod"]
//				MV_PAR05	:= oDados[#"showCalculationSequence"]
				
				If !SMRESTSTART("SM3M090", 1, "M390REST", oDados)
					HELP(2, "NOLOCK", "Não foi possível iniciar o processo.", "Verifique se ele já está em execução.")
					lRet := .F.
				EndIf
			End Transaction
		Else
			lRet := .F.
		EndIf
	Else	
		lRet := .F.
		HELP(2, "MTA330", "Falha  na atualização dos parâmetros.")	
	EndIf				
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M390REST

Chamada da rotina em segundo plano

@author Allan Constantino Bonfim
@since 18/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function M390REST(cDados, cNewEmp, cNewFil)

Return SmRestBackground(cDados, "SM3M090", STR0001, "StockClosing", cNewEmp, cNewFil, {|| M3M090FEC()})

//-------------------------------------------------------------------
/*/{Protheus.doc} M090AtuB9

Processa o fechamento, atualizando os saldos  

@author Marcelo Pimentel
@since 21/03/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M090AtuB9(dDataFec)
Local cNumSeq       := ProxNum()
Local lRet			:= .T.
Local dDtRetro := GetMV("MV_DTRETRO")
Default dDataFec 	:= MV_PAR01

dbSelectArea("SB2")
dbSeek(xFilial("SB2"))

While !EOF() .And. SB2->B2_FILIAL == xFilial("SB2")
	//Pula registros da SB2 de produtos que controlam lote mas que não há lote discriminado
	//Registros assim podem existir, por exemplo, quando há saldo previsto para compra
	//de determinado produto ou mesmo saldo reservado por pedido de venda, e o lote a ser usado
	//ainda não está definido.
	If SmUseLote(SB2->B2_CODPROD) $ "L/F" .And. Empty(SB2->B2_LOTE)
		SB2->(dbSkip())
		Loop
	EndIf

	dbSelectArea("SB9")
	If dbSeek(xFilial("SB9")+SB2->B2_CODPROD+SB2->B2_LOCAL+SB2->B2_LOTE+DTOS(IIf(Empty(dDtRetro),dDataFec,dDtRetro)))
		
		RecLock("SB9", .F.)
	Else
		RecLock("SB9", .T.)
			SB9->B9_FILIAL  := xFilial("SB9")
			SB9->B9_CODPROD	:= SB2->B2_CODPROD
			SB9->B9_LOCAL	:= SB2->B2_LOCAL
			SB9->B9_DATA	:= IIf(Empty(dDtRetro),dDataFec,dDtRetro)           
			SB9->B9_LOTE	:= SB2->B2_LOTE
			SB9->B9_DTFABRI	:= SB2->B2_DTFABRI
			SB9->B9_DTVALID	:= SB2->B2_DTVALID
	EndIf

		SB9->B9_DATA	  := IIf(Empty(dDtRetro),dDataFec,dDtRetro)
		SB9->B9_QINI    := SB2->B2_QFIM
		SB9->B9_VINI1   := SB2->B2_VFIM1
		SB9->B9_VINI2   := SB2->B2_VFIM2
		SB9->B9_VINI3   := SB2->B2_VFIM3 
		SB9->B9_VINI4   := SB2->B2_VFIM4
		SB9->B9_VINI5   := SB2->B2_VFIM5
		SB9->B9_NUMSEQ  := cNumSeq //Guardar o número sequencial para fins de referência na hora de calcular relatórios
	MsUnlock()
	
	dbSelectArea("SB2")
	
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transfere os saldos das OP's                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC2")
dbSeek(xFilial("SC2"))

While !EOF() .And. SC2->C2_Filial == xFilial("SC2") 

	If !(Empty(dDtRetro)) .And. SC2->C2_DATPRF > dDtRetro
		SC2->(dbSkip())
	EndIf
	RecLock("SC2",.F.)
		SC2->C2_VINI1	:= SC2->C2_VFIM1   
		SC2->C2_VINI2	:= SC2->C2_VFIM2
		SC2->C2_VINI3	:= SC2->C2_VFIM3
		SC2->C2_VINI4 	:= SC2->C2_VFIM4
		SC2->C2_VINI5 	:= SC2->C2_VFIM5
		
		SC2->C2_APRINI1	:= SC2->C2_APRFIM1
		SC2->C2_APRINI2	:= SC2->C2_APRFIM2
		SC2->C2_APRINI3	:= SC2->C2_APRFIM3
		SC2->C2_APRINI4	:= SC2->C2_APRFIM4
		SC2->C2_APRINI5	:= SC2->C2_APRFIM5	
	MsUnlock()
	
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravar a Data do Fechamento no Parametro                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetMV("MV_ULMES") != NIL
	PutMV("MV_ULMES", IIf(Empty(dDtRetro),dDataFec,dDtRetro))	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M3M090_OK

Validacao quanto as rotinas a processar,utilizado botao OK 
(Custo Medido - Pre Requisito Custo Entrada  e Fechamento  - Pre Requisito Custo Entrada/Custo Medio ) 

@author Paulo Carnelossi
@since 20/11/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M3M090_OK(lCusEnt, lCusMed, lFechto)

Local lRet := .T.
	
If !lCusEnt .And. !lCusMed  .And. !lFechto
	Help(2, "FECINV", STR0011, "") //"Para executar fechamento deve-se calcular custo entrada/custo medio."
	lRet := .F.
	
ElseIf lFechto
	If !lCusEnt .Or. !lCusMed
		Help(2, "FECINV", STR0011, "") //"Para executar fechamento deve-se calcular custo entrada/custo medio."
		lRet := .F.
   EndIf

ElseIf lCusMed
	If !lCusEnt
		Help(2, "MEDINV", STR0012, "") //"Para executar custo medio deve-se calcular custo entrada."
		lRet := .F.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SmCustoP3

Refaz o custo para produtos com poder de/em terceiros.

@author Rafael Almeida 
@since 08/03/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmCustoP3()

Local lRet		:= .T.
Local aAreaOld	:= GetArea()
Local dUltFec	:= GetMv("MV_ULMES")
Local cFilter 	:= ""      
Local cIndD1	:= ""       
Local dDtRetro := GetMV("MV_DTRETRO")

dbSelectArea("SF4")
dbSetOrder(1)

dbSelectArea("SB2")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acerta o custo da entrada de produtos com poder de/em terceiros. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cFilter := " D1_FILIAL == '"+xFilial("SB6")+"' .And. DtoS(D1_DTDIGIT) > '"+DtoS(dUltFec)+"' .And. !Empty(D1_IDENTB6)"
If !Empty(dDtRetro)
	cFilter += " .And. DtoS(D1_DTDIGIT) <= '"+DtoS(dDtRetro)+"'"
EndIf
dbSelectArea("SD1")
dbSetFilter({|| &cFilter },cFilter) 
dbGoTop()    
ProcRegua(RecCount())                
While SD1->(!Eof())  

	IncProc("Processando as entradas de/em poder de terceiros...")          
	
	SF4->(dbSeek(xFilial("SF4")+SD1->D1_TES))
	If AllTrim(SF4->F4_PODER3) == "D"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Busco o custo médio atual.                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        SB2->(dbSeek(xFilial("SB2")+SD1->D1_CODPROD+SD1->D1_LOCAL+SD1->D1_LOTE))
		If SB2->(!Eof())
			RecLock("SD1",.F.)
			SD1->D1_CUSTO1	:= SB2->B2_CM1 * SD1->D1_QUANT
			SD1->D1_CUSTO2	:= SB2->B2_CM2 * SD1->D1_QUANT 
			SD1->D1_CUSTO3	:= SB2->B2_CM3 * SD1->D1_QUANT
			SD1->D1_CUSTO4	:= SB2->B2_CM4 * SD1->D1_QUANT
			SD1->D1_CUSTO5	:= SB2->B2_CM5 * SD1->D1_QUANT
			SD1->(MsUnlock())
		EndIf
	EndIf

	SD1->(dbSkip())
EndDo
          
SD1->(dbClearFilter())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Acerta o custo da entrada de produtos com poder de/em terceiros. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cIndD1  := CriaTrab(,.F.)
dbSelectArea("SD1")
IndRegua("SD1",cIndD1,"D1_FILIAL+D1_CODPROD+D1_IDENTB6",,,OemToAnsi("Indexando Arquivo..."))
nIndex := RetIndex("SD1")
#IFNDEF TOP
	dbSetIndex(cIndD1+OrdBagExt())
#ENDIF

dbSetOrder(nIndex+1)
dbGoTop()        

cFilter := " D2_FILIAL == '"+xFilial("SB6")+"' .And. DtoS(D2_EMISSAO) > '"+DtoS(dUltFec)+"' .And. !Empty(D2_IDENTB6)"
If !Empty(dDtRetro)
	cFilter += " .And. DtoS(D2_EMISSAO) <= '"+DtoS(dDtRetro)+"'"
EndIf
dbSelectArea("SD2")
dbSetFilter({|| &cFilter },cFilter) 
dbGoTop()                    
ProcRegua(RecCount())                
While SD2->(!Eof())

	IncProc("Processando as saídas de/em poder de terceiros...")          
	
	SF4->(dbSeek(xFilial("SF4")+SD2->D2_TES))
	If AllTrim(SF4->F4_PODER3) == "D"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Identifico o item da nota de entrada correspondente.             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SD1->(dbSeek(xFilial("SD1")+SD2->D2_CODPROD+SD2->D2_IDENTB6))
		If SD1->(!Eof())
			RecLock("SD2",.F.)
			SD2->D2_CUSTO1	:= SD1->D1_CUSTO1 
			SD2->D2_CUSTO2	:= SD1->D1_CUSTO2 
			SD2->D2_CUSTO3	:= SD1->D1_CUSTO3
			SD2->D2_CUSTO4	:= SD1->D1_CUSTO4 
			SD2->D2_CUSTO5	:= SD1->D1_CUSTO5
			SD2->(MsUnlock())
		EndIf
	EndIf
	
	SD2->(dbSkip())
EndDo

SD2->(dbClearFilter())

If File(cIndD1+OrdBagExt())
	FErase(cIndD1+OrdBagExt())
EndIf

RestArea(aAreaOld) 

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M3M090FEC

Executa as rotinas para fechamento do estoque.

@author Allan Constantino Bonfim
@since 18/12/2015
@version 1.0
/*/
//------------------------------------------------------------------- 
STATIC FUNCTION M3M090FEC(lCusEnt, lCusMed, lFechto, dDataFec, oDados)
Local lRestCall	:= !Empty(SmRestContent())
Local aArea		:= GetArea()
Local lRet		:= .T.
Local cResulPrc	:= ""
Local aValParam	:= {}
Local cPerg		:= "MTA330"
Local cMensagem
Local nA
Local dDtUltFec
Local lContinua 	:= .T.
Local cRetroativo	:= ""
Local cDtRetro	:= ""

Default lCusEnt	:= .F.
Default lCusMed	:= .F.
Default lFechto	:= .F.
Default dDataFec:= MV_PAR01 //dDataBase()
Default oDados 	:= SmRestContent()


If !EMPTY(oDados)
		
	AADD(aValParam, oDados[#"stockClosingDate"])
	AADD(aValParam, oDados[#"updateFileMovement"])
	AADD(aValParam, oDados[#"deleteReversal"])
	AADD(aValParam, oDados[#"settlementMethod"])
	AADD(aValParam, oDados[#"showCalculationSequence"])
			
	WritePergunte(cPerg, aValParam, @cMensagem, @nA, .F.)
	
	dDataFec	:= MV_PAR01 				
	lCusEnt		:= IIF (VALTYPE(oDados[#"inflowCost"]) == "L", oDados[#"inflowCost"], lCusEnt)
	lCusMed		:= IIF (VALTYPE(oDados[#"averageCost"]) == "L", oDados[#"averageCost"], lCusMed)
	lFechto		:= IIF (VALTYPE(oDados[#"stockClosing"]) == "L", oDados[#"stockClosing"], lFechto)
EndIf

While lContinua
	lContinua 	:= .F.
	
	If !lRestCall .And. MV_PAR06 == 1 //Revisar retroativo? == SIM
		If lContinua := SmRetroativo(dDataFec)
			cDtRetro		:= DtoS(GetMV("MV_DTRETRO"))
			cRetroativo 	+=  SubStr(cDtRetro, 7, 2) + "/" + SubStr(cDtRetro, 5, 2) + "/" + SubStr(cDtRetro, 1, 4) + CRLF
		EndIf
	EndIf
	
Begin Transaction
	If lCusEnt
		Processa({ |lEnd| lRet := LEN(M2M200Proc()) > 0})  //Rotina Custo Entrada - SM2M200
		If !lRet
			HELP(2, "NOFECHA", STR0015+" "+STR0018, STR0020)
		EndIf
   	EndIf

	If lCusMed
		If lRet
			lRet := SM3M330(lFechto)
			If !lRet
				HELP(2, "NOFECHA", STR0016+" "+STR0018, STR0020)
			EndIf
		EndIf
	EndIf
	
	If lFechto
		If lRet
			lRet := M090AtuB9(dDataFec)
			
			If !lRet
				HELP(2,"NOFECHA", STR0017+" "+STR0018, STR0020)
			EndIf
		EndIf
	EndIf      
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta o custo dos produtos com poder de/em terceiros.       ³
		//³ Rafael Almeida - 08/03/10                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Processa({|lEnd| lRet := SmCustoP3()})
		If !lRet
			HELP(2,"NOFECHA", STR0019+" "+STR0018, STR0020)
		EndIf
	EndIf
	
		If !lContinua
	If lRet
				cResulPrc	:= ""
		If lCusEnt
			cResulPrc += IIf (!EMPTY(cResulPrc), ", Custo de Entrada", "Custo de Entrada")
		EndIf
		
		If lCusMed
			cResulPrc += IIf (!EMPTY(cResulPrc), ", Custo Medio", "Custo Medio")
		EndIf

		If lFechto
			cResulPrc += IIf (!EMPTY(cResulPrc), ", Fechamento", "Fechamento")
		EndIf
		
		cResulPrc += " realizado(s) com sucesso."

				If MV_PAR06 == 1
					cResulPrc += CRLF + CRLF+ "Data(s) do(s) fechamento(s) retroativo(s):" + CRLF + cRetroativo
				EndIf
		
		If EMPTY(oDados)		
			MsgInfo(cResulPrc)
		Else
			SmRestResponse(SmTrimJson(cResulPrc))		
		EndIf
	Else
		Help(2, "ERROR", STR0018, STR0020)
		lRet := .F.		
	EndIf
		EndIf
	
End Transaction
EndDo
	
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SmRetroativo

Verifica a necessidade de fazer fechamentos retroativos.

@author Jefferson Dias
@since 10/04/2017
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function SmRetroativo(dDataFec)
Local dDtRet		:= CtoD("")
Local lRet			:= .F.
Local dDtUltFec	:= IIf(Empty(GetMV("MV_ULMES")),dDataBase(),GetMV("MV_ULMES"))

Default dDataFec := MV_PAR01

If 	(Year(dDtUltFec) == Year(dDataFec) .And. (Month(dDataFec) - Month(dDtUltFec)) > 1) .Or.; //Se o último fechamento foi feito este ano e a 2 meses ou mais
	(Year(dDtUltFec) < Year(dDataFec) .And. (Month(dDtUltFec) < 12 .Or. Month(dDataFec) > 1))//Se o último fechamento foi feito em outro ano
	
	If Day(dDtUltFec) < Day(LastDay(dDtUltFec)) //Se o último fechamento não foi feito no final do mês
		dDtRet := CtoD("01/"+ StrZero(Month(dDtUltFec),2) +"/" + Str(Year(dDtUltFec)))
	Else
		dDtRet := IIf(Month(dDtUltFec)+1 == 13,  CtoD("01/01/"+ Str(Year(dDtUltFec)+1)),;
					CtoD("01/"+ StrZero((Month(dDtUltFec)+1),2) +"/"+ Str(Year(dDtUltFec))))
	EndIf
	
EndIf

lRet	:= IIf(Empty(dDtRet),.F.,.T.)
dDtRet := IIf(lRet,LastDay(dDtRet),dDataFec)
PutMV("MV_DTRETRO", dDtRet)

Return lRet

/*/{Protheus.doc} VldDataFec

Função para fazer validações antes de iniciar o fechamento.
Esta função valida:
1º: se o cliente alterou o parâmetro MV_ULMES;
2º: se a data limite informada é menor ou igual à do último fechamento;
3º: caso o cliente nunca tenha feito fechamento, busca a data da primeira movimentação.
	Esta validação server para evitar processamentos desnecessários.

@author Jefferson Dias
@since 10/04/2017
@version 1.0
/*/
Function VldDataFec(dData)
Local lRet			:= .T.
Local dDtUltFec	:= SuperGetMV("MV_ULMES")
Local dDtFec		:= Iif(Empty(dData), dDataBase(), dData)
Local dDtSB9
Local dDtSD1
Local dDtSD2
Local dDtSD3

dDtSB9 := XSELECT #(B9_DATA) FROM (TAB SB9 WHERE B9_FILIAL = ?xFilial("SB9")? .And. DtoS(B9_DATA) <> '' ORDER -2) TOP 1
If !Empty(dDtSB9)
	If dDtSB9 != dDtUltFec
		SmHelp(2, "Parâmetro MV_ULMES","Foi identificado que o seu parâmetro MV_ULMES está com uma data diferente a do último fechamento.","O sistema irá corrigi-lo antes de iniciar o processo." + ;
				CRLF + "Data atual do parâmetro: " + DtoS(dDtUltFec) + CRLF + "Data do último fechamento: " + DtoS(dDtSB9))
		PutMv("MV_ULMES", dDtSB9)
	ElseIf dDtFec <= dDtUltFec
		lRet := .F.
		SmHelp(2, "Data do fechamento","Foi identificado que a data limite final é menor ou igual a data do último fechamento.","Revise o dado informado no parâmetro.")
	EndIf
Else //caso o cliente ainda não tenha feito fechamentos
	dDtSD1 := XSELECT #(D1_EMISSAO) FROM (TAB SD1 WHERE D1_FILIAL = ?xFilial("SD1")? .And. DtoS(D1_EMISSAO) <> '' ORDER 1) TOP 1
	dDtSD2 := XSELECT #(D2_EMISSAO) FROM (TAB SD2 WHERE D2_FILIAL = ?xFilial("SD2")? .And. DtoS(D2_EMISSAO) <> '' ORDER 1) TOP 1
	dDtSD3 := XSELECT #(D3_EMISSAO) FROM (TAB SD3 WHERE D3_FILIAL = ?xFilial("SD3")? .And. DtoS(D3_EMISSAO) <> '' ORDER 1) TOP 1
	
	If dDtSD1 < dDtSD2 .And. dDtSD1 < dDtSD3
		PutMv("MV_ULMES", dDtSD1 - 1)
	ElseIf dDtSD2 < dDtSD3
		PutMv("MV_ULMES", dDtSD2 - 1)
	Else
		PutMv("MV_ULMES", dDtSD3 - 1)
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} CheckSB7

Função para validar se existem inventários em aberto.
Caso exista, o cliente não poderá fazer o fechamento.

@author Jefferson Dias
@since 10/04/2017
@version 1.0
/*/
Function CheckSB7()
Local lRet := .T.

lRet := Empty(XSELECT #(B7_DATA) FROM (TAB SB7 WHERE B7_FILIAL = ?xFilial("SB7")? .And. DtoS(B7_DTPROC) = '' ORDER 1) TOP 1)

Return lRet
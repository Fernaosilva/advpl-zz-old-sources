#INCLUDE "FINR139.CH"
#INCLUDE "PROTHEUS.CH"

Function FINR139()

Local aArea := GetArea()
Local cDesc1
Local cDesc2
Local cDesc3 := ""
Local wRel
Local cString := "SE1"

Private titulo
Private titulo0
Private cabec0
Private cabec1
Private cabec2
Private aLinha := {}
Private aOrd := {}
Private aReturn := {OemToAnsi(STR0003),1,OemToAnsi(STR0004),1,2,1,"",1} //"Zebrado"###"Administracao"
Private cPerg := "FIN139"
Private nLastKey := 0
Private nomeprog := "FINR139"
Private tamanho := "G"

// Títulos/Cabeçalhos
titulo := OemToAnsi(STR0005) //"Posicao dos Titulos a Receber"
titulo0 := OemToAnsi(STR0024) //"Posicao dos Titulos a Receber (Filiais selecionadas para o relatorio)"
cabec1 := OemToAnsi(STR0006) //"Codigo Nome do Cliente      Prf-Numero         TP  Natureza    Data de  Vencto   Vencto  Banco  Valor Original |        Titulos Vencidos          | Titulos a Vencer | Num        Vlr.juros ou  Dias   Historico     "
cabec2 := OemToAnsi(STR0007) //"                            Parcela                            Emissao  Titulo    Real                         |  Valor Nominal   Valor Corrigido |   Valor Nominal  | Banco       permanencia  Atraso               "
cabec0 := OemToAnsi(STR0025) //"Código               Empresa                                                      Unidade de Negócio                                           Filial"

AjustaSX1()
Pergunte(cPerg,.F.)

wnrel:="FINR139" //Nome Default do relatorio em Disco
aOrd := {OemToAnsi(STR0014),; //"Por NF-e"  1.
		OemToAnsi(STR0009),; //"Por Prefixo/Numero" 2.
		OemToAnsi(STR0020),; //"Por Numero/Tipo/Prefixo" 3.
		OemToAnsi(STR0008),; //"Por Cliente" 4.
		OemToAnsi(STR0015)} //"Por Cod.Cli." 5.

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn, cString)

RptStatus({|lEnd| FA139Imp(@lEnd,wnRel,cString)},titulo)  // Chamada do Relatorio

RestArea(aArea)

Return


Static Function FA139Imp(lEnd,WnRel,cString)

Local aAreaSE1 := SE1->(GetArea())
Local aAreaSM0
Local nOrdem := aReturn[8]
Local lContinua := .T.
Local cCond1 := ""
Local cCond2 := ""
Local cChaveSe1 := ""
Local cTipos := ""
Local aStru := SE1->(dbStruct()), ni
Local aTamCli := TAMSX3("E1_CLIENTE")
Local ndecs := Msdecimais(mv_par15)
Local nVlrOrig:= 0
Local cQuery := ""
Local cFil := ""
Local aSelFil := {}
Local lGestao   := ( FWSizeFilial() > 2 )
Local lSE1Excl  := Iif( lGestao, FWModeAccess("SE1",1) == "E", FWModeAccess("SE1",3) == "E")
Local cSE1Fil  := FWModeAccess("SE1",3)
Local cSE1UN   := FWModeAccess("SE1",2)
Local cSE1Emp  := FWModeAccess("SE1",1)
Local cRngFilSE1 := ""
Local cTmpSE1Fil := ""
Local nX := 1
Local nC := 1
Local lPrtFil := .T.
Local aTmpFil := {}
Local cOrder := ""
Local nRegSM0 := SM0->(Recno())

SomaAbat("","","","R")

li := 80
m_pag := 1

aAreaSM0 := SM0->(GetArea())

If (lSE1Excl .and. mv_par16 == 1)
	If FindFunction("FwSelectGC")
		aSelFil := FwSelectGC()
	Else
		aSelFil := AdmGetFil(.F.,.F.,"SE1")
	Endif
Endif

RestArea(aAreaSM0)

If Len(aSelFil) > 1
	aSort(aSelFil)
	aSM0 := FWLoadSM0()
	nTamEmp := Len(FWSM0LayOut(,1))
	nTamUnNeg := Len(FWSM0LayOut(,2))
	For nX := 1 To Len(aSelFil)
		If li > 58
			cabec(titulo0,cabec0,"",nomeprog,tamanho,GetMv("MV_COMP"))
		EndIf
		nLinha := Ascan(aSM0,{|sm0|,sm0[SM0_CODFIL] == aSelFil[nX]})
		If nLinha > 0
			cFilSel := Substr(aSM0[nLinha,SM0_CODFIL],1,nTamEmp)
			cFilSel += " "
			cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + 1,nTamUnNeg)
			cFilSel += " "
			cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + nTamUnNeg + 1)
			@ li,0 PSAY cFilSel
			@ li,21 PSAY aSM0[nLinha,SM0_DESCEMP]
			@ li,82 PSAY aSM0[nLinha,SM0_DESCUN]
			@ li++,143 PSAY aSM0[nLinha,SM0_NOMRED]
		Endif
	Next
	cRngFilSE1 := GetRngFil( aSelFil, "SE1", .T., @cTmpSE1Fil )
	aAdd(aTmpFil, cTmpSE1Fil)
	cFilSE1 := " SE1.E1_FILIAL "+ cRngFilSE1 + " AND "
	li := 80
Else
	aSelFil := {cFilAnt}
	cFilSE1 := " SE1.E1_FILIAL = '"+ xFilial("SE1",aSelFil[1]) + "' AND "
EndIf

If nOrdem = 4
	aEval(SE1->(DbStruct()),{|e| If(!Alltrim(e[1])$"E1_FILIAL#E1_NOMCLI#E1_CLIENTE#E1_LOJA#E1_PREFIXO#E1_NUM#E1_PARCELA#E1_TIPO", cQuery += ","+AllTrim(e[1]),Nil)})
	cQuery := "SELECT E1_FILIAL, E1_NOMCLI, E1_CLIENTE, E1_LOJA, E1_PREFIXO, E1_NUM,E1_PARCELA, E1_TIPO, "+ SubStr(cQuery,2)
	cOrder := "E1_FILIAL"
Else
	cQuery := "SELECT * "
EndIf

cQuery += "  FROM "+	RetSqlName("SE1") + " SE1"
cQuery += " WHERE " + cFilSE1
cQuery += " D_E_L_E_T_ <> '*' "

IF nOrdem = 1
	cOrder := "E1_FILIAL," + SqlOrder(SE1->(IndexKey(19)))
	cCond1 := "E1_NFELETR >= ''"
	cCond2 := "E1_NFELETR"
	titulo += OemToAnsi(STR0016)  //" - Por NF-e"*/"
Elseif nOrdem = 2
	cOrder := "E1_FILIAL," + SqlOrder(SE1->(IndexKey(1)))
	cCond1 := "E1_NUM <= mv_par06"
	cCond2 := "E1_NUM"
	titulo += OemToAnsi(STR0018)  //" - Por Numero"
ElseIf nOrdem == 3
	cChave := "E1_FILIAL+E1_NUM+E1_TIPO+E1_PREFIXO+E1_PARCELA"
	cOrder := SqlOrder(cChave)
	cCond1 := "E1_NUM <= mv_par06"
	cCond2 := "E1_NUM"
	titulo += OemToAnsi(STR0021)  //" - Numero/Prefixo"	
Elseif nOrdem = 4
	cChaveSe1 := "E1_FILIAL+E1_NOMCLI+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO"
	cOrder := SqlOrder(cChaveSe1)
	cCond1 := "E1_CLIENTE <= mv_par02"
	cCond2 := "E1_CLIENTE + E1_LOJA"
	titulo += OemToAnsi(STR0017)  //" - Por Cliente
Elseif nOrdem = 5
	cOrder := "E1_FILIAL," + SqlOrder(SE1->(IndexKey(2)))
	cCond1 := "E1_CLIENTE <= mv_par02"
	cCond2 := "E1_CLIENTE"
	titulo += OemToAnsi(STR0019)  //" - Por Cod.Cliente"	
Endif

cFilterUser:=aReturn[7]
Set Softseek Off

cQuery += " AND E1_CLIENTE between '" + mv_par01        + "' AND '" + mv_par02 + "'"
cQuery += " AND E1_PREFIXO between '" + mv_par03        + "' AND '" + mv_par04 + "'"
cQuery += " AND E1_NUM     between '" + mv_par05        + "' AND '" + mv_par06 + "'"
cQuery += " AND E1_NFELETR between '" + mv_par07        + "' AND '" + mv_par08 + "'"
cQuery += " AND E1_VENCREA between '" + DTOS(mv_par09)  + "' AND '" + DTOS(mv_par10) + "'"
cQuery += " AND E1_EMISSAO between '" + DTOS(mv_par13)  + "' AND '" + DTOS(mv_par14) + "'"
cQuery += " ORDER BY " + cOrder

cQuery := ChangeQuery(cQuery)

SE1->(dBCloseArea())

dbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),'SE1',.F.,.T.)

For ni := 1 to Len(aStru)
	If aStru[ni,2] != 'C'
		TCSetField('SE1', aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])
	Endif
Next

SE1->(dBGoTop())

While &cCond1 .and. !SE1->(Eof()) .and. lContinua

	If cFil != SE1->E1_FILIAL
		cFil := SE1->E1_FILIAL
		lPrtFil := .T.
	EndIf

	IF	lEnd
		@PROW()+1,001 PSAY OemToAnsi(STR0023)  //"CANCELADO PELO OPERADOR"
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtrar com base no Pto de entrada do Usuario...             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄJose Lucas, Localiza‡”es ArgentinaÄÙ
	If !Empty(cTipos)
		If !(SE1->E1_TIPO $ cTipos)
			SE1->(dbSkip())
			Loop
		Endif
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Considera filtro do usuario                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cFilterUser).and.!(&cFilterUser)
		SE1->(dbSkip())
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se titulo, apesar do E1_SALDO = 0, deve aparecer ou ³
	//³ nÆo no relat¢rio quando se considera database ³
	//³ ou caso nÆo se considere a database, se o titulo foi totalmen³
	//³ te baixado.																  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF !Empty(SE1->E1_BAIXA) .and. (SE1->E1_SALDO == 0 .and. SE1->E1_BAIXA <= dDataBase)
		SE1->(dbSkip())
		Loop
	EndIF

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se esta dentro dos parametros ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF SE1->E1_CLIENTE < mv_par01 .OR. SE1->E1_CLIENTE > mv_par02 .OR. ;
		SE1->E1_PREFIXO < mv_par03 .OR. SE1->E1_PREFIXO > mv_par04 .OR. ;
		SE1->E1_NUM	 	 < mv_par05 .OR. SE1->E1_NUM 		> mv_par06 .OR. ;
		SE1->E1_NFELETR  < mv_par07 .OR. SE1->E1_NFELETR	> mv_par08 .OR. ;
		SE1->E1_VENCREA < mv_par09 .OR. SE1->E1_VENCREA > mv_par10 .OR. ;
		SE1->E1_EMISSAO < mv_par13 .OR. SE1->E1_EMISSAO > mv_par14 .OR. ;
		!&(fr139IndR(cFil))
		SE1->(dbSkip())
		Loop
	Endif

	dbSelectArea("SA1")
	MSSeek(cFilial+SE1->E1_CLIENTE+SE1->E1_LOJA)
	dbSelectArea("SA6")
	MSSeek(cFilial+SE1->E1_PORTADO)
	dbSelectArea("SE1")

	IF li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
	EndIF

	If lPrtFil
		If mv_par16 == 1 .And. cSE1Emp == "E"
			li += 2
			@li,0 PSAY STR0026 + cFil // "Filial : "
			li += 2
		EndIf
		lPrtFil := .F.
	EndIf

	@li, 0 PSAY SE1->E1_PREFIXO+"-"+SE1->E1_NUM+"-"+SE1->E1_PARCELA
	@li, 19 PSAY SE1->E1_NFELETR
	@li, 29 PSAY SE1->E1_CLIENTE + " " + SE1->E1_LOJA + "   " + SubStr(SA1->A1_NREDUZ,1,17)
	li := IIf (aTamCli[1] > 6,li+1,li)

	If SE1->E1_TIPO$MVABATIM
		@li,59 PSAY "["
	Endif

	@li, 60 PSAY SE1->E1_TIPO

	If SE1->E1_TIPO$MVABATIM
		@li,63 PSAY "]"
	Endif

	@li, 64 PSAY SE1->E1_NATUREZ
	@li, 75 PSAY SE1->E1_EMISSAO
	@li, 86 PSAY SE1->E1_VENCTO
	@li, 97 PSAY SE1->E1_VENCREA
	@li, 108 PSAY SE1->E1_PORTADO+" "+SE1->E1_SITUACA
	nVlrOrig := Round(NoRound(xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,mv_par15,SE1->E1_EMISSAO,ndecs+1,If(cPaisLoc=="BRA",SE1->E1_TXMOEDA,0))* If(SE1->E1_TIPO$MVABATIM+"/"+MV_CRNEG+"/"+MVRECANT, -1,1),nDecs+1),nDecs)
	@li,114 PSAY nVlrOrig Picture TM(nVlrOrig,15,nDecs)

	SE1->(dbSkip())
	li++
	
Enddo

SE1->(dBCloseArea())

For nX := 1 TO Len(aTmpFil)
	CtbTmpErase(aTmpFil[nX])   
Next

If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	Ourspool(wnrel)
Endif

MS_FLUSH()

SE1->(ChKFile())
dbSelectArea("SE1")
RestArea(aAreaSE1)
RestArea(aAreaSM0)

Return


Function fr139IndR(cFil)

Local cString
Default cFil := xFilial("SE1")

cString := 'E1_FILIAL== "'+cFil+'" .And.'
cString += 'E1_CLIENTE>="'+mv_par01+'".and.E1_CLIENTE<="'+mv_par02+'".And.'
cString += 'E1_PREFIXO>="'+mv_par03+'".and.E1_PREFIXO<="'+mv_par04+'".And.'
cString += 'E1_NUM>="'+mv_par05+'".and.E1_NUM<="'+mv_par06+'".And.'
cString += 'DTOS(E1_VENCREA)>="'+DTOS(mv_par09)+'".and.DTOS(E1_VENCREA)<="'+DTOS(mv_par10)+'".And.'
cString += 'E1_NFELETR>="'+mv_par07+'".and.E1_NFELETR<="'+mv_par08+'".And.'
cString += 'DTOS(E1_EMISSAO)>="'+DTOS(mv_par13)+'".and.DTOS(E1_EMISSAO)<="'+DTOS(mv_par14)+'"'

Return cString


Static Function AjustaSX1()

Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

If !MsSeek(PadR("FIN139",Len(SX1->X1_GRUPO))+"16")
	//Pergunta 16 - Seleciona Filiais ?
	aHelpPor := {"Escolha Sim se deseja selecionar ","as filiais. ","(Esta pergunta somente terá efeito em ","ambiente TOTVSDBACCESS (TOPCONNECT) / ","TReport)"}
	aHelpSpa := {"La opción Sí, permite seleccionar ","las sucursales. ","(Esta pregunta solo tendra efecto en el ","entorno TOTVSDBACCESS (TOPCONNECT) / ","TReport)"}
	aHelpEng := {"Enter Yes if you want to select ","the branches. ","(This question affects TOTVSDBACCESS ","(TOPCONNECT) / TReport environment only)"}
	PutSx1( "FIN139", "16", "Seleciona Filiais?" ,"¿Selecciona sucursales?" ,"Select Branches?","MV_CHG","N",1,0,2,"C","","","","S","mv_par16","Sim","Si ","Yes","","Nao","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P.FIN13916.",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

Return
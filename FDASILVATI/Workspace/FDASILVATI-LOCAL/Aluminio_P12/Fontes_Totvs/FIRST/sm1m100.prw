#INCLUDE "sm1m100.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "ISAMQry.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SM1M100  ³ Autor ³ Wanderley Goncalves   ³ Data ³ 08.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Recalcula os saldos bancarios dentro de um determinado     ³±±
±±³          ³ periodo                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1M100(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M100()
Local lRet
Local aContent := SmRestContent()
LOCAL nOpca	:=0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg
Local aPerg := {}
Local aChaves
Local aBankIds
Local oLayout
Local cTable
Local nIndex
Local nI

Private cCadastro := STR0001 //"Recálculo de Saldos Bancários"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Do Banco                                         ³
//³ mv_par02 // Ate o Banco                                      ³
//³ mv_par03 // Da Agˆncia                                       ³
//³ mv_par04 // At‚ a Agˆncia                                    ³
//³ mv_par05 // Da Conta                                         ³
//³ mv_par06 // At‚ a Conta                                      ³
//³ mv_par07 // A partir da Data                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aPerg,{"M1M100","01","De Banco           ?","¨De Banco          ?","From Bank          ?","mv_ch1","C",03,0,0,"G","","mv_par01","","","","   ","","","","","","","","","","","","","","","","","","","","","SA6"})
Aadd(aPerg,{"M1M100","02","De Agencia         ?","¨De Agencia        ?","From Branch        ?","mv_ch2","C",05,0,1,"G","","mv_par02","","","","     ","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M1M100","03","De Conta           ?","¨De Cuenta         ?","From Account       ?","mv_ch3","C",10,0,1,"G","","mv_par03","","","","          ","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M1M100","04","Ate Banco          ?","¨A Banco           ?","To Bank            ?","mv_ch4","C",03,0,0,"G","","mv_par04","","","","ZZZ","","","","","","","","","","","","","","","","","","","","","SA6"})
Aadd(aPerg,{"M1M100","05","Ate Agencia        ?","¨A Agencia         ?","To Branch          ?","mv_ch5","C",05,0,1,"G","","mv_par05","","","","ZZZZZ","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M1M100","06","Ate Conta          ?","¨A Cuenta          ?","To Account         ?","mv_ch6","C",10,0,1,"G","","mv_par06","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{"M1M100","07","A partir de        ?","Desde              ?","From Date          ?","mv_ch7","D",08,0,0,"G","","mv_par07"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})

CreateSX1(aPerg)

Pergunte("M1M100",.F.)

If Empty(aContent)
	DEFINE MSDIALOG oDlg FROM 150,220 TO 388,600 TITLE cCadastro PIXEL
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	
	@ 1,2 SAY STR0002 of oDlg  //"Este programa tem como objetivo recalcular e analisar os saldos "
	@ 2,2 SAY STR0003 of oDlg  //"Bancários dia a dia de um determinado período até a data base do"
	@ 3,2 SAY STR0004 of oDlg  //"sistema. Utilizando no caso de haver necessidade de retroagir a "
	@ 4,2 SAY STR0005 of oDlg  //"movimentação bancária. Use como referência a data em que o saldo"
	@ 5,2 SAY STR0006 of oDlg  //"ficou defasado. "
	
	@100,070 BUTTON STR0007 SIZE 35 ,10   FONT oDlg:oFont  OF oDlg PIXEL ACTION Pergunte("M1M100",.T. )  //'Parâmetros'
	@100,107 BUTTON STR0008 SIZE 35 ,10   FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL //'<< Cancela' //'<< Cancela'
	@100,145 BUTTON STR0009 SIZE 35 ,10   FONT oDlg:oFont ACTION (nOpca:=1,oDlg:End())  OF oDlg PIXEL //'Confirma >>' //'Confirma >>'
	
	ACTIVATE MSDIALOG oDlg //CENTERED
	
	If nOpca == 1
		Processa({|lEnd| M100Processa()})  // Chamada da funcao de reconcilia‡Æo
	Endif
Else
/* Modelo
POST: http://localhost:8087/cnpj/first/api/v1/BankBalanceRecalc
{
   bankid                   : "MDAxLDAxMjQ0LDAwMDAwNTI2MTc=",
   initialDate              : "BANCO DO BRASIL",
}
*/
	Private ENTITY_ID
	aChaves := Array(#)
	oLayout := SmJsonlayout("bank", "GET")
	oLayout := oLayout[1]
	aChaves[#"bankIds"] := aBankIds := aContent[#"bankIds"]
	Default aChaves := {}
	cTable  := .oLayout[#"table"]
	nIndex  := .oLayout[#"index"]
	Default nIndex := 1
	dbSelectArea(cTable)
	For nI := 1 to Len(aBankIds)
		//Para garantir que existe
		ENTITY_ID := aBankIds[nI]
		SmSkLayout(oLayout,, "put", cTable, nIndex)
		If Empty(MV_PAR01) .Or. MV_PAR01 > A6_BANCO
			MV_PAR01 := SA6->A6_BANCO
		EndIf
		If Empty(MV_PAR02) .Or. MV_PAR02 > A6_AGENCIA
			MV_PAR01 := SA6->A6_AGENCIA
		EndIf
		If Empty(MV_PAR03) .Or. MV_PAR03 > A6_CONTA
			MV_PAR01 := SA6->A6_CONTA
		EndIf
		If Empty(MV_PAR04) .Or. MV_PAR04 < A6_BANCO
			MV_PAR04 := SA6->A6_BANCO
		EndIf
		If Empty(MV_PAR05) .Or. MV_PAR05 < A6_AENCIA
			MV_PAR05 := SA6->A6_AGENCIA
		EndIf
		If Empty(MV_PAR06) .Or. MV_PAR06 < A6_CONTA
			MV_PAR05 := SA6->A6_CONTA
		EndIf
		aBankIds[nI] := &(IndexKey(1))
	Next
	lRet     := .T.
	Default MV_PAR01 := Padr(" ", TamSX3("A6_BANCO")[1])
    Default MV_PAR02 := Padr("zz", TamSX3("A6_AGENCIA")[1])
    Default MV_PAR03 := Padr("  ", TamSX3("A6_CONTA")[1])
	Default MV_PAR04 := Padr("zz", TamSX3("A6_BANCO")[1])
    Default MV_PAR05 := Padr("  ", TamSX3("A6_AGENCIA")[1])
    Default MV_PAR06 := Padr("zz", TamSX3("A6_CONTA")[1])
    aChaves[#"MV_PAR01"] := MV_PAR01
    aChaves[#"MV_PAR02"] := MV_PAR02
    aChaves[#"MV_PAR03"] := MV_PAR03
    aChaves[#"MV_PAR04"] := MV_PAR04
    aChaves[#"MV_PAR05"] := MV_PAR05
    aChaves[#"MV_PAR06"] := MV_PAR06
    MV_PAR07 := STOD(aContent[#"initialDate"])
    aChaves[#"MV_PAR07"] := MV_PAR07

	If Empty(MV_PAR07)
		Help(2, "ERRO", "initialDate não informado", "")
		lRet := .F.
	ElseIf !SMRESTSTART("SM1M100", 1, "M1M100REST", aChaves)
		HELP(2, "NOLOCK", "Não foi possível iniciar o processo.", "Cheque se ele já não está em execução")
		lRet := .F.
	EndIf
	FWFreeObj(aChaves)
EndIf

Return lRet

Function M1M100REST(cDados, cNewEmp, cNewFil)

Return SmRestBackground(cDados, "SM1M100", STR0004, "PurchaseRequestbyPo", cNewEmp, cNewFil, {|| M100Processa() })

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M100Processa     ³ Wanderley Goncalves   ³ Data ³ 07.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Recalcula os saldos bancarios dentro de um determinado     ³±±
±±³          ³ periodo                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M100Processa()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M100Processa()
Local aContent := SmRestContent()
Local lRestCall := !Empty(aContent)
LOCAL nSaldoIni
LOCAL nEntradas
LOCAL nSaidas, nData, cCond
LOCAL dDataMovto
LOCAL cChave
LOCAL cIndex  := ""
Local nChave  := 0
Local aChaves


If lRestCall
	MV_PAR01 := aContent[#"MV_PAR01"] 
    MV_PAR02 := aContent[#"MV_PAR02"] 
    MV_PAR03 := aContent[#"MV_PAR03"] 
    MV_PAR04 := aContent[#"MV_PAR04"] 
    MV_PAR05 := aContent[#"MV_PAR05"] 
    MV_PAR06 := aContent[#"MV_PAR06"]
    MV_PAR07 := aContent[#"MV_PAR07"][1]
    aChaves := aContent[#"bankIds"]
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra o arquivo por tipo e vencimento                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE5")
cIndex 	:= CriaTrab(nil,.f.)
cChave  	:= "E5_FILIAL+E5_BANCO+E5_AGENCIA+E5_CONTA+DTOS(E5_DTCRED)"
cCond		:= 'dtos(E5_DTCRED)>="'+dtos(mv_par07)+'" .And. E5_FILIAL == "'+xFilial("SE5")+'"'
IndRegua("SE5",cIndex,cChave,,cCond,STR0010)   //"Selecionando Registros..."
nIndexSE5 := RetIndex("SE5")
#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF

ProcRegua(RecCount())

dbSetOrder(nIndexSE5+1)
dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia rec lculo dos saldos, atrav‚s da movimenta‡„o banc ria³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "SA6" )
DbSetOrder(1)
dbSeek(xFilial("SA6")+mv_par01 + mv_par02 + mv_par03,.T.)

Do While !Eof() .and. (!Empty(aChaves) .Or. SA6->A6_BANCO+SA6->A6_AGENCIA+SA6->A6_CONTA <=;
 					mv_par04 + mv_par05 + mv_par06 .And. SA6->A6_FILIAL == xFilial("SA6"))
	IncProc(STR0012) //"Atualizando Saldo Bancário"
	If !Empty(aChaves)
		If nChave < Len(aChaves)
			nChave++
			dbSeek(aChaves[nChave])
		ElseIf nChave > 0
			Exit //Sai do laço porque já passou por todas as chaves solicitadas
		Endif
	EndIf 
	dbSelectArea("SA6")
	cBanco   := A6_BANCO
	cAgencia := A6_AGENCIA
	cConta   := A6_CONTA
	nSaldoIni:= 0
	nEntradas:= 0
	nSaidas  := 0

	If cAgencia < mv_par02 .or. cAgencia > mv_par05 .or. cConta < mv_par03 .or. cConta > mv_par06
		dbSkip( )
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Localiza Saldo de Partida.                              ³
	//³ Observe que o programa retorna um registro no banco de  ³
	//³ dados, portanto a data de referencia ‚  a data em que   ³
	//³ o saldo ficou errado, n„o a data correta do saldo.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "SE8" )
	DbSetOrder(1)
	dbSeek(xFilial("SE8")+cBanco+cAgencia+cConta+Dtos(mv_par07),.T. )
	dbSkip( -1 )
	If  E8_BANCO != cBanco .or. E8_AGENCIA != cAgencia .or. E8_CONTA != cConta .or. BOF() .or. EOF()
		nSaldoIni := 0
	Else
		nSaldoIni := E8_VALOR
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Localiza movimenta‡„o banc ria                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "SE5" )
	dbSetOrder(nIndexSE5+1)
	dbSeek(xFilial("SE5")+cBanco+cAgencia+cConta+Dtos(mv_par07),.T.)
	Do While !Eof() .and. E5_BANCO+E5_AGENCIA+E5_CONTA == cBanco+cAgencia+cConta .And. SE5->E5_FILIAL == xFilial("SE5")
		dDataMovto := E5_DTCRED
		Do While !Eof() .and. E5_BANCO+E5_AGENCIA+E5_CONTA+dtos(E5_DTCRED) == cBanco+cAgencia+cConta+dtos(dDataMovto) .And. SE5->E5_FILIAL == xFilial("SE5")
			If E5_SITUACA = "C"     //Cancelado
				dbSkip()
				Loop
			Endif
			
			If IsCobDesc() .And. E5_FLUXO=="2" .And. E5_RECPAG = "R"  //Títulos de cobrança descontada que não atualizam saldo
				dbSkip()
				Loop
			Endif

			dbSelectArea("SE5")
			If  E5_RECPAG = "R"       
			   If cPaisLoc == "BRA"
				  nEntradas += E5_VALPAG
			   Else                     
				  nEntradas += E5_VALBCO  //Valor na moeda do banco			   
			   EndIf   
			Else
			   If cPaisLoc == "BRA"			
				  nSaidas += E5_VALPAG
			   Else 
				  nSaidas += E5_VALBCO  //Valor na moeda do banco			   
			   EndIf	  
			EndIf
			dbSkip()
		EndDo  // Quebra da data
		dbSelectArea("SE8")
		dbSeek(xFilial("SE8")+cBanco+cAgencia+cConta+Dtos(dDataMovto))
		If Eof()
			RecLock("SE8",.t.)
		Else
			RecLock("SE8",.f.)
		Endif
		Replace 	E8_BANCO    With cBanco,;
					E8_AGENCIA  With cAgencia,;
					E8_CONTA    With cConta,;
					E8_DATA     With dDataMovto,;
               E8_VALOR    With nSaldoIni+nEntradas-nSaidas,;
               E8_FILIAL   With xFilial("SE8")
		MsUnlock()
		dbSelectArea("SE5")
		If !(SE5->(Eof())) .and. E5_BANCO+E5_AGENCIA+E5_CONTA == cBanco+cAgencia+cConta 
			For nData := dDataMovto+1 to ((SE5->E5_DTCRED) - 1)
				dbSelectArea("SE8")
				If	dbSeek(xFilial("SE8")+cBanco+cAgencia+cConta+dtos(nData))
					RecLock("SE8",.F.,.T.)
					dbDelete()
					MsUnlock()
				EndIf	
			Next
		Endif
		dbSelectArea("SE5")
	EndDo  // Fecha Primeiro Loop do SE5
	DbSelectArea("SA6")
	SA6->(dbSkip())
EndDo
dbSelectArea("SE5") 
RetIndex( "SE5")
Set Filter To
If !Empty(cIndex)
	ferase( cIndex+OrdBagExt())
EndIf

If lRestCall
	SmRestResponse('{"result": "Recalculo finalizado com sucesso"}')
Else
	MsgInfo(STR0011) //"Operação concluída com sucesso!"
EndIf

Return .T.
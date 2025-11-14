#INCLUDE "sm1m010.ch" 
#INCLUDE "PROTHEUS.CH"
#include "TBICONN.ch"
#include "ISAMQry.ch"
#INCLUDE "FWMVCDEF.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1M010  ³ Autor ³ Marcelo               ³ Data ³ 02-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao de Contas a Receber                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M010(lManutCall,nCallOpcx)
     

Local cPerg := "M1M010"
Local bCodeF12
Local bBlock
Local lRet := .T.
Local cAux

DEFAULT lManutCall := .F.
PRIVATE aRotina	:= menudef()

PRIVATE cBancoAdt		:= CriaVar("SA6","A6_BANCO")
PRIVATE cAgenciaAdt	:= CriaVar("SA6","A6_AGENCIA")
PRIVATE cNumCon		:= CriaVar("SA6","A6_CONTA")
Private cArq    		:= "SE1" //Utilizada rotina de compensacao

PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI,MVABATIM
PRIVATE checkrest := .F.
PRIVATE nopcpro


//Carrega variaveis com a definicao default dos tipos de titulos financeiro
CarTpTit()

SmPergunte(cPerg)

bCodeF12 := SetKey( VK_F12 )
SetKey( VK_F12, { || Pergunte(cPerg,.T.) } )

If nCallOpcx<>Nil
	dbSelectArea("SE1")

		do case
		case nCallOpcx = 55						 
			lRet := M010Baixa("SE1",,,.T.)  
		case nCallOpcx = 56  
			nopcpro := nCallOpcx
			lRet := M010ExChq()
		case nCallOpcx = 14
			lRet := M010Comp("SE1")
		OTHERWISE
			cAux := aRotina[ nCallOpcx,2 ]
			If "(" $ cAux
				lRet := &cAux
			Else
				lRet := &cAux.(Alias(), STR0009,,)
			EndIf
		endcase  
	
Else
	If !lManutCall
		mBrowse("SE1",STR0009,aRotina,,,,,M020Legenda("SE1")) //"Contas a Receber"
	Else
		AxManut("SE1",STR0009,2)
	EndIf
EndIf

SetKey( VK_F12, bCodeF12 )

Return(lRet)  

Static Function menudef()
Local aRotina    := {}
Local lAllMenu := FWIsAllMenu()

Aadd(aRotina,{ STR0001,"AxPesqui",	 		1}) // 1
Aadd(aRotina,{ STR0002,"M010Visu",    		2}) // 2
Aadd(aRotina,{ STR0003,"M010Inclui", 	 	3}) // 3
Aadd(aRotina,{ STR0004,"M010Alter",  	 	4}) // 4
Aadd(aRotina,{ STR0005,"M010Baixa",  	 	4}) // 5
Aadd(aRotina,{ STR0158,"BaixaMult",  	 	4}) // 6
Aadd(aRotina,{ STR0006,"M010Cancel", 		5}) // 7
Aadd(aRotina,{ STR0148,"M010CobDes", 		4}) // 8
Aadd(aRotina,{ STR0007,"M010Deleta", 		5}) // 9
Aadd(aRotina,{ STR0051,"AxPrint",     		7}) //10
Aadd(aRotina,{ STR0056,"SmPrtBol('SE1',0)",	8}) //11
Aadd(aRotina,{ STR0057,"SM1M260",     		9}) //12
Aadd(aRotina,{ STR0078,"M010Renego",	0 , 8}) //13
Aadd(aRotina,{ STR0091,"M010Comp", 		0 , 4}) //14
Aadd(aRotina,{ STR0092,"M010MEst", 		0 , 4}) //15
Aadd(aRotina,{ STR0008,"M010Legenda", 	0 , 6}) //16
Aadd(aRotina,{ STR0144,"M010AltObs", 	0 , 4}) //17
Aadd(aRotina,{ STR0132,"M010Chk", 	  		9}) //18
Aadd(aRotina,{ STR0161,"M010MltBol", 	  	10}) //19
Aadd(aRotina,{ STR0157,"CtRecF12",			11}) //20
Aadd(aRotina,{ STR0174,"ChqCtrE1",			5}) //21

If lAllMenu .Or. GetMv("MV_MULTRAT") == "S" 
	aAdd(aRotina, { STR0159,"SmTitRateio"   , 0 , 3})
EndIf

//TODO - Será adicionada posteriormente
//aAdd(aRotina, { STR0165, "M010Padr", 0 , 3})

return aRotina	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010Tudok³ Autor ³ Edson Maricate         ³ Data ³ 04-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se os campos obrigatorios na Enchoice.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010TudOk()
Local lRet	:= .T.                  
Local lCNAB
Local aMsgSac
Local aMsgFco
Local aAreaSM2   := SM2->( GetArea() )
Local cAntClient := "1"
Local aAreaSA1   := SA1->( GetArea() )
Local cRatObr   := Upper(GetMV("MV_RATOBR"))
Local lRatObr   := Substr(cRatObr,AT("CONREC=",cRatObr)+7,1) == "1"

cAntClient := Posicione("SA1",1,SE1->E1_PESSOA,"A1_VENCIM")

RestArea( aAreaSA1 )

lCNAB := (M->E1_CNAB == "1") 

dbSelectArea("SE1")
aMsgSac := QuebraEnter(M->E1_MSGSAC, 100)
aMsgFco := QuebraEnter(M->E1_MSGFCOM, 40)

If Altera == Nil
	Altera := .F.
EndIf

If Altera
   If M->E1_VENCTO < M->E1_EMISSAO .Or. AllTrim(cAntClient) != "2" .AND. M->E1_VENCREA < M->E1_VENCTO
   	Help(2,"M010TudOk",STR0093,"") //"A data de vencimento e vencimento real não pode ser menor que a data de emissão."
   	lRet	:= .F.
   EndIf
EndIf

If lCNAB .And. !Empty(M->E1_BANCO+M->E1_AGENCIA+M->E1_CONTA)
	Do Case
	Case Empty(M->E1_BANCO)
		Help(2,"M010TudOk",STR0011,STR0012) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se o codigo do banco foi informado corretamente."
		lRet := .F.
	Case Empty(M->E1_AGENCIA)
		Help(2,"M010TudOk",STR0011,STR0013) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a agencia do banco foi informada corretamente."
		lRet := .F.
	Case Empty(M->E1_CONTA)
		Help(2,"M010TudOk",STR0011,STR0014) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a conta do banco foi informada corretamente."
		lRet := .F.
	EndCase
EndIf

If lRet
	lRet := M1M010VCNAB('M010TudOk',lCNAB)
EndIf

If FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
	If Len(aMsgSac) > 22 .And. AllTrim(M->E1_BANCO) == "033"
		M010VisMsg(aMsgSac,"Recibo",AllTrim(M->E1_BANCO))
		lRet := .F.
	EndIf 
		
	If Len(aMsgSac) > 45 .And. AllTrim(M->E1_BANCO) == "356"
		M010VisMsg(aMsgSac,"Recibo",AllTrim(M->E1_BANCO))
		lRet := .F.
	EndIf 

	If Len(aMsgFco) > 3
		M010VisMsg(aMsgFco,"Ficha",AllTrim(M->E1_BANCO))
		lRet := .F.
	EndIf
	
	If Len(aMsgFco) > 0  .And. AllTrim(M->E1_BANCO) == "356" .And. !Empty(aMsgFco[1])
			M010VisMsg(aMsgFco,"Ficha",AllTrim(M->E1_BANCO))
			lRet := .F.    
	EndIf
EndIf
	
If lRet .And. (M->E1_CNAB == "1" .And. M->E1_LOCIMP == "1" .And. M->E1_CART == "1")
	Help(2,"M010TudOk",STR0071,STR0072) //"Inconsistência na escolha de parâmetros"###"Sendo um título enviado por CNAB e a impressão do boleto no CLIENTE, a carteira não pode ser SIMPLES SEM REGISTRO"
	lRet := .F.
EndIf

If lRet .And. M->E1_MOEDA <> "1"
	DbSelectArea("SM2")
	DbGoTop()
	If Eof()
		Help(2,"M010TudOk",STR0122,STR0123) //"Não existe moeda cadastrada"###"Executar o cadastro de moedas"
		lRet := .F.
	Else
		If xMoeda(M->E1_VALOR,Val(M->E1_MOEDA),1,dDataBase()) == 0
			Help(2,"M010TudOk",STR0124,STR0125) //"Moeda cadastrada com valor ZERO"###"Atualizar o cadastro de moedas"
			lRet := .F.
		EndIf
	EndIf
EndIf

If lRet .And. (lRatObr .and. Type("aColsSDE") != 'U' .and. Len(aColsSDE) ==  0)
	SmHelp(2, "RATEIO", STR0163, STR0164) //Título não possui rateio. ##É necessário informar o rateio, ou alterar o parâmetro MV_RATOBR.
	lRet := .F.
EndIf

If !IsInCallStack("SM1M140") .And. M->E1_VALOR != SE1->E1_VALOR //se houve alteração no valor
	lAtuRat := .T.
EndIf

If lRet .And. !IsInCallStack("SM1M140") .And. !Empty(M->E1_NUMBCO)
	NextNumBco(M->E1_BANCO + M->E1_AGENCIA + M->E1_CONTA)
EndIf	


RestArea( aAreaSM2 )

Return lRet

Static Function IsTitulo()
Local lIsTitulo := .T.
Local oMdl

If FunName() == "SM1A020"
	lIsTitulo := .F.
Else
	oMdl := FWModelActive()
	If Valtype(oMdl) == "O" .And. oMdl:GetId() == "SM1A020"
		lIsTitulo := .F.
	EndIf
EndIf

Return lIsTitulo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010VldJr³ Autor ³ Bianca Massarotto      ³ Data ³ 12-07-2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida juros - Banco Santander                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010BSB(cVld)
Local lRet       := .T.
Local lIsTitulo  := IsTitulo()
Local cTpJuros   := IIF(lIsTitulo, M->E1_TPJUROS, M->A6_TPJUROS)
Local cBaixa     := IIF(lIsTitulo, M->E1_BAIXA, 	M->A6_BAIXA)
Local cInstDes   := IIF(lIsTitulo, M->E1_INSTDES, M->A6_INSTDES)
Local nTxJuros   := IIF(lIsTitulo, M->E1_TXJUROS, M->A6_TXJUROS)
Local nDBaixa    := IIF(lIsTitulo, M->E1_DBAIXA, 	M->A6_DBAIXA)
Local dDtaDesc   := IIF(lIsTitulo, M->E1_DTADESC, M->A6_DTADESC)

If cVld == "1"
	If ( cTpJuros == "1" )
		If ( nTxJuros > 2.00 )
			Help(2,"M010TudOk", STR0094 , STR0095 ) //"A taxa de juros ao dia nao pode ser maior que 2,00"###"Verifique o preenchimento do campo Taxa Juros."
			lRet := .F.
		EndIf
	ElseIf ( cTpJuros == "2" )
		If ( nTxJuros > 59.99 )
			Help(2,"M010TudOk", "A taxa de juros ao dia nao pode ser maior que 59,99" , "Verifique o preenchimento do campo Taxa Juros." )
			lRet := .F.
		EndIf
	EndIf
ElseIf cVld == "2"
	/*If !Empty( M->E1_BAIXA ) .And. !Empty( M->E1_PROST )
		If ( M->E1_BAIXA != "2" )
			If ( M->E1_PROST != "0" )
				Help(2,"M010TudOk","Nao e permitido que um mesmo titulo contenha 'Baixa' e 'Protesto'." , "Verifique o preenchimento dos campos Baixa e Protesto." )
				lRet := .F.
			EndIf
		EndIf
	EndIf*/
ElseIf cVld == "3"
	/*If ( M->E1_CART == "3" )
		If !( M->E1_ESPEC $ "02/04" )
			Help(2,"M010TudOk", "Para titulos de Penhor com Registro, so e permitido especie de Duplicata Mercantil ou Duplicata de Serviço" , "Verifique o preenchimento dos campos Carteira e Especie." )
			lRet := .F.
		EndIf
	EndIf*/
ElseIf cVld == "4"
	If !Empty( cBaixa )
		If cBaixa != "2"
			If ( nDBaixa = 0 )
				Help(2,"M010TudOk", STR0096 , "" ) //"Digitar a quantidade de dias para Baixa."
				lRet := .F.
			EndIf
		Else
			If (nDBaixa > 0)
				Help(2,"M010TudOk", STR0097 , STR0098 ) //"Nao devera haver valor no campo Dias Baixa, pois o Titulo esta configurado para nao Baixar."###"Verifique o preenchimento dos campos Dias Baixa e Baixa."
				lRet := .F.
			EndIf
		EndIf
	EndIf
ElseIf cVld == "5"
	/*If !Empty( M->E1_PROST )
		If M->E1_PROST != "0"
			If ( M->E1_DPROST = 0 )
				Help(2,"M010TudOk", "Digitar a quantidade de dias para Protesto." , "" )
				lRet := .F.
			EndIf
		Else
			If ( M->E1_DPROST > 0 )
				Help(2,"M010TudOk", "Nao devera haver valor no campo Dias Protesto, pois o Titulo esta configurado para nao Protestar." , "Verifique o preenchimento dos campos Dias Protesto e Protesto." )
				lRet := .F.
			EndIf
		EndIf
	EndIf*/
/*
ElseIf cVld == "6"
	If !Empty( M->E1_ESPEC )
		If ( M->E1_ESPEC == "02" )
			If Alltrim( M->E1_SACADO ) == ""
				Help(2,"M010TudOk", "Para titulos de Duplicata Mercantil  e necessario o preechimento dos campos Sacado e CNPJ" , "Verifique o preenchimento dos campos Especie, Sacado e CNPJ." )
				lRet := .F.
			EndIf
		EndIf
	EndIf
ElseIf cVld == "7"
	If !Empty( M->E1_ESPEC )
		If ( M->E1_ESPEC == "02" )
			If Alltrim( M->E1_CGC ) == ""
				Help(2,"M010TudOk", "Para titulos de Duplicata Mercantil  e necessario o preechimento dos campos Sacado e CNPJ" , "Verifique o preenchimento dos campos Especie, Sacado e CNPJ." )
				lRet := .F.	
			EndIf
		EndIf
	EndIf          
*/ 

ElseIf cVld == "8"
	If !Empty( cTpJuros )
		If ( nTxJuros = 0 )
			Help(2,"M010TudOk", STR0099 , STR0095 ) //"Preencher a taxa de juros"###"Verifique o preenchimento do campo Taxa Juros."
			lRet := .F.
		EndIf
	Else
		If ( nTxJuros > 0 )
			Help(2,"M010TudOk", STR0100 , STR0101 ) //"A taxa de juros nao devera ser informada caso nao informado o Tipo de Juros."###"Verifique o preenchimento do campo Tipo Juros."
			lRet := .F.
		EndIf	
	EndIf
ElseIf cVld == "9"
	If (cInstDes=="1") .Or. (cInstDes=="2")
		If Empty(dDtaDesc)
			Help(2,"M010TudOk", STR0102 , STR0103 ) //"Preencher a Data do Desconto"###"Verifique o preenchimento do campo Dta.Desconto."
			lRet := .F.
		EndIf
	EndIf
EndIf

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010Baixa³ Autor ³ Edson Maricate         ³ Data ³ 04-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a baixa do titulo a receber.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010Baixa(cAlias,nReg,nOpc,lChk, cCodBco, cConta, cAgencia, cCodLP, lInterface, cLog, nVlMult, dDataPag, lBxCheque, nBcoPar)
Local oDados     := SmRestContent() 
Local oDlg
Local cCateg	   := SE1->E1_CODCAT
Local cDesc	   := SE1->E1_DESCRI
Local cVencto	   := DTOC(SE1->E1_VENCTO)
Local cVencrea   := DTOC(SE1->E1_VENCREA)
Local nValor	   := SE1->E1_SALDO
Local nIrrf	   := FVerIrrf(SE1->E1_FILIAL+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_PESSOA+"R"+SE1->E1_SERIE,SE1->E1_VALIRRF)
Local nValPag	   := SE1->E1_SALDO
Local nMoeda     := Max(Val(SE1->E1_MOEDA),1)
Local nDecs1     := 2
Local nDecsBco   := 2
Local cHist	   := Iif(SE1->E1_TIPO == "A", "BAIXA DE RECEBIMENTO DE ANTECIPADO ", SE1->E1_DESCRI + space(120-len(SE1->E1_DESCRI)))
Local nDesc	   := 0
Local nJuros	   := 0
Local nValMov	   := 0
Local lOk		   := .F.
Local cCheque	   := SE1->E1_DOCCHK
Local cAg		   := " "
Local nRecSA6  
Local cMoedaBco  := "1"
Local lContinua  := .T.
LOCAL cArquivo
LOCAL nTotal	   := 0
LOCAL nHdlPrv	   := 0
Local nSldAbat   := 0  //Valor de abatimento
LOCAL nCTRCOM	   := 0	//Identificador da comissao SE5/SE3
Local cChaveAtu  := ""
Local nValTot    := 0
Local nValorBx   := 0
Local nValBCom   := 0
Local aAreaAtu   := {}
Local aAreaSM2   := SM2->( GetArea() )
Local lCobDes    := SE1->E1_STATUS=="B" //Define se o título foi transferido para cobrança descontada
Local nValRenOri := 0
Local nValOri    := 0
Local cDocOrig   := ""
Local cSerOrig   := ""
Local cParcOrig  := ""
Local cLogBaixa  := ""
Local nVlRen     := 0
Local nRecSEZ    := 0
Local lVend      := .F.
Local lRet       := .F.
Local i
Local nVal
Local aTitOrig   := {}
Local nTotOrig
Local cDocChk
Local area
Local aAreaOrig
Local aAreaSER
Local cDOCCHK
Local oErr
Local cChave1 := ""

PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}
PRIVATE cLote    := IIF(GetRemoteType() != -1 , Posicione("SX5",1,"09FIN","X5_DESCRI") , "")


DEFAULT lChk	 := .F.
Default lInterface := Empty(oDados)  
Default cCodLP   := Mv_Par03 
Default cCodBco  := "" 
Default cConta   := "" 
Default cAgencia := "" 
Default cLog     := "" 
DEFAULT nVlMult  := 0
DEFAULT dDataPag   := SE1->E1_VENCREA
DEFAULT lBxCheque := .F.
DEFAULT nBcoPar  := 0

If !Empty(oDados)
	lChk := !Empty(cCheque)
EndIf

If !EMPTY(nVlMult)
	nValPag := nVlMult
EndIf

If EMPTY(dDataPag)
	If MV_PAR05 == 1
		dDataPag := SE1->E1_VENCREA
	Else
		dDataPag := dDataBase()
	EndIf
EndIf

/*Valida titulo de abatimento
If VALABATI(SE1->E1_TIPO)
	Return .F.
EndIf*/

If SE1->E1_TIPO == "M"
	cHist:= "BAIXA DE CREDITO DE DEVOLUCAO DO CLIENTE"
EndIf

TRY

	If SE1->E1_SALDO=0
		// lInterface tem valor padrão de acordo com o estar vazio ou não a variável oDados, mas pode ter o valor passado por parâmetro.
		CondHelp(lInterface .Or. !Empty(oDados) .Or. lBxCheque, 2,"M010BX",STR0015,"",@cLog) //"Esta receita ja foi encerrada ou possui baixa parcial. Verifique a operação."
		BREAK
	EndIf
	
	If !lChk .And. !Empty(SE1->E1_DOCCHK)
		If !lBxCheque
			CondHelp(lInterface .Or. !Empty(oDados), 2,"M010CHK",STR0141,STR0142,@cLog)//"Este título foi pago com cheque## para baixar o título faça a baixa do cheque pela opção cheque do Contas a Receber."
		Else
			SmHelp(2,"","Este título está associado a um cheque avulso", "Para utilizar o controle de cheques, é necessário desvincular o título do cheque avulso")
		EndIf
	    BREAK
	EndIf
	
	If lChk .And. Empty(SE1->E1_DOCCHK)
		Help(2,"","Este título não está associado a um documento de cheque !", "Associar o título a um documento de cheque !" )
	    BREAK
	EndIf
	
	//Verifica o status do documento de cheque.Precisa estar 2 ou 3 pra fazer baixa
	if lChk
		cDOCCHK = SE1->E1_DOCCHK
		aAreaOrig := getArea()
		dbSelectArea("SER")
		aAreaSER := getArea()
		if SER->(SMSeek(xfilial("SER")+cDOCCHK))
			if SER->ER_STATUS <> '2' .AND. SER->ER_STATUS <> '3'
				CondHelp(lInterface, 2,"","Status do documento de cheque inválido !", "Utilizar um documento de cheque com status válido !", @cLog )
				Break
			endif
		else
			CondHelp(lInterface, 2,"","Documento de cheque não encontrado !", "Associar um documento de cheque existente ao título !", @cLog )
			restArea(aAreaSER)
			restArea(aAreaOrig)
			BREAK
		endif
		restArea(aAreaSER)
		restArea(aAreaOrig)
	Endif//if lChk 

	Pergunte("M1M010",.F.)
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO" 
		
		If nBcoPar > 0
			MV_PAR06 := nBcoPar
		EndIf
		
		If MV_PAR06 == 1
			cCodBco	:= IIF(!Empty(cCodBco) .And. Empty(SE1->E1_BANCO), cCodBco, SE1->E1_BANCO)
			cConta	:= IIF(!Empty(cConta) .And. Empty(SE1->E1_CONTA), cConta, SE1->E1_CONTA)
			cAgencia := IIF(!Empty(cAgencia) .And. Empty(SE1->E1_AGENCIA), cAgencia, SE1->E1_AGENCIA)
		Else
			cCodBco	:= IIF(Empty(cCodBco), SE1->E1_BANCO, cCodBco)
			cConta		:= IIF(Empty(cConta), SE1->E1_CONTA, cConta)
			cAgencia 	:= IIF(Empty(cAgencia), SE1->E1_AGENCIA, cAgencia)
		EndIf
		
		If SE1->E1_TIPO == "A"
			cChave := SE1->(E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+"R"+E1_SERIE)
			dbSelectArea("SE5")
			dbSetOrder(3)
			SMSeek(xFilial("SE5")+cChave)
			cCodBco := SE5->E5_BANCO
			cConta := SE5->E5_CONTA
			cAgencia := SE5->E5_AGENCIA
		EndIf 
		
		//verificando se o usuário clicou no botao de baixa - nesse momento, verificamos se existe bordero
		// MV_BXTITBO == "1" permite a baixa do título que tenha bordero.
		If !Empty(AllTrim(SE1->E1_NUMBOR)) .and. (AllTrim(GetMv( "MV_BXTITBO" )) <> "1")
			CondHelp(lInterface .Or. !Empty(oDados), 2,"M010BX",STR0066,"",@cLog) //"Nao e possivel baixar esse registro, pois o mesmo encontra-se com: Bordero gerado, Bodero enviado ao banco, Bordero pendente, Bordero rejeitado ou Bordero encerrado"
			BREAK
		EndIf
	ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		cCodBco	 := Iif( !Empty(SE1->E1_BANCO), SE1->E1_BANCO , Padr(GetMv( "MV_BANCO" ),3) )
		cAgencia	 := Iif( !Empty(SE1->E1_AGENCIA), SE1->E1_AGENCIA , Criavar( "SA6" , "A6_AGENCIA" ) )
		cConta	 := Iif( !Empty(SE1->E1_CONTA), SE1->E1_CONTA , Criavar( "SA6" , "A6_CONTA" ) )
		
		//verificando se o usuário clicou no botao de baixa - nesse momento, verificamos se existe bordero
		If !Empty(AllTrim(SE1->E1_NUMBOR))
			CondHelp(lInterface .Or. !Empty(oDados), 2,"M010BX",STR0066,"",@cLog) //"Nao e possivel baixar esse registro, pois o mesmo encontra-se com: Bordero gerado, Bodero enviado ao banco, Bordero pendente, Bordero rejeitado ou Bordero encerrado"
			BREAK
		EndIf
	EndIf
	
	If cPaisLoc != "BRA"
		SM2->(DbSetOrder(1))
		//Verifica se existe um registro no SM2 com as taxas da moeda do dia
		//Se o parametro MV_MOEDA2 nao estiver preenchido nao estah usando outras moedas
		If !SM2->(SMSeek(xFilial("SM2")+DTOS(dDataPag))) .And. !Empty(GetMV("MV_MOEDA2"))
			CondHelp(lInterface .Or. !Empty(oDados), 2,"TAXAMD",STR0043+DTOC(dDataPag),STR0044,@cLog) //"As taxas das moedas nao estao cadastradas para o dia "###"Acesse o cadastro de moedas e indique a taxa."
			BREAK
		EndIf
	EndIf
	
	If SE1->E1_MOEDA <> "1"
		DbSelectArea("SM2")
		DbGoTop()
		If Eof()
			CondHelp(lInterface .Or. !Empty(oDados), 2,"M010TudOk",STR0122,STR0123,@cLog) //"Não existe moeda cadastrada"###"Executar o cadastro de moedas"
			BREAK
		ElseIf xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,dDataBase()) == 0
			CondHelp(lInterface .Or. !Empty(oDados), 2,"M010TudOk",STR0124,STR0125,@cLog) //"Moeda cadastrada com valor ZERO"###"Atualizar o cadastro de moedas"
			BREAK
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Na baixa, se a data de vencimento for maior que a data atual, baixar na data atual ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If dDataPag > dDataBase() .Or. MV_PAR05 <> 1
		dDataPag := dDataBase()
	EndIf
	
	//Busca valor do titulo de abatimento de tiver
	nSldAbat	:= SumAbatFin(SE1->E1_NUM,SE1->E1_PARCELA,Val(SE1->E1_MOEDA),"S",,"SE1","->E1")
	
	//Atualiza valor de pagamento
	nValPag	:= nValpag - nSldAbat
	
	//Atualiza valor do movimento
	AtuValMov(nValPag,nDesc,nIrrf,nJuros,@nValMov)
	
	If lInterface
		DEFINE MSDIALOG oDlg FROM 110,111 TO 510,580 TITLE STR0016 PIXEL //"Confirmaçáo de Credito"
		
		@  11 ,1 TO 200,235 LABEL '' OF oDlg PIXEL
		
		@  18 ,  7 SAY STR0017 Of oDlg PIXEL SIZE 54 ,9 //"Categoria"
		@  17 , 40 MSGET cCateg Picture "@!" When .F. OF oDlg HASBUTTON PIXEL SIZE 75 ,9
		
		@  17 ,122 SAY STR0018 Of oDlg PIXEL SIZE 37 ,9 //"Banco"
		@  17 ,140 MSGET oCodBco VAR cCodBco Valid ExistCpo("SA6",cCodBco) .And. BuscaBco(cCodBco,@cAg,@cAgencia,@cConta) When !lCobDes OF oDlg PIXEL SIZE 28 ,9
		
		// --------------------------------------------------------------
		// Cria a consulta padrão para o objeto
		// --------------------------------------------------------------
		FstLookUp("SA6", cCodBco, oCodBco)
		
		@  17 ,172 MSGET cAgencia Valid ExistCpo("SA6",cCodBco+cAgencia) When !lCobDes OF oDlg HASBUTTON PIXEL SIZE 10 ,9
		
		@  17 ,199 MSGET cConta Valid ExistCpo("SA6",cCodBco+cAgencia+cConta) When !lCobDes OF oDlg HASBUTTON PIXEL SIZE 35,9
		
		@  37 ,8   SAY STR0019 Of oDlg PIXEL SIZE 30 ,9 //"Descricao"
		@  37 ,41  MSGET cDesc When .F. OF oDlg HASBUTTON PIXEL SIZE 144,9
		@  37 ,190 SAY STR0040 + GetMV("MV_MOEDA"+Str(nMoeda,1)) Of oDlg PIXEL // "Moeda: "
		
		@  57 ,8   SAY STR0020 Of oDlg PIXEL SIZE 39 ,9 //"Vencto."
		@  56 ,41  MSGET cVencto When .F.  OF oDlg HASBUTTON PIXEL SIZE 57 ,9
		
		@  57 ,110 SAY STR0021 Of oDlg PIXEL SIZE 48 ,9 //"Vencto. Real"
		@  56 ,152 MSGET cVencRea When .F. OF oDlg HASBUTTON PIXEL SIZE 73 ,9
		
		@  77 ,9   SAY STR0022 Of oDlg PIXEL SIZE 32 ,9 //"Valor"
		@  77 ,41  MSGET nValor Picture "@E 999,999,999,999.99" When .F. OF oDlg HASBUTTON PIXEL SIZE 70,9
		
		If !lChk
			@  77 ,114  SAY STR0023 Of oDlg PIXEL SIZE 44 ,9 //"Valor Recebido"
			@  77 ,152  MSGET nValPag Picture "@E 999,999,999,999.99" Valid Positivo(nValPag) .And.  Iif((nValPag+nSldAbat)>nValor,Eval({||Help(2,"VALTIT","Valor de baixa do título não pode ser maior que o valor do título menos o abatimento.","Informe um valor menor/igual ao saldo."),.F.}),.T.) .And. AtuValMov(nValPag,nDesc,nIrrf,nJuros,@nValMov) OF oDlg HASBUTTON PIXEL SIZE 73,9
		Else
			@  77 ,114  SAY STR0023 Of oDlg PIXEL SIZE 44 ,9 //"Valor Recebido"
			@  77 ,152  MSGET nValPag Picture "@E 999,999,999,999.99" When .F. OF oDlg HASBUTTON PIXEL SIZE 73,9
		EndIf
		
		If !lChk
			@ 106 ,9   SAY STR0024 Of oDlg PIXEL SIZE 40,9 //"Desconto"
			@ 102 ,41  MSGET nDesc Picture "@E 999,999,999,999.99" Valid If (Positivo(nDesc) .And. nDesc <= nValPag .And. AtuValMov(nValPag,nDesc,nIrrf,nJuros,@nValMov), .T., Eval( { || HELP(2,"DESCONTO",STR0074,STR0075), .F. }) ) OF oDlg HASBUTTON PIXEL SIZE 70,9
		Else
			@ 106 ,9   SAY STR0024 Of oDlg PIXEL SIZE 40,9 //"Desconto"
			@ 102 ,41   MSGET nDesc Picture "@E 999,999,999,999.99" When .F. OF oDlg HASBUTTON PIXEL SIZE 70,9	
		EndIf 
		
		If !lChk
			@ 103 ,114 SAY STR0025 Of oDlg PIXEL SIZE 40,9 //"Juros/Multa"
			@ 102 ,152 MSGET nJuros Picture "@E 999,999,999,999.99" Valid Positivo(nJuros) .And. AtuValMov(nValPag,nDesc,nIrrf,nJuros,@nValMov) OF oDlg HASBUTTON PIXEL SIZE 73,9
		Else
			@ 103 ,114 SAY STR0025 Of oDlg PIXEL SIZE 40,9 //"Juros/Multa"
			@ 102 ,152 MSGET nJuros Picture "@E 999,999,999,999.99" When .F. OF oDlg HASBUTTON PIXEL SIZE 73,9
		EndIf    
		
		@ 126 ,9 SAY STR0090 Of oDlg PIXEL SIZE 40,9 //"Abatimento"
		@ 125 ,41 MSGET nIrrf Picture "@E 999,999,999,999.99" Valid Positivo(nJuros) .And. AtuValMov(nValPag,nDesc,nIrrf,nJuros,@nValMov) When .F. OF oDlg HASBUTTON PIXEL SIZE 70,9
		
		@ 126 , 114   SAY STR0026 Of oDlg PIXEL SIZE 44,9 //"Data Pgto."
		@ 125 , 152  MSGET dDataPag Picture "@D" Valid If( dDataPag > CTOD("01/01/80") .and. dDataPag <= dDataBase() , .T., Eval( { || HELP(2,"DATPAG",STR0050+DTOC(dDataPag),STR0049), .F. } ) ) Of oDlg HASBUTTON PIXEL SIZE 50,9
		
		@ 145 ,9 SAY STR0027 Of oDlg PIXEL SIZE 48,9 //"Cheque No."      
		@ 144 ,41 MSGET cCheque Of oDlg HASBUTTON PIXEL SIZE 73,9
		
		@ 145 ,114 SAY "Cod Lanc Pad" Of oDlg PIXEL SIZE 48,9 //"Cod Lanc Pad"
		@ 144 ,152 MSGET oCodLP VAR cCodLP Of oDlg Valid Vazio(cCodLP) .Or. (ExistCpo("CVA",cCodLP) .And. FValLPAtiv(cCodLP,"5")) PIXEL SIZE 47,9
		
		// --------------------------------------------------------------
		// Cria a consulta padrão para o objeto
		// --------------------------------------------------------------
		FstLookUp("VA5", cCodLP, oCodLP)
		
		@ 162 ,9   SAY STR0028 Of oDlg PIXEL SIZE 48,9 //"Histórico"
		@ 161 ,41  MSGET cHist Of oDlg HASBUTTON PIXEL SIZE 182,9
		
		@ 184 ,9   SAY STR0055 Of oDlg PIXEL SIZE 32 ,9 //"Abatimento"
		@ 183 ,41  MSGET nSldAbat Picture "@E 999,999,999,999.99" When .F. OF oDlg HASBUTTON PIXEL SIZE 55,9
		
		@ 184,100  SAY STR0029 Of oDlg PIXEL SIZE 50,9
		@ 183,152 MSGET nValMov Picture "@E 999,999,999,999.99" When .F. Of oDlg HASBUTTON PIXEL SIZE 73,9
		
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||lOk:=.T.,Iif(M010BaiTdOk(cCodBco,cAgencia,cConta,nValor,nValPag,nDesc,nJuros,dDataPag),oDlg:End(),lOk := .F.)},{||oDlg:End()}) CENTERED
	ElseIf !Empty(oDados)
		cCodBco := SmParentKey(oDados[#"bankId"], "bank")
		cAgencia := cCodBco[2]
		cConta := cCodBco[3]
		cCodBco := cCodBco[1]
		nValPag := NVL(oDados[#"paymentValue"], oDados[#"valuePayment"])
		nDesc := oDados[#"discount"]
		nJuros := oDados[#"interest"]
		dDataPag := stod(NVL(oDados[#"paymentDate"], oDados[#"payday"]))
		cCheque  := Pad(cValToChar(oDados[#"checkNumber"]), Len(SE5->E5_NUMCHEQ))
		cHist    := cValToChar(oDados[#"note"])
		Default nJuros := 0
		Default nDesc := 0
		AtuValMov(nValPag,nDesc,nIrrf,nJuros,@nValMov)
	EndIf
	If lInterface
		lOk := lOk .AND. M010BaiTdOk(cCodBco,cAgencia,cConta,nValor,nValPag,nDesc,nJuros,dDataPag)
	Else
		lOk := M010BaiTdOk(cCodBco,cAgencia,cConta,nValor,nValPag,nDesc,nJuros,dDataPag)
	EndIF
	If lOk
		
		//Valida a moeda do banco e a do titulo
		If cPaisLoc != "BRA"
			SA6->(DbSetOrder(1))
			If SA6->(SMSeek(xFilial("SA6")+cCodBco+cAgencia+cConta))
				cMoedaBco := Str(Max(Val(SA6->A6_MOEDA),1),1)
				nDecsBco  := MsDecimais(cMoedaBco)
			EndIf
			If SE1->E1_MOEDA != AllTrim(cMoedaBco)
				If MsgYesNo(STR0041+Chr(13)+;    //"A moeda do titulo e a do banco sao diferentes. A baixa sera convertida para a moeda do banco."
					STR0042)              //"Confirma a baixa do titulo?"
					lContinua := .T.
					nDecs1    := MsDecimais("1")
				Else
					lContinua := .F.
				EndIf
			EndIf
		EndIf
		
		If lContinua
			lRet := .T.
			Begin Transaction
	
			RecLock("SE5",.T.)
			SE5->E5_FILIAL		:= xFilial("SE5")
			SE5->E5_DATA		:= dDataPag
			SE5->E5_CODCAT		:= SE1->E1_CODCAT
			SE5->E5_BANCO		:= cCodBco
			SE5->E5_AGENCIA 	:= cAgencia
			SE5->E5_CONTA		:= cConta
			SE5->E5_RECPAG		:= Iif(SE1->E1_TIPO==MVRECANT .Or. SE1->E1_TIPO==MVCRNEG ,"P","R")
			SE5->E5_NUM			:= SE1->E1_NUM
			SE5->E5_PARCELA		:= SE1->E1_PARCELA
			SE5->E5_TIPO		:= SE1->E1_TIPO
			SE5->E5_PESSOA		:= SE1->E1_PESSOA
			SE5->E5_HISTORI		:= cHist
			SE5->E5_NUMCHEQ		:= cCheque
			SE5->E5_JUROS		:= Round(xMoeda(nJuros,nMoeda,1,dDataPag,nDecs1+1),nDecs1)
			SE5->E5_DESC		:= Round(xMoeda(nDesc,nMoeda,1,dDataPag,nDecs1+1),nDecs1)
			SE5->E5_VALPAG		:= Round(xMoeda(nValMov,nMoeda,1,dDataPag,nDecs1+1),nDecs1)
			SE5->E5_DTDIGIT		:= dDataBase()
			SE5->E5_SERIE		:= SE1->E1_SERIE
			SE5->E5_MOVBCO		:= Iif(lCobDes,"2","1")   
			SE5->E5_VALIRRF		:= nIrrf
			If cPaisLoc != "BRA"
				SE5->E5_VALBCO	:= Round(xMoeda(nValMov,nMoeda,Val(cMoedaBco),dDataPag,nDecsBco+1),nDecsBco)
			EndIf
			SE5->E5_FILORIG	    := SE1->E1_FILORIG
			SE5->E5_FLUXO		:= Iif(lCobDes,"2","1") //"1==SIM"
			SE5->E5_LANPAD      := cCodLP
			SE5->E5_CTRCOM 		:= SmGetSX8("SE5", "E5_CTRCOM", 12)
			If(lCobDes)
				SE5->E5_TIPODOC	:= "TR"
			EndIf
			SE5->E5_DTCRED       := dDataPag
			If Type("cPOrigem") == "C"
				SE5->E5_ORIGEM	:= cPOrigem
			EndIf
			SE5->(ConfirmSx8())
			nCTRCOM				:= SE5->E5_CTRCOM
			MsUnlock()
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Envia para Lan‡amento Contabil 						³
			//³ por Daniel A.M. Moreira em 04/12/08         		³	
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cCodLP)	
				nHdlPrv:=HeadProva(cLote,"SM1M010BX",cUsuario(),@cArquivo)
				nTotal+=DetProva(nHdlPrv,cCodLP,"SM1M010BX",cLote)
				RodaProva(nHdlPrv,nTotal)
				cChave1 := SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE+E1_FILORIG)
				//Baixa do Título
				CTB_Incl(cArquivo,nHdlPrv,3,cLote,Iif(Mv_Par01==1,.F.,.T.),.F.,,SE5->E5_DATA,,,,,"FIN",cChave1)
			EndIf
	
			
	
			//Baixa o titulo principal				
			RecLock("SE1",.F.)
			SE1->E1_SALDO		:= SE1->E1_SALDO - nValPag - nSldAbat
			If lBxCheque
				SE1->E1_SALCHEQ		:= SE1->E1_SALCHEQ - nValPag - nSldAbat
			EndIf
			If(lCobDes)
				SE1->E1_STATUS  	:= If(SE1->E1_SALDO==0,"1","B")
			Else
				SE1->E1_STATUS  	:= If(SE1->E1_SALDO>0," ","1")
			EndIf
			If MV_PAR06 == 1
				SE1->E1_BANCO		:= cCodBco             	
				SE1->E1_AGENCIA		:= cAgencia
				SE1->E1_CONTA       := cConta	
			EndIf
			MsUnlock()
			//Atualiza cabeçalho, se houver
			SmBxSubTit("SE1", - nValPag - nSldAbat)
			
			//Baixa o titulo de abatimento
			SumAbatFin(SE1->E1_NUM,SE1->E1_PARCELA,Val(SE1->E1_MOEDA),"S",,"SE1","->E1","BA")
	
			//Gera Comissao somente para tipo de titulo de nota fiscal de saida
			If (SE1->E1_TIPO $ MVNFSAI+"/"+"8"+"/"+"7")
				If  SE1->E1_SERIE == "REN"
					// Gera comissão para titulo renegociado.
					nRecOri    := SE1->( Recno())
					cChaveAtu  := SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE)
					lVend := M010ChVend(cChaveAtu)
					aAreaAtu := SE1->( GetArea() )
					aTitOrig := {}
					DbSelectArea("SEZ")
					DbsetOrder(2)//EZ_FILIAL+EZ_TIPOLAN+EZ_CHDEST
					If SEZ->( SMSeek(xFilial("SEZ")+"R"+cChaveAtu) )
						nValRenOri := SEZ->EZ_VALOR + SEZ->EZ_DESCREN
						nRecSEZ    := SEZ->( Recno())
						GetTitOri(cChaveAtu,@aTitOrig)
						DbSelectArea("SE1")
						DbSetOrder(1)
						nTotOrig := 0
						For i := 1 To Len(aTitOrig)
							If SE1->(SMSeek(aTitOrig[i]))
								nTotOrig += SE1->E1_VALOR
							EndIf
						Next
						For i := 1 To Len(aTitOrig)
							If SE1->(SMSeek(aTitOrig[i]))
								cDocOrig   := SE1->E1_NUM
								cSerOrig   := SE1->E1_SERIE
								cParcOrig  := SE1->E1_PARCELA
								nValOri    := SE1->E1_VALOR
								nVlRen   := M010GetTot(cChaveAtu,SEZ->EZ_CHORIG)
								nValBCom := ChkComiss(	SE1->E1_PESSOA, ;
														cDocOrig, ;
														cParcOrig, ;
														cSerOrig, ;
														Iif(nValOri > nValRenOri,nValOri,nValRenOri))
								nValBCom := NoRound(nValPag*(nValOri/nTotOrig),TamSx3("E1_VALOR")[2])
								If nValBCom > 0
									nValorBx   := nValBCom
									M130ComBx(	SE1->E1_NUM ;
											,	SE1->E1_SERIE ;
											,	Iif(SE1->E1_MOEDA<>"1" ;
													,	xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,dDataBase()) ;
													,	SE1->E1_VALOR);
											,	Iif(SE1->E1_MOEDA<>"1" ;
													,	xMoeda(nValorBx,Val(SE1->E1_MOEDA),1,dDataBase()) ;
													,	nValorBx) ;
											,	nCtrCom ;
											,	cDocOrig, cSerOrig, cParcOrig, lVend, nVlRen, nValOri, nValPag, SE1->E1_IMPIPI, SE1->E1_IMPST,,nDesc,nJuros,SE1->E1_FILORIG)
								EndIf
							Endif
						Next
					EndIf
					RestArea( aAreaAtu )
				Else
					cParcOri := SE1->E1_PARCELA
					nValorBx := nValPag
					// Gera comissão para titulo.
					M130ComBx(	SE1->E1_NUM ;
							,	SE1->E1_SERIE ;
							,	Iif(SE1->E1_MOEDA<>"1" ;
									,	xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,dDataBase()),SE1->E1_VALOR ;
									) ;
							,	Iif(SE1->E1_MOEDA<>"1" ;
									,	xMoeda(nValorBx,Val(SE1->E1_MOEDA),1,dDataBase()) ;
									,	nValorBx ;
									) ;
							,	nCtrCom,,, cParcOri,,,,, SE1->E1_IMPIPI, SE1->E1_IMPST, SE1->E1_PESSOA,nDesc,nJuros)
					
				EndIf
					
			EndIf
			If(!lCobDes)
				If cPaisLoc == "BRA"
					If SE1->E1_TIPO == "A"
						SmAtuSalBco(cCodBco, cAgencia, cConta, dDataPag, SE5->E5_VALPAG, "-")
					Else
						SmAtuSalBco(cCodBco, cAgencia, cConta, dDataPag, SE5->E5_VALPAG, "+")
					EndIf
				Else
					SmAtuSalBco(cCodBco, cAgencia, cConta, dDataPag, SE5->E5_VALBCO, "+")
				EndIf
			EndIf
			
			If lChk
				RecLock("SER",.F.)
				SER->ER_DTBAIXA := dDataBase()
				SER->ER_STATUS  := "1"
				MsUnlock()      
			EndIf
			
			End Transaction
		EndIf
	EndIf

CATCH TO oErr
	If Valtype(oErr) == "O"
		Conout(oErr:ErrorStack)
		SMTHROW TYPE "SERVERERRROR" ERROR oErr:Description 
	Endif  
	lRet := .F.  
ENDTRY  

If !Empty(oDados) .And. lRet
	If oDados[#"singleWriteOff"] == nil .OR. oDados[#"singleWriteOff"] == "true"
   		smrestresponse('{"msg" : "Título baixado com sucesso !"}')
   	Else
   		smrestresponse('"msg" : "Título baixado com sucesso !"', .T.)
   	EndIf
Endif

RestArea( aAreaSM2 )
Return lRet

/*/{Protheus.doc} GetTitOri
	Função responsavel para buscar os titulos originais
	
@author Bruno Akyo Kubagawa
@since 17/02/2014
@version 1.0
/*/  
Static Function GetTitOri(cChaveAtu,aParcOrig)
Local cChave := cChaveAtu
Local cChaveB := ""
	SEZ->(DbsetOrder(2))//EZ_FILIAL+EZ_TIPOLAN+EZ_CHDEST
	If SEZ->( SMSeek(xFilial("SEZ")+"R"+cChave) )
		While 	SEZ->( !Eof()) .and. ;
			AllTrim(SEZ->(EZ_FILIAL+EZ_TIPOLAN+EZ_CHDEST)) == ;
			AllTrim(xFilial("SEZ")+"R"+cChave) 
			If (AllTrim(SubStr(SEZ->EZ_CHORIG,Len(SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA))+1,Len(SE1->E1_SERIE))) == "REN")
				cChaveB := SEZ->EZ_CHORIG
				GetTitOri(cChaveB,@aParcOrig)
			Else
				If aScan(aParcOrig, { |X| X == SEZ->EZ_CHORIG}) == 0
					aAdd(@aParcOrig,Alltrim(SEZ->EZ_CHORIG))
				EndIf
			EndIf
			SEZ->( DbSkip() )
		EndDo
	Endif
Return 

Function AtuValMov(nValPag,nValDesc,nIrrf,nJuros,nValMov)

nValMov	:= nValPag - nValDesc - nIrrf + nJuros

//----------------------------------------------------
//Para títulos provenientes de Documento de Entrada
//já foi debitado o vlr. de imposto de Renda
//----------------------------------------------------
If nIrrf <> 0 .And. (SE2->E2_IRPAGO == "1" .Or. AllTrim(SE2->E2_ORIGEM)=='SM2M040')
	nValMov += nIrrf
EndIf

Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010Alter³ Autor ³ Wanderley Goncalves    ³ Data ³ 28-02-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a alteracao do titulo a receber.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010Alter(cAlias,nReg,nOpc)

Local aButtons := {}
Local aCpos    := {	;
					Iif(GetMV("MV_ALTVENC") == "1", "E1_VENCTO", ""),;
					"E1_OBSERV";					
					}
Local lRet := .T.
Local cNumBanco := ""
Local nConfir   := 0
PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}
PRIVATE lAtuRat  := .F.

Aadd( aButtons ,{ "CARGA"  ,{|| If(M1M010RaOk(4),M1M010Rate(4),) } ,STR0076 ,STR0077 }) //"Inclui Rateio"###"Rateio"

If SE1->E1_TIPO $ MVRECANT
	Help(2,"M010RA",STR0104,STR0105) //"Por medida de segurança não será permitido a alteração de títulos ref. a adiantamento."###"Para alterar este título, deve-se excluí-lo e incluí-lo novamente."
	Return .F.
EndIf

If !SmVldOldTit("SE1")
	Return .F.
EndIf

M1M010Rate(2,,,.F.,.T.) //carrega a acolssde sempre que alterar um título

If SE1->E1_SALDO = SE1->E1_VALOR
	cNumBanco := SE1->E1_NUMBCO // GUARDA O CONTEUDO DO CAMPO E1_NUMBCO ANTES DA ALTERAÇÃO.
	//verificando se o usuário clicou no botao de alteração - nesse momento, verificamos o status do bordero
	If lRet .And. ( !Empty(AllTrim(SE1->E1_NUMBOR)) .And. (AllTrim(SE1->E1_OCORREN) $ "02/11/23" .or. Empty(SE1->E1_OCORREN) ) .Or. !Empty(AllTrim(SE1->E1_STATUS)) )
		Aadd(aCpos,"E1_CODCAT")
		nConfir := AxAltera(cAlias,nReg,nOpc,aCpos,aCpos,"M010TudOk()",,aButtons)
	Else   
		nConfir := AxAltera(cAlias,nReg,nOpc,,,"M010TudOk()",,aButtons)
	EndIf
	// Verifica se o campo E1_NUMBCO foi preenchido.
	If Empty(cNumBanco) .and. !Empty(SE1->E1_NUMBCO)
		ConfirmSx8()
	EndIf
	
	If nConfir == 1
		M1M010GrRa(4)
	EndIf
	
Else
	Help(2,"M010BX",STR0015,"") //"Esta receita ja foi encerrada ou possui baixa parcial. Verifique a operação."
	lRet := .F.
EndIf

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010Inclu³ Autor ³ Felipe Nunes de Toledo ³ Data ³ 05-09-2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a Inclusao do titulo a receber.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010Inclui(cAlias,cTitle,nOpc)
Local lRet 		:= .T.
Local aButtons  := {}
Local nOpcA 	:= 0
Local cAliasAux := Alias()

LOCAL cArquivo
LOCAL nTotal	:= 0
LOCAL nHdlPrv	:= 0		
LOCAL cPadrao	:= ""
Local cChave1	:= ""

PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}
PRIVATE cLote    := IIF(GetRemoteType() != -1 , Posicione("SX5",1,"09FIN","X5_DESCRI") , "")

Aadd( aButtons ,{ "CARGA"  ,{|| If(M1M010RaOk(3),M1M010Rate(3),) } ,STR0076 ,STR0077 }) //"Inclui Rateio"###"Rateio"
		
nOpcA := AxInclui(cAlias,cTitle,,,,"M010TudOk()","M010AxInc()",aButtons)

If nOpcA == 1 
	dbSelectArea("SE1")
	RecLock("SE1",.F.)
	SE1->E1_Origem := "SM1M010"
	MsUnLock()
	M1M010GrRa(3)


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para Lan‡amento Contabil 						³
	//³ por Daniel A.M. Moreira em 04/12/08         		³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPadrao:=SE1->E1_LanPad
	If !Empty(cPadrao)	
		nHdlPrv:=HeadProva(cLote,"SM1M010",cUsuario(),@cArquivo)
		nTotal+=DetProva(nHdlPrv,cPadrao,"SM1M010",cLote)
		RodaProva(nHdlPrv,nTotal)
		cChave1 := SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE+E1_FILORIG)
		//Inclusão de título
		CTB_Incl(cArquivo,nHdlPrv,3,cLote,Iif(Mv_Par01==1,.F.,.T.),.F.,,SE1->E1_EMISSAO,,,,,"FIN",cChave1)
	EndIf
EndIf

dbSelectArea(cAliasAux)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010Calcel³ Autor ³ Edson Maricate        ³ Data ³ 04-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcelamento das baixas do titulo.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010Cancel(cAlias,nReg,nOpc)

Local oDados     := SmRestContent()  
Local lIsRest    := !Empty(oDados)   
Local aRotina  	:= 		{	{ STR0036, "AxVisual"  , 2},;  //"Visualizar"
							{ STR0007, "M010DelBx" , 4} }  //"Excluir"
Local aAreaSM2   := SM2->( GetArea() )
Local cNUM,cPARCELA,cTIPO,cPESSOA,cSERIE,cFILORIG
Local cOrigem   := Alltrim(SE5->E5_ORIGEM)   
Local lRet      := .F.

cNUM := SE5->E5_NUM
cPARCELA := SE5->E5_PARCELA
cTIPO := SE5->E5_TIPO
cPESSOA := SE5->E5_PESSOA
cSERIE := SE5->E5_SERIE
cFILORIG := SE5->E5_FILORIG

BEGIN SEQUENCE  
	//Valida titulo de abatimento
	/*If VALABATI(SE1->E1_TIPO)
		Return .F.
	EndIf*/

	If lIsRest
		SE1->(dbSetOrder(1))
		If !SE1->(SMSeek(xfilial("SE1")+cNUM+cPARCELA+cTIPO+cPESSOA+cSERIE+cFILORIG))
			Help(2,"M010DE","Não foi encontrado título a receber relacionado a esta baixa","")
			Break 
		EndIf

		// Se o tipo da baixa for compensação chama rotina de estorno de compensação
		If SE5->E5_TIPODOC == "CMP"
			lRet:=SM1M010(,15)
			Return lRet 
		EndIf
	EndIf
	
	If SE1->E1_MOEDA <> "1"
		DbSelectArea("SM2")
		DbGoTop()
		If Eof()
			Help(2,"M010DE",STR0122,STR0123) //"Não existe moeda cadastrada"###"Executar o cadastro de moedas"
			Break  
		Else
			If xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,dDataBase()) == 0
				Help(2,"M010TudOk",STR0124,STR0125) //"Moeda cadastrada com valor ZERO"###"Atualizar o cadastro de moedas"
				Break  
			EndIf
		EndIf
	EndIf


	//Thiago: Estes ifs deve ser validado para saber o rest precisa excluir a baixa também
	If Empty(SE1->E1_DOCCHK)
		If (Empty(SE1->E1_IDCNAB) .or. (AllTrim(GetMv( "MV_BXTITBO" )) == "1")) .And. Empty(SE1->E1_RDNUMCV)
			If lIsRest
				lRet := M010DelBx(,,,lIsRest)
				Break 
			Else 
				dbSelectArea("SE5")
				dbSetOrder(3)//E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE
				Set Filter To &(M010Filtro()) //Filtra baixas apenas do título posicionado
				DBGoTop()
				mBrowse("SE5",STR0031,aRotina)  //"Relacao de Baixas"
				
				//Limpa filtro.
				Set Filter To 
				DBGoTop()
				lRet := .T.
			EndIf
		ElseIf !Empty(SE1->E1_IDCNAB)
			Help(2,,STR0106,) //"Nao é possível a exclusão de baixa deste título, pois o título possui CNAB gerado"
		ElseIf !Empty(SE1->E1_RDNUMCV)
			Help(2,,STR0162,) //"Nao é possível a exclusão de baixa deste título, pois o título está vinculado a um comprovante de venda Rede."
		EndIf
	Else 
		Help(2,"CHEQUE",STR0146,STR0147)//"Não é possivel a exlcusão da baixa deste título pois o título coi pago com Cheque"##"Pela opção Cheques faça a exclusão do cheque, assim a baixa do título também será excluida"
	EndIf
END SEQUENCE

If lIsRest .And. lRet
//If lIsRest
   smrestresponse('{"msg" : "Baixa do Título excluida com sucesso !"}')  
//else
	//smrestresponse('{"msg" : "Baixa do Título excluida com sucesso mas sem mensagem !"}') 
Endif

RestArea( aAreaSM2 )

Return lRet




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010Filtro³ Autor ³ Edson Maricate        ³ Data ³ 04-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o filtro da mBrowse para exibir somente as baixas do  ³±±
±±³          ³titulo selecionado.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010Filtro()
		//E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE
Return 	UnquotTran(	'E5_FILIAL == ?xFilial("SE1")? .And. ' ;
				+	'E5_NUM == ?SE1->E1_NUM? .And. ' ;
				+	'E5_PARCELA == ?SE1->E1_PARCELA? .And. ' ;
				+	'E5_TIPO == ?SE1->E1_TIPO? .And. ' ;
				+	'E5_PESSOA == ?SE1->E1_PESSOA? .And. ' ;
				+	'E5_RECPAG == ?Iif(SE1->E1_TIPO==MVRECANT .Or. SE1->E1_TIPO==MVCRNEG,"P","R")? .And. ' ;
				+	'E5_SERIE == ?SE1->E1_SERIE? .And. ' ;
				+	'E5_FILORIG == ?SE1->E1_FILORIG?')


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010DelBx³ Autor ³ Edson Maricate         ³ Data ³ 04-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o cancelamento da baixa .                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010DelBx(cAlias,nReg,nOpc,lIsRest)
Local nSldAbat  := 0
Local nRecOri   := 0
Local cChaveAtu := ""
Local aAreaAtu  := {}
Local lExclui   := .F.
Local lDelAll	  := IsInCallStack("DelTitCD") //Cancelamento automatico, não pede confirmação
Local nValor
Local cPessoa	  := ""
Local cVends	  := ""
Local cVends2	  := ""
Local cVendedor := ""
Local aAreaSE1  := SE1->( GetArea() )
//Local lDelAll   := .T. //Rest Automático 06/11/2015

Default lIsRest := .F.

// Chamadas via REST devem permitir excluir qualquer tipo de baixa, para permitir excluir baixas por compensação por exemplo.
If !Empty(SE5->E5_TIPODOC) .And. !(IsCobDesc()) .And. !lIsRest
	Help(2,"M1010EST",STR0107,STR0108) //"Não é possível efetuar o estorno por esta rotina."###"Efetue o estorno do titulo pela rotina de Origem."
	Return .F.
EndIf

If Alltrim(SE5->E5_ORIGEM) == "SMCHEQUE" .And. !lIsRest
	Help(2,"operationDenied", "Não é permitido excluir baixas de cheque por esta rotina", "Utilize a rotina de controle de cheque")
	Return .F.
EndIf

// Verifica se existe comissão	
dbSelectArea("SE3")
SE3->(dbSetOrder(7))
If SE3->(SMSeek(xFilial("SE3")+SE5->E5_CTRCOM))
	While SE3->(!Eof()) .And. SE5->E5_CTRCOM == SE3->E3_CTRCOM
		If SE5->(E5_NUM+E5_PARCELA+E5_SERIE) == SE3->(E3_NUM+E3_PARCELA+E3_SERIE)
			If Empty(SE3->E3_NUMCOM) .And. (SE1->E1_TIPO $ MVNFSAI+"/"+"8")
				lExclui := .T.	//Pode Excluir
			Else              
				lExclui := .F.	//Não Pode Excluir
			EndIf
			If !lExclui
				Exit
			EndIf
			SE3->(dbSkip())
		Else
			SE3->(dbSkip())
		EndIf
	EndDo
EndIf

//Caso a renegociação tenha registro de comissão não excluído e não pago,
//é feito o rastreio do título original para verificar possíveis erros na baixa
If SE1->E1_TIPO == "8" .And. !lExclui .And. SE3->(dbSeek(xFilial("SE3")+SE5->E5_CTRCOM)) .And. Empty(SE3->(DtoS(E3_DATA)+E3_NUMCOM))
	cPessoa := SE1->E1_PESSOA
	cVends  := AllTrim(SE1->(E1_VEND1+E1_VEND2+E1_VEND3)) //Chave de vendedores da renegociação
	cVendedor := SE3->E3_PESSOA
	dbSelectArea("SE1")
	SE1->(dbSetOrder(12)) //E1_FILORIG+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE
	SE1->(dbSeek(xFilial("SE1")+SE3->(E3_FILORIG+E3_NUM+E3_PARCELA), .T.))
	While SE1->(!Eof())
		If SE1->(E1_FILORIG+E1_NUM) == SE3->(E3_FILORIG+E3_NUM)
			cVends2 := AllTrim(SE1->(E1_VEND1+E1_VEND2+E1_VEND3))
			If SE1->E1_PESSOA == cPessoa .And. ((Empty(cVends) .And. Empty(cVends2)) .Or.  !(cVendedor $ cVends .Or. cVendedor $ cVends2))
				If MsgYesNo("Foi identificada uma comissão vinculada a este título proveniente de um erro na baixa da renegociação. Confira abaixo os dados:"+ CRLF +"Vendedor: "+ SE3->E3_PESSOA + CRLF + "Título: "+ SE3->E3_NUM + CRLF + "Filial: "+ SE3->E3_FILORIG + CRLF +"Deseja fazer a exclusão deste registro de comissão?")
					RecLock("SE3",.F.)
					dbDelete()
					MsUnlock()
					lExclui := .T. //Pode Excluir
				EndIF
				Exit
			ElseIf SE1->E1_PESSOA == cPessoa .And. cVendedor $ cVends .And. cVendedor $ cVends2
				lExclui := .T. //Pode Excluir
				Exit
			EndIf
		EndIf
		SE1->(DbSkip())
	EndDo
EndIf
RestArea( aAreaSE1 )

//---------------------------------------------------------------------------
//	Se não é deleção automática, existe borderô, é cobrança descontada e gera movimetanção bancária,
//	Então não pode excluir o registro pois foi uma cobrança gerada automaticamente pelo sistema 
//---------------------------------------------------------------------------
If !lDelAll .And. !Empty(SE1->E1_NUMBOR) .And. IsCobDesc(.T.) .And. SE5->E5_MOVBCO == "1" 
	Help(2,"COBDESC",STR0153,STR0154)//"Título transferido para Cobrança Descontada via Borderô"#"Cancele o Borderô ou disvincule o título."
	Return .F.
EndIf
//Obs: Essa função também é chamada na exclusão de borderô quando o título está em cobrança descontada.

//Estorno Somente de Nota de Saida
If (SE1->E1_TIPO $ MVNFSAI+"/"+"8") .And. SE3->(SMSeek(xFilial("SE3")+SE5->E5_CTRCOM)) .And. SE5->E5_CTRCOM == SE3->E3_CTRCOM .And. lExclui
	//Se baixa gerou comissão e ainda não foi gerado o Contas a Pagar.
	If lDelAll .Or. MyMsgYesNo(STR0073) //"Deseja confirmar o cancelamento da baixa ?" 
		Begin Transaction
			//Verifica se está realizando exclusao de baixa de Movimentos bancários de Cobrança descontada
			If(IsCobDesc())
				lExclui:=ExcBaiCobD()  //Exclui baixa de Cobrança descontada
			Else

				If cPaisLoc == "BRA"
					If SE1->E1_TIPO == "A"
						SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA , SE5->E5_CONTA , SE5->E5_DATA , SE5->E5_VALPAG , "+", SE5->E5_DTCRED)
					Else
						SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA , SE5->E5_CONTA , SE5->E5_DATA , SE5->E5_VALPAG , "-", SE5->E5_DTCRED)
					EndIf
				Else
					SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA , SE5->E5_CONTA , SE5->E5_DATA , SE5->E5_VALBCO , "-", SE5->E5_DTCRED)
				EndIf
		
				//Baixa o titulo de abatimento
				nSldAbat:= SumAbatFin(SE1->E1_NUM,SE1->E1_PARCELA,Val(SE1->E1_MOEDA),"V",,"SE1","->E1","ES")
		
				DbSelectArea("SE1")
				RecLock("SE1",.F.)
				nValor := (xMoeda(SE5->E5_VALPAG,1,Val(SE1->E1_MOEDA),SE5->E5_DATA) + xMoeda(SE5->E5_VALIRRF,1,Val(SE1->E1_MOEDA),SE5->E5_DATA) + xMoeda(SE5->E5_DESC,1,Val(SE1->E1_MOEDA),SE5->E5_DATA) - xMoeda(SE5->E5_JUROS,1,Val(SE1->E1_MOEDA),SE5->E5_DATA)) + nSldAbat
				SE1->E1_SALDO += nValor
				SE1->E1_STATUS  := If(SE1->E1_SALDO>0," ","1")
				MsUnlock()
				//Atualiza cabeçalho, se houver
				SmBxSubTit("SE1", nValor)
			EndIf	
			If(lExclui)
			
				DbSelectArea("SE5")
				CTB_Del()
				If  SE1->E1_SERIE == "REN"
					nRecOri  := SE1->( Recno())
	
					cChaveAtu := SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE)
					
					aAreaAtu := SE5->( GetArea() )
					
					DbSelectArea("SEZ")
					DbsetOrder(2)//EZ_FILIAL+EZ_TIPOLAN+EZ_CHDEST
					If SEZ->( SMSeek(xFilial("SEZ")+"R"+cChaveAtu) )
						While 	SEZ->( !Eof()) .and. ;
								AllTrim(SEZ->(EZ_FILIAL+EZ_TIPOLAN+EZ_CHDEST)) == ;
								AllTrim(xFilial("SEZ")+"R"+cChaveAtu)
								
								
							DbSelectArea("SE1")
							DbSetOrder(1)
							If PosRenOrig()
							
								If !Empty(SE1->E1_VEND1)
									M130ExcCom(SE1->E1_VEND1,SE1->E1_NUM,SE1->E1_SERIE,SE5->E5_CTRCOM)
								EndIf
								If !Empty(SE1->E1_VEND2)
									M130ExcCom(SE1->E1_VEND2,SE1->E1_NUM,SE1->E1_SERIE,SE5->E5_CTRCOM)
								EndIf
								If !Empty(SE1->E1_VEND3)
									M130ExcCom(SE1->E1_VEND3,SE1->E1_NUM,SE1->E1_SERIE,SE5->E5_CTRCOM)			
								EndIf
	
							EndIf
							
							SEZ->( DbSkip() )
						EndDo
					Endif
	
					SE1->( DbGoTo(nRecOri))
					RestArea( aAreaAtu )
				Else
					If !Empty(SE1->E1_VEND1)
						M130ExcCom(SE1->E1_VEND1,SE1->E1_NUM,SE1->E1_SERIE,SE5->E5_CTRCOM)
					EndIf
					If !Empty(SE1->E1_VEND2)
						M130ExcCom(SE1->E1_VEND2,SE1->E1_NUM,SE1->E1_SERIE,SE5->E5_CTRCOM)
					EndIf
					If !Empty(SE1->E1_VEND3)
						M130ExcCom(SE1->E1_VEND3,SE1->E1_NUM,SE1->E1_SERIE,SE5->E5_CTRCOM)			
					EndIf
				EndIf

				DbSelectArea("SE5")
				RecLock("SE5",.F.,.T.)
				dbDelete()
				MsUnlock()

			EndIf
			
		End Transaction
	EndIf
	
ElseIf !SE3->(SMSeek(xFilial("SE3")+SE5->E5_CTRCOM)) .And. !lExclui//Se baixa não gerou comissão.
	If lDelAll .Or. MyMsgYesNo(STR0073) //"Deseja confirmar o cancelamento da baixa ?" 
		Begin Transaction
			//Verifica se está realizando exclusao de baixa de Movimentos bancários de Cobrança descontada
			If(IsCobDesc())
				lExclui:=ExcBaiCobD()
			Else
				If cPaisLoc == "BRA"
					If SE1->E1_TIPO == "A"
						SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA , SE5->E5_CONTA , SE5->E5_DATA , SE5->E5_VALPAG , "+", SE5->E5_DTCRED)
					Else
						SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA , SE5->E5_CONTA , SE5->E5_DATA , SE5->E5_VALPAG , "-", SE5->E5_DTCRED)
					EndIf
				Else
					SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA , SE5->E5_CONTA , SE5->E5_DATA , SE5->E5_VALBCO , "-", SE5->E5_DTCRED)
				EndIf
		
				//Baixa o titulo de abatimento
				nSldAbat:= SumAbatFin(SE1->E1_NUM,SE1->E1_PARCELA,Val(SE1->E1_MOEDA),"V",,"SE1","->E1","ES")
		
				RecLock("SE1",.F.)
				nValor := (Round(xMoeda(SE5->E5_VALPAG,1,Val(SE1->E1_MOEDA),SE5->E5_DATA,3),2) +;
									 xMoeda(SE5->E5_VALIRRF,1,Val(SE1->E1_MOEDA),SE5->E5_DATA) +;
									 Round(xMoeda(SE5->E5_DESC,1,Val(SE1->E1_MOEDA),SE5->E5_DATA,3),2) -;
										 Round(xMoeda(SE5->E5_JUROS,1,Val(SE1->E1_MOEDA),SE5->E5_DATA,3),2)  + nSldAbat)
				SE1->E1_SALDO += nValor
				SE1->E1_STATUS  := If(SE1->E1_SALDO>0," ","1")
				MsUnlock()
				//Atualiza cabeçalho, se houver
				SmBxSubTit("SE1", nValor)
			EndIf
			If(lExclui .Or. !IsCobDesc())
				DbSelectArea("SE5")
				CTB_Del()
		
				DbSelectArea("SE5")
				RecLock("SE5",.F.,.T.)
				dbDelete()
				MsUnlock()
				
			EndIf

		End Transaction
	EndIf

// Se baixa gerou comissão e foi gerado o Contas a Pagar.
// Não é possível excluir o registro pois encontra-se parcialmente ou totalmente baixado no Contas a Pagar.
ElseIf SE3->(SMSeek(xFilial("SE3")+SE5->E5_CTRCOM)) .And. !lExclui
	Help(2,STR0052,STR0053,STR0121)// ###"Ele já gerou lançamento financeiro      para pagamento de Comissão de Vendedor  no Contas a Pagar."
	Return .F.
EndIf

Return .T.
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ConvMoed1³ Autor ³ Fernando Machima       ³ Data ³ 13-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Converte o valor do titulo para moeda 1                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ConvMoed1(dDataEmis,cMoeda,nValor)

Local nVlrCruz  := 0
Local nTaxa     := 1

nTaxa     := RecMoeda(dDataEmis,cMoeda)
nVlrCruz  := nValor * nTaxa

Return (nVlrCruz)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010Deleta³ Autor ³ Wanderley Goncalves   ³ Data ³ 03-04-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a exclusao do titulo a receber.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010Deleta(cAlias,nReg,nOpc)
Local lRet := .T.

PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}

If !SmVldOldTit("SE1")
	lRet := .F.
ElseIf!EMPTY(SE1->E1_ORIGEM) .And. (Upper(AllTrim(SE1->E1_ORIGEM)) == "SM4M030" .Or. Upper(AllTrim(SE1->E1_ORIGEM)) == "SM2M040" )
	Aviso(STR0085,STR0160,{"Ok"})
	lRet := .F.
ElseIf !EMPTY(SE1->E1_ORIGEM) .And. Upper(AllTrim(SE1->E1_ORIGEM)) == "SMCHEQUE"
	SMHelp(2, "operationDenied", "Não é permitido excluir título gerado a partir da rotina de cheque", "Utilize a rotina de cheque para desfazer operações")
	lRet := .F.
ElseIf Empty(SE1->E1_NUMBOR)
	If SE1->E1_SERIE <> "REN"
		If SE1->E1_SALDO = SE1->E1_VALOR
			If AxDeleta(cAlias,nReg,,,,,"M010AxDel()") > 0
				M1M010GrRa(5)				
				CTB_Del()
			EndIf
		Else
			Help(2,"M010BX",STR0015,"") //"Esta receita ja foi encerrada ou possui baixa parcial. Verifique a operação."
			lRet := .F.
		EndIf
	ElseIf SE1->E1_SERIE = "REN" .And. SE1->E1_SALDO # 0 .And. SmVldExcRen("SE1",SE1->E1_NUM,SE1->E1_SERIE,SE1->E1_PESSOA)
		If AxDeleta(cAlias,nReg,nOpc,,,,Aviso(STR0085,STR0086+STR0087+STR0088,{STR0089})) > 0
			Begin Transaction 
				ExcReabSEZ(SE1->E1_FILIAL,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_PESSOA,"SE1")
				M1M010GrRa(5)
				dbSelectArea("SE1")
				CTB_Del()
			End Transaction		
		EndIf	
	EndIf                   
Else
	Help(2,"BORDERO","Este título está no bordero: "+SE1->E1_NUMBOR,"")
	lRet := .F.

EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010BaiTdO³ Autor ³ Reynaldo Miyashita    ³ Data ³ 25.09.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ valida os campos da tela de baixa de titulos a receber ao    ³±±
±±³          ³ confirmar a baixa.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M010BaiTdOk(cCodBco,cAgencia,cConta,nValor,nValPag,nDesc,nJuros,dDataPag)
Local lRet := .F.

// Não foi informado corretamente banco/agencia/conta
cCodBco := pad(cCodBco, Len(SER->ER_BANCO) )//9-Banco
cAgencia := pad(cAgencia,  Len(SER->ER_AGENCIA))//10-Agência
cConta :=  pad(cConta,  Len(SER->ER_CONTA))//11-Conta		
If !ExistCpo("SA6",cCodBco+cAgencia+cConta)
	SmHelp(2,"M010BaiTdOk",STR0011,STR0045) //"Um ou alguns campos obrigatorios nao foram preenchidos." ## "Verifique se o codigo, agencia e conta corrente do banco foram informados corretamente."
// Valor Pago menor ou igual a zero
ElseIf	nValPag <= 0
	SmHelp(2,"M010BaiTdOk",STR0011,STR0046) //"Um ou alguns campos obrigatorios nao foram preenchidos." ## "O Valor Pago não pode ser menor ou igual a zero."
ElseIf nValPag > nValor
	SmHelp(2,"M010BaiTdOk",STR0011,STR0047) //"Um ou alguns campos obrigatorios nao foram preenchidos." ## "O Valor Pago não pode ser superior ao valor do titulo."
// Valor Desconto deve ser menor ou igual a zero
ElseIf	nDesc >= nValPag + nJuros
	SmHelp(2,"M010BaiTdOk",STR0011,STR0048) //"Um ou alguns campos obrigatorios nao foram preenchidos." ## "O Valor do desconto não pode ser superior ao valor do título."
// Valor Desconto deve ser menor ou igual a zero
// a Data de Pagamento nao pode ser inferior a 01/01/1980 e nem superior a database
ElseIf ! (dDataPag > CTOD("01/01/80") .and. dDataPag <= dDataBase() )
	SmHelp(2,"M010BaiTdOk",STR0011,STR0049) //"Um ou alguns campos obrigatorios nao foram preenchidos." ## "A Data de Pagamento não pode ser superior a database."
Else
	lRet := .T.
EndIf

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010Convenio     ³ Raphael Z. e Rodrigo A.³ Data ³ 24.10.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tela para filtrar convenios para geracao de boletos           ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M010Convenio( cAlias,nReg,nOpcx )

Local 	nOpc 			:= 0
Local 	oDlg1,oDlg2,oMainWnd
Private	cBanco		:= GetMv( "MV_BANCO" )
Private	cConta		:= Criavar( "SE4" , "E4_CONTA" )
Private	cAgencia		:= Criavar( "SE4" , "E4_AGENCIA" )
Private	cContrato	:= CriaVar( "SE4" , "E4_CONTRA" )
Private	cSetFilter	:= SE1->(DBFILTER())
Private  cFiltIndex  := nil

DEFINE MSDIALOG oDlg1 FROM  15,6 TO 150,380 TITLE "Escolha de Convênio" PIXEL 

@ 05, 010 SAY   STR0018			SIZE 23, 07 OF oDlg1 PIXEL		//"Banco"
@ 15, 010 MSGET oBanco VAR cBanco 			SIZE 10, 10 OF oDlg1 PIXEL Valid ExistCpo( "SE4",cBanco ) .And. !Empty(cBanco)

// --------------------------------------------------------------
// Cria a consulta padrão para o objeto
// --------------------------------------------------------------
FstLookUp("SE4", cBanco, oBanco)

@ 05, 045 SAY   "Agência"		SIZE 32, 07 OF oDlg1 PIXEL		//"Agencia"
@ 15, 045 MSGET cAgencia 		SIZE 26, 10 OF oDlg1 PIXEL Valid ExistCpo( "SE4",cBanco+cAgencia ) .And. !Empty(cAgencia) When .F.
@ 05, 080 SAY   "Conta"			SIZE 32, 07 OF oDlg1 PIXEL		//"Conta"
@ 15, 080 MSGET cConta 			SIZE 42, 10 OF oDlg1 PIXEL Valid ExistCpo( "SE4",cBanco+cAgencia+cConta ) .And. !Empty(cConta) When .F.
@ 05, 131 SAY   "Convênio"		SIZE 53, 07 OF oDlg1 PIXEL		//"Contrato"
@ 15, 131 MSGET cContrato 		SIZE 42, 10 OF oDlg1 PIXEL Valid ExistCpo( "SE4",cBanco+cAgencia+cConta+cContrato ) .And. !Empty(cContrato) When .F.

DEFINE SBUTTON FROM 40,10 TYPE 1 ENABLE OF oDlg1 ACTION M010FConv(oDlg1)
DEFINE SBUTTON FROM 40,45 TYPE 2 ENABLE OF oDlg1 ACTION M010FCan(oDlg1) 

ACTIVATE MSDIALOG oDlg1 CENTERED

Return     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |M010FilConv 		 ³ Raphael Z. e Rodrigo A.| Data ³ 24.10.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra convenios para geracao de boletos                     ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010FCan(oDlg)


	dbSelectArea( "SE1" )
	dbSetOrder( 1 )
	dbGoTop()
	RetIndex( "SE1" )
	If !Empty( cFiltIndex )
		Ferase( cFiltIndex+OrdBagExt() )
	Endif
	
	dbSelectArea( "SE1" )
	Set Filter To &cSetFilter
	
oDlg:End()

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |M010FConv 		 ³ Raphael Z. e Rodrigo A.| Data ³ 24.10.2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra convenios para geracao de boletos                     ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010FConv(oDlg)
Local cChave
Local cFiltro
Local lRet 

cSetFilter	:= SE1->(DBFILTER())

dbSelectArea( "SE1" )
cChave  := IndexKey()
//cFiltro := 'E1_LOCIMP == "1" .and. E1_SALDO > 0 .and. ' Rafael Almeida 01/10/2008
cFiltro := 'E1_SALDO > 0 .and. '
//cFiltro += '!Empty(E1_CART) .and. !Empty(E1_ESPEC) .and. !Empty(E1_NUMBCO) .and.'
cFiltro += '!Empty(E1_NUMBCO) .and.'
cFiltro += 'E1_BANCO = "' + cBanco + '" .and. '
cFiltro += 'E1_AGENCIA = "' + cAgencia + '" .and. '
cFiltro += 'E1_CONTA = "' + cConta + '" .And. '
cFiltro += 'E1_FILIAL = "' + xFilial("SE1") + '"'
cFiltIndex := CriaTrab( Nil,.F. )
IndRegua( "SE1",cFiltIndex,cChave,,cFiltro,STR0011 ) //"Selecionando Registros..."
dbSetOrder( 1 )
dbGoTop()
If SE1->(Eof())    
	MsgAlert("Não existem registros para geração de boleto com este convênio.")    
	lRet := .F.             

	dbSelectArea( "SE1" )
	dbSetOrder( 1 )
	dbGoTop()
	RetIndex( "SE1" )
	If !Empty( cFiltIndex )
		Ferase( cFiltIndex+OrdBagExt() )
	Endif
	
	dbSelectArea( "SE1" )
	Set Filter To &cSetFilter
Else
	lRet := .T.
//	Ferase(cFiltIndex)
//	Set Filter To &cSetFilter                     
	SM1M270(,cBanco,cAgencia,cConta, cContrato)
EndIf

	oDlg:End()

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM1M010   ºAutor  ³Raphael Zampieri    º Data ³  12/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Mostra Erro na mensagem dos campos "Msg. Recibo"           º±±
±±º          ³ e "Msg. Ficha"                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ M010VisMsg(aMsg,cTipo,cBanco)                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M010VisMsg(aMsg,cTipo,cBanco)

Local oDlg, oMemo, cMemo:= space(50)  
Local cMsg := ''  
Local cMsgFCom := ''  
Local nI            
Local nNumLin := 0 
Local nNumChr := 0
Default cBanco := ""

If cBanco == "033"
	nNumLin := 22 
	nNumChr := 100
Else 
	nNumLin := 45 
	nNumChr := 40
EndIf

oFont := TFont():New( 'Times New Roman', -10,  -10 ,,,,,,,)

DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
     
For nI := 1 To Len(aMsg)
	cMsg := cMsg+StrTran(aMsg[nI],chr(10),'')+chr(10)
Next nI  

If cTipo == "Recibo"
	DEFINE MSDIALOG oDlg FROM 0,0 TO 500,600 PIXEL TITLE "Mensagem Recibo"
	@ 5,15 Say "Problema:" OF oDlg FONT oBold PIXEL  	
	@ 12,15 Say "A mensagem digitada no campo Msg. Recibo excedeu as "+AllTrim(Str(nNumLin))+" linhas permitidas."  OF oDlg PIXEL  	
	@ 19,15 Say "Ajuste sua mensagem de acordo com a informação abaixo." OF oDlg PIXEL  	
	@ 190,15 Say "Solução:" OF oDlg FONT oBold PIXEL  		
 	@ 197,15 Say "Mensagens do campo Msg. Recibo que ultrapassarem "+AllTrim(Str(nNumChr))+" caracteres por linha terão quebra de linha automatica" OF oDlg PIXEL  	
	@ 204,15 Say "de acordo com o último espaço em branco para que a última palavra não seja cortada." OF oDlg PIXEL  		
	oMemo:= TMultiget():New(30,15,{|u|if(Pcount()>0,cMemo:=u,cMsg)};   
	,oDlg,270,155,oFont,,,,,.T.,,,,,,.T.,)    	
	@ 230,230 BUTTON oBtn PROMPT "Fechar" Size 55,15 OF oDlg PIXEL ACTION oDlg:End()
	ACTIVATE MSDIALOG oDlg CENTERED
Else
	If cBanco == "033"
		DEFINE MSDIALOG oDlg FROM 0,0 TO 300,400 PIXEL TITLE "Mensagem Ficha"
		@ 5,15 Say "Problema:" OF oDlg FONT oBold PIXEL  	
		@ 12,15 Say "A mensagem digitada no campo Msg. Ficha excedeu as 3 linhas permitidas." OF oDlg PIXEL  	                        
		@ 19,15 Say "Ajuste  sua mensagem de acordo com a informação abaixo." OF oDlg PIXEL  	                        
		@ 90,15 Say "Solução:" OF oDlg FONT oBold PIXEL  			
		@ 97,15 Say "Mensagens do campo Msg. Ficha que ultra-passarem 40 caracteres"  OF oDlg PIXEL  	
		@ 104,15 Say "por linha terão quebra de linha automatica de acordo com o último" OF oDlg PIXEL  	
		@ 111,15 Say "espaço em branco para que a ultima palavra não seja cortada."  OF oDlg PIXEL
		oMemo:= TMultiget():New(30,15,{|u|if(Pcount()>0,cMemo:=u,cMsg)};   
		,oDlg,170,50,oFont,,,,,.T.,,,,,,.T.,)    	
		@ 130,130 BUTTON oBtn PROMPT "Fechar" Size 55,15 OF oDlg PIXEL ACTION oDlg:End()	
		ACTIVATE MSDIALOG oDlg CENTERED
	Else
	    If !Empty(cMsg) .And. !(cMsg == Chr(10))
			DEFINE MSDIALOG oDlg FROM 0,0 TO 300,400 PIXEL TITLE "Mensagem Ficha"
			@ 5,15 Say "Problema:" OF oDlg FONT oBold PIXEL  	
			@ 12,15 Say "Para o Banco Real o campo Msg. Ficha não pode estar preenchido." OF oDlg PIXEL  	                        
			@ 19,15 Say "Ajuste  sua mensagem de acordo com a informação abaixo." OF oDlg PIXEL  	                        
			@ 90,15 Say "Solução:" OF oDlg FONT oBold PIXEL  			
			@ 97,15 Say "Limpe o campo Msg. Ficha."  OF oDlg PIXEL  	
			oMemo:= TMultiget():New(30,15,{|u|if(Pcount()>0,cMemo:=u,cMsg)};   
			,oDlg,170,50,oFont,,,,,.T.,,,,,,.T.,)    	
			@ 130,130 BUTTON oBtn PROMPT "Fechar" Size 55,15 OF oDlg PIXEL ACTION oDlg:End()	
			ACTIVATE MSDIALOG oDlg CENTERED
		EndIf
	EndIf
EndIf


Return NIL      

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010RatOk³ Autor ³ Fluvio                 ³ Data ³ 19-06-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se é possível incluir rateio.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ5ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M010RaOk(nOPc)

Local lRetorno := (nOpc == 3 .Or. nOpc == 4)

If lRetorno

EndIf

Return lRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M010RateºAutor  ³Fluvio              º Data ³  06/19/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rateio do Contas a Receber                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1M010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M010Rate(nOpc,lAltera,lVisual,lTela, nBase)

Local lRetorno  := .T.
Local cStrChave := "" 

Default lALtera := .T.
Default lVisual := .F.
Default lTela   := .T.
Default nBase   := 0
Private aCols   := {}
Private aHeader := {}
Private N		 := 1

//Se for selecionado pela opção Rateio na alteração do título e a aColsSDE for igual a zero
//altera o nOpc para 3 simulando uma inclusão para não carregar novamente os dados da tabela SDE
If nOpc == 4 .And. Len(aColsSDE) == 0  
	nOpc := 3
EndIf

If ValType(nBase) == "L"
	nBase := IIF(nBase, 1, 0)
EndIf

If nBase == 0
	cStrChave := M->E1_NUM+"/"+M->E1_PARCELA+"/"+M->E1_TIPO+"/"+M->E1_PESSOA+"/"+M->E1_SERIE
ElseIf nBase == 1 
	cStrChave := SE1->(E1_NUM+"/"+E1_PARCELA+"/"+E1_TIPO+"/"+E1_PESSOA+"/"+E1_SERIE)
EndIf

lRetorno := NfeRatCC(aHeadSDE,aColsSDE,lAltera,,lVisual,nOPc,"SM1M010",cStrChave,.F.,lTela,nBase != 0)

If nOpc == 4
	lAtuRat := .T.
EndIf

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M010GrRaºAutor  ³Fluvio              º Data ³  06/19/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava o Rateio do Contas a Receber                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM1M010                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M010GrRa(nOPc, lForceDelete)
Local nxI, nxY, nxW, nxZ, nCont := 0
Local lGrvRat := .F.
Local cChave := SE1->(E1_NUM+E1_SERIE+E1_PESSOA+E1_TIPO+DToS(E1_EMISSAO)+E1_PARCELA+"SM1M010   "+Iif(Len(Alltrim(xFilial("SE1"))) == 4, E1_FILORIG, "") )
Local cAliasAux := Alias()
Default lForceDelete := .F.

If nOPc == 4 .Or. nOPc == 5 .Or. lForceDelete
	dbSelectArea("SDE")
	SDE->(DbSetOrder(3))
	If SDE->(SMSeek(xFilial("SDE")+cChave))	
		While !SDE->(Eof()) .And. xFilial("SDE") == SDE->DE_Filial .And.;
			cChave == SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_PARCITE+"SM1M010   "+Iif(Len(Alltrim(xFilial("SE1"))) == 4, DE_FILORIG, ""))
			
			RecLock("SDE",.F.)
			SDE->(dbDelete())
			MsUnLock()
			SDE->(dbSkip())
		EndDo
	EndIf	
EndIf

If nOPc == 3 .Or. nOPc == 4

	If (nxY	:= aScan(aColsSDE,{|x| x[1] == "001"})) > 0
		For nxZ := 1 To Len(aColsSDE[nxY][2])
				If !aColsSDE[nxY][2][nxZ][Len(aHeadSDE)+1] .And. GdFieldGet("DE_PERC",nxZ,NIL,aHeadSDE,ACLONE(aColsSDE[NxY,2])) > 0
					dbSelectArea("SDE")
					SDE->(DbSetOrder(1))
					RecLock("SDE",.T.)
					nCont += 1
					For nxW := 1 To Len(aHeadSDE)
						If aHeadSDE[nxW][10] <> "V"
							SDE->(FieldPut(FieldPos(aHeadSDE[nxW][2]),aColsSDE[nxY][2][nxZ][nxW]))
						EndIf
					Next nxW
					SDE->DE_FILIAL	 := xFilial("SDE")
					SDE->DE_ORIGEM  := "SM1M010"
					SDE->DE_CUSTO1  := (SE1->E1_VALOR*(SDE->DE_PERC/100))
					SDE->DE_Item	 := StrZero(nCont,Len(SDE->DE_Item))
					SDE->DE_DOC		 := SE1->E1_NUM
					SDE->DE_TIPO	 := SE1->E1_TIPO
					SDE->DE_PESSOA	 := SE1->E1_PESSOA
					SDE->DE_SERIE	 := SE1->E1_SERIE
					SDE->DE_PARCITE := SE1->E1_PARCELA
					SDE->DE_EMISSAO := SE1->E1_EMISSAO
					SDE->DE_CODCAT  := SE1->E1_CODCAT
					SDE->DE_FILORIG := Iif(nOPc == 3,cFilAnt,SE1->E1_FILORIG)
					MsUnLock()
					lGrvRat := .T.
			EndIf
		Next nxZ
	EndIf
		
	If lGrvRat
		dbSelectArea("SE1")
		RecLock("SE1",.F.)
		SE1->E1_Rateio := "S"
		MsUnLock()
	Else
		If nOPc == 5 .Or. Len(aColsSDE) == 0  		
			// Não Há rateios - Ajustar informação no Titulo
			dbSelectArea("SE1")
			RecLock("SE1",.F.)
			SE1->E1_Rateio := " "
			MsUnLock()
		EndIf
	EndIf
	
EndIf
     
dbSelectArea(cAliasAux)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M010RenegoºAutor  ³Fluvio              º Data ³  07/30/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Modulo de renegociacao que permite a renegociacao do        º±±
±±º          ³Lancamento Financeiro posicionado ou a renegociacao multiplaº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1M010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010Renego()

Local oDados     := SmRestContent()  
Local oDlg, olblPes
Local oRadio
Local nRadio		:= 1
Local nOpcRen
Local lContinua	:= .T.
Local nSldAbat := 0

Local aTitulo 				 
Local cNumTit 				 
Local cParcel 				 
Local cTipTit 				 
Local cPesso  				 
Local cSeri   				 
Local cFilOri 				 
Local nA         				 
Local lRet       := .T.		 
Local lFlag      := .T.      
Local cPessoAux	     		//Código da Pessoa  
Local cNomPeAux             //Nome da Pessoa      
Local aTitulos  			   //Vetor de Títulos  
Local nDif       := 0      //diferença entre tamanho atual e tamanho limite baseado no dicionario
Local aAreSA1
Local aAreSE1
Local uAux
Local oErr

Private aArqLan 	:= {}
Private cNomePes	:= Criavar("SA1","A1_NOME")
Private cCodPes	:= Criavar("SA1","A1_PESSOA")
Private lRenMult	:= .T.
PRIVATE lVenIgual	:= .T.
PRIVATE lComIgual	:= .T.


TRY
	
	if !(empty(oDados)) // se for REST
		/*Exemplo
		{
			"accountReceivableIds": ["MDAwMDA5NTkyLCwyLDAwMDIwNCwxLDAxMDE="],
			"billGenerated": [],
			"paymentDate": "20160115",
			"category": "010101",
			"discount": 0,
			"higher": 0,
			"rebate": 0,
			"description": "Teste",
			"paymentCondition": "001",
			"PersonId": "000204",
			"Value": 210.00
		}
		*/
		aTitulos := oDados[#"accountReceivableIds"]
		//Validações dos parâmetros informados
		If ValType(aTitulos) != "A" .Or. Empty(aTitulos)
			SMTHROW TYPE "INVALIDREQUST" ERROR ("accountreceivableIds inválido")
		Endif

		If ValType(oDados[#"paymentDate"]) != "C" .Or. Empty(STOD(oDados[#"paymentDate"]))
			SMTHROW TYPE "INVALIDREQUST" ERROR ("paymentDate não é uma data válida")
		Endif

		If oDados[#"category"] == nil
			oDados[#"category"] := ""
		EndIf
		If ValType(oDados[#"category"]) != "C"
			SMTHROW TYPE "INVALIDREQUST" ERROR ("category deve ser o id de uma categoria")
		Endif

		If oDados[#"discount"] == nil
			oDados[#"discount"] := 0
		EndIf
		If ValType(oDados[#"discount"]) != "N"
			SMTHROW TYPE "INVALIDREQUST" ERROR ("Disccount deve ser um valor numérico menor que o valor total")
		Endif

		If oDados[#"higher"] == nil
			oDados[#"higher"] := 0
		EndIf
		If ValType(oDados[#"higher"]) != "N"
			SMTHROW TYPE "INVALIDREQUST" ERROR ("higher deve ser um valor numérico")
		Endif
	
		If oDados[#"rebate"] == nil
			oDados[#"rebate"] := 0
		EndIf
		If ValType(oDados[#"rebate"]) != "N"
			SMTHROW TYPE "INVALIDREQUST" ERROR ("rebate deve ser um valor numérico")
		Endif

		If oDados[#"description"] == nil
			oDados[#"description"] := ""
		EndIf
		If ValType(oDados[#"description"]) != "C"
			SMTHROW TYPE "INVALIDREQUST" ERROR ("description deve ser do tipo caracter")
		Endif

		If oDados[#"paymentCondition"] == nil
			oDados[#"paymentCondition"] := ""
		EndIf
		If ValType(oDados[#"paymentCondition"]) != "C"
			SMTHROW TYPE "INVALIDREQUST" ERROR ("paymentCondition deve ser o id de uma condição de pagamento")
		Endif

		If oDados[#"PersonId"] == nil
			oDados[#"PersonId"] := ""
		EndIf
		If ValType(oDados[#"PersonId"]) != "C"
			SMTHROW TYPE "INVALIDREQUST" ERROR ("paymentCondition deve ser o id de uma pessoa")
		Endif

		If oDados[#"Value"] == nil
			oDados[#"Value"] := 0
		EndIf
		If ValType(oDados[#"Value"]) != "N"
			SMTHROW TYPE "INVALIDREQUST" ERROR ("Value deve ser um valor numérico")
		Endif

		for nA := 1 to len(aTitulos) 
		    aTitulo := SmParentKey(aTitulos[nA], 'accountsReceivable')
		    cNumTit := aTitulo[1]
		    cParcel := aTitulo[2]
		    cTipTit := aTitulo[3]
		    cPesso  := aTitulo[4]
		    cSeri   := aTitulo[5]
		    cFilOri := aTitulo[6]  
		    
		    //Acerta tamanho de variáveis que serão usadas para chave
		    cNumTit := PadR(cNumTit,9)
		    cParcel := PadR(cParcel,2)
		    cTipTit := PadR(cTipTit,1)
		    cPesso  := PadR(cPesso,6)
		    cSeri   := PadR(cSeri,3)
		    cFilOri := PadR(cFilOri,4)
		     
		    
		    //Armazena PESSOA do primeiro título da lista e Valida Pessoa
		    if lFlag 
		    	cPessoAux = cPesso
		    
				    If ! Empty(cPessoAux)
						aArea := getArea()
						dbSelectArea("SA1")
						aAreSA1 := getArea()
						
						If SMSeek(xFilial("SA1")+cPessoAux)
							cNomPeAux := A1_NOME
						Else
							restArea(aAreSA1)
							restArea(aArea)
							SMTHROW TYPE "INVALIDREQUST" ERROR ("A pessoa deste título não existe ! Titulo : " + cNumTit + ' , Parcela : ' + cParcel + ' , Tipo : ' + cTipTit + ' , Pessoa : ' + cPesso + ' , Serie : ' + cSeri + " , Filial Origem : " + cFilOri)
						EndIf
					
						restArea(aAreSA1)
						restArea(aArea)
						cCodPes	:= cPessoAux
						cNomePes	:= cNomPeAux
                     
					 Endif
	    
		    lFlag = .F.
	    
		    endif
	    
			            
			//Verifica se Título Existe
			aArea := getArea()
			dbSelectArea("SE1")
			aAreSE1 := getArea()
			SE1->(dbSetOrder(1))
			if SE1->(SMSeek(xfilial("SE1")+cNumTit+cParcel+cTipTit+cPesso+cSeri+cFilOri))
			//if SE1->(SMSeek(xfilial("SE1")+cNumTit))
				//TITULO EXISTE
				
				//Valida o tipo do titulo, nao permitindo o processo para tipo especiais
				If ValTpEsp(SE1->E1_TIPO)
					restArea(aAreSA1)
					restArea(aArea)
					SMTHROW TYPE "INVALIDREQUST" ERROR ("Típo inválido para Titulo : " + E1_NUM + ' , Parcela : ' + E1_PARCELA + ' , Tipo : ' + E1_TIPO + ' , Pessoa : ' + E1_PESSOA + ' , Serie : ' + E1_SERIE + " , Filial Origem : " + E1_FILORIG)  
				EndIf  
			                 
			    //Verifica se Título já está num bordero
				If !Empty(SE1->E1_NUMBOR)
					restArea(aAreSA1)
					restArea(aArea)
					SMTHROW TYPE "INVALIDREQUST" ERROR ("Este título esta no bordero: "+SE1->E1_NUMBOR+" e não pode ser renegociado.")
				EndIf
				
				// Verifica se PESSOA do próximo título é igual ao do primeiro título
				if SE1->E1_PESSOA <> cPessoAux
					restArea(aAreSA1)
					restArea(aArea)
					SMTHROW TYPE "INVALIDREQUST" ERROR ("A pessoa do Título Anterior é diferente do Titulo : " + E1_NUM + ' , Parcela : ' + E1_PARCELA + ' , Tipo : ' + E1_TIPO + ' , Pessoa : ' + E1_PESSOA + ' , Serie : ' + E1_SERIE + " , Filial Origem : " + E1_FILORIG)
				endif
				
				//Valida para nao considerar tipos especiais
				If ValTpEsp(SE1->E1_TIPO, .T.)
					restArea(aAreSA1)
					restArea(aArea)
					SMTHROW TYPE "INVALIDREQUST" ERROR ("Típo inválido para Titulo : " + E1_NUM + ' , Parcela : ' + E1_PARCELA + ' , Tipo : ' + E1_TIPO + ' , Pessoa : ' + E1_PESSOA + ' , Serie : ' + E1_SERIE + " , Filial Origem : " + E1_FILORIG)
				EndIf
				
				//Verifica se título já foi baixado
				If SE1->E1_STATUS = "1" .And. SE1->E1_SALDO = 0 //nao pega baixado
					restArea(aAreSA1)
					restArea(aArea)
					SMTHROW TYPE "INVALIDREQUST" ERROR ("Título inválido ja liquidado Titulo : " + E1_NUM + ' , Parcela : ' + E1_PARCELA + ' , Tipo : ' + E1_TIPO + ' , Pessoa : ' + E1_PESSOA + ' , Serie : ' + E1_SERIE + " , Filial Origem : " + E1_FILORIG)
				EndIf
				
				//Verifica outras consistencias
						
	
	
			else // TITULO NÃO EXISTE
				restArea(aAreSA1)
				restArea(aArea)
				SMTHROW TYPE "INVALIDREQUST" ERROR ("Não existe o Titulo : " + E1_NUM + ' , Parcela : ' + E1_PARCELA + ' , Tipo : ' + E1_TIPO + ' , Pessoa : ' + E1_PESSOA + ' , Serie : ' + E1_SERIE + " , Filial Origem : " + E1_FILORIG)
			endif
			
	   
		next nA  
		
		lContinua := .T.
		nOpcRen := 2
			
	
	
	else  // SE NÃO FOR REST   
	
			//Valida o tipo do titulo, nao permitindo o processo para tipo especiais
			If ValTpEsp(SE1->E1_TIPO)
			   //Return   
			   BREAK  
			EndIf                   
			If !Empty(SE1->E1_NUMBOR)
				SMTHROW TYPE "INVALIDREQUST" ERROR ("Este título esta no bordero: "+SE1->E1_NUMBOR+" Não pode ser renegociado.")
			EndIf
			
			DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
			DEFINE FONT oFont NAME "Arial" SIZE 0, -12
			DEFINE MSDIALOG oDlg FROM 70,1 TO 190,293 PIXEL TITLE OemToAnsi(STR0078)  //"Renegociar"
			
			@ 05, 07 TO 035,139 LABEL Iif(SE1->E1_STATUS <> "1",STR0079,STR0080)  OF oDlg PIXEL //"Escolha o Tipo de Renegociação"###"Tipo de Renegociação"
			
			//Aparece Pedido posicionado somente para Em aberto e Parcialmente
			If SE1->E1_STATUS <> "1" .And. SE1->E1_SALDO > 0
				@ 13,010 Radio oRadio VAR nRadio ITEMS OemToAnsi(STR0081)+SE1->E1_NUM,OemToAnsi(STR0082) 3D SIZE 100,10 OF oDlg PIXEL //"Lançamento Posicionado: "###"Renegociação Múltipla"
				nOpcRen := 1
			Else
				@ 13,010 Radio oRadio VAR nRadio ITEMS OemToAnsi(STR0082) 3D SIZE 100,10 OF oDlg PIXEL //"Renegociação Múltipla"
				nOpcRen := 2 // Somente Renegociacao Multipla
			EndIf
			
			@ 45, 073 Button OemToAnsi(STR0083) SIZE 33, 11 OF oDlg PIXEL   Action(lContinua := .F.,oDlg:End()) Font oDlg:oFont // "Cancelar"
			@ 45, 106 Button OemToAnsi(STR0084) SIZE 33, 11 OF oDlg PIXEL   Action(lContinua := .T.,oDlg:End()) Font oDlg:oFont // "OK"
			
			ACTIVATE MSDIALOG oDlg CENTERED 
		
	endif  
	




	If lContinua
		Do Case
		Case nOpcRen == 1
			If nRadio  == 1
				cCodPes	:=SE1->E1_PESSOA
				cNomePes	:=Posicione("SA1",1,SE1->E1_PESSOA,"A1_NOME")
				lRenMult	:=.F.
	
				//Busca valor do titulo de abatimento de tiver
				nSldAbat:= SumAbatFin( SE1->E1_NUM, SE1->E1_PARCELA, Val(SE1->E1_MOEDA), "S",, "SE1", "->E1")
		
				AADD(aArqLan,{	.T.,;			//1
					SE1->E1_NUM,;		 		//2
					SE1->E1_PARCELA,;	 		//3
					SE1->E1_TIPO,;		 		//4
					SE1->E1_SERIE,;	 			//5
					SE1->E1_EMISSAO,;	 		//6
					SE1->E1_VENCTO,;	 		//7
					SE1->E1_VALOR,;	 			//8
					SE1->E1_SALDO-nSldAbat,;	//9
					SE1->E1_VEND1,;	 			//10
					SE1->E1_COMIS1,;	 		//11
					SE1->E1_VEND2,;	 			//12
					SE1->E1_COMIS2,;		 	//13				
					SE1->E1_VEND3,;	 			//14
					SE1->E1_COMIS3,;	 		//15
					SE1->E1_IMPST,;				//16
					SE1->E1_IMPIPI})	 		//17
	
				ParcelaRen(cCodPes,cNomePes,aArqLan,SE1->E1_SALDO-nSldAbat,lRenMult,"SE1",0)
				
			ElseIf nRadio == 2
				RenegMult("SE1")
			EndIf		
			
		Case nOpcRen == 2
		
		    if empty(oDados) // se NÃO For REST
				RenegMult("SE1")
			ElseIf !RenegMultR("SE1",oDados,cPessoAux,cNomPeAux) //Função acima adaptada caso REST
				lRet := .F.
			endif

		End Case	
	EndIf


CATCH TO oErr
	If Valtype(oErr) == "O"
		If IsUserError(oErr)
			SMHelp(2,"InvalidRequest", oErr:Description, "")
		Else
			ConOut(oErr:ErrorStack)
			SMTHROW TYPE "SERVERERROR" ERROR oErr:ErrorStack
		EndIf
	EndIf
	lRet := .F.  
ENDTRY 


if !(empty(oDados)) .And. lRet
   smrestresponse('{"msg" : "Titulo renegociado com sucesso !"}') 
Endif

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FVerIrrfºAutor    ³Daniel A.M.Moreira  º Data ³  14/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o valor do IRRF de um título, considerando as baixasº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1M010/SM1M020                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FVerIrrf(cChave,nIrrf)

Local aAreSE5 := {}
Local nRetFun := nIrrf

dbSelectArea("SE5")
aAreSE5:=GetArea()
dbSetOrder(3)
SMSeek(cChave)

If ( !EoF() .And. SE5->E5_VALIRRF == nIrrf )
	nRetFun := 0
EndIf

RestArea(aAreSE5)

Return nRetFun



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³M1010Tipo ³ Autor ³ Claudio Silva 		  ³ Data ³ 12/11/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa o Tipo do titulo informado 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FA040Tipo() 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA040																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1010Tipo()
Local nOpca := 0
LOCAL lRetorna := .T.
LOCAL nRegistro
LOCAL oDlg
Local cTabTip:= Iif(cPaisLoc != "BRA","06","05")

dbSelectArea("SE1")
nRegistro:=Recno()
dbSetOrder(1)

dbSelectArea("SX5")
If !SMSeek(xFilial("SX5")+cTabTip+M->E1_TIPO)
	Help(2,"E1_TIPO",STR0109,STR0110) //"Tipo informado invalido."###"Verifique o Tipo informado no Título."
	lRetorna := .F.
ElseIf (M->E1_TIPO $ MVRECANT)
	dbSelectArea("SE5")
	dbSetOrder(3)
	If SMSeek(xFilial("SE5")+M->E1_NUM+M->E1_PARCELA+M->E1_TIPO)
		Help(2,"RA_EXISTIU",STR0111,STR0110) //"Ja existe RA para o titulo."###"Verifique o Tipo informado no Título."
		lRetorna := .F.
	Endif                                            	                                            
ElseIf (M->E1_TIPO $ MVCPPOS+"/"+MVCPNEG+"/"+MVCPCOM+"/"+MVNFENT)
	Help(2,"E1_TIPO",STR0109,STR0110) //"Tipo informado invalido."###"Verifique o Tipo informado no Título."
	lRetorna := .F.
Else
	dbSelectArea("SE1")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se for abatimento, herda os dados do titulo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M->E1_TIPO $ MVABATIM .and. !Empty(M->E1_NUM)
		If GetRemoteType() == -1
			Help(2,"E1_TIPO","Não é permitida a inclusão de titulos de abatimento, exceto via interface","Verifique o Tipo informado no Título.")
			lRetorna := .F.
		Else
		If !(SMSeek(xFilial("SE1")+M->E1_NUM+M->E1_PARCELA))
			Help(2,"NAOEXISTE",STR0112,STR0113) //"Nao existe o titulo principal."###"Verifique a existencia do Titulo Principal."
			lRetorna:=.F.
		Endif
		dbGoTo(nRegistro)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso seja titulo de adiantamento, nao posso gerar tit.abatimento ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF lRetorna .AND. M->E1_TIPO $ MVABATIM
			dbSelectArea("SE1")
			lRet := .F.
			IF SMSeek(xFilial("SE1")+ m->e1_num + m->e1_parcela )
				While !Eof() .and. SE1->(E1_FILIAL+E1_NUM+E1_PARCELA) == ;
								xFilial("SE1")+m->e1_num+m->e1_parcela
					If SE1->E1_TIPO $ MVABATIM+"/"+MVCRNEG+"/"+MVRECANT
						dbSkip()
						Loop
					Else
						lRet := .T.
						nRegistro:= SE1->(Recno())
						Exit
					Endif
				Enddo
			Endif
			If !lRet
				Help(2,"FA040TITAB",STR0114,STR0115) //"Nao pode ser gerado titulo de abatimento."###"Verifique o Titulo Principal."
				dbGoTo(nRegistro)
				lRetorna:=.F.
			Endif							
		Endif
		Endif	
	EndIf
	If lRetorna .and. (SMSeek(xFilial("SE1")+m->e1_num+m->e1_parcela+m->e1_tipo+M->E1_PESSOA+M->E1_SERIE))
		Help(2,"FA040NUM",STR0116,STR0115) //"Titulo ja existente."###"Verifique o Titulo Principal."
		dbGoTo(nRegistro)
		lRetorna:=.F.
	Else
		dbGoTo(nRegistro)
	Endif
	If lRetorna .and. !(SE1->E1_TIPO) $ MVABATIM .and. m->e1_tipo $ MVABATIM .and. ;
		empty(m->e1_num) .and. SE1->E1_SALDO > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CASO SEJA TITULO DE ADIANTAMENTO, NAO POSSO GERAR TIT.ABATIMENTO ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M1010Herda()
		dbSelectArea("SE1")
		If (SMSeek(xFilial("SE1") + m->e1_num + m->e1_parcela + m->e1_tipo+M->E1_PESSOA+M->E1_SERIE))
			Help(2,"FA040NUM",STR0116,STR0115) //"Titulo ja existente."###"Verifique o Titulo Principal."
			m->e1_num := Space(6)
			dbGoTo(nRegistro)
			lRefresh	:= .T.
			lRetorna	:=.F.
		Endif
		dbSelectArea( "SE1" )			
		lRet := .F.

		//Verifico se os dados herdados nao pertencem a um titulo de adiantamento
		dbGoTo(nRegistro)
		IF SMSeek(xFilial("SE1")+ m->e1_num + m->e1_parcela )
			While !Eof() .and. SE1->(E1_FILIAL+E1_NUM+E1_PARCELA) == ;
							xFilial("SE1")+m->e1_num+m->e1_parcela
				If SE1->E1_TIPO $ MVABATIM+"/"+MVCRNEG+"/"+MVRECANT
					dbSkip()
					Loop
				Else
					lRet := .T.
					Exit
				Endif
			Enddo
		Endif
		If !lRet
			Help(2,"FA040TITAB",STR0114,STR0115) //"Nao pode ser gerado titulo de abatimento."###"Verifique o Titulo Principal."
			dbGoTo(nRegistro)
			lRetorna:=.F.
		Endif
	EndIf
	If m->e1_tipo $ MVRECANT+"/"+MVCPNEG .and. lRetorna
		Help(2,"E1_TIPO",STR0109,STR0110) //"Tipo informado invalido."###"Verifique o Tipo informado no Título."
		lRetorna := .F.
	EndIf
EndIf

If M->E1_TIPO $ MVRECANT .and. lRetorna .and. !(GetRemoteType() == -1)
	While .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mostra Get do Banco de Entrada								³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nOpca := 0
		DEFINE MSDIALOG oDlg FROM 15, 5 TO 25, 38 TITLE "Local de Entrada"
		@	1.0,2 	Say "Banco : "   Of oDlg
		@	1.0,7.5	MSGET oBancoAdt VAR cBancoAdt Valid CarregaSa6(@cBancoAdt) Of oDlg
		
		// --------------------------------------------------------------
		// Cria a consulta padrão para o objeto
		// --------------------------------------------------------------
		FstLookUp("SA6", cBancoAdt, oBancoAdt)
		
		@	2.0,2 	Say "Agencia : "  Of  oDlg
		@	2.0,7.5	MSGET cAgenciaAdt Valid CarregaSa6(@cBancoAdt,@cAgenciaAdt) Of oDlg
		@	3.0,2 	Say "Conta : "  Of  oDlg  
		@	3.0,7.5	MSGET cNumCon Valid CarregaSa6(@cBancoAdt,@cAgenciaAdt,@cNumCon,,,.T.) Of oDlg
		@	 .3,1 TO 4.3,15.5 OF oDlg
		DEFINE SBUTTON FROM 060,057.1   TYPE 1 ACTION (nOpca := 1,If(!Empty(cBancoAdt).and. CarregaSa6(@cBancoAdt,@cAgenciaAdt,@cNumCon,,,.T.),oDlg:End(),nOpca:=0)) ENABLE OF oDlg
		DEFINE SBUTTON FROM 060,097.1   TYPE 2 ACTION (nOpca := 2, oDlg:End() ) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg
		If nOpca == 1
			lRetorna := .T.
			Exit
		ElseIf nOpca == 2
			cBancoAdt   := CriaVar("SA6","A6_BANCO")
			cAgenciaAdt := CriaVar("SA6","A6_AGENCIA")
			cNumCon     := CriaVar("SA6","A6_CONTA")
			lRetorna    := .F.
			Exit			
		EndIF
	Enddo
EndIf

Return lRetorna


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³FA040Herda³ Autor ³ Valter G. Nogueira Jr.³ Data ³ 17/02/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Herda os dados do titulo original								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FA040Herda()															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA040																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1010Herda()
LOCAL cAlias := Alias()
LOCAL i,cCampo

dbSelectArea("SE1")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera os dados do titulo original								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FOR i := 1 TO FCount()
	cCampo := Field(i)
	If cCampo $ "E1_NUM;E1_PARCELA;E1_PESSOA;E1_NOME;E1_SERIE;E1_CODCAT;E1_EMISSAO;E1_VENCTO;E1_VENCREA;E1_DESCRI;E1_MOEDA"
		m->&cCampo := FieldGet(i)
	EndIf
NEXT i
lRefresh := .T.
lHerdou 	:= .T.
aTela := { }
aGets := { }

dbSelectArea(cAlias)

Return



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³M010AxInc³ Autor ³ Claudio Silva	  ³ Data ³ 12/11/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Fun‡Æo para complementacao da inclusao de C.Pagar			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FA040AxInc(ExpC1) 													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA040																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M010AxInc(cAlias)

Local nRecAtu	 := SE1->(RECNO())


dbSelectArea("SE1")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso seja um recebimento antecipado, ir 		³
//³ gerar uma movimenta‡„o banc ria.				³
// O Titulo continuara em aberto ate a compensacao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If E1_TIPO $ MVRECANT

	Begin Transaction
		RecLock("SE5",.T.)
		SE5->E5_FILIAL		:= xFilial("SE5")
		SE5->E5_CODCAT		:= SE1->E1_CODCAT
		SE5->E5_BANCO		:=	cBancoAdt
		SE5->E5_AGENCIA	:=	cAgenciaAdt
		SE5->E5_CONTA		:=	cNumCon
		SE5->E5_DATA		:=	SE1->E1_EMISSAO
		SE5->E5_RECPAG		:= "R"
		SE5->E5_NUM			:= SE1->E1_NUM
		SE5->E5_PARCELA	:= SE1->E1_PARCELA
		SE5->E5_TIPO		:= SE1->E1_TIPO
		SE5->E5_PESSOA		:= SE1->E1_PESSOA
		SE5->E5_HISTORI	:= "MOVIMENTO DE RECEBIMENTO ANTECIPADO"
		SE5->E5_NUMCHEQ	:= ""
		SE5->E5_JUROS		:= 0
		SE5->E5_DESC		:= 0
		SE5->E5_VALPAG		:= SE1->E1_VALOR //Round(xMoeda(nValMov,nMoeda,1,dDataPag,nDecs1+1),nDecs1)
		SE5->E5_DTDIGIT	:= dDataBase()
		SE5->E5_SERIE		:= SE1->E1_SERIE
		SE5->E5_MOVBCO		:= "1"  
		SE5->E5_VALIRRF	:= 0
		If cPaisLoc != "BRA"
			SE5->E5_VALBCO	:= SE1->E1_VALOR //Round(xMoeda(nValMov,nMoeda,Val(cMoedaBco),dDataPag,nDecsBco+1),nDecsBco)
		EndIf
		SE5->E5_FILORIG	:= SE1->E1_FILORIG
		SE5->E5_FLUXO		:= "1" //"Sim"
		SE5->E5_DOCUMEN	:= ""
		SE5->E5_SEQ		   := ""
		SE5->E5_TIPODOC	:= "RA"
		SE5->E5_DTCRED	:=	SE1->E1_EMISSAO
		MsUnlock()

		If cPaisLoc == "BRA"
			SmAtuSalBco(cBancoAdt, cAgenciaAdt, cNumCon, SE5->E5_DATA, SE5->E5_VALPAG, "+")
		Else
			SmAtuSalBco(cBancoAdt, cAgenciaAdt, cNumCon, SE5->E5_DATA, SE5->E5_VALBCO, "+")
		EndIf
	End Transaction
EndIf

SE1->(dbGoto(nRecAtu))

Return



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³M010AxDel³ Autor ³ Claudio Silva	  ³ Data ³ 12/11/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Fun‡Æo para complementacao da delecao           			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³                   													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³          															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M010AxDel(cAlias)

Local nRecAtu	:= SE1->(RECNO())
Local cSeek		:= ""


dbSelectArea("SE1")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso seja um recebimento antecipado, ira		³
//³ gerar uma movimenta‡„o banc ria.				³
// O Titulo continuara em aberto ate a compensacao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If E1_TIPO $ MVRECANT

	Begin Transaction

		DbSelectArea("SE5")
		DbSetOrder(3) //E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE
		SMSeek(cSeek:= SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+"R"+E1_SERIE))
		If !Eof() .And. cSeek==E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE

			//Atualiza saldo da conta
			If cPaisLoc == "BRA"
				SmAtuSalBco(E5_BANCO, E5_AGENCIA, E5_CONTA, E5_DATA, E5_VALPAG, "-", SE5->E5_DTCRED)
			Else
				SmAtuSalBco(E5_BANCO, E5_AGENCIA, E5_CONTA, E5_DATA, E5_VALBCO, "-", SE5->E5_DTCRED)
			EndIf

			//Deleta movimento
			DbSelectArea("SE5")
			If RecLock("SE5",.F.)
				DbDelete()
				MsUnlock()
			EndIf
		EndIf

	End Transaction
EndIf

SE1->(dbGoto(nRecAtu))

Return .T.



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³M010Comp  ³ Autor ³ Claudio Silva	        ³ Data ³ 12/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada rotina de compensacao de titulos           	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FA040AxInc(ExpC1) 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA040													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M010Comp(cAlias,nReg,nOpc)
Local lRet := .T.

//Valida titulo de abatimento
If VALABATI(SE1->E1_TIPO, .T.)
	Help(2,"","Título de abatimento não pode ser compensado.")
	Return .F.
EndIf 

If SE1->E1_SALDO == 0
	lRet := .F.
	Help(2,"",STR0117,) //"Nao é possível a Compensacao, pois o título ja foi totalmente baixado."
Else
	lRet := M090Comp(cAlias,nReg,nOpc)
EndIf

Return lRet



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³M010MEst³ Autor ³ Claudio Silva	  ³ Data ³ 12/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada rotina de estorno compensacao de titulos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FA040AxInc(ExpC1) 													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA040																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M010MEst(cAlias,nReg,nOpc)
Local lRet := .T.
Local aJson      := If(Type("__xDados") <> "U", __xDados, SmRestContent())  
Local lRestCall  := !( Empty(aJson) )

//Valida titulo de abatimento
If VALABATI(SE1->E1_TIPO, .T.)
	Help(2,"","Título de abatimento não pode ser compensado.")
	Return .F.
EndIf

If SE1->E1_SALDO == SE1->E1_VALOR
	lRet := .F.
	Help(2,,STR0118,) //"Nao é possível o Estorno da Compensacao, pois o título nao esta baixado."
Else
	If !lRestCall
		lRet := M090MEst(cAlias,nReg,nOpc)
	Else
		lRet := M090MEst(cAlias,nReg,nOpc,2)
	EndIf
EndIf

Return lRet



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³M1010Val ³ Autor ³ Claudio Silva	  ³ Data ³ 22/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao Valor do titulo                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M1010Val          													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA040																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1010Val()

Local aAreaOld	:= GetArea()
Local aAreaSE1	:= SE1->(GetArea())
Local lRet		:= .T.
Local cSeek		:= ""

If (M->E1_TIPO == MVABATIM)

	dbSelectArea("SE1")
	dbSetOrder(1)
	SMSeek(cSeek:= xFilial("SE1") + m->e1_num + m->e1_parcela)
	While !Eof() .And. cSeek==E1_FILIAL+E1_NUM+E1_PARCELA
		If E1_TIPO == MVNFSAI
			If (M->E1_VALOR > SE1->E1_VALOR)
				Help(2,"VALABAT",STR0119,STR0120,) //"Este titulo está agregado a outro título portando não poderá ser maior que o titulo principal."###"Informe o titulo de abatimento MENOR ou IGUAL ao título principal."
				lRet:= .F.
			EndIf
		EndIf
		
		DbSkip()
	EndDo

EndIf

RestArea(aAreaSE1)
RestArea(aAreaOld)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1M010GrE3ºAutor  ³Fluvio              º Data ³  07/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua o geração da comissão do Vendedor na Baixa.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM1M010                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M010GrE3(cVendedor,nComiss,nCTRCOM)
	RecLock("SE3",.T.)
		SE3->E3_FILIAL  := xFilial("SE3")
		SE3->E3_PESSOA  := cVendedor
		SE3->E3_PORC    := nComiss
		SE3->E3_NUM 	:= SE1->E1_NUM
		SE3->E3_PARCELA := SE1->E1_PARCELA
		SE3->E3_SERIE   := SE1->E1_SERIE
		SE3->E3_DTCOMIS := SE5->E5_DATA
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se gera a comissão a partir do Valor Pago no Lançamento Financeiro ou somente do Valor das Mercadorias ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (GetMv("MV_GERCOM") == "1")
			SE3->E3_BASE 	:= SE5->E5_VALPAG - SE5->E5_JUROS
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calcula a proporcionalidade no caso da baixa seja parcial, para comissão sob o Valor das Mercadorias ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			SE3->E3_BASE 	:= Round(SE1->E1_VALMERC*( (SE5->E5_VALPAG - SE5->E5_JUROS) /SE1->E1_VALOR),2)
		EndIf	
		SE3->E3_COMISS  := SE3->E3_PORC*SE3->E3_BASE/100
		SE3->E3_FILORIG := SE1->E1_FILORIG
		SE3->E3_CTRCOM	:= nCTRCOM
	MsUnlock()
Return()
          
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010PrtBol³ Autor ³ Rafael Almeida        ³ Data ³ 07-08-2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime o boleto.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010PrtBol()

Local cBcoPdr := GetMv("MV_BANCO")

If FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" .And. AllTrim(cBcoPdr) == "033"
	M010Convenio() // Boleto utilizado no SG para o Banco Santander.
Else
	SmPrtBol()// Boleto do First e utilizado para o SG do Banco Real.

EndIf
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ChkComiss ³ Autor ³WILSON JORGE TEDOKON   ³ Data ³ 25-03-2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se gerou comissao.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ChkComiss(cPessoa, cNum, cParcela, cSerie, nValor)
Local aArea     := GetArea()
Local nValVend  := 0
Local nValCli   := 0
Local nRet      := nValor

DbSelectArea("SE3")
DbSetOrder(3)

If SMSeek(xFilial("SE3")+cNum+cParcela)
	While 	SE3->( !Eof() ) .and. ;
			SE3->(E3_FILIAL+E3_NUM+E3_PARCELA) ==;
			xFilial("SE3")+cNum+cParcela
	
		If SE3->E3_SERIE == cSerie .And. !(SE3->E3_ORIGEM == "E")
			If SE3->E3_TIPO == "V"
				nValVend  += SE3->E3_BASE
			EndIf
			If SE3->E3_TIPO == "C"
				nValCli   += SE3->E3_BASE
			EndIf
		EndIf
		
		SE3->( DbSkip())
	EndDo
EndIf

If nValVend > 0
	nRet := nValor - nValVend
ElseIf nValCli > 0
	nRet := nValor - nValCli
EndIf            

If nRet < 0
	nRet := 0
EndIf

RestArea( aArea )
Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M010Visu ³ Autor ³Wellington A do Santos  ³ Data ³ 25/03/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Visualizacao do título                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010Visu(cAlias,nReg,nOpc)
Local aButtons  := {}
Local nAxPrepare:= 0
PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}

Aadd( aButtons ,{ "CARGA"  ,{|| M1M010Rate(nOpc,.F./*lAltera*/,.T./*lVsual*/) } ,STR0076 ,STR0077 }) //"Inclui Rateio"###"Rateio"
nAxPrepare:=AxPrepare(cAlias,STR0009,2,nOpc,,aButtons,,,,)

Return Nil 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SmVldExcRen ³ Autor ³Rafael Almeida       ³ Data ³ 01/04/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validação da exclusão dos títulos em renegociação.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010/SM1M020                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros: ExpC1 =  Alias que  será validado(SE1 ou SE2).              ³±±
±±³				ExpC2 =  Número do título.                                  ³±±
±±³				ExpC3 =  Série do título.                                   ³±±
±±³				ExpC4 =  Pessoa do título.                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SmVldExcRen(cAlias,cTitulo,cSerie,cPessoa)

Local aAreaOld	:= GetArea()                                
Local cFilter	:= ""
Local lRetorno	:= .T.
Do Case
	Case Upper(cSerie) == "REN" .And. Upper(cAlias) == "SE1" 
		cFilter := " E1_FILIAL == '" + xFilial("SE1") + "' .And. "
		cFilter += " E1_NUM    == '" + cTitulo + "' .And. "
		cFilter += " E1_PESSOA == '" + cPessoa + "' .And. "
		cFilter += " E1_SERIE  == '" + cSerie + "' .And. "
		cFilter += " E1_SALDO  <> E1_VALOR"	
		dbSelectArea("SE1")		
		dbSetFilter({||&cFilter},cFilter) 
		dbGoTop()
		If SE1->(!Eof())
			Help(2, "EXCTITREN", "O título que você está tentando excluir é um título renegociado."+Chr(13)+Chr(10)+;
					"Uma ou mais parcelas da renegociação já sofreu baixa."+Chr(13)+Chr(10)+;
					"O título não pode ser excluído!","")
			lRetorno := .F.
		EndIf                                         
		SE1->(DbClearFilter())                         
	Case Upper(cSerie) == "REN" .And. Upper(cAlias) == "SE2" 
		cFilter := " E2_FILIAL == '" + xFilial("SE2") + "' .And. "
		cFilter += " E2_NUM    == '" + cTitulo + "' .And. "
		cFilter += " E2_PESSOA == '" + cPessoa + "' .And. "
		cFilter += " E2_SERIE  == '" + cSerie + "' .And. "
		cFilter += " E2_SALDO  <> E2_VALOR"	
		dbSelectArea("SE2")		
		dbSetFilter({||&cFilter},cFilter) 
		dbGoTop()
		If SE2->(!Eof())
			Help(2, "EXCTITREN", "O título que você está tentando excluir é um título renegociado."+Chr(13)+Chr(10)+;
					"Uma ou mais parcelas da renegociação já sofreu baixa."+Chr(13)+Chr(10)+;
					"O título não pode ser excluído!", "")
			lRetorno := .F.
		EndIf                                         
		SE2->(DbClearFilter())                         
EndCase


RestArea(aAreaOld)
Return lRetorno                                                        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M010Emis³ Autor³Guilherme Spadaccia     ³ Data ³ 21/06/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida data de emissão do título a receber                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function M1M010Emis()
Local lRet       := .T.

If !Empty(M->E1_VENCTO) 
	If !Empty(M->E1_EMISSAO) .And. M->E1_EMISSAO <= M->E1_VENCTO
		lRet := .T.
	Else
		Help(2,"NOEMISSAO",STR0126,STR0127)//"Data de emissão em branco ou maior que a data de vencimento"#Corrija o campo Emissão
		lRet := .F.
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M010Venc³ Autor³Guilherme Spadaccia     ³ Data ³ 21/06/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida data de vencimento do título a receber                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function M1M010Venc()  
Local lRet       := .T.
 
If M->E1_VENCTO < M->E1_EMISSAO
	Help(2,"NOVENCTO",STR0128,STR0129)//"Data de vencimento menor do que a data de emissão"#Corrija o campo Vencimento
	lRet := .F.
Else
	lRet := .T.
EndIf

Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M010Vcre³ Autor³Guilherme Spadaccia     ³ Data ³ 21/06/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida data de vencimento real do título a receber            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function M1M010Vcre()
Local lRet       := .T.
      
If M->E1_VENCREA < M->E1_EMISSAO
	Help(2,"NOVENREA",STR0130,STR0131)//"Data de vencimento real menor do que a data de emissão"#Corrija o campo Vencto. Real
	lRet := .F.
Else
	lRet := .T.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M010Chk   ºAutor  ³Guilherme Spadaccia º Data ³  07/14/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Abre MBrowse com os cheques a receber                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010Chk(cAlias, nReg, nOpcx)
Local aIndexSER	:= {}
Local cAlias 	:= "SER"
Local cFiltra 	:= "ER_DOC == '"+SE1->E1_DOCCHK+"'" 

PRIVATE aRotina	:= 		{	{ STR0003, 'M010ChkInc'		, 3},; //"Incluir"
							{ STR0002 ,'AxVisual'		, 2},; //"Visualizar"
							{ STR0134 ,'M010CompCh'		, 4},; //"Compensar"
							{ STR0007 ,'M010ExChq'		, 5},; //"Excluir"
							{ STR0008 ,'M010LegChk'		, 3} } //"Legenda"   
DbSelectArea("SER")
DbSetOrder(1)
FilBrowse(cAlias,@aIndexSER,@cFiltra)
MBrowse("SER",STR0051,aRotina,,,,,M010LegChk()) //"Cheques"
DbClearFilter()

Return Nil

Function M010ChkInc(cAlias, nReg, nOpc)
Local aIndexSER	:= {}
Local cFiltra

If SE1->(Eof())
	Alert("Não há título selecionado!")
ElseIf SE1->E1_SALDO == 0
	Alert("O título selecionado não possui saldo a pagar!")
ElseIf Empty(SE1->E1_DOCCHK)
	If FWExecView(STR0003, "SMCHQSA1", MODEL_OPERATION_INSERT) == 0
		RecLock("SE1", .F.)
		SE1->E1_DOCCHK := SER->ER_DOC
		MSUnlock()
		cFiltra := "ER_DOC == '"+SE1->E1_DOCCHK+"'"
		FilBrowse(cAlias, @aIndexSER, @cFiltra)
	EndIf
Else
	Alert("Já existe cheque para este título")
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M010CompChºAutor  ³Guilherme Spadaccia º Data ³  07/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o titulo sera baixado                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010CompCh()
Local nI		:= 0
Local cFilter	:= 0

	If Pertence("23",SER->ER_STATUS)
	If MsgYesNo(STR0136+SER->ER_DOC) //"Confirma a compensacao do Documento: "
		M010Baixa("SE1",,,.T.) 
	EndIf
Else
	Help(2,"M010BX",STR0015,"") //"Esta receita ja foi encerrada ou possui baixa parcial. Verifique a operação."
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M010LegChkºAutor  ³Guilherme Spadaccia º Data ³  07/18/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Legenda da mBrowse construida para visualização dos cheques º±±
±±º          ³recebidos.                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010LegChk(cAlias, nReg)
Local aLegenda := {			{"BR_VERDE"    , STR0137 },; //"Cheque Não Liberado"
							{"BR_AMARELO"  , STR0138 },; //"Cheque em Transito"
							{"BR_VERMELHO" , STR0139 },; //"Cheque Compensado"
							{"BR_AZUL"     , STR0140 }} //"Cheque Avulso"
Local uRetorno := .T.
                                                              
If nReg == Nil
	uRetorno := {}
	Aadd(uRetorno, { {|| SER->ER_STATUS == "3"}, aLegenda[1][1] } )
	Aadd(uRetorno, { {|| SER->ER_STATUS == "2"}, aLegenda[2][1] } )
	Aadd(uRetorno, { {|| SER->ER_STATUS == "1"}, aLegenda[3][1] } )
	Aadd(uRetorno, { {|| SER->ER_STATUS == "0"}, aLegenda[4][1] } )
Else
	BrwLegenda(STR0132, STR0008, aLegenda) //"Cheques"###"Legenda"
Endif

Return uRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M010ExChq ºAutor  ³Guilherme Spadaccia º Data ³  07/20/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua as atualizacoes ao cancelar o cheque                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010ExChq() 
Local oDados     := SmRestContent()
Local lIsRest    := !Empty(oDados) 
Local cNumChk    := SER->ER_DOC 
Local aArea      := GetArea()
Local aAreaSE5   := SE5->( GetArea() )
Local nOpcA      := 0
Local lExecuta   := .F.
Local lExclui := .T.
Local nValor
Local aArea2

if nopcpro == 56
	lExecuta   := .T.
else
	If MsgYesNo(STR0145 + SER->ER_DOC) 
			lExecuta   := .T.
	EndIf
EndIf

aArea2 := GetArea()
dbSelectArea("SE3")
SE3->(dbSetOrder(7))
	If SE3->(SMSeek(xFilial("SE3")+SE5->E5_CTRCOM))
		While SE3->(!Eof()) .And. SE5->E5_CTRCOM == SE3->E3_CTRCOM
			If Empty(SE3->E3_NUMCOM) .And. (SE1->E1_TIPO $ MVNFSAI+"/"+"8"+"/"+"7")
				lExclui := .T.	//Pode Excluir
			Else              
				lExclui := .F.	//Não Pode Excluir
			EndIf
			If !lExclui
				Exit
			EndIf					
			SE3->(dbSkip())
		EndDo
EndIf
RestArea(aArea2)

If lExecuta .AND. lExclui
	If nopcpro <> 56
		nOpcA := AxDeleta("SER",STR0132,,,,)
	Else
		nOpcA := 1
	EndIf

	If nOpcA == 1 
		Begin Transaction
		If SER->ER_STATUS == "1" //Se ja estiver compensado
			aArea2 := GetArea()
			If !Empty(SE1->E1_VEND1)
				M130ExcCom(SE1->E1_VEND1,SE1->E1_NUM,SE1->E1_SERIE,SE5->E5_CTRCOM)
			EndIf
			If !Empty(SE1->E1_VEND2)
				M130ExcCom(SE1->E1_VEND2,SE1->E1_NUM,SE1->E1_SERIE,SE5->E5_CTRCOM)
			EndIf
			If !Empty(SE1->E1_VEND3)
				M130ExcCom(SE1->E1_VEND3,SE1->E1_NUM,SE1->E1_SERIE,SE5->E5_CTRCOM)			
			EndIf
			RestArea(aArea2)
			SE5->( DbSetOrder(8) )
			If SE5->( SMSeek( xFilial("SE1")+cNumChk ) )				
					//restaura o contas a pagar para ser pago com outra condição	
				SE1->( DbSetOrder(14) )
				If SE1->( SMSeek( xFilial("SE1")+cNumChk ) )
					//Atualiza o Título
					RecLock("SE1",.F.)
					nValor := (xMoeda(SE5->E5_VALPAG,1,Val(SE1->E1_MOEDA),SE5->E5_DATA)+xMoeda(SE5->E5_VALIRRF,1,Val(SE1->E1_MOEDA),SE5->E5_DATA)+xMoeda(SE5->E5_DESC,1,Val(SE1->E1_MOEDA),SE5->E5_DATA)-xMoeda(SE5->E5_JUROS,1,Val(SE1->E1_MOEDA),SE5->E5_DATA))
					SE1->E1_SALDO  += nValor
					SE1->E1_STATUS := " "
					SE1->E1_DOCCHK := ""
					SE1->E1_OBSERV := SE1->E1_OBSERV + STR0143 + Dtoc(dDataBase())
					MsUnlock()
					//Atualiza cabeçalho, se houver 
					SmBxSubTit("SE1", nValor)
					
					//atualiza os saldos bancarios
					SmAtuSalBco( SE5->E5_BANCO, SE5->E5_AGENCIA , SE5->E5_CONTA , SE5->E5_DATA , SE5->E5_VALPAG , "-", SE5->E5_DTCRED )
						
					//Exclui baixa do documento
					RecLock("SE5",.F.)
					SE5->( DbDelete() )
					MsUnlock()
				EndIf
			EndIf	
		Else //Se o cheque ainda não foi compensado		
			//restaura o contas a pagar para ser pago com outra condição	
			SE1->( DbSetOrder(14) )
			If SE1->( SMSeek( xFilial("SE1")+cNumChk ) )
				//Atualiza o título
				RecLock("SE1",.F.)
				SE1->E1_DOCCHK := ""    
				SE1->E1_OBSERV := SE1->E1_OBSERV + STR0143 + Dtoc(dDataBase())   
				MsUnlock()
			EndIf
		EndIf
		End Transaction
	EndIf
endif 

If !lExclui
	SMHelp(2,STR0052,STR0053,STR0121)
	lRet := .F.
 	If IsInCallStack("SmChqSq1MVC")
		smrestresponse('{"msg" : "Baixa do Título liquidado com cheque foi não estornada"}') 
	EndIf
Else
	If IsInCallStack("SmChqSq1MVC")
		smrestresponse('{"msg" : "Baixa do Título liquidado com cheque foi estornada com sucesso !"}') 
	EndIf
	lRet := .T. 
EndIf

RestArea(aAreaSE5)
RestArea(aArea)

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M020AltObsºAutor  ³David Moraes        º Data ³  07/22/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Alterar Obs do titulo baixado ou em Bordero                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function M010AltObs(cAlias,nReg,nOpc)
Local aButtons := {}
Local aCpos    := {	"E1_OBSERV"}
Local lRet     := .T.
Local nOpcA    := 0

nOpcA := AxAltera(cAlias,nReg,4,aCpos,aCpos,"M010TudOk()",,aButtons)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} M010CobDes
Efetua a transferência do título para Cobrança Descontada
@author Felipe Leno
@since 08/10/2012

/*/
//-------------------------------------------------------------------
Function M010CobDes(cAlias,nReg,nOpc,lChk)

Local oDados     := SmRestContent()  
Local cCodBco    := ""
Local cConta     := ""
Local cAgencia   := ""
Local cHistorico := ""
Local dDataMov   := dDataBase()
Local nValCred   := 0
Local lContinua  := .T.
Local cCodLp		:= mv_par03
Local nIrrf		:= FVerIrrf(SE1->E1_FILIAL+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_PESSOA+"R"+SE1->E1_SERIE,SE1->E1_VALIRRF)
Local lBaixaTit    //Baixas titulo?
Local lRet       := .T.
Local nFlag	   := 0
Local nBaseComis := 0

Default lChk       := .F.

BEGIN SEQUENCE  

nFlag = 0

if mv_par04==1
	lBaixaTit = .T.
endif



//---------------------------------------------------------------------
// Início das validações realizadas na rotina de baixa
//---------------------------------------------------------------------
//Valida titulo de abatimento
If VALABATI(SE1->E1_TIPO)
	Help(2,"sm1m010","Tipo Inválido !!!","") 
	BREAK  
EndIf
If SE1->E1_SALDO=0
	Help(2,"M010BX",STR0015,"") //"Esta receita ja foi encerrada ou possui baixa parcial. Verifique a operação."
	BREAK  
EndIf
If !lChk .And. !Empty(SE1->E1_DOCCHK) 
	HELP(2,"M010CHK",STR0141,STR0142)//"Este título foi pago com cheque## para baixar o título faça a baixa do cheque pela opção cheque do Contas a Receber."
	BREAK  
EndIf
If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO" 
	cCodBco	:= SE1->E1_BANCO
	cConta	:= SE1->E1_CONTA
	cAgencia	:= SE1->E1_AGENCIA
	//verificando se o usuário clicou no botao de baixa - nesse momento, verificamos se existe bordero
	// MV_BXTITBO == "1" permite a baixa do título que tenha bordero.
	If !Empty(AllTrim(SE1->E1_NUMBOR)) .and. (AllTrim(GetMv( "MV_BXTITBO" )) <> "1")
		Help(2,"M010BX",STR0066,"") //"Nao e possivel baixar esse registro, pois o mesmo encontra-se com: Bordero gerado, Bodero enviado ao banco, Bordero pendente, Bordero rejeitado ou Bordero encerrado"
		BREAK  
	EndIf
ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
	cCodBco	 := Iif( !Empty(SE1->E1_BANCO), SE1->E1_BANCO , Padr(GetMv( "MV_BANCO" ),3) )
	cAgencia	 := Iif( !Empty(SE1->E1_AGENCIA), SE1->E1_AGENCIA , Criavar( "SA6" , "A6_AGENCIA" ) )
	cConta	 := Iif( !Empty(SE1->E1_CONTA), SE1->E1_CONTA , Criavar( "SA6" , "A6_CONTA" ) )
	
	//verificando se o usuário clicou no botao de baixa - nesse momento, verificamos se existe bordero
	If !Empty(AllTrim(SE1->E1_NUMBOR))
		Help(2,"M010BX",STR0066,"") //"Nao e possivel baixar esse registro, pois o mesmo encontra-se com: Bordero gerado, Bodero enviado ao banco, Bordero pendente, Bordero rejeitado ou Bordero encerrado"
		BREAK  
	EndIf
EndIf
If cPaisLoc != "BRA"
	SM2->(DbSetOrder(1))
	//Verifica se existe um registro no SM2 com as taxas da moeda do dia
	//Se o parametro MV_MOEDA2 nao estiver preenchido nao estah usando outras moedas
	If !SM2->(SMSeek(xFilial("SM2")+DTOS(dDataPag))) .And. !Empty(GetMV("MV_MOEDA2"))
		HELP(2,"TAXAMD",STR0043+DTOC(dDataPag),STR0044) //"As taxas das moedas nao estao cadastradas para o dia "###"Acesse o cadastro de moedas e indique a taxa."
		BREAK  
	EndIf
EndIf
If SE1->E1_MOEDA <> "1"
	DbSelectArea("SM2")
	DbGoTop()
	If Eof()
		Help(2,"M010TudOk",STR0122,STR0123) //"Não existe moeda cadastrada"###"Executar o cadastro de moedas"
		BREAK  
	Else
		If xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,dDataBase()) == 0
			Help(2,"M010TudOk",STR0124,STR0125) //"Moeda cadastrada com valor ZERO"###"Atualizar o cadastro de moedas"
			BREAK  
		EndIf
	EndIf
EndIf

//---------------------------------------------------------------------
// Fim das validações realizadas na rotina de baixa
//---------------------------------------------------------------------



//Título já está em cobrança descontada
If(SE1->E1_STATUS=="B")
	Help(2,"COBDESC",STR0155,STR0156)//"O Título já está em cobrança descontada"#"Para voltar para Em Aberto, exclua a baixa do Título"
	BREAK  
EndIf
//Apresenta tela para selecionar % de Desconto
If(lContinua) 
	If !Empty(oDados)  
		cCodBco := SmParentKey(oDados[#"bankId"], "bank")
		cAgencia := cCodBco[2]
		cConta := cCodBco[3]
		cCodBco := cCodBco[1]
		cHistorico := oDados[#"historic"]
		dDataMov := oDados[#"movementDate"]
		nValCred := oDados[#"creditValue"]
		nValDesc := oDados[#"discountValue"]
		//cCodBco := pad(cCodBco, Len(SER->ER_BANCO) )//9-Banco
		//cAgencia := pad(cAgencia,  Len(SER->ER_AGENCIA))//10-Agência
		//cConta :=  pad(cConta,  Len(SER->ER_CONTA))//11-Conta		
			
		dDataMov = stod(dDataMov)
		//valida banco, agencia e conta
		if SA6->(SMSeek(xFilial("SA6")+cCodBco+cAgencia+cConta))
			nFlag := 1
		else
			Help(2,"M010CobDes","Banco ou Agência ou Conta Corrente Inválida !!!") 
			BREAK  
		endif
			
		//valida histórico
		if Empty(cHistorico)
		   Help(2,"Transação","Histórico não pode estar em branco","")
		   BREAK  
		endif
			
		//valida data do movimento
		if dDataMov < dDataBase() .or. dDataMov > (dDataBase() + SA6->A6_RETDESC) 
		   Help(2,"M010CobDes","Data Inválida !!!","","") 
		   BREAK  
		endif
			
		//valida valor credito e % de desconto
		if empty(nValCred) .and. empty(nValDesc)
		   Help(2,"M010CobDes","Valor do Crédito ou % de Desconto estão inválidos.", "Informar Valor do Crédito ou % de Desconto !!!","") 
		   BREAK  
		endif
			
		//valida valor credito e % de desconto
		if empty(nValCred) .and. empty(nValDesc)
		   Help(2,"M010CobDes","Valor do Crédito ou % de Desconto estão inválidos.", "Informar Valor do Crédito ou % de Desconto !!!","") 
		   BREAK  
		endif	
		
		if !empty(nValCred) .and. !empty(nValDesc)
		   Help(2,"M010CobDes","Valor do Crédito ou % de Desconto estão inválidos.", "Informar ou Valor do Crédito ou % de Desconto !!!","") 
		   BREAK  
		endif
		
		//calcula valos do % de desconto
		if  empty(nValCred) .and. !empty(nValDesc)
			nValCred := val(nValCred)
			nValDesc := val(nValDesc)
			
			nValCred := SE1->E1_SALDO - ((SE1->E1_SALDO * nValDesc)/100)
		endif
		
		
		lContinua := .T.
	else
		lContinua := GetDadoCob(@cCodBco,@cAgencia,@cConta,,@cHistorico,@dDataMov,@nValCred,SE1->E1_SALDO)
	endif
EndIf

If( lContinua )
	Begin Transaction
	
	//Gera Registro na Tabela SE5
	GeraE5CD(cCodBco,cAgencia,cConta,dDataMov,cHistorico,nValCred,.T.,cCodLp,nIrrf,.T.)	
	
	If(lBaixaTit) //Baixa título Descontado
		//Gerar comissao	
		If GetMv("MV_COMBAIX")
			nBaseComis:= nValCred
		Else
			nBaseComis:= SE1->E1_SALDO
		EndIf
		ComAbatLp(cCodLP,nBaseComis)
	EndIf
	RecLock("SE1",.F.)
	Replace E1_STATUS		With "B"
	SE1->E1_BANCO			:= cCodBco             	
	SE1->E1_AGENCIA		:= cAgencia
	SE1->E1_CONTA       	:= cConta
	
	If(lBaixaTit) //Baixa título Descontado		
		Replace E1_SALDO		With 0		
	EndIf
	MsUnlock()
	//Gera Movimento
	//Baixa o titulo de abatimento?
	SumAbatFin(SE1->E1_NUM,SE1->E1_PARCELA,Val(SE1->E1_MOEDA),"S",,"SE1","->E1","BA")
	

	//Atualiza saldo bancário	
	SmAtuSalBco(cCodBco, cAgencia, cConta, dDataMov, nValCred, "+")
	
	lRet = .T.  
	
	End Transaction
	
EndIf


RECOVER  
	lContinua := .F.
	lRet := .F.  
END SEQUENCE  

If !Empty(oDados) .And. lRet
   smrestresponse('{"msg" : "Título transferido com sucesso !"}') 
Endif


Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funo    ³M010Legenda³ Autor ³ Edson / Marcelo      ³ Data ³08.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrio ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M010Legenda(cAlias, nReg, nOpc, nTipo)

Return M020Legenda(cAlias, nReg, nOpc, nTipo)

//ComAbat|Lp
Static Function ComAbatLP(cCodLP,nValPag)
Local cLote    	:= IIF(GetRemoteType() != -1 , Posicione("SX5",1,"09FIN","X5_DESCRI") , "")
Local cArquivo
Local nHdlPrv		:= 0
Local nTotal		:= 0
Local nRecOri		:= 0
Local cChaveAtu	:= ""
Local aAreaAtu 	:= {}
Local nValBCom	:= 0
Local nValorBx	:= 0
Local nCTRCOM		:= SE5->E5_CTRCOM
Local cDocOrig   := ""
Local cSerOrig   := ""
Local cParcOrig  := ""
Local nVlRen     := 0
Local nRecSEZ    := 0
Local lVend      := .F.
Local cChave1		:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para Lan‡amento Contabil 						³
//³ por Daniel A.M. Moreira em 04/12/08         		³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cCodLP)	
	nHdlPrv:=HeadProva(cLote,"SM1M010BX",cUsuario(),@cArquivo)
	nTotal+=DetProva(nHdlPrv,cCodLP,"SM1M010BX",cLote)
	RodaProva(nHdlPrv,nTotal)
	cChave1 := SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE+E1_FILORIG)
	//Cobrança Descontada (BAIXAR TIT DESCONT = SIM)
	CTB_Incl(cArquivo,nHdlPrv,3,cLote,Iif(Mv_Par01==1,.F.,.T.),.F.,,SE5->E5_DATA,,,,,"FIN",cChave1)
EndIf

//Baixa o titulo de abatimento
SumAbatFin(SE1->E1_NUM,SE1->E1_PARCELA,Val(SE1->E1_MOEDA),"S",,"SE1","->E1","BA")


//Gera Comissao somente para tipo de titulo de nota fiscal de saida
		If (SE1->E1_TIPO $ MVNFSAI+"/"+"8")
			If  SE1->E1_SERIE == "REN"
				// Gera comissão para titulo renegociado.
				nRecOri  := SE1->( Recno())
				cChaveAtu := SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE)
				cDocOrig   := SE1->E1_NUM
				cSerOrig   := SE1->E1_SERIE
				cParcOrig  := SE1->E1_PARCELA
				nValOri    := SE1->E1_VALOR
				lVend := M010ChVend(cChaveAtu)
				aAreaAtu := SE1->( GetArea() )

				DbSelectArea("SEZ")
				DbsetOrder(2)//EZ_FILIAL+EZ_TIPOLAN+EZ_CHDEST
				If SEZ->( SMSeek(xFilial("SEZ")+"R"+cChaveAtu) )
					While 	SEZ->( !Eof()) .and. ;
							AllTrim(SEZ->(EZ_FILIAL+EZ_TIPOLAN+EZ_CHDEST)) == ;
							AllTrim(xFilial("SEZ")+"R"+cChaveAtu) 
												
						DbSelectArea("SE1")
						DbSetOrder(1)
						nRecSEZ    := SEZ->( Recno())
						If SE1->( SMSeek(AllTrim(SEZ->EZ_CHORIG)) )
							nVlRen   := M010GetTot(cChaveAtu,SEZ->EZ_CHORIG)
							nValBCom := ChkComiss(	SE1->E1_PESSOA, ;
														SE1->E1_NUM, ;
														SE1->E1_PARCELA, ;
														SE1->E1_SERIE, ;
														IIF((SE1->E1_VALOR > SEZ->EZ_VALOR + SEZ->EZ_DESCREN), SE1->E1_VALOR, SEZ->EZ_VALOR + SEZ->EZ_DESCREN)) 
							If nValBCom > 0
								If nValPag > nValBCom
									nValorBx   := nValBCom
									nValPag    -= nValBCom
								Else
									nValorBx   := nValPag
								EndIf
	
								M130ComBx(SE1->E1_NUM,SE1->E1_SERIE,Iif(SE1->E1_MOEDA<>"1",xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,dDataBase()),SE1->E1_VALOR),;
										   Iif(SE1->E1_MOEDA<>"1",xMoeda(nValorBx,Val(SE1->E1_MOEDA),1,dDataBase()),nValorBx),nCtrCom,cDocOrig,cSerOrig,cParcOrig,lVend,nVlRen,nValOri,nValPag, SE1->E1_IMPIPI, SE1->E1_IMPST,,,) 
							EndIf								
						EndIf
						SEZ->( DbGoTo(nRecSEZ))
						SEZ->( DbSkip() )
					EndDo
				Endif
				
				RestArea( aAreaAtu )
			Else
				// Gera comissão para titulo.
				M130ComBx(SE1->E1_NUM,SE1->E1_SERIE,Iif(SE1->E1_MOEDA<>"1",xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,dDataBase()),SE1->E1_VALOR),Iif(SE1->E1_MOEDA<>"1",xMoeda(nValPag,Val(SE1->E1_MOEDA),1,dDataBase()),nValPag),nCtrCom,,,SE1->E1_PARCELA,,,,, SE1->E1_IMPIPI, SE1->E1_IMPST,,,)
			EndIf	
		EndIf
Return    

//-------------------------------------------------------------------
/*/{Protheus.doc} PosRenOrig
Posiciona no registro da SEZ e da SE1 referente a primeira renegociação para 
localizar o título original
@author Guilherme Spadaccia
@since 26/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PosRenOrig()
Local lRet      := .F.

DbSelectArea("SEZ")
DbSetOrder(2) //EZ_FILIAL+EZ_TIPOLAN+EZ_CHDEST
If SmSeek(xFilial("SEZ")+"R"+SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE))
	SE1->(DbSetOrder(1))
	If SE1->(SmSeek(Alltrim(SEZ->EZ_CHORIG)), .T.) .AND.;
		 SE1->(E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE) == Alltrim(SEZ->EZ_CHORIG)
		lRet := .T.
		PosRenOrig()
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} CtRecF12
Chama o pergunte (F12) na rotina de Contas a Receber.
@author Rafael Santos Machado
@since 08/10/2013
@version 1.0
/*/

Function CtRecF12()
Local oDados     := SmRestContent()  
Local lRet       := .T.	 
Local cPerg := "M1M010"

//alterar aqui

If Empty(oDados)  
	Pergunte(cPerg,.T.)  
else
	lRet = RestPerRec()
endif

//Return
Return lRet  

/*/{Protheus.doc} RestPerRec
	Função utilizada para obter os parametros do cadastro de CONTAS A RECEBER para o serviço Rest

@author Alessandro Figueiredo
@since 04/10/2015
@version 1.0
/*/
STATIC Function RestPerRec()
Local lRet   := .T.
Local cResp  := ""

Pergunte("M1M010", .F.)

cResp += '{'
//cResp += ' "ViewLp":' + SmTrimJson(MV_PAR01)
//cResp += ',"LPDefault":' + SmTrimJson(MV_PAR02)
//cResp += ',"LPDefaultBX":' + SmTrimJson(MV_PAR03)
cResp += '"DiscountedLowTitle":' + SmTrimJson(MV_PAR04)
cResp += '}'

SmRestResponse(cResp)

Return lRet

/*/{Protheus.doc} M1M010Rest
	Função utilizada para atualizar os parametros do cadastro do CONTAS A RECEBER pelo serviço Rest

@author Alessandro Figueiredo
@since 04/11/2015
@version 1.0
/*/
Function M1M010Rest()
Local lRet   := .T.
Local aJson  := SmRestContent()
Local cMensagem
Local nA

//VarInfo("aJson",aJson)
//nil

//lRet := WritePergunte("M1M010", { 	aJson[#"ViewLp"], aJson[#"LPDefault"],;
//										aJson[#"LPDefaultBX"], aJson[#"DiscountedLowTitle"]}, ;
//										@cMensagem, @nA)

lRet := WritePergunte("M1M010", { 	nil, nil, nil, aJson[#"DiscountedLowTitle"]},	@cMensagem, @nA)

If !lRet
	Help(2,"Parametros", cMensagem + " " + ParField(nA), "") //"Um ou alguns campos obrigatorios para Geracao do CNAB nao foram preenchidos."###"Verifique se o campo Nosso Numero foi informado corretamente."
EndIf


Return lRet

/*/{Protheus.doc} ParField
	Função de para código da mensagem vs json

@author Alessandro Figueiredo
@since 04/11/2015
@version 1.0
/*/

Static Function ParField(nA)
Local cRet := ""

If nA == 1
	cRet := "ViewLp"
ElseIf nA == 2
	cRet := "LPDefault"
ElseIf nA == 3
	cRet := "LPDefaultBX"
ElseIf nA == 4
	cRet := "DiscountedLowTitle"
EndIf

Return cRet

/*/{Protheus.doc} M010GetTot
Busca o saldo vinculado ao titulo renegociado

@param cChave, caracter, chave do titulo renegociado
@param cChaveOrig, caracter, chave do titulo original
@return Saldo vinculado

@author Bruno Akyo Kubagawa
@since 31/10/2013
@version 1.0
/*/
Function M010GetTot(cChave,cChaveOrig)
Local nRet       := 0
Local nRecSEZ    := 0
Local nIndSEZ    := 0
Local nIndSE1    := 0
Default cChave   := ""

DbSelectArea("SEZ")
nIndSEZ := SEZ->(IndexOrd())
nRecSEZ := SEZ->(Recno())
SEZ->(DbSetOrder(2))
If !Empty(cChave) .And. SEZ->(SMSeek(xFilial("SEZ")+"R"+cChave))
	nIndSE1 := SE1->(IndexOrd())
	nRecSE1 := SE1->(Recno())
	SE1->(DbSetOrder(1))
	While !SEZ->(EOF()) .And. Alltrim(cChave) == Alltrim(SEZ->EZ_CHDEST)
		If AllTrim(cChaveOrig) == AllTrim(SEZ->EZ_CHORIG)
			nRet := SEZ->EZ_VALOR + SEZ->EZ_DESCREN
			Exit
		EndIf
		SEZ->(DbSkip())
	EndDo
	SE1->(DbSetOrder(nIndSE1))
	SE1->(DbGoTo(nRecSE1))
EndIf

SEZ->(DbSetOrder(nIndSEZ))
SEZ->(DbGoTo(nRecSEZ))

Return nRet

/*/{Protheus.doc} M010ChVend
Verifica se no renegociado existe mais de um vendedor

@param cChave, caracter, chave do titulo renegociado
@return .T. se houver mais de um vendedor

@author Bruno Akyo Kubagawa
@since 31/10/2013
@version 1.0
/*/
Function M010ChVend(cChave)
Local lRet       := .F.
Local aVendedor  := {}
Local nRecSEZ    := 0
Local nRecSE1    := 0
Local nIndSEZ    := 0
Local nIndSE1    := 0
Default cChave   := ""

DbSelectArea("SEZ")
nIndSEZ := SEZ->(IndexOrd())
nRecSEZ := SEZ->(Recno())
SEZ->(DbSetOrder(2))
If !Empty(cChave) .And. SEZ->(SMSeek(xFilial("SEZ")+"R"+cChave))
	nIndSE1 := SE1->(IndexOrd())
	nRecSE1 := SE1->(Recno())
	SE1->(DbSetOrder(1))
	While !SEZ->(EOF()) .And. Alltrim(cChave) == Alltrim(SEZ->EZ_CHDEST)
		If SE1->(SMSeek(SEZ->EZ_CHORIG))
			If !Empty(SE1->E1_VEND1) .And. aScan(aVendedor,{ |X| AllTrim(X) == SE1->E1_VEND1 }) == 0
				aAdd(aVendedor,SE1->E1_VEND1)
			EndIf
			If !Empty(SE1->E1_VEND2) .And. aScan(aVendedor,{ |X| AllTrim(X) == SE1->E1_VEND2 }) == 0
				aAdd(aVendedor,SE1->E1_VEND2)
			EndIf
			If !Empty(SE1->E1_VEND3) .And. aScan(aVendedor,{ |X| AllTrim(X) == SE1->E1_VEND3 }) == 0
				aAdd(aVendedor,SE1->E1_VEND3)
			EndIf
		EndIf
		SEZ->(DbSkip())
	EndDo
	SE1->(DbSetOrder(nIndSE1))
	SE1->(DbGoTo(nRecSE1))
EndIf

lRet := Len(aVendedor) > 1

SEZ->(DbSetOrder(nIndSEZ))
SEZ->(DbGoTo(nRecSEZ))

Return lRet

/*/{Protheus.doc} M1M010VCNAB
	Função responsavel pelas validações do CNAB para o titulo a receber e para o cadastro do banco

@author bruno akyo kubagawa
@since 19/03/2014
@version 1.0
/*/
Function M1M010VCNAB(cOrigem,lCNAB,cNumBco,cLocImp,cCart,cEspec,cBaixa,cProst)
Local lRet       := .T.  
Default cOrigem    := 'SM1M010'
Default lCNAB      := .F.
Default cNumBco    := M->E1_NUMBCO
Default cLocImp    := M->E1_LOCIMP
Default cCart      := M->E1_CART
Default cEspec     := M->E1_ESPEC
Default cBaixa     := M->E1_BAIXA
Default cProst     := M->E1_PROST

If lRet .And. lCNAB 
	Do Case 
		Case AllTrim(Upper(cOrigem)) == "SM1M010" .And. Empty(cNumBco)
			Help(2,"Geração do CNAB",STR0058,STR0059) //"Um ou alguns campos obrigatorios para Geracao do CNAB nao foram preenchidos."###"Verifique se o campo Nosso Numero foi informado corretamente."
			lRet := .F.
		Case Empty(cLocImp)
			Help(2,"Geração do CNAB",STR0058,STR0060) //"Um ou alguns campos obrigatorios para Geracao do CNAB nao foram preenchidos."###"Verifique se o campo Local de Impressao foi informado corretamente."
			lRet := .F.
		Case Empty(cCart)
			Help(2,"Geração do CNAB",STR0058,STR0061) //"Um ou alguns campos obrigatorios para Geracao do CNAB nao foram preenchidos."###"Verifique se o campo Carteira foi informado corretamente."
			lRet := .F.
		Case Empty(cEspec)
			Help(2,"Geração do CNAB",STR0058,STR0062) //"Um ou alguns campos obrigatorios para Geracao do CNAB nao foram preenchidos."###"Verifique se o campo Especie foi informado corretamente."
			lRet := .F.
		Case Empty(cBaixa)
			Help(2,"Geração do CNAB",STR0058,STR0063) //"Um ou alguns campos obrigatorios para Geracao do CNAB nao foram preenchidos."###"Verifique se o campo Baixa foi informado corretamente."
			lRet := .F.
		Case Empty(cProst)
			Help(2,"Geração do CNAB",STR0058,STR0064) //"Um ou alguns campos obrigatorios para Geracao do CNAB nao foram preenchidos."###"Verifique se o campo Protesto foi informado corretamente."
			lRet := .F.
	EndCase
EndIf

If lRet .And. lCNAB
	lRet := M010BSB("1") //Valida taxa de juros conforme tipo de juros
EndIf

If lRet .And. lCNAB
	lRet := M010BSB("2") //Nao e permitido que um mesmo titulo contenha 'Baixa' e 'Protesto'
EndIf

If lRet .And. lCNAB
	lRet := M010BSB("3") //Valida especie para titulos de Penhor com Registro
EndIf

If lRet .And. lCNAB
	lRet := M010BSB("4") //Valida a quantidade de dias para Baixa
EndIf

If lRet .And. lCNAB
	lRet := M010BSB("5") //Valida a quantidade de dias para Protesto
EndIf

/*
If lRet .And. lCNAB
	lRet := M010BSB("6") //Valida campo Sacado conforme a Especie definida
EndIf

If lRet .And. lCNAB
	lRet := M010BSB("7") //Valida preenchimento do campo CNPJ conforme campo Sacado
EndIf
*/

If lRet .And. lCNAB
	lRet := M010BSB("8") //Valida o preenchimento do campo Taxa Juros
EndIf

If lRet .And. lCNAB
	lRet := M010BSB("9") //Valida o preenchimento da Data do Desconto
EndIf

Return lRet

/*/{Protheus.doc} M010NumBco
	Gera o número sequencial do nosso número
	
@author Rafael Santos Machado
@since 24/07/2014
@version 1.0
/*/
Function M010NumBco(cChave)
Local aArea     := GetArea()
Local cRet      := Posicione("SA6", 1, cChave, "A6_NUMBCO")

If Empty(cRet)
	cRet := GetSx8Num("SE1", "E1_NUMBCO")
EndIf

RestArea(aArea)

Return cRet 


/*/{Protheus.doc} NextNumBco
	Atualiza o "nosso número" que será utilizado no próximo título que gerar CNAB.
	
@author Rafael Santos Machado
@since 24/07/2014
@version 1.0
/*/
Function NextNumBco(cChave)
	
DbSelectArea("SA6")
dbSetOrder(1)
dbGoTop()
If SMSeek(xFilial("SA6")+ cChave)
	RECLOCK("SA6", .F.)
	//Se o campo A6_NUMBCO estiver em branco, o título terá assumido o código ...01, por isso atribui-se o código ...02 ao próximo. 
	IF Empty(A6_NUMBCO)
		A6_NUMBCO := Soma1(GetSx8Num("SE1", "E1_NUMBCO"))
	Else
		A6_NUMBCO := Soma1(A6_NUMBCO)
	EndIf	
	MsUnlock()
EndIf

Return

/*/{Protheus.doc} M010MltBol
	Impressão de multiplos boletos (Filtro por Bordero, Data de Emissão e Data de Vencimento
@author mateus.barbosa
@since 27/01/2015
@version 1.0
/*/
Function M010MltBol()

Local cPerg := "M1M01B"
Local aPerg := {}
Local nBolporPag := 1 //Quantidade de boletos impressos por página
Local cFiltro := ""
Local aImpBol := {}
Local oTH     := TableHash():New("SE1")

aPerg     := {;
					"NUMBOR" ;
				,	"EMISSAO" ;
				,	"VENCTO" ;
					}
	
		aImpBol:= oTH:DoFilter(aPerg, GetCols(), cFiltro, 1 ;
						, cFilAnt+"IMPBOLMUL" ;
						, "Selecione os títulos")
	
	dbGotop()
	If Len(aImpBol) > 0
		SmPrtBol("SE1",nBolporPag,"SM1M01M",aImpBol)
	EndIf
	
Return


Static Function MyMsgYesNo(cMsg)
Local lRet       := .T.

If Empty(SmRestContent())
	lRet := MsgYesNo(cMsg)
EndIf

Return lRet

/*/{Protheus.doc} GetCols
Retorna as colunas exibidas nas pesquisas de título a receber deste prw
	
@author thiago.santos
@since 17/10/2013
@version 1.0
		
@return array, Colunas a exibir para os títulos
/*/
Static Function GetCols()

Return {;
			"FILIAL"	;
		,	"NUM"		;
		,	"PARCELA"	;
		,	"TIPO"		;
		,	"PESSOA"	;
		,	"SERIE"	;
		,	"NUMBOR"	;
	}

/*/{Protheus.doc} M010Padr
	Para definição de valores padrão na rotina
@author mateus.barbosa
@since 25/05/2016
@version 1.0
/*/
Function M010Padr()
Local aParam := {}

aAdd(aParam,{1,"Categoria padrão",	"","@!",".T.", "EDS",".T.", 10,.F.})

ShowParams(aPergs, "SM1M010", "Definir valores padrão")

Return

Function VencOriE1(dVencto)
Local dData := dVencto
Local dVencOri
If IsincallStack("M010Inclui")
	dVencOri := dData
Else
	dVencOri := IIf(Empty(M->E1_VENCORI), dData, M->E1_VENCORI)
EndIf

Return dVencOri

/*/{Protheus.doc} ChqCtrE1
Exibe os cheques que estão vinculados com o título selecionado.
	
@author paulo.barbosa
@since 22/03/2017
@version 1.0
/*/
Function ChqCtrE1(cAlias,nReg,nOpc)
Local lRet       := .T.
Local aRotina  	:= 	{}

aRotina := 	{	{ STR0007, "SmE1Del29" , 4} , ; //"Excluir"
				{ STR0002, "SmE1Viw29" , 3} }   //"Visualizar"

dbSelectArea("Z29")
dbSetOrder(2)//Z29_FILIAL+Z29_NUM+Z29_PARCEL+Z29_TIPO+Z29_PESSOA+Z29_SERIE+Z29_FILORIG
Set Filter To &(Z29Filtro()) //Filtra cheques apenas do título posicionado
DBGoTop()
mBrowse("Z29",STR0173,aRotina)

Return lRet

/*/{Protheus.doc} Z29Filtro
Filtra Z29 para mostrar cheques vinculados ao titulo selecionado
	
@author paulo.barbosa
@since 22/03/2017
@version 1.0
/*/
Static Function Z29Filtro()
Return 	UnquotTran(	'Z29_FILIAL == ?xFilial("Z29")? .And. ' ;
				+	'Z29_NUM == ?SE1->E1_NUM? .And. ' ;
				+	'Z29_PARCEL == ?SE1->E1_PARCELA? .And. ' ;
				+	'Z29_TIPO == ?SE1->E1_TIPO? .And. ' ;
				+	'Z29_PESSOA == ?SE1->E1_PESSOA? .And. ' ;
				+	'Z29_RECPAG == "R" .And. ' ;
				+	'Z29_SERIE == ?SE1->E1_SERIE? .And. ' ;
				+	'Z29_FILORI == ?SE1->E1_FILORIG?')

/*/{Protheus.doc} SmE1Del29
Valida e deleta vínculo do título com o cheque

@author paulo.barbosa
@since 22/03/2017
@version 1.0
/*/
Function SmE1Del29()
Local oView      := SmViewDef("Z28", FWLoadModel("SMCHEQUES"))
Local oModel     := oView:GetModel()
Local oModelZ29
Local aArea      := GetArea()
Local lRet       := .T.
Local nX         := 0
Local nY         := 0
Local cSeq       := ""
DbSelectArea("Z28")
DbSetOrder(1)

SMSeek(xFilial("Z28")+Z29->Z29_DOC)

If Z28->Z28_STATUS $ "14"
	RestArea(aArea)
	oModel := FwLoadModel("SMCHEQUES")
	oModel:SetOperation(MODEL_OPERATION_UPDATE)
	oModel:Activate()
	oModelZ29  := oModel:GetModel("Z29DETAIL")
	//Posicionar o oModelZ29 no registro correto
	For nY := 1 To oModelZ29:GetQtdLine()
		If oModelZ29:GetValue("Z29_NUM", nY) == SE1->E1_NUM .And. oModelZ29:GetValue("Z29_PARCEL", nY) == SE1->E1_PARCELA ;
			.And. oModelZ29:GetValue("Z29_TIPO", nY) == SE1->E1_TIPO .And. oModelZ29:GetValue("Z29_PESSOA", nY) == SE1->E1_PESSOA ;
			.And. oModelZ29:GetValue("Z29_SERIE", nY) == SE1->E1_SERIE .And. oModelZ29:GetValue("Z29_FILORI", nY) == SE1->E1_FILORIG
			oModelZ29:GoLine(nY)
			EXIT
		EndIf
	Next nY
	If !oModelZ29:IsEmpty() .And. !oModelZ29:IsDeleted()
		cSeq := oModelZ29:GetValue("Z29_SEQ")
		If CanDelZ29(oModel, nY) .And. MsgYesNo("Deseja excluir a movimentação do cheque nessa sequencia: " + cSeq + "?")
			oModelZ29:SetNoDeleteLine(.F.) //Libera a deleção de linha
			For nX := 1 to oModelZ29:GetQTDLine()
				oModelZ29:GoLine(nX)
				If !oModelZ29:IsDeleted() .And. oModelZ29:GetValue("Z29_SEQ") == cSeq
					If !(oModelZ29:GetValue("Z29_RECPAG") $ "RP")
						oModel:LoadValue("Z28MASTER", "Z28_STATUS", oModelZ29:GetValue("Z29_STANT"))
					EndIf
					oModelZ29:DeleteLine()
				EndIf
			Next nX
			oModelZ29:SetNoDeleteLine(.T.) //Bloqueia a deleção de linha
		EndIf
	ElseIf oModelZ29:IsEmpty()
		MsgInfo("Não existe nenhum registro para ser deletado")
	EndIf
	
	If oModel:VldData()
		oModel:CommitData()
		lRet := .T.
	Else
		SMTHROW TYPE "MVCERROR" ERROR GetError(oModel)
		lRet := .F.
	EndIf
Else
	MsgInfo("Não é possível desvincular um título de um cheque já finalizado ou com status alterado")
EndIf

Return lRet

/*/{Protheus.doc} SmE1Viw29
Visualiza o cheque selecionado

@author paulo.barbosa
@since 22/03/2017
@version 1.0
/*/
Function SmE1Viw29()
Local oView      := SmViewDef("Z28", FWLoadModel("SMCHEQUES"))
Local oModel     := oView:GetModel()

DbSelectArea("Z28")
DbSetOrder(1)
DbSeek(xFilial("Z28") + Z29->Z29_DOC)

FWExecView("Visualizar","SmCheques", MODEL_OPERATION_VIEW, , , , , , , , ,oModel)

Return
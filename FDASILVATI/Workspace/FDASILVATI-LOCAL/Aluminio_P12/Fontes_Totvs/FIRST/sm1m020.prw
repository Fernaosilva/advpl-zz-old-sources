#INCLUDE "sm1m020.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "ISAMQry.ch"
#INCLUDE "FWMVCDEF.CH"

/*/             
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1M020  ³ Autor ³ Marcelo                  ³ Data ³ 03-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao de Contas a Pagar                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR     ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Marcelo Custodio³15/12/05³90304 ³Alteracao da rotina BuscaBco para busca de³±±
±±³                 ³        ³      ³banco tambem por agencia e conta          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
**/
Function SM1M020(lManutCall,nCallOpcx, nSubOtion)

Local cPerg := "M1M020"
Local aPerg := {;
{cPerg,"01","Visualiza LP       ?","Visualiza LP       ?","Visualiza LP       ?","mv_ch1","N",1,0,1,"C","","mv_par01","Não","No","No","","","Sim","Sim","Yes","","","","","","","","","","","","","","","","",""},;
{cPerg,"02","LP Default         ?","LP Default         ?","LP Default         ?","mv_ch2","C",3,0,0,"G","Vazio() .Or. (ExistCpo('CVA').And.FValLPAtiv(Mv_Par02,'3'))","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","VA3"},;
{cPerg,"03","LP Default Bx      ?","LP Default Bx      ?","LP Default Bx      ?","mv_ch3","C",3,0,0,"G","Vazio() .Or. (ExistCpo('CVA').And.FValLPAtiv(Mv_Par03,'5'))","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","VA5"},;
{cPerg,"04","Baixar no vencto   ?","Baixar no vencto   ?","Baixar no vencto   ?","mv_ch4","N",1,0,0,"C","","mv_par04","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","",""},;
{cPerg,"05","Altera bco na baixa?","Altera bco na baixa?","Altera bco na baixa?","mv_ch5","N",1,0,0,"C","","mv_par05","Nao","Nao","Nao","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""} }

Local bBlock
Local bCodeF12        
Local lRet := .T.
Local cAux

DEFAULT lManutCall := .F.

PRIVATE aRotina	:= 	menudef()	

PRIVATE cBancoAdt	:= CriaVar("SA6","A6_BANCO")
PRIVATE cAgenciaAdt	:= CriaVar("SA6","A6_AGENCIA")
PRIVATE cNumCon		:= CriaVar("SA6","A6_CONTA")
PRIVATE cChequeAdt	:= CriaVar("SE5","E5_NUMCHEQ")
PRIVATE cHistor		:= CriaVar("SE5","E5_HISTORI")
PRIVATE nopcpro

Private cArq    := "SE2" //Utilizada rotina de compensacao

PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI

//Carrega variaveis com a definicao default dos tipos de titulos financeiro
CarTpTit()

CreateSX1(aPerg)
Pergunte(cPerg,.F.)

bCodeF12 := SetKey( VK_F12 )
SetKey( VK_F12, { || Pergunte(cPerg,.T.) } )

If nCallOpcx<>Nil
	dbSelectArea("SE2")
	If nCallOpcx == 56
		nopcpro := nCallOpcx
		lRet := M020DelChk()
	ElseIf nCallOpcx == 16
		nopcpro := nCallOpcx
		lRet := M020MEst("SE2")
	Else
		cAux := aRotina[ nCallOpcx,2 ]
		If "(" $ cAux
			lRet := &cAux
		Else
			lRet := &cAux.(Alias(), STR0008,nCallOpcx, nSubOtion)
	EndIf
	EndIf
Else
	If !lManutCall
		mBrowse("SE2",STR0008,aRotina,,,,,M020Legenda()) //"Contas a Pagar"
	Else
		AxManut("SE2",STR0008,2)
	EndIf
EndIf

SetKey( VK_F12, bCodeF12 )	

Return lRet

Static Function menudef()
Local aRotina    := {}
Local lAllMenu := FWIsAllMenu()

Aadd(aRotina,{ STR0001	,"AxPesqui"	 , 1})			//01 - "Pesquisar"
Aadd(aRotina,{ STR0002	,"M020Visu"	 , 2})		 	//02 - "Visualizar"
Aadd(aRotina,{ STR0003	,"M020Inclui"	 , 3})		//03 - "Incluir"
Aadd(aRotina,{ STR0004	,"M020Alter"	 , 4})		//04 - "Alterar"
Aadd(aRotina,{ STR0005	,"M020Baixa"	 , 4})		//05 - "Baixar"
Aadd(aRotina,{ STR0217	,"BaixaMult"	 , 4})		//06 - "Baixar Simultâneo"
Aadd(aRotina,{ STR0033   ,"M020Cancel"	 , 5})		//07 - "Canc.Baixas"
Aadd(aRotina,{ STR0006   ,"M020Deleta"	 , 5})		//08 - "Excluir"
Aadd(aRotina,{ STR0050   ,"AxPrint"	 , 7})			//09 - "Imprimir"
Aadd(aRotina,{ STR0051	,"M020CHK"  	 , 8})		//10 - "Cheques"
Aadd(aRotina,{ STR0123   ,"SM1M240"	 , 9})    		//11 - "Bordero"
Aadd(aRotina,{ STR0007	,"M020Legenda" , 0 , 6})	//12 - "Legenda"
Aadd(aRotina,{ STR0148	,"M020Renego"	 , 0 , 9})	//13 - "Renegociar"
Aadd(aRotina,{ STR0161	,"M020Libe"	 , 0 , 10}) 	//14 - "Liberar"
Aadd(aRotina,{ STR0169   ,"M020MCOM"    , 0 , 4})	//15 - "Compensação"
Aadd(aRotina,{ STR0170   ,"M020MEst"    , 0 , 4})	//16 - "Estorno Comp."
Aadd(aRotina,{ STR0215   ,"M020AltObs"  , 0 , 4})	//17 - "Alterar Obs."
Aadd(aRotina,{ STR0216	,"CtPagF12"     , 15})		//18 - "Parâmetros"
Aadd(aRotina,{ STR0236	,"ChqCtrE2"		, 5}) 		//19 - "Controle de Cheques"

If lAllMenu .Or. GetMv("MV_MULTRAT") == "S" //Manipulação múltipla de rateios
	aAdd(aRotina, { STR0218   ,"SmTitRateio"  , 0 , 3})
EndIf

return aRotina	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020Tudok³ Autor ³ Marcelo Pimentel       ³ Data ³ 09-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se os campos obrigatorios na Enchoice.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020TudOk()
Local lRet	     := .T.
Local lCNAB      := (M->E2_CNAB == "1")
Local nMaxTEd    := GetMv("MV_VLMTED")
Local aAreaSM2   := SM2->( GetArea() )
Local cRatObr   := Upper(GetMV("MV_RATOBR"))
Local lRatObr   := Substr(cRatObr,AT("CONPAG=",cRatObr)+7,1) == "1"

If lRet .And. M->E2_VALOR < nMaxTed .And. AllTrim(M->E2_FORMA) == "02"
	lRet := .F.
	Help(2,"M020TudOk",STR0203,STR0204 + AllTrim(Str(nMaxTed))) //"Forma de pagamento.###""Transferencias bancarias do tipo TED, obrigatoriamente, precisam ser maiores que R$3000"
EndIf

If lRet
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO" 
		If !Empty(M->E2_BANCO+M->E2_AGENCIA+M->E2_CONTA)
			Do Case
				Case Empty(M->E2_BANCO)
					Help(2,"M020TudOk",STR0010,STR0011) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se o codigo do banco foi informado corretamente."
					lRet := .F.
				Case Empty(M->E2_AGENCIA)
					Help(2,"M020TudOk",STR0010,STR0012) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a agencia do banco foi informada corretamente."
					lRet := .F.
				Case Empty(M->E2_CONTA)
					Help(2,"M020TudOk",STR0010,STR0013) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a conta do banco foi informada corretamente."
					lRet := .F.
			EndCase
		EndIf
		
		If lRet .And. lCNAB
			Do Case
			Case Empty(M->E2_FORMA)
					Help(2,"M020TudOk",STR0010,STR0125) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a forma de pagamento foi informada corretamente."
					lRet := .F.
				Case Empty(M->E2_FINALD)
					Help(2,"M020TudOk",STR0010,STR0126) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a finalidade do pagamento foi informada corretamente."
					lRet := .F.
			EndCase
		EndIf                 
	ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		lCNAB := (M->E2_CNAB == "1")
	
		If Altera == Nil
			Altera := .F.
		EndIf
	
		If Altera
			//If ( AllTrim(M->E2_NUMBOR) != "" )   
			If lRet .And. ( !Empty(AllTrim(SE2->E2_NUMBOR)) .And. (AllTrim(SE2->E2_OCORREN) $ "00/03/BD/BE" .or. Empty(SE2->E2_OCORREN) ) .Or. !Empty(AllTrim(SE2->E2_STATUS)) )
			 	Help(2,"M020TudOk",STR0124,"") //"Nao e possivel alterar esse registro, pois o mesmo encontra-se com: Bordero gerado, Bodero enviado ao banco, Bordero pendente ou Bordero encerrado"
		   	lRet	:= .F.
		   EndIf
		   If M->E2_VENCTO < M->E2_EMISSAO .Or. M->E2_VENCREA < M->E2_VENCTO
		   	Help(2,"M010TudOk",STR0139,"") //"A data de vencimento e vencimento real  não pode ser menor que a data de emissão."
		   	lRet	:= .F.
		   EndIf   
		EndIf
		
		If lRet .And. If(!lCNAB,!Empty(M->E2_BANCO+M->E2_AGENCIA+M->E2_CONTA),.T.)
			Do Case
				Case Empty(M->E2_BANCO)
					Help(2,"M020TudOk",STR0010,STR0011) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se o codigo do banco foi informado corretamente."
					lRet := .F.
				Case Empty(M->E2_AGENCIA)
					Help(2,"M020TudOk",STR0010,STR0012) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a agencia do banco foi informada corretamente."
					lRet := .F.
				Case Empty(M->E2_CONTA)
					Help(2,"M020TudOk",STR0010,STR0013) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a conta do banco foi informada corretamente."
					lRet := .F.
			EndCase
		EndIf
	
		
		If lRet .And. lCNAB
			Do Case
				Case Empty(M->E2_FORMA)
					Help(2,"M020TudOk",STR0010,STR0125) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a forma de pagamento foi informada corretamente."
					lRet := .F.
				Case Empty(M->E2_FINALD)
					Help(2,"M020TudOk",STR0010,STR0126) //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique se a finalidade do pagamento foi informada corretamente."
					lRet := .F.
			EndCase
		EndIf                 
	
		if lRet .And. M->E2_FORMA == "03018" .And. M->E2_VALOR < 5000
				Help(2,"M020TudOk",STR0127,STR0128) //"Preenchimento do valor incorreto."###"Para esta forma de pagamento o valor do titulo deve ser acima de R$ 5000,00."
				lRet := .F.
		endif
		
		if lRet .And. M->E2_FORMA == "03700" .And. M->E2_VALOR >= 5000
				Help(2,"M020TudOk",STR0127,STR0132) //"Preenchimento do valor incorreto."###"Para esta forma de pagamento o valor do titulo deve ser ate R$ 4999,99."
				lRet := .F.
		endif
		          
		if lRet .And. (M->E2_FORMA == "03700" .or. M->E2_FORMA == "03018") .And. (M->E2_BANCO)==(M->E2_BCOFAVO)
				Help(2,"M020TudOk",STR0134,STR0133) //"Preenchimento incorreto."###"Nao e possivel efetuar DOC ou TED para contas do mesmo banco."
				lRet := .F.
		endif
		
		if lRet .And. Alltrim(M->E2_FORMA) == "31"  .And. (M->E2_BANCO)==(M->E2_BCOFAVO)
				Help(2,"M020TudOk",STR0134,STR0135) //"Preenchimento incorreto."###"Nao e possivel efetuar Liquidacao Titulos Outros Bancos para contas de mesmo banco."
				lRet := .F.
		endif
		
		if lRet .And. (M->E2_FORMA == "01000" .or. Alltrim(M->E2_FORMA) == "05" .or. Alltrim(M->E2_FORMA) == "10") .And. (M->E2_BANCO)!=(M->E2_BCOFAVO)
				Help(2,"M020TudOk",STR0134,STR0136) //"Preenchimento incorreto."###"Nao e possivel efetuar Credito Conta Corrente/Poupanca ou Ordem de Pagamento para contas de diferentes bancos."
				lRet := .F.
		endif
		
		if lRet .And. Alltrim(M->E2_FORMA) == "30" .And. (M->E2_BANCO)!=(M->E2_BCOFAVO)
				Help(2,"M020TudOk",STR0134,STR0137) //"Preenchimento incorreto."###"Nao e possivel efetuar Liquidacao Titulos Banco Santander para contas de diferentes bancos."
				lRet := .F.
		endif	
	EndIf
EndIf

If lRet .And. M->E2_MOEDA <> "1"
	DbSelectArea("SM2")
	DbGoTop()
	If Eof()
		Help(2,"M020TudOk",STR0205,STR0206) //"Não existe moeda cadastrada"###"Executar o cadastro de moedas"
		lRet := .F.
	Else
		If xMoeda(M->E2_VALOR,Val(M->E2_MOEDA),1,dDataBase()) == 0
			Help(2,"M010TudOk",STR0207,STR0208) //"Moeda cadastrada com valor ZERO"###"Atualizar o cadastro de moedas"
			lRet := .F.
		EndIf
	EndIf
EndIf

If lRet .And. (lRatObr .and. VALTYPE(aColsSDE) != 'U' .and. Len(aColsSDE) ==  0)
	SmHelp(2, "RATEIO", STR0219, STR0220) //Título não possui rateio. ##É necessário informar o rateio, ou alterar o parâmetro MV_RATOBR.
	lRet := .F.
EndIf

If !IsInCallStack("SM1M140") .And. M->E2_VALOR != SE2->E2_VALOR //se houve alteração no valor
	lAtuRat := .T.
EndIf

RestArea( aAreaSM2 )

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020Baixa³ Autor ³ Marcelo Pimentel       ³ Data ³ 09-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a baixa do titulo a pagar.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020Baixa(cAlias,nReg,nOpc, lChk, cCodBco, cConta, cAgencia, cCodLP, lInterface, cLog, nVlMult, dDataPag, lBxCheque, nBcoPar)

Local oDlg
Local cCateg	:= SE2->E2_CODCAT
Local cDesc		:= SE2->E2_DESCRI
Local cVencto	:= DTOC(SE2->E2_VENCTO)
Local cVencrea	:= DTOC(SE2->E2_VENCREA)
Local nValor	:= SE2->E2_SALDO 
Local nIrrf		:= FVerIrrf(SE2->E2_FILIAL+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_PESSOA+"P"+SE2->E2_SERIE,SE2->E2_VALIRRF)
Local nValPag	:= SE2->E2_SALDO
Local nMoeda    := Max(Val(SE2->E2_MOEDA),1)
Local nDecs1    := 2
Local nDecsBco  := 2
Local cHist		:= Iif(SE2->E2_TIPO == "B", "BAIXA DE PAGAMENTO DE ANTECIPADO ", SE2->E2_DESCRI + space(120-len(SE2->E2_DESCRI)))
Local nDesc		:= 0
Local nJuros	:= 0
Local nValMov	:= 0
Local lOk		:= .F.
Local cCheque	:= "       "
Local cAg		:= " "
Local nRecSA6
Local cMoedaBco := "1"
Local lContinua := .T.
Local cIRRFpago := SE2->E2_IRPAGO

LOCAL cArquivo
LOCAL nTotal	:= 0
LOCAL nHdlPrv	:= 0		

Local nSldAbat	  := 0  //Valor de abatimento
Local aAreaSM2   := SM2->( GetArea() )
Local oDados     := SmRestContent()
Local lRestCall := !Empty(oDados)
Local aBankId
Local lRet		 := .T.

PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}
PRIVATE cLote    := IIF(GetRemoteType() != -1 , Posicione("SX5",1,"09FIN","X5_DESCRI"), "")

Default cCodBco	:= ""
Default cConta	:= ""
Default cAgencia:= ""
Default cCodLP  := Mv_Par03
Default lInterface := .T.
Default cLog    := ""
Default nVlMult := 0
DEFAULT dDataPag	:= SE2->E2_VENCREA
DEFAULT nBcoPar	:= 0

If !EMPTY(nVlMult)
	nValPag := nVlMult
EndIf 

If EMPTY(dDataPag)
	If MV_PAR04 == 1 //Baixar no vencto = SIM
		dDataPag := SE2->E2_VENCREA
	Else
		dDataPag := dDataBase()
	EndIf
EndIf

/*Valida titulo de abatimento
If VALABATI(SE2->E2_TIPO)
	Return .F.
EndIf*/

If lRestCall
	// Obtem os dados para pagto. a partir do corpo do REST
	lInterface := .F.
	aBankId := SmParentKey(oDados[#"bankId"], 'bank')
	If Len(aBankId) > 0 
		cCodBco	 := Pad(aBankId[1], Len(SA6->A6_BANCO))
	Endif	
	If Len(aBankId) > 2
		cAgencia := Pad(aBankId[2], Len(SA6->A6_AGENCIA))
	Endif
	If Len(aBankId) >= 3	
		cConta	 := Pad(aBankId[3], Len(SA6->A6_CONTA))
	EndIf	
	nValPag  := Val(cValToChar(NVL(oDados[#"paymentValue"], oDados[#"valuePayment"])))
	nDesc 	 := Val(cValToChar(oDados[#"discount"]))
	nJuros 	 := Val(cValToChar(oDados[#"interest"]))
	dDataPag := STOD(NVL(oDados[#"paymentDate"], oDados[#"payday"]))
	cCheque  := Pad(cValToChar(oDados[#"checkNumber"]), Len(SE5->E5_NUMCHEQ))
	cHist    := cValToChar(oDados[#"note"])
	If !Empty(cCheque)
		Return M020Chk(,,, 4)
	ElseIf !M020BaiTdOk(cCodBco,cAgencia,cConta,nValor,nValPag,nDesc,nJuros,dDataPag,nIrrf,cIRRFpago)
		Return .F.
	Endif
Endif

If SE2->E2_TIPO == "P"
	cHist:= "BAIXA DE DEBITO DE DEVOLUÇÃO AO FORNECEDOR"
EndIf

If SE2->E2_STATUS == "5"
	CondHelp(lInterface .Or. lRestCall .Or. lBxCheque, 2,"M020TudOk",STR0162,STR0163,@cLog) //"Nao e possivel alterar esse registro, Contas a Pagar Bloqueado."###"Verifique o Título Selecionado."
	Return .F.
ElseIf SE2->E2_TOTPARC > 1
	CondHelp(lInterface .Or. lRestCall .Or. lBxCheque, 2,"M020TudOk", STR0223, STR0224,@cLog)
	Return .F.
EndIf

If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	
	If nBcoPar > 0
		MV_PAR05 := nBcoPar 
	Endif 
		
	If MV_PAR05 == 1 //Altera banco na baixa = SIM
		cCodBco	:= IIF(!Empty(cCodBco) .And. Empty(SE2->E2_BANCO), cCodBco, SE2->E2_BANCO)
		cConta	:= IIF(!Empty(cConta) .And. Empty(SE2->E2_CONTA), cConta, SE2->E2_CONTA)
		cAgencia := IIF(!Empty(cAgencia) .And. Empty(SE2->E2_AGENCIA), cAgencia, SE2->E2_AGENCIA)
	Else
		cCodBco	:= IIF(Empty(cCodBco), SE2->E2_BANCO, cCodBco)
		cConta		:= IIF(Empty(cConta), SE2->E2_CONTA, cConta)
		cAgencia 	:= IIF(Empty(cAgencia), SE2->E2_AGENCIA, cAgencia)
	EndIf
	
	If SE2->E2_TIPO == "B"
		cChave := SE2->(E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+"P"+E2_SERIE)
		dbSelectArea("SE5")
		dbSetOrder(3)
		MsSeek(xFilial("SE5")+cChave)
		cCodBco := SE5->E5_BANCO
		cConta := SE5->E5_CONTA
		cAgencia := SE5->E5_AGENCIA
	EndIf
	If (SE2->E2_SALDO==0) .Or. (SE2->E2_STATUS=="2") .Or. (SE2->E2_STATUS=="3") .Or. (SE2->E2_STATUS=="4")
		CondHelp(lInterface .Or. lRestCall .Or. lBxCheque, 2,"M020BX",STR0014,"",@cLog) //"Esta despesa ja foi encerrada, ou possui baixa parcial, ou Cheque gerado ou foi baixado por renegociação. Verifique a operação."
		Return .F.
	EndIf
ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
	cCodBco	 := Iif( !Empty(SE2->E2_BANCO), SE2->E2_BANCO , Padr(GetMv( "MV_BANCO" ),3) )
	cAgencia := Iif( !Empty(SE2->E2_AGENCIA), SE2->E2_AGENCIA , Criavar( "SA6" , "A6_AGENCIA" ) )
	cConta	 := Iif( !Empty(SE2->E2_CONTA), SE2->E2_CONTA , Criavar( "SA6" , "A6_CONTA" ) ) 

	If SE2->E2_SALDO=0
		CondHelp(lInterface .Or. lRestCall .Or. lBxCheque, 2,"M020BX",STR0014,"",@cLog) //"Esta despesa ja foi encerrada ou possui baixa parcial. Verifique a operação."
		Return .F.
	EndIf
	
	//verificando se o usuário clicou no botao de baixa - nesse momento, verificamos se existe bordero
	If !Empty(AllTrim(SE2->E2_NUMBOR))
		CondHelp(lInterface .Or. lRestCall .or. lBxCheque, 2,"M020TudOk",STR0138,"",@cLog) //"Nao e possivel baixar esse registro, pois ele encontra-se com: Bordero gerado, Bodero enviado ao banco, Bordero pendente, Bordero rejeitado ou Bordero encerrado"
	    Return .F.
	EndIf
EndIf

If cPaisLoc != "BRA"
	SM2->(DbSetOrder(1))
	//Verifica se existe um registro no SM2 com as taxas da moeda do dia
	//Se o parametro MV_MOEDA2 nao estiver preenchido nao estah usando outras moedas
	If !SM2->(SMSeek(xFilial("SM2")+DTOS(dDataPag))) .And. !Empty(GetMv("MV_MOEDA2"))
		CondHelp(lInterface .Or. lRestCall .Or. lBxCheque, 2,"TAXAMD",STR0040+DTOC(dDataPag),STR0041,@cLog) //"As taxas das moedas nao estao cadastradas para o dia "###"Acesse o cadastro de moedas e indique a taxa."
		Return .F.
	EndIf
EndIf

If SE2->E2_MOEDA > "1"
	DbSelectArea("SM2")
	DbGoTop()
	If Eof()
		CondHelp(lInterface .Or. lRestCall .Or. lBxCheque, 2,"M020TudOk",STR0205,STR0206,@cLog) //"Não existe moeda cadastrada"###"Executar o cadastro de moedas"
		Return .F.
	Else
		If xMoeda(SE2->E2_VALOR,Val(SE2->E2_MOEDA),1,dDataBase()) == 0
			CondHelp(lInterface .Or. lRestCall .Or. lBxCheque, 2,"M010TudOk",STR0207,STR0208,@cLog) //"Moeda cadastrada com valor ZERO"###"Atualizar o cadastro de moedas"
			Return .F.
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Na baixa, se a data de vencimento for maior que a data atual, baixar na data atual ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dDataPag > dDataBase() .Or. MV_PAR04 <> 1
	dDataPag := dDataBase()
EndIf

//Busca valor do titulo de abatimento de tiver
nSldAbat	:= SumAbatFin(SE2->E2_NUM,SE2->E2_PARCELA,Val(SE2->E2_MOEDA),"S",,"SE2","->E2")

//Atualiza valor de pagamento
nValPag	:= nValpag - nSldAbat

//Atualiza valor do movimento
AtuValMov(nValPag,nDesc,nIrrf,nJuros,@nValMov)

If lInterface
	DEFINE MSDIALOG oDlg FROM 110,111 TO 510,580 TITLE STR0015 PIXEL //'Confirmaçáo de Credito'
	
		@  11 , 1 TO 200,235 LABEL '' OF oDlg PIXEL
		
		@  18 ,  7 SAY STR0016 Of oDlg PIXEL SIZE 54 ,9 //'Categoria'
		@  17 , 40 MSGET cCateg Picture "@!" When .F. OF oDlg HASBUTTON PIXEL SIZE 60 ,9 
	
		@  17 ,110 SAY STR0017 Of oDlg PIXEL SIZE 37 ,9 //'Banco'
		@  17 ,128 MSGET oCODBCO VAR cCODBCO Valid ExistCpo("SA6",cCodBco) .And. BuscaBco(cCodBco,@cAg,@cAgencia,@cConta) OF oDlg PIXEL SIZE 10 ,9
	    FstLookUp("SA6", cCODBCO, oCODBCO)
	
	//   @ 25 ,180 MSGET cAg Valid ExistCpo("SA6",cCodBco+cag) OF oDlg PIXEL SIZE 46 ,9
	                                                              
		@  17 ,164 MSGET cAgencia Valid ExistCpo("SA6",cCodBco+cAgencia) OF oDlg HASBUTTON PIXEL SIZE 10 ,9 
	
		@  17 ,199 MSGET cConta Valid ExistCpo("SA6",cCodBco+cAgencia+cConta) OF oDlg HASBUTTON PIXEL SIZE 35,9 
	
		@  37 ,  7 SAY STR0018 Of oDlg PIXEL SIZE 30 ,9 //'Descricao'
		@  37 , 40 MSGET cDesc When .F. OF oDlg HASBUTTON PIXEL SIZE 144,9
		@  37 ,190 SAY STR0037 + GetMV("MV_MOEDA"+Str(nMoeda,1)) Of oDlg PIXEL // "Moeda: "
	
		@  57 ,  7 SAY STR0019 Of oDlg PIXEL SIZE 39 ,9 //'Vencto.'
		@  56 , 40 MSGET cVencto When .F.  OF oDlg HASBUTTON PIXEL SIZE 57 ,9 
	
		@  57 ,110 SAY STR0020 Of oDlg PIXEL SIZE 48 ,9 //'Vencto. Real'
		@  56 ,150 MSGET cVencRea When .F. OF oDlg HASBUTTON PIXEL SIZE 73 ,9   
	
		@  77 ,  7 SAY STR0021 Of oDlg PIXEL SIZE 32 ,9 //'Valor'
		@  77 , 40 MSGET nValor Picture "@E 999,999,999,999.99" When .F. OF oDlg HASBUTTON PIXEL SIZE 70,9
	
		@  77 ,114 SAY STR0022 Of oDlg PIXEL SIZE 44 ,9 //'Valor Pago'
		@  77 ,150 MSGET nValPag Picture "@E 999,999,999,999.99" Valid Positivo(nValPag) .And. Iif((nValPag+nSldAbat)>nValor,Eval({||Help(2,"VALTIT",STR0171,STR0172),.F.}),.T.) .And. AtuValMov(nValPag,nDesc,nIrrf,nJuros,@nValMov) OF oDlg HASBUTTON PIXEL SIZE 73,9 //"Valor de baixa do título não pode ser maior que o valor do título menos o abatimento."###"Informe um valor menor/igual ao saldo."
	
		@ 106 ,  7 SAY STR0023 Of oDlg PIXEL SIZE 40,9 //"Desconto"
		@ 102 , 40 MSGET nDesc Picture "@E 999,999,999,999.99" Valid If( Positivo(nDesc) .And. nDesc <= nValPag .And. AtuValMov(nValPag,nDesc,nIrrf,nJuros,@nValMov) , .T., Eval({ || HELP(2,"DESCONTO",STR0145,STR0146), .F. }) ) OF oDlg HASBUTTON PIXEL SIZE 70,9
	                                                                                       
		@ 103,114 SAY STR0024 Of oDlg PIXEL SIZE 40,9 //"Juros/Multa"
		@ 102,150 MSGET nJuros Picture "@E 999,999,999,999.99" Valid Positivo(nJuros) .And. AtuValMov(nValPag,nDesc,nIrrf,nJuros,@nValMov) OF oDlg HASBUTTON PIXEL SIZE 73,9
	
		@ 126 ,9 SAY STR0143 Of oDlg PIXEL SIZE 40,9 //"Abatimento"                                                                                                                                                          
	   @ 125 ,40 MSGET nIrrf Picture "@E 999,999,999,999.99" Valid Positivo(nJuros) .And. AtuValMov(nValPag,nDesc,nIrrf,nJuros,@nValMov) When .F. OF oDlg HASBUTTON PIXEL SIZE 73,9                                                       
		
		@ 126,114 SAY STR0025 Of oDlg PIXEL SIZE 44,9 //'Data Pgto.'
		@ 125,150 MSGET dDataPag Picture "@D" Valid If( dDataPag > CTOD("01/01/80") .and. dDataPag <= dDataBase() , .T., Eval( { || HELP(2,"DATPAG",STR0048+DTOC(dDataPag),STR0047), .F. } ) ) Of oDlg PIXEL HASBUTTON SIZE 50,9
	                                                                           
		@ 145,9 SAy STR0026 Of oDlg PIXEL SIZE 48,9 //"Cheque No."
		@ 144,40 MSGET cCheque Of oDlg HASBUTTON PIXEL SIZE 73,9
		
		@ 145 ,114 SAY STR0197 Of oDlg PIXEL SIZE 48,9 //"Cod Lanc Pad" //"Cod Lanc Pad"
		@ 144 ,152 MSGET oCodLP VAR cCodLP Of oDlg Valid Vazio(cCodLP) .Or. (ExistCpo("CVA",cCodLP) .And. FValLPAtiv(cCodLP,"5")) PIXEL SIZE 47,9  
	    FstLookUp("VA5", cCodLP, oCodLP)
		
		@ 162,  7 SAY STR0027 Of oDlg PIXEL SIZE 48,9 //"Histórico"
		@ 161, 40 MSGET cHist Of oDlg HASBUTTON PIXEL SIZE 182,9
	
		@ 184 ,9   SAY STR0049 Of oDlg PIXEL SIZE 32 ,9 //"Abatimento"
		@ 183 ,41  MSGET nSldAbat Picture "@E 999,999,999,999.99" When .F. OF oDlg HASBUTTON PIXEL SIZE 55,9
		
		@ 184,100 SAY STR0028 Of oDlg PIXEL SIZE 50,9 //"Valor do Movimento"
		@ 183,152 MSGET nValMov Picture "@E 999,999,999,999.99" When .F. Of oDlg HASBUTTON PIXEL SIZE 73,9
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||lOk:=.T.,Iif(M020BaiTdOk(cCodBco,cAgencia,cConta,nValor,nValPag,nDesc,nJuros,dDataPag,nIrrf,cIRRFpago),oDlg:End(),lOk := .F.)},{||oDlg:End()}) CENTERED
Else
	lOk := .T.
EndIf

If lOk
	Begin Transaction
		M020GrvBX(dDataPag, nValPag, nValMov, nDesc, nJuros, cCodBco, cAgencia, cConta, cHist, cCheque, nMoeda, cCodLP, nSldAbat, , lBxCheque)
	End Transaction
EndIf

RestArea( aAreaSM2 )

If lRestCall
	IF oDados[#"singleWriteOff"] == nil .OR. oDados[#"singleWriteOff"] == "true"
	smrestresponse('{"result" : "Título baixado com sucesso !"}', .T.) 
	Else
   		smrestresponse('"msg" : "Título baixado com sucesso !"', .T.)
   	EndIf
Endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020Legenda³ Autor ³ Edson / Marcelo      ³ Data ³08.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M020Legenda(cAlias, nReg, nOpc, nTipo)
Local aLegenda := {}
Local uRetorno := .T.
Local nX
Local aRes

If cAlias == "SE1"
	aLegenda := {	{"BR_VERDE",	STR0029 }; //01-"Titulo em aberto"
				,	{"BR_VERMELHO",	STR0031 }; //02-"Titulo Baixado"
				,	{"BR_AMARELO",	STR0030 }; //03-"Baixado parcialmente"
				,	{"BR_LARANJA",	STR0147 }; //04-"Titulo Renegociado"
				,	{"BR_MARROM",	STR0155	}; //05-"Titulo Baixado por Renegociação"
				,	{"BR_BRANCO",	STR0173 }; //06-"Adiantamento com saldo"
				,	{"BR_PINK",		STR0164	}; //07-"Título Bloqueado"
				,	{"BR_PRETO_0",	STR0226 }; //08-"Titulo de cabeçalho"
				,	{"BR_PRETO_1",	STR0225 }; //09-"Titulo de cabeçalho baixado parcialmente"
				,	{"BR_PRETO_2",	STR0227 }; //10-"Titulo de cabeçalho baixado"
				,	{"BR_VIOLETA",	STR0234 }; //11-"Baixa por cheque sem compensação"
	}
Else
	aLegenda := {	{"BR_VERDE",	STR0029 }; //01-"Titulo em aberto"
				,	{"BR_VERMELHO",	STR0031 }; //02-"Titulo Baixado"
				,	{"BR_AMARELO",	STR0030 }; //03-"Baixado parcialmente"
				,	{"BR_LARANJA",	STR0147 }; //04-"Titulo Renegociado"
				,	{"BR_MARROM",	STR0155	}; //05-"Titulo Baixado por Renegociação"
				,	{"BR_BRANCO",	STR0173 }; //06-"Adiantamento com saldo"
				,	{"BR_PINK",		STR0164	}; //07-"Título Bloqueado"
				,	{"BR_PRETO_0",	STR0226 }; //08-"Titulo de cabeçalho"
				,	{"BR_PRETO_1",	STR0225 }; //09-"Titulo de cabeçalho baixado parcialmente"
				,	{"BR_PRETO_2",	STR0227 }; //10-"Titulo de cabeçalho baixado"
				,	{"BR_AZUL",		STR0052 }; //11-"Titulo c/ Cheque em Trânsito"
				,	{"BR_PRETO",	STR0053 }; //12-"Titulo c/ Cheque Não Liberado"
				,	{"BR_VIOLETA",	STR0234 }; //13-"Baixa por cheque sem compensação"
	}
EndIf

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	If cAlias == "SE1"
		Aadd(uRetorno, { {|| SE1->(E1_SALDO == E1_VALOR .And. E1_TIPO <> MVRECANT .And. E1_SERIE <> "REN" .And. E1_STATUS <> "B")}, aLegenda[1][1], aLegenda[1][2] } )
		Aadd(uRetorno, { {|| SE1->(E1_SALDO == 0 .And. !(E1_STATUS $ "46") .And. E1_TOTPARC <= 1 .And. E1_SALCHEQ == 0)}, aLegenda[2][1], aLegenda[2][2] } )
		Aadd(uRetorno, { {|| SE1->(E1_SALDO # E1_VALOR .And. E1_TIPO <> MVRECANT .And. E1_SALDO > 0 .And. E1_STATUS <> "B")}, aLegenda[3][1], aLegenda[3][2] } )
		Aadd(uRetorno, { {|| SE1->(E1_SERIE == "REN" .And. E1_SALDO <> 0)}, aLegenda[4][1], aLegenda[4][2] } )
		Aadd(uRetorno, { {|| SE1->(E1_SALDO == 0 .And. E1_STATUS == "4")}, aLegenda[5][1], aLegenda[5][2] } )
		Aadd(uRetorno, { {|| SE1->(E1_TIPO == MVRECANT .And. ROUND(E1_SALDO,2) > 0)}, aLegenda[6][1], aLegenda[6][2] } )
		Aadd(uRetorno, { {|| SE1->E1_STATUS == "B" .And. SE1->E1_SALDO <> 0}, aLegenda[7][1], aLegenda[7][2] } )
		Aadd(uRetorno, { {|| SE1->(E1_TOTPARC > 1 .And. E1_SUBTIT == 0)}, aLegenda[8][1], aLegenda[8][2] } )
		Aadd(uRetorno, { {|| SE1->(E1_TOTPARC > 1 .And. E1_SUBTIT == 2)}, aLegenda[9][1], aLegenda[9][2] } )
		Aadd(uRetorno, { {|| SE1->(E1_TOTPARC > 1 .And. E1_SUBTIT == 3)}, aLegenda[10][1], aLegenda[10][2] } )
		Aadd(uRetorno, { {|| SE1->(E1_SALDO == 0 .And. !(E1_STATUS $ "46") .And. E1_TOTPARC <= 1 .And. E1_SALCHEQ != 0)}, aLegenda[11][1], aLegenda[11][2] } )
	Else
		Aadd(uRetorno, { {|| SE2->(E2_SALDO == E2_VALOR .And. Empty(E2_STATUS) .And. E2_TIPO <> MVPAGANT .And. E2_SERIE <> "REN")}, aLegenda[1][1], aLegenda[1][2] } )
		Aadd(uRetorno, { {|| SE2->(E2_SALDO == 0 .And. !(E2_STATUS $ "46") .And. E2_TOTPARC <= 1 .And. E2_SALCHEQ == 0)}, aLegenda[2][1], aLegenda[2][2] } )
		Aadd(uRetorno, { {|| SE2->(E2_SALDO # E2_VALOR  .And. E2_TIPO <> MVPAGANT.And. E2_SALDO > 0)}, aLegenda[3][1], aLegenda[3][2] } )
		Aadd(uRetorno, { {|| SE2->(E2_SERIE == "REN" .And. E2_SALDO # 0)}, aLegenda[4][1], aLegenda[4][2] } )
		Aadd(uRetorno, { {|| SE2->(E2_SALDO = 0  .And. E2_STATUS == "4")}, aLegenda[5][1], aLegenda[5][2] } )
		Aadd(uRetorno, { {|| SE2->(E2_TIPO == MVPAGANT .and. ROUND(E2_SALDO,2) > 0)}, aLegenda[6][1], aLegenda[6][2] } )
		Aadd(uRetorno, { {|| SE2->(E2_STATUS == "5") }, aLegenda[7][1], aLegenda[7][2] } )
		Aadd(uRetorno, { {|| SE2->(E2_TOTPARC > 1 .And. E2_SUBTIT == 0)}, aLegenda[8][1], aLegenda[8][2] } )
		Aadd(uRetorno, { {|| SE2->(E2_TOTPARC > 1 .And. E2_SUBTIT == 2)}, aLegenda[9][1], aLegenda[9][2] } )
		Aadd(uRetorno, { {|| SE2->(E2_TOTPARC > 1 .And. E2_SUBTIT == 3)}, aLegenda[10][1], aLegenda[10][2] } )
		Aadd(uRetorno, { {|| SE2->(E2_STATUS == "2") }, aLegenda[11][1], aLegenda[11][2] } )
		Aadd(uRetorno, { {|| SE2->(E2_STATUS == "3") }, aLegenda[12][1], aLegenda[12][2] } )
		Aadd(uRetorno, { {|| SE2->(E2_SALDO == 0 .And. !(E2_STATUS $ "46") .And. E2_TOTPARC <= 1 .And. E2_SALCHEQ != 0)}, aLegenda[13][1], aLegenda[13][2] } )
	Endif
Else
	If cAlias == "SE1"
		BrwLegenda(STR0032, STR0007 , aLegenda) //"Contas a Receber"###"Legenda"
	Else
		BrwLegenda(STR0008, STR0007 , aLegenda) //"Contas a Pagar"###"Legenda"
	EndIf
Endif

If !Empty(nTipo)
	If nTipo == 3
		uRetorno := aLegenda
	Else
		PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI
		//Carrega variaveis com a definicao default dos tipos de titulos financeiro
		CarTpTit()
		
		uRetorno := SmSubTitle(uRetorno, aLegenda, nTipo)
	EndIf
Endif

Return uRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} SmTitSubtitle
Retorna o status do titulo

@author janaina.jesus
@since 22/09/2016
/*/
//-------------------------------------------------------------------
Function SmTitSubtitle(cAlias, cValor)
Local cPrf := FPrefix(cAlias) + "_"
Local cCompenc := IIF(cAlias == "SE1", "A", "B")
Local cRet := ""

If PCount() == 1
	cRet := "CASE WHEN "+cPrf+"SALDO = "+cPrf+"VALOR and "+cPrf+"TIPO <> '"+cCompenc+"' and "+cPrf+"SERIE <> 'REN' and "+cPrf+"STATUS <> 'B' THEN 1 "
	cRet += "WHEN "+cPrf+"SALDO = 0 and NOT "+cPrf+"STATUS IN ('4','6') and "+cPrf+"TOTPARC <= 1 THEN 2 "
	cRet += "WHEN "+cPrf+"SALDO != "+cPrf+"VALOR and "+cPrf+"TIPO <> '"+cCompenc+"' and "+cPrf+"SALDO > 0 and "+cPrf+"STATUS <> 'B' THEN 3 "
	cRet += "WHEN "+cPrf+"SERIE = 'REN' and "+cPrf+"SALDO <> 0 THEN 4 "
	cRet += "WHEN "+cPrf+"SALDO = 0 and "+cPrf+"STATUS = '4' THEN 5 "
	cRet += "WHEN "+cPrf+"TIPO = '"+cCompenc+"' and "+cPrf+"SALDO > 0 THEN 6 "
	cRet += "WHEN "+cPrf+"STATUS = 'B' And "+cPrf+"SALDO <> 0 THEN 7 "
	cRet += "WHEN "+cPrf+"TOTPARC > 1 And "+cPrf+"SUBTIT = 0 THEN 8 "
	cRet += "WHEN "+cPrf+"TOTPARC > 1 And "+cPrf+"SUBTIT = 2 THEN 9 "
	cRet += "WHEN "+cPrf+"TOTPARC > 1 And "+cPrf+"SUBTIT = 3 THEN 10 "
	If cAlias == "SE2"
		cRet += "WHEN "+cPrf+"STATUS = '2' THEN 11 "
		cRet += "WHEN "+cPrf+"STATUS = '3' THEN 12 "
	Endif
	cRet += "END"
ElseIf cValor == "1"
	cRet := cPrf+"SALDO = "+cPrf+"VALOR and "+cPrf+"TIPO <> '"+cCompenc+"' and "+cPrf+"SERIE <> 'REN' and "+cPrf+"STATUS <> 'B'"
ElseIf cValor == "2"
	cRet += cPrf+"SALDO = 0 and NOT "+cPrf+"STATUS IN ('4','6') and "+cPrf+"TOTPARC <= 1"
ElseIf cValor == "3"
	cRet += cPrf+"SALDO != "+cPrf+"VALOR and "+cPrf+"TIPO <> '"+cCompenc+"' and "+cPrf+"SALDO > 0 and "+cPrf+"STATUS <> 'B'"
ElseIf cValor == "4"
	cRet += cPrf+"SERIE = 'REN' and "+cPrf+"SALDO <> 0"
ElseIf cValor == "5"
	cRet += cPrf+"SALDO = 0 and "+cPrf+"STATUS = '4'"
ElseIf cValor == "6"
	cRet += cPrf+"TIPO = '"+cCompenc+"' and "+cPrf+"SALDO > 0"
ElseIf cValor == "7"
	cRet += cPrf+"STATUS = 'B' And "+cPrf+"SALDO <> 0"
ElseIf cValor == "8"
	cRet += cPrf+"TOTPARC > 1 And "+cPrf+"SUBTIT = 0"
ElseIf cValor == "9"
	cRet += cPrf+"TOTPARC > 1 And "+cPrf+"SUBTIT = 2"
ElseIf cValor == "10"
	cRet += cPrf+"TOTPARC > 1 And "+cPrf+"SUBTIT = 3"
ElseIf cAlias != "SE2"
	If SmIsTermFilter()
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido de querystring"
	EndIf
ElseIf cValor == "11"
	cRet += cPrf+"STATUS = '2'"
ElseIf cValor == "12"
	cRet += cPrf+"STATUS = '3'"
ElseIf SmIsTermFilter()
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido de querystring"
Endif

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020Alter³ Autor ³ Wanderley Goncalves    ³ Data ³ 28-02-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a baixa do titulo a receber.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020Alter(cAlias,nReg,nOpc)
Local lRet := .T.
Local aButtons := {}
Local nOpcA 	:= 0
Local cChave   := ""
Local lAltera  := .T.
Local lVisual  := .F.
Local lGrvRat  := .T.
Private lAtuRat    := .F.

If SE2->E2_TIPO $ MVPAGANT
	Help(2,"M010PA",STR0174,STR0175) //"Por medida de segurança não será permitido a alteração de títulos ref. a adiantamento."###"Para alterar este título, deve-se excluí-lo e incluí-lo novamente."
	Return .F.
EndIf

If SE2->E2_STATUS $ "5"
	Help(2,"M020TudOk",STR0162,STR0163)
	Return .F.
EndIf

If !SmVldOldTit("SE2")
	Return .F.
EndIf

If Upper(AllTrim(SE2->E2_Origem)) == Upper(AllTrim(FunName()))
	cChave  := xFilial("SDE")+SE2->(E2_NUM+E2_SERIE+E2_PESSOA+E2_TIPO+DToS(E2_EMISSAO)+E2_PARCELA)
	lGrvRat := .T.
ElseIf Upper(AllTrim(SE2->E2_Origem)) == "SM2M040" // Títulos Gerados pelo Doc.Entrada
	cChave  := xFilial("SDE")+SE2->(E2_NUM+E2_SERIE+E2_PESSOA+E2_TIPO+DToS(E2_EMISSAO))
	lAltera := .T.
	lVisual := .F.
	lGrvRat := .T.
Else
	cChave  := xFilial("SDE")+SE2->(E2_NUM+E2_SERIE+E2_PESSOA+E2_TIPO+DToS(E2_EMISSAO)+E2_PARCELA)
EndIf

PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}

Aadd( aButtons ,{ "CARGA"  ,{|| If(M1M020RaOk(4),M1M020Rate(4,lAltera,lVisual),) } ,STR0141 ,STR0142 }) //"Inclui Rateio"###"Rateio"

M1M020Rate(2,,,.F.,.T.) //carrega a acolssde sempre que alterar um título

If Empty(SE2->E2_NUMBOR)
	If (SE2->E2_SALDO = SE2->E2_VALOR) .And. !Pertence("23",SE2->E2_STATUS)
	   	//aColsSDE := Iif(SE2->E2_Rateio == "S",{{"001",CriaACols("SDE",aHeadSDE,.F.,cChave,1)}},{})
		nOpcA := AxAltera(cAlias,nReg,nOpc,,,"M020TudOk()",,aButtons)
	Else
		Help(2,"M020BX",STR0014,"") //"Esta despesa ja foi encerrada, ou possui baixa parcial ou Cheque gerado. Verifique a operação."
		lRet := .F.
	EndIf
Else
	Help(2,"M020TudOk",STR0124,"") //"Nao e possivel alterar esse registro, pois ele encontra-se com: Bordero gerado, Bodero enviado ao banco, Bordero pendente ou Bordero encerrado"
    lRet	:= .F.
EndIf

If lRet .And. nOpcA == 1
	M1M020GrRa(4)
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020Calcel³ Autor ³ Edson Maricate        ³ Data ³ 04-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcelamento das baixas do titulo.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020Cancel(cAlias,nReg,nOpc)

Local aRotina	 := {	{ STR0034, "AxVisual"  ,2},; //"Visualizar"
						{ STR0006, "M020DelBx" ,5} }  //"Excluir"
Local aAreaSM2   := SM2->( GetArea() )
Local cFiltro	 := ""
Local cNUM,cPARCELA,cTIPO,cPESSOA,cSERIE  
Local cOrigem   := Alltrim(SE5->E5_ORIGEM)  
Local lRet     	 := .F.
Local oDados     := SmRestContent() 
Local lRestCall  := !Empty(oDados)

cNUM := SE5->E5_NUM
cPARCELA := SE5->E5_PARCELA
cTIPO := SE5->E5_TIPO
cPESSOA := SE5->E5_PESSOA
cSERIE := SE5->E5_SERIE

BEGIN SEQUENCE				
	/*Valida titulo de abatimento
	If VALABATI(SE2->E2_TIPO)
		Return .F.
	EndIf*/

	If lRestCall
		SE2->(dbSetOrder(1))
		If !SE2->(SMSeek(xfilial("SE2")+cNUM+cPARCELA+cTIPO+cPESSOA+cSERIE))
			Help(2,"M020DE","Não foi encontrado título a pagar relacionado a esta baixa","")
			Break 
		EndIf
		// Se o tipo da baixa for compensação chama rotina de estorno de compensação
		If SE5->E5_TIPODOC == "CMP"
			lRet:=SM1M020(,16)
			Return lRet 
		EndIf
	EndIf
	
	If SE2->E2_MOEDA <> "1"
		DbSelectArea("SM2")
		DbGoTop()
		If Eof()
			Help(2,"M020DE",STR0205,STR0206) //"Não existe moeda cadastrada"###"Executar o cadastro de moedas"
			BREAK
		Else
			If xMoeda(SE2->E2_VALOR,Val(SE2->E2_MOEDA),1,dDataBase()) == 0
				Help(2,"M020TudOk",STR0207,STR0208) //"Moeda cadastrada com valor ZERO"###"Atualizar o cadastro de moedas"
				BREAK
			EndIf
		EndIf
	EndIf
	
	If SE2->E2_SALDO == SE2->E2_VALOR
		Help(2,"M020DE",STR0176,"") //"Esta despesa não foi encerrada e não possui baixa parcial. Verifique a operação."
		BREAK
	Else
		If lRestCall
			lRet := M020DelBx(,,,lRestCall)
			Break 
		Else
			If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
				dbSelectArea("SE5")
				dbSetOrder(3) //E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE 
				cFiltro:= UnquotTran(	'E5_FILIAL == ?xFilial("SE2")? .And. ' ;
						+	'E5_NUM == ?SE2->E2_NUM? .And. ' ;
						+	'E5_PARCELA == ?SE2->E2_PARCELA? .And. ' ;
						+	'E5_TIPO == ?SE2->E2_TIPO? .And. ' ;
						+	'E5_PESSOA == ?SE2->E2_PESSOA? .And. ' ;
						+	'E5_RECPAG == ?Iif(SE2->E2_TIPO==MVPAGANT .Or. SE2->E2_TIPO==MVCPNEG,"R","P")? .And. ' ;
						+	'E5_SERIE == ?SE2->E2_SERIE? .And.';
						+	'E5_FILORIG == ?SE2->E2_FILORIG?')				
		
				Set Filter To &(cFiltro)//Filtra
				DBGoTop()
				mBrowse("SE5",STR0031,aRotina) //"Relacao de Baixas"
				Set Filter To
				DBGoTop()
			ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
				If AllTrim(SE2->E2_NUMBOR) == ""
					dbSelectArea("SE5")
					dbSetOrder(3) //E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE
					Set Filter To &(cFiltro)//Filtra
					DBGoTop()
					mBrowse("SE5",STR0031,aRotina) //"Relacao de Baixas"
					Set Filter To
					DBGoTop()			
				Else
					Help(2,,STR0140,) //"Nao é possível a exclusão de baixa deste título, pois o título possui CNAB gerado"
				EndIf
			EndIf
		Endif	
	EndIf
END SEQUENCE

If lRestCall .And. lRet
   smrestresponse('{"result" : "Baixa do Título excluida com sucesso !"}', .T.) 
Endif
RestArea( aAreaSM2 )
	
Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020Filtro³ Autor ³ Edson Maricate        ³ Data ³ 04-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o filtro da mBrowse para exibir somente as baixas do  ³±±
±±³          ³titulo selecionado.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020Filtro()
		//E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE
Return 	xFilial("SE2")+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_PESSOA+;
		Iif(SE2->E2_TIPO==MVPAGANT,"R","P")+SE2->E2_SERIE
         
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020DelBx³ Autor ³ Edson Maricate         ³ Data ³ 04-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o cancelamento(exclusao) da baixa.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020DelBx(cAlias,nReg,nOpc,lRestCall)
Local nSldAbat:= 0
Local nValIR	:= 0 //Valor do IR para somar ao saldo(não é somado se o título veio de DOc. de Entrada
Local lRet := .T.
Local nValor

Default lRestCall := .F.

If !Empty(SE5->E5_TIPODOC)
	Help(2,"M2010EST",STR0177,STR0178) //"Não é possível efetuar o estorno por esta rotina."###"Efetue o estorno do titulo pela rotina de Origem."
	Return .F.
EndIf

If Alltrim(SE5->E5_ORIGEM) == "SMCHEQUE" .And. !lIsRest
	Help(2,"operationDenied", "Não é permitido excluir baixas de cheque por esta rotina", "Utilize a rotina de controle de cheque")
	Return .F.
EndIf

If Empty(SE2->E2_DOCCHK)
	If lRestCall .Or. MsgYesNo(STR0144) //"Deseja confirmar o cancelamento da baixa ?"
		//MsgYesNo(STR0144) //"Deseja confirmar o cancelamento da baixa ?"
		//AxDeleta(cAlias,nReg,nOpc) > 0
		Begin Transaction 
			//Títulos provenientes de Doc. de Entrada não tem vlr. IR abatido novamente.
			nValIR:=IIf(AllTrim(SE2->E2_ORIGEM)=='SM2M040',0,xMoeda(SE5->E5_VALIRRF,1,Val(SE2->E2_MOEDA),SE5->E5_DATA))
			
			If cPaisLoc == "BRA"	
			   If SE2->E2_TIPO == "B" .Or. SE2->E2_TIPO == "P"
					SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA , SE5->E5_CONTA , SE5->E5_DATA , SE5->E5_VALPAG , "-", SE5->E5_DTCRED)	
				Else
					SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA , SE5->E5_CONTA , SE5->E5_DATA , SE5->E5_VALPAG , "+", SE5->E5_DTCRED)
				Endif
			Else
			   SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA , SE5->E5_CONTA , SE5->E5_DATA , SE5->E5_VALBCO , "+", SE5->E5_DTCRED)	
			EndIf   	   

			//Efetua estorno do titulo de abatimento
			nSldAbat:= SumAbatFin(SE2->E2_NUM,SE2->E2_PARCELA,Val(SE2->E2_MOEDA),"V",,"SE2","->E2","ES")
	
			RecLock("SE2",.F.)
			nValor := (Round(xMoeda(SE5->E5_VALPAG,1,Val(SE2->E2_MOEDA),SE5->E5_DATA,3),2) +;
								 nValIR +;
								 Round(xMoeda(SE5->E5_DESC,1,Val(SE2->E2_MOEDA),SE5->E5_DATA,3),2) -;
								 Round(xMoeda(SE5->E5_JUROS,1,Val(SE2->E2_MOEDA),SE5->E5_DATA,3),2)  + nSldAbat)
			SE2->E2_SALDO += nValor
			SE2->E2_STATUS  := If(SE2->E2_SALDO>0," ","1")
			//Atualiza IRPAGO
			If SE2->E2_SALDO == SE2->E2_VALOR 
  				SE2->E2_IRPAGO := " " //NAO
			EndIf
			MsUnlock()
			//Atualiza cabeçalho, se houver
			SmBxSubTit("SE2", nValor)

			RecLock("SE5",.F.,.T.)
			dbDelete()
			MsUnlock() 
			
			CTB_Del()
		
			DbSelectArea("SE3")
			SE3->( dbSetOrder(5) ) 
			SE3->(SMSeek(xFilial("SE3")+SE2->E2_PESSOA+SE2->E2_NUM))
			While !SE3->(Eof()) .And. (SE3->E3_PESSOA+SE3->E3_NUMCOM==SE2->E2_PESSOA+SE2->E2_NUM ) .And. SE3->E3_FILIAL == xFilial("SE3")
				RecLock("SE3",.F.,.T.)
				SE3->E3_DATA := CTOD("")
				MsUnLock()					 		
				dbSelectarea("SE3")
				SE3->(dbSkip())	    
		    EndDo
		End Transaction
	EndIf
Else
	If lRestCall
		lRet := .F.
		Help(2, "EXCBAIXA", STR0055+CHR(13)+CHR(10)+STR0056+"'"+SE2->E2_DOCCHK+"'"+STR0057,"") //"Atenção"##"A Baixa não poderá ser cancelada, pois o título possui Cheque Gerado."##"Ao excluir o Doc. do Cheque: "##" a baixa desse Título será cancelada automaticamente"
	Else
		Aviso(STR0054,STR0055+CHR(13)+CHR(10)+STR0056+"'"+SE2->E2_DOCCHK+"'"+STR0057,{'Ok'}) //"Atenção"##"A Baixa não poderá ser cancelada, pois o título possui Cheque Gerado."##"Ao excluir o Doc. do Cheque: "##" a baixa desse Título será cancelada automaticamente"
	Endif	
EndIf


Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³BuscaBco ³ Autor ³ Fernando Machima       ³ Data ³ 13-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Busca o banco e retorna os campos de agencia e conta          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020/SM1M010                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BuscaBco(cCodBco,cAg,cAgencia,cConta)

Local lRet  := .F.

SA6->(DbSetOrder(1))
//Filtra por agencia e conta se os mesmos nao estiverem vazios
If (!Empty(cAgencia) .And. !Empty(cConta) .And. SA6->(SMSeek(xFilial("SA6")+cCodBco+cAgencia+cConta))) .OR. SA6->(SMSeek(xFilial("SA6")+cCodBco))
	cAg      := SA6->A6_AGENCIA+SA6->A6_CONTA
  	cAgencia := SA6->A6_AGENCIA
  	cConta   := SA6->A6_CONTA
   lRet     := .T.
EndIf

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020Deleta³ Autor ³ Wanderley Goncalves   ³ Data ³ 28-02-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a baixa do titulo a receber.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020Deleta(cAlias,nReg,nOpc)
Local lRet := .T.

PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}       


If !SmVldOldTit("SE2")
	lRet := .F.
ElseIf !EMPTY(SE2->E2_ORIGEM) .And. (Upper(AllTrim(SE2->E2_ORIGEM)) == "SM2M040" .Or. Upper(AllTrim(SE2->E2_ORIGEM)) == "SM4M030")
	Aviso(STR0200,STR0201,{"Ok"})
ElseIf !EMPTY(SE2->E2_ORIGEM) .And. Upper(AllTrim(SE2->E2_ORIGEM)) == "SMCHEQUE"
	SMHelp(2, "operationDenied", "Não é permitido excluir título gerado a partir da rotina de cheque", "Utilize a rotina de cheque para desfazer operações")
	lRet := .F.
Else
	If Empty(SE2->E2_NUMBOR)
		If SE2->E2_SERIE <> "REN"
			If (SE2->E2_SALDO = SE2->E2_VALOR) .And. !Pertence("23",SE2->E2_STATUS)
				If AxDeleta(cAlias,nReg,,,,,"M020AxDel()") > 0
					M1M020GrRa(5)
					If (SE2->E2_TIPO == "9") .And. (Upper(AllTrim(SE2->E2_ORIGEM)) == "SM1M130") //Comissão
						ExcPgtSE3(SE2->E2_PESSOA,SE2->E2_NUM)
					EndIf
					CTB_Del()
				EndIf
			Else
				Help(2,"M020BX",STR0014,"") //"Esta receita ja foi encerrada ou possui baixa parcial. Verifique a operação."
				lRet := .F.
			EndIf
		ElseIf SE2->E2_SERIE = "REN" .And. SE2->E2_SALDO # 0 .And. SmVldExcRen("SE2",SE2->E2_NUM,SE2->E2_SERIE,SE2->E2_PESSOA)
			If AxDeleta(cAlias,nReg,nOpc,,,,Aviso(STR0156,STR0157+STR0158+STR0159,{STR0160})) > 0
				Begin Transaction 
					ExcReabSEZ(SE2->E2_FILIAL,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_PESSOA,"SE2")
					M1M020GrRa(5)
					DbSelectArea("SE2")
					CTB_Del()
				End Transaction		
			EndIf		
		EndIf

	Else
		Help(2,"BORDERO","Este título está no bordero: "+SE2->E2_NUMBOR,"")
		lRet := .F.
	
	EndIf
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020BaiTdO³ Autor ³ Reynaldo Miyashita    ³ Data ³ 25.09.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ valida os campos da tela de baixa de titulos a pagar ao      ³±± 
±±³          ³ confirmar a baixa.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M020BaiTdOk(cCodBco,cAgencia,cConta,nValor,nValPag,nDesc,nJuros,dDataPag,nIrrf,cIRRFpago)
Local lRet := .F.

// Não foi informado corretamente banco/agencia/conta
If ! ExistCpo("SA6",cCodBco+cAgencia+cConta)
	Help(2,"M020BaiTdOk",STR0010,STR0043) // "Um ou alguns campos obrigatorios nao foram preenchidos." ## "Verifique se o codigo, agencia e conta corrente do banco foram informados corretamente.")
// Valor Pago menor ou igual a zero
ElseIf	nValPag <= 0 
	Help(2,"M020BaiTdOk",STR0010,STR0044) // "Um ou alguns campos obrigatorios nao foram preenchidos." ## "O Valor Pago não pode ser menor ou igual a zero."
ElseIf nValPag > nValor
	Help(2,"M020BaiTdOk",STR0010,STR0045) // "Um ou alguns campos obrigatorios nao foram preenchidos." ## "O Valor Pago não pode ser superior ao valor do titulo."
ElseIf	nDesc >= nValPag + nJuros
	Help(2,"M020BaiTdOk",STR0010,STR0046) // "Um ou alguns campos obrigatorios nao foram preenchidos." ## "O Valor do desconto não pode ser superior ao valor do título."
// a Data de Pagamento nao pode ser inferior a 01/01/1980 e nem superior a database
ElseIf ! (dDataPag > CTOD("01/01/80") .and. dDataPag <= dDataBase() )
	Help(2,"M020BaiTdOk",STR0010,STR0047) // "Um ou alguns campos obrigatorios nao foram preenchidos." ## "A Data de Pagamento não pode ser superior a database."
// Se for a primeira parcela e tiver Irrf, consiste se o valor do imposto e pago integralmente. Isso na baixa parcial.
ElseIf nIrrf > 0 .And. nValPag < nIrrf .And. cIRRFpago != "1" 
	HELP(2,"M020BaiTdOk",STR0179,STR0180) //"Valor do Pagamento é menor que o valor do IRRF."###"O valor deverá ser no mínimo igual ao valor do IRRF."
Else
	lRet := .T.
EndIf
    
Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1M020  ³ Autor ³ Felipe Nunes de Toledo   ³ Data ³ 22/08/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Manutecao de Cheques                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1M020                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020Chk(cAlias, nReg, nOpcx, nOpcAuto)

Local aIndexSER	:= {}
Local cAlias 	:= "SER"  
Local cFiltra	:= "ER_TIPO == 'P'"  
Local cFilter	:= { || FilBrowse(cAlias,@aIndexSER,@cFiltra) }
Local lRet


PRIVATE aRotina	:= 		{	{ STR0001 ,'AxPesqui'		                   , 1},; //"Pesquisar"
							{ STR0002 ,'AxVisual'		                   , 2},; //"Visualizar"
							{ STR0058 ,'M020GeraChk'	                   , 3},; //"Gerar Cheques"
							{ STR0059 ,'M020Comp'	                       , 4},; //"Compensar"
							{ STR0060 ,'M020Lib'	                       , 4},; //"Liberar"
							{ STR0006 ,'M020DelChk'			   			   , 5},; //"Excluir"
							{ STR0050 ,'M020Print'                         , 6},; //"Imprimir"
							{ STR0007 ,'M020LegChk'	                       , 0 , 7} } //"Legenda"   
DbSelectArea("SER")
DbSetOrder(1)

If nOpcAuto <> Nil
	bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nOpcAuto,2 ] + "(a,b,c,d,e) }" )
	lRet := Eval( bBlock, cAlias, nReg, nOpcX, nOpcAuto)
Else 							
	Eval(cFilter)
	
	MBrowse("SER",STR0051,aRotina,,,,,M020LegChk()) //"Cheques"      
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define o cabecalho da tela de atualizacoes                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PRIVATE cCadastro := STR0061 //"Atualização de Cheques"
	
	EndFilBrw("SER",aIndexSER)
Endif	

Return lRet
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020LegChk ³ Autor ³ Felipe Nunes Toledo  ³ Data ³22/08/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M020LegChk(cAlias, nReg, nOpc, nTipo)

Local aLegenda := {			{"BR_VERDE"    , STR0062 },; //"Cheque Não Liberado"
							{"BR_AMARELO"  , STR0063 },; //"Cheque em Transito"
							{"BR_VERMELHO" , STR0064 },; //"Cheque Compensado"
							{"BR_AZUL"     , STR0065 }}  //"Cheque Avulso"
Local uRetorno := .T.
Local aRes, nX

If nReg == Nil
	uRetorno := {}
	Aadd(uRetorno, { {|| SER->ER_STATUS == "3"}, aLegenda[1][1] } )
	Aadd(uRetorno, { {|| SER->ER_STATUS == "2"}, aLegenda[2][1] } )
	Aadd(uRetorno, { {|| SER->ER_STATUS == "1"}, aLegenda[3][1] } )
	Aadd(uRetorno, { {|| SER->ER_STATUS == "0"}, aLegenda[4][1] } )
Else
	BrwLegenda(STR0051, STR0007 , aLegenda) //"Cheques"###"Legenda"
Endif

If !Empty(nTipo)
	If nTipo == 3
		uRetorno := aLegenda
	Else
		uRetorno := SmSubTitle(uRetorno, aLegenda, nTipo)
	EndIf
Endif

Return uRetorno

Function M020DelChk
Local lRet := .T.
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := nopcpro == 56 .Or. !Empty(oDados)

If !lRestCall
	lRet := AxDeleta("SER",,,,,,"M020ExChq()")
Else
	Begin Transaction
		M020ExChq()
		RecLock("SER",.F.)
		DbDelete()
		MsUnlock()
	End Transaction
Endif

If lRestCall .And. lRet
	SmRestResponse('{"result" : "Cheque excluido com sucesso !"}')
Endif

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o    ³ M020GeraChk                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Felipe Nunes de Toledo                   ³ Data ³ 20/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Geracao dos Cheques                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SM1M020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020GeraChk()
Local oDlg1
Local oPanel
Local oListChq
Local oRadio
Local lOk      := .F.
Local aSeleTit := {}
Local oOk      := LoadBitmap( GetResources(), "LBOK")
Local oNo      := LoadBitmap( GetResources(), "LBNO")
Local cVar     := ""
Local nCnt     := 0
Local aObjects := {}
Local aPosObj  := {}
Local aInfo	   := {}
Local aSize	   := {}
Local nTipo    := 1
Local nOpcAglu := 1
Local cPerg    := "M1M021"
Local aPerg
Local aAreaSE2 := SE2->( GetArea() )
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)
Local bWhile
Local nX := 1
Local aChaveTit
Local cChaveTit
Local aSupplier := {}
Local aCheques	:= {}
Local aBankId
Local cCheckNumber

Private nTotal   := 0
aPerg := {;
{cPerg,"01","De Venc. Real      ?","¨De Emision        ?"  ,"From Issue         ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","01/01/10","","","","","","","","","","","","","","","","","","","","",""},;
{cPerg,"02","Ate o Venc. Real   ?","¨A Emision         ?"  ,"To Issue           ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","31/12/10","","","","","","","","","","","","","","","","","","","","",""},;
{cPerg,"03","Da Pessoa          ?","¨De Vendedor       ?"  ,"From Sls.Represent.?","mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1"},;
{cPerg,"04","Ate o Pessoa       ?","¨A Vendedor        ?"  ,"To Sales Represent.?","mv_ch4","C",6,0,0,"G","","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"};
}
CreateSX1(aPerg)
If lRestCall .Or. Pergunte(cPerg,.T.)
	
	If !lRestCall
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta array com os Titulos a Pagar                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cFilter := 	" E2_FILIAL == '" + xFilial("SE2") + "' .And. "
		cFilter +=  " DtoS(E2_VENCREA) >= '" + Dtos(mv_par01) + "' .And. Dtos(E2_VENCREA) <= '" + Dtos(mv_par02) + "' .And. "
		cFilter +=  " E2_PESSOA  >= '" + mv_par03 + "' .And. E2_PESSOA  <= '" + mv_par04 + "' .And. "
		cFilter +=  " E2_SALDO > 0 .And. "
		cFilter +=  " Empty(E2_STATUS) " 
	
		SE2->( dbSetFilter({|| &cFilter },cFilter)  ) 
		SE2-> ( dbGoTop() ) // Utilizado para que o filtro seja aplicado
		SE2->(SMSeek(xFilial("SE2")))
		
		bWhile := { || SE2->( !Eof() .And. SE2->E2_FILIAL == xFilial("SE2")) }
	Else
		If ValType(oDados[#"AccountsPayableIds"]) != "A"
			SMTHROW TYPE "INVALIDREQUEST" ERROR "Títulos em branco, impossível gerar cheques. Verifique os parâmetros enviados"
		Endif
		nOpcAglu := Val(cValToChar(oDados[#"agglutinationMethod"]))
		If nOpcAglu == 2 .And. (ValType(oDados[#"supplierIds"]) != "A" .Or. Empty(oDados[#"supplierIds"]))
			SMTHROW TYPE "INVALIDREQUEST" ERROR "Para o metodo de alutinação de cheques por fornecedor, é preciso enviar os dados dos fornecedores" 
		Endif
		nLen := Len(oDados[#"AccountsPayableIds"])
		bWhile := { || nX <= nLen }
	Endif	

	While Eval(bWhile)
		
		If lRestCall
			aChaveTit := SmParentKey(oDados[#"AccountsPayableIds"][nX][#"AccountsPayableId"], 'accountsPayable')
			If Len(aChaveTit) != 5
				Help(2, "CHEQUE", "Tamanho da chave incorreta para o título enviado na posição " + Alltrim(Str(nX)), "")
				lOk := .F.
				aSeleTit := {}
				EXIT
			Endif
			cChaveTit := Pad(aChaveTit[1], Len(SE2->E2_NUM))
			cChaveTit += Pad(aChaveTit[2], Len(SE2->E2_PARCELA))
			cChaveTit += Pad(aChaveTit[3], Len(SE2->E2_TIPO))
			cChaveTit += Pad(aChaveTit[4], Len(SE2->E2_PESSOA))
			cChaveTit += Pad(aChaveTit[5], Len(SE2->E2_SERIE))
			If !SE2->(MsSeek(xFilial("SE2")+cChaveTit)) .Or. !(SE2->E2_SALDO > 0 .And. Empty(SE2->E2_STATUS))
				Help(2, "CHEQUE", "Título enviado na posição " + Alltrim(Str(nX)) + " não encontrado ou o saldo deste título está menor que zero ou o status não está em branco", "")
				lOk := .F.
				aSeleTit := {}
				EXIT
			Endif
			If nOpcAglu == 3 // metodo de alutinação por titulo
				If ValType(oDados[#"AccountsPayableIds"][nX][#"checkData"]) != "O"
					Help(2, "CHEQUE", "Título enviado na posição " + Alltrim(Str(nX)) + " possui número de cheque duplicado ou não informado", "")
					lOk := .F.
					aSeleTit := {}
				   	EXIT
				Endif
				cChaveCheq := oDados[#"AccountsPayableIds"][nX][#"checkData"][#"checkNumber"] + oDados[#"AccountsPayableIds"][nX][#"checkData"][#"bankId"]
				If Empty(oDados[#"AccountsPayableIds"][nX][#"checkData"][#"checkNumber"]) .Or. ;
				   Empty(oDados[#"AccountsPayableIds"][nX][#"checkData"][#"bankId"]) .Or. ;
				   Ascan(aCheques, cChaveCheq) > 0
				   
				   Help(2, "CHEQUE", "Título enviado na posição " + Alltrim(Str(nX)) + " possui número de cheque duplicado ou não informado", "")
				   lOk := .F.
				   aSeleTit := {}
				   EXIT
				   
				Else
					aBankId := SmParentKey(oDados[#"AccountsPayableIds"][nX][#"checkData"][#"bankId"], 'bank')
					
					If Len(aBankId) != 3
						Help(2, "CHEQUE", "Título enviado na posição " + Alltrim(Str(nX)) + " possui chave incorreta para banco/agência e conta")
						lOk := .F.
					Endif
					
					aBankId[1] := Pad(aBankId[1], Len(SA6->A6_BANCO))
					aBankId[2] := Pad(aBankId[2], Len(SA6->A6_AGENCIA))
					aBankId[3] := Pad(aBankId[3], Len(SA6->A6_CONTA))
					cCheckNumber := Pad(oDados[#"AccountsPayableIds"][nX][#"checkData"][#"checkNumber"],Len(SER->ER_NUMCHK))
					// Valida também no banco
					If !(ExistChav("SER",cCheckNumber+aBankId[1]+aBankId[2]+aBankId[3],2,"Título enviado na posição " + Alltrim(Str(nX)) + " possui número de cheque duplicado ou não informado"))
						lOk := .F.
				   		aSeleTit := {}
				   		EXIT
					Endif
					
				    Aadd(aCheques, cChaveCheq)
				Endif
			Endif
		Endif
		
		If SE2->E2_SALDO > 0 .And. Empty(SE2->E2_STATUS)
		
			SE2->( Aadd(aSeleTit,{ lRestCall,;
			E2_NUM,; 
			E2_PARCELA,;
			E2_PESSOA,;
			E2_NOME,;
			E2_SERIE,;
			E2_EMISSAO,;
			E2_CODCAT,;
			E2_VENCTO,;
			E2_VENCREA,;
			Transform(E2_VALOR,FieldDic('E2_VALOR',SD_FPICTURE,'SE2')),;
			Transform(E2_SALDO,FieldDic('E2_SALDO',SD_FPICTURE,'SE2')),;
			E2_SALDO,; // Quarda o valor numerico p/ fins de calculos na aglutinacao
			SE2->(Recno()) }) )
			
			If lRestCall 
				If nOpcAglu == 2 // metodo de alutinação por fornecedor
					// Controla a quebra por fornecedor
					If Ascan(aSupplier, SE2->E2_PESSOA) == 0
						Aadd(aSupplier, SE2->E2_PESSOA)
					Endif
					nTotal += aSeleTit[Len(aSeleTit),13]
				Endif	
			Endif	
	
		EndIf
		If lRestCall
			nX++
		Else
			SE2->( dbSkip() )
		Endif	
	EndDo
	
	If  Len(aSeleTit) > 0 
		If !lRestCall
			aSize := MsAdvSize()
			aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
			
			// alterado dimensão da tela - por Daniel Matos - 12/05/2008
			AADD(aObjects,{100,035,.T.,.T.,.T.})
			AADD(aObjects,{100,012,.T.,.T.,.T.}) 
			aPosObj := MsObjSize(aInfo, aObjects,.T.,.F.)
			
				DEFINE MSDIALOG oDlg1 TITLE STR0066 From aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL //"Selecao dos Titulos a Pagar para composicao do(s) cheque(s)"
			
				@ aPosObj[1,1],aPosObj[1,2] LISTBOX oListChq VAR cVar Fields HEADER " " ,;
					STR0067,; //'Numero'
					STR0068,; //'Parcela'
					STR0069,; //'Cod.Pessoa'
					STR0070,; //'Nome'
					STR0071,; //'Serie'
					STR0072,; //'Emissao'
					STR0073,; //'Categoria'
					STR0074,; //'Vencimento'
					STR0075,; //'Vencto.Real'
					STR0076,; //'Valor'
					STR0077;  //'Saldo'
					SIZE aPosObj[1,3],aPosObj[1,4];
					ON DBLCLICK (aSeleTit:=M020Troca(oListChq:nAt,aSeleTit),oListChq:Refresh());
					OF oDlg1 PIXEL
					oListChq:SetArray(aSeleTit)
					oListChq:bLine := { || {If(aSeleTit[oListChq:nAt,1],oOk,oNo),;
					aSeleTit[oListChq:nAt,2],;
					aSeleTit[oListChq:nAt,3],;
					aSeleTit[oListChq:nAt,4],;
					aSeleTit[oListChq:nAt,5],;
					aSeleTit[oListChq:nAt,6],;
					aSeleTit[oListChq:nAt,7],;
					aSeleTit[oListChq:nAt,8],;
					aSeleTit[oListChq:nAt,9],;
					aSeleTit[oListChq:nAt,10],;
					aSeleTit[oListChq:nAt,11],;
					aSeleTit[oListChq:nAt,12]}}
		
				oListChq:bHeaderClick := {|| MarkItem(aSeleTit), oListChq:Refresh() }
				oListChq:Refresh()
		
				oPanel := TPanel():New(aPosObj[2,1],aPosObj[2,2],"",oDlg1,,,,,CLR_WHITE,aPosObj[2,3], aPosObj[2,4], .T.)
				
				@ 002,005 TO 057, 130 Label STR0078 OF oPanel PIXEL //"Aglutinação dos cheques"	
				@ 008,008 RADIO oRadio VAR nOpcAglu PROMPT STR0079,STR0080,STR0081 SIZE 100,015 OF oPanel PIXEL //"Um cheque p/ todos os títulos"##"Um cheque p/ cada fornecedor"##"Um cheque p/ cada título"
				@ 008,135 Say  STR0202 Size 50,8 Of oPanel PIXEL
				@ 008,195 MsGet oTotal Var nTotal Picture PesqPict("SE1","E1_VALOR") When .F. Size 60,5 Of oPanel PIXEL
				ACTIVATE MSDIALOG oDlg1 CENTERED ON INIT EnchoiceBar(oDlg1,{|| ( lOk:=.T.,oDlg1:End() ) },{|| (lOk:=.F.,oDlg1:End()) })
		Else
			INCLUI := .T.
			ALTERA := .F.
			lOk := .T.
			// Valida fornecedores enviados contra fornecedores selecionados
			If nOpcAglu == 2 
				If Len(aSupplier) != Len(oDados[#"supplierIds"])
					Help(2, "CHEQUE", "Para metodo de aglutinação por fornecedores é preciso enviar os dados dos fornecedores em supplierIds, com a mesma quandidade de fornecedores dos títulos")
					lOk := .F.
				Else
					// Valida os dados do cheque informados por fornecedor
					For nX := 1 To Len(oDados[#"supplierIds"])
						// Não foram enviados dados do cheque
						If ValType(oDados[#"supplierIds"][nX][#"checkData"]) != "O"
							Help(2, "CHEQUE", "Dados do cheque informados no metodo de aglutinação por fornecedor estão inválidos ou não foram informados para o fornecedor da linha " + Alltrim(Str(nX)))
							lOk := .F.
						   	EXIT
						Endif
						cChaveCheq := oDados[#"supplierIds"][nX][#"checkData"][#"checkNumber"] + oDados[#"supplierIds"][nX][#"checkData"][#"bankId"]
						If Empty(oDados[#"supplierIds"][nX][#"checkData"][#"checkNumber"]) .Or. ;
						   Empty(oDados[#"supplierIds"][nX][#"checkData"][#"bankId"]) .Or. ;
						   Ascan(aCheques, cChaveCheq) > 0
						   Help(2, "CHEQUE", "Dados do cheque informados no metodo de aglutinação por fornecedor estão inválidos ou não foram informados para o fornecedor da linha " + Alltrim(Str(nX)), "")
						   lOk := .F.
						   EXIT 
						Else
							aBankId := SmParentKey(oDados[#"supplierIds"][nX][#"checkData"][#"bankId"], 'bank')
	
							If Len(aBankId) != 3
								Help(2, "CHEQUE", "Dados do cheque informados no metodo de aglutinação por fornecedor estão inválidos ou não foram informados para o fornecedor da linha " + Alltrim(Str(nX)) + " possui chave incorreta para banco/agência e conta")
								lOk := .F.
								EXIT
							Endif
							
							aBankId[1] := Pad(aBankId[1], Len(SA6->A6_BANCO))
							aBankId[2] := Pad(aBankId[2], Len(SA6->A6_AGENCIA))
							aBankId[3] := Pad(aBankId[3], Len(SA6->A6_CONTA))
							cCheckNumber := Pad(oDados[#"supplierIds"][nX][#"checkData"][#"checkNumber"],Len(SER->ER_NUMCHK))
							// Valida também no banco
							If !(ExistChav("SER",cCheckNumber+aBankId[1]+aBankId[2]+aBankId[3],2,"Dados do cheque informados no metodo de aglutinação por fornecedor estão inválidos ou não foram informados para o fornecedor da linha " + Alltrim(Str(nX)) + " possui número de cheque duplicado ou não informado"))
								lOk := .F.
						   		EXIT
							Endif
								
						   Aadd(aCheques, cChaveCheq)
						Endif
					Next
				Endif			
			Endif
			
		Endif		
	Else
		If lRestCall
			lOk := .F.
		Else
			Aviso(STR0054,STR0119,{'Ok'}) //"Atenção"##"Não Existem Títulos para serem selecionados"
		Endif	
	EndIf
	
	If lOk
		lOk := M020CadChk(aSeleTit,@nOpcAglu, lRestCall, oDados)
	EndIf
	SE2->( DbClearFilter() )
EndIf
RestArea(aAreaSe2)
Return lOk

Static Function MarkItem(aSeleTit)
Local nIt

For nIt := 1 To Len(aSeleTit)
	M020Troca(nIt, aSeleTit)
Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ M020Troca                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Felipe Nunes de Toledo                   ³ Data ³ 20/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Troca marcador entre x e branco                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SM1M020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020Troca(nIt,aArray)
aArray[nIt,1] := !aArray[nIt,1]
If aArray[nIt,1]
	nTotal += aArray[nIt,13]
Else
	nTotal -= aArray[nIt,13]
EndIf
oTotal:Refresh()
Return aArray

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³ M020CadChk                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³Autor      ³ Felipe Nunes de Toledo                   ³ Data ³ 21/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Cadastro dos Cheques                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ M020CadChk(aSeleTit,nOpcAglu)							   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ aSeleTit = Array com os titulos em aberto                  ³±±
±±³           ³ nOpcAglu = Opcao para aglutinacao dos cheques              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SM1M020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020CadChk(aSeleTit,nOpcAglu, lRestCall, oDados)
Local nCnt     := 0
Local lFstAglu := .T. // Variavel de controle utilizado na aglutinacao dos cheques
Local cPessoa  := ""
Local lShow    := .F. // Variavel para definicao da exibicao da tela
Local nOpcBx   := 1   // Opcao de baixa
Local nOpcImp  := 1   // Opcao que define se imprime cheque
Local aRecSE2  := {}
Local aSupplierIds := {}
Local lRet	   := .T.
Local nCntForn := 1 // Contador de fornecedores

Default lRestCall := .F.

If lRestCall
	If ! ValType(oDados[#"billOff"]) $ "CN"
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Erro no envio do parâmetro de indicação de baixa dos titulos (billoff)"
	Endif
	nOpcBx := Val(cValToChar(oDados[#"billOff"]))
	If nOpcAglu == 2
		aSupplierIds := oDados[#"supplierIds"]
	Endif	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena o vetor conforme o tipo de aglutinacao selecionado pelo usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcAglu == 2 //"Um cheque p/ cada fornecedor"
	// Mark+E2_PESSOA+E2_NUM+E2_PARCELA
	aSort(aSeleTit,,,{|x,y| x[4]+x[2]+x[3] < y[4]+y[2]+y[3]})
	If lRestCall
		// Ordena também os Fornecedores pelo código
		aSort(oDados[#"supplierIds"],,, { |x,y| x[#"supplierId"] < y[#"supplierId"] } )
	EndIF  
Else //"Um cheque p/ cada titulo" ou "Um cheque p/ todos os titulos"
	// Mark+E2_NUM+E2_PARCELA+E2_PESSOA
	aSort(aSeleTit,,,{|x,y| x[2]+x[3]+x[4] < y[2]+y[3]+y[4]})
EndIf

RegToMemory("SER",.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Logica para aglutinacao dos cheques conforme parametrizacao           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nCnt := 1 To Len(aSeleTit)
	cPessoa := aSeleTit[nCnt][4]
	
	If aSeleTit[nCnt][1]
		lShow := .T.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Um cheque para todos os titulos                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpcAglu == 1
			Aadd(aRecSE2,{ aSeleTit[nCnt][14] } )
			
			M->ER_PESSOA  := If( M->ER_PESSOA==aSeleTit[nCnt][4] .Or. lFstAglu,aSeleTit[nCnt][4],Space(Len(SER->ER_PESSOA)) )
			M->ER_VALOR   += aSeleTit[nCnt][13]
			
			If lFstAglu
				M->ER_DTCHK := aSeleTit[nCnt][10]
				lFstAglu := .F.
			Else
				M->ER_DTCHK := If(M->ER_DTCHK>aSeleTit[nCnt][10],aSeleTit[nCnt][10],M->ER_DTCHK)
			EndIf
			
			lFstAglu := .F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Um cheque para cada fornecedor                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf nOpcAglu == 2 
			aRecSE2  := {}
			lFstAglu := .T.
			While .T.
				If nCnt <= Len(aSeleTit) .And. aSeleTit[nCnt][4] == cPessoa
					If aSeleTit[nCnt][1]
						Aadd(aRecSE2,{ aSeleTit[nCnt][14] } )
						
						M->ER_PESSOA  := aSeleTit[nCnt][4]
						M->ER_VALOR   += aSeleTit[nCnt][13]
						If lFstAglu
							M->ER_DTCHK := aSeleTit[nCnt][10]
							lFstAglu := .F.
						Else	
							M->ER_DTCHK := If(M->ER_DTCHK>aSeleTit[nCnt][10],aSeleTit[nCnt][10],M->ER_DTCHK)
						EndIf
					EndIf
					
					nCnt++
				Else
					If lRestCall
						lRet := M020TelaChk(@nOpcBx,@nOpcImp,aRecSE2,,lRestCall, oDados[#"supplierIds"][nCntForn] )
						nCntForn++ // Contador de fornecedores 
					Else
						M020TelaChk(@nOpcBx,@nOpcImp,aRecSE2)
					EndIF
					nCnt-- // Retorna
					Exit
				EndIf
			EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Um cheque para cada titulo                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ElseIf nOpcAglu == 3
			Aadd(aRecSE2,{ aSeleTit[nCnt][14] } )
			
			M->ER_PESSOA  := aSeleTit[nCnt][4]
			M->ER_VALOR   := aSeleTit[nCnt][13]
			M->ER_DTCHK   := aSeleTit[nCnt][10]
			If lRestCall
				lRet := M020TelaChk(@nOpcBx,@nOpcImp,aRecSE2,,lRestCall,oDados[#"AccountsPayableIds"][nCnt])
			Else
				M020TelaChk(@nOpcBx,@nOpcImp,aRecSE2)
			EndIf
			aRecSE2 := {}
		EndIf
	EndIf
Next nCnt

If lShow .And. nOpcAglu == 1
    lRet := M020TelaChk(@nOpcBx,@nOpcImp,aRecSE2,,lRestCall,oDados)
ElseIf !lShow
	Aviso(STR0054,STR0082,{'Ok'}) //"Atenção"##"Não existem títulos selecionados."
EndIf

If lRet .And. lRestCall
	SmRestResponse(' { "result": "Cheques gerados com sucesso" }' )
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ M020ZeraMV                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Felipe Nunes de Toledo                   ³ Data ³ 22/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SM1M020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M020ZeraMV()

M->ER_DOC      := CriaVar("SER","ER_DOC")
M->ER_BANCO    := CriaVar("SER","ER_BANCO")
M->ER_AGENCIA  := CriaVar("SER","ER_AGENCIA")
M->ER_CONTA    := CriaVar("SER","ER_CONTA")
M->ER_NUMCHK   := CriaVar("SER","ER_NUMCHK")
M->ER_VALOR    := CriaVar("SER","ER_VALOR")
M->ER_DTCHK    := CriaVar("SER","ER_DTCHK")
M->ER_PESSOA   := CriaVar("SER","ER_PESSOA")
M->ER_STATUS   := CriaVar("SER","ER_STATUS")
M->ER_HISTORI  := CriaVar("SER","ER_HISTORI")
M->ER_EMISSAO  := CriaVar("SER","ER_EMISSAO")
M->ER_NOMINAL  := CriaVar("SER","ER_NOMINAL")
M->ER_DTBAIXA  := CriaVar("SER","ER_DTBAIXA")
M->ER_CIDADE   := CriaVar("SER","ER_CIDADE")

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³ M020TelaChk                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³Autor      ³ Felipe Nunes de Toledo                   ³ Data ³ 21/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Cadastro dos Cheques                                       ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ M020TelaChk(nOpcBx,nOpcImp,aRecSE2,lGrvChq)				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ nOpcBx  = Opcao para status do cheque                      ³±±
±±³           ³ nOpcImp = Defide se imprime(1 = Sim, 2 = Nao)              ³±±
±±³           ³ aRecSE2 = Vetor com Recno dos Titulos vinc. ao cheque      ³±±
±±³           ³ lGrvChq = Define se grava cheque (.T. = Grava)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SM1M020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020TelaChk(nOpcBx,nOpcImp,aRecSE2,lGrvChq,lRestCall,oDados)
Local oDlg2
Local oDoc
Local oCheque
Local oDtChq
Local lOk        := .F.
Local cExtenso   := Extenso( M->ER_VALOR,.F.,1 )
Local cCidSX6    := PadR(GetMV("MV_CIDCHK"),Len(SER->ER_CIDADE))
Local aButtons   := {}
Local aBankId
Local cValid 

Default nOpcBx   := 0
Default nOpcImp  := 1
Default aRecSE2  := {}
Default lGrvChq  := .T. //Define se sera efetuada a gravacao do cheque na base de dados ou apenas imprime o cheque

Default lRestCall := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa numero do documento                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M->ER_DOC := GetSX8Num("SER","ER_DOC")

M->ER_NOMINAL := Posicione("SA1",1,M->ER_PESSOA,"A1_NOME")
M->ER_CIDADE  := If( !Empty(cCidSX6), cCidSX6, M->ER_CIDADE )

If !lRestCall
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Recebe dados a serem digitados                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg2 TITLE STR0083 FROM  38,16 TO 630,460 OF oMainWnd PIXEL  //"Gera‡„o de Cheques"
	
	@ 020, 011 SAY STR0084 COLOR CLR_HBLUE SIZE 28, 7 OF oDlg2 PIXEL  //"Documento"
	@ 030, 011 MSGET oDoc VAR M->ER_DOC Picture FieldDic('ER_DOC',SD_FPICTURE,'SER') Valid &(FieldFunction(FieldDic('ER_DOC',SD_FVALID,"SER"),VM_INSERT)) When lGrvChq SIZE 30, 08 OF oDlg2 PIXEL
	
	@ 055, 011 MSGET oERBC VAR M->ER_BANCO Picture FieldDic('ER_BANCO',SD_FPICTURE,'SER') Valid  When lGrvChq SIZE 17, 08 OF oDlg2 PIXEL
	@ 045, 011 SAY STR0085 COLOR CLR_HBLUE SIZE 21, 7 OF oDlg2 PIXEL  //"Banco"
	
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SA6", M->ER_BANCO, oERBC)
	
	@ 045, 039 SAY STR0086 COLOR CLR_HBLUE SIZE 28, 7 OF oDlg2 PIXEL  //"Agˆncia"
	@ 055, 039 MSGET M->ER_AGENCIA Picture "@S06"  Valid When lGrvChq SIZE 30, 08 OF oDlg2 PIXEL
	
	@ 045, 074 SAY STR0087 COLOR CLR_HBLUE SIZE 25, 7 OF oDlg2 PIXEL  //"Conta"
	@ 055, 074 MSGET M->ER_CONTA Picture "@S15"  Valid When lGrvChq SIZE 37, 08 OF oDlg2 PIXEL
	
	@ 045, 124 SAY STR0088 COLOR CLR_HBLUE SIZE 48, 7 OF oDlg2 PIXEL  //"N£mero Cheque"
	@ 055, 124 MSGET oCheque VAR M->ER_NUMCHK Picture "@S15" Valid &(FieldFunction(FieldDic('ER_NUMCHK',SD_FVALID,"SER"),VM_INSERT)) When lGrvChq SIZE 40, 08 OF oDlg2 PIXEL
	
	@ 045, 172 SAY STR0089 COLOR CLR_HBLUE SIZE 32, 7 OF oDlg2 PIXEL  //"Dt Cheque"
	@ 055, 172 MSGET oDtChq VAR M->ER_DTCHK Valid &(FieldFunction(FieldDic('ER_DTCHK',SD_FVALID,"SER"),VM_INSERT)) When lGrvChq OF oDlg2 PIXEL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A Get Valor, somente devera ser habilitada para edicao, na impressao Avulsa do Cheque³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 076, 011 SAY STR0076 COLOR CLR_HBLUE SIZE 28, 7 OF oDlg2 PIXEL //"Valor"
	@ 086, 011 MSGET M->ER_VALOR Picture FieldDic('ER_VALOR',SD_FPICTURE,'SER') When (nOpcBx==0) .And. lGrvChq ON CHANGE cExtenso:=Extenso( M->ER_VALOR,.F.,1 ) Valid &(FieldFunction(FieldDic('ER_VALOR',SD_FVALID,"SER"),VM_INSERT)) SIZE 80, 08 OF oDlg2 PIXEL
	
	@ 101, 011 SAY STR0090 COLOR CLR_HBLUE SIZE 45, 7 OF oDlg2 PIXEL //"Valor por Extenso"
	@ 111, 011 GET cExtenso When .F. MULTILINE SIZE 200, 25 OF oDlg2 PIXEL
	
	@ 146, 011 SAY STR0091 SIZE 35, 7 OF oDlg2 PIXEL  //"Pessoa"
	@ 156, 011 MSGET oERPS VAR M->ER_PESSOA Picture FieldDic('ER_PESSOA',SD_FPICTURE,'SER') Valid M020ValPessoa() When lGrvChq SIZE 70, 08 OF oDlg2 PIXEL
	
	// --------------------------------------------------------------
	// Cria a consulta padrão para o objeto
	// --------------------------------------------------------------
	FstLookUp("SA1", M->ER_PESSOA, oERPS)
	
	@ 146, 105 SAY STR0092 COLOR CLR_HBLUE SIZE 35, 7 OF oDlg2 PIXEL  //"Cidade"
	@ 156, 105 MSGET M->ER_CIDADE Picture FieldDic('ER_PESSOA',SD_FPICTURE,'SER') When lGrvChq SIZE 107, 08 OF oDlg2 PIXEL
	
	@ 171, 011 SAY STR0093 SIZE 40, 7 OF oDlg2 PIXEL  //"Nominal a"
	@ 181, 011 MSGET M->ER_NOMINAL Picture FieldDic('ER_NOMINAL',SD_FPICTURE,'SER') When lGrvChq SIZE 201, 08 OF oDlg2 PIXEL
	
	@ 200, 011 SAY STR0027 SIZE 45, 7 OF oDlg2 PIXEL //"Histórico"
	@ 210, 011 GET M->ER_HISTORI MULTILINE SIZE 200, 25 OF oDlg2 When lGrvChq PIXEL
	
	If lGrvChq .And. (nOpcBx > 0)
		TRadMenu():New(247,011,{STR0094,STR0095,STR0096},bSetGet(nOpcBx),oDlg2,,,,,STR0097,,,80,15,,,,.T.) //"Baixa Automática"##"Cheque em Trânsito"##"Não Baixar"##"Selecione a opção desejada"
		TRadMenu():New(247,130,{STR0098,STR0099},bSetGet(nOpcImp),oDlg2,,,,,STR0097,,,40,15,,, ,.T.) //"Sim"##"Não"##"Selecione a opção desejada"
		
		@ 242, 007 TO 291, 105 OF oDlg2 PIXEL
		@ 242, 115 TO 291, 215 LABEL STR0100 OF oDlg2 PIXEL //"Deseja Imprimir ?"
	EndIf
	
	@ 015, 007 TO 072, 215 OF oDlg2 PIXEL
	@ 072, 007 TO 141, 215 OF oDlg2 PIXEL
	@ 141, 007 TO 195, 215 OF oDlg2 PIXEL
	@ 195, 007 TO 240, 215 OF oDlg2 PIXEL
	
	Aadd(aButtons,{"RPMIMP",{||M020CfgImp() },STR0101,STR0102}) //"Config. Impressora de Cheque"##"Cfg.Imp"
	
	ACTIVATE MSDIALOG oDlg2 CENTERED ON INIT EnchoiceBar(oDlg2,{|| If(lGrvChq, If(M020TudoOk(@oDoc,@oCheque,@oDtChq,nOpcBx,aRecSE2),(lOk:=.T.,oDlg2:End() ), lOk:=.F.), (lOk:=.T.,oDlg2:End()) ) },{||  (lOk:=.F.,oDlg2:End()) },,aButtons)
Else
	//VarInfo("oDados", oDados)
	//VarInfo('ValType(oDados[#"checkData"])', ValType(oDados[#"checkData"]))
	lOk := .T.
	
	If lOk .And. ValType(oDados[#"checkData"]) != "O" // .Or. Empty(oDados[#"checkData"])
		Help(2, "CHEQUE", "Não foram enviados os dados do cheque")
		lOk := .F.
	Endif

	If !Empty(cValToChar(oDados[#"checkData"][#"documentNumber"]))
		M->ER_DOC := Pad(cValToChar(oDados[#"documentNumber"]),Len(SER->ER_DOC))
	Endif	 
	
	cValid := FieldFunction(FieldDic('ER_DOC',SD_FVALID,"SER"),VM_INSERT) 
	
	If lOk .And. Empty(M->ER_DOC) .Or. (!Empty(cValid) .And. !(&(cValid)))
		Help(2, "CHEQUE", "Número do documento inválido, ou já existe")
		lOk := .F.
	Endif
	
	aBankId := SmParentKey(oDados[#"checkData"][#"bankId"], 'bank')
	
	If lOk .And. Len(aBankId) != 3
		Help(2, "CHEQUE", "Os dados de banco, agência e conta foram enviados incorretamente (1)")
		lOk := .F.
	Endif
	
	M->ER_BANCO	  := Pad(aBankId[1], Len(SA6->A6_BANCO))
	M->ER_AGENCIA := Pad(aBankId[2], Len(SA6->A6_AGENCIA))
	M->ER_CONTA   := Pad(aBankId[3], Len(SA6->A6_CONTA))
	
	cValid := FieldFunction(FieldDic('ER_CONTA',SD_FVALID,"SER"),VM_INSERT)
	
	If lOk .And. !Empty(cValid) .And. !(&(cValid))
		Help(2, "CHEQUE", "Os dados de banco, agência e conta foram enviados incorretamente (2)")
		lOk := .F.
	Endif
	
	M->ER_NUMCHK	:= Pad(cValToChar(oDados[#"checkData"][#"checkNumber"]),Len(M->ER_NUMCHK))
	
	cValid := FieldFunction(FieldDic('ER_NUMCHK',SD_FVALID,"SER"),VM_INSERT)
	
	If lOk .And. (Empty(M->ER_NUMCHK) .Or. (!Empty(cValid) .And. !((&cValid)))) 
		Help(2, "CHEQUE", "Número do cheque "+ M->ER_NUMCHK + " incorreto ou já existe para o Banco/agência/conta " +M->ER_BANCO+"/"+M->ER_AGENCIA+"/"+ M->ER_CONTA, "")
		lOk := .F.
	Endif
	
	M->ER_DTCHK		:= STOD(cValToChar(oDados[#"checkData"][#"date"]))
	cValid := FieldFunction(FieldDic('ER_DTCHK',SD_FVALID,"SER"),VM_INSERT)
	
	If lOk .And. (Empty(M->ER_DTCHK) .Or.  (!Empty(cValid) .And. !((&cValid))))
		Help(2, "CHEQUE", "Data do cheque inválida", "")
		lOk := .F.
	Endif
	
	If lOk .And. !Empty(Val(cValToChar(oDados[#"checkData"][#"value"])))
		M->ER_VALOR		:= Val(cValToChar(oDados[#"checkData"][#"value"]))
		cValid := FieldFunction(FieldDic('ER_VALOR',SD_FVALID,"SER"),VM_INSERT)
		If M->ER_VALOR <= 0 .Or. (!Empty(cValid) .And. !((&cValid)))
			Help(2,"CHEQUE", "Valor do cheque inválido", "")
			lOk := .F.
		Endif
	Endif	
	
	If lOk .And. !Empty(cValToChar(oDados[#"checkData"][#"personId"]))
		M->ER_PESSOA	:= Pad(cValToChar(oDados[#"checkData"][#"personId"]), Len(SER->ER_PESSOA))
		If !M020ValPessoa()
			Help(2, "CHEQUE", "Pessoa do cheque inválido")
			lOk := .F.
		Endif
	Endif
	
	If lOk .And. !Empty(cValToChar(oDados[#"checkData"][#"cityName"]))
		M->ER_CIDADE	:= cValToChar(oDados[#"checkData"][#"cityName"])
	Endif
		
	If lOk .And. !Empty(cValToChar(oDados[#"checkData"][#"payableTo"]))		
		M->ER_NOMINAL	:= cValToChar(oDados[#"checkData"][#"payableTo"])
	Endif	
	
	M->ER_HISTORI	:= cValToChar(oDados[#"checkData"][#"history"])
	lOk := lOk .And. M020TudoOk(,,,nOpcBx,aRecSE2, lRestCall)
	
Endif

If lOk .And. lGrvChq
	M->ER_DTBAIXA := If( nOpcBx<>1,CtoD(Space(08)), M->ER_DTCHK )
	M->ER_STATUS  := Alltrim(Str(nOpcBx))

	Begin Transaction
		lOk := M020GravaChk(aRecSE2,nOpcBx, lRestCall)
	End Transaction
	
	If nOpcImp == 1 .And. !lRestCall 
		M020ImpChk(cExtenso) // Imprime o Cheque
	EndIf
	
	M020ZeraMV() // Limpa variaveis
	
ElseIf lOk .And. !lGrvChq
	M020ImpChk(cExtenso) // Imprime o Cheque
EndIf

Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ M020ValPessoa                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Felipe Nunes de Toledo                   ³ Data ³ 21/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Valida a Pessoa                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SM1M020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M020ValPessoa()
Local lRet := .T.

If !Empty(M->ER_PESSOA)
	lRet := SA1->( MsSeek(xFilial("SA1")+M->ER_PESSOA) )
	If lRet
		M->ER_NOMINAL := Posicione("SA1",1,M->ER_PESSOA,"A1_NOME")
	EndIf
Else
	M->ER_NOMINAL := CriaVar("SER","ER_NOMINAL")
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³ M020GravaChk                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³Autor      ³ Felipe Nunes de Toledo                   ³ Data ³ 22/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Gravacao dos Cheques                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ M020TelaChk(nOpcBx,nOpcImp,aRecSE2,lGrvChq)				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ aRecSE2 = Vetor com Recno dos Titulos vinc. ao cheque      ³±±
±±³           ³ nOpcBx  = Opcao para status do cheque                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SM1M020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020GravaChk(aRecSE2,nOpcBx, lRestCall)
Local nCnt      := 0
Local bCampo    := {|nCPO| Field(nCPO) }
Local lContinua := .T.

Default lRestCall := .F.

For nCnt := 1 To Len(aRecSE2)
	SE2->( dbGoTo(aRecSE2[nCnt][1]) )
	If lContinua .And. (nOpcBx == 1)
		lContinua := M020GrvBX(M->ER_DTCHK , SE2->E2_SALDO, Nil, Nil, Nil, M->ER_BANCO, M->ER_AGENCIA ,M->ER_CONTA, M->ER_HISTORI, M->ER_DOC,,,, lRestCall)
	ElseIf !lContinua
		RollBack()
		Exit
	EndIf
	RecLock("SE2",.F.)
	SE2->E2_STATUS	:= Alltrim(Str(nOpcBx))
	SE2->E2_DOCCHK	:= M->ER_DOC
	MsUnlock() 
Next nCnt

If lContinua
	RecLock("SER",.T.)
	For nCnt := 1 To FCount()
		FieldPut(nCnt,M->&(EVAL(bCampo,nCnt)))
	Next nCnt
	SER->ER_FILIAL := xFilial("SER")
	SER->ER_TIPO   := "P"
	MsUnlock()

	PutMV("MV_CIDCHK",AllTrim(M->ER_CIDADE))

	ConfirmSx8()
EndIf

Return lContinua
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ M020TudoOk                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Felipe Nunes de Toledo                   ³ Data ³ 22/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Validacao na gravacao do cheque                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ M020TudoOk(oDoc,oCheque,oDtChq,nOpcBx)  				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ oDoc    = Obj. Get Ref. Numero do Documento                ³±±
±±³           ³ oCheque = Obj. Get Ref. Numero do Cheque                   ³±±
±±³           ³ oDtChq  = Obj. Get Ref. Data do Cheque                     ³±±
±±³           ³ nOpcBx  = Opcao para status do cheque                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SM1M020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M020TudoOk(oDoc,oCheque,oDtChq,nOpcBx,aRecSE2,lRestCall)
Local lRet     := .T.
Local aAreaF3  := SF3->( GetArea() )
Local nCnt     := 0

Default lRestCall := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida o preenchimento dos campos                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(M->ER_DOC) .Or. Empty(M->ER_BANCO) .Or. Empty(M->ER_AGENCIA) .Or. Empty(M->ER_CONTA) .Or. Empty(M->ER_NUMCHK) ;
.Or. Empty(M->ER_DTCHK) .Or. Empty(M->ER_VALOR) .Or. Empty(M->ER_CIDADE)
	If lRestCall
		Help(2, "CHEQUE", STR0103)
	Else
		Aviso(STR0054,STR0103,{'Ok'}) //"Atenção"##"Existe(m) campo(s) obrigatório(s) não preenchido(s) !"
	Endif	
	lRet := .F.
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida o codigo do documento                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SER->( dbSetOrder(1) )
If lRet .And. SER->( MsSeek(xFilial("SER")+M->ER_DOC) ) 
	If lRestCall
		Help(2, "CHEQUE", STR0104+" '"+M->ER_DOC+"' "+STR0105+CHR(13)+CHR(10)+STR0106)
	Else
		Aviso(STR0054,STR0104+" '"+M->ER_DOC+"' "+STR0105+CHR(13)+CHR(10)+STR0106,{'Ok'}) //"Atenção"##"O Código do Documento"##"já existe."##"Favor alterar o Código do Documento !"
		oDoc:SetFocus()
	Endif	
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida o numero do cheque                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SER->( dbSetOrder(2) )
If lRet .And. SER->( MsSeek(xFilial("SER")+M->ER_NUMCHK+M->ER_BANCO+M->ER_AGENCIA+M->ER_CONTA) )
	If lRestCall
		Help(2, "CHEQUE", STR0107+" '"+AllTrim(M->ER_NUMCHK)+"' "+STR0108+CHR(13)+CHR(10)+STR0109)
	Else 
		Aviso(STR0054,STR0107+" '"+AllTrim(M->ER_NUMCHK)+"' "+STR0108+CHR(13)+CHR(10)+STR0109,{'Ok'})	 //"Atenção"##"O número do Cheque"##"já foi utilizado para o Bco/Ag/Cta informado."##"Favor verificar o número do Cheque !"
		oCheque:SetFocus()
	Endif	
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida se o titulo ja possui cheque ou ja foi baixado        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCnt := 1 To Len(aRecSE2)
	SE2->( dbGoTo(aRecSE2[nCnt][1]) )
	If (SE2->E2_SALDO == 0) .Or. !Empty(SE2->E2_STATUS)
		If lRestCall
			SMTHROW TYPE "INVALIDREQUEST" ERROR STR0121+"' "+SE2->E2_NUM+"/"+SE2->E2_PARCELA+"' "+STR0122
		Else
			Final(STR0121+"' "+SE2->E2_NUM+"/"+SE2->E2_PARCELA+"' "+STR0122) //"O Título/Parcela"##" já baixado ou com cheque gerado"
		Endif	
   	EndIf
Next nCnt

If lRet .And. (nOpcBx == 1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida a data do pagamento                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M->ER_DTCHK < CtoD("01/01/80") .Or. M->ER_DTCHK > dDataBase()
		Eval( { || HELP(2,"DATPAG",STR0048+DTOC(M->ER_DTCHK),STR0047), .F. } )
		If !lRestCall
			oDtChq:SetFocus()
		Endif	
		lRet := .F.
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe um registro no SM2 com as taxas da moeda do dia ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. cPaisLoc != "BRA"
		SM2->(DbSetOrder(1))
		If !SM2->(SMSeek(xFilial("SM2")+DToS(M->ER_DTCHK))) .And. !Empty(GetMv("MV_MOEDA2"))
			HELP(2,"TAXAMD",STR0040+DTOC(M->ER_DTCHK),STR0041) //"As taxas das moedas nao estao cadastradas para o dia "###"Acesse o cadastro de moedas e indique a taxa."
			lRet := .F.
		EndIf
	 EndIf
EndIf

RestArea( aAreaF3 )               
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³ M020GrvBX                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³Autor      ³ Felipe Nunes de Toledo                   ³ Data ³ 26/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Gravacao da Baixa do Titulo a Pagar                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ M020GrvBX(dDataPag, nValPag, nValMov, nDesc, nJuros,; 	   ³±±
±±³           ³ cCodBco,cAgencia,cConta, cHist, cCheque, nMoeda)  		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ dDataPag = Data do Pagamento                               ³±±
±±³           ³ nValPag  = Valor do Pagamento                              ³±±
±±³           ³ nValMov  = Valor do Movimento                              ³±±
±±³           ³ nDesc    = Valor do Desconto                               ³±±
±±³           ³ nJuros   = Valor do Juros                                  ³±±
±±³           ³ cCodBco  = Codigo do Banco                                 ³±±
±±³           ³ cAgencia = Codigo da Agencia                               ³±±
±±³           ³ cConta   = Codigo da Conta                                 ³±±
±±³           ³ cHist    = Historico do Movimento                          ³±±
±±³           ³ cCheque  = Codigo do Cheque                                ³±±
±±³           ³ nMoeda   = Numero da Moeda                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SM1M020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020GrvBX(dDataPag, nValPag, nValMov, nDesc, nJuros, cCodBco, cAgencia, cConta, cHist, cCheque, nMoeda, cCodLP, nSldAbat, lRestCall, lBxCheque)
Local lRet      := .T.
Local cMoedaBco := "1"
Local nDecsBco  := 2
Local nDecs1    := 2
Local cChave1 := ""
LOCAL cArquivo
LOCAL nTotal	:= 0
LOCAL nHdlPrv	:= 0		

PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}
PRIVATE cLote    := Posicione("SX5",1,"09FIN","X5_DESCRI")

Default nValMov   := nValPag
Default nDesc     := 0
Default nJuros    := 0
Default cHist     := ""
Default cCheque   := ""
Default nMoeda    := Max(Val(SE2->E2_MOEDA),1)
Default cCodLP    := ""
Default nSldAbat	:= 0
Default lRestCall := .F.
Default lBxCheque := .F.
//Valida a moeda do banco e a do titulo
If cPaisLoc != "BRA"
	SA6->(DbSetOrder(1))
   	If SA6->(SMSeek(xFilial("SA6")+cCodBco+cAgencia+cConta))
    	cMoedaBco := Str(Max(Val(SA6->A6_MOEDA),1),1)
        nDecsBco  := MsDecimais(cMoedaBco)
 	EndIf
    If SE2->E2_MOEDA != AllTrim(cMoedaBco)
    	If !lRestCall .And. MsgYesNo(STR0038+Chr(13)+STR0039) //"A moeda do titulo e a do banco sao diferentes. A baixa sera convertida para a moeda do banco."##"Confirma a baixa do titulo?"
     		lRet   := .T.
          	nDecs1 := MsDecimais("1")
		Else
			If lRestCall
				Help(2, "A moeda do titulo e a do banco sao diferentes. A baixa não sera efetuada")
			Endif 
       		lRet := .F.          
		EndIf   
	EndIf   
EndIf

RecLock("SE5",.T.)
SE5->E5_FILIAL    := xFilial("SE5")
SE5->E5_DATA		:= dDataPag
SE5->E5_CODCAT		:= SE2->E2_CODCAT
SE5->E5_BANCO		:= cCodBco
SE5->E5_AGENCIA		:= cAgencia
SE5->E5_CONTA		:= cConta
SE5->E5_RECPAG		:= Iif(SE2->E2_TIPO == MVPAGANT .Or. SE2->E2_TIPO == MVCPNEG, "R", "P")
SE5->E5_NUM   		:= SE2->E2_NUM
SE5->E5_PARCELA		:= SE2->E2_PARCELA
SE5->E5_TIPO		:= SE2->E2_TIPO
SE5->E5_PESSOA		:= SE2->E2_PESSOA
SE5->E5_HISTORI		:= cHist
SE5->E5_NUMCHEQ		:= cCheque
SE5->E5_JUROS		:= Round(xMoeda(nJuros,nMoeda,1,dDataPag,nDecs1+1),nDecs1)
SE5->E5_DESC		:= Round(xMoeda(nDesc,nMoeda,1,dDataPag,nDecs1+1),nDecs1)
SE5->E5_VALPAG		:= Round(xMoeda(nValMov,nMoeda,1,dDataPag,nDecs1+1),nDecs1)
SE5->E5_DTDIGIT		:= dDataBase()
SE5->E5_SERIE  		:= SE2->E2_SERIE
SE5->E5_MOVBCO		:= "1"
SE5->E5_VALIRRF 	:= Iif(SE2->E2_IRPAGO == "1",0,SE2->E2_VALIRRF)
If cPaisLoc != "BRA"
	SE5->E5_VALBCO	:= Round(xMoeda(nValMov,nMoeda,Val(cMoedaBco),dDataPag,nDecsBco+1),nDecsBco)			
EndIf
SE5->E5_FILORIG 	:= SE2->E2_FILORIG
SE5->E5_FLUXO		:= SE2->E2_FLUXO
SE5->E5_DTCRED	    := dDataPag
MsUnlock()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para Lan‡amento Contabil 						³
//³ por Daniel A.M. Moreira em 04/12/08         		³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cCodLP) .And. !lRestCall	
	nHdlPrv:=HeadProva(cLote,"SM1M020BX",cUsuario(),@cArquivo)
	nTotal+=DetProva(nHdlPrv,cCodLP,"SM1M020BX",cLote)
	RodaProva(nHdlPrv,nTotal)
	cChave1 := SE2->(E2_FILIAL+E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+E2_SERIE)
	CTB_Incl(cArquivo,nHdlPrv,3,cLote,Iif(Mv_Par01==1,.F.,.T.),.F.,,SE5->E5_DATA,,,,,"FIN",cChave1)
EndIf

RecLock("SE2",.F.)
SE2->E2_SALDO	:= SE2->E2_SALDO - nValPag - nSldAbat
If lBxCheque
	SE2->E2_SALCHEQ		:= SE2->E2_SALCHEQ - nValPag - nSldAbat
EndIf
SE2->E2_STATUS	:= If(SE2->E2_SALDO>0," ","1")
SE2->E2_BANCO   := 	cCodBco
SE2->E2_CONTA   := cConta
SE2->E2_AGENCIA := cAgencia
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indica se o valor do IRRF foi pago.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SE2->E2_SALDO <> 0 .And. nValPag >=SE2->E2_VALIRRF .And. SE2->E2_IRPAGO <> "1"
  	SE2->E2_IRPAGO := "1" //SIM
EndIf
MsUnlock()

//Se for subtítulo, atualizar saldo do pai
SmBxSubTit("SE2", - nValPag - nSldAbat)
 
//Baixa o titulo de abatimento
SumAbatFin(SE2->E2_NUM,SE2->E2_PARCELA,Val(SE2->E2_MOEDA),"S",,"SE2","->E2","BA")

			   
DbSelectArea("SE3")
SE3->( dbSetOrder(5) ) 
SE3->(SMSeek(xFilial("SE3")+SE2->E2_PESSOA+SE2->E2_NUM))  
While !SE3->(Eof()) .And. (SE3->E3_PESSOA+SE3->E3_NUMCOM==SE2->E2_PESSOA+SE2->E2_NUM) .And. SE3->E3_FILIAL == xFilial("SE3")
	If Empty(SE2->E2_SALDO) 
		RecLock("SE3",.F.,.T.)
		SE3->E3_DATA := SE5->E5_DATA
		MsUnLock()					 		
	EndIf 
	dbSelectarea("SE3")
	SE3->(dbSkip())	    
EndDo
		        
If cPaisLoc == "BRA"		    		    
	If SE2->E2_TIPO == "B" .Or. SE2->E2_TIPO == "P"
		SmAtuSalBco(cCodBco, cAgencia, cConta, dDataPag, nValMov, "+")
	Else
		SmAtuSalBco(cCodBco, cAgencia, cConta, dDataPag, nValMov, "-")
	EndIf
Else 
	SmAtuSalBco(cCodBco, cAgencia, cConta, dDataPag, SE5->E5_VALBCO, "-")		    
EndIf   
Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020CfgImp³ Autor ³ Felipe Nunes de Toledo ³ Data ³ 26/08/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exibe as opcoes de configuracao para impressao de cheque       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020CfgImp()
Local oDlg
Local oImpchq
Local oPortChq
Local nOpcA     := 0
Local aPortChq	:= {Space(4), "LPT1", "LPT2", "COM1", "COM2", "COM3", "COM4","COM5", "COM6"}
Local cImpChq   := Alltrim( GetMv("MV_MODECHK") )
Local cPortChq  := AllTrim( GetMv("MV_PORTCHK") )
Local aImpChq   := { Space(20),"BEMATECH DP10","BEMATECH DP20","BEMATECH MP40FI I","BEMATECH MP40FI II",;
                     "CHRONOS 31100","DARUMA FS2000 V1.00","DATAREGIS IF 375","DATAREGIS IF/2 V9.10",;
                     "ECF Emulator","ITAUTEC POS4000","PERTOCHEK CH","PERTOPAY","SCHALTER NSC 2.00",;
                     "SIGTRON FS2000","SWEDA 7000II V1.6","SWEDA IFS 9000 V1.0","SWEDA IFS 9000 V1.2",;
                     "SWEDA IFS II V1.00","SWEDA IFS II V1.01","SWEDA IFS II V1.5","SWEDA IFS V0.30",;
                     "UNISYS BR-40 3.10","URANO 2EFC 1.00","ZANTHUS IZ21","ZANTHUS IZ21 V03.51" }

DEFINE MSDIALOG oDlg TITLE STR0110 FROM 0,0 TO 150,294 PIXEL //"Impressora de Cheque"

	@ 05,005 TO 42,142 LABEL STR0111 OF oDlg PIXEL  // "Impressora"
	@ 12,012 SAY STR0112 SIZE 40,18 OF oDlg PIXEL // "Modelo"
	@ 22,012 COMBOBOX oImpchq VAR cImpChq ITEMS aImpChq ON CHANGE SMValImp(1,cImpChq,@cPortChq,oPortChq) SIZE 70,50 OF oDlg PIXEL

	@ 12,107 SAY STR0113 SIZE 25,18 OF oDlg PIXEL // Porta
	@ 22,107 COMBOBOX oPortChq VAR cPortChq ITEMS aPortChq VALID SMValImp(2,cImpChq,@cPortChq,oPortChq) WHEN If(Empty(cImpChq),(cPortChq:=Space(Len(cPortChq)),.F.),.T.) SIZE 28,50 OF oDlg PIXEL

	DEFINE SBUTTON FROM 50, 60 TYPE 1 ACTION ( nOpcA := 1, oDlg:End() ) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED

If nOpcA == 1
	PutMv( "MV_MODECHK", cImpChq  )
	PutMv( "MV_PORTCHK", cPortChq )
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SMValImp  ³ Autor ³ Felipe Nunes de Toledo ³ Data ³ 26/08/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validar os objetos de configuracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SMValImp(nCbo,cImp,cPorta,oPorta)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nCbo   - Qual o combo para ser validado:                       ³±±
±±³          ³           1 : Modelo                                          ³±±
±±³          ³           2 : Porta                                           ³±±
±±³          ³cImp   -   Periferico que esta sendo configurado               ³±±
±±³          ³cPorta -   Porta do periferico que esta sendo configurado      ³±±
±±³          ³oPorta -   Objeto da Porta do periferico que esta sendo conf.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SMValImp(nCbo,cImp,cPorta,oPorta)
Local lRet := .T.

If nCbo == 1
	If Empty(cImp)
		cPorta := Space(5)
		oPorta:Disable()
	Else
		oPorta:Enable()
	EndIf
EndIf

If nCbo == 2
	If !Empty(cImp) .And. Empty(cPorta)
		MsgInfo(STR0114+" "+cImp) //"Definir porta de Comunicacao para Impressora de Cheque "
		lRet := .F.
	EndIf
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020Comp  ³ Autor ³ Felipe Nunes de Toledo ³ Data ³ 26/08/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Compensacao do Cheque                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020Comp(cAlias,nReg,nOpc)
Local lCont := .T.
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)

Default lRestCall := .F.

If lRestCall
	If !Empty(oDados[#"checkNumber"])
		SER-> ( SMSeek(xFilial("SER")+oDados[#"checkNumber"]) )
	EndIf
EndIf

If Pertence("023",SER->ER_STATUS)
	If lRestCall .Or. MsgYesNo(STR0115+"'"+SER->ER_DOC+"'") //"Confirma a compensacao do Documento: "
		If SER->ER_DTCHK < CtoD("01/01/80")// .Or. SER->ER_DTCHK > dDataBase()
			Eval( { || HELP(2,"DATPAG",STR0048+DTOC(SER->ER_DTCHK),STR0047), .F. } )
			lCont := .F.
		EndIf

		If lCont .And. cPaisLoc != "BRA"
			SM2->(DbSetOrder(1))
			//Verifica se existe um registro no SM2 com as taxas da moeda do dia
			//Se o parametro MV_MOEDA2 nao estiver preenchido nao estah usando outras moedas
			If !SM2->(SMSeek(xFilial("SM2")+DToS(SER->ER_DTCHK))) .And. !Empty(GetMv("MV_MOEDA2"))
				HELP(2,"TAXAMD",STR0040+DTOC(SER->ER_DTCHK),STR0041) //"As taxas das moedas nao estao cadastradas para o dia "###"Acesse o cadastro de moedas e indique a taxa."
				lCont := .F.
			EndIf
		EndIf

		If lCont
			SE2->( dbSetOrder(9) )
			SE2->( MsSeek(xFilial("SE2")+SER->ER_DOC) )
			While !SE2->(Eof()) .And. (SE2->E2_DOCCHK == SER->ER_DOC) .And. SE2->E2_FILIAL == xFilial("SE2")
				M020GrvBX(dDataBase() , SE2->E2_SALDO, Nil, Nil, Nil, SER->ER_BANCO, SER->ER_AGENCIA ,SER->ER_CONTA, SER->ER_HISTORI, SER->ER_DOC)
				SE2->( dbSkip() )
			EndDo

			RecLock("SER",.F.)
			SER->ER_DTBAIXA := dDataBase()
			SER->ER_STATUS  := "1"
			MsUnlock() 
		EndIf
	
    EndIf
Else
	If lRestCall
		Help(2, "COMPENSA", STR0116)
		lCont := .F.
	Else
		Aviso(STR0054,STR0116,{'Ok'}) //"Atenção"##"Cheque já Compensado."
	Endif
EndIf

If lRestCall .And. lCont
	SmRestResponse('{"result" : "Cheque compensado com sucesso !"}')
Endif

Return lCont

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020Lib   ³ Autor ³ Felipe Nunes de Toledo ³ Data ³ 26/08/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Liberacao do Cheque                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020Lib(cAlias,nReg,nOpc)
Local lRet		 := .F.
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)

Default lRestCall := .F.

If Pertence("3",SER->ER_STATUS)
	If lRestCall .Or. MsgYesNo(STR0117+"'"+SER->ER_DOC+"'") //"Confirma a Liberacao do Documento: "
		SE2->( dbSetOrder(9) )
		SE2->( MsSeek(xFilial("SE2")+SER->ER_DOC) )
		While !SE2->(Eof()) .And. (SE2->E2_DOCCHK == SER->ER_DOC) .And. SE2->E2_FILIAL == xFilial("SE2")
			RecLock("SE2",.F.)
			SE2->E2_STATUS  := "2"
			MsUnlock() 	
			
			SE2->( dbSkip() )
		EndDo
		
		RecLock("SER",.F.)
		SER->ER_STATUS  := "2"
		MsUnlock() 
	EndIf
Else
	If lRestCall
		lRet := .F.
		Help(2, "LIBERA", STR0118)
	Else
		Aviso(STR0054,STR0118,{'Ok'}) //"Atenção"##"Cheque já Liberado."
	Endif	
EndIf

If lRestCall .And. lRet
	SmRestResponse('{"result" : "Cheque liberado com sucesso !"}')
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020ExChq ³ Autor ³ Felipe Nunes de Toledo ³ Data ³ 26/08/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza arquivos na exclusao do Cheque                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020ExChq()
Local nValor

dbSelectArea("SE2")
SE2->( dbSetOrder(9) )
If SE2->( MsSeek(xFilial("SE2")+ SER->ER_DOC ) )
	Begin Transaction
		While !SE2->(Eof()) .And. (SE2->E2_DOCCHK == SER->ER_DOC) .And. SE2->E2_FILIAL == xFilial("SE2")
			SE5->( dbSetOrder(3) )
			If SE5->( MsSeek(M020Filtro()) )
				If cPaisLoc == "BRA"	
					SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA , SE5->E5_CONTA , SE5->E5_DATA , SE5->E5_VALPAG , "+", SE5->E5_DTCRED)	
				Else
					SmAtuSalBco(SE5->E5_BANCO, SE5->E5_AGENCIA , SE5->E5_CONTA , SE5->E5_DATA , SE5->E5_VALBCO , "+", SE5->E5_DTCRED)	
				EndIf   	   
				RecLock("SE2",.F.)
				nValor := (xMoeda(SE5->E5_VALPAG,1,Val(SE2->E2_MOEDA),SE5->E5_DATA)+xMoeda(SE5->E5_VALIRRF,1,Val(SE2->E2_MOEDA),SE5->E5_DATA)+xMoeda(SE5->E5_DESC,1,Val(SE2->E2_MOEDA),SE5->E5_DATA)-xMoeda(SE5->E5_JUROS,1,Val(SE2->E2_MOEDA),SE5->E5_DATA))
				SE2->E2_SALDO  += nValor
				SE2->E2_STATUS := If(SE2->E2_SALDO>0," ","1")
				SE2->E2_DOCCHK := ""
				MsUnlock()
				SmBxSubTit("SE2", nValor)

				RecLock("SE5",.F.,.T.)
				dbDelete()
				MsUnlock() 
			
				SE3->( dbSetOrder(5) ) 
				SE3->(SMSeek(xFilial("SE3")+SE2->E2_PESSOA+SE2->E2_NUM))
				While !SE3->(Eof()) .And. (SE3->E3_PESSOA+SE3->E3_NUMCOM==SE2->E2_PESSOA+SE2->E2_NUM) .And. SE3->E3_FILIAL == xFilial("SE3")
					RecLock("SE3",.F.,.T.)
					SE3->E3_DATA := CTOD("")
					MsUnLock()					 		
			
					SE3->(dbSkip())	    
			    End
		   	Else                            	
				RecLock("SE2",.F.)
				SE2->E2_STATUS := If(SE2->E2_SALDO>0," ","1")
				SE2->E2_DOCCHK := ""
				MsUnlock()
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Necessario fazer um novo MsSeek ao invez do dbSkip, devido ao campo E2_DOCCHK ser "zerado", assim desposicionando a ordem correta³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SE2->( MsSeek(xFilial("SE2")+ SER->ER_DOC ) )
		EndDo
	End Transaction
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020ImpChk³ Autor ³ Impressao do Cheque    ³ Data ³ 26/08/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do Cheque                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³M020ImpChk(cExtenso)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cExtenso - Valor por Extenso                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020ImpChk(cExtenso)
Local nRet   := 0
Local cModel := GetMv("MV_MODECHK")
Local cPort  := GetMv("MV_PORTCHK")

Private nImpHnd := -1 //Handle da Impressora
Private nHnd    := -1 //Handle da DLL

If Empty(cModel) .Or. Empty(cPort)
	M020CfgImp()
	cModel := GetMv("MV_MODECHK")
	cPort  := GetMv("MV_PORTCHK")
EndIf

If !Empty(cModel) .And. !Empty(cPort)
	SmCHAbrir( cModel,cPort )
	nRet := SmCHImpr( M->ER_BANCO, M->ER_VALOR, AllTrim(cExtenso), AllTrim(M->ER_NOMINAL), AllTrim(M->ER_CIDADE), M->ER_DTCHK )
	SmCHFech( nImpHnd, cPort )
Else
	Aviso(STR0054,STR0120,{'Ok'}) //"Atenção"##"Nenhuma impressora foi selecionado"
EndIf

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ M020Print                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Felipe Nunes de Toledo                   ³ Data ³ 27/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao Avulsa de Cheques                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SM1M020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020Print()
Local nCnt   := 0
Local bCampo := {|nCPO| Field(nCPO) }

RegToMemory("SER",.T.)
dbSelectArea("SER")

For nCnt := 1 To FCount()
	M->&(EVAL(bCampo,nCnt)) := SER->&(EVAL(bCampo,nCnt)) 
Next nCnt

M020TelaChk(Nil,Nil,Nil,.F.)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020Inclu³ Autor ³ Marcelo Custodio       ³ Data ³ 26-09-2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a Inclusao do titulo a receber.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020Inclui(cAlias,cTitle,nOpc)

Local aUsuCta := Iif(GetMv("MV_LIMPAG")=="S",LimUsuCta(),{})
Local lRet := .T.
Local aButtons := {}
Local nOpcA 	:= 0
Local cAliasAux := Alias()
Local cChave1	:= ""
LOCAL cArquivo
LOCAL nTotal	:= 0
LOCAL nHdlPrv	:= 0		
LOCAL cPadrao	:= ""

PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}
PRIVATE cLote    := Posicione("SX5",1,"09FIN","X5_DESCRI")

Aadd( aButtons ,{ "CARGA"  ,{|| If(M1M020RaOk(3),M1M020Rate(3),) } ,STR0141 ,STR0142 }) //"Inclui Rateio"###"Rateio"

nOpcA := AxInclui(cAlias,cTitle,,,,"M020TudOk()","M020AxInc()",aButtons)

If nOpcA == 1 
	dbSelectArea("SE2")
	RecLock("SE2",.F.)
	SE2->E2_Origem := "SM1M020"
	MsUnLock()
	M1M020GrRa(3)
	
	//Retorna:
	//[1] - Limite Unitário
	//[2] - Limite Mensal
	//[3] - Valor de Cta no mês
					
	If Len(aUsuCta) > 0 .And. (aUsuCta[1][3]+SE2->E2_VALOR  > aUsuCta[1][2] .Or. SE2->E2_VALOR > aUsuCta[1][1])
		Reclock("SE2",.F.)
		SE2->E2_STATUS := "5" //Bloqueado
		MsUnlock()
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para Lan‡amento Contabil 						³
	//³ por Daniel A.M. Moreira em 04/12/08         		³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cPadrao:=SE2->E2_LanPad
	If !Empty(cPadrao)	
		nHdlPrv:=HeadProva(cLote,"SM1M010",cUsuario(),@cArquivo)
		nTotal+=DetProva(nHdlPrv,cPadrao,"SM1M010",cLote)
		RodaProva(nHdlPrv,nTotal)
		cChave1 := SE2->(E2_FILIAL+E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+E2_SERIE)
		CTB_Incl(cArquivo,nHdlPrv,3,cLote,Iif(Mv_Par01==1,.F.,.T.),.F.,,SE2->E2_EMISSAO,,,,,"FIN",cChave1)
	EndIf
EndIf

dbSelectArea(cAliasAux)
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020RatOk³ Autor ³ Jorge C. P. Cury       ³ Data ³ 05-03-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se é possível incluir rateio.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ5ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M020RaOk(nOPc)

Local lRetorno := (nOpc == 3 .Or. nOpc == 4)

If lRetorno/*
	If (nOpc <> 3 .And. Upper(AllTrim(SE2->E2_Origem)) <> Upper(AllTrim(FunName())))
		lRetorno := .F.
	EndIf*/
EndIf

Return lRetorno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020Rate ³ Autor ³ Jorge C. P. Cury       ³ Data ³ 05-03-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rateio do Contas a Pagar                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M020Rate(nOpc,lAltera,lVisual,lTela,nBase)

Local lRetorno  := .T.
Local cStrChave := ""

Default lALtera := .T.
Default lVisual := .F.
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
	cStrChave := M->E2_NUM+"/"+M->E2_PARCELA+"/"+M->E2_TIPO+"/"+M->E2_PESSOA+"/"+M->E2_SERIE
ElseIf nBase == 1
	cStrChave := SE2->(E2_NUM+"/"+E2_PARCELA+"/"+E2_TIPO+"/"+E2_PESSOA+"/"+E2_SERIE)
EndIf

lRetorno := NfeRatCC(aHeadSDE,aColsSDE,lAltera,,lVisual,nOPc,/*FunName()*/"SM1M020",cStrChave,.F.,lTela,nBase != 0)

If nOpc == 4
	lAtuRat := .T.
EndIf

Return lRetorno


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M020GrRa³ Autor ³ Jorge C. P. Cury      ³ Data ³ 05-03-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava o Rateio do Contas a pagar                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M1M020GrRa(nOPc, lForceDelete)
Local nxI, nxY, nxW, nxZ, nCont := 0
Local lGrvRat := .F.
Local cChave := SE2->(E2_NUM+E2_SERIE+E2_PESSOA+E2_TIPO+DToS(E2_EMISSAO)+E2_PARCELA+"SM1M020   "+Iif(Len(Alltrim(xFilial("SE2"))) == 4, E2_FILORIG, "") )
Local cAliasAux := Alias()
Default lForceDelete := .F.

If nOPc == 4 .Or. nOPc == 5 .Or. lForceDelete
	dbSelectArea("SDE")
	SDE->(DbSetOrder(3))
	If SDE->(SMSeek(xFilial("SDE")+cChave))	
		While !SDE->(Eof()) .And. xFilial("SDE") == SDE->DE_Filial .And.;
			cChave == SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_PARCITE+"SM1M020   "+Iif(Len(Alltrim(xFilial("SE2"))) == 4, DE_FILORIG, ""))
				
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
					SDE->DE_ORIGEM  := "SM1M020"
					SDE->DE_CUSTO1  := (SE2->E2_VALOR*(SDE->DE_PERC/100))
					SDE->DE_Item	 := StrZero(nCont,Len(SDE->DE_Item))
					SDE->DE_DOC		 := SE2->E2_NUM
					SDE->DE_TIPO	 := SE2->E2_TIPO
					SDE->DE_PESSOA	 := SE2->E2_PESSOA
					SDE->DE_SERIE	 := SE2->E2_SERIE
					SDE->DE_PARCITE := SE2->E2_PARCELA
					SDE->DE_EMISSAO := SE2->E2_EMISSAO
					SDE->DE_CODCAT  := SE2->E2_CODCAT
					SDE->DE_FILORIG := Iif(nOPc == 3,cFilAnt,SE2->E2_FILORIG) 
					MsUnLock()
					lGrvRat := .T.
			EndIf
		Next nxZ
	EndIf
		
	If lGrvRat
		dbSelectArea("SE2")
		RecLock("SE2",.F.)
		SE2->E2_Rateio := "S"
		MsUnLock()
	Else
		If nOPc == 5 .Or. Len(aColsSDE) == 0 		
			// Não Há rateios - Ajustar informação no Titulo
			dbSelectArea("SE2")
			RecLock("SE2",.F.)
			SE2->E2_Rateio := " "
			MsUnLock()
		EndIf
	EndIf
EndIf
     
dbSelectArea(cAliasAux)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M020RenegoºAutor  ³Fluvio              º Data ³  07/30/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Modulo de renegociacao que permite a renegociacao do        º±±
±±º          ³Lancamento Financeiro posicionado ou a renegociacao multiplaº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1M010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020Renego()
Local aAreas	:= GetAreas({"SA1", "SE2"})

Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)
Local oDlg, olblPes
Local oRadio
Local nRadio		:= 1
Local nOpcRen
Local lContinua	:= .T.
Local nSldAbat 	:= 0
Local nA
Local aTitulos
Local atitulo
Local cPessoAux 
Local cNomPeAux
Local lRet			:= .T.

Local cNumTit 
Local cParcel 
Local cTipTit 
Local cPesso  
Local cSeri   
Local cNumRen
Local oErr

Private aArqLan 	:= {}
Private cNomePes	:= Criavar("SA1","A1_NOME")
Private cCodPes	:= Criavar("SA1","A1_PESSOA")
Private lRenMult	:= .T.

TRY

	If lRestCall
	
		aTitulos := oDados[#"accountPayableIds"]
	
		For nA := 1 To len(aTitulos)
			aTitulo := SmParentKey(aTitulos[nA], 'accountsPayable')
			cNumTit := Pad(aTitulo[1], Len(SE2->E2_NUM))
			cParcel := Pad(aTitulo[2], Len(SE2->E2_PARCELA))
			cTipTit := Pad(aTitulo[3], Len(SE2->E2_TIPO))
			cPesso  := Pad(aTitulo[4], Len(SE2->E2_PESSOA))
			cSeri   := Pad(aTitulo[5], Len(SE2->E2_SERIE))
			
			//Armazena PESSOA do primeiro título da lista e Valida Pessoa
			If nA == 1
				cPessoAux = cPesso
				If ! Empty(cPessoAux)
					If SA1->(SMSeek(xFilial("SA1")+cPessoAux))
						cNomPeAux := SA1->A1_NOME
					Else
						SMTHROW TYPE "INVALIDREQUST" ERROR ("A pessoa deste título não existe ! Titulo : " + cNumTit + ' , Parcela : ' + cParcel + ' , Tipo : ' + cTipTit + ' , Pessoa : ' + cPesso + ' , Serie : ' + cSeri)
					EndIf
					cCodPes		:= cPessoAux
					cNomePes	:= cNomPeAux
				Endif
			Endif
			//Verifica se Título Existe
			SE2->(dbSetOrder(1))
			If SE2->(SMSeek(xfilial("SE2")+cNumTit+cParcel+cTipTit+cPesso+cSeri))
				
				//Valida o tipo do titulo, nao permitindo o processo para tipo especiais
				If ValTpEsp(SE2->E2_TIPO)
					SMTHROW TYPE "INVALIDREQUST" ERROR ("Típo inválido para Titulo : " + SE2->E2_NUM + ' , Parcela : ' + SE2->E2_PARCELA + ' , Tipo : ' + SE2->E2_TIPO + ' , Pessoa : ' + SE2->E2_PESSOA + ' , Serie : ' + SE2->E2_SERIE + " , Filial Origem : " + SE2->E2_FILORIG)
				EndIf
				
				//Verifica se Título já está num bordero
				If !Empty(SE2->E2_NUMBOR)
					SMTHROW TYPE "INVALIDREQUST" ERROR ("Este título esta no bordero: "+SE2->E2_NUMBOR+" e não pode ser renegociado.")
				EndIf
				
				// Verifica se PESSOA do próximo título é igual ao do primeiro título
				If SE2->E2_PESSOA <> cPessoAux
					SMTHROW TYPE "INVALIDREQUST" ERROR ("A pessoa do Título Anterior é diferente do Titulo : " + SE2->E2_NUM + ' , Parcela : ' + SE2->E2_PARCELA + ' , Tipo : ' + SE2->E2_TIPO + ' , Pessoa : ' + SE2->E2_PESSOA + ' , Serie : ' + SE2->E2_SERIE)
				Endif
				
				//Valida para nao considerar tipos especiais
				If ValTpEsp(SE2->E2_TIPO, .T.)
					SMTHROW TYPE "INVALIDREQUST" ERROR ("Típo inválido para Titulo : " + SE2->E2_NUM + ' , Parcela : ' + SE2->E2_PARCELA + ' , Tipo : ' + SE2->E2_TIPO + ' , Pessoa : ' + SE2->E2_PESSOA + ' , Serie : ' + SE2->E2_SERIE)
				EndIf
				
				//Verifica se título já foi baixado
				If SE2->E2_SALDO = 0 //nao pega baixado
					SMTHROW TYPE "INVALIDREQUST" ERROR ("Título inválido ja liquidado Titulo : " + SE2->E2_NUM + ' , Parcela : ' + SE2->E2_PARCELA + ' , Tipo : ' + SE2->E2_TIPO + ' , Pessoa : ' + SE2->E2_PESSOA + ' , Serie : ' + SE2->E2_SERIE + " , Filial Origem : " + SE2->E2_FILORIG)
				EndIf
				
				If Empty(oDados[#"paymentDate"]) .Or. ValType(oDados[#"paymentDate"]) != "C"
					SMTHROW TYPE "INVALIDREQUST" ERROR ("A data de pagamento não foi informada ou é inválida!")
				EndIf

				If Empty(oDados[#"paymentCondition"]) .Or. ValType(oDados[#"paymentDate"]) != "C"
					SMTHROW TYPE "INVALIDREQUST" ERROR ("A condição de pagamento não foi informada!")
				EndIf

				If Empty(oDados[#"category"]) .Or. ValType(oDados[#"paymentDate"]) != "C"
					SMTHROW TYPE "INVALIDREQUST" ERROR ("A categoria financeira não foi informada!")
				EndIf

				If SE2->E2_STATUS $ "5"
					Help(2,"M020TudOk",STR0162,STR0163)
					Return .F.
				EndIf
				
				//Verifica outras consistencias
				
			Else // TITULO NÃO EXISTE
				SMTHROW TYPE "INVALIDREQUST" ERROR ("Não existe o Titulo : " + SE2->E2_NUM + ' , Parcela : ' + SE2->E2_PARCELA + ' , Tipo : ' + SE2->E2_TIPO + ' , Pessoa : ' + SE2->E2_PESSOA + ' , Serie : ' + SE2->E2_SERIE + " , Filial Origem : " + SE2->E2_FILORIG)
			Endif
		Next nA
		lContinua := .T.
		nOpcRen := 2
	Else
		//Valida o tipo do titulo, nao permitindo o processo para tipo especiais
		If SE2->E2_TIPO != "0"
			If ValTpEsp(SE2->E2_TIPO)
				Return .F.
			EndIf                  
		EndIf
		If !Empty(SE2->E2_NUMBOR)
			Help(2,"BORDERO","Este título esta no bordero: "+SE2->E2_NUMBOR+" Não pode ser renegociado.","")
			Return .F.
		EndIf
		
		If SE2->E2_STATUS $ "5"
			Help(2,"M020TudOk",STR0162,STR0163)
			Return .F.
		EndIf
		
		DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
		DEFINE FONT oFont NAME "Arial" SIZE 0, -12
		DEFINE MSDIALOG oDlg FROM 70,1 TO 190,293 PIXEL TITLE OemToAnsi(STR0148)  //"Renegociar"
		
		@ 05, 07 TO 035,139 LABEL Iif(SE2->E2_STATUS <> "1",STR0149,STR0150)  OF oDlg PIXEL //"Escolha o Tipo de Renegociação"###"Tipo de Renegociação"
		
		//Aparece Pedido posicionado somente para Em aberto e Parcialmente
		If SE2->E2_STATUS <> "1" .And. SE2->E2_SALDO > 0
			@ 13,010 Radio oRadio VAR nRadio ITEMS OemToAnsi(STR0151)+SE2->E2_NUM,OemToAnsi(STR0152) 3D SIZE 100,10 OF oDlg PIXEL //"Lançamento Posicionado: "###"Renegociação Múltipla"
			nOpcRen := 1
		Else
			@ 13,010 Radio oRadio VAR nRadio ITEMS OemToAnsi(STR0152) 3D SIZE 100,10 OF oDlg PIXEL //"Renegociação Múltipla"
			nOpcRen := 2 // Somente Renegociacao Multipla
		EndIf
		
		@ 45, 073 Button OemToAnsi(STR0153) SIZE 33, 11 OF oDlg PIXEL   Action(lContinua := .F.,oDlg:End()) Font oDlg:oFont // "Cancelar"
		@ 45, 106 Button OemToAnsi(STR0154) SIZE 33, 11 OF oDlg PIXEL   Action(lContinua := .T.,oDlg:End()) Font oDlg:oFont // "OK"
		
		ACTIVATE MSDIALOG oDlg CENTERED 
	Endif
	
	If lContinua
		Do Case
		Case nOpcRen == 1
			If nRadio  == 1
				cCodPes	:=SE2->E2_PESSOA
				cNomePes	:=Posicione("SA1",1,SE2->E2_PESSOA,"A1_NOME")
				lRenMult	:=.F.
	
				//Busca valor do titulo de abatimento de tiver
				nSldAbat:= SumAbatFin( SE2->E2_NUM, SE2->E2_PARCELA, Val(SE2->E2_MOEDA), "S",, "SE2", "->E2")
		
				AADD(aArqLan,{	.T.,;
					SE2->E2_NUM,;
					SE2->E2_PARCELA,;
					SE2->E2_TIPO,;
					SE2->E2_SERIE,;
					SE2->E2_EMISSAO,;
					SE2->E2_VENCTO,;
					SE2->E2_VALOR,;
					SE2->E2_SALDO-nSldAbat,;
					"",; //cVEND1
					0,;  //nCOMIS1
					"",; //cVEND2
					0,;  //nCOMIS2				
					"",; //cVEND3
					0,;  //nCOMIS3
					0,;  //IMPST
					0})  //IMPIPI
					
				ParcelaRen(cCodPes,cNomePes,aArqLan,SE2->E2_SALDO-nSldAbat,lRenMult,"SE2",0)//,"",0,0)/*,"",0,"",0*/ //cVEND1,nCOMIS1,cVEND2,nCOMIS2,cVEND3,nCOMIS3
			ElseIf nRadio == 2
				lRet := RenegMult("SE2")
			EndIf		
		Case nOpcRen == 2
			lRet := RenegMult("SE2",lRestCall, oDados,cPessoAux,cNomPeAux,@cNumRen)
		End Case	
	EndIf

CATCH TO oErr
	RestAreas(aAreas)
	If Valtype(oErr) == "O"
		If IsUserError(oErr)
			SMHelp(2, "InvalidRequest", oErr:Description, "")
		Else
			ConOut(oErr:ErrorStack)
			SMTHROW TYPE "SERVERERROR" ERROR oErr:ErrorStack
		EndIf
	EndIf
	lRet := .F. 
ENDTRY

If lRestCall .And. lRet
   smRestResponse('{"result" : ' + SmTrimJson("Renegociação efetuada com sucesso. Titulo gerado: " + cNumRen) + '}') 
Endif

Return lRet


Function M020Libe
Local aPswret      := PswRet()
Local cAceLib
Local lContinua := .T.
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)

//Se está com novo patch de lib
If FindFunction("FWPoliceLoad")
	aPswret    := aPswret[2]
EndIf
cAceLib   := If (Len(aPswret) > 5, Substr(aPswret[5], IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",7,8),1),"N")

If !SE2->E2_STATUS $ "5"
	HELP(2,"VALIDA",STR0165,STR0163) //"Liberação permitida somente para Títulos Bloqueados."###"Verifique o Título Selecionado."
	lContinua:=.F.
EndIf

If !IsAdmin(cUsuario()) .And. lContinua .And. cAceLib == "N"
	HELP(2,"SEMACESSO",STR0166,STR0167) //"Usuário sem permissão para Liberar Títulos a Pagar"###"Contacte o Administrador do Sistema."
	lContinua:=.F.
EndIf

If lContinua
	If lRestCall .Or. Aviso("ATENCAO",STR0168,{STR0098,STR0099}) == 1 //"Confirma a Liberação do Título"###"Sim"###"Nao"
		Reclock("SE2",.F.)
		SE2->E2_STATUS := ""
		MsUnlock()
		SmRestResponse(' { "result": "Liberação de título efetuada com sucesso" }', .T.)
	EndIf
EndIf

Return lContinua





/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³M1020Tipo ³ Autor ³ Claudio Silva 		  ³ Data ³ 12/11/08 ³±±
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
Function M1020Tipo()
Local nOpca := 0
LOCAL lRetorna := .T.
LOCAL nRegistro
LOCAL oDlg
Local cTabTip:= Iif(cPaisLoc != "BRA","06","05")

dbSelectArea("SE2")
nRegistro:=Recno()
dbSetOrder(1)

dbSelectArea("SX5")
If !SMSeek(xFilial("SX5")+cTabTip+M->E2_TIPO)
	Help(2,"E2_TIPO",STR0181,STR0182) //"Tipo informado invalido."###"Verifique o Tipo informado no Título."
	lRetorna := .F.
ElseIf (M->E2_TIPO $ MVPAGANT)
		dbSelectArea("SE5")
		dbSetOrder(3)
		If SMSeek(xFilial("SE5")+M->E2_NUM+M->E2_PARCELA+M->E2_TIPO)
			Help(2,"PA_EXISTIU",STR0183,STR0182) //"Ja existe PA para o titulo."###"Verifique o Tipo informado no Título."
			lRetorna := .F.
		Endif
ElseIf (M->E2_TIPO $ MVCRPOS+"/"+MVCRNEG+"/"+MVNFSAI)
	Help(2,"E2_TIPO",STR0181,STR0182) //"Tipo informado invalido."###"Verifique o Tipo informado no Título."
	lRetorna := .F.
Else
	dbSelectArea("SE2")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se for abatimento, herda os dados do titulo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M->E2_TIPO $ MVABATIM .and. !Empty(M->E2_NUM)
		If GetRemoteType() == -1
			Help(2,"E1_TIPO","Não é permitida a inclusão de titulos de abatimento, exceto via interface","Verifique o Tipo informado no Título.")
			lRetorna := .F.
		Else
			If !(SMSeek(xFilial("SE2")+M->E2_NUM+M->E2_PARCELA))
				Help(2,"FA040TIT",STR0184,STR0185) //"Nao existe o titulo principal."###"Verifique a existencia do Titulo Principal."
				lRetorna:=.F.
			Endif
			dbGoTo(nRegistro)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso seja titulo de adiantamento, nao posso gerar tit.abatimento ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF lRetorna .AND. M->E2_TIPO $ MVABATIM
				dbSelectArea( "SE2" )			
				lRet := .F.
				IF SMSeek(xFilial("SE2")+ m->E2_num + m->E2_parcela )
					While !Eof() .and. SE2->(E2_FILIAL+E2_NUM+E2_PARCELA) == ;
									xFilial("SE2")+m->E2_num+m->E2_parcela
						If SE2->E2_TIPO $ MVABATIM+"/"+MVCPNEG+"/"+MVPAGANT
							dbSkip()
							Loop
						Else
							lRet := .T.
							nRegistro:= SE2->(Recno())
							Exit
						Endif
					Enddo
				Endif
				If !lRet
					Help(2,"FA040TITAB",STR0186,STR0187) //"Nao pode ser gerado titulo de abatimento."###"Verifique o Titulo Principal."
					dbGoTo(nRegistro)
					lRetorna:=.F.
				Endif							
			Endif
		Endif	
	EndIf
	If lRetorna .and. (SMSeek(xFilial("SE2")+m->E2_num+m->E2_parcela+m->E2_tipo+M->E2_PESSOA+M->E2_SERIE))
		Help(2,"FA040NUM",STR0188,STR0187) //"Titulo ja existente."###"Verifique o Titulo Principal."
		dbGoTo(nRegistro)
		lRetorna:=.F.
	Else
		dbGoTo(nRegistro)
	Endif
	If lRetorna .and. !(SE2->E2_TIPO) $ MVABATIM .and. m->E2_tipo $ MVABATIM .and. ;
		empty(m->E2_num) .and. SE2->E2_SALDO > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CASO SEJA TITULO DE ADIANTAMENTO, NAO POSSO GERAR TIT.ABATIMENTO ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M1020Herda()
		dbSelectArea("SE2")
		If (SMSeek(xFilial("SE2") + m->E2_num + m->E2_parcela + m->E2_tipo+M->E2_PESSOA+M->E2_SERIE))
			Help(2,"FA040NUM",STR0188,STR0187) //"Titulo ja existente."###"Verifique o Titulo Principal."
			m->E2_num := Space(6)
			dbGoTo(nRegistro)
			lRefresh	:= .T.
			lRetorna	:=.F.
		Endif
		dbSelectArea( "SE2" )			
		lRet := .F.

		//Verifico se os dados herdados nao pertencem a um titulo de adiantamento
		dbGoTo(nRegistro)
		IF SMSeek(xFilial("SE2")+ m->E2_num + m->E2_parcela )
			While !Eof() .and. SE2->(E2_FILIAL+E2_NUM+E2_PARCELA) == ;
							xFilial("SE2")+m->E2_num+m->E2_parcela
				If SE2->E2_TIPO $ MVABATIM+"/"+MVCPNEG+"/"+MVPAGANT
					dbSkip()
					Loop
				Else
					lRet := .T.
					Exit
				Endif
			Enddo
		Endif
		If !lRet
			Help(2,"FA040TITAB",STR0186,STR0187) //"Nao pode ser gerado titulo de abatimento."###"Verifique o Titulo Principal."
			dbGoTo(nRegistro)
			lRetorna:=.F.
		Endif
	EndIf
	If m->E2_tipo $ MVRECANT+"/"+MVCRNEG .and. lRetorna
		Help(2,"E2_TIPO",STR0181,STR0182) //"Tipo informado invalido."###"Verifique o Tipo informado no Título."
		lRetorna := .F.
	EndIf
EndIf

If M->E2_TIPO $ MVPAGANT .and. lRetorna .And. !(GetRemoteType() == -1)
	While .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mostra Get do Banco de Entrada								³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nOpca := 0

		DEFINE MSDIALOG oDlg FROM 10, 5 TO 26, 60 TITLE OemToAnsi(STR0189) // "LOCAL de Entrada"
		@	.3,1 TO 07.3,26 OF oDlg  
		// BANCO
		@	1.0,2 	Say OemToAnsi(STR0190) //"Banco :         "
		@	1.0,8  	MSGET oBcoAdt VAR cBancoAdt Valid CarregaSa6(@cBancoAdt) Of oDlg
		
		// --------------------------------------------------------------
		// Cria a consulta padrão para o objeto
		// --------------------------------------------------------------
		FstLookUp("SA6", cBancoAdt, oBcoAdt)

		// AGENCIA
		@	2.0,2 	Say OemToAnsi(STR0191) //"Agˆncia :       "
		@	2.0,8 	MSGET cAgenciaAdt 	Valid CarregaSa6(@cBancoAdt,@cAgenciaAdt) Of oDlg
		// CONTA
		@	3.0,2 	Say OemToAnsi(STR0192) //"Conta :         "
		@	3.0,8 	MSGET cNumCon Valid CarregaSa6(@cBancoAdt,@cAgenciaAdt,@cNumCon,,,.T.) Of oDlg
		// NUMERO CHEQUE
		@	4.0,2 	Say OemToAnsi(STR0198) //"N£m Cheque :"
		@	4.0,8 	MSGET cChequeAdt 			When (substr(cBancoAdt,1,2)!="CX") OF oDlg
		// HISTORICO
		@	5.0,2 	Say OemToAnsi(STR0199) //"Historico :"
		@	5.0,8 	MSGET cHistor		Picture "@S40"	SIZE 135, 10 OF oDlg

	   bAction := {||	nOpca:=1,;
	   Iif(!Empty(cBancoAdt).And.;
	   CarregaSa6(@cBancoAdt,@cAgenciaAdt,@cNumCon,,,.T.),;
	   oDlg:End(),;
	   nOpca:=0)}
	   
		DEFINE SBUTTON FROM 105,140.1 TYPE 1 ACTION ( Eval(bAction) ) ENABLE OF oDlg
		DEFINE SBUTTON FROM 105,180.1 TYPE 2 ACTION (nOpca := 2, oDlg:End() ) ENABLE OF oDlg

		ACTIVATE MSDIALOG oDlg
		If nOpca == 1
			lRetorna := .T.
			Exit
		ElseIf nOpca == 2
			cAgenciaAdt	:= CriaVar("SA6","A6_AGENCIA")
			cNumCon		:= CriaVar("SA6","A6_CONTA")
			cChequeAdt	:= CriaVar("SE5","E5_NUMCHEQ")
			cHistor		:= CriaVar("SE5","E5_HISTORI")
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
Function M1020Herda()
LOCAL cAlias := Alias()
LOCAL i,cCampo

dbSelectArea("SE2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera os dados do titulo original								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FOR i := 1 TO FCount()
	cCampo := Field(i)
	If cCampo $ "E2_NUM;E2_PARCELA;E2_PESSOA;E2_NOME;E2_SERIE;E2_CODCAT;E2_EMISSAO;E2_VENCTO;E2_VENCREA;E2_DESCRI;E2_MOEDA"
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
Function M020AxInc(cAlias)

Local nRecAtu	 := SE2->(RECNO())

dbSelectArea("SE2")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso seja um recebimento antecipado, ir 		³
//³ gerar uma movimenta‡„o banc ria.				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If E2_TIPO $ MVPAGANT

	Begin Transaction
		RecLock("SE5",.T.)
		SE5->E5_FILIAL		:= xFilial("SE5")
		SE5->E5_CODCAT		:= SE2->E2_CODCAT
		SE5->E5_BANCO		:=	cBancoAdt
		SE5->E5_AGENCIA		:=	cAgenciaAdt
		SE5->E5_CONTA		:=	cNumCon
		SE5->E5_DATA		:=	SE2->E2_EMISSAO
		SE5->E5_RECPAG		:= "P"
		SE5->E5_NUM			:= SE2->E2_NUM
		SE5->E5_PARCELA		:= SE2->E2_PARCELA
		SE5->E5_TIPO		:= SE2->E2_TIPO
		SE5->E5_PESSOA		:= SE2->E2_PESSOA
		SE5->E5_HISTORI	:= Iif(Empty(cHistor),"MOVIMENTO DE PAGAMENTO ANTECIPADO", cHistor)
		SE5->E5_NUMCHEQ		:= cChequeAdt
		SE5->E5_JUROS		:= 0
		SE5->E5_DESC		:= 0
		SE5->E5_VALPAG		:= SE2->E2_VALOR //Round(xMoeda(nValMov,nMoeda,1,dDataPag,nDecs1+1),nDecs1)
		SE5->E5_DTDIGIT		:= dDataBase()
		SE5->E5_SERIE		:= SE2->E2_SERIE
		SE5->E5_MOVBCO		:= "1"  
		SE5->E5_VALIRRF		:= 0
		If cPaisLoc != "BRA"
			SE5->E5_VALBCO	:= SE2->E2_VALOR //Round(xMoeda(nValMov,nMoeda,Val(cMoedaBco),dDataPag,nDecsBco+1),nDecsBco)
		EndIf
		SE5->E5_FILORIG	:= SE2->E2_FILORIG
		SE5->E5_FLUXO		:= "1" //"Sim"
		SE5->E5_DOCUMEN	:= ""
		SE5->E5_SEQ		   := ""
		SE5->E5_TIPODOC	:= "PA"
		SE5->E5_DTCRED	:=	SE2->E2_EMISSAO
		MsUnlock()

		If cPaisLoc == "BRA"
			SmAtuSalBco(cBancoAdt, cAgenciaAdt, cNumCon, SE5->E5_DATA, SE5->E5_VALPAG, "-")
		Else
			SmAtuSalBco(cBancoAdt, cAgenciaAdt, cNumCon, SE5->E5_DATA, SE5->E5_VALBCO, "-")
		EndIf
	End Transaction
EndIf

SE2->(dbGoto(nRecAtu))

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
Function M020AxDel(cAlias)

Local nRecAtu	:= SE2->(RECNO())
Local cSeek		:= ""

dbSelectArea("SE2")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso seja um recebimento antecipado, ira		³
//³ gerar uma movimenta‡„o banc ria.				³
// O Titulo continuara em aberto ate a compensacao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If E2_TIPO $ MVPAGANT

	Begin Transaction

		DbSelectArea("SE5")
		DbSetOrder(3) //E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE
		SMSeek(cSeek:= SE2->(E2_FILIAL+E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+"P"+E2_SERIE))
		If !Eof() .And. cSeek==E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE
			//Atualiza saldo da conta
			If cPaisLoc == "BRA"
				SmAtuSalBco(E5_BANCO, E5_AGENCIA, E5_CONTA, E5_DATA, E5_VALPAG, "+", SE5->E5_DTCRED)
			Else
				SmAtuSalBco(E5_BANCO, E5_AGENCIA, E5_CONTA, E5_DATA, E5_VALBCO, "+", SE5->E5_DTCRED)
			EndIf

			//Deleta movimento
			If RecLock("SE5",.F.)
				DbDelete()
				MsUnlock()
			EndIf
		EndIf

	End Transaction
EndIf

SE2->(dbGoto(nRecAtu))

Return



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³M020MCom³ Autor ³ Claudio Silva	  ³ Data ³ 12/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada rotina de compensacao de titulos           	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³                   													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA040																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M020MCom(cAlias,nReg,nOpc)
Local lRet := .F.

//Valida titulo de abatimento
If VALABATI(SE2->E2_TIPO, .T.)
	Return .F.
EndIf

If SE2->E2_SALDO == 0
	Help(2,,STR0193,) //"Nao é possível a Compensacao, pois o título ja foi totalmente baixado."
Else
	lRet := M090Comp(cAlias,nReg,nOpc)
EndIf

Return lRet



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³M020MEst³ Autor ³ Claudio Silva	  ³ Data ³ 12/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada rotina de estorno compensacao de titulos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³                    												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA040																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M020MEst(cAlias,nReg,nOpc)
Local lRet := .T.
Local aJson      := If(Type("__xDados") <> "U", __xDados, SmRestContent()) // Alessandro em 21/09/2015
Local lRestCall  := !( Empty(aJson) )
//Valida titulo de abatimento
If VALABATI(SE2->E2_TIPO, .T.)
	Return .F.
EndIf

If SE2->E2_SALDO == SE2->E2_VALOR
	lRet := .F.
	Help(2,,STR0194,) //"Nao é possível o Estorno da Compensacao, pois o título nao baixado."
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
±±³Fun‡…o	 ³M1020Val ³ Autor ³ Claudio Silva	        ³ Data ³ 22/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao Valor do titulo                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M1020Val          													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³         																     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M1020Val()

Local aAreaOld	:= GetArea()
Local aAreaSE2	:= SE2->(GetArea())
Local lRet		:= .T.
Local cSeek		:= ""

If (M->E2_TIPO == MVABATIM)

	dbSelectArea("SE2")
	dbSetOrder(1)
	SMSeek(cSeek:= xFilial("SE2") + m->E2_num + m->E2_parcela)
	While !Eof() .And. cSeek==E2_FILIAL+E2_NUM+E2_PARCELA
		If E2_TIPO == MVNFENT
			If (M->E2_VALOR > SE2->E2_VALOR)
				Help(2,"VALABAT",STR0195,STR0196,) //"Este titulo está agregado a outro título portando não poderá ser maior que o titulo principal."###"Informe o titulo de abatimento MENOR ou IGUAL ao título principal."
				lRet:= .F.
			EndIf
		EndIf
		
		DbSkip()
	EndDo

EndIf

RestArea(aAreaSE2)
RestArea(aAreaOld)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ExcPgtSE3  ºAutor  ³Fluvio             º Data ³  07/23/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui lançamento do Contas a Pagar para pagamento de      º±±
±±º          ³ comissão de vendedor.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM1M020                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ExcPgtSE3(cPessoa,nNumCom)

Local aAreaOld	:= GetArea()

DbSelectArea("SE3")
SE3->( dbSetOrder(5) ) 
SE3->(SMSeek(xFilial("SE3")+cPessoa+nNumCom)) 
While !SE3->(Eof()) .And. SE3->E3_FILIAL == xFilial("SE3")
	If SE3->E3_PESSOA+SE3->E3_NUMCOM==cPessoa+nNumCom 
		RecLock("SE3",.F.,.T.)
		SE3->E3_NUMCOM := ""
		MsUnLock()						
	EndIf 
	dbSelectarea("SE3")
	SE3->(dbSkip())	    
EndDo

RestArea(aAreaOld)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M020Visu ³ Autor ³Wellington A do Santos  ³ Data ³ 25/03/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Visualizacao do título                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M010                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M020Visu(cAlias,nReg,nOpc)
Local aButtons  := {}
Local nAxPrepare:= 0
Local cChave  := ""//xFilial("SDE")+SE2->(E2_NUM+E2_SERIE+E2_PESSOA+E2_TIPO+DToS(E2_EMISSAO))
PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}

If Upper(AllTrim(SE2->E2_Origem)) == Upper(AllTrim(FunName()))
	cChave  := xFilial("SDE")+SE2->(E2_NUM+E2_SERIE+E2_PESSOA+E2_TIPO+DToS(E2_EMISSAO)+E2_PARCELA)
ElseIf Upper(AllTrim(SE2->E2_Origem)) == "SM2M040"
	cChave  := xFilial("SDE")+SE2->(E2_NUM+E2_SERIE+E2_PESSOA+E2_TIPO+DToS(E2_EMISSAO))
Else
	cChave  := xFilial("SDE")+SE2->(E2_NUM+E2_SERIE+E2_PESSOA+E2_TIPO+DToS(E2_EMISSAO)+E2_PARCELA)
EndIf


Aadd( aButtons ,{ "CARGA"  ,{|| M1M020Rate(nOpc,.F./*lAltera*/,.T./*lVisual*/) } ,STR0141 ,STR0142 }) //"Inclui Rateio"###"Rateio"

//Inibido para apresentar corretamente o rateio na visualização do título.
//aColsSDE := Iif(SE2->E2_Rateio == "S",{{"001",CriaACols("SDE",aHeadSDE,.F.,cChave,1)}},{})

nAxPrepare:=AxPrepare(cAlias,STR0008,2,nOpc,,aButtons,,,,)

Return Nil 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M020Emis³ Autor³Guilherme Spadaccia     ³ Data ³ 21/06/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida data de emissão do título a receber                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function M1M020Emis()
Local lRet       := .T.

If !Empty(M->E2_VENCTO) 
	If !Empty(M->E2_EMISSAO) .And. M->E2_EMISSAO <= M->E2_VENCTO
		lRet := .T.
	Else
		Help(2,"NOEMISSAO",STR0209,STR0210)//"Data de emissão em branco ou maior que a data de vencimento"#Corrija o campo Emissão
		lRet := .F.
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M020Venc³ Autor³Guilherme Spadaccia     ³ Data ³ 21/06/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida data de vencimento do título a receber                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function M1M020Venc()  
Local lRet       := .T.
 
If M->E2_VENCTO < M->E2_EMISSAO
	Help(2,"NOVENCTO",STR0211,STR0212)//"Data de vencimento menor do que a data de emissão"#Corrija o campo Vencimento
	lRet := .F.
Else
	lRet := .T.
EndIf

Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M1M020Vcre³ Autor³Guilherme Spadaccia     ³ Data ³ 21/06/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida data de vencimento real do título a receber            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM1M020                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function M1M020Vcre()
Local lRet       := .T.
      
If M->E2_VENCREA < M->E2_EMISSAO
	Help(2,"NOVENREA",STR0213,STR0214)//"Data de vencimento real menor do que a data de emissão"#Corrija o campo Vencto. Real
	lRet := .F.
Else
	lRet := .T.
EndIf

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

Function M020AltObs(cAlias,nReg,nOpc)

Local aButtons := {}
Local aCpos    := {	"E2_OBSERV"}
Local lRet     := .T.
Local nOpcA    := 0

PRIVATE aColsSDE := {}

nOpcA := AxAltera(cAlias,nReg,4,aCpos,aCpos,"M020TudOk()",,aButtons)

Return lRet


/*/{Protheus.doc} CtPagF12
Chama o pergunte (F12) na rotina de Contas a Pagar.
@author Rafael Santos Machado
@since 08/10/2013
@version 1.0
/*/

Function CtPagF12()
Local cPerg := "M1M020"

Pergunte(cPerg,.T.)

Return

Function SmDadPgAnt(cAlias, nTipo)
Local cRet := ""
	PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI
	//Carrega variaveis com a definicao default dos tipos de titulos financeiro
	CarTpTit()

	If (cAlias)->&(Right(cAlias,2)+"_TIPO")$MVPAGANT+MVRECANT
		SE5->(DbSetOrder(3))
		If cAlias == 'SE2'
			SE5->(MsSeek(xFilial("SE5")+SE2->(E2_NUM+E2_PARCELA+E2_TIPO+E2_PESSOA+'P'+E2_SERIE)))
		Else
			SE5->(MsSeek(xFilial("SE5")+SE1->(E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+'R'+E1_SERIE)))
		Endif
	       
		If nTipo == 1
	   		cRet := SmRestKeyId({'SE5->E5_BANCO','SE5->E5_AGENCIA','SE5->E5_CONTA'})
	   	ElseIf nTipo == 2	
			cRet := SE5->E5_NUMCHEQ
		ElseIf nTipo == 3
			cRet := SE5->E5_HISTORI
		Endif
	Endif
			
Return cRet

Function VencOriE2(dVencto)
Local dData := dVencto
Local dVencOri
If IsincallStack("M020Inclui")
	dVencOri := dData
Else
	dVencOri := IIf(Empty(M->E2_VENCORI), dData, M->E2_VENCORI)
EndIf

Return dVencOri

/*/{Protheus.doc} ChqCtrE2
Exibe os cheques que estão vinculados com o título selecionado.
	
@author paulo.barbosa
@since 22/03/2017
@version 1.0
/*/
Function ChqCtrE2(cAlias,nReg,nOpc)
Local lRet       := .T.
Local aRotina  	:= 	{}

aRotina := 	{	{ STR0006, "SmE2Del29" , 4} , ; //"Excluir"
				{ STR0002, "SmE2Viw29" , 3} }   //"Visualizar"

dbSelectArea("Z29")
dbSetOrder(2)//Z29_FILIAL+Z29_NUM+Z29_PARCEL+Z29_TIPO+Z29_PESSOA+Z29_SERIE+Z29_FILORIG
Set Filter To &(Z29Filtro()) //Filtra cheques apenas do título posicionado
DBGoTop()
mBrowse("Z29",STR0235,aRotina)

Return lRet

/*/{Protheus.doc} Z29Filtro
Filtra Z29 para mostrar cheques vinculados ao titulo selecionado
	
@author paulo.barbosa
@since 22/03/2017
@version 1.0
/*/
Static Function Z29Filtro()
Return 	UnquotTran(	'Z29_FILIAL == ?xFilial("Z29")? .And. ' ;
				+	'Z29_NUM == ?SE2->E2_NUM? .And. ' ;
				+	'Z29_PARCEL == ?SE2->E2_PARCELA? .And. ' ;
				+	'Z29_TIPO == ?SE2->E2_TIPO? .And. ' ;
				+	'Z29_PESSOA == ?SE2->E2_PESSOA? .And. ' ;
				+	'Z29_RECPAG == "P" .And. ' ;
				+	'Z29_SERIE == ?SE2->E2_SERIE?')

/*/{Protheus.doc} SmE2Del29
Valida e deleta vínculo do título com o cheque

@author paulo.barbosa
@since 22/03/2017
@version 1.0
/*/
Function SmE2Del29()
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
		If oModelZ29:GetValue("Z29_NUM", nY) == SE2->E2_NUM .And. oModelZ29:GetValue("Z29_PARCEL", nY) == SE2->E2_PARCELA ;
			.And. oModelZ29:GetValue("Z29_TIPO", nY) == SE2->E2_TIPO .And. oModelZ29:GetValue("Z29_PESSOA", nY) == SE2->E2_PESSOA ;
			.And. oModelZ29:GetValue("Z29_SERIE", nY) == SE2->E2_SERIE .And. Empty(oModelZ29:GetValue("Z29_FILORI", nY))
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

/*/{Protheus.doc} SmE2Viw29
Visualiza o cheque selecionado

@author paulo.barbosa
@since 22/03/2017
@version 1.0
/*/
Function SmE2Viw29()
Local oView      := SmViewDef("Z28", FWLoadModel("SMCHEQUES"))
Local oModel     := oView:GetModel()

DbSelectArea("Z28")
DbSetOrder(1)
DbSeek(xFilial("Z28") + Z29->Z29_DOC)

FWExecView("Visualizar","SmCheques", MODEL_OPERATION_VIEW, , , , , , , , ,oModel)

Return
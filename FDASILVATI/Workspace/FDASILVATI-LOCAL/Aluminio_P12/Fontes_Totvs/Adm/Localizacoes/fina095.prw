#INCLUDE "FINA095.CH"
#INCLUDE "PROTHEUS.CH"

Static lFWCodFil := FindFunction("FWCodFil")
STATIC lMod2     := FindFunction("FinModProc")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ FINA095	³ Autor ³ Wagner Montenegro		³ Data ³ 30.09.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Controle de Cheques Emitidos e Cadastro de Talonário.	   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nenhum       											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Parametros³ Nenhum													   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINA095()
Local lFiltraBco  := GetNewPar("MV_FILTBCO","2") == "1"
Local cQuery := ""
Local aIndFil := {}
PRIVATE aButtons	:=	{}
Private cCadastro := STR0001
Private lInverte:=.F.
Private lGeraLanc:=.T.
Private aIndex		:= {}
Private bFiltraBrw
Private dIniDt380:= dDataBase
Private dFimDt380:= dDataBase
Private lIndice12 := .F.
Private lCtrlCheq :=.T.
Private cBco380	:=Criavar("EF_BANCO")
Private cAge380	:=Criavar("EF_AGENCIA")
Private cCta380	:=Criavar("EF_CONTA")
Private cCheq380	:=Criavar("EF_NUM")
Private cBcoDe 	:= cBco380
Private cBcoAte	:= cBco380
Private dDataDe 	:= dIniDt380
Private dDataAte 	:= dFimDt380
Private aUsoCH		:= {STR0002,STR0003}
Private cUsoCH		:=	aUsoCH[1]
Private cCondicao   := ""
PRIVATE aIndices		:=	{} //Array necessario para a funcao FilBrowse
PRIVATE bFilBrw := {|| }
PRIVATE cFil090
PRIVATE cFilter	:=	Nil
PRIVATE nIndTemp:=1
PRIVATE dDataLanc	:= dDataBase
PRIVATE cPadrao	:= "530"
PRIVATE cBordero	:= CriaVar("E2_NUMBOR")
PRIVATE cPortado	:= CriaVar("E2_PORTADO")
PRIVATE dVencIni	:= dDataBase
PRIVATE dVencFim	:= dDataBase
PRIVATE dBaixa		:= dDataBase
PRIVATE nJuros		:= 0
PRIVATE nCorrec	:= 0
PRIVATE cCtBaixa	:= GetMv("MV_CTBAIXA")
PRIVATE cMarca		:= GetMark()
PRIVATE cMarcaE2	:= GetMark()
PRIVATE cKey1, cIndexNew
PRIVATE nAcresc     := 0
PRIVATE nDecresc    := 0
PRIVATE cCodDiario	:= ""
PRIVATE cMoedBco	:= CriaVar( "E2_MOEDA" )
PRIVATE aRecNoSE2   := {}
Private cFilCxCtr :=Left(GetMv("MV_CXFIN"),3)+"/"+GetMv("MV_CARTEIR")+"/"+IsCxLoja()
Private aDados050 :={}
Private lAnular

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o n£mero do Lote                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cLote := "",lAltera	:=.F.
PRIVATE lFa380		:= ExistBlock("F380RECO",.F.,.F.)

/*
 * Verificação do processo que está configurado para ser utilizado no Módulo Financeiro (Argentina)
 */
If lMod2
	If !FinModProc()
		Return()
	EndIf
EndIf

Aadd(aButtons,{STR0004,{||FINC021(),STR0005,STR0004}})

Private aCampos := 	{ {STR0006,"EF_BANCO"		,"",00,00,""} ,; //"Banco"
				           {STR0007,"EF_AGENCIA"		,"",00,00,""} ,; //"Agencia"
				           {STR0008,"EF_CONTA"		,"",00,00,""} ,; //"Conta"
				           {STR0009,"EF_NUM"			,"",00,00,""} ,; //"Numero"
				           {STR0010,"EF_VALOR"		,"",00,00,""} ,; //"Valor"
				           {STR0011,"EF_DATA"			,"",00,00,""} ,; //"Emissao"
				           {STR0012,"EF_VENCTO"		,"",00,00,""} ,; //"Vencimento"
				           {STR0013,"EF_PREFIXO"		,"",00,00,""} ,; //"Prefixo"
				           {STR0014,"EF_TITULO"		,"",00,00,""} ,; //"Titulo"
				           {STR0015,"EF_PARCELA"		,"",00,00,""} ,; //"Parcela"
				           {STR0016,"EF_TIPO"			,"",00,00,""} ,; //"Tipo"
				           {STR0017,"EF_BENEF"		,"",00,00,""} }  //"Beneficente"

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock
Private aRotina := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega fun‡„o Pergunte                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey (VK_F12,{|a,b| AcessaPerg("FIN090",.T.)})
Pergunte("FIN090",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parƒmetros          ³
//³ mv_par01	Mostra Lan‡ Contabil               ³
//³ mv_par02   Aglutina Lancamentos               ³
//³ mv_par03   Contabiliza On-Line                ³
//³ mv_par04   Gera Cheque automaticamente        ³
//³ mv_par05   Ctb Bordero - Total/Por Bordero    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Chama a função pra verificar se o SXB está correto
//fa095AjSXB()
If (ExistBlock("F090BRW"))
	aCampos := ExecBlock("F090BRW",.F.,.F.,{aCampos})
Endif

dbSelectArea("SEF")
SEF->(dbSetOrder(1))
SEF->(DbGoTop())

cFilterBrw := "EF_FILIAL=='" +xFilial('SEF')+ "' .AND. EF_CART=='P'"

oBrowse := FWmBrowse():New()
oBrowse:SetAlias("SEF")
oBrowse:SetFields(aCampos)

oBrowse:AddLegend('EF_STATUS == "00" .AND. EMPTY(EF_RECONC) .AND. EF_LIBER <> "N"'	,'BR_BRANCO'	,STR0022) //"Não Usado"
oBrowse:AddLegend('EF_STATUS == "01" .AND. EMPTY(EF_RECONC)'						,'BR_AZUL'		,STR0023) //"Em Carteira"
oBrowse:AddLegend('EF_STATUS == "02" .AND. EMPTY(EF_RECONC)'						,'BR_AMARELO'	,STR0024) //"Pagamento Vinculado"
oBrowse:AddLegend('EF_STATUS == "03" .AND. EMPTY(EF_RECONC)'						,'BR_LARANJA'	,STR0025) //"Emitido"
oBrowse:AddLegend('EF_STATUS == "04" .AND. EMPTY(EF_RECONC)'						,'BR_VERDE'		,STR0026) //"Liquidado"
oBrowse:AddLegend('EF_STATUS == "05" .AND. EMPTY(EF_RECONC)'						,'BR_PRETO'		,STR0027) //"Anulado"
oBrowse:AddLegend('EF_STATUS == "06" .AND. EMPTY(EF_RECONC)'						,'BR_CINZA'		,STR0028) //"Substituído"
oBrowse:AddLegend('EF_STATUS == "07" .AND. EMPTY(EF_RECONC)'						,'BR_VERMELHO'	,STR0029) //"Devolvido"
oBrowse:AddLegend('EF_LIBER == "N"'													,'BR_VIOLETA'	,STR0038) //"Bloqueado"
oBrowse:AddLegend('EF_RECONC == "x"'												,'LIGHTBLU'		,STR0031) //"Conciliado"

If lFiltraBco
	SEF->(dbSetOrder(8))
	If A095Bco(@cFiltraBco)
		oBrowse:SetFilterDefault(cFilterBrw + " .And. " + cFiltraBco)
	EndIf
Else
	oBrowse:SetFilterDefault(cFilterBrw)
EndIf

oBrowse:Activate()
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ A095Compes ³ Autor ³ Wagner Montenegro	³ Data ³ 30.09.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Compensar Cheques, execuntado a função fA090Aut().		   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³ lExpL := A095Compes(cAlias,nReg,nOpcx)					   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Lógico       											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Equador.										   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A095Compes(cAlias,nReg,nOpcx)
Local lRet			:= .T.
Local aAreaSFE		:= SFE->(GetArea())
Local aPergs		:= {}

Private nModo		:= 1
Private cMarca		:= GetMark()
Private cPadrao		:= "530"
Private cCtBaixa	:= GetMv("MV_CTBAIXA")
Private bFilBrw		:= {|| }

If SEF->EF_LIBER == 'N'
	MSGALERT(STR0094) //"O cheque não pode ser alterado pois pertence a um talão que está bloqueado."
Else
	SX5->(dbSetOrder(1))
	SX5->(dbSeek(xFilial("SX5")+"09FIN"))
	cLote := IIF(SX5->(Found()),AllTrim(SX5->(X5DESCRI())),"FIN")
EndIf


AjustaSx1("FIN090    ",aPergs)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega fun‡„o Pergunte                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey (VK_F12,{|a,b| AcessaPerg("FIN090",.T.)})
Pergunte("FIN090",.F.)
lRet:=fA090Aut("SE2")
SetKey (VK_F12,NIL)
RestArea(aAreaSFE)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ A095Fluxo ³ Autor ³ Wagner Montenegro	³ Data ³ 30.09.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Consultar a rotina de Fluxo de Caixa.					   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³ A095Fluxo(cAlias,nReg,nOpcx)								   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Null		       											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Equador.										   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A095Fluxo(cAlias,nReg,nOpcx)
Local lRet		:= .T.
Local aAreaSFE:=SFE->(GetArea())

lRet:=FINC021()

RestArea(aAreaSFE)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ A095Emitir ³ Autor ³ Wagner Montenegro	³ Data ³ 30.09.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Imprimir cheques, execuntado o programa FINR480.			   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³ A095Emitir(cAlias,nReg,nOpcx)							   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Null       											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Equador.										   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A095Emitir(cAlias,nReg,nOpcx)
Local lRet		:= .T.
Local aAreaSFE	:=	SFE->(GetArea())

Private nModo	:= 1

lRet := FINR480()
RestArea(aAreaSFE)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ A095Anular ³ Autor ³ Wagner Montenegro	³ Data ³ 30.09.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Anular cheques, execuntado a função fA090Can().			   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³ A095Anular(cAlias,nReg,nOpcx,lAnular)					   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Null		       											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Equador.										   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A095Anular(cAlias,nReg,nOpcx,lAnular)
Local aAreaSFE		:= {}
Local aAreaSE2		:= {}
Local cKeySEF		:= ""
Local aPergs     	:= {}
Local aRegs		:= {}
Local cNumChq		:= ""
Local cCondAux	:= ""
Local lRet		 	:= .F.
Local aAreaSEF := SEF->(GetARea())
Local aArea:=GetArea()

Default lAnular 	:= .T.

Private nModo	 	:=	2
Private aMotivos 	:=	{}

aDados050 :={}

If Type("cCondicao") <> "U"
	cCondAux := cCondicao
EndIf

If SEF->EF_LIBER == 'N'
	MSGALERT(STR0094) //"O cheque não pode ser alterado pois pertence a um talão que está bloqueado."
	Return()
EndIf

SX5->(dbSetOrder(1))
SX5->(dbSeek(xFilial("SX5")+"09FIN"))
cLote := IIF(SX5->(Found()),AllTrim(SX5->(X5DESCRI())),"FIN")

If SEF->EF_STATUS $ "00/01/02/03/04"

	//Controle de Conciliação bancária
	If cPaisLoc $ "ARG" .And. FindFunction("F472VldConc")

		aAdd(aRegs,{SEF->EF_PREFIXO,SEF->EF_NUM,SEF->EF_PARCELA,SEF->EF_TIPO,SEF->EF_FORNECE,SEF->EF_LOJA,SEF->EF_BANCO,SEF->EF_AGENCIA,SEF->EF_CONTA})

		If F472VldConc(aRegs)
			MsgAlert(STR0107)
			If FunName() == "FINA095"
				SEF->(DbGoTop())
			EndIf
			Return
		EndIf

	EndIf

	If lAnular .And. !(SEF->EF_STATUS $ "04|00|01")  .And. FUNNAME()=="FINA095"
		If (cPaisLoc <> "ARG" .or. (cPaisLoc == "ARG" .and. Empty(SEF->EF_ORDPAGO))) .OR. ALLTRIM(SEF->EF_ORIGEM) == "FINA100"
			MsgAlert(STR0101) //"O cheque foi gerado pela movimentação bancária, e só pode ser cancelado pela mesma rotina"
		Else
			MsgAlert(STR0082) //"Para anular um cheque que não tenha sido ainda compensado, você deve acessar a rotina de cancelamento da Ordem de Pago.
		EndIf
		SEF->(DbGoTop())
		Return
	ElseIf !lAnular .And. !(SEF->EF_STATUS $ "04|00|01")  .And. FUNNAME()=="FINA095" .AND. !Empty(SEF->EF_ORDPAGO) 
		MsgAlert(STR0114,"")
		SEF->(DbGoTop())
		Return
	EndIf

	aAreaSFE	:=	SFE->(GetArea())
	aAreaSE2	:=	SE2->(GetArea())
	SX5->(DbSeek(xFilial("SX5")+"G0"))
	While !SX5->(Eof()) .and. SX5->X5_FILIAL==xFilial("SX5") .and. SX5->X5_TABELA=="G0"
		Aadd(aMotivos,Trim(SX5->X5_CHAVE)+" - "+Capital(Trim(SX5->X5_DESCRI)))
		SX5->(DbSkip())
	Enddo
	AjustaSx1("FIN090    ",aPergs)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega fun‡„o Pergunte                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetKey (VK_F12,{|a,b| AcessaPerg("FIN090",.T.)})
	Pergunte("FIN090",.F.)
	SE2->(DbSetOrder(1))
	If cPaisLoc=="ARG"
		cNumChq	:= ""
		cNumChq	:= FA95NUMTIT(SEF->EF_NUM,SEF->EF_TITULO,SEF->EF_FORNECE, SEF->EF_LOJA,!Empty(SEF->EF_ORDPAGO),SEF->EF_BANCO,SEF->EF_CONTA,SEF->EF_AGENCIA)
		If SE2->(DbSeek(xFilial("SE2")+SEF->EF_PREFIXO+cNumChq))
			lRet:=fa090Can("SE2",SE2->(Recno()),nOpcx,aMotivos,lAnular)
		Else
			If SEF->EF_STATUS=="00" .AND. lAnular
				lRet:=fa090Can("SE2",SE2->(Recno()),nOpcx,aMotivos,lAnular)
			Endif
		Endif
	Else
		If SE2->(DbSeek(xFilial("SE2")+SEF->EF_PREFIXO+SEF->EF_TITULO))
			cKeySEF:=SEF->EF_BANCO+SEF->EF_AGENCIA+SEF->EF_CONTA+SEF->EF_PREFIXO+SEF->EF_NUM+SEF->EF_TIPO+SUBSTR(SEF->EF_TITULO,1,TamSX3("E2_ORDPAGO")[1])
			While !SE2->(EOF()) .AND. (SE2->E2_ORDPAGO==SUBSTR(SEF->EF_TITULO,1,TamSX3("E2_ORDPAGO")[1]))
				If cKeySEF==(SE2->E2_BCOCHQ+SE2->E2_AGECHQ+SE2->E2_CTACHQ+SE2->E2_PREFIXO+SUBSTR(SE2->E2_NUMBCO,1,TamSX3("EF_NUM")[1])+SE2->E2_TIPO+SE2->E2_ORDPAGO)
					lRet:=.T.
					Exit
				Endif
				SE2->(DbSkip())
			Enddo
			If lRet
				lRet:=fa090Can("SE2",SE2->(Recno()),nOpcx,aMotivos,lAnular)
			Else
				//MsgAlert(STR0019) //"Registro não encontrado!"
			Endif
		ElseIf cPaisLoc=="EQU"
			SE2->(DbSetOrder(RETORDEM("SE2","E2_FILIAL+E2_ORDPAGO")))
			If SE2->(DbSeek(xFilial("SE2")+SEF->EF_TITULO))
				Do while !SE2->(EOF()).And. AllTrim(SE2->E2_ORDPAGO)==AllTrim(SEF->EF_TITULO)
					If AllTrim(SE2->E2_PREFIXO) ==  "CH"
						cKeySEF:=SEF->EF_BANCO+SEF->EF_AGENCIA+SEF->EF_CONTA+SEF->EF_PREFIXO+SEF->EF_NUM+SEF->EF_TIPO+SUBSTR(SEF->EF_TITULO,1,TamSX3("E2_ORDPAGO")[1])
						While !SE2->(EOF()) .AND. (SE2->E2_ORDPAGO==SUBSTR(SEF->EF_TITULO,1,TamSX3("E2_ORDPAGO")[1]))
							If cKeySEF==(SE2->E2_BCOCHQ+SE2->E2_AGECHQ+SE2->E2_CTACHQ+SE2->E2_PREFIXO+SUBSTR(SE2->E2_NUMBCO,1,TamSX3("EF_NUM")[1])+SE2->E2_TIPO+SE2->E2_ORDPAGO)
								lRet:=.T.
								Exit
							Endif
							SE2->(DbSkip())
						Enddo
					EndIf
					SE2->(DBSkip())
				Enddo
				If lRet
					lRet:=fa090Can("SE2",SE2->(Recno()),nOpcx,aMotivos,lAnular)
				Else
					//MsgAlert(STR0019) //"Registro não encontrado!"
				Endif
	   		EndIf
		Else
			If SEF->EF_STATUS=="00" .AND. lAnular
				lRet:=fa090Can("SE2",SE2->(Recno()),nOpcx,aMotivos,lAnular)
			Else
				//MsgAlert(STR0019) //"Registro não encontrado!"
			Endif
		Endif
	Endif
	SetKey (VK_F12,NIL)
	RestArea(aAreaSE2)
	RestArea(aAreaSFE)
Elseif SEF->EF_STATUS=="05"
	MSGALERT(STR0020) //"Este cheque já está cancelado!"
Elseif SEF->EF_STATUS=="06"
	MSGALERT(STR0021) //"Este cheque foi substituido!"
ElseIf SEF->EF_STATUS == "07"
	MSGALERT(STR0089) //"Este cheque foi devolvido!"
Endif
If cPaisLoc $ "EQU|DOM|ARG" .AND. FUNNAME()=="FINA095"
	If !Empty(cCondAux)
		cCondicao := cCondAux
	EndIf
EndIf
RestArea(aAreaSEF)
RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ fA095Legen ³ Autor ³ Wagner Montenegro	³ Data ³ 30.09.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Legenda do Controle de Cheques.							   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³ fA095Legen(cAlias,nReg,nOpcx)							   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Null		       											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Equador.										   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa095Legen(cAlias,nReg)
Local aLegenda := { 	{"BR_BRANCO"	,STR0022},; //"Não Usado" 		//01
							{"BR_AZUL"		,STR0023},; //"Em Carteira" 	//02
							{"BR_AMARELO"	,STR0024},; //"Pagamento Vinculado"	//03
							{"BR_LARANJA"	,STR0025},; //"Emitido"   		//04
							{"BR_VERDE"		,STR0026},; //"Liquidado"   	//05
							{"BR_PRETO"		,STR0027},; //"Anulado"   	 	//06
							{"BR_CINZA"		,STR0028},; //"Substituído"		//07
							{"BR_VERMELHO"	,STR0029},; //"Devolvido" 	 	//08
					{"BR_VIOLETA"	,STR0038},; //"Bloqueado"			//09
					{"LIGHTBLU"		,STR0031}}  //"Conciliado"	  		//10

	BrwLegenda(STR0032,STR0033,aLegenda) //"Controle de Cheques", "Legenda"
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ A095Bco	 ³ Autor ³ Wagner Montenegro	³ Data ³ 30.09.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Compensar Cheques, execuntado a função fA090Aut().		   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³ A095Bco()												   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Null		       											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Equador.										   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A095Bco()
Local nEspLarg	:= 0
Local nEspLin	:= 0
Local oDlg		:= Nil
Local oPanel	:= Nil
Local nOpca		:= 0
Local lRet		:= .F.
Local oBco380	:= Nil
Local oCBX		:= Nil

nEspLarg := 8
nEspLin  := 5
DEFINE MSDIALOG oDlg FROM 	143,145 TO 157,190 TITLE STR0006 //"Banco"
oDlg:lMaximized := .F.
oPanel := TPanel():New(00,00,'',oDlg,, .T., .T.,, ,00,00)
oPanel:Align := CONTROL_ALIGN_ALLCLIENT

@ 000+nEspLin,003+nEspLarg TO 073+nEspLin,163+nEspLarg OF oPanel  PIXEL
@ 011+nEspLin,010+nEspLarg SAY STR0006 SIZE 20, 7 OF oPanel PIXEL //"Banco:"
@ 009+nEspLin,045+nEspLarg MSGET cBco380 F3 "SA6" Picture "@!" ;
									Valid If((!Empty(cBco380)),CarregaSA6(@cBco380,@cAge380,@cCta380,.T.),Eval({||MsgAlert(STR0034),.F.})) ; //"Selecione o Banco."
									SIZE 17, 10 OF oPanel Hasbutton PIXEL

@ 026+nEspLin,010+nEspLarg SAY STR0007 SIZE 20, 7 OF oPanel PIXEL //"Agencia:"
@ 024+nEspLin,045+nEspLarg MSGET cAge380	Picture "@!" WHEN Empty(cBco380) .and. !Empty(cCta380) ;
									Valid If(nOpca<>0,CarregaSA6(@cBco380,@cAge380,,.T.),.T.) ;
									SIZE 32, 10 OF oPanel PIXEL
@ 026+nEspLin,085+nEspLarg SAY STR0008 SIZE 20, 7 OF oPanel PIXEL //"Conta:"
@ 024+nEspLin,105+nEspLarg MSGET cCta380	Picture PesqPict("SE8","E8_CONTA") WHEN Empty(cBco380) .and. !Empty(cAge380) ;
									Valid If(nOpca<>0,CarregaSA6(@cBco380,@cAge380,@cCta380,.T.),.T.) ;
									SIZE 47, 10 OF oPanel PIXEL

@ 042+nEspLin,010+nEspLarg SAY STR0035 SIZE 70, 07 OF oPanel PIXEL //"Selecionar Cheques : "

@ 040+nEspLin,065+nEspLarg COMBOBOX oCBX VAR cUsoCH ITEMS aUsoCH WHEN !Empty(cBco380) Valid AllwaysTrue() SIZE 50,50 OF oDlg PIXEL

@ 057+nEspLin,030+nEspLarg SAY STR0036 SIZE 20, 7 OF oPanel PIXEL //"De"
@ 056+nEspLin,045+nEspLarg MSGET dIniDt380 	Picture "99/99/99" When .T.;	//cUsoCH==aUsoCH[1] .and. !Empty(cBco380) ;
									VALID If(Empty(dFimDt380),If(Empty(dIniDt380), .F. , .T. ),If(!Empty(dIniDt380) .and. dIniDt380<=dFimDt380, .T. , .F. )) ;
									SIZE 45, 10 OF oPanel Hasbutton PIXEL

@ 058+nEspLin,095+nEspLarg SAY STR0037 SIZE 20, 7 OF oPanel PIXEL 	//"Até:"
@ 056+nEspLin,111+nEspLarg MSGET dFimDt380	Picture "99/99/99" When .T.;	//cUsoCH==aUsoCH[1] .and. !Empty(cBco380) ;
									VALID If(!Empty(dFimDt380) .and. dFimDt380 >= dIniDt380, .T. , .F.) ;
									SIZE 45, 10 OF oPanel Hasbutton PIXEL

DEFINE SBUTTON FROM 085, 120 TYPE 1 ENABLE ACTION (nOpca:=If(!Empty(cBco380),1,0),oDLg:End()) OF oPanel
DEFINE SBUTTON FROM 085, 150 TYPE 2 ENABLE ACTION oDlg:End() OF oPanel
ACTIVATE MSDIALOG oDlg CENTERED

If nOpca == 0 .Or. nOpca == 3
	oBrowse:DeleteFilter("FA095BCO")
	Return(lRet)
Endif

lRet	:=	.T.
cBcoDe 	:= cBco380
cBcoAte	:= cBco380
dDataDe 	:= dIniDt380
dDataAte := dFimDt380

cCondicao := "A095FilSEF('"+StrZero(ASCAN(aUsoCH,cUsoCH),1)+"')"

If !Empty(oBrowse:cFilterDefault)
	oBrowse:DeleteFilter("FA095BCO")
	oBrowse:AddFilter(STR0058,cCondicao,.T.,.T.,"SEF",,,"FA095BCO")
EndIf

SEF->(DbGoTop())
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ A095Talao ³ Autor ³ Wagner Montenegro	³ Data ³ 30.09.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Cadastra Novo Talonário de Cheques.						   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³ lExpL := A095Talao(cAlias,nReg,nOpcx)					   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Lógico       											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Equador.										   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A095Talao()
Local aArea         := GetArea()
Local aCbxStatus	:= {STR0038,STR0039} //"Bloqueado","Desbloqueado"
Local aCbxTipo	:= {}
Local cCbxStatus 	:= "2"
Local cCbxTipo      := "1"
Local cChFin		:= Criavar("FRE_SEQFIM")
Local cChIni		:= Criavar("FRE_SEQINI")
Local nQtd			:= 0
Local cTalao		:= "" //:= GetSX8Num("SA6","A6_TALAO",(cBco380+cAge380+cCta380))
Local cObsTalao		:= Criavar("FRE_OBSERV")
Local cPrefixo		:=	Criavar("FRE_PREFIX")
Local oBco380
Local oAge380
Local oCta380
Local oChFin
Local oChIni
Local oQtd
Local oTalao
Local oPrefixo
Local oObsTalao
Local lRet			:=	.F.
Local nOpca			:=	0
Local nX
Local cTipo := " "
Local cBco380	:=Criavar("EF_BANCO")
Local cAge380	:=Criavar("EF_AGENCIA")
Local cCta380	:=Criavar("EF_CONTA")
Local bChave	:= Nil
Private _oDlg				// Dialog Principal

If cPaisLoc $ "ARG" .And. AliasInDic("FJB") .And. AliasInDic("FJC") .And. AliasInDic("FJD")
	aCbxTipo := {STR0040,STR0109,STR0042,STR0108} //"Cheque Comum","Cheque Comum Eletrônico","Cheque Diferido","Cheque Diferido Eletrônico"
Else
	aCbxTipo := {STR0040,STR0041,STR0042} 			//"Cheque Comum","Cheque Eletrônico","Cheque Diferido"
EndIf

bChave := {|| cPrefixo := Criavar("FRE_PREFIX"), cChIni := Criavar("FRE_SEQINI"), cChFin := Criavar("FRE_SEQFIM"), .T.}

DEFINE MSDIALOG _oDlg TITLE STR0043 FROM 264,407 TO 513,858 PIXEL //"Cadastro de Talonário de Cheques"


@ 004,064 Say	STR0007	Size	021,008 	PIXEL	OF	_oDlg //"Agencia"
@ 004,129 Say	STR0008	Size	017,008  PIXEL	OF _oDlg //"Conta"
@ 005,005 Say	STR0006	Size	017,008 	PIXEL	OF _oDlg //"Banco"
@ 020,104 Say	STR0044	Size	040,008 	PIXEL OF _oDlg //"Tipo de Cheque"
@ 021,005 Say	STR0045	Size	030,008 	PIXEL OF _oDlg //"Talonário nº"
@ 036,005 Say	STR0046	Size	059,008  PIXEL OF _oDlg //"Quantidade de Cheques"
@ 036,125 Say	STR0013	Size	018,008	PIXEL OF _oDlg //"Prefixo"
@ 052,005 Say	STR0047	Size	028,008  PIXEL OF _oDlg //"Cheque de"
@ 052,115 Say	STR0048	Size	029,008  PIXEL OF _oDlg //"Cheque até"
@ 067,007 Say	STR0049	Size	031,008	PIXEL OF _oDlg //"Observação"
@ 084,006 Say	STR0050	Size	023,008  PIXEL OF _oDlg //"Situação"

@ 004,028 MsGet	oBco380		Var	 cBco380	F3 "SA6" Picture "@S4"  Valid CarregaSa6(@cBco380,@cAge380,@cCta380,.F.) .and. ExistCpo("SA6",cBco380+cAge380+cCta380) When If(Empty(cTalao),.T.,Eval({||cTalao:="",RollBackSX8(),.T.}))	Size	026,009	 PIXEL	OF	_oDlg
@ 004,092 MsGet	oAge380		Var	 cAge380	         Picture "@S5"	Valid CarregaSa6(@cBco380,@cAge380,@cCta380,.F.) .and. ExistCpo("SA6",cBco380+cAge380+cCta380) When .T.	Size	025,009	 PIXEL	OF	_oDlg
@ 004,153 MsGet	oCta380		Var	 cCta380		     Picture "@S10" Valid CarregaSa6(@cBco380,@cAge380,@cCta380,.F.) .and. ExistCpo("SA6",cBco380+cAge380+cCta380) When Eval({||cTalao:=GetSX8Num("SA6","A6_TALAO",(LTrim(cBco380)+LTrim(cAge380)+LTrim(cCta380))),.T.})   Size	    060,009	 PIXEL	OF	_oDlg
@ 020,044 MsGet	oTalao		Var 	cTalao		      Picture "@!"  Valid fa095VTalao(cBco380,cAge380,cCta380,aCbxTipo,cCbxTipo,cTalao) When .F.	Size	041,009  PIXEL  OF _oDlg

@ 020,152 ComboBox	cCbxTipo		Items aCbxTipo		Size	071,010	PIXEL OF _oDlg;
		VALID fa095VTipo(cBco380,cAge380,cCta380,aCbxTipo,cCbxTipo,cTalao)

@ 036,073 MsGet		oQtd			Var 	nQtd			When (nQtd==0) Picture	PesqPict("FRE","FRE_QTDCHE") Size	040,009 PIXEL OF _oDlg
@ 036,151 MsGet		oPrefixo		Var 	cPrefixo		Picture	PesqPict("FRE","FRE_PREFIX")	When	(nQtd > 0)	Valid A095VldPrx(cPrefixo)	Size	060,009	PIXEL OF _oDlg
@ 052,041 MsGet		oChIni		Var 	cChIni		Picture	PesqPict("FRE","FRE_SEQINI")	When	(nQtd > 0)	Valid	lCkTalao(cBco380,cAge380,cCta380,cPrefixo,nQtd,cChIni) .and. If( !Empty(cChIni), Eval({||cChIni:=StrZero( Val(cChIni), Len(FRE->FRE_SEQINI) ),cChFin:=StrZero( (Val(cChIni)+nQtd-1), Len(FRE->FRE_SEQFIM) ),.T.}),Eval({||MsgAlert(STR0053),.F.}) ) .And. Iif(A095VldPrx(cPrefixo,cChIni,cChFin),.T.,Eval(bChave)) Size	060,009	PIXEL OF _oDlg
@ 052,152 MsGet		oChFin		Var 	cChFin		When Empty(cBco380)	Size	060,009  PIXEL OF _oDlg
@ 067,041 MsGet		oObsTalao	Var	 cObsTalao	Size	171,009	PIXEL OF _oDlg
@ 084,041 ComboBox	cCbxStatus	Items	aCbxStatus	Size	051,010	PIXEL OF _oDlg
DEFINE SBUTTON FROM 102, 127 TYPE 1 ENABLE ACTION (nOpca:=If(!Empty(cBco380).and.nQtd>0,1,0),If(nQtd>0,_oDLg:End(),MsgAlert(STR0051))) //"Informe a quantidade de cheques do talonário."
DEFINE SBUTTON FROM 102, 175 TYPE 2 ENABLE ACTION _oDlg:End()

ACTIVATE MSDIALOG _oDlg CENTERED

If nOpca == 0 .Or. nOpca == 3
	RollBackSX8()
	Return(lRet)
Endif
If nOpca == 1
	If !Empty(cBco380) .And. !Empty(cAge380) .and.!Empty(cCta380) .And. nQtd > 0 .And. !Empty (cPrefixo) .And. !Empty (cChIni)
		cTipo := StrZero(ASCAN(aCbxTipo,cCbxTipo),1)
		FRE->(dbSetOrder(1))
		If ! FRE->(dbSeek(xFilial("FRE")+cBco380+cAge380+cCta380+cTipo+cTalao))
			BEGIN TRANSACTION
			RecLock("FRE",.T.)
			FRE->FRE_FILIAL	:=	xFilial("FRE")
			FRE->FRE_BANCO	:=	cBco380
			FRE->FRE_AGENCI 	:=	cAge380
			FRE->FRE_CONTA	:=	cCta380
			FRE->FRE_TIPO		:=	cTipo
			FRE->FRE_TALAO	:= cTalao
			FRE->FRE_PREFIX	:=	cPrefixo
			FRE->FRE_SEQINI	:=	cChIni
			FRE->FRE_SEQFIM	:=	cChFin
			FRE->FRE_DATA		:= dDataBase
			FRE->FRE_QTDCHE	:=	nQtd
			FRE->FRE_STATUS	:=	StrZero(ASCAN(aCbxStatus,cCbxStatus),1)
			FRE->FRE_OBSERV	:= cObsTalao
			FRE->(MSUnlock())
			SA6->(DbSetOrder(1))
			SA6->(DbSeek(xFilial("SA6")+cBco380+cAge380+cCta380))
			RecLock("SA6",.F.)
			SA6->A6_TALAO	:=	cTalao
			SA6->(MSUnlock())
			For nX := Val(cChIni) to Val(cChFin)
				RecLock("SEF",.T.)
				SEF->EF_FILIAL		:=	xFilial("SEF")
				SEF->EF_BANCO		:=	FRE->FRE_BANCO
				SEF->EF_AGENCIA	:=	FRE->FRE_AGENCI
				SEF->EF_CONTA		:=	FRE->FRE_CONTA
				SEF->EF_NUM			:=	StrZero(nX,TamSX3("FRE_SEQFIM")[1])
				SEF->EF_TALAO		:=	FRE->FRE_TALAO
				SEF->EF_CART		:=	"P"
				SEF->EF_PREFIXO	:=	FRE->FRE_PREFIX
				SEF->EF_TIPO		:=	"CH"
				SEF->EF_LIBER		:=	IF(FRE->FRE_STATUS=="1","N","S")
				SEF->EF_ORIGEM		:=	"FINA095"
				SEF->EF_STATUS		:=	"00"
				SEF->(MSUnlock())
			Next nX
			ConfirmSX8()
			END TRANSACTION
		EndIf
	Else
		Alert(STR0102 + CRLF + STR0103) //conta, quantidade de cheques ou prefixo digitado incorretamnte
		lRet := .F.
	EndIf
EndIf
RestArea(aArea)
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ lCkTalao	 ³ Autor ³ Wagner Montenegro	³ Data ³ 30.09.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Consiste prefixo e numeração de cheques existentes para o   ³±
±±³          ³ Talonário.                                                  ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³ lExpL:=A095Talao(cBco380,cCta380,cPrefixo, nSeq,nQtd,cChIni)³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Lógico       											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Equador.										   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function lCkTalao(cBco380,cAge380,cCta380,cPrefixo,nQtd,cChIni)
Local aAreaFRE	:=	GetArea()
Local lRet		:=	.T.
Local nDif		:=	0
FRE->(DbSetOrder(2))
IF FRE->(Dbseek(xFilial("FRE")+cBco380+cAge380+cCta380+cPrefixo))
	nDif	:=	Val(cChIni)-Val(FRE->FRE_SEQFIM)
	While !FRE->(EOF()) .and. (FRE->FRE_BANCO==cBco380 .and. FRE->FRE_AGENCI==cAge380 .and. FRE->FRE_CONTA==cCta380 .and. FRE->FRE_PREFIX==cPrefixo) .and. lRet
	   If Val(FRE->FRE_SEQFIM) >= Val(cChIni).and. cPaisLoc <> "ARG"
  			MsgAlert(STR0055) //"O numero de cheque informado já existe."
   			lRet	:=	.F.
   		Endif
   		nDif	:=	Val(cChIni)-Val(FRE->FRE_SEQFIM)
	   FRE->(DbSkip())
	Enddo
	If lRet .and. cPaisLoc <> "ARG"
		If nDif > 1
	   	MsgAlert(STR0056) //"O numero do cheque está fora da sequencia."
   	 	lRet	:=	.F.
	   Endif
	Endif
Endif
FRE->(RestArea(aAreaFRE))
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ A095FilSEF ³ Autor ³ Wagner Montenegro	³ Data ³ 30.09.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Consistir o filtro de cheques usado e não usados.		   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³ lExpL:=A095FilSEF(cCbx)									   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Lógico       											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Equador.										   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A095FilSEF(cCbx)
Local lRet := .F.
IF EF_FILIAL==xFilial('SEF') .AND. EF_CART=='P' .AND. EF_BANCO==cBco380 .AND. EF_AGENCIA==cAge380 .AND. EF_CONTA==cCta380
	If cCbx=="1"
		If DTOS(EF_DATA) >= DTOS(dIniDt380) .AND. DTOS(EF_DATA) <= DTOS(dFimDt380) .AND. EF_STATUS<>"00"
			lRet:=.T.
		Endif
	Else
		If EF_STATUS=="00" .OR. (EF_STATUS == "05" .AND. EF_VALOR==0)
			lRet:=.T.
		Endif
	Endif
Endif
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MenuDef() ³ Autor ³ Wagner Montenegro     ³ Data ³22/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³	  1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina := {{ STR0057	, 'AxPesqui()'     , 0 , 1 },; 					//"Buscar"
						{ STR0059   , 'A095Fluxo()' 	 , 0 , 4 },; 		//"Fluxo de Caixa"
						{ STR0058   , 'A095Bco()'		 , 0 , 3 },; 		//"Parametros"
						{ STR0064   , 'A095Emitir()' 	 , 0 , 6 },; 		//"Emitir"
						{ STR0060   , 'A095Compes()'	 , 0 , 4 },; 		//"Liquidar"
						{ STR0062   , 'A095Anular(,,,.T.)' 	 , 0 , 5 },; 	//"Anular"
						{ STR0083  , 'A095Anular(,,,.F.)' , 0 , 7 } ,; 		//"Substituir"
						{ STR0100   , 'fA095Devol',      0, 4 },;          //"Histórico do cheque"
						{ STR0080   , 'A095Talao()' 	 , 0 , 3 },; 		//"Talonário"
						{ STR0090   , 'fA095Bloq()' 	 , 0 , 8, ,.F. },; 	//"Bloquear/Desbloquear"
						{ STR0065   , 'fA095Legen(,1)' 	 , 0 , 6, ,.F. }} 	//"Legenda"


Return(aRotina)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Fa090Marca³ Autor ³ Wagner Montenegro		³ Data ³ 21/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Trata o valor	para marcar e desmarcar item					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Fa090Marca(ExpN1,ExpD1,ExpD2) 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA090																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Fa090Marca(cAlias,cMarca,aTitulos)
Local lBxTit := .T.
Local nAbat
Local nRec
Local cAliasAnt := Alias()
Local nY		:= 0

Private nValorMarca	:= 0 // Permitir alterar valor do titulo marcado no PE F090TIT

DEFAULT aTitulos := {}

If cPaisLoc <> "BRA"
	SCU->(DbSetOrder(2))
Endif
dbSelectArea(cAlias)
nRec	:= Recno()

//Rotina Normal (NAO Automatizada)
If Empty(aTitulos)
	DbGoTop()
	While !Eof()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso esteja ligado o controle de solicitacao de notas de credito e exista alguma ³
		//³ pendencia para este titulo                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisloc <> "BRA" .And. SuperGetMv('MV_SOLNCP') .And. SE2->E2_TIPO == MVNOTAFIS ;
	   	   .And. SCU->(MsSeek(xFilial()+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_NUM+SE2->E2_PREFIXO)).And. Empty(SCU->CU_NCRED)
			dbSkip()
			Loop
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ PONTO DE ENTRADA F090TIT                                      ³
		//³ Verifica se titulo pode ser marcado para baixa ou nÆo. Caso	³
		//³ tenha sido alterada a marca‡Æo do titulo, ExecBlock dever     ³
		//³ retornar .F., para nÆo haver altera‡Æo dos acumuladores de    ³
		//³ valores e numero de titulos.                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lBxTit := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso tenha integracao SIGAPFS e seja um titulo com natureza juridica sem rateio finalizado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Fa090Juri()
			lBxTit := .F.
		EndIf

		If (cAlias)->(MsRLock()) // Se conseguir travar o registro
			(cAlias)->E2_OK := cMarca
			nAbat := SumAbatPag(E2_PREFIXO, E2_NUM, E2_PARCELA, E2_FORNECE, E2_MOEDA, "V", E2_BAIXA, E2_LOJA)
			nValorMarca	:= xMoeda(E2_SALDO+fa080Juros()+E2_SDACRES-E2_SDDECRE-nAbat,SE2->E2_MOEDA,1,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
			If (ExistBlock("F090TIT"))
				lBxTit := ExecBlock("F090TIT",.F.,.F.,{nValorMarca})
			Endif
			If lBxTit
				nValor += nValorMarca
				nQtdTit	++
			Else
				(cAlias)->E2_OK := "  "
			Endif
		Endif
		(cAlias)->(dbSkip())
	EndDo
Else
	//Rotina Automatizada
	For nY := 1 to Len(aTitulos)

		(cAlias)->(dbGoto(aTitulos[nY]))

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso esteja ligado o controle de solicitacao de notas de credito e exista alguma ³
		//³ pendencia para este titulo                                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisloc <> "BRA" .And. SuperGetMv('MV_SOLNCP') .And. SE2->E2_TIPO == MVNOTAFIS ;
	   	   .And. SCU->(MsSeek(xFilial()+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_NUM+SE2->E2_PREFIXO)).And. Empty(SCU->CU_NCRED)
			Loop
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ PONTO DE ENTRADA F090TIT                                      ³
		//³ Verifica se titulo pode ser marcado para baixa ou nÆo. Caso	³
		//³ tenha sido alterada a marca‡Æo do titulo, ExecBlock dever     ³
		//³ retornar .F., para nÆo haver altera‡Æo dos acumuladores de    ³
		//³ valores e numero de titulos.                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lBxTit := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso tenha integracao SIGAPFS e seja um titulo com natureza juridica sem rateio finalizado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Fa090Juri()
			lBxTit := .F.
		EndIf

		If (cAlias)->(MsRLock()) // Se conseguir travar o registro
			(cAlias)->E2_OK := cMarca
			nAbat := SumAbatPag(E2_PREFIXO, E2_NUM, E2_PARCELA, E2_FORNECE, E2_MOEDA, "V", E2_BAIXA, E2_LOJA)
			nValorMarca	:= xMoeda(E2_SALDO+fa080Juros()+E2_SDACRES-E2_SDDECRE-nAbat,SE2->E2_MOEDA,1,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
			If (ExistBlock("F090TIT"))
				lBxTit := ExecBlock("F090TIT",.F.,.F.,{nValorMarca})
			Endif
			If lBxTit
				nValor += nValorMarca
				nQtdTit	++
			Else
				(cAlias)->E2_OK := "  "
			Endif
		Endif
	Next nY

Endif
dbGoto(nRec)
dbSelectArea(cAliasAnt)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ fA095Inverte ³ Autor ³ Wagner Montenegro	³ Data ³ 30.09.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Inverter a marca na seleção de registros.				   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³ fA095Inverte(cAliasSe2,cMarca,oValor,oQtda,lTodos,oMark)	   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Nil		       											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Equador.										   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Fa090Inverte(cAliasSe2,cMarca,oValor,oQtda,lTodos,oMark)

Local nReg 	  	  := (cAliasSE2)->(Recno())
Local nAbat := 0

Private nValorMarca	:= 0 // Permitir alterar valor do titulo marcado no PE F090TIT

DEFAULT lTodos  := .T.

dbSelectArea(cAliasSE2)
If lTodos
	DbGoTop()
Endif
While !lTodos .Or. !Eof()
	If (lTodos .And. SE2->(MsRLock())) .Or. !lTodos
		IF E2_OK == cMarca
			(cAliasSE2)->E2_OK	:= "  "
			(cAliasSE2)->(MsUnlock())
			nAbat 		:= SumAbatPag(E2_PREFIXO, E2_NUM, E2_PARCELA, E2_FORNECE, E2_MOEDA, "V", E2_BAIXA, E2_LOJA)
			nValor		-= xMoeda(E2_SALDO+fa080Juros()+E2_SDACRES-E2_SDDECRE-nAbat,SE2->E2_MOEDA,1,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
			nQtdTit		--
		Else
			lBxTit := .T.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso tenha integracao SIGAPFS e seja um titulo com natureza juridica sem rateio finalizado ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Fa090Juri()
				Help(" ",1,"F090JURI",, STR0088,1,0) // "Nao permite baixar titulos com rateio juridico incompleto"
				lBxTit := .F.
			EndIf
			(cAliasSE2)->E2_OK := cMarca
			nAbat := SumAbatPag(E2_PREFIXO, E2_NUM, E2_PARCELA, E2_FORNECE, E2_MOEDA, "V", E2_BAIXA, E2_LOJA)
			nValorMarca := xMoeda(E2_SALDO+fa080Juros()+E2_SDACRES-E2_SDDECRE-nAbat,SE2->E2_MOEDA,1,,,If(cPaisLoc=="BRA",SE2->E2_TXMOEDA,0))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ PONTO DE ENTRADA F090TIT                                      ³
			//³ Verifica se titulo pode ser marcado para baixa ou nÆo. Caso	³
			//³ tenha sido alterada a marca‡Æo do titulo, ExecBlock dever     ³
			//³ retornar .F., para nÆo haver altera‡Æo dos acumuladores de    ³
			//³ valores e numero de titulos.                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF (ExistBlock("F090TIT")) .and. !Empty(E2_OK)
				lBxTit := ExecBlock("F090TIT",.F.,.F.,{nValorMarca})
			Endif
			If lBxTit
				nValor += nValorMarca
				nQtdTit++
			Else
				(cAliasSE2)->E2_OK	:= "  "
			Endif

		Endif
	Endif
	If lTodos
		(cAliasSE2)->(dbSkip())
	Else
		Exit
	Endif
Enddo
(cAliasSE2)->(dbGoto(nReg))
oValor:Refresh()
oQtda:Refresh()
oMark:oBrowse:Refresh(.t.)
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ F090Vldbx³ Autor ³ Wagner Montenegro     ³ Data ³ 30/09/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida dados para baixa automática                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ F090VldBx()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gen‚rico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F090VldBx(nTipoBx,lBxCnab,cBco090,cAge090,cCta090,cMotBx,oDlg,cCheq090,cBord090I,cBord090F)
Local nX
Local lRet := .T.
Local lWhen

For nX := 1 To Len(oDlg:aControls)
	If ValType(oDlg:aControls[nX]) == "O" .And.;
		!Empty(oDlg:aControls[nX]:bValid)
		lWhen := Eval(oDlg:aControls[nX]:bWhen)
		// So valida a condicao Valid, se passou pela condicao When
		If ValType(lWhen) != "L" .Or. lWhen
			lRet:=Eval(oDlg:aControls[nX]:bValid)
			If ValType(lRet) != "L"
				lRet := .T.
			Endif
			If !lRet
				Help(" ",1,"F090Erro",,STR0066,1,0) // "Campos obrigatórios não preenchidos"+chr(13)+"ou com valores inválidos"
				Exit // Sai no primeiro campo invalido
			Endif
		Endif
	Endif
Next

If ExistBlock("F090TOK")
		lRet := ExecBlock("F090TOK",.F.,.F.,{cBcoDe,cBcoAte,cBco090,cAge090,cCta090,cCheq090,cBord090I,cBord090F })
Endif

If lRet .and. nTipoBx == 2 .and. mv_par04 == 2 .and. lBxCnab
	If !Empty(cLoteFin)
		lRet := CheckLote("P")
	Else
		lRet := .F.
	Endif
Endif

//Verifica a conta corrente e se a mesma não está bloqueada
NUMCHEQUE:=""
If lRet .and. MovBcoBx(cMotBx,.T.)
	If !CarregaSa6(@cBco090,@cAge090,@cCta090,.T.,,.T.)
		lRet := .F.
	EndIf

	// Nao permitir baixar em C/C com moeda <> de 1
	If FindFunction( "FXMultSld" ) .AND. FXMultSld() .AND. nTipoBx == 2
		DbSelectArea( "SA6" )
		SA6->( DbSetOrder( 1 ) )
		If SA6->( DbSeek( xFilial( "SA6" ) + cBco090 + cAge090 + cCta090 ) )
			If SA6->A6_MOEDA <> 1
				Help( " ", 1, "F090ErroBco",, STR0084,1,0) // "Não é permitida a baixa onde a conta corrente não utiliza moeda corrente do país"
				lRet := .F.
			EndIf
		EndIf
	EndIf
Endif
If lRet
	if !Empty(cCheq090) .And. Substr(cCheq090,1,1)#"*"
		NUMCHEQUE := cCheq090
	Endif
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fa095VTalao³ Autor ³ Lucas               ³ Data ³ 15/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar a existencia do Talonario de Cheques.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fa095VTalao(cBco380,cAge380,cCta380,cCbxTipo,cTalao)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fa095VTalao(cBco380,cAge380,cCta380,aCbxTipo,cCbxTipo,cTalao)
Local aArea := GetArea()
Local cTipo := StrZero(ASCAN(aCbxTipo,cCbxTipo),1)
Local lRet  := .T.

FRE->(dbSetOrder(1))
If FRE->(dbSeek(xFilial("FRE")+cBco380+cAge380+cCta380+cTipo+cTalao))
	MsgAlert(STR0085,STR0086)
	lRet := .F.
EndIf

RestArea(aArea)
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fa095VTipo ³ Autor ³ Lucas               ³ Data ³ 15/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar a existencia do Talonario de Cheques com o mesmo   ³±±
±±³          ³ Tipo.                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fa095VTipo(cBco380,cAge380,cCta380,aCbxTipo,cCbxTipo,cTalao)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fa095VTipo(cBco380,cAge380,cCta380,aCbxTipo,cCbxTipo,cTalao)
Local aArea := GetArea()
Local cTipo := StrZero(ASCAN(aCbxTipo,cCbxTipo),1)
Local lRet  := .T.

FRE->(dbSetOrder(1))
If FRE->(dbSeek(xFilial("FRE")+cBco380+cAge380+cCta380+cTipo+cTalao))
	MsgAlert(STR0087,STR0086)
	lRet := .F.
EndIf

RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fa095ASIX  ³ Autor ³ Lucas               ³ Data ³ 15/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajustar dicionario de indices, inclusão do indice 09 para  ³±±
±±³          ³ a tabela de cheques - SEF.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fa095ASIX(cAlias).                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fa095ASIX(cAlias)
//Local aArea := GetArea()
SIX->(dbSetOrder(1))
If !SIX->(dbSeek("SEF09"))
	RecLock("SIX",.T.)
	INDICE    := "SEF"
	ORDEM     := "9"
    CHAVE     := "EF_FILIAL+EF_BANCO+EF_AGENCIA+EF_CONTA+EF_TITULO"
    DESCRICAO := "Banco+Mostrador+Cuenta+Titulo"
    DESCSPA   := "Banco+Mostrador+Cuenta+Titulo"
    DESCENG   := "Banco+Mostrador+Cuenta+Titulo"
    NICKNAME  := "EQU09"
    PROPRI    := "S"
    SHOWPESQ  := "S"
    MsUnLock()
	//Abre a tabela
	dbSelectArea("SEF")
	dbCloseArea()
	ChkFile("SEF", .F.)
EndIf
//RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  IsCxLoja  ºAutor  ³Totvs		         º Data ³  02/12/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica Caixas                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA095                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IsCxLoja()
LOCAL cStringCX :=""
LOCAL cAlias := Alias()

dbSelectArea("SX5")
dbSeek(xFilial("SX5") + "23")

While !Eof() .and. X5_TABELA == "23"
	cStringCX+=Substr(X5_CHAVE,1,3)
	dbSkip()
	cStringCX+="/"
Enddo

dbSelectArea(cAlias)
Return cStringCX



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³ FA095Bloq³ Autor ³ Rodrigo Gimenes        ³ Data ³ 30.09.10 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³                                                             ³±
±±³          ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³              											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização República Dominicana							   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA095Bloq()

Local aArea         := GetArea()
Local oBco380
Local oAge380
Local oCta380
Local oTalao
Local aCbxStatus	:= {STR0038,STR0039} //"Bloqueado","Desbloqueado"
Local cStatus := '1'
Local lRet			:=	.F.
Local nOpca			:=	0
Local nX
Local cTipo 	:= Criavar("FRE_TIPO")
Local cBco380	:= Criavar("FRE_BANCO")
Local cAge380	:= Criavar("FRE_AGENCIA")
Local cCta380	:= Criavar("FRE_CONTA")
Local cTalao	:= Criavar("FRE_TALAO")
Local cFreStatus:= '1'

Private _oDlg				// Dialog Principal

//Ajusta a consulta FRE, verificando se existe descricao em espanhol e evitando a corrência de errorlog
fA095AjSXB()


DEFINE MSDIALOG _oDlg FROM	31,15 TO 240,300 TITLE  STR0092 PIXEL OF oMainWnd //  ""Bloquear/Desbloquear Talão"
@ 01, 002 TO 102, 142 LABEL  STR0091 OF _oDlg  PIXEL // ""Dados do Talão"
@ 012, 007 SAY  STR0045		SIZE 30,07 OF _oDlg PIXEL //"Fornec."
@ 010, 050 MSGET oTalao		Var	cTalao	F3 "FRE" Picture "@S8"  Size	041,009  PIXEL  OF _oDlg
@ 024, 007 SAY  STR0006		SIZE 40,07 OF _oDlg PIXEL //"Banco"
@ 022, 050 MSGET oBco380	Var	cBco380	Picture "@S4"  Valid CarregaSa6(@cBco380,@cAge380,@cCta380,.F.) .and. ExistCpo("SA6",cBco380+cAge380+cCta380)  When .F.SIZE 22,10 OF _oDlg PIXEL
@ 036, 007 SAY  STR0007		  	SIZE 39,07 OF _oDlg PIXEL //"Agˆncia"
@ 034, 050 MSGET oAge380 Var	cAge380	         Picture "@S5"	Valid CarregaSa6(@cBco380,@cAge380,@cCta380,.F.) .and. ExistCpo("SA6",cBco380+cAge380+cCta380) When .F.	SIZE 35,10 OF _oDlg PIXEL
@ 048, 007 SAY  STR0008			SIZE 41,07 OF _oDlg PIXEL //"Conta"
@ 046, 050 MSGET oCta380 Var	cCta380 Picture "@S10" Valid CarregaSa6(@cBco380,@cAge380,@cCta380,.F.) .and. ExistCpo("SA6",cBco380+cAge380+cCta380) When .F.	SIZE 66,10 OF _oDlg PIXEL
@ 750, 750 MSGET oTipo Var	cTipo Picture "@!" SIZE 66,10 OF _oDlg PIXEL
@ 060, 007 SAY  STR0050		SIZE 41,07 OF _oDlg PIXEL //"Situação"
@ 058, 050 ComboBox	cStatus	Items	aCbxStatus	Size	051,010	PIXEL OF _oDlg


DEFINE SBUTTON FROM 85, 75 TYPE 1 ENABLE OF _oDlg ACTION (nOpca:=If(!Empty(cBco380),1,0),_oDLg:End())
DEFINE SBUTTON FROM 85, 105 TYPE 2 ENABLE OF _oDlg ACTION _oDlg:End()
ACTIVATE MSDIALOG _oDlg CENTERED

If nOpca == 0 .Or. nOpca == 3
	Return(lRet)
Endif
If nOpca == 1
	cFreStatus := StrZero(ASCAN(aCbxStatus,cStatus),1)
	FRE->(dbSetOrder(1))
	If FRE->(dbSeek(xFilial("FRE")+cBco380+cAge380+cCta380+cTipo+cTalao))
		If cFreStatus == '1' .And. fA095ChUsa(cBco380,cAge380,cCta380,cTalao)
			MSGALERT(STR0093) // "O Talão não pode ser bloqueado pois existem cheques já utilizados."
		Else
			BEGIN TRANSACTION
			RecLock("FRE",.F.)
			FRE->FRE_STATUS	:= 	cFreStatus
			FRE->(MSUnlock())
			DbSelectArea("SEF")
			SEF->(dbSetOrder(10))
			If SEF->(dbSeek(xFilial("SEF")+cBco380+cAge380+cCta380+cTalao))
				While !SEF->(EOF()) .AND. (SEF->EF_BANCO+SEF->EF_AGENCIA+SEF->EF_CONTA+SEF->EF_TALAO == cBco380+cAge380+cCta380+cTalao)
					RecLock("SEF",.F.)
					SEF->EF_LIBER :=	IF(cFreStatus == '1',"N","S")
					SEF->(MSUnlock())
					SEF->(DbSkip())
				EndDo
			EndIf
			MSGALERT(STR0045 + " " + cTalao + " " + IF(cFreStatus == '1',STR0038,STR0039)) // "Talão " + cTalao + Bloqueado\Desbloqueado
			END TRANSACTION
		EndIf
	EndIf
EndIf
RestArea(aArea)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³fA095ChUsa³ Autor ³ Rodrigo Gimenes 	     ³ Data ³ 05.07.11 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³ Verifica se existe algum cheque utilizado para o talão      ³±
±±³          ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³ lExpL:=fA095ChUsa(cBco,cAge,cCta,cTalao)                    ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³ Lógico       											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização Equador\República Dominicana.				   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fA095ChUsa(cBco,cAge,cCta,cTalao)
Local aArea         := GetArea()
Local lRet 			:= .F.
Local cChaveFRE     := ""

	SEF->(dbSetOrder(10))
	If SEF->(dbSeek(xFilial("SEF")+cBco+cAge+cCta+cTalao))
		cChaveFRE:=(xFilial("SEF")+cBco+cAge+cCta+cTalao)
    	While !SEF->(EOF()) .and. cChaveFRE== xFilial("SEF")+SEF->EF_BANCO+SEF->EF_AGENCIA+SEF->EF_CONTA+SEF->EF_TALAO
    		If SEF->EF_STATUS != "00"
    			lRet := .T.
    			Exit
			EndIf
			SEF->(DbSkip())
		EndDo
	EndIf
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³fA095Devol| Autor ³ Rodrigo Gimenes        ³ Data ³ 30.09.10 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³                                                             ³±
±±³          ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³              											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização República Dominicana							   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fA095Devol()

Local aArea         := GetArea()
Local aDevolu	:= {}
Local nPosicao	:= 1
Local oDlg				// Dialog Principal
Local oListBox
Local oPanel

	dbSelectArea("FRF")
	FRF->(dbSetOrder(1))
	FRF->(dbSeek(xFilial("FRF")+SEF->EF_BANCO+SEF->EF_AGENCIA+SEF->EF_CONTA+SEF->EF_PREFIXO+SEF->EF_NUM))

	While !FRF->(Eof()) .And. xFilial("FRF")  == FRF->FRF_FILIAL .And. FRF->FRF_BANCO == SEF->EF_BANCO .And. FRF->FRF_AGENCIA == SEF->EF_AGENCIA;
	  				.And. FRF->FRF_CONTA == SEF->EF_CONTA .And. FRF->FRF_NUM == SEF->EF_NUM

		aAdd(aDevolu,{FRF->FRF_NUM,FRF->FRF_DATDEV,FRF->FRF_DATPAG,FRF->FRF_MOTIVO,Lower(FRF->FRF_DESCRI),If(EMPTY(FRF->FRF_FORNEC),SEF->EF_FORNECE,FRF->FRF_FORNEC),If(EMPTY(FRF->FRF_LOJA),SEF->EF_LOJA,FRF->FRF_LOJA),FRF->FRF_ESPDOC,FRF->FRF_SERDOC,If(EMPTY(FRF->FRF_NUMDOC),SEF->EF_TITULO,FRF->FRF_NUMDOC),FRF->FRF_ITDOC,FRF->(Recno())})

		dbSelectArea("FRF")
		FRF->(dbSkip())
	EndDo

	If Len( aDevolu ) == 0
		Aviso( "",STR0099 , {"Ok"} ) //"Não existem dados a consultar"
		Return
	Endif

	Asort(aDevolu,,,{|x,y| x[12]<y[12]})

	DEFINE MSDIALOG oDlg FROM 0, 0 TO 300,750 PIXEL TITLE OemToAnsi(STR0095) //"Histórico de Compensações e Devoluções"
	oPanel := TPanel():New(0,0,'',oDlg,, .T., .T.,, ,370,80,.T.,.T. )
	oPanel:Align := CONTROL_ALIGN_BOTTOM
	oPanel:nHeight := 30
	oListBox := TCBrowse():New(0,0,10,10,,,,oDlg,,,,,,,,,,,,,,.T.,,,,.T.,)
	oListBox:AddColumn(TCColumn():New(STR0069,{||aDevolu[oListBox:nAt,1]},,,,,030,.F.,.F.,,,,,))
	oListBox:AddColumn(TCColumn():New(STR0096,{||If(!Empty(aDevolu[oListBox:nAt,2]),aDevolu[oListBox:nAt,2],"")},,,,,030,.F.,.F.,,,,,))
	oListBox:AddColumn(TCColumn():New(STR0097,{||If(!Empty(aDevolu[oListBox:nAt,3]),aDevolu[oListBox:nAt,3],"")},,,,,030,.F.,.F.,,,,,))
	oListBox:AddColumn(TCColumn():New(STR0068,{||aDevolu[oListBox:nAt,4]},,,,,015,.F.,.F.,,,,,))
	oListBox:AddColumn(TCColumn():New(STR0098,{||aDevolu[oListBox:nAt,5]},,,,,020,.F.,.F.,,,,,))
	oListBox:AddColumn(TCColumn():New(AllTrim(SF1->(RetTitle("F1_FORNECE"))),{||aDevolu[oListBox:nAt,6]},,,,,020,.F.,.F.,,,,,))
	oListBox:AddColumn(TCColumn():New(AllTrim(SF1->(RetTitle("F1_LOJA"))),{||aDevolu[oListBox:nAt,7]},,,,,020,.F.,.F.,,,,,))
	oListBox:AddColumn(TCColumn():New(AllTrim(SF1->(RetTitle("F1_DOC"))),{|| If(!Empty(aDevolu[oListBox:nAt,10]),AllTrim(aDevolu[oListBox:nAt,8]) + "  -  " + AllTrim(aDevolu[oListBox:nAt,9]) + " / " + AllTrim(aDevolu[oListBox:nAt,10]) + " - " + AllTrim(aDevolu[oListBox:nAt,11]),"")},,,,,030,.F.,.F.,,,,,))
	oListBox:SetArray( aDevolu)
	oListBox:Align := CONTROL_ALIGN_ALLCLIENT
	DEFINE SBUTTON FROM 02,330 PIXEL TYPE 1 ACTION oDLg:End() ENABLE OF oPanel
	ACTIVATE MSDIALOG oDlg CENTERED

	lRet := .T.

RestArea(aArea)
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±
±±³Fun‡…o	 ³fA095AjSXB| Autor ³ Rodrigo Gimenes        ³ Data ³ 30.09.10 ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±
±±³Descri‡…o ³                                                             ³±
±±³          ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Sintaxe	 ³                                                             ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Retorno	 ³              											   ³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±
±±³Uso		 ³ Localização República Dominicana							   ³±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fA095AjSXB()
Local aArea         := GetArea()

dbSelectArea("SXB")
SXB->(dbSetOrder(1))//XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA

If SXB->(DbSeek(PADR("FRE",Len(SXB->XB_ALIAS)," ")+"1"+"01"+"DB")) .AND. Empty(SXB->XB_DESCSPA)
	RecLock("SXB",.F.)
	SXB->XB_DESCSPA	= STR0063
	MsUnlock()
EndIf
If SXB->(DbSeek(PADR("FRE",Len(SXB->XB_ALIAS)," ")+"2"+"01"+"01")) .AND. Empty(SXB->XB_DESCSPA)
	RecLock("SXB",.F.)
	SXB->XB_DESCSPA	= STR0006
	MsUnlock()
EndIf
If SXB->(DbSeek(PADR("FRE",Len(SXB->XB_ALIAS)," ")+"4"+"01"+"01")) .AND. Empty(SXB->XB_DESCSPA)
	RecLock("SXB",.F.)
	SXB->XB_DESCSPA	= STR0006
	MsUnlock()
EndIf
If SXB->(DbSeek(PADR("FRE",Len(SXB->XB_ALIAS)," ")+"4"+"01"+"02")) .AND. Empty(SXB->XB_DESCSPA)
	RecLock("SXB",.F.)
	SXB->XB_DESCSPA	= STR0007
	MsUnlock()
EndIf
If SXB->(DbSeek(PADR("FRE",Len(SXB->XB_ALIAS)," ")+"4"+"01"+"03")) .AND. Empty(SXB->XB_DESCSPA)
	RecLock("SXB",.F.)
	SXB->XB_DESCSPA	= STR0008
	MsUnlock()
EndIf
If SXB->(DbSeek(PADR("FRE",Len(SXB->XB_ALIAS)," ")+"4"+"01"+"04")) .AND. Empty(SXB->XB_DESCSPA)
	RecLock("SXB",.F.)
	SXB->XB_DESCSPA	= STR0063
	MsUnlock()
EndIf
If SXB->(DbSeek(PADR("FRE",Len(SXB->XB_ALIAS)," ")+"4"+"01"+"05")) .AND. Empty(SXB->XB_DESCSPA)
	RecLock("SXB",.F.)
	SXB->XB_DESCSPA	= STR0016
	MsUnlock()
EndIf

RestArea(aArea)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINA095   ºAutor  ³Microsiga           ºFecha ³ 10/12/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta o cabecalho e o gride de itens da nota de debito com º±±
±±º          ³ os dados do fornecedor e dos cheques.                      º±±
±±º          ³ Esta funcao e chamada na montagem da tela pela LOCXNF,     º±±
±±º          ³ montando-se um bloco de codigo como mostrado abaixo:       º±±
±±º          ³ bFunAuto := {|| A095DadosND(SEF->EF_FORNECE,SEF->EF_LOJA,  º±±
±±º          ³ ,{SEF->(Recno())},"SEF","EF_VALOR",.T.,.T.)}               º±±
±±º          ³ Esta variavel deve ser inicializada antes da chamada a     º±±
±±º          ³ Parametros:                                                º±±
±±º          ³ cFornece		codigo do fornecedor                          º±±
±±º          ³ cLoja    	filial do fornecedor                          º±±
±±º          ³ aItens     	lista dos registros a serem considerados para º±±
±±º          ³            	a nd                                          º±±
±±º          ³ cAlias      	tabela da lista de registros                  º±±
±±º          ³ cCpoVal     	nome do campo que contem o valor do item      º±±
±±º          ³ lLinhas		indica se poderao ser incluidos outros itens  º±±
±±º          ³             	na nd                                         º±±
±±º          ³ lTitulo		indica se os TES para os itens deverao gerar  º±±
±±º          ³          	titulos no financeiro                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA095 - geracao de notas de debito para fornecedores     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A095DadosND(cFornece,cLoja,aItens,cAlias,cCpoVal,lLinhas,lTitulo,lVldImpFor)
Local nItem			:= 0
Local nPosQtd		:= 0
Local nPosVlrUn		:= 0
Local nPosTotal		:= 0
Local nPosTES		:= 0
Local cValidacao	:= ""
Local bValid		:= {|| }

Default cFornece	:= ""
Default cLoja		:= ""
Default aItens		:= {}
Default cAlias		:= "SEF"
Default cCpoVal		:= "EF_VALOR"
Default lTitulo		:= .T.
Default lLinhas		:= .T.
Default lVldImpFor	:= .F.

If !Empty(aItens)
	/* inicializa os dados do cebecalho da nota */
	M->F1_FORNECE := cFornece
	M->F1_LOJA := cLoja
	/* impede a edicao do fornecedor */
	If Type("__aoGets")!= "U" .And. ValType(__aoGets)=="A"
		nItem := Ascan(__aoGets,{|aget| AllTrim(Upper(aget:cReadVar)) == "M->F1_FORNECE"})
		If nItem > 0
			__aoGets[nItem]:bWhen := {|| .F.}
		Endif
		nItem := Ascan(__aoGets,{|aget| AllTrim(Upper(aget:cReadVar)) == "M->F1_LOJA"})
		If nItem > 0
			__aoGets[nItem]:bWhen := {|| .F.}
		Endif
	Endif
	/*
	inicializa os dados dos itens */
	nPosQtd   := Ascan(aHeader,{|cpo| AllTrim(cpo[2]) == "D1_QUANT"})
	nPosVlrUn := Ascan(aHeader,{|cpo| AllTrim(cpo[2]) == "D1_VUNIT"})
	nPosTotal := Ascan(aHeader,{|cpo| AllTrim(cpo[2]) == "D1_TOTAL"})
	nPosTES   := Ascan(aHeader,{|cpo| AllTrim(cpo[2]) == "D1_TES"})
	aCols := {}
	For nItem := 1 To Len(aItens)
		If aItens[nItem] > 0
			(cAlias)->(DbGoTo(aItens[nItem]))
			oGetDados:AddLine()
			aCols[nItem,nPosQtd] := 1
			aCols[nItem,nPosVlrUn] := (cAlias)->&cCpoVal
			aCols[nItem,nPosTotal] := (cAlias)->&cCpoVal
		Endif
	Next
   	nItem--		//contem a quantidade de documentos devolvidos
	cValidacao := "(n>=" + AllTrim(Str(nItem)) + ")"
	/*
	altera a validacao da quantidade para nao permitir sua alteracao quando o item for um documento devolvido */
	If Empty(aHeader[nPosQtd,6])
		aHeader[nPosQtd,6] := cValidacao
	Else
		aHeader[nPosQtd,6] := cValidacao + " .And. " + aHeader[nPosQtd,6]
	Endif
	/*
	altera a validacao do valor para nao permitir sua alteracao quando o item for um documento devolvido */
	If Empty(aHeader[nPosVlrUn,6])
		aHeader[nPosVlrUn,6] := cValidacao
	Else
		aHeader[nPosVlrUn,6] := cValidacao + " .And. " + aHeader[nPosVlrUn,6]
	Endif
	/*
	altera a validacao do valor para nao permitir sua alteracao quando o item for um documento devolvido */
	If Empty(aHeader[nPosTotal,6])
		aHeader[nPosTotal,6] := cValidacao
	Else
		aHeader[nPosTotal,6] := cValidacao + " .And. " + aHeader[nPosTotal,6]
	Endif
	/*
	nao permite TES que atualizem estoque e/ou que nao gerem titulos*/
	If Empty(aHeader[nPosTES,6])
		aHeader[nPosTES,6] := "A095NDTES(M->D1_TES," + If(lTitulo,".T.",".F.") + "," + If(lVldImpFor,".T.",".F.") + ")"
	Else
		aHeader[nPosTES,6] := "A095NDTES(M->D1_TES," + If(lTitulo,".T.",".F.") + "," + If(lVldImpFor,".T.",".F.") + ") .And. " + aHeader[nPosTES,6]
	Endif
	/*-*/
	If Empty(oGetDados:cLinhaOK)
		If lLinhas
			oGetDados:cLinhaOK := "A095NDTES(," + If(lTitulo,".T.",".F.") + "," + If(lVldImpFor,".T.",".F.") + ")"
		Else
			oGetDados:cLinhaOK := "A095NDTES(," + If(lTitulo,".T.",".F.") + "," + If(lVldImpFor,".T.",".F.") + ") .And. " + cValidacao
		Endif
	Else
		If lLinhas
			oGetDados:cLinhaOK := "A095NDTES(," + If(lTitulo,".T.",".F.") + "," + If(lVldImpFor,".T.",".F.") + ") .And. " + oGetDados:cLinhaOK
		Else
			oGetDados:cLinhaOK := "(A095NDTES(," + If(lTitulo,".T.",".F.") + "," + If(lVldImpFor,".T.",".F.") + ") .And. " + cValidacao + ") .And. " + oGetDados:cLinhaOK
		Endif
	Endif
	If Empty(oGetDados:cTudoOK)
		oGetDados:cTudoOK := "A095NDTES(," + If(lTitulo,".T.",".F.") + "," + If(lVldImpFor,".T.",".F.") + ")"
	Else
		oGetDados:cTudoOK := "A095NDTES(," + If(lTitulo,".T.",".F.") + "," + If(lVldImpFor,".T.",".F.") + ") .And. " + oGetDados:cTudoOK
	Endif
	/*
	nao pemite a exclusao dos itens referentes aos documentos devolvidos */
	If Empty(oGetDados:cSuperDel)
		oGetDados:cSuperDel := cValidacao
	Else
		oGetDados:cSuperDel := cValidacao + ".And. " + oGetDados:cSuperDel
	Endif
	If Empty(oGetDados:cDelOk)
		oGetDados:cDelOk := cValidacao
	Else
		oGetDados:cDelOk := cValidacao + ".And. " + oGetDados:cDelOk
	Endif
	/*
	define uma funcao para ser executada ao final da edicao da nota de debito para capturar os dados na nd gerada */
	oGetDados:oWnd:bValid := {|| A095NDGer(),.T.}
	/*-*/
	oGetDados:lNewLine := .F.
	/*-*/
	MaFisClear()
	MaColsToFis(aHeader,aCols,,"MT100",.T.)
	If !lLinhas
		oGetDados:nMax := nItem
	Endif
	oGetDados:oBrowse:nAt := 1
	oGetDados:oBrowse:Refresh()
Endif
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINA096   ºAutor  ³Microsiga           ºFecha ³ 12/12/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Recupera os dados da nota de debito gerada para serem      º±±
±±º          ³ incluidos nos cheques devolvidos.                          º±±
±±º          ³ Atribui os valores as variaveis declaradas como PRIVATE    º±±
±±º          ³ pela rotina que executou a funcao da locxnf.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA096 - geracao de notas de debito para fornecedores     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A095NDTES(cTes,lTitulo,lVldImpFor)
Local aAreaSFC	:= SFC->(GetArea())
Local lRet		:= .T.
Local nPosTES	:= 0

Default cTes		:= ""
Default lTitulo		:= .T.
Default lVldImpFor	:= .F.

If Empty(cTes)
	nPosTES := Ascan(aHeader,{|cpo| AllTrim(cpo[2]) == "D1_TES"})
	If nPosTES <> 0
		cTes := aCols[n,nPosTES]
	Endif
Endif

If !Empty(cTes)
	If SF4->(DbSeek(xFilial("SF4") + cTes))
		/* para despesas, o TES nao deve atualizar estoque e deve gerar titulos no financeiro */
		If SF4->F4_ESTOQUE == "S" .Or. If(lTitulo,SF4->F4_DUPLIC <> "S",SF4->F4_DUPLIC == "S")
			If lTitulo
				MsgAlert("Para incluir despesas, utilize somente TES que não atualizem estoque e que gerem títulos financeiros" + ".")
			Else
				MsgAlert("Para incluir despesas, utilize somente TES que não atualizem estoque e que não gerem títulos financeiros" + ".")
			Endif
			lRet := .F.
		Endif

		If lRet .And. cPaisLoc == "ARG" .And. lVldImpFor
			SFC->(DbSetOrder(1)) //FC_FILIAL+FC_TES+FC_SEQ+FC_IMPOSTO
			If SF4->F4_DUPLIC <> "S" .And. SFC->(DbSeek(XFilial("SFC")+SF4->F4_CODIGO))
				lRet := .F.
				MsgAlert(STR0106) //"Para notas de troca de valor, utilize TES que gere duplicata e não possua configuração de impostos."
			EndIf
		EndIf

	Endif
Endif

RestArea(aAreaSFC)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINA095   ºAutor  ³Microsiga           ºFecha ³ 11/12/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Recupera os dados da nota de debito gerada para serem      º±±
±±º          ³ incluidos nos cheques devolvidos.                          º±±
±±º          ³ Atribui os valores as variaveis declaradas como PRIVATE    º±±
±±º          ³ pela rotina que executou a funcao da locxnf.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA095 - geracao de notas de debito para fornecedores     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A095NDGer()
Local nItem

If oGetDados:oWnd:nResult == 0
	If Type("__aoGets")!= "U" .And. ValType(__aoGets)=="A"
		nItem := Ascan(__aoGets,{|aget| AllTrim(Upper(aget:cReadVar)) == "M->F1_DOC"})
		If nItem > 0
			cNumNota := __aoGets[nItem]:cText
		Endif
		nItem := Ascan(__aoGets,{|aget| AllTrim(Upper(aget:cReadVar)) == "M->F1_SERIE"})
		If nItem > 0
			cSerNota := __aoGets[nItem]:cText
		Endif
		nItem := Ascan(__aoGets,{|aget| AllTrim(Upper(aget:cReadVar)) == "M->F1_ESPECIE"})
		If nItem > 0
			cEspNota := __aoGets[nItem]:cText
		Endif
		nItem := Ascan(__aoGets,{|aget| AllTrim(Upper(aget:cReadVar)) == "M->F1_VALBRUT"})
		If nItem > 0
			nValBrut := __aoGets[nItem]:cText
		Endif
	Endif
Endif
Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINA095   ºAutor  ³Microsiga           º Data ³  02/23/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A095VldPrx(cPrefix,cChqDe,cChqAte)

Local lReturn 	:= .T.
Local aAreaFRE 	:= FRE->(GetArea())

DEFAULT cPrefix	:= ""
DEFAULT cChqDe	:= ""
DEFAULT cChqaTE	:= ""

If !Empty(cPrefix) .And. Empty(cChqDe) .And. Empty(cChqAte)
	dbSelectArea("FRE")
	If !Empty(IndexKey(4))
		FRE->(dbSetOrder(4))

		If FRE->(dbSeek(xFilial("FRE")+cPrefix))
			lReturn:=MsgYesNo(STR0104)
		EndIf
	EndIf
ElseIf !Empty(cPrefix) .And. !Empty(cChqDe) .And. !Empty(cChqAte)
	dbSelectArea("FRE")
	If !Empty(IndexKey(4))
		FRE->(dbSetOrder(4))

		If FRE->(dbSeek(xFilial("FRE")+cPrefix))
			While !FRE->(Eof()) .And. FRE->FRE_FILIAL == xFilial("FRE") .And. FRE->FRE_PREFIX == cPrefix
				If cChqDe >= FRE->FRE_SEQINI .And. cChqAte <= FRE->FRE_SEQFIM
					lReturn := .F.
					MsgAlert(STR0105)
					Exit
				EndIf
				FRE->(dbSkip())
			EndDo
		EndIf
	EndIf
Else
	lReturn := .F.
	MsgAlert(STR0052)
EndIf

FRE->(RestArea(aAreaFRE))

Return lReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA95NUMTITºAutor  ³Microsiga           º Data ³  02/23/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FA95NUMTIT(cNumChq,cTitulo,cFornec,cLoja,lOP,cBanco,cConta,cAgencia)
Local aArea 	:= GetArea()
Local aAreaSEF 	:= {}
Local cQuery	:= ""
Local cAlias	:= ""
Local cChqOrg 	:= ""


DbSelectArea("SEF")
aAreaSEF 	:= SEF->(GetArea())


cChqOrg := ""

#IFDEF TOP
	cChqOrg := ""
	cQuery 	:=  "SELECT SE2.E2_NUM FROM "+RetSqlName("SEF")+" SEF "
	cQuery  +=  " INNER JOIN " + RetSqlName("SE2") + " SE2 ON(SE2.E2_NUMBCO = '" +  cNumChq + "' And SE2.E2_PREFIXO = SEF.EF_PREFIXO) "
	cQuery	+=	" WHERE EF_FILIAL = '"+xFilial("SEF")+"' AND "
	cQuery	+=	" EF_TITULO = '" + cTitulo +"' AND SE2.E2_NUMBCO = '" + cNumChq + "' AND "
	cQuery	+=	" EF_FORNECE  = '"+ cFornec +"' AND  EF_LOJA  = '"+ cLoja +"' AND "
	cQuery	+=	" E2_BCOCHQ  = '" + cBanco + "' AND  E2_CTACHQ  = '" + cConta + "' AND "
	cQuery	+=	" E2_AGECHQ  = '" + cAgencia + "' AND "
	cQuery	+=	" SEF.D_E_L_E_T_ = ''"
	If lOP
		cQuery	+= " AND SE2.E2_ORDPAGO = SEF.EF_TITULO"
	EndIf
	cQuery 	:= 	ChangeQuery(cQuery)
	cAlias	:=	GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)
	If (cAlias)->(!Eof())
		cChqOrg := (cAlias)->(E2_NUM)
	EndIf
	DbCloseArea()
#ELSE
	cChqOrg := ""
	dbSelectArea("SEF")
	SEF->(dbSetOrder(2)) //EF_FILIAL+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_NUM+EF_SEQUENC
	SEF->(dbGoTop())
	If SEF->(dbSeek(xFilial("SEF")+" "+cTitulo))
		While !Eof() .And. Empty(cChqOrg)
			If SEF->EF_TITULO == cTitulo .And. SEF->(EF_FORNECE + EF_LOJA) == Fornec .And. SEF->EF_SUBCHE == cNumChq
				If Len(ALLTRIM(SEF->EF_TITULO)) == Len(ALLTRIM(SEF->EF_NUM))
					cChqOrg := SEF->EF_TITULO
				EndIf
			EndIf
		SEF->(dbSkip())
		Enddo
	EndIf
#ENDIF

If Empty(cChqOrg)
	cChqOrg := cNumChq
EndIf

RestArea(aAreaSEF)
RestArea(aArea)

Return cChqOrg

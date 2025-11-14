#INCLUDE 'Protheus.ch' 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "TECA760.CH"

STATIC aDdsABB	:= {}
//------------------------------------------------------------------------------
/*/{Protheus.doc} TECA760
Monitor de Check In
@sample 	TECA760()
@since		29/08/2016
@version 	P12
@return 	cRet, Caractere, Retorna numero do Contrato
/*/
//------------------------------------------------------------------------------
Function TECA760()

Local cFiltro 	:= ''
Local cPerg		:= 'TECA760'

Private cCadastro	:= STR0001 // "Monitor de Atendentes"

Static oBrw		:= Nil

If Pergunte(cPerg,.T.)
	AT760Brow()
EndIf
Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT760Brow
Monta Browse para Exibição das Informações
@sample 	AT760Brow()
@since		25/08/2016
@version 	P12
@return 	cRet, Caractere, Retorna numero do Contrato
/*/
//------------------------------------------------------------------------------
Static Function AT760Brow()

Local aStru	:= {}
Local cFiltro	:= ""
Local bTimer	:= {||AT760AtBrw()}
Local nMinut	:= 0
Local cTypeDTINI := VALTYPE(ABB->ABB_DTINI)
Private nHrsMen	:= AT760CalH(MV_PAR02,.F.)
Private nHrsMai	:= AT760CalH(MV_PAR03)

aDdsABB := {}

cFiltro := " ABB->ABB_CHEGOU <> 'S' .AND. "
cFiltro += " ABB->ABB_ATIVO == '1' .AND. "
cFiltro += " ABB->ABB_ATENDE == '2' .AND. "
If cTypeDTINI == 'D'
	cFiltro += "(DTOS(ABB->ABB_DTINI) == '" + DTOS(DDATABASE) + "') .AND. "
ElseIf cTypeDTINI == 'C'
	cFiltro += "(ABB->ABB_DTINI == '" + DTOS(DDATABASE) + "') .AND. "
EndIf
cFiltro += "(ABB->ABB_FILIAL >= '" + MV_PAR04  + "' .AND. ABB->ABB_FILIAL <= '" + MV_PAR05 + "') .AND. "
cFiltro += "(ABB->ABB_LOCAL  >= '" + MV_PAR06  + "' .AND. ABB->ABB_LOCAL  <= '" + MV_PAR07 + "') .AND. "
cFiltro += "(ABB->ABB_HRINI  >= '" + nHrsMen   + "' .AND. ABB->ABB_HRINI  <= '" + nHrsMai  + "') "

AADD(aStru,{'Contrato'  ,{||AT760Contr()},'C',/*Masc*/,1,TamSx3('CN9_NUMERO')[1],TamSx3('CN9_NUMERO')[2]})
AADD(aStru,{'Desc Local',{||POSICIONE('ABS',1,FwxFilial('ABS') + ABB->ABB_LOCAL , 'ABS_DESCRI' )},'C',/*Masc*/,1,TamSx3('ABS_DESCRI')[1],TamSx3('ABS_DESCRI')[2]})
AADD(aStru,{'Nome'      ,{||POSICIONE('AA1',1,FwxFilial('AA1') + ABB->ABB_CODTEC, 'AA1_NOMTEC' )},'C',/*Masc*/,1,TamSx3('AA1_NOMTEC')[1],TamSx3('AA1_NOMTEC')[2]})

oBrw := FwMarkBrowse():New()
oBrw:SetAlias("ABB")

oBrw:SetMenudef("TECA760")
oBrw:SetDescription( OEmToAnsi( STR0002 ) ) // Monitor de Check-In

oBrw:AddLegend({|| AT760Legen() == 1 }, "BR_BRANCO"  , STR0008) //"Agenda futura"
oBrw:AddLegend({|| AT760Legen() == 2 }, "BR_AMARELO" , STR0009) //"Em alerta de chegada"
oBrw:AddLegend({|| AT760Legen() == 3 }, "BR_VERMELHO", STR0010) //"Atendente atrasado"
oBrw:AddLegend({|| AT760Legen() == 4 }, "BR_PRETO"   , STR0011) //"Manutenção solicitada"

oBrw:SetFilterDefault( cFiltro )
oBrw:SetOnlyFields( { 'ABB_FILIAL','ABB_LOCAL','ABB_CODTEC','ABB_NOMTEC','ABB_DTINI','ABB_HRINI' } )
oBrw:SetFields(aStru)
oBrw:SetFieldMark("ABB_CHEGOU")

oBrw:SetTimer( bTimer, MV_PAR01 * 60000 ) // 60.000 aproximadamente 1 Minuto
oBrw:SetParam({|| Pergunte("TECA760",.T.), oBrw:ExecuteFilter()})
oBrw:bMark := {|| AT760BMark()}
oBrw:SetAllMark( {|| AT760AMark() } )

oBrw:Activate()
aDdsABB := {}
Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT760AtBrw
Utilizado no Timer do Browse
@sample 	AT760AtBrw()
@since		29/08/2016
@version 	P12
@return 	cRet, Caractere, Retorna numero do Contrato
/*/
//------------------------------------------------------------------------------
Static Function AT760AtBrw()

oBrw:ExecuteFilter()
Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT760CalH
Faz o Calculo das horas
@sample 	AT760CalH()
@since		29/08/2016
@version 	P12
@param		xQtdHor, Value, Quantidade de Horas
@param		lSoma, Bolleano, .T. Soma, .F. Subtrai
@return 	cRet, Caractere, Contendo a Hora
/*/
//------------------------------------------------------------------------------
Static Function AT760CalH(xQtdHor,lSoma)

Local cRet			:= ''
Local cCalcHor	:= ''
Local aHor			:= {}

DEFAULT lSoma		:= .T.

If lSoma
	cRet := INCTIME(LEFT(TIME(),5),xQtdHor)//SOMAHORAS(LEFT(TIME(),5),xQtdHor)
Else
	cRet := DECTIME(LEFT(TIME(),5),xQtdHor)//SUBHORAS(LEFT(TIME(),5),xQtdHor)
EndIf

aHor := StrTokArr(cRet,':')

If lSoma .And. (val(aHor[1]) <= 0  .OR. val(aHor[1]) > 24)
	cRet := '23:59'
ElseIf !lSoma .And. (val(aHor[1]) <= 0  .OR. val(aHor[1]) > 24)
	cRet := '00:00'
EndIf
Return cRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT760Contr
Pega numero do Contrato para Exibição no Browse
@sample 	AT760Contr()
@since		25/08/2016
@version 	P12
@return 	cRet, Caractere, Retorna numero do Contrato
/*/
//------------------------------------------------------------------------------
Static Function AT760Contr()

Local cRet		:= ''
Local cId		:= ALLTRIM(ABB->ABB_IDCFAL)

IF RIGHT(cId,3) == 'CN9'
	cRet :=   LEFT(ALLTRIM(ABB->ABB_IDCFAL),Len(cId)-3)
EndIf
Return cRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} Menudef
Rotina para construção do menu
@sample 	Menudef()
@since		25/08/2016
@version 	P12
@return 	aMenu, ARRAY, lista de opções disponíveis para usuário x rotina
/*/
//------------------------------------------------------------------------------
Static Function Menudef()

Local aMenu	:= {}

aAdd(aMenu,{ STR0003 , "AxVisual('ABB',ABB->(Recno()),2)"  	  ,0, 2, 0, .T. } ) //Visualizar
aAdd(aMenu,{ STR0004 , 'AT760CfCh()'  ,0, 4, 0, .F. } ) //Confirmar Chegada
aAdd(aMenu,{ STR0005 , 'AT760MntAg()' ,0, 4, 0, .F. } ) //Manutenção de Agenda
Return aMenu

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT760ProCf
Chamada no Meno para confirmar Chegadas
@sample 	ATChegABB()
@since		26/08/2016
@version 	P12
/*/
//------------------------------------------------------------------------------
Function AT760CfCh(cCodABB)

If !IsBlind()
	Processa({|| AT760ProCf()}, STR0005 ) //Confirmando Chegadas...
Else
	AT760ProCf(cCodABB)
EndIf
Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT760ProCf
Rotina para Confirmar chegadas
@sample 	ATChegABB()
@since		26/08/2016
@version 	P12
/*/
//------------------------------------------------------------------------------
Static Function AT760ProCf(cCodABB)

Local aArea	:= GetArea()
Local nY
Local lMobile := ( ABB->(ColumnPos('ABB_HRCHIN')) > 0 )

AT760PrpAr()

If lMobile
	//Tratado para Automação
	BEGIN TRANSACTION
		dbSelectArea('ABB')
	
		If !IsBlind() .AND. Len(aDdsABB) > 0
			ProcRegua(Len(aDdsABB))
		EndIf
	
		If Len(aDdsABB) > 0
			For nY	:= 1 To Len(aDdsABB)
				If !IsBlind()
					IncProc()
				EndIf
				ABB->(DbGoTo(aDdsABB[nY]))
				If oBrw:IsMark()
					RecLock("ABB",.F.)
					ABB->ABB_CHEGOU := 'S'
					ABB->ABB_ATENDE := '1'
					ABB->ABB_SAIU := 'S'
					ABB->ABB_HRCHIN := Left(Time(),5)
					ABB->ABB_HRCOUT := Left(Time(),5)
					ABB->(MsUnlock())
				EndIf
			Next nY
			If !ISBlind()
				oBrw:Refresh()
			EndIf
		Else
			If !Empty(cCodABB)
				dbSelectArea("ABB")
				ABB->(dbSetOrder(8))
				If ABB->(DbSeek(XFilial("ABB")+ cCodABB))
					RecLock("ABB",.F.)
					ABB->ABB_CHEGOU := 'S'
					ABB->ABB_ATENDE := '1'
					ABB->ABB_SAIU := 'S'
					ABB->ABB_HRCHIN := Left(Time(),5)
					ABB->ABB_HRCOUT := Left(Time(),5)
					ABB->(MsUnlock())
					If !ISBlind()
						oBrw:Refresh()
					EndIf
				EndIf
			EndIf
		EndIf
	END TRANSACTION
Else
	Help(' ', 1, "At760Incom", , STR0007, 1, 0) //"Dicionário de dados incompatível para a execução. Operação cancelada."
EndIf

RestArea(aArea)
Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT760MntAg
Chama Rotina de Manutenção TECA540
@sample 	AT760MntAg()
@since		25/08/2016
@version 	P12
/*/
//------------------------------------------------------------------------------
Function AT760MntAg(cCodABB)

Local aArea		:= GetArea()
Local aAreaABB	:= ABB->(GetArea())

If !IsBlind()
	TECA540( ABB->ABB_DTINI, ABB->ABB_DTFIM )
Else
	If !Empty(cCodABB)
		dbSelectArea("ABB")
		ABB->(dbSetOrder(8))//ABB_FILIAL+ABB_CODIGO
		If ABB->(DbSeek(XFilial("ABB")+ cCodABB))
			TECA540( ABB->ABB_DTINI, ABB->ABB_DTFIM )
		EndIf
	EndIf
EndIf
RestArea(aAreaABB)
RestArea(aArea)
Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT760BMark
Carrega array com RECNO dos registros marcados
@sample 	AT760BMark()
@since		25/08/2016
@version 	P12
/*/
//------------------------------------------------------------------------------
Function AT760BMark()
Local nScan
If !IsBlind()
	If oBrw:IsMark()
		aAdd(aDdsABB,(oBrw:Alias())->(RECNO()))
	Else
		nScan := ASCAN(aDdsABB,(oBrw:Alias())->(RECNO()))
		If nScan > 0
			ADEL(aDdsABB,nScan)
		EndIf
	EndIf
EndIf

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT760PrpAr
Prepara o array de itens que devem ser marcados
@sample 	AT760BMark()
@since		08/01/2018
@author	mateus.boiani
@version 	P12
/*/
//------------------------------------------------------------------------------
Static Function AT760PrpAr()
Local nX
Local aTmp := {}

For nX := 1 TO LEN(aDdsABB)
	IIF(VALTYPE(aDdsABB[nX]) == 'N' , AADD(aTmp, aDdsABB[nX]), nil)
Next

aDdsABB := ACLONE(aTmp)

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT760AMark
Troca a marcação de todos os itens
@sample 	AT760AMark()
@since		08/01/2018
@author	mateus.boiani
@version 	P12
/*/
//------------------------------------------------------------------------------
Function AT760AMark()
Local nAt := oBrw:At()
(oBrw:Alias())->(DbSeek(xFilial(oBrw:Alias()), .T.))
While (oBrw:Alias())->(!Eof())
	oBrw:MarkRec()
	(oBrw:Alias())->(DbSkip())
End
oBrw:GoTo(nAt, .T.)
Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} AT760Legen
Retorna a legenda da agenda
@sample 	AT760Legen()
@since		08/01/2018
@author	mateus.boiani
@version 	P12
/*/
//------------------------------------------------------------------------------
Static Function AT760Legen()
Local nRet := 1 //Agenda futura
Local lMobile := ( ABB->(ColumnPos('ABB_HRCHIN')) > 0 )
Local nAlerta

If lMobile
	If VALTYPE(MV_PAR08) != 'N' .OR. MV_PAR08 < 0
		nAlerta := 0
	Else
		nAlerta := MV_PAR08
	EndIf
Else
	nAlerta := 0
EndIf

If ABB->ABB_MANIN == "S"
	nRet := 4 //Manutenção
Else
	If VAL(ALLTRIM(STRTRAN(ABB->ABB_HRINI, ":", ""))) < VAL(ALLTRIM(STRTRAN(Left(Time(),5), ":", "")))
		nRet := 3 //Atrasado
	EndIf
	If lMobile .AND. nRet != 3
		IF VAL(STRTRAN(LEFT(DECTIME(LEFT(ABB->ABB_HRINI,5), (nAlerta / 60)),5),":","")) <= VAL(STRTRAN(LEFT(TIME(),5), ":",""))
			nRet := 2 //Alerta
		EndIf
	EndIf
EndIf

Return nRet
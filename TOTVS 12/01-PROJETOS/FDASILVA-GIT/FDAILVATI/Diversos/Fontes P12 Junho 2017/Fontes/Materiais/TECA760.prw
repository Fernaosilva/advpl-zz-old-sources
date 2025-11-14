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

Private nHrsMen	:= AT760CalH(MV_PAR02,.F.)
Private nHrsMai	:= AT760CalH(MV_PAR03)

aDdsABB := {}

cFiltro := " ABB->ABB_CHEGOU <> 'S' .AND. "
cFiltro += " ABB->ABB_ATIVO == '1' .AND. "
cFiltro += " ABB->ABB_ATENDE == '2' .AND. "
cFiltro += "(ABB_DTINI        = '" + DTOS(DDATABASE) + "') .AND. "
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

oBrw:SetFilterDefault( cFiltro )
oBrw:SetOnlyFields( { 'ABB_FILIAL','ABB_LOCAL','ABB_CODTEC','ABB_NOMTEC','ABB_DTINI','ABB_HRINI' } )
oBrw:SetFields(aStru)
oBrw:SetFieldMark("ABB_CHEGOU")

oBrw:SetTimer( bTimer, MV_PAR01 * 60000 ) // 60.000 aproximadamente 1 Minuto
oBrw:SetParam({|| Pergunte("TECA760",.T.), oBrw:ExecuteFilter()})
oBrw:bMark := {|| AT760BMark()}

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
Local nReg		:= 0
Local nY		:= 0

//Tratado para Automação
BEGIN TRANSACTION
	dbSelectArea('ABB')

	If !IsBlind()
		ProcRegua(Len(aDdsABB))
	EndIf

	If Len(aDdsABB) > 0
		For nY	:= 1 To Len(aDdsABB)
			If !IsBlind()
				IncProc()
			EndIf
			If ABB->(DbGoTo(aDdsABB[nY]))
				If oBrw:IsMark()
					RecLock("ABB",.F.)
					ABB->ABB_CHEGOU := 'S'
					ABB->(MsUnlock())
				EndIf
			EndIf
		Next nY
	Else
		If !Empty(cCodABB)
			dbSelectArea("ABB")
			ABB->(dbSetOrder(8))
			If ABB->(DbSeek(XFilial("ABB")+ cCodABB))
				RecLock("ABB",.F.)
				ABB->ABB_CHEGOU := 'S'
				ABB->(MsUnlock())
			EndIf
		EndIf
	EndIf
END TRANSACTION

If !ISBlind()
	oBrw:Refresh()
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

If !IsBlind()
	aAdd(aDdsABB,(oBrw:Alias())->(RECNO()))
EndIf
Return

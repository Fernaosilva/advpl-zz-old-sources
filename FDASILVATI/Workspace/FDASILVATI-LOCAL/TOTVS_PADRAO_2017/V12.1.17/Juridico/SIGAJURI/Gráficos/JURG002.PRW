#INCLUDE "JURG002.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "MSGRAPHI.CH"

// Vetores dos totais mensais
#DEFINE MESES_MESANO  1
#DEFINE MESES_MESANOD 2
#DEFINE MESES_TOTAL   3
#DEFINE MESES_DTINI   4
#DEFINE MESES_DTFIM   5


//------------------------------------------------------------------------
/*/{Protheus.doc} JURG002
Grafico de processos em aberto mês a mês

@author Ernani Forastieri
@since 05/11/2013
@version P11
/*/
//------------------------------------------------------------------------
Function JURG002( oOwner )
Local aButton := {}
Local aSay    := {}
Local lOk     := .F.

// Mensagens de Tela Inicial
aAdd( aSay, STR0004 ) //Esta rotina irá gerar um grafico mês a mês, referente
aAdd( aSay, STR0005 ) //as quantidades de processos que estavam em aberto
//aAdd( aSay, cDesc3 )
//aAdd( aSay, cDesc4 )
//aAdd( aSay, cDesc5 )
//aAdd( aSay, cDesc6 )
//aAdd( aSay, cDesc7 )

// Botoes Tela Inicial
aAdd(  aButton, {  5, .T., { || Pergunte( 'JURG002', .T. ) } } )
aAdd(  aButton, {  1, .T., { || lOk := .T., FechaBatch() } } )
aAdd(  aButton, {  2, .T., { || lOk := .F., FechaBatch() } } )

dbSelectArea( 'NSZ' )

FormBatch(  STR0006,  aSay,  aButton ) //Gráfico de processos em aberto

 //<- Validação do código do assunto juridico ->
IF VCodAssJur(MV_PAR05)
	
	If !lOk .OR. !ApMsgYesNo( STR0007) //Confirma geração do gráfico ?
		Return NIL
	EndIf
	
	MsgRun( STR0008, '', { || Processa( oOwner ) } ) //Gerando gráfico, aguarde...
Else
	//JurMsgErro("Atenção!"+CRLF+CRLF+"Verificar o código do assunto jurídico na tela de paramêtros."+CRLF +"Valor inválido.")
	JurMsgErro( STR0001 + CRLF+CRLF + STR0002 + CRLF + STR0003 )
EndIf

Return NIL


//------------------------------------------------------------------------
/*/ { Protheus.doc } Processa
Processamento dos dados

@author Ernani Forastieri
@since 05/11/2013
@version P11
/*/
//------------------------------------------------------------------------
Static Function Processa( oOwner )
//Local aAbrMes     := { 'Jan', 'Fev', 'Mar', 'Abr', 'Mai', 'Jun', 'Jul', 'Ago', 'Set', 'Out', 'Nov', 'Dez' }
Local aArea       := GetArea()
Local aMeses      := {}
Local cAlias      := ''
Local cCampo      := ''
Local cLit        := ''
Local cQuery      := ''
Local dAux 		  := CtoD( '' )
Local dDataRet    := CtoD( '' )
Local lEntIncl    := .T.
Local nMeses      := 0
Local nPos        := 0
Local nTipoGraf   := 0
Local nX          := 0

Pergunte( 'JURG002', .F. )

nMeses      := MV_PAR01
dDataRet    := CtoD( '15/' + StrZero( MV_PAR02, 2 ) + '/' + StrZero( MV_PAR03, 4 ) )
lEntIncl    := ( MV_PAR04 == 1 )
cAssunto    := MV_PAR05
nTipoGraf   := MV_PAR06

//
// Prepara vetor dos meses
//
dAux :=  dDataRet
For nX := nMeses To 1 Step -1
	aAdd( aMeses,  { ;
	SubStr( DToS( dAux ), 1, 6 ), ;
	SubStr(MesExtenso(Month(dAux)),1,3)+'/'+ SubString(StrZero(Year(dAux),4),3,2), ;
	0, ;
	FirstDay( dAux ),  ;
	LastDay( dAux ) } )
	dAux := MonthSub( dAux, 1 )
Next

//
// Obtem os dados abertura
//
If lEntIncl
	cCampo := 'NSZ_DTENTR'
	cLit   := STR0009 //Data de Entrada
Else
	cCampo := 'NSZ_DTINCL'
	cLit   := STR0010 //Data de Inclusão
EndIf

    
cAlias := GetNextAlias()
For nX := 1 To Len( aMeses )
	cQuery := ""
	cQuery += "SELECT COUNT(*) TOTAL, '" + aMeses[nX][MESES_MESANO] + "' MESANO FROM " + RetSQLName( 'NSZ'  )+ " "
	cQuery += "WHERE NSZ_FILIAL = '" + xFilial( 'NSZ' ) + "' "
	cQuery +=    "AND " + cCampo + " <= '" + DToS( aMeses[nX][MESES_DTFIM] ) + "' "
	cQuery +=    "AND NSZ_TIPOAS = '" + cAssunto + "' "
	cQuery +=    "AND ( NSZ_DTENCE = '        ' OR NSZ_DTENCE > '" + DToS( aMeses[nX][MESES_DTFIM] ) + "' ) "
	cQuery +=    "AND D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cAlias, .T., .T. )
		
	aMeses[nX][MESES_TOTAL] := (cAlias)->TOTAL
		
	(cAlias)->( dbCloseArea() )
Next

aSort( aMeses, , , { |aX,aY| aX[MESES_MESANO] < aY[MESES_MESANO] } )


dbSelectArea( 'NSZ' )

Grafico( oOwner, aMeses, nTipoGraf, cLit, cAssunto )

RestArea( aArea )

Return NIL


//------------------------------------------------------------------------
/*/ { Protheus.doc } Grafico
Geracao do Grafico

@author Ernani Forastieri
@since 05/11/2013
@version P11
/*/
//------------------------------------------------------------------------
Static Function Grafico( oOwner, aMeses, nTipoGraf, cLit, cAssunto )
Local aCoors  := {}
Local nMax    := 0
Local nSerie1 := 0
Local nSerie2 := 0
Local nX      := 0
Local oGrafico
Local oBtn
Local oDlgGrf

If oOwner == NIL
	oOwner := oMainWnd
EndIf

aCoors := FWGetDialogSize( oOwner )

Define Dialog oDlgGrf Title STR0011 FROM aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Of oOwner Pixel

oGrafico := TMSGraphic():New( aCoors[1], aCoors[2], oDlgGrf,,,, aCoors[4]/2, aCoors[3]/2 )
oGrafico:SetMargins( 5, 5, 5, 5 )
oGrafico:SetTitle( STR0012 + JURGETDADOS( "NYB",1,xFILIAL('NYB') + cAssunto, "NYB_DESC"), STR0013 + aMeses[1][MESES_MESANOD] + STR0014 + aTail( aMeses)[MESES_MESANOD] + STR0015 + cLit, CLR_HBLUE, A_CENTER, GRP_TITLE )

If nTipoGraf == 2
	nMax := 0
	aEval( aMeses, { |aX| nMax := Max( aX[MESES_TOTAL], nMax ) } )
	
	//nMax := ( Val( Left( Alltrim( Str( nMax ) ), 1 ) ) + 1 ) * ( 10 ^ ( Len( Alltrim( Str( nMax ) ) ) - 1 ) )

	//
	// Limites do Grafico de Linha
	//
	oGrafico:SetRangeY( 0, nMax )
EndIf


//
// Serie das aberturas
//
nSerie1 := oGrafico:CreateSerie( IIf( nTipoGraf == 1, GRP_BAR, GRP_LINE ) , STR0016, 0, .T. ) //Em aberto

For nX := 1 To Len( aMeses)
	oGrafico:Add( nSerie1, aMeses[nX][MESES_TOTAL], aMeses[nX][MESES_MESANOD], IIf( nTipoGraf == 1, RGB(205, 215, 235), RGB(50, 80, 120) ) )
Next


// Legenda
oGrafico:SetLegenProp( GRP_SCRBOTTOM, CLR_LIGHTGRAY, GRP_VALUES , .T. )
// Tira efeito 3D
oGrafico:l3D := .F.

//
// Botao dummy para evitar problemas de foco
//
@ -150, -150 Button oBtn Prompt 'ZE' Action oDlgGrf:End() Of oDlgGrf
oBtn:SetFocus()

Activate Dialog oDlgGrf Centered

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} VCodAssJur
Validação do código do assunto jurídico 

@Param cTmpCod -> Código do assunto a ser verificado

@author Rafael Rezende Costa
@since  17/12/2014

@version 1.0
/*/
//--------------------------------------------------------------------
Static Function VCodAssJur(cTmpCod)
Local lRet := .F.

	If !EMPTY(cTmpCod) .AND. !( JurGetDados('NYB', 1, xFilial('NYB') + cTmpCod, 'NYB_COD') == NIl ) .AND. JurGetDados('NYB', 1, xFilial('NYB') + cTmpCod, 'NYB_COD') <> " "
		lRet := .T.
	EndIf
	
Return lRet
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
aAdd( aSay, 'Esta rotina irá gerar um grafico mês a mês, referente' )
aAdd( aSay, 'as quantidades de processos que estavam em aberto'     )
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

AtuSX1()

FormBatch(  "Gráfico de processos em aberto",  aSay,  aButton )

	 //<- Validação do código do assunto juridico ->
	IF VCodAssJur(MV_PAR05)
	
	If !lOk .OR. !ApMsgYesNo( 'Confirma geração do gráfico ?' )
		Return NIL
	EndIf
	
	MsgRun( 'Gerando gráfico, aguarde...', '', { || Processa( oOwner ) } )
Else
	//JurMsgErro("Atenção!"+CRLF+CRLF+"Verificar o código do assunto jurídico na tela de paramêtros."+CRLF +"Valor inválido.")
	JurMsgErro( STR0001 + CRLF+CRLF + STR0002 + CRLF + STR0003 )
EndIf

Return NIL


//------------------------------------------------------------------------
/*/{Protheus.doc} Processa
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
	cLit   := 'Data de Entrada'
Else
	cCampo := 'NSZ_DTINCL'
	cLit   := 'Data de Inclusão'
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
/*/{Protheus.doc} Grafico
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
Local oDlg, oGrafico, oBtn

If oOwner == NIL
	oOwner := oMainWnd
EndIf

aCoors := FWGetDialogSize( oOwner )

Define Dialog oDlg Title "Gráfico de processos em aberto mês a mês" FROM aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Of oOwner Pixel

oGrafico := TMSGraphic():New( aCoors[1], aCoors[2], oDlg,,,, aCoors[4]/2, aCoors[3]/2 )
oGrafico:SetMargins( 5, 5, 5, 5 )
oGrafico:SetTitle( "Processos: " + Tabela( 'JW', cAssunto, .F. ), "Período: " + aMeses[1][MESES_MESANOD] + " até " + aTail( aMeses)[MESES_MESANOD] + " - Abertura: " + cLit, CLR_HBLUE, A_CENTER, GRP_TITLE )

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
nSerie1 := oGrafico:CreateSerie( IIf( nTipoGraf == 1, GRP_BAR, GRP_LINE ) , 'Em aberto', 0, .T. )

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
@ -150, -150 Button oBtn Prompt 'ZE' Action oDlg:End() Of oDlg
oBtn:SetFocus()

Activate Dialog oDlg Centered

Return NIL



//--------------------------------------------------------------------
/*/{Protheus.doc} AtuSX1
Atualização do SX1 - Perguntas

@author TOTVS Protheus
@since  12/11/2013
@obs    Gerado por EXPORDIC - V.4.19.8.1 EFS / Upd. V.4.17.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function AtuSX1()
Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aDados   := {}
Local aEstrut  := {}
Local aStruDic := SX1->( dbStruct() )
Local nI       := 0
Local nJ       := 0
Local nTam1    := Len( SX1->X1_GRUPO )
Local nTam2    := Len( SX1->X1_ORDEM )

aEstrut := {"X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
			"X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
			"X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
			"X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
			"X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
			"X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
			"X1_IDFIL"   }

aAdd( aDados, {'JURG002','01','Quantidade de Meses ?','Quantidade de Meses ?','Quantidade de Meses ?','MV_CH1','N',2,0,0,'G','NaoVazio() .and. u_JurEntre(2,12,MV_PAR01)','MV_PAR01','','','','12','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aDados, {'JURG002','02','Mes Referencia ?','Mes Referencia ?','Mes Referencia ?','MV_CH2','N',2,0,0,'G','NaoVazio() .and. u_JurEntre(1,12,MV_PAR02)','MV_PAR02','','','','10','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aDados, {'JURG002','03','Ano Referencia ?','Ano Referencia ?','Ano Referencia ?','MV_CH3','N',4,0,0,'G','NaoVazio()','MV_PAR03','','','','2013','','','','','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aDados, {'JURG002','04','Considerar a Data ?','Considerar a Data ?','Considerar a Data ?','MV_CH4','C',1,0,1,'C','','MV_PAR04','Entrada','Entrada','Entrada','1','','Inclusao','Inclusao','Inclusao','','','','','','','','','','','','','','','','','','','','','',''} )
aAdd( aDados, {'JURG002','05','Assunto Juridico ?','Assunto Juridico ?','Assunto Juridico ?','MV_CH5','C',2,0,0,'G','','MV_PAR05','','','','01','','','','','','','','','','','','','','','','','','','','','JW','','','','',''} )
aAdd( aDados, {'JURG002','06','Tipo do Grafico ?','Tipo do Grafico ?','Tipo do Grafico ?','MV_CH6','C',1,0,1,'C','','MV_PAR06','Barras','Barras','Barras','1','','Linhas','Linhas','Linhas','','','','','','','','','','','','','','','','','','','','','',''} )


//
// Atualizando dicionário
//
dbSelectArea( "SX1" )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aDados )
	If !SX1->( dbSeek( PadR( aDados[nI][1], nTam1 ) + PadR( aDados[nI][2], nTam2 ) ) )
		RecLock( "SX1", .T. )
		For nJ := 1 To Len( aDados[nI] )
			If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
				SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aDados[nI][nJ] ) )
			EndIf
		Next nJ
		MsUnLock()
	EndIf
Next nI

RestArea( aAreaDic )
RestArea( aArea )

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} VCodAssJur
Validação do código do assunto jurídico 

@Param cTmpCod -> Código do assunto a ser verificado

@author Rafael Rezende Costa
@since  27/11/2014

@version 1.0
/*/
//--------------------------------------------------------------------
Static Function VCodAssJur(cTmpCod)
Local lRet := .F.

	If !EMPTY(cTmpCod) .AND. !( JurGetDados('NYB', 1, xFilial('NYB') + cTmpCod, 'NYB_COD') == NIl ) .AND. JurGetDados('NYB', 1, xFilial('NYB') + cTmpCod, 'NYB_COD') <> " "
		lRet := .T.
	EndIf
	
Return lRet
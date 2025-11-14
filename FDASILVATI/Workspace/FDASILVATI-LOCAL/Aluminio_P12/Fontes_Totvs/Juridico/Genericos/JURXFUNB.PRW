#INCLUDE "JURXFUNB.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE "FWMVCDEF.CH"

#DEFINE PARFILATU	1
#DEFINE PARFILBKP	2
#DEFINE PARFILREC	3
#DEFINE PARFILTAM	3

//-------------------------------------------------------------------
/*/{Protheus.doc} IsJurTab
Calcula a soma de todos os registros de um determinado campo de valor de qualquer tabela do modulo SIGAJURI.
Que faz referência a tabela de Assunto Jurídico (NSZ) através do campo CAJURI

Uso Geral.

@param 	cNomeCampo      	Nome do campo para ser somado
@param 	cAliasTabela 	    Alias da tabela
@param 	cAssuntoJuridico  	Código do Assunto Jurídico (CAJURI)
@param 	cRestricao       	Restrição para soma, notação em SQL
@param 	nValor           	Valor numérico do registro corrente

@Return nRet	         	Valor numérico de retorno

@sample
JURSOMA( 'NT3_VALOR', 'NT3', M->NT3_CAJURI, "AND NT3_MOVFIN = '1' ")

@author Raphael Zei
@since 23/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSOMA( cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestricao, nValor, cTipoPedido)
Local nRet    := 0
Local cTmp    := GetNextAlias()
Local cQuery  := ''
Local aArea   := GetArea()
Local aCampos := {}

ParamType 0 Var cNomeCampo       As Character
ParamType 1 Var cAliasTabela     As Character
ParamType 2 Var cAssuntoJuridico As Character
ParamType 3 Var cCodigo          As Character
ParamType 4 Var cRestricao       As Character Optional Default ''
ParamType 5 Var nValor           As Numeric

Default cTipoPedido := ""

If Empty(cTipoPedido)
	cQuery += "SELECT SUM( ROUND(" +cNomeCampo+ ",2) ) SOMA "
Else
	aCampos := JURGetCampos(cTipoPedido)
	cQuery += "SELECT SUM( ROUND(" +cNomeCampo+ ",2) + ROUND(" +aCampos[1][1]+ ",2) + ROUND(" +aCampos[1][2]+ ",2) ) SOMA "
Endif

cQuery += "  FROM " + RetSqlName( cAliasTabela ) + " " + cAliasTabela
cQuery += " WHERE " + cAliasTabela + "_FILIAL = '" + xFilial( cAliasTabela ) + "' "
cQuery += "   AND " + cAliasTabela + "_CAJURI =  '" + cAssuntoJuridico + "' "
cQuery += "   AND " + cAliasTabela + "_COD <>  '" + cCodigo + "' "
cQuery += "   AND " + cAliasTabela + ".D_E_L_E_T_ = ' ' "
cQuery += cRestricao
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

If !(cTmp)->( EOF() )
	nRet := (cTmp)->SOMA + nValor
EndIf

(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURSITPROC
Verifica a situação do processo e as configurações para poder alterá-lo
com justificativa ou bloquear a alteração

Uso Geral.

@param 	cAssJur      	Código do Assunto Jurídico
@param 	cParametro 	    Nome do parâmetro da tela a verificar a permissão de operações

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 04/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSITPROC(cAssJur, cParametro, lAltSituac)
Local lRet      := .F.
Local lCtrlMsg	:= .T.
Local cSituacao := ""
Local dEncerra  := ctod('')
Local aArea     := GetArea()
Local oModel    := FWModelActive()

If IsPesquisa()

	If IsInCallStack('JURA095')
		dEncerra := If (!Empty(M->NSZ_DTENCE),M->NSZ_DTENCE,NSZ->NSZ_DTENCE)
		cSituacao:= (M->NSZ_SITUAC)
		If cSituacao == JurGetDados('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_SITUAC') .And. lAltSituac
			lAltSituac := .F.
			dEncerra := JurGetDados('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_DTENCE')
		EndIf
	Else
		cSituacao:= JurGetDados('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_SITUAC')
		dEncerra := JurGetDados('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_DTENCE')
	EndIf

Else

	If  oModel:GetId() == 'JURA095'
		dEncerra := If (!Empty(FwFldGet('NSZ_DTENCE')),FwFldGet('NSZ_DTENCE'),NSZ->NSZ_DTENCE)
		cSituacao:= FwFldGet('NSZ_SITUAC')
		If cSituacao == JurGetDados('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_SITUAC') .And. lAltSituac
			lAltSituac := .F.
			dEncerra := JurGetDados('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_DTENCE')
		EndIf
	Else
		cSituacao:= JurGetDados('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_SITUAC')
		dEncerra := JurGetDados('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_DTENCE')
	EndIf

EndIF

ParamType 2 Var lAltSituac As Logical Optional default .F.

If IsInCallStack('J063Remanj')
	lRet := .T.
Else
	If (GetMV(cParametro,, '2') == '1') .And.;
		( ( lAltSituac .And. cSituacao == '1') .Or. ( !lAltSituac .And. cSituacao == '2' ) )

		If (GetMV('MV_JTVENJF',, '2') == '1')

			If ApMsgYesNo(STR0007 + DTOC(dEncerra) + STR0008)
				//0 Se o usuário finalizar a operação com o botão confirmar;
				//1 Se o usuário finalizar a operação com o botão cancelar;
				lRet := ( FWExecView(STR0003,'JURA166',3,,{||.T.} ) == 0)
			Else
				lCtrlMsg := .F.
				JurMsgOk(STR0025)//Alterações não foram salvas
			EndIf

			If !lRet .And. lCtrlMsg
				JurMsgErro(STR0011)
			EndIf

		Else
			If cSituacao == '2' .Or. lAltSituac
				JurMsgErro(STR0009)
			Else
				lRet := .T.
			Endif
		EndIf
	Else
		lRet := .T.
	EndIf

EndIf

RestArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} IsJurTab
Retorna o código do cliente e o número do caso do assunto jurídico.

Uso Geral.

@param 	cAssuntoJuridico  	Código do Assunto Jurídico (CAJURI)
@param 	lTipo           	Informa o tipo de retorno: .T. para utilização do SIGAJURI (com os zeros a esquerda)
.F. para utilização do GED      (sem os zeros a esquerda)
@Return aRet	         	Array de retorno 1- Código do Cliente, 2- Número do Caso

@sample
JURSOMA( 'NT3_VALOR', 'NT3', M->NT3_CAJURI, "AND NT3_MOVFIN = '1' ")

@author Raphael Zei
@since 23/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURCLICAS0( cAssuntoJuridico, lTipo )
Local aRet     := {}
Local cAssunto := GetNextAlias()
Local cQuery   := ''
Local aArea    := GetArea()

ParamType 0 Var cAssuntoJuridico As Character
ParamType 1 Var lTipo            As Logical default .T.

cQuery += "SELECT NSZ_CCLIEN, NSZ_NUMCAS "
cQuery += "  FROM " + RetSqlName( 'NSZ' ) + '"NSZ"'
cQuery += " WHERE NSZ_FILIAL = '" + xFilial( 'NSZ' ) + "' "
cQuery += "   AND NSZ_COD =  '" + cAssuntoJuridico + "' "
cQuery += "   AND NSZ.D_E_L_E_T_ = ' ' "

dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cAssunto, .T., .F. )

TcSetField( cAssunto, 'NSZ_CCLIEN', 'C', TamSX3('NSZ_CCLIEN')[1], 0 )
TcSetField( cAssunto, 'NSZ_NUMCAS', 'C', TamSX3('NSZ_NUMCAS')[1], 0 )

if lTipo
	(cAssunto)->( dbEVal( { || aAdd( aRet, { (cAssunto)->NSZ_CCLIEN, (cAssunto)->NSZ_NUMCAS } ) } ,, { || !EOF() } ) )
else
	(cAssunto)->( dbEVal( { || aAdd( aRet, { AllTrim(STR(VAL((cAssunto)->NSZ_CCLIEN))), AllTrim(STR(VAL((cAssunto)->NSZ_NUMCAS))) } ) } ,, { || !EOF() } ) )
endif

(cAssunto)->( dbCloseArea() )

RestArea( aArea )

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURQRYRD0
Monta a query de participantes conforme o parâmetro de retorno

@param 	cTipo Tipo do retorno dos participantes
1 - Funcionários Ativos
2 - Sócios
3 - Sócios ou Revisores
4 - Assinam Fatura

@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JQRYRD0AT(cTipo)
Local cQuery   := ""
//1 - Todos os ativos, 2 - Sócios Ativos, 3 - Sócio ou revisores Ativos
IF cTipo == '1' .OR. cTipo == '2' .OR. cTipo == '3'
	cQuery := "	SELECT RD0.RD0_SIGLA, RD0.RD0_CODIGO, RD0.RD0_NOME, RD0.R_E_C_N_O_ RD0RECNO"
	cQuery += "   FROM "+RetSqlName("RD0")+" RD0, "
	cQuery += " 			 "+RetSqlName("NUR")+" NUR  "
	cQuery += " WHERE RD0.D_E_L_E_T_ = ' ' "
	cQuery += "   AND NUR.D_E_L_E_T_ = ' ' "
	cQuery += "   AND RD0.RD0_FILIAL = '" + xFilial( "RD0" ) + "'"
	cQuery += "   AND NUR.NUR_FILIAL = '" + xFilial( "NUR" ) + "'"
	cQuery += "   AND RD0.RD0_CODIGO = NUR.NUR_CPART  "
	cQuery += "   AND RD0.RD0_MSBLQL = '2' "
	cQuery += "   AND RD0.RD0_TPJUR = '1' "

	IF cTipo == '2'
		cQuery += "   AND NUR.NUR_SOCIO  = '1'
	Elseif cTipo == '3'
		cQuery += "   AND (NUR.NUR_SOCIO  = '1' OR  NUR.NUR_REVFAT = '1')
	EndIf

	//4 - Participantes ativos cuja categoria pode assinar fatura
ElseIf cTipo == '4'
	cQuery := "	SELECT RD0.RD0_CODIGO, RD0.RD0_NOME, RD0.R_E_C_N_O_ RD0RECNO "
	cQuery += "   FROM "+RetSqlName("RD0")+" RD0, "
	cQuery += " 			 "+RetSqlName("NUR")+" NUR  "
	cQuery += " 			 "+RetSqlName("NRN")+" NRN  "
	cQuery += " WHERE RD0.D_E_L_E_T_ = ' ' "
	cQuery += " 	AND NUR.D_E_L_E_T_ = ' ' "
	cQuery += "   AND NRN.D_E_L_E_T_ = ' ' "
	cQuery += "   AND RD0.RD0_FILIAL = '" + xFilial( "RD0" ) + "'"
	cQuery += "   AND NUR.NUR_FILIAL = '" + xFilial( "NUR" ) + "'"
	cQuery += "   AND RD0.RD0_FILIAL = NRN.NRN_FILIAL "
	cQuery += "   AND RD0.RD0_CODIGO = NUR.NUR_CPART  "
	cQuery += "   AND NUR.NUR_CCAT   = NRN.NRN_COD    "
	cQuery += "   AND RD0.RD0_MSBLQL = '2' "
	cQuery += "   AND NRN.NRN_ASSINA = '1'            "

Else //Se não for de nenhum tipo definido taz o record vazio (where 1=2).
	cQuery := "	SELECT RD0.RD0_CODIGO, RD0.RD0_NOME, RD0.R_E_C_N_O_ RD0RECNO"
	cQuery += "   FROM "+RetSqlName("RD0")+" RD0 "
	cQuery += " WHERE RD0.D_E_L_E_T_ = ' ' "
	cQuery += "   AND RD0.RD0_FILIAL = '" + xFilial( "RD0" ) + "'"
	cQuery += "	  AND '1' = '2' "
EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JURRD0
Verifica se o valor do campo de participante é válido quando o mesmo o
digita no campo
Uso Geral.

@param 	cMaster  	Fields ou Grid a ser verificado
@Return cCampo	    Campo de participante a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não

@sample
ExistCpo('RD0',M->NTE_CPART,1).AND.JURRD0('NTEDETAIL','NTE_CPART')

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURRD0(cMaster, cCampo, cTipo, lSigla)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := JQRYRD0AT(cTipo)
Local cAlias   := GetNextAlias()
Local oModel   := FWModelActive()
Local cCodSig  := oModel:GetValue(cMaster, cCampo)

Default lSigla := .F.

If !lSigla
	cQuery += " AND RD0_CODIGO = '" + cCodSig + "'"
Else
	cQuery += " AND RD0_SIGLA = '" + cCodSig + "'"
EndIf

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

If !(cAlias)->( EOF() )
		lRet := .T.
Else
	JurMsgErro(STR0010)
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURF3RD0AT
Monta a consulta padrão participantes ativos
Uso Geral.
@param 	cTipo Tipo do retorno dos participantes
1 - Funcionários Ativos
2 - Sócios
3 - Sócios ou Revisores
4 - Assinam Fatura

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample
Consulta padrão específica RD0ATV

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURF3RD0AT(cTipo)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := JQRYRD0AT(cTipo)
Local aPesq    := {"RD0_SIGLA","RD0_CODIGO","RD0_NOME"}
Local cTabela  := ""
Local cTela    := ""  //Modelo utilizado para visualizacao do registro
Local lVisual  := .F. //Indica se a opcao de visualizacao estara presente

cQuery := ChangeQuery(cQuery, .F.)

uRetorno := ''

RestArea( aArea )

If cTipo == '1' .Or. cTipo == '2' .Or. cTipo == '3'
	cTabela := "RD0"
	cTela   := "JURA159"
	lVisual := .T.
EndIf

If JurF3Qry( cQuery, 'JURRD0', 'RD0RECNO', @uRetorno, Nil, aPesq, cTela, Nil, Nil, lVisual, cTabela )
	RD0->( dbGoto( uRetorno ) )
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURGRUPOAJ
Separa os campos em grupos na tela para inclusão das informações de
assunto jurídico
Uso Geral.

@param cTabela  	Tabela a ser utilizada, para verificar se possui folders
@param oStruct	    FWFormStruct a ser verificado
@param aCampos	 	Array dos campos referentes ao Assunto Juridico (segundo grupo)
@param cTitGrupo1	Título do primeiro grupo
@param cTitGrupo2	Título do segundo grupo

@sample
JURGRUPOAJ( 'NTA', oStruct, {'NTA_CCLIEN','NTA_LCLIEN','NTA_DCLIEN','NTA_NUMCAS','NTA_PATIVO','NTA_PPASSI',;
'NTA_DSITUA','NTA_NUMPRO','NTA_DTDIST'},STR0009, STR0020 )

@author Juliana Iwayama Velho
@since 17/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURGRUPOAJ( cTabela, oStruct, aCampos, cTitGrupo1, cTitGrupo2 )
Local aArea      := GetArea()
Local aAreaSXA   := SXA->( GetArea() )
Local lTemFolder := .F.
Local nI         := 0

SXA->( dbSetOrder( 1 ) )
lTemFolder := SXA->( dbSeek( cTabela ) ) //ainda não está sendo utilizado

oStruct:AddGroup(cTitGrupo1, "1", {} )
oStruct:AddGroup(cTitGrupo2, "2", {} )

aEval( oStruct:aFields, { |x,y| oStruct:SetGroupField(oStruct:aFields[y][1],"1") } )

For nI := 1 To Len( aCampos )
	oStruct:SetGroupField(aCampos[nI],"2")
Next

RestArea( aAreaSXA )
RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JAVLDCAMPO
Verifica se o valor informado para um campo pertence a um registro validado por outro campo
Uso Geral.

@param 	cMaster  		Fields ou Grid a ser verificado
@param  cCampo	  	Campo do Fields ou Grid a ser verificado
@param 	cTabela   	Tabela que será consultada
@param 	cTabCampo 	Campo da Tabela de consulta que será validado
@param 	cValValido	Valor que indicará se o campo da tabela é valido

@Return lRet	 	.T./.F. As informações são bcválidas ou não

@sample
(ExistCpo('NRB',M->NSZ_CAREAJ,1).AND.(JAVLDCAMPO('NSZMASTER', 'NSZ_CAREAJ', 'NRB', 'NRB_ATIVO', '1' ))).OR.Vazio()

(ExistCpo('CTO',M->NRE_MOEDA,1).AND.(JAVLDCAMPO('NREMASTER', 'NRE_MOEDA', 'CTO', 'CTO_BLOQ', '2' ))).OR.Vazio()

@author Juliana Iwayama Velho / David Gonçalves Fernandes
@since 25/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAVLDCAMPO(cMaster, cCampo, cTabela, cTabCampo , cValValido,aCmpMoeda)
Local lRet		:= .F. 
Local aArea	:= GetArea()
Local cTmpTab	:= ''		
Local oModel	:= FWModelActive()

Default cMaster		:= '#'		 
Default cCampo		:= '#'
Default cTabela		:= '#' 
Default cTabCampo		:= '#'
Default cValValido	:= '#'
Default aCmpMoeda 	:= {}

If cMaster	<> '#'.And.cCampo<>'#'.And.cTabela <>'#'
	
	//<- Chamada da função pela consulta padrão "JURCTO", atraves do grid de "Modelo de Contrato" /SIGAJURI ->
	If IsInCallStack("JURA132") .And. (oModel:cID == 'MODEL')
		oModel:= FWLoadModel( "JURA132" )
		lRet := JurGetDados(cTabela, 1 , xFilial(cTabela) + M-> &cCampo , cTabCampo) == cValValido
	Else
		lRet := JurGetDados(cTabela, 1 , xFilial(cTabela) + oModel:GetValue(cMaster,cCampo) , cTabCampo) == cValValido
	EndIf
	
	If !lRet
		JurMsgErro(STR0010)
	EndIf
	
	If lRet .And. cCampo == 'NSZ_CAREAJ'
		IF ExistCpo('NRB',M->NSZ_CAREAJ,1)
			lRet := JurVldRest('NRB',M->NSZ_CAREAJ)
		ELSE
			lRet := .F.
		EndIF	
	ElseIf lRet .And. Len(aCmpMoeda) > 0 
		lRet := ExistCpo('CTO',M->&cCampo,1)
	EndIf

EndIF

// Valida se a moeda preenchida esta condizente com o período cadastrada.
If lRet.And.Len(aCmpMoeda) > 0
	If !Empty(aCmpMoeda[1]) .And. !Empty(aCmpMoeda[2]) // Necessário esta preenchida para entrar na validação			
		lRet := JurVinMoe(aCmpMoeda[1],aCmpMoeda[2] )		
	EndIF
EndIf

RestArea( aArea )

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JIndiceConstante
/*/
//-------------------------------------------------------------------
Function JIndiceConstante (oView, cModel, cCampo)
JConstante ( 'I', cModel, cCampo )
oView:Refresh()
Return Nil

Function JJurosConstante (oView, cModel, cCampo)
JConstante ( 'J', cModel, cCampo )
oView:Refresh()
Return Nil

Function JConstante ( cTipo, cModel, cCampo )
Local aArea     := GetArea()
Local oModel    := FWModelActive()
Local cIdBrowse := ''
Local oDlg
Local oTela
Local oPnlBrw
Local oBtnVlrBase
Local oBtnVlrAtual
Local oBtnIndBase
Local oBtnIndAtual
Local oBtnAbreSoma
Local oBtnFechaSoma
Local oBtnVlrJuros
Local oBtnQtdDias
Local oBtnQtdMeses
Local oBtnSair

aCoord := { 0, 0, 400, 200 }

nOperacao := oModel:GetOperation()

if nOperacao > 2 .and. nOperacao < 6

	Define MsDialog oDlg FROM aCoord[1], aCoord[2] To aCoord[3], aCoord[4] Pixel

	oTela     := FWFormContainer():New( oDlg )
	cIdBrowse := oTela:createHorizontalBox( 100 )
	oTela:Activate( oDlg, .F. )
	oPnlBrw   := oTela:GeTPanel( cIdBrowse )

	if cTipo = 'I'

		oBtnVlrBase  :=tButton():New(05,25,'Valor Base'      ,oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {VAL_BASE}'  ), oDlg:End()},50,12,,,,.T.)
		oBtnIndBase  :=tButton():New(20,25,'Índice Base'     ,oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {IND_BASE}'  ), oDlg:End()},50,12,,,,.T.)
		oBtnIndAtual :=tButton():New(35,25,'Índice Atual'    ,oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {IND_ATUAL}' ), oDlg:End()},50,12,,,,.T.)
		oBtnAbreSoma :=tButton():New(50,25,'Abrir Somatória' ,oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + '['            ), oDlg:End()},50,12,,,,.T.)
		oBtnFechaSoma:=tButton():New(65,25,'Fechar Somatória',oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ']'            ), oDlg:End()},50,12,,,,.T.)

	elseif cTipo = 'J'

		oBtnVlrAtual:=tButton():New(05,25,'Valor Atual',oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {VAL_ATUAL}' ), oDlg:End()},50,12,,,,.T.)
		oBtnVlrJuros:=tButton():New(20,25,'Valor Juros',oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {VAL_JUROS}' ), oDlg:End()},50,12,,,,.T.)
		oBtnQtdDias :=tButton():New(35,25,'Qtde. Dias' ,oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {QTD_DIAS}'  ), oDlg:End()},50,12,,,,.T.)
		oBtnQtdMeses:=tButton():New(50,25,'Qtde. Meses',oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {QTD_MESES}' ), oDlg:End()},50,12,,,,.T.)

	endif;

	oBtnSair:=tButton():New(185,25,'Sair',oDlg,{||oDlg:End()},50,12,,,,.T.)

	Activate MsDialog oDlg Centered

endif

RestArea( aArea )

Return NIL

Function JurLoadCon( oGrid, cAlias, cEntida, cChvEnt )
Local aArea      := GetArea()
Local aAreaSU5   := GetArea()
Local aLine      := {}
Local aRet       := {}
Local aStruct    := {}
Local cQuery     := ''
Local cSelect    := ''
Local cTmp       := ''
Local nX         := 0
Local nI         := 0
Local oModel     := oGrid:GetModel()
Local oModelAC8
nOperation := oModel:GetOperation()

SU5->( dbSetOrder( 1 ) )

If !( nOperation == MODEL_OPERATION_INSERT )
	aStruct   := oGrid:oFormModelStruct:GetFields()

	For nX := 1 To Len( aStruct )
		If aStruct[nX][MODEL_FIELD_TIPO] <> "M" .AND. ( cAlias )->( FieldPos( aStruct[nX][MODEL_FIELD_IDFIELD] ) ) <> 0
			cSelect += ", " + aStruct[nX][MODEL_FIELD_IDFIELD]
		EndIf
	Next nX

	cSelect := SubStr( cSelect, 2 ) + " "

	If  cAlias == 'AC8'
		cQuery := " SELECT " + PrefixoCpo( cAlias ) + "_FILIAL, R_E_C_N_O_ RECNO, " + cSelect
		cQuery += "   FROM " + RetSqlName( cAlias ) + " " + cAlias + " "
		cQuery += "  WHERE AC8_FILIAL = '" + xFilial( 'AC8' ) + "' "
		cQuery += "    AND AC8_FILENT = '" + xFilial( cEntida ) + "' "
		cQuery += "    AND AC8_ENTIDA = '" + cEntida + "' "
		cQuery += "    AND AC8_CODENT = '" + cChvEnt + "' "
		cQuery += "    AND AC8.D_E_L_E_T_ = ' ' "
		cQuery += "    AND D_E_L_E_T_ = ' ' "

		cTmp := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

		For nX := 1 To Len( aStruct )
			If ( aStruct[nX][MODEL_FIELD_TIPO] <> "C" .AND. (cTmp)->( FieldPos( aStruct[nX][MODEL_FIELD_IDFIELD] ) ) <> 0 )
				TcSetField( cAlias, aStruct[nX][MODEL_FIELD_IDFIELD], aStruct[nX][MODEL_FIELD_TIPO], aStruct[nX][MODEL_FIELD_TAMANHO], aStruct[nX][MODEL_FIELD_DECIMAL] )
			EndIf
		Next

		While !(cTmp)->( EOF() )
			aLine := {}

			For nX := 1 To Len( aStruct )

				If (cTmp)->( FieldPos( aStruct[nX][MODEL_FIELD_IDFIELD] ) ) <> 0
					aAdd( aLine, (cTmp)->( FieldGet( FieldPos( aStruct[nX][MODEL_FIELD_IDFIELD] ) ) ) )
				Else
					aAdd( aLine, CriaVar( aStruct[nX][MODEL_FIELD_IDFIELD]  ) )
				EndIf

			Next nX

			aAdd( aRet, { (cTmp)->RECNO, aLine } )

			(cTmp)->( dbSkip() )
		End

		(cTmp)->( dbCloseArea() )

	ElseIf cAlias == 'SU5'

		oModelAC8 := oModel:GetModel( 'AC8DETAIL' )

		For nI := 1 To oModelAC8:GetQtdLine()
			oModelAC8:GoLine( nI )
			cCodCont := oModelAC8:GetValue( 'AC8_CODCON' )

			If SU5->( dbSeek( xFilial( 'SU5' ) + cCodCont )  )
				aLine := {}

				For nX := 1 To Len( aStruct )

					If  (cAlias)->( FieldPos( aStruct[nX][MODEL_FIELD_IDFIELD] ) ) <> 0
						aAdd( aLine, (cAlias)->( FieldGet( FieldPos( aStruct[nX][MODEL_FIELD_IDFIELD] ) ) ) )
					Else
						aAdd( aLine, CriaVar( aStruct[nX][MODEL_FIELD_IDFIELD]  ) )
					EndIf

				Next nX

				aAdd( aRet, { (cAlias)->( RECNO()) , aLine } )

			EndIf
		Next

	EndIf

EndIf

If Empty( aRet )
	aLine := {}
	For nX := 1 To Len( aStruct )
		aAdd( aLine, CriaVar( aStruct[nX][MODEL_FIELD_IDFIELD] ) )
	Next
	aAdd( aRet, { 0, aLine } )
EndIf

RestArea( aAreaSU5 )
RestArea( aArea )

Return aRet

Function JurSetCon( oModel, cEntida, cChvEnt )
Local lRet    := .T.
Local cFilEnt := xFilial( cEntida )
Local cFilAC8 := xFilial('AC8')
Local nI

oModelSU5  := oModel:GetModel( 'SU5DETAIL' )
oModelAC8  := oModel:GetModel( 'AC8DETAIL' )

nQtdLinAC8 := oModelAC8:GetQtdLine()

For nI := 1 To Len( oModelSU5:aCols )

	oModelSU5:GoLine( nI )

	If nI > nQtdLinAC8  .or. INCLUI

		If !oModelSU5:IsDeleted()

			// Grava dados de relacionamento
			If nI > 1
				oModelAC8:AddLine()
			EndIf

			If !(oModelAC8:LoadValue( 'AC8_FILIAL', cFilAC8 ) .AND. ;
				oModelAC8:LoadValue(  'AC8_FILENT', cFilEnt ) .AND. ;
				oModelAC8:LoadValue(  'AC8_ENTIDA', cEntida ) .AND. ;
				oModelAC8:LoadValue(  'AC8_CODENT', cChvEnt ) .AND. ;
				oModelAC8:LoadValue(  'AC8_CODCON', oModelSU5:GetValue('U5_CODCONT') ) )
				JurMsgErro( 'Erro ao gravar na tabela de relacionamento de contato' )
				lRet := .F.
			Endif

		EndIf

	Else

		If oModelSU5:IsDeleted()
			// Deletou o contato deleta a relacao
			oModelAC8:GoLine( nI )
			oModelAC8:DeleteLine()
			// Retorna a SU5 porque quem é deletado é so a relacao
			oModelSU5:UnDeleteLine()
		Endif

	EndIf

Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURGENF3
Cria uma consulta padrão com os campos que fazem parte da tabela

@param	cTabela   Identificador da tabela que será carregado os dados
@sample
JURGENF

@author Clóvis Eduardo Teixeira
@since 29/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURGENF3()

Local aCpos     := {}       //Array com os dados
Local aRet      := {}       //Array do retorno da opcao selecionada
Local oDlg                  //Objeto Janela
Local oLbx                  //Objeto List box
Local cTitulo   := STR0009  //Titulo da janela --Campos do sitema
Local cNoCpos   := ""
Local cDescr    := STR0012
Local cTabela   := "NSZ"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procurar campo no SX3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
SX3->(dbSetOrder(1))
SX3->(dbSeek(M->cTabela))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega o vetor com os campos da tabela selecionada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

While !SX3->(Eof()) .And. X3_ARQUIVO == M->cTabela

	If X3USO(SX3->X3_USADO) .AND. SX3->X3_CONTEXT <> "V" .AND. !AllTrim(SX3->X3_CAMPO) $ cNoCpos
		aAdd( aCpos, { SX3->X3_CAMPO, SX3->&cDescr } )
	EndIf

	SX3->(DbSkip())

Enddo

If Len( aCpos ) > 0

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,500 PIXEL

	@ 10,10 LISTBOX oLbx FIELDS HEADER STR0010, STR0011  SIZE 230,95 OF oDlg PIXEL

	oLbx:SetArray( aCpos )
	oLbx:bLine     := {|| {aCpos[oLbx:nAt,1], aCpos[oLbx:nAt,2]}}
	oLbx:bLDblClick := {|| {oDlg:End(), aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2]}}}

	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION (oDlg:End(), aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2]})  ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER

	oEnch:Refresh()

EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA094VNT9
Valida se o envolvido pertence ao processo.
Uso Geral.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 16/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAVLDNT9( cEnvolv, cAssJur )
Local aArea    := GetArea()
Local aAreaNT9 := NT9->( GetArea() )
Local lRet     := .F.

If !Empty(cEnvolv)

	NT9->( dbSetOrder( 2 ) )
	If NT9->( dbSeek( xFilial( 'NT9' ) + cAssJur ) )

		While !NT9->( EOF() ) .AND. xFilial( 'NT9' ) + cAssJur == NT9->NT9_FILIAL + NT9->NT9_CAJURI
			If (cEnvolv == NT9->NT9_COD)
				lRet := .T.
				Exit
			Endif
			NT9->( dbSkip() )
		End

	EndIf

	If !lRet
		JurMsgErro( STR0010 )
	EndIf

Else
	lRet := .T.
EndIf

RestArea( aAreaNT9 )
RestArea( aArea )

Return lRet

Function JQRYNRL(cTipoA, cTipoS,cArea)
Local cQuery  := ""

	cQuery := "	SELECT NRL.NRL_COD, NRL.NRL_DESC, NRL.R_E_C_N_O_ NRLRECNO"
	cQuery += "   FROM "+RetSqlName("NRL")+" NRL, "
	cQuery += " 	   "+RetSqlName("NRB")+" NRB  "
	cQuery += " WHERE NRL.D_E_L_E_T_ = ' ' "
	cQuery += "   AND NRB.D_E_L_E_T_ = ' ' "
	cQuery += "   AND NRL.NRL_FILIAL = '" + xFilial( "NRL" ) + "'"
If !Empty (cTipoS)    //Quando se tratar de histórico, deve-se permitir vincular área inativa, por isso o parâmetro virá vazio.
	cQuery += "   AND NRL.NRL_ATIVO  = '"+cTipoS+"'"
EndIf
	cQuery += "   AND NRL.NRL_CAREA  =  '"+cArea+"'"
	cQuery += "   AND NRL.NRL_CAREA  =  NRB.NRB_COD"
	cQuery += "   AND NRB.NRB_FILIAL = '" + xFilial( "NRB" ) + "'"
If !Empty (cTipoA) //Quando se tratar de histórico, deve-se permitir vincular subárea inativa, por isso o parâmetro virá vazio.
	cQuery += "   AND NRB.NRB_ATIVO  = '"+cTipoA+"'"
EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JURNRLV
Verifica se o valor do campo de subárea é válido conforme a área ativa
e se a subárea está ativa também
Uso Geral.

@param 	cMaster  	Fields ou Grid a ser verificado
@param  cCampo	    Campo de código da subárea a ser verificado
@param  cTipoA		Se a área está ativa ou não (1=Sim;2=Não)
@param  cTipoS		Se a subárea está ativa ou não (1=Sim;2=Não)
@param  cArea		Área a ser verificada
@Return lRet	 	.T./.F. As informações são válidas ou não

@sample
(ExistCpo('NRL',M->NSZ_CSUBAR,1).AND.(JURNRLV('NSZMASTER','NSZ_CSUBAR','1','1',M->NSZ_CAREAJ))).OR.Vazio()

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURNRLV(cMaster, cCampo, cTipoA, cTipoS, cArea)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := JQRYNRL(cTipoA,cTipoS,cArea)
Local cAlias   := GetNextAlias()
Local oModel   := FWModelActive()

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NRL_COD == oModel:GetValue(cMaster,cCampo)
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0010)
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURNRLF3
Monta a consulta padrão de subárea
Uso Geral.
@param  cTipoA		Se a área está ativa ou não (1=Sim;2=Não)
@param  cTipoS		Se a subárea está ativa ou não (1=Sim;2=Não)

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 24/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURNRLF3(cTipoA, cTipoS)
Local lRet     := .F.
Local aArea    := GetArea()
Local cAreaNRL := ""
Local cQuery   := ""
Local oModel
Local aPesq			:= {"NRL_COD", "NRL_DESC"}

Default cTipoA := '1'
Default cTipoS := '1'

If IsPesquisa()

	If !Empty(M->NSZ_CAREAJ)
		cAreaNRL := M->NSZ_CAREAJ
	EndIf

Else

	oModel   := FwModelActive()

	If  oModel:GetId() == 'JURA095'  .Or. oModel:GetId() == 'JURA055'
		cAreaNRL := FwFldGet( 'NSZ_CAREAJ' )
	ElseIf  oModel:GetId() == 'JURA070'
		If "NUU_CSUBAR" $ readvar()
			cAreaNRL := FwFldGet( 'NUU_CAREAJ' )
		Else
			cAreaNRL := FwFldGet( 'NVE_CAREAJ' )
		EndIf
	EndIf

EndIf

cQuery := ChangeQuery(JQRYNRL(cTipoA,cTipoS,cAreaNRL), .F. )

uRetorno := ''

RestArea( aArea )

If JurF3Qry( cQuery, 'JURNRL', 'NRLRECNO', @uRetorno, , aPesq )
	NRL->( dbGoto( uRetorno ) )
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURCORVLRS
Realiza a correção monetária dos valores conforme assunto jurídico
Uso Geral.

@param  cTabela		Nome da tabela

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 15/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURCORVLRS(cTabela, cCajuri, lRecalculo, cFilBrw)
Local lRet 	  := .T.
Local aArea   := GetArea()
Local aAreaSX3:= SX3->( GetArea() )
Local aCampos := {}
Local cAssJur := &(cTabela+'->'+cTabela+'_CAJURI')
Local cFilJur := &(cTabela+'->'+cTabela+'_FILIAL')

Default cCajuri := ""
Default lRecalculo := .F.
Default cFilBrw := ""

If ApMsgYesNo(STR0014)

	If !Empty(cCajuri)
		cAssJur := cCajuri
	EndIF
	
	if !Empty(cFilBrw)
	   cFilJur := cFilBrw
	Endif

	dbSelectArea( 'SX3' )
	SX3->( dbSetOrder( 1 ) )
	SX3->( dbSeek( cTabela ) )
	While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == cTabela
		If X3USO(SX3->X3_USADO) .AND. SX3->X3_CONTEXT <> "V" .AND. SX3->X3_TIPO == 'N'
			aAdd( aCampos, X3_CAMPO )
		EndIf
		SX3->(DbSkip())
	End

	If !Empty(cAssJur)
		lRet := JURA002({ {cAssJur,cFilJur} },,,,aCampos,,,lRecalculo)
	EndIf

Else
	lRet := .F.
EndIf

RestArea(aAreaSX3)
RestArea(aArea   )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurValTpAs
Valida se o código do assunto jurídico pode ser utilizado pelo usuário
conforme o tipo de assunto jurídico vinculado ao mesmo.
Uso Geral.

@param  cAssJur		Código do assunto jurídico

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 21/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurValTpAs(cAssJur)
Local lRet  := .T.
Local cSQL  := ""
Local cAlias:= Nil
Local aArea := GetArea()

If !IsPesquisa() .And. !Empty(cAssJur)

	cSQL := "SELECT NSZ_COD CODIGO FROM "+RetSqlName("NSZ")+" NSZ"
	cSQL += " WHERE NSZ_FILIAL = '"+xFilial("NSZ")+"' "
	cSQL += "   AND NSZ.D_E_L_E_T_ = ' ' "
	cSQL += "   AND NSZ.NSZ_COD = '"+cAssJur+"'"

	if IsInCallStack( 'JURA076' ) .And. oCmbConfig <> NIL
		cSQL += "AND NSZ_TIPOAS IN (" + JurTpAsJr(__CUSERID,,oCmbConfig:cValor) + ") "
	elseif IsInCallStack( 'JURA162' )
		cSQL += "   AND NSZ.NSZ_TIPOAS IN (" + JurTpAsJr(__CUSERID) + ") "
	endif

	cSQL  := ChangeQuery(cSQL)
	cAlias:= GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),cAlias,.T.,.T.)

	If (cAlias)->(EOF())
		lRet := .F.
		JurMsgErro(STR0016)
	EndIf

	(cAlias)->( dbcloseArea() )

EndIf

RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurVDtDist
Valida se a data é superior a atual ou inferior a data de distribuição
Uso Geral.

@param  cCampoAs		Campo de assunto jurídico
@param  cCamposDt		Campo de data

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 22/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurVDtDist(cCampoAs,cCampoDt)
Local cAliasAtu  := Alias()
Local cAliasCpo  := ""
Local aArea      := GetArea()
Local aAreaNUQ   := NUQ->( GetArea() )
Local lRet       := .T.
Local cAssJur    := FwFldGet(cCampoAs)
Local dData      := FwFldGet(cCampoDt)
Local dDistrib   := ''
Local oModel     := FWModelActive()
Local aSaveLines := FWSaveRows()
Local oModelNUQ  := oModel:GetModel('NUQDETAIL')
Local nCt

//Tratamento para evitar a chamada da RetTitle sem que exista area selecionada
If Empty(cAliasAtu)
	cAliasCpo := Left(cCampoAs,3)

	If SubStr(cAliasCpo,3,1) == "_"
		cAliasCpo := "S" + SubStr(cAliasCpo,1,2)
	EndIf

	DbSelectArea(cAliasCpo)
EndIf

If oModelNUQ <> Nil
	For nCt := 1 To oModelNUQ:GetQtdLine()
		oModelNUQ:GoLine( nCt )
		If oModelNUQ:GetValue('NUQ_INSATU') == '1' .And. !oModelNUQ:IsDeleted()
			dDistrib := oModelNUQ:GetValue('NUQ_DTDIST')
		EndIf
	Next
EndIf

If !Empty(cAssJur) .And. !Empty(dDistrib) .And. !Empty(dData)
	If dData > Date()
		If ( (Alltrim(cCampoDt) <> 'NSZ_DTENVO') .Or. (GetMV('MV_JBLQDTF',, '1') == '1') )
			JurMsgErro(STR0019 + AllTrim(RetTitle(cCampoDt)) + STR0017)
			lRet := .F.
		EndIf
	Else
		If GetMV('MV_JBLQDIS',, '1') == '1'
			If !Empty(dDistrib)
				If (dData < dDistrib)
					JurMsgErro(STR0019 + AllTrim(RetTitle(cCampoDt)) + STR0018)
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

RestArea( aAreaNUQ )
RestArea(aArea)

FWRestRows( aSaveLines )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurTpAsJr
Função que verifica os tipo de assuntos jurídicos que o usuário esta
habilitado para filtrar os registros dos cadastros filhos, como Andamento,
Follow-up, Garantias, Despesas.

@Param  	cUser       Código do usuário
@param  	lSepara 	Boleano para concatenar os tipos para consulta padrão (.T./.F.)

@Return 	cTipoAj		Código(s) do(s) tipo(s) de assunto jurídico

@author Juliana Iwayama Velho
@since 05/07/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurTpAsJr(cUser,lSepara,dConf)
Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local aVetor    := {}
Local cTipoAj   := "'00'"  // '00' // By JPP - 07/03/2014 - 15:18 - Todos os dados desta função são retornados com aspas simples. Alem das apas simples, os dados devem estar entre aspas para consider a expressão com caracter e manter as aspas simples.
Local nI

Default lSepara := .T.
Default dConf   :=  ''

If Empty(dConf)

	BeginSql Alias cAliasQry
		SELECT DISTINCT NVJ.NVJ_CASJUR
		FROM %table:NVJ% NVJ, %table:NYB% NYB, %table:NVK% NVK
		WHERE NVJ.NVJ_FILIAL	= %xFilial:NVJ%
		AND NYB.NYB_FILIAL		= %xFilial:NYB%
		AND NVK.NVK_FILIAL		= %xFilial:NVK%
		AND NVJ.NVJ_CASJUR		= NYB.NYB_COD
		AND NVK.NVK_CPESQ			= NVJ.NVJ_CPESQ
		AND NVK_CUSER					= %Exp:cUser%
		AND NVK.%notDel%
		AND NVJ.%notDel%
		AND NYB.%notDel%
	EndSql

Else

	Do Case
		Case J162Active()
			cPesq := J162GetPesq()
		Case J163Active()
			cPesq := J163GetPesq()
	End Case	

	BeginSql Alias cAliasQry
		SELECT DISTINCT NVJ.NVJ_CASJUR
		FROM %table:NVJ% NVJ, %table:NYB% NYB, %table:NVK% NVK
		WHERE NVJ.NVJ_FILIAL	= %xFilial:NVJ%
		AND NYB.NYB_FILIAL		= %xFilial:NYB%
		AND NVK.NVK_FILIAL		= %xFilial:NVK%
		AND NVJ.NVJ_CASJUR		= NYB.NYB_COD
		AND NVK.NVK_CPESQ			= NVJ.NVJ_CPESQ
		AND NVK_CUSER					= %Exp:cUser%
		AND NVK.%notDel%
		AND NVJ.%notDel%
		AND NYB.%notDel%
		AND NVJ.NVJ_CPESQ = %Exp:cPesq%
	EndSql
EndIf

dbSelectArea(cAliasQry)
(cAliasQry)->(DbgoTop())

While !(cAliasQry)->( EOF())

	aAdd(aVetor, (cAliasQry)->NVJ_CASJUR )
	(cAliasQry)->(DbSkip())

End

If Len(aVetor) == 0
	Return cTipoAj
ElseIf Len(aVetor) == 1
	cTipoAj := "'"+aVetor[1]+"'"
Else
	If lSepara
		cTipoAj := ""
		For nI := 1 to LEN(aVetor)
			cTipoAj += "'"+aVetor[nI]+"'"
			If nI < LEN(aVetor)
				cTipoAj += ","
			Endif
		Next
	Else
		cTipoAj := "'"
		For nI := 1 to LEN(aVetor)
			cTipoAj += aVetor[nI]
			If nI < LEN(aVetor)
				cTipoAj += "/"
			Endif
		Next

		cTipoAj += "'"
	EndIf
Endif

(cAliasQry)->(dbCloseArea())

RestArea(aArea)

Return cTipoAj
//-------------------------------------------------------------------
/*/{Protheus.doc} JurGrpRest
Verifica o grupo de acesso para restrição do SIGAJURI
Uso Geral.

@Return cTipo	 	Clientes
					Correspondentes

@author Juliana Iwayama Velho
@since 18/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurGrpRest(cUser)
Local aArea  := GetArea()
Local aRet   := {}
Local nCt    := 0
Local cGrupo := ''
Local lRest  := .F.
Local cNome  := ''

Default cUser := __CUSERID

If !Empty(cUser)
	aRet := FWSFUsrGrps(cUser)

	For nCt:= 1 to Len(aRet)
		cGrupo:=Upper(AllTrim(FWGetNameGrp(aRet[nCt])))
		If !Empty(cGrupo)
			If cGrupo $ 'CLIENTES|CORRESPONDENTES|MATRIZ'
				lRest := .T.
				Exit
			EndIf
		EndIf
	Next
EndIf
If !lRest
	cGrupo := ''
EndIf

RestArea(aArea)

Return cGrupo

//-------------------------------------------------------------------
/*/{Protheus.doc} JurValSA2
Validação o correspondente conforme a disponibilidade do módulo
Jurídico e usuário ativo
Uso no cadastro de Instância.

@Return lRet	 	.T./.F. As informações são válidas ou não

@param  cEscritorio		Código do correspondente
@param  cLojaEsc		Loja do correspondente

@author Juliana Iwayama Velho
@since 21/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurValSA2(cEscritorio,cLojaEsc)
Local lRet     := .T.
Local cCorresp := ''
Local cLoja    := ''

cCorresp := FWFldGet(cEscritorio)
cLoja    := FWFldGet(cLojaEsc)

If JurGetDados('SA2', 1 , xFilial('SA2') + cCorresp + cLoja , 'A2_MJURIDI') <> '1' .Or.;
	JurGetDados('SA2', 1 , xFilial('SA2') + cCorresp + cLoja , 'A2_MSBLQL') <> '2'
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurValNW7(nCodFrCrr)
Validação dos campos de Formas de Correção caso código não seja vísivel na Cons. Padrão

@Return lRet	 	.T./.F. As informações são válidas ou não

@param  nCodFrCrr	Código da Forma de Correção

@author Tiago Martins
@since 23/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurValNW7(nCodFrCrr)
Local lRet	:= .T.


If J002ClrAtu()
	lRet:= .T.
EndIf

If JurGetDados('NW7',1,XFILIAL('NW7')+nCodFrCrr,'NW7_VISIV')=='2'
	lRet:= .F.
EndIf




Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurErrLog(cMemo,cTitulo)
Rotina adaptada da função MostraErro() para exibir uma janela de log
de erro a partir de um texto.

@Params		cMemo	texto para exibido na janela de log.
@Params		cTitulo	da janela de log

@Returns	Nil

@author Luciano Pereira dos Santos

@since 11/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurErrLog(cMemo,cTitulo)
Local oDlg     	:= nil
Local oFont    	:= nil
Local cFile     := ""
Local cMask    	:= STR0020 //"Arquivos Texto (*.TXT) |*.txt|"

Default cTitulo := "Error Log"

If !Empty(cMemo)

	DEFINE FONT oFont NAME "Courier New" SIZE 5,0

	DEFINE MSDIALOG oDlg TITLE cTitulo From 3,0 to 340,417 PIXEL

	@ 5,5 GET oMemo  VAR cMemo MEMO SIZE 200,145 OF oDlg PIXEL
	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:oFont:=oFont

	DEFINE SBUTTON  FROM 153,175 TYPE 1  ACTION oDlg:End() ENABLE OF oDlg PIXEL

	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,OemToAnsi(STR0021)),; //"Salvar Como..."
												 If(cFile == "",.t.,MemoWrite(cFile,cMemo)),oDlg:End()) ENABLE OF oDlg PIXEL

	DEFINE SBUTTON  FROM 153,115 TYPE 6  ACTION (JurPrtErr(cMemo),oDlg:End()) ENABLE OF oDlg PIXEL //Imprime

	ACTIVATE MSDIALOG oDlg CENTER

EndIf

Return Nil



//-------------------------------------------------------------------
/*/{Protheus.doc} JurPrtErr(cMemo)
Rotina auxiliar da função JurErrLog() para imprimir o conteudo da
janela do log.

@Params		cMemo	texto da janela de log para impresso.

@Returns	Nil

@author Luciano Pereira dos Santos

@since 11/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurPrtErr(cTexto)
Local nLinha	:= ""
Local nLin		:= 0
Local nX   		:= 0
Local cFileLog  := NomeAutoLog()

Default cTexto  := ""

If !Empty(cFileLog)
	If File(cFileLog)
		FErase(cFileLog)
	EndIf
EndIf

AutoGRLog(cTexto)
cFileLog := NomeAutoLog()

Private aReturn:= {STR0022, 1, STR0023, 1, 2, 1, "",1 }   //"Zebrado" ### "Administracao"

SetPrint(,cFileLog ,nil ,STR0024, cFileLog,'','',.F.,"",.F.,"M") //"Impressão do Log"
If nLastKey <> 27
	SetDefault(aReturn,"")
	nLinha:= MLCount(cTexto,132)
	For nX:= 1 To nLinha
		nLin++
		If nLin > 80
			nLin := 1
			@ 00,00 PSAY AvalImp(132)
		Endif
		@ nLin,000 PSAY Memoline(cTexto,132,nX)
	Next nX
	Set device to Screen
	MS_FLUSH()
EndIf

If File(cFileLog)
	FErase(cFileLog)
EndIf

Return Nil

///-------------------------------------------------------------------
/*/{Protheus.doc} JurIntJuri
Commit dos dados
@author Clóvis Eduardo Teixeira
@since 15/12/09
@version 1.0
/*/
//--------------------------------------------------------------------
Function JurIntJuri(cChave, cCajuri, cRotina, cOperacao)
Local cCliente  := JurGetDados('NSZ', 1, xFilial('NSZ') + cCajuri, 'NSZ_CCLIEN')
Local cLoja     := JurGetDados('NSZ', 1, xFilial('NSZ') + cCajuri, 'NSZ_LCLIEN')
Local aArea    	:= GetArea()

ChkFile("NV9")

	NV6->(dbSetOrder( 1 ))
	if NV6->(dbSeek(xFilial('NV6') +cCliente +cLoja +cRotina))
		Begin TransAction
			if RecLock('NV9', .T.)
				NV9->NV9_FILIAL := xFilial('NV9')
			  NV9->NV9_COD    := GetSXeNum("NV9","NV9_COD")
			  NV9->NV9_ROTINA := cRotina
			  NV9->NV9_TIPO   := AllTrim(cOperacao)
			  NV9->NV9_CHAVE  := cChave
			  NV9->NV9_CAJURI := cCajuri
			  NV9->NV9_CINTJU := NV6->NV6_COD
			  NV9->NV9_FLAGEN := "N"

			  MsUnlock()
			Endif
		End TransAction
	Endif

RestArea( aArea )

Return Nil


///-------------------------------------------------------------------
/*/{Protheus.doc} JurIntJuri
Commit dos dados
@author Clóvis Eduardo Teixeira
@since 15/12/09
@version 1.0
/*/
//--------------------------------------------------------------------
Function JURGetCampos(cTipoPedido)
Local aCampos := {}

	Do Case
		Case cTipoPedido == "P"
  		aAdd(aCampos, {"NSY_VLRMUL", "NSY_VLRJUR"})
		Case cTipoPedido == "1"
  		aAdd(aCampos, {"NSY_VLRMU1", "NSY_VLRJU1"})
		Case cTipoPedido == "2"
  		aAdd(aCampos, {"NSY_VLRMU2", "NSY_VLRJU2"})
		Case cTipoPedido == "T"
			aAdd(aCampos, {"NSY_VLRMT" , "NSY_VLRJUT"})
		Case cTipoPedido == "C"
			aAdd(aCampos, {"NSY_VLRMUC", "NSY_CLRJUC"})
		Case cTipoPedido == "PA"
  		aAdd(aCampos, {"NSY_MUATUA", "NSY_JURATU"})
		Case cTipoPedido == "1A"
  		aAdd(aCampos, {"NSY_MUATU1", "NSY_JUATU1"})
		Case cTipoPedido == "2A"
  		aAdd(aCampos, {"NSY_MUATU2", "NSY_JUATU2"})
		Case cTipoPedido == "TA"
			aAdd(aCampos, {"NSY_MUATT" , "NSY_JUATUT"})
		Case cTipoPedido == "CA"
			aAdd(aCampos, {"NSY_MUATC" , "NSY_JUATUC"})
	EndCase

Return aCampos

//-------------------------------------------------------------------
/*/{Protheus.doc} JurHisCont
Faz a gravacao das alteracoes na tabela de historico de movimentaçoes

@param  cCajuri --> Codigo do processo
@param  cCod	  --> Codigo da Garantia/ Despesas
@param  cDataVl --> Data de cadastro da Garantia (NT2) ou Despesas (NT3)
@param  cTipoM  --> Codigo de Tipo de Movimentação. (1 -> Valor / 2-> Correção / 3-> Juros) 
@param  cTipoL	  --> Codigo de Origem da chamada. Onde ocorreu a chamada (1-> Processos	/ 2-> Garantias / 3-> Despesas)
@param  cPrefixo--> Codigo de prefixo da tabela correspondente.  ('NSZ' -> Processos  / 'NT2' -> Garantias / 'NT3' -> Despesas)
@param  nOpc	  --> Codigo de operação efetuada no model (oModel:GetOperation()) 
@param  cGrupo	  --> Codigo do grupo de aprovação 

@return

@author Jorge Luis Branco Martins Junior
@since 16/03/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurHisCont(cCajuri, cCod, cDataVl, nValor, cTipoM, cTipoL, cPrefixo, nOpc, cGrupo, cFilDest, lAjuste)
Local lRet         := .F.
Local lCondicao    := .F.
Local lCondInteg   := .F.
Local lOk          := .T.
Local lAlcada      := (SuperGetMV('MV_JALCADA',, '2') == '1')
Local lCtb         := (SuperGetMV('MV_JCTBFIN',, '1') == '1') //1=Contabilização de levantamentos diretamente via contábil; 2=Via módulo financeiro
Local aCampos      := {}
Local aCamposB     := {}
Local aRegistro    := {}
Local aRegistroB   := {}
Local cSQL         := ""
Local cOpera       := ""
Local cSQLEx       := ""
Local cPedido      := ""
Local cRet         := Nil
Local cRetEx       := Nil
Local nOpera       := 0
Local nCont        := 0
Local cObs         := ''
Local dRefer       := dDataBase
Local lTit         := .F.
Local lData        := .F.
Local lValor       := .F.
Local lAlvara      := .F.
Local lJAGERPAG    := ExistBlock( 'JAGERPAG' )
Local cFilialOri   := FWxFilial("NT2",cFilAnt)
Local cFilNV3      := xFilial("NV3")
Local cFilSE2	   := xFilial("SE2")
Local cBkpFilAnt   := cFilAnt
Local lCompNV3	   := Empty( cFilNV3 )		//Define se tabela eh compartilhada
Local lCompSE2	   := Empty( cFilSE2 )		//Define se tabela eh compartilhada
Local oModelSAVE   := FWModelActive() 

If (cTipoL == '9') .Or. (cTipoL == 'B')
	lAlvara := .T.
EndIf

If nOpc == 4 //Se for uma alteracao
	nOpera := 3 //A variavel de operacao do historico vira de inclusao ja que vai incluir um novo registro
Else
	nOpera := nOpc
EndIf

Default cCod 	   := ""
Default cPrefixo := ""
Default cGrupo   := ""
Default cFilDest := xFilial("NV3")
Default lAjuste  := .F.

//Carrega a filial de destino para gerar os registros de integração
If Empty(cFilDest)
	cFilDest := cFilAnt
EndIf
cFilialOri := cFilDest

//Se a NV3 nao for compartilhada e tiver filial de destino coloca a filial para busca 
If !Empty(cFilDest) .And. !lCompNV3  
  cFilNV3 := cFilDest     
Endif

//Se a SE2 nao for compartilhada e tiver filial de destino coloca a filial para busca
cFilSE2	:= IIF(!Empty(cFilDest) .And. !lCompSE2, cFilDest, xFilial('SE2'))

aCampos 	:= {"NV3_FILIAL", "NV3_COD", "NV3_CAJURI", "NV3_CODLAN", "NV3_DATA", "NV3_DATAVL", "NV3_VALOR", "NV3_TIPOM", "NV3_TIPOL", "NV3_OPERA", "NV3_PEDIDO", "NV3_LA", "NV3_FILDES", "NV3_FILORI"}

//Query que indica o historico do registro atual
cSQL := "SELECT NV3.NV3_COD CODIGO, NV3.NV3_DATAVL DATAVALOR, NV3.NV3_CAJURI CAJURI , NV3.NV3_CODLAN CODLAN , NV3.NV3_VALOR VALOR, NV3.NV3_OPERA OPERA, A.MENOR, A.SOMA"+ CRLF
cSQL += "  FROM "+RetSqlName("NV3") +" NV3, (SELECT MIN(NV3_COD) MENOR, SUM(NV3_VALOR) SOMA, NV3_CAJURI, NV3_CODLAN"+ CRLF
cSQL +=   											" FROM "+RetSqlName("NV3")
cSQL +=   										  " WHERE NV3_CAJURI = '"+cCajuri+"'"+ CRLF
cSQL +=   										  " AND NV3_CODLAN = '"+cCod+"'"+ CRLF
cSQL +=   											" AND NV3_TIPOL = '"+cTipoL+"'"+ CRLF
cSQL +=   											" AND NV3_TIPOM = '"+cTipoM+"'"+ CRLF
cSQL +=   											" AND D_E_L_E_T_ = ' '"+ CRLF
cSQL +=   											" GROUP BY NV3_CAJURI, NV3_CODLAN) A"+ CRLF
cSQL += "  WHERE NV3.NV3_CAJURI = A.NV3_CAJURI"+ CRLF
cSQL += "  	 AND NV3.NV3_CODLAN = A.NV3_CODLAN"+ CRLF
cSQL += "  	 AND NV3_TIPOL = '"+cTipoL+"'"+ CRLF
cSQL += "  	 AND NV3_TIPOM = '"+cTipoM+"'"+ CRLF
cSQL += "  	 AND NV3.NV3_FILIAL = '"+cFilNV3+"' " + CRLF
cSQL += "  	 AND NV3.D_E_L_E_T_ = ' '"

cSQL := ChangeQuery(cSQL)
cRet := GetNextAlias()
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cRet, .T., .F.)

If (cRet)->( EOF() )//Se nao existir historico
	If nOpc == 5      //Se for exclusao de um dado que nao tem historico, simplesmente exclui
		lRet := .T.
	Else

		If lAlcada .AND. cPrefixo == 'NT3' .AND. cTipoM == '1'
			cPedido := AVKey( Criavar("C7_NUM",.T.), "C7_NUM")
			If Empty(Alltrim(cPedido))
				cPedido := AVKey( GetSXENum("SC7", "C7_NUM"), "C7_NUM")
			EndIf
		EndIf

		If cPrefixo == 'NT2' .And. ( (cTipoM == '1' .AND. lAlvara) .or. (lAlvara .AND. cTipoM <> '1' .And. !lAjuste) ) // Apenas se for valor original de garantias, ou se for correção ou juros de alvará terá o Grupo de aprovação, pois vão para o financeiro. Não pode ser ajuste, pois ajuste não vai para o financeiro.
		    
			aCampos 	:= {"NV3_FILIAL", "NV3_COD", "NV3_CAJURI", "NV3_CODLAN", "NV3_DATA", "NV3_DATAVL", "NV3_VALOR", "NV3_TIPOM", "NV3_TIPOL", "NV3_OPERA", "NV3_PEDIDO", "NV3_LA", "NV3_GRPAPR","NV3_FILDES", "NV3_FILORI", "NV3_FORNEC", "NV3_LOJA"}
			
			If IsInCallStack("JURA098TOK")     
				cCodFornec	:= FwFldGet("NT2_CFORNT")
				cLojFornec	:= FwFldGet("NT2_LFORNT")
			Else
				cCodFornec	:= JurGetDados("NT2", 1, xFilial("NT2") + cCajuri + cCod, "NT2_CFORNT")
				cLojFornec	:= JurGetDados("NT2", 1, xFilial("NT2") + cCajuri + cCod, "NT2_LFORNT")
			EndIf
			
			//Funcionalidade de escolher se será contabilizado pelo SIGAJURI ou pelo SIGAFIN ainda não está funcionando corretamente
			//Por isso lCtb está comentado
			//Deve ser reavaliado seu uso
			If lAlvara .And. (/*!lCtb .Or.*/ cTipoM == '1') .And. cTipoL <> 'B'
			// Se for correção e juros de levantamento que serão contabilizados pelo financeiro o campo NV3_LA deve estar como 'S'.
			// Ou se for valor original de levantamento, será gerado NV3, porém com LA='S' para não contabilizar. Pois como a garantia gerou titulo, seu valor será abatido no momento da baixa do título. 
				aRegistro	:= {cFilNV3, GETSXENUM("NV3","NV3_COD"), cCajuri, cCod, Date(), cDataVl, nValor, cTipoM, cTipoL, '3', cPedido, 'S', cGrupo, cFilDest, cFilialOri, cCodFornec, cLojFornec}
			Else
				aRegistro	:= {cFilNV3, GETSXENUM("NV3","NV3_COD"), cCajuri, cCod, Date(), cDataVl, nValor, cTipoM, cTipoL, '3', cPedido, 'N', cGrupo, cFilDest, cFilialOri, cCodFornec, cLojFornec}
			EndIf
		Else
			aRegistro	:= {cFilNV3, GETSXENUM("NV3","NV3_COD"), cCajuri, cCod, Date(), cDataVl, nValor, cTipoM, cTipoL, '3', cPedido, 'N', cFilDest, cFilialOri}
		EndIf

		lRet := JurOperacao(nOpera, "NV3",,, aCampos, aRegistro) //Faz a inclusao no historico
		
		//Se for o Valor (nao for correcao nem juros), ou se for correção ou juros de alvará, ou tarifas do alvará
		If lRet .AND. ((cPrefixo <> 'NSZ' .AND. cTipoM == '1' .And. !lAlvara) .Or. (lAlvara .AND. cTipoL == 'B') .Or. (lAlvara .AND. cTipoM <> '1')) 
			nCont += 1
			If !lAlcada .Or. lAlvara //Caso não tiver controle de alçada ou seja alvará (alvarás não passam por controle de alçada)
				// <-- Ponto de Entrada para permitir a customização das informações gravadas no financeiro  -->						
				If lJAGERPAG .AND. cTipoL <> '1'	
					lRet := ExecBlock( 'JAGERPAG',,, { nOpera, cPrefixo, nValor, cCajuri, cCod, cTipoL, 'NV3' } )
				Else
					lRet := JurGerPag(nOpera, cPrefixo, nValor, cCajuri, cCod, cTipoL, 'NV3', nCont, cFilDest, (lCtb .And. lAlvara), cTipoM, aRegistro[2] ) //Grava o titulo com o valor
				EndIf
			Else    
			
				//Atualiza a cFilAnt para se utiliza na geracao das integracoes com financeiro ou compra
				cFilAnt := IIF( !Empty(cFilDest), cFilDest, cFilAnt)
			
				If cPrefixo == 'NT2'
                
					//Gera o documento para aprovação no compras
					//Se geração retornar .T., titulo pode ser gerado direto sem alçada, caso contrário foi gerado com bloqueio, necessitando de aprovação					
					If MaAlcDoc({'NV3'+aRegistro[2],'GA',nValor,,,cGrupo,,,,aRegistro[6],cObs},dRefer,1)
					
						// <-- Ponto de Entrada para permitir a customização das informações gravadas no financeiro -->
						If lJAGERPAG .AND. cTipoL <> '1'
							lRet := ExecBlock( 'JAGERPAG',,, { nOpera, cPrefixo, nValor, cCajuri, cCod, cTipoL, 'NV3' } )
						Else
							lRet := JurGerPag(nOpera, cPrefixo, nValor, cCajuri, cCod, cTipoL, 'NV3', nCont, cFilDest) //Grava o titulo com o valor
						EndIf                						
					EndIf
				Else
				
					// <-- Ponto de Entrada para permitir a customização das informações gravadas no financeiro -->
					If lJAGERPAG .AND. cTipoL <> '1'
						lRet := ExecBlock( 'JAGERPAG',,, { nOpera, cPrefixo, nValor, cCajuri, cCod, cTipoL, cPedido } )
					Else
						lRet := JurContAlc(nOpera, cPrefixo, nValor, cCajuri, cCod, cTipoL, cPedido, cFilDest) //Grava o pedido de compras com o valor
					EndIf
				EndIf
				
				cFilAnt := cBkpFilAnt
			EndIf
		EndIf
	EndIf
Else
	cOpera := (cRet)->OPERA
	If cPrefixo == 'NSZ' //Verificacao se houve alteracao em campos cruciais
		lCondicao 	:= (cCajuri == (cRet)->CAJURI) .AND. ((DToS(cDataVl) <> (cRet)->DATAVALOR) .OR. (Round (nValor,2) <> (cRet)->SOMA))
		lData 		:= (DToS(cDataVl) <> (cRet)->DATAVALOR)
		lValor 		:= (Round (nValor,2) <> (cRet)->SOMA)
		lCondInteg 	:= .T.
	Else
		lCondicao := (cCajuri == (cRet)->CAJURI) .AND. (cCod == (cRet)->CODLAN) .AND. ((DToS(cDataVl) <> (cRet)->DATAVALOR) .OR. (Round (nValor,2) <> (cRet)->SOMA))

		If cPrefixo == 'NT2' .And. nOpera <> 5
			If !Empty(JurGetDados ('NT2', 1, xFilial('NT2') + cCajuri + cCod, 'NT2_CFORNT')).AND.;
			   !Empty(JurGetDados ('NT2', 1, xFilial('NT2') + cCajuri + cCod, 'NT2_LFORNT')).AND.;
			   !Empty(JurGetDados ('NT2', 1, xFilial('NT2') + cCajuri + cCod, 'NT2_CTIPOT')).AND.;
			   !Empty(JurGetDados ('NT2', 1, xFilial('NT2') + cCajuri + cCod, 'NT2_CNATUT'))
				lCondInteg := .T.
			EndIf
		Else
			lCondInteg := .T.
		EndIf

	EndIf

	If nOpera == 3 //Se Opera == 3 eh para inclusao no historico
		nOpc := 4    //Por nao ser fim da query a operacao nao sera inclusao e sim alteracao do financeiro
	EndIf

	If lAjuste //Como já existe registro na NV3 (devivo ao valor de correção ou juros do levantamento), os sistema entrará na condição de alterar, mas como é um ajuste, o histórico deve ser de inclusão e não de alteração. Por isso o comportamento nessa opção será totalmente diferenciado.
		lCondicao := .F.
		aRegistro := {cFilNV3, GETSXENUM("NV3","NV3_COD"), cCajuri, cCod, Date(), cDataVl, Abs(nValor), cTipoM, cTipoL, '3', '', 'N', cFilDest, xFilial('NV3')}
		lRet := JurOperacao(nOpera, "NV3",,, aCampos, aRegistro)//Faz a alteraçao do historico
	Else
		aRegistro	:= {cFilNV3, GETSXENUM("NV3","NV3_COD"), cCajuri, cCod, Date(), cDataVl, (nValor-(cRet)->SOMA), cTipoM, cTipoL, '4', '', 'N', cFilDest, xFilial('NV3')}
	EndIf

	If lCondicao .OR. nOpera == 5 //Verifica se houve alteracoes de campos cruciais, se eh exclusao ou se foram preenchidos os campos de integracao
		If lCondInteg
			If !lAlcada .OR. cPrefixo == 'NSZ'
				If (nOpera <> 5) .AND. lCondicao
					If lValor .And. !lData
						lRet := JurOperacao(nOpera, "NV3",,, aCampos, aRegistro)//Faz a alteraçao do historico
					ElseIf lValor .And. lData
						lRet := JurOperacao(nOpera, "NV3",,, aCampos, aRegistro)//Faz a alteraçao do historico
						If lRet
							aCamposB 	:= {'NV3_DATAVL'}
							aRegistroB	:= {cDataVl}
							lRet := JurOperacao(4, "NV3",1,cFilNV3+(cRet)->CODIGO, aCamposB, aRegistroB) //Faz a alteração no historico
						EndIf
					ElseIf lData .And. !lValor
						aCamposB 	:= {'NV3_DATAVL'}
						aRegistroB	:= {cDataVl}
						lRet := JurOperacao(4, "NV3",1,cFilNV3+(cRet)->CODIGO, aCamposB, aRegistroB) //Faz a alteração no historico
					EndIf
				Else
					lRet := .T.
				EndIf

				If lRet .And. cPrefixo <> 'NSZ'
					If lAlcada .OR. cPrefixo == 'NT2'
						lTit := .T.
					EndIf

					aAlcada := JurQryAlc(cPrefixo, cCajuri, cCod, cTipoL, lTit)

					If aAlcada[1] // Verifica antes se está correto para fazer as alterações
						If cPrefixo == 'NT2'
							lRet := .F.
						Else
							lRet := JurContAlc(nOpc, cPrefixo, nValor, cCajuri, cCod, cTipoL, cPedido, cFilDest) //Altera ou exclui o Pedido de compras
						EndIf

						If lRet
							If nOpera <> 5
								lRet := JurOperacao(nOpera, "NV3",,, aCampos, aRegistro)//Faz a alteraçao do historico
							Else
								lRet := JAQryHis(cCajuri,cCod,cTipoL,nOpera,cFilDest)//Faz a exclusao do historico
							EndIf
						EndIf
					ElseIf lRet .AND. cTipoM == '1' .AND. lCondInteg
						//Query para verificar se existe CP para o registro

						cSQLEx := "SELECT COUNT(*) CONTADOR " + CRLF
						cSQLEx += "	FROM "+RetSqlName("NV3") +" NV3 INNER JOIN "+RetSqlName("SE2") +" E2 ON " + CRLF
						cSQLEx +=		"	E2_PREFIXO = NV3_PREFIX AND " + CRLF
						cSQLEx +=		"	E2_NUM = NV3_NUM AND " + CRLF
						cSQLEx +=		" E2_PARCELA = NV3_PARC AND " + CRLF
						cSQLEx +=		" E2_TIPO = NV3_TIPO AND " + CRLF
						cSQLEx +=		" E2_FORNECE = NV3_FORNEC AND " + CRLF
						cSQLEx +=		" E2_LOJA = NV3_LOJA AND " + CRLF
						cSQLEx +=		" E2_FILIAL = '"+cFilSE2+"' AND" + CRLF	
						cSQLEx +=		" E2.D_E_L_E_T_ = ' ' " + CRLF
						cSQLEx +=	"	WHERE NV3_FILIAL = '"+cFilNV3+"' " + CRLF
						cSQLEx += 	" AND NV3_COD = '"+(cRet)->MENOR+"'"+ CRLF
						cSQLEx += 	" AND NV3.D_E_L_E_T_ = ' '"

						cSQLEx := ChangeQuery(cSQLEx)
						cRetEx := GetNextAlias()
						dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQLEx ) , cRetEx, .T., .F.)

						While !(cRetEx)->( EOF() ) .And. cOpera == '3'
							If (cRetEx)->CONTADOR > 0// Conta os CPs, se existir algum ele altera ou exclui
								nCont += 1
								
								// <-- Ponto de Entrada para permitir a customização das informações gravadas no financeiro -->	
								If lJAGERPAG .AND. cTipoL <> '1'
									lRet := ExecBlock( 'JAGERPAG',,, { nOpc, cPrefixo, nValor, cCajuri, cCod, cTipoL, 'NV3' } )
								Else
								lRet := JurGerPag(nOpc, cPrefixo, nValor, cCajuri, cCod, cTipoL, 'NV3', nCont, cFilDest) //Altera ou exclui o registro no financeiro
								Endif
							ElseIf nOpera <> 5
								nCont += 1
								
								// <-- Ponto de Entrada para permitir a customização das informações gravadas no financeiro -->
								If lJAGERPAG .AND. cTipoL <> '1'
									lRet := ExecBlock( 'JAGERPAG',,, { nOpera, cPrefixo, nValor, cCajuri, cCod, cTipoL, 'NV3' } )
								Else
								lRet := JurGerPag(nOpera, cPrefixo, nValor, cCajuri, cCod, cTipoL, 'NV3', nCont, cFilDest)//Se nao existir registro no financeiro, entao cria
							EndIf
							EndIf
							(cRetEx)->(dbSkip())
						EndDo
						(cRetEx)->( dbCloseArea() )
					EndIf
				EndIf

				//Exclui Alcada
				If cPrefixo == 'NT2' .And. lRet .And. nOpera == 5
					DbSelectArea("SCR")
					SCR->( DbSetOrder(1) )		//CR_FILIAL+CR_TIPO+CR_NUM+CR_NIVEL
					If SCR->( DbSeek(xFilial("SCR")+"GA"+"NV3"+(cRet)->CODIGO) )
						MsgInfo(STR0093)		//"Ao excluir esta garantia, sera excluido o documento de alcada."
						lRet := MaAlcDoc({'NV3'+(cRet)->CODIGO,'GA',nValor,,,cGrupo,,,,,cObs},dRefer,3)
						If !lRet
							JurMsgErro(STR0034)
						EndIf
					EndIf
				EndIf

				If lRet .And. lOk .And. nOpera == 5 //Se o processo foi excluido, exclui todo o restante do historico daquele codigo
					lRet := JAQryHis(cCajuri,cCod,cTipoL,nOpera,cFilDest)//Faz a exclusao do historico
					lOk := .F.
				EndIf

			Else // Se for com controle de alcada, alteracao e exclusao sao feitas de modo diferente

				If cPrefixo == 'NT2'
					lTit := .T.
				EndIf

				aAlcada := JurQryAlc(cPrefixo, cCajuri, cCod, cTipoL, lTit)

				If aAlcada[1] // Verifica antes se está correto para fazer as alterações
					If cPrefixo == 'NT2'
						lRet := .F.
					Else
						lRet := JurContAlc(nOpc, cPrefixo, nValor, cCajuri, cCod, cTipoL, cPedido, cFilDest) //Altera ou exclui o Pedido de compras
					EndIf

					If lRet
						If nOpera <> 5
							lRet := JurOperacao(nOpera, "NV3",,, aCampos, aRegistro)//Faz a alteraçao do historico
						Else
							lRet := JAQryHis(cCajuri,cCod,cTipoL,nOpera,cFilDest)//Faz a exclusao do historico
						EndIf
					EndIf
				ElseIf lAlcada .OR. cPrefixo == 'NT2'
					If nOpera == 5
					
						If cPrefixo <> 'NSZ' .AND. cTipoM == '1' .AND. lCondInteg
						//Query para verificar se existe CP para o registro
							cSQLEx := "SELECT COUNT(*) CONTADOR " + CRLF
							cSQLEx += "	FROM "+RetSqlName("NV3") +" NV3 INNER JOIN "+RetSqlName("SE2") +" E2 ON " + CRLF
							cSQLEx +=		"	E2_PREFIXO = NV3_PREFIX AND " + CRLF
							cSQLEx +=		"	E2_NUM = NV3_NUM AND " + CRLF
							cSQLEx +=		" E2_PARCELA = NV3_PARC AND " + CRLF
							cSQLEx +=		" E2_TIPO = NV3_TIPO AND " + CRLF
							cSQLEx +=		" E2_FORNECE = NV3_FORNEC AND " + CRLF
							cSQLEx +=		" E2_LOJA = NV3_LOJA AND " + CRLF
							cSQLEx +=		" E2_FILIAL = '"+cFilSE2+"' AND " + CRLF
							cSQLEx +=		" E2.D_E_L_E_T_ = ' ' " + CRLF
							cSQLEx +=	"	WHERE NV3_FILIAL = '"+cFilNV3+"' " + CRLF
							cSQLEx += 	" AND NV3_COD = '"+(cRet)->MENOR+"'"+ CRLF
							cSQLEx += 	" AND NV3.D_E_L_E_T_ = ' '"

							cSQLEx := ChangeQuery(cSQLEx)
							cRetEx := GetNextAlias()
							dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQLEx ) , cRetEx, .T., .F.)

							While !(cRetEx)->( EOF() ) .And. cOpera == '3'
								If (cRetEx)->CONTADOR > 0// Conta os CPs, se existir algum ele altera ou exclui
									nCont += 1
									
									// <-- Ponto de Entrada para permitir a customização das informações gravadas no financeiro -->
									If lJAGERPAG .AND. cTipoL <> '1'
										lRet := ExecBlock( 'JAGERPAG',,, { nOpera, cPrefixo, nValor, cCajuri, cCod, cTipoL, cPedido } )
									Else
									lRet := JurGerPag(nOpc, cPrefixo, nValor, cCajuri, cCod, cTipoL, 'NV3', nCont, cFilDest) //Altera ou exclui o registro no financeiro
								EndIf
									
								EndIf
								(cRetEx)->(dbSkip())
							EndDo
							(cRetEx)->( dbCloseArea() )
						EndIf
                                                
						//Exclui Alcada
						If cPrefixo == 'NT2' .And. (lRet .Or. nCont == 0)
							DbSelectArea("SCR")
							SCR->( DbSetOrder(1) )		//CR_FILIAL+CR_TIPO+CR_NUM+CR_NIVEL
							If SCR->( DbSeek(xFilial("SCR")+"GA"+"NV3"+(cRet)->CODIGO) )
								MsgInfo(STR0093)		//"Ao excluir esta garantia, sera excluido o documento de alcada."
								lRet := MaAlcDoc({'NV3'+(cRet)->CODIGO,'GA',nValor,,,cGrupo,,,,,cObs},dRefer,3)
								If !lRet
									JurMsgErro(STR0034)
								EndIf
							Else
								//Se for exclusao de alvara atualiza retorno porque alvara nao tem integracao para excluir
								If lAlvara
									lRet := .T.
								EndIf 
							EndIf
						EndIf

						If lRet
							lRet := JAQryHis(cCajuri,cCod,cTipoL,nOpera,cFilDest)//Faz a exclusao do historico
						Endif
					EndIf
				EndIf

			EndIf
		Else
			lRet := .T.
			MsgAlert(STR0027)//Não foram preenchidos campos de integração contábil. Verifique!
		EndIf
	Else
		lRet := .T.
	EndIf
	(cRet)->(dbSkip())
EndIf
(cRet)->( dbCloseArea() )

//Reativa o model que chamou a integracao, porque a msexecauto do fina050 estava desativando o model 
If oModelSAVE <> Nil
	FWModelActive(oModelSAVE)
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JurGerPag
Geracao de Titulos no Financeiro

@param nOper   	Operaç£¯ (3=Inclusã¯¬ 4=Alteraç£¯ ou 5=Exclusã¯©
@param cTabela  Tabela usada
@param nValor   Valor do tï¿½lo
@param cCajuri  C?o do assunto jurï¿½co
@param cCodlan	C?o do lanç¡­ento
@param cTipoL   Indica Tipo do lanaç¡­ento (Despesas ou Garantias)
@param cPrefix  Indica a "Sigla" que será µsada como Prefixo

#Return  lRetFun  .T. ou .F.

@author Jorge Luis Branco Martins Junior
@since 26/03/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurGerPag(nOper, cTabela, nValor, cCajuri, cCodlan, cTipoL, cPrefix, nCont, cFilDest, lCtb, cTipoM, cCodNV3)
Local aArea      := GetArea()
Local lRetFun    := .T.
Local lCmpCustom := .F.
Local cMsgErr    := ""
Local cSQL       := ""
Local cCod       := ""
Local cRet       := ""
Local aCabSE2    := {}
Local aCampos    := {}
Local aCmpCustom := {}
Local lAlcada    := (SuperGetMV('MV_JALCADA',, '2') == '1')
Local cTipoTTB   := IIf(Empty(SuperGetMV('MV_JTPTTB',, 'OP')),'OP',SuperGetMV('MV_JTPTTB',, 'OP')) // Tipo do título dos valores de tarifas bancárias e impostos
Local cE2FILIAL  := ""
Local cE2FORNECE := ""
Local cE2LOJA    := ""
Local cE2PREFIXO := ""
Local cE2NUM     := ""
Local cE2PARCELA := ""
Local cE2TIPO    := ""
Local cE2NATUREZ := ""
Local dE2EMISSAO := CtoD("")
Local dE2VENCTO  := CtoD("")
Local dE2VENCREA := CtoD("")
Local nE2VALOR   := 0
Local nE2MOEDA   := 0
Local nE2SALDO   := 0
Local cE2ORIGEM  := ""
Local cE2BANCO   := ""
Local cE2AGENCIA := ""
Local cE2CONTA   := ""
Local cE2HIST    := ""
Local cE2FILORI  := ""
Local cE2LA      := ""
Local aParcela   := {}
Local cCondic    := ""
Local nI         := 0    
Local nC		 := 0
Local cFilNV3    := ""
Local cFilOri    := ""
Local cBkpFilAnt := cFilAnt
Local aAux		 := {}
Local lCompNV3	 := Empty( xFilial("NV3") )		//Define se tabela eh compartilhada
Local lCompSE2	 := Empty( xFilial("SE2") )		//Define se tabela eh compartilhada

Private lMsErroAuto := .T.

Default nOper    := 3
Default cPrefix  := 'NV3'
Default nCont    := 0    
Default cFilDest := xFilial('NV3')
Default lCtb     := .F.
Default cTipoM   := ""
Default cCodNV3  := ""

//Carrega a filial da NV3 para ser utilizada nas buscas
If !Empty(cFilDest) .And. !lCompNV3
	cFilNV3 := cFilDest
Else
	cFilNV3 := FwxFilial('NV3')
EndIf

//Busca a filial de origem na NV3
If Empty(Xfilial(cTabela))
	cFilOri := Xfilial(cTabela)
Else
	cFilOri := JurGetOriNV3( cCajuri, cCodLan, cFilNV3)
EndIF
	
If  nValor == 0
	cMsgErr := STR0028 //'Valor do título deve ser maior que zero'
	lRetFun := .F.
EndIf

If lRetFun
	
	//Query que pega o ID no historico para que seja gerado CP daquele registro.
	cSQL := "SELECT MIN(NV3_COD) MENOR, NV3_FORNEC FORNEC, NV3_LOJA LOJA, NV3_TIPO TIPO, NV3_NUM NUM, NV3_PREFIX PREFIX, NV3_PARC PARC "+ CRLF
	cSQL += "  FROM "+RetSqlName("NV3") +" NV3"+ CRLF
	cSQL += "  		WHERE NV3_CAJURI = '"+cCajuri+"'"+ CRLF
	cSQL += "  			AND NV3_CODLAN = '"+cCodlan+"'"+ CRLF
	cSQL += "  			AND NV3_TIPOL = '"+cTipoL+"'"+ CRLF
	cSQL += "  			AND NV3_TIPOM = '1'"+ CRLF
	cSQL += "  	 AND NV3.NV3_FILIAL = '"+cFilNV3+"' " + CRLF
	cSQL += "  	 AND NV3.D_E_L_E_T_ = ' ' " + CRLF
	cSQL += "		 GROUP BY NV3_FORNEC, NV3_LOJA, NV3_TIPO, NV3_NUM, NV3_PREFIX, NV3_PARC"
	
	cSQL := ChangeQuery(cSQL)
	cRet := GetNextAlias()
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cRet, .T., .F.)
	
	While !(cRet)->( EOF() )
		If !Empty(cCodNV3) .And. cTipoM > '1' .And. (cTipoL == '9' .Or. cTipoL == 'B') 
			cCod := cCodNV3
		Else
			cCod := (cRet)->MENOR //codigo do primeiro cadastro no historico desse registro
		EndIf
		
		If nOper == 5
			cE2FORNECE := AVKey( (cRet)->FORNEC,  "E2_FORNECE" )
			cE2LOJA    := AVKey( (cRet)->LOJA,    "E2_LOJA"    )
			cE2TIPO    := AVKey( (cRet)->TIPO,    "E2_TIPO"    )
			cE2PREFIXO := AVKey( (cRet)->PREFIX,  "E2_PREFIXO" )
			cE2NUM     := AVKey( (cRet)->NUM,     "E2_NUM"     )
			cE2PARCELA := AVKey( (cRet)->PARC,    "E2_PARCELA" )
		EndIf
		(cRet)->(dbSkip())
	EndDo
	(cRet)->( dbCloseArea() )
	
	
	If (!IsInCallStack('JURA002') .And. !IsInCallStack('A097PROCLIB') .and. !IsInCallStack('MATA097'))  .Or. (nOper == 5)

		If cTabela == 'NT2'
		               
			If IsInCallStack("JURA098TOK")     
				
				cE2FORNECE	:= FwFldGet('NT2_CFORNT')
				cE2LOJA		:= FwFldGet('NT2_LFORNT')
				cE2TIPO		:= FwFldGet('NT2_CTIPOT')
				cE2PREFIXO	:= FwFldGet('NT2_PREFIX')
				cE2NATUREZ	:= FwFldGet('NT2_CNATUT')
				dE2EMISSAO	:= FwFldGet('NT2_DATA'  )
				nE2VALOR	:= FwFldGet('NT2_VALOR' )
				nE2MOEDA	:= FwFldGet('NT2_CMOEDA')
				cE2BANCO   	:= FwFldGet('NT2_CBANCO')
				cE2AGENCIA 	:= FwFldGet('NT2_CAGENC')
				cE2CONTA	:= FwFldGet('NT2_CCONTA')
				dE2VENCTO	:= FwFldGet('NT2_DTVENC')
			Else
			        
				aCampos := {'NT2_CFORNT', 'NT2_LFORNT', 'NT2_CTIPOT', 'NT2_PREFIX', 'NT2_CNATUT', 'NT2_DATA', 'NT2_VALOR', 'NT2_CMOEDA', 'NT2_CBANCO', 'NT2_CAGENC', 'NT2_CCONTA'}
				aAux 	:= JurGetDados ('NT2', 5, cFilOri + cCodlan + cCajuri, aCampos)
				
				If ValType(aAux) == "A" .And. Len(aAux) > 0
			
					cE2FORNECE	:= aAux[1]
					cE2LOJA		:= aAux[2]
					cE2TIPO		:= aAux[3]
					cE2PREFIXO	:= aAux[4]
					cE2NATUREZ	:= aAux[5]
					dE2EMISSAO	:= aAux[6]
					nE2VALOR	:= aAux[7]
					nE2MOEDA	:= aAux[8]
					cE2BANCO   	:= aAux[9]
					cE2AGENCIA 	:= aAux[10]
					cE2CONTA	:= aAux[11]
				EndIf
			EndIf

			cE2ORIGEM  	:= AVKey( "JURA098"		,"E2_ORIGEM" 	)
			cE2FORNECE	:= AVKey( cE2FORNECE	,"E2_FORNECE"	)
			cE2LOJA		:= AVKey( cE2LOJA		,"E2_LOJA"		)
			cE2TIPO		:= AVKey( cE2TIPO		,"E2_TIPO"		)
			cE2PREFIXO	:= AVKey( cE2PREFIXO	,"E2_PREFIXO"	)
			cE2NATUREZ	:= AVKey( cE2NATUREZ	,"E2_NATUREZ"	)
			nE2MOEDA	:= Val(nE2MOEDA)
			cE2HIST		:= AVKey( IIF(cTipoM > '1', "JURI ALVARÁ ", "JURI GARANTIA ") + cCodlan, "E2_HIST")
		Else

			If nOper <> 5
				cE2FORNECE := AVKey( FwFldGet(cTabela+"_CFORNT"), "E2_FORNECE" )
				cE2LOJA    := AVKey( FwFldGet(cTabela+"_LFORNT"), "E2_LOJA"    )
				cE2TIPO    := AVKey( FwFldGet(cTabela+"_CTIPOT"), "E2_TIPO"    )
				cE2PREFIXO := AVKey( FwFldGet(cTabela+"_PREFIX"), "E2_PREFIXO" )
			EndIf
			
			cE2NATUREZ := AVKey( FwFldGet(cTabela+"_CNATUT"), "E2_NATUREZ" )
			dE2EMISSAO := FwFldGet(cTabela+"_DATA")
			nE2VALOR   := FwFldGet(cTabela+"_VALOR")
			nE2MOEDA   := Val(FwFldGet(cTabela+"_CMOEDA"))
			cE2ORIGEM  := AVKey( "JURA099",   "E2_ORIGEM"  )
			cE2HIST    := AVKey( "JURI DESPESA " + cCodlan , "E2_HIST" )
			cCondic    := FwFldGet('NT3_CONDPG')
			dE2VENCTO	:= IIf(!Empty(FwFldGet('NT3_DTFIN')),FwFldGet('NT3_DTFIN'),dE2EMISSAO)
		EndIf
		
	ElseIf cTabela == 'NT2'
	
		aCampos := {'NT2_CFORNT', 'NT2_LFORNT', 'NT2_CTIPOT', 'NT2_PREFIX', 'NT2_CNATUT', 'NT2_DATA', 'NT2_VALOR', 'NT2_CMOEDA', 'NT2_CBANCO', 'NT2_CAGENC', 'NT2_CCONTA','NT2_DTVENC'}
		aAux 	:= JurGetDados ('NT2', 5, cFilOri + cCodlan + cCajuri, aCampos)
		
		If ValType(aAux) == "A" .And. Len(aAux) > 0                 
		
			cE2ORIGEM		:= AVKey( "JURA098"	, "E2_ORIGEM"	)
			cE2FORNECE		:= AVKey( aAux[1]	, "E2_FORNECE"	)
			cE2LOJA		:= AVKey( aAux[2]	, "E2_LOJA"		)
			cE2TIPO		:= AVKey( aAux[3]	, "E2_TIPO"		)
			cE2PREFIXO		:= AVKey( aAux[4]	, "E2_PREFIXO"	)
			cE2NATUREZ		:= AVKey( aAux[5]	, "E2_NATUREZ"	)
			dE2EMISSAO		:= aAux[6]
			nE2VALOR		:= aAux[7]
			nE2MOEDA		:= Val(aAux[8])
			cE2BANCO		:= aAux[9]
			cE2AGENCIA		:= aAux[10]
			cE2CONTA		:= aAux[11]
			cE2HIST		:= AVKey( IIF(cTipoM > '1', "JURI ALVARÁ ", "JURI GARANTIA ") + cCodlan, "E2_HIST")
			dE2VENCTO		:= IIF(!Empty(aAux[12]),aAux[12],dE2EMISSAO)
			dE2VENCREA		:= dE2VENCTO
		EndIf
	EndIf
	
	If nOper <> 5
		cE2NUM     := StrZero( Val(cCod), TamSX3("E2_NUM")[1] )
		cE2NUM     := AVKey( cE2NUM,			"E2_NUM"     )
		cE2PARCELA := AVKey( "1",				"E2_PARCELA" )
	EndIf
		
	//Carrega a filial da SE2 para ser utilizada nas consultas	 
	If Empty(cFilDest) .Or. lCompSE2
		cE2FILIAL  := xFilial("SE2")
	Else
	  	cE2FILIAL  := cFilDest
	Endif	
	
	aCampos    := {}
	aAux 	   := {}
	dE2VENCTO		:= IIF(!Empty(dE2VENCTO),dE2VENCTO,dE2EMISSAO)
	dE2VENCREA		:= dE2VENCTO
	nE2SALDO   	:= nE2VALOR
	cE2FILORI  	:= cFilOri
	
	If Empty(Alltrim(cE2FORNECE)) .OR. Empty(Alltrim(cE2LOJA)) .OR. Empty(Alltrim(cE2TIPO)) .OR. Empty(Alltrim(cE2NATUREZ)) //Campos obrigatorios para integracao
		cMsgErr := STR0029 + CRLF //"Os parametros para criacao do compromisso a pagar nao foram preenchidos corretamente. Verifique. "
		lRetFun := .F.
	Else
		If lRetFun
			aCampos := JurVerPag(,cE2NATUREZ,cE2FORNECE,cE2LOJA,cE2TIPO,cE2NUM,cE2PREFIXO, cE2FILIAL) //Verifica se existe CP e se esta em aberto
			//aCampos[1] = Existe CP	aCampos[2] = Está em aberto
			If aCampos[1] .And. nOper == 3 //Nao ha CP quando se inclui
				lRetFun := .F.
			EndIf
			
		EndIf
	EndIf
	
	If !Empty(cCodNV3) .And. ((cTipoM > '1' .And. cTipoL == '9') .Or. (cTipoM == '1' .And. cTipoL == 'B'))
		nE2VALOR := nValor
		nE2SALDO := nE2VALOR
	EndIf
	
	If cTipoL == 'B'
		cE2TIPO := AVKey( cTipoTTB, "E2_TIPO" )
	EndIf
	
	If lRetFun
	       
		//Alimenta o array para geracao do titulo a pagar
		AAdd(aCabSE2, {"E2_FILIAL"  , cE2FILIAL  , Nil})
		AAdd(aCabSE2, {"E2_FORNECE" , cE2FORNECE , Nil})
		AAdd(aCabSE2, {"E2_LOJA"    , cE2LOJA    , Nil})
		AAdd(aCabSE2, {"E2_PREFIXO" , cE2PREFIXO , Nil})
		AAdd(aCabSE2, {"E2_NUM"     , cE2NUM     , Nil})
		AAdd(aCabSE2, {"E2_PARCELA" , cE2PARCELA , Nil})
		AAdd(aCabSE2, {"E2_TIPO"    , cE2TIPO    , Nil})

		//Carrega demais campos quando nao for exclusao
		If nOper <> 5		
		
			AAdd(aCabSE2, {"E2_NATUREZ" , cE2NATUREZ , Nil})
			AAdd(aCabSE2, {"E2_EMISSAO" , dE2EMISSAO , Nil}) //data emissão
			AAdd(aCabSE2, {"E2_VENCTO"  , dE2VENCTO  , Nil}) //vencimento
			AAdd(aCabSE2, {"E2_VENCREA" , dE2VENCREA , Nil}) //vencimento
			AAdd(aCabSE2, {"E2_VALOR"   , nE2VALOR   , Nil}) //valor
			AAdd(aCabSE2, {"E2_SALDO"   , nE2SALDO   , Nil}) //valor
			AAdd(aCabSE2, {"E2_MOEDA"   , nE2MOEDA   , Nil}) //valor
			AAdd(aCabSE2, {"E2_ORIGEM"  , cE2ORIGEM  , Nil})
			AAdd(aCabSE2, {"E2_HIST"    , cE2HIST    , Nil})
		 
			//Funcionalidade de escolher se será contabilizado pelo SIGAJURI ou pelo SIGAFIN ainda não está funcionando corretamente
			//Deve ser reavaliado seu uso
			//If cTabela == 'NT2' .And. lCtb .And. cTipoM > '1'
			//	AAdd(aCabSE2, {"E2_LA"  , "S" , Nil})
			//EndIf
			
			AAdd(aCabSE2, {"E2_FILORI"  , cE2FILORI  , Nil})
			
			If cTabela == 'NT2'
				AAdd(aCabSE2, {"AUTBANCO"  , cE2BANCO    , Nil})
				AAdd(aCabSE2, {"AUTAGENCIA", cE2AGENCIA  , Nil})
				AAdd(aCabSE2, {"AUTCONTA"  , cE2CONTA    , Nil})
			EndIf
		EndIf
		
		//Ponto de Entrada PEJURFIN
	//--------------------------------------------------------------------------------------	
	// Ponto de Entrada para Inclusão de campos na integração de valores FINANCEIRO 
		If 	ExistBlock( "PEJURFIN" ) 
			aCmpCustom := ExecBlock( "PEJURFIN", .F., .F. ,  {cCajuri,cCodLan,cFilDest,cTabela,cFilOri,aCabSE2}) 
			If ValType( aCmpCustom ) == "A"
	 			lCmpCustom := .T. 	
			EndIf
 		EndIf
//--------------------------------------------------------------------------------------	
	
		
		
		If lCmpCustom
			For nC:= 1 to len(aCmpCustom)
			    If cTabela == 'NT2' 
					AAdd(aCabSE2,{aCmpCustom[nC][1],aCmpCustom[nC][2],aCmpCustom[nC][3]})
				
				ElseIf cTabela == 'NT3'
					AAdd(aCabSE2,{aCmpCustom[nC][1],aCmpCustom[nC][2],aCmpCustom[nC][3]})
					
				EndIF
			Next
		EndIf	
		
		If !Empty(cCondic) //trata as parcelas das Despesas
			aParcela := JurParcPg(aCabSE2, cCondic, nE2VALOR, dE2EMISSAO)
		Else
			aParcela := {aCabSE2}
		EndIf
		
		If nOper == 3 .OR. (nOper == 5 .AND. aCampos[2]) .OR. (nOper == 4 .AND. aCampos[2])
			
			Begin Transaction
			
				//Carrega a variavel de filial do sistema para gerar o financeiro na filial de destino
				If !Empty(cFilDest)
					cFilAnt := cFilDest
				EndIf

				For nI := 1 to Len(aParcela )
					lMsErroAuto := .F.
					
					aCabSE2 := aParcela[nI]
					
					MSExecAuto({|x,y,z| FINA050(x,y,z)}, aCabSE2, Nil, nOper) //Efetua a operacao
					
					If lMsErroAuto
						DisarmTransaction()
						lRetFun := .F.
						MostraErro()
						Exit
					Else
						//If cTabela == 'NT2' .And. lCtb .And. cTipoM > '1'
							
							// JBM
							
							nParc := aScan( aCabSE2, { |x| x[1] == "E2_PARCELA" } )
							If nParc > 0
								cE2PARCELA := aCabSE2[nParc][2]
							EndIf
							
							dbSelectArea( "SE2" )
							SE2->( dbSetOrder( 1 ) ) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA

							//Define a chave de pesquisa na tabela de titulos a pagar (SE2)
							cChave := xFilial( "SE2" )
							cChave += AVKey(cE2PREFIXO, "E2_PREFIXO" )
							cChave += AVKey(cE2NUM    , "E2_NUM"     )
							cChave += AVKey(cE2PARCELA, "E2_PARCELA" )
							cChave += AVKey(cE2TIPO   , "E2_TIPO"    )
							cChave += AVKey(cE2FORNECE, "E2_FORNECE" )
							cChave += AVKey(cE2LOJA   , "E2_LOJA"    )

							//Funcionalidade de escolher se será contabilizado pelo SIGAJURI ou pelo SIGAFIN ainda não está funcionando corretamente
							//Deve ser reavaliado seu uso
							
							//Verifica se existe Contas a Pagar para este lancamento
							//If SE2->( dbSeek( cChave ) )
							//	Reclock( 'SE2', .F. )
							//	SE2->E2_LA := "S" //Quando a contabilização é feita via contábil (lCtb = .T.), o título gerado deve estar como contabilizado (E2_LA = "S"). Está sendo feito via Reclock pois a rotina FINA050 não permite o preenchimento do campo E2_LA via MSExecAuto.
							//	MsUnlock()
							//EndIf
						//EndIf
					EndIf
				Next
				
				//Volta para filial que chamou essa rotina
				cFilAnt := cBkpFilAnt
				
			End Transaction
			
		Else
			If nOper == 5 .And. nCont == 1
				cMsgErr += STR0030 + CRLF //'Financeiro já gerado, não é possivel remover lançamento. '
			ElseIf nOper == 4 .And. nCont == 1
				cMsgErr += STR0031 + CRLF //'Financeiro já gerado, não é possivel alterar lançamento. '
			EndIf
			lRetFun := .F.
			
		EndIf
		
	EndIf
	
	If	lRetFun
		If nOper <> 5
			DbSelectArea("NV3")
			NV3->(DbSetOrder(1))
			NV3->(DbGoTop())
			If NV3->(DbSeek(cFilNV3+cCod))
				RecLock('NV3', .F.)
				NV3->NV3_PREFIX := SE2->E2_PREFIXO
				NV3->NV3_NUM    := SE2->E2_NUM
				NV3->NV3_PARC   := SE2->E2_PARCELA
				NV3->NV3_TIPO   := SE2->E2_TIPO
				NV3->NV3_FORNEC := SE2->E2_FORNECE
				NV3->NV3_LOJA   := SE2->E2_LOJA
				NV3->(MsUnlock())
			EndIf
		EndIf
	EndIf
	
	
EndIf

If !lRetFun .And. nCont == 1 .And. !Empty(cMsgErr)
	JurMsgErro(cMsgErr)
EndIf

RestArea(aArea)

Return lRetFun

//-------------------------------------------------------------------
/*/{Protheus.doc} JurParcPg
Rotina para gerar o Array com as parcelas segundo a condição de pagamento

@param aCabSE2   Array com as informações para o execAuto do contas a pagar
@param cCondic   Condição da Pagamento
@param nValor    Valor do titulo
@param dEmite    Data de emissão

@Return aParcela Array com array das informações do execAuto conforme as paarcelas


@author Luciano Pereira dos Santos
@since 03/10/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurParcPg(aCabSE2, cCondic, nValor, dEmite)
Local aParCond   := {}
Local aParcela   := {}
Local nPosParc   := aScan( aCabSE2, { |aX| AllTrim(aX[1]) == "E2_PARCELA" } )
Local nPosVenc   := aScan( aCabSE2, { |aX| AllTrim(aX[1]) == "E2_VENCTO"  } )
Local nPosVencR  := aScan( aCabSE2, { |aX| AllTrim(aX[1]) == "E2_VENCREA" } )
Local nPosValor  := aScan( aCabSE2, { |aX| AllTrim(aX[1]) == "E2_VALOR"   } )
Local nPosSaldo  := aScan( aCabSE2, { |aX| AllTrim(aX[1]) == "E2_SALDO"   } )
Local nI         := 0
Local aTempSE2   := {}

aParCond := Condicao( nValor , cCondic, , dEmite )

For nI := 1 to Len(aParCond)

	aTempSE2 := aClone( aCabSE2)

	Iif(nPosParc >  0, aTempSE2[nPosParc][2]  := AVKey( AllTrim(str(nI)),"E2_PARCELA" ), Nil )

	Iif(nPosVenc >  0, aTempSE2[nPosVenc][2]  := aParCond[nI][1], Nil )
	Iif(nPosVencR > 0, aTempSE2[nPosVencR][2] := aParCond[nI][1], Nil )

	Iif(nPosValor > 0, aTempSE2[nPosValor][2] := aParCond[nI][2], Nil )
	Iif(nPosSaldo > 0, aTempSE2[nPosSaldo][2] := aParCond[nI][2], Nil )

	Aadd(aParcela, aTempSE2)

Next nI


Return aParcela

//-------------------------------------------------------------------
/*/{Protheus.doc} JurVerPag
Verifica se existe o Contas a Pagar

#Return  lRetFun  .T. ou .F.

@author Jorge Luis Branco Martins Junior
@since 29/03/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurVerPag(aTitulo,cNatur,cCodFor,cLojFor,cTipo,cCod,cPrefixo, cE2FILIAL)
Local lRetFun      := .T.
Local lTitEmAberto := .F.
Local cChave       := ""
Local cE2Num       := ""
Local aCampos			 := {}

Default aTitulo 	 := {}
Default cPrefixo 	 := ''

If lRetFun

	//Ajusta a quantidade de digitos utilizada na numeracao do titulo
	cE2Num := StrZero( Val(cCod), TamSX3("E2_NUM")[1] )

	dbSelectArea( "SE2" )
	SE2->( dbSetOrder( 1 ) ) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA

	//Define a chave de pesquisa na tabela de titulos a pagar (SE2)
	cChave := cE2FILIAL
	cChave += AVKey(cPrefixo, "E2_PREFIXO")
	cChave += AVKey(cE2Num,   "E2_NUM"    )
	cChave += AVKey("1",      "E2_PARCELA")
	cChave += AVKey(cTipo,    "E2_TIPO"   )
	cChave += AVKey(cCodFor,  "E2_FORNECE")
	cChave += AVKey(cLojFor,  "E2_LOJA"   )

	//Verifica se existe Contas a Pagar para este lancamento
	If lRetFun := SE2->( dbSeek( cChave ) )

		lTitEmAberto := (Round(SE2->E2_SALDO,2)+Round(SE2->E2_SDACRES,2) == Round(SE2->E2_VALOR,2)+ Round(SE2->E2_ACRESC,2))

		aAdd( aTitulo, SE2->E2_PREFIXO )
		aAdd( aTitulo, SE2->E2_NUM     )
		aAdd( aTitulo, SE2->E2_PARCELA )
		aAdd( aTitulo, SE2->E2_TIPO    )
		aAdd( aTitulo, SE2->E2_NATUREZ )
		aAdd( aTitulo, SE2->E2_FORNECE )
		aAdd( aTitulo, SE2->E2_LOJA    )
		aAdd( aTitulo, lTitEmAberto    )

	EndIf

	aAdd( aCampos, lRetFun		  )
	aAdd( aCampos, lTitEmAberto )

EndIf

Return aCampos

//-------------------------------------------------------------------
/*/{Protheus.doc} JurContAlc
Geração de Titulos com controle de alçadas

@param nOper   	Operação (3=Inclusão 4=Alteração ou 5=Exclusão
@param cTabela  Tabela usada
@param nValor   Valor do titulo
@param cCajuri  Codigo do assunto juridico
@param cCodlan	Codigo do lancamento
@param cTipoL   Indica Tipo do lancamento (Despesas ou Garantias)
@param cPrefix  Indica a "Sigla" que será µsada como Prefixo

#Return  lRetFun  .T. ou .F.

@author Jorge Luis Branco Martins Junior
@since 09/04/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurContAlc(nOper, cTabela, nValor, cCajuri, cCodlan, cTipoL, cPedido, cFilDest)

Local lRetFun 	 := .T.
Local lSeek 	 := .F.
Local cNatureza  := ""
Local cTipo      := ""
Local cMsgErr 	 := ""
Local cSQL		 := ""
Local cCod		 := ""
Local cNum		 := ""
Local cRet		 := Nil
Local aCabSC7 	 := {}
Local aCampos 	 := {}
Local aFinan	 := {}
Local aAlcada	 := {}
Local aArea		 := {}
Local aCmpCustom := {}
Local cC7NUM	 := ""
Local dC7EMISSAO := CtoD("")
Local cC7FORNECE := ""
Local cC7LOJA    := ""
Local cC7COND    := ""
Local cC7CONTATO := ""
Local nC7MOEDA   := 0
Local cC7TXMOEDA := ""
Local cC7PRODUTO := ""
Local cC7UM	     := ""
Local cC7FILENT  := ""
Local nC7QUANT   := 0
Local nC7PRECO   := 0
Local nC7TOTAL   := 0
Local cC7LOCAL   := ""
Local cFilNV3    := ""
Local cFilOri		:= ""
Local lFilSB1    := .F.
Local lCmpCustom := .F.
Local nC		 := 0
Local cBkpFilAnt := cFilAnt
Local lCompSC7	 := Empty( xFilial("SC7") )		//Define se tabela eh compartilhada
Local lCompNV3	 := Empty( xFilial("NV3") )		//Define se tabela eh compartilhada

Private lMsErroAuto := .F.
Private lMsHelpAuto := .T.

Default nOper     := 3
Default cPedido   := ""
Default cFilDest  := ""

//Carrega filiais para consulta
cFilSC7 := IIF(!Empty(cFilDest) .And. !lCompSC7, cFilDest, xFilial('SC7'))
cFilNV3 := IIF(!Empty(cFilDest) .And. !lCompNV3, cFilDest, xFilial('NV3'))
cFilOri := JurGetOriNV3( cCajuri, cCodLan, cFilNV3)

lFilSB1 := FWModeAccess(SUBSTRING("SB1",1,3),1) == "E" .And. FWModeAccess(SUBSTRING("SB1",1,3),2) == "E" .And. FWModeAccess(SUBSTRING("SB1",1,3),3) == "E"

If lRetFun .And. nValor == 0
	cMsgErr := STR0028 //'Valor deve ser maior que zero'
	lRetFun := .F.
EndIf

If lRetFun
	//Query que pega o ID no historico para que seja gerado Pedido daquele registro.
	cSQL := "SELECT MIN(NV3_COD) MENOR "+ CRLF
	cSQL += "  FROM "+RetSqlName("NV3") +" NV3"+ CRLF
	cSQL += "  		WHERE NV3_CAJURI = '"+cCajuri+"'"+ CRLF
	cSQL += "  			AND NV3_CODLAN = '"+cCodlan+"'"+ CRLF
	cSQL += "  			AND NV3_TIPOL = '"+cTipoL+"'"+ CRLF
	cSQL += "  			AND NV3_TIPOM = '1'"+ CRLF
	cSQL += "  	 AND NV3.NV3_FILIAL = '"+cFilNV3+"' " + CRLF
	cSQL += "  	 AND NV3.D_E_L_E_T_ = ' '"

	cSQL := ChangeQuery(cSQL)
	cRet := GetNextAlias()
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cRet, .T., .F.)

	While !(cRet)->( EOF() )
		cCod := (cRet)->MENOR //codigo do primeiro cadastro no historico desse registro
		(cRet)->(dbSkip())
	EndDo
	(cRet)->( dbCloseArea() )

	If (!IsInCallStack('JURA002') .And. !IsInCallStack('MATA097')) .Or. (nOper == 5)
		//Ajusta a quantidade de digitos utilizada na numeracao do titulo
		cC7FORNECE := AVKey( FwFldGet(cTabela+"_CFORNT"),		"C7_FORNECE" )
		cC7LOJA    := AVKey( FwFldGet(cTabela+"_LFORNT"),		"C7_LOJA"    )
		dC7EMISSAO := AVKey( FwFldGet(cTabela+"_DATA"),			"C7_EMISSAO" )
		nC7MOEDA   := Val(FwFldGet(cTabela+"_CMOEDA"))
		nC7PRECO   := FwFldGet(cTabela+"_VALOR")
		cNatureza  := FwFldGet(cTabela+"_CNATUT")
	  	cTipo      := FwFldGet(cTabela+"_CTIPOT")
		If cTabela == 'NT3'
			cC7COND    := AVKey( FwFldGet("NT3_CONDPG"),	"C7_COND"	 )
			cC7PRODUTO := AVKey( FwFldGet("NT3_PRODUT"),	"C7_PRODUTO" )
		EndIf
	ElseIf cTabela == 'NT2'
		//Ajusta a quantidade de digitos utilizada na numeracao do titulo
		cC7FORNECE := AVKey( JurGetDados ('NT2', 5, xFilial('NT2') + cCodlan + cCajuri, 'NT2_CFORNT'),	"C7_FORNECE" )
		cC7LOJA    := AVKey( JurGetDados ('NT2', 5, xFilial('NT2') + cCodlan + cCajuri, 'NT2_LFORNT'),	"C7_LOJA"    )
		dC7EMISSAO := AVKey( JurGetDados ('NT2', 5, xFilial('NT2') + cCodlan + cCajuri, 'NT2_DATA'),		"C7_EMISSAO" )
		nC7MOEDA   := Val( JurGetDados ('NT2', 5, xFilial('NT2') + cCodlan + cCajuri, 'NT2_CMOEDA'))
		nC7PRECO   := JurGetDados ('NT2', 5, xFilial('NT2') + cCodlan + cCajuri, 'NT2_VALOR')
		cNatureza  := JurGetDados ('NT2', 5, xFilial('NT2') + cCodlan + cCajuri, 'NT2_CNATUT')
	  	cTipo	    := JurGetDados ('NT2', 5, xFilial('NT2') + cCodlan + cCajuri, 'NT2_CTIPOT')
	EndIf

	If Empty(cPedido)
		//Indices
		//SC7 - 14 = C7_FILENT+C7_NUM+C7_ITEM
		//NV3 -  1 = NV3_FILIAL+NV3_COD+NV3_FILORI
		cPedido := JurGetDados('SC7', 14, cFilDest + JurGetDados('NV3', 1, cFilNV3 + cCod + cFilDest, 'NV3_PEDIDO'), 'C7_NUM')
  	EndIf

	cC7NUM     := cPedido
	cC7TXMOEDA := Criavar("C7_TXMOEDA",.T.)

	If !lFilSB1  
		cC7UM    := AVKey( JurGetDados ('SB1', 1, xFilial('SB1') + cC7PRODUTO, 'B1_UM'    ), "C7_UM"    )
		cC7LOCAL := AVKey( JurGetDados ('SB1', 1, xFilial('SB1') + cC7PRODUTO, 'B1_LOCPAD'), "C7_LOCAL" )
	Else
		cC7UM    := AVKey( JurGetDados ('SB1', 1, cFilDest + cC7PRODUTO, 'B1_UM'    ), "C7_UM"    )
		cC7LOCAL := AVKey( JurGetDados ('SB1', 1, cFilDest + cC7PRODUTO, 'B1_LOCPAD'), "C7_LOCAL" )
	Endif

	cC7CONTATO := AVKey( CriaVar("C7_CONTATO",.T.), "C7_CONTATO" )
	cC7FILENT  := AVKey( CriaVar("C7_FILENT",.T.),  "C7_FILENT"  )
	nC7QUANT   := 1

	If (Empty(Alltrim(cC7PRODUTO)) .OR. Empty(Alltrim(cC7COND))) .AND. cTabela <> 'NT2' //Campos obrigatorios para integracao
		cMsgErr := STR0033 + CRLF //"Os parametros para criacao do pedido de compras não foram preenchidos(Condição de pagamento e Produto). Verifique! "
		lRetFun := .F.
	Else
		If lRetFun .And. nOper <> 3
			If JurGetDados('SC7' , 1, cFilSC7 + cC7NUM, 'C7_QUJE') > 0
				cMsgErr += STR0064 + CRLF //Não é possível alterar ou excluir a despesa, pois já foi gerado documento de entrada referente a ela.
				lRetFun := .F.
			EndIf
		EndIf
	EndIf

	If lRetFun
	
		//Alimenta o array para geracao do pedido de compra
		AAdd(aCabSC7, 	{"C7_NUM" 		, cC7NUM, NIL})
		
		If nOper <> 5
		
		    AAdd(aCabSC7, {"C7_FILIAL"  , cFilSC7, NIL}) 
			AAdd(aCabSC7, {"C7_EMISSAO"	, STOD(dC7EMISSAO), NIL})
			AAdd(aCabSC7, {"C7_FORNECE" , cC7FORNECE, NIL})
			AAdd(aCabSC7, {"C7_LOJA"	, cC7LOJA, NIL})
			AAdd(aCabSC7, {"C7_CONTATO"	, cC7CONTATO, NIL})
			AAdd(aCabSC7, {"C7_COND"	, cC7COND, NIL})
			AAdd(aCabSC7, {"C7_FILENT"	, cFilDest, NIL})
			AAdd(aCabSC7, {"C7_MOEDA"	, nC7MOEDA, NIL})
			AAdd(aCabSC7, {"C7_TXMOEDA"	, cC7TXMOEDA, NIL})
			AAdd(aCabSC7, {"C7_FRETE"	, CriaVar("C7_FRETE",.F.), NIL})
			AAdd(aCabSC7, {"C7_DESPESA"	, CriaVar("C7_DESPESA",.F.), NIL})
			AAdd(aCabSC7, {"C7_SEGURO"	, CriaVar("C7_SEGURO",.F.), NIL})
			AAdd(aCabSC7, {"C7_DESC1"	, CriaVar("C7_DESC1",.F.), NIL})
			AAdd(aCabSC7, {"C7_DESC2"	, CriaVar("C7_DESC2",.F.), NIL})
			AAdd(aCabSC7, {"C7_DESC3"	, CriaVar("C7_DESC3",.F.), NIL})
			AAdd(aCabSC7, {"C7_MSG"		, CriaVar("C7_MSG",.F.), NIL})
			AAdd(aCabSC7, {"C7_REAJUST"	, CriaVar("C7_REAJUST",.F.), NIL})
			AAdd(aCampos, {"C7_ITEM"	, StrZero(1,Len(SC7->C7_ITEM)), NIL})
			AAdd(aCampos, {"C7_PRODUTO"	, cC7PRODUTO, NIL})
			AAdd(aCampos, {"C7_UM"		, cC7UM, NIL})
			AAdd(aCampos, {"C7_PRECO"	, nC7PRECO, NIL})
			AAdd(aCampos, {"C7_QUANT"	, nC7QUANT, NIL})
			AAdd(aCampos, {"C7_TOTAL"	, nC7PRECO, NIL})
			AAdd(aCampos, {"C7_LOCAL"	, cC7LOCAL, NIL})
			
			//Ponto de Entrada PEJURCOM ( Integração de Despesas com módulo de Compras - Ponto de entrada associa novos campos para a integração)
			//------------------------------------------------------------------------------------------------------
			//Ponto de Entrada para Inclusão de campos na integração de valores COMPRAS
			If 	ExistBlock( "PEJURCOM" ) 
				aCmpCustom := ExecBlock( "PEJURCOM", .F., .F. , {cCajuri,cCodLan,cFilDest,cTabela,cFilOri,aCabSC7,aCampos}) 
				
				If ValType( aCmpCustom ) == "A"
				 	lCmpCustom := .T. 	
				EndIf
					 	
			EndIf
			//------------------------------------------------------------------------------------------------------
			If lCmpCustom
				For nC:= 1 to len(aCmpCustom)
					If cTabela == 'NT3' .And. aCmpCustom[nC][4] == "C"
						AAdd(aCabSC7,{aCmpCustom[nC][1],aCmpCustom[nC][2],aCmpCustom[nC][3]})
					ElseIf	cTabela == 'NT3' .And. aCmpCustom[nC][4] == "I"
						AAdd(aCampos,{aCmpCustom[nC][1],aCmpCustom[nC][2],aCmpCustom[nC][3]})
					EndIF
				Next
			EndIf	
			
			If nOper == 4
				AAdd(aCampos, {"C7_ALI_WT"	, 'SC7', NIL})
				AAdd(aCampos, {"C7_REC_WT"	, SC7->(RECNO()), NIL})
			EndIf
		EndIf

		aArea := GetArea()
		If nOper <> 3
			dbSelectArea('SC7')
			dbSetOrder(3)
			dbSeek(cFilSC7+cC7FORNECE+cC7LOJA+cC7NUM)
		EndIf
		
		//Carrega a variavel de filial do sistema para gerar o pedido de compras na filial de destino
		If !Empty(cFilDest) 
			cFilAnt := cFilDest
		EndIf	
		
		//Gera pedidos de compras
		MSExecAuto({|v,x,y,z,w| MATA120(v,x,y,z,w)},1,aCabSC7,{aCampos},nOper,.F.)
		
		//Volta para filial que chamou essa rotina
		cFilAnt := cBkpFilAnt
		RestArea(aArea)
	EndIf

  If nOper == 3
		dbSelectArea('SC7')
		dbSetOrder(3)
		lSeek := dbSeek(cFilSC7+cC7FORNECE+cC7LOJA+cC7NUM)
	EndIf

	If lMsErroAuto .AND. !lSeek
		MostraErro()
		lRetFun := .F.
	EndIf
EndIf

If !lRetFun .And. !Empty(cMsgErr)
	JurMsgErro(cMsgErr)
EndIf

Return lRetFun
//-------------------------------------------------------------------
/*/{Protheus.doc} JurQryAlc
Query de verificacao de pedidos de compra, documentos de entrada e CP

@author Jorge Luis Branco Martins Junior
@since 09/04/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurQryAlc(cTabela, cCajuri, cCodlan, cTipoL, lTit, cFilDest)
Local aArea	   := GetArea()
Local cSQLP    := "" //Pedido de compra
Local cSQLT    := "" //Titulo
Local cPed	   := ""
Local cPrefix  := ""
Local cParcela := ""
Local cTipo    := ""
Local cFornec  := ""
Local cLoja    := ""
Local cNum     := ""
Local lEncer   := .F.
Local lBloq    := .F.
Local lPed	   := .F.
Local lAlvara  := .F.
Local nAlvara  := 0
Local cRet	   := ""
Local cRetT	   := GetNextAlias()
Local aRet	   := {}
Local cRetP	   := GetNextAlias()   
Local cFilNV3  := ""
Local cFilSE2  := ""
Local cFilNT2  := ""
Local lCompNV3 := Empty( xFilial("NV3") )		//Define se tabela eh compartilhada	 
Local lCompSE2 := Empty( xFilial("SE2") )		//Define se tabela eh compartilhada
Local lCompNT2 := Empty( xFilial("NT2") )		//Define se tabela eh compartilhada

Default lTit     := .F.
Default cFilDest := ' '

//Carrega as filias para serem utilizada em consultas
cFilSE2 := IIF(!Empty(cFilDest) .And. !lCompSE2, cFilDest, xFilial('SE2'))
cFilNV3 := IIF(!Empty(cFilDest) .And. !lCompNV3, cFilDest, xFilial('NV3'))
cFilNT2 := IIF(!Empty(cFilDest) .And. !lCompNT2, cFilDest, xFilial('NT2'))

cSQLP := "SELECT MIN(NV3_COD) MENOR, NV3_PEDIDO PEDIDO, C7_CONAPRO CONAPRO, C7_ENCER ENCER" + CRLF
cSQLP += "FROM "+RetSqlName('NV3') + " NV3" + CRLF
cSQLP += "	INNER JOIN "+RetSqlName(cTabela) +" "+ cTabela + CRLF
cSQLP += "        ON("+cTabela+"_CAJURI  = NV3_CAJURI" + CRLF
cSQLP += "       AND "+cTabela+"_COD	   = NV3_CODLAN" + CRLF

If NV3->( FieldPos("NV3_FILDES") ) > 0
	cSQLP += " AND "+cTabela+"_FILDES  = NV3_FILDES)" + CRLF
Else
	cSQLP += " AND "+cTabela+"_FILDES  = NV3_FILORI)" + CRLF
EndIf	

cSQLP += "	INNER JOIN "+RetSqlName('SC7')+"  C7" + CRLF
cSQLP += "        ON(C7_FORNECE  = "+cTabela+"_CFORNT" + CRLF
cSQLP += "       AND C7_LOJA	   = "+cTabela+"_LFORNT" + CRLF

If cTabela <> 'NT2'
	cSQLP += " AND C7_COND	   = "+cTabela+"_CONDPG" + CRLF
	cSQLP += " AND C7_PRODUTO  = "+cTabela+"_PRODUT" + CRLF
EndIf

cSQLP += "       AND C7_MOEDA	   = "+cTabela+"_CMOEDA)" + CRLF
cSQLP += "WHERE NV3_FILIAL = '" + cFilNV3 +"' " + CRLF	 
cSQLP += "  AND NV3_CAJURI = '" + cCajuri + "'" + CRLF
cSQLP += "  AND NV3_CODLAN = '" + cCodlan + "'" + CRLF
cSQLP += "  AND NV3_TIPOL  = '" + cTipoL + "'"  + CRLF
cSQLP += "  AND NV3_TIPOM  = '1'"	 + CRLF
cSQLP += "  AND C7.D_E_L_E_T_  = ' '"+ CRLF
cSQLP += "  AND NV3.D_E_L_E_T_ = ' '"+ CRLF
cSQLP += "  AND "+cTabela+".D_E_L_E_T_ = ' '"+ CRLF
cSQLP += "  AND NV3_PEDIDO <> '' AND C7_NUM = NV3_PEDIDO"+ CRLF
cSQLP += "GROUP BY NV3_PEDIDO, C7_CONAPRO, C7_ENCER"

cSQLP := ChangeQuery(cSQLP)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQLP ) , cRetP, .T., .F.)

While !(cRetP)->( EOF() )
	cPed := (cRetP)->PEDIDO //codigo do primeiro cadastro
	(cRetP)->(dbSkip())
EndDo

If !EMPTY(cPed)

	cSQLT := "SELECT C7_CONAPRO CONAPRO, C7_ENCER ENCER ,D1_PEDIDO PEDIDO, E2_PREFIXO PREFIXO, E2_NUM NUM, E2_PARCELA PARCELA, E2_TIPO TIPO, E2_FORNECE FORNECE, E2_LOJA LOJA " + CRLF
	cSQLT += "FROM "+RetSqlName('SC7')+" C7" + CRLF
	cSQLT += "	INNER JOIN  "+RetSqlName('SD1')+"  D1" + CRLF
	cSQLT += "	 ON (C7_FILIAL  = D1_FILIAL"	+ CRLF
	cSQLT += " 	 AND D1_PEDIDO  = C7_NUM"		+ CRLF
	cSQLT += "	 AND D1_FORNECE = C7_FORNECE"	+ CRLF
	cSQLT += "   AND D1_LOJA	= C7_LOJA)"		+ CRLF
	cSQLT += "	INNER JOIN  "+RetSqlName('SE2')+"  E2"		+ CRLF
	cSQLT += "    ON(E2_FILIAL  = '" +xFilial("SE2")+ "'"	+ CRLF
	cSQLT += "   AND E2_NUM 	= D1_DOC"		+ CRLF
	cSQLT += "   AND E2_LOJA 	= D1_LOJA"		+ CRLF
	cSQLT += "   AND E2_FORNECE = D1_FORNECE"	+ CRLF
	cSQLT += "	 AND E2_PREFIXO = D1_SERIE)	"	+ CRLF
	cSQLT += "WHERE C7_FILIAL = '" +xFilial("SC7")+ "'" + CRLF
	cSQLT += "	AND C7_NUM 	  = '" +cPed+ "'"			+ CRLF
	cSQLT += "	AND C7.D_E_L_E_T_ = ' '"	+ CRLF
	cSQLT += "	AND D1.D_E_L_E_T_ = ' '"	+ CRLF
	cSQLT += "	AND E2.D_E_L_E_T_ = ' '"

	cSQLT := ChangeQuery(cSQLT)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQLT ) , cRetT, .T., .F.)

	If !(cRetT)->( EOF() )
		While !(cRetT)->( EOF() )
			cPrefix	:= (cRetT)->PREFIXO
			cNum 		:= (cRetT)->NUM
			cParcela	:= (cRetT)->PARCELA
			cTipo 		:= (cRetT)->TIPO
			cFornec	:= (cRetT)->FORNECE
			cLoja		:= (cRetT)->LOJA
			lEncer 		:= (cRetT)->ENCER == 'E'
			lBloq  		:= (cRetT)->CONAPRO == 'B'
			lPed 		:= .T.
			(cRetT)->(dbSkip())
		EndDo
		(cRetT)->( dbCloseArea() )
	Else
		cPrefix 	:= ""
		cNum 		:= ""
		cParcela	:= ""
		cTipo 		:= ""
		cFornec	:= ""
		cLoja		:= ""
		lEncer 		:= (cRetP)->ENCER == 'E'
		lBloq  		:= (cRetP)->CONAPRO == 'B'
		lPed 		:= .T.
	EndIf
	aRet := {lPed, lEncer, lBloq, cNum, cPrefix, cParcela, cTipo, cFornec, cLoja}
ElseIf lTit

	cSQL := "SELECT MIN(NV3_COD) MENOR, NV3_PREFIX PREFIX, NV3_NUM NUM, E2_PARCELA PARCELA, E2_TIPO TIPO, E2_FORNECE FORNECE, E2_LOJA LOJA " + CRLF
	cSQL += "	FROM "+RetSqlName("NV3") +" NV3 INNER JOIN "+RetSqlName("SE2") +" E2 ON " + CRLF
	cSQL +=		" E2_PREFIXO = NV3_PREFIX AND " + CRLF
	cSQL +=		" E2_NUM = NV3_NUM AND " + CRLF
	cSQL +=		" E2_PARCELA = NV3_PARC AND " + CRLF
	cSQL +=		" E2_TIPO = NV3_TIPO AND " + CRLF
	cSQL +=		" E2_FORNECE = NV3_FORNEC AND " + CRLF
	cSQL +=		" E2_LOJA = NV3_LOJA AND " + CRLF	
	cSQL +=		" E2_FILIAL = '"+cFilSE2+"' AND " + CRLF
	cSQL +=		" E2.D_E_L_E_T_ = ' ' " + CRLF
	cSQL +=	 "	WHERE NV3_FILIAL = '"+cFilNV3+"' " + CRLF
	cSQL += 	" AND NV3_CAJURI = '"+cCajuri+"'"+ CRLF
	cSQL += 	" AND NV3_CODLAN = '"+cCodlan+"'"+ CRLF
	If cTabela == 'NT2'
		If JurGetDados ('NT2', 1, cFilNT2 + cCajuri + cCodlan, 'NT2_MOVFIN') == "2"
			lAlvara := .T.
			cSQL += " AND ( "+ CRLF
			cSQL += " (NV3_TIPOM <> '1' AND NV3_TIPOL = '9') OR "+ CRLF
			cSQL += " (NV3_TIPOM = '1' AND NV3_TIPOL = 'B') )"+ CRLF
		Else
			cSQL += " AND NV3_TIPOM = '1'"+ CRLF
			cSQL += " AND NV3_TIPOL = '"+cTipoL+"'"+ CRLF
		EndIf
	Else
		cSQL += " AND NV3_TIPOM = '1'"+ CRLF
		cSQL += " AND NV3_TIPOL = '"+cTipoL+"'"+ CRLF
	EndIf
	cSQL += 	" AND NV3.D_E_L_E_T_ = ' '"
	cSQL += " GROUP BY NV3_PREFIX, NV3_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_LOJA "

	cSQL := ChangeQuery(cSQL)
	cRet := GetNextAlias()

	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cRet, .T., .F.)

	While !(cRet)->( EOF() )
		cCod		:= (cRet)->MENOR //codigo do primeiro cadastro no historico desse registro
		cPrefix	:= (cRet)->PREFIX
		If lAlvara
			If nAlvara == 0
				cNum    := (cRet)->NUM
				cTipo   := (cRet)->TIPO
				nAlvara := 1
			Else
				cNum 		 += "','"+(cRet)->NUM
				cTipo 	 += "','"+(cRet)->TIPO
			EndIf
		Else
			cNum 		:= (cRet)->NUM
			cTipo 	:= (cRet)->TIPO
		EndIf
		cParcela	:= (cRet)->PARCELA
		cFornec	:= (cRet)->FORNECE
		cLoja		:= (cRet)->LOJA
		(cRet)->(dbSkip())
	EndDo
	(cRet)->( dbCloseArea() )
	
	aRet := {.F., .F., .F., cNum, cPrefix,cParcela,cTipo,cFornec,cLoja}
Else
	aRet := {.F., .F., .F., "", "", "", "", "", ""}
EndIf

(cRetP)->( dbCloseArea() )
RestArea(aArea)

Return aRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JurTitPag()
Posição do contas a pagar para garantias e alvarás.

@author Jorge Luis Branco Martins Junior
@since 12/06/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurTitPag(cTabela, cCajuri, cCod, cFilDest, lConfirma)
Local aArea     := GetArea()
Local aAreaSE2  := SE2->( GetArea() )
Local aAreaSX3  := SX3->( GetArea() )
Local aCoors    := {}
Local aStruSE2  := {}
Local aStruTit  := SE2->( dbStruct() )
Local cChave    := ''
Local cQuery    := ''
Local cTmp   	  := Nil
Local nI        := 0
Local TSE2		  := ''
Local oDlg, oBrowse, oColumn
Local cE2Num 	  := ''
Local aDados	  := {}
Local cFilSE2   := ''
Local lFilial   := FWModeAccess(SUBSTRING("SE2",1,3),1) == "E" .And. FWModeAccess(SUBSTRING("SE2",1,3),2) == "E" .And. FWModeAccess(SUBSTRING("SE2",1,3),3) == "E"
Local lExisteTit := .F.

Default cCajuri  := ''
Default cCod     := ''
Default cFilDest := JurGetDados (cTabela, 5, xFilial(cTabela) + cCod + cCajuri, cTabela+'_FILDES')
Default lConfirma := .F. //Indica que o retorno será apenas uma confirmação se existe título ou não. Quando for .T. não exibirá a tela de títulos caso existam, apenas retornará que existe títulos.

cFilSE2 := IIF(!Empty(cFilDest) .And. lFilial, cFilDest, xFilial('SE2'))
aDados  := JurQryAlc(cTabela, cCajuri, cCod, IIF(cTabela == 'NT2','2','3'),.T., cFilDest)

If ValType(aDados) == "A"

	//
	// Obtem os titulos do contas a pagar do tabelado
	//
	cQuery := "SELECT R_E_C_N_O_ SE2RECNO "
	cQuery += "  FROM " + RetSqlName( "SE2" ) + " SE2 "
	cQuery += "  WHERE SE2.E2_FILIAL = '" + cFilSE2 + "' "
	cQuery += "	AND SE2.E2_PREFIXO = '" + aDados[5] + "' "
	cQuery += "	AND SE2.E2_NUM IN ('" + aDados[4] + "') "
	cQuery += "	AND SE2.E2_TIPO IN ('" + aDados[7] + "') "
	cQuery += "	AND SE2.E2_FORNECE = '" + aDados[8] + "' "
	cQuery += "	AND SE2.E2_LOJA = '" + aDados[9] + "' "
	cQuery += "	AND SE2.D_E_L_E_T_ = ' ' "
	cQuery += "	ORDER BY " +  SQLOrder( SE2->( IndexKey( 1 ) ) )

	cTmp   	:= GetNextAlias()

	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

	If !( cTmp )->( EOF() )
		
		lExisteTit := .T.
		
		If !lConfirma //Quando for .T. não exibirá a tela de títulos caso existam, apenas retornará que existe títulos.
			
			//
			// Cria a fisicamente a tabela de trabalho
			//
			SE2->( dbSetOrder( 1 ) )  //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
	
			SX3->( dbSetOrder( 2 ) )
			For nI := 1 To Len( aStruTit )
				If SX3->( dbSeek( aStruTit[nI][1] ) ) ;
					.AND. ( SX3->X3_CAMPO $ 'E2_FILIAL /E2_SALDO  ' .OR. ( SX3->X3_BROWSE == 'S' .AND.  X3USO( SX3->X3_USADO) ) ) ;
					.AND. cNivel >= SX3->X3_NIVEL
					aAdd( aStruSE2, aStruTit[nI] )
				EndIf
			Next
	
			TSE2 := CriaTrab( , .F. )
			dbCreate( TSE2, aStruSE2 )
			dbUseArea( .T.,, TSE2, TSE2, .T., .F. )
			dbCreateInd( TSE2, SE2->( IndexKey( 1 ) ) , &( '{ || '  + SE2->( IndexKey( 1 ) ) + ' }' ) )
			dbClearInd()
			dbSetIndex( TSE2 + IndexExt() )
	
			While !( cTmp )->( EOF() )
	
				SE2->( dbGoTo( ( cTmp )->SE2RECNO ) )
	
				RecLock( TSE2, .T. )
				aEVal( aStruSE2, { | x, y | ( TSE2 )->( FieldPut( y, SE2->( FieldGet( FieldPos( x[1] ) ) ) ) ) } )
				( TSE2 )->(MsUnLock())
	
				( cTmp )->( dbSkip() )
	
			EndDo
	
	
			//
			// Montagem da tela de exibição
			//
			SX3->( dbSetOrder( 2 ) )
	
			aCoors := FWGetDialogSize( oMainWnd )
	
			Define MsDialog oDlg Title STR0035 FROM aCoors[1], aCoors[2] To aCoors[3], aCoors[4] STYLE nOR( WS_VISIBLE, WS_POPUP ) Pixel //"Titulo CP"
			aSeek := getSeekSE2()
			Define FWFormBrowse oBrowse DATA TABLE ALIAS TSE2 DESCRIPTION STR0035 + ' - ' + &(cTabela+'->'+cTabela+'_COD') SEEK ORDER aSeek  Of oDlg //"Titulo CP"
	
	
			//-------------------------------------------------------------------
			// Adiciona legenda
			//-------------------------------------------------------------------
			ADD LEGEND DATA 'E2_SALDO == 0'        COLOR 'RED'   TITLE STR0036 Of oBrowse //"Titulo Baixado"
			ADD LEGEND DATA 'E2_SALDO <> E2_VALOR' COLOR 'BLUE'  TITLE STR0037 Of oBrowse //"Baixado Parcialmente"
			ADD LEGEND DATA 'E2_SALDO == E2_VALOR' COLOR 'GREEN' TITLE STR0038 Of oBrowse //"Titulo em Aberto"
	
			//-------------------------------------------------------------------
			// Adiciona colunas
			//-------------------------------------------------------------------
			For nI := 1 To Len( aStruSE2 )
				If SX3->( dbSeek( aStruSE2[nI][1] ) )
					ADD COLUMN oColumn DATA &( ' { || ' + SX3->X3_CAMPO + ' } ' ) Title SX3->X3_TITULO  PICTURE SX3->X3_PICTURE Of oBrowse
				EndIf
			Next
	
			//-------------------------------------------------------------------
			// Adiciona os botoes do Browse
			//-------------------------------------------------------------------
			ADD Button oBtVisual Title STR0002 Action "JA027VSE2( '" + TSE2 + "','"  + cFilDest + "' ) " OPERATION MODEL_OPERATION_VIEW   Of oBrowse //"Visualizar"
			ADD Button oBtLegend Title STR0039 Action "J027LegPag()" OPERATION MODEL_OPERATION_VIEW   Of oBrowse //"Legenda"
	
			//-------------------------------------------------------------------
			// Ativação do Browse
			//-------------------------------------------------------------------
			Activate FWFORmBrowse oBrowse
	
			//-------------------------------------------------------------------
			// Ativação do janela
			//-------------------------------------------------------------------
			Activate MsDialog oDlg Centered
	
	
			( TSE2 )->( dbCloseArea() )
			FErase( TSE2 + IndexExt() )
			FErase( TSE2 + GetDBExtension() )
		EndIf

	ElseIf !lConfirma
		APMsgStop(STR0040)//"Titulo não encontrado para visualização!"
	EndIf
ElseIf !lConfirma
	APMsgStop(STR0040)//"Titulo não encontrado para visualização!"
EndIf

RestArea( aAreaSE2 )
RestArea( aAreaSX3 )
RestArea( aArea    )

Return lExisteTit


//-------------------------------------------------------------------
/*/{Protheus.doc} JAQryHis
Query para busca dos registros no histórico para serem excluidos

@author Jorge Luis Branco Martins Junior
@since 02/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JAQryHis(cCajuri,cCod,cTipoL,nOpera,cFilDest)
Local cSQL 		:= ""
Local cRet 		:= GetNextAlias()
Local lRet 		:=	.T.
Local aCampos 	:= {"NV3_OPERA"}
Local aRegistro	:= {'5'}
Local cTipoL2	:= "" //Tipo que eh incluido quando eh feita integracao
Local cTipoL3	:= "" //Tipo que eh incluido quando eh feita integracao
Local lCompNV3	:= Empty( xFilial("NV3") )		//Define se tabela eh compartilhada
Local cFilNV3   := IIF(!Empty(cFilDest) .And. !lCompNV3, cFilDest, xFilial("NV3"))

	Do Case
		Case cTipoL == '1' // Provisão
			cTipoL2 := '4'   // Provisao Positiva
			cTipoL3 := '6'   // Provisao Negativa
		Case cTipoL == '2' // Garantias
			cTipoL2 := '5'   // Garantia Positiva
			cTipoL3 := '7'   // Garantia Negativa
		Case cTipoL == '9' // Levantamento
			cTipoL2 := 'A'   // Levantamento Estorno
			cTipoL2 := 'B'   // Tarifas Bancarias
	EndCase

	cSQL := "SELECT NV3_COD CODIGO, NV3_DATAUL DATAUL, NV3_LA LA "+ CRLF
	cSQL += "  	FROM "+RetSqlName("NV3") + CRLF
	cSQL += "  WHERE NV3_CAJURI = '"+cCajuri+"'"+ CRLF
	cSQL += "  	AND NV3_CODLAN = '"+cCod+"' " + CRLF
	cSQL += "  	AND (NV3_TIPOL = '"+cTipoL+"' or NV3_TIPOL = '"+cTipoL2+"' or NV3_TIPOL = '"+cTipoL3+"')"+ CRLF
	cSQL += "  	AND NV3_FILIAL = '"+cFilNV3+"' " + CRLF
	cSQL += "  	AND D_E_L_E_T_ = ' '"

	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cRet, .T., .F.)

	If cCod == ''
		cCod := '          '
	EndIf

	While !(cRet)->( EOF() ) .AND. lRet
		If Alltrim((cRet)->LA) == 'S' .AND. Alltrim((cRet)->DATAUL) <> ''
			aAdd( aCampos, "NV3_LA" )
			aAdd( aRegistro, 'N' )
		EndIf

		lRet := JurOperacao(4, "NV3",1,cFilNV3+(cRet)->CODIGO, aCampos, aRegistro) //Faz a alteração no historico

		(cRet)->(dbSkip())
	EndDo
	(cRet)->( dbCloseArea() )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurLAltera
Verifica o parametro de Integracao contabil e operacao para bloquear

@author Jorge Luis Branco Martins Junior
@since 27/07/2012

@version 1.0
/*/
//-------------------------------------------------------------------
Function JurLAltera(cTabela)
Local lRet     := .T.
Local oModel   := FWModelActive()
Local nOpc     := oModel:GetOperation()
local cExstNV3 := '' 

If (SuperGetMV('MV_JINTVAL',, '2') == '1') .AND. nOpc == 4
	
	If cTabela == 'NT3'			//NT3 Despesas (JURA099)
		
		IF( !Empty( oModel:GetValue("NT3MASTER",cTabela+"_CNATUT") ) .AND.	!Empty( oModel:GetValue("NT3MASTER",cTabela+"_CTIPOT") ) .AND. ;
				!Empty( oModel:GetValue("NT3MASTER",cTabela+"_CFORNT") ) .AND. 	!Empty( oModel:GetValue("NT3MASTER",cTabela+"_LFORNT") ) .AND. ;
				!Empty( oModel:GetValue("NT3MASTER",cTabela+"_NOMEFT") ) .AND.	!Empty( oModel:GetValue("NT3MASTER",cTabela+"_CONDPG") ) .AND. ;
				!Empty( oModel:GetValue("NT3MASTER",cTabela+"_PRODUT") ) )
			
			lRet := .F.
		EndIf

	ElseIf cTabela == 'NT2'		// NT2 - Garantia ( JURA098)
		
		cExstNV3:= JurGetDados("NV3", 2, xFilial("NV3") + oModel:GetValue("NT2MASTER", cTabela+"_CAJURI") + oModel:GetValue("NT2MASTER", cTabela+"_COD")+ '2' , "NV3_CAJURI")

		//<- Se houver conteudo na NV3, já foi criado no Historico de movimentacao e portanto não poderá alterar o conteudo abaixo->
		If !Empty(cExstNV3) 
			IF(	!Empty( oModel:GetValue("NT2MASTER", cTabela+"_CNATUT") ) .AND. !Empty( oModel:GetValue("NT2MASTER", cTabela+"_CTIPOT")).AND. ;
					!Empty( oModel:GetValue("NT2MASTER", cTabela+"_CFORNT") ) .AND. !Empty( oModel:GetValue("NT2MASTER", cTabela+"_LFORNT")).AND. ;
					!Empty( oModel:GetValue("NT2MASTER", cTabela+"_CBANCO") ) .AND. !Empty( oModel:GetValue("NT2MASTER", cTabela+"_CAGENC")).AND. ;
					!Empty( oModel:GetValue("NT2MASTER", cTabela+"_CCONTA") ) .AND. !Empty( oModel:GetValue("NT2MASTER", cTabela+"_NOMEFT")) )
				
				lRet := .F.
			EndIf
		EndIf
		
	EndIf
	
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurFiltRst
Verifica se a consulta F3 utilizada, para restrição de cadastro
básico
Uso Geral, partindo das telas de pesquisa

@param 	cATab      Alias da tabela

@Return cFiltro	 	Filtro em sintaxe ADVPL da consulta

@author Juliana Iwayama Velho
@since 07/08/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurFiltRst(cATab)
Local aArea      := GetArea()
Local aAreaSX2   := SX2->( GetArea() )
Local cPesq      := ''
Local cCampo     := ''
Local cRet       := ''
Local aCod       := {}
Local cFiltro    := ''
Local oModel     := NIL
Local cParam     := AllTrim( SuperGetMv('MV_JRSTCAD',,'2'))
Local oSaveModel := FWModelActive()			// Alterado apôs analise em conjunto com o Ernani Forastieri.
Local cRestEscri := ""
Local cRestArea  := ""
Local lNYKInDic  := FWAliasInDic("NYK")
Local lNYLInDic  := FWAliasInDic("NYL")
Local oGridNVB
Local oGridNVC
Local nCt

If  IsInCallStack('JURA162') .And. (cParam == '1')

	Do Case
		Case J162Active()
			cPesq := J162GetPesq()
		Case J163Active()
			cPesq := J163GetPesq()
	End Case

	If cPesq <> Nil .And. !Empty(cPesq)
		If (cATab == 'NS7') .And. lNYKInDic
			J162XBEscri("xx", @cRestEscri)
     	If !( Empty(cRestEscri) ) //Caso haja, prioriza Restricao de dados e desconsidera a restricao do cadastro basico.
				cPesq := "" //Anula o valor para nao entrar no cadastro basico
			EndIf			
		ElseIf (cATab == 'NRB') .And. lNYLInDic
			J162XBArea("xx", .T./*lAtivo*/, @cRestArea)
			If !( Empty(cRestArea) ) //Caso haja, prioriza Restricao de dados e desconsidera a restricao do cadastro basico.
				cPesq := ""  //Anula o valor para nao entrar no cadastro basico
			EndIf
		EndIf
	EndIf

	If  cPesq <> Nil .And. !Empty(cPesq)

		dbSelectArea("NVA")
		NVA->( dbSetOrder(2) )
		NVA->( dbSeek( xFilial( 'NVA' ) + cPesq ) )
		oModel := FWLOADMODEL("JURA116")
		oModel:SetOperation(1)
		oModel:Activate()
		oGridNVB := oModel:GetModel("NVBDETAIL")
		oGridNVC := oModel:GetModel("NVCDETAIL")

		If oGridNVB:SeekLine( { {"NVB_TABELA",cATab} } )
			SX2->( dbSetOrder( 1 ) )
			SX2->( dbSeek( cATab ) )
			If !Empty( SX2->X2_UNICO )
				aCod := StrToArray( SX2->X2_UNICO, '+' )
				If cATab == 'RD0'
					cCampo := 'RD0_SIGLA'
				Else
					cCampo := aCod[2]
				EndIf
			EndIf

			For nCt := 1 To oGridNVC:GetQtdLine()
				oGridNVC:GoLine( nCt )
				cRet += cCampo + "== '"+AllTrim(oGridNVC:GetValue('NVC_VALOR'))+"' .Or. "
			Next

			nTam := Len(AllTrim(cRet))

			If nTam > 0
				cFiltro := SubStr(AllTrim(cRet),1,nTam-5)
			EndIf

		Endif
 		
		oModel:DeActivate()
	EndIf
EndIf

FWModelActive(oSaveModel,.T.)

RestArea( aAreaSX2 )
RestArea(aArea)

Return cFiltro

//-------------------------------------------------------------------
/*/{Protheus.doc} JurVldRest
Validação dos campos restritos

@author Jorge Luis Branco Martins Junior
@since 09/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------

Function JurVldRest(cTabela, cCod)
Local aArea      := GetArea()
Local lRet       := .F.
Local lCtr       := .F.
Local cFiltro    := ""
Local nI         := 0
Local aCampo     := {}
Local cParam     := AllTrim( SuperGetMv('MV_JRSTCAD',,'2'))
Local cRestEscri := ""
Local cRestArea  := ""
Local lNYKInDic  := FWAliasInDic("NYK")
Local lNYLInDic  := FWAliasInDic("NYL")

If cTabela == 'RD0'
	cCod := RD0->RD0_SIGLA
EndIf

Begin Sequence

	If (cParam != '1')
		lRet := .T.
		Break
	EndIf

	If (cTabela == 'NS7') .And. lNYKInDic
		J162XBEscri(AllTrim(cCod), @cRestEscri)

		If !( Empty(cRestEscri) ) //Caso haja, prioriza Restricao de dados e desconsidera a restricao do cadastro basico.
			lRet := !Empty(cCod) .And. (AllTrim(cCod) $ cRestEscri)
			Break
		EndIf
	ElseIf (cTabela == 'NRB') .And. lNYLInDic
		J162XBArea(AllTrim(cCod), .T./*lAtivo*/, @cRestArea)  

		If !( Empty(cRestArea) ) //Caso haja, prioriza Restricao de dados e desconsidera a restricao do cadastro basico.
			lRet := !Empty(cCod) .And. (AllTrim(cCod) $ cRestArea)
			Break
		EndIf
	EndIf

	cFiltro := JurFiltRst(cTabela)

	If  Empty(cFiltro)
		lRet := .T.
		Break
	EndIf

	For nI := 1 to Len(AllTrim(cFiltro))
		If SubStr(AllTrim(cFiltro),nI,1) == "'" .And. !lCtr
			aAdd( aCampo, SubStr(AllTrim(cFiltro),nI+1,Len(AllTrim(cCod))))
			lCtr := .T.
		ElseIf SubStr(AllTrim(cFiltro),nI,1) == "'" .And. lCtr
			lCtr := .F.
		EndIf
	Next

	If !Empty(aCampo)
		For nI := 1 to Len(aCampo)
			If aCampo[nI] == AllTrim(cCod)
				lRet := .T.
			EndIf
		Next
	EndIf
	
End Sequence	
	
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurQryRest
Retorna trecho de Query para consultas específicas, onde entrará a
restrição

@param 	cTab   Tabela de restrição da NVB

@Return cFiltro	 Trecho de Query para consultas específicas

@author Jorge Luis Branco Martins Junior
@since 10/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------

Function JurQryRest(cTab)
Local aArea   := GetArea()
Local aAreaSX2:= SX2->( GetArea() )
Local cPesq   := ''
Local cCampo  := ''
Local cRet    := ''
Local aCod    := {}
Local nCt     := 0
Local oModel  := NIL
Local oGridNVB, oGridNVC
Local cParam	:= AllTrim( SuperGetMv('MV_JRSTCAD',,'2'))

If IsInCallStack('JURA162') .And. cParam == '1'

	Do Case
		Case J162Active()
			cPesq := J162GetPesq()
		Case J163Active()
			cPesq := J163GetPesq()
	End Case

	If cPesq <> Nil .And. !Empty(cPesq)

		dbSelectArea("NVA")
		NVA->( dbSetOrder(2) )
		NVA->( dbSeek( xFilial( 'NVA' ) + cPesq ) )
		oModel   := FWLOADMODEL("JURA116")
		oModel:SetOperation(1)
		oModel:Activate()
		oGridNVB := oModel:GetModel("NVBDETAIL")
		oGridNVC := oModel:GetModel("NVCDETAIL")

		If oGridNVB:SeekLine( { {"NVB_TABELA",cTab} } )

			SX2->( dbSetOrder( 1 ) )
			SX2->( dbSeek( cTab ) )

			If !Empty( SX2->X2_UNICO )
				aCod  := StrToArray( SX2->X2_UNICO, '+' )
	      If cTab == 'RD0'
      		cCampo:= 'RD0_SIGLA'
      	Else
      		cCampo:= aCod[2]
      	EndIf
			EndIf

			If oGridNVC:GetQtdLine() > 0
				For nCt := 1 To oGridNVC:GetQtdLine()
					oGridNVC:GoLine( nCt )
					If nCt == 1
						cRet += " And " + cCampo + " in ('" + AllTrim(oGridNVC:GetValue('NVC_VALOR')) + "' "
					Else
						cRet += ",'" + AllTrim(oGridNVC:GetValue('NVC_VALOR')) + "'"
					EndIf
		    Next
		    cRet += ")"
		  EndIf
		Endif

		oModel:DeActivate()

	EndIf
EndIf

RestArea( aAreaSX2 )
RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurSetRest
Rotina que exibe a tela para a seleção da pesquisa para restrição

@param 	cTabela   	Tabela de restrição da NVB
@param 	cCod   			Código de restrição da NVC
@param 	lMostra   	Verifica se será necessário aparecer a pergunta
										para restringir registro (para que não apareça
										a pegunta várias vezes seguidas para um mesmo
										cadastro)

@author Jorge Luis Branco Martins Junior
@since 13/08/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSetRest(cTabela,cCod)
Local aArea       := GetArea()
Local aStruct     := ''
Local cQuery      := ''
Local cWhere      := ''
Local cTmp        := ''
Local lContinua   := .F.
Local lOk         := .T.
Local nCt         := 0
Local nI          := 0
Local oDlg        := Nil
Local oLbx        := Nil
Local aVetor      := {}
Local aRet        := {}
Local aDesc       := {}
Local nTop        := 0
Local cValor      := ''
Local cDescMoeda  := ''
Local cDesc       := ''
Local dData       := ctod('')
Local aCheck      := {}
Local oBtnConf , oBtnCancel, oPnlT, oPnlBtn, oPnlL
Local cParam	:= AllTrim( SuperGetMv('MV_JRSTCAD',,'2'))

	If cParam == '1'

		If ApMsgYesNo(STR0044) //Deseja restringir esse cadastro?
			cQuery := "SELECT NVG_CPESQ CPESQ, NVG_DESC DESCR, NVG_TPPESQ TPPESQ "
			cQuery += "	FROM " + RetSqlName( 'NVG' ) + " NVG "
			cQuery += "		WHERE NVG_FILIAL = '" +xFilial('NVG')+ "' "
			cQuery += "			AND NVG.D_E_L_E_T_ = ' '
			cQuery += "			AND NVG_DESC <> ''
			cQuery += "		GROUP BY NVG_FILIAL, NVG_CPESQ, NVG_DESC , NVG_TPPESQ
			cQuery += "		ORDER BY NVG_FILIAL, NVG_TPPESQ, NVG_CPESQ, NVG_DESC 

			cQuery := ChangeQuery( cQuery )

			cTmp   := GetNextAlias()
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

			If (cTmp)->( EOF() )
				JurMsgErro(STR0045) //Não existem pesquisas para a restrição
				Return NIL
			Else
				While !(cTmp)->( EOF() )
					nCt += 1
					(cTmp)->( dbSkip() )
				End

				ProcRegua( nCt )

				If lOk
					(cTmp)->( dbGoTop() )
					While !(cTmp)->( EOF() )
						Do Case
							Case (cTmp)->(TPPESQ) == '4'
								cDesc := STR0068 //'Andamento'
							Case (cTmp)->(TPPESQ) == '2'
								cDesc := STR0052 //'Follow-Up'
							Case (cTmp)->(TPPESQ) == '1'
								cDesc := STR0053 //'Processo'
							Case (cTmp)->(TPPESQ) == '3'
								cDesc := STR0054 //'Garantia'
						End Case
						aAdd(aVetor, {(cTmp)->(DESCR) , cDesc, (cTmp)->(CPESQ) })
						(cTmp)->( dbSkip() )
					End

					(cTmp)->( dbCloseArea() )

					DEFINE DIALOG oDlg TITLE STR0046 FROM 0,0 TO 300,200 PIXEL //Restrição de Cadastros
					oPnlT         := TScrollBox():New(oDlg,0,0,0,0,.T.,.F.,.T.)
					oPnlBtn       := tPanel():New(0,0,'',oDlg,,,,,,20,20)
					oPnlBtn:Align := CONTROL_ALIGN_BOTTOM
					oPnlT:Align   := CONTROL_ALIGN_ALLCLIENT

					For nI := 1 To Len(aVetor)
						aAdd(aRet, TJurCheckBox():New(nTop, 1, aVetor[nI][1] ,{|| },oPnlT,058,010,,,,,,,,.T.,,,) )
						aAdd(aDesc, TSay():New(nTop, 60,{|| '' },oPnlT,,,,,,.T.,,,30,10) )
						aDesc[nI]:SetText(AllTrim(aVetor[nI][2]))
						aDesc[nI]:lWordWrap := .T.
						aRet[nI]:lCheckJur := .F.
						nTop += 10
					Next

					@ oPnlBtn:nTop + 5, oPnlBtn:nLeft + 10 Button oBtnConf  Prompt STR0047 Size 28 , 12 Of oPnlBtn Pixel Action ( JurRestOk(aRet,aDesc,aVetor,cTabela,cCod),oDlg:End())//'Confirmar'
					@ oPnlBtn:nTop + 5, oPnlBtn:nLeft + 65 Button oBtnCancel Prompt STR0048 Size 28 , 12 Of oPnlBtn Pixel Action ( oDlg:End())//'Cancelar'

					ACTIVATE MSDIALOG oDlg CENTER

				EndIf

			EndIf
		EndIf
	EndIf
RestArea( aArea )

Return .T.

//----------------------------------------------------------------------
/*/{Protheus.doc} JurRestOk(cCajur)
Função que incluí o registro no cadastro para restrições selecionadas
Uso Geral.

@param aRet   - Vetor de conteúdo dos check-box selecionados
@param aDesc  - Vetor com as descrições da seleção
@param aVetor	- Vetor

@author Jorge Luis Branco Martins Junior
@since 15/08/12
@version 1.0
/*/
//----------------------------------------------------------------------
Function JurRestOk(aRet,aDesc,aVetor,cTabela,cCod)
Local aArea		:= GetArea()
Local lRet 		:= .T.
Local lNVA			:= .F.
Local cDesc		:= ''
Local aRestr		:= {}
Local nI			:= 0
Local lGrNVA		:= .F.
Local oModel, oModelNVB, oModelNVC

	For nI := 1 to LEN(aRet)
		If aRet[nI]:lCheckJur
			Do Case
				Case aVetor[nI][2] == STR0068 //'Andamento'
					cDesc := '4'
				Case aVetor[nI][2] == STR0052 //'Follow-Up'
					cDesc := '2'
				Case aVetor[nI][2] == STR0053 //'Processo'
					cDesc := '1'
				Case aVetor[nI][2] == STR0054 //'Garantia'
					cDesc := '3'
			End Case
			aAdd(aRestr,{ aVetor[nI][3], cDesc , Alltrim(aVetor[nI][1]) })
		EndIf
	Next

	If LEN(aRestr) > 0
		For nI := 1 to LEN(aRestr)
			dbSelectArea("NVA")
			NVA->( dbSetOrder(2) )
			lNVA := NVA->( dbSeek( xFilial( 'NVA' ) + aRestr[nI][1] + aRestr[nI][2] ) )
			oModel   := FWLOADMODEL("JURA116")

			//Configuração para Pesquisa
			If !lNVA
				
				oModel:SetOperation( 3 )
				oModel:Activate()
				
				lGrNVA := ( oModel:SetValue('NVAMASTER','NVA_CPESQ',Alltrim(aRestr[nI][1])) .AND. oModel:SetValue('NVAMASTER','NVA_PESQ', aRestr[nI][3]) .AND.;
							 oModel:SetValue('NVAMASTER','NVA_TIPO', aRestr[nI][2]) )	 

				If !lGrNVA
					lRet := .F.
					JurMsgErro(STR0049)//Houve erro na inclusão de restrição de pesquisa		
				EndIF
			Else
				oModel:SetOperation( 4 )
				oModel:Activate()
			EndIf

			If lRet
				//Configuração de Tabelas
				oModelNVB := oModel:GetModel("NVBDETAIL")
				If !oModelNVB:SeekLine( { {"NVB_TABELA",cTabela} } )
					oModelNVB:AddLine()
					If !oModelNVB:SetValue('NVB_TABELA',cTabela)
						lRet := .F.
						JurMsgErro(STR0050)//Houve erro na inclusão de restrição da Tabela
					EndIf
				EndIf
			EndIf

			If lRet
				//Configuração de Registros
				oModelNVC := oModel:GetModel("NVCDETAIL")
				oModelNVC:AddLine()
				If !oModelNVC:LoadValue('NVC_VALOR',cCod)
					lRet := .F.
					JurMsgErro(STR0051)//Houve erro na inclusão de restrição do Registro
					Exit
				EndIf
			EndIf

			If lRet
				lRet := JurGrava(oModel)
			EndIf
			oModel:DeActivate()
		Next
	EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurGrava
Grava a configuração de Restrição de cadastros básicos

@Param oModel	Model ativo
@Param lRet		.T./.F. As informações são válidas ou não

@author Jorge Luis Branco Martins Junior
@since 15/08/12
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function JurGrava(oModel)
Local aErro:= {}
Local lRet := .F.
	If lRet := oModel:VldData()
		oModel:CommitData()
		If __lSX8
			ConfirmSX8()
		EndIf
	Else
		aErro := oModel:GetErrorMessage()
		JurMsgErro(aErro[6])
	EndIf
Return lRet
//----------------------------------------------------------------------
/*/{Protheus.doc} JurCodPai(cCajur)
FunÃ§Ã£o que retorna o processo origem de uma familia de incidentes.
Uso Geral.
@param cCajur - CÃ³digo do Assunto JurÃ­dico
@author ClÃ³vis Eduardo Teixeira
@since 27/10/09
@version 1.0
/*/
//----------------------------------------------------------------------
Function JurCodPai(cCajur)
Local cAliasQry := GetNextAlias()
Local cCajurPai := ''
Local aArea     := GetArea()

BeginSql Alias cAliasQry

	SELECT NSZ.NSZ_COD, NSZ.NSZ_CPRORI
	FROM %table:NSZ% NSZ
	WHERE NSZ.NSZ_COD    = %Exp:cCajur%
	AND NSZ.NSZ_FILIAL = %xFilial:NSZ%
	AND NSZ.%notDEL%

EndSql
dbSelectArea(cAliasQry)

If !Empty((cAliasQry)->NSZ_CPRORI)
	cCajurPai := JurCodPai((cAliasQry)->NSZ_CPRORI)
Else
	cCajurPai := ((cAliasQry)->NSZ_COD)
Endif

(cAliasQry)->(dbCloseArea())

RestArea(aArea)

Return cCajurPai

//-------------------------------------------------------------------
/*/{Protheus.doc} JurLibDoc
Exibe a tela de liberação de documento no módulo de compras para
consulta do status da garantia/despesa

@Param oModel	Model ativo
@Param lRet		.T./.F. As informações são válidas ou não

@author Jorge Luis Branco Martins Junior
@since 15/08/12
@version 1.0

/*/
//-------------------------------------------------------------------
Function JurLibDoc(cTabela, cTipoL, cCajuri, cCod, cFilDest)
Local aArea     := GetArea()
Local aAreaSCR  := SCR->( GetArea() )
Local aAreaSX3  := SX3->( GetArea() )
Local aAreaSC7  := SC7->( GetArea() )
Local aCoors    := {}
Local aStruct   := {}
Local aStruSCR  := SCR->( dbStruct() )
Local cChave    := ''
Local cQuery    := ''
Local cTmp   	  := Nil
Local nI        := 0
Local TSCR		  := ''
Local oDlg, oBrowse, oColumn
Local aDados    := {}
Local aNV3		  := {}
Local cNum		  := ''
Local cTipo	  := ''
Local lPedido   := .F.
Local aRotClone := NIL
Local lFilial   := FWModeAccess(SUBSTRING('SC7',1,3),1) == "E" .And. FWModeAccess(SUBSTRING('SC7',1,3),2) == "E" .And. FWModeAccess(SUBSTRING('SC7',1,3),3) == "E"
Local cFilNV3   := ''
Local lCompNV3	:= Empty( xFilial("NV3") )		//Define se tabela eh compartilhada

//Carrega filiais para consulta
cFilSC7 := IIF(!Empty(cFilDest) .And. lFilial, cFilDest, xFilial('SC7'))
cFilNV3 := IIF(!Empty(cFilDest) .And. !lCompNV3, cFilDest, xFilial('NV3'))

aAdd( aNV3, 'NV3_COD'  )
aAdd( aNV3, 'NV3_PEDIDO'  )
aDados := JurGetDados("NV3",2,cFilNV3+cCajuri+cCod+cTipoL, aNV3)

If cTabela=='NT2'
	If JurGetDados("NT2",5,xFilial("NT2")+cCod+cCajuri, 'NT2_MOVFIN') == '1'
		If ValType(aDados) == "A"
			If !Empty(aDados[1])
				cTipo := 'GA'
				cNum := 'NV3'+aDados[1]
			EndIf
		EndIf
	EndIf
ElseIf cTabela=='NT3'
	If ValType(aDados) == "A"
		If !Empty(aDados[2])
			cTipo := 'PC'
			cNum := aDados[2]
			SC7->( dbSetOrder( 1 ) )
			If Type( 'aRotina' ) == 'A'
				aRotClone := aClone( aRotina )
			EndIF
			aRotina := {{ "Visualizar", "A120PEDIDO", 0, 2, 0, NIL } }
			lPedido := SC7->( dbSeek( cFilSC7 + cNum ) )
		EndIf
	EndIf
EndIf

If lPedido
	a120Posic( 'SC7', SC7->(Recno()), 1,, .f. )

	If aRotClone <> NIL
		aRotina :=aClone( aRotClone )
	EndIf
Else
	cQuery := "SELECT R_E_C_N_O_ SCRRECNO"
	cQuery += "  FROM " + RetSqlName( "SCR" ) + " SCR "
	cQuery += "  WHERE SCR.CR_FILIAL  = '" + cFilSC7 + "' "
	cQuery += "   AND SCR.CR_NUM  = '" + cNum  + "' "
	cQuery += "   AND SCR.CR_TIPO = '" + cTipo + "' "
	cQuery += "   AND SCR.CR_USER = '" + __CUSERID + "' "
	cQuery += "   AND SCR.D_E_L_E_T_ = ' ' "
	cQuery += "   ORDER BY " +  SQLOrder( SCR->( IndexKey( 1 ) ) )

	cTmp   	:= GetNextAlias()

	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

	If !( cTmp )->( EOF() )

		//
		// Cria a fisicamente a tabela de trabalho
		//
		SCR->( dbSetOrder( 1 ) )
		SX3->( dbSetOrder( 2 ) )
		For nI := 1 To Len( aStruSCR )
			If SX3->( dbSeek( aStruSCR[nI][1] ) ) ;
				.AND. ( /*SX3->X3_CAMPO $ 'E2_FILIAL /E2_SALDO  ' .OR. */( SX3->X3_BROWSE == 'S' .AND.  X3USO( SX3->X3_USADO) ) ) ;
				.AND. cNivel >= SX3->X3_NIVEL
				aAdd( aStruct, aStruSCR[nI] )
			EndIf
		Next

		TSCR := CriaTrab( , .F. )
		dbCreate( TSCR, aStruct )
		dbUseArea( .T.,, TSCR, TSCR, .T., .F. )

		While !( cTmp )->( EOF() )

			SCR->( dbGoTo( ( cTmp )->SCRRECNO ) )

			RecLock( TSCR, .T. )
			aEVal( aStruct, { | x, y | ( TSCR )->( FieldPut( y, SCR->( FieldGet( FieldPos( x[1] ) ) ) ) ) } )
			( TSCR )->(MsUnLock())

			( cTmp )->( dbSkip() )

		EndDo


		//
		// Montagem da tela de exibição
		//
		SX3->( dbSetOrder( 2 ) )

		aCoors := FWGetDialogSize( oMainWnd )

		Define MsDialog oDlg Title STR0055 FROM aCoors[1], aCoors[2] To aCoors[3], aCoors[4] STYLE nOR( WS_VISIBLE, WS_POPUP ) Pixel //"Liberação de Dctos"
		/*aSeek := getSeekSCR()*/
		Define FWFormBrowse oBrowse DATA TABLE ALIAS TSCR DESCRIPTION STR0055 + ' - ' + &(cTabela+'->'+cTabela+'_COD') /*SEEK ORDER aSeek*/  Of oDlg //"Liberação de Dctos"


		//-------------------------------------------------------------------
		// Adiciona legenda
		//-------------------------------------------------------------------
		ADD LEGEND DATA 'CR_STATUS == "01"' COLOR 'BLUE'   	TITLE STR0056 	Of oBrowse //Bloqueado p/ sistema (aguardando outros niveis)
		ADD LEGEND DATA 'CR_STATUS == "02"' COLOR 'RED'  	TITLE STR0057 	Of oBrowse //Aguardando Liberacao do usuario
		ADD LEGEND DATA 'CR_STATUS == "03"' COLOR 'GREEN' 	TITLE STR0058 	Of oBrowse //Pedido Liberado pelo usuario
		ADD LEGEND DATA 'CR_STATUS == "04"' COLOR 'BLACK' 	TITLE STR0059 	Of oBrowse //Pedido Bloqueado pelo usuario
		ADD LEGEND DATA 'CR_STATUS == "05"' COLOR 'GRAY' 	TITLE STR0060	Of oBrowse //Pedido Liberado por outro usuario

		//-------------------------------------------------------------------
		// Adiciona colunas
		//-------------------------------------------------------------------
		For nI := 1 To Len( aStruct )
			If SX3->( dbSeek( aStruct[nI][1] ) )
				ADD COLUMN oColumn DATA &( ' { || ' + SX3->X3_CAMPO + ' } ' ) Title SX3->X3_TITULO  PICTURE SX3->X3_PICTURE Of oBrowse
			EndIf
		Next

		//-------------------------------------------------------------------
		// Adiciona os botoes do Browse
		//-------------------------------------------------------------------
		ADD Button oBtLegend Title STR0039 Action "JALegLibDc()" OPERATION MODEL_OPERATION_VIEW   Of oBrowse //"Legenda"

		//-------------------------------------------------------------------
		// Ativação do Browse
		//-------------------------------------------------------------------
		Activate FWFORmBrowse oBrowse

		//-------------------------------------------------------------------
		// Ativação do janela
		//-------------------------------------------------------------------
		Activate MsDialog oDlg Centered


		( TSCR )->( dbCloseArea() )
		FErase( TSCR + IndexExt() )
		FErase( TSCR + GetDBExtension() )

	Else
		APMsgStop(STR0061)//"Não existe documento a ser liberado vinculado a este registro"
	EndIf
EndIf

RestArea( aAreaSC7 )
RestArea( aAreaSCR )
RestArea( aAreaSX3 )
RestArea( aArea    )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JALegLibDc
Exibe a legenda da tela de Liberação de documento

@param 	Nil

@Return Nil

@author Jorge Luis Branco Martins Junior
@since 29/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JALegLibDc()
Local aCores    := {}
Local cCadastro := STR0062 //'Liberação de Documentos Jurídicos'

aAdd( aCores, { "BR_AZUL" , STR0056 } )	//Bloqueado (aguardando outros niveis)
aAdd( aCores, { "DISABLE" , STR0057 } ) //Aguardando Liberacao do usuario
aAdd( aCores, { "ENABLE"  , STR0058 } ) //Pedido Liberado pelo usuario
aAdd( aCores, { "BR_PRETO", STR0059 } ) //Pedido Bloqueado pelo usuario
aAdd( aCores, { "BR_CINZA", STR0060 } ) //Pedido Liberado por outro usuario

BrwLegenda( cCadastro, OemToAnsi(STR0063), aCores ) // "Status"

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} IsPesquisa()
Retorna .T. se esta sendo chamado pela pesquisa, sendo a pesquisa de
Assuntos jurÃ­dicos ou o configurador da pesquisa.
Uso Geral.

@Return 	Boolean		Se Ã© pesquisa ou nÃ£o.

@author Felipe Bonvicini Conti
@since 21/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function IsPesquisa()
Return (Type('lPesquisa') != 'U' .And. lPesquisa)
//-------------------------------------------------------------------
/*/{Protheus.doc} JAGetGrpAp
Indica o grupo de aprovação de garantias para o controle de alçada

@param 	cCajuri		Codigo do Processo
				cCod      Codigo da Garantia
				cTipo     Tipo da Garantia
				nTipo     1 - Inclusão de Garantia
									2 - Correção de valores de garantias
				lMsg			Indica se é necessário exibir mensagem de erro
									(No caso da correção de valores para que não
									fique repetindo a mensagem várias vezes)

@Return cGrupo		Grupo de Aprovação

@author Jorge Luis Branco Martins Junior
@since 24/04/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAGetGrpAp(cCajuri, cCod, cTipo, nTipo, lMsg)
Local cGrupo 	:= ""
Local lRet		:= .T.
Local lAlcada := (SuperGetMV('MV_JALCADA',, '2') == '1')

Default cCajuri := ""
Default cCod    := ""
Default cGrupo  := JurGetDados("NT2",5,XFILIAL("NT2")+cCod+cCajuri, "NT2_CGRUAP")
Default cTipo  := JurGetDados("NT2",5,XFILIAL("NT2")+cCod+cCajuri, "NT2_CTPGAR")
Default lMsg	  := .T.

If lAlcada

	If Empty(Alltrim(cGrupo))
		cGrupo := SuperGetMV('MV_JAPROVE',, '')
	EndIf

	If Empty(Alltrim(cGrupo))
		lRet := .F.
		If nTipo == 1
			JurMsgErro(STR0065 + cTipo + " - " + Alltrim(JurGetDados("NQW", 1, XFILIAL("NQW") + cTipo, "NQW_DESC")) + STR0066)
		ElseIf nTipo == 2 .And. lMsg
			JurMsgErro(STR0067 + cTipo + " - " + Alltrim(JurGetDados("NQW", 1, XFILIAL("NQW") + cTipo, "NQW_DESC")) + STR0066)
		EndIf
	EndIf

EndIf

aRet := {lRet, cGrupo}

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VlDtMoeda()
Valida a data e o codigo da moeda.
Uso Geral.

@param 		aCmpMoeda		Array com as informações de Data[1] e Codigo[2]
							moeda
@Return 	Boolean		Se e valido ou nÃ£o.

@author Rafael Rezende Costa
@since 05/09/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function VlDtMoeda(aCmpMoeda)
Local lRet := .T.
Default aCmpMoeda := {}

// Valida se a moeda preenchida esta condizente com o período cadastrada.
If lRet.And.Len(aCmpMoeda) > 0
	If !Empty(aCmpMoeda[1]) .And. !Empty(aCmpMoeda[2]) // Necessário esta preenchida para entrar na validação			
		lRet := JurVinMoe(aCmpMoeda[1],aCmpMoeda[2] )		
	EndIF
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JURX3XADesc()
Retorna o conteudo do X3_Folder

@Return 	cRet		Informação da SXA (Folders)

@author Ernani Forastieri 
@since 16/09/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURX3XADesc( cField, lX3Seek )
Local aArea     := GetArea()
Local aAreaSXA  := SXA->( GetArea() )
Local aAreaSX3  := {}
Local cRet      := ''
Local lGo       := .T.

Default lX3Seek := .T.
Default cField  := SX3->X3_CAMPO

If lX3Seek
     aAreaSX3 := SX3->( GetArea() )
     
     SX3->( dbSetOrder( 2 ) )
     lGo := SX3->( dbSeek( cField ) )
     
     If lGo .AND. Empty( SX3->X3_FOLDER )
          lGo := .F.
     EndIf
EndIf

If lGo
     SXA->( dbSetOrder( 1 ) )
     If SXA->( dbSeek( SX3->( X3_ARQUIVO + X3_FOLDER ) ) )
          cRet := XADescric()
     EndIf
EndIf

If lX3Seek
     RestArea( aAreaSX3 )
EndIf

RestArea( aAreaSXA )
RestArea( aArea    )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURCPO
Campos a serem exibidos

@param 	 cTabela  	Tabela a ser verificada
@Return aArray	 	  Array de campos

@author Romeu Calmon Braga Mendonça
@since 07/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURCPO(cCampo, cFil, cAssJur)
Local lRet       := .F.
Local aArea      := GetArea()
Local aAreaNUZ   := NUZ->( GetArea() )
Local cTipoAjCPO := ''
Local cTipoOri 	 := ''

If IsInCallStack( 'JURA162' ) .AND. INCLUI

	If !Empty(AllTrim(cTipoAj))//Cajo seja uma inclusão de andamento/follow-up/garantia por dentro de um processo esta variável estará vazia
		cTipoAjCPO := cTipoAj
	Else
		cTipoAjCPO := NSZ->NSZ_TIPOAS
	EndIf

Elseif NSZ->(dbSeek(xFilial('NSZ') + cAssJur))

	cTipoAjCPO := NSZ->NSZ_TIPOAS

Endif

If x3Obrigat( PadR( cCampo, 10 ) )

	lRet := .T.
	Return lRet

Else

	If cTipoAjCPO > '050'
		cTipoOri := JurGetDados("NYB",1,XFILIAL("NYB")+cTipoAjCPO, "NYB_CORIG")
	EndIf

	NYD->( dbSetOrder( 1 ) )
	
	If !(cTipoAjCPO > '050' .AND. (NYD->( dbSeek( xFilial( 'NYD' ) + cTipoAjCPO + PadR( cCampo, 10 ) ) ) ) )
	
		NUZ->( dbSetOrder( 1 ) )
	
		If cTipoAjCPO > '050' .AND. NUZ->( dbSeek( xFilial( 'NUZ' ) + cTipoOri + PadR( cCampo, 10 ) ) )

			lRet := .T.
			Return lRet

		EndIf

		If NUZ->( dbSeek( xFilial( 'NUZ' ) + cTipoAjCPO + PadR( cCampo, 10 ) ) )

			lRet := .T.
			Return lRet

		EndIf

	EndIf

EndIf

RestArea( aAreaNUZ )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JGetCPesq()
Retorna a pesquisa vigente

@Return 	cPesq		Codigo da pesquisa usada

@author Jorge Luis Branco Martins Junior
@since 28/10/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JGetCPesq()
Local cPesq	:= ""

	If IsPesquisa() .Or. IsInCallStack("JURA162")
		Do Case
			Case J162Active()
				cPesq := J162GetPesq()
				
			Case J163Active()
				cPesq := J163GetPesq()
		End Case	
	EndIf

Return cPesq

//-------------------------------------------------------------------
/*/{Protheus.doc} JGetNmFld
Funcao para alterar nome/título do campo conforme configuração feita

@Param oStruct 			Struct ativo;
				cPesq 				Código da pesquisa usada no momento;
				cTipoAJ 			Código do tipo de assunto jurídico selecionado;
				cTipoAJ2 		Código "Pai" do tipo de assunto jurídico 
											selecionado( Caso cTipoAJ > '50', trás o tipo
											do assunto pai;
							 
@author Jorge Luis Branco Martins Junior
@since 17/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JGetNmFld(oStruct, cTipoAJ, cTipoAJ2 )
Local aArea	:= GetArea()
Local aAux		:= oStruct:GetFields()
Local nI			:= 0
Local cPesq	:= J162GetPesq()

If !(cPesq == PADR('', LEN(cPesq)))
	NUZ->( dbSetOrder( 1 ) )
	For nI := 1 to Len(aAux)
		If NUZ->( dbSeek( xFilial( 'NUZ' ) + cTipoAJ + PadR( Alltrim(aAux[nI][1]), 10 ) ) )
			oStruct:SetProperty( Alltrim(aAux[nI][1]) , MVC_VIEW_TITULO, PadR( NUZ->NUZ_DESCPO, LEN(SX3->X3_TITULO)) )
		ElseIf !Empty(Alltrim(cTipoAJ2)) .And. NUZ->( dbSeek( xFilial( 'NUZ' ) + cTipoAJ2 + PadR( Alltrim(aAux[nI][1]), 10 ) ) )
			oStruct:SetProperty( Alltrim(aAux[nI][1]) , MVC_VIEW_TITULO, PadR( NUZ->NUZ_DESCPO, LEN(SX3->X3_TITULO)) )
		EndIf
	Next
EndIf

RestArea( aArea )

Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} JURFILUSR
Pesquisa no cadastro do usuário as filiais que ele podera ter acesso
no sistema 

@author Roberto Vagner Gomes 
@since 16/10/2013
@version MP11.8

@param cCodUsr, character, String contendo o codigo do usuário a ser pesquisado
@param cAliasFil, character, Alias para verificar o compartilhamento entre empresas, unidades de negocio e filiais
@return array, Vetor contendo as filiais para o usuario
@obs
Formato do array de retorno
aRet[1] := "E1U1F1;E1U1F2" //String concatenada
aRet[2] := ";" //Caracter Separador
aRet[3] := {"E1U1F1","E1U1F2"} //Vetor por filial
/*/
//-------------------------------------------------------------------
Function JURFILUSR( cCodUsr, cAliasFil )
Local aArea   	:= GetArea()
Local aSM0Area	:= SM0->(GetArea())
Local aRet    	:= {}
Local aAux    	:= {}
Local aUser		:= {} 
Local cFilTmp 	:= ""
Local cFilRet 	:= ""
Local nPos    	:= 0
Local nFor		:= 0 
Local cGrpEmp	:= SM0->M0_CODIGO
Local cGrpUser	:= ""


Default cAliasFil := "NSZ"

// Pesquisa usuário
PswOrder(1)
If PswSeek(cCodUsr,.T.)
	aUser 		:= PswRet()
	If Len(aUser[1][10] ) > 0 
		cGrpUser 	:= aUser[1][10][1]
	Endif 
Endif 	

SM0->(DbSetOrder(1))

// Pequisa pelo usuário
If Len(aUser[2][6] ) > 0 

	// Verifica as filiais que tem acesso 
	For nFor := 1 To Len(aUser[2][6]) 
	
		cFilTmp := aUser[2][6][nFor]
		
		// Situação em que o usuário tem acesso a todas as filiais
		If Alltrim(cFilTmp) == "@@@@" 
			
			SM0->(DbSeek(cGrpEmp))
			
			While SM0->(!EOF()) .And. SM0->M0_CODIGO  == cGrpEmp 
			
				//Executa o xFilial para o Alias
				cFilTmp := SM0->M0_CODFIL
				cFilTmp := FWxFilial( cAliasFil,cFilTmp)
				
				//Se ja nao teve nenhuma ocorrencia, adiciona no retorno
				If ( nPos := aScan( aAux, cFilTmp ) == 0 )
							 	
					aAdd(aAux,cFilTmp)
					cFilRet += IIf( Empty(cFilRet),"",";") + cFilTmp
			
				Endif 				 	
			
				SM0->(DbSkip())
			
			Enddo
				
		
		Else
			
			If SM0->(DbSeek(aUser[2][6][nFor])) .And. SM0->M0_CODIGO ==  cGrpEmp
	
				//Executa o xFilial para o Alias
				cFilTmp := SM0->M0_CODFIL
				cFilTmp := FWxFilial( cAliasFil,cFilTmp)		
			
				//Se ja nao teve nenhuma ocorrencia, adiciona no retorno
				If ( nPos := aScan( aAux, cFilTmp ) == 0 )
				
					aAdd( aAux, cFilTmp )
				
					cFilRet += IIf( Empty(cFilRet), "", ";" ) + cFilTmp
					
				EndIf
				
			Endif 			
				
		Endif 
	
	Next nFor 
	
Else

	// Pesquisa o Grupo
	PswOrder(1)
	If PswSeek(cGrpUser,.F.)
		aUser := PswRet()	 
	Endif 	
	
	SM0->(DbSetOrder(1))
	
	If Len(aUser[1][11] ) > 0 
	
		// Verifica as filiais que tem acesso 
		For nFor := 1 To Len(aUser[1][11]) 
		
			cFilTmp := aUser[1][11][nFor]
			
			// Situação em que o usuário tem acesso a todas as filiais
			If Alltrim(cFilTmp) == "@@@@" 
				
				SM0->(DbSeek(cGrpEmp))
				
				While SM0->(!EOF()) .And. SM0->M0_CODIGO  == cGrpEmp 
				
					//Executa o xFilial para o Alias
					cFilTmp := SM0->M0_CODFIL
					cFilTmp := FWxFilial( cAliasFil,cFilTmp)
					
					//Se ja nao teve nenhuma ocorrencia, adiciona no retorno
					If ( nPos := aScan( aAux, cFilTmp ) == 0 )
								 	
						aAdd(aAux,cFilTmp)
						cFilRet += IIf( Empty(cFilRet),"",";") + cFilTmp
				
					Endif 				 	
				
					SM0->(DbSkip())
				
				Enddo
					
			
			Else
				
				If SM0->(DbSeek(aUser[1][11][nFor])) .And. SM0->M0_CODIGO ==  cGrpEmp
		
					//Executa o xFilial para o Alias
					cFilTmp := SM0->M0_CODFIL
					cFilTmp := FWxFilial( cAliasFil,cFilTmp)		
				
					//Se ja nao teve nenhuma ocorrencia, adiciona no retorno
					If ( nPos := aScan( aAux, cFilTmp ) == 0 )
					
						aAdd( aAux, cFilTmp )
					
						cFilRet += IIf( Empty(cFilRet), "", ";" ) + cFilTmp
						
					EndIf
					
				Endif 			
					
			Endif 
		
		Next nFor 

	Endif 
	
Endif 	

aAdd( aRet, cFilRet )
aAdd( aRet, ";"     )
aAdd( aRet, aAux    )

RestArea( aArea )
RestArea( aSM0Area )
Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURSM0FIL
Apresenta as Filiais disponiveis conforme acesso do usuário

@author Roberto Vagner Gomes 
@since 21/10/2013
@version MP11.8

@param cAliasFil, character, Alias para verificar o compartilhamento entre empresas, unidades de negocio e filiais
@return array, Vetor contendo as informacoes da Filial
@obs
Formato do array de retorno
aRet[1] := "01SP01" //Filial utilizada 
aRet[2] := "01MG01" //Backup do cFilAnt 
aRet[3] := "001" //Bakup do Recno SM0

/*/
//-------------------------------------------------------------------

Function JURSM0FIL ( cAliasFil, cSM0Cpo, lShowPesq, cCodFil )
Local aRet			:= {}
Local cFilRet		:= ""
Local cBkpFil		:= cFilAnt 
Local nRecSM0		:= SM0->(Recno())
DEFAULT cSM0Cpo 	:= "M0_CODFIL"
DEFAULT lShowPesq	:= .T. 
DEFAULT cCodFil		:= ""

If lShowPesq
	
	//Exibe as Filiais disponivel para o grupo de empresa
	cFilRet := FWPesqSM0(cSM0Cpo,,FWModeAccess(cAliasFil,1),FWModeAccess(cAliasFil,2),FWModeAccess(cAliasFil,3),.T.)

Else

	cFilRet := cCodFil 
	
Endif 
	
//Verifica a Filial Selecionada
If !Empty(cFilRet)

	If cFilAnt <> Subs(cFilRet,1,FWSizeFilial())
	
		cFilAnt := Subs(cFilRet,1,FWSizeFilial())
		
		SM0->(DbSetOrder(1))
		
		If SM0->(DbSeek(cEmpAnt+cFilAnt))
			
				If GetVersao(.F.) == "P10"
				
					oMsgItem3:SetText( Capital(AllTrim(FWGrpName(SM0->M0_CODIGO))) + " / " + Capital(AllTrim(FWFilialName(SM0->M0_CODIGO,SM0->M0_CODFIL,1))) )
					
				Else
				
					// Versão 11 - Sem utilização do MDI
				    If !FlatMode()
				    
                    	AppSetMsgItem("EMPFIL", Capital(AllTrim(FWGrpName(SM0->M0_CODIGO))) + " / " + Capital(AllTrim(FWFilialName(SM0->M0_CODIGO,SM0->M0_CODFIL,1))) )

                	Else                                    

						If !SetMDIChild(0)

							SetMDIBar(SPACE(2)+Capital(AllTrim(FWGrpName(SM0->M0_CODIGO))) + " / " + Capital(AllTrim(FWFilialName(SM0->M0_CODIGO,SM0->M0_CODFIL,1))) + Chr(9) + oApp:oMsgItem2:cMsg + Chr(9) + oApp:oMsgItem1:cMsg)                                              
							oApp:SetStatusBarText(GetMDIBar())
							
						Else
							__cMDIBar := " " + chr(9) + OemToAnsi(GetVersao()) + Chr(9) + cUserName + Chr(9) + Dtoc(dDataBase) + Chr(9) + Capital(AllTrim(FWGrpName(SM0->M0_CODIGO)))+ " / " +Capital(AllTrim(FWFilialName(SM0->M0_CODIGO,SM0->M0_CODFIL,1))) + chr(9)+"#fw_rodape_logo_siga"
							SetMDIBar(__cMDIBar) 
							oApp:SetStatusBarText(__cMDIBar)
						EndIf	

					Endif 		

					
				Endif
			
		Endif 			
				 
	Endif
	 
Endif 



aAdd( aRet, cFilRet )
aAdd( aRet, cBkpFil )
aAdd( aRet, nRecSM0 )

Return aRet 


//-------------------------------------------------------------------
/*/{Protheus.doc} JURESTFIL
Retorna a filial original após a utilização da JURSM0FIL

@author Roberto Vagner Gomes 
@since 23/10/2013
@version MP11.8

@param aParFil, array, Alias gerado pela JURSM0FIL
@return lRetorno , Boolean, Realizou a restauracao da rotina   
@obs
Formato do array como parametro de entrada
aRet[1] := "01SP01" //Filial utilizada 
aRet[2] := "01MG01" //Backup do cFilAnt 
aRet[3] := 001 //Bakup do Recno SM0

/*/
//-------------------------------------------------------------------

Function JURRESTFIL ( aParFil )
Local lRetorno := .F. 


If Len(aParFil) == PARFILTAM 

	If !Empty(aParFil[PARFILBKP])
	
		// Verifica a necessidade de alteração da filial
		If cFilAnt <> Subs(aParFil[PARFILBKP],1,FWSizeFilial())	
	
			// Atualiza o campo de Filial 
			cFilAnt := Subs(aParFil[PARFILBKP],1,FWSizeFilial())
			
			//Restaura o SM0 correto  
			SM0->(DbGoTo(aParFil[PARFILREC]))
			
			SM0->(DbSetOrder(1))
		
			If SM0->(DbSeek(cEmpAnt+cFilAnt))			
			
				If GetVersao(.F.) == "P10"
				
					oMsgItem3:SetText( Capital(AllTrim(FWGrpName(SM0->M0_CODIGO))) + " / " + Capital(AllTrim(FWFilialName(SM0->M0_CODIGO,SM0->M0_CODFIL,1))) )
					
				Else
				
					// Versão 11 - Sem utilização do MDI
				    If !FlatMode()
				    
                    	AppSetMsgItem("EMPFIL", Capital(AllTrim(FWGrpName(SM0->M0_CODIGO))) + " / " + Capital(AllTrim(FWFilialName(SM0->M0_CODIGO,SM0->M0_CODFIL,1))) )

                	Else                                    

						If !SetMDIChild(0)

							SetMDIBar(SPACE(2)+Capital(AllTrim(FWGrpName(SM0->M0_CODIGO))) + " / " + Capital(AllTrim(FWFilialName(SM0->M0_CODIGO,SM0->M0_CODFIL,1))) + Chr(9) + oApp:oMsgItem2:cMsg + Chr(9) + oApp:oMsgItem1:cMsg)                                              
							oApp:SetStatusBarText(GetMDIBar())
							
						Else
							__cMDIBar := " " + chr(9) + OemToAnsi(GetVersao()) + Chr(9) + cUserName + Chr(9) + Dtoc(dDataBase) + Chr(9) + Capital(AllTrim(FWGrpName(SM0->M0_CODIGO)))+ " / " +Capital(AllTrim(FWFilialName(SM0->M0_CODIGO,SM0->M0_CODFIL,1))) + chr(9)+"#fw_rodape_logo_siga"
							SetMDIBar(__cMDIBar) 
							oApp:SetStatusBarText(__cMDIBar)
						EndIf	

					Endif 		
					
				Endif
				
			Endif 
			MsgRun("Aguarde.....",,{|| })	
			lRetorno := .T. 
		
		Endif 
			
	Endif 

Endif 


Return lRetorno   



//-------------------------------------------------------------------
/*/{Protheus.doc} JURVLDEDIT
Retorna se o usuário poderá editar ou visualizar registros de outras filiais

@author Roberto Vagner Gomes 
@since 23/10/2013
@version MP11.8

@param nOpc, numeric, Opcao Selecionado
@param cFilEdit, character, Filial em que se deseja realizar alteracao
@return lRetorno , Boolean, Permite ou não realizar a alteração   

/*/
//-------------------------------------------------------------------

Function JURVLDEDIT ( nOpc, cFilEdit, aEnvBkp )
Local lRetorno := .F. 
Local lVisual	:= VerSenha(114)
Local lEdita	:= VerSenha(115)
Local cOpc		:= Alltrim(Str(nOpc )) 

// Sendo a mesma filial permite a visualizacao e edicao 

If aEnvBkp[2] == cFilEdit 
	
	lRetorno := .T.
	 
Else
	
	//Caso de Pesquisa e Visualizacao
	If cOpc $ "12" .And. ( lVisual .OR. lEdita ) 
		
		lRetorno := .T. 
		
	Else
		
		lRetorno := lEdita 
	
	Endif 		

Endif
	 	
Return lRetorno 

//-------------------------------------------------------------------
/*/{Protheus.doc} JVldClRst
Função para validar cliente e loja caso haja restrição de usuario

@Return lRet	   .T. ou .F.

@author Rafael Rezende Costa
@since 23/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JVldClRst(cCliente, cLoja)
Local lRet		:= .T.
Local aRstri	:= {}
Local cUser	:= ''

Default cCliente := ''
Default cLoja := ''

If !EMPTY(cCliente) .AND. !EMPTY(cLoja)
	aRstri:= JA162RstUs()
	
	If LEN (aRstri) > 0
		If aScan( aRstri, {|x| x[2]== cCliente .AND. x[3]== cLoja } ) < 1
			lRet := .F.	
			cUser	:= __CUSERID		
			JurMsgErro(STR0070 +CRLF+CRLF+ STR0071 + UsrRetName(cUser) + STR0072 +CRLF+CRLF+STR0073)
		EndIf		
	EndIf 
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurExTabH
Indica se existem as tabelas de histórico e o campo na tabela de 
valores atualizaveis para liberar a geração de histórico

@return lRet Retorna .T. ou .F. 

@author Jorge Luis Branco Martins Junior

@since 25/09/14

@version 1.0
/*/
//-------------------------------------------------------------------
Function JurExTabH()
Local aArea := GetArea()
Local aAreaSX2 := SX2->( GetArea() )
Local lRet := .T.
Local nI := 0
Local aTabelas := {'NW8','NYZ','NZ0','NZ1'}

	For nI := 1 to Len(aTabelas)
	  SX2->( dbSetOrder( 1 ) ) //X2_CHAVE
	  If !SX2->( dbSeek( aTabelas[nI] ) )
	    lRet := .F.
	    Exit
	  EndIf
	Next nIs

RestArea( aAreaSX2 )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurGetOriNV3(cChave, cFilNV3)
Retorna o campo de filial de destino
OBs: Foi utilizado query pois a fuñção JurGetDados retorna branco para campo de filial
@return lRet Retorna .T. ou .F. 
@author Jorge Luis Branco Martins Junior
@since 25/09/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurGetOriNV3(cCajuri, cCodlan, cFilNV3)
Local xRet     := ""
Local cQuery   := ""
Local cAlias   := GetNextAlias()

	cQuery += " SELECT NV3_FILORI"
	cQuery += "   FROM " + RetSqlName( "NV3" )
	cQuery += "  WHERE NV3_FILIAL = '" + cFilNV3 + "' "
	cQuery += "    AND NV3_CAJURI = '" + cCajuri + "' "
	cQuery += "    AND NV3_CODLAN = '" + cCodLan + "' "
	cQuery += "    AND D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	(cAlias)->( dbSelectArea( cAlias ) )
	(cAlias)->( dbGoTop() )
	
	If !(cAlias)->(EOF())	
		xRet := (cAlias)->NV3_FILORI
	Endif	 

Return xRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JACANCHANE
Validação de Operações
@param 	oModel  	Model a ser verificado
@Return lTudoOk	Valor lógico de retorno
@sample {|oModel| JURA098CAN(oModel)}
@author Clóvis Eduardo Teixeira
@since 29/12/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCANCHANGE( oModel , cTabela )
Local nOpc     := oModel:GetOperation()
Local aArea    := GetArea()
Local lRet     := .T.
Local cCajuri  := ''
Local cCod     := ''
LOcal cFilDest := ''
Local aDados   := {}
Local cTmp     := ""
Local cFilSE2  := ''
Local cFilNV3  := ''
Local aNV3     := {}
Local aDados2  := {}
Local lPedido  := .F.
Local cTipo    := ''
Local lIntVal  := IIF(SuperGetMV('MV_JINTVAL',, '2') == '1',.T.,.F.)
Local lCompNV3 := Empty( xFilial("NV3") )		//Define se tabela eh compartilhada
Local lCompSE2 := Empty( xFilial("SE2") )		//Define se tabela eh compartilhada
Local oMdlNT3  := ''

	If cTabela == 'NT2'
	
		cCajuri  := NT2->NT2_CAJURI
		cCod     := NT2->NT2_COD
		cFilDest := NT2->NT2_FILDES	   
		cFilNV3  := IIF(!Empty(cFilDest) .And. !lCompNV3, cFilDest, xFilial('NV3'))

		If (nOpc == 4 .Or. nOpc == 5) .And. AllTrim(JurGetDados("NV3",2,cFilNV3+cCajuri+cCod+"91", "NV3_LA")) == "S"
			lRet := .F.
			JurMsgErro(STR0090)//"Não é possivel 'Alterar / Excluir' este registro pois seus valores já foram contabilizados"
			RestArea ( aArea )
			Return lRet
		ElseIf lIntVal .and. nOpc == 4
			lRet := .F.
			JurMsgErro(STR0091)//"Não é possivel alterar este registro pois a integração do SIGAJURI com o módulo SIGAFIN está habilitada"
			RestArea ( aArea )
			Return lRet
		EndIf
	
		If nOpc == 4
		
			aDados 	:= JurQryAlc(cTabela, cCajuri, cCod, IIF(cTabela == 'NT2','2','3'),.T., cFilDest)
			cFilSE2	:= IIF(!Empty(cFilDest) .And. !lCompSE2, cFilDest, xFilial('SE2'))
			cTmp	:= GetNextAlias()

			// Obtem os titulos do contas a pagar do tabelado
			cQuery := "SELECT R_E_C_N_O_ SE2RECNO "
			cQuery += "  FROM " + RetSqlName( "SE2" ) + " SE2 "
			cQuery += "  WHERE SE2.E2_FILIAL	= '" + cFilSE2 + "' "
			cQuery += "	AND SE2.E2_PREFIXO	= '" + aDados[5] + "' "
			cQuery += "	AND SE2.E2_NUM IN ('" + aDados[4] + "') "
			cQuery += "	AND SE2.E2_TIPO IN ('" + aDados[7] + "') "
			cQuery += "	AND SE2.E2_FORNECE	= '" + aDados[8] + "' "
			cQuery += "	AND SE2.E2_LOJA		= '" + aDados[9] + "' "
			cQuery += "	AND SE2.D_E_L_E_T_	= ' ' "
			cQuery += "	ORDER BY " +  SQLOrder( SE2->( IndexKey( 1 ) ) )
		
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
			
			If !( cTmp )->( EOF() )
			 lRet := .F.
			 JurMsgErro(STR0076) //"Nao é possível Alterar este registro pois existe título gerado via integração contábil."
			 ( cTmp )->( DbCloseArea() )
			 RestArea ( aArea )
			 Return lRet
			Endif
			( cTmp )->( DbCloseArea() )
			
			aAdd( aNV3, 'NV3_COD'  )
			aAdd( aNV3, 'NV3_PEDIDO'  )
			aDados2 := JurGetDados("NV3",2,cFilNV3+cCajuri+cCod+"2", aNV3)
			
			If JurGetDados("NT2",5,xFilial("NT2")+cCod+cCajuri, 'NT2_MOVFIN') == '1'
				If ValType(aDados2) == "A"
					If !Empty(aDados2[1])
						cTipo := 'GA'
						cNum := 'NV3'+aDados2[1]
					EndIf
				EndIf
			EndIf		
			
			if !Empty(cTipo) .And. !Empty(cNum)
			 
				cQuery := "SELECT R_E_C_N_O_ SCRRECNO"
				cQuery += "  FROM " + RetSqlName( "SCR" ) + " SCR "
				cQuery += "  WHERE SCR.CR_FILIAL  = '" + cFilSE2 + "' "
				cQuery += "   AND SCR.CR_NUM  = '" + cNum  + "' "
				cQuery += "   AND SCR.CR_TIPO = '" + cTipo + "' "
				cQuery += "   AND SCR.D_E_L_E_T_ = ' ' "
				cQuery += "   ORDER BY " +  SQLOrder( SCR->( IndexKey( 1 ) ) )
		
				dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
		
				If !( cTmp )->( EOF() )
				 lRet := .F.
				 JurMsgErro(STR0077) //"Nao e possivel 'Alterar / Excluir' este registro pois existe pedido de compra gerado via integracao contabil."		
				Endif
				( cTmp )->( DbCloseArea() )
			Endif	
		Endif
		
		RestArea ( aArea)
	Endif	
		
Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} LstTipoL
Lista de opções do combo do campo NV3_TIPOL 

@param cRet  Tipo

@Return Lista de opções como array ou caractere

@author Jorge Luis Branco Martins Junior
@since 20/03/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function LstTipoL(cRet)
Local nCont     := 0
Local aLstTipoL := {}
Local cLstTipoL := ""

Default cRet    := "C"

aAdd(aLstTipoL,STR0079) //"1=Provisão"
aAdd(aLstTipoL,STR0080) //"2=Garantia"
aAdd(aLstTipoL,STR0081) //"3=Despesa"
aAdd(aLstTipoL,STR0082) //"4=Provisão Positiva"
aAdd(aLstTipoL,STR0083) //"5=Garantia Positiva"
aAdd(aLstTipoL,STR0084) //"6=Provisão Negativa"
aAdd(aLstTipoL,STR0085) //"7=Garantia Negativa"
aAdd(aLstTipoL,STR0086) //"8=Envolvido"
aAdd(aLstTipoL,STR0087) //"9=Levantamento"
aAdd(aLstTipoL,STR0088) //"A=Levantamento Estorno"
aAdd(aLstTipoL,STR0089) //"B=Tarifas Bancárias"

For nCont := 1 To Len(aLstTipoL)
	cLstTipoL += aLstTipoL[nCont]+";"
Next

cLstTipoL := Substr(cLstTipoL,1,Len(cLstTipoL)-1)

Return Iif(Upper(cRet)=="C",cLstTipoL,aLstTipoL)

//-------------------------------------------------------------------
/*/{Protheus.doc} J95NuzCpo
Campos a serem exibidos na tela

@param 	 cTabela  	Tabela a ser verificada
@Return aArray	 	  Array de campos

@author André Spirigoni Pinto
@since 24/06/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function J95NuzCpo(cTipoAs,cTabela, lReport)
Local aRet := {}
Local cSQL		:= ''
Local aArea	:= GetArea()
Local cAlias	:= GetNextAlias()

Default cTabela := ""
Default lReport   := .F.

cSQL  := "SELECT NUZ.NUZ_CAMPO "+Iif(lReport,', NUZ.NUZ_DESCPO', "")+ " FROM "+ RetSqlname('NUZ') +" NUZ "+CRLF 
cSQL  += " WHERE NUZ.D_E_L_E_T_ = ' ' " +CRLF
cSQL  += " AND NUZ.NUZ_CTAJUR = '"+cTipoAs+"' " +CRLF
cSQL  += " AND NUZ.NUZ_FILIAL = '" + xFilial('NUZ') + "'"

If !Empty(cTabela)
	cSQL  += " AND NUZ.NUZ_CAMPO LIKE '" + (cTabela + '_') + "%' "	
Endif

cSQL  += " AND NUZ.NUZ_FILIAL = '" + xFilial('NUZ') + "'"
cSQL  += " UNION "
cSQL  += "SELECT NUZ.NUZ_CAMPO "+Iif(lReport,', NUZ.NUZ_DESCPO', "")+ " FROM "+ RetSqlname('NUZ') +" NUZ "+CRLF
cSQL  += " JOIN "+RetSqlname('NYB')+" NYB "+CRLF
cSQL  +=   " ON (NUZ.NUZ_CTAJUR = NYB.NYB_CORIG AND NYB.NYB_COD = '"+cTipoAs+"')"+CRLF
cSQL  +=  " WHERE NUZ.D_E_L_E_T_ = ' ' " +CRLF
cSQL  +=    " AND NUZ.NUZ_FILIAL = '" + xFilial('NUZ') + "'"
cSQL  +=    " AND NYB.NYB_FILIAL = '" + xFilial('NYB') + "'"

If !Empty(cTabela)
	cSQL  += " AND NUZ.NUZ_CAMPO LIKE '" + (cTabela + '_') + "%' "	
Endif

cSQL  += " AND NOT EXISTS (SELECT 1 FROM "+RetSqlName("NYD")+" NYD WHERE NYD_CTPASJ ='"+ cTipoAs + "' AND NYD_CAMPO = NUZ.NUZ_CAMPO AND NYD.D_E_L_E_T_ = ' ' )"
								
cSQL := ChangeQuery(cSQL)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)

While !(cAlias)->( EOF() )
	
	If lReport	
		aAdd(aRet,{(cAlias)->NUZ_CAMPO, (cAlias)->NUZ_DESCPO} )
	Else	
		aAdd(aRet,(cAlias)->NUZ_CAMPO)
	EndIf
	
	(cAlias)->( dbSkip() )	
End

(cAlias)->( dbcloseArea() )

RestArea(aArea)

Return aRet

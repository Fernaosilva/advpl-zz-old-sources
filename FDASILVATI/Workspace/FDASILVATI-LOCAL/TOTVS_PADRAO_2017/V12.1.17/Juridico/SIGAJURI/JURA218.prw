#INCLUDE "JURA218.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
 
//-------------------------------------------------------------------
/*/{Protheus.doc} JURA218
Cadastro de grupos de usuários

@author Wellington Coelho
@since 11/05/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA218()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0006 )//"Cadastro de grupos de usuários
oBrowse:SetAlias( "NZX" )
JurSetBSize( oBrowse )

oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@author Wellington Coelho
@since 11/05/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA218", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA218", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA218", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA218", 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0026, "JA218GLOTE"	   , 0, 3, 0, NIL } ) // "Grupos em Lote"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Cadastro de grupos de usuários

@author Wellington Coelho
@since 11/05/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA218" )
Local oStructNZX := FWFormStruct( 2, "NZX" )
Local oStructNZY := FWFormStruct( 2, "NZY" )

oStructNZY:RemoveField( "NZY_CGRUP" )

JurSetAgrp( 'NZX',, oStructNZX )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:SetDescription( STR0006 )//"Cadastro de grupos de usuários"

oView:AddField( "JURA218_VIEW", oStructNZX , "NZXMASTER" )
oView:AddGrid( "JURA218_DETAIL", oStructNZY , "NZYDETAIL" )

oView:CreateHorizontalBox( "FORMGRUPOS", 30 )
oView:CreateHorizontalBox( "FORMUSUARIOS", 70 )

oView:SetOwnerView( "NZXMASTER", "FORMGRUPOS" )
oView:SetOwnerView( "NZYDETAIL", "FORMUSUARIOS" )

oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Cadastro de grupos de usuários

@author Wellington Coelho
@since 11/05/16
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNZX := FWFormStruct( 1, "NZX" )
Local oStructNZY := FWFormStruct( 1, "NZY" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oStructNZY:RemoveField( "NZY_CGRUP" )

oModel:= MPFormModel():New( "JURA218", /*Pre-Validacao*/, /*{|oX| JURA218TOK(oX)}*/, {|oModel| J218Commit(oModel)}, /*Cancel*/)	
oModel:SetDescription( STR0007 )//"Modelo de Dados cadastro de grupos de usuários"

oModel:AddFields( "NZXMASTER", NIL /*cOwner*/, oStructNZX, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:GetModel( "NZXMASTER" ):SetDescription( STR0007 )//"Modelo de Dados cadastro de grupos de usuários"

oModel:AddGrid( "NZYDETAIL", "NZXMASTER" /*cOwner*/, oStructNZY, /*bLinePre*/, {|oX,y| J218LineOk(oX,y)},/*bPre*/, /*bPost*/ )
oModel:GetModel( "NZYDETAIL" ):SetDescription( STR0008 )//"Participantes"

oModel:GetModel( "NZYDETAIL" ):SetUniqueLine( { "NZY_CUSER" } )

oModel:SetRelation( "NZYDETAIL", { { "NZY_FILIAL", "XFILIAL('NZX')" }, { "NZY_CGRUP", "NZX_COD" } }, NZY->( IndexKey( 1 ) ) )

oModel:SetOptional( "NZYDETAIL" , .F. )

JurSetRules( oModel, 'NZXMASTER',, 'NZX' )
JurSetRules( oModel, 'NZYDETAIL',, 'NZY' )

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} J218LineOk()
Valida se o usuário já está vinculado com a pesquisa, por algum grupo ou diretamente

@author Wellington Coelho
@since 19/05/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function J218LineOk(oModel, nLine)
Local aArea := GetArea()
Local cPesq := GetNextAlias()
Local aRet := {}
Local cQuery := ""
Local cGrupo := FWFLDGET('NZX_COD')
Local nCt := 0
Local nI  := 0
Local lRet := .T.
Local cNomePesq := ""

If oModel:IsFieldUpdated('NZY_CUSER')

	//Monta query que valida se o usuário já está vinculado com alguma pesquisa, por algum grupo ou diretamente
	cQuery := SqlVldUser( oModel:GetValue('NZY_CUSER'), cGrupo )

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cQuery ) , cPesq, .T., .F.)

	While (cPesq)->(!Eof())
		lRet := .F.
		cNomePesq := (cPesq)->NVK_CPESQ + "-" + ALLTRIM(JurGetDados('NVG', 1, xFilial('NVK') + (cPesq)->NVK_CPESQ, 'NVG_DESC'))
		JurMsgErro( STR0009 + cNomePesq)//"O usuário não pode ser adicionado ao grupo. Pois o mesmo já tem vinculo com a pesquisa "
		EXIT
	EndDo

	(cPesq)->( dbCloseArea() )
	
EndIf

RestArea( aArea )

If lRet
	lRet := J218VldUsr(oModel:GetValue('NZY_CUSER'))//Valida se o usuário tem tipo de acesso diferente do grupo.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J218VldTpA()
Valida campo NZX_TIPOA

@Return lRet

@author Wellington Coelho
@since 24/05/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function J218VldTpA()
Local lRet      := .F.
Local oModel    := FWModelActive()
Local oModelNZX := oModel:GetModel("NZXMASTER")

If oModel <> Nil
	If !Empty(oModelNZX:GetValue("NZX_TIPOA"))
		If oModelNZX:GetValue("NZX_TIPOA") $ "123"
			DbSelectArea("NVK")
			NVK->(DBSetOrder(5))
			NVK->(dbGoTop())
			If NVK->( dbSeek( XFILIAL('NVK') + oModelNZX:GetValue("NZX_COD")) )
				JurMsgErro(STR0010)//"O tipo de acesso não pode ser alterado. Pois o grupo já tem vinculo com pesquisa(s)"
				lRet := .F.
			Else
				lRet := .T.
			EndIf
		EndIf
	Else
		lRet := .T.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J218VldUsr(oModel)
Validação para não permitir que o usuário seja cadastrado com tipos de acesso diferentes
sendo em grupos ou pesquisas.

@author Wellington Coelho
@since 19/05/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function J218VldUsr(cUsuario, cGrupo, lMensagem)

Local lRet       := .T.
Local aAreaGru   := GetArea()
Local cAliasGrup := GetNextAlias()
Local cQuery     := ""
Local oModel     := FWModelActive()
Local cTipoA     := ""

Default lMensagem := .T.

cQuery := " SELECT A.NVK_TIPOA "
cQuery += "  FROM " + RetSqlName("NVK") + " A "
cQuery += "   JOIN " + RetSqlName("NZY") + " B "
cQuery += "   ON NZY_CGRUP = A.NVK_CGRUP "
If Empty(cUsuario)
	cQuery += "   AND NZY_CGRUP = '" + cGrupo + "' "
Else
	cQuery += "   AND NZY_CUSER = '" + cUsuario + "' "
EndIf	
cQuery += "   AND A.D_E_L_E_T_ = ' ' "
cQuery += "   AND B.D_E_L_E_T_ = ' ' "
cQuery += "   AND A.NVK_FILIAL = '" + xFilial("NVK") + "' "
cQuery += "   AND B.NZY_FILIAL = '" + xFilial("NZY") + "' "

cQuery += " UNION "

cQuery += " SELECT NVK.NVK_TIPOA "
cQuery += "  FROM " + RetSqlName("NVK") + " NVK "
cQuery += "   WHERE "
If Empty(cUsuario)
	cQuery += " NVK.NVK_CGRUP = '" + cGrupo + "' "
Else
	cQuery += " NVK.NVK_CUSER = '" + cUsuario + "' "
EndIf	
cQuery += "   AND NVK.D_E_L_E_T_ = ' ' "
cQuery += "   AND NVK.NVK_FILIAL = '" + xFilial("NVK") + "' "

//Se for alteração de pesquisa tira o proprio registro que esta sendo alterado
If oModel:GetId() == "JURA163" .And. oModel:GetOperation() == 4
	cQuery += "   AND NVK.R_E_C_N_O_ <> '" + cValToChar( NVK->(Recno()) ) + "'"
EndIf

cQuery += " UNION "

cQuery += " SELECT NZX.NZX_TIPOA "
cQuery += "  FROM " + RetSqlName("NZX")+ " NZX "
cQuery += "   JOIN " + RetSqlName("NZY") + " NZY "
cQuery += "   ON NZY.NZY_CGRUP = NZX.NZX_COD "
If Empty(cUsuario)
	cQuery += "   AND NZY.NZY_CGRUP = '" + cGrupo + "' "
Else
	cQuery += "   AND NZY.NZY_CUSER = '" + cUsuario + "' "
EndIf	
cQuery += "   AND NZY.D_E_L_E_T_ = ' ' "
cQuery += "   AND NZX.D_E_L_E_T_ = ' ' "
cQuery += "   AND NZX.NZX_FILIAL = '" + xFilial("NZX") + "' " 
cQuery += "   AND NZY.NZY_FILIAL = '" + xFilial("NZY") + "' "  

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cQuery ) , cAliasGrup, .T., .F.)

If oModel:GetId() == 'JURA218'
	cTipoA := FWFLDGET('NZX_TIPOA')
EndIf

If (cAliasGrup)->(!Eof())
	If !Empty(cTipoA)
		If (cAliasGrup)->NVK_TIPOA <> cTipoA//FWFLDGET('NZX_TIPOA')
			If lMensagem
				JurMsgErro(I18N(STR0011,{Alltrim(FWFLDGET('NZY_DUSER')),JTrataCbox( "NVK_TIPOA", (cAliasGrup)->NVK_TIPOA )}))
			EndIf	
			//'O usuário: "#1" está configurado com o tipo de acesso: "#2" em outro grupo ou pesquisa'
			lRet := .F.
		EndIf
	Else
		If (cAliasGrup)->NVK_TIPOA <> FWFLDGET('NVK_TIPOA')
			If lMensagem
				JurMsgErro(I18N(STR0011,{Alltrim(FWFLDGET('NVK_DUSER')),JTrataCbox( "NVK_TIPOA", (cAliasGrup)->NVK_TIPOA )}))
			EndIf	
			//'O usuário: "#1" está configurado com o tipo de acesso: "#2" em outro grupo ou pesquisa'
			lRet := .F.
		EndIf
	EndIf
EndIf

(cAliasGrup)->( dbCloseArea() ) 
RestArea(aAreaGru)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA218GLOTE()
Alteração de grupos em lote


@author Jorge Luis Branco Martins Junior
@since 10/06/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA218GLOTE()
Local lRet      := .T.
Local aListBox1 := {}
Local aListBox2 := {}
Local aCodPesq  := {}
Local oGrupList := Nil
Local oDlg      := Nil
Local aP1
Local aP2
Local aP3
Local aP4
Local nI    
Local oModel := FWLoadModel("JURA218")

// Essa atribuição foi feita nesse momento devido ao consumo de memória, pois dessa forma é chamada uma única vez.
// Com isso estamos assumindo que no momento da execução dessa rotina não estará sendo incluído um novo usuário.
Local aUsers := AllUsers() // Retorna todos os usuários cadastrados no sistema

If 1 > 0

	DEFINE MSDIALOG oDlg TITLE STR0012 FROM C(0),C(0) TO C(370),C(620) PIXEL //"Alterações em lote - Tipos de Assuntos Jurídicos X Campos"
	
	// Cria Componentes Padroes do Sistema 
	@ C(006),C(010) Say    STR0013   Size C(115),C(007) COLOR CLR_BLACK PIXEL OF oDlg //"Grupos"	
	@ C(030),C(010) Say    STR0014   Size C(115),C(007) COLOR CLR_BLACK PIXEL OF oDlg //"Usuários disponiveis"
	@ C(030),C(157) Say    STR0015   Size C(106),C(008) COLOR CLR_BLACK PIXEL OF oDlg //"Usuários configurados"
	@ C(037),C(114) Button STR0016   Size C(040),C(010) PIXEL OF oDlg Action oGrupList:AllToSel () //"Add. Todos >>"  
	@ C(052),C(114) Button STR0017   Size C(040),C(010) PIXEL OF oDlg Action oGrupList:OneToSel () //"Adicionar >>"
	@ C(067),C(114) Button STR0018   Size C(040),C(010) PIXEL OF oDlg Action oGrupList:OneToDisp () //"<< Remove" 
	@ C(169),C(220) Button STR0019   Size C(039),C(010) PIXEL OF oDlg Action JA218Grava(oModel, oGrupList) //"Salvar"
	@ C(169),C(266) Button STR0020   Size C(039),C(010) PIXEL OF oDlg Action JA218Sair(@oDlg ,oModel) //"Sair"
	
	oGrupList := JurLstBoxD():New()
	//Habilita pesquisa por nome dos usuários disponíveis
	oGrupList:SetEnabSch(.T.)
	//Indica a posição do array de usuários em que deseja fazer a pesquisa.
	// 1 = Código do usuário
	// 2 = Nome do usuário
	oGrupList:SetNSearch(2)

	oGrupList:befAdd := {|oObj1,oObj2,aOrigem,aDestino, lRem| JA218VldUser(oObj1,oObj2,aOrigem,aDestino,lRem,oModel)}

	oGrupList:SetPosCmbTabela( {015,010,133,007} )
	oGrupList:SetCmbTabela(JA218Grupos())	 // Grupos
	oGrupList:SetSelectTab( { |x|JA218Lista(x,@oModel, aUsers) } )  // Usuários Disponiveis
	oGrupList:SetRefresh( { |x|JA218UsCfg(x,@oModel) } ) // Usuários Configurados

	oGrupList:SetRemove( { |x|JA218Remove(x,@oModel) } ) // Usuários removidos dos configurados que voltarão para os disponíveis

	//Habilita as opções de configuração
	oGrupList:SetEnabConfig(.F.)
	
	//Coordenadas do get e button da pesquisa
	oGrupList:SetPosGetSearch( {195,010,133,007} )
	oGrupList:SetPosBtnSearch( {193,150,045,012} )
	
	//Coordenadas do get e button de renomeio
	//oGrupList:SetPosGetRename( {195,200,133,007} )
	//oGrupList:SetPosBtnRename( {193,340,050,012} )

	//Array de usuários disponíveis e coordenadas
	oGrupList:SetCmpDisp(aListBox1)
	oGrupList:SetPosCmpDisp( {047,010,133,140} )    
	
	//Array de usuários selecionados e coordenadas
	oGrupList:SetCmpSel(aListBox2)
	oGrupList:SetPosCmpSel( {047,200,133,140} )
	oGrupList:SetDlgWin( oDlg )
	oGrupList:Activate()
	
	ACTIVATE MSDIALOG oDlg CENTERED
		
EndIf

Return lRet

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA218Grupos
Gera o array de grupos
Uso Geral. 

@return aRet    Array de grupos

@author Jorge Luis Branco Martins Junior
@since 07/06/16
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function JA218Grupos()
Local aRet      := {}
Local aArea     := GetArea() 
Local cAliasQry := GetNextAlias()
Local cTitulo

BeginSql Alias cAliasQry
		SELECT NZX_COD,NZX_DESC
		FROM %table:NZX% NZX
		WHERE NZX.NZX_FILIAL = %xFilial:NZX%
		AND NZX.%notDel%
EndSql

aAdd(aRet,{'','','',''})

dbSelectArea(cAliasQry)
(cAliasQry)->(DbgoTop())
	
	While !(cAliasQry)->( EOF())

		aAdd(aRet,{ (cAliasQry)->NZX_COD+"=",AllTrim((cAliasQry)->NZX_DESC), "NZX" ,"NZX" })
		(cAliasQry)->( dbSkip() )

	EndDo

(cAliasQry)->(dbCloseArea())
RestArea(aArea)

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA218Lista( oGrupList, oModel, aUsers )
Atualiza o array de usuários disponíveis para alteração em lote
Uso Geral. 

@param oGrupList    Objeto da lista
@return aLista	    Lista de usuários

@author Jorge Luis Branco Martins Junior
@since 07/06/16
@version 1.0
/*/
//-------------------------------------------------------------------  
Static Function JA218Lista( oGrupList, oModel, aUsers )
Local aLista   := {}
Local aConfig  := {}
Local cGrupo   := oGrupList:GetTabela()
Local aArea    := GetArea()
Local nI, nJ, nCt, nPos

aSize(oGrupList:aCmpSel,0)

oGrupList:RefreshUsers()

aConfig  := oGrupList:GetCmpSel()

For nI := 1 to Len(aUsers)
	//Filtra os usuarios que podem aparecer nos grupos em lote como disponiveis
	If FiltraUser(aUsers[nI][1][1], cGrupo)
		aAdd(aLista, {aUsers[nI][1][1]+"-", aUsers[nI][1][2], 0})
	EndIf	
Next nI

If !Empty( aConfig )
	For nJ := 1 To Len (aConfig)			
		nPos := aScan( aLista, { |x| x[1] == aConfig[nJ][1] .And. x[2] == aConfig[nJ][2] } )
		If nPos <> 0
			aDel(aLista, nPos)
			aSize(aLista, LEN(aLista)-1)
		EndIf
	Next
EndIf

RestArea(aArea)

Return aLista

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA218UsCfg( oGrupList, oModel )
Gera o array de usuários de uma configuração já existente.

Uso Geral. 

@param  oGrupList   Objeto de lista
@return aUsers      Array de Campos

@author Jorge Luis Branco Martins Junior
@since 07/06/16
@version 1.0
/*/
//------------------------------------------------------------------- 
Function JA218UsCfg( oGrupList, oModel )
Local aArea    := GetArea()
Local aUsers   := {}
Local nQtdLine := 0
Local oModelNZY
Local nI := 0

Default cOrig := ""

If !Empty( oGrupList:GetTabela() ) 

	If oModel:lModify
		If ApMsgYesNo(STR0021)//"Deseja salvar alterações atuais?"
			JA218Grava(oModel, oGrupList)
		EndIf
	EndIf

	oModel:DeActivate()

	DbSelectArea("NZX")
	NZX->(DBSetOrder(1))
	NZX->( dbSeek( XFILIAL("NZX") + oGrupList:GetTabela() ) )
	oModel:SetOperation( 4 )
	
	oModel:Activate()

	oModelNZY := oModel:GetModel('NZYDETAIL')
	nQtdLine  := oModelNZY:GetQtdLine()

	//Atualiza lista de usuários configurados
	For nI := 1 To nQtdLine
	
		If !oModelNZY:IsDeleted(nI)
			aAdd(aUsers,{oModelNZY:GetValue("NZY_CUSER", nI)+"-",JurUsrName(oModelNZY:GetValue("NZY_CUSER", nI)),nI})
		EndIf

	Next nI

EndIf

RestArea(aArea)

Return aUsers
//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA218Remove( oGrupList, oModel )
Gera o array de usuários a remover do grupo e inserir na lista de
usuários disponíveis
Uso Geral. 

@param  oGrupList   Objeto de lista
@return aRemover    Array de tabelas

@author Jorge Luis Branco Martins Junior
@since 07/06/16
@version 1.0
/*/
//------------------------------------------------------------------- 
Function JA218Remove( oGrupList, oModel )
Local aArea      := GetArea()
Local aRemover   := {}
Local aCampos    := oGrupList:GetCmpSel()
Local nPos       := oGrupList:oCmpSel:nAt
Local nI
Local nCampo     := nPos
Local aRemove    := {}

If !Empty( aCampos )
	
	For nI:=1 to Len(aCampos)
		
		If nPos == 0
			nCampo := nI
		EndIf

		aAdd(aRemove,aCampos[nCampo])
		aAdd(aRemover,aCampos[nCampo])
				
		If nPos != 0
			nI := Len(aCampos) + 1
		Endif
	
	Next
	
EndIf

oGrupList:SetaRemove(aRemove)

oModelNZY := oModel:GetModel('NZYDETAIL')
nQtdLine  := oModelNZY:GetQtdLine()

	//Atualiza lista de usuários configurados
	For nI := 1 To Len(aRemove)
		nLinha := aRemove[nI][3]
		If nQtdLine >= nLinha
			oModelNZY:GoLine(nLinha)
			If !oModelNZY:IsDeleted(nLinha)
				oModelNZY:DeleteLine()
			EndIf
		EndIf

	Next nI

RestArea(aArea)

Return aRemover

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA218AddOne(oGrupList,oObj2,aOrigem,aDestino,lRem,oModel)
Gera o array de campos a remover da exportação e inserir na lista de
campos disponíveis
Uso Geral. 

@param  oGrupList   Objeto de lista
@return aRemover    Array de tabelas

@author Jorge Luis Branco Martins Junior
@since 08/06/16
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function JA218VldUser(oGrupList,oObj2,aOrigem,aDestino,lRem,oModel)
Local aArea     := GetArea()
Local lRet      := .T.
Local cUser     := ""
Local cNameUser := ""
Local cDados    := ""
Local oModelNZY

Default cOrig := ""
Default lRem  := .F.

If valtype(oGrupList) == "O" .And. !lRem
	
	oModelNZY := oModel:GetModel('NZYDETAIL')

	oModelNZY:AddLine()
	
	cUser := oGrupList:aItems[oGrupList:nAT]
	
	If (oModelNZY:SetValue("NZY_CUSER", SUBSTRING(cUser,1,at("-",cUser)-1) ))
		If oModelNZY:VldData()	
			aOrigem[oGrupList:nAT][3] := oModelNZY:nLine // Adiciona a posição da linha nova do modelo no array de usuários.
		Else
			oModelNZY:DeleteLine()
			lRet := .F.
		EndIf
	Else
		lRet := .F.
	EndIf

ElseIf !Empty(aOrigem) .And. !lRem

	oModelNZY := oModel:GetModel('NZYDETAIL')

	oModelNZY:AddLine()
	
	If valtype(oGrupList) == "O"
		cDados := oGrupList:aitems[oGrupList:nAt]
		cUser := SUBSTRING(cDados,1,at("-",cUser)-1)
		cNameUser := SUBSTRING(cDados,at("-",cDados)+1,Len(cDados))
	ElseIf valtype(oGrupList) == "A" 
		cUser := oGrupList[1]
		cNameUser := oGrupList[2]
	EndIf
	
	If (oModelNZY:SetValue("NZY_CUSER", SUBSTRING(cUser,1,at("-",cUser)-1) ))
		If oModelNZY:VldData()
			aOrigem[aScan(aOrigem, { |aX| ALLTRIM(aX[1]) == cUser})][3] := oModelNZY:nLine // Adiciona a posição da linha nova do modelo no array de usuários.
		Else
			oModelNZY:DeleteLine()
			lRet := .F.
		EndIf
	Else
		lRet := .F.
	EndIf

EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA218Grava(oModel, oGrupList)
Salva a lista de usuários selecionados para um grupo 

Uso Geral. 

@param oModel     Modelo de dados
@param oGrupList	Objeto da lista de grupos

@author Jorge Luis Branco Martins Junior
@since 08/06/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA218Grava(oModel, oGrupList)
Local aArea := GetArea()
Local aErro := {}
Local oModelNZY := oModel:GetModel('NZYDETAIL')

If oModel:lModify

	If oModel:VldData()
		oModel:CommitData()
		MsgInfo(STR0024)//"Configuração efetuada com sucesso"
	Else
		aErro := oModel:GetErrorMessage()
		JurMsgErro(aErro[6])
	EndIf
	
	oModel:DeActivate()
			
	DbSelectArea("NZX")
	NZX->(DBSetOrder(1))
	NZX->( dbSeek( XFILIAL("NZX") + oGrupList:GetTabela() ) )
	oModel:SetOperation( 4 )
		
	oGrupList:RefreshUsers()

	oModel:Activate()
	
EndIf

RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA218Sair(oDlg,oModel)
Fecha a tela de altereção em lote.
Caso tenha alguma alteração pergunta se deseja salvar antes de fechar
Uso Geral. 

@param oDlg     Tela de alteração em lote
@param oModel   Modelo de dados

@author Jorge Luis Branco Martins Junior
@since 09/06/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA218Sair(oDlg,oModel)
Local aArea := GetArea()
Local aErro := {}
Local oModelNZY := oModel:GetModel('NZYDETAIL')

If oModel:lModify .And. ApMsgYesNo(STR0021)//"Deseja salvar alterações atuais?"

	If oModel:VldData()
		oModel:CommitData()
		MsgInfo(STR0024)//"Configuração efetuada com sucesso"
	Else
		aErro := oModel:GetErrorMessage()
		JurMsgErro(aErro[6])
	EndIf
	
	oModel:DeActivate()

EndIf
	
oDlg:End()

RestArea(aArea)

Return

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} J218RetGru
Retornar os grupos do usuario
Uso Geral. 

@param	cUser	- Codigo o usuario
@return aGrupos - Array de grupos
@author Rafael Tenorio da Costa
@since  08/07/16
@version 1.0
/*/
//------------------------------------------------------------------- 
Function J218RetGru( cUser )

	Local aArea     := GetArea() 
	Local cTabela	:= GetNextAlias()
	Local aGrupos	:= {}
	
	Default cUser 	:= __CUSERID
	
	BeginSql Alias cTabela
		SELECT NZY_CGRUP
		FROM %table:NZY%
		WHERE NZY_FILIAL = %xFilial:NZY%
		  AND NZY_CUSER = %Exp:cUser%
		  AND %notDel%
	EndSql

	While !(cTabela)->( Eof() )
		Aadd(aGrupos, (cTabela)->NZY_CGRUP)
		(cTabela)->( DbSkip() )
	EndDo
	(cTabela)->( DbCloseArea() )
	
	RestArea(aArea)

Return aGrupos

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} SqlVldUser
Monta query que valida se o usuário já está vinculado com alguma pesquisa, por algum grupo ou diretamente

@author Rafael Tenorio da Costa
@since  14/07/16
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function SqlVldUser(cUser, cGrupo)

	Local cQuery := ""

	cQuery := "SELECT NVK_CPESQ FROM (SELECT D.NVK_CPESQ "
	cQuery += " FROM " + RetSqlName("NVK") + " D "
	cQuery += "  WHERE D.NVK_CUSER = '" + cUser + "' "
	cQuery += "   AND D_E_L_E_T_ = ' ' "
	cQuery += "   AND D.NVK_FILIAL = '" + xFilial("NVK") + "' "
	
	cQuery += " UNION "
	
	cQuery += " SELECT A.NVK_CPESQ "
	cQuery += " FROM " + RetSqlName("NVK") + " A "
	cQuery += " JOIN " + RetSqlName("NZY") + " B "
	cQuery += " ON NZY_CGRUP = A.NVK_CGRUP "
	cQuery += " AND NZY_CUSER = '" + cUser + "' "
	cQuery += " AND NZY_CGRUP <> '" + cGrupo + "'"
	cQuery += " AND A.D_E_L_E_T_ = ' ' "
	cQuery += " AND B.D_E_L_E_T_ = ' ' "
	cQuery += " AND A.NVK_FILIAL = '" + xFilial("NVK") + "' "
	cQuery += " AND B.NZY_FILIAL = '" + xFilial("NZY") + "') A "
	
	cQuery += " INTERSECT "
	
	cQuery += " SELECT C.NVK_CPESQ "
	cQuery += " FROM " + RetSqlName("NVK") + " C "
	cQuery += "  WHERE C.NVK_CGRUP = '" + cGrupo + "' "
	cQuery += "   AND C.D_E_L_E_T_ = ' ' "
	cQuery += "   AND C.NVK_FILIAL = '" + xFilial("NVK") + "'"
	
Return cQuery 	

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} FiltraUser
Filtra os usuarios que podem aparecer nos grupos em lote como disponiveis

@author Rafael Tenorio da Costa
@since  14/07/16
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function FiltraUser(cUser, cGrupo)

	Local aArea		:= GetArea()
	Local lRetorno 	:= .T.
	Local cTabela 	:= GetNextAlias()
	Local cQuery	:= ""
	
	//Monta query que valida se o usuário já está vinculado com alguma pesquisa, por algum grupo ou diretamente
	cQuery := SqlVldUser(cUser, cGrupo)
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T., 'TOPCONN', TcGenQry( , , cQuery), cTabela, .T., .F.)

	If !(cTabela)->( Eof() )
		lRetorno := .F.
	EndIf
	(cTabela)->( DbCloseArea() )
	
	//Validação para não permitir que o usuário seja cadastrado com tipos de acesso diferentes sendo em grupos ou pesquisas.
	If lRetorno
		lRetorno := J218VldUsr(cUser, cGrupo, .F.)
	EndIf
	
	RestArea( aArea )

Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} J218Commit
Realiza o commit do modelo

@author  Rafael Tenorio da Costa
@since   21/03/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J218Commit(oModel)

	Local lRet 		:= .T.
	Local lFluig	:= ( SuperGetMV('MV_JDOCUME',,"2") == "3" )
	Local oModelNZY := oModel:GetModel('NZYDETAIL')
	Local nCont		:= 0
	Local aUsuarios	:= {}
	Local cGrupo	:= oModel:GetValue("NZXMASTER", "NZX_COD")
	Local cRestUsu	:= oModel:GetValue("NZXMASTER", "NZX_TIPOA")
	Local nOpc		:= oModel:GetOperation()
	
	//Carrega todos os usuarios antes do commit
	If lFluig
		For nCont:= 1 To oModelNZY:GetQtdLine()
					
			oModelNZY:GoLine(nCont)
		
			If oModelNZY:IsFieldUpdated("NZY_CUSER")
				Aadd(aUsuarios, {oModelNZY:GetValue("NZY_CUSER", nCont)})
			EndIf
		Next nCont
	EndIf
	
	lRet := FWFormCommit( oModel )
	
	If lRet
	
		//Atualiza dados de usuarios no fluig
		If lFluig .And. Len(aUsuarios) > 0
			AtuFluig(aUsuarios, cGrupo, cRestUsu, nOpc)
		EndIf				
	Else
		JurShowErro( oModel:GetModel():GetErrormessage() )
	EndIf
	
	oModel:Activate()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuFluig
Chama rotina que atualiza acessos dos usuarios no Fluig.

@param	 aUsuarios - Usuários que seram alterados
@author  Rafael Tenorio da Costa
@since   21/03/17
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuFluig(aUsuarios, cGrupo, cRestUsu, nOpc)
	
	Local aArea		:= GetArea()
	Local nCont 	:= 0
	Local cQuery 	:= ""
	Local aRetorno  := {}
	
	Do Case
		Case cRestUsu == "1"
			cRestUsu := "MATRIZ"
		Case cRestUsu == "2"
			cRestUsu := "CLIENTES"
		Case cRestUsu == "3"
			cRestUsu := "CORRESPONDENTES"
	End Case
	
	//Busca as pesquisas relacionadas ao grupo
	cQuery := " SELECT NVK_CPESQ"
	cQuery += " FROM " + RetSqlName("NVK")
	cQuery += " WHERE NVK_FILIAL = '" + xFilial("NVK") + "'"
	cQuery += 	" AND NVK_CGRUP = '" + cGrupo + "'" 
	cQuery += 	" AND D_E_L_E_T_ = ' ' "

	aRetorno := JurSQL(cQuery, "NVK_CPESQ")
	
	For nCont:=1 To Len(aRetorno)
		Processa( {|| J163PFluig(aUsuarios, aRetorno[nCont][1], cRestUsu, nOpc)}, I18n(STR0025, {aRetorno[nCont][1]}), , .F.)		//"Atualizando usuários no Fluig - Pesquisa: #1"
	Next nCont
	
	aSize(aRetorno, 0)
	RestArea( aArea )

Return Nil
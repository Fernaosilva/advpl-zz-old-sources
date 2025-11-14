#INCLUDE "ATFA271.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'

//------------------------------------------------------------------------------------------
/* {Protheus.doc} ATFA271
Manutencao de grupo de bens utilizando a tabela FNG para facilitar a classificação dos tipos de ativo

@author    Alvaro Camillo Neto
@version   11.80
@since     13/05/2013
@protected  
*/
//------------------------------------------------------------------------------------------

Function ATFA271()
Local oBrowse := Nil

// Incluido por causa da rotina MSDOCUMENT, o MVC não precisa de nenhuma variável private
Private cCadastro	:= STR0001 //"Grupo de Bens"
Private aRotina		:= MenuDef()

// Correção para o campo TAXAPAD
AjustaSx3("NG_TAXAPAD"   ,   {{"X3_FOLDER" , {|| '' }}} , "" )
If FindFunction("FWHASMVC") .And. FWHASMVC()
	If AliasInDic("FNG")
		AF271AjSX9()
		CHKFile("SNG")
		CHKFile("FNG")
		oBrowse := FWmBrowse():New()
		oBrowse:SetAlias( 'SNG' )
		oBrowse:SetDescription( STR0001 )	//"Grupo de Bens"
		oBrowse:Activate()
	Else
		Help(" ",1,"AF271FNG",,STR0002,1,0) //"Dicionário de dados desatualizado ausência da tabela FNG. Execute compatibilizador."
		Return
	EndIf
Else
	Help(" ",1,"AF271MVC",,STR0013,1,0) //"Ambiente desatualizado, por favor atualizar com o ultimo pacote da lib "
EndIf

Return Nil 

//------------------------------------------------------------------------------------------
/* {Protheus.doc} MenuDef
Menu Funcional

@author    Alvaro Camillo Neto
@version   11.80
@since     13/05/2013
@protected

*/
//------------------------------------------------------------------------------------------

Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE STR0005	ACTION 'PesqBrw'			OPERATION 1 ACCESS 0	//'Pesquisar'
ADD OPTION aRotina TITLE STR0006	ACTION 'VIEWDEF.ATFA271'	OPERATION 2 ACCESS 0	//'Visualizar'
ADD OPTION aRotina TITLE STR0007	ACTION 'VIEWDEF.ATFA271'	OPERATION 3 ACCESS 0	//'Incluir'
ADD OPTION aRotina TITLE STR0008	ACTION 'VIEWDEF.ATFA271'	OPERATION 4 ACCESS 0	//'Alterar'
ADD OPTION aRotina TITLE STR0009	ACTION 'VIEWDEF.ATFA271'	OPERATION 5 ACCESS 0	//'Excluir'

Return aRotina

//------------------------------------------------------------------------------------------
/* {Protheus.doc} ModelDef
Modelo de negócio do cadastro de grupo de ativo

@author    Alvaro Camillo Neto
@version   11.80
@since     13/05/2013
@protected

*/
//------------------------------------------------------------------------------------------
Static Function Modeldef()
Local oStruSNG		:= FWFormStruct( 1, "SNG" )
Local oStruFNG		:= FWFormStruct( 1, "FNG" )
Local oModel		:= Nil
Local aRelacFNG		:= {}
Local __nQuantas	:= AtfMoedas()
Local nX			:= 0
Private cCampoSNG	:= ""
Private cCampoFNG	:= ""

//Gatilhos
oStruSNG:AddTrigger( "NG_TXDEPR1", "NG_TXDEPR1" , {|| .T. }  , {|| AF271GAT("NG_TXDEPR1","FNG_TXDEP1") }  )
oStruSNG:AddTrigger( "NG_TXDEPR2", "NG_TXDEPR2" , {|| .T. }  , {|| AF271GAT("NG_TXDEPR2","FNG_TXDEP2") }  )
oStruSNG:AddTrigger( "NG_TXDEPR3", "NG_TXDEPR3" , {|| .T. }  , {|| AF271GAT("NG_TXDEPR3","FNG_TXDEP3") }  )
oStruSNG:AddTrigger( "NG_TXDEPR4", "NG_TXDEPR4" , {|| .T. }  , {|| AF271GAT("NG_TXDEPR4","FNG_TXDEP4") }  )
oStruSNG:AddTrigger( "NG_TXDEPR5", "NG_TXDEPR5" , {|| .T. }  , {|| AF271GAT("NG_TXDEPR5","FNG_TXDEP5") }  )

oStruSNG:AddTrigger( "NG_TPDEPR", "NG_TPDEPR" , {|| .T. }  , {|| AF271GAT("NG_TPDEPR","FNG_TPDEPR") }  )
oStruSNG:AddTrigger( "NG_TPSALDO", "NG_TPSALDO", {|| .T. }, {|| AF271GAT("NG_TPSALDO","FNG_TPSALD") }  )

If FNG->(FieldPos("FNG_CRIDEP")) > 0 .And. SNG->(FieldPos("NG_CRIDEPR")) > 0
	oStruSNG:AddTrigger( "NG_CRIDEPR", "NG_CRIDEPR" , {|| .T. }  , {|| AF271GAT("NG_CRIDEPR","FNG_CRIDEP") }  )
EndIf

If FNG->(FieldPos("FNG_CALDEP")) > 0 .And. SNG->(FieldPos("NG_CALDEPR")) > 0
	oStruSNG:AddTrigger( "NG_CALDEPR", "NG_CALDEPR" , {|| .T. }  , {|| AF271GAT("NG_CALDEPR","FNG_CALDEP") }  )
EndIf

oStruFNG:AddTrigger( "FNG_TXDEP1", "FNG_TXDEP1" , {|| .T. }  , {|| AF271TAXA() }  )

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'ATFA271', /*bPreValidacao*/, /*bPosValidacao*/,  /*bGravacao*/ , /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'SNGMASTER', /*cOwner*/, oStruSNG )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oModel:AddGrid( 'FNGDETAIL'	, 'SNGMASTER'	, oStruFNG, /*bLinePre*/, { |oModelGrid,cAction| AF271LOK(oModelGrid,cAction) } , /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

//Relacionamento da tabela Item da Provisao
aAdd(aRelacFNG,{ 'FNG_FILIAL'	, 'xFilial( "FNG" )'	})
aAdd(aRelacFNG,{ 'FNG_GRUPO'		, 'NG_GRUPO'		    })

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( 'FNGDETAIL', aRelacFNG , FNG->( IndexKey( 1 ) )  )

// Liga o controle de nao repeticao de linha
oModel:GetModel( 'FNGDETAIL' ):SetUniqueLine( { 'FNG_TIPO','FNG_TPSALD' } )

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0001 )  //'Grupo de Bens'
 
// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'SNGMASTER' ):SetDescription( STR0001 ) //"Grupo de Bens"
oModel:GetModel( 'FNGDETAIL' ):SetDescription( STR0014 ) //"Itens do Grupo de Bens"

oModel:SetVldActivate( {|oModel| AF271OkDel(oModel) } )

Return oModel

//------------------------------------------------------------------------------------------
/* {Protheus.doc} ModelDef
Modelo de negócio do cadastro de grupo de ativo

@author    Alvaro Camillo Neto
@version   11.80
@since     13/05/2013
@protected

*/
//------------------------------------------------------------------------------------------

Static Function Viewdef()
// Cria a estrutura a ser usada na View
Local oStruSNG := FWFormStruct( 2, 'SNG' )
Local oStruFNG := FWFormStruct( 2, 'FNG' )

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel	:= FWLoadModel( 'ATFA271' )
Local oView		:= Nil

// Remove campos da estrutura para nao aparecer na grid

oStruFNG:RemoveField( 'FNG_FILIAL' )
oStruFNG:RemoveField( 'FNG_GRUPO' )

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_SNG', oStruSNG, 'SNGMASTER' )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  'VIEW_FNG', oStruFNG, 'FNGDETAIL' )

// Criar "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'SUPERIOR' , 50 )
oView:CreateHorizontalBox( 'INFERIOR' , 50 )

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_SNG', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_FNG', 'INFERIOR' )

// Liga a identificacao do componente
oView:EnableTitleView( 'VIEW_SNG' )
oView:EnableTitleView( 'VIEW_FNG' )

Return oView

//------------------------------------------------------------------------------------------
/* {Protheus.doc} AF271LOK
Validacao para linha OK

@author    Alvaro Camillo Neto
@version   11.80
@since     13/05/2013
@protected

*/
//------------------------------------------------------------------------------------------

Static Function AF271LOK(oModelFNG)
Local lRet			:= .T.
Local nI			:= 0
Local cTipoAtf		:= oModelFNG:GetValue("FNG_TIPO")
Local aSaveLines	:= FWSaveRows()
Local nLinha		:= oModelFNG:GetLine()

If cTipoAtf $ "01#03"
	oModelFNG:GoLine(1)

	For nI := 1 to oModelFNG:Length()
		oModelFNG:GoLine(nI)
		If nI != nLinha .And. oModelFNG:GetValue("FNG_TIPO") == cTipoAtf .And. !oModelFNG:IsDeleted() 
			Help(" ",1,"AF271TIP0",,STR0003,1,0)  //"É permitido a inclusão de apenas um item do tipo 01/03 por grupo"
		    lRet := .F.
		    Exit
		EndIf
	Next nI

	oModelFNG:GoLine(nLinha)
EndIf 

//Verifica se possui ativos de aquisicao e ativos de aquisicao na configuracao ao mesmo tempo
If lRet
	//ativo de aquisicao
	If cTipoAtf $ "01#10" 
		oModelFNG:GoLine(1)
		For nI := 1 to oModelFNG:Length()
			oModelFNG:GoLine(nI)
			If nI != nLinha .And. oModelFNG:GetValue("FNG_TIPO") $ "03#13" .And. !oModelFNG:IsDeleted()
				Help(" ",1,"AF271TPAQ",,STR0015,1,0)  //"Não é permitido a configuração de ativos de aquisição com ativos de adiantamento."
				lRet := .F.
				Exit
			EndIf
		Next nI
		oModelFNG:GoLine(nLinha)
	EndIf

	//ativo de adiantamento
	If cTipoAtf $ "03#13"
		oModelFNG:GoLine(1)
		For nI := 1 to oModelFNG:Length()
			oModelFNG:GoLine(nI)
			If nI != nLinha .And. oModelFNG:GetValue("FNG_TIPO") $ "01#10" .And. !oModelFNG:IsDeleted()
				Help(" ",1,"AF271TPAD",,STR0016,1,0)  //"Não é permitido a configuração de ativos de adiantamento com ativos de aquisição."
				lRet := .F.
				Exit
			EndIf
		Next nI
		oModelFNG:GoLine(nLinha)
	EndIf
Endif

If lRet .and. FNG->(FIELDPOS("FNG_CRIDEP")) > 0
	If Alltrim(oModelFNG:GetValue("FNG_CRIDEP")) $ "03|04"
		If !(oModelFNG:GetValue("FNG_TIPO") $ "10|12")
			Help(" ",1,"AF271VDEPC",,STR0012,1,0)//"Critério de depreciação não é valido para o tipo de ativo em questão"
			lRet:= .F.
		EndIf
	EndIf
EndIf

If lRet .and. FindFunction("ATFSALDEPR")
	lRet:= ATFSALDEPR(oModelFNG:GetValue("FNG_TIPO"), oModelFNG:GetValue("FNG_TPSALD"), oModelFNG:GetValue("FNG_TPDEPR") )
EndIf 

FWRestRows(aSaveLines)

Return lRet

//------------------------------------------------------------------------------------------
/* {Protheus.doc} AF271LOK
Validação do campo FNG_TPDEPR

@author    Alvaro Camillo Neto
@version   11.80
@since     13/05/2013
@protected

*/
//------------------------------------------------------------------------------------------

Function AF271AVTIP(cTpDepr)
Local lRet		:= .T.
Local oModel	:= FWModelActive()
Local oModelFNG	:= oModel:GetModel("FNGDETAIL")

Default cTpDepr	:= oModelFNG:GetValue("FNG_TPDEPR")

If lRet .and. FindFunction("ATFSALDEPR")
	lRet:= ATFSALDEPR(oModelFNG:GetValue("FNG_TIPO"), oModelFNG:GetValue("FNG_TPSALD"), cTpDepr )
EndIf 

Return lRet

//------------------------------------------------------------------------------------------
/* {Protheus.doc} AF271LOK
Validação do campo FNG_TPDEPR

@author    Alvaro Camillo Neto
@version   11.80
@since     13/05/2013
@deprecated   Funcao nao mais utilizada devido a conversão para o MVC

*/
//------------------------------------------------------------------------------------------

Function AFA271TX(cCampo)

Return .T.

//------------------------------------------------------------------------------------------
/* {Protheus.doc} AF271GAT
Gatilho dos campos da tabela FNG

@author    Alvaro Camillo Neto
@version   11.80
@since     13/05/2013
@protected

*/
//------------------------------------------------------------------------------------------

Static Function AF271GAT(cCampoNG,cCampoFNG)
Local oModel		:= FWModelActive()
Local oView			:= FWViewActive()
Local oModelFNG		:= oModel:GetModel("FNGDETAIL")
Local nX			:= 0
Local aSaveLines	:= FWSaveRows()
Local uConteud		:= oModel:GetValue("SNGMASTER",cCampoNG)

For nX:= 1 to oModelFNG:Length()
	oModelFNG:GoLine(nX)
	If Empty(oModelFNG:GetValue(cCampoFNG))
		oModelFNG:SetValue(cCampoFNG,uConteud)
	EndIf	
Next nX

FWRestRows(aSaveLines)

If oView != Nil
	oView:Refresh()
EndIf

Return uConteud 

//------------------------------------------------------------------------------------------
/* {Protheus.doc} AF271OkDel
Valida a exclusao do Grupo de Bens 

@author    Alvaro Camillo Neto
@version   11.80
@since     13/05/2013
@protected

*/
//------------------------------------------------------------------------------------------

Static Function AF271OkDel(oModel)
Local aArea			:= GetArea()
Local lDefTop		:= IfDefTop()
Local cAliasBem		:= GetNextAlias()
Local lRet			:= .T.
Local nOperation	:= oModel:GetOperation()
Local cGrupo		:= ''

If nOperation == MODEL_OPERATION_DELETE
	
	cGrupo := SNG->NG_GRUPO

	If lDefTop

		If Select(cAliasBem) > 0
			(cAliasBem)->(dbCloseArea())
		EndIf

		cQuery := " SELECT N1_GRUPO FROM " + RetSQLTab("SN1")+ " WHERE "
		cQuery += " N1_GRUPO  = '" + cGrupo          +"' AND "
		cQuery += RetSQLCond("SN1")

		cQuery := ChangeQuery(cQuery)

		DbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasBem )

		If (cAliasBem)->(!EOF())
			Help(" ",1,"AF270DEL")
			lRet := .F.
		EndIf

		(cAliasBem)->(dbCloseArea())

	Else

		SN1->(dbSetOrder(1))
		If SN1->(MsSeek(xFilial("SN1")))
			While !(SN1->(Eof()))
				If SN1->N1_GRUPO == M->NG_GRUPO
					Help(" ",1,"AF270DEL")
					lRet := .F.
					Exit
				Endif
				dbSkip()
			Enddo
		Endif

	Endif
Endif

RestArea(aArea)

Return lRet

//------------------------------------------------------------------------------------------
/* {Protheus.doc} AF271TAXA
Gatilho para preenchimento das taxas das demais moedas com base na moeda 1 (tabela FNG)

@author    Marcos R. Pires
@version   11.80
@since     24/07/2013
@protected

*/
//------------------------------------------------------------------------------------------

Static Function AF271TAXA()
Local oModel		:= FWModelActive()
Local oView			:= FWViewActive()
Local oModelFNG		:= oModel:GetModel("FNGDETAIL")
Local uConteud		:= oModelFNG:GetValue("FNG_TXDEP1")
Local __nQuantas	:= If(FindFunction("AtfMoedas"),AtfMoedas(),5)
Local nX			:= 0

If !IsInCallStack("AF271GAT") //Evita que o gatilho do campo NG_TXDEPR1 ative o gatilho do FNG_TXDEP1

	For nX := 2 To __nQuantas

		If AScan(oModelFNG:aHeader,{|x| AllTrim(x[2]) == "FNG_TXDEP"+AllTrim(Str(nX)) }) <= 0 .Or.;	//Avalia se o campo de taxa da moeda esta presente
			Empty(GetMv("MV_MOEDA" + AllTrim(Str(nX))))												//Se não tem a moeda informada no parâmetro (Moeda em branco)
			Loop
		EndIf

		oModelFNG:SetValue("FNG_TXDEP" + AllTrim(Str(nX)),uConteud)

	Next nX

	If oView != Nil
		oView:Refresh()
	EndIf

EndIf

Return uConteud

//------------------------------------------------------------------------------------------
/* {Protheus.doc} AF271AjSX9
Inclui os relacionamentos da tabela SNG com a FNG e SNK. A tabela SN1 ja possui
relacionamento.
Funcao inclusa devido teste sistemico 11.80 e congelamento do ATUSX 

@author    Marcos R. Pires
@version   11.80
@since     29/05/2013
@protected

*/
//------------------------------------------------------------------------------------------
Static Function AF271AjSX9()
Local aSaveArea	:= GetArea()
Local aAreaSX9	:= SX9->(GetArea())

DbSelectArea("SX9")
SX9->(DbSetOrder(2)) //X9_CDOM+X9_DOM

If !SX9->(DbSeek("FNG"+"SNG"))
	RecLock("SX9",.T.)
	SX9->X9_DOM		:= "SNG"
	SX9->X9_IDENT	:= "002"
	SX9->X9_CDOM	:= "FNG"
	SX9->X9_EXPDOM	:= "NG_GRUPO"
	SX9->X9_EXPCDOM	:= "FNG_GRUPO"
	SX9->X9_PROPRI	:= "S"
	SX9->X9_LIGDOM	:= "1"
	SX9->X9_LIGCDOM	:= "N"
	SX9->X9_CONDSQL	:= ""
	SX9->X9_USEFIL	:= "S"
	SX9->X9_ENABLE	:= "S"
	SX9->X9_VINFIL	:= "2"
	SX9->X9_CHVFOR	:= "2"
	SX9->(MsUnlock())
EndIf

If !SX9->(DbSeek("SNK"+"SNG"))
	RecLock("SX9",.T.)
	SX9->X9_DOM		:= "SNG"
	SX9->X9_IDENT	:= "003"
	SX9->X9_CDOM	:= "SNK"
	SX9->X9_EXPDOM	:= "NG_GRUPO"
	SX9->X9_EXPCDOM	:= "NK_GRUPO"
	SX9->X9_PROPRI	:= "S"
	SX9->X9_LIGDOM	:= "1"
	SX9->X9_LIGCDOM	:= "N"
	SX9->X9_CONDSQL	:= ""
	SX9->X9_USEFIL	:= "S"
	SX9->X9_ENABLE	:= "S"
	SX9->X9_VINFIL	:= "2"
	SX9->X9_CHVFOR	:= "2"
	SX9->(MsUnlock())
EndIf

RestArea(aAreaSX9)
RestArea(aSaveArea)

Return Nil
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX3    ³ Autor ³ Wagner Mobile Costa	³ Data ³ 21/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta campos do SX3 caso a condicao seja estabelecida         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaCBOX( cCampo, cCombPor, cCombSpa, cCombEng, cCondicao )	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ CTBA160                                                    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Campo para correcao do combo                       	  ³±±
±±³          ³ ExpA1 = Novo conteudo do combo em portugues                	  ³±±
±±³          ³ ExpA2 = Novo conteudo do combo em espanhol                 	  ³±±
±±³          ³ ExpA3 = Novo conteudo do combo em ingles                   	  ³±±
±±³          ³ ExpC2 = String que deve conter para atualizacao ser executada  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx3(cCampo, aCpoPor, cCondicao)

Local aArea := GetArea(), nIndice, lCondicao

DbSelectArea("SX3")
DbSetOrder(2)
MsSeek(cCampo)

If ValType(cCondicao) = "B"
	lCondicao := Eval(cCondicao)
Else
	lCondicao := ! cCondicao $ AllTrim(&(aCpoPor[1][1]))
Endif
If Found() .And. lCondicao
	RecLock("SX3", .F.)
	For nIndice := 1 To Len(aCpoPor)
		Replace &(aCpoPor[nIndice][1]) With Eval(aCpoPor[nIndice][2])
	Next
	MsUnLock()
Endif

RestArea(aArea)

Return .T.
//

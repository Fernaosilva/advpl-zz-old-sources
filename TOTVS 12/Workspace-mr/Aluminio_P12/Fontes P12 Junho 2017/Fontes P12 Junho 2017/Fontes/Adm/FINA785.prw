#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include 'FINA785.CH'

Static cRet785F3 	:= ""
Static nLenSx8		:= 0
Static __nOper		:= 0

//-------------------------------------------------------------------
/*/{Protheus.doc} FINA785
Rotina responsável pelo processo de Solicitação de Aprovação do Borderô de Pagamento

@author Marylly Araújo Silva
@since 16/06/2015
@version 12.1.6
/*/
//-------------------------------------------------------------------
Function FINA785()

Local cPermite	:= GETNEWPAR("MV_CTAPBD","'2'")
Local oBrowse	:= Nil
Local oDlg		:= Nil

If cPermite == "'1'"
	oBrowse := FWMBrowse():New()
	oBrowse:setAlias("FWJ") // Cabeçalho do Borderô de Pagamento
	oBrowse:SetDescription(STR0001) // "Solicitação de Aprovação de Borderô de Pagamento"

	ADD LEGEND DATA {|| FWJ_STATUS  == '2'} COLOR "BLUE"	TITLE	STR0002 Of oBrowse // "Aprovado Parcialmente"
	ADD LEGEND DATA {|| FWJ_STATUS  == '1'} COLOR "YELLOW"	TITLE	STR0003	Of oBrowse // "Solicitado"
	ADD LEGEND DATA {|| FWJ_STATUS  == '3'} COLOR "GREEN"	TITLE	STR0004	Of oBrowse // "Aprovado"
	ADD LEGEND DATA {|| FWJ_STATUS  == '4'} COLOR "RED"		TITLE	STR0005	Of oBrowse // "Cancelado"

	oBrowse:SetMenuDef("FINA785")
	oBrowse:Activate()
Else
	Help(" ",1,"SOLAPROVBOR",, STR0006 + CRLF + STR0007,3,1) //"Processo de Solicitação de Aprovação de Borderô não disponível."//"Verificar o conteúd do parâmetro MV_CTAPBD."
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcão responsável pela geração do modelo de dados da rotina.

@author Marylly Araújo Silva
@since 16/06/2015
@version 12.1.6
@return oModel Retorna o objeto do modelo de dados da rotina de solicitação de aprovação de borderô de pagamento

/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel	:= MPFormModel():New('FINA785',/*bPre*/,{|oModel| F785Vld(oModel) }/*bPos*/,{|oModel| F785Grava(oModel) }/*bCommit*/,/*bCancel*/)
Local oStruFWJ	:= FWFormStruct(1, 'FWJ')
Local oStruFWK	:= FWFormStruct(1, 'FWK')
Local oStruFRY	:= FWFormStruct(1, 'FRY')
Local cFRWFil	:= FWxFilial('FRW')
Local cTamNome	:= CVALTOCHAR(TamSX3('FWK_NOMAPR')[1])

/*
 * Adicional campo OK para controle da operação
 */
oStruFRY:AddField("","" , 'OK', 'L', 1, 0, { |oModel| AF785MARK(oModel) } , , {}, .F., , .F., .F., .F., , )
oStruFRY:SetProperty('OK', MODEL_FIELD_INIT, FWBuildFeature( STRUCT_FEATURE_INIPAD, "Iif(!INCLUI,.T.,.F.)" ))
oStruFRY:AddField("Status","Status" , 'COR', 'BT',15,,{ |oModel| AF785COR(oModel:GetValue("FRY_STATUS")) },,,,,,.F.,.T. )
oStruFRY:SetProperty('COR', MODEL_FIELD_INIT, FWBuildFeature( STRUCT_FEATURE_INIPAD, "AF785COR(FRY->FRY_STATUS)" ))

oStruFWK:AddTrigger('FWK_PAPEL','FWK_DSCPAP',/*bPre*/,{ |oModel| POSICIONE('FRW', 1, cFRWFil + oModel:GetValue('FWK_PAPEL') , 'FRW_DESCR')})
oStruFWK:SetProperty('FWK_DSCPAP', MODEL_FIELD_INIT, FWBuildFeature( STRUCT_FEATURE_INIPAD, "IIF(!INCLUI,POSICIONE('FRW', 1, '" + cFRWFil + "' + FWK->FWK_PAPEL, 'FRW_DESCR'),'')" ))

oStruFWK:AddTrigger('FWK_CODAPR','FWK_NOMAPR',/*bPre*/,{ |oModel| SubStr(USRFULLNAME(oModel:GetValue('FWK_CODAPR')) ,1,VAL(cTamNome))  })
oStruFWK:SetProperty('FWK_NOMAPR', MODEL_FIELD_INIT, FWBuildFeature( STRUCT_FEATURE_INIPAD, "Iif(!INCLUI, SubStr(USRFULLNAME(FWK->FWK_CODAPR),1," + cTamNome + "),'')" ))

oModel:SetDescription(STR0008) // "Rotina de Solicitação de Aprovação de Borderô de Pagamento"
oModel:Addfields("CABSOL",/*cOwner*/,oStruFWJ/*oStruct*/,/*bPre*/,/*bPost*/,/*bLoad*/)
oModel:GetModel("CABSOL"):SetDescription(STR0009) // "Cabeçalho da Solicitação de Aprovação de Borderô de Pagamento"

oModel:AddGrid("CABBOR","CABSOL",oStruFRY)
oModel:GetModel("CABBOR"):SetDescription(STR0010) // "Cabeçalho do Borderô de Pagamento"
oModel:AddGrid("ITEMAPV","CABSOL",oStruFWK)
oModel:GetModel("ITEMAPV"):SetDescription(STR0011) // "Aprovadores do Borderô de Pagamento"

oModel:SetPrimaryKey({})

oModel:SetRelation('CABBOR'	,{ {'FRY_FILIAL','XFILIAL("FRY")'}, {'FRY_PROAPR','FWJ_CODIGO'}  }, FRY->(IndexKey(1)) )
oModel:SetRelation('ITEMAPV',{ {'FWK_FILIAL','XFILIAL("FWK")'}, {'FWK_CODIGO','FWJ_CODIGO'}  }, FWK->(IndexKey(1)) )

oModel:SetOnlyQuery('CABBOR',.T.)

oModel:SetActivate( {|oModel| FIN785Load(oModel) } )

oModel:SetVldActivate( {|oModel| F785VldPre(oModel) } )

oModel:GetModel("ITEMAPV"):SetNoDeleteLine()

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao reponsável pela View

@author Marylly Araújo Silva
@since 16/06/2015
@version 12.1.6
@return oView Retorna o objeto da interface da rotina de solicitação de aprovação de borderô de pagamento

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView		:= Nil
Local oModel	:= FWLoadModel('FINA785')
Local oStruFRY	:= FWFormStruct(2, 'FRY')
Local oStruFWK	:= FWFormStruct(2, 'FWK')
Local oStruFWJ	:= FWFormStruct(2, 'FWJ')
Local nCpo		:= 0

oStruFRY:RemoveField("FRY_USNOME")
oStruFRY:RemoveField("FRY_PROAPR")
oStruFRY:RemoveField("FRY_USUSOL")
oStruFRY:RemoveField("FRY_RECPAG")
oStruFRY:RemoveField("FRY_SITBRD")
oStruFRY:RemoveField("FRY_STATUS")
oStruFRY:RemoveField("FRY_SITUAC")

oStruFWK:RemoveField("FWK_CODIGO")

For nCpo := 1 To Len(oStruFRY:aFields)
	oStruFRY:SetProperty( oStruFRY:aFields[nCpo][1] , MVC_VIEW_CANCHANGE, .F. )
Next nCpo

/*
 * Adiciona Campos Virtuais
 */
oStruFRY:AddField( 'OK'	,'00'," "," ",, 'Check' ,,,,,,,,,,,, )
oStruFRY:AddField( 'COR','01',STR0012,STR0012,,'BC','@BMP',,,.T. ) // "Status"// "Status"

oView := FWFormView():New()
oView:SetModel(oModel)
/*
 * Cabeçalho da Solicitação de Aprovação de Borderô de Pagamento
 */
oView:AddField("VCABSOL",oStruFWJ,"CABSOL")
oView:EnableTitle('VCABSOL',STR0001) // "Solicitação de Aprovação de Borderô de Pagamento"
/*
 * Grid de Cabeçalho de Borderô de Pagamento
 */      
oView:AddGrid("VCABBOR",oStruFRY,"CABBOR")
oView:EnableTitle('VCABBOR',STR0013) // "Borderôs de Pagamento"
/*
 * Grid de Cabeçalho de Borderô de Pagamento
 */      
oView:AddGrid("VITEMAPV",oStruFWK,"ITEMAPV")
oView:EnableTitle('VITEMAPV',STR0014) // "Gestores"
oView:AddIncrementField( 'VITEMAPV', 'FWK_ITEM')

oView:CreateHorizontalBox( 'SUPERIOR'	, 28)
oView:CreateHorizontalBox( 'BORDERO'	, 34)
oView:CreateHorizontalBox( 'APROVADOR'	, 38)

oView:SetOwnerView( 'VCABSOL'	, 'SUPERIOR')
oView:SetOwnerView( 'VCABBOR'	, 'BORDERO'	)
oView:SetOwnerView(	'VITEMAPV'	,'APROVADOR')

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Definição do menu da tela da rotina de Solicitação de Aprovação de Borderô de Pagamento

@author Marylly Araújo Silva
@since 16/06/2015
@version 12.1.6
@return aRotMenu Array com as configurações das opções do menu da rotina
/*/
//-------------------------------------------------------------------

Static Function MenuDef()

Local aRotMenu := {}

ADD OPTION aRotMenu TITLE OemToAnsi(STR0015)	ACTION "VIEWDEF.FINA785"	OPERATION MODEL_OPERATION_VIEW ACCESS 0 //"Visualizar"
ADD OPTION aRotMenu TITLE OemToAnsi(STR0016)	ACTION "VIEWDEF.FINA785"	OPERATION MODEL_OPERATION_INSERT ACCESS 0 //"Incluir"
ADD OPTION aRotMenu TITLE OemToAnsi(STR0017)	ACTION "VIEWDEF.FINA785"	OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //"Alterar"
ADD OPTION aRotMenu TITLE OemToAnsi(STR0018)	ACTION "F785Cancel()"		OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //"Excluir"
ADD OPTION aRotMenu TITLE OemToAnsi(STR0019)	ACTION "F785LOG()"			OPERATION 9 ACCESS 0 //"Transações"
ADD OPTION aRotMenu TITLE OemToAnsi(STR0020)	ACTION "VIEWDEF.FINA785"	OPERATION 8 ACCESS 0 //"Imprimir"
	
Return aRotMenu

//-------------------------------------------------------------------
/*/{Protheus.doc} FWJCodigo
Funcao reponsável pela identificação do número do processo da rotina de solicitação de aprovação do borderô de pagamento

@author Marylly Araújo Silva
@since 16/06/2015
@version 12.1.6
@return cIdProc Retorna a identificação do processo

/*/
//-------------------------------------------------------------------
Function FWJCodigo()

Local cIdProc	:= GetSx8Num("FWJ","FWJ_CODIGO" + cEmpAnt + cFilAnt,1)
Local nSaveSx8	:= GetSX8Len()  //Variável estática

FWJ->(dbSetOrder(1)) //FWJ_FILIAL + FWJ_CODIGO

While FWJ->(MsSeek( FWxFilial("FWJ") + cIdProc ))
	If ( __lSx8 )
		ConfirmSX8()
	EndIf
	nLenSx8 := GetSX8Len()
	cIdProc := GetSx8Num("FWJ","FWJ_CODIGO" + cEmpAnt + cFilAnt ,1)
EndDo

Return cIdProc

//-------------------------------------------------------------------
/*/{Protheus.doc} AF785MARK

Função que retorna a carga da grid de Tipos de Ativos

@author Marylly Araújo Silva
@since 18/06/2015
@version 12.1.6
@return lRet Retorna se o campo deve ser marcado ou não
/*/
//-------------------------------------------------------------------

Function AF785MARK(oModel)
Local lRet 	:= .T.
Return lRet			

//-------------------------------------------------------------------
/*/{Protheus.doc} AF785COR

Função que retorna a carga da grid de Tipos de Ativos

@author Marylly Araújo Silva
@since 24/06/2015
@version 12.1.6
@param cStatus Situação do Borderô de Pagamento
@return cCor Cor da Legenda do Status do borderô de pagamento
/*/
//-------------------------------------------------------------------

Function AF785COR(cStatus)
Local cCor		:= ""

DEFAULT cStatus := ""

If cStatus == "1" 
	cCor := "BR_AMARELO"
ElseIf cStatus == "2"
	cCor := "BR_VERDE"
EndIf
	
Return cCor			

//-------------------------------------------------------------------
/*/{Protheus.doc} FIN785Load

Carrega os dados da tela de solicitação de aprovação de borderô de pagamento

@author Marylly Araújo Silva
@since 17/06/2015
@version 12.1.6
@param oModel Objeto do Modelo de Dados da Rotina de Solicitação de Aprovação de Borderô de Pagamento
/*/
//-------------------------------------------------------------------

Function FIN785Load(oModel)
Local nOperation	:= oModel:GetOperation()
Local oFWJMdl		:= oModel:GetModel("CABSOL")
Local oFRYMdl		:= oModel:GetModel("CABBOR")
Local cFilFWJ		:= FwxFilial("FWJ")
Local lRet			:= .T.
Local aSelFil		:= {}
Local cIniBor		:= ""
Local cFimBor		:= ""
Local nFRY			:= 0

If nOperation == MODEL_OPERATION_INSERT
	Pergunte("FINA785",.T.)

	If MV_PAR01 == 1
		aSelFil := AdmGetFil()
		If Len( aSelFil ) <= 0
			lRet := .F.
		EndIf
	EndIf
	
	cIniBor	:= MV_PAR02
	cFimBor	:= MV_PAR03
		
	/*
	 * Carrega os dados da solicitação de aprovação de borderô de pagamento
	 */
	oFWJMdl:SetValue("FWJ_FILIAL"	,cFilFWJ)
	oFWJMdl:SetValue("FWJ_CODIGO"	,FWJCodigo())
	oFWJMdl:SetValue("FWJ_DATA"		,DDATABASE)
	oFWJMdl:SetValue("FWJ_USUCRI"	,AllTrim(RetCodUsr()))
	oFWJMdl:SetValue("FWJ_USNOME"	,AllTrim(cUserName))
	oFWJMdl:SetValue("FWJ_HORA"		,SUBSTR(Time(),1,5))
	oFWJMdl:SetValue("FWJ_STATUS"	,CriaVar("FWJ_STATUS"))

	/*
	 * Carrega os borderôs de acordo com os dados preenchidos no pergunte FINA785
	 */
	lRet := FIN785LBor(oModel,cIniBor,cFimBor,aSelFil)
	
	
	If oFRYMdl:Length() == 0 .AND. nOperation == MODEL_OPERATION_INSERT
		Help(" ",1,"NOBORD",, STR0048,3,1) //"Nenhum borderô de pagamento encontrado para o período informado."
		lRet := .F.
	EndIf
EndIf

oModel:GetModel("CABBOR"):SetNoInsertLine()
If __nOper == 6
	oFWJMdl:SetValue("FWJ_STATUS","4")
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FIN785LBor

Carrega os dados da Seção de Borderôs da tela de solicitação de aprovação de borderô de pagamento

@author Marylly Araújo Silva
@since 17/06/2015
@version 12.1.6
@param oModel Objeto do Modelo de Dados da Rotina de Solicitação de Aprovação de Borderô de Pagamento
/*/
//-------------------------------------------------------------------

Function FIN785LBor(oModel,dIniBor,dFimBor,aSelFil)
Local lRet		:= .T.
Local cFRYAls	:= GetNextAlias()
Local cFRYQry	:= ""
Local oFRYMdl	:= oModel:GetModel("CABBOR")
Local lEmpty	:= oFRYMdl:IsEmpty()
Local nOperation:= oModel:GetOperation()

cFRYQry := " SELECT " + CRLF
cFRYQry += " FRY.FRY_BORDER 	" + CRLF
cFRYQry += " ,FRY.FRY_BANCO 	" + CRLF
cFRYQry += " ,FRY.FRY_AGENCI	" + CRLF
cFRYQry += " ,FRY.FRY_DVAGE 	" + CRLF
cFRYQry += " ,FRY.FRY_CONTA 	" + CRLF
cFRYQry += " ,FRY.FRY_DVCTA 	" + CRLF
cFRYQry += " ,FRY.FRY_DATA 		" + CRLF
cFRYQry += " ,FRY.FRY_TIPOPG 	" + CRLF
cFRYQry += " ,FRY.FRY_TOTAL 	" + CRLF
cFRYQry += " ,FRY.FRY_USUCRI	" + CRLF
cFRYQry += " ,FRY.FRY_URNOME 	" + CRLF
cFRYQry += " ,FRY.FRY_STATUS	" + CRLF
cFRYQry += " ,FRY.FRY_MODELO	" + CRLF
cFRYQry += " ,FRY.FRY_SITUAC	" + CRLF
cFRYQry += " ,FRY.FRY_VERSAO	" + CRLF
cFRYQry += " ,FRY.FRY_SITBRD	" + CRLF
cFRYQry += " ,FRY.FRY_RECPAG	" + CRLF
cFRYQry += " FROM " + RetSqlName("FRY") + " FRY " + CRLF
cFRYQry += " WHERE FRY.D_E_L_E_T_ = ' ' " + CRLF
cFRYQry += " AND FRY.FRY_DATA BETWEEN '" + DTOS(dIniBor) + "' AND '" + DTOS(dFimBor) + "' " + CRLF
If nOperation == MODEL_OPERATION_INSERT
	cFRYQry += " AND FRY.FRY_STATUS = '1' " + CRLF
EndIf
cFRYQry += " AND FRY.FRY_RECPAG = 'P' " + CRLF
cFRYQry += " AND FRY.FRY_SITBRD = '1' " + CRLF

If Len(aSelFil) > 0
	cFRYQry += "AND FRY.FRY_FILIAL " + GetRngFil( aSelFil, "FRY" ) + " " + CRLF		
Else	
	cFRYQry += "AND FRY.FRY_FILIAL = '" + FWxFilial("FRY") + "' " + CRLF
EndIf

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cFRYQry),cFRYAls,.T.,.T.)
TcSetField(cFRYAls,'FRY_DATA','D')

While (cFRYAls)->(!Eof())
	If !lEmpty
		oFRYMdl:AddLine()
	EndIf
	
	If nOperation <> MODEL_OPERATION_INSERT
		oFRYMdl:SetValue("OK",.T.)
	EndIf
	
	If (cFRYAls)->FRY_STATUS == "1" 
		oFRYMdl:SetValue("COR","BR_AMARELO")
	ElseIf (cFRYAls)->FRY_STATUS == "2"
		oFRYMdl:SetValue("COR","BR_VERDE")
	EndIf
	
	oFRYMdl:SetValue("FRY_RECPAG"	,(cFRYAls)->FRY_RECPAG)
	oFRYMdl:SetValue("FRY_SITBRD"	,(cFRYAls)->FRY_SITBRD)	
	oFRYMdl:SetValue("FRY_STATUS"	,(cFRYAls)->FRY_STATUS)	
	oFRYMdl:SetValue("FRY_VERSAO"	,(cFRYAls)->FRY_VERSAO)
	oFRYMdl:SetValue("FRY_SITUAC"	,(cFRYAls)->FRY_SITUAC)
	oFRYMdl:SetValue("FRY_BORDER"	,(cFRYAls)->FRY_BORDER)
	oFRYMdl:SetValue("FRY_MODELO"	,(cFRYAls)->FRY_MODELO)
	oFRYMdl:SetValue("FRY_BANCO"	,(cFRYAls)->FRY_BANCO )
	oFRYMdl:SetValue("FRY_AGENCI"	,(cFRYAls)->FRY_AGENCI)
	oFRYMdl:SetValue("FRY_DVAGE"	,(cFRYAls)->FRY_DVAGE)
	oFRYMdl:SetValue("FRY_CONTA"	,(cFRYAls)->FRY_BORDER)
	oFRYMdl:SetValue("FRY_DVCTA"	,(cFRYAls)->FRY_DVCTA)
	oFRYMdl:SetValue("FRY_DATA"		,(cFRYAls)->FRY_DATA)
	oFRYMdl:SetValue("FRY_TIPOPG"	,(cFRYAls)->FRY_TIPOPG)
	oFRYMdl:SetValue("FRY_TOTAL"	,(cFRYAls)->FRY_TOTAL)
	oFRYMdl:SetValue("FRY_USUCRI"	,(cFRYAls)->FRY_USUCRI)
	oFRYMdl:SetValue("FRY_URNOME"	,(cFRYAls)->FRY_URNOME)
	
	(cFRYAls)->(DbSkip())
EndDo

DbCloseArea(cFRYAls)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F785FltAP
Construção de Browse de Consulta Padrão do tipo Especifíca 
Aprovadores x Papeis
@return lRet - Retorna se o campo onde a consulta padrão foi chamada será preecnhido.

@author Mauricio Pequim Jr
@since 26/05/2015
@version 12.1.6
/*/
//-------------------------------------------------------------------
Function F785FltAP()

Local oMdl           := FWModelActive()
Local lRet           := .T.
Local oBrowse        := Nil
Local cNEAls         := GetNextAlias()
Local nSuperior      := 0
Local nEsquerda      := 0
Local nInferior      := 0
Local nDireita       := 0
Local oDlgTela       := Nil
Local cNEQry         := ""
Local cCodPapel      := oMdl:GetModel("ITEMAPV"):GetValue("FWK_PAPEL")
Local cCpoFonR       := "FWK_CODAPR"

/*
* Definição do índice da Consulta Padrão
*/
Local aIndex	:= {"FRX_USER"}
Local aSeek		:= {{ STR0022, {{"","C",15,0,STR0022,,}} }} //"Gestor"#"Gestor"

cRet785F3 := ""

If EMPTY(cCodPapel)
     Help(" ",1,"APROVXPAPEL",,STR0021,3,1)//"Para selecionar um aprovador é necessário que seja informado o código do papel"
     lRet := .F.
Else
     cNEQry := " SELECT " + CRLF
     cNEqRY += " FRX.FRX_FILIAL, " + CRLF
     cNEQry += " FRX.FRX_USER, " + CRLF
     cNEQry += " FRX.FRX_NOME, " + CRLF
     cNEQry += " FRX.FRX_CODGES " + CRLF
     cNEQry += " FROM "  + RetSqlName("FRX") + " FRX " + CRLF
     cNEQry += " WHERE " + RetSqlCond("FRX") + CRLF
     cNEQry += " AND FRX.FRX_CODIGO = '" + cCodPapel + "' " + CRLF
     cNEQry += " ORDER BY FRX.FRX_FILIAL, FRX.FRX_USER "
     
     nSuperior := 0
     nEsquerda := 0
     nInferior := 460
     nDireita  := 800
     
     DEFINE MSDIALOG oDlgTela TITLE STR0023 FROM nSuperior,nEsquerda TO nInferior,nDireita PIXEL // "Gestores x Papeis"
   
     oBrowse := FWFormBrowse():New()
     oBrowse:SetDescription(STR0023) // "Gestores x Papeis"
     oBrowse:SetAlias(cNEAls)
     oBrowse:SetDataQuery()
     oBrowse:SetQuery(cNEQry)
     oBrowse:SetOwner(oDlgTela)
     oBrowse:SetDoubleClick({ || cRet785F3 := (oBrowse:Alias())->FRX_USER, oDlgTela:End()})
     oBrowse:AddButton(STR0024, {|| cRet785F3 := (oBrowse:Alias())->FRX_USER, oDlgTela:End() },,2 ) // "Confirmar"
     oBrowse:AddButton(STR0025, {|| cRet785F3 := "", lRet := .F., oDlgTela:End() } ,, 2 ) // "Cancelar"
     oBrowse:DisableDetails()
     oBrowse:SetQueryIndex(aIndex)
     oBrowse:SetSeek({||.T.},aSeek)
     
     ADD COLUMN oColumn DATA { ||  FRX_FILIAL 			} TITLE STR0026 SIZE 15 OF oBrowse //"Filial"
     ADD COLUMN oColumn DATA { ||  FRX_USER				} TITLE STR0027 SIZE 15 OF oBrowse //"Código"
     ADD COLUMN oColumn DATA { ||  UsrFullName(FRX_USER)} TITLE STR0028 SIZE 17 OF oBrowse //"Nome"

     oBrowse:Activate()
     ACTIVATE MSDIALOG oDlgTela CENTERED
     
EndIf
Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} F785RetAP
Retorna ao código do Gestor escolhido para o papel na aprovação

@return cRet785F3 - Retorno da consulta padrão de Gestor x Papel
@author Maurício Pequim Jr
@since 26/05/2015
@version 12.1.6
/*/
//-------------------------------------------------------------------

Function F785RetAP()
Return( cRet785F3 )

//-------------------------------------------------------------------
/*/{Protheus.doc} F785Grava
Função para gravação dos dados modelo de dados da solicitação de aprovação de borderô de pagamento.

@return lRet Retorno se a gravação do modelo de dados foi bem sucedida.
@author Marylly Araújo Silva
@since 18/06/2015
@version 12.1.6
@param oModel Objeto do modelo de dados da rotina de solicitação de aprovação de borderô de pagamento
/*/
//-------------------------------------------------------------------

Function F785Grava(oModel)
Local lRet			:= .T.
Local oFWJMdl		:= oModel:GetModel("CABSOL")
Local oFRYMdl		:= oModel:GetModel("CABBOR")
Local oFWKMdl		:= oModel:GetModel("ITEMAPV")
Local nFRY			:= 1
Local nFWK			:= 1
Local aSaveLines	:= {}
Local nOperation	:= oModel:GetOperation()
Local nTamProc		:= TamSX3("FRY_PROAPR")[1]
Local cFRYFil		:= FWxFilial("FRY")
Local cIdCV8		:= ""

ProcLogIni( {}, "SOLAPR" + CVALTOCHAR(VAL(oFWJMdl:GetValue("FWJ_CODIGO"))), "SOLAPR" + CVALTOCHAR(Val(oFWJMdl:GetValue("FWJ_CODIGO"))), @cIdCV8 )

If nOperation == MODEL_OPERATION_INSERT
	aSaveLines	:= FWSaveRows()
	//Registro no log a gravação/alteração do registro do documento hábil
	ProcLogAtu( "MENSAGEM",STR0001, STR0029 + oFWJMdl:GetValue("FWJ_CODIGO"), , .T. ) // "Inclusão do Processo de Solicitação de Aprovação de Borderô nº: "
	For nFRY := 1 To oFRYMdl:Length()
		oFRYMdl:GoLine(nFRY)
		lRet := F785VinBor(cFRYFil + oFRYMdl:GetValue("FRY_BORDER",nFRY) + oFRYMdl:GetValue("FRY_VERSAO",nFRY),oFWJMdl:GetValue("FWJ_CODIGO"))
	Next nFRY
	FWRestRows( aSaveLines )
ElseIf nOperation == MODEL_OPERATION_UPDATE .AND. __nOper == 6 // Cancelamento
	ProcLogAtu( "MENSAGEM",STR0030, STR0031 + oFWJMdl:GetValue("FWJ_CODIGO"), , .T. ) //"Cancelamento de Solicitação de Aprovação de Borderô de Pagamento" //"Cancelamento do Processo de Solicitação de Aprovação de Borderô nº: "
	oFWJMdl:SetValue("FWJ_STATUS","4")
	
	For nFRY := 1 To oFRYMdl:Length()
		ProcLogAtu( "MENSAGEM",STR0030, STR0032 + oFRYMdl:GetValue("FRY_BORDER",nFRY), , .T. ) //"Cancelamento de Solicitação de Aprovação de Borderô de Pagamento" // "Liberação do Borderô de Pagamento nº: "
		oFRYMdl:GoLine(nFRY)
		oFRYMdl:SetValue("FRY_PROAPR"	,Space(nTamProc))
		oFRYMdl:SetValue("FRY_USUSOL"	,"")
		oFRYMdl:SetValue("FRY_STATUS"	,"2")
	Next nFRY
EndIf

If __nOper <> 6 .AND. (nOperation == MODEL_OPERATION_UPDATE .OR. nOperation == MODEL_OPERATION_INSERT)
	ProcLogAtu( "MENSAGEM",STR0033, STR0047, , .T. ) // "Atualização de Solicitação de Aprovação de Borderô de Pagamento"
	For nFWK := 1 To oFWKMdl:Length()
		oFWKMdl:GoLine(nFWK)
		If nOperation == MODEL_OPERATION_UPDATE
			If oFWKMdl:IsFieldUpdated("FWK_STATUS",nFWK)
				ProcLogAtu( "MENSAGEM",STR0033, oFWKMdl:GetValue("FWK_CODAPR",nFWK) + " - " + AllTrim(UsrFullName(oFWKMdl:GetValue("FWK_CODAPR",nFWK))) + STR0045 + F785DscSt(oFWKMdl:GetValue("FWK_STATUS",nFWK)) + "' ", , .T. ) //"Atualização de Solicitação de Aprovação de Borderô de Pagamento" // " atualizado para '"
			ElseIf oFWKMdl:IsInserted(nFWK)
				ProcLogAtu( "MENSAGEM",STR0033, oFWKMdl:GetValue("FWK_CODAPR",nFWK) + " - " + AllTrim(UsrFullName(oFWKMdl:GetValue("FWK_CODAPR",nFWK))) + STR0046, , .T. ) //"Atualização de Solicitação de Aprovação de Borderô de Pagamento" // " incluído com aprovador."
			EndIf
		ElseIf nOperation == MODEL_OPERATION_INSERT
			ProcLogAtu( "MENSAGEM",STR0033, oFWKMdl:GetValue("FWK_CODAPR",nFWK) + " - " + AllTrim(UsrFullName(oFWKMdl:GetValue("FWK_CODAPR",nFWK))) + STR0046, , .T. ) //"Atualização de Solicitação de Aprovação de Borderô de Pagamento" // " incluído com aprovador."
		EndIf
	Next nFWK	
EndIf

lRet := FWFormCommit(oModel)

If lRet .AND. nOperation == MODEL_OPERATION_UPDATE .AND. __nOper == 6 // Cancelamento
	lRet := F785LibBor(oFWJMdl:GetValue("FWJ_CODIGO"))
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F785Cancel
Função para efetuar o cancelamento da Solicitação da Aprovação de Borderô de Pagamento

@author Marylly Araújo Silva
@since 22/06/2015
@version 12.1.6
/*/
//-------------------------------------------------------------------

Function F785Cancel()

__nOper := 6

FWExecView(STR0030,; // "Cancelamento de Solicitação de Aprovação de Borderô de Pagamento"
			'FINA785',;
			MODEL_OPERATION_UPDATE,;
			/*oDlg*/,;
			{ || .T. },;
			/*bOk*/,;
			/*nPercReducao*/,;
			/*aEnableButtons*/,;
			/*bCancel*/,;
			/*cOperatId*/,;
			/*cToolBar*/,;
			/*oModel*/)
			
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} F785VldPre
Função para validação do registro no momento de Manutenção ou Cancelamento da Solicitação de Aprovação de Borderô de Pagamento

@return lRet Retorno se é possível efetuar a manutenção ou cancelamento do registro.
@author Marylly Araújo Silva
@since 22/06/2015
@version 12.1.6
@param oModel Objeto do modelo de dados da rotina de solicitação de aprovação de borderô de pagamento
/*/
//-------------------------------------------------------------------
Function F785VldPre(oModel)
Local lRet			:= .T.
Local nOperation	:= oModel:GetOperation()

If FWJ->FWJ_STATUS != "1" .AND. __nOper == 6
	Help(" ",1,"SOLAPRCAN",,STR0034,3,1) //"Solicitação de Aprovação não poder ser cancelada."
	lRet := .F.
ElseIf FWJ->FWJ_STATUS $ "2,3,4" .AND. nOperation <> MODEL_OPERATION_INSERT
	Help(" ",1,"SOLAPRMAN",,STR0035,3,1) //"Solicitação de Aprovação não poder ser cancelada."
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F785LibBor
Função para liberação de borderôs no cancelamento da Solicitação de Aprovação de Borderô de Pagamento

@return lRet Retorno se os borderôs foram liberados da solicitação da aprovação de borderô de pagamento no cancelamento.
@author Marylly Araújo Silva
@since 22/06/2015
@version 12.1.6
@param cCodProc Código de identificação do processo de solicitação da aprovação de borderô de pagamento.
/*/
//-------------------------------------------------------------------
Function F785LibBor(cCodProc)
Local lRet		:= .T.
Local cFRYQry	:= ""
Local cFRYAls	:= GetNextAlias()
Local aFRYArea	:= {}
Local aArea		:= GetArea()

DbSelectArea("FRY")
aFRYArea := FRY->(GetArea())

cFRYQry := " SELECT " + CRLF
cFRYQry += " FRY.R_E_C_N_O_ RECNO " + CRLF
cFRYQry += " FROM " + RetSqlName("FRY") + " FRY " + CRLF
cFRYQry += " WHERE " + RetSqlCond("FRY") + CRLF
cFRYQry += " AND FRY.FRY_PROAPR = '" + cCodProc + "' "

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cFRYQry),cFRYAls,.T.,.T.)

While (cFRYAls)->(!Eof())
	If FRY->(DbGoTo((cFRYAls)->RECNO))
		FRY->(RecLock("FRY",.F.))
		FRY->FRY_PROAPR := ""
		FRY->FRY_USUSOL := ""
		FRY->FRY_STATUS := "1"
		FRY->(MsUnLock())
	EndIf
	(cFRYAls)->(DbSkip())
EndDo

RestArea(aArea)
RestArea(aFRYArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} F785VinBor
Função para vinculação de borderôs na Solicitação de Aprovação de Borderô de Pagamento

@return lRet Retorno se os borderôs foram liberados da solicitação da aprovação de borderô de pagamento no cancelamento.
@author Marylly Araújo Silva
@since 22/06/2015
@version 12.1.6
@param cCodProc Código de identificação do processo de solicitação da aprovação de borderô de pagamento.
/*/
//-------------------------------------------------------------------

Function F785VinBor(cChvBor,cProc)
Local lRet		:= .T.
Local aArea		:= GetArea()
Local aFRYArea	:= FRY->(GetArea())

If FRY->(DbSeek(cChvBor))
	FRY->(RecLock("FRY",.F.))
	FRY->FRY_PROAPR := cProc
	FRY->FRY_USUSOL := AllTrim(RetCodUsr())
	FRY->FRY_STATUS := "2"
	FRY->(MsUnLock())
	ProcLogAtu( "MENSAGEM", STR0001, STR0036 + FRY->FRY_BORDER, , .T. ) // "Inclusão do Borderô n°: " 
EndIf

RestArea(aArea)
RestArea(aFRYArea)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F785LOG

Função de consulta do log de processamento do documento hábil.

@author marylly.araujo
@since 23/06/2015
@version 12.1.6
/*/
//-------------------------------------------------------------------
Function F785LOG()

ProcLogView( cFilAnt, "SOLAPR" + CVALTOCHAR(VAL(FWJ->FWJ_CODIGO)), "SOLAPR" + CVALTOCHAR(VAL(FWJ->FWJ_CODIGO) ) )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} F785Vld
Função para validação dos dados na gravação dos dados da Solicitação ou Manutenção da Solicitação de Aprovação de Borderô de Pagamento

@return lRet Retorno se é possível efetuar confirma a gravação dos dados.
@author Marylly Araújo Silva
@since 23/06/2015
@version 12.1.6
@param oModel Objeto do modelo de dados da rotina de solicitação de aprovação de borderô de pagamento
/*/
//-------------------------------------------------------------------

Function F785Vld(oModel)
Local lRet		:= .T.
Local aPapeis	:= {}
Local aPapPrenc	:= {}
Local oMdlFRY	:= oModel:GetModel("CABBOR")
Local oMdlFWK	:= oModel:GetModel("ITEMAPV")
Local nFRY		:= 0
Local nFWK		:= 0
Local aSaveLines:= FWSaveRows()
Local nPosPapel	:= 0
Local cFRWFil	:= FWxFilial("FRW")

lRet := .F.
For nFRY := 1 To oMdlFRY:Length()
	If (lRet := oMdlFRY:GetValue("OK",nFRY))
		Exit
	EndIf
Next nFRY

If !lRet
	Help(" ",1,"VLDSOLAPR",,STR0049,3,1) //"É necessário selecionar pelo um borderô de pagamento."
EndIf

If lRet
	For nFWK := 1 To oMdlFWK:Length()
		If (nPosPapel := aScan(aPapeis,{|cPapel| cPapel[1] == oMdlFWK:GetValue("FWK_PAPEL",nFWK) .AND. cPapel[2] } )) > 0
			Aadd(aPapeis,{oMdlFWK:GetValue("FWK_PAPEL",nFWK),.F.})
		EndIf
				
		If (nPosPapel := aScan(aPapPrenc,{|aPapel| aPapel[1] + aPapel[2] == oMdlFWK:GetValue("FWK_PAPEL",nFWK) + oMdlFWK:GetValue("FWK_STATUS",nFWK)} ) ) > 0
			aPapPrenc[nPosPapel][3] += 1
		Else
			Aadd(aPapPrenc,{oMdlFWK:GetValue("FWK_PAPEL",nFWK),oMdlFWK:GetValue("FWK_STATUS",nFWK),1})
		EndIf
	Next nFWK

	For nFWK := 1 To Len(aPapPrenc)
		If aPapPrenc[nFWK][2] == "1"
			If aPapPrenc[nFWK][3] > 1
				lRet := .F.
				Help(" ",1,"VLDSOLAPR",,STR0037 + POSICIONE('FRW', 1, cFRWFil + aPapPrenc[nFWK][1] , 'FRW_DESCR') + STR0038,3,1) //"Para o Papel '"//"' é possível informar somente um aprovador 'Ativo'."
				Exit
			EndIf
		EndIf
	Next nFWK
EndIf

If lRet
	For nFWK := 1 To Len(aPapeis)
		If aScan(aPapPrenc,{|aPapel| aPapel[1] + aPapel[2] == aPapeis[nFWK][1] + "1" .AND. !aPapeis[nFWK][2]}) == 0
			lRet := .F.
			Help(" ",1,"VLDSOLAPR",,STR0037 + POSICIONE('FRW', 1, cFRWFil + aPapPrenc[nFWK][1] , 'FRW_DESCR') + STR0039,3,1) //"Para o Papel '"//"' é obrigatório informar um aprovador como 'Ativo'."
			Exit
		EndIf
	Next nFWK
EndIf

FWRestRows( aSaveLines )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F785UsrVld
Função para validação do usuário preenchido no grid de aprovadores.

@return lRet Retorno se é possível efetuar confirma a gravação dos dados.
@author Marylly Araújo Silva
@since 23/06/2015
@version 12.1.6s
/*/
//-------------------------------------------------------------------

Function F785UsrVld()
Local lRet		:= .T.
Local oModel	:= FWModelActive()
Local oMdlFWK	:= oModel:GetModel("ITEMAPV")
Local cFRXAls	:= GetNextAlias()
Local cFRXQry	:= ""
Local cCpoVld	:= AllTrim(SUBSTR(ReadVar(),4))
Local cCpoVlr	:= M->&(cCpoVld)
Local nAtGrid	:= oMdlFWK:GetLine()
Local cFRWFil	:= FWXFilial("FRW")
Local aSaveLines:= FWSaveRows()

If !EMPTY(cCpoVlr)
	If UsrExist(cCpoVlr)
		cFRXQry := " SELECT 1 " + CRLF
		cFRXQry += " FROM "  + RetSqlName("FRX") + " FRX " + CRLF
		cFRXQry += " WHERE " + RetSqlCond("FRX") + CRLF
		cFRXQry += " AND FRX.FRX_CODIGO = '" + oMdlFWK:GetValue("FWK_PAPEL",nAtGrid) + "' " + CRLF 
		cFRXQry += " AND FRX.FRX_USER = '" + cCpoVlr + "' "
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cFRXQry),cFRXAls,.T.,.T.)
		
		lRet := (cFRXAls)->(!Eof())
		
		If !lRet
			Help(" ",1,"VLDSOLAPR",,CRLF + STR0040 + cCpoVlr + " - " + AllTrim(USRFULLNAME(cCpoVlr)) + CRLF +;
			STR0041 + CRLF + POSICIONE('FRW', 1, cFRWFil + oMdlFWK:GetValue("FWK_PAPEL",nAtGrid), 'FRW_DESCR') + "'." + CRLF +;
			STR0042,3,1) // "Usuário: " // " não desempenha o papel: '" // "Reveja o cadastro de papéis ou informe outro usuário."
		EndIf
		
		If oMdlFWK:SeekLine({{"FWK_CODAPR",cCpoVlr},{"FWK_STATUS","1"}},.F.) .AND. oMdlFWK:GetLine() <> nAtGrid
			Help(" ",1,"VLDSOLAPR",,CRLF + STR0040 + cCpoVlr + " - " + AllTrim(USRFULLNAME(cCpoVlr)) + CRLF +;
			STR0043 + CRLF + STR0044,3,1) //"Usuário: " //" já informado como aprovador." //"Informe outro usuário."
			lRet := .F.
		EndIf
	Else
		Help(" ",1,"VLDSOLAPR",,CRLF + STR0040 + cCpoVlr + " não existente.",3,1) //"Usuário: " //" não existente."
		lRet := .F.
	EndIf
EndIf

FWRestRows( aSaveLines )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F785DscSt
Retorna a descrição da situação do aprovador

@return cDesc - Descrição da Situação do Aprovador
@author Marylly Araújo Silva
@since 24/06/2015
@version 12.1.6
@param cSituacao Situação do Aprovador 
/*/
//-------------------------------------------------------------------

Function F785DscSt(cSituacao)
Local cDescr := ""

If cSituacao == "1"
	cDescr := "Ativo"
ElseIf cSituacao == "2"
	cDescr := "Substituído"
ElseIf cSituacao == "3"
	cDescr := "Desativado"
EndIf

Return( cDescr )
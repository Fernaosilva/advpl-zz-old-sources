#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'FWEDITPANEL.CH'
#INCLUDE 'FINA027.CH'
//-------------------------------------------------------------------
/*/{Protheus.doc} FINA027()
Cadastro de retenções previas de INSS


@author Rodolfo Novaes de Sousa
@since 18/03/2015
@version P12.1.4
/*/
//-------------------------------------------------------------------
Function FINA027()
Local oBrowse

cCadastro := If(Type("cCadastro")== "U","",cCadastro) 

oBrowse := FWmBrowse():New()
oBrowse:SetAlias( 'FJW' )
oBrowse:SetDescription( STR0001 ) //"Retenções Prévias de INSS"
oBrowse:Activate()


Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Função responsavel pelo menu da rotina de retenções previas de INSS

@author Rodolfo Novaes de Sousa
@since 18/03/2015
@version P12.1.4
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002,	'VIEWDEF.FINA027', 0, 2, 0, NIL } )	//"Visualizar"
aAdd( aRotina, { STR0003,	'VIEWDEF.FINA027', 0, 3, 0, NIL } )	//"Incluir"
aAdd( aRotina, { STR0004,	'VIEWDEF.FINA027', 0, 4, 0, NIL } )	//"Alterar"
aAdd( aRotina, { STR0005,	'VIEWDEF.FINA027', 0, 5, 0, NIL } )	//"Excluir"
aAdd( aRotina, { STR0006,	'F027Recor()', 0, 6, 0, NIL } )			//"Recorrente"


Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Função responsavel pelo modelo de dados da rotina de retenções 
previas de INSS

@author Rodolfo Novaes de Sousa
@since 18/03/2015
@version P12.1.4
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruFJW := EstrFJW()
Local oStruFLX := FWFormStruct( 1, 'FLX', /*bAvalCampo*/, /*lViewUsado*/ )
Local oModel

oModel := MPFormModel():New( 'FINA027',  , { |oModel| ValPos( oModel ) } ,  , /*bCancel*/ )

oModel:AddFields( 'FJWMASTER', /*cOwner*/, oStruFJW )
oModel:AddGrid( 'FLXDETAIL', 'FJWMASTER', oStruFLX, { |oModel| VLnPre( oModel ) }/*LinaPre*/ , { |oModel| VLnPos( oModel ) }/*bLinePost*/,/*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

oModel:SetPrimaryKey( { "FJW_FILIAL", "FJW_FORNEC","FJW_LOJA" } )

oModel:SetRelation( 'FLXDETAIL', { { 'FLX_FILIAL', 'xFilial( "FLX" ) ' } , { 'FLX_FORNEC', 'FJW_FORNEC' }, { 'FLX_LOJA', 'FJW_LOJA' } } , FLX->( IndexKey( 1 ) ) )

oModel:GetModel( 'FLXDETAIL' ):SetUniqueLine( { 'FLX_FILIAL', 'FLX_FORNEC','FLX_LOJA','FLX_ITEM' } )
oModel:GetModel( 'FLXDETAIL' ):SetUseOldGrid( .T. )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Função responsavel pela View da rotina de retenções previas de INSS

@author Rodolfo Novaes de Sousa
@since 18/03/2015
@version P12.1.4
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oView
Local oModel   := FWLoadModel( 'FINA027' )
// Cria a estrutura a ser usada na View
Local oStruFJW := FWFormStruct( 2, 'FJW' )
Local oStruFLX := FWFormStruct( 2, 'FLX',{ |x| !ALLTRIM(x) $ 'FLX_FORNEC,FLX_LOJA,FLX_NOME'})
Local nOperation := 0

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_FJW', oStruFJW, 'FJWMASTER' )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  'VIEW_FLX', oStruFLX, 'FLXDETAIL' )

oView:AddIncrementField( 'VIEW_FLX', 'FLX_ITEM' )

oStruFJW:SetProperty( 'FJW_NOME' , MVC_VIEW_CANCHANGE ,.F.)

// Criar "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'EMCIMA' , 15 )
oView:CreateHorizontalBox( 'EMBAIXO', 85 )

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_FJW', 'EMCIMA'   )
oView:SetOwnerView( 'VIEW_FLX', 'EMBAIXO'  )


Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} EstrFJW

Estrutura de dados para armazenar no modelo dos campos 
Cabeçalho das Previas de INSS

@author pequim
@since 08/04/2015
@version 12.1.5
@return oStruct Objeto do tipo FWFormStruct com as definições de estrutura de interface
/*/
//-------------------------------------------------------------------
Static Function EstrFJW()

Local oStruFJW := FWFormStruct( 1, 'FJW', /*bAvalCampo*/, /*lViewUsado*/ )

oStruFJW:SetProperty('FJW_NOME'  , MODEL_FIELD_INIT, FWBuildFeature( STRUCT_FEATURE_INIPAD, "IIF(!INCLUI,Posicione('SA2',1,xFilial('SA2')+FJW->(FJW_FORNEC+FJW_LOJA),'A2_NOME'),'')" ) )

oStruFJW:AddTrigger('FJW_FORNEC','FJW_NOME',  { || .T.}/*bPre*/,{ |oModel| F027GatFor()})
oStruFJW:AddTrigger('FJW_FORNEC','FJW_LOJA',  { || .T.}/*bPre*/,{ |oModel| GatForn("E2_LOJA")}) 	
oStruFJW:AddTrigger('FJW_LOJA'  ,'FJW_NOME',  { || .T.}/*bPre*/,{ |oModel| F027GatFor()})

Return oStruFJW


//-------------------------------------------------------------------
/*/{Protheus.doc} ValPos()
Validação Tudo OK
- valida se o periodo ja possui retenções previas de INSS no periodo e confirma inclusão

@author Rodolfo Novaes de Sousa
@since 18/03/2015
@version P12.1.4
/*/
//-------------------------------------------------------------------
Static Function ValPos()
Local oModel	:= FWModelActive()
Local nOperation := oModel:GetOperation()
Local lOk			:= .F.
Local lRet			:= .F.

IF nOperation == 3 

	aAreaFJW := FJW->( GetArea() )
	cTmp    := GetNextAlias()
	cQuery  := ""
	cQuery  += "SELECT  * FROM " + RetSqlName( 'FJW' ) + " FJW "
 	cQuery  += "WHERE FJW_FILIAL = '" + xFilial('FJW') +"'
 	cQuery  += "AND FJW_FORNEC = '" + FwFldGet( 'FJW_FORNEC' ) + "' "
	cQuery  += "AND FJW_LOJA = '" + FwFldGet( 'FJW_LOJA' ) + "' "
	cQuery  += "AND D_E_L_E_T_ = ' '"
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .F., .T. )	
	lRet := (cTmp)->( !EOF() )

	(cTmp)->( dbCloseArea() )	

	RestArea( aAreaFJW )
	
	If lRet
		lOk := .F.
		oModel:SetErrorMessage('FJWMASTER', , 'FJWMASTER', , ,STR0007, STR0008, , )//"Registro ja existente na tabela FJW!", "Escolha a opção Alterar e inclua um registro."
	else
		lOk := .T.
	EndIf
	
	if lOk
		lRet := F027VerFLX()
	
		If lRet
			lOk := MSGYESNO( STR0009, STR0010 )//"Periodo já possui retenções de INSS e os mesmos não serão recalculados, confirma a inclusão?", "Inclusão"
		else
			lOk := .T.
		EndIf
	EndIf

EndIF

if nOperation == 4
	lOk := .T.
EndIf

if nOperation == 5
	If F027VerFLX()
		oModel:SetErrorMessage('FJWMASTER', , 'FJWMASTER', , ,STR0011 ,  , , )//"Periodo já possui retenções de INSS e os mesmo não poderaá ser excluido!"
		lOk := .F.
	else
		lOk := .T.
	EndIf

endif
oModel	 := Nil

Return lOk


//-------------------------------------------------------------------
/*/{Protheus.doc} VLnPre()
Pré validação da grid
- bloqueia alteração de grid 


@author Rodolfo Novaes de Sousa
@since 18/03/2015
@version P12.1.4
/*/
//-------------------------------------------------------------------
Static Function VLnPre(oModel)
Local lOk			:= .T.
Local nAltPrin := SUPERGETMV('MV_ALTPRIN', .F., 2)
Local nOperation := oModel:GetOperation()
Local cDtIni		:= ''
Local cDtFim		:= ''
Local oModel := FWModelActive()
Local oAuxFLX := oModel:GetModel('FLXDETAIL')


if nOperation == 4
	If (!F027VerFLX() .OR. oAuxFLX:IsInserted( oAuxFLX:GetLine() )) .and. nAltPrin == '1' 
		lOk := .T.
	else
		lOk	:= .F.
		oModel:SetErrorMessage('FJWMASTER', , , , ,STR0012, , , )//"Não é permitido alterar os registros ja incluidos!"
	EndIf
EndIf

Return lOk


//-------------------------------------------------------------------
/*/{Protheus.doc} VLnPos()
pós validação da grid
- verifica na inclusão de uma linha nova, se a inclusao é em um mes 
	anterior ao corrente 
- impede que seja excluido uma linha caso exista retenção no periodo
- verifica se o periodo de retenção é valido
@author Rodolfo Novaes de Sousa
@since 18/03/2015
@version P12.1.4
/*/
//-------------------------------------------------------------------
Static Function VLnPos(oModel)
Local lOk			:= .T.
Local cDtBase		:= ''
Local cDtIni		:= ''
Local oModel := FWModelActive()
Local nOperation := oModel:GetOperation()
Local oAuxFLX  := oModel:GetModel('FLXDETAIL')


if nOperation == 4
	If oAuxFLX:IsInserted( oAuxFLX:GetLine() ) .or. !F027VerFLX()
	
		cDtBase := SUBSTR(Dtos(date()),1,6)
		cDtIni	 := SUBSTR(Dtos(oAuxFLX:GetValue('FLX_DTINI',oAuxFLX:GetLine())),1,6)
		
		If Val(cDtIni) < Val(cDtBase)
			lOk := .F.
			oModel:SetErrorMessage('FJWMASTER', , , , ,STR0013, , , )//"Não é possivel incluir uma retenção com o mes anterior ao corrente!"
		Else
			lOk := .T.
		EndIf
	else
		lOk	:= .F.
	EndIf
	
	If oAuxFLX:IsDeleted( oAuxFLX:GetLine() )
	
		If F027VerFLX()	  
			oModel:SetErrorMessage('FJWMASTER', , 'FJWMASTER', , ,STR0014, , , )//"Periodo já possui retenções de INSS e os mesmo não poderá ser excluido!"
			lOk := .F.
		Else
			lOk := .T.
		EndIf
	EndIf
	
	If lOk 
		lOk := ValData(oModel)
	endIf
	
	If lOk
		dbSelectArea('FLX')
		dbSetOrder(1)
		If ( dbSeek( xFilial( 'FLX' ) + FwFldGet( 'FLX_FORNEC' ) + FwFldGet( 'FLX_LOJA' ) + FwFldGet( 'FLX_ITEM' ) ) )
			lOk := MSGYESNO(STR0015 + FwFldGet( 'FLX_ITEM' ), STR0016)//"Registro ja existente na tabela de itens, Item :","Reg. Existente"
		EndIf
	EndIf
EndIf

oModel	 := Nil

Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} F027VerFLX()
Valida se no periodo informado existe retenção de INSS na SE2

@author Rodolfo Novaes de Sousa
@since 18/03/2015
@version P12.1.4
/*/
//-------------------------------------------------------------------
Static Function F027VerFLX()
	Local lRet := .F.

	aAreaSE2 := SE2->( GetArea() )
	cTmp    := GetNextAlias()
	cQuery  := ""
	cQuery  += "SELECT * FROM " + RetSqlName( 'SE2' ) + " SE2 "
 	cQuery  += "WHERE E2_FILIAL = '" + xFilial('SE2') +"'
 	cQuery  += "AND E2_FORNECE = '" + FwFldGet( 'FJW_FORNEC' ) + "' "
	cQuery  += "AND E2_LOJA = '" + FwFldGet( 'FLX_LOJA' ) + "' " 	
	cQuery  += "AND E2_EMISSAO >= '" + Dtos(FwFldGet( 'FLX_DTINI' )) + "' "
	cQuery  += "AND E2_EMISSAO <= '" + Dtos(FwFldGet( 'FLX_DTFIM' )) + "' "
	cQuery  += "AND E2_VRETINS > 0 "	
	cQuery  += "AND D_E_L_E_T_ = ' '"
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .F., .T. )	
	lRet := (cTmp)->( !EOF() )

	(cTmp)->( dbCloseArea() )	

	RestArea( aAreaSE2 )

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} ValData()
Valida se o periodo é valido

@author Rodolfo Novaes de Sousa
@since 18/03/2015
@version P12.1.4
/*/
//-------------------------------------------------------------------
Static Function ValData(oModel)
	local lRet := .F.
	Local oAuxFLX  := oModel:GetModel('FLXDETAIL')
	cDtIni := Dtos(oAuxFLX:GetValue('FLX_DTINI',oAuxFLX:GetLine()))
	cDtFim := Dtos(oAuxFLX:GetValue('FLX_DTFIM',oAuxFLX:GetLine()))
	If Val(cDtIni) > Val(cDtFim)
		oModel:SetErrorMessage('FLXDETAIL', , 'FLXDETAIL', , ,STR0017, STR0018, , )//"Periodo de retenção incorreto!", "Insira um periodo valido."
		lRet := .F.
	Else
		lRet := .T.
	EndIf
	
return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F027Recor()
Gravacao recorrente

@author Rodolfo Novaes de Sousa
@since 18/03/2015
@version P12.1.4
/*/
//-------------------------------------------------------------------
Function F027Recor()

	Local oProcesso	:= Nil
	Local bProcess 	:= {|oSelf|F027PRecorr(oSelf)}
	
	oProcesso := tNewProcess():New("FINA027",;
		STR0010 +" "+ STR0006,;//"Inclusão" + "Recorrente"
		bProcess,;
		STR0019,;//"Inclusão Recorrente de retenção de INSS"
		"FINA027")
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} F027PRecorr(oSelf)
Gravacao recorrente

@author Rodolfo Novaes de Sousa
@since 18/03/2015
@version P12.1.4
/*/
//-------------------------------------------------------------------
Function F027PRecorr(oSelf)
	local lRet := .F.
	local lExiste := .F.
	local nStatus  := Nil
	local cRet		:= ""
	local cItem	:= "000000"
	Local cLog 	:= ""
	local dDtIni
	local dDtFim
	local nMes		:= 0
	Local oModel	:= Nil
	Local oAuxFLX	:= Nil
	Local aParam	:= {}
	Local cItem	:= ''
	Local aErro	:= {}
	Local nI		:= 0
	Local oProcesso	:= Nil
	
	oModel   := FWLoadModel( 'FINA027' )
	oAuxFLX  := oModel:GetModel('FLXDETAIL')
		
	aAdd(aParam, {MV_PAR01, MV_PAR02, MV_PAR03, MV_PAR04, MV_PAR05, MV_PAR06, MV_PAR07, MV_PAR08, MV_PAR09, MV_PAR10})
			  
	if len(cvaltochar(aParam[1,3])) < 4
		MSGINFO (STR0020, STR0022)//"Favor inserir um ano valido.", "Erro"
		return .F.
	EndIf
	if len(cvaltochar(aParam[1,4])) < 1 .or. (aParam[1,4] < 1 .or. aParam[1,4] > 12)
		MSGINFO (STR0021, STR0022)//"Favor inserir um mes valido.", "Erro"
		return .F.
	EndIf
	
	if len(cvaltochar(aParam[1,5])) < 1 .or. (aParam[1,5] < 1 .or. aParam[1,5] > 12)
		MSGINFO (STR0021, STR0022)//"Favor inserir um mes valido.", "Erro"
		return .F.
	EndIf
	
	//verifica se ja existe registro na FJW
	dbselectarea("FJW")
	dbsetorder(1)
	aAreaFJW := FJW->( GetArea() )
	lExiste := ( dbSeek( xFilial( 'FJW' ) + aParam[1,1] + aParam[1,2] ) )

	If !lExiste
		//se não existir, seta operação para inclusão
		oModel:SetOperation(3)			
	else
		//se existir seta operação para "ALTERAÇÃO"	
		oModel:SetOperation(4)
	EndIf	
	
	oModel:Activate()
	oModel:GetModel('FJWMASTER')
			
	oModel:setValue('FJWMASTER' , 'FJW_FORNEC', aParam[1,1])
	oModel:setValue('FJWMASTER' , 'FJW_LOJA', aParam[1,2])
	oModel:setValue('FJWMASTER' , 'FJW_NOME' , Posicione("SA2",1,xFilial("SA2")+MV_PAR01+MV_PAR02,"A2_NOME"))
	
	
	nMes := aParam[1,4]
	nMesFim :=  aParam[1,5]
	
	if lExiste
		oAuxFLX:GoLine(oAuxFLX:Length())
		cItem :=  oAuxFLX:GetValue('FLX_ITEM')
	Else
		cItem := '000000'
	EndIf
	
	oSelf:SaveLog(STR0023)//"Log gravação recorrente"
	oSelf:SetRegua1(nMesFim - nMes)
	oSelf:IncRegua1( STR0024  + cValToChar( nI ))//"Processando..."
	
	//inclui na FLX os registros, 1 por mes 
	for nI := nMes to nMesFim
		oAuxFLX:AddLine()
		cItem  := Soma1(cItem)
		dDtIni := FirstDay(ctod("15/" + strzero(nI,2) +"/"+ cvaltochar(aParam[1,3])))
		dDtFim := LastDay(ctod("15/" + strzero(nI,2) +"/"+ cvaltochar(aParam[1,3])))
		
		oAuxFLX:SetValue( 'FLX_FORNEC' , aParam[1,1])
		oAuxFLX:LoadValue( 'FLX_LOJA' , aParam[1,2])
		oAuxFLX:SetValue( 'FLX_NOME' , Posicione("SA2",1,xFilial("SA2")+MV_PAR01+MV_PAR02,"A2_NOME"))
		oAuxFLX:SetValue( 'FLX_ITEM' , cItem)
		oAuxFLX:SetValue( 'FLX_DTINI' , dDtIni)
		oAuxFLX:SetValue( 'FLX_DTFIM' , dDtFim)
		oAuxFLX:SetValue( 'FLX_ENTIDA' , aParam[1,8])
		oAuxFLX:SetValue( 'FLX_TIPO' , cValToChar(aParam[1,9]))
		oAuxFLX:SetValue( 'FLX_CNPJ' , aParam[1,10])
		oAuxFLX:SetValue( 'FLX_BASE' , aParam[1,6])
		oAuxFLX:SetValue( 'FLX_INSS' , aParam[1,7])
	next nMes
	
	//Gravação do Modelo de Dados.
	If oModel:VldData()
		lRet := oModel:CommitData()
		MSGINFO(STR0025, STR0026)//"Processamento concluido com sucesso!" , "Ok"
		
	Else

		lRet := .F.
		For nI := 1 To 6
			cLog += oModel:GetErrorMessage( ) [nI] + " - "
		Next nZ
		If !Empty(cLog)
			oSelf:SaveLog(cLog)
		EndIf
		MSGINFO(STR0027, STR0022)//"Houve erros no processamento, favor verificar o log.", "Erro"
	Endif
	
return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F027GatFor()
Gatilho disparado dos campos FJW_FORNEC E FJW_LOJA 

@author Mauricio Pequim Jr
@since 09/04/2015
@version P12.1.4
/*/
//-------------------------------------------------------------------
Function F027GatFor()

Local oModel	:= FWModelActive()
Local oSubFWJ	:= oModel:GetModel("FJWMASTER")
Local cForn	:= oSubFWJ:GetValue("FJW_FORNEC","A2_NOME")
Local cLoja	:= oSubFWj:GetValue("FJW_LOJA","A2_LOJA")
Local cNome	:= ""

cLoja := IIF(Empty(cLoja),"",cLoja)

cNome := Posicione("SA2",1,xFilial("SA2")+cForn+cLoja,'A2_NOME')

Return cNome

//-------------------------------------------------------------------
/*/{Protheus.doc} F027VldCgc()
Validação do campo FLX_CGC 

@author Mauricio Pequim Jr
@since 09/04/2015
@version P12.1.4
/*/
//-------------------------------------------------------------------
Function F027VldCgc()

Local oModel	:= FWModelActive()
Local oSubFLX	:= oModel:GetModel("FLXDETAIL")
Local cTipo		:= oSubFLX:GetValue("FLX_TIPO")
Local lRet := .T.

If !Vazio()
	If cTipo == "1" .And. !(Len(AllTrim(M->FLX_CNPJ))==11)
		Help(" ",1,"CPFINVALID")
		lRet := .F.
	ElseIf cTipo == "2" .And. !(Len(AllTrim(M->FLX_CNPJ))==14)
		Help(" ",1,"CGC")
		lRet := .F.
	ElseIf !Cgc(M->FLX_CNPJ)
		lRet := .F.
	EndIf
Endif

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} F027PRINSS()
...

@author Lucas de Oliveira
@since 13/04/2015
@version P12.1.5
/*/
//-------------------------------------------------------------------
Function F027PRINSS(cFornece, cLoja, dEmissao, dVencRea)
Local nValor		:= 0
Local aArea		:= GetArea()
Local lFilInss	:= SuperGetMV("MV_FILINSS",.T.,.F.)
Local lVencto		:= SuperGetMv("MV_ACMINSS",.T.,"1") == "2"  //1 = Emissao, 2= Vencimento Real
Local lTodasFil	:= ExistBlock("F50TFINS")
Local nLastDay	:= 0
Local dDtSeek		:= CTOD("//")
Local nX			:= 0
Local dDataAcm	:= dEmissao

If !Empty(cFornece) .OR. !Empty(cLoja) .OR. !Empty(dEmissao) .OR. If(lVencto, !Empty(dVencRea), !Empty(dEmissao)) 
		
	cQuery := "SELECT SUM(FLX_INSS) NVALINSS FROM " + RetSQLname("FLX")
	cQuery += " WHERE "
	cQuery += "FLX_FORNEC = '"+ cFornece +"' AND "
	cQuery += "FLX_LOJA = '"+ cLoja +"' AND "
	cQuery += "FLX_INSS > 0 AND "
	
	If lVencto
		cQuery += "'"+ DTOS(dVencRea) +"' BETWEEN FLX_DTINI AND FLX_DTFIM AND "
	Else
		cQuery += "'"+ DTOS(dEmissao) +"' BETWEEN FLX_DTINI AND FLX_DTFIM AND "
	EndIf

	cQuery += "D_E_L_E_T_ <> '*' "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
	TcSetField("TRB","NVALINSS"  ,"N", 17,2)
	
	nValor := nValInss
	
	dbCloseArea()
		
	RestArea(aArea)
	
EndIf

Return nValor

//-------------------------------------------------------------------
/*/{Protheus.doc} FA027VLD()
Valid dos perguntes

@author Caique
@since 25/06/2015
@version P11.80
/*/
//-------------------------------------------------------------------
Function FA027VLD(nPerg)
Local cTipPes := IIF(MV_PAR09 == 1,"F","J")
Local cCNPJ	:= MV_PAR10
Local aArea     	:= GetArea()
Local aAreaSA2  	:= SA2->(GetArea())
Local lRetorno  	:= .T.

If !(Vazio())
	If nPerg == 1
		dbSelectArea("SA2")
		dbSetOrder(1)
		If	SA2->(MsSeek(xFilial("SA2")+MV_PAR01))
			MV_PAR02 := SA2->A2_LOJA
		Else
			lRetorno := .F.
		EndIf
	EndIf 
	If nPerg == 2
		dbSelectArea("SA2")
		dbSetOrder(1)
		If	!SA2->(MsSeek(xFilial("SA2")+MV_PAR01+MV_PAR02))
			lRetorno := .F.
		EndIf
	EndIf
	IF nPerg == 10 .And. Cgc(cCNPJ)
		If cTipPes == "F" .And. !(Len(AllTrim(cCNPJ))==11)
			Help(" ",1,"CPFINVALID")
			lRetorno := .F.
		ElseIf cTipPes == "J" .And. !(Len(AllTrim(cCNPJ))==14)
			Help(" ",1,"CGC")
			lRetorno := .F.
		EndIf			
	EndIf
EndIF

RestArea(aAreaSA2)
RestArea(aArea)
Return lRetorno


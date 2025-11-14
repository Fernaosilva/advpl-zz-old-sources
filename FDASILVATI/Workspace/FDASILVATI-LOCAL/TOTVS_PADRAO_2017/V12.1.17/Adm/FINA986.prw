#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'FINA986.CH'

Static _cXml986 := ""
Static _cAlias986 := ""
Static _nOPER := 0
Static lFKG_CALCUL := FKG->(ColumnPos("FKG_CALCUL")) > 0 
Static lFKF_ORIINS := FKF->(ColumnPos("FKF_ORIINS")) > 0
Static lSF2_CNO := SF2->(ColumnPos("F2_CNO")) > 0 .and. FKF->(ColumnPos("FKF_CNO")) > 0
Static lA2_CPRB := SA2->(ColumnPos("A2_CPRB")) > 0

//-------------------------------------------------------------------
/*/{Protheus.doc} FINA986 
Cadastro dos complemento do titulo. Tabelas FKF e FKG

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Function FINA986 (cAliasC)
Local cIdDoc := ""
Local cChave := ""
Local oModel
Local nOpc := 3

Local aEnableButtons := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,Nil},{.T.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}} //"Confirmar"###"Fechar"
		
_cAlias986 := cAliasC

If cAliasC == "SE1" // se veio do contas a receber
	
	If !INCLUI
		cChave := M->E1_FILIAL + "|" +  M->E1_PREFIXO + "|" + M->E1_NUM + "|" + M->E1_PARCELA + "|" + M->E1_TIPO + "|" +;
		M->E1_CLIENTE + "|" + M->E1_LOJA
		cIdDoc := FINGRVFK7(cAliasC, cChave)
		FKF->(DBSetOrder(1))
		If FKF->(DBSeek(xFilial("FKF") + cIdDoc ))
			If ALTERA
				nOpc := MODEL_OPERATION_UPDATE
			Else
				nOpc := MODEL_OPERATION_VIEW
			EndIf	 
		EndIf		
	EndIf
	
ElseIf  cAliasC == "SE2" // se veio do contas a pagar

	If !INCLUI
		cChave := M->E2_FILIAL + "|" +  M->E2_PREFIXO + "|" + M->E2_NUM + "|" + M->E2_PARCELA + "|" + M->E2_TIPO + "|" +;
		M->E2_FORNECE+ "|" + M->E2_LOJA
		cIdDoc := FINGRVFK7(cAliasC, cChave)
		FKF->(DBSetOrder(1))
		If FKF->(DBSeek(xFilial("FKF") + cIdDoc ))
			If ALTERA
				nOpc := MODEL_OPERATION_UPDATE
			Else
				nOpc := MODEL_OPERATION_VIEW
			EndIf	 

		EndIf		
	EndIf
EndIf	

_nOPER:= nOpc

If Valtype(_cXml986) == "C"  .and. !Empty(_cXml986)
	oModel := FwLoadModel("FINA986")
	oModel:LoadXMLData(_cXml986)
	FWExecView( STR0001,"FINA986", nOpc,/**/,{||.T.}/*bCloseOnOk*/,/*{||Fakeok()}*/,,aEnableButtons,/*bCancel*/,/**/,/*cToolBar*/, oModel )//'Complemento titulo'
	oModel:Deactivate()
	oModel:Destroy()
	oModel:= Nil
Else
	FWExecView( STR0001,"FINA986", nOpc,/**/,{||.T.}/*bCloseOnOk*/,/*{||Fakeok()}*/,,aEnableButtons,/*bCancel*/,/**/,/*cToolBar*/,  )//'Complemento titulo'STR0001
EndIf

Return

//-------------------------------------------------------------------

Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruFKF := FWFormStruct( 1, 'FKF', /*bAvalCampo*/, /*lViewUsado*/ )
Local oStruFKG := FWFormStruct( 1, 'FKG', /*bAvalCampo*/, /*lViewUsado*/ )
Local oModel
Local aAuxFK7	:= {}
Local cCampo	:= If(_cAlias986=="SE1", "M->E1_LA", "M->E2_LA")

oStruFKF:SetProperty( 'FKF_IDDOC'         , MODEL_FIELD_OBRIGAT, .F.)
oStruFKF:SetProperty( 'FKF_CPRB'		  , MODEL_FIELD_INIT,FWBuildFeature(STRUCT_FEATURE_INIPAD,'F986CPRBIni()'))

oStruFKG:SetProperty( 'FKG_IDDOC'         , MODEL_FIELD_OBRIGAT, .F.)
oStruFKG:SetProperty( 'FKG_VALOR'         , MODEL_FIELD_WHEN, {||&cCampo<>'S'} )
oStruFKG:SetProperty( 'FKG_IDFKE'         , MODEL_FIELD_WHEN, {||&cCampo<>'S'} )
oStruFKG:SetProperty( 'FKG_DESATR'		  , MODEL_FIELD_INIT,FWBuildFeature(STRUCT_FEATURE_INIPAD,'F986DesIn()'))  
oStruFKG:SetProperty( 'FKG_TPPROC'		  , MODEL_FIELD_INIT,FWBuildFeature(STRUCT_FEATURE_INIPAD,'F986IniNu()'))

oStruFKG:AddTrigger( "FKG_IDFKE","FKG_IDFKE", {|| .T. }  , {|| F986FkeGt() }  )
If lFKG_CALCUL
	oStruFKG:AddTrigger( "FKG_BASECA","FKG_VALOR", {|| .T. }  , {|| F986BaseCa() }  )
EndIf	
oStruFKG:AddTrigger( "FKG_NUMPRO","FKG_NUMPRO", {|| .T. }  , {|| F986CcfGt() }  )


oStruFKF:AddField(' ','FKF_ALIAS' ,'FKF_ALIAS'	,'C',3,0,/*bValid*/, /*bWhen*/,,.F.,)

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( 'FINA986', /*{|oModel|Fa986PRE( oModel )} bPreValidacao*/,  {|oModel|Fa986Pos( oModel )} /*bPosValidacao*/, {|oModel|Fa986Conf( oModel )}, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'FKFMASTER', , oStruFKF )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oModel:AddGrid( 'FKGDETAIL', 'FKFMASTER', oStruFKG, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

If _nOPER==MODEL_OPERATION_UPDATE .and. &cCampo == 'S'
	oModel:GetModel( 'FKGDETAIL' ):SetNoInsertLine( .T. )
	oModel:GetModel( 'FKGDETAIL' ):SetNoDeleteLine( .T. )
EndIf

oModel:SetPrimaryKey({'FKF_FILIAL','FKF_IDDOC'})

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( 'FKGDETAIL', { { 'FKG_FILIAL', 'xFilial( "FKG" )' }, { 'FKG_IDDOC', 'FKF_IDDOC' } }, FKG->( IndexKey( 1 ) ) )

// Liga o controle de nao repeticao de linha
oModel:GetModel( 'FKGDETAIL' ):SetUniqueLine( { 'FKG_ITEM' } )

// Indica que é opcional ter dados informados na Grid
oModel:GetModel( 'FKGDETAIL' ):SetOptional(.T.)

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0010)//"Cadastro"

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'FKFMASTER' ):SetDescription( STR0002 )//'Obrigações do título' 
oModel:GetModel( 'FKGDETAIL' ):SetDescription( STR0003 ) //'Impostos X Atributos' 

Return oModel

//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado sem exibir o campo IDDOC
Local oStruFKF	:= FWFormStruct(2,'FKF', { |x| !ALLTRIM(x) $ "FKF_IDDOC"})
Local oStruFKG := FWFormStruct( 2, 'FKG', { |x| !ALLTRIM(x) $ "FKG_IDDOC"} )

// Cria a estrutura a ser usada na View
Local oModel := FWLoadModel("FINA986")
Local oView  	

oStruFKF:SetProperty( 'FKF_TPREPA' , MVC_VIEW_COMBOBOX,  )

oStruFKG:SetProperty( 'FKG_IDFKE'  , MVC_VIEW_ORDEM, '04' )
oStruFKG:SetProperty( 'FKG_TPIMP'  , MVC_VIEW_ORDEM, '05' )
oStruFKG:SetProperty( 'FKG_DEDACR' , MVC_VIEW_ORDEM, '06' )
oStruFKG:SetProperty( 'FKG_APLICA' , MVC_VIEW_ORDEM, '07' )
oStruFKG:SetProperty( 'FKG_TPATRB' , MVC_VIEW_ORDEM, '10' )
oStruFKG:SetProperty( 'FKG_DESATR' , MVC_VIEW_ORDEM, '11' )
oStruFKG:SetProperty( 'FKG_DESCR'  , MVC_VIEW_ORDEM, '12' )
oStruFKG:SetProperty( 'FKG_VALOR'  , MVC_VIEW_ORDEM, '14' )
oStruFKG:SetProperty( 'FKG_NUMPRO' , MVC_VIEW_ORDEM, '15' )
oStruFKG:SetProperty( 'FKG_TPPROC' , MVC_VIEW_ORDEM, '16' )

If lFKG_CALCUL
	oStruFKG:SetProperty( 'FKG_CALCUL' , MVC_VIEW_ORDEM, '08' )
	oStruFKG:SetProperty( 'FKG_PERCEN' , MVC_VIEW_ORDEM, '09' )
	oStruFKG:SetProperty( 'FKG_BASECA' , MVC_VIEW_ORDEM, '13' )
EndIf	


// Cria o objeto de View
oView := FWFormView():New( )

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_FKF', oStruFKF, 'FKFMASTER' )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  'VIEW_FKG', oStruFKG, 'FKGDETAIL' )

oStruFKG:RemoveField( 'FKG_TITINS' )
oStruFKG:RemoveField( 'FKG_APURIN' )
If lFKF_ORIINS
	oStruFKF:RemoveField( 'FKF_ORIINS' )
EndIf	

// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 100 )

oView:CreateFolder( 'FOLDER', 'SUPERIOR')
oView:AddSheet('FOLDER','ABA_COMPL',STR0001)
oView:AddSheet('FOLDER','ABA_REGRAS',STR0004)//'Complemento do Imposto X Títulos'
oView:CreateHorizontalBox( 'SUPERIOR1', 100, , , 'FOLDER', 'ABA_COMPL')
oView:CreateHorizontalBox( 'SUPERIOR2', 100, , , 'FOLDER', 'ABA_REGRAS')

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_FKF', 'SUPERIOR1' )
oView:SetOwnerView( 'VIEW_FKG', 'SUPERIOR2' )

// Define campos que terao Auto Incremento
oView:AddIncrementField( 'VIEW_FKG', 'FKG_ITEM' )

// Liga a identificacao do componente
oView:EnableTitleView('VIEW_FKG',STR0005)//'Complemento do Imposto'

oView:EnableControlBar(.F.)

oView:SetAfterViewActivate({|oView| Fa986Fld(oView) } )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} Fa986Fld 
Não permite visualizar a folder FKG para titulos que nao seja o principal

@param oView - objeto View ativo

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function Fa986Fld(oView)
If &("M->"+Right(_cAlias986,2)+"_TIPO") $ MVABATIM+"/"+MV_CRNEG+"/"+MVRECANT+"/"+MVTXA+"/"+MVTAXA+"/"+MVPAGANT+"/"+MV_CPNEG +"/"+;
	MVINSS+"/"+MVISS+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"SES/CID/INA/PIS/CSL/COF" .OR. ;
	(alltrim(&("M->"+Right(_cAlias986,2)+"_ORIGEM")) $ "MATA103|MATA100|MATA461|MATA460"  ) 
	
	oView:HideFolder("FOLDER",STR0004,2)//'Regras do Imposto'
EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Fa986Pos 
Função para setar um valor no model, para nao ocorrer error log ao mudar somente a grid sem mudar o field

@param oModel - objeto do model ativo

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Static function Fa986Pos(oModel)

If oModel:GetOperation() <> MODEL_OPERATION_DELETE .and.  oModel:GetOperation() <> MODEL_OPERATION_VIEW
	oModel:Setvalue("FKFMASTER","FKF_ALIAS",_cAlias986)
EndIf	
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} Fa986Conf 
Botão confirmação, para atualizar os valores dos impostos sem gravar os dados na tabela
pois estes deverão ser gravados na confirmação do titulo

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------

Static Function Fa986Conf()
Local oModel := FwModelActive()
Local lDel		:= _nOPER==MODEL_OPERATION_UPDATE

//N?o realiza a gravacao, s¢ guardo o model
If MsgYesNo(STR0007,STR0008) //"Ao confirmar, caso tenha cadastrado alguma regra de impostos, o imposto ser  recalculado. Confirma?"//"Aten‡?o"
	 
	_cXml986 := oModel:GetXMLData(,,,,lDel,.T.) 
	
	//atualiza a tela com os valores
	If _cAlias986 == "SE1"
		If M->E1_VALOR > 0
			fa040natur()
		EndIf	
	ElseIf _cAlias986 == "SE2" 
		If M->E2_VALOR > 0
			//FA050NAT2()
			Fa050Natur()
			//Fa050INSS()	
		EndIf	
	EndIf
	
EndIf

Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} F986LimpaVar 
Limpa as variaveis estaticas ao fim do processo de gravação para criar um novo model

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------

Function F986LimpaVar()
	_cXml986 := ""
	_cAlias986 := ""
	_nOPER := 0
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Fa986grava 
Função de gravação do model chamada pelas rotinas de cadastro dos titulos a pagar/receber
@param cAliasC Informar SE1 para contas a receber e SE2 para contas a pagar
@param cOrigem Informar a rotina de origem do titulo

@return retorna .T. se gravação estiver ok nas tabelas FKF e FKG
@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------

Function Fa986grava(cAliasC,cOrigem)
Local lRet := .T.
Local oModel
Local nI
Local oSubFKG
Local cLog := ""
//para armazenar o valor do INSS calculado original
Local nINSSTot 	:= 0 
Local nValInss	:= 0   
Local lCalcProc	:= .T.
Local aArea		:= GetArea()  

Default cOrigem := "FINA050" 

DbSelectArea("CCF")
_cAlias986 := cAliasC

If cAliasC == "SE2"
	cChave := SE2->E2_FILIAL + "|" +  SE2->E2_PREFIXO + "|" + SE2->E2_NUM + "|" + SE2->E2_PARCELA + "|" + SE2->E2_TIPO + "|" +;
	SE2->E2_FORNECE+ "|" + SE2->E2_LOJA
	
ElseIf cAliasC == "SE1"	
	cChave := SE1->E1_FILIAL + "|" +  SE1->E1_PREFIXO + "|" + SE1->E1_NUM + "|" + SE1->E1_PARCELA + "|" + SE1->E1_TIPO + "|" +;
	SE1->E1_CLIENTE + "|" + SE1->E1_LOJA
EndIf

cIdDoc := FINGRVFK7(cAliasC, cChave)

If Valtype(_cXml986) == "C"  .and. !Empty(_cXml986)
	
	oModel := FwLoadModel("FINA986")
	oModel:LoadXMLData(_cXml986)

	oModel:SetValue("FKFMASTER","FKF_IDDOC",cIdDoc)
	oSubFKG:= oModel:GetModel("FKGDETAIL")

	For nI := 1 To oSubFKG:Length()
		oSubFKG:GoLine(nI)
		lCalcProc := .T.
		If !oSubFKG:IsDeleted( nI ) .and. (oSubFKG:IsUpdated() .or.  (oSubFKG:IsInserted() .and. !Empty(oSubFKG:GetValue("FKG_IDFKE")) ))
			oSubFKG:SetValue("FKG_IDDOC",cIdDoc)
			If !Empty(oSubFKG:GetValue("FKG_NUMPRO")) .and. CCF->(DBSeek(xFilial("CCF") + oSubFKG:GetValue("FKG_NUMPRO")))
				lCalcProc := CCF->CCF_RESACA<>"3"
			Endif
			If !lCalcProc
				oSubFKG:LoadValue("FKG_APURIN", "2")
			Else
				oSubFKG:LoadValue("FKG_APURIN", "1")
			EndIf
		EndIf
	Next nI
	
	
Else//grava valores padrao da FKF caso o usuario nao entrou na tela de complemento do titulo
	FKF->(DBSetOrder(1))
	If FKF->(DBSeek(xFilial("FKF") + cIdDoc ))
		nOpc := MODEL_OPERATION_UPDATE
	Else
		nOpc := MODEL_OPERATION_INSERT	 
	EndIf		
	oModel := FwLoadModel("FINA986")
	oModel:SetOperation(nOpc)
	oModel:Activate()

	oModel:SetValue("FKFMASTER","FKF_IDDOC",cIdDoc)
	
	If alltrim(cOrigem) $ "MATA103|MATA100|"
		//aguardano MAT informar os campos da nota de entrada
		
	ElseIf alltrim(cOrigem) $ "MATA461|MATA460"	
		If lSF2_CNO
			oModel:SetValue("FKFMASTER","FKF_CNO",SF2->F2_CNO)
		EndIf	
	EndIf
		
EndIf

If lFKF_ORIINS
	//grava o valor do INSS original, sem os complementos para saber ao enviar ao REINF
	If cAliasC == "SE2"
		SA2->(DBSetOrder(1))
		If SA2->(DBSeek(xFilial("SA2") + SE2->E2_FORNECE + SE2->E2_LOJA ))
			If SA2->A2_TIPO == "F" //Para pessoa fisica verifico o limite de deducao no mes
				nValInss := FCalcInsPF(SE2->E2_BASEINS, ,@nINSSTot,.F.)
			Else					
				nValInss := FCalcInsPJ(SE2->E2_BASEINS, ,@nINSSTot,.F.)				
			Endif
		EndIf
		
		nValInss := Max(nINSSTot,nValInss)
		
	ElseIf cAliasC == "SE1"
		SED->(DBSetOrder(1))
		If SED->(DBSeek(xFilial("SED") + SE1->E1_NATUREZ  ))
			nValInss := CalcINSS(SE1->E1_BASEINS, .F.)
		EndIf
		
	EndIf	
	
	oModel:SetValue("FKFMASTER","FKF_ORIINS",nValInss)	
EndIf
If oModel:VldData()
	lRet	 := .T.
	FwFormCommit(oModel)
Else
	lRet := .F.
	cLog := cValToChar(oModel:GetErrorMessage()[4]) + ' - '
	cLog += cValToChar(oModel:GetErrorMessage()[5]) + ' - '
	cLog += cValToChar(oModel:GetErrorMessage()[6])        	
	Help( ,,"FINA986GRV",,cLog, 1, 0 )
Endif
	
oModel:Deactivate()
oModel:Destroy()
oModel:= Nil
oSubFKG := nil

F986LimpaVar()

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Fa986excl 
Função de exclusao do model tabelas FKF e FKG chamada pelas rotinas de cadastro dos titulos a pagar/receber
Deve estar posicionado no titulo.
@param cAliasC Informar SE1 para contas a receber e SE2 para contas a pagar

@return retorna .T. se exclusão estiver ok nas tabelas FKF e FKG

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------

Function Fa986excl(cAliasC)
Local lRet := .T.
Local oModel 
Local cIdDoc
Local cLog := ""
If cAliasC == "SE2"
	cChave := SE2->E2_FILIAL + "|" +  SE2->E2_PREFIXO + "|" + SE2->E2_NUM + "|" + SE2->E2_PARCELA + "|" + SE2->E2_TIPO + "|" +;
	SE2->E2_FORNECE+ "|" + SE2->E2_LOJA
	
ElseIf cAliasC == "SE1"	
	cChave := SE1->E1_FILIAL + "|" +  SE1->E1_PREFIXO + "|" + SE1->E1_NUM + "|" + SE1->E1_PARCELA + "|" + SE1->E1_TIPO + "|" +;
	SE1->E1_CLIENTE + "|" + SE1->E1_LOJA
EndIf

cIdDoc := FINGRVFK7(cAliasC, cChave)
FKF->(DBSetOrder(1))
If FKF->(DBSeek(xFilial("FKF") + cIdDoc ))

	oModel := FwLoadModel("FINA986")
	oModel:SetOperation(MODEL_OPERATION_DELETE)
	oModel:Activate()
	If oModel:VldData()
		lRet	 := .T.
		FwFormCommit(oModel)
	Else
		lRet := .F.
		cLog := cValToChar(oModel:GetErrorMessage()[4]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[5]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[6])        	
		Help( ,,"FINA986DEL",,cLog, 1, 0 )
	Endif
	
	oModel:Deactivate()
	oModel:Destroy()
	oModel:= Nil
	F986LimpaVar()
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Fa986regra 
Retorna o valor a ser deduzido/acrescentado ao imposto/base. 
Chamado pelas rotinas de calculo de impostos

@param cAliasC Informar SE1 para contas a receber e SE2 para contas a pagar
@param cImposto Informar o código do imposto. Atualmente será implementado somente para o INSS
@param cTpDed Informar "1" para buscar as regras na base, "2" para buscar as regras no valor

@return nValImp retorna o valor calculado a ser deduzido/acrescido da base ou valor do imposto

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------

Function Fa986regra(cAliasC,cImposto,cTpDed )
Local oModel
Local oSubFKG  
Local cIdDoc
Local nValImp := 0
Local nI := 0
Local cChave := ""
Local nLin := 1
Local lRet := .T.
Local lCalcProc := .T.
Local aArea := GetArea()
Local lFina377 := FwIsInCallStack("FINA377")

INCLUI:= IF(Type("INCLUI") == "U", .F., INCLUI)
ALTERA:= IF(Type("ALTERA") == "U", .T., ALTERA)

DbSelectArea("CCF")
// Se for inclusao e tem model, ou se for alteracao
If (INCLUI .and. !Empty(_cXml986)) .or. ALTERA

	If Valtype(_cXml986) == "C"  .and. !Empty(_cXml986)
		oModel := FwLoadModel("FINA986")
		oModel:LoadXMLData(_cXml986)
	Else
		If cAliasC == "SE2"
			cChave := SE2->E2_FILIAL + "|" +  SE2->E2_PREFIXO + "|" + SE2->E2_NUM + "|" + SE2->E2_PARCELA + "|" + SE2->E2_TIPO + "|" +;
			SE2->E2_FORNECE+ "|" + SE2->E2_LOJA
		
		ElseIf cAliasC == "SE1"	
			cChave := SE1->E1_FILIAL + "|" +  SE1->E1_PREFIXO + "|" + SE1->E1_NUM + "|" + SE1->E1_PARCELA + "|" + SE1->E1_TIPO + "|" +;
			SE1->E1_CLIENTE + "|" + SE1->E1_LOJA
		EndIf
		cIdDoc := FINGRVFK7(cAliasC, cChave)
		FKF->(DBSetOrder(1))
		If FKF->(DBSeek(xFilial("FKF") + cIdDoc ))
			oModel := FwLoadModel("FINA986")
			oModel:SetOperation( MODEL_OPERATION_VIEW ) //visualizacao
			oModel:Activate()
		Else
			lRet:= .F.	
		EndIf	
		
	EndIf
	If lRet
		oSubFKG:= oModel:GetModel("FKGDETAIL")
		nLin := oSubFKG:GetLine()
		For nI := 1 To oSubFKG:Length()
			oSubFKG:GoLine(nI)
			//se for processo, nao influenciar no calculo do imposto
			If !Empty(oSubFKG:GetValue("FKG_NUMPRO")) .and. CCF->(DBSeek(xFilial("CCF") + oSubFKG:GetValue("FKG_NUMPRO")))
				if INCLUI
					lCalcProc := CCF->CCF_RESACA<>"3" 
				Else
					lCalcProc := oSubFKG:GetValue("FKG_APURIN")<>"2"
				Endif
			Else
				lCalcProc := .T.
			Endif
			If lCalcProc .AND. !oSubFKG:IsDeleted( nI ) .and. Alltrim(oSubFKG:GetValue("FKG_TPIMP")) == cImposto .and. oSubFKG:GetValue("FKG_APLICA") == cTpDed 
				If oSubFKG:GetValue("FKG_DEDACR") == "2" //Acrescimo
					nValImp += oSubFKG:GetValue("FKG_VALOR")
				ElseIf oSubFKG:GetValue("FKG_DEDACR") == "1"	//Deduz
					nValImp -= oSubFKG:GetValue("FKG_VALOR")
				EndIf
			EndIf
				
		Next nI
		
		oSubFKG:GoLine(nLin)
		oModel:Deactivate()
		oModel:Destroy()
		oModel:= Nil
		oSubFKG:= Nil
	EndIf
EndIf

RestArea(aArea)

Return nValImp

//-------------------------------------------------------------------
/*/{Protheus.doc} Fa986Numpr 
Função utilizada no X3_WHEN do campo  FKG_NUMPRO para habilitar este campo somente 
se a regra escolhida for de processo judicial

@return lRet Retorna .T. se campo pode ser liberado para edição

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Function Fa986Numpr()
Local lRet := .T.
Local oModel := FWModelActive()
Local oSubFKG:= oModel:GetModel("FKGDETAIL")

If Alltrim(oSubFKG:GetValue("FKG_TPATRB")) != "004"
	lRet := .F.
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F986FilFKE 
Filtro da consulta padrão FKE para retornar as regras somente da carteira a pagar ou receber ou todas

@return cFiltro Retorna o filtro SQL 

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
Function F986FilFKE()
Local cFiltro := ""
If _cAlias986 == "SE2"
	cFiltro := "@FKE_CARTEI IN ('1','3')"
Else
	cFiltro := "@FKE_CARTEI IN ('2','3')"                                                                                                                                                                                        	
EndIf	
Return cFiltro

//-------------------------------------------------------------------
/*/{Protheus.doc} F986VlFke 
X3_valid do campo FKG_IDFKE para validar se a regra de imposto escolhida é válida para a carteira

@return lRet Retorna .T. se permite selecionar esta regra para a carteira 

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
//X3_valid do campo FKG_IDFKE
Function F986VlFke()
Local lRet := .F.
Local aArea := GetArea()

dbSelectArea("FKE")
FKE->(dbSetOrder(1))
If dbSeek(xFilial("FKE")+ M->FKG_IDFKE)
	If _cAlias986 == "SE2"
		lRet := FKE->FKE_CARTEI $ '1|3'
	Else	
		lRet := FKE->FKE_CARTEI $ '2|3'
	EndIf	
EndIf

If !lRet 
	Alert(STR0009)//"Complemento do imposto não válido para esta carteira."
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F986VlVal 
X3_VALID do campo FKG_VALOR para não permitir incluir nas regras, um valor que seja maior a base ou valor calculado

@return lRet Retorna .T. se permite selecionar esta regra para a carteira 

@author Karen Honda
@since 28/07/2016
@version P11
/*/
//-------------------------------------------------------------------
//X3_VALID do campo FKG_VALOR
Function F986VlVal()
Local lRet := .T.

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F986IniNu 
Funcao para inicializar o valor do campo FKG_NUMPRO para o FKG_TPPROC

@since  31/05/2017
@version P11
/*/
//-------------------------------------------------------------------
Function F986IniNu()
Local cRet := ""
Local oModel := FwModelActive()
Local oModFKG

If !INCLUI .and. oModel != NIL
	oModFKG := oModel:GetModel("FKGDETAIL")
	If oModFKG:length()== 0
		DbSelectArea("CCF")
		CCF->(DbSetorder(1))
		If CCF->(DBSeek(xFilial("CCF") + FKG->FKG_NUMPRO))
			cRet:= CCF->CCF_TIPO
		Endif
	EndIf
Endif

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F986DesIn 
Funcao para inicializar a descrição complementar do cadastro do complemento

@since  31/05/2017
@version P11
/*/
//-------------------------------------------------------------------
Function F986DesIn()

Local cRet := ""
Local oModel := FwModelActive()
Local oModFKG

If !INCLUI .and. oModel != NIL
	oModFKG := oModel:GetModel("FKGDETAIL")
	If oModFKG:length()== 0
		cRet:=POSICIONE("SX5",1,XFILIAL("SX5")+"0D"+FKG->FKG_TPATRB,"X5_DESCRI")   
	EndIf
Endif

Return cRet
                                           
//-------------------------------------------------------------------
/*/{Protheus.doc} F986FkeGt
Funcao gatilhar dados do complemento de imposto

@since  31/05/2017
@version P11
/*/
//-------------------------------------------------------------------
Function F986FkeGt()

Local oView	:= FWViewActive()
Local oModel := FwModelActive()
Local oSubFKG := oModel:GetModel("FKGDETAIL")
Local cRet 	:= ""
Local nValorCalc := 0

DbSelectArea("FKE")
FKE->(DbSetorder(1))

If FKE->(DBSeek(xFilial("FKE") + oSubFKG:GetValue("FKG_IDFKE")))
	oSubFKG:SetValue("FKG_TPIMP",FKE->FKE_TPIMP  )
	oSubFKG:SetValue("FKG_DEDACR",FKE->FKE_DEDACR )
	oSubFKG:SetValue("FKG_APLICA",FKE->FKE_APLICA )
	oSubFKG:SetValue("FKG_TPATRB",FKE->FKE_TPATRB )
	If lFKG_CALCUL
		oSubFKG:SetValue("FKG_CALCUL",FKE->FKE_CALCUL )
		oSubFKG:SetValue("FKG_PERCEN",FKE->FKE_PERCEN )
		oSubFKG:LoadValue("FKG_BASECA",0)
	EndIf	
	oSubFKG:SetValue("FKG_DESATR",POSICIONE("SX5",1,XFILIAL("SX5")+"0D"+FKE->FKE_TPATRB,"X5_DESCRI")  )
	oSubFKG:SetValue("FKG_VALOR",0)
	oSubFKG:LoadValue("FKG_NUMPRO",SPACE(TAMSX3("FKG_NUMPRO")[1]))
	oSubFKG:LoadValue("FKG_TPPROC",SPACE(TAMSX3("FKG_TPPROC")[1]))
Endif

Return cRet
             
//-------------------------------------------------------------------
/*/{Protheus.doc} F986CcfGt
Funcao gatilhar descrição do tipo de processo

@since  31/05/2017
@version P11
/*/
//-------------------------------------------------------------------
Function F986CcfGt()

Local oView	:= FWViewActive()
Local oModel := FwModelActive()
Local oSubFKG := oModel:GetModel("FKGDETAIL")
Local cRet 	:= ""

DbSelectArea("CCF")
CCF->(DbSetorder(1))

If CCF->(DBSeek(xFilial("CCF") + oSubFKG:GetValue("FKG_NUMPRO")))
	oSubFKG:SetValue("FKG_TPPROC",CCF->CCF_TIPO  )
Endif

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F986ExAut
Funcao para carregar o model quando a inclusão do título for via execauto

@since  12/06/2017
@version P12
/*/
//-------------------------------------------------------------------
Function F986ExAut(cAliasC, aFKF, aFKG, nOpca)

	Local cIdDoc 	:= ""
	Local cChave 	:= ""
	Local oModel
	Local oSubFKG
	Local nPos		:= 1
	Local nPosFKG	:= 1
	Local nTotFKG	:= Len(aFKG)
	Local nChaveFKG	:= 0
	Local lRet		:= .T.
	Local lAlt		:= nOpca==MODEL_OPERATION_UPDATE
	Local lNewLin	:= .F.
	
	_cAlias986 := cAliasC
	
	If nOpca <>  MODEL_OPERATION_VIEW
		If nOpca == MODEL_OPERATION_UPDATE
			If cAliasC == "SE1" // se veio do contas a receber
				cChave := SE1->E1_FILIAL + "|" +  SE1->E1_PREFIXO + "|" + SE1->E1_NUM + "|" + SE1->E1_PARCELA + "|" + SE1->E1_TIPO + "|" +;
				SE1->E1_CLIENTE + "|" + SE1->E1_LOJA
			ElseIf  cAliasC == "SE2" // se veio do contas a pagar
				cChave := SE2->E2_FILIAL + "|" +  SE2->E2_PREFIXO + "|" + SE2->E2_NUM + "|" + SE2->E2_PARCELA + "|" + SE2->E2_TIPO + "|" +;
				SE2->E2_FORNECE+ "|" + SE2->E2_LOJA
				cIdDoc := FINGRVFK7(cAliasC, cChave)
			EndIf
			
			cIdDoc := FINGRVFK7(cAliasC, cChave)
			FKF->(DBSetOrder(1))
			lRet := FKF->(DBSeek(xFilial("FKF") + cIdDoc ))		
		Endif	
		If lRet
			oModel := FwLoadModel("FINA986")
			oModel:SetOperation( nOpca )
			oModel:Activate()
			
			oSubFKG:= oModel:GetModel("FKGDETAIL")
			
			If nOpca <> MODEL_OPERATION_DELETE
				For nPos := 1 to Len(aFKF)
					If !(aFKF[nPos][1] $ "FKF_IDDOC")
						oModel:SetValue("FKFMASTER",aFKF[nPos][1],aFKF[nPos][2])
					Endif
				Next
				If nOpca == MODEL_OPERATION_INSERT
					For nPos := 1 to nTotFKG
						For nPosFKG:= 1 to Len(aFKG[nPos])
							oSubFKG:SetValue(aFKG[nPos][nPosFKG][1],aFKG[nPos][nPosFKG][2])
						Next
						If nPos < nTotFKG
							oSubFKG:AddLine()
						Endif
					Next
				Else
					For nPos := 1 to nTotFKG
						nChaveFKG := aScan(aFKG[nPos],{|x| x[1]="FKG_ITEM"})
						lNewLin := .F.
						If nChaveFKG > 0
							If !oSubFKG:SeekLine({{aFKG[nPos][nChaveFKG][1],aFKG[nPos][nChaveFKG][2]}})//Caso não consiga posicionar, adiciona a linha
								oSubFKG:AddLine()
								lNewLin := .T.
							Endif
							For nPosFKG:= 1 to Len(aFKG[nPos])
								If !(aFKG[nPos][nPosFKG][1] $ "FKG_ITEM|FKG_IDDOC").or. lNewLin
									oSubFKG:SetValue(aFKG[nPos][nPosFKG][1],aFKG[nPos][nPosFKG][2])
								Endif
							Next
						Else
							Help( ,,"FKGSEMCHV",,STR0011, 1, 0 )//"Informe o FKG_ITEM do complemento de imposto para alteração"
							lRet:= .F.
							Exit
						Endif
					Next
				Endif//nOpca == MODEL_OPERATION_INSERT
			Endif// nOpca <> MODEL_OPERATION_DELETE	
			If lRet
				_cXml986 := oModel:GetXMLData(,,,,lAlt,.T.) 
				oModel:Deactivate()
				oModel:Destroy()
				oModel:= Nil
			Endif
		Endif//lRet
	
	Endif//nOpca <>  MODEL_OPERATION_VIEW

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F986CNOIni
Funcao para carregar o campo FKF_CNO quando o titulo a pagar for de uma filial de obra 

@since  12/06/2017
@version P12
/*/
//-------------------------------------------------------------------
Function F986CNOIni()
Local cCNO := ""

If INCLUI .and. _cAlias986 == "SE2" .and. AliasInDic("F0F")
	If Empty(FwFldGet("FKF_CNO"))
		DbSelectArea("F0F")
		DbSetOrder(1)
		If F0F->(DbSeek(xFilial("F0F") + cFilAnt))
			cCNO := F0F->F0F_OBRA
		EndIf
	EndIf 
EndIf

DbSelectArea("FKF")
Return cCNO


//-------------------------------------------------------------------
/*/{Protheus.doc} F986CPRBIni
Funcao para carregar o campo FKF_CPRB quando o titulo a pagar e o prestador for regime CPRB

@since  12/06/2017
@version P12
/*/
//-------------------------------------------------------------------
Function F986CPRBIni()
Local cCPRB := "2"

If INCLUI .and. _cAlias986 == "SE2" .and. lA2_CPRB
	If Empty(FwFldGet("FKF_CPRB")) .and. !Empty(SA2->A2_CPRB)
		cCPRB := SA2->A2_CPRB
	EndIf 
EndIf

DbSelectArea("FKF")
Return cCPRB



//-------------------------------------------------------------------
/*/{Protheus.doc} F986BaseCa
Calcula o valor conforme o percentual do cadastro do complemento e a base de calculo informada

@since  12/06/2017
@version P12
/*/
//-------------------------------------------------------------------
Function F986BaseCa()

If lFKG_CALCUL
	If FwFldGet("FKG_CALCUL") == "2" //2-Percentual
		If Alltrim(FwFldGet("FKG_TPIMP")) == "INSS"
			nValorCalc := FwFldGet("FKG_BASECA")
		EndIf	
		nValorCalc := (nValorCalc * FwFldGet("FKG_PERCEN")) / 100
		
	EndIf
	
EndIf
Return nValorCalc


//-------------------------------------------------------------------
/*/{Protheus.doc} F986TRIB
Retorna o filtro da CCF para exibir na consulta padrão conforme o tipo de imposto selecionado do complemento

	1=Contribuição previdenciária (INSS)
	2=Contribuição previdenciária especial (INSS)
	3=FUNRURAL
	4=SENAR
	5=CPRB
	6=ICMS
	7=PIS
	8=COFINS
	
@since  12/06/2017
@version P12
/*/
//-------------------------------------------------------------------

Function F986TRIB()
Local aTributos := {}
Local cRet := ""

If Alltrim(FwFldGet("FKG_TPIMP")) == "INSS"
	cRet := "CCF->CCF_TRIB $ '1|2' " 
EndIf
Return cRet

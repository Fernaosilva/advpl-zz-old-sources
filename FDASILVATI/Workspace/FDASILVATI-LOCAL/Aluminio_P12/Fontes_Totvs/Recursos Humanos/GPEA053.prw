#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'GPEA053.CH'

/*/{Protheus.doc} GPEA053
	ROTINA RESPONSÁVEL PELA GERAÇÃO DE FÉRIAS PROGRAMADAS EM LOTE
@author PHILIPE.POMPEU
@since 30/03/2016
@version P11
@return Nil, Sem retorno
/*/
Function GPEA053()
	Local nPercReduc:= 15
	Local cPergunte	:= "GPEA053"
	Local oModelAct	:= Nil
	Private lCanEdit:= .T.
	FixSX1(cPergunte)
	if(Pergunte(cPergunte,.T.))

		oModelAct	:= ModelDef() 
		oModelAct:SetOperation(MODEL_OPERATION_INSERT)
		oModelAct:Activate()

		if(OnLoad(oModelAct:GetModel('SRADETAIL')))
			lCanEdit := .F.				
			oModelAct:LoadValue('SRFMASTER','RF_DATAINI',Date())
			oModelAct:LoadValue('SRFMASTER','RF_DATAINI',cToD("//"))
			oModelAct:GetModel("SRADETAIL"):lInsertLine := .F.	
			FWExecView(OemToAnsi(STR0002),'GPEA053', MODEL_OPERATION_INSERT,/*oDlg*/,{||.T.},/*bOk*/,nPercReduc,/*aEnableButtons*/,;
			/*bCancel*/,/*cOperatId*/,/*cToolBar*/,oModelAct)
		else
			/*Filtro invalido. Não há dados à serem exibidos.*/
			Help( ,, OemToAnsi(STR0004),, OemToAnsi(STR0005), 1, 0 )
		endIf
	endIf
Return

/*/{Protheus.doc} ModelDef
	Definição do modelo de dados da rotina
@author philipe.pompeu
@since 30/03/2016
@version P11
@return oModel, instância da classe MPFormModel
/*/
Static Function ModelDef()
	Local cCampos		:= 'RF_DATAINI|RF_DFEPRO1|RF_DABPRO1|RF_DATINI2|RF_DFEPRO2|RF_DABPRO2|RF_DATINI3|RF_DFEPRO3|RF_DABPRO3|RF_TEMABPE|RF_ABOPEC'
	Local oStructMst	:= FWFormStruct( 1, 'SRF',{|x|Alltrim(x) $ cCampos}, /*lViewUsado*/ )
	Local oStructGrd 	:= FWFormStruct( 1, 'SRA',{|x|Alltrim(x) $ 'RA_FILIAL|RA_MAT|RA_NOME|RA_CC|RA_DEPTO'})
	Local oModel := Nil
	Local bCommit := {|x|OnCommit(x)}

	oStructGrd:SetProperty( '*' , MODEL_FIELD_WHEN,{||CanEdit()})

	oStructGrd:AddField(STR0006, STR0006, "RA_DESCCC", "C", TamSx3("CTT_DESC01")[1], 0, {||.T.},;
						 /*bWhen*/, /*aValues*/, /*lObrigat*/, /*bInit*/, /*lKey*/, .T., .T.)
	oStructGrd:AddField(STR0007, STR0007, "RA_DDEPTO", "C", TamSx3("QB_DESCRIC")[1], 0, {||.T.},;
						 {||}, /*aValues*/, /*lObrigat*/, /*bInit*/, /*lKey*/, .T., .T.)

	oModel := MPFormModel():New('GPEA053', /*bPreValidacao*/, /*bPosValidacao*/, bCommit, /*bCancel*/ )
	oModel:AddFields('SRFMASTER', /*cOwner*/,oStructMst)
	oModel:AddGrid('SRADETAIL', 'SRFMASTER', oStructGrd, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/)
	oModel:SetPrimaryKey({})

	oModel:SetDescription(OemToAnsi(STR0001))
Return (oModel)

/*/{Protheus.doc} ViewDef
	Definição da interface visual da rotina
@author philipe.pompeu
@since 30/03/2016
@version P11
@return oView, instância da classe FWFormView
/*/
Static Function ViewDef()
	Local cCampos		:= 'RF_DATAINI|RF_DFEPRO1|RF_DABPRO1|RF_DATINI2|RF_DFEPRO2|RF_DABPRO2|RF_DATINI3|RF_DFEPRO3|RF_DABPRO3|RF_TEMABPE|RF_ABOPEC'
	Local oStructMst 	:= FWFormStruct( 2, 'SRF' ,{|x|Alltrim(x) $ cCampos})
	Local oModel		:= FWLoadModel( 'GPEA053' )
	Local oView			:= Nil
	Local oStructGrd	:= Nil

	oView := FWFormView():New()
	oView:SetModel(oModel)


	oStructGrd 	:= FWFormStruct(2, 'SRA',{|x|Alltrim(x) $ 'RA_FILIAL|RA_MAT|RA_NOME|RA_CC|RA_DEPTO'})

	oStructGrd:AddField('RA_FILIAL'	,'01'	,STR0008, STR0008 ,NIL ,'C'	,'@!'	,NIL	,'',.F.		,''		,''		,{}		,0			,''		,.F.)
	oStructGrd:AddField('RA_DESCCC'	,'05'	,STR0006, STR0006 ,NIL ,'C'	,'@!'	,NIL	,'',.F.		,''		,''		,{}		,0			,''		,.F.)
	oStructGrd:AddField('RA_DDEPTO'	,'06'	,STR0007, STR0007 ,NIL ,'C'	,'@!'	,NIL	,'',.F.		,''		,''		,{}		,0			,''		,.F.)

	oStructGrd:SetProperty('RA_FILIAL' 	, MVC_VIEW_ORDEM,'01')
	oStructGrd:SetProperty('RA_MAT' 	, MVC_VIEW_ORDEM,'02')
	oStructGrd:SetProperty('RA_NOME' 	, MVC_VIEW_ORDEM,'03')
	oStructGrd:SetProperty('RA_CC' 		, MVC_VIEW_ORDEM,'04')
	oStructGrd:SetProperty('RA_DESCCC'	, MVC_VIEW_ORDEM,'05')
	oStructGrd:SetProperty('RA_DEPTO'	, MVC_VIEW_ORDEM,'06')
	oStructGrd:SetProperty('RA_DDEPTO'	, MVC_VIEW_ORDEM,'07')

	oView:AddField( 'VIEW_MASTER', oStructMst, 'SRFMASTER' )
	oView:AddGrid(  'VIEW_GRID'	 , oStructGrd, 'SRADETAIL' )
	oView:EnableTitleView('VIEW_GRID',OemToAnsi(STR0003))

	oView:CreateHorizontalBox( 'SUPERIOR'	, 30 )
	oView:CreateHorizontalBox( 'INFERIOR'	, 70 )
	oView:SetOwnerView( 'VIEW_MASTER', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_GRID', 'INFERIOR' )
Return (oView)

/*/{Protheus.doc} FixSX1
	Atualiza/Cria a pergunta necessária pro funcionamento da rotina GPEA053
@author philipe.pompeu
@since 30/03/2016
@version P11
@param cPerg, caractere, nome utilizado pro pergunte no SX1
@return Nil, sem retorno
/*/
Static Function FixSX1(cPerg)
	Local aArea		:= GetArea()
	Local cGrpSxg	:= ""
	Local nTam		:= 0

	/*Filial De/Até*/
	nTam := FWSizeFilial()
	PutSx1( cPerg, "01", "Filial De ?", "¿De Sucursal ?", "From Branch ?", "MV_CH1", "C", nTam, 0, 0, "G", "", "SM0", "033",;
			"S", "MV_PAR01", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", , , , ".RHFILDE." ) 
	PutSx1( cPerg, "02", "Filial Até ?", "¿A Sucursal ?", "To Branch ?", "MV_CH2","C", nTam, 0, 0, "G", "NaoVazio()", "SM0","033",;
			"S","MV_PAR02", "", "", "", "", "", "", "", "","", "", "", "", "", "", "", "", , , , ".RHFILAT.")

	/*C.C De/Até*/
	nTam := TamSx3("CTT_CUSTO")[1]
	PutSx1( cPerg, "03", "Centro de Custo De ?", "¿De Centro de Costo ?", "From Cost Center ?", "MV_CH3", "C", nTam, 0, 0, "G", "", "CTT", "004",;
			"S", "MV_PAR03", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", , , , ".RHCCDE." ) 
	PutSx1( cPerg, "04", "Centro de Custo Até ?", "¿A Centro de Costo ?", "To Cost Center ?", "MV_CH4","C", nTam, 0, 0, "G", "NaoVazio()", "CTT","004",;
			"S","MV_PAR04", "", "", "", "", "", "", "", "","", "", "", "", "", "", "", "", , , , ".RHCCAT.")

	/*Departamento De/Até*/
	nTam := TamSx3("QB_DEPTO")[1]
	PutSx1	(cPerg, "05", "Departamento De ?", "¿De Departamento ?", "From Department ?", "MV_CH5", "C", nTam, 0, 0, "G", "", "SQB","025",;
					"S","MV_PAR05", "", "", "", "", "", "", "", "","", "", "", "", "", "", "", "", , , , ".RHDPTDE.")
	PutSx1	(cPerg, "06", "Departamento Até ?", "¿A Departamento ?", "To Department ?", "MV_CH6", "C", nTam, 0, 0, "G", "NaoVazio()", "SQB","025",;
					"S","MV_PAR06", "", "", "", "", "", "", "", "","", "", "", "", "", "", "", "", , , , ".RHDPTAT.")

	/*Matrícula De/Até*/
	nTam := TamSx3("RA_MAT")[1]
	If nTam > 6
		cGrpSxg := "121"
	Else
		cGrpSxg := ""
	EndIf
	PutSx1	(cPerg, "07", "Matrícula De ?", "¿De Matricula ?", "From Registration ?", "MV_CH7", "C", nTam, 0, 0, "G", "","SRA",cGrpSxg,;
					"S","MV_PAR07", "", "", "", "", "", "", "", "","", "", "", "N", "", "", "", "", , , , ".RHMATD.")
	PutSx1	(cPerg, "08", "Matrícula Até ?", "¿A Matricula ?", "To Registration ?" , "MV_CH8", "C", nTam, 0, 0, "G", "NaoVazio()","SRA",cGrpSxg,;
					"S","MV_PAR08", "", "", "", "", "", "", "", "","", "", "", "N", "", "", "", "", , , , ".RHMATA.")

	/*Categorias*/
	PutSx1	(cPerg, "09", "Categorias ?", "¿Categorias ?", "Categories ?", "MV_CH9", "C", 15, 0, 0, "G", "fCategoria() .AND. NaoVazio()", "", "",;
					"S","MV_PAR09", "", "", "", "", "", "", "", "","", "", "", "", "", "", "", "", , , , ".RHCATEG.")

	/*Situacoes*/
	PutSx1	(cPerg, "10", "Situações ?", "¿Situaciones ?", "Statuses ?", "MV_CHA", "C", 5, 0, 0, "G", "fSituacao() .AND. NaoVazio()", "", "",;
					"S", "MV_PAR10", "", "", "", "", "", "", "", "","", "", "", "", "", "", "", "", , , ,".RHSITUA.")

	RestArea(aArea)
Return nil

/*/{Protheus.doc} OnLoad
	Carrega os registros no Grid do Modelo
@author philipe.pompeu
@since 30/03/2016
@version P11
@param oGridModel, objeto, instância da classe FwFormGridModel
@return lResult, .T. se carregado com sucesso
/*/
Static Function OnLoad(oGridModel)
	Local aArea		:= GetArea()
	Local cMyAlias	:= GetNextAlias()
	Local cQuery	:= ""
	Local nLine		:= 0
	Local lResult	:= .T.
	Local nI 		:= 0
	Local cIn		:=	''
	Local nTam		:= 1

	cQuery	:= "SELECT RA_FILIAL,RA_MAT,RA_NOME,RA_CC,RA_DEPTO,CTT_DESC01 AS RA_DESCCC,QB_DESCRIC AS RA_DDEPTO FROM " + RetSqlName("SRA") + " SRA" 
	cQuery	+= " INNER JOIN "+ RetSqlName("CTT") + " CTT ON(" + FWJoinFilial("CTT", "SRA") + " AND CTT_CUSTO = SRA.RA_CC AND CTT.D_E_L_E_T_ = '')" 
	cQuery	+= " INNER JOIN "+ RetSqlName("SQB") + " SQB ON(" + FWJoinFilial("SQB", "SRA") + " AND QB_DEPTO = SRA.RA_DEPTO AND SQB.D_E_L_E_T_ = '')"
	cQuery	+= " WHERE SRA.D_E_L_E_T_ = ''"

	if!(Empty(MV_PAR01) .And. Empty(MV_PAR02))	
		cQuery	+= " AND RA_FILIAL BETWEEN '"+ MV_PAR01 + "' AND '" + MV_PAR02 + "'"
	endIf

	if!(Empty(MV_PAR03) .And. Empty(MV_PAR04))	
		cQuery	+= " AND RA_CC BETWEEN '"+ MV_PAR03 + "' AND '" + MV_PAR04 + "'"
	endIf

	if!(Empty(MV_PAR05) .And. Empty(MV_PAR06))	
		cQuery	+= " AND RA_DEPTO BETWEEN '"+ MV_PAR05 + "' AND '" + MV_PAR06 + "'"	
	endIf

	if!(Empty(MV_PAR07) .And. Empty(MV_PAR08))	
		cQuery	+= " AND RA_MAT BETWEEN '"+ MV_PAR07 + "' AND '" + MV_PAR08 + "'"
	endIf

	cIn := ""
	nTam := TamSx3('RA_CATFUNC')[1]
	for nI:= 1 to Len(MV_PAR09)
		cIn += "'"+ SubStr(MV_PAR09,nI,nTam) + "'"
		if(nI < Len(MV_PAR09))
			cIn += ","
		endIf
	next nI

	cQuery += " AND RA_CATFUNC IN(" + cIn + ")"

	cIn := ""
	nTam := TamSx3('RA_SITFOLH')[1]
	for nI:= 1 to Len(MV_PAR10)
		cIn += "'"+ SubStr(MV_PAR10,nI,nTam) + "'"
		if(nI < Len(MV_PAR10))
			cIn += ","	
		endIf
	next nI

	cQuery += " AND RA_SITFOLH IN(" + cIn + ")"

	cQuery	+= " ORDER BY RA_FILIAL,RA_MAT,RA_CC"

	cQuery	:= ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cMyAlias, .F., .T.)

	if((cMyAlias)->(! Eof()))

		while ( (cMyAlias)->(!Eof()) )

			if(nLine == 0)
				nLine++
			Else
				nLine := oGridModel:AddLine()
			endIf
			oGridModel:GoLine(nLine)

			if(nLine > 0)
				oGridModel:GoLine(nLine)
				oGridModel:LoadValue('RA_FILIAL',(cMyAlias)->RA_FILIAL)
				oGridModel:LoadValue('RA_MAT'	,(cMyAlias)->RA_MAT)
				oGridModel:LoadValue('RA_NOME'	,(cMyAlias)->RA_NOME)
				oGridModel:LoadValue('RA_CC'	,(cMyAlias)->RA_CC)
				oGridModel:LoadValue('RA_DEPTO'	,(cMyAlias)->RA_DEPTO)
				oGridModel:LoadValue('RA_DESCCC',(cMyAlias)->RA_DESCCC)
				oGridModel:LoadValue('RA_DDEPTO',(cMyAlias)->RA_DDEPTO)
			endIf

			(cMyAlias)->(dbSkip())
		End

	Else 
		lResult := .F.
	EndIf		
	(cMyAlias)->(dbCloseArea())	

	RestArea(aArea)
Return (lResult)

/*/{Protheus.doc} OnCommit
	Salva as alterações no banco de dados
@author PHILIPE.POMPEU
@since 30/03/2016
@version P11
@param oModel, objeto, instância da classe MPFormModel
@return lResult, .T. se salvo com sucesso.
/*/
Static Function OnCommit(oModel)
	Local aArea		:= GetArea()
	Local oGrid		:= oModel:GetModel("SRADETAIL")
	Local nI 		:= 0
	Local lResult	:= .T.
	Local cChave	:= ""
	Local oHead		:= oModel:GetModel("SRFMASTER")
	Local aCampos	:= {}

	aCampos := oHead:GetStruct()
	aCampos := aCampos:GetFields()

	SRF->(dbSetOrder(1))
	for nI:= 1 to oGrid:Length()
		oGrid:GoLine(nI)		
		if(!oGrid:IsDeleted())
			cChave := oGrid:GetValue('RA_FILIAL')
			cChave += oGrid:GetValue('RA_MAT') 
			
			if(SRF->(dbSeek(cChave)))
				RecLock("SRF",.F.)
				aEval(aCampos,{|x| SRF->&(x[3]) := oHead:GetValue(x[3])})
				SRF->(MsUnLock())	
			endIf	
		endIf
	next nI

	RestArea(aArea)
Return lResult

/*/{Protheus.doc} CanEdit
	Avalia se é possível alterar as células do grid ou não
@author PHILIPE.POMPEU
@since 30/03/2016
@version P11
@return lResult, Verdadeiro se é possível editar
/*/
Static Function CanEdit()
	Local lResult := .T.	
	if!(ValType("lCanEdit") == "U")/*Caso o modelo seja chamado de outro lugar!*/
		lResult := lCanEdit
	endIf
Return lResult
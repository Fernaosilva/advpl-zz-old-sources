#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE 'TAFA361.CH'

//-------------------------------------------------------------------
/*{Protheus.doc} TAFA361   

Cadastro Identificação dos Períodos e Formas de Apuração do IRPJ e 
da CSLL no Ano-Calendário


@author Evandro dos Santos Oliveira	
@since 30/05/2014
@version 1.0

*/
//-------------------------------------------------------------------
Function TAFA361()

	Local oBrw := FWmBrowse():New()
	
	oBrw:SetDescription(STR0009) //"Bloco L - Lucro Líquido"
	oBrw:SetAlias("CAP")
	oBrw:SetMenuDef("TAFA361")
	CAP->(DbSetOrder(2))
	oBrw:Activate()

Return Nil 

//-------------------------------------------------------------------
/*{Protheus.doc} MenuDef                

Funcao generica MVC com as opcoes de menu

@author Evandro dos Santos Oliveira
@since 30/05/2014
@version 1.0
*/
//-------------------------------------------------------------------
Static Function MenuDef()  

Local aRotina := {}
Local aFuncao := {{ "" , "TAF361Vld" , "2" }}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA361' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA361" , , aFuncao)
EndIf

Return( aRotina )      

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Evandro dos Santos Oliveira
@since 30/05/2014
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()
	
	Local 	oStruCAP 	:= FWFormStruct( 1, 'CAP' )
	Local 	oStruCAQ 	:= FWFormStruct( 1, 'CAQ' )
	Local 	oStruCAR 	:= FWFormStruct( 1, 'CAR' )  
	Local 	oStruCAS 	:= FWFormStruct( 1, 'CAS' )  
	Local 	oStruCAT 	:= FWFormStruct( 1, 'CAT' ) 
	Local	oModel		:= Nil 
	Local   lVldModel
	
	oModel := MPFormModel():New('TAFA361',,,{|oModel|SaveModel(oModel)})
		
	lVldModel := IIf(Type("lVldModel") == "U",.F.,lVldModel)

	If lVldModel
		oStruCAP:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
	EndIf

	oModel:AddFields('MODEL_CAP', /*cOwner*/, oStruCAP )
	oModel:GetModel('MODEL_CAP'):SetPrimaryKey({"CAP_DTINI","CAP_DTFIN","CAP_IDPERA"})

	
	oModel:AddGrid( 'MODEL_CAQ', 'MODEL_CAP', oStruCAQ,,,,, { |oMdlG| LoadGrid(oMdlG, 'CAQ') } )
	oModel:GetModel('MODEL_CAQ'):SetOptional(.T.)
	oModel:GetModel('MODEL_CAQ'):SetUniqueLine({'CAQ_IDCODC'})
	
	
	oModel:AddGrid('MODEL_CAR','MODEL_CAP',oStruCAR)
	oModel:GetModel('MODEL_CAR'):SetOptional(.T.)
	oModel:GetModel('MODEL_CAR'):SetUniqueLine({'CAR_INDAVA'})
	oModel:GetModel('MODEL_CAR'):SetNoInsertLine(.T.)
	
	oModel:AddGrid('MODEL_CAS','MODEL_CAR',oStruCAS)
	oModel:GetModel('MODEL_CAS'):SetOptional(.T.)
	oModel:GetModel('MODEL_CAS'):SetUniqueLine({'CAS_IDCODC'})

	oModel:AddGrid( 'MODEL_CAT', 'MODEL_CAP', oStruCAT, ,,,, { |oMdlG| LoadGrid(oMdlG, 'CAT') } )
	oModel:GetModel('MODEL_CAT'):SetOptional(.T.)
	oModel:GetModel('MODEL_CAT'):SetUniqueLine({'CAT_IDCODC'})

	oModel:SetRelation( 'MODEL_CAQ', { { 'CAQ_FILIAL', 'xFilial( "CAQ" )' } , { 'CAQ_ID' , "CAP_ID" } }, CAQ->( IndexKey( 1 ) ) ) 
	oModel:SetRelation( 'MODEL_CAR', { { 'CAR_FILIAL', 'xFilial( "CAR" )' } , { 'CAR_ID' , "CAP_ID" } }, CAR->( IndexKey( 1 ) ) )
	oModel:SetRelation( 'MODEL_CAS', { { 'CAS_FILIAL', 'xFilial( "CAS" )' } , { 'CAS_ID' , "CAP_ID" }  , { 'CAS_INDAVA','CAR_INDAVA' } }, CAS->( IndexKey( 1 ) ) )
	oModel:SetRelation( 'MODEL_CAT', { { 'CAT_FILIAL', 'xFilial( "CAT" )' } , { 'CAT_ID' , "CAP_ID" } }, CAT->( IndexKey( 1 ) ) )
	
Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc}  LoadGrid
Funcao que carrega as informações e ordena a grid

@author Vitor Henrique
@since 25/09/2015
@version 1.0

/*/
//-------------------------------------------------------------------   
Static Function LoadGrid(oGrid, cAlias)
	Local aRet        := {}
	Local cQuery      := ''  
	Local cAliasQuery := GetNextAlias()
	Local aArea       := GetArea()
		
	If cAlias == 'CAQ'
		cQuery += " SELECT distinct CAQ_FILIAL, CAQ_ID, CAQ_IDCODC, CAQ_REGECF, CHA.CHA_CODIGO CAQ_CODCTA, CHA_DESCRI CAQ_DCODCT, CAQ_SALINI, CAQ_INDINI, CAQ_SALFIN, CAQ_INDFIN ,CAQ.R_E_C_N_O_ R_E_C_N_O_ "
		cQuery += " FROM " + RetSqlName('CAQ') +" CAQ"
		cQuery += " LEFT JOIN " + RetSqlName('CHA') + " CHA "
		cQuery += " ON CHA.CHA_ID = CAQ.CAQ_IDCODC"
		cQuery += " WHERE CAQ_FILIAL = '" + xFilial('CAQ') + "' "
		cQuery += " AND CAQ_ID = '" + CAP->CAP_ID + "' "
		cQuery += " AND CAQ.D_E_L_E_T_ = ' ' "
		cQuery += " ORDER BY CHA_CODIGO "
			
		
	ElseIf cAlias == 'CAT'
	
		cQuery += " SELECT DISTINCT CAT_FILIAL, CAT_ID, CAT_IDCODC, CAT_REGECF, CHA.CHA_CODIGO CAT_CODCTA, CHA_DESCRI CAT_DCODCT, CAT_SALFIN, CAT_INDFIN, CAT.R_E_C_N_O_  R_E_C_N_O_  "
		cQuery += " FROM " + RetSqlName('CAT') +" CAT"
		cQuery += " LEFT JOIN " + RetSqlName('CHA') + " CHA "
		cQuery += " ON CHA.CHA_ID = CAT.CAT_IDCODC"
		cQuery += " WHERE CAT_FILIAL = '" + xFilial('CAT') + "' "
		cQuery += " AND CAT_ID = '" + CAP->CAP_ID + "' "
		cQuery += " AND CAT.D_E_L_E_T_ = ' ' "
		cQuery += " ORDER BY CHA_CODIGO "		
			
	EndIf
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cAliasQuery, .F., .T. )
	
	aRet := FWLoadByAlias( oGrid, cAliasQuery, cAlias )
	(cAlias)->(DBGoto(0))


	(cAliasQuery)->(DbCloseArea())
	RestArea(aArea)
Return aRet

//-------------------------------------------------------------------
/* {Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Evandro dos Santos Oliveira
@since 02/06/2014
@version 1.0
*/
//-------------------------------------------------------------------
Static Function ViewDef()

	Local oModel		:= FWLoadModel( 'TAFA361' )
	Local oStruCAP  	:= FWFormStruct( 2, 'CAP' )
	Local oStruCAQ  	:= FWFormStruct( 2, 'CAQ' )
	Local oStruCAR  	:= FWFormStruct( 2, 'CAR' )  
	Local oStruCAS  	:= FWFormStruct( 2, 'CAS' )  
	Local oStruCAT  	:= FWFormStruct( 2, 'CAT' ) 
	Local oView      	:= FWFormView():New()
	
	oView:SetModel(oModel)
	
	oStruCAP:RemoveField('CAP_ID')
	oStruCAP:RemoveField('CAP_IDPERA')
	oStruCAQ:RemoveField('CAQ_IDCODC')
	oStruCAS:RemoveField('CAS_IDCODC')
	oStruCAT:Removefield("CAT_IDCODC")
	oView:AddField( 'VIEW_CAP', oStruCAP, 'MODEL_CAP' )

	oView:AddGrid ( 'VIEW_CAQ', oStruCAQ, 'MODEL_CAQ' )
	oView:AddGrid ( 'VIEW_CAR', oStruCAR, 'MODEL_CAR' )
	oView:AddGrid ( 'VIEW_CAS', oStruCAS, 'MODEL_CAS' )
	oView:EnableTitleView("VIEW_CAS",STR0004) 				//"Informativo da Composição de Custos"
	oView:AddGrid ( 'VIEW_CAT', oStruCAT, 'MODEL_CAT' )
	
	oView:CreateHorizontalBox('FIELDSCAP'		,020)
	oView:CreateHorizontalBox('PANFOLDER1' 	,080)

	oView:CreateFolder('FOLDER1','PANFOLDER1')
	
	oView:AddSheet('FOLDER1'	, 'ABA01'	, STR0002 )   					//"Balanço Patrimonial"
	oView:CreateHorizontalBox( 'GRIDCAQ', 100,,,'FOLDER1', 'ABA01' )
	
	oView:AddSheet('FOLDER1'	, 'ABA02'	, STR0003 )    					//"Método de Avaliação do Estoque Final" 
	oView:CreateHorizontalBox( 'GRIDCAR', 050,,,'FOLDER1', 'ABA02' )
	oView:CreateHorizontalBox( 'GRIDCAS', 050,,,'FOLDER1', 'ABA02' )	
	
	oView:AddSheet('FOLDER1'	, 'ABA03'	, STR0005 )  					//"Demonstração do Resultado Líquido no Período Fiscal"
	oView:CreateHorizontalBox( 'GRIDCAT', 100,,,'FOLDER1', 'ABA03' )
	
	oView:SetOwnerView("VIEW_CAP","FIELDSCAP")
	oView:SetOwnerView("VIEW_CAQ","GRIDCAQ")
	oView:SetOwnerView("VIEW_CAR","GRIDCAR")
	oView:SetOwnerView("VIEW_CAS","GRIDCAS")
	oView:SetOwnerView("VIEW_CAT","GRIDCAT")
	
Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.


@author Evandro dos Santos Oliveira
@since 04/06/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

	Local nOperation := oModel:GetOperation()
	
	CAQ->( dbGoTop() )
	
	Begin Transaction 
		
		If nOperation == MODEL_OPERATION_UPDATE 
			TAFAltStat( "CAP", " " )
		EndIf  
	
		FwFormCommit( oModel )
				
	End Transaction 
	
Return .T.


//-------------------------------------------------------------------
/*{Protheus.doc} TAF361Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Evandro dos Santos Oliveira
@since 03/06/2014
@version 1.0
*/                                                                                                                                          
//-------------------------------------------------------------------
Function TAF361Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro		:= {}
Local cStatus		:= ""
Local cChave		:= ""
Local cCAQKey		:= ""
Local cCASKey		:= ""
Local cCATKey		:= ""
Local aAreaCAP 		:= GetArea("CAP")
Local nSALFINA		:=	0
Local nSALFINP		:=	0
Local nSALINIA		:=	0
Local nSALINIP		:=	0
Local cIdTpCnt		:= ""
Local cTipCont		:= ""
Local cPerAPur		:= ""

Default lJob 		:= .F.

If (CAP->CAP_STATUS $ (' |1'))
	
	If !Empty(CAP->CAP_IDPERA)
		cChave := CAP->CAP_IDPERA
		xVldECFTab("CAH",cChave,1,,@aLogErro,{"CAP","CAP_PERAPU", nRecno})
	EndIf

	If CAP->CAP_DTINI > CAP->CAP_DTFIN
		aAdd( aLogErro,{ "CAP_DTFIN", "000033", "CAP", nRecno } ) //STR0033 - "A data de período final dever ser maior ou igual a data de período inicial."
	EndIf
	
	//VALIDA_PERIODO
	xVldECFReg( cAlias,"VALIDA_PERIODO", @aLogErro,{CAP->CAP_DTINI,CAP->CAP_DTFIN,CAP->CAP_IDPERA})
	
	dbSelectArea("CAQ")
	dbSetOrder(1)
		
	cCAQKey:= CAP->CAP_ID
		
	If CAQ->(MsSeek(xFilial("CAQ")+cCAQKey))
		
		Do While !CAQ->( Eof() ) .And. cCAQKey == CAQ->CAQ_ID
				
			If Empty(CAQ->CAQ_IDCODC)
				Aadd(aLogErro,{"CAQ_CODCTA","000001","CAP",nRecno}) //STR0001 - "Campo inconsistente ou vazio."
			Else
				//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := CAQ->CAQ_IDCODC
				xVldECFTab("CHA",cChave,1,,@aLogErro,{"CAP","CAQ_CODCTA", nRecno})
			EndIf
			
			If !(CAQ->CAQ_INDFIN $ "1|2")
				aAdd(aLogErro,{"CAQ_INDFIN","000002","CAP", nRecno }) 	//STR0002 "Conteúdo do campo não condiz com as opções possíveis."
			EndIf
			
			If Empty(CAQ->CAQ_REGECF)
				Aadd(aLogErro,{"CAQ_REGECF","000001","CAP",nRecno}) //STR0001 - "Campo inconsistente ou vazio."
			Else
				If !(CAQ->CAQ_REGECF $ "1|2|3|")
					aAdd(aLogErro,{"CAQ_REGECF","000002","CAP", nRecno }) //STR0002 "Conteúdo do campo não condiz com as opções possíveis."
				EndIf
			EndIf
					
			//Busca na tabela de conta referecial
			CHA->(DbSetOrder(1)) 
			If CHA->(DbSeek( xFilial("CHA") + CAQ->CAQ_IDCODC ) )
				cIdTpCnt:=	CHA->CHA_CODNAT
			EndIF
			
			//Busca o Código da Natureza
			C2R->(DbSetOrder(3)) 		
			If C2R->(DbSeek( xFilial("C2R") + cIdTpCnt) )
				cTipCont:=	C2R->C2R_CODIGO
			EndIF		
		
			//Somatório do valor do saldo inicial	
			//Se situação do saldo final for devedor, subtrai. Senão, soma.			
			If cTipCont=='01'
				If CAQ->CAQ_INDINI == '1'
					nSALINIA:= nSALINIA - CAQ->CAQ_SALINI
				Else
					nSALINIA:= nSALINIA + CAQ->CAQ_SALINI
				EndIf
			ElseIf cTipCont=='02'
				If CAQ->CAQ_INDINI == '1'
					nSALINIP:= nSALINIP - CAQ->CAQ_SALINI
				Else
					nSALINIP:= nSALINIP + CAQ->CAQ_SALINI
				EndIf
			EndIf		
		
			//Somatório do valor do saldo final	
			//Se situação do saldo final for devedor, subtrai. Senão, soma.			
			If cTipCont=='01'
				If CAQ->CAQ_INDFIN == '1'
					nSALFINA:= nSALFINA - CAQ->CAQ_SALFIN
				Else
					nSALFINA:= nSALFINA + CAQ->CAQ_SALFIN
				EndIf
			ElseIf cTipCont=='02'
				If CAQ->CAQ_INDFIN == '1'
					nSALFINP:= nSALFINP - CAQ->CAQ_SALFIN
				Else
					nSALFINP:= nSALFINP + CAQ->CAQ_SALFIN
				EndIf
			EndIf
			
		CAQ->( DbSkip() )
	EndDo
	
	//Busca o Periodo de Apuração
	cPerAPur:= Posicione("CAH",1,xFilial("CAH")+CAP->CAP_IDPERA,"CAH_CODIGO")//Posiciona no Código da Natureza
		
	//REGRA_BALANCO_SALDO_FINAL
	If ( nSALFINA + nSALFINP ) <> 0
		If cPerAPur == "A00" .OR. cPerAPur == "A12" .OR. cPerAPur == "T04"
			AADD(aLogErro,{"CAQ_SALFIN","000144","CAP",nRecno}) //STR0022 - "A soma do campo 'Vl.Cta.Ref.' deve ser igual ao campo 'Vl.Saldo Fin'."
		EndIf
	EndIf		
	
	//REGRA_BALANCO_SALDO_INICIAL
	If ( nSALINIA + nSALINIP ) <> 0
		If cPerAPur == "A00" .OR. cPerAPur == "A01" .OR. cPerAPur == "A02" .OR. cPerAPur == "A03" .OR. cPerAPur == "A04" .OR. cPerAPur == "A05" .OR. cPerAPur == "A06" .OR. cPerAPur == "A07" .OR. cPerAPur == "A08" .OR. cPerAPur == "A09" .OR. cPerAPur == "A10" .OR. cPerAPur == "A11" .OR. cPerAPur == "A12" .OR. cPerAPur == "T01"
			AADD(aLogErro,{"CAQ_SALINI","000145","CAP",nRecno}) //STR0022 - "A soma do campo 'Vl.Cta.Ref.' deve ser igual ao campo 'Vl.Saldo Fin'."
		EndIf
	EndIf	
		
EndIf


dbSelectArea("CAR")
dbSetOrder(1)

If CAR->(MsSeek(xFilial("CAR")+CAP->CAP_ID))

	If Empty( CAR->CAR_INDAVA )
		aAdd( aLogErro, { "CAR_INDAVA", "000001", "CAP", nRecno } ) //STR0001 - "Campo inconsistente ou vazio."
	Else
		If !( CAR->CAR_INDAVA $ "1|2|3|4|5|6|7|8" )
			aAdd( aLogErro, { "CAR_INDAVA", "000002", "CAP", nRecno } ) //STR0002 - "Conteúdo do campo não condiz com as opções possíveis."
		EndIf
	EndIf

	dbSelectArea("CAS")
	dbSetOrder(1)

	cCASKey:= CAR->CAR_ID

	If CAS->(MsSeek(xFilial("CAS")+cCASKey))

		Do While !CAS->( Eof() ) .And. cCASKey == CAS->CAS_ID

			If Empty(CAS->CAS_IDCODC)
				Aadd(aLogErro,{"CAS_CODCTA","000001","CAP",nRecno}) //STR0001 - "Campo inconsistente ou vazio."
			Else
			//Chave de busca na tabela FILHO ou Consulta padrao
				cChave := CAS->CAS_IDCODC
				xVldECFTab("CH6",cChave,1,,@aLogErro,{"CAP","CAS_CODCTA", nRecno})
			EndIf
	
			CAS->( DbSkip() )
		EndDo
	
	EndIF
	
EndIF
		
dbSelectArea("CAT")
dbSetOrder(1)

cCATKey:= CAP->CAP_ID

If CAT->(MsSeek(xFilial("CAT")+cCATKey))

	Do While !CAT->( Eof() ) .And. cCATKey == CAT->CAT_ID
			
		If Empty(CAT->CAT_IDCODC)
			Aadd(aLogErro,{"CAT_CODCTA","000001","CAP",nRecno}) //STR0001 - "Campo inconsistente ou vazio."
		Else
			//Chave de busca na tabela FILHO ou Consulta padrao
			cChave := CAT->CAT_IDCODC
			xVldECFTab("CHA",cChave,1,,@aLogErro,{"CAP","CAT_CODCTA", nRecno})
		EndIf
			
		If Empty(CAT->CAT_INDFIN)
			Aadd(aLogErro,{"CAT_INDFIN","000001","CAP",nRecno}) //STR0001 - "Campo inconsistente ou vazio."
		Else
			If !(CAT->CAT_INDFIN $ "1|2")
				aAdd(aLogErro,{"CAT_INDFIN","000002","CAP", nRecno }) //STR0002 "Conteúdo do campo não condiz com as opções possíveis."
			EndIf
		EndIf
			
		If Empty(CAT->CAT_REGECF)
			Aadd(aLogErro,{"CAT_REGECF","000001","CAP",nRecno}) //STR0001 - "Campo inconsistente ou vazio."
		Else
			If !(CAT->CAT_REGECF $ "1|2|3|")
				aAdd(aLogErro,{"CAT_REGECF","000002","CAP", nRecno}) 	//STR0002 "Conteúdo do campo não condiz com as opções possíveis."
			EndIf
		EndIf
		
		CAT->( DbSkip() )
	EndDo
				
EndIf
		
RestArea(aAreaCAP)
//ATUALIZO O STATUS DO REGISTRO
cStatus := Iif(Len(aLogErro) > 0,"1","0")
TAFAltStat( "CAP", cStatus )
		
Else
	
	AADD(aLogErro,{"CAP_ID","000017","CAP", nRecno})//STR0017 - Registro já validado.
	
EndIf
	
//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	VldECFLog(aLogErro)
EndIf

Return(aLogErro)
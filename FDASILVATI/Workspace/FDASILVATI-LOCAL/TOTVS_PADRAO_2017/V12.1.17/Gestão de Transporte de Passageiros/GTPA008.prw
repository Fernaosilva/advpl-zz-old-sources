#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH' 
#INCLUDE 'GTPA008.CH'
//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA008
Cadastro de Colaborador
@author Gestão de Transporte de Passageiros 
@version 12
@since 26/09/2014
@return Nil
@obs 
@sample
 /*/
 //--------------------------------------------------------------------------------------------------------
Function GTPA008()
Local oBrowse
Private aRotina	:= MenuDef()

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('GYG')
oBrowse:SetDescription(STR0001) //"Cadastro de Colaboradores"
oBrowse:Activate()

Return Nil
//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Definição do menu
@author Gestão de Transporte de Passageiros 
@version 12
@since 26/09/2014
@return Nil
@obs 
@sample
/*/
//--------------------------------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

	ADD OPTION aRotina Title STR0002 	 Action 'VIEWDEF.GTPA008A' 	OPERATION 2 ACCESS 0 // #Visualizar
	ADD OPTION aRotina Title STR0003    Action 'VIEWDEF.GTPA008'  	OPERATION 3 ACCESS 0 // #Incluir
	ADD OPTION aRotina Title STR0004    Action 'VIEWDEF.GTPA008'  	OPERATION 4 ACCESS 0 // #Alterar
	ADD OPTION aRotina Title STR0005    Action 'VIEWDEF.GTPA008'  	OPERATION 5 ACCESS 0 // #Excluir
	ADD OPTION aRotina Title STR0006    Action 'Tp008Func'  		OPERATION 3 ACCESS 0

Return aRotina
//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de dados do cadastro de colaboradores
@author Gestão de Transporte de Passageiros
@version 12
@since 26/09/2014
@return oModel
@obs 
@sample
 /*/
//--------------------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel
Local oStru 		:= FWFormStruct( 1, "GYG" )
Local bCommit		:= { |oModel| Gtp008Cmt(oModel) }

oModel := MPFormModel():New('GTPA008',/*bPreValid*/,/*bPosValid*/, bCommit )

oModel:AddFields( 'GYGMASTER', /*cOwner*/, oStru)

oModel:SetPrimaryKey({"GYG_FILIAL", "GYG_CODIGO"})

oModel:SetDescription( STR0001 )

Return oModel 

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição da visão do cadastro de colaboradores
@author Gestão de serviços 
@version 12
@since 26/09/2014
@return oView
@obs 
@sample
/*/
//--------------------------------------------------------------------------------------------------------
Static Function ViewDef()

Local oModel := FWLoadModel( 'GTPA008' )
Local oStru := FWFormStruct( 2, 'GYG' )
Local oView

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_GYG', oStru, 'GYGMASTER' )
oView:CreateHorizontalBox( 'TELA' , 100 )
oView:SetOwnerView( 'VIEW_GYG', 'TELA' )

Return oView

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ImpFunc
Importa cadastro de funcionários para cadastro de colaborador 
@author Gestão de Transporte de Passageiros 
@version 12
@since 26/09/2014
@return Nil
@obs 
@sample
 /*/
//--------------------------------------------------------------------------------------------------------
Function Tp008Func

If MsgYesNo(STR0007) //"Deseja realizar a importação de todo o cadastro de funcionários"
	Processa({|| ProcImpFunc() }, STR0008 ) //"Importa cadastro de funcionários"
Endif

Return Nil

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ProcImpFunc
Processa a importação do cadastro de funcionários para cadastro de colaborador 
@author Gestão de Transporte de Passageiros 
@version 12
@since 26/09/2014
@return Nil
@obs 
@sample
 /*/
//--------------------------------------------------------------------------------------------------------

Static Function ProcImpFunc

Local aArea		:= GetArea()
Local aAreaGYG	:= GYG->( GetArea() )
Local cFilSra 	:= xFilial("SRA")
Local aDados 		:= {}
Local aImp			:= {}
Local aNaoImp		:= {}
Local nX			:= 0
Local nZ			:= 0
Local cTxt			:= ""
Local lColLog 	:= GetMv( "MV_COLLOG",,.T. )  // Indica se deve exibir o log da importação de funcionários.

SRA->(DBGoTop())
ProcRegua(SRA->(RecCount()))
DbSelectArea("GYG")
GYG->(DbSetOrder(2)) //GYG_FILIAL+GYG_FUNCIO

aRotina := MenuDef()

lMsErroAuto := .F.

SRA->(MsSeek(cFilSra))
While SRA->(!Eof()) .And. SRA->RA_FILIAL == cFilSra
	lMsErroAuto := .F.
	IncProc(STR0009 + SRA->RA_MAT ) //"Importando funcionário "
	aDados := {}
	If !GYG->(DbSeek(xFilial("GYG")+SRA->RA_MAT))  
		Aadd(aDados,{"GYG_FILIAL"   , xFilial("GYG"), Nil})
		Aadd(aDados,{"GYG_CODIGO"   , GetSxeNum("GYG","GYG_CODIGO"), Nil})
		Aadd(aDados,{"GYG_FUNCIO"   , SRA->RA_MAT, Nil})
		Aadd(aDados,{"GYG_NOME"		, SRA->RA_NOME, Nil})
		FwMVCRotAuto(ModelDef(),"GYG",3,{{"GYGMASTER",aDados}})
		If lMsErroAuto
			Aadd(aNaoImp,	{xFilial("SRA"), SRA->RA_MAT, SRA->RA_NOME})
		EndIf
		Aadd(aImp,	{xFilial("SRA"), SRA->RA_MAT, SRA->RA_NOME})
	Else
		Aadd(aNaoImp,	{xFilial("SRA"), SRA->RA_MAT, SRA->RA_NOME})
	EndIf
	SRA->(DbSkip())
End

If lColLog
	cTxt := STR0010 + CRLF //"Funcionários importados com sucesso:" 
	For nX := 1 To Len(aImp)
		cTxT += aImp[nX][1]+" "+aImp[nX][2]+" "+aImp[nX][3] + CRLF
	Next nX	
	cTxt += STR0011 + CRLF //"Funcionários não importados ou já vinculados posteriormente:" 
	For nZ := 1 To Len(aNaoImp)
		cTxT += aNaoImp[nZ][1]+" "+aNaoImp[nZ][2]+" "+aNaoImp[nZ][3] + CRLF
	Next nZ
	
	If cTxt <> ""
		Aviso(STR0012, cTxt ,{"Ok"},3) //"Importação de Funcionários"
	EndIf
EndIf

RestArea( aAreaGYG )
RestArea( aArea )

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} Gtp008Cmt
	 Realiza a gravação do dados

@sample	Gtp008Cmt(oModel)
@param 		oModel - Model a ser utilizado para a gravação dos dados

@since		12/02/2015
@version	P12

/*/
//------------------------------------------------------------------------------
Function Gtp008Cmt(oModel)

Local aArea			:= GetArea()
Local aAreaSRA		:= SRA->( GetArea() )
Local lRet    	:= .T.
Local nOper		:= oModel:GetOperation()
Local cMatricula	:= FwFldGet("GYG_FUNCIO") 

lRet := FwFormCommit(oModel)

If lRet .AND. (nOper == MODEL_OPERATION_INSERT .OR. nOper == MODEL_OPERATION_UPDATE)

	dbSelectArea("SRA")
	SRA->(dbSetOrder(1)) //RA_FILIAL+RA_MAT    
	
	If SRA->(dbSeek(xFilial("SRA")+cMatricula))
	
		Reclock("SRA",.F.)
			SRA->RA_HABILIT := FwFldGet("GYG_CNHNUM")
			SRA->RA_DTEMCNH := FwFldGet("GYG_CNHEMS")
			SRA->RA_DTVCCNH := FwFldGet("GYG_CNHVAL") 
		SRA->(MsUnlock())	
		
	EndIf	
	
EndIf

RestArea( aAreaSRA )
RestArea( aArea )

Return(lRet)

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TP008ValFu
Valida o funcionário a ser vinculado no cadastro de colaboradores

@sample		TP008ValFu( cCodFun )

@param 			cCodFun 	- Caracter, código do funcionário

@return		Boolean
@author		Cristiane Nishizaka
@since			18/02/2015
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Function TP008ValFu( cCodFun )

Local aArea		:= GetArea()
Local aAreaGYG	:= GYG->( GetArea() )
Local lRet 		:= .T.

If cCodFun <> ""
	
	DbSelectArea("GYG")
	GYG->(DbSetOrder(2)) //GYG_FILIAL+GYG_FUNCIO
	
	// Se o código do funcionário já estiver vinculado a um colaborador.
	If GYG->(dbSeek(xFilial("GYG")+AllTrim(cCodFun)))
		Help(,,"TP008VALFU",,I18n(STR0013,{cCodFun}),1,0) //"O funcionário #1 já está vinculado a um colaborador."
		lRet := .F.
	EndIf	
EndIf	

RestArea( aAreaGYG )
RestArea( aArea )

Return lRet



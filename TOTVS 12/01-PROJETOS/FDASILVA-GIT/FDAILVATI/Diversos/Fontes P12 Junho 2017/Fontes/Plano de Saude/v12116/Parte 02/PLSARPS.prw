#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author David

@since 15/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local aArea      := GetArea("B83")
Local oModel
Local oStr1      := FWFormStruct(1,'B83')
Local oStr2      := FWFormStruct(1,'B84')
Local bLoad      := NIL
Local aVetGet02  := {}
Local aCab02     := {}
Local aHeader    := {}
Local cCodInt    := ""
Private cCodigo    := ""
 
// Cria o objeto do Modelo de Dados 
oModel := MPFormModel():New('PLSARPS',/*bPreValidacao*/,,,/*bCommit*/, /*bCancel*/ )

// Retiro do modelo um componente de formulário 
oStr1:RemoveField('B83_RELAOP')

If !lUpdateRPS
	bLoad := {||loadField(oModel) }	
EndIf

// Adiciona ao modelo uma componente de grid 
oModel:addFields('FIELD1',/*cOwner*/,oStr1,/*bPreValidacao*/,{|oMdl|PlsGrvRPS(oModel)}/*bPosValidacao*/, bLoad/*bCarga*/) 

//Defino a addGrid
oModel:addGrid('GRID1','FIELD1',oStr2)

//Setando a Primary Key
oModel:SetPrimaryKey({ "B83_FILIAL", "B83_CODIGO" } )

// Faz relacionamento entre os componentes do model 
oModel:SetRelation("GRID1", { { "B84_FILIAL", "xFilial('B83')" }, { "B84_CODIGO", "B83_CODIGO" } }, B84->( IndexKey( 1 ) ) )

// Adiciona a descrição do Modelo de Dados 
oModel:SetDescription('Modelo principal da estrutura')

// Adiciona a descrição dos Componentes do Modelo de Dados 
oModel:GetModel( 'GRID1' ):SetUniqueLine( { 'B84_CODIGO' , 'B84_CODINT', 'B84_CODPRO' , 'B84_VERSAO' , 'B84_SUSEP'} )

// Inicializo os campos da tela  
If !lUpdateRPS
	
	cCodigo := BAU->BAU_CODIGO
	CargaCols("BAW",aVetGet02,4)            
	aCab02  := aClone(aHeader)
	cCodInt := aCols[1][1]
	
	//Preenche os campos com a informação default
	oStr1:SetProperty('B83_CODIGO'	, 	MODEL_FIELD_INIT	,{||BAU->BAU_CODIGO})
	oStr1:SetProperty('B83_CODINT'	, 	MODEL_FIELD_INIT	,{||cCodInt})
	oStr1:SetProperty('B83_CLAEST'	, 	MODEL_FIELD_INIT	,{||BAU->BAU_CLAEST})
	oStr1:SetProperty('B83_CPFCGC'	, 	MODEL_FIELD_INIT	,{||BAU->BAU_CPFCGC})
	oStr1:SetProperty('B83_CNES'	, 	MODEL_FIELD_INIT	,{||POSICIONE('BB8',1,xFilial('BB8')+BAU->BAU_CODIGO, "BB8_CNES")})
	oStr1:SetProperty('B83_EST'		, 	MODEL_FIELD_INIT	,{||POSICIONE('BB8',1,xFilial('BB8')+BAU->BAU_CODIGO, "BB8_EST")})
	oStr1:SetProperty('B83_CODMUN'	, 	MODEL_FIELD_INIT	,{||POSICIONE('BB8',1,xFilial('BB8')+BAU->BAU_CODIGO, "BB8_CODMUN")})
	oStr1:SetProperty('B83_NOME'	, 	MODEL_FIELD_INIT	,{||BAU->BAU_NOME})
	oStr1:SetProperty('B83_RECPRO'	, 	MODEL_FIELD_INIT	,{||BAU->BAU_RECPRO})
	oStr1:SetProperty('B83_CONTRA'	, 	MODEL_FIELD_INIT	,{||BAU->BAU_CONTRA})
	oStr1:SetProperty('B83_DTINCT'	, 	MODEL_FIELD_INIT	,{||BAU->BAU_DTINCT})
	oStr1:SetProperty('B83_DTINSE'	, 	MODEL_FIELD_INIT	,{||BAU->BAU_DTINSE})
	oStr1:SetProperty('B83_TIPDIS'	, 	MODEL_FIELD_INIT	,{||BAU->BAU_TIPDIS})
	oStr1:SetProperty('B83_URGEME'	, 	MODEL_FIELD_INIT	,{||BAU->BAU_URGEME})
	oStr1:SetProperty('B83_ANSOPI'	, 	MODEL_FIELD_INIT	,{||BAU->BAU_ANSOPI})
EndIf

oStr2:AddTrigger( ;
	"B84_CODSEG"		, ;            // [01] Id do campo de origem
	"B84_DESSEG"		, ;            // [02] Id do campo de destino
	{ |oModel| .T. } 	, ;            // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| TrigDescSeg(oModel:GetValue("B84_CODSEG"))}  )   // [04] Bloco de codigo de execução do gatilho

RestArea(aArea)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author David

@since 15/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
Local oView
Local oModel     := ModelDef()
Local oStr1      := FWFormStruct(2, 'B83')
Local oStr2      := FWFormStruct(2, 'B84')

// Retiro do modelo um componente de formulário 
oStr2:RemoveField('B84_CODIGO')

// Cria o objeto de View 
oView := FWFormView():New()

// Define qual Modelo de dados será utilizado 
oView:SetModel(oModel)

// Adiciona no nosso View um controle do tipo formulário (antiga Enchoice) 
oView:AddField('FIELD' , oStr1,'FIELD1' )

//Adiciona no nosso View um controle do tipo Grid (antiga Getdados) 
oView:AddGrid('VIEW_GRID' , oStr2,'GRID1')  

// Cria um "box" horizontal para receber cada elemento da view 
oView:CreateHorizontalBox( 'BOXFORM1', 40)
oView:CreateHorizontalBox( 'BOXFORM2', 60)

// Relaciona o identificador (ID) da View com o "box" para exibição 
oView:SetOwnerView('FIELD','BOXFORM1')
oView:SetOwnerView('VIEW_GRID','BOXFORM2')

// Liga a identificacao do componente
oView:EnableTitleView(	'VIEW_GRID'		, 'Plano')//"Plano"
oView:EnableTitleView(	'FIELD'	, 'Vinculação RPS')//'Vinculação RPS'

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} PlsGrvRPS

Efetua a gravação manual do cabeçalho quando não existir na tabela B83
@author David Moraes

@since 15/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function PlsGrvRPS(oModel)
Local lRet       := .T.
Local aErro      := {}
Local nOperation := oModel:GetOperation()

If 	nOperation != MODEL_OPERATION_DELETE .And.;
	nOperation != MODEL_OPERATION_VIEW .And. nOperation == MODEL_OPERATION_INSERT

	If !oModel:LoadValue("FIELD1", "B83_CODIGO", oModel:GetValue( "FIELD1", "B83_CODIGO"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf

	If !oModel:LoadValue("FIELD1", "B83_CODINT", oModel:GetValue( "FIELD1", "B83_CODINT"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf
	
	If !oModel:LoadValue("FIELD1", "B83_CLAEST", oModel:GetValue( "FIELD1", "B83_CLAEST"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf
	
	If !oModel:LoadValue("FIELD1", "B83_CPFCGC", oModel:GetValue( "FIELD1", "B83_CPFCGC"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf

	If !oModel:LoadValue("FIELD1", "B83_CNES", oModel:GetValue( "FIELD1", "B83_CNES"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf

	If !oModel:LoadValue("FIELD1", "B83_EST",  oModel:GetValue( "FIELD1", "B83_EST"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf
	
	If !oModel:LoadValue("FIELD1", "B83_NOME", oModel:GetValue( "FIELD1", "B83_NOME"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf

	If !oModel:LoadValue("FIELD1", "B83_RECPRO", oModel:GetValue( "FIELD1", "B83_RECPRO"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf

	If !oModel:LoadValue("FIELD1", "B83_CONTRA", oModel:GetValue( "FIELD1", "B83_CONTRA"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf

	If !oModel:LoadValue("FIELD1", "B83_ANSOPI", oModel:GetValue( "FIELD1", "B83_ANSOPI"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf

	If !oModel:LoadValue("FIELD1", "B83_DTINCT", oModel:GetValue( "FIELD1", "B83_DTINCT"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf

	If !oModel:LoadValue("FIELD1", "B83_DTINSE", oModel:GetValue( "FIELD1", "B83_DTINSE"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf

	If !oModel:LoadValue("FIELD1", "B83_TIPDIS", oModel:GetValue( "FIELD1", "B83_TIPDIS"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf

	If !oModel:LoadValue("FIELD1", "B83_URGEME", oModel:GetValue( "FIELD1", "B83_URGEME"))
		aErro := oModel:GetErrorMessage()
		Help("",1,"HELP","PLSRPS",aErro[5]+" - "+aErro[6],1,0)
		lRet := .F.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TrigDescSeg

Gatilha a descrição  da segmentação
@author David Moraes

@since 15/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function TrigDescSeg(cCodSeg)
Local cVar := ""

BI6->(DbSelectArea('BI6'))
BI6->(DbSetOrder(1))
If BI6->(DbSeek(XFILIAL("BI6")+cCodSeg))
	cVar := BI6->BI6_DESCRI
Else
	cVar := ""
EndIf

Return cVar

//-------------------------------------------------------------------
/*/{Protheus.doc} loadField

Carrega o Filed com as informações atualizadas
@author David Moraes

@since 15/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function loadField(oModel)
Local aVetGet02  := {}
Local aCab02     := {}
Local aHeader    := {}
Local aLoad      := {}
Local cCodInt    := ""

Private cCodigo    := ""

	cCodigo := BAU->BAU_CODIGO
	
	CargaCols("BAW",aVetGet02,4)            
	aCab02  := aClone(aHeader)
	cCodInt := aCols[1][1]

   aAdd(aLoad, {xFilial('B83'),;
    				BAU->BAU_CODIGO,;
    				cCodInt,;
    				BAU->BAU_CLAEST,;
    				IIF(Len(BAU->BAU_CPFCGC) <= 14,Transform(BAU->BAU_CPFCGC,StrTran(PicPes("F"),"%C","")),Transform(BAU->BAU_CPFCGC,StrTran(PicPes("J"),"%C",""))),;
    				POSICIONE('BB8',1,xFilial('BB8')+BAU->BAU_CODIGO, "BB8_CNES"),;
    				POSICIONE('BB8',1,xFilial('BB8')+BAU->BAU_CODIGO, "BB8_CODMUN"),;
    				POSICIONE('BB8',1,xFilial('BB8')+BAU->BAU_CODIGO, "BB8_EST"),;
    				BAU->BAU_NOME,;
    				BAU->BAU_RECPRO,;
    				BAU->BAU_CONTRA,;
					BAU->BAU_DTINCT,;
					BAU->BAU_DTINSE,;
					BAU->BAU_TIPDIS,;
					BAU->BAU_URGEME,;
					BAU->BAU_ANSOPI}) //dados
   aAdd(aLoad, B83->(RECNO())) //recno

Return aLoad

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Plsa360Pic ³ Autor ³ Eduardo Motta       ³ Data ³ 05.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a picture do campo BAU_CPFCGC                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PlsaPicB83()
Return PicPes(BAU->BAU_TIPPE)


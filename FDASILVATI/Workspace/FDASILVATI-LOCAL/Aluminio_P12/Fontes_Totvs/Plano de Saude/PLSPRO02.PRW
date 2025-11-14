#INCLUDE "PLSPRO02.ch"
/*/PLSPRO02
Cadastro dos Sinalizadores da Promoção(Promoção à Saúde)

@author Saúde
@since 09/2012
@version P11.5
/*/

Function PLSPRO02()
Local oBrowse

Private cTipArq 	:= "*.HTML|*.htm|*.html|*.HTM"
Private cRetDArq	:= ""

oBrowse := FWmBrowse():New()
oBrowse:SetAlias( 'BOJ' )
oBrowse:SetDescription( 'Sinalizadores/Alertas' )
oBrowse:Activate()

Return( NIL )


//-------------------------------------------------------------------
Static Function MenuDef()
Private aRotina := {}

aAdd( aRotina, { 'Pesquisar' , 				'PesqBrw'         , 0, 1, 0, .T. } )
aAdd( aRotina, { STR0004, 			   		'VIEWDEF.PLSPRO02', 0, 2, 0, NIL } ) //'Visualizar'
aAdd( aRotina, { STR0005  , 				'VIEWDEF.PLSPRO02', 0, 3, 0, NIL } )//'Incluir'
aAdd( aRotina, { STR0006  , 				'VIEWDEF.PLSPRO02', 0, 4, 0, NIL } )//'Alterar'
aAdd( aRotina, { STR0007  , 				'VIEWDEF.PLSPRO02', 0, 5, 0, NIL } )//'Excluir'
aAdd( aRotina, { STR0008  , 				'VIEWDEF.PLSPRO02', 0, 8, 0, NIL } )//'Imprimir'
aAdd( aRotina, { STR0009  , 				'VIEWDEF.PLSPRO02', 0, 9, 0, NIL } )//'Copiar'

//oView:AddUserButton( 'Banco do Conhecimento', 'CLIPS', {|oView| Pro90Bco()} )
Return aRotina


//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruBOJ := FWFormStruct( 1, 'BOJ', /*bAvalCampo*/, /*lViewUsado*/ )
Local oStruBOU := FWFormStruct( 1, 'BOU', /*bAvalCampo*/, /*lViewUsado*/ )
// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( STR0001, /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ ) //'Sinalizadores/Alertas'

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'BOJMASTER', NIL, oStruBOJ )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oModel:AddGrid( 'BOUDETAIL', 'BOJMASTER', oStruBOU, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( 'BOUDETAIL', { { 'BOU_FILIAL', 'xFilial( "BOU" ) ' } , { 'BOU_CODSIN', 'BOJ_CODSIN' } } ,  BOU->( IndexKey( 1 ) ) )

//Define que o preenchimento é opcional para o GRID

oModel:SetOptional("BOUDETAIL", .T. )

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0001 ) //'Sinalizadores/Alertas'

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'BOJMASTER' ):SetDescription( STR0001 ) //'Sinalizadores/Alertas'
oModel:GetModel( 'BOUDETAIL' ):SetDescription( STR0002  ) //'Cadastro de Email´s'

//Valida se existem codigos duplicados no aCols
oModel:GetModel('BOUDETAIL'):SetUniqueLine({'BOU_EMAIL'})

Return oModel

//-------------------------------------------------------------------
Static Function ViewDef()
// Cria a estrutura a ser usada na View
Local oStruBOJ := FWFormStruct( 2, 'BOJ' )
Local oStruBOU := FWFormStruct( 2, 'BOU' )

 // Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel   := FWLoadModel( 'PLSPRO02' )

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_BOJ' , oStruBOJ, 'BOJMASTER'   )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  'VIEW_BOU' , oStruBOU, 'BOUDETAIL'   )

// Criar "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'GERAL', 50 )
oView:CreateHorizontalBox( 'GRID', 50 )

// Cria Folder na view
oView:CreateFolder( 'PASTA', 'GRID' )

// Cria pastas nas folders
oView:AddSheet( 'PASTA', "ABABOU", STR0002  ) //'Cadastro de Email´s'

//createHorizontalBox(cID,nPercHeight,cIDOwner,lFixPixel,cIDFolder,cIDSheet)
oView:CreateHorizontalBox( 'GRIDBOU', 100,,, 'PASTA', "ABABOU" )

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_BOJ' , 'GERAL'  )
oView:SetOwnerView( 'VIEW_BOU' , 'GRIDBOU'  )

oView:EnableTitleView( 'VIEW_BOJ' )

Return oView 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSPRODIR ³ Autor ³ Saude              ³ Data ³ 20.09.2012  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta diretorio do servidor                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSPRODIR()
 
Local aArea   := getArea()
Local cTipo	:= ""
Local cDirArq	:= ""
Local cCpoVld := ReadVar()

If Type("cTipArq") # "U"
	cTipo := cTipArq
EndIf
cDirArq := cGetFile(cTipo,STR0003,1 ,"c:\",.T.,GETF_LOCALHARD + GETF_NETWORKDRIVE) //"Selecione o Arquivo"
If !Empty(cCpoVld)
	&(cCpoVld) := cDirArq
EndIf
If Type("cRetDArq") # "U"
	cRetDArq := cDirArq
Endif
                                  
RestArea(aArea)
Return(.T.)  

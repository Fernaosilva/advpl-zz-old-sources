#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSCADREC   บAutor  ณMicrosiga           บ Data ณ  09/18/12  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cadastro de receitas						                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SEGMENTO SAUDE VERSAO 11.5                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PLSCADREC()
Local oBrowse

oBrowse := FWmBrowse():New()
oBrowse:SetAlias( 'B4F' )
oBrowse:SetDescription('Cadastro de Receitas')
oBrowse:Activate()

Return( NIL )

//-------------------------------------------------------------------
Static Function MenuDef()

Private aRotina := {}

aAdd( aRotina, { 'Pesquisar' , 				'PesqBrw'         , 0, 1, 0, .T. } )
aAdd( aRotina, { 'Visualizar', 				'VIEWDEF.PLSCADREC', 0, 2, 0, NIL } )
aAdd( aRotina, { 'Incluir'   , 				'VIEWDEF.PLSCADREC', 0, 3, 0, NIL } ) 
aAdd( aRotina, { 'Alterar'   , 				'VIEWDEF.PLSCADREC', 0, 4, 0, NIL } ) 
aAdd( aRotina, { 'Excluir'   , 				'VIEWDEF.PLSCADREC', 0, 5, 0, NIL } )
aAdd( aRotina, { 'Imprimir'  , 				'VIEWDEF.PLSCADREC', 0, 8, 0, NIL } )
aAdd( aRotina, { 'Copiar'    , 				'VIEWDEF.PLSCADREC', 0, 9, 0, NIL } )
Return aRotina

//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados

STATIC oModelRec

// Cria o objeto do Modelo de Dados

Local oStrB4F := FWFormStruct(1,'B4F')
Local oStrB7D := FWFormStruct(1,'B7D')

oModelRec := MPFormModel():New( 'Cadastro de Receitas', , {|oModel|RelB1NB4F(oModel)}/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulแrio de edi็ใo por campo
oModelRec:AddFields( 'B4FMASTER', NIL, oStrB4F )
oModelRec:SetPrimaryKey( { "B4F_FILIAL", "B4F_CODREC" } )

// Faz relaciomaneto entre os compomentes do model
oModelRec:addGrid('B7D','B4FMASTER',oStrB7D)
oModelRec:SetRelation('B7D', { { 'B7D_FILIAL', 'xFilial( "B7D" )'  }, { 'B7D_CODREC', 'B4F_CODREC' } }, B7D->(IndexKey(3)) )

// Adiciona a descricao do Modelo de Dados
oModelRec:SetDescription( 'Cadastro de Receitas' )

// Adiciona a descricao do Componente do Modelo de Dados
oModelRec:GetModel( 'B4FMASTER' ):SetDescription( 'Cadastro de Receitas' )
oModelRec:GetModel( 'B7D' ):SetDescription( 'Medicamentos' ) 

//Valida se existem codigos duplicados no aCols
oModelRec:GetModel('B7D'):SetUniqueLine( { 'B7D_CODMED' } )

//permite salvar linha vazia no grid 
//oModelNOT:GetModel('B7D'):SetOptional( .T. )

Return oModelRec

//-------------------------------------------------------------------
Static Function ViewDef()  

// Cria a estrutura a ser usada na View
Local oStrB7D := FWFormStruct( 2, 'B7D' )

// Cria a estrutura a ser usada na View
Local oModel   := FWLoadModel( 'PLSCADREC' )
Local oStruB4F := FWFormStruct(2, 'B4F')
Local oView    := FWFormView():New()

// Define qual o Modelo de dados serแ utilizado

oView:SetModel( oModel )
oView:AddField('B4F' , oStruB4F,'B4FMASTER' )
oView:AddGrid('VIEW_B7D' , oStrB7D,'B7D')

oView:SetViewAction( 'BUTTONOK', { |oView| } )

oView:CreateHorizontalBox( 'BOX1', 50)
oView:CreateVerticalBox( 'FORMB4F', 100, 'BOX1')
oView:CreateHorizontalBox( 'BOX4', 50)
oView:CreateFolder( 'FOLDER5', 'BOX4')

oView:AddSheet('FOLDER5','B7D','Medicamentos')

oView:CreateHorizontalBox( 'FORMB7D', 100, /*owner*/, /*lUsePixel*/, 'FOLDER5', 'B7D')

oView:SetOwnerView('B4F','FORMB4F')
oView:SetOwnerView('VIEW_B7D','FORMB7D')

// Define campos que terao Auto Incremento
oView:AddIncrementField('VIEW_B7D', 'B7D_SEQUEN' )

//REMOVE O CAMPO DA TELA

oStrB7D:RemoveField('B7D_CODREC')
oStrB7D:RemoveField('B7D_BENEFI')
oStruB4F:RemoveField('B4F_CODFAM')

Return oView

/*ษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetCodPad()   บAutor  ณThiago Guilherme   บ Data ณ  28/05/15บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna o codPad para a consulta padrใo CODMED             บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
FUNCTION RetCodPad()
LOCAL cRet := oModelRec:GetValue( 'B7D', 'B7D_CODPAD' )	

Return cRet

/*ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetDesMed()   บAutor  ณThiago Guilherme   บ Data ณ  28/05/15บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza descri็ใo do medicamento quando o c๓digo ้ digitadoบฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
FUNCTION RetDesMed()

LOCAL cCodTbPrc := xFilial("BR8") + oModelRec:GetValue( 'B7D', 'B7D_CODPAD' ) + oModelRec:GetValue( 'B7D', 'B7D_CODMED' )		
oModelRec:SetValue( 'B7D', 'B7D_CODPAD', Posicione("BR8",1,cCodTbPrc,"BR8_DESCRI") )		

Return .T.

/*ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetDesMed()   บAutor  ณThiago Guilherme   บ Data ณ  28/05/15บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza descri็ใo do medicamento quando o c๓digo ้ digitadoบฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
FUNCTION RetMatric()
		
oModelRec:SetValue( 'B7D', 'B7D_BENEFI', M->B4F_MATRIC )		
oModelRec:SetValue( 'B4FMASTER', 'B4F_CODFAM', SUBSTR(M->B4F_MATRIC,1,14) )

Return .T.

/*ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRelB1NB4F()   บAutor  ณThiago Guilherme   บ Data ณ  28/05/15บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Nใo permite excluir receitas vinculadas a protocolos		  บฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
FUNCTION RelB1NB4F(oModel)

lRet := .T.

If oModel:GetOperation() == MODEL_OPERATION_DELETE		
	dbSelectArea("B1N")		
	dbSetOrder(4)
	
	If B1N->(dbSeek(xfilial("B1N") + B4F->B4F_CODREC))
		lRet := .F.
		Help( ,, 'Help',, "Nใo serแ possํvel excluir esta receita, pois esta vinculada a um ou mais protocolos.", 1, 0 )
	EndIf
EndIf 

Return lRet

/*ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValdDtVal()   บAutor  ณThiago Guilherme   บ Data ณ  28/05/15บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo dos campos de validade do medicamento		  บฑฑ
nCpoDt: 1 - data inicial|| 2 - Data final
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
FUNCTION ValdDtVal(nCpoDt)

Local lRet := .F.
Local dDtIni := oModelRec:GetValue( 'B7D', 'B7D_DTVINI' )
Local dDtFin := oModelRec:GetValue( 'B7D', 'B7D_DTFVAL' )
 
if nCpoDt == 1
	                                                         
	If EMPTY(dDtFin) .OR. dDtIni <= dDtFin
		lRet := .T.
	EndIf
ElseIf nCpoDt == 2

	If EMPTY(dDtIni) .OR. dDtIni <= dDtFin
		lRet := .T.
	EndIf
EndIf

Return lRet

/*ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLimpCmp   บAutor  ณThiago Guilherme   บ Data ณ  28/05/15บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Limpa campos 
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
FUNCTION LimpCmp()

M->B4F_REGSOL := ""
M->B4F_NOMSOL := ""
Return .T.
#INCLUDE "AGRA640.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//-----------------------------------------------------------------------------------------------------------
// Cadastro de LAYOUT
//-----------------------------------------------------------------------------------------------------------
Function AGRA640()
Local oBrowse

//Instancia o objeto Browse
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('DX1')
oBrowse:SetDescription( STR0001 ) //"Cadastro de Layout de importação de arquivos"
//Ativa o Browse
oBrowse:Activate()

Return NIL
                  
Static Function MenuDef()
Local aRotina := {}    

ADD OPTION aRotina Title STR0002	Action 'VIEWDEF.AGRA640' 	OPERATION 2 ACCESS 0 //'Visualizar'
ADD OPTION aRotina Title STR0003 	Action 'VIEWDEF.AGRA640' 	OPERATION 3 ACCESS 0 //'Incluir'
ADD OPTION aRotina Title STR0004	Action 'VIEWDEF.AGRA640'	OPERATION 4 ACCESS 0 //'Alterar'
ADD OPTION aRotina Title STR0005	Action 'VIEWDEF.AGRA640'	OPERATION 5 ACCESS 0 //'Excluir'

Return aRotina

//============================================================
// Retorna o modelo de Dados da rotina de Cadastro de Layout
//============================================================
Static Function ModelDef()

Local oModel   	:= Nil
Local oStruDX1 	:= FwFormStruct( 1, "DX1" )//Layout
Local oStruDX2 	:= FwFormStruct( 1, "DX2" )//Estrutura do Layout de importação

oModel := MpFormModel():New( 'AGRA640',/*bPre*/,,, /*bCancel*/ )
oModel:SetDescription( STR0006 ) //'Modelo de dados do Layout do arquivo de importação'

oModel:AddFields( 'CABEC', /*cOwner*/, oStruDX1 )
oModel:GetModel( "CABEC" ):SetDescription( STR0007 ) //'Dados do Layout'

oModel:AddGrid( 'ITEM', 'CABEC', oStruDX2)                    
oModel:GetModel( "ITEM" ):SetDescription( STR0008 ) //'Dados dos Itens do Layout'

oModel:SetRelation( 'ITEM', { { 'DX2_FILIAL', 'xFilial( "DX2" )' }, { 'DX2_LAYOUT', 'DX1_CODIGO' } }, DX2->( IndexKey( ) ) )

//Controle de campo duplicado
oModel:GetModel( 'ITEM' ):SetUniqueLine( { 'DX2_CAMPO' } )

oModel:SetPrimaryKey( {"DX1_FILIAL","DX1_CODIGO"} )

Return oModel

//=======================================================
// Retorna a View (tela) da rotina de Cadastro de Layout
//=======================================================
Static Function ViewDef()

Local oView		:= Nil
Local oModel	:= FwLoadModel( "AGRA640" )
Local oStruDX1 	:= FwFormStruct( 2, "DX1" ) // Layout
Local oStruDX2 	:= FwFormStruct( 2, "DX2" ) // Estrutura do Layout

oView := FwFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_DX1', oStruDX1, 'CABEC' )
oView:AddGrid( 'VIEW_DX2' , oStruDX2, 'ITEM')  

oView:CreateHorizontalBox( 'SUPERIOR', 15 )
oView:CreateHorizontalBox( 'INFERIOR', 85 )

oView:SetOwnerView( 'VIEW_DX1', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_DX2', 'INFERIOR' )

// Remove campos da estrutura do modelo de dados
oStruDX2:RemoveField("DX2_LAYOUT")

// Seta o Campo incremental da Grid
oView:AddIncrementField( 'VIEW_DX2', 'DX2_ITEM' )

Return oView

//
// Retorna o conteudo escolhido na consulta
//
Function AGRA640F3() 
Local oModel	:= FWModelActive()
Local oView		:= FWViewActive()
Local aCpos     := {}       	//Array com os dados
Local aRet      := {}       	//Array do retorno da opcao selecionada
Local oDlg                  	//Objeto Janela
Local oLbx                  	//Objeto List box
Local cTitulo   := STR0009	 //"Tabela DX7"
Local cNoCpos   := "DX7_FILIAL|DX7_LAB|DX7_UNI|DX7_SAFRA"
Local lRet 		:= .F.
	    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procurar campo no SX3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
SX3->(dbSetOrder(1))
SX3->(dbSeek("DX7"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega o vetor com os campos da tabela selecionada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !SX3->(Eof()) .And. X3_ARQUIVO == "DX7"
   
   If X3USO(SX3->X3_USADO) .AND. SX3->X3_CONTEXT <> "V" .AND. !AllTrim(SX3->X3_CAMPO) $ cNoCpos
	   aAdd( aCpos, { SX3->X3_CAMPO, SX3->X3_TITULO } )
   EndIf
   
   SX3->(DbSkip())
   
Enddo

If Len( aCpos ) > 0

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,500 PIXEL
	
	   @ 10,10 LISTBOX oLbx FIELDS HEADER STR0010, STR0011  SIZE 230,95 OF oDlg PIXEL	 //"Campo"###"Titulo"
	
	   oLbx:SetArray( aCpos )
	   oLbx:bLine     	:= {|| {aCpos[oLbx:nAt,1], aCpos[oLbx:nAt,2]}}
	   oLbx:bLDblClick 	:= {|| {oDlg:End(), aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2]}}} 	                   

	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION (oDlg:End(), aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2]})  ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER

	oModel:SetValue('ITEM', 'DX2_CAMPO', IIF(Len(aRet) > 0, aRet[1],"") )	
	oModel:SetValue('ITEM', 'DX2_NOME' , IIF(Len(aRet) > 0, aRet[2],"") )	
	 
	If Len(aRet) > 0  
		lRet := .T.
		SX3->(dbSetOrder(2))
		SX3->(dbSeek(aRet[1]))
	EndIf
	
EndIf	

oView:Refresh()
Return lRet
#INCLUDE "TMSA710.ch"
#INCLUDE "PROTHEUS.CH"

//===========================================================================================================
/* Cadastramento de Distancias
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 		10/01/2013
@return 	*/
//===========================================================================================================
Function TMSA710( nOpcAuto, aRotAuto )

Local oMBrowse	:= Nil
Local l710Auto	:= ( ValType( aRotAuto ) == "A" )
Local aAutoCab	:= {}

Private aRotina	:= MenuDef()

Default nOpcAuto	:= 0

AjustaSX2()
AjustaSX3()

If l710Auto
//===========================================================================================================
// Chamada da rotina automatica através do MVC
//===========================================================================================================
	aAutoCab   := Aclone( aRotAuto )
	FwMvcRotAuto( ModelDef(), 'DVA', nOpcAuto, { { 'MdFieldDVA', aAutoCab } } )  
	
Else
//===========================================================================================================
// Funcao de BROWSE
//===========================================================================================================
	oMBrowse	:= FwMBrowse():New()
	oMBrowse:SetAlias( 'DVA' )
	oMBrowse:SetDescription( OemToAnsi(STR0001) )
	oMBrowse:Activate()

EndIf

Return Nil

//===========================================================================================================
/* Retorna o modelo de Dados da rotina Cadastro de Distancias
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 		10/01/2013
@return 	oModel - Modelo de Dados */
//===========================================================================================================
Static Function ModelDef()

Local oModel := Nil
Local oStruDVA := FwFormStruct( 1, 'DVA' )

oModel := MpFormModel():New( 'TMSA710', /*bPre*/, /*bPost*/, /*bCommit*/, /*bCancel*/ )

oModel:SetDescriptin( STR0001 )

oModel:AddFields( 'MdFieldDVA', Nil, oStruDVA )

oModel:SetPrimaryKey( { 'DVA_FILIAL', 'DVA_CDRORI', 'DVA_CDRDES', 'DVA_TIPTRA' } )

Return( oModel )

//===========================================================================================================
/* Retorna a View (tela) da rotina Cadastro de Distancias
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 		10/01/2013
@return 	oView -  */
//===========================================================================================================
Static Function ViewDef()

Local oModel	:= FwLoadModel( 'TMSA710' )
Local oView		:= Nil
Local oStruDVA	:= FwFormStruct( 2, 'DVA' )

oView := FwFormView():New()

oView:SetModel( oModel )

oView:CreateHorizontalBox( 'Field'	, 100 )

oView:AddField( 'VwFieldDVA', oStruDVA, 'MdFieldDVA'	)

oView:SetOwnerView( 'VwFieldDVA'	, 'Field'	)

Return( oView ) 

//===========================================================================================================
/* Retorna as operações disponiveis para o Cadastro de Distancias
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 		10/01/2013
@return 	aRotina - Array com as opçoes de Menu */
//===========================================================================================================
Static Function MenuDef()

Local aRotina		:= {	{ STR0002		,"AxPesqui"				,0 , 1,,.F. },;  	//"Pesquisar"
							{ STR0003		,"VIEWDEF.TMSA710"		,0 , 2 },;  		//"Visualizar"
							{ STR0004		,"VIEWDEF.TMSA710"		,0 , 3 },;  		//"Incluir"
							{ STR0005		,"VIEWDEF.TMSA710"		,0 , 4 },;  		//"Alterar"
							{ STR0006		,"VIEWDEF.TMSA710"		,0 , 5 } }  		//"Excluir"
Return( aRotina )


//-----------------------------------------------------------------------------------------------------------
/* Ajusta SX3 
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 	05/10/2012
@return 	*/
//-----------------------------------------------------------------------------------------------------------
Static Function AjustaSX3()

Local aAreaSX3	:= SX3->(GetArea())
Local cReserv	:= "" 
Local cUsado	:= "" 

SX3->( DbSetOrder( 2 ) ) 
If SX3->( DbSeek( "B1_TIPO" ) ) .And. X3Obrigat( "B1_TIPO" )
	cReserv  := SX3->X3_RESERV // Obrigatorio e Usado (Não podendo tirar de uso nem de obrigatorio)
	cUsado   := SX3->X3_USADO  // Usado em Todos os módulos
EndIf

If !Empty( cReserv ) .And. !Empty( cUsado )
	If SX3->( DbSeek( "DVA_CDRORI" ) ) .And. SX3->X3_USADO <> cUsado
		RecLock( "SX3", .F. )
			SX3->X3_RESERV  := cReserv
			SX3->X3_USADO   := cUsado
		SX3->( MsUnlock() )
	EndIf
	If SX3->( DbSeek( "DVA_CDRDES" ) ) .And. SX3->X3_USADO <> cUsado
		RecLock( "SX3", .F. )
			SX3->X3_RESERV := cReserv
			SX3->X3_USADO  := cUsado
		SX3->( MsUnlock() )
	EndIf
	If SX3->( DbSeek( "DVA_TIPTRA" ) ) .And. SX3->X3_USADO <> cUsado
		RecLock( "SX3", .F. )
			SX3->X3_RESERV := cReserv
			SX3->X3_USADO  := cUsado
		SX3->( MsUnlock() )
	EndIf
	If SX3->( DbSeek( "DVA_KM" ) ) .And. SX3->X3_USADO <> cUsado
		RecLock( "SX3", .F. )
			SX3->X3_RESERV  := cReserv
			SX3->X3_USADO   := cUsado
		SX3->( MsUnlock() )
	EndIf
EndIf

RestArea( aAreaSX3 )
	
Return()

//===========================================================================================================
/* Ajusta tabela SX2
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 		14/11/2012
@return 	Nil */
//===========================================================================================================
Static Function AjustaSX2()

Local aArea := GetArea() 

SX2->( dbSetOrder(1) )
If SX2->(FieldPos("X2_SYSOBJ")) > 0
	If SX2->( dbSeek( "DVA" ) ) .And. Empty( SX2->X2_SYSOBJ )
		RecLock("SX2",.F.)
		Replace SX2->X2_SYSOBJ With "TMSA710"
		SX2->(MsUnlock())
	EndIf
EndIf

RestArea(aArea)

Return(Nil)  
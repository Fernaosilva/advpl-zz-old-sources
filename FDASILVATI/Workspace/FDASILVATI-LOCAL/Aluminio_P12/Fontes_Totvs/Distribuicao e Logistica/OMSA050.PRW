#Include "Protheus.ch"
#Include "OMSA050.CH"
#Include "FWMVCDEF.CH"

//===========================================================================================================
/* Cadastramento de Ajudante
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 		13/11/2012
@return 	*/
//===========================================================================================================
Function OMSA050( aRotAuto, nOpcAuto )

Local oMBrowse	:= Nil
Local l050Auto	:= ( ValType( aRotAuto ) == "A" )
Local aAutoCab	:= {}

Private aRotina	:= MenuDef()

Default nOpcAuto	:= 0

AjustaHelp() //-- Ajusta os Help's
AjustaSX2()  //-- Ajusta o SX2
AjustaSx3()  //-- Ajusta o SX3

If l050Auto
//===========================================================================================================
// Chamada da rotina automatica através do MVC
//===========================================================================================================
	aAutoCab   := Aclone( aRotAuto )
	FwMvcRotAuto( ModelDef(), "DAU", nOpcAuto, { { "MdFieldDAU", aAutoCab } } )  

Else
//===========================================================================================================
// Funcao de BROWSE
//===========================================================================================================
	oMBrowse	:= FwMBrowse():New()
	oMBrowse:SetAlias( "DAU" )
	oMBrowse:SetDescription( OemToAnsi(STR0001) )
	oMBrowse:Activate()

EndIf

Return

//===========================================================================================================
/* Retorna o modelo de Dados da rotina Cadastro de Ajudante
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 		13/11/2012
@return 	oModel - Modelo de Dados */
//===========================================================================================================

Static Function ModelDef()

Local oModel	:= Nil
Local oStruDAU	:= FwFormStruct( 1, "DAU" )

oModel	:= MpFormModel():New( "OMSA050", /*bPre*/, { |oModel| PosVldMdl( oModel ) },  { |oModel| CommitMdl( oModel ) }, /*bCancel*/ )

oModel:SetDescription( OemToAnsi(STR0001) )

oModel:AddFields( "MdFieldDAU", Nil, oStruDAU )

oModel:SetPrimaryKey( { "DAU_FILIAL", "DAU_COD" } )

Return( oModel )

//===========================================================================================================
/* Retorna a View (tela) da rotina Cadastro de Ajudante
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 		14/11/2012
@return 	oView -  */
//===========================================================================================================
Static Function ViewDef()

Local oModel	:= FwLoadModel( "OMSA050" )
Local oView		:= Nil
Local oStruDAU	:= FwFormStruct( 2, "DAU" )

oView := FwFormView():New()

oView:SetModel( oModel )

oView:CreateHorizontalBox( "Field"	, 100 )

oView:AddField( "VwFieldDAU", oStruDAU, "MdFieldDAU"	)

oView:SetOwnerView( "VwFieldDAU"	, "Field"	)

Return( oView )

//===========================================================================================================
/* PÓS validacao do Model
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 		14/11/2012
@return 	lRet */
//===========================================================================================================
Static Function PosVldMdl( oMdl )

Local lRet    := .T.
Local aArea	:= GetArea()
Local nOpcx	:= oMdl:GetOperation()

If nOpcx == MODEL_OPERATION_INSERT .Or. nOpcx == MODEL_OPERATION_UPDATE

	If lRet
		If ExistBlock( "OM050VLD" )
			lRet := ExecBlock( "OM050VLD", .F., .F. )
		EndIf
	EndIf

EndIf

RestArea( aArea )

Return( lRet )

//===========================================================================================================
/* Gravação do Model
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 		14/11/2012
@return 	lRet */
//===========================================================================================================
Static Function CommitMdl( oMdl )

Local lRet	:= .T.
Local nOpcx	:= oMdl:GetOperation()

lRet := FwFormCommit( oMdl )

//-- Ponto de Entrada apos a gravacao dos dados
If ExistBlock("OS050GRV")
	ExecBlock("OS050GRV",.F.,.F.,{nOpcx})
EndIf

Return( lRet )

//===========================================================================================================
/* Retorna as operações disponiveis para o Cadastro de Ajudante
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 		14/11/2012
@return 	aRotina - Array com as opçoes de Menu */
//===========================================================================================================
Static Function MenuDef()

Local aRotina		:= {	{ STR0002		,"AxPesqui"				,0 , 1,,.F. },;  	//"Pesquisar"
							{ STR0003		,"VIEWDEF.OMSA050"		,0 , 2 },;  		//"Visualizar"
							{ STR0004		,"VIEWDEF.OMSA050"		,0 , 3 },;  		//"Incluir"
							{ STR0005		,"VIEWDEF.OMSA050"		,0 , 4 },;  		//"Alterar"
							{ STR0006		,"VIEWDEF.OMSA050"		,0 , 5 } }  		//"Excluir"

Return( aRotina )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSx3 ³ Autor ³ HEnry Fila            ³ Data ³ 29.06.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ajusta a validacao de campossole na Dele‡Æo)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMS                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revisao  ³                                          ³ Data ³          ³±±
±±³          ³                                          ³      ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx3()
Local aAreaSX3 := SX3->(GetArea())
Local nTamNome := 0

SX3->(dbSetOrder(2))
If SX3->(MsSeek("DAU_NOME"))

	If "texto()" $ SX3->X3_VALID

		RecLock("SX3",.F.)
			SX3->X3_VALID := ""
		MsUnlock()

		SX3->(dbSetOrder(2))
		If SX3->(MsSeek("DAU_NREDUZ"))
			RecLock("SX3",.F.)
				SX3->X3_VALID := ""
			MsUnlock()
		Endif

		SX3->(dbSetOrder(2))
		If SX3->(MsSeek("DAU_END"))
			RecLock("SX3",.F.)
				SX3->X3_VALID := ""
			MsUnlock()
		Endif

		SX3->(dbSetOrder(2))
		If SX3->(MsSeek("DAU_BAIRRO"))
			RecLock("SX3",.F.)
				SX3->X3_VALID := ""
			MsUnlock()
		Endif

		SX3->(dbSetOrder(2))
		If SX3->(MsSeek("DAU_MUN"))
			RecLock("SX3",.F.)
				SX3->X3_VALID := ""
			MsUnlock()
		Endif

		SX3->(dbSetOrder(2))
		If SX3->(MsSeek("DAU_EST"))
			RecLock("SX3",.F.)
				SX3->X3_VALID := 'Vazio() .Or. ExistCpo("SX5","12"+M->DAU_EST)'
			MsUnlock()
		Endif

		SX3->(dbSetOrder(2))
		If SX3->(MsSeek("DAU_CEP"))
			RecLock("SX3",.F.)
				SX3->X3_VALID := ""
			MsUnlock()
		Endif

	Endif

Endif

//-- Compatibilizado tamanho do campo "Nome Fornec" (DA4_NOMFOR) conforme campo "Razao Social" (A2_NOME) para nao gerar Help NOFWIDTH.
SX3->(dbSetOrder(2))
If SX3->(MsSeek("A2_NOME"))
	nTamNome := SX3->X3_TAMANHO
	If SX3->(MsSeek("DAU_NOMFOR") .And. X3_TAMANHO <> nTamNome)
		RecLock("SX3",.F.)
		Replace SX3->X3_Tamanho With nTamNome
		SX3->(MsUnlock())
	EndIf
EndIf

RestArea( aAreaSX3 )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma: ³AjustaHelpºAutor: ³David dos Santos    ºData: ³10/06/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.:    ³Ajusta os Help's                                          º±±
±±º          ³                                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso:      ³ AP                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaHelp()
Local aHlpPor := {}
Local aHlpEng := {}
Local aHlpSpa := {}

aHlpPor := { "O Ajudante esta em uso no "     ,"Cadastro de Montagem de Carga,"    ,"exclusao nao permitida." }
aHlpEng := { "The Helper is in use in the "   ,"Registration Assembly Charge,"     ,"it cannot be deleted."   }
aHlpSpa := { "El Ayudante esta en uso en el " ,"Registro de carga de la Asamblea," ,"borrado no permitido."   }
PutHelp("POMSA05001" , aHlpPor , aHlpEng , aHlpSpa , .F. )

Return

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

If SX2->(FieldPos("X2_SYSOBJ")) > 0
	SX2->( dbSetOrder(1) )
	If SX2->( dbSeek( "DAU" ) ) .And. Empty( SX2->X2_SYSOBJ )
		RecLock("SX2",.F.)
		Replace SX2->X2_SYSOBJ With "OMSA050"
		SX2->(MsUnlock())
	EndIf
EndIf

RestArea(aArea)

Return(Nil)
#Include "Protheus.ch"
#Include "OMSA040.CH"
#INCLUDE "FWMVCDEF.CH"

//===========================================================================================================
/* Cadastramento de Motorista
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 	30/10/2012
@return

14/12/13 -> MAURO PALADINI -> Ajuste para funcionamento do Mile */

//===========================================================================================================
Function OMSA040( aRotAuto, nOpcAuto, aRotItem )

Local oMBrowse		:= Nil
Local lTMSOPdg		:= SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local bTTS			:= NIL
Local lStrMot		:= (IntTms() .And. DA4->(FieldPos("DA4_SRTMOT")) > 0 .AND. AliasInDic("DD9") .And. FindFunction("TMSSelField"))
Local l040Auto		:= (ValType(aRotAuto) == "A")
Local aAutoCab		:= {}
Local aAutoItens	:= {}
Local cTMSRre 	:= SuperGetMV('MV_TMSRRE' ,,"0")

Private aRotina	:= MenuDef()
Private cCadastro := ""

Default nOpcAuto	:= 0
Default aRotItem	:= {}


AjustaHelp()
AjustaSX7()

If SX2->(FieldPos("X2_SYSOBJ")) > 0
	AjustaSX2()
EndIf
AjustaSx3()

If l040Auto
	aAutoCab   := Aclone( aRotAuto )
	aAutoItens := Aclone( aRotItem )
	if lTMSOPdg
	  FwMvcRotAuto( ModelDef(), "DA4", nOpcAuto, { { "OMSA040_DA4", aAutoCab }, { "MdGridDEL", aAutoItens }  } )  //Chamada da rotina automatica através do MVC
	Else
	  FwMvcRotAuto( ModelDef(), "DA4", nOpcAuto, { { "OMSA040_DA4", aAutoCab } } )  //Chamada da rotina automatica através do MVC
	EndIf
Else
//===========================================================================================================
// Funcao de BROWSE
//===========================================================================================================

	oMBrowse:= FWMBrowse():New()
	oMBrowse:SetAlias("DA4")
	oMBrowse:SetDescription( OemToAnsi( STR0001 ) )

	//-- Ponto de entrada para incluir legenda no Browse
	If ExistBlock("OM040LEG")
		aRetPE := ExecBlock("OM040LEG",.F.,.F.)
		If ValType(aRetPE) == 'A'
			AEval(aRetPE,{|x| oMBrowse:AddLegend(x[1],x[2],x[3])})
		EndIf
	EndIf

	If lTMSOPdg 
		Pergunte('OMS040',.F.)
		oMBrowse:SetParam( { || Pergunte('OMS040',.T.) } )
	EndIf
	
	oMBrowse:Activate()

EndIf

Return

//===========================================================================================================
/* Retorna o modelo de Dados da rotina Cadastro de Motorista
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 	10/10/2012
@return 	oModel - Modelo de Dados */
//===========================================================================================================
Static Function ModelDef()

Local oModel		:= Nil
Local oStruDA4		:= Nil
Local oStruDEL		:= Nil
Local oStruDJ2		:= Nil
Local lIntGFE		:= SuperGetMv('MV_INTGFE',,.F.) 
Local lTMSOPdg		:= SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local cTMSRre 	:= SuperGetMV('MV_TMSRRE' ,,'0')

// Chama AjustaSx3 para ter efeito quando executado desde o Wizard TMS
AjustaSX3()

oStruDA4	:= FwFormStruct( 1, "DA4" )
oStruDEL	:= FwFormStruct( 1, "DEL" )
oStruDJ2	:= FwFormStruct( 1, "DJ2" )

If lIntGFE
	oStruDA4:AddField( ;                      // Ord. Tipo Desc.
	"CGC Fornec."                    , ;      // [01]  C   Titulo do campo
	"CGC Fornec."                    , ;      // [02]  C   ToolTip do campo
	"DA4_CGCFOR"                     , ;      // [03]  C   Id do Field
	'C'                              , ;      // [04]  C   Tipo do campo
	14                               , ;      // [05]  N   Tamanho do campo
	0                                , ;      // [06]  N   Decimal do campo
	NIL                              , ;      // [07]  B   Code-block de validação do campo
	NIL                              , ;      // [08]  B   Code-block de validação When do campo
	NIL                              , ;      // [09]  A   Lista de valores permitido do campo
	NIL                              , ;      // [10]  L   Indica se o campo tem preenchimento obrigatório
	FwBuildFeature( STRUCT_FEATURE_INIPAD,'IIF(!Inclui,Posicione("SA2",1,xFilial("SA2")+DA4->DA4_FORNEC+DA4->DA4_LOJA,"A2_CGC"),"")' ), ;      // [11]  B   Code-block de inicializacao do campo
	NIL                              , ;      // [12]  L   Indica se trata-se de um campo chave
	NIL                              , ;      // [13]  L   Indica se o campo pode receber valor em uma operação de update.
	.T.                              )        // [14]  L   Indica se o campo é virtual

	oStruDA4:AddTrigger( ;
	"DA4_LOJA", ;                                                      // [01] Id do campo de origem
	"DA4_CGCFOR" , ;                                                   // [02] Id do campo de destino
	{|| .T. }   , ;                                                    // [03] Bloco de codigo de validação da execução do gatilho
	&( ' { | oModel | Posicione("SA2",1,xFilial("SA2")+M->DA4_FORNEC+M->DA4_LOJA,"A2_CGC") } ' ) )   // [04] Bloco de codigo de execução do gatilho

EndIf

oModel:= MpFormModel():New( "OMSA040", /*bPre*/, { |oModel| PosVldMdl( oModel ) },  { |oModel| CommitMdl( oModel ) }, /*bCancel*/ )

oModel:SetDescription( OemToAnsi(STR0001) )

oModel:AddFields( "OMSA040_DA4", Nil, oStruDA4 )

oModel:SetPrimaryKey( { "DA4_FILIAL", "DA4_COD" } )

If lTMSOPdg

	oModel:AddGrid( "MdGridDEL", "OMSA040_DA4", oStruDEL )

	oModel:SetRelation( "MdGridDEL", { { "DEL_FILIAL", "xFilial( 'DEL' )" }, { "DEL_CODMOT", "DA4_COD" } }, DEL->( IndexKey( 1 ) ) )

	oModel:GetModel( "MdGridDEL" ):SetUniqueLine( { "DEL_CODOPE", "DEL_IDOPE" } )

	oModel:GetModel( "MdGridDEL" ):SetOptional( .T. )

Endif

If !Empty(cTMSRre) .And. cTMSRre <> "0" 
	
	oModel:AddGrid("MdGridDJ2","OMSA040_DA4", oStruDJ2)
	
	oModel:SetRelation( "MdGridDJ2", { {"DJ2_FILIAL", "xFilial( 'DJ2' )"}, {"DJ2_CODMOT", "DA4_COD"} }, DJ2->( IndexKey( 1 ) ) )
		
	oModel:GetModel( "MdGridDJ2" ):SetUniqueLine({"DJ2_CODCAR"})
	
	oModel:GetModel( "MdGridDJ2" ):SetOptional( .T. )
		
EndIf	
Return( oModel )

//===========================================================================================================
/* Retorna a View (tela) da rotina Cadastro de Motorista
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 	10/10/2012
@return 	oView -  */
//===========================================================================================================
Static Function ViewDef()

Local oModel    := FwLoadModel( "OMSA040" )
Local oView     := Nil
Local oStruDA4  := FwFormStruct( 2, "DA4" )
Local oStruDEL  := FwFormStruct( 2, "DEL" )
Local oStruDJ2  := FwFormStruct( 2, "DJ2" )
Local lTMSOPdg  := SuperGetMV( "MV_TMSOPDG", , "0") == "2"
Local lOM040BTN	:= ExistBlock("OM040BTN")
Local aBtnPE    := {}
Local nCont     := 0
Local cTMSRre   := SuperGetMV('MV_TMSRRE' ,,"0")

oStruDEL:RemoveField( "DEL_CODMOT" )
oStruDEL:RemoveField( "DEL_NOMMOT" )

oStruDJ2:RemoveField( "DJ2_CODMOT" )
oStruDJ2:RemoveField( "DJ2_NOMMOT" )
oView := FwFormView():New()

oView:SetModel( oModel )

If !Empty(cTMSRre) .And. cTMSRre <> "0" .And. lTMSOPdg
		
	oView:AddGrid( "VwGridDJ2", oStruDJ2, "MdGridDJ2" )
	oView:AddGrid( "VwGridDEL", oStruDEL, "MdGridDEL" )
	
	oView:CreateHorizontalBox( "Field" , 060 )
	oView:CreateHorizontalBox( "FOLDER", 040 )
	
	oView:CreateFolder( "PASTA", "FOLDER" )
	
	oView:AddSheet( "PASTA", "ABA01", STR0029 )   //Motoristas x Caracteristicas
	oView:AddSheet( "PASTA", "ABA02", STR0006 ) // Motorista X Operadora 
	
	oView:CreateHorizontalBox( "GridDJ2"  , 100,,,"PASTA","ABA01" )
	oView:CreateHorizontalBox( "GridDEL"  , 100,,,"PASTA","ABA02" )
	
	oView:SetOwnerView("VwGridDJ2", "GridDJ2" )
	oView:SetOwnerView("VwGridDEL", "GridDEL" )
	
	oView:AddIncrementView( "VwGridDJ2", "DJ2_ITEM" )
	oView:AddIncrementView( "VwGridDEL", "DEL_ITEM" )
		
ElseIf !Empty(cTMSRre) .And. cTMSRre <> "0" 
	
	oView:CreateHorizontalBox( "Field" , 070 )
	oView:CreateHorizontalBox( "Grid"  , 030 )
	
	oView:AddGrid( "VwGridDJ2", oStruDJ2, "MdGridDJ2" )
	
	oView:SetOwnerView("VwGridDJ2", "Grid" )
	
	oView:AddIncrementView( "VwGridDJ2", "DJ2_ITEM" )
	
	oView:EnableTitleView( "VwGridDJ2" )

ElseIf lTMSOPdg

	oView:CreateHorizontalBox( "Field"	, 070 )
	oView:CreateHorizontalBox( "Grid"	, 030 )

	oView:AddGrid( "VwGridDEL", oStruDEL, "MdGridDEL" )

	oView:SetOwnerView( "VwGridDEL"		, "Grid"	)

	oView:AddIncrementView( "VwGridDEL", "DEL_ITEM" )

	oView:EnableTitleView( "VwGridDEL" )

Else
	oView:CreateHorizontalBox( "Field"	, 100 )
EndIf

oView:AddField( "VwFieldDA4", oStruDA4, "OMSA040_DA4"	)

oView:SetOwnerView( "VwFieldDA4"	, "Field"	)

//-- Ponto de entrada para incluir botoes
If lOM040BTN
	aBtnPE := ExecBlock( "OM040BTN", .F., .F. )
	If ValType( aBtnPE ) == 'A'
		For nCont := 1 To Len( aBtnPE )
			oView:AddUserButton( aBtnPE[nCont, 3], aBtnPE[nCont, 1], aBtnPE[nCont, 2] )
		Next nCont
	EndIf
EndIf

Return( oView )

//===========================================================================================================
/* PÓS validacao do Model
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 	10/10/2012
@return 	lRet */
//===========================================================================================================
Static Function PosVldMdl( oMdl )

Local lRet       := .T.
Local nOpcx      := oMdl:GetOperation()
Local aArea      := GetArea()
Local cAliasNew  := ''
Local cQuery     := ''
Local cMotorista := DA4->DA4_COD
Local lDA4X2MODO := (SX2->(DbSeek("DA4")) .And. SX2->X2_MODO=="E")
Local lIntGFE    := SuperGetMv("MV_INTGFE",.F.,.F.)
Local cIntGFE2   := SuperGetMv("MV_INTGFE2",.F.,"2")

If nOpcx == MODEL_OPERATION_INSERT .Or. nOpcx == MODEL_OPERATION_UPDATE

	If DA4->(FieldPos("DA4_TIPMOT") > 0)
		If (M->DA4_TIPMOT == "2" .Or. M->DA4_TIPMOT == "3") .And. !Empty(M->DA4_MAT)
			Help( " ", 1, "DL040NAO", ,RetTitle( "DA4_MAT" ), 3, 1 ) //"NÆo Informar o Campo :"
			lRet := .F.
		EndIf
	EndIf

	If lRet
		If ExistBlock("OM040TOK")
			lRet := ExecBlock("OM040TOK",.F.,.F.)
		EndIf
	EndIf

ElseIf nOpcx == MODEL_OPERATION_DELETE

	DbSelectArea("DA3")
	DbSetOrder(2)
	If dbSeek(xFilial("DA3")+cMotorista)		
		Help(" ",1,"DS0400711",,DA3->DA3_COD,05,22) //"Motorista já associado a um Caminhao, exclusão não permitida. Código do Caminhao:"
		Return(.F.)
	EndIf

	//-- Ponto de entrada para validar exclusao do motorista
	If lRet
		If ExistBlock("OM040DEL")
			lRet := ExecBlock("OM040DEL",.F.,.F.)
		EndIf
	EndIf

	//-- Nao permite a exclusao do motorista quando o mesmo esta amarrado a uma montagem de cargas.
	If lRet
		#IFDEF TOP
			cAliasNew := GetNextAlias()
			cQuery := " SELECT 1 QTD "
			cQuery += " FROM " + RetSqlName("DAK") + " DAK "
			If lDA4X2MODO
				cQuery += "WHERE DAK_FILIAL  = '"+ xFilial('DA4') +"' AND "	
				cQuery += "      DAK_MOTORI = '" + DA4->DA4_COD + "'"
			Else
				cQuery += " WHERE DAK_MOTORI = '" + DA4->DA4_COD + "'"
			EndIf
			cQuery += " AND DAK.D_E_L_E_T_ = '' "
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasNew, .F., .T.)
			If (cAliasNew)->(!Eof()) .And. (cAliasNew)->QTD == 1
				lRet := .F.
			EndIf
			(cAliasNew)->(DbcloseArea())
		#ELSE
			DbSelectArea("DAK")
			DAK->(DbSetOrder(1))
			DAK->(DbGoTop())
			While !Eof()
				If lDA4X2MODO
					If xFilial('DA4') == DAK_FILIAL .And. DA4->DA4_COD == DAK->DAK_MOTORI
						lRet:= .F.
					EndIf
				Else
					If DA4->DA4_COD == DAK->DAK_MOTORI
						lRet:= .F.
					EndIf
				EndIf
				If !lRet
					Exit
				EndIf
				DAK->(Dbskip())
			EndDo
		#ENDIF

		If !lRet
			Help(" ",1,"OMSA04008") //--O Motorista esta em uso no Cadastro de Montagem de Carga, exclusao nao permitida.
			Return(.F.)
		EndIf
	EndIf


	If lRet .And. IntTMS()
		#IFDEF TOP
			cAliasNew := GetNextAlias()
			cQuery := "SELECT DUP_FILORI, DUP_VIAGEM FROM "
			cQuery += RetSqlName("DUP")+ " DUP "
			cQuery += "WHERE "
			cQuery += "DUP_FILIAL = '"+xFilial("DUP")+"' AND "
			If lDA4X2MODO
				cQuery += "DUP_FILORI = '"+cFilAnt+"' AND "	
			EndIf
			cQuery += "DUP_CODMOT = '"+cMotorista+"' AND "
			cQuery += "DUP.D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasNew,.T.,.T.)
			If (cAliasNew)->(!Eof())
				lRet := .F.
				MsgAlert(STR0023+ " " +(cAliasNew)->DUP_FILORI+"-"+(cAliasNew)->DUP_VIAGEM)
			EndIf
			(cAliasNew)->(DbcloseArea())
		#EndIf
		If lRet
			//-- Validacao na tabela DD2 - Doc Exigidos x Motoristas
			DbSelectArea("DD2")
			DD2->(DbSetOrder(1)) //DD2_FILIAL+DD2_CODMOT
			If DD2->(dbSeek(xFilial("DD2")+cMotorista))				
				Help(" ",1,"OMSA04007")
				Return(.F.)
			EndIf
		EndIf
	EndIf

EndIf

//Integração Protheus com SIGAGFE
If lIntGFE == .T. .And. cIntGFE2 $ "1S"
	If !InterGUU(nOpcx,.F.)
		lRet := .F.
	EndIf
EndIf

RestArea( aArea )

Return( lRet )

//===========================================================================================================
/* Gravação do Model
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 	10/10/2012
@return 	lRet */
//===========================================================================================================
Static Function CommitMdl( oMdl )

Local lRet	:= .T.
Local nOpcx	:= oMdl:GetOperation()
Local aArea	:= DA4->( GetArea() )
Local lIntGFE  := SuperGetMv("MV_INTGFE",.F.,.F.)
Local cIntGFE2 := SuperGetMv("MV_INTGFE2",.F.,"2")

Begin Transaction

lRet := FwFormCommit( oMdl )

If ExistBlock("OS040GRV")
	ExecBlock("OS040GRV",.F.,.F.,{nOpcx})
EndIf

//Integração Protheus com SIGAGFE
If lRet .And. lIntGFE == .T. .And. cIntGFE2 $ "1S"
	If !InterGUU(nOpcx,.T.)
		lRet := .F.
	EndIf
EndIf

End Transaction

RestArea( aArea )

Return( lRet )

//===========================================================================================================
/* Retorna as operações disponiveis para o Cadastramento de Motorista
@author  	Jefferson Tomaz
@version 	P11 R11.7
@build		700120420A
@since 	10/10/2012
@return 	aRotina - Array com as opçoes de Menu */
//===========================================================================================================
Static Function MenuDef()

Local lTMSOPdg	:= SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local lOM040BRW	:= ExistBlock("OM040BRW")

Local aRotina   := {	{ STR0026,	"AxPesqui"			,0 , 1,,.F. },;	//"Pesquisar"
						{ STR0027,	"VIEWDEF.OMSA040"	,0 , 2 },;			//"Visualizar"
						{ STR0019,	"VIEWDEF.OMSA040"	,0 , 3 },;			//"Incluir"
						{ STR0020,	"VIEWDEF.OMSA040"	,0 , 4 },;			//"Alterar"
						{ STR0021,	"VIEWDEF.OMSA040"	,0 , 5 } }			//"Excluir"
If	lTMSOPdg
	Aadd( aRotina, { STR0017, "OMS040AtOp()", 0 , 6 } ) //-- 'DadosXOperad.'
EndIf

If	lOM040BRW
	aRotUser := ExecBlock("OM040BRW",.f.,.f.)
	If	ValType(aRotUser) == "A"
		aEval(aRotUser,{|x| AAdd(aRotina,x)})
	EndIf
EndIf

Return( aRotina )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMS040Vld ³ Autor ³Henry Fila             ³ Data ³04.12.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de validacao das datas de vencimento do motorista   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OMS040Vld()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³OMSA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMS040Vld()
Static cFilBAnt := ""
Local aArea     := GetArea()
Local cCampo    := ReadVar()
Local lRet      := .T.

Do Case
	Case cCampo == "M->DA4_DATNAS"

		//-- Verifica se data de nascimento esta maior que a data base do sistema.
		If M->DA4_DATNAS > dDataBase
			lRet := .F.
			Help(" ",1,"DA4_DATNAS",,STR0024,2,1) //"Data de Nascimento deve ser menor que a data base do sistema."
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se  data de nascimento esta maior que a expedicao  da carteira³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(M->DA4_DTECNH)
			If M->DA4_DATNAS > M->DA4_DTECNH
				lRet := .F.
				Help(" ",1,"OMSA04001") //"Data de nascimento do motorista deve ser menor que a data de expedicao da CNH."
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se  data de nascimento esta maior que o vencimento da carteira³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. !Empty(M->DA4_DTVCNH)
			If M->DA4_DATNAS > M->DA4_DTVCNH
				lRet := .F.
				Help(" ",1,"OMSA04002") //"Data de nascimento do motorista deve ser menor que a data de vencimento da CNH."
			EndIf
		EndIf

	Case cCampo == "M->DA4_DTECNH"

		//-- Verifica se data de expedicao da carteira esta maior que a data base do sistema.
		If M->DA4_DTECNH > dDataBase
			lRet := .F.
			Help(" ",1,"DA4_DTECNH",,STR0025,2,1) //"Data de expedicao da CNH deve ser menor que a data base do sistema."
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se  data de nascimento esta maior que a expedicao  da carteira³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(M->DA4_DATNAS)
			If M->DA4_DATNAS > M->DA4_DTECNH
				lRet := .F.
				Help(" ",1,"OMSA04001") //"Data de nascimento do motorista deve ser menor que a data de expedicao da CNH."
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a data de expedicao e maior que a data de vencimento       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. !Empty(M->DA4_DTVCNH)
			If M->DA4_DTECNH > M->DA4_DTVCNH
				lRet := .F.
				Help(" ",1,"OMSA04003") //"Data de expedicao da CNH deve ser menor que a data de vencimento."
			EndIf
		EndIf

	Case cCampo == "M->DA4_DTVCNH"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se  data de nascimento esta maior que o vencimento da carteira³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(M->DA4_DATNAS)
			If M->DA4_DATNAS > M->DA4_DTVCNH
				lRet := .F.
				Help(" ",1,"OMSA04002") //"Data de nascimento do motorista deve ser menor que a data de vencimento da CNH."
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se  data da expedicao e maior que a data do vencimento        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. !Empty(M->DA4_DTECNH)
			If M->DA4_DTECNH > M->DA4_DTVCNH
				lRet := .F.
				Help(" ",1,"OMSA04003") //"Data de expedicao da CNH deve ser menor que a data de vencimento."
			EndIf
		EndIf

	Case cCampo == "M->DA4_TIPMOT"

		// O Motorista so' podera' ser comissionado se for do tipo 'proprio'.
		If	M->DA4_TIPMOT <> StrZero(1, Len(DA4->DA4_TIPMOT)) .And. DA4->(FieldPos("DA4_COMISS") > 0)			
			M->DA4_COMISS := StrZero(2, Len(DA4->DA4_TIPMOT)) // Nao
		EndIf

	Case cCampo == 'M->DEL_CODOPE'
		lRet := TMSValField('M->DEL_CODOPE',.T.,'DEL_NOMOPE')
		If lRet
			DEG->(DbSetOrder(1))
			If DEG->(MsSeek(xFilial('DEG')+M->DEL_CODOPE))
				If GDFieldPos('DEL_NOMOPE') > 0
					GDFieldPut('DEL_NOMOPE', TMSValField('M->DEL_CODOPE',.F.,'DEL_NOMOPE'),n)
				EndIf
			Else
				Help(' ', 1, 'OMSA04004' ) //-- "O cadastro desta Operadora não foi realizado!"
				lRet := .F.
			EndIf
		EndIf

	Case cCampo == "M->DA4_FILBAS"
		If !Empty(M->DA4_FILBAS)
			lRet := TMSValidEmp(cEmpAnt+M->DA4_FILBAS)
		EndIf
		//-- Limpar campo quando trocar filial base.
		If	lRet .And. M->DA4_FILBAS <> cFilBAnt
			M->DA4_MAT := Space(TamSx3("DA4_MAT")[1])
			cFilBAnt   := M->DA4_FILBAS
		EndIf

	Case cCampo == "M->DA4_MAT"
		SRA->(DbSetOrder(1))
		If	!SRA->(MsSeek(OMS040Fil()+M->DA4_MAT))
			HELP(" ",1,"REGNOIS")
			lRet := .F.
		EndIf

	Case cCampo == "M->DEL_IDOPE"
		lRet := OS040VldId()

	Case cCampo == "M->DA4_FORNEC"
		If !Empty(M->DA4_FORNEC) .And. !Empty(M->DA4_LOJA)
			SA2->(DbSetOrder(1))
			If SA2->(MsSeek(xFilial("SA2")+M->DA4_FORNEC+M->DA4_LOJA))
				If SA2->A2_MSBLQL == "1"
					HELP(" ",1,"REGBLOQ")
					lRet := .F.
				EndIf
			Else
				HELP(" ",1,"REGNOIS")
				lRet := .F.
			EndIf
		EndIf
	Case cCampo == "M->DA4_DTIVSG"
		If !Empty(M->DA4_DTFVSG) .And. M->DA4_DTIVSG > M->DA4_DTFVSG
			M->DA4_DTFVSG:= CtoD("")
		EndIf 
		
	Case cCampo == "M->DA4_DTFVSG"
		If M->DA4_DTFVSG < M->DA4_DTIVSG
			HELP(" ",1,"OMSA04010")  //Data de Validade do Seguro Invalida!
			lRet := .F.
		EndIf
EndCase
RestArea( aArea )

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Os040IncMo³ Autor ³ Robson Alves          ³ Data ³ 25.07.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inclusao do motorista atraves do botao do SXB.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Os040IncMot()

Private aRotina := {{Nil,"", 0 , 3}}  
Private N       := 0 

FWExecView ("Inclusao", "OMSA040", MODEL_OPERATION_INSERT, , { || .T. } ) //, bCloseOnOk, bOk, nPercReducao, aEnableButtons, bCancel )

Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMSA040Whe³ Autor ³Patricia A. Salomao    ³ Data ³29.10.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes para editar o campo DA4_COMISS                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OMSA040Whe()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMSA040Whe()
Local lRet   := .T.
Local cCampo := ReadVar()

//-- O Campo 'Comissionado' (DA4_COMISS) so' estara' habilitado se o Motorista for 'Proprio'.
If cCampo == 'M->DA4_COMISS' .And. DA4->(FieldPos("DA4_TIPMOT") > 0)
	If Empty(M->DA4_TIPMOT) .Or. M->DA4_TIPMOT <> StrZero(1, Len(DA4->DA4_TIPMOT))
		lRet := .F.
	EndIf
EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMSA040CGC³ Autor ³Kleber Dias Gomes      ³ Data ³05.05.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacoes para editar o campo DA4_CGC                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OMSA040CGC()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMSA040CGC()
Local lRet   := .T.
Local aArea  := GetArea()
Local nRecno := DA4->(Recno())

If Cgc(M->DA4_CGC)
	DbSelectArea("DA4")
	DbSetOrder(3)
	If MsSeek(xFilial("DA4")+M->DA4_CGC)
		If INCLUI .Or. ( ALTERA .And. DA4->(Recno()) <> nRecno)
			If Aviso(STR0002,STR0003,{STR0004,STR0005},2)==2 //"Atencao"###"Este CNPJ/CPF está relacionado a outro motorista, deseja continuar?"###"Sim"###"Não"
				lRet := .F.
			EndIf
		EndIf
	EndIf
Else
	lRet := .F.
EndIf

RestArea( aArea )

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMSA040Tip ³ Autor ³ Allan Nogueira       ³ Data ³ 07.Dez.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajustes na mascara do campo DA4_CGC.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OMSA040Tip()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ OMSA040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function OMSA040Tip()
Local cMasc := ""
If !Empty(M->DA4_CGC) .And. Len(AllTrim(M->DA4_CGC))<14
	cMasc := "@R 999.999.999-99999%C" //Acrescentados 3 digitos p/ realizar a troca CPF/CNPJ 
Else
	cMasc := "@R 99.999.999/9999-99%C"
EndIf

Return cMasc

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OS040VldId ³ Autor ³ Vitor Raspa          ³ Data ³ 13.Jun.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o Cartao junto a Operadora                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OS040VldId()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OS040VldId( cCodOpe )
Local oObj
Local cTipMot
Local aMsgErr   := {}
Local aVisErr   := {}
Local aRetCNPJ  := {}
Local aConsCard := {}
Local lRet      := .T.
Local lRespCart := AliasIndic('DDQ') .And. FunName() == 'TMSA017' //Utilizar os dados do responsável do cartão 
Local cCodFor   := Iif(lRespCart,M->DDQ_CODFOR,M->DA4_FORNEC)
Local cLojFor   := Iif(lRespCart,M->DDQ_LOJFOR,M->DA4_LOJA)
Local cIdOpe    := Iif(lRespCart,M->DDQ_IDCART,M->DEL_IDOPE)
Default cCodOpe := FwFldGet( "DEL_CODOPE" )

DEG->( DbSetOrder(1) )
DEG->( MsSeek(xFilial('DEG') + cCodOpe) )
If cCodOpe == '01' //--REPOM
	If INCLUI .Or. ALTERA
		cTipMot := If(M->DA4_TIPMOT == '1', '1', '2')
	Else
		cTipMot := If(DA4->DA4_TIPMOT == '1', '1', '2')
	EndIf

	oObj := WSIntegracao():New()

	oObj:cStrCliente           := AllTrim(DEG->DEG_IDOPE)
	oObj:cStrAssinaturaDigital := AllTrim(DEG->DEG_CODACE)
	oObj:cStrTipoEmissao       := cTipMot
	oObj:cStrCartao            := AllTrim(GDFieldGet( 'DEL_IDOPE',n ))
	oObj:_URL                  := DEG->DEG_URLWS //-- Seta a URL conforme cadastro da Operadora

	If oObj:ValidaCartaoExpress()
		If oObj:lValidaCartaoExpressResult
			Aviso(STR0012, STR0016, {STR0013}) // "AVISO"###"Id validado com sucesso!"###"OK"
		Else
			aMsgErr := TMSErrOper(cCodOpe, oObj:cStrXMLErr, '1')
			lRet    := .F.
		EndIf
	Else
		aMsgErr := TMSErrOper(cCodOpe,, '2')
		lRet    := .F.
	EndIf
ElseIf cCodOpe == '02' //--PamCard

	aRetCNPJ := PamCNPJEmp(cCodOpe, cFilAnt) //Função para obter CNPJ da contrante e filial de origem	

	//-- Montagem de Array com Dados para método FindCard - Pamcard
	AAdd (aConsCard,{'viagem.contratante.documento.numero',aRetCNPJ[1]} )
	AAdd (aConsCard,{'viagem.unidade.documento.tipo', aRetCNPJ[2] })
	AAdd (aConsCard,{'viagem.unidade.documento.numero', aRetCNPJ[3]} )
	AAdd (aConsCard,{'viagem.cartao.numero', AllTrim( cIdOpe ) } )

	lRet := PamFindCar(aConsCard,,lRespCart)

	If !lRet
		lRet := PamVldFor(cCodFor, cLojFor,lRespCart)

		If !lRet
			Help('',1,'OMSA04009',,,6,0) //"Itens obrigatorios para inclusão não foram preenchidos na tabela de Fornecedores"
		Else
			//-- Montagem Array Pamcard - Inserir Cartão Portador Frete - InsertCardFreight
			lRet := PamInsCtPF(aRetCNPJ, cCodFor, cLojFor, AllTrim( cIdOpe ), lRespCart )
			If lRet
				PamFindCar(aConsCard,,lRespCart)
			EndIf
		EndIf
	EndIf
EndIf

If !Empty(aMsgErr)
	AaddMsgErr( aMsgErr, aVisErr )
	TmsMsgErr( aVisErr )
EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OMS040AtOp ³ Autor ³ Vitor Raspa          ³ Data ³ 07.Jul.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza os dados do Motorista no cadastro da Operadora    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OMS040AtOp()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMS040AtOp()
Local aCodigos   := {}
Local nOpcao     := 0
Local oDlg
Private cCodOpe  := CriaVar('DEG->DEG_CODOPE',.F.)
Private cNomOpe  := CriaVar('DEG->DEG_NOMOPE',.F.)

DEFINE MSDIALOG oDlg FROM 00,00 TO 090,350 PIXEL TITLE STR0018 //-- 'Atualiza Dados na Operadora'

@ 011,005 SAY Posicione( 'SX3',2,'DEG_CODOPE','X3_TITULO') SIZE 100,15 COLOR CLR_HBLUE PIXEL
@ 010,045 MSGET cCodOpe  F3 "DEG" PICTURE  PesqPict("DEG","DEG_CODOPE") SIZE 6,9  ;
			VALID TMSValField(,.T.,'DEG_NOMOPE') .And. TMSValField(,.F.,'cNomOpe') PIXEL
@ 010,070 MSGET cNomOpe WHEN .F. SIZE 100,9 PIXEL
DEFINE SBUTTON FROM 30,115 TYPE 1 OF oDlg ENABLE ACTION (nOpcao := 1,oDlg:End())
DEFINE SBUTTON FROM 30,145 TYPE 2 OF oDlg ENABLE ACTION (nOpcao := 0,oDlg:End())

ACTIVATE MSDIALOG oDlg CENTERED

If nOpcao == 1
	If DA4->DA4_TIPMOT <> '1'
		AAdd( aCodigos, {DA4_FORNEC+DA4_LOJA, DA4->DA4_COD,'','',''} )
	Else
		AAdd( aCodigos, { 'SM0',DA4->DA4_COD,'','',''} )
	EndIf

	CursorWait()
	MsgRun( STR0015,; //-- "Atualizando dados junto a Operadora"
			STR0014,; //-- "Aguarde..."
			{|| TMSAtualOp( cCodOpe, '5', aCodigos, .T. ) } )
	CursorArrow()
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSx3 ³ Autor ³ Katia                 ³ Data ³ 22.09.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ajusta do campo F3                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ OMS / TMS                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSx3()

Local lChange  := .F.
Local cFolder  := ""
Local cOrder   := ""
Local cOrdFil  := ""
Local cReserv  := ""
Local cUsado   := ""
Local nTamNome := 0
Local aAreaSAV := GetArea()
Local aAreaSX3 := SX3->(GetArea())
Local cFolder := ""

SX3->(DbSetOrder(2))

//-- Ajuste no codigo do fornecedor para verificar codigo e loja - validar bloqueio - AtuSx Atualizado!
If SX3->(MsSeek("DA4_FORNEC")) .And. (Upper(Alltrim(SX3->X3_VALID)) <> "OMS040VLD()")
	RecLock('SX3',.F.)
	SX3->X3_VALID := "Oms040Vld()"
	MsUnLock()
EndIf
//--Ajusta para incluir a validação "Oms040Vld()" no X3_VALID do campo "DEL_IDOPE".
If SX3->(MsSeek("DEL_IDOPE")).And. (Upper(Alltrim(SX3->X3_VALID)) <> "OMS040VLD()")
	RecLock('SX3',.F.)
	SX3->X3_VALID := "Oms040Vld()"
	MsUnLock()
EndIf
//-- Correcao campo Filial
If SX3->(MsSeek("DA3_FILIAL"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
	If SX3->(MsSeek("DA4_FILIAL"))
		If !Empty(SX3->X3_OBRIGAT) .Or. SX3->X3_RESERV <> cReserv .Or. SX3->X3_USADO <> cUsado
			RecLock("SX3",.F.)
			SX3->X3_OBRIGAT := ""
			SX3->X3_RESERV  := cReserv
			SX3->X3_USADO   := cUsado
			SX3->( MsUnlock() )
		Endif
	EndIf
Endif

//-- Mascara do campo CNPJ/CPF - AtuSx Atualizado!
If SX3->(MsSeek("DA4_CGC")) .And. Empty(SX3->X3_PICTVAR)
	RecLock("SX3",.F.)
	SX3->X3_PICTVAR:= "OMSA040TIP()"
	SX3->( MsUnlock() )
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³AJUSTA A ORDEM DOS CAMPOS:                          ³
//³COLOCA O CAMPO 'DA4_FILBAS' ANTES DO CAMPO 'DA4_MAT'³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//--Verifica se o campo anterior ao campo 'DA4_MAT' eh o campo 'DA4_FILBAS':
If SX3->(DbSeek('DA4_FILBAS'))
	cOrdFil := SX3->X3_ORDEM
	If SX3->(DbSeek('DA4_MAT') .And. Soma1(cOrdFil) <> SX3->X3_ORDEM) 
		SX3->(DbSetOrder(1))
		If SX3->(DbSeek('DA4'))
			//--Ajusta a ordem dos campos
			While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == 'DA4'
				If AllTrim(SX3->X3_CAMPO) == 'DA4_MAT'
					lChange := .T.
					cFolder := SX3->X3_FOLDER
					cOrder  := SX3->X3_ORDEM
				ElseIf AllTrim(SX3->X3_CAMPO) == 'DA4_FILBAS'
					//--Ajusta a ordem do campo 'DA4_FILBAS' para antes do campo 'DA4_MAT'
					RecLock( 'SX3', .F. )
					SX3->X3_ORDEM  := cOrder
					SX3->X3_FOLDER := cFolder
					SX3->X3_F3     := 'SM0'
					SX3->X3_VALID  := "OMS040Vld()"
					SX3->X3_WHEN   := ''
					SX3->(MsUnLock())
					Exit
				EndIf
				If lChange
					RecLock('SX3', .F.)
					SX3->X3_ORDEM := Soma1( SX3->X3_ORDEM)
					SX3->(MsUnLock())
				EndIf
				SX3->(DbSkip())
			End
		EndIf
	EndIf
EndIf

SX3->(DbSetOrder(2))

If SX3->(MsSeek("DA4_PAI"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
EndIf

//-- Alterado campo Carga Perigosa para nao obrigatorio.
If SX3->(MsSeek("DA4_CARPER")) .And. (AllTRIM(SX3->(X3_RELACAO))<>'"2"' .Or. SX3->X3_USADO <> cUsado .Or. SX3->X3_RESERV <> cReserv)
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := '"2"'
	SX3->X3_USADO   := cUsado
	SX3->X3_RESERV  := cReserv
	SX3->(MsUnlock())
EndIf

If SX3->(MsSeek("DA4_RG" ))
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
	RecLock("SX3",.F.)
	SX3->X3_USADO  := cUsado
	SX3->X3_RESERV := cReserv
	MsUnlock()

	If SX3->(MsSeek("DA4_RGORG") .And. (X3_RESERV <> cReserv .Or. SX3->X3_USADO <> cUsado))
		RecLock("SX3", .F.)
		SX3->X3_USADO  := cUsado
		SX3->X3_RESERV := cReserv
		MsUnLock()
	EndIf
	
	If SX3->(MsSeek("DA4_RGEST") .And. (X3_RESERV <> cReserv .Or. SX3->X3_USADO <> cUsado))
		RecLock("SX3", .F.)
		SX3->X3_USADO  := cUsado
		SX3->X3_RESERV := cReserv
		MsUnLock()
	EndIf
	
	If SX3->(MsSeek("DA4_RGDT") .And. (X3_RESERV <> cReserv .Or. SX3->X3_USADO <> cUsado))
		RecLock("SX3", .F.)
		SX3->X3_USADO  := cUsado
		SX3->X3_RESERV := cReserv
		MsUnLock()
	EndIf
EndIf

//-- Insere o campo DA4_TIPMOT no SIGAMNT do Release 1
If DbSeek('DA4_MAT')
	cUsado	:= SX3->X3_USADO
	cReserv	:= SX3->X3_RESERV
	If SX3->(MsSeek('DA4_TIPMOT') .And. (X3_USADO <> cUsado .Or. SX3->X3_RESERV <> cReserv))
		RecLock("SX3",.F.)
		SX3->X3_USADO := cUsado
		SX3->X3_RESERV:= cReserv
		MsUnlock()
	EndIf
EndIf


//-- Compatibilizado tamanho do campo "Nome Fornec" (DA4_NOMFOR) conforme campo "Razao Social" (A2_NOME) para nao gerar Help NOFWIDTH - AtuSx Atualizado!
If SX3->(MsSeek("A2_NOME"))
	nTamNome := SX3->X3_TAMANHO
	If SX3->(MsSeek("DA4_NOMFOR") .And. X3_TAMANHO <> nTamNome)
		RecLock("SX3",.F.)
		Replace SX3->X3_Tamanho With nTamNome
		SX3->(MsUnlock())
	EndIf
EndIf

//===========================================================================================================================
// Ajuste para os campos da tabela Motorista x Operadora de Frete
//===========================================================================================================================

If SX3->(MsSeek("F2_VALBRUT"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
EndIf

If SX3->(MsSeek("DEL_CODMOT")) .And. ( SX3->X3_USADO <> cUsado .Or. SX3->X3_RESERV <> cReserv ) 
	RecLock("SX3",.F.)
	SX3->X3_USADO  := cUsado
	SX3->X3_RESERV := cReserv 
	SX3->( MsUnlock() )
EndIf

If SX3->(MsSeek("AA1_FILIAL"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
EndIf

If SX3->(MsSeek("DEL_NOMMOT")) .And. ( SX3->X3_USADO <> cUsado .Or. SX3->X3_RESERV <> cReserv ) 
	RecLock("SX3",.F.)
	SX3->X3_RESERV := cReserv
	SX3->X3_USADO := cUsado
	SX3->( MsUnlock() )	
EndIf

If SX3->(MsSeek("DA4_STATUS"))
	RecLock("SX3",.F.)
	SX3->X3_RELACAO:= 'Iif(nModulo == 43,"1","2")'
	SX3->( MsUnlock() )
Endif

If SX3->(MsSeek("DA4_TEL"))		
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
	cFolder := SX3->X3_FOLDER
	If SX3->(MsSeek("DA4_DDD"))
		RecLock("SX3",.F.)
		SX3->X3_USADO := cUsado
		SX3->X3_RESERV  := cReserv
		SX3->X3_FOLDER := cFolder
		SX3->( MsUnlock() )
	Endif
ENDIF

RestArea( aAreaSX3 )
RestArea( aAreaSAV )
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaHelpºAutor  ³Raphael Zampieri    º Data ³  01/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta Help                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaHelp()
Local aHlpPor := {}
Local aHlpEng := {}
Local aHlpSpa := {}

aHlpPor := { "Motorista já associado a um","Doc.exig X Motor.,","exclusão não permitida."    }
aHlpEng := { "Driver is already associated to","Req. docs X Driver,","it cannot be deleted." }
aHlpSpa := { "Conductor ya Asociado a un","Doc.exig. Vs Cond.,","borrado no permitido."      }
PutHelp("POMSA04007" , aHlpPor , aHlpEng , aHlpSpa , .F. )

aHlpPor := { "O Motorista esta em uso no "     ,"Cadastro de Montagem de Carga,"    ,"exclusao nao permitida." }
aHlpEng := { "The Driver is in use in the "    ,"Registration Assembly Charge,"     ,"it cannot be deleted."   }
aHlpSpa := { "El Conductor esta en uso en el " ,"Registro de carga de la Asamblea," ,"borrado no permitido."   }
PutHelp("POMSA04008" , aHlpPor , aHlpEng , aHlpSpa , .F. )

aHlpPor := { "Itens obrigatorios para","inclusão não foram preenchidos", "na tabela de Fornecedores,", "confira: CGC, RG, Nome,", "Endereço, Bairro, Município,", "Estado, Cep, Cod. IBGE, DDD,", "Telefone, Data de Nascimento","na tabela Motorista."}
aHlpEng := { "Required items for ",   "inclusion were not filled in the","vendor table check out:CGC,","RG, Name, Address Neighborhood,","City, State, zip code,","Cod. IBGE, DDD, phone,", "Date of birth in the", "table Driver." }
aHlpSpa := { "Elementos necesarios para la","inclusión no fueron ha", "rellenado en la tabla proveedor","Compruebe: CGC, RG, Nombre,", "Dirección, Barrio, Ciudad,", "Estado, Código postal,", "Cod. IBGE, DDD, Teléfono,", "Fecha de nacimiento en la","tabla Driver."  }
PutHelp("POMSA04009" , aHlpPor , aHlpEng , aHlpSpa , .F. )
Return( Nil )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSXB ºAutor  ³VICCO               º Data ³  28/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria consulta padrao para o cadastro de Motoristas          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Omsa040 (SIGATMS)                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSXB()
Local aArea   := GetArea()
Local aSXB    := {}
Local aEstrut := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Local i       := 1
Local j       := 1

AAdd(aSXB,{"SRATMS","1","01","RE","Funcionários","Empleados","Employees","SRA"})
AAdd(aSXB,{"SRATMS","2","01","01","","","","OMS040MAT()"})
AAdd(aSXB,{"SRATMS","5","01","","","","","SRA->RA_MAT"})

DbSelectArea("SXB")
DbSetOrder(1)
For i := 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			lSXB := .T.
			RecLock("SXB",.T.)
			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i

RestArea( aArea )

Return( Nil )
 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OMS040Fil ºAutor  ³VICCO               º Data ³  28/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna Filial base para o cadastro de Funcionarios         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Omsa040 (SIGATMS)                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMS040Fil()
Local cFilBas := ""
If Empty(M->DA4_FILBAS)
	cFilBas := xFilial("SRA")
Else
	cFilBas := M->DA4_FILBAS
EndIf

Return( cFilBas )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OMS040MAT ºAutor  ³VICCO               º Data ³  28/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta padrao para o cadastro de Motoristas               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Omsa040 (SIGATMS)                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMS040MAT()
Local cFiltro1  := '"'+OMS040Fil()+'"'
Local cFiltro2  := '"'+OMS040Fil()+'"'
Local cCadastro := "Funcionarios"
Local aRotOld   := aClone(aRotina)
Local aCampos   := {"RA_MAT","RA_NOME"}

Private nOpcSel := 0

aRotina := {}
AAdd( aRotina, { "&Confirmar","TMSConfSel",0,2,,,.T.} )
MaWndBrowse(0,0,300,600,cCadastro,"SRA",aCampos,aRotina,,cFiltro1,cFiltro2,.T.)

aRotina := aClone(aRotOld)

Return( nOpcSel == 1 )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OMS040HLOkºAutor  ³Andre Godoi         º Data ³  26/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tudo OK da Tela de Historico de transferencia              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMS040HLOk()
Local lRet      := .T.
Local aCpoCheck := {'DD9_DATATE'}
Local aCpoNoEmp := {'DD9_FILBASE','DD9_SRTMOT'}

//-- Analisa se ha itens duplicados na GetDados.
If !GDDeleted(n) .And. (lRet:=MaCheckCols(aHeader,aCols,n))
	lRet := GDCheckKey(aCpoCheck,4,aCpoNoEmp)
EndIf

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OMS040HTOkºAutor  ³Andre Godoi         º Data ³  26/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tudo OK da Tela de Historico de transferencia              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function OMS040HTOk()

Local lRet := .T.

Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ OS040GrH     ³ Autor ³ Andre Godoi       ³ Data ³26.08.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravacao de historico do motorista, quando alterar a filial³±±
±±³          ³de rateio ou tipo de servico.                               ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OS040GrH(ExpN1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1: Opcao selecionada                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OS040GrH(nOpc)

Local aArea   := GetArea()
Local nAux    := 0
Local nAux2   := 0
Local lStrMot := DA4->(FieldPos("DA4_SRTMOT")) > 0 .AND. AliasInDic("DD9")

//-- Historico do Custos
If IntTms() .And. lStrMot .And. Len(aColsDD9) > 0
	If nOpc == 5
		DD9->(DbSetOrder(1))
		While DD9->(MsSeek(xFilial('DD9') + DA4->DA4_COD))
			RecLock('DD9', .F.)
			DbDelete()
			MsUnLock()
		EndDo
	Else
		For nAux := 1 To Len( aColsDD9 )
			If !Empty(aColsDD9[nAux, aScan(aHeaderDD9, {|x| AllTrim(x[2]) == 'DD9_ITEM'} )])
				DD9->(DbSetOrder(1))
				If	!aColsDD9[nAux,Len(aHeaderDD9)+1]
					If	DD9->( MsSeek( xFilial('DD9') + M->DA4_COD + aColsDD9[nAux, aScan(aHeaderDD9, {|x| AllTrim(x[2]) == 'DD9_ITEM'} )] ))
						RecLock('DD9', .F.)
					Else
						RecLock('DD9', .T.)
						DD9->DD9_FILIAL := xFilial('DD9')
						DD9->DD9_CODMOT := M->DA4_COD
					EndIf
					For nAux2 := 1 To Len(aHeaderDD9)
						If	aHeaderDD9[nAux2,10] != 'V'
							DD9->(FieldPut(FieldPos(aHeaderDD9[nAux2,2]), aColsDD9[nAux,nAux2]))
						EndIf
					Next
				Else
					If DD9->( MsSeek( xFilial('DD9') + M->DA4_COD + aColsDD9[nAux, aScan(aHeaderDD9, {|x| AllTrim(x[2]) == 'DD9_ITEM'} )]))
						RecLock('DD9',.F.)
						DbDelete()
					EndIf
				EndIf
				MsUnLock()
			EndIf
		Next
	EndIf
	aHeaderDD9 := {}
	aColsDD9   := {}
EndIf

RestArea( aArea )

Return( .T. )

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
	If SX2->( dbSeek( "DA4" ) ) .And. Empty( SX2->X2_SYSOBJ )
		RecLock("SX2",.F.)
		Replace SX2->X2_SYSOBJ With "OMSA040"
		SX2->(MsUnlock())
	EndIf
EndIf

RestArea(aArea)

Return(Nil)
//-----------------------------------------------------
/*/	Integra a tabela DA4(Protheus) com GUU(SIGAGFE) a cada registro novo
@author Felipe Machado de Oliveira
@version P11
@since 18/04/2013
/*/
//------------------------------------------------------
Static Function InterGUU(nOperation,lCommit)
	Local aAreaGU3 := GU3->( GetArea() )
	Local aAreaGUU := GUU->( GetArea() )
	Local lRet     :=  .T.
	Local oModelGUU := FWLoadModel("GFEA012")
	Local nTpOpSetad
	Local cSit
	Local cMsg
	Local cPropri  := ''
	
	// Comentado, pois não estava cadastrando no OMS quando inserido Motora pelo Acesso de Veículos 
	//If !IsInCallStack("GFEA522") 
		dbSelectArea("GUU")
		GUU->( dbSetOrder(1) )
		GUU->( dbSeek( xFilial("GUU")+M->DA4_COD ) )
		If !GUU->( Eof() ) .And. GUU->GUU_FILIAL == xFilial("GUU");
							 .And. AllTrim(GUU->GUU_CDMTR) == AllTrim(M->DA4_COD)

			oModelGUU:SetOperation( MODEL_OPERATION_UPDATE )
			nTpOpSetad := MODEL_OPERATION_UPDATE
		Else
			oModelGUU:SetOperation( MODEL_OPERATION_INSERT )
			nTpOpSetad := MODEL_OPERATION_INSERT
		EndIf

		oModelGUU:Activate()

		If nOperation <> MODEL_OPERATION_DELETE						
			oModelGUU:SetValue( 'GFEA012_GUU', 'GUU_NMMTR' , M->DA4_NOME )
			oModelGUU:SetValue( 'GFEA012_GUU', 'GUU_PSEUD' , M->DA4_NREDUZ )
			oModelGUU:SetValue( 'GFEA012_GUU', 'GUU_IDFED' , M->DA4_CGC )
			oModelGUU:SetValue( 'GFEA012_GUU', 'GUU_RG'    , M->DA4_RG )
			oModelGUU:SetValue( 'GFEA012_GUU', 'GUU_ORGEXP', M->DA4_RGORG )
			
			dbSelectArea("GU3")
        	GU3->( dbSetOrder(11) )
      	 	If GU3->( dbSeek( xFilial("GU3")+M->DA4_CGCFOR  ) )
				cPropri :=	GU3->GU3_CDEMIT
			EndIf    	
			oModelGUU:LoadValue( 'GFEA012_GUU', 'GUU_CDTRP' , cPropri )

			If M->DA4_BLQMOT == "1"
				cSit := "3" //"3=Ent Proib"
			Else
				cSit := "1" //"1=Ativo"
			EndIf

			oModelGUU:LoadValue( 'GFEA012_GUU', 'GUU_SIT', cSit )

			If nTpOpSetad == MODEL_OPERATION_INSERT
				oModelGUU:SetValue( 'GFEA012_GUU', 'GUU_FILIAL', xFilial("DA4") )
				oModelGUU:SetValue( 'GFEA012_GUU', 'GUU_CDMTR' , M->DA4_COD )
			EndIf
		Else
			If nTpOpSetad <> MODEL_OPERATION_INSERT
				oModelGUU:LoadValue( 'GFEA012_GUU', 'GUU_SIT', "2" )
			EndIf
		EndIf

		If nOperation != MODEL_OPERATION_DELETE .Or. nTpOpSetad != MODEL_OPERATION_INSERT
			If oModelGUU:VldData()
				If lCommit
					oModelGUU:CommitData()
				EndIf
			Else
				lRet := .F.
				cMsg := STR0028+CRLF+CRLF+oModelGUU:GetErrorMessage()[6]//"Inconsistência com o Frete Embarcador (SIGAGFE)"##
			EndIf
		EndIf

		oModelGUU:Deactivate()

		If !lRet
			Help(,,STR0002,,cMsg,1,0) //"Atenção"
		EndIf

		RestArea( aAreaGUU )
		RestArea( aAreaGU3 )
	//EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaHelpºAutor  ³Raphael Zampieri    º Data ³  01/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta Help                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX7()

Local aArea  := GetArea()

dbSelectArea("SX7")
SX7->(dbSetOrder(1))
If SX7->(MSSeek("DA4_MAT   "+ '001')) 
	If AllTrim(SX7->X7_CONDIC) = 'Empty(M->DA4_EST)'
		RecLock('SX7',.F.)
		SX7->X7_CONDIC := 'Empty(M->DA4_END)'
		MsUnLock()
	EndIf	
EndIf	

If SX7->(MSSeek("DA4_MAT   "+ '002')) 
	If AllTrim(SX7->X7_CONDIC) = 'Empty(M->DA4_END)'
		RecLock('SX7',.F.)
		SX7->X7_CONDIC := 'Empty(M->DA4_BAIRRO)'
		MsUnLock()
	EndIf	
EndIf	

If SX7->(MSSeek("DA4_MAT   "+ '004')) 
	If AllTrim(SX7->X7_CONDIC) = 'Empty(M->DA4_CEP)'
		RecLock('SX7',.F.)
		SX7->X7_CONDIC := 'Empty(M->DA4_EST)'
		MsUnLock()
	EndIf	
EndIf	

If SX7->(MSSeek("DA4_MAT   "+ '005')) 
	If AllTrim(SX7->X7_CONDIC) = 'Empty(M->DA4_BAIRRO)'
		RecLock('SX7',.F.)
		SX7->X7_CONDIC := 'Empty(M->DA4_CEP)'
		MsUnLock()
	EndIf	
EndIf	

If SX7->(MSSeek("DA4_MAT   "+ '006')) 
	If AllTrim(SX7->X7_CONDIC) = 'Empty(M->DA4_MUN)'
		RecLock('SX7',.F.)
		SX7->X7_CONDIC := 'Empty(M->DA4_CGC)'
		MsUnLock()
	EndIf	
EndIf	
RestArea( aArea )

Return()
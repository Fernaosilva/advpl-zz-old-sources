#INCLUDE 'JURA026.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FWBROWSE.CH'
#INCLUDE 'FWMVCDEF.CH'           

/*
Requisitos:
Instalar a ferramenta Interwoven e ter um usuário criado para acessar; 
Salvar a DLL "SIGAGEDW.dll" na mesma pasta que o executável "TotvsSmartClient.exe"; 
Parâmetros "MV_JGEDDLL" como "SIGAGEDW.dll" e "MV_JGEDSER" configurado com nome do servidor GED.
*/

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA026
Funcionalidades da tela de anexar documentos jurídicos

@author Juliana Iwayama Velho
@since 01/10/09
@version 1.0
/*/
//-------------------------------------------------------------------

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Anexos

@author Cristina Cintra
@since 29/09/2016
@version 1.0

@obs NUMMASTER - Anexos Docs Jurídicos
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NUM" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA026", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NUMMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )

oModel:SetDescription( STR0052 ) // "Modelo de Dados de Anexos"
oModel:GetModel( "NUMMASTER" ):SetDescription( STR0053 ) // "Dados de Anexos - Documentos Jurídicos"

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURANEXDOC
Monta a query para exibir os documentos anexados do registro da entidade passada.

Uso Geral.

@param 	cEntidade  			  Nome da entidade (em caso de modelo 3, nome da entidade master)
@param 	cModel 	   			  Nome do model (em caso de modelo 3, nome do model master)
@param 	cCampoAssuntoJuridico Nome do campo que faz relação com o assunto jurídico
@param 	cCampoCodigo  		  Nome do campo da PK (em caso de modelo 3, nome da PK master)
@param 	cDetailEntidade 	  Nome da entidade detail (só em caso de modelo 3)
@param 	cDetailModel     	  Nome do model detail (só em caso de modelo 3)
@param 	cDetailCampo     	  Nome do campo da PK detail (só em caso de modelo 3)

@Return NIL

@sample

Modelo 1: Quando o cadastro depende de Assunto Juridico devido a pesquisa de cliente/caso
oView:AddUserButton( "Anexar", "CLIPS", {| oView | JURANEXDOC("NUN","NUNMASTER","NUN_CAJURI","NUN_COD") } )

Modelo 2: Quando o cadastro não depende de Assunto Juridico
oView:AddUserButton( "Anexar", "CLIPS", {| oView | JURANEXDOC("NUN","NUNMASTER",,"NUN_COD") } )

Modelo 3: Quando o cadastro depende de Assunto Juridico devido a pesquisa de cliente/caso
oView:AddUserButton( "Anexar", "CLIPS", {| oView | JURANEXDOC("NUN","NUNMASTER","NUN_CAJURI","NUN_COD","NUP","NUPDETAIL","NUP_COD") } )

@author Raphael Zei
@since 05/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURANEXDOC(cEntidade, cModel, cCampoAssuntoJuridico, cCampoCodigo, cDetailEntidade, cDetailModel, cDetailCampo, cClienteLoja, cCaso, cOrdem, cCompl)
Local cRecno				 := &((centidade) +"->(RECNO())")
Local aArea      	   := GetArea()
Local cQuery     	   := " "
Local cQryValida 	   := GetNextAlias()
Local cQryDoc    	   := GetNextAlias()
Local oModel     	   := FWModelActive()
Local cAssuntoJuridico := " "
Local cCodigo          := " "
Local cCodigoRelacao   := " "
Local cEntidadeRelacao := " "
Local cTableName       := cEntidade
Local cParam 					 := AllTrim( SuperGetMv('MV_JDOCUME',,'1'))  
Local cRecnoDetail     := ""
Local nOperacao
Local nOperaBC
Private cCadastro             // Para rotina 
Private aRotina	:= MenuDef()  // de anexos via
Private n := 1                // Base de conhecimento              

cEntidade := PrefixoCpo(cEntidade)

ParamType 0 Var cEntidade       	    As Character
ParamType 1 Var cModel          	    As Character
ParamType 2 Var cCampoAssuntoJuridico As Character optional default " "
ParamType 3 Var cCampoCodigo 	        As Character
ParamType 4 Var cDetailEntidade    	  As Character optional default " "
ParamType 5 Var cDetailModel    	    As Character optional default " "
ParamType 6 Var cDetailCampo    	    As Character optional default " "
ParamType 7 Var cClienteLoja				  As Character optional default ""
ParamType 8 Var cCaso 								As Character optional default ""
ParamType 9 Var cOrdem           			As Character optional default ""
ParamType 10 Var cCompl          			As Character optional default ""

If !Empty(cCampoAssuntoJuridico)
	cAssuntoJuridico  := oModel:GetValue( cModel, cCampoAssuntoJuridico )
EndIf
cCodigo           := oModel:GetValue( cModel, cCampoCodigo )
nOperacao         := oModel:GetOperation()
                  
if cDetailEntidade = "" .or. cDetailModel = " "
	cCodigoRelacao   := oModel:GetValue( cModel, cCampoCodigo )
	cEntidadeRelacao := cTableName
else
	cCodigoRelacao   := oModel:GetValue( cDetailModel, cDetailCampo )
	cEntidadeRelacao := cDetailEntidade
endif

	Do Case
		Case cOrdem == '1'
    	cCodigoRelacao := cCodigoRelacao + cAssuntoJuridico
		Case cOrdem == '2'
    	cCodigoRelacao := cAssuntoJuridico + cCodigoRelacao
    Case cOrdem == '3'
    	cCompl         := oModel:GetValue( cModel, cCompl )
    	cCodigoRelacao := cCodigoRelacao + cCompl
	End Case

cQuery += "SELECT "+cEntidade+"_COD "
//cQuery += "  FROM "+ RetSqlName( cTableName ) + '"' + cTableName + '"'
cQuery += "  FROM "+ RetSqlName( cTableName ) + " " + cTableName
cQuery += " WHERE "+cEntidade+"_FILIAL = '" + xFilial( cTableName ) + "' "
cQuery += "   AND "+cEntidade+"_COD = '" + cCodigo + "' "
cQuery += "   AND "+cTableName+".D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cQryValida, .T., .F. )

If !(cQryValida)->( EOF() )
  
	cQuery := " "
	cQuery += "SELECT NUM_COD, NUM_DESC, NUM_EXTEN, NUM_DOC "	
	cQuery += "  FROM " + RetSqlName( 'NUM' ) + ' NUM  '
	cQuery += " WHERE NUM_FILIAL = '" + xFilial( 'NUM' ) + "' "
	cQuery += "   AND NUM_ENTIDA = '" + cEntidadeRelacao + "' "
	cQuery += "   AND NUM_CENTID = '" + cCodigoRelacao + "' "
	cQuery += "   AND NUM.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cQryDoc, .T., .F. )

	If cParam == '2'  
		If nOperacao == 5
	  	nOperaBC := 1
	 	Else
	 		nOperaBC := nOperacao	
	  EndIf
	  
	  If cEntidade == 'A2'
	  	cEntidade := 'SA2'
	  EndIf
	  
	  If cDetailEntidade == " "
	   	MsDocument(cEntidade, cRecno, nOperaBC)
	  Else
	  	cRecnoDetail := &((cDetailEntidade) +"->(RECNO())")
		  MsDocument(cEntidadeRelacao, cRecnoDetail, nOperaBC)
	  EndIf 
	Else
		If !IsPlugin()
			JURTELADOC(cAssuntoJuridico, cEntidadeRelacao, cCodigoRelacao, cQuery, 'JURANEXDOC', nOperacao, { 0, 0, 400, 600 }, cClienteLoja, cCaso)
		EndIf
	EndIf
	
	cRecno := ""
	(cQryDoc)->( dbCloseArea() )

else

	JurMsgErro( STR0001 ) // "Para anexar um documento é preciso salvar o registro antes!"

EndIf

(cQryValida)->( dbCloseArea() )
RestArea( aArea )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} IsJurTab
Monta tela para eexibir os documentos anexados do registro da entidade passada.

Uso Geral.

@param 	cAssuntoJuridico Código do assunto jurídico
@param 	cEntidadeRelacao Nome da entidade de relação
@param 	cCodigoRelacao   Nome do campo da PK de relação
@param 	cQuery    		 Query para exibição dos documentos gravados
@param 	cRotina   		 Nome da Rotina
@param  nOperacao        Tipo de operação que o usuário está executando (inclusão, alteração ou exclusão)
@param 	aCoord    		 Coordenadas para montar a tela

@Return NIL

@sample
JURTELADOC( cAssuntoJuridico, cEntidadeRelacao, cCodigoRelacao, cQuery, 'JURANEXDOC', nOperacao, { 0, 0, 400, 600 } )

@author Raphael Zei
@since 05/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURTELADOC(cAssuntoJuridico, cEntidadeRelacao, cCodigoRelacao, cQuery, cRotina, nOperacao, aCoord, cClienteLoja, cCaso)
Local aArea     := GetArea()
Local cIdBrowse := ''
Local cIdRodape := ''
Local cFile     := ''
Local nI        := 0
Local nAt       := 0
Local cTrab     := GetNextAlias()
Local aCampos   := {}
Local aStru     := {}
Local aAux      := {}
Local aJurDoc   := {}
Local oBrowse
Local oColumn
Local oDlg
Local oBtnAnexar
Local oBtnAbrir
Local oBtnExclui
Local oBtnSair
Local oTela
Local oPnlBrw
Local oPnlRoda
Local oTxtStatus
Local oGED

ParamType 0 Var cAssuntoJuridico As Character
ParamType 1 Var cEntidadeRelacao As Character
ParamType 2 Var cCodigoRelacao   As Character
ParamType 3 Var cQuery           As Character
ParamType 4 Var cRotina          As Character
ParamType 5 Var nOperacao        As Numeric
ParamType 6 Var aCoord           As Array Default aCoord := { 0, 0, 600, 800 }
ParamType 7 Var cClienteLoja		 As Character optional default "" 
ParamType 8 Var cCaso            As Character optional default ""

if JGNovo( @oGed, GetMV('MV_JGEDDLL',,'SIGAGEDW.dll'), GetMV('MV_JGEDSER',,'WORKSITE'), GetMV('MV_JGEDTL' ,,.T.))

	Define MsDialog oDlg FROM aCoord[1], aCoord[2] To aCoord[3], aCoord[4] Pixel style DS_MODALFRAME

	nAt := aScan( aJurDoc, { | aX |  aX[1] == PadR( cRotina, 10 ) } )

	oTela     := FWFormContainer():New( oDlg )
	cIdBrowse := oTela:CreateHorizontalBox( 84 )
	cIdRodape := oTela:CreateHorizontalBox( 16 )
	oTela:Activate( oDlg, .F. )
	oPnlBrw   := oTela:GeTPanel( cIdBrowse )
	oPnlRoda  := oTela:GeTPanel( cIdRodape )

	If !Empty( cRotina )

		If nAt == 0
			aAdd( aJurDoc, { PadR( cRotina, 10 ) , cQuery, {} } )
		Else
			cQuery  := aJurDoc[nAt][2]
		EndIf

	EndIf

	//-------------------------------------------------------------------
	// Define o Browse
	//-------------------------------------------------------------------
	Define FWBrowse oBrowse DATA QUERY ALIAS cTrab QUERY cQuery DOUBLECLICK { || JGAbrir( @oGed, AllTrim(( cTrab )->( FieldGet( 4 ))) ) } NO LOCATE Of oPnlBrw

	If !Empty( cRotina )

		If nAt == 0

			aStru := ( cTrab )->( dbStruct() )

			For nI := 1 To Len( aStru )
				aAux    := {}
				aAdd( aAux, aStru[nI][1] )

				If AvSX3( aStru[nI][1],, cTrab, .T. )
					aAdd( aAux, RetTitle( aStru[nI][1] ) )
					aAdd( aAux, AvSX3( aStru[nI][1], 6, cTrab ) )
				Else
					aAdd( aAux, aStru[nI][1] )
					aAdd( aAux, '' )
				EndIf

				aAdd( aCampos, aAux )
			Next

			If !Empty( cRotina )
				aJurDoc[Len( aJurDoc ) ][3] := aCampos
			EndIf
		Else
			aCampos := aClone( aJurDoc[nAt][3] )
		EndIf


	EndIf

	//-------------------------------------------------------------------
	// Adiciona as colunas do Browse
	//-------------------------------------------------------------------
	For nI := 1 To Len( aCampos )
		ADD COLUMN oColumn DATA &( ' { || ' + aCampos[nI][1] + ' } ' ) Title aCampos[nI][2]  PICTURE aCampos[nI][3] Of oBrowse
	Next

	//-------------------------------------------------------------------
	// Ativação do Browse
	//-------------------------------------------------------------------
	Activate FWBrowse oBrowse

	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 110 Button oBtnAbrir    Prompt STR0014 Size 25 , 12 Of oPnlRoda Pixel Action ( JGAbrir( @oGed, AllTrim ( ( cTrab )->( FieldGet( 4 ) ) ) ) ) // "Abrir"
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 147 Button oBtnImportar Prompt STR0015 Size 25 , 12 Of oPnlRoda Pixel Action ( JGImportar( @oGed, @cFile, xFilial(cEntidadeRelacao), cEntidadeRelacao, cCodigoRelacao ), oBrowse:DeActivate(.T.), oBrowse:Activate() ) // "Importar"
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 184 Button oBtnAnexar   Prompt STR0016 Size 25 , 12 Of oPnlRoda Pixel Action ( JGAnexar( @oGed, @cFile, xFilial(cEntidadeRelacao), cEntidadeRelacao, cCodigoRelacao, cAssuntoJuridico, cClienteLoja, cCaso), oBrowse:DeActivate(.T.), oBrowse:Activate() ) // "Anexar"
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 221 Button oBtnExcluir  Prompt STR0017 Size 40 , 12 Of oPnlRoda Pixel Action ( JGExcluir( AllTrim ( ( cTrab )->( FieldGet( 1 ) ) ) ), oBrowse:DeActivate(.T.), oBrowse:Activate() ) // "Excluir"
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 273 Button oBtnSair     Prompt STR0018 Size 25 , 12 Of oPnlRoda Pixel Action ( JGSair( @oGed ), oDlg:End() ) // "Sair"
	@ oPnlRoda:nTop + 03, oPnlRoda:nLeft + 005 Say    oTxtStatus   Prompt ""      Size 120, 15 Pixel Of oPnlRoda

	oTxtStatus:CCaption := STR0019+CRLF+GetMV('MV_JGEDSER',,'WORKSITE') // "Conectado com o servidor GED: "

	if nOperacao <> 3 .and. nOperacao <> 4 .and. nOperacao <> 5
		oBtnImportar:Disable()
		oBtnAnexar:Disable()
		oBtnExcluir:Disable()
	endif

	//-------------------------------------------------------------------
	// Ativação do janela
	//-------------------------------------------------------------------
	Activate MsDialog oDlg Centered

else

	JurMsgErro(STR0002+GetMV('MV_JGEDSER',,'WORKSITE')) // "Falha Conexão com o servidor GED - "
//	oDlg:End()

endif

RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
//Conecta e Loga GED
//-------------------------------------------------------------------
Static Function JGNovo( oGed, cDll, cServer, lChkTrust )
local lRet := .F.

if JGConecta( @oGed, cDll, cServer ) .and. JGLogar( @oGed, lChkTrust )
	lRet := .T.
endif

Return lRet

//-------------------------------------------------------------------
//Conectar GED
//-------------------------------------------------------------------
Static Function JGConecta( oGed, cDll, cServer )
Local lRet := .F.

oGed := JurGED():New( AllTrim( cServer ) , AllTrim( cDll ) )

If !( lRet := oGed:Connect() )
	JurMsgErro( STR0003 ) // "Falha Conexão com GED"
EndIf

Return lRet

//-------------------------------------------------------------------
//Logar GED
//-------------------------------------------------------------------
Static Function JGLogar( oGed, lChkTrust )
Local lRet := .F.

If !( lRet := oGed:LogIn( lChkTrust ) )
	JurMsgErro( STR0004 ) // "Falha Login com GED"
EndIf

Return lRet

//-------------------------------------------------------------------
// DesLogar GED
//-------------------------------------------------------------------
Static Function JGDesLogar( oGed )
Local lRet := .F.

If !( lRet := oGed:LogOut() )
	JurMsgErro( STR0005 ) // "Falha LogOut com GED"
EndIf

Return lRet

//-------------------------------------------------------------------
// DesConectar GED
//-------------------------------------------------------------------
Static Function JGDesConecta( oGed )
Local lRet := .F.

If !( lRet := oGed:Finish() )
	JurMsgErro( STR0006 ) // "Falha na finalização da conexão com GED"
EndIf

Return lRet

//-------------------------------------------------------------------
// Abrir Documento no GED
//-------------------------------------------------------------------
Static Function JGAbrir( oGed, cFile )
Local aArea    := GetArea()
Local aAreaNUM := NUM->( GetArea() )

If !Empty(cFile)

	NUM->( dbSetOrder( 2 ) )

	If NUM->( dbSeek( xFilial('NUM') + cFile ) )
		If !( lRet := oGed:GetFile( cFile ) )
			JurMsgErro( STR0007 ) // "Falha ao abrir documento!"
		EndIf
	EndIf

Else
	JurMsgErro( STR0021 )
EndIf

RestArea( aAreaNUM )
RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
// Importar Documento para o GED e Anexar
//-------------------------------------------------------------------
static Function JGImportar(oGed, cFile, cEntidFili, cEntidade, cCodigo)
cFile := ''

if JGSubir( @oGed, @cFile )

	JGGravar(@oGed, @cFile, cEntidFili, cEntidade, cCodigo)

else

	JurMsgErro( STR0008 ) // "Falha ao importar documento!"

endif

Return NIL

//-------------------------------------------------------------------
// Pesquisar Documento no GED e Anexar
//-------------------------------------------------------------------
static Function JGAnexar(oGed, cFile, cEntidFili, cEntidade, cCodigo, cAssuntoJuridico, cClienteLoja, cCaso)
Local aJurCliCas := {}

Default cClienteLoja := ""
Default cCaso        := ""

	Do Case
		Case !Empty(cAssuntoJuridico) .And. Empty(cClienteLoja) .And. Empty(cCaso)
			aJurCliCas := JURCLICAS0(cAssuntoJuridico, .F.)
  		cFile := GetMV('MV_JWSPESQ',,'1')+' '+GetMV('MV_JNRCCLI',,'25')+' '+aJurCliCas[1][1]+' '+GetMV('MV_JNRCCAS',,'26')+' '+aJurCliCas[1][2]

		Case !Empty(cAssuntoJuridico) .And. !Empty(cClienteLoja) .And. !Empty(cCaso)
			cFile := GetMV('MV_JWSPESQ',,'1')+' '+GetMV('MV_JNRCCLI',,'25')+' '+cClienteLoja+' '+GetMV('MV_JNRCCAS',,'26')+' '+cCaso
			
		Case Empty(cAssuntoJuridico)
			cFile := ""
		OtherWise
			cFile := ""
	End Case
/*
If !Empty(cAssuntoJuridico)

	If Empty(cClienteLoja) .And. Empty(cCaso)
	
		aJurCliCas := JURCLICAS0( cAssuntoJuridico, .F. )	
		cFile := GetMV('MV_JWSPESQ',,'1')+' '+GetMV('MV_JNRCCLI',,'25')+' '+aJurCliCas[1][1]+' '+GetMV('MV_JNRCCAS',,'26')+' '+aJurCliCas[1][2]

	Else

		If !Empty(cCaso)
			cFile := GetMV('MV_JWSPESQ',,'1')+' '+GetMV('MV_JNRCCLI',,'25')+' '+cClienteLoja+' '+GetMV('MV_JNRCCAS',,'26')+' '+cCaso
		Else
			cFile := ""
		EndIF

	EndIF

Else
	cFile := ""
EndIf
*/
if JGAttachDoc( @oGed, @cFile )

	JGGravar(@oGed, @cFile, cEntidFili, cEntidade, cCodigo)

else

	JurMsgErro( STR0009 ) // "Falha ao anexar documento!"

endif

Return NIL

//-------------------------------------------------------------------
// Pesquisar Documento no GED e Anexar
//-------------------------------------------------------------------
static Function JGGravar(oGed, cFile, cEntidFili, cEntidade, cCodigo)
Local cDoc       := ''
Local cNumero    := ''
Local cExtensao  := ''

if cFile <> '' .and. cFile <> 'C'
	
	nPos := At( ' ', cFile )
	cDoc := SubStr( cFile, 1, nPos - 1 )
	cFile := SubStr( cFile, nPos + 1 )
	
	nPos := At( ' ', cFile )
	cNumero := SubStr( cFile, 1, nPos - 1 )
	cFile := SubStr( cFile, nPos + 1 )
	
	nPos := At( ' ', cFile )
	cExtensao := SubStr( cFile, 1, nPos - 1 )
	cFile := SubStr( cFile, nPos + 1 )
	
	NUM->( dbSetOrder( 4 ) )
 	If !NUM->( dbSeek( xFilial( 'NUM' ) + PadR( cDoc, TamSX3('NUM_DOC')[1]) + cEntidade + cCodigo ) )	
		
		RecLock( 'NUM', .T. )  // Trava registro
		
		NUM->NUM_FILIAL := xFilial( 'NUM' )
		NUM->NUM_COD    := GetSXENum("NUM","NUM_COD")
		NUM->NUM_FILENT := cEntidFili
		NUM->NUM_ENTIDA := cEntidade
		NUM->NUM_CENTID := cCodigo
		NUM->NUM_DOC    := cDoc
		NUM->NUM_NUMERO := cNumero
		NUM->NUM_DESC   := cFile
		NUM->NUM_EXTEN  := cExtensao
		
		MsUnlock()     // Destrava registro
		ConfirmSX8()
		
		ApMsgInfo(STR0010) // "Documento anexado com sucesso!"
		
	Else
		        
		ApMsgInfo(STR0025)
		
	EndIf
	
endif

Return NIL

//-------------------------------------------------------------------
// Subir Documento no GED
//-------------------------------------------------------------------
Static Function JGSubir( oGed, cFile, cGetID, cGetStr )
Local lRet := .F.

If !( lRet := oGed:UpFile( @cFile, @cGetID, @cGetStr  ) )
	JurMsgErro( 	STR0011 ) // "Falha UpFile com GED"
EndIf

Return lRet

//-------------------------------------------------------------------
// Anexar Documento no GED
//-------------------------------------------------------------------
Static Function JGAttachDoc( oGed, cFile, cGetID, cGetStr )
Local lRet := .F.

If !( lRet := oGed:Attach( @cFile, @cGetID, @cGetStr  ) )
	JurMsgErro( STR0012 ) // "Falha Attach com GED"
EndIf

Return lRet

//-------------------------------------------------------------------
// Excluir Documento no SIGAJURI
//-------------------------------------------------------------------
Function JGExcluir( cCodigo )
Local aArea    := GetArea()
Local aAreaNUM := NUM->( GetArea() )

If !Empty(cCodigo)

	If ApMsgYesNo(STR0020)

		NUM->( dbSetOrder( 1 ) )

		If NUM->( dbSeek( xFilial('NUM') + cCodigo ) )
			Reclock( 'NUM', .F. )
			dbDelete()
			MsUnlock()

			If Deleted()
				ApMsgInfo(STR0013) // "Documento desvinculado com sucesso!"
			EndIf
		EndIf

	EndIf

Else
	JurMsgErro( STR0022 )
EndIf

RestArea( aAreaNUM )
RestArea( aArea )
Return NIL

//-------------------------------------------------------------------
//Sair
//-------------------------------------------------------------------
Static Function JGSair( oGed )

if !JGDesLogar( @oGed ) .and. !JGDesConecta( @oGed )
	JurMsgErro( STR0024 ) // "Falha na finalização da conexão"
endif

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JurExcAnex
Função genérica para excluir os documentos anexados ao excluir o
registro-pai
Uso Geral.

@param 	cEntidade 	    Nome da Entidade (range da tabela)
@param 	cCodEntid	 	Campo de código da entidade
@Return lRet	 		.T./.F. O vinculo do documento anexo é válido ou não

@sample
If nOpc == 5
	lRet := JurExcAnex ('NT4',oModel:GetValue("NT4MASTER","NT4_COD"))
EndIf

@author Juliana Iwayama Velho
@since 17/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurExcAnex(cEntidade, cCodEntid, cComposto, cOrdem)
Local lRet 		:= .T.
Local cCod 		:= ''
Local cParam	:= AllTrim( SuperGetMv('MV_JDOCUME',,'1'))  
ParamType 2 Var cComposto	As Character optional default ""
ParamType 3 Var cOrdem		As Character optional default ""

If cParam =='1'
	NUM->( dbSetOrder( 3 ) )
	//NUM->( dbSeek( xFilial( 'NUM' ) + cEntidade + PadR(cCodEntid,10) ) )
	
	Do Case
		Case cOrdem == '1'
				NUM->( dbSeek( xFilial( 'NUM' ) + cEntidade + cCodEntid + cComposto ) )
	    	cCod := xFilial( 'NUM' ) + cEntidade + cCodEntid + cComposto
		Case cOrdem == '2'
	    	NUM->( dbSeek( xFilial( 'NUM' ) + cEntidade + cComposto + cCodEntid ) )
	    	cCod := xFilial( 'NUM' ) + cEntidade + cComposto + cCodEntid
		Otherwise
				NUM->( dbSeek( xFilial( 'NUM' ) + cEntidade + cCodEntid ) )
				cCod := xFilial( 'NUM' ) + cEntidade + cCodEntid
	End Case
	
	While !NUM->( EOF() ) .AND.;
		RTrim(NUM->(NUM_FILIAL + NUM_ENTIDA + PadR(NUM_CENTID,50))) == cCod
	
		Reclock( 'NUM', .F. )
		dbDelete()
		MsUnlock()
	
		lRet := DELETED()
		If !lRet
			JurMsgErro(STR0023)
			Exit
		EndIf
	
		NUM->( dbSkip() )
	End

Else

	AC9->( dbSetOrder( 2 ) )
	//AC9->( dbSeek( XFILIAL('AC9') + cEntidade + XFILIAL(''+cEntidade+'') + XFILIAL(''+cEntidade+'') + PadR(cCodEntid,20)) )
	
	Do Case
		Case cOrdem == '1'
				AC9->( dbSeek( XFILIAL('AC9') + cEntidade + XFILIAL(''+cEntidade+'') + XFILIAL(''+cEntidade+'') + cCodEntid + cComposto ))
				cCod := XFILIAL('AC9') + cEntidade + XFILIAL(''+cEntidade+'') + XFILIAL(''+cEntidade+'') + cCodEntid + cComposto
		Case cOrdem == '2'
		   	AC9->( dbSeek( XFILIAL('AC9') + cEntidade + XFILIAL(''+cEntidade+'') + XFILIAL(''+cEntidade+'') + cComposto + cCodEntid ))
				cCod := XFILIAL('AC9') + cEntidade + XFILIAL(''+cEntidade+'') + XFILIAL(''+cEntidade+'') + cComposto + cCodEntid
		Case cOrdem == '3'
				AC9->( dbSeek( XFILIAL('AC9') + cEntidade + XFILIAL(''+cEntidade+'') + cCodEntid + cComposto ))
				cCod := XFILIAL('AC9') + cEntidade + XFILIAL(''+cEntidade+'') + cCodEntid + cComposto
		Otherwise
				AC9->( dbSeek( XFILIAL('AC9') + cEntidade + XFILIAL(''+cEntidade+'') + XFILIAL(''+cEntidade+'') + cCodEntid ))
				cCod := XFILIAL('AC9') + cEntidade + XFILIAL(''+cEntidade+'') + XFILIAL(''+cEntidade+'') + cCodEntid
	End Case
	
	While !AC9->( EOF() ) .AND.;
		RTrim(AC9->(AC9_FILIAL + AC9_ENTIDA + AC9_FILENT + PadR(AC9_CODENT,50))) == cCod
	
		Reclock( 'AC9', .F. )
		dbDelete()
		MsUnlock()
	
		lRet := DELETED()
		If !lRet
			JurMsgErro(STR0023)
			Exit
		EndIf
	
		AC9->( dbSkip() )
	End

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurLegAnex
Função genérica para excluir os documentos anexados ao excluir o
registro-pai
Uso Geral.

@param 	cEntidade 	Nome da Entidade
@param 	cChave1 		Chave para anexos do Worksite
@param 	cChave2 		Chave para anexos da Base de conhecimento

@author Jorge Luis Branco Martins	Junior
@since 23/02/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurLegAnex(cEntidade, cChave1, cChave2)
Local cParam	:= AllTrim( SuperGetMv('MV_JDOCUME',,'1'))
Local lRet		:= .F.
Local cQuery	:= ''
Local aArea    := GetArea()
Local cResQRY  := GetNextAlias()

	If cParam == '1'
		If cEntidade <> 'NUN'
			lRet := !Empty(AllTrim(POSICIONE('NUM',3, XFILIAL('NUM') + cEntidade + &(cChave1),'NUM_DOC'))) 
		Else
			cQuery += "  SELECT NUN_CAJURI, NUN_COD, NUP_COD " + CRLF
			cQuery += "    FROM " + RetSqlName( "NUN" ) + " NUN " + CRLF
			cQuery += "    		INNER JOIN " + RetSqlName( "NUP" ) + " NUP " + CRLF
			cQuery += "       	ON(NUP_FILIAL = NUN_FILIAL" + CRLF
			cQuery += "      	 AND NUP_CPEDRH = NUN_COD)" + CRLF
			cQuery += "    		INNER JOIN " + RetSqlName( "NUM" ) + " NUM " + CRLF
			cQuery += "       	ON(NUM_FILIAL = NUP_FILIAL" + CRLF
			cQuery += "      	 AND NUM_CENTID = NUP_COD)" + CRLF
			cQuery += "   WHERE NUN_COD  = '" + &(cChave1) + "' " + CRLF
			cQuery += "   	AND NUN.D_E_L_E_T_ = ' ' " + CRLF
			cQuery += "   	AND NUP.D_E_L_E_T_ = ' ' " + CRLF
			cQuery += "   	AND NUM.D_E_L_E_T_ = ' ' " + CRLF

			cQuery := ChangeQuery( cQuery )
			dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery ),cResQRY,.T.,.F.)

			If !((cResQRY)->(EOF()))    
				dbSelectArea(cResQRY)
	 			(cResQRY)->( dbcloseArea() )
				RestArea( aArea ) 
				Return .T.
			EndIf
			
			dbSelectArea(cResQRY)
 			(cResQRY)->( dbcloseArea() )
			RestArea( aArea )     

		EndIf
	Else
		If cEntidade <> 'NUN'
			lRet := !Empty(POSICIONE('AC9',2, XFILIAL('AC9') + cEntidade + XFILIAL(cEntidade) + &(cChave2), 'AC9_CODENT'))
		Else
			cQuery += "  SELECT NUN_CAJURI, NUN_COD, NUP_COD " + CRLF
			cQuery += "    FROM " + RetSqlName( "NUN" ) + " NUN " + CRLF
			cQuery += "    		INNER JOIN " + RetSqlName( "NUP" ) + " NUP " + CRLF
			cQuery += "       	ON(NUP_FILIAL = NUN_FILIAL" + CRLF
			cQuery += "      	 AND NUP_CPEDRH = NUN_COD)" + CRLF
			cQuery += "    		INNER JOIN " + RetSqlName( "AC9" ) + " AC9 " + CRLF
			cQuery += "       	ON(AC9_FILIAL = NUP_FILIAL" + CRLF
			cQuery += "      	 AND AC9_CODENT = NUP_FILIAL+NUP_CPEDRH+NUP_COD+NUP_CTPDOC)" + CRLF
			cQuery += "   WHERE NUN_COD  = '" + &(cChave1) + "' " + CRLF
			cQuery += "   	AND NUN.D_E_L_E_T_ = ' ' " + CRLF
			cQuery += "   	AND NUP.D_E_L_E_T_ = ' ' " + CRLF
			cQuery += "   	AND AC9.D_E_L_E_T_ = ' ' " + CRLF

			cQuery := ChangeQuery( cQuery )
			dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery ),cResQRY,.T.,.F.)

			If !((cResQRY)->(EOF()))    
				dbSelectArea(cResQRY)
	 			(cResQRY)->( dbcloseArea() )
				RestArea( aArea ) 
				Return .T.
			EndIf
			
			dbSelectArea(cResQRY)
 			(cResQRY)->( dbcloseArea() )
			RestArea( aArea )     

		EndIf
		
	EndIf

Return lRet
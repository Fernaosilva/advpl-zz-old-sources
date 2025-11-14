#INCLUDE 'JURA026.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FWBROWSE.CH'
#INCLUDE 'FWMVCDEF.CH'

#define SW_HIDE             0 // Escondido
#define SW_SHOWNORMAL       1 // Normal
#define SW_NORMAL           1 // Normal
#define SW_SHOWMINIMIZED    2 // Minimizada
#define SW_SHOWMAXIMIZED    3 // Maximizada
#define SW_MAXIMIZE         3 // Maximizada
#define SW_SHOWNOACTIVATE   4 // Na Ativação
#define SW_SHOW             5 // Mostra na posição mais recente da janela
#define SW_MINIMIZE         6 // Minimizada
#define SW_SHOWMINNOACTIVE  7 // Minimizada
#define SW_SHOWNA           8 // Esconde a barra de tarefas
#define SW_RESTORE          9 // Restaura a posição anterior
#define SW_SHOWDEFAULT      10// Posição padrão da aplicação
#define SW_FORCEMINIMIZE    11// Força minimização independente da aplicação executada
#define SW_MAX              11// Maximizada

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
/*/{Protheus.doc} JURANEXDOC
Monta a query para exibir os documentos anexados do registro da entidade passada.

Uso Geral.      

@param 	cEntidade  			 Nome da entidade (em caso de modelo 3, nome da entidade master)
@param 	cModel 	   			     Nome do model (em caso de modelo 3, nome do model master)
@param 	cCampoAssuntoJuridico Nome do campo que faz relação com o assunto jurídico
@param 	cCampoCodigo  		     Nome do campo da PK (em caso de modelo 3, nome da PK master)
@param 	cDetailEntidade 	     Nome da entidade detail (só em caso de modelo 3)
@param 	cDetailModel     	     Nome do model detail (só em caso de modelo 3)
@param 	cDetailCampo     	     Nome do campo da PK detail (só em caso de modelo 3)
@param 	lBrowse				.T. para identificar que a chamada vem fora do modelo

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
Function JURANEXDOC(cEntidade, cModel, cCampoAssuntoJuridico, cCampoCodigo, cDetailEntidade, cDetailModel, cDetailCampo, cClienteLoja, cCaso, cOrdem, cCompl, lBrowse)
Local cRecno		   := &((centidade) +"->(RECNO())")
Local aArea			   := GetArea()
Local cQuery		   := " "
Local cQryValida	   := GetNextAlias()
Local cQryDoc    	      
Local cAssuntoJuridico := " "
Local cCodigo          := " "
Local cCodigoRelacao   := " "
Local cEntidadeRelacao := " "
Local cCliLoja		   := ""
Local cCasoCliente     := ""
Local cTableName       := cEntidade
Local cParam 		 	  := AllTrim( SuperGetMv('MV_JDOCUME',,'1'))  
Local nI               := 0
Local nOperacao
Local nOperaBC
Local oModel     	  
Local aCliLoja         := {} 

Private cCadastro               // Para rotina 
Private aRotina	:= MenuDef()  // de anexos via
Private n := 1                 // Base de conhecimento              

cEntidade := PrefixoCpo(cEntidade)

ParamType 0 Var cEntidade       	   As Character
ParamType 1 Var cModel          	   As Character
ParamType 2 Var cCampoAssuntoJuridico As Character optional default " "
ParamType 3 Var cCampoCodigo		   As Character
ParamType 4 Var cDetailEntidade		   As Character optional default " "
ParamType 5 Var cDetailModel    	   As Character optional default " "
ParamType 6 Var cDetailCampo    	   As Character optional default " "
ParamType 7 Var cClienteLoja		   As Character optional default ""
ParamType 8 Var cCaso				   As Character optional default ""
ParamType 9 Var cOrdem				   As Character optional default ""
ParamType 10 Var cCompl				   As Character optional default ""

Default lBrowse := .F. //Variável que controla se a chamada esta sendo feita de um browse ou não

IF !lBrowse

	oModel := FWModelActive()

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
		cRecno			 := oModel:GetModel(cDetailModel):GetDataID() //Pega o correto recno quando é GRID - Detail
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
	
	cQuery += "SELECT " + cCampoCodigo
	cQuery += "  FROM "+ RetSqlName( cTableName ) + " " + cTableName
	cQuery += " WHERE "+cEntidade+"_FILIAL = '" + xFilial( cTableName ) + "' "
	cQuery += "   AND " + cCampoCodigo + " = '" + cCodigo + "' "
	cQuery += "   AND "+cTableName+".D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cQryValida, .T., .F. )
Else
	cCodigo           := cCampoCodigo
	cCodigoRelacao    := cCampoCodigo 
	cEntidadeRelacao  := cTableName
	cAssuntoJuridico  := cCampoAssuntoJuridico
	nOperacao         := 4
Endif

If lBrowse .Or. (!lBrowse .And. !(cQryValida)->( EOF() )) //se foi chamado de um browse ou se for do modelo e o registro já foi salvo

	If cEntidade == "NSZ" .and. cParam == '3'
		aDocs := JFPesqDoc(cClienteLoja, cCaso)

		If Len(aDocs) > 0
		NUM->( dbSetOrder( 2 ) )
			For nI := 1 to Len(aDocs)
				If NUM->( dbSeek( xFilial('NUM') + AllTrim(aDocs[nI][2]) + ";" + AllTrim(aDocs[nI][3]) ) )
					Reclock( 'NUM', .F. )
						NUM->NUM_DESC := AllTrim(aDocs[nI][1])
					MsUnlock()
				EndIf
			Next
		EndIf
	EndIf

	cQryDoc := GetNextAlias()

	cQuery := " "
	cQuery += "SELECT NUM_COD, NUM_DESC, NUM_EXTEN, NUM_DOC "	
	cQuery += "  FROM " + RetSqlName( 'NUM' ) + ' NUM  '
	cQuery += " WHERE NUM_FILIAL = '" + xFilial( 'NUM' ) + "' "
	cQuery += "   AND NUM_ENTIDA = '" + cEntidadeRelacao + "' "
	cQuery += "   AND NUM_CENTID = '" + cCodigoRelacao + "' "
	cQuery += "   AND NUM.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cQryDoc, .T., .F. )
	
	If cParam == '1'  
		If !IsPlugin()
			JURTELADOC(cAssuntoJuridico, cEntidadeRelacao, cCodigoRelacao, cQuery, 'JURANEXDOC', nOperacao, { 0, 0, 400, 600 }, cClienteLoja, cCaso, cParam)
		EndIf
	ElseIf cParam == '2'  
		
		If IsPesquisa() // Se for a opção Anexar da tela de pesquisa, é necessário posicionar na tabela
			cRecno := JA026Recno(cEntidade, cCampoAssuntoJuridico, cCampoCodigo)
		EndIf
		
		//Apresenta nova tela de base de conhecimento
		DbSelectArea("NUM")
		If ColumnPos("NUM_MARK") > 0
			J026aBaCon(cEntidadeRelacao, nOperacao, cRecno)
		Else
			If nOperacao == 5
				nOperaBC := 1
			Else
				nOperaBC := nOperacao	
			EndIf
			MsDocument(cEntidadeRelacao, cRecno, nOperaBC)
		EndIf
	ElseIf cParam == '3'  
	
		If Empty(cClienteLoja) .And. Empty(cCaso)
			aCliLoja     := JurGetDados("NSZ",1,XFILIAL("NSZ")+cAssuntoJuridico, {"NSZ_CCLIEN","NSZ_LCLIEN","NSZ_NUMCAS"})
			cCliLoja     := aCliLoja[1] + aCliLoja[2]
			cCasoCliente := aCliLoja[3]
		Else
			cCliLoja     := cClienteLoja
			cCasoCliente := cCaso
		EndIf

		If !Empty(cCliLoja) .And. ColumnPos(cEntidade+"_NUMCAS") > 0
			cCasoCliente := &(cEntidade+"->("+cEntidade+"_NUMCAS)")
		EndIf
	
		JURTELADOC(cAssuntoJuridico, cEntidadeRelacao, cCodigoRelacao, cQuery, 'JURANEXDOC', nOperacao, { 0, 0, 400, 750 }, cCliLoja, cCasoCliente, cParam)
	Else
		JurMsgErro( STR0035 ) //"Verificar o conteudo do parametro MV_JDOCUME" 
	EndIf
	
	cRecno := ""
	(cQryDoc)->( dbCloseArea() )

else

	JurMsgErro( STR0001 ) // "Para anexar um documento é preciso salvar o registro antes!"

EndIf

If !lBrowse
	(cQryValida)->( dbCloseArea() )
Endif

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
Function JURTELADOC(cAssuntoJuridico, cEntidadeRelacao, cCodigoRelacao, cQuery, cRotina, nOperacao, aCoord, cClienteLoja, cCaso, cParam)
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
Local lProcessa := .T.

Local lRemoteHTML := (GetRemoteType() == 5)
Local cUrl 			:= AllTrim(SuperGetMV('MV_ECMURL' ,,""))

ParamType 0 Var cAssuntoJuridico As Character
ParamType 1 Var cEntidadeRelacao As Character
ParamType 2 Var cCodigoRelacao   As Character
ParamType 3 Var cQuery           As Character
ParamType 4 Var cRotina          As Character
ParamType 5 Var nOperacao        As Numeric
ParamType 6 Var aCoord           As Array Default aCoord := { 0, 0, 600, 800 }
ParamType 7 Var cClienteLoja		 As Character optional default "" 
ParamType 8 Var cCaso            As Character optional default ""

If cParam == "1"

if  lRemoteHTML .Or. JGNovo( @oGed, GetMV('MV_JGEDDLL',,'SIGAGEDW.dll'), GetMV('MV_JGEDSER',,'WORKSITE'), GetMV('MV_JGEDTL' ,,.T.))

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

	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 110 Button oBtnAbrir    Prompt STR0014 Size 25 , 12 Of oPnlRoda Pixel Action ( JGAbrir( @oGed, AllTrim((cTrab)->(FieldGet(4))) ) ) // "Abrir"
	If  lRemoteHTML
		@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 147 Button oBtnImportar Prompt STR0015 Size 25 , 12 Of oPnlRoda Pixel Action ( Processa( {|| JGAnexar( @oGed, @cFile, xFilial(cEntidadeRelacao), cEntidadeRelacao, cCodigoRelacao, cAssuntoJuridico, cClienteLoja, cCaso, lProcessa) } , STR0050 /*"Aguarde"*/, STR0051 /*"Anexando..."*/, .F. ), oBrowse:DeActivate(.T.), oBrowse:Activate() )  // "Importar"
	Else
		@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 147 Button oBtnImportar Prompt STR0015 Size 25 , 12 Of oPnlRoda Pixel Action ( Processa( {|| JGImportar( @oGed, @cFile, xFilial(cEntidadeRelacao), cEntidadeRelacao, cCodigoRelacao, cClienteLoja, cCaso, lProcessa ) } , STR0050 /*"Aguarde"*/, STR0051 /*"Anexando..."*/, .F. ), oBrowse:DeActivate(.T.), oBrowse:Activate() )  // "Importar"
	EndIf
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 184 Button oBtnAnexar   Prompt STR0016 Size 25 , 12 Of oPnlRoda Pixel Action ( JGAnexar( @oGed, @cFile, xFilial(cEntidadeRelacao), cEntidadeRelacao, cCodigoRelacao, cAssuntoJuridico, cClienteLoja, cCaso), oBrowse:DeActivate(.T.), oBrowse:Activate() ) // "Anexar"
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 221 Button oBtnExcluir  Prompt STR0017 Size 40 , 12 Of oPnlRoda Pixel Action ( JGExcluir( AllTrim((cTrab)->(FieldGet(1))) ), oBrowse:DeActivate(.T.), oBrowse:Activate() ) // "Excluir"
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 273 Button oBtnSair     Prompt STR0018 Size 25 , 12 Of oPnlRoda Pixel Action ( JGSair( @oGed, lRemoteHTML ), oDlg:End() ) // "Sair"
	@ oPnlRoda:nTop + 03, oPnlRoda:nLeft + 005 Say    oTxtStatus   Prompt ""      Size 100, 15 Pixel Of oPnlRoda
	
	If  lRemoteHTML
	    oBtnAnexar:Disable()
	    oBtnExcluir:Disable()
	EndIf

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

ElseIf cParam == "3"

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
	Define FWBrowse oBrowse DATA QUERY ALIAS cTrab QUERY cQuery DOUBLECLICK { || JFAbrir(,, AllTrim(( cTrab )->( FieldGet( 4 ))) ) } NO LOCATE Of oPnlBrw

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

	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 110 Button oBtnAbrir    Prompt STR0014 		Size 25 , 12 Of oPnlRoda Pixel Action ( JFAbrir( cClienteLoja, cCaso, AllTrim((cTrab)->(FieldGet(4)))) ) // "Abrir"
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 147 Button oBtnImport   Prompt STR0015       Size 25 , 12 Of oPnlRoda Pixel Action ( Processa({||JImpFluig(cClienteLoja, cCaso, AllTrim((cTrab)->(FieldGet(4))),cCodigoRelacao, xFilial(cEntidadeRelacao),cEntidadeRelacao)},STR0050 /*"Aguarde"*/, STR0051 /*"Anexando..."*/), oBrowse:DeActivate(.T.), oBrowse:Activate()) // ImportarFluig
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 184 Button oBtnImportar Prompt STR0016 		Size 25 , 12 Of oPnlRoda Pixel Action ( JFImport(cClienteLoja, cCaso) ) // "Importar"
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 221 Button oBtnAnexar   Prompt STR0036	 	Size 25 , 12 Of oPnlRoda Pixel Action ( JFAnexar(cClienteLoja, cCaso, xFilial(cEntidadeRelacao), cEntidadeRelacao, cCodigoRelacao, aCoord), oBrowse:DeActivate(.T.), oBrowse:Activate() ) // "Vincular"
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 258 Button oBtnExcluir  Prompt STR0017 		Size 40 , 12 Of oPnlRoda Pixel Action ( JGExcluir( AllTrim((cTrab)->(FieldGet(1))) ), oBrowse:DeActivate(.T.), oBrowse:Activate() ) // "Excluir"
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 310 Button oBtnSair     Prompt STR0018 		Size 25 , 12 Of oPnlRoda Pixel Action ( oDlg:End() ) // "Sair"
	@ oPnlRoda:nTop + 03, oPnlRoda:nLeft + 005 Say    oTxtStatus   Prompt ""      		Size 100, 15 Pixel Of oPnlRoda

	If  lRemoteHTML
	    oBtnImportar:Disable()
	    oBtnExcluir:Disable()
	EndIf

	oTxtStatus:CCaption := STR0037+cUrl //"Servidor FLUIG: "

	if nOperacao <> 3 .and. nOperacao <> 4 .and. nOperacao <> 5
		oBtnImportar:Disable()
		oBtnAnexar:Disable()
		oBtnExcluir:Disable()
	endif

	//-------------------------------------------------------------------
	// Ativação do janela
	//-------------------------------------------------------------------
	Activate MsDialog oDlg Centered
	
EndIf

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

Local aArea         := GetArea()
Local aAreaNUM      := NUM->( GetArea() )
Local cDirProtheus  := "\SPOOL\"
Local cPastaTemp    := cBIFixPath( GetPvProfString( GetEnvServer(), "ROOTPATH", "" , GetADV97() ) + cDirProtheus, "\" )
Local cServWorkSite := GetMV('MV_JGEDSER',,'WORKSITE')
Local cUserWorkSite := Encode64(GetMV('MV_JUSREXT',,'xxx'))
Local cPassWorkSite := Encode64(GetMV('MV_JPWDEXT',,'zzz'))
Local cCmd          := ''
Local cArquivo      := ''
Local xArquivo      := ''
Local nRet          := 0

Begin Sequence

    If  Empty(cFile)
        JurMsgErro( STR0021 )
        Break
    EndIf

    NUM->( dbSetOrder( 2 ) )

    If  NUM->( dbSeek( xFilial('NUM') + cFile ) )
	
        If  (GetRemoteType() == 5)  //SmartClientHTML    

            If  Empty(cServWorkSite)
                JurMsgErro( STR0026 )  //"Servidor do WorkSite nao informado no parâmetro " + "MV_JGEDSER!"
                Break
            EndIf
            
            cArquivo := StrTran(StrTran(StrTran(Alltrim(NUM->NUM_DESC)," ","_"),chr(13),""),chr(10),"") +'.'+ Alltrim(NUM->NUM_EXTEN)
    
            //--------------------------------------------------
            // Monta a linha de comando.
            //--------------------------------------------------			
            cCmd := "SGGED32 E " + cServWorkSite +' '+ cUserWorkSite +' '+ cPassWorkSite +' '+ cFile +' "'+ cPastaTemp +'" '+ cArquivo
           
            //--------------------------------------------------
            // Executa o SGGED32 no diretório do appserver.
            //--------------------------------------------------
            If  WaitRunSrv( cCmd, .T., cPastaTemp )  
               
                If  File( cDirProtheus + cArquivo )

                    nRet := CpyS2TW( cDirProtheus + cArquivo, .T./*Envia p/ Navegador*/ )
               
                    If     (nRet == 0)
                        ApMsgInfo(STR0027)  //"Exportação do arquivo finalizada!"
                    ElseIf (nRet == -1)
                        JurMsgErro(STR0028)  //"Diretório não é um diretório no servidor!"   
                    ElseIf (nRet == -2)
                        JurMsgErro(STR0029)  //"Arquivo não existe no servidor!"   
                    ElseIf (nRet == -3)
                        JurMsgErro(STR0030)  //"Falha na transmissão para o Servidor Web (Remote HTML)!"   
                    ElseIf (nRet == -4)
                        JurMsgErro(STR0031)  //"Falha na transmissão para o Client Web (navegador de internet)!"
                    EndIf
                    
                    delete file &(cDirProtheus+cArquivo)       

                Else

                    JurMsgErro( STR0032 )  //"Problema para exportar o arquivo!" 
                    Break   

                EndIf
            Else    
                JurMsgErro( STR0033 )  //"Problema para executar a exportação do arquivo!"
                Break    
            EndIf 
                     
        Else
       
            If  !( lRet := oGed:GetFile( cFile ) )
			     JurMsgErro( STR0007 ) // "Falha ao abrir documento!"
			     Break
		     EndIf
		    
        EndIf    
    EndIf

End Sequence

RestArea( aAreaNUM )
RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
// Importar Documento para o GED e Anexar
//-------------------------------------------------------------------
static Function JGImportar(oGed, cFile, cEntidFili, cEntidade, cCodigo, cClienteLoja, cCaso, lProcessa)
Local aJurCliCas := {}
cFile := ''

Default cClienteLoja := ""
Default cCaso        := ""
Default lProcessa    := .F.

If (Empty(cClienteLoja) .Or. Empty(cCaso))
	//Pega o cliente e caso para buscar a workspace
	If cEntidade == "NSZ"
		aJurCliCas := JURCLICAS0(cCodigo, .F.)
	ElseIf cEntidade == "NUQ"
		aJurCliCas := JURCLICAS0(NSZ->NSZ_COD, .F.)
	Else
		aJurCliCas := JURCLICAS0(&(cEntidade)->(FieldGet(FieldPos(cEntidade+"_CAJURI"))), .F.)
	Endif
	
	cClienteLoja := If(Empty(cClienteLoja), aJurCliCas[1][1], cClienteLoja)
	cCaso        := If(Empty(cCaso)       , aJurCliCas[1][2], cCaso       )
EndIf

if !(JGSubir( @oGed, @cFile,,,cClienteLoja, cCaso, cEntidFili, cEntidade, cCodigo, lProcessa ) )
	JurMsgErro( STR0008 ) // "Falha ao importar documento!"
endif

aSize(aJurCliCas,0)

Return NIL

//-------------------------------------------------------------------
// Pesquisar Documento no GED e Anexar
//-------------------------------------------------------------------
Static Function JGAnexar(oGed, cFile, cEntidFili, cEntidade, cCodigo, cAssuntoJuridico, cClienteLoja, cCaso, lProcessa)

Local aArea          := GetArea()
Local aJurCliCas     := {}
Local cNomeArq       := ""
Local nPos           := 0
Local cDirProtheus   := "\SPOOL\"
Local cPastaTemp     := cBIFixPath( GetPvProfString( GetEnvServer(), "ROOTPATH", "" , GetADV97() ) + cDirProtheus, "\" )
Local cServWorkSite  := GetMV('MV_JGEDSER',,'WORKSITE')
Local cDBWorkSite    := ''
Local cUserWorkSite  := Encode64(GetMV('MV_JUSREXT',,'xxx'))
Local cPassWorkSite  := Encode64(GetMV('MV_JPWDEXT',,'zzz'))
Local cCmd           := ''
Local cFichaWorkSite := ''           //Atributos da ficha de importação do WorkSite, tabela NZH.
Local cArqRet        := fGeraNomeTemp(cPastaTemp)
Local aFile          := {}
Local nI             := 0
Local nTotalFiles    := 0
Local lMsgFinal      := .F.

Default cClienteLoja := ""
Default cCaso        := ""
Default lProcessa    := .F.

If  (GetRemoteType() == 5)  //SmartClientHTML

    If  Empty(cClienteLoja) .Or. Empty(cCaso)
        aJurCliCas := JURCLICAS0(cAssuntoJuridico, .F.)
        
        cClienteLoja := If(Empty(cClienteLoja), aJurCliCas[1][1], cClienteLoja)
        cCaso        := If(Empty(cCaso)       , aJurCliCas[1][2], cCaso       )
    EndIf
    
    cFile := cGetFile(STR0044,STR0034,0,"C:\",.F.,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE),.F.) //"Todos os arquivos|*.*"  "Escolha um arquivo para importar para o WorkSite"
    
    If  !( Empty(cFile) )
    
        nPos := RAt("\", cFile)
        
        cNomeArq := SubStr(cFile, nPos+1)
    
        __CopyFile(cFile, cDirProtheus + cNomeArq )  //a funcao CpyT2S() nao funcionou no SmartClientHTML.
    
        cDBWorkSite := GetMV('MV_JGEDDAN',,'xxx')
        
        DbSelectArea('NZH')
        DbSetOrder(1)
        DbGoTop()
        
        Do  While !( Eof() )
            cFichaWorkSite += If(!Empty(cFichaWorkSite), '||', '') + Alltrim(NZH_CAMPO) + '!!' + NZH_TIPO + '!!' + Alltrim(NZH_VALOR)
            
            DbSkip() 
        EndDo
        
		aFile := StrTokArr( cFile, ' | ' )

		If lProcessa
			ProcRegua(Len(aFile))
		EndIf
					
		nTotalFiles := Len(aFile)
        
		For nI := 1 To nTotalFiles
			cFile := aFile[nI]

			nPos := RAt("\", cFile)

			cNomeArq := SubStr(cFile, nPos+1)

			If lProcessa
				IncProc( I18N(STR0049, {cValToChar(nI), cValToChar(nTotalFiles)}) ) //"Importando arquivo #1 de #2"
			EndIf
        
			//--------------------------------------------------
			// Monta a linha de comando.
			//--------------------------------------------------
			//Delphi: ProcImp(cServidor, cDataBase, cUsuario, cSenha, cCliente, cCaso, cClasse, cArquivo, cComentario);			
			cCmd := 'SGGED32 I ' + cServWorkSite +' '+ cDBWorkSite +' '+ cUserWorkSite +' '+ cPassWorkSite +' '+ cClienteLoja +' '+ cCaso + ' "' + cPastaTemp+cArqRet +'" "'+ cPastaTemp+cNomeArq +'" "'+ cFichaWorkSite +'" ' 
           
			//--------------------------------------------------
			// Executa o SGGED32 no diretório do appserver.
			//--------------------------------------------------
			WaitRunSrv( cCmd, .T., cPastaTemp )  
               
			If  File( cDirProtheus + cNomeArq )
				delete file &(cDirProtheus+cNomeArq)
			EndIf

			If  File( cDirProtheus + cArqRet )
				//Dados de retorno para a gravacao da NUM.
				cFile := MemoRead(  cDirProtheus + cArqRet )
            
				If nI == nTotalFiles
					lMsgFinal := .T.
				EndIf
            
				JGGravar(@oGed, cFile, cEntidFili, cEntidade, cCodigo, lMsgFinal, cNomeArq)
                
				delete file &(cDirProtheus+cArqRet)
			Else
				JurMsgErro( STR0008 )	// "Falha ao importar documento!"
			EndIf

		Next

    EndIf            

Else

    If  !Empty(cAssuntoJuridico) .And. Empty(cClienteLoja) .And. Empty(cCaso)
        aJurCliCas := JURCLICAS0(cAssuntoJuridico,.F.)
        cFile := GetMV('MV_JWSPESQ',,'1')+' '+GetMV('MV_JNRCCLI',,'25')+' '+aJurCliCas[1][1]+' '+GetMV('MV_JNRCCAS',,'26')+' '+aJurCliCas[1][2]

    ElseIf !Empty(cAssuntoJuridico) .And. !Empty(cClienteLoja) .And. !Empty(cCaso)
        cFile := GetMV('MV_JWSPESQ',,'1')+' '+GetMV('MV_JNRCCLI',,'25')+' '+cClienteLoja+' '+GetMV('MV_JNRCCAS',,'26')+' '+cCaso
			
    Else
        cFile := ""
    EndIf

    If  JGAttachDoc( @oGed, @cFile )

        JGGravar(@oGed, @cFile, cEntidFili, cEntidade, cCodigo)

    Else

        JurMsgErro( STR0009 ) // "Falha ao anexar documento!"
        
    EndIf    

EndIf

RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
// Gera nome ne arquivo temporario de retorno do GED
//-------------------------------------------------------------------
Static Function fGeraNomeTemp(cPastaTemp)

Local cNomeArq := 'GED' + DtoS(Date()) + StrTran(Time(), ':', '') + '.GED'

Do  While File(cPastaTemp + cNomeArq)
    Inkey(0.5)
    cNomeArq := 'GED' + DtoS(Date()) + StrTran(Time(), ':', '') + '.GED'
EndDo    

Return cNomeArq

//-------------------------------------------------------------------
// Pesquisar Documento no GED e Anexar
//-------------------------------------------------------------------
static Function JGGravar(oGed, cFile, cEntidFili, cEntidade, cCodigo, lMsgFinal, cNomeArq)
Local cDoc       := ''
Local cNumero    := ''
Local cExtensao  := ''
Local cMsg       := STR0048 // 'Os seguintes documentos já foram vinculados: '

Default lMsgFinal := .T.
Default cNomeArq  := ''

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
		
		If lMsgFinal
			ApMsgInfo(STR0010) // "Documento anexado com sucesso!"
		EndIf
		
	Else

		If lMsgFinal
			If Empty(cNomeArq)
				ApMsgInfo(STR0025) // "Documento já vinculado!"
			Else
				ApMsgInfo(cMsg) // "Os seguintes documentos já foram vinculados: "
			EndIf
		Else
			cMsg += cNomeArq + "; "
		EndIf
		
	EndIf
	
endif

Return NIL

//-------------------------------------------------------------------
// Subir Documento no GED
//-------------------------------------------------------------------
Static Function JGSubir( oGed, cFile, cGetID, cGetStr, cClienteLoja, cCaso, cEntidFili, cEntidade, cCodigo, lProcessa )
Local lRet := .F.
Local cFichaWorkSite := ""
Local aFile          := {}
Local nI             := 0
Local lMsgFinal      := .F.
Local lErro          := .F.
Local cErroFile      := ""
Local nTotalFiles    := 0

cFile := cGetFile(STR0044,STR0034,0,"C:\",.F.,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE,GETF_MULTISELECT),.F.) //"Todos os arquivos|*.*" "Escolha um arquivo para importar para o WorkSite"

If !Empty(cFile)
	cFile := AllTrim(Upper(cFile))
	        
  DbSelectArea('NZH')
  DbSetOrder(1)
  DbGoTop()
  
  //obtém as informações da configuração do worksite para preencher a ficha
  Do  While !( Eof() )
  	if (AllTrim(NZH->NZH_CAMPO) != "NRCOMMENT") .And. !Empty(NZH->NZH_VALOR)
  		//valida se o campo de classe está como *, que significa que devemos usar a área jurídica do processo
  		if Alltrim(NZH->NZH_CAMPO) == "NRCLASS" .And. AllTrim(NZH->NZH_VALOR) == "*"
  			cFichaWorkSite += If(!Empty(cFichaWorkSite), '||', '') + Alltrim(NZH->NZH_CAMPO) + '!!' + NZH->NZH_TIPO + '!!' + Alltrim(NSZ->NSZ_CAREAJ)
  		Else	
    		cFichaWorkSite += If(!Empty(cFichaWorkSite), '||', '') + Alltrim(NZH->NZH_CAMPO) + '!!' + NZH->NZH_TIPO + '!!' + Alltrim(NZH->NZH_VALOR)
    	Endif
    endif
    DbSkip()
  EndDo

	aFile := StrTokArr( cFile, ' | ' )
	If lProcessa
		ProcRegua(Len(aFile))
	EndIf

	nTotalFiles := Len(aFile)

	For nI := 1 To nTotalFiles
		cFile := aFile[nI]

		cNomeArq := SubStr(cFile, RAt("\", cFile)+1)
		
		IncProc( I18N(STR0049, {cValToChar(nI), cValToChar(nTotalFiles)}) ) //"Importando arquivo #1 de #2"
		
		//monta a estrutura informando cliente e caso
		cFile += "??" + cClienteLoja + "??" + cCaso + "??" + GetMV('MV_JGEDDAN',,'xxx') + "??" + cFichaWorkSite
		cFile := PadR(cFile,255)

		If !( lRet := oGed:UpFile( @cFile, @cGetID, @cGetStr  ) )
			lErro := .T.
			cErroFile += cFile + "; "
		Else
			If nI == nTotalFiles
				lMsgFinal := .T.
			EndIf			
			JGGravar(@oGed, @cFile, cEntidFili, cEntidade, cCodigo, lMsgFinal, cNomeArq) // Grava na NUM
		EndIf

	Next
	
	If lErro
		JurMsgErro( 	STR0011 + cErroFile ) // "Falha UpFile com GED! Os seguintes arquivos não foram importados: "
	EndIf

Else
	ApMsgInfo(STR0045) //"Operação cancelada pelo usuário."
	lRet := .T.
Endif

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
Static Function JGSair( oGed, lRemoteHTML )

If  !( lRemoteHTML ) .And. !( JGDesLogar(@oGed) ) .And. !( JGDesConecta(@oGed) )
	JurMsgErro( STR0024 ) // "Falha na finalização da conexão"
EndIf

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
			lRet := !Empty(POSICIONE('AC9',2, XFILIAL('AC9') + cEntidade + XFILIAL(cEntidade) + &(cChave2), 'AC9_CODOBJ'))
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


//-------------------------------------------------------------------
// Pesquisar Documento no Fluig e Anexar
//-------------------------------------------------------------------
Static Function JFAnexar(cClienteLoja, cCaso, cEntidFili, cEntidade, cCodigo, aCoord)

Local aArea     := GetArea()
Local cUsuario	:= AllTrim(SuperGetMV('MV_ECMUSER',,""))
Local cSenha	:= AllTrim(SuperGetMV('MV_ECMPSW' ,,""))
Local nEmpresa  := AllTrim(SuperGetMV('MV_ECMEMP' ,,0))
Local cColId	:= JColId(cUsuario,cSenha,nEmpresa,UsrRetMail ( __CUSERID ))
Local cPstFil	:= ""
Local ni		:= 0
Local nj		:= 0
Local cErro		:= ""
Local cAviso	:= ""
Local cPathCab 	:= ":_SOAP_ENVELOPE:_SOAP_BODY:_NS1_GETCHILDRENRESPONSE:_DOCUMENT:_ITEM"
Local nDoc
Local nVersao
Local nTipo 	:= "0"
Local cFile		:= ""
Local aDocs		:= {}
Local aPastas	:= {}
Local oDlgTree, oTree
Local cDocto		:= ""
Local cVersao		:= ""
Local oBtnSair
Local oBtnCanc
Local oTela
Local oPnlTree
Local oPnlRoda
Local aNodes	:= {}

NZ7->(dbsetorder(1))
NZ7->( DBSeek(XFILIAL('NZ7') + cClienteLoja + cCaso) )
cDocto	:= SubStr(NZ7->NZ7_LINK,1,at(";",NZ7->NZ7_LINK)-1) 
cVersao	:= SubStr(NZ7->NZ7_LINK,at(";",NZ7->NZ7_LINK)+1,4)

cPstFil	:= JGetChild(cDocto,cUsuario,cSenha,nEmpresa,cColid)
 
oXmlgetChildren := XmlParser( cPstFil, "_", @cErro, @cAviso ) 
				
If oXmlgetChildren <> Nil .AND. "item" $ cPstFil

	If ValType(&("oXmlgetChildren" + cPathCab)) == "A"
		For ni:=1 to Len(&("oXmlgetChildren" + cPathCab))
	
			If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]"),"_DOCUMENTID") <> Nil
				nDoc 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]:_DOCUMENTID:TEXT")
				If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]"),"_DOCUMENTTYPE") <> Nil
					nTipo 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]:_DOCUMENTTYPE:TEXT")
				EndIf
				If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]"),"_VERSION") <> Nil
					nVersao 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]:_VERSION:TEXT")
				EndIf
				
				If nTipo == "1"
					If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]"),"_DOCUMENTDESCRIPTION") <> Nil
						cFile 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]:_DOCUMENTDESCRIPTION:TEXT")
					EndIf
	
					aAdd(aPastas,{cFile,nDoc,nVersao,'01'})
				
				ElseIf nTipo == "2"
					If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]"),"_DOCUMENTDESCRIPTION") <> Nil
						cFile 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]:_DOCUMENTDESCRIPTION:TEXT")
					EndIf
	
					aAdd(aDocs,{cFile,nDoc,nVersao,'01',0})
	
				EndIf
			EndIf
		Next
	Else
		If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTID") <> Nil
			nDoc 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTID:TEXT")
			If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTTYPE") <> Nil
				nTipo 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTTYPE:TEXT")
			EndIf
			If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_VERSION") <> Nil
				nVersao 	:= &("oXmlgetChildren" + cPathCab + ":_VERSION:TEXT")
			EndIf
			
			If nTipo == "1"
				If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTDESCRIPTION") <> Nil
					cFile 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTDESCRIPTION:TEXT")
				EndIf
	
				aAdd(aPastas,{cFile,nDoc,nVersao,'01'})
				
			ElseIf nTipo == "2"
				If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTDESCRIPTION") <> Nil
					cFile 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTDESCRIPTION:TEXT")
				EndIf

				aAdd(aDocs,{cFile,nDoc,nVersao,'01',0})

			EndIf
		EndIf
	EndIf			
	
	//Nivel 2
	For ni:=1 to Len(aPastas)
		cPstFil	:= JGetChild(aPastas[ni][2],cUsuario,cSenha,nEmpresa,cColid)

		oXmlgetChildren := XmlParser( cPstFil, "_", @cErro, @cAviso ) 
						
		If oXmlgetChildren <> Nil .AND. "item" $ cPstFil
			
			If ValType(&("oXmlgetChildren" + cPathCab)) == "A"
				
				For nj:=1 to Len(&("oXmlgetChildren" + cPathCab))
			
					If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]"),"_DOCUMENTID") <> Nil
						nDoc 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]:_DOCUMENTID:TEXT")
						If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]"),"_DOCUMENTTYPE") <> Nil
							nTipo 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]:_DOCUMENTTYPE:TEXT")
						EndIf
						If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]"),"_VERSION") <> Nil
							nVersao 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]:_VERSION:TEXT")
						EndIf
						
						If nTipo == "2"
							If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]"),"_DOCUMENTDESCRIPTION") <> Nil
								cFile 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]:_DOCUMENTDESCRIPTION:TEXT")
							EndIf
			
							aAdd(aDocs,{cFile,nDoc,nVersao,'02',ni})
			
						EndIf
					EndIf
				Next
			Else
				If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTID") <> Nil
					nDoc 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTID:TEXT")
					If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTTYPE") <> Nil
						nTipo 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTTYPE:TEXT")
					EndIf
					If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_VERSION") <> Nil
						nVersao 	:= &("oXmlgetChildren" + cPathCab + ":_VERSION:TEXT")
					EndIf
					
					If nTipo == "2"
						If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTDESCRIPTION") <> Nil
							cFile 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTDESCRIPTION:TEXT")
						EndIf
		
						aAdd(aDocs,{cFile,nDoc,nVersao,'02',ni})
		
					EndIf
				EndIf
			EndIf			
		EndIf
	Next

	nSeq:=1
	aadd(aNodes,{'00',StrZero(nSeq,4),"",STR0038,"FOLDER5","FOLDER6"}) //"Raiz"
	For ni:=1 to Len(aPastas)
		nSeq++
		aadd(aNodes,{aPastas[ni][4],StrZero(nSeq,4),"",aPastas[ni][1],"FOLDER5","FOLDER6"})
		For nj:=1 to Len(aDocs)
			If aDocs[nj][5] == ni
				nSeq++
				aadd(aNodes,{aDocs[nj][4],StrZero(nSeq,4),"",aDocs[nj][2]+";"+aDocs[nj][3]+" - "+aDocs[nj][1],"",""})
			EndIf			
		Next
	Next
	
	For nj:=1 to Len(aDocs)
		If aDocs[nj][5] == 0
			nSeq++
			aadd(aNodes,{aDocs[nj][4],StrZero(nSeq,4),"",aDocs[nj][2]+";"+aDocs[nj][3]+" - "+aDocs[nj][1],"",""})
		EndIf			
	Next
	
	DEFINE MSDIALOG oDlgTree TITLE STR0039 FROM aCoord[1], aCoord[2] To aCoord[3], aCoord[4] Pixel style DS_MODALFRAME //"Diretórios Fluig"
	
	oTela     := FWFormContainer():New( oDlgTree )
	cIdTree   := oTela:CreateHorizontalBox( 84 )
	cIdRodape := oTela:CreateHorizontalBox( 16 )
	oTela:Activate( oDlgTree, .F. )
	oPnlTree  := oTela:GeTPanel( cIdTree   )
	oPnlRoda  := oTela:GeTPanel( cIdRodape )	
	
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 221 Button oBtnCanc	   Prompt STR0040		Size 25 , 12 Of oPnlRoda Pixel Action ( oDlgTree:End() ) //"Cancelar" 
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 273 Button oBtnSair     Prompt STR0041		Size 25 , 12 Of oPnlRoda Pixel Action ( VincFluig(cClienteLoja, cCaso, cEntidFili, cEntidade, cCodigo, oTree), oDlgTree:End() ) //"Ok"
	
	oTree := DbTree():New( 0, 0, 0, 0, oPnlTree,,, .T. )
	oTree:Align 	 := CONTROL_ALIGN_ALLCLIENT
	oTree:BCHANGE 	 := {|| }
	oTree:BLDBLCLICK := {|| VincFluig(cClienteLoja, cCaso, cEntidFili, cEntidade, cCodigo, oTree),oDlgTree:End()}
	oTree:BLCLICKED  := {|| }

	oTree:PTSendTree( aNodes )
	
	Activate MsDialog oDlgTree Centered
	
Else
	//³Retorna falha no parser do XML³
	cErro := STR0042 //"Objeto XML nao criado, verificar a estrutura do XML"
EndIf

RestArea(aArea)

Return

//-------------------------------------------------------------------
// Pesquisar Documento no Fluig e Anexar
//-------------------------------------------------------------------
Static Function VincFluig(cClienteLoja, cCaso, cEntidFili, cEntidade, cCodigo, oTree)

	Local nDoc		:= SubStr(oTree:GetPrompt(.T.),1,at(";",oTree:GetPrompt(.T.))-1)
	Local nVersao	:= SubStr(oTree:GetPrompt(.T.),at(";",oTree:GetPrompt(.T.))+1,4)
	Local cFile		:= SubStr(oTree:GetPrompt(.T.),at("-",oTree:GetPrompt(.T.))+2)

	If at(";",oTree:GetPrompt(.T.)) <> 0
		VincFlgNUM(cEntidFili, cEntidade, cCodigo, nDoc+";"+nVersao, cFile)
	Else
		ApMsgInfo(STR0043) //"Não é possivel vincular uma Pasta"
	EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} VincFlgNUM	
Função responsável por somente vincular o registro na NUM 

@Param cEntidFili	-
@Param cEntidade 	-
@Param cCodigo		- 
@Param cDoc		- Numero do documento + versão [nDoc+";"+nVersao]
@Param cFile		- Nome do Arquivo 

@return bReturn
@author Willian Yoshiaki Kazahaya
@since  02/05/2017
/*/
//-------------------------------------------------------------------
Static Function VincFlgNUM(cEntidFili, cEntidade, cCodigo, cDoc, cFile, bMsgSucess)
Default bMsgSucess := .T.

	NUM->( dbSetOrder( 2 ) )
	If !NUM->( dbSeek( xFilial( 'NUM' ) + PadR( cDoc, TamSX3('NUM_DOC')[1]) ) )

		RecLock( 'NUM', .T. )  // Trava registro

		NUM->NUM_FILIAL := xFilial( 'NUM' )
		NUM->NUM_COD    := GetSXENum("NUM","NUM_COD")
		NUM->NUM_FILENT := cEntidFili
		NUM->NUM_ENTIDA := cEntidade
		NUM->NUM_CENTID := cCodigo
		NUM->NUM_DOC    := cDoc
		NUM->NUM_NUMERO := ''
		NUM->NUM_DESC   := cFile
		NUM->NUM_EXTEN  := ''

		MsUnlock()     // Destrava registro
		ConfirmSX8()
		
		If bMsgSucess
			ApMsgInfo(STR0010) // "Documento anexado com sucesso!"
		EndIf
	Else
		If bMsgSucess
			ApMsgInfo(STR0025)
		EndIf
	EndIf
Return


//-------------------------------------------------------------------
// Importar Documento no Fluig 
//-------------------------------------------------------------------
Static Function JFImport(cClienteLoja, cCaso)

Local aArea     	:= GetArea()
Local cUsuario	    := AllTrim(SuperGetMV('MV_ECMUSER',,""))
Local cSenha		:= AllTrim(SuperGetMV('MV_ECMPSW' ,,""))
Local nEmpresa	    := ""
Local cUrl			:= StrTran(AllTrim(SuperGetMV('MV_ECMURL' ,,"")), '/webdesk/', '')
Local cDocto		:= ""
Local cVersao		:= ""

nEmpresa := AllTrim(SuperGetMV('MV_ECMEMP2',,""))

If Empty(nEmpresa)
	nEmpresa := AllTrim(SuperGetMV('MV_ECMEMP' ,,0))
EndIf	

NZ7->(dbsetorder(1))
If NZ7->( DBSeek(XFILIAL('NZ7') + cClienteLoja + cCaso) )
	cDocto	:= SubStr(NZ7->NZ7_LINK,1,at(";",NZ7->NZ7_LINK)-1) 
	cVersao	:= SubStr(NZ7->NZ7_LINK,at(";",NZ7->NZ7_LINK)+1,4)

	If Empty(cDocto)
		ApMsgInfo(STR0046)//"A pasta do assunto jurídico não esta configurada"
	Else
		ShellExecute("open", cUrl+"/portal/p/"+nEmpresa+"/ecmnavigation?app_ecm_navigation_doc="+cDocto+"&app_ecm_navigation_docVersion="+cVersao,"","",SW_SHOW)
	EndIf
Else
	ApMsgInfo(STR0047)//"A pasta do caso não foi criada no Fluig"
EndIf

RestArea(aArea)

Return NIL


//-------------------------------------------------------------------
// Abrir Documento no Fluig 
//-------------------------------------------------------------------
Static Function JFAbrir(cClienteLoja, cCaso, cDoc)

Local aArea     	:= GetArea()
Local cUsuario	    := AllTrim(SuperGetMV('MV_ECMUSER',,""))
Local cSenha		:= AllTrim(SuperGetMV('MV_ECMPSW' ,,""))
Local nEmpresa  	:= ""
Local cUrl 		    := StrTran(StrTran(AllTrim(SuperGetMV('MV_ECMURL' ,,"")), '/webdesk', ''), '//','/',2)
Local cDocto		:= ""
Local cVersao		:= ""

Default cDoc := ""

nEmpresa := AllTrim(SuperGetMV('MV_ECMEMP2',,""))

If Empty(nEmpresa)
	nEmpresa := AllTrim(SuperGetMV('MV_ECMEMP' ,,0))
EndIf

if Empty(cDoc) //Se for abrir a pasta do caso
	NZ7->(dbsetorder(1))
	If NZ7->( DBSeek(XFILIAL('NZ7') + cClienteLoja + cCaso) )
		cDocto	:= SubStr(NZ7->NZ7_LINK,1,at(";",NZ7->NZ7_LINK)-1) 
		cVersao	:= SubStr(NZ7->NZ7_LINK,at(";",NZ7->NZ7_LINK)+1,4)
	
		If Empty(cDocto)
			ApMsgInfo(STR0046)//"A pasta do assunto jurídico não esta configurada"
		Else
			cUrl := StrTran((cUrl+"/portal/p/"+nEmpresa+"/ecmnavigation?app_ecm_navigation_doc="+cDocto+"&app_ecm_navigation_docVersion="+cVersao),'//','/',2)
			ShellExecute("open", cUrl ,"","",SW_SHOW)
		EndIf
	Else
		ApMsgInfo(STR0047)//"A pasta do caso não foi criada no Fluig"
	EndIf
Else
	//se for abrir um doc específico
		cDocto	:= SubStr(cDoc,1,at(";",cDoc)-1) 
		cVersao	:= SubStr(cDoc,at(";",cDoc)+1,4)
	
		If Empty(cDocto)
			ApMsgInfo(STR0046)//"A pasta do assunto jurídico não esta configurada"
		Else
			cUrl := StrTran((cUrl+"/portal/p/"+nEmpresa+"/ecmnavigation?app_ecm_navigation_doc="+cDocto+"&app_ecm_navigation_docVersion="+cVersao),'//','/',2) 
			ShellExecute("open", cUrl ,"","",SW_SHOW)
		EndIf
Endif

RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
// Pesquisar Documento no Fluig
//-------------------------------------------------------------------
Static Function JFPesqDoc(cClienteLoja, cCaso)

Local aArea     := GetArea()
Local cUsuario	:= AllTrim(SuperGetMV('MV_ECMUSER',,""))
Local cSenha	:= AllTrim(SuperGetMV('MV_ECMPSW' ,,""))
Local nEmpresa  := AllTrim(SuperGetMV('MV_ECMEMP' ,,0))
Local cColId	:= JColId(cUsuario,cSenha,nEmpresa,UsrRetMail ( __CUSERID ))
Local cPstFil	:= ""
Local ni		:= 0
Local nj		:= 0
Local cErro		:= ""
Local cAviso	:= ""
Local cPathCab 	:= ":_SOAP_ENVELOPE:_SOAP_BODY:_NS1_GETCHILDRENRESPONSE:_DOCUMENT:_ITEM"
Local nDoc
Local nVersao
Local nTipo 	:= "0"
Local cFile		:= ""
Local aDocs		:= {}
Local aPastas	:= {}
Local oDlgTree, oTree
Local cDocto		:= ""
Local cVersao		:= ""
Local oBtnSair
Local oBtnCanc
Local oTela
Local oPnlTree
Local oPnlRoda
Local aNodes	:= {}

NZ7->(dbsetorder(1))
NZ7->( DBSeek(XFILIAL('NZ7') + cClienteLoja + cCaso) )
cDocto	:= SubStr(NZ7->NZ7_LINK,1,at(";",NZ7->NZ7_LINK)-1) 
cVersao	:= SubStr(NZ7->NZ7_LINK,at(";",NZ7->NZ7_LINK)+1,4)

cPstFil	:= JGetChild(cDocto,cUsuario,cSenha,nEmpresa,cColid)
 
oXmlgetChildren := XmlParser( cPstFil, "_", @cErro, @cAviso ) 
				
If oXmlgetChildren <> Nil .AND. "item" $ cPstFil

	If ValType(&("oXmlgetChildren" + cPathCab)) == "A"
		For ni:=1 to Len(&("oXmlgetChildren" + cPathCab))
	
			If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]"),"_DOCUMENTID") <> Nil
				nDoc 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]:_DOCUMENTID:TEXT")
				If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]"),"_DOCUMENTTYPE") <> Nil
					nTipo 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]:_DOCUMENTTYPE:TEXT")
				EndIf
				If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]"),"_VERSION") <> Nil
					nVersao 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]:_VERSION:TEXT")
				EndIf
				
				If nTipo == "1"
					If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]"),"_DOCUMENTDESCRIPTION") <> Nil
						cFile 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]:_DOCUMENTDESCRIPTION:TEXT")
					EndIf
	
					aAdd(aPastas,{cFile,nDoc,nVersao,'01'})
				
				ElseIf nTipo == "2"
					If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]"),"_DOCUMENTDESCRIPTION") <> Nil
						cFile 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(ni,3) + "]:_DOCUMENTDESCRIPTION:TEXT")
					EndIf
	
					aAdd(aDocs,{cFile,nDoc,nVersao,'01',0})
	
				EndIf
			EndIf
		Next
	Else
		If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTID") <> Nil
			nDoc 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTID:TEXT")
			If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTTYPE") <> Nil
				nTipo 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTTYPE:TEXT")
			EndIf
			If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_VERSION") <> Nil
				nVersao 	:= &("oXmlgetChildren" + cPathCab + ":_VERSION:TEXT")
			EndIf
			
			If nTipo == "1"
				If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTDESCRIPTION") <> Nil
					cFile 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTDESCRIPTION:TEXT")
				EndIf
	
				aAdd(aPastas,{cFile,nDoc,nVersao,'01'})
				
			ElseIf nTipo == "2"
				If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTDESCRIPTION") <> Nil
					cFile 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTDESCRIPTION:TEXT")
				EndIf

				aAdd(aDocs,{cFile,nDoc,nVersao,'01',0})

			EndIf
		EndIf
	EndIf			
	
	//Nivel 2
	For ni:=1 to Len(aPastas)
		cPstFil	:= JGetChild(aPastas[ni][2],cUsuario,cSenha,nEmpresa,cColid)

		oXmlgetChildren := XmlParser( cPstFil, "_", @cErro, @cAviso ) 
						
		If oXmlgetChildren <> Nil .AND. "item" $ cPstFil
			
			If ValType(&("oXmlgetChildren" + cPathCab)) == "A"
				
				For nj:=1 to Len(&("oXmlgetChildren" + cPathCab))
			
					If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]"),"_DOCUMENTID") <> Nil
						nDoc 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]:_DOCUMENTID:TEXT")
						If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]"),"_DOCUMENTTYPE") <> Nil
							nTipo 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]:_DOCUMENTTYPE:TEXT")
						EndIf
						If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]"),"_VERSION") <> Nil
							nVersao 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]:_VERSION:TEXT")
						EndIf
						
						If nTipo == "2"
							If XmlChildEx(&("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]"),"_DOCUMENTDESCRIPTION") <> Nil
								cFile 	:= &("oXmlgetChildren" + cPathCab + "[" + StrZero(nj,3) + "]:_DOCUMENTDESCRIPTION:TEXT")
							EndIf
			
							aAdd(aDocs,{cFile,nDoc,nVersao,'02',ni})
			
						EndIf
					EndIf
				Next
			Else
				If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTID") <> Nil
					nDoc 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTID:TEXT")
					If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTTYPE") <> Nil
						nTipo 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTTYPE:TEXT")
					EndIf
					If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_VERSION") <> Nil
						nVersao 	:= &("oXmlgetChildren" + cPathCab + ":_VERSION:TEXT")
					EndIf
					
					If nTipo == "2"
						If XmlChildEx(&("oXmlgetChildren" + cPathCab ),"_DOCUMENTDESCRIPTION") <> Nil
							cFile 	:= &("oXmlgetChildren" + cPathCab + ":_DOCUMENTDESCRIPTION:TEXT")
						EndIf
		
						aAdd(aDocs,{cFile,nDoc,nVersao,'02',ni})
		
					EndIf
				EndIf
			EndIf			
		EndIf
	Next
	
Else
	//³Retorna falha no parser do XML³
	cErro := STR0042 //"Objeto XML nao criado, verificar a estrutura do XML"
EndIf

RestArea(aArea)

Return aDocs

//-------------------------------------------------------------------
/*/{Protheus.doc} JA026Recno
Retorna o RECNO do registro atual.

Usado quando a opção Anexos é chamada pela tela de pesquisa

@param	cEntidade 	- Nome da entidade
@param	cCampoAssuntoJuridico 	- Assunto Jurídico
@param	cCampoCodigo 	- Código do registro

@return nRecno 		- RECNO
@author Jorge Luis Branco Martins Junior
@since  20/01/17
/*/
//-------------------------------------------------------------------
Static Function JA026Recno(cEntidade, cCampoAssuntoJuridico, cCampoCodigo)
Local aArea   := GetArea()
Local nRecno  := 0

	If cEntidade $ 'NSZ|NTA|NT4'
		DbSelectArea(cEntidade)
		&((centidade)->( dbSetOrder( 1 ) ))
		If (centidade)->( dbSeek( xFilial(cEntidade) + cCampoCodigo ) )
			nRecno := &((centidade) +"->(RECNO())")
		EndIf
	Else
		DbSelectArea(cEntidade)
		&((centidade)->( dbSetOrder( 1 ) ))
		If (centidade)->( dbSeek( xFilial(cEntidade) + cCampoAssuntoJuridico + cCampoCodigo ) )
			nRecno := &((centidade) +"->(RECNO())")
		Endif
	EndIf

RestArea( aArea )

Return nRecno


/*/{Protheus.doc} JImpFluig	
Importar do Fluig. O método tem um Browser para que seja importado um arquivo
e ele será automaticamente vinculado ao processo

@Param cClienteLoja 
@Param cCaso 	
@Param cDoc

@return bReturn
@author Willian Yoshiaki Kazahaya
@since  02/05/2017
/*/
//-------------------------------------------------------------------
Static Function JImpFluig(cClienteLoja, cCaso, cDoc, cCajuri, cEntidFili, cEntidade )
Local bReturn
Local cDocto
Local cCodFluig
Local cExtens 	:= "Arquivos | *.*"
Local cCamArq 	:= "C:\" 
Local bHabMult	:= .F.
Local aCamArq 	:= {}
Local cMsgErro 	:= ""
Local nI        := 0
Local nQtd
	
	// Busca o ID da pasta do Caso no Fluig
 	NZ7->(dbsetorder(1))
	If NZ7->( DBSeek(XFILIAL('NZ7') + cClienteLoja + cCaso) )
		cDocto	:= SubStr(NZ7->NZ7_LINK,1,at(";",NZ7->NZ7_LINK)-1)
	EndIf
	
	If Empty(cDocto)
		ApMsgInfo(STR0046)//"A pasta do assunto jurídico não esta configurada"
	Else
		// Caminho do Arquivo a ser importado
		cCamArq := cGetFile(cExtens,STR0020,,'C:\',.F.,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE,GETF_MULTISELECT),.F.)
		
		//Se for informado um arquivo para ser importado 
		If !Empty(cCamArq) 
			aCamArq := StrTokArr( cCamArq, ' | ' )
			nQtd := Len(aCamArq)
			ProcRegua(nQtd) // 4
						
			If (ApMsgYesNo(STR0054 + CRLF + Replace(cCamArq,"|", CRLF) + CRLF + STR0055))
				
				for nI := 1 to Len(aCamArq)
					cCamArq := aCamArq[nI]
					IncProc( I18N(STR0049, {cValToChar(nI), cValToChar(nQtd)}) ) //"Importando arquivo #1 de #2"
					cCodFluig = JDocFluig(cCamArq,cDocto)

					If (cCodFluig != "0" .and. !Empty(cCodFluig))
						VincFlgNUM(cEntidFili, cEntidade, cCajuri, cCodFluig + ";1000", SubStr(cCamArq,Rat("\",cCamArq)+1), .F.)
					Else
						cMsgErro := cMsgErro + CRLF + SubStr(aCamArq[nI],Rat("\",aCamArq[nI])+1)
					EndIf
				Next
				
				if !Empty(cMsgErro)
					JurMsgErro(STR0056,,STR0057 + cMsgErro,)
				Else 
					ApMsgInfo(STR0010)
				EndIf
			Else
				JurMsgErro(STR0045,,,)
			Endif
		EndIf
	EndIf
	
Return bReturn
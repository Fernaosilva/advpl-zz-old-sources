#INCLUDE 'JURA026.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'TBICONN.CH'
#INCLUDE 'FWBROWSE.CH'
#INCLUDE 'FWMVCDEF.CH'
  
#define SW_HIDE             0 //  Escondido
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
@param 	cCampoAssJur			 Nome do campo que faz relação com o assunto jurídico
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
Function JURANEXDOC(cEntiMain, cModelMain, cAssJur, cCodMain, cEntiDet, cModelDet, cCodDetail, cClienteLoja, cCaso, cOrdem, cCompl, lBrowse, lOpenFluig)
Local cRecno		   	:= &((cEntiMain) +"->(RECNO())")
Local aArea		   	:= GetArea()
Local cQuery		   	:= " "
Local cQryValida	   	:= GetNextAlias()
Local cCodAssJur     := " "
Local cCodigo        := " "
Local cCodigoRelacao := " "
Local cEntiRelac     := " "
Local cCliLoja		:= ""
Local cCasoCliente   := ""
Local cTableName     := cEntiMain
Local cParam 		 	:= AllTrim( SuperGetMv('MV_JDOCUME',,'1'))  
Local nI             := 0
Local aCliLoja       := {} 
Local cTipoAsj       := ""
Local aCampoKey     	:= {}
Local nJ             := 0     
Local nOperacao
Local nOperaBC
Local oModel  

cEntiMain := PrefixoCpo(cEntiMain)

ParamType 0 Var cEntiMain      	As Character
ParamType 1 Var cModelMain     	As Character optional default " "
ParamType 2 Var cAssJur		   	As Character optional default " "
ParamType 3 Var cCodMain			As Character
ParamType 4 Var cEntiDet			As Character optional default " "
ParamType 5 Var cModelDet    	As Character optional default " "
ParamType 6 Var cCodDetail    	As Character optional default " "
ParamType 7 Var cClienteLoja	As Character optional default ""
ParamType 8 Var cCaso			As Character optional default ""
ParamType 9 Var cOrdem			As Character optional default ""
ParamType 10 Var cCompl			As Character optional default ""

Default lBrowse    := .F. //Variável que controla se a chamada esta sendo feita de um browse ou não
Default lOpenFluig := .F. //Variável para somente abrir a tela de anexos do Fluig.

IF !lBrowse

	oModel := FWModelActive()

	If !Empty(cAssJur)
		cCodAssJur  := oModel:GetValue( cModelMain, cAssJur )
	EndIf
	
	cCodigo := oModel:GetValue( cModelMain, cCodMain )
	nOperacao            := oModel:GetOperation()
	
	If cEntiDet == "" .OR. cModelDet == " "
		cCodigoRelacao	:= oModel:GetValue( cModelMain, cCodMain )
		cEntiRelac 		:= cTableName
	Else
		cCodigoRelacao	:= oModel:GetValue( cModelDet, cCodDetail )
		cEntiRelac			:= cEntiDet
		cRecno				:= oModel:GetModel(cModelDet):GetDataID() //Pega o correto recno quando é GRID - Detail
	Endif
	
	Do Case
		Case cOrdem == '1'
	   		cCodigoRelacao := cCodigoRelacao + cCodAssJur
		Case cOrdem == '2'
   			cCodigoRelacao := cCodAssJur + cCodigoRelacao
		Case cOrdem == '3'
    		cCompl         := oModel:GetValue( cModelMain, cCompl )
    		cCodigoRelacao := cCodigoRelacao + cCompl
	End Case
	
	cQuery += "SELECT " + cCodMain
	cQuery += "  FROM " + RetSqlName( cTableName ) + " " + cTableName
	cQuery += " WHERE " + cEntiMain + "_FILIAL = '" + xFilial( cTableName ) + "' "
	cQuery += "   AND " + cCodMain + " = '" + cCodigo + "' "
	cQuery += "   AND " + cTableName + ".D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cQryValida, .T., .F. )
Else
	cCodigo			:= cCodMain
	
	// Ordem 2 = Garantia
	If cOrdem == '2'
		cCodigoRelacao := cAssJur + cCodMain
	Else
		cCodigoRelacao	:= cCodMain + cCodDetail
	EndIf
	
	cEntiRelac  	:= cTableName
	cCodAssJur		:= cAssJur
	nOperacao		:= 4
		
Endif

If lBrowse .Or. (!lBrowse .And. !(cQryValida)->( EOF() )) //se foi chamado de um browse ou se for do modelo e o registro já foi salvo

	cQuery := " "
	cQuery += "SELECT NUM_COD, NUM_DESC, NUM_EXTEN, NUM_DOC, NUM_CENTID, NUM_ENTIDA "
	cQuery += "  FROM " + RetSqlName( 'NUM' ) + ' NUM  '
	cQuery += " WHERE NUM_FILIAL = '" + xFilial( 'NUM' ) + "' "
	cQuery += "   AND NUM_ENTIDA = '" + cEntiRelac + "' "
	cQuery += "   AND NUM_CENTID = '" + PadR( cCodigoRelacao, TamSX3('NUM_CENTID')[1]) + "' "
	cQuery += "   AND NUM.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery( cQuery )
	
	If cParam == '1'  
		If !IsPlugin()
			JURTELADOC(cCodAssJur, cEntiRelac, cCodigoRelacao, cQuery, 'JURANEXDOC', nOperacao, { 0, 0, 400, 600 }, cClienteLoja, cCaso, cParam)
		EndIf
	ElseIf cParam == '2'  
		
		If IsPesquisa() // Se for a opção Anexar da tela de pesquisa, é necessário posicionar na tabela
			cRecno := JA026Recno(cEntiMain, cCodAssJur, cCodMain, cCodigoRelacao)
		EndIf
		
		//Apresenta nova tela de base de conhecimento
		DbSelectArea("NUM")
		If ColumnPos("NUM_MARK") > 0
			J026aBaCon(cEntiRelac, nOperacao, cRecno, cCodAssJur, cCodigoRelacao)
		Else
			If nOperacao == 5
				nOperaBC := 1
			Else
				nOperaBC := nOperacao	
			EndIf
			MsDocument(cEntiRelac, cRecno, nOperaBC)
		EndIf
	ElseIf cParam == '3'  
	
		If Empty(cClienteLoja) .And. Empty(cCaso)
			aCliLoja     := JurGetDados("NSZ",1,xFilial("NSZ")+cCodAssJur, {"NSZ_CCLIEN","NSZ_LCLIEN","NSZ_NUMCAS", "NSZ_TIPOAS"})
			cCliLoja     := aCliLoja[1] + aCliLoja[2]
			cCasoCliente := aCliLoja[3]
			cTipoAsj     := aCliLoja[4]
		Else
			cCliLoja     := cClienteLoja
			cCasoCliente := cCaso
		EndIf

		If !Empty(cCliLoja) .And. ColumnPos(cEntiMain+"_NUMCAS") > 0
			cCasoCliente := &(cEntiMain+"->("+cEntiMain+"_NUMCAS)")
		EndIf
		
		If lOpenFluig
			ApMsgInfo(STR0072) //Será aberto o fluig
			JF26Abrir( cClienteLoja, cCaso)
		Else
			JF026Tela(cTipoAsj, cEntiRelac, cCodAssJur, nOperacao, cCliLoja, cCasoCliente, cCodigoRelacao)
		EndIf
	Else
		JurMsgErro( STR0035 ) //"Verificar o conteudo do parametro MV_JDOCUME" 
	EndIf
	
	cRecno := ""
Else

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
Local oGed := Nil
Local lProcessa := .T.
Local nEspButton := 110

Local lRemoteHTML := (GetRemoteType() == 5)
Local cUrl 			:= AllTrim(SuperGetMV('MV_ECMURL' ,,""))

ParamType 0 Var cAssuntoJuridico As Character
ParamType 1 Var cEntidadeRelacao As Character
ParamType 2 Var cCodigoRelacao   As Character
ParamType 3 Var cQuery           As Character
ParamType 4 Var cRotina          As Character
ParamType 5 Var nOperacao        As Numeric
ParamType 6 Var aCoord           As Array Default aCoord := { 0, 0, 600, 800 }
ParamType 7 Var cClienteLoja	 As Character optional default "" 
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
	
		If JA162AcRst('03')
			@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + nEspButton Button oBtnAbrir    Prompt STR0014 Size 25 , 12 Of oPnlRoda Pixel ;
				Action ( JGAbrir( @oGed, AllTrim((cTrab)->(FieldGet(4))) ) ) // "Abrir"
			nEspButton += 37
		EndIf
				
		If JA162AcRst('03',3)
			If  lRemoteHTML
				@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + nEspButton Button oBtnImportar Prompt STR0015 Size 25 , 12 Of oPnlRoda Pixel ;
					Action ( Processa( {|| JGAnexar( @oGed, @cFile, xFilial(cEntidadeRelacao), cEntidadeRelacao, cCodigoRelacao, cAssuntoJuridico, cClienteLoja, cCaso, lProcessa) } , STR0050 /*"Aguarde"*/, STR0051 /*"Anexando..."*/, .F. ), oBrowse:DeActivate(.T.), oBrowse:Activate() )  // "Importar"
			Else
				@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + nEspButton Button oBtnImportar Prompt STR0015 Size 25 , 12 Of oPnlRoda Pixel ;
					Action ( Processa( {|| JGImportar( @oGed, @cFile, xFilial(cEntidadeRelacao), cEntidadeRelacao, cCodigoRelacao, cClienteLoja, cCaso, lProcessa ) } , STR0050 /*"Aguarde"*/, STR0051 /*"Anexando..."*/, .F. ), oBrowse:DeActivate(.T.), oBrowse:Activate() )  // "Importar"
			EndIf
			nEspButton += 37
			
			If !lRemoteHTML
				@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + nEspButton Button oBtnAnexar   Prompt STR0016 Size 25 , 12 Of oPnlRoda Pixel ;
					Action ( JGAnexar( @oGed, @cFile, xFilial(cEntidadeRelacao), cEntidadeRelacao, cCodigoRelacao, cAssuntoJuridico, cClienteLoja, cCaso), oBrowse:DeActivate(.T.), oBrowse:Activate() ) // "Anexar"
				
				nEspButton += 37
			EndIf
		EndIf
		
		If JA162AcRst('03',5) .AND. !lRemoteHTML
			@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + nEspButton Button oBtnExcluir  Prompt STR0017 Size 40 , 12 Of oPnlRoda Pixel ;
				Action ( JGExcluir( AllTrim((cTrab)->(FieldGet(1))) ), oBrowse:DeActivate(.T.), oBrowse:Activate() ) // "Excluir"
			nEspButton += 52
		EndIf
		
		@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + nEspButton Button oBtnSair     Prompt STR0018 Size 25 , 12 Of oPnlRoda Pixel ;
			Action ( JGSair( @oGed, lRemoteHTML ), oDlg:End() ) // "Sair"
			
		@ oPnlRoda:nTop + 03, oPnlRoda:nLeft + 005        Say    oTxtStatus   Prompt ""      Size 100, 15 Pixel ;
			Of oPnlRoda
	
		oTxtStatus:CCaption := STR0019+CRLF+GetMV('MV_JGEDSER',,'WORKSITE') // "Conectado com o servidor GED: "
	

		//-------------------------------------------------------------------
		// Ativação do janela
		//-------------------------------------------------------------------
		Activate MsDialog oDlg Centered
	
	else
	
		JurMsgErro(STR0002+GetMV('MV_JGEDSER',,'WORKSITE')) // "Falha Conexão com o servidor GED - "
	//	oDlg:End()
	
	endif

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
Static Function JGAnexar(oGed, cFile, cEntidFili, cEntidade, cCodigo, cAssuntoJuridico, cClienteLoja, cCaso, lProcessa, lReturn)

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
Local cCampo         := ""
Local cValor         := ""
Local lHtml			 := (GetRemoteType() == 5)

Default cClienteLoja := ""
Default cCaso        := ""
Default lProcessa    := .F.
Default lReturn      := .T.

If  lHtml .Or. oGed == Nil  //SmartClientHTML

    If  Empty(cClienteLoja) .Or. Empty(cCaso)
        aJurCliCas := JURCLICAS0(cAssuntoJuridico, .F.)
        
        cClienteLoja := If(Empty(cClienteLoja), aJurCliCas[1][1], cClienteLoja)
        cCaso        := If(Empty(cCaso)       , aJurCliCas[1][2], cCaso       )
    EndIf
    
    If Empty(cFile)
    	cFile := cGetFile(STR0044,STR0034,0,"c:\",.F.,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE),.F.) //"Todos os arquivos|*.*"  "Escolha um arquivo para importar para o WorkSite"
    Endif
    
    If  !( Empty(cFile) )
    
        nPos := RAt("\", cFile)
        
        cNomeArq := SubStr(cFile, nPos+1)
    
        __CopyFile(cFile, cDirProtheus + cNomeArq )  //a funcao CpyT2S() nao funcionou no SmartClientHTML.
    
        cDBWorkSite := GetMV('MV_JGEDDAN',,'xxx')
        
        DbSelectArea('NZH')
        DbSetOrder(1)
        DbGoTop()
        
        Do  While !( Eof() )
        	cCampo := Alltrim(NZH->NZH_CAMPO)
			cValor := Alltrim(NZH->NZH_VALOR)
			cFichaWorkSite += If(!Empty(cFichaWorkSite), '||', '') + Alltrim(NZH->NZH_CAMPO) + '!!' + NZH->NZH_TIPO + '!!' + Alltrim(NZH->NZH_VALOR)
            DbSkip() 
        EndDo
        
		aFile := StrTokArr( cFile, "|" )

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
           
			//----------------- ---------------------------------
			// Executa o SGGED32 no diretório do appserver.
			//--------------------------------------------------
			WaitRunSrv( cCmd, .T., cPastaTemp )  
               
			//apaga o arquivo que foi importado.
			If  File( cDirProtheus + cNomeArq )
				delete file &(cDirProtheus+cNomeArq)
			EndIf

			//valida se o arquivo de retorno do SGGED32 foi criado.
			If  File( cDirProtheus + cArqRet )
				//Dados de retorno para a gravacao da NUM.
				cFile := MemoRead(  cDirProtheus + cArqRet )
            
				If nI == nTotalFiles .And. lHtml //valida se esta no último anexo para exibir mensagem de ok, caso esteja no html.
					lMsgFinal := .T.
				EndIf
            
				//faz a gravação na NUM
				JGGravar(cFile, cEntidFili, cEntidade, cCodigo, lMsgFinal, cNomeArq)
				
				delete file &(cDirProtheus+cArqRet)
				
				lReturn := .T.
			Else
				JurMsgErro( STR0008 )	// "Falha ao importar documento!"
				lReturn := .F.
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

        JGGravar(@cFile, cEntidFili, cEntidade, cCodigo)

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
static Function JGGravar(cFile, cEntidFili, cEntidade, cCodigo, lMsgFinal, cNomeArq)
Local cDoc       	:= ''
Local cNumero    	:= ''
Local cExtensao  	:= ''
Local cMsg       	:= STR0048 // 'Os seguintes documentos já foram vinculados: '

Default lMsgFinal := .T.
Default cNomeArq  := ''

	If cFile <> '' .and. cFile <> 'C'
		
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
		
	EndIf
	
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
Local cPath          := IIf (!Empty(oGed:cPath),oGed:cPath,"C:\") 

cFile := cGetFile(STR0044,STR0034,0,cPath,.F.,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE,GETF_MULTISELECT),.F.) //"Todos os arquivos|*.*" "Escolha um arquivo para importar para o WorkSite"

If !Empty(cFile)
	cFile := AllTrim(Upper(cFile))
	        
  DbSelectArea('NZH')
  DbSetOrder(1)
  DbGoTop()
  
  //obtém as informações da configuração do worksite para preencher a ficha
  Do  While !( Eof() )
  	if (AllTrim(NZH->NZH_CAMPO) != "NRCOMMENT") .And. !Empty(NZH->NZH_VALOR)
		cFichaWorkSite += If(!Empty(cFichaWorkSite), '||', '') + Alltrim(NZH->NZH_CAMPO) + '!!' + NZH->NZH_TIPO + '!!' + Alltrim(NZH->NZH_VALOR)
    endif
    DbSkip()
  EndDo

	aFile := StrTokArr( cFile, "|" )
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
		
		oGed:cPath := SUBSTR( cFile, 1, RAt("\", cFile) -1 )

		If !( lRet := oGed:UpFile( @cFile, @cGetID, @cGetStr  ) )
			lErro := .T.
			cErroFile += cFile + "; "
		Else
			If nI == nTotalFiles
				lMsgFinal := .T.
			EndIf
			JGGravar(@cFile, cEntidFili, cEntidade, cCodigo, lMsgFinal, cNomeArq) // Grava na NUM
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
Function JGExcluir( cCodigo, lConf )
Local aArea    := GetArea()
Local aAreaNUM := NUM->( GetArea() )
Local lRet     := .F.

Default lConf := .T.

If !Empty(cCodigo)
	
	If lConf
		lRet := ApMsgYesNo(STR0020)
	Else
		lRet := .T.
	EndIf
	
	If lRet

		NUM->( dbSetOrder( 1 ) )

		If NUM->( dbSeek( xFilial('NUM') + cCodigo ) )
			Reclock( 'NUM', .F. )
			dbDelete()
			MsUnlock()

			If Deleted() .AND. lConf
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
Static Function JFAnexar(cClienteLoja, cCaso, cEntidFili, cEntidade, cCodigo, aCoord, cCodigoRelacao, cAssJur)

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

Default cAssJur := ""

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
	@ oPnlRoda:nTop + 05, oPnlRoda:nLeft + 273 Button oBtnSair     Prompt STR0041		Size 25 , 12 Of oPnlRoda Pixel Action ( VincFluig(cClienteLoja, cCaso, cEntidFili, cEntidade, cCodigo, oTree, cCodigoRelacao), oDlgTree:End() ) //"Ok"
	
	oTree := DbTree():New( 0, 0, 0, 0, oPnlTree,,, .T. )
	oTree:Align 	 := CONTROL_ALIGN_ALLCLIENT
	oTree:BCHANGE 	 := {|| }
	oTree:BLDBLCLICK := {|| VincFluig(cClienteLoja, cCaso, cEntidFili, cEntidade, cCodigo, oTree, cCodigoRelacao, cAssJur),oDlgTree:End()}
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
Static Function VincFluig(cClienteLoja, cCaso, cEntidFili, cEntidade, cCodigo, oTree, cAssJur)

	Local nDoc		:= SubStr(oTree:GetPrompt(.T.),1,at(";",oTree:GetPrompt(.T.))-1)
	Local nVersao	:= SubStr(oTree:GetPrompt(.T.),at(";",oTree:GetPrompt(.T.))+1,4)
	Local cFile		:= SubStr(oTree:GetPrompt(.T.),at("-",oTree:GetPrompt(.T.))+2)

	If at(";",oTree:GetPrompt(.T.)) <> 0
		VincFlgNUM(cEntidFili, cEntidade, cCodigo, nDoc+";"+nVersao, cFile,, cAssJur)
	Else
		ApMsgInfo(STR0043) //"Não é possivel vincular uma Pasta"
	EndIf

Return

//-------------------------------------------------------------------will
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
Static Function VincFlgNUM(cEntidFili, cEntidade, cCodigo, cDoc, cFile, bMsgSucess, cAssJur)
	Local cCentId       := xFilial(cEntidade) + cCodigo
	Local aArea         := GetArea()
	Local aAreaNUM      := NUM->( GetArea() )
	
	Default bMsgSucess := .T.
	
	cCentId := StrTran(cCentId, "+","")
	
	NUM->( dbSetOrder( 4 ) )	//NUM_FILIAL+NUM_DOC+NUM_ENTIDA+NUM_CENTID
	If !NUM->( dbSeek( xFilial( 'NUM' ) + PadR( cDoc, TamSX3('NUM_DOC')[1]) + cEntidade + cCentId) )

		RecLock( 'NUM', .T. )  // Trava registro

		NUM->NUM_FILIAL := xFilial( 'NUM' )
		NUM->NUM_COD    := GetSXENum("NUM","NUM_COD")
		NUM->NUM_FILENT := cEntidFili
		NUM->NUM_ENTIDA := cEntidade
		NUM->NUM_CENTID := cCentId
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
			ApMsgInfo(STR0025) // "Documento já vinculado!"
		EndIf
	EndIf
	
	RestArea(aAreaNUM)
	RestArea(aArea)
Return


//-------------------------------------------------------------------
// Importar Documento no Fluig 
//-------------------------------------------------------------------
Static Function JFImport(cClienteLoja, cCaso)

Local aArea     	:= GetArea()
Local cUsuario	    := AllTrim(SuperGetMV('MV_ECMUSER',,""))
Local cSenha		:= AllTrim(SuperGetMV('MV_ECMPSW' ,,""))
Local nEmpresa	    := AllTrim(SuperGetMV('MV_ECMEMP2',,""))
Local cUrl			:= StrTran(AllTrim(SuperGetMV('MV_ECMURL' ,,"")), '/webdesk/', '')
Local cDocto		:= ""
Local cVersao		:= ""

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
Local nEmpresa  	:= AllTrim(SuperGetMV('MV_ECMEMP2',,""))
Local cUrl 		    := StrTran(StrTran(AllTrim(SuperGetMV('MV_ECMURL' ,,"")), '/webdesk', ''), '//','/',2)
Local cDocto		:= ""
Local cVersao		:= ""

Default cDoc := ""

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


//-------------------------------------------------------------------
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
Static Function JImpFluig(cClienteLoja, cCaso, cDoc, cCajuri, cEntidFili, cEntidade, cCodigoRelacao, oTree )
Local cExtens 	:= "Arquivos | *.*"
Local cCamArq 	:= "C:\" 
Local bHabMult	:= .F.
Local aCamArq 	:= {}
Local cMsgErro 	:= ""
Local nI        	:= 0
Local cOrig     	:=  MsDocPath() 	
Local lRet			:= .F.
Local bReturn
Local cDocto
Local cCodFluig
Local nQtd
Local cCargo

Default cDoc  := ""
Default oTree := Nil
 	
 	If !Empty(oTree) .AND. ValType(oTree) == "O"
 		cCargo := AllTrim(oTree:GetCargo())
 	EndIf
 	
 	// Verificação da pasta em que o usuário está posicionado
 	If (cEntidade == cCargo) .OR. (cEntidade == "NSZ" .AND. cCargo == "RAIZ")
 	  lRet := .T.	
 	EndIf
 	
 	If lRet
		// Busca o ID da pasta do Caso no Fluig
	 	NZ7->(dbsetorder(1))
		If NZ7->( DBSeek(XFILIAL('NZ7') + cClienteLoja + cCaso) )
			cDocto	:= SubStr(NZ7->NZ7_LINK,1,at(";",NZ7->NZ7_LINK)-1)
		EndIf
		
		If Empty(cDocto)
			ApMsgInfo(STR0046)//"A pasta do assunto jurídico não esta configurada"
		Else
			// Caminho do Arquivo a ser importado
			If JURAUTO()
				cCamArq:= cOrig + cDoc 
				cCodFluig := JDocFluig(cCamArq,cDocto)
				VincFlgNUM(cEntidFili, cEntidade, cCodigoRelacao, cCodFluig + ";1000", SubStr(cCamArq,Rat("\",cCamArq)+1), .F., cCajuri)
				bReturn := .T.
			Else		
				cCamArq := cGetFile(cExtens,STR0020,,'C:\',.F.,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE,GETF_MULTISELECT),.F.)
				
				//Se for informado um arquivo para ser importado 
				If !Empty(cCamArq) 
					aCamArq := StrTokArr( cCamArq, "|" )
					nQtd := Len(aCamArq)
					ProcRegua(nQtd) // 4
								
					If (ApMsgYesNo(STR0054 + CRLF + Replace(cCamArq,"|", CRLF) + CRLF + STR0055))
						
						for nI := 1 to Len(aCamArq)
							cCamArq := AllTrim(aCamArq[nI])
							IncProc( I18N(STR0049, {cValToChar(nI), cValToChar(nQtd)}) ) //"Importando arquivo #1 de #2"
							cCodFluig = JDocFluig(cCamArq,cDocto)
		
							If (cCodFluig != "0" .and. !Empty(cCodFluig))
								VincFlgNUM(cEntidFili, cEntidade, cCodigoRelacao, cCodFluig + ";1000", SubStr(cCamArq,Rat("\",cCamArq)+1), .F., cCajuri)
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
		EndIf
	Else
		JurMsgErro( I18n(STR0073, {JurX2Nome( SubStr(cEntidade, 1, 3) )}) )	//"Para importar arquivos para esta entidade utilize a rotina de #1"
	EndIf
Return bReturn


//-------------------------------------------------------------------
/*/{Protheus.doc} J026AnxArq	
Anexar arquivos no controlador de documentos vigente
@Param cNomArq - Arquivo Importado 
@Param cFollowUp - FollowUp da chamada REST

@return {lRetorno,cMsg} - Lógico e Mensagem
@author Marcelo Araujo Dente
@since  07/07/2017
/*/
//-------------------------------------------------------------------
Function J026AnxArq(cNomArq, cFollowup, cFilAnx)
Local cParam 	  := AllTrim( SuperGetMv('MV_JDOCUME',,'1'))
Local cMsg 		  := ''
Local lRetorno    := .T.
Local cAssuntoJur := ''//JurGetDados("NTA",1,XFilial("NTA")+cFollowup, "NTA_CAJURI")
Local aAssuntoJur := {}//JurGetDados("NSZ",1,XFilial("NSZ")+cAssuntoJur, {"NSZ_CCLIEN","NSZ_LCLIEN","NSZ_NUMCAS"})
Local cCliente    := ''//aAssuntoJur[1]
Local cLoja       := ''//aAssuntoJur[2]
Local cCaso       := ''//aAssuntoJur[3]
Local cCodObj     := ''
Local cDestino    := ''
Local cFilBkp     := cFilAnt

Default cFilAnx   := XFilial("NTA")

	cFilAnt     := cFilAnx
	cAssuntoJur := JurGetDados("NTA",1,XFilial("NTA")+cFollowup, "NTA_CAJURI")
	aAssuntoJur := JurGetDados("NSZ",1,XFilial("NSZ")+cAssuntoJur, {"NSZ_CCLIEN","NSZ_LCLIEN","NSZ_NUMCAS"})
	cCliente    := aAssuntoJur[1]
	cLoja       := aAssuntoJur[2]
	cCaso       := aAssuntoJur[3]
 
	Do Case      
		// WORKSITE
		Case cParam == '1' 
			JGAnexar(Nil,cNomArq, xFilial('NTA'), 'NTA', cFollowup, cAssuntoJur,,, .F., @lRetorno)	
			cMsg:= "WorkSite " + FWTimeStamp(3)
		    
		// Base de conhecimento  SIGAJURI
		Case cParam == '2'
			cDestino := MsDocPath()
			
			lRetorno := GrvBaseCon(3, /*cCodNum*/, @cCodObj, 'NTA', XFilial("NTA")+cFollowup, cNomArq, cNomArq)
			
			lRetorno := __CopyFile(cNomArq, cDestino + "\" + cCodObj)
			
			If lRetorno
				cMsg:= "SIGAJURI " + FWTimeStamp(3)
			Else
			    cMsg:= "SIGAJURI " + FWTimeStamp(3) + " FWERROR: " + FError()
			EndIf
		// FLUIG			
		Case cParam == '3' 
			lRetorno:= JImpFluig(cCliente + cLoja, cCaso,cNomArq ,cFollowup, XFilial('NTA'),'NTA')
			FERASE(cNomArq) 
			cMsg:= "FLUIG " + FWTimeStamp(3)
	End Case
	
	cFilAnt := cFilBkp 
	
Return {lRetorno,cMsg}

//-------------------------------------------------------------------
/*/{Protheus.doc} JF026Tela	
Tela de anexos do Fluig B
@param cTipoAsj - Tipo do assunto jurídico 
@param cEntida - Entidade de origem da chamada
@param cAssJur - Código do assunto juridico 
@param cQuery - Query da pesquisa 
@param nOp - Operação realizada 
@param cClienteLoja - Cliente do caso
@param cCaso - Código do caso 
@param cCodOri - Código de referencia da Entidade

@return 
@author Willian Yoshiaki Kazahaya
@since  09/10/2017
/*/
//-------------------------------------------------------------------
Function JF026Tela(cTipoAsj, cEntida, cAssJur, nOp, cClienteLoja, cCaso, cCodOri)
	//Formatação do campo de busca (oGetSearch)
	#DEFINE CSSEdit "QLineEdit {" +;
	  "border-width: 2px;" +;
	  "border: 1px solid #C0C0C0;" +;
	  "border-radius: 3px;" +;
	  "border-color: #C0C0C0;" +;
	  "font: bold 12px Arial;" +;    
	  "}"
	
	//Formatação dos botão Pesquisar
	#DEFINE CSSButton "QPushButton {" +; 
	      "cursor: pointer; color: rgb(79, 84, 94);" +; 
	      "border: 1px solid rgb(216, 216, 216);" +;
	      "border-radius: 3px;" +;
	      "background-color: rgb(245, 245, 245);"+;
	      "}" +;
	      "QPushButton:hover:!pressed {background-color: qlineargradient(x1: 0, y1: 0, x2: 0, y2: 1, stop: 0 rgb(255, 255, 255), stop: 1 rgb(230, 230, 230));}"+;
	      "QPushButton:hover:pressed {background-color: qlineargradient(x1: 0, y1: 0, x2: 0, y2: 1, stop: 0 rgb(230, 230, 230), stop: 1 rgb(255, 255, 255));}"

	Local aArea       := GetArea()
	Local aAreaEnt    := {}
	Local oModal      := Nil
	Local oPanel      := Nil
	Local oLayer      := Nil
	Local oTree       := Nil
	Local oFont       := TFont():New( "Arial"/*cName*/, /*uPar2*/, 15/*nHeight*/, /*uPar4*/, .T./*lBold*/, /*uPar6*/, /*uPar7*/, /*uPar8*/, /*uPar9*/, .F./*lUnderline*/, .F./*lItalic*/)
	Local oEntidades  := Nil
	Local oPesquisa   := Nil
	Local oDocumentos := Nil
	Local oBtnSearch  := Nil
	Local oGetSearch  := Nil
	Local oSelect     := Nil
	Local aCampos     := {}
	Local aColunas    := {}
	Local lInverte    := .F.
	Local cMarca      := GetMark()
	Local cPesquisa   := Space( TamSx3("NUM_DOC")[1] )
	Local nI          := 0
	Local cUrlEcm     := AllTrim(SuperGetMV('MV_ECMURL' ,,""))
	Local oUrl        := Nil
	Local cMarca      := GetMark()
	Local aCoord      := { 0, 0, 600, 800 }
	Local oModel      := ''
	Local nOperacao   := ''
	Local lAtivo      := .F.
	
	Default cEntida	:= "NSZ"
	Default nOp		:= 2		//Visualizar		
	
	If IsPesquisa()
    	nOperacao   := IIf(SuperGetMv('MV_JALTPRO',,'2') == '1', 4, 1) 
	Else
		oModel      := FWModelActive()
		nOperacao   := oModel:GetOperation()
	EndIf
	 
	
	oModal := FWDialogModal():New()
	oModal:SetFreeArea(500, 230)
	oModal:SetEscClose(.T.)				//Permite fechar a tela com o ESC
	oModal:SetBackground(.T.)			//Escurece o fundo da janela 
	oModal:SetTitle(STR0059)			//"Base de Conhecimento"
	oModal:EnableFormBar(.T.)
	oModal:CreateDialog()
	oModal:CreateFormBar()				//Cria barra de botoes
	
	//Inclui botoões
	If JA162AcRst('03')
		//"Ver Todos"
		oModal:AddButton( STR0074, {|| JF26Abrir( cClienteLoja, cCaso)	}, STR0074, , .T., .F., .T., )
		
		//"Abrir"
		oModal:AddButton( STR0014, {|| JF26Abrir( cClienteLoja, cCaso , cMarca, oSelect)	}, STR0014, , .T., .F., .T., )
	EndIf
	
	If JA162AcRst('03',2)
		//"ImportarFluig"
		oModal:AddButton( STR0015, {|| Processa({ || JImpFluig(cClienteLoja, cCaso, , cAssJur, xFilial(cEntida), cEntida, cCodOri, oTree )}, STR0050 /*"Aguarde"*/, STR0051 /*"Anexando..."*/, .F. ), oSelect:DeActivate(.T.), oSelect:Activate()} , STR0015, , .T., .F., .T. )
									 
		//"Anexar"
		oModal:AddButton( STR0016, {|| JFAnexar(cClienteLoja, cCaso, xFilial(cEntida), cEntida, cCodOri, aCoord, cAssJur), oSelect:DeActivate(.T.), oSelect:Activate()}, STR0036, , .T., .F., .T. )
	EndIf

	If JA162AcRst('03',5)
		//"Excluir"
		oModal:AddButton( STR0062, {|| JF26Desvin(cMarca), oSelect:DeActivate(.T.), oSelect:Activate()}, STR0017, , .T., .F., .T., ) //"Excluir"
	EndIf

	//"Fechar"
	oModal:AddCloseButton()

	//==========================
	// Criação dos painéis
	//==========================
	oPanel := oModal:GetPanelMain()

	oLayer := FwLayer():New()
	oLayer:Init(oPanel, .F.)
	
	// Coluna esquerda
	oLayer:AddCollumn("COLUNA1", 30, .F., 	)
	oLayer:AddWindow("COLUNA1", "WINDOW1", STR0039, 85, .F., .F., {|| .T.},  , {|| .T.})	//"Entidades"
	oLayer:AddWindow("COLUNA1", "WINDOW4", "URL", 15, .F., .F., {|| .T.},  , {|| .T.})	//"Entidades"
	
	oEntidades := oLayer:getWinPanel("COLUNA1", "WINDOW1", )
	oUrlWindow := oLayer:getWinPanel("COLUNA1", "WINDOW4", )
	
	oUrl := TSay():Create(oUrlWindow)
	oUrl:setText(cUrlEcm)
	oUrl:nLeft := 0
	oUrl:nTop  := 0
	oUrl:nHeight := 32
	oUrl:nWidth  := 300	
	
	//Cria Arvore
	oTree := DbTree():New(0 , 0, oEntidades:nBottom, oEntidades:nRight, oEntidades, {|| JF26AtGrid(oTree, oSelect, cMarca,, cEntida,cAssJur,cCodOri), cPesquisa:= Space(TamSx3("NUM_DOC")[1]), oTree:SetFocus()}	, /*bRClick*/, .T., /*lDisable*/, oFont, /*cHeaders*/)
	
	If cEntida == "NSZ" 
		    //AddItem( cPrompt			, cCargo			, cRes1	   	, cRes2	  	, cFile1	, cFile2	, nTipo)	
		//oTree:AddItem( PadR(STR0063, 50), PadR("RAIZ", 50)	, "FOLDER10", "FOLDER11", /*cFile1*/, /*cFile2*/, 1)	//"Raiz"
		oTree:AddItem( STR0064			, "NSZ"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 1)	//"Assunto Jurídico"
		
		//Adiciona pastas filhas da NSZ
		JF26FldNsz(oTree)
		
		oTree:AddItem( STR0065			, "NT4"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 1)	//"Andamentos"
		oTree:AddItem( STR0066			, "NTA"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 1)	//"Follow-ups"
		oTree:AddItem( STR0067			, "NT2"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 1)	//"Garantias"
		oTree:AddItem( STR0068			, "NT3"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 1)	//"Despesas"
		//oTree:AddItem( STR0069			, "NUQ"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 1)	//"Instâncias"
		oTree:AddItem( STR0070			, "NSY"				, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 1)	//"Objetos"
	
	Else
		oTree:AddItem( JurX2Nome(cEntida)	, cEntida 		, "FOLDER5"	, "FOLDER6"	, /*cFile1*/, /*cFile2*/, 1)
	EndIf
		
	//Pesquisa
	oLayer:AddCollumn("COLUNA2", 70, .F.,)
	oLayer:AddWindow("COLUNA2", "WINDOW2", STR0060, 20, .F., .F., {|| .T.},  , {|| .T.})	//"Pesquisa"
	
	oPesquisa := oLayer:getWinPanel("COLUNA2", "WINDOW2", )
	
	//Cria campo de pesquisa
	AddCSSRule("TGet", CSSEdit)
	oGetSearch := TGet():Create(oPesquisa)	
	oGetSearch:cName 	:= "oGetSearch"
	oGetSearch:bSetGet  := {|u| If( pCount() > 0, cPesquisa := u, cPesquisa)}	
	oGetSearch:nTop 	:= 5
 	oGetSearch:nLeft 	:= 5
	oGetSearch:nHeight 	:= 32
 	oGetSearch:nWidth 	:= oPesquisa:nRight - 120
	oGetSearch:SetFocus()
	
	//Cria botão de pesquisa
	AddCSSRule("TButton", CSSButton)
	oBtnSearch := TButton():Create(oPesquisa)
	oBtnSearch:cName 	 := "oBtnSearch"	
	oBtnSearch:cCaption  := "Pesquisar" //"Pesquisar"	
	oBtnSearch:blClicked := {|| JF26AtGrid(oTree, oSelect, cMarca, cPesquisa, cEntida,cAssJur,cCodOri) } 
	oBtnSearch:nTop 	 := 5
	oBtnSearch:nLeft 	 := oGetSearch:nWidth + 10
	oBtnSearch:nHeight 	 := 32				
	oBtnSearch:nWidth 	 := 90

	//Documentos
	oLayer:AddWindow("COLUNA2", "WINDOW3", "Documentos", 80, .F., .F., {|| .T.},  , {|| .T.})	//"Documentos"	
	
	oDocumentos := oLayer:getWinPanel("COLUNA2", "WINDOW3", )
	
	//Cria grid
	Aadd(aCampos, {"NUM_DESC"   , JA160X3Des("NUM_DESC")    , "C", 50    })
	Aadd(aCampos, {"NUM_DOC" 	, JA160X3Des("NUM_DOC")		, "C", 15 	/*"@!S80"*/			})	 

	For nI := 1 To Len( aCampos )
	    AAdd( aColunas, FWBrwColumn():New() )
	    
	    aColunas[nI]:SetData( &( "{|| " + aCampos[nI][1] + " }" ) )
	    aColunas[nI]:SetTitle( aCampos[nI][2] )
	    aColunas[nI]:SetType(aCampos[nI][3] )
	    aColunas[nI]:SetSize( aCampos[nI][4] )
	    aColunas[nI]:SetAutoSize(.T.)
	Next nI

	oSelect := TJurBrowse():New(oDocumentos)
	oSelect:SetDataTable()
	oSelect:SetAlias("NUM")
	oSelect:AddMarkColumns( {|| IIF(!Empty(NUM->NUM_MARK), "LBOK", "LBNO")}, {|| JF26SelM(oSelect, cMarca)}, {|| MarcaTudo(oSelect, cMarca)})
	oSelect:SetColumns( aColunas )
	oSelect:SetDoubleClick( {|| } )	//Abre documento

	//Atualiza dados do grid
	JF26AtGrid(oTree, oSelect, cMarca, /*cPesquisa*/, cEntida,cAssJur,cCodOri)
  	
	oSelect:Activate(.F.)
	
	oModal:Activate()
	
	//Limpa registros selecionados quando fechar tela
 	JF26LmpSel(cMarca)
	
	ASize(aCampos	, 0)
	ASize(aColunas	, 0)
	
	If Len(aAreaEnt) > 0
		RestArea(aAreaEnt)
	EndIf	
	RestArea(aArea)
Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JF26AtGrid	
Atualização do Grid da nova tela de Anexos para o Fluig

@param oTree - Arvore das classes
@param oSelect - Objeto do Grid
@param cMarca - Código da marca da sessão
@param cPesquisa - String de pesquisa
@param cEntiTela - Entidade origem da tela

@return {lRetorno,cMsg} - Lógico e Mensagem
@author Willian Yoshiaki Kazahaya
@since  09/10/2017
/*/
//-------------------------------------------------------------------
Function JF26AtGrid(oTree, oSelect, cMarca, cPesquisa, cEntiTela,cNszCod,cCodOri)
	Local cCargo  := AllTrim( oTree:GetCargo() )
 	Local cFiltro := "NUM->NUM_FILIAL == '" + xFilial("NUM") + "' .And. !Empty(NUM->NUM_DOC)"
 	Local aRegCod := {}
 	Local nIndex  := 0
 	Local cQueryWhere := ""
 	 	 
 	Default cPesquisa := ""
 	Default cNszCod := AllTrim(JF26RtCdEn("NSZ"))
 	Default cCodOri := ""
 	
 	If !cCargo == "RAIZ"
	 	cFiltro += " .And. NUM->NUM_ENTIDA == '" + cCargo + "'
	EndIf
	 
	If cEntiTela == cCargo .OR. (cCargo == "RAIZ" .AND. cEntiTela == "NSZ")
		//Inclui filtro do registro posicionado
		cFiltro += " .And. ALLTRIM((NUM->NUM_CENTID)) == ALLTRIM('" + xFilial(cEntiTela) + cCodOri + "')" 
 	Else
 		aRegCod := JNumCentId(cNszCod,cCargo)
 		
 		For nIndex := 1 to Len(aRegCod)
 			cQueryWhere += " ALLTRIM((NUM->NUM_CENTID)) == ALLTRIM('" + aRegCod[nIndex][1] + "')"
		 	//Inclui filtro do registro posicionado
		 	If nIndex < Len(aRegCod)
		 		cQueryWhere += " .OR. "
		 	EndIf
		Next
		
		If Len(aRegCod) > 0 
			cFiltro += " .And. (" + cQueryWhere + ")"
		Else 
			cFiltro += " .AND. 1 = 2"
		EndIf
 	EndIf
 	
 	//Inclui filtro
 	If !Empty(cPesquisa)
		//Prepara pesquisa
		cPesquisa := AllTrim( Lower( JurLmpCpo(cPesquisa) ) )
	
		//Carrega filtro que será aplicado ao grid
		cPesquisa := " .And. '" + cPesquisa + "' $ Lower( JurLmpCpo(NUM->NUM_DESC) )"
 	
 		cFiltro += cPesquisa
 	EndIf
 	
 	//Limpa registros selecionados
 	JF26LmpSel(cMarca)

 	//Executa filtro
 	oSelect:SetFilterDefault(cFiltro)
 	oSelect:UpdateBrowse()
	oSelect:Enable()
Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} RetCodEnt
Retorna o codigo da entidade a partir do registro que esta posicionado.

@param	cEntidade 	- Nome da entidade
@return cCodEnt 	- Código da entidade
@author Willian Yoshiaki Kazahaya
@since  11/10/2017
/*/
//-------------------------------------------------------------------
Static Function JF26RtCdEn(cEntidade)

	Local aArea 	:= GetArea()
	Local cField   	:= "" 
	Local cCodEnt	:= ""
	
	cField := JNumIndex(cEntidade)
	
	cCodEnt	:= &(cEntidade + "->(" + cField + ")")		//cCodEnt  := &(cUnico)

	RestArea(aArea) 
			   
Return RTrim(cCodEnt)

//-------------------------------------------------------------------
/*/{Protheus.doc} JF26LmpSel
Tira seleção dos documentos.

@param 	cMarca	 - Código que define que o registro foi selecionado.
@return	lRetorno - Retorna se o update foi executado corretamente.	
@author  Willian Yoshiaki Kazahaya
@since 11/10/2017
/*/
//-------------------------------------------------------------------
Static Function JF26LmpSel(cMarca)

	Local aArea		:= GetArea()
	Local lRetorno 	:= .T.
	Local cUpdate 	:= ""
	 
	cUpdate := " UPDATE " + RetSqlName("NUM") 
	cUpdate	+= " SET NUM_MARK = '  '"					
	cUpdate	+= " WHERE D_E_L_E_T_ = ' '"
	cUpdate	+= 	" AND NUM_FILIAL = '" + xFilial("NUM") + "'" 
	cUpdate	+= 	" AND NUM_MARK = '" + cMarca + "'"
	
	If TcSqlExec(cUpdate) < 0
		lRetorno := .F.
	  	JurMsgErro( I18n(STR0047, {TcSqlError()}) )	//"Erro ao desvicular o arquivo: #1"
	EndIf
	
	RestArea(aArea)	

Return lRetorno


//-------------------------------------------------------------------
/*/{Protheus.doc} JF26SelM
Faz o controle da marcação ou não do campo NUM_MARK.

@param	oSelect - Grid da tela
@param 	cMarca	- Código que define que o registro foi selecionado.
@author Willian Yoshiaki Kazahaya
@since 11/10/2017
/*/
//-------------------------------------------------------------------
Static Function JF26SelM(oSelect, cMarca)

	RecLock("NUM", .F.)
	
		If Empty(NUM->NUM_MARK)	
			NUM->NUM_MARK := cMarca
		Else	
			NUM->NUM_MARK := ""
		Endif
	             
	NUM->( MsUnLock() )
	
	oSelect:Refresh(.T.)
	oSelect:GoTop()
Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} JF26Abrir
Abertura da pasta do Fluig. No primeiro caso é com a abertura direta do arquivo.
No segundo caso é somente a abertura da pasta

@param cCliCaso - Cliente do caso
@param cCaso - Caso
@param cMarca - Código da marca da sessão
@param oSelect - Objeto do Grid para posicionamento

@return		
@author Willian Yoshiaki Kazahaya
@since 11/10/2017
/*/
//-------------------------------------------------------------------
Static Function JF26Abrir(cCliCaso, cCaso, cMarca, oSelect)
	Local aReg := {}
	Local nLinha 
	
	Default cMarca := ""
	Default oSelect := ""
	
	If !Empty(cMarca) .AND. !Empty(oSelect)
		aReg := JF26RegSel(cMarca, oSelect:nAt)
	EndIf
	
	If Len(aReg) == 0
		JFAbrir( cCliCaso, cCaso)
	Else
		For nLinha := 1 to Len(aReg)
			JFAbrir( cCliCaso, cCaso, aReg[nLinha][4])
		Next nLinha
	EndIf
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} RetRegsSel
Retorna os documentos jurídicos que foram selecionados.

@param 	cMarca		- Código que define que o registro foi selecionado.
@param  cRecNo      - Registro em que está posicionado o objeto 

@return	aRegistros	- Registros da NUM selecionados	
@author Willian Yoshiaki Kazahaya
@since 11/10/2017
/*/
//-------------------------------------------------------------------
Static Function JF26RegSel(cMarca, cRecNo, lRec)

	Local aArea		 := GetArea()
	Local aRegistros := {}
	Local cQuery	 := ""
	
	Default cMarca := ""
	Default cRecNo := ""
	Default lRec   := .F.
		
	cQuery := " SELECT NUM_FILIAL, NUM_COD, NUM_NUMERO, NUM_DOC, NUM_EXTEN"
	cQuery += " FROM " + RetSqlName("NUM")
	cQuery += " WHERE D_E_L_E_T_ = ' ' AND NUM_FILIAL = '" + xFilial("NUM") + "'"
	
	If !Empty(cMarca)
		cQuery += " AND NUM_MARK = '" + cMarca + "'"
	Else
		cQuery += " AND R_E_C_N_O_ = '" + cValToChar(cRecNo) + "'"
	EndIf
	
	aRegistros := JurSQL(cQuery, {"NUM_FILIAL", "NUM_COD", "NUM_NUMERO", "NUM_DOC", "NUM_EXTEN"})
	
	If (Len(aRegistros) == 0) .AND. !lRec
		aRegistros := JF26RegSel(,cRecNo, .T.)
	EndIf
	
	RestArea(aArea)
	
Return aRegistros

//-------------------------------------------------------------------
/*/{Protheus.doc} JF26Desvin
Exclusão dos registros da NUM

@param 	cMarca		- Código que define que o registro foi selecionado.
@return		
@author Willian Yoshiaki Kazahaya
@since 11/10/2017
/*/
//-------------------------------------------------------------------
Static Function JF26Desvin(cMarca)
	Local aReg := JF26RegSel(cMarca)
	Local nCont
	
	If Len(aReg) > 0
		For nCont:=1 To Len(aReg)
			JGExcluir(aReg[nCont][2], .F.)
		Next nCont
		
		ApMsgInfo(STR0013)
	Else
		JurMsgErro(STR0071)// Não há registros marcados para serem desvinculados
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PastasNsz
Carrega as pastas na arvore que são filhas da NSZ.Cópia do método da JURA026A

@param oTree - Árvore da tela
@author Willian Yoshiaki Kazahaya
@since 11/10/2017
/*/
//-------------------------------------------------------------------
Static Function JF26FldNsz(oTree)

	Local aRegistros := RetPasta(/*cPasta*/)
	Local cQuery	 := ""
	Local nCont		 := 0
	
	If oTree:TreeSeek("NSZ")
	
		For nCont:=1 To Len(aRegistros)
		
			cPasta := SubStr(aRegistros[nCont][1], 5)
			cCargo := AllTrim(aRegistros[nCont][1])
		
			oTree:AddItem( cPasta, cCargo, "FOLDER5", "FOLDER6", /*cFile1*/, /*cFile2*/, 2)
		Next nCont

		//Volta para pasta raiz
		oTree:TreeSeek("RAIZ")
		
		oTree:Refresh()
	EndIf

	ASize(aRegistros, 0)
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} RetPasta
Retonar as pastas na arvore que são filhas da NSZ. Cópia do método da JURA026a

@param cPasta - Código da pasta
@author Willian Yoshiaki Kazahaya
@since 11/10/2017
/*/
//-------------------------------------------------------------------
Static Function RetPasta(cPasta)

	Local aArea		 := GetArea()
	Local aRegistros := {}
	Local cQuery	 := ""
	
	Default cPasta	 := ""
	
	cQuery := " SELECT NUM_DESC, R_E_C_N_O_"
	cQuery += " FROM " + RetSqlName("NUM")
	cQuery += " WHERE D_E_L_E_T_ = ' '"
	cQuery += 	" AND NUM_FILIAL = '" + xFilial("NUM") + "'"
	cQuery += 	" AND RTRIM( LTRIM(NUM_CENTID) ) = ''"
	cQuery += 	" AND NUM_ENTIDA = 'NSZ'"
	If Empty(cPasta)
		cQuery += 	" AND SUBSTRING(NUM_DESC, 1, 4) = 'NSZ_'"
	Else
		cQuery += 	" AND NUM_DESC = '" + cPasta + "'"
	EndIf	
	
	aRegistros := JurSQL(cQuery, {"NUM_DESC", "R_E_C_N_O_"})

	RestArea(aArea)

Return aRegistros

//-------------------------------------------------------------------
/*/{Protheus.doc} JNumCentId
Consulta do código da entidade

@param cNszCod - Código Cajuri 
@param cEntiPasta - Entidade da Pasta (oTree posicionado)
@author Willian Yoshiaki Kazahaya
@since 18/10/2017
/*/
//-------------------------------------------------------------------
Function JNumCentId(cNszCod, cEntiPasta)
	Local aRegistros := {}
	Local aArea      := GetArea()
	Local cQuery     := ""
	Local cIndex     := JNumIndex(cEntiPasta)
 	
	cQuery := " SELECT " + cIndex + " CODIGO"
	cQuery += " FROM " + RetSqlName(cEntiPasta) + " " + cEntiPasta + " INNER JOIN " + RetSqlName("NUM") + " NUM ON (NUM.NUM_CENTID = " + cIndex + ")"
	cQuery += " WHERE " + cEntiPasta + ".D_E_L_E_T_ = '' "
	cQuery +=   " AND " + cEntiPasta + "_CAJURI = '" + cNszCod + "'"
	
	aRegistros := JurSQL(cQuery, {"CODIGO"})
	
	RestArea(aArea)
Return aRegistros

//-------------------------------------------------------------------
/*/{Protheus.doc} JNumIndex
Consulta do Index da tabela. Remove o campo da filial

@param cEntiPasta - Entidade da Pasta (oTree posicionado)
@author Willian Yoshiaki Kazahaya
@since 18/10/2017
/*/
//-------------------------------------------------------------------
Function JNumIndex(cEntiPasta)
	Local cIndex  := ""
	Local aLstIdx := {}
	Local nCont   := 0
	Local cReturn := ""
	
	cReturn := FWX2Unico(cEntiPasta)
Return cReturn

//-------------------------------------------------------------------
/*/{Protheus.doc} SelectMark
Faz o controle da marcação ou não do campo NUM_MARK.

@param	oSelect - Grid da tela
@param 	cMarca	- Código que define que o registro foi selecionado.
@author Rafael Tenorio da Costa
@since 31/08/16
/*/
//-------------------------------------------------------------------
Static Function MarcaTudo(oSelect, cMarca)

	oSelect:GoTop(.T.) 
	
	While !NUM->( Eof() )
	
		RecLock("NUM", .F.)
		
			If Empty(NUM->NUM_MARK)	
				NUM->NUM_MARK := cMarca
			Else	
				NUM->NUM_MARK := ""
			Endif
		             
		NUM->( MsUnLock() )
		
		NUM->( DbSkip() )
	EndDo
	
	oSelect:Refresh(.T.)
	
Return Nil
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "RWMAKE.CH"
#include "REPORT.CH"
#include "TOPCONN.CH"
#INCLUDE "JURA020.CH"

Static lXMLad
Static oPnl
Static aCodDup := {}
Static lMsg    := .T.
Static cMask   := STR0114 + "(*.XML)|*.XML| " + STR0115 + "(*.Txt)|*.TXT|" // "Documentos Anexos" | "Arquivos Texto"

Static __cTxtP := "1"

Static cPalavraChaves := ""
Static aPalavras      := {}
Static cProcessos     := ""

//<- Encapsulamento: cTextoPub  ->
Static Function SetcTextoPub(xVal)
Return __cTxtP := xVal

Static Function GetcTextoPub()
Return __cTxtP

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA020
Importação de documentos

@author Jorge Luis Branco Martins Junior
@since 24/02/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA020()
	Local aArea    := GetArea()
	Local oGrid
	Local cTipoImp := SuperGetMV('MV_JTPIMP',, '3') // 1=XML, 2=KURIER, 3=AMBOS

	cPalavraChaves := ""  //Zera as variaveis estaticas ao entrar pela primeira vez.
	aPalavras      := {}
	cProcessos     := ""

	NR0->(dbGoTop())

	If cTipoImp == '3'
		oGrid:=FWGridProcess():New("JURA020A",STR0010,STR0109,{|| J20PergImp(.F., cTipoImp)},"JURA020A"/*Pergunte*/)//"Importação de Publicações" | "Escolha o tipo de importação"
		oGrid:SetMeters(1)
		oGrid:Activate()
	Else
		J20PergImp(.F., cTipoImp)
	Endif

	RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} J20PergImp
Executa o Pergunte referente a opção selecionada (XML ou Kurier)

@param  lF12        Indica se a chamada é vinda da Chave F12
@param  cTipoImp    Tipo da importação: 1=XML, 2=KURIER, 3=AMBOS

@author Jorge Luis Branco Martins Junior
@since 25/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20PergImp(lF12, cTipoImp)
Local oGrid  := Nil

Private lXML := .T.

If !lF12
	If cTipoImp == '1' //XML
		lXML := .T.
	ElseIf cTipoImp == '2' //KURIER
		lXML := .F.
	Else
		lXML := Iif(ValType(MV_PAR01)=='N', (MV_PAR01 == 1), .T.) //Proteção para nao estorar errolog se o usuario nao escolher nada.
	Endif
Endif

If lXML
	oGrid:=FWGridProcess():New("JURA020XML",STR0110,STR0111,{|oGrid, lEnd|J20VlPgt(1, oGrid, @lEnd)},"JURA020XML"/*Pergunte*/)//"Importação XML" | "Importação de arquivo XML. É necessário selecionar o documento"
	oGrid:SetMeters(1)
	oGrid:Activate()
Else
	oGrid:=FWGridProcess():New("JURA020KUR",STR0112,STR0113,{|oGrid, lEnd|J20VlPgt(2, oGrid, @lEnd)},"JURA020KUR"/*Pergunte*/)//"Importação Kurier" | "Importação de dados via Kurier. Selecione um período com intervalo máximo de 30 dias para filtro."
	oGrid:SetMeters(1)
	oGrid:Activate()
Endif

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author André Spirigoni
@since 24/02/14
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function MenuDef()
	Local aRotina := {}

	aAdd( aRotina, { STR0033 , "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
	aAdd( aRotina, { STR0116 , "VIEWDEF.JURA020", 0, 2, 0, NIL } ) // "Visualizar"
	aAdd( aRotina, { STR0117 , "VIEWDEF.JURA020", 0, 3, 0, NIL } ) // "Incluir"
	aAdd( aRotina, { STR0118 , "VIEWDEF.JURA020", 0, 4, 0, NIL } ) // "Alterar"
	aAdd( aRotina, { STR0061 , "VIEWDEF.JURA020", 0, 5, 0, NIL } ) // "Excluir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de importação de documentos

@author André Spirigoni
@since 24/02/14
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
	Local oModel     := FWLoadModel( "JURA020" )
	Local oStructNR0 := FWFormStruct( 2, "NR0" )
	Local oStrTeor   := FWFormStruct( 2, "NR0" )
	Local oStrNR01   := FWFormStruct( 2, "NR0" )
	Local oStrNR02   := FWFormStruct( 2, "NR0" )
	Local oStrNR03   := FWFormStruct( 2, "NR0" )
	Local oStrNR04   := FWFormStruct( 2, "NR0" )
	Local oStrNR05   := FWFormStruct( 2, "NR0" )
	Local oStrNR06   := FWFormStruct( 2, "NR0" )
	Local oView
	Local oTeor

	//campos virtuais
	oStrNR01:AddField( ;
	"NR0__TICK"      , ;             // [01] Campo
	'01'             , ;             // [02] Ordem
	''               , ;             // [03] Titulo
	''               , ;             // [04] Descricao
	, ;                              // [05] Help
	'CHECK'          , ;             // [06] Tipo do campo   COMBO, Get ou CHECK
	''               , ;             // [07] Picture
	, ;             // [08] PictVar
	''               )               // [09] F3

	oStrNR02:AddField( ;
	"NR0__TICK"      , ;             // [01] Campo
	'01'             , ;             // [02] Ordem
	''               , ;             // [03] Titulo
	''               , ;             // [04] Descricao
	, ;                              // [05] Help
	'CHECK'          , ;             // [06] Tipo do campo   COMBO, Get ou CHECK
	''               , ;             // [07] Picture
	, ;             // [08] PictVar
	''               )               // [09] F3

	oStrNR03:AddField( ;
	"NR0__TICK"      , ;             // [01] Campo
	'01'             , ;             // [02] Ordem
	''               , ;             // [03] Titulo
	''               , ;             // [04] Descricao
	, ;                              // [05] Help
	'CHECK'          , ;             // [06] Tipo do campo   COMBO, Get ou CHECK
	''               , ;             // [07] Picture
	, ;             // [08] PictVar
	''               )               // [09] F3

	oStrNR04:AddField( ;
	"NR0__TICK"      , ;             // [01] Campo
	'01'             , ;             // [02] Ordem
	''               , ;             // [03] Titulo
	''               , ;             // [04] Descricao
	, ;                              // [05] Help
	'CHECK'          , ;             // [06] Tipo do campo   COMBO, Get ou CHECK
	''               , ;             // [07] Picture
	, ;             // [08] PictVar
	''               )               // [09] F3

	oStrNR06:AddField( ;
	"NR0__TICK"      , ;             // [01] Campo
	'01'             , ;             // [02] Ordem
	''               , ;             // [03] Titulo
	''               , ;             // [04] Descricao
	, ;                              // [05] Help
	'CHECK'          , ;             // [06] Tipo do campo   COMBO, Get ou CHECK
	''               , ;             // [07] Picture
	, ;             // [08] PictVar
	''               )               // [09] F3

	If lXml
		oStructNR0:AddField( ;
		"NR0__PCAM"        , ;         // [01] Campo
		'01'               , ;         // [02] Ordem
		STR0120            , ;         // [03] Titulo // "Caminho:"
		STR0121            , ;         // [04] Descricao // "Caminho importação"
		, ;                            // [05] Help
		'GET'              , ;         // [06] Tipo do campo   COMBO, Get ou CHECK
		'@!'               , ;         // [07] Picture
		, ;                            // [08] PictVar
		''                 )           // [09] F3

		oStructNR0:AddField( ;
		'BOTAO'            , ;         // [01] Campo
		"02"               , ;         // [02] Ordem
		STR0122            , ;         // [03] Titulo // "Arquivo XML"
		STR0122            , ;         // [04] Descricao // "Arquivo XML"
		NIL                , ;         // [05] Help
		'BT'               )           // [06] Tipo do campo   COMBO, Get ou CHECK

		oStructNR0:AddField( ;
		"NR0__TPARQ"       , ;                            // [01] Campo
		'03'               , ;                            // [02] Ordem
		STR0123            , ;                            // [03] Titulo // "Tipo Arquivo XML"
		STR0123            , ;                            // [04] Descricao // "Tipo Arquivo XML"
		, ;                                               // [05] Help
		'C'                , ;                            // [06] Tipo do campo   COMBO, Get ou CHECK
		"@!"               , ;                            // [07] Picture
		, ;                                               // [08] PictVar
		, ;                                               // [09] F3
		.T.                , ;                            // [10] Editavel
		""                 , ;                            // [11] Folder
		, ;                                               // [12] Group
		{" ","1="+STR0002,"2="+STR0003,"3="+STR0004} , ;  // [13] Lista Combo //"1=Procergs","2=DaJusti","3=Destaque"
		1                  , ;                            // [14] Tam Max Combo
		""                 , ;                            // [15] Inic. Browse
		.F.                )                              // [16] Virtual

		oStructNR0:AddField( ;
		'BOTAO2'           , ;         // [01] Campo
		"04"               , ;         // [02] Ordem
		STR0015            , ;         // [03] Titulo // "Importar Arquivo"
		STR0015            , ;         // [04] Descricao // "Importar Arquivo"
		NIL                , ;         // [05] Help
		'BT'               )           // [06] Tipo do campo   COMBO, Get ou CHECK

	Endif

	oStructNR0:AddField( ;
	"NR0__PIMP"        , ;          // [01] Campo
	'ZB'               , ;          // [02] Ordem
	STR0130            , ;          // [03] Titulo // "Qtd. Importadas"
	STR0131            , ;          // [04] Descricao // "Qtd Publicações Importadas"
	, ;                             // [05] Help
	'GET'              , ;          // [06] Tipo do campo   COMBO, Get ou CHECK
	'@!'               , ;          // [07] Picture
	, ;                             // [08] PictVar
	''                 )            // [09] F3

	oStructNR0:AddField( ;
	"NR0__PLOC"        , ;           // [01] Campo
	'ZC'               , ;           // [02] Ordem
	STR0124            , ;           // [03] Titulo // "Qtd. Localizadas"
	STR0125            , ;           // [04] Descricao // "Qtd Publicações localizadas"
	, ;                              // [05] Help
	'GET'              , ;           // [06] Tipo do campo   COMBO, Get ou CHECK
	'@!'               , ;           // [07] Picture
	, ;                              // [08] PictVar
	''                 )             // [09] F3

	If !lXml
		oStructNR0:AddField( ;
		"NR0__PPROV"       , ;         // [01] Campo
		'ZF'               , ;         // [02] Ordem
		STR0128            , ;         // [03] Titulo // "Qtd. Prováveis"
		STR0129            , ;         // [04] Descricao // "Qtd Publicações Prováveis"
		, ;                            // [05] Help
		'GET'              , ;         // [06] Tipo do campo   COMBO, Get ou CHECK
		'@!'               , ;         // [07] Picture
		, ;                            // [08] PictVar
		''                 )           // [09] F3
	EndIf

	If lXml
		oStructNR0:AddField( ;
		"NR0__PNLOC"       , ;        // [01] Campo
		'ZD'               , ;        // [02] Ordem
		STR0132            , ;        // [03] Titulo // "Qtd. Não Localizadas"
		STR0133            , ;        // [04] Descricao // "Qtd Publicações não localizadas"
		, ;                           // [05] Help
		'GET'              , ;        // [06] Tipo do campo   COMBO, Get ou CHECK
		'@!'               , ;        // [07] Picture
		, ;                           // [08] PictVar
		''                 )          // [09] F3

		oStructNR0:AddField( ;
		"NR0__PDUP"        , ;        // [01] Campo
		'ZE'               , ;        // [02] Ordem
		STR0134            , ;        // [03] Titulo // "Qtd. Duplicados"
		STR0135            , ;        // [04] Descricao // "Qtd Processos duplicadas"
		, ;                           // [05] Help
		'GET'              , ;        // [06] Tipo do campo   COMBO, Get ou CHECK
		'@!'               , ;        // [07] Picture
		, ;        // [08] PictVar
		''                 )          // [09] F3
	EndIf

	If lXml
		oStructNR0:AddField( ;
		"NR0__PDEL"        , ;           // [01] Campo
		'ZF'               , ;           // [02] Ordem
		STR0126            , ;           // [03] Titulo // "Qtd. Excluídas"
		STR0127            , ;           // [04] Descricao // "Qtd Publicações excluídas"
		, ;                              // [05] Help
		'GET'              , ;           // [06] Tipo do campo   COMBO, Get ou CHECK
		'@!'               , ;           // [07] Picture
		, ;                              // [08] PictVar
		''                 )             // [09] F3
	Else
		oStructNR0:AddField( ;
		"NR0__PDEL"        , ;           // [01] Campo
		'ZD'               , ;           // [02] Ordem
		STR0126            , ;           // [03] Titulo // "Qtd. Excluídas"
		STR0127            , ;           // [04] Descricao // "Qtd Publicações excluídas"
		, ;                              // [05] Help
		'GET'              , ;           // [06] Tipo do campo   COMBO, Get ou CHECK
		'@!'               , ;           // [07] Picture
		, ;                              // [08] PictVar
		''                 )             // [09] F3
	EndIf

	//Remove os campos do cabeçalho
	oStructNR0:RemoveField("NR0_CODSEQ")
	oStructNR0:RemoveField("NR0_CAJURI")
	oStructNR0:RemoveField("NR0_NUMPRO")
	oStructNR0:RemoveField("NR0_SITUAC")
	oStructNR0:RemoveField("NR0_OBS")
	oStructNR0:RemoveField("NR0_TEORPB")
	oStructNR0:RemoveField("NR0_PAGINA")
	oStructNR0:RemoveField("NR0_CODREL")
	oStructNR0:RemoveField("NR0_NOME")
	oStructNR0:RemoveField("NR0_JORNAL")
	oStructNR0:RemoveField("NR0_VARA")
	oStructNR0:RemoveField("NR0_CIDADE")
	oStructNR0:RemoveField("NR0_ORGAO")
	oStructNR0:RemoveField("NR0_DTALTE")
	oStructNR0:RemoveField("NR0_USRALT")
	oStructNR0:RemoveField("NR0_DTEXCL")
	oStructNR0:RemoveField("NR0_USREXC")
	oStructNR0:RemoveField("NR0_SITUAO")
	oStructNR0:RemoveField("NR0_DTPUBL")
	oStructNR0:RemoveField("NR0_CODIMP")
	oStructNR0:RemoveField("NR0_CCLIEN")
	oStructNR0:RemoveField("NR0_DCLIEN")
	oStructNR0:RemoveField("NR0_PROCO")
	oStructNR0:RemoveField("NR0_DADVOG")
	oStructNR0:RemoveField("NR0_NOMEPC")
	oStructNR0:RemoveField("NR0_DADVPC")
	oStructNR0:RemoveField("NR0_NOMEPI")
	oStructNR0:RemoveField("NR0_FONTE")
	oStructNR0:RemoveField("NR0_DTCHEG")
	oStructNR0:RemoveField("NR0_CAJURP")
	oStructNR0:RemoveField("NR0_SIGLA")
	oStructNR0:RemoveField("NR0_FILPRO")

	//Remove os campos do grid 1
	If !lXml
		oStrNR01:RemoveField("NR0_CODIMP")
		oStrNR01:RemoveField("NR0_FILPRO")
	EndIf
	oStrNR01:RemoveField("NR0_CODSEQ")
	oStrNR01:RemoveField("NR0_SITUAC")
	oStrNR01:RemoveField("NR0_OBS")
	oStrNR01:RemoveField("NR0_TEORPB")
	oStrNR01:RemoveField("NR0_PAGINA")
	oStrNR01:RemoveField("NR0_CODREL")
	oStrNR01:RemoveField("NR0_NOME")
	oStrNR01:RemoveField("NR0_JORNAL")
	oStrNR01:RemoveField("NR0_VARA")
	oStrNR01:RemoveField("NR0_CIDADE")
	oStrNR01:RemoveField("NR0_ORGAO")
	oStrNR01:RemoveField("NR0_DTALTE")
	oStrNR01:RemoveField("NR0_USRALT")
	oStrNR01:RemoveField("NR0_DTEXCL")
	oStrNR01:RemoveField("NR0_USREXC")
	oStrNR01:RemoveField("NR0_SITUAO")
	oStrNR01:RemoveField("NR0_CCLIEN")
	oStrNR01:RemoveField("NR0_DCLIEN")
	oStrNR01:RemoveField("NR0_PROCO")
	oStrNR01:RemoveField("NR0_DADVOG")
	oStrNR01:RemoveField("NR0_NOMEPC")
	oStrNR01:RemoveField("NR0_DADVPC")
	oStrNR01:RemoveField("NR0_NOMEPI")
	oStrNR01:RemoveField("NR0_FONTE")
	oStrNR01:RemoveField("NR0_DTCHEG")
	oStrNR01:RemoveField("NR0_CAJURP")
	oStrNR01:RemoveField("NR0_SIGLA")

	//Remove os campos do grid 2
	oStrNR02:RemoveField("NR0_CAJURI")
	oStrNR02:RemoveField("NR0_CODSEQ")
	oStrNR02:RemoveField("NR0_SITUAC")
	oStrNR02:RemoveField("NR0_OBS")
	oStrNR02:RemoveField("NR0_TEORPB")
	oStrNR02:RemoveField("NR0_PAGINA")
	oStrNR02:RemoveField("NR0_CODREL")
	oStrNR02:RemoveField("NR0_NOME")
	oStrNR02:RemoveField("NR0_JORNAL")
	oStrNR02:RemoveField("NR0_VARA")
	oStrNR02:RemoveField("NR0_CIDADE")
	oStrNR02:RemoveField("NR0_ORGAO")
	oStrNR02:RemoveField("NR0_DTALTE")
	oStrNR02:RemoveField("NR0_USRALT")
	oStrNR02:RemoveField("NR0_DTEXCL")
	oStrNR02:RemoveField("NR0_USREXC")
	oStrNR02:RemoveField("NR0_SITUAO")
	oStrNR02:RemoveField("NR0_CCLIEN")
	oStrNR02:RemoveField("NR0_DCLIEN")
	oStrNR02:RemoveField("NR0_PROCO")
	oStrNR02:RemoveField("NR0_DADVOG")
	oStrNR02:RemoveField("NR0_NOMEPC")
	oStrNR02:RemoveField("NR0_DADVPC")
	oStrNR02:RemoveField("NR0_NOMEPI")
	oStrNR02:RemoveField("NR0_FONTE")
	oStrNR02:RemoveField("NR0_DTCHEG")
	oStrNR02:RemoveField("NR0_CAJURP")
	oStrNR02:RemoveField("NR0_SIGLA")
	oStrNR02:RemoveField("NR0_FILPRO")

	//Remove os campos do grid 3
	oStrNR03:RemoveField("NR0_CAJURI")
	oStrNR03:RemoveField("NR0_CODSEQ")
	oStrNR03:RemoveField("NR0_SITUAC")
	oStrNR03:RemoveField("NR0_OBS")
	oStrNR03:RemoveField("NR0_TEORPB")
	oStrNR03:RemoveField("NR0_PAGINA")
	oStrNR03:RemoveField("NR0_CODREL")
	oStrNR03:RemoveField("NR0_NOME")
	oStrNR03:RemoveField("NR0_JORNAL")
	oStrNR03:RemoveField("NR0_VARA")
	oStrNR03:RemoveField("NR0_CIDADE")
	oStrNR03:RemoveField("NR0_ORGAO")
	oStrNR03:RemoveField("NR0_DTALTE")
	oStrNR03:RemoveField("NR0_USRALT")
	oStrNR03:RemoveField("NR0_DTEXCL")
	oStrNR03:RemoveField("NR0_USREXC")
	oStrNR03:RemoveField("NR0_SITUAO")
	oStrNR03:RemoveField("NR0_CCLIEN")
	oStrNR03:RemoveField("NR0_DCLIEN")
	oStrNR03:RemoveField("NR0_PROCO")
	oStrNR03:RemoveField("NR0_DADVOG")
	oStrNR03:RemoveField("NR0_NOMEPC")
	oStrNR03:RemoveField("NR0_DADVPC")
	oStrNR03:RemoveField("NR0_NOMEPI")
	oStrNR03:RemoveField("NR0_FONTE")
	oStrNR03:RemoveField("NR0_DTCHEG")
	oStrNR03:RemoveField("NR0_CAJURP")
	oStrNR03:RemoveField("NR0_SIGLA")
	oStrNR03:RemoveField("NR0_FILPRO")

	//Remove os campos do grid 4
	If !lXml
		oStrNR04:RemoveField("NR0_FILPRO")
	EndIf
	oStrNR04:RemoveField("NR0_CODIMP")
	oStrNR04:RemoveField("NR0_CAJURI")
	oStrNR04:RemoveField("NR0_CODSEQ")
	oStrNR04:RemoveField("NR0_SITUAC")
	oStrNR04:RemoveField("NR0_OBS")
	oStrNR04:RemoveField("NR0_TEORPB")
	oStrNR04:RemoveField("NR0_PAGINA")
	oStrNR04:RemoveField("NR0_CODREL")
	oStrNR04:RemoveField("NR0_NOME")
	oStrNR04:RemoveField("NR0_JORNAL")
	oStrNR04:RemoveField("NR0_VARA")
	oStrNR04:RemoveField("NR0_CIDADE")
	oStrNR04:RemoveField("NR0_ORGAO")
	oStrNR04:RemoveField("NR0_DTALTE")
	oStrNR04:RemoveField("NR0_USRALT")
	oStrNR04:RemoveField("NR0_DTEXCL")
	oStrNR04:RemoveField("NR0_USREXC")
	oStrNR04:RemoveField("NR0_SITUAO")
	oStrNR04:RemoveField("NR0_CCLIEN")
	oStrNR04:RemoveField("NR0_DCLIEN")
	oStrNR04:RemoveField("NR0_PROCO")
	oStrNR04:RemoveField("NR0_DADVOG")
	oStrNR04:RemoveField("NR0_NOMEPC")
	oStrNR04:RemoveField("NR0_DADVPC")
	oStrNR04:RemoveField("NR0_NOMEPI")
	oStrNR04:RemoveField("NR0_FONTE")
	oStrNR04:RemoveField("NR0_DTCHEG")
	oStrNR04:RemoveField("NR0_CAJURP")
	oStrNR04:RemoveField("NR0_SIGLA")

	//Remove os campos do grid 5
	If !lXml
		oStrNR05:RemoveField("NR0_FILPRO")
	EndIf
	oStrNR05:RemoveField("NR0_CODIMP")
	oStrNR05:RemoveField("NR0_CODSEQ")
	oStrNR05:RemoveField("NR0_SITUAC")
	oStrNR05:RemoveField("NR0_OBS")
	oStrNR05:RemoveField("NR0_TEORPB")
	oStrNR05:RemoveField("NR0_PAGINA")
	oStrNR05:RemoveField("NR0_CODREL")
	oStrNR05:RemoveField("NR0_NOME")
	oStrNR05:RemoveField("NR0_JORNAL")
	oStrNR05:RemoveField("NR0_VARA")
	oStrNR05:RemoveField("NR0_CIDADE")
	oStrNR05:RemoveField("NR0_ORGAO")
	oStrNR05:RemoveField("NR0_DTALTE")
	oStrNR05:RemoveField("NR0_USRALT")
	oStrNR05:RemoveField("NR0_DTEXCL")
	oStrNR05:RemoveField("NR0_USREXC")
	oStrNR05:RemoveField("NR0_SITUAO")
	oStrNR05:RemoveField("NR0_CCLIEN")
	oStrNR05:RemoveField("NR0_DCLIEN")
	oStrNR05:RemoveField("NR0_PROCO")
	oStrNR05:RemoveField("NR0_DADVOG")
	oStrNR05:RemoveField("NR0_NOMEPC")
	oStrNR05:RemoveField("NR0_DADVPC")
	oStrNR05:RemoveField("NR0_NOMEPI")
	oStrNR05:RemoveField("NR0_FONTE")
	oStrNR05:RemoveField("NR0_DTCHEG")
	oStrNR05:RemoveField("NR0_CAJURP")
	oStrNR05:RemoveField("NR0_SIGLA")

	//Remove os campos do grid 6
	If !lXml
		oStrNR06:RemoveField("NR0_FILPRO")
	EndIf
	oStrNR06:RemoveField("NR0_CODIMP")
	oStrNR06:RemoveField("NR0_CAJURI")
	oStrNR06:RemoveField("NR0_CODSEQ")
	oStrNR06:RemoveField("NR0_SITUAC")
	oStrNR06:RemoveField("NR0_OBS")
	oStrNR06:RemoveField("NR0_TEORPB")
	oStrNR06:RemoveField("NR0_PAGINA")
	oStrNR06:RemoveField("NR0_CODREL")
	oStrNR06:RemoveField("NR0_NOME")
	oStrNR06:RemoveField("NR0_JORNAL")
	oStrNR06:RemoveField("NR0_VARA")
	oStrNR06:RemoveField("NR0_CIDADE")
	oStrNR06:RemoveField("NR0_ORGAO")
	oStrNR06:RemoveField("NR0_DTALTE")
	oStrNR06:RemoveField("NR0_USRALT")
	oStrNR06:RemoveField("NR0_DTEXCL")
	oStrNR06:RemoveField("NR0_USREXC")
	oStrNR06:RemoveField("NR0_SITUAO")
	oStrNR06:RemoveField("NR0_CCLIEN")
	oStrNR06:RemoveField("NR0_DCLIEN")
	oStrNR06:RemoveField("NR0_PROCO")
	oStrNR06:RemoveField("NR0_DADVOG")
	oStrNR06:RemoveField("NR0_NOMEPC")
	oStrNR06:RemoveField("NR0_DADVPC")
	oStrNR06:RemoveField("NR0_NOMEPI")
	oStrNR06:RemoveField("NR0_FONTE")
	oStrNR06:RemoveField("NR0_DTCHEG")
	oStrNR06:RemoveField("NR0_CAJURP")
	oStrNR06:RemoveField("NR0_SIGLA")

	JurSetAgrp( 'NR0',, oStructNR0 )

	oView := FWFormView():New()
	oView:SetModel( oModel )
	oView:AddField( "JURA020_PUB", oStructNR0, "NR0MASTER"  )

	oView:AddGrid( "NR01", oStrNR01, "NR0DETAIL1")

	If lXml
		oView:AddGrid( "NR02", oStrNR02, "NR0DETAIL2")
		oView:AddGrid( "NR03", oStrNR03, "NR0DETAIL3")
	Endif

	oView:AddGrid( "NR04", oStrNR04, "NR0DETAIL4")
	oView:AddGrid( "NR05", oStrNR05, "NR0DETAIL5")

	If !lXml
		oView:AddGrid( "NR06", oStrNR06, "NR0DETAIL6")
	Endif

	oView:CreateHorizontalBox( "FORMMAIN" , 50 )
	oView:CreateHorizontalBox( "FORMABAS" , 50 )

	oView:CreateVerticalBox(  'INFERIOR', 100, 'FORMMAIN'  )

	oView:CreateHorizontalBox( 'FMAIN', 30, 'INFERIOR' )
	oView:CreateHorizontalBox( 'FTEOR', 70, 'INFERIOR' )

	oView:CreateFolder("FOLDER_01","FORMABAS")

	oView:AddSheet("FOLDER_01", "ABA_05", STR0136, { || TeorRefresh(,oView, ,"NR0DETAIL5") } ) //"Publicações importadas"
	oView:AddSheet("FOLDER_01", "ABA_01", STR0137, { || TeorRefresh(,oView, ,"NR0DETAIL1") } ) //"Publicações localizadas"

	If lXml
		oView:AddSheet("FOLDER_01", "ABA_03", STR0138, { || TeorRefresh(,oView, ,"NR0DETAIL3") } ) //"Publicações não localizadas"
		oView:AddSheet("FOLDER_01", "ABA_02", STR0139, { || TeorRefresh(,oView, ,"NR0DETAIL2") } ) //"Processos duplicados"
	Endif

	oView:AddSheet("FOLDER_01", "ABA_04", STR0140, { || TeorRefresh(,oView, ,"NR0DETAIL4") } ) //"Publicações excluídas"

	If !lXml
		oView:AddSheet("FOLDER_01", "ABA_06", STR0141, { || TeorRefresh(,oView, ,"NR0DETAIL6") } ) //"Publicações prováveis"
	Endif

	oView:CreateHorizontalBox("FORMF05",100,,,'FOLDER_01',"ABA_05")
	oView:CreateHorizontalBox("FORMF01",100,,,'FOLDER_01',"ABA_01")

	If lXml
		oView:CreateHorizontalBox("FORMF03",100,,,'FOLDER_01',"ABA_03")
		oView:CreateHorizontalBox("FORMF02",100,,,'FOLDER_01',"ABA_02")
	Endif

	oView:CreateHorizontalBox("FORMF04",100,,,'FOLDER_01',"ABA_04")
	oView:CreateHorizontalBox("FORMF06",100,,,'FOLDER_01',"ABA_06")

	oView:SetOwnerView( "JURA020_PUB" , "FMAIN" )

	oView:SetOwnerView( "NR01" , "FORMF01" )

	If lXml
		oView:SetOwnerView( "NR02" , "FORMF02" )
		oView:SetOwnerView( "NR03" , "FORMF03" )
	Endif

	oView:SetOwnerView( "NR04" , "FORMF04" )
	oView:SetOwnerView( "NR05" , "FORMF05" )

	If !lXml
		oView:SetOwnerView( "NR06" , "FORMF06" )
	Endif

	// Cria componentes nao MVC
	oView:AddOtherObject("OTHER_TEOR", {|oPanel,oView, x, y| TelaTeor	(.F.,oPanel,,oView, x)})

	oView:SetOwnerView("OTHER_TEOR",'FTEOR')

	oView:SetViewAction( 'REFRESH', { |oView| TeorRefresh(,oView) } )

	oView:SetViewProperty( 'NR0DETAIL5', "CHANGELINE", {{ |oView, cViewID| TeorRefresh(,oView, ,cViewID) }} )
	oView:SetViewProperty( 'NR0DETAIL1', "CHANGELINE", {{ |oView, cViewID| TeorRefresh(,oView, ,cViewID) }} )

	If lXml
		oView:SetViewProperty( 'NR0DETAIL2', "CHANGELINE", {{ |oView, cViewID| TeorRefresh(,oView, ,cViewID) }} )
		oView:SetViewProperty( 'NR0DETAIL3', "CHANGELINE", {{ |oView, cViewID| TeorRefresh(,oView, ,cViewID) }} )
	Endif

	oView:SetViewProperty( 'NR0DETAIL4', "CHANGELINE", {{ |oView, cViewID| TeorRefresh(,oView, ,cViewID) }} )

	If !lXml
		oView:SetViewProperty( 'NR0DETAIL6', "CHANGELINE", {{ |oView, cViewID| TeorRefresh(,oView, ,cViewID) }} )
	Endif

	oView:SetUseCursor( .T. )
	oView:EnableControlBar( .T. )

	oView:SetNoInsertLine("NR0DETAIL1")

	If lXml
		oView:SetNoInsertLine("NR0DETAIL2")
		oView:SetNoInsertLine("NR0DETAIL3")
	Endif

	oView:SetNoInsertLine("NR0DETAIL4")
	oView:SetNoInsertLine("NR0DETAIL5")
	oView:SetNoUpdateLine("NR0DETAIL5")

	If !lXml
		oView:SetNoInsertLine("NR0DETAIL6")
	Endif

	If lXml
		oStrNR01:setProperty("NR0_CODIMP",  MVC_VIEW_CANCHANGE, .F.)
	EndIf
	oStrNR01:setProperty("NR0_CAJURI",  MVC_VIEW_CANCHANGE, .F.)
	oStrNR01:setProperty("NR0_NUMPRO",  MVC_VIEW_CANCHANGE, .F.)
	oStrNR01:setProperty("NR0_DTPUBL",  MVC_VIEW_CANCHANGE, .F.)

	oStrNR02:setProperty("NR0_CODIMP",  MVC_VIEW_CANCHANGE, .F.)
	oStrNR02:setProperty("NR0_NUMPRO",  MVC_VIEW_CANCHANGE, .F.)
	oStrNR02:setProperty("NR0_DTPUBL",  MVC_VIEW_CANCHANGE, .F.)

	oStrNR03:setProperty("NR0_CODIMP",  MVC_VIEW_CANCHANGE, .F.)
	oStrNR03:setProperty("NR0_NUMPRO",  MVC_VIEW_CANCHANGE, .F.)
	oStrNR03:setProperty("NR0_DTPUBL",  MVC_VIEW_CANCHANGE, .F.)

	oStrNR04:setProperty("NR0_NUMPRO",  MVC_VIEW_CANCHANGE, .F.)
	oStrNR04:setProperty("NR0_DTPUBL",  MVC_VIEW_CANCHANGE, .F.)

	oStrNR05:setProperty("NR0_CAJURI",  MVC_VIEW_CANCHANGE, .F.)
	oStrNR05:setProperty("NR0_NUMPRO",  MVC_VIEW_CANCHANGE, .F.)
	oStrNR05:setProperty("NR0_DTPUBL",  MVC_VIEW_CANCHANGE, .F.)

	oStrNR06:setProperty("NR0_NUMPRO",  MVC_VIEW_CANCHANGE, .F.)
	oStrNR06:setProperty("NR0_DTPUBL",  MVC_VIEW_CANCHANGE, .F.)

	oView:AddUserButton( STR0157, "BUDGET", { | oView | JCall182(oView) } ) // "Palavra Chave"
	oView:AddUserButton( STR0169, "BUDGET", { | oView | J20Filtrar(oView) } ) // "Filtrar Publicações"
	oView:AddUserButton( STR0199, "BUDGET", { | oView, oBotao | J20Marcar(oView, oBotao) } ) // "Marcar Todos"
	oView:AddUserButton( STR0058, "BUDGET", { | oView | IIF(lXml .And. Empty(ALLTRIM(MV_PAR02)), MsgAlert(STR0156), IIF(ApMsgYesNo(STR0097, STR0058), J20VisuPro(oView, oModel) , ) ) } ) // "Visualizar Processo" e "Ao realizar esta operação o sistema salvará todas as alterações feitas na tela! Deseja continuar?"
	oView:AddUserButton( STR0062, "BUDGET", { | oView | IIF(lXml .And. Empty(ALLTRIM(MV_PAR02)), MsgAlert(STR0156), IIF(ApMsgYesNo(STR0097, STR0062), J20VincPro(oView, oModel) , ) ) } ) // "Vincular Processo"   e "Ao realizar esta operação o sistema salvará todas as alterações feitas na tela! Deseja continuar?"
	oView:AddUserButton( STR0061, "BUDGET", { | oView | IIF(lXml .And. Empty(ALLTRIM(MV_PAR02)), MsgAlert(STR0156), IIF(ApMsgYesNo(STR0097, STR0061), J20Excluir(oView, oModel) , ) ) } ) // "Excluir" e "Ao realizar esta operação o sistema salvará todas as alterações feitas na tela! Deseja continuar?"
	oView:AddUserButton( STR0063, "BUDGET", { | oView | IIF(lXml .And. Empty(ALLTRIM(MV_PAR02)), MsgAlert(STR0156), IIF(ApMsgYesNo(STR0097, STR0063), J20Restore(oView, oModel) , ) ) } ) // "Restaurar" e "Ao realizar esta operação o sistema salvará todas as alterações feitas na tela! Deseja continuar?"
	oView:AddUserButton( STR0032, "BUDGET", { | oView | IIF(lXml .And. Empty(ALLTRIM(MV_PAR02)), MsgAlert(STR0156), IIF(ApMsgYesNo(STR0097, STR0032), J20Concil( oView, oModel) , ) ) } ) // "Conciliar" e "Ao realizar esta operação o sistema salvará todas as alterações feitas na tela! Deseja continuar?"
	oView:AddUserButton( STR0180, "BUDGET", { | oView | IIF(lXml .And. Empty(ALLTRIM(MV_PAR02)), MsgAlert(STR0156), IIF(ApMsgYesNo(STR0097, STR0180), J20Pesqui( oView, oModel) , ) ) } ) // "Reprocessar" e "Ao realizar esta operação o sistema salvará todas as alterações feitas na tela! Deseja continuar?"

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de importação de documentos

@author André Spirigoni
@since 24/02/14
@version 1.0

@obs NR0MASTER - Dados de importação de documentos

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
	Local oModel     := NIL
	Local oStructNR0 := FWFormStruct( 1, "NR0" )
	Local oStrNR01   := FWFormStruct( 1, "NR0" )
	Local oStrNR02   := FWFormStruct( 1, "NR0" )
	Local oStrNR03   := FWFormStruct( 1, "NR0" )
	Local oStrNR04   := FWFormStruct( 1, "NR0" )
	Local oStrNR05   := FWFormStruct( 1, "NR0" )
	Local oStrNR06   := FWFormStruct( 1, "NR0" )
	Local cCodDoc    := ""
	Local cClien     := ""
	Local cLoja      := ""
	Local cArea      := ""
	Local cCajuris   := ""
	Local lPreencheu := .F.

	Local cLikeSQL   := J20LikeSQL(aPalavras, cPalavraChaves)  //Variaveis estaticas

	If lXml
		If Empty(ALLTRIM(MV_PAR02))
			cCodDoc := "0000" //Se estiver em branco vai trazer as importações da Kurier, por isso foi setado 0000
		Else
			cCodDoc := ALLTRIM(MV_PAR02)
		EndIf
	EndIf

	oStrNR01:AddField( ;
	""               , ;               // [01] Titulo do campo
	"Check"          , ;               // [02] ToolTip do campo
	"NR0__TICK"      , ;               // [03] Id do Field
	"L"              , ;               // [04] Tipo do campo
	1                , ;               // [05] Tamanho do campo
	0                , ;               // [06] Decimal do campo
	, ; 							   // [07] Code-block de validação do campo
	, ;                                // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.              )                 // [10] Indica se o campo tem preenchimento obrigatório   ]

	oStrNR02:AddField( ;
	""               , ;               // [01] Titulo do campo
	"Check"          , ;               // [02] ToolTip do campo
	"NR0__TICK"      , ;               // [03] Id do Field
	"L"              , ;               // [04] Tipo do campo
	1                , ;               // [05] Tamanho do campo
	0                , ;               // [06] Decimal do campo
	, ;                                // [07] Code-block de validação do campo
	, ;                                // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.              )                 // [10] Indica se o campo tem preenchimento obrigatório   ]

	oStrNR03:AddField( ;
	""               , ;               // [01] Titulo do campo
	"Check"          , ;               // [02] ToolTip do campo
	"NR0__TICK"      , ;               // [03] Id do Field
	"L"              , ;               // [04] Tipo do campo
	1                , ;               // [05] Tamanho do campo
	0                , ;               // [06] Decimal do campo
	, ; 							   // [07] Code-block de validação do campo
	, ;                                // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.              )                 // [10] Indica se o campo tem preenchimento obrigatório   ]

	oStrNR04:AddField( ;
	""               , ;               // [01] Titulo do campo
	"Check"          , ;               // [02] ToolTip do campo
	"NR0__TICK"      , ;               // [03] Id do Field
	"L"              , ;               // [04] Tipo do campo
	1                , ;               // [05] Tamanho do campo
	0                , ;               // [06] Decimal do campo
	, ;                                // [07] Code-block de validação do campo
	, ;                                // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.              )                 // [10] Indica se o campo tem preenchimento obrigatório   ]

	oStrNR06:AddField( ;
	""               , ;               // [01] Titulo do campo
	"Check"          , ;               // [02] ToolTip do campo
	"NR0__TICK"      , ;               // [03] Id do Field
	"L"              , ;               // [04] Tipo do campo
	1                , ;               // [05] Tamanho do campo
	0                , ;               // [06] Decimal do campo
	, ;                                // [07] Code-block de validação do campo
	, ;                                // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.              )                 // [10] Indica se o campo tem preenchimento obrigatório   ]

	oStructNR0:AddField( ;
	STR0124            , ;             // [01] Titulo do campo // "Qtd. Localizadas"
	STR0125            , ;             // [02] ToolTip do campo // "Qtd Publicações localizadas"
	"NR0__PLOC"        , ;             // [03] Id do Field
	"C"                , ;             // [04] Tipo do campo
	7                  , ;             // [05] Tamanho do campo
	0				   , ;             // [06] Decimal do campo
	, ;                                // [07] Code-block de validação do campo
	{||.F.}            , ;             // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.                )               // [10] Indica se o campo tem preenchimento obrigatório

	oStructNR0:AddField( ;
	STR0126            , ;             // [01] Titulo do campo // "Qtd. Excluídas"
	STR0127            , ;             // [02] ToolTip do campo // "Qtd Publicações excluídas"
	"NR0__PDEL"        , ;             // [03] Id do Field
	"C"                , ;             // [04] Tipo do campo
	7                  , ;             // [05] Tamanho do campo
	0                  , ;             // [06] Decimal do campo
	, ;                                // [07] Code-block de validação do campo
	{||.F.}            , ;             // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.                )               // [10] Indica se o campo tem preenchimento obrigatório

	oStructNR0:AddField( ;
	STR0128             , ;            // [01] Titulo do campo // "Qtd. Prováveis:"
	STR0129             , ;            // [02] ToolTip do campo // "Qtd Publicações provaveis"
	"NR0__PPROV"        , ;            // [03] Id do Field
	"C"                 , ;            // [04] Tipo do campo
	7                   , ;            // [05] Tamanho do campo
	0					, ;            // [06] Decimal do campo
	, ;   							   // [07] Code-block de validação do campo
	{||.F.}, ;                         // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.                 )              // [10] Indica se o campo tem preenchimento obrigatório

	oStructNR0:AddField( ;
	STR0130             , ;            // [01] Titulo do campo // "Qtd. importadas"
	STR0131             , ;            // [02] ToolTip do campo // "Qtd Publicações importadas"
	"NR0__PIMP"         , ;            // [03] Id do Field
	"C"                 , ;            // [04] Tipo do campo
	7                   , ;            // [05] Tamanho do campo
	0					, ;            // [06] Decimal do campo
	, ;   							   // [07] Code-block de validação do campo
	{||.F.}, ;                         // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.                 )              // [10] Indica se o campo tem preenchimento obrigatório

	oStructNR0:AddField( ;
	STR0132             , ;            // [01] Titulo do campo // "Qtd. Não Localizadas"
	STR0133             , ;            // [02] ToolTip do campo // "Qtd Publicações não localizadas"
	"NR0__PNLOC"        , ;            // [03] Id do Field
	"C"                 , ;            // [04] Tipo do campo
	7                   , ;            // [05] Tamanho do campo
	0					, ;            // [06] Decimal do campo
	, ;   						       // [07] Code-block de validação do campo
	{||.F.}, ;                         // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.                 )              // [10] Indica se o campo tem preenchimento obrigatório

	oStructNR0:AddField( ;
	STR0134             , ;            // [01] Titulo do campo // "Qtd. Processos Duplicadas"
	STR0135             , ;            // [02] ToolTip do campo // "Qtd Processos Duplicadas"
	"NR0__PDUP"         , ;            // [03] Id do Field
	"C"                 , ;            // [04] Tipo do campo
	7                   , ;            // [05] Tamanho do campo
	0					, ;            // [06] Decimal do campo
	, ;   							   // [07] Code-block de validação do campo
	{||.F.}, ;                         // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.                 )              // [10] Indica se o campo tem preenchimento obrigatório

	oStructNR0:AddField( ;
	STR0142             , ;            // [01] Titulo do campo // "Caminho"
	STR0142             , ;            // [02] ToolTip do campo // "Caminho"
	"NR0__PCAM"         , ;            // [03] Id do Field
	"C"                 , ;            // [04] Tipo do campo
	255                 , ;            // [05] Tamanho do campo
	0					, ;            // [06] Decimal do campo
	, ;   							   // [07] Code-block de validação do campo
	{||.F.}, ;                         // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.                 )              // [10] Indica se o campo tem preenchimento obrigatório

	oStructNR0:AddField( ;
	STR0122             , ;            // [01] Titulo do campo // "Arquivo XML"
	STR0122             , ;            // [02] ToolTip do campo // "Arquivo XML"
	'BOTAO'             , ;            // [03] Id do Field
	'BT'                , ;            // [04] Tipo do campo
	1                   , ;            // [05] Tamanho do campo
	0                   , ;            // [06] Decimal do campo
	{||SetCaminho(AllTrim(cGetFile(cMask,STR0122,,'C:\',.F.,nOr(GETF_LOCALHARD,GETF_NETWORKDRIVE),,.F.)))} , ; // [07] Code-block de validação do campo // "Arquivo XML"
	, ;                                // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.                 )              // [10] Indica se o campo tem preenchimento obrigatório

	oStructNR0:AddField( ;
	STR0015             , ;            // [01] Titulo do campo // "Importar Arquivo"
	STR0015             , ;            // [02] ToolTip do campo // "Importar Arquivo"
	'BOTAO2'            , ;            // [03] Id do Field
	'BT'                , ;            // [04] Tipo do campo
	1                   , ;            // [05] Tamanho do campo
	0                   , ;            // [06] Decimal do campo
	{|| J20Import(, oModel)} , ;       // [07] Code-block de validação do campo
	, ;                                // [08] Code-block de validação When do campo
	, ;                                // [09] Lista de valores permitido do campo
	.F.                 )              // [10] Indica se o campo tem preenchimento obrigatório

	oStructNR0:AddField( ;
	STR0123             , ;            // [01] Titulo do campo // "Tipo Arquivo XML"
	STR0123             , ;            // [02] ToolTip do campo // "Tipo Arquivo XML"
	"NR0__TPARQ"        , ;            // [03] Id do Field
	"C"                 , ;            // [04] Tipo do campo
	1                   , ;            // [05] Tamanho do campo
	0					, ;            // [06] Decimal do campo
	, ;   							   // [07] Code-block de validação do campo
	, ;                                // [08] Code-block de validação When do campo
	{"1="+STR0002,"2="+STR0003,"3="+STR0004}, ; // [09] Lista de valores permitido do campo // "1=Procergs","2=DaJusti","3=Destaque"
	.F.                 )              // [10] Indica se o campo tem preenchimento obrigatório

	//----------------------------------------------
	//Monta o modelo do formulário
	//----------------------------------------------
	oModel:= MPFormModel():New("JURA020", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
	oModel:SetDescription(STR0010) // "Importação de publicações"
	nOpc  := oModel:GetOperation()

	JurSetRules(oModel, "NR0MASTER",, "NR0")

	oModel:AddFields("NR0MASTER", NIL, oStructNR0, /*Pre-Validacao*/, /*Pos-Validacao*/ )

	oModel:AddGrid( "NR0DETAIL1", "NR0MASTER" /*cOwner*/, oStrNR01, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )

	If lXml
		oModel:AddGrid( "NR0DETAIL2", "NR0MASTER" /*cOwner*/, oStrNR02, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
		oModel:AddGrid( "NR0DETAIL3", "NR0MASTER" /*cOwner*/, oStrNR03, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
	Endif

	oModel:AddGrid( "NR0DETAIL4", "NR0MASTER" /*cOwner*/, oStrNR04, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
	oModel:AddGrid( "NR0DETAIL5", "NR0MASTER" /*cOwner*/, oStrNR05, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )

	If !lXml
		oModel:AddGrid( "NR0DETAIL6", "NR0MASTER" /*cOwner*/, oStrNR06, /*bLinePre*/, /*bLinePost*/,/*bPre*/, /*bPost*/ )
	Endif

	oModel:GetModel("NR0MASTER"):SetDescription(STR0143) // "Informações Publicações"
	oModel:GetModel("NR0DETAIL1"):SetDescription(STR0137) // "Publicações Localizadas"

	If lXml
		oModel:GetModel("NR0DETAIL2"):SetDescription(STR0139) // "Processos Duplicados"
		oModel:GetModel("NR0DETAIL3"):SetDescription(STR0138) // "Publicações não Localizadas"
	Endif

	oModel:GetModel("NR0DETAIL4"):SetDescription(STR0140) // "Publicações Excluídas"
	oModel:GetModel("NR0DETAIL5"):SetDescription(STR0136) // "Publicações Importadas"

	If !lXml
		oModel:GetModel("NR0DETAIL6"):SetDescription(STR0141) // "Publicações Prováveis"
	EndIf

	oModel:SetRelation( "NR0DETAIL1", { { "NR0_FILIAL", "XFILIAL('NR0')" }, { "NR0_CODIMP", '"'+cCodDoc+'"' } }, NR0->( IndexKey( 1 ) ) )

	If lXml
		oModel:SetRelation( "NR0DETAIL2", { { "NR0_FILIAL", "XFILIAL('NR0')" }, { "NR0_CODIMP", '"'+cCodDoc+'"' } }, NR0->( IndexKey( 1 ) ) )
		oModel:SetRelation( "NR0DETAIL3", { { "NR0_FILIAL", "XFILIAL('NR0')" }, { "NR0_CODIMP", '"'+cCodDoc+'"' } }, NR0->( IndexKey( 1 ) ) )
	EndIf

	oModel:SetRelation( "NR0DETAIL4", { { "NR0_FILIAL", "XFILIAL('NR0')" }, { "NR0_CODIMP", '"'+cCodDoc+'"' } }, NR0->( IndexKey( 1 ) ) )
	oModel:SetRelation( "NR0DETAIL5", { { "NR0_FILIAL", "XFILIAL('NR0')" }, { "NR0_CODIMP", '"'+cCodDoc+'"' } }, NR0->( IndexKey( 1 ) ) )

	If !lXml
		oModel:SetRelation( "NR0DETAIL6", { { "NR0_FILIAL", "XFILIAL('NR0')" }, { "NR0_CODIMP", '"'+cCodDoc+'"' } }, NR0->( IndexKey( 1 ) ) )
	EndIf

	oModel:SetOptional( "NR0DETAIL1" , .T. )

	If lXml
		oModel:SetOptional( "NR0DETAIL2" , .T. )
		oModel:SetOptional( "NR0DETAIL3" , .T. )
	EndIf

	oModel:SetOptional( "NR0DETAIL4" , .T. )
	oModel:SetOptional( "NR0DETAIL5" , .T. )

	If !lXml
		oModel:SetOptional( "NR0DETAIL6" , .T. )
	Endif

	If lXml
		If !Empty(AllTrim(MV_PAR02)) .And. !( Empty(cLikeSQL) )
			oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'1'" }, { 'NR0_CODSEQ', J020CodSeq(.T.), 9 } } )
			oModel:GetModel( 'NR0DETAIL2' ):SetLoadFilter( { { 'NR0_SITUAC', "'2'" }, { 'NR0_CODSEQ', J020CodSeq(.F.), 9 } } )
			oModel:GetModel( 'NR0DETAIL3' ):SetLoadFilter( { { 'NR0_SITUAC', "'3'" }, { 'NR0_CODSEQ', J020CodSeq(.F.), 9 } } )
			oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'4'" }, { 'NR0_CODSEQ', J020CodSeq(.F.), 9 } } )
			oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'5'" }, { 'NR0_CODSEQ', J020CodSeq(.F.), 9 } } )
		Else
			oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'1'" } } )
			oModel:GetModel( 'NR0DETAIL2' ):SetLoadFilter( { { 'NR0_SITUAC', "'2'" } } )
			oModel:GetModel( 'NR0DETAIL3' ):SetLoadFilter( { { 'NR0_SITUAC', "'3'" } } )
			oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'4'" } } )
			oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'5'" } } )
		EndIf
	Else
		cClien := MV_PAR04
		cLoja  := MV_PAR05
		cArea  := MV_PAR06

		If !Empty(AllTrim(cClien)) .Or. !Empty(AllTrim(cArea))
			cCajuris := J020FilAsj(cClien, cLoja, cArea)
			lPreencheu := .T. //Indica se o filtro de Cliente/Loja ou Área foi preenchido
		EndIf

		If !Empty(AllTrim(MV_PAR03))
			If !Empty(AllTrim(cCajuris))
				oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'1'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 }, { 'NR0_TEORPB', '"'+J020TeorPb(1)+'"', 7 } } )
				oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'4'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
				oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'5'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
				oModel:GetModel( 'NR0DETAIL6' ):SetLoadFilter( { { 'NR0_SITUAC', "'6'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
			ElseIf !lPreencheu
				oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'1'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_TEORPB', '"'+J020TeorPb(1)+'"', 7 } } )
				oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'4'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
				oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'5'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
				oModel:GetModel( 'NR0DETAIL6' ):SetLoadFilter( { { 'NR0_SITUAC', "'6'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
			Else //Invalida o filtro para que não sejam exibidas publicações quando não houver processos para o cliente ou área
				oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
				oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
				oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
				oModel:GetModel( 'NR0DETAIL6' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
			EndIf
		Else
			If !Empty(AllTrim(cCajuris))
				oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'1'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 } } )
				oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'4'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 } } )
				oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'5'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 } } )
				oModel:GetModel( 'NR0DETAIL6' ):SetLoadFilter( { { 'NR0_SITUAC', "'6'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 } } )
			ElseIf !lPreencheu
				oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'1'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 } } )
				oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'4'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 } } )
				oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'5'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 } } )
				oModel:GetModel( 'NR0DETAIL6' ):SetLoadFilter( { { 'NR0_SITUAC', "'6'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 } } )
			Else
				oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
				oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
				oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
				oModel:GetModel( 'NR0DETAIL6' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
			EndIf
		EndIf
	EndIf

	oModel:GetModel( 'NR0DETAIL5' ):SetOnlyView( .T. )

	oModel:SetVldActivate( { |o| J20LoadFlt(o)} )

	oModel:SetActivate( { |o| J20AtuaQtd(o)} )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} J20LoadFlt
Atualiza a tela com nova publicação importada

@param  oModel  Modelo de dados de importação de documentos

@author Jorge Luis Branco Martins Junior
@since 26/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20LoadFlt(oModel)
	Local cCajuris   := ""
	Local cClien     := ""
	Local cLoja      := ""
	Local cArea      := ""
	Local lPreencheu := .F.

	Local cLikeSQL   := J20LikeSQL(aPalavras, cPalavraChaves)  //Variaveis estaticas

	oModel:SetRelation( "NR0DETAIL1", { { "NR0_FILIAL", "XFILIAL('NR0')" }, { "NR0_CODIMP", '"'+IIF(lXml, IIF(Empty(AllTrim(MV_PAR02)),"0000",MV_PAR02), "")+'"' } }, NR0->( IndexKey( 1 ) ) )
	oModel:SetRelation( "NR0DETAIL4", { { "NR0_FILIAL", "XFILIAL('NR0')" }, { "NR0_CODIMP", '"'+IIF(lXml, IIF(Empty(AllTrim(MV_PAR02)),"0000",MV_PAR02), "")+'"' } }, NR0->( IndexKey( 1 ) ) )
	oModel:SetRelation( "NR0DETAIL5", { { "NR0_FILIAL", "XFILIAL('NR0')" }, { "NR0_CODIMP", '"'+IIF(lXml, IIF(Empty(AllTrim(MV_PAR02)),"0000",MV_PAR02), "")+'"' } }, NR0->( IndexKey( 1 ) ) )

	If lXml
		oModel:SetRelation( "NR0DETAIL2", { { "NR0_FILIAL", "XFILIAL('NR0')" }, { "NR0_CODIMP", '"'+IIF(lXml, IIF(Empty(AllTrim(MV_PAR02)),"0000",MV_PAR02), "")+'"' } }, NR0->( IndexKey( 1 ) ) )
		oModel:SetRelation( "NR0DETAIL3", { { "NR0_FILIAL", "XFILIAL('NR0')" }, { "NR0_CODIMP", '"'+IIF(lXml, IIF(Empty(AllTrim(MV_PAR02)),"0000",MV_PAR02), "")+'"' } }, NR0->( IndexKey( 1 ) ) )
	Else
		oModel:SetRelation( "NR0DETAIL6", { { "NR0_FILIAL", "XFILIAL('NR0')" }, { "NR0_CODIMP", '"'+IIF(lXml, IIF(Empty(AllTrim(MV_PAR02)),"0000",MV_PAR02), "")+'"' } }, NR0->( IndexKey( 1 ) ) )
	EndIf

	If lXml
		If !Empty(AllTrim(MV_PAR02)) .And. !( Empty(cLikeSQL) )
			oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'1'" }, { 'NR0_CODSEQ', J020CodSeq(.T.), 9 } } )
			oModel:GetModel( 'NR0DETAIL2' ):SetLoadFilter( { { 'NR0_SITUAC', "'2'" }, { 'NR0_CODSEQ', J020CodSeq(.F.), 9 } } )
			oModel:GetModel( 'NR0DETAIL3' ):SetLoadFilter( { { 'NR0_SITUAC', "'3'" }, { 'NR0_CODSEQ', J020CodSeq(.F.), 9 } } )
			oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'4'" }, { 'NR0_CODSEQ', J020CodSeq(.F.), 9 } } )
			oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'5'" }, { 'NR0_CODSEQ', J020CodSeq(.F.), 9 } } )
		Else
			oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'1'" } } )
			oModel:GetModel( 'NR0DETAIL2' ):SetLoadFilter( { { 'NR0_SITUAC', "'2'" } } )
			oModel:GetModel( 'NR0DETAIL3' ):SetLoadFilter( { { 'NR0_SITUAC', "'3'" } } )
			oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'4'" } } )
			oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'5'" } } )
		EndIf
	Else
		cClien := MV_PAR04
		cLoja  := MV_PAR05
		cArea  := MV_PAR06

		If !Empty(AllTrim(cClien)) .Or. !Empty(AllTrim(cArea))
			cCajuris := J020FilAsj(cClien, cLoja, cArea)
			lPreencheu := .T. //Indica se o filtro de Cliente/Loja ou Área foi preenchido
		EndIf

		If !Empty(AllTrim(MV_PAR03))
			If !Empty(AllTrim(cCajuris))
				oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'1'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
				oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'4'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
				oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'5'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
				oModel:GetModel( 'NR0DETAIL6' ):SetLoadFilter( { { 'NR0_SITUAC', "'6'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
			ElseIf !lPreencheu
				oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'1'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
				oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'4'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
				oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'5'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
				oModel:GetModel( 'NR0DETAIL6' ):SetLoadFilter( { { 'NR0_SITUAC', "'6'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_TEORPB', '"'+J020TeorPb()+'"', 7 } } )
			Else //Invalida o filtro para que não sejam exibidas publicações quando não houver processos para o cliente ou área
				oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
				oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
				oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
				oModel:GetModel( 'NR0DETAIL6' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
			EndIf
		Else
			If !Empty(AllTrim(cCajuris))
				oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'1'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 } } )
				oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'4'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 } } )
				oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'5'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 } } )
				oModel:GetModel( 'NR0DETAIL6' ):SetLoadFilter( { { 'NR0_SITUAC', "'6'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 }, { 'NR0_CAJURI', cCajuris, 9 } } )
			ElseIf !lPreencheu
				oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'1'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 } } )
				oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'4'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 } } )
				oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'5'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 } } )
				oModel:GetModel( 'NR0DETAIL6' ):SetLoadFilter( { { 'NR0_SITUAC', "'6'" }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR01)+'"', 6 }, { 'NR0_DTPUBL', '"'+DTOS(MV_PAR02)+'"', 4 } } )
			Else //Invalida o filtro para que não sejam exibidas publicações quando não houver processos para o cliente ou área
				oModel:GetModel( 'NR0DETAIL1' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
				oModel:GetModel( 'NR0DETAIL4' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
				oModel:GetModel( 'NR0DETAIL5' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
				oModel:GetModel( 'NR0DETAIL6' ):SetLoadFilter( { { 'NR0_SITUAC', "'7'" } } )
			Endif
		Endif
	Endif

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J20AtuaQtd
Atualiza campos de quantidade de publicações

@param  oModel  Modelo de dados de importação de documentos

@author André Spirigoni
@since 14/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20AtuaQtd(oModel)

	Local oMdl01  := oModel:GetModel( "NR0DETAIL1")
	Local oMdl02  := oModel:GetModel( "NR0DETAIL2")
	Local oMdl03  := oModel:GetModel( "NR0DETAIL3")
	Local oMdl04  := oModel:GetModel( "NR0DETAIL4")
	Local oMdl05  := oModel:GetModel( "NR0DETAIL5")
	Local oMdl06  := oModel:GetModel( "NR0DETAIL6")

	oModel:LoadValue('NR0MASTER','NR0__PLOC', IIF(Empty(oMdl01:GetValue("NR0_CODSEQ")),'0',AllTrim(Str(oMdl01:GetQtdLine())))) //Publicações Localizadas
	oModel:LoadValue('NR0MASTER','NR0__PDEL', IIF(Empty(oMdl04:GetValue("NR0_CODSEQ")),'0',AllTrim(Str(oMdl04:GetQtdLine())))) //Publicações Excluidas
	oModel:LoadValue('NR0MASTER','NR0__PIMP', IIF(Empty(oMdl05:GetValue("NR0_CODSEQ")),'0',AllTrim(Str(oMdl05:GetQtdLine())))) //Publicações Importadas

	If lXml
		oModel:LoadValue('NR0MASTER','NR0__PDUP'  , IIF(Empty(oMdl02:GetValue("NR0_CODSEQ")),'0',AllTrim(Str(oMdl02:GetQtdLine())))) //Publicações Duplicadas
		oModel:LoadValue('NR0MASTER','NR0__PNLOC' , IIF(Empty(oMdl03:GetValue("NR0_CODSEQ")),'0',AllTrim(Str(oMdl03:GetQtdLine())))) //Publicações não Localizadas
		oModel:LoadValue('NR0MASTER','NR0__PPROV' , '0') //Publicações Prováveis
	Else
		oModel:LoadValue('NR0MASTER','NR0__PDUP'  , '0') //Publicações Duplicadas
		oModel:LoadValue('NR0MASTER','NR0__PNLOC' , '0') //Publicações não Localizadas
		oModel:LoadValue('NR0MASTER','NR0__PPROV' , IIF(Empty(oMdl06:GetValue("NR0_CODSEQ")),'0',AllTrim(Str(oMdl06:GetQtdLine())))) //Publicações Prováveis
	Endif

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TelaTeor
Criação do campo de Teor

@param  lReDraw  Indica se irá recarregar o campo MEMO de teor
@param  oPanel   Objeto Memo que exibe teor da publicação
@param  cValor   Valor a ser indicado no campo MEMO
@param  oView    View de dados de importação de documentos
@param  cViewID  Identificação da View em evidência

@author André Spirigoni
@since 14/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TelaTeor( lReDraw, oPanel, cValor, oView, cViewID )
	Local aArea   := GetArea()
	Local oModel  := FwModelActive()
	Local cDetail := ""
	Local oMdlVl
	Local ocTeor

	Default cViewID := "NR0DETAIL5"
	Default cValor  := Nil

	If lReDraw
		cDetail := J20GetModel(oView:GetFolderActive('FOLDER_01',2)[1])
		cViewID := cDetail
	Endif

	oMdlVl := oModel:GetModel(cViewID)

	If Empty(cValor)
		cValor := oMdlVl:GetValue("NR0_TEORPB")
	Endif

	If Empty(oPanel)
		oPanel := oPnl
	Else
		oPnl := oPanel
	Endif

	ocTeor := TMultiGet():New(005,005,{|u| if(Pcount()>0,cValor:=u,cValor) },oPanel,600,100, , , , ,  , .T., , , , , .T., , , , , , .T.)
	oPanel:Refresh()
	SetcTextoPub( cValor )
	RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} TeorRefresh
Atualiza o campo de Teor

@param  oPanel   Objeto Memo que exibe teor da publicação
@param  oView    View de dados de importação de documentos
@param  cValor   Valor a ser indicado no campo MEMO
@param  cViewID  Identificação da View em evidência

@author André Spirigoni
@since 14/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function TeorRefresh(oPanel,oView,cValor, cViewID)
	TelaTeor( .T.,, cValor, oView, cViewID )
	SetcTextoPub(GetcTextoPub())
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} SetCaminho
Indica o caminho do arquivo XML a ser importado

@param	 cValor 	Caminho do arquivo

@author André Spirigoni
@since 14/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SetCaminho( cValor )
	Local oModel := FwModelActive()
	oModel:LoadValue("NR0MASTER","NR0__PCAM",cValor)
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J20VlPgt
Rotina que valida os filtros (perguntas) e inicia a rotina de
importação de documentos

@param		nTipo		1 - XML
2 - Kurier

@return lRet    Indica se as perguntas foram validadas corretamente

@author Jorge Luis Branco Martins Junior
@since 14/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20VlPgt(nTipo, oGrid, lEnd)
	Local aArea := GetArea()
	Local aPerg := {}
	Local lRet  := .F.
	Local lErro := .F.

	aPerg	:= J20Perg(nTipo)
	/*
	lRet  := aPerg[1]
	lDoc  := aPerg[2] Validação de documento - Somente XML
	lData := aPerg[3] Validação de Data - Somente Kurier
	*/
	lRet	:= aPerg[1]

	If lRet
		//		SetKey( VK_F12, { || J20PergImp(.T.) } )
		FWExecView(STR0118,"JURA020", 4,, { || .T. },, ) // "Alterar"
		lEnd := .T.
	Else
		lEnd := .F.
	EndIf

	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J20Perg
Rotina que valida os dados registrados no pergunte

@param		nTipo		1 - XML
2 - Kurier

@return aRet    Indica resultado das validações das perguntas

@author Jorge Luis Branco Martins Junior
@since 25/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20Perg(nTipo)
	Local lDoc  := .T.
	Local lData := .F.
	Local lRet  := .T.
	Local aRet  := {}

	If  nTipo == 1

		aRet := {lRet, lDoc, .T.}

	ElseIf nTipo == 2

		//Validação de DATAS do pergunte
		If (!Empty(MV_PAR01) .And. !Empty(MV_PAR02) .And. MV_PAR02 >= MV_PAR01 .And. MV_PAR02 - MV_PAR01 <= 30 )
			lData := .T.
		ElseIf (Empty(MV_PAR01) .Or. Empty(MV_PAR02))
			lRet := .F.
			MsgAlert(STR0145)//'Preencha as datas'
		ElseIf !Empty(MV_PAR01) .And. !Empty(MV_PAR02)
			If MV_PAR01 > MV_PAR02
				lRet := .F.
				MsgAlert(STR0146)//'Filtro incorreto. Data inicial está maior que data final'
			ElseIf MV_PAR02 - MV_PAR01 > 30
				lRet := .F.
				MsgAlert(STR0147)//'Periodo máximo para filtro é de 30 dias. Verifique!'
			Endif
		Endif

		If (!Empty(MV_PAR04) .And. !Empty(MV_PAR05))
			lData := .T.
		ElseIf (!Empty(MV_PAR04) .And. Empty(MV_PAR05))
			lRet := .F.
			MsgAlert(STR0158)//"Preencha também o campo de loja para realizar esse filtro"
		ElseIf (Empty(MV_PAR04) .And. !Empty(MV_PAR05))
			lRet := .F.
			MsgAlert(STR0159)//"Preencha também o campo de cliente para realizar esse filtro"
		Endif

		aRet := {lRet, .T., lData}

	Endif

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J20Import
Rotina que realiza a importação de arquivos

@param  oView   View de dados de importação de documentos
@param  oModel  Modelo de dados de importação de documentos

@author Jorge Luis Branco Martins Junior
@since 06/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20Import(oView, oModel)
	Local cLocaliz := oModel:GetValue("NR0MASTER","NR0__PCAM")
	Local cCodDoc  := IIF(lXml, MV_PAR02, "")

	Default oView := FWViewActive()

	If !Empty(cLocaliz)

		IF !ExistNQZ(oModel)
			ProcJur020("1", oModel, oView) // Importa publicação
		EndIF

	ElseIF !Empty(cCodDoc)

		IF !ExistNQZ(oModel)
			ProcJur020("2", oModel, oView) // Processa registro do arquivo selecionado
		Endif

	ElseIF !ExistNQZ(oModel) .AND. !Empty(cLocaliz)
		ProcJur020("3", oModel, oView) // Processa todos os registros de todos os arquivos

	Else
		Alert(STR0016,STR0017) // Caminho não informado!!!
	EndIf

Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} J20VisuPro
Rotina para visualização do processo

@param  oView   View de dados de importação de documentos
@param  oModel  Modelo de dados de importação de documentos

@author Jorge Luis Branco Martins Junior
@since 27/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20VisuPro(oView, oModel)
	Local cDetail    := J20GetModel(oView:GetFolderActive('FOLDER_01',2)[1])
	Local oModelDet  := oModel:GetModel( cDetail )
	Local cTextoPub  := GetcTextoPub()
	Local nI         := 0
	Local aSaveLines := FWSaveRows()
	Local aLines     := {}

	If cDetail == "NR0DETAIL1"
		For nI := 1 To oModelDet:GetQtdLine()
			If oModelDet:GetValue("NR0__TICK", nI) == .T.
				aAdd(aLines, nI)
			EndIF
		Next

		If Len(aLines) > 1
			JurMsgErro(STR0148) // "Existe mais de uma publicação marcada para visualização. Marque apenas uma."
		ElseIf Len(aLines) == 1
			DbSelectArea("NSZ")
			NSZ->(DbSetOrder(1))
			If (NSZ->(DBSEEK(XFILIAL("NSZ")+oModelDet:GetValue("NR0_CAJURI", aLines[1])))) .Or. ;
			(NSZ->(DBSEEK(NR0->NR0_FILPRO+oModelDet:GetValue("NR0_CAJURI", aLines[1]))))
				J20VinVisP(oModel, .F., aLines, oView, cTextoPub)
			Else
				Alert(STR0160) //'Não foi localizado processo para visualização'
			EndIf
		EndIf
	ElseIf cDetail == "NR0DETAIL5"
		aAdd(aLines, oModelDet:GetLine())
		J20VinVisP(oModel, .F., aLines, oView, cTextoPub)
	Else
		Alert(STR0149) // "Operação não permitida para publicações nesta situação."
	Endif

	FWRestRows( aSaveLines )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J20VincPro
Rotina para vinculo do processo

@param  oView   View de dados de importação de documentos
@param  oModel  Modelo de dados de importação de documentos

@author Jorge Luis Branco Martins Junior
@since 27/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20VincPro(oView, oModel)
	Local cDetail    := J20GetModel(oView:GetFolderActive('FOLDER_01',2)[1])
	Local oModelDet  := oModel:GetModel( cDetail )
	Local cTextoPub  := GetcTextoPub()
	Local nI         := 0
	Local aSaveLines := FWSaveRows()
	Local aLines     := {}
	Local lMsg       := .T.

	If cDetail == "NR0DETAIL2" .OR. cDetail == "NR0DETAIL3" .OR. cDetail == "NR0DETAIL6" // .Or. cDetail == "NR0DETAIL1"
		For nI := 1 To oModelDet:GetQtdLine()
			If oModelDet:GetValue("NR0__TICK", nI) == .T.
				If cDetail == 'NR0DETAIL1'
					If (oModelDet:GetValue("NR0_FILPRO", nI)+oModelDet:GetValue("NR0_CAJURI", nI))
						Alert(STR0149) // "Operação não permitida para publicações nesta situação."
						lMsg := .F.
						Exit
					Else
						aAdd(aLines, nI)
					Endif
				Else
					aAdd(aLines, nI)
				Endif
			Endif
		Next

		If lXml
			J20Pesqui(oView, oModel, cTextoPub)
		Endif

		If Len(aLines) > 0
			J20VinVisP(oModel, .T., aLines, oView, cTextoPub)
		ElseIf lMsg
			Alert(STR0161)//'Não foi selecionada nenhuma publicação para vínculo. Verifique!'
		Endif

	Else
		Alert(STR0149) // "Operação não permitida para publicações nesta situação."
	EndIf

	FWRestRows( aSaveLines )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J20VinVisP
Rotina para vinculo e visualização do processo

@param  oModel  Modelo de dados de importação de documentos
@param  lVin    Indica se é vinculo ou não(visualização)
@param  aLines  Indica as linhas selecionadas no grid
@param  oView   View de dados de importação de documentos

@author Jorge Luis Branco Martins Junior
@since 27/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20VinVisP(oModel, lVin, aLines, oView, cTextoPub)
	Local oClient, oLoja, oProces, oAutor, oReu, oTpAcao, oCaso, oComarca, oForo, oVara, oTxtPub, oDlgVinc
	Local cDetail   	:= J20GetModel(oView:GetFolderActive('FOLDER_01',2)[1])
	Local oModelDet 	:= oModel:GetModel( cDetail )
	Local cQryVinc	    := ""
	Local cVar      	:= ""
	Local cCajuri   	:= ""
	Local cCodImp   	:= ""
	Local cCodSeq   	:= ""
	Local cCajurP   	:= ""
	Local aTxtMem		:= {}
	Local aVetor    	:= {}
	Local lHab    	    := .F.
	Local cLista  	    := GetNextAlias()
	Static cTxtPub   	:= CriaVar('NT4_DESC', .F.)
	Local cAutor    	:= CriaVar('NT9_NOME', .F.)
	Local cReu      	:= CriaVar('NT9_NOME', .F.)
	Static cClient   	:= CriaVar('NSZ_CCLIEN', .F.)
	Static cLoja     	:= CriaVar('NSZ_LCLIEN', .F.)
	Local cCaso		    := CriaVar('NSZ_NUMCAS', .F.)
	Local cProces   	:= CriaVar('NUQ_NUMPRO', .F.)
	Static cComarca  	:= CriaVar('NUQ_CCOMAR', .F.)
	Static cForo     	:= CriaVar('NUQ_CLOC2N', .F.)
	Local cVara     	:= CriaVar('NUQ_CLOC3N', .F.)
	Local cTpAcao   	:= CriaVar('NUQ_CTIPAC', .F.)
	Local oOk       	:= LoadBitmap( GetResources(), "LBOK" ) //CHECKED    //LBOK  //LBTIK
	Local oNo       	:= LoadBitmap( GetResources(), "LBNO" ) //UNCHECKED  //LBNO
	Local oLbx

	Default cTextoPub := ''
	Default aLines    := {}

	If !lVin
		cCajuri := oModelDet:GetValue("NR0_CAJURI", aLines[1])
	Endif

	If cDetail == 'NR0DETAIL6' .And. !lXml
		cCajurP := oModelDet:GetValue("NR0_CAJURP", aLines[1])

	Endif

	If !Empty(cCajuri)

		aVetor:={}
		cQryVinc := " SELECT NSZ.NSZ_COD,SA1.A1_NOME, "
		cQryVinc += " 			 SA1.A1_COD, SA1.A1_LOJA, "
		cQryVinc += " 			 SA1.A1_NREDUZ,"
		cQryVinc += " 		     NUQ.NUQ_NUMPRO, "
		cQryVinc += " 			 NT9.NT9_NOME, "
		cQryVinc += " 			 NQU.NQU_DESC,"
		cQryVinc += " 			 NSZ.NSZ_NUMCAS, "
		cQryVinc += " 			 NQ6.NQ6_DESC, "
		cQryVinc += " 			 NQC.NQC_DESC,"
		cQryVinc += " 			 NQE.NQE_DESC "
		cQryVinc += " FROM " + RetSqlName("NSZ") + " NSZ "
		cQryVinc += "  		 LEFT JOIN " + RetSqlName("NUQ") + " NUQ "
		cQryVinc += "   		 ON NUQ.NUQ_CAJURI = NSZ.NSZ_COD "
		cQryVinc += "   		AND NUQ.NUQ_INSATU = '1' "
		cQryVinc += "   		AND NUQ.D_E_L_E_T_ = ' ' "
		cQryVinc += "   	 LEFT JOIN " + RetSqlName("SA1") + " SA1 "
		cQryVinc += "   		 ON SA1.A1_COD  = NSZ.NSZ_CCLIEN "
		cQryVinc += "  			AND SA1.A1_LOJA = NSZ.NSZ_LCLIEN "
		cQryVinc += "  		  AND SA1.D_E_L_E_T_ = ' ' "
		cQryVinc += " 		 LEFT JOIN " + RetSqlName("NQ6") + " NQ6 "
		cQryVinc += " 			 ON NQ6.NQ6_COD = NUQ.NUQ_CCOMAR "
		cQryVinc += "  			AND NUQ.NUQ_INSATU = '1' "
		cQryVinc += "  			AND NQ6.D_E_L_E_T_ = ' ' "
		cQryVinc += " 		 LEFT JOIN " + RetSqlName("NQC") + " NQC "
		cQryVinc += "        ON NQC.NQC_COD = NUQ.NUQ_CLOC2N "
		cQryVinc += "  			AND NQC.NQC_CCOMAR = NUQ.NUQ_CCOMAR "
		cQryVinc += "  			AND NQC.D_E_L_E_T_ = ' ' "
		cQryVinc += " 		 LEFT JOIN " + RetSqlName("NQE") + " NQE "
		cQryVinc += "  	  	 ON NQE.NQE_COD    = NUQ.NUQ_CLOC3N "
		cQryVinc += "  			AND NQE.NQE_CLOC2N = NUQ.NUQ_CLOC2N "
		cQryVinc += "  		  AND NQE.D_E_L_E_T_ = ' ' "
		cQryVinc += " 		 LEFT JOIN " + RetSqlName("NQU") + " NQU "
		cQryVinc += "   		 ON NQU.NQU_COD = NUQ.NUQ_CTIPAC "
		cQryVinc += "  			AND NQU.D_E_L_E_T_ = ' ' "
		cQryVinc += " 		 LEFT JOIN " + RetSqlName("NT9") + " NT9 "
		cQryVinc += "   		 ON NT9.NT9_CAJURI = NSZ.NSZ_COD "
		cQryVinc += " 			AND NT9.D_E_L_E_T_ = ' ' "
		cQryVinc += " 			AND NSZ.D_E_L_E_T_ = ' ' "
		cQryVinc += " WHERE NSZ.NSZ_COD = '"+cCajuri+"' "

		cQryVinc := ChangeQuery(cQryVinc)
		dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cQryVinc ) , cLista, .T., .F.)

		dbSelectArea(cLista)
		(cLista)->(dbGoTop())

		While (cLista)->(!Eof())

			cClient		:= (cLista)->A1_NOME
			cLoja			:= (cLista)->A1_LOJA
			cAutor			:= rTrim(Posicione('NT9',3, xFilial('NT9')+ cCajuri + '1' + '1','NT9_NOME'))
			cProces	 	:= (cLista)->NUQ_NUMPRO
			cReu		 	:= rTrim(Posicione('NT9',3, xFilial('NT9')+ cCajuri + '2' + '1','NT9_NOME'))
			cTpAcao	 	:= (cLista)->NQU_DESC
			cCaso		 	:= (cLista)->NSZ_NUMCAS
			cComarca 		:= (cLista)->NQ6_DESC
			cForo		 	:= (cLista)->NQC_DESC
			cVara			:= (cLista)->NQE_DESC
			cTxtPub		:= cTextoPub

			aVetor:={}
			DbSelectArea((cLista))

			aAdd(aVetor,{(cLista)->NUQ_NUMPRO,(cLista)->NSZ_COD,cAutor,cReu,(cLista)->NQU_DESC})

			(cLista)->(dbSkip())
		End

		lHab:=.F.
	Else//Nao Localizada e Duplicadas
		aVetor:={}
		aadd(aVetor,{.F., "", "", "", "", "",""})
		lHab:=.T.
	Endif

	DEFINE MSDIALOG oDlgVinc TITLE STR0065 FROM 218,178 TO 705,964 PIXEL STYLE DS_MODALFRAME//"Selecione o processo correspondente ao do arquivo XML"
	//Cliente
	@ 005,005 Say STR0066 Size 030,008 PIXEL	OF oDlgVinc
	@ 015,005 MsGet oClient	Var cClient Picture "@!"   F3 "SA1" When lHab	Size 090,008 PIXEL 	OF oDlgVinc HasButton

	//Loja
	@ 005,105 Say STR0091 Size 030,008 PIXEL	OF oDlgVinc
	@ 015,105 MsGet oLoja Var cLoja	Picture "@!" 	        When lHab	Size 034,008 PIXEL 	OF oDlgVinc

	//Caso
	@ 005,205 Say STR0071 Size 050,008 PIXEL	OF oDlgVinc
	@ 015,205 MsGet oCaso Var cCaso F3 "NVEXML"  When lHab Size 134,008 PIXEL 	OF oDlgVinc HasButton

	//Processo
	@ 025,005 Say STR0067  Size 030,008 PIXEL	OF oDlgVinc
	@ 035,005 MsGet oProces	Var cProces When lHab	Size 134,008 PIXEL 	OF oDlgVinc

	//Autor
	@ 045,005 Say STR0068  Size 030,008 PIXEL	OF oDlgVinc//"Autor"
	@ 055,005 MsGet oAutor 	Var cAutor  When lHab	Size 134,008 PIXEL 	OF oDlgVinc

	//Réu
	@ 065,005 Say STR0069 Size 030,008 PIXEL	OF oDlgVinc
	@ 075,005 MsGet oReu  Var cReu When lHab	Size 134,008 PIXEL 	OF oDlgVinc

	//Tipo de ação
	@ 085,005 Say STR0070 Size 050,008 PIXEL	OF oDlgVinc
	@ 095,005 MsGet oTpAcao	 Var cTpAcao F3 "NQU" When lHab	Size 134,008 PIXEL 	OF oDlgVinc HasButton

	//Comarca
	@ 025,205 Say STR0072 Size 050,008 PIXEL	OF oDlgVinc
	@ 035,205 MsGet oComarca Var cComarca F3 "NQ6"	 When lHab	Size 134,008 PIXEL 	OF oDlgVinc HasButton

	//Foro / Tribunal
	@ 045,205 Say STR0073 Size 050,008 PIXEL	OF oDlgVinc
	@ 055,205 MsGet oForo 	 Var cForo F3 "NQCXML"	When lHab	Size 134,008 PIXEL 	OF oDlgVinc HasButton

	//Vara / Órgão
	@ 065,205 Say STR0074 Size 050,008 PIXEL	OF oDlgVinc
	@ 075,205 MsGet oVara Var cVara F3 "NQEXML"  When lHab	Size 134,008 PIXEL 	OF oDlgVinc HasButton

	//Texto da Publicação
	@ 105,005 Say STR0075 Size 050,008 PIXEL	OF oDlgVinc
	@ 115,005 GET oTxtPub Var cTxtPub MEMO When .F.	Size 378,040 PIXEL 	OF oDlgVinc

	If lHab
		@ 095,205 BUTTON STR0034 SIZE 30,10 ACTION (cClient:=Space(50), cProces:=Space(50), cAutor:=Space(50), cReu:=Space(50),;
		cLoja := Space(2), cTpAcao:=Space(50), cCaso:=Space(50), cComarca:=Space(50), cForo:=Space(50), cVara:=Space(50),;
		oClient:Refresh(), oLoja:Refresh(), oProces:Refresh(), oAutor:Refresh(), oReu:Refresh(), oTpAcao:Refresh(), oCaso:Refresh(), ;
		oComarca:Refresh(),oForo:Refresh(), oVara:Refresh())																							PIXEL OF oDlgVinc//"&Limpar"

		@ 095,245 BUTTON STR0046 SIZE 30,10 ACTION (aTxtMem := PesqVinc(cClient,cLoja,cProces,cAutor,cReu,cTpAcao,cCaso,cComarca,cForo,cVara,@oLbx,@aVetor,cCajurP,cDetail)) PIXEL OF oDlgVinc//"Pesquisar"

		@ 165,005 LISTBOX oLbx VAR cVar FIELDS HEADER " ", STR0090,STR0076,STR0068,STR0069,STR0070; //#"Num.Processo"#"Cód.Interno"#Autor"#"Réu"#"Tipo de Ação"
		SIZE 380,060 OF oDlgVinc PIXEL ON dblClick(aVetor[oLbx:nAt,1] := !aVetor[oLbx:nAt,1] )
		oLbx:bChange := {|| (cTxtPub:=cTextoPub,oTxtPub:Refresh()) }
		oLbx:SetArray( aVetor )
		oLbx:bLine := {|| {Iif(aVetor[oLbx:nAt,1],oOk,oNo),aVetor[oLbx:nAt,2],aVetor[oLbx:nAt,3],aVetor[oLbx:nAt,4],aVetor[oLbx:nAt,5],aVetor[oLbx:nAt,6]}}
	Else
		@ 165,005 LISTBOX oLbx VAR cVar FIELDS HEADER ;
		STR0090,STR0076,STR0068,STR0069,STR0070; //#"Num.Processo"#"Cód.Interno"#Autor"#"Réu"#"Tipo de Ação"
		SIZE 380,060 PIXEL OF oDlgVinc
		oLbx:bChange := {||}
		oLbx:SetArray( aVetor )
		oLbx:bLine := {|| {aVetor[oLbx:nAt,1],aVetor[oLbx:nAt,2],aVetor[oLbx:nAt,3],aVetor[oLbx:nAt,4],aVetor[oLbx:nAt,5]}}
	Endif
	oTxtPub:Refresh()
	DEFINE SBUTTON FROM 230,360 TYPE 1 ACTION ((cClient:=Space(50), cProces:=Space(50), cAutor:=Space(50), cReu:=Space(50),;
	cLoja := Space(2), cTpAcao:=Space(50), cCaso:=Space(50), cComarca:=Space(50), cForo:=Space(50), cVara:=Space(50),;
	oClient:Refresh(), oLoja:Refresh(), oProces:Refresh(), oAutor:Refresh(), oReu:Refresh(), oTpAcao:Refresh(), oCaso:Refresh(), ;
	oComarca:Refresh(),oForo:Refresh(), oVara:Refresh()),IIF(lHab,J20ConfVinc(aVetor, oModel, aLines, oView),.T.),oDlgVinc:End()) ENABLE 	OF oDlgVinc  //Botão Ok
	oDlgVinc:LESCCLOSE := .F. // Chamar logo antes do Activate
	ACTIVATE MSDIALOG oDlgVinc CENTERED

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J20Excluir
Rotina para excluir publicação selecionada

@param  oView   View de dados de importação de documentos
@param  oModel  Modelo de dados de importação de documentos

@author Jorge Luis Branco Martins Junior
@since 27/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20Excluir(oView, oModel)
	Local cDetail    := J20GetModel(oView:GetFolderActive('FOLDER_01',2)[1])
	Local oModelDet  := oModel:GetModel( cDetail )
	Local nI         := 0
	Local nCount     := 0
	Local aSaveLines := FWSaveRows()
	Local cCodDoc    := IIF(lXml, MV_PAR02, "")

	If cDetail == "NR0DETAIL1" .OR. cDetail == "NR0DETAIL2" .OR. cDetail == "NR0DETAIL3" .OR. cDetail == "NR0DETAIL4" .OR. cDetail == "NR0DETAIL6"
		For nI := 1 To oModelDet:GetQtdLine()
			If oModelDet:GetValue("NR0__TICK", nI) == .T.
				nCount++
				oModelDet:GoLine(nI)
				If cDetail != "NR0DETAIL4"
					oModelDet:SetValue("NR0_SITUAO", oModelDet:GetValue("NR0_SITUAC", nI))
					oModelDet:SetValue("NR0_SITUAC", "4")
					oModelDet:SetValue("NR0_DTALTE", dDataBase)
					oModelDet:SetValue("NR0_USRALT", __cUserId)
				Else
					oModelDet:DeleteLine()
				Endif
			Endif
		Next

		If nCount > 0
			If !Empty(cCodDoc)
				IF !ExistNQZ(oModel)
					ProcJur020("2", oModel, oView)//Processa somente o registros do arquivo selecionado
				EndIf
			Else
				IF !ExistNQZ(oModel)
					ProcJur020("3", oModel, oView)//Processa todos os registros
				EndIF
			Endif
		Endif

	Else
		Alert(STR0149) // "Operação não permitida para publicações nesta situação."
	Endif

	FWRestRows( aSaveLines )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J20Restore
Rotina para restaurar publicação excluida

@param  oView   View de dados de importação de documentos
@param  oModel  Modelo de dados de importação de documentos

@author Jorge Luis Branco Martins Junior
@since 27/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20Restore(oView, oModel)
	Local cDetail    := J20GetModel(oView:GetFolderActive('FOLDER_01',2)[1])
	Local oModelDet  := oModel:GetModel( cDetail )
	Local nI         := 0
	Local nCount     := 0
	Local aSaveLines := FWSaveRows()
	Local cCodDoc    := IIF(lXml, MV_PAR02, "")

	If cDetail == "NR0DETAIL4"
		For nI := 1 To oModelDet:GetQtdLine()
			If oModelDet:GetValue("NR0__TICK", nI) == .T.
				nCount++
				oModelDet:GoLine(nI)
				oModelDet:SetValue("NR0_SITUAC", oModelDet:GetValue("NR0_SITUAO", nI))
				oModelDet:SetValue("NR0_DTALTE", dDataBase)
				oModelDet:SetValue("NR0_USRALT", __cUserId)
			Endif
		Next

		If nCount > 0
			If !Empty(cCodDoc)
				IF !ExistNQZ(oModel)
					ProcJur020("2", oModel, oView)//Processa somente o registros do arquivo selecionado
				EndIF
			Else
				IF !ExistNQZ(oModel)
					ProcJur020("3", oModel, oView)//Processa todos os registros
				EndIF
			EndIf
		Endif

	Else
		Alert(STR0149) // "Operação não permitida para publicações nesta situação."
	Endif

	FWRestRows( aSaveLines )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J20Concil
Rotina que efetua a conciliação

@param  oView   View de dados de importação de documentos
@param  oModel  Modelo de dados de importação de documentos

@author Jorge Luis Branco Martins Junior
@since 26/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20Concil(oView, oModel)
	Local lRet		 := .T.
	Local cDetail    := J20GetModel(oView:GetFolderActive('FOLDER_01',2)[1])
	Local oModelDet  := oModel:GetModel( cDetail )
	Local nI         := 0
	Local cCodAto    := Space(TAMSX3('NRO_COD')[1])
	Local cDesAto    := Space(100)
	Local cCodInstan := ""
	Local lConf      := .F.
	Local aLines     := J020VlConc(oModelDet,cDetail)
	Local cCodDoc    := IIF(lXml, MV_PAR02, "")
	Local cNomeUser  := rTrim(USRRETNAME(__CUSERID))
	Local cMostraClie:= SuperGetMV('MV_JNT4CLI',, '2')	//Paramentro exigido para preenchimento do campo "NT4_PCLIEN"
	Local cCodFase   := SuperGetMV('MV_JNT4FAS',, '')// Parametro para retornar o código da fase processual
	Local nSaveSX8   := GetSX8Len()
	Local oDlgAto
	Local oCodAto
	Local oDesAto
	Local oModelNT4
	Local oMasterNT4x
	Local cFilialOri := ''

	//<- Validação dos parametro  'MV_JNT4CLI' ->
	If !(cMostraClie == '1' .Or. cMostraClie == '2')
		ApMsgStop(STR0167  + CHR(13) + STR0166 )	// "Informe um valor válido para o parametro 'MV_JNT4CLI'." +CHR(13)+ " Operacao de conciliação cancelada. "
		lRet := .F.
	EndIF

	If lRet
		//<- Validação dos parametro  'MV_JNT4FAS' ->
		cCodFase := ALLTRIM( cCodFase )

		If Empty( cCodFase )

			// "Informe um código de fase processual válido no parametro 'MV_JNT4FAS'."+CHR(13)+ " Operacao de conciliação cancelada. "
			ApMsgStop( STR0165 + CHR(13) + STR0166 )
			lRet := .F.

		ElseIf(JurGetDados("NQG",1,xFilial("NQG")+cCodFase, "NQG_COD") == Nil )

			//"Informe um código de fase processual válido no parametro 'MV_JNT4FAS'."+CHR(13)+ " Operacao de conciliação cancelada. "
			ApMsgStop( STR0165 + CHR(13) + STR0166 )
			lRet := .F.

		ElseIf EMPTY( JurGetDados("NQG",1,xFilial("NQG")+cCodFase, "NQG_COD") ) //Necessário pois o ExistCpo retorna mensagem // !ExistCpo('NQG',cCodFase,1)

			//"Informe um código de fase processual válido no parametro 'MV_JNT4FAS'."+CHR(13)+ " Operacao de conciliação cancelada. "
			ApMsgStop( STR0165 + CHR(13) + STR0166 )
			lRet := .F.
		EndIF
	EndIf

	If lRet .And. Len(aLines) > 0	 //Valida as publicações na Aba de 'Publicações Localizadas'

		DEFINE MSDIALOG oDlgAto TITLE STR0055 FROM 290,300 TO 350,730 PIXEL STYLE DS_MODALFRAME // "Ato Processual"

		@ 008,005 MsGet oCodAto Var cCodAto F3 "NRO" HasButton;
		valid(ExistCpo('NRO',cCodAto,1), cDesAto := JurGetDados("NRO",1,xFilial("NRO")+AvKey(cCodAto,"NRO_COD"),"NRO_DESC"),oDesAto:Refresh()) Size 040,010 PIXEL OF oDlgAto

		@ 008,050 MsGet oDesAto Var cDesAto When .F. Size 100,010 PIXEL OF oDlgAto

		DEFINE SBUTTON FROM 008,158 TYPE 1 ACTION (Iif(!Empty(cDesAto),(lConf := .T.,oDlgAto:End()),"")) ENABLE OF oDlgAto
		DEFINE SBUTTON FROM 008,190 TYPE 2 ACTION (oDlgAto:End()) ENABLE OF oDlgAto

		oDlgAto:lEscClose := .F.

		ACTIVATE MSDIALOG oDlgAto CENTERED

		cFilialOri := cFilAnt

		If lConf
			//================================
			//Localizada
			//================================
			DbSelectArea("NR0")
			NR0->(DbSetOrder(1))//NR0_FILIAL, NR0_CODIMP, NR0_CODSEQ
			NR0->(DbGoTop())
			For nI := 1 To Len(aLines)
				If NR0->(DbSeek(xFilial("NR0") + JA020GetPub(oModelDet, 1, aLines[nI])))
					DbSelectArea("NSZ")
					NSZ->(DbSetOrder(1))
					NSZ->(DbGoTop())

					If (NSZ->(DbSeek(xFilial("NSZ") + AVKEY(NR0->NR0_CAJURI, "NSZ_COD")))) .Or. ;
					(NSZ->(DbSeek(NR0->NR0_FILPRO + AVKEY(NR0->NR0_CAJURI, "NSZ_COD"))))
						oModelNT4 := FWLoadModel( 'JURA100' )
						oModelNT4:SetOperation( 3 )
						oModelNT4:Activate()
						oMasterNT4 := oModelNT4:GetModel( 'NT4MASTER' )

						If Empty(NR0->NR0_FILPRO)
							oMasterNT4:SetValue( "NT4_FILIAL", xFilial("NT4") )
						Else
							cFilAnt := NR0->NR0_FILPRO
							oMasterNT4:SetValue( "NT4_FILIAL", cFilAnt )
						EndIf

						oMasterNT4:SetValue( "NT4_COD"     , GetSX8Num("NT4","NT4_COD") )
						oMasterNT4:LoadValue( "NT4_CAJURI" , NR0->NR0_CAJURI )
						oMasterNT4:SetValue( "NT4_DTANDA"  , NR0->NR0_DTPUBL )
						oMasterNT4:SetValue( "NT4_DESC"    , NR0->NR0_TEORPB )
						oMasterNT4:SetValue( "NT4_CATO"    , cCodAto )
						oMasterNT4:SetValue( "NT4_IMPXML"  , "1" )
						oMasterNT4:SetValue( "NT4_DTINCL"  , dDatabase )
						oMasterNT4:SetValue( "NT4_USUINC"  , cNomeUser )
						oMasterNT4:SetValue( "NT4_DTALTE"  , dDatabase )
						oMasterNT4:SetValue( "NT4_USUALT"  , cNomeUser )
						oMasterNT4:SetValue( "NT4_PCLIEN"  , cMostraClie )
						oMasterNT4:SetValue( "NT4_CFASE"   , cCodFase )

						If JurGetDados('NRO',1,xFilial('NRO')+cCodAto, "NRO_TIPO") == "1" .And. SuperGetMV( 'MV_JINSTST',, '2' ) == '1'
							If Empty(NR0->NR0_FILPRO)
								cCodInstan := JurGetDados('NUQ',2,xFilial('NUQ') + NR0->NR0_CAJURI+"1", "NUQ_COD")
							Else
								cCodInstan := JurGetDados('NUQ',2,NR0->NR0_FILPRO + NR0->NR0_CAJURI+"1", "NUQ_COD")
							EndIf
							oMasterNT4:SetValue( "NT4_CINSTA" , cCodInstan )
						Endif

						If oModelNT4:VldData()

							oModelNT4:CommitData()

							/*<- Confirma o uso do GetSX8Num  ->*/
							While ( GetSX8Len() > nSaveSx8 )
								ConfirmSx8()
							End

							RecLock("NR0",.F.)
							NR0->NR0_SITUAC := "5"
							NR0->( MsUnlock() )
						Else
							lRet := .F.

							aErro := oModelNT4:GetErrorMessage()

							cMsg  := ""
							cMsg  += STR0099 + '[' + AllToChar( aErro[1] ) + ']' + CRLF //"Id do formulário de origem: "
							cMsg  += STR0100 + '[' + AllToChar( aErro[2] ) + ']' + CRLF //"Id do campo de origem: "
							cMsg  += STR0101 + '[' + AllToChar( aErro[3] ) + ']' + CRLF //"Id do formulário de erro: "
							cMsg  += STR0102 + '[' + AllToChar( aErro[4] ) + ']' + CRLF //"Id do campo de erro: "
							cMsg  += STR0103 + '[' + AllToChar( aErro[5] ) + ']' + CRLF //"Id do erro: "
							cMsg  += STR0104 + '[' + AllToChar( aErro[6] ) + ']' + CRLF //"Mensagem do erro: "
							cMsg  += STR0105 + '[' + AllToChar( aErro[7] ) + ']' + CRLF //"Mensagem da solução: "
							cMsg  += STR0106 + '[' + AllToChar( aErro[8] ) + ']' + CRLF //"Valor atribuido: "
							cMsg  += STR0107 + '[' + AllToChar( aErro[9] ) + ']' + CRLF //"Valor anterior: "

							If lMsg
								JurMsgErro( STR0108 + CRLF + cMsg ) //"Erro na Conciliação: "
							Else
								lMsg := .T.
							Endif

							Exit
						Endif

						cFilAnt := cFilialOri
						oMasterNT4:DeActivate()

					EndIf
				EndIf
			Next

			If lRet
				Aviso(STR0056,STR0057,{"Ok"} )//"Conciliacao"#"Processo efetuado com sucesso."
			EndIf

			//Refresh na tela

			IIF(Empty(cCodDoc), IIF( ExistNQZ(oModel), ,ProcJur020("3", oModel, oView, .T.)) , IIF(ExistNQZ(oModel),,ProcJur020("2", oModel, oView, .T.)))

		Endif
	EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J20Pesqui
Rotina para pesquisar publicação

@param  oView   View de dados de importação de documentos
@param  oModel  Modelo de dados de importação de documentos

@author Jorge Luis Branco Martins Junior
@since 27/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20Pesqui(oView, oModel, cTextoPub)
	Local cCodDoc  := IIF(lXml, MV_PAR02, "")

	If Empty(cCodDoc)
		If !ExistNQZ(oModel)
			ProcJur020("3", oModel, oView)
		EndIf
	Else
		IF !ExistNQZ(oModel)
			ProcJur020("2", oModel, oView)
		EndIF
	EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J20Refresh
Atualiza a tela

@param  oView   View de dados de importação de documentos
@param  oModel  Modelo de dados de importação de documentos

@author Jorge Luis Branco Martins Junior
@since 27/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20Refresh(oView, oModel)
	Return

	//-------------------------------------------------------------------
	/*/{Protheus.doc} J020VlConc()
	Valida as publicações da aba Publicação Localizada para Conciliar

	@param  oModelDet  Modelo DETAIL (Filho)de dados de importação de
	documentos
	@param  cDetail    Nome do Detail

	@Return aLines     Linhas selecionadas para conciliação

	@author Jorge Luis Branco Martins Junior
	@since 06/03/14
	@version 1.0
	/*/
//-------------------------------------------------------------------
Static Function J020VlConc(oModelDet,cDetail)
	Local nI         := 0
	Local aSaveLines := FWSaveRows()
	Local nQtdLines  := oModelDet:GetQtdLine()
	Local aLines     := {}
	Local lMsg       := .T.

	If cDetail == "NR0DETAIL1"
		For nI := 1 To nQtdLines
			If oModelDet:GetValue("NR0__TICK", nI) == .T.
				DbSelectArea("NSZ")
				NSZ->(DbSetOrder(1))
				If (NSZ->(DBSEEK(XFILIAL("NSZ")+oModelDet:GetValue("NR0_CAJURI", nI)))) .Or. ;
				(NSZ->(DBSEEK(oModelDet:GetValue("NR0_FILPRO", nI)+oModelDet:GetValue("NR0_CAJURI", nI))))
					aAdd(aLines, nI)
				Else
					MsgInfo(STR0162)//'Existe publicação selecionada que não está vinculada a processo. Vincule para que seja possível realizar a conciliação.'
					aLines := {}
					lMsg := .F.
				Endif
			Endif
		Next

		If Len(aLines) < 1 .And. lMsg
			MsgInfo(STR0093)//"Não há nenhum processo selecionado nas Publicações Localizadas"
		EndIf
	Else
		Alert(STR0149)	// "Operação não permitida para publicações nesta situação."
	Endif

	FWRestRows( aSaveLines )

	Return aLines

	//-------------------------------------------------------------------
	/*/{Protheus.doc} J20GetModel()
	Retorna o detail da aba que está ativa

	@param  nAba  Número da aba em evidência

	@Return cDetail Indica detail em evidência

	@author Jorge Luis Branco Martins Junior
	@since 27/02/14
	@version 1.0
	/*/
//-------------------------------------------------------------------
Static Function J20GetModel(nAba)
	Local cDetail := ""

	If nAba == 1
		cDetail := "NR0DETAIL5"
	ElseIf nAba == 2
		cDetail := "NR0DETAIL1"
	ElseIf nAba == 3
		IIf( lXml, cDetail := "NR0DETAIL3", cDetail := "NR0DETAIL4" )
	ElseIf nAba == 4
		IIf( lXml, cDetail := "NR0DETAIL2", cDetail := "NR0DETAIL6" )
	ElseIf nAba == 5
		cDetail := "NR0DETAIL4"
	EndIf

	Return cDetail

	//-------------------------------------------------------------------
	/*/{Protheus.doc} J20ConfVinc()
	Confirma o Vinculo do arquivo importado XML com o Cod.Processo

	@param  aVetor  Indica processo selecionado na pesquisa
	@param  oModel  Modelo de dados de importação de documentos
	@param  aLines  Indica as linhas selecionadas no grid
	@param  oView   View de dados de importação de documentos

	@author Jorge Luis Branco Martins Junior
	@since 05/03/14
	@version 1.0
	/*/
//-------------------------------------------------------------------
Static Function J20ConfVinc(aVetor, oModel, aLines, oView)
	Local cDetail    := J20GetModel(oView:GetFolderActive('FOLDER_01',2)[1])
	Local oModelDet  := oModel:GetModel( cDetail )
	Local cCodDoc    := IIF(lXml, MV_PAR02, "")
	Local nI         := 0
	Local nJ         := 0
	Local lVetor     := .F.
	Local aSaveLines := FWSaveRows()

	If Len(aVetor) > 0
		For nJ := 1 to Len(aVetor)
			If aVetor[nJ][1] .And. ALLTRIM(aVetor[nJ][2]) <> "" .And. ALLTRIM(aVetor[nJ][3]) <> ""
				lVetor := .T.
				Exit
			Endif
		Next

		If Len(aLines) > 0 .And. lVetor
			For nI := 1 To Len(aLines)

				DbSelectArea("NR0")
				NR0->(DbSetOrder(1)) //NR0_FILIAL, NR0_CODIMP, NR0_CODSEQ
				NR0->(DbGoTop())
				If NR0->(DbSeek(xFilial("NR0")+ JA020GetPub(oModelDet, 1, aLines[nI])))
					If !Empty(NR0->NR0_NUMPRO)
						DbSelectArea("NUQ")
						NUQ->(DbSetOrder(2))
						If ApMsgYesNo(STR0164) // "Deseja Atualizar o número do processo?"
							If NUQ->(DbSeek(aVetor[nJ][7]+ aVetor[nJ][3] + '1' ))
								RecLock("NR0",.F.)
								RecLock("NUQ",.F.)
								NR0->NR0_SITUAC := "1"
								NUQ->NUQ_NUMPRO := NR0->NR0_NUMPRO
								NR0->NR0_CAJURI := NUQ->NUQ_CAJURI
								NR0->NR0_FILPRO := NUQ->NUQ_FILIAL
								NR0->NR0_DTALTE := dDataBase
								NR0->NR0_USRALT := __cUserId
								NR0->(MsUnlock())
								NUQ->(MsUnlock())
							EndIf
						Else
							If NUQ->(DbSeek(aVetor[nJ][7]+ aVetor[nJ][3] + '1' ))
								RecLock("NR0",.F.)
								NR0->NR0_SITUAC := "1"
								NR0->NR0_CAJURI := NUQ->NUQ_CAJURI
								NR0->NR0_FILPRO := NUQ->NUQ_FILIAL
								NR0->NR0_DTALTE := dDataBase
								NR0->NR0_USRALT := __cUserId
								NR0->(MsUnlock())
							EndIf
						Endif
					Endif
				EndIf
			Next
		EndIf
	Endif
	If !Empty(cCodDoc)
		If !ExistNQZ(oModel)
			ProcJur020("2", oModel, oView)//Processa somente o registros do arquivo selecionado
		EndIf
	Else
		If !ExistNQZ(oModel)
			ProcJur020("3", oModel, oView)//Processa todos os registros
		EndIf
	Endif

	FWRestRows( aSaveLines )

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JA020GetPub
Retorna o filtro para Seek do objeto

@param  oModel   Modelo de dados de importação de documentos
@param  nIndice  Indica o indice usado (controle da função)
@param  nLine    Linha do grid selecionada

@return cFiltro Indica a chave para Seek na tabela NR0

@author Jorge Luis Branco Martins Junior
@since 15/05/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA020GetPub(oModel, nIndice, nLine)
	Local cFiltro := ""

	If nIndice == 1
		cFiltro := PADR((oModel:GetValue("NR0_CODIMP", nLine)),TamSX3('NR0_CODIMP')[1]," ") + PADR((oModel:GetValue("NR0_CODSEQ", nLine)),TamSX3('NR0_CODSEQ')[1]," ")
	EndIf

Return cFiltro

//-------------------------------------------------------------------
/*/{Protheus.doc} PesqVinc
Efetua a pesquisa para vinculo de processos

@param  cClient   Indica o cliente para pesquisa
@param  cLoja     Indica a loja para pesquisa
@param  cProces   Indica o processo para pesquisa
@param  cAutor    Indica o autor para pesquisa
@param  cReu      Indica o réu para pesquisa
@param  cTpAcao   Indica o tipo de ação para pesquisa
@param  cCaso     Indica o caso para pesquisa
@param  cComarca  Indica a comarca para pesquisa
@param  cForo     Indica o foro para pesquisa
@param  cVara     Indica a vara para pesquisa
@param  oLbx      Objeto que indica os dados
@param  aVetor    Dados do processos que serão exibidos na busca
@param  cCajurP   Indica Processos prováveis (KURIER)
@param  cDetail   Indica o model detail que está em evidência

@return aText     Indica texto da publicação

@author Jorge Luis Branco Martins Junior
@since 06/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PesqVinc(cClient,cLoja,cProces,cAutor,cReu,cTpAcao,cCaso,cComarca,cForo,cVara,oLbx,aVetor,cCajurP,cDetail)
	Local cQryVinc	:=""
	Local cTxtPub   :=""
	Local cCodNsz 	:=""
	Local cDesNQU  	:=""
	Local cNomST9 	:=""
	Local cNomSA1  	:=""
	Local cNumPro   :=""
	Local cCondNUQ  :=""
	Local cCondNT9  :=""
	Local aCajurP   := {}
	Local aArray    := {}
	Local aText     := {}
	Local lExistNUQ := .F.
	Local lExistNT9 := .F.
	Local nI        := 0
	Local aFiliais  := {} //Filiais do usuário logado
	Local cFiliais  := ''

	Default cClient	:=""
	Default cProces	:=""
	Default cAutor 	:=""
	Default cReu   	:=""
	Default cTpAcao	:=""
	Default cCaso 	:=""
	Default cComarca:=""
	Default cForo   :=""
	Default cVara  	:=""

	If (FWModeAccess("NSZ",1) == "E" .OR. FWModeAccess("NSZ",2) == "E" .OR. FWModeAccess("NSZ",3) == "E" )
		aFiliais  := FWEmpLoad()

		For nI := 1 To Len(aFiliais)
			cFiliais := cFiliais + "'" + aFiliais[nI][3] + "'" + ","
		Next nI

		cFiliais := UPPER(SUBSTR(cFiliais, 1, Len(cFiliais)-1))
	Else
		cFiliais := "'" + xFilial("NSZ") + "'"

	EndIf

	cCondNUQ:="     AND EXISTS(SELECT NUQ.NUQ_CAJURI FROM "+RetSqlName("NUQ")+" NUQ WHERE 1 = 1 "
	cCondNUQ+="     AND NSZ_COD = NUQ.NUQ_CAJURI "
	cCondNUQ+="     AND NUQ.NUQ_FILIAL IN (" + cFiliais + ")"
	cCondNUQ+="     AND NUQ.D_E_L_E_T_ = ' '  "

	cCondNT9:="     AND EXISTS(SELECT NT9.NT9_CAJURI FROM "+RetSqlName("NT9")+" NT9 WHERE 1 = 1 "
	cCondNT9+="     AND NSZ.NSZ_COD = NT9.NT9_CAJURI "
	cCondNT9+="     AND NT9.NT9_FILIAL IN (" + cFiliais + ")"
	cCondNT9+="     AND NT9.D_E_L_E_T_ = ' '  "

	cQryVinc:="  SELECT NSZ.NSZ_COD, NUQ.NUQ_NUMPRO, NT9AUT.NT9_NOME AUTOR, NT9REU.NT9_NOME REU, NQU.NQU_DESC, NSZ.NSZ_NUMCAS, NUQ.NUQ_FILIAL "
	cQryVinc+="    FROM "+RetSqlName("NSZ")+" NSZ "
	cQryVinc+="    LEFT JOIN "+RetSqlName("NT9")+" NT9AUT "
	cQryVinc+="      ON NSZ.NSZ_COD            = NT9AUT.NT9_CAJURI "
	cQryVinc+="     AND NT9AUT.NT9_PRINCI  = '1' "
	cQryVinc+="     AND NT9AUT.NT9_TIPOEN  = '1' "
	cQryVinc+="     AND NT9AUT.NT9_FILIAL  = NSZ.NSZ_FILIAL"
	cQryVinc+="     AND NT9AUT.D_E_L_E_T_  = ' '  "

	cQryVinc+="    LEFT JOIN "+RetSqlName("NT9")+" NT9REU "
	cQryVinc+="      ON NSZ.NSZ_COD            = NT9REU.NT9_CAJURI "
	cQryVinc+="     AND NT9REU.NT9_PRINCI  = '1' "
	cQryVinc+="     AND NT9REU.NT9_TIPOEN  = '2' "
	cQryVinc+="     AND NT9REU.NT9_FILIAL = NSZ.NSZ_FILIAL"
	cQryVinc+="     AND NT9REU.D_E_L_E_T_  = ' '  "

	cQryVinc+="    LEFT JOIN "+RetSqlName("NUQ")+" NUQ "
	cQryVinc+="      ON NUQ.NUQ_CAJURI = NSZ.NSZ_COD           "
	cQryVinc+="     AND NUQ.NUQ_INSATU = '1'               "
	cQryVinc+="     AND NUQ.NUQ_FILIAL = NSZ.NSZ_FILIAL"
	cQryVinc+="     AND NUQ.D_E_L_E_T_ = ' '            "

	cQryVinc+="    LEFT JOIN "+RetSqlName("NQU")+" NQU "
	cQryVinc+="      ON NQU.NQU_COD = NUQ.NUQ_CTIPAC   "
	cQryVinc+="     AND NQU.NQU_FILIAL = " + "'" + Xfilial("NQU") + "'"
	cQryVinc+="     AND NQU.D_E_L_E_T_ = ' '            "

	cQryVinc+="   WHERE NSZ.D_E_L_E_T_ = ' '            "
	cQryVinc+="     AND NSZ.NSZ_FILIAL IN ("+cFiliais+")"

	If !Empty(cClient)
		cQryVinc+="   AND NSZ.NSZ_CCLIEN = '"+ALLTRIM(cClient)+"' "
	Endif

	If !Empty(cLoja)
		cQryVinc+="   AND NSZ.NSZ_LCLIEN  = '"+ALLTRIM(cLoja)+"'"
	Endif

	If !Empty(cCaso)
		cQryVinc+="   AND NSZ.NSZ_NUMCAS = '"+ALLTRIM(cCaso)+"' "
	Endif

	If !Empty((aCodDup)) .And. cDetail == 'NR0DETAIL2'
		If Len(aCodDup) > 0
			For nI := 1 To Len(aCodDup)
				If nI == 1
					cQryVinc += " AND ( (NSZ.NSZ_COD = '"+ALLTRIM(aCodDup[nI][1])+"' AND NSZ.NSZ_FILIAL = '"+ALLTRIM(aCodDup[nI][3])+"' )"
				Else
					cQryVinc += " OR (NSZ.NSZ_COD = '"+ALLTRIM(aCodDup[nI][1])+"' AND NSZ.NSZ_FILIAL = '"+ALLTRIM(aCodDup[nI][3])+"')"
				EndIf
			Next
			cQryVinc+= ')'
		EndIf
	EndIf

	If !Empty(Alltrim(cCajurP)) .And. cDetail == 'NR0DETAIL6'
		aCajurP := STRTOKARR(cCajurP, ",")
		If Len(aCajurP) > 0
			For nI := 1 To Len(aCajurP)
				If nI == 1
					cQryVinc += " AND (NSZ.NSZ_COD = '"+ALLTRIM(aCajurP[nI])+"' "
				Else
					cQryVinc += " OR NSZ.NSZ_COD = '"+ALLTRIM(aCajurP[nI])+"' "
				EndIf
			Next
			cQryVinc+= ')'
		EndIf
	EndIf

	If !Empty(cProces)
		cQryVinc+= cCondNUQ +"AND UPPER(NUQ.NUQ_NUMPRO) LIKE UPPER ('%"+ALLTRIM(cProces)+"%') "
		lExistNUQ := .T.
	Endif

	If !Empty(cTpAcao)
		if lExistNUQ
			cQryVinc+=" AND NUQ.NUQ_CTIPAC = '"+ALLTRIM(cTpAcao)+"' "
		Else
			cQryVinc+= cCondNUQ + " AND NUQ.NUQ_CTIPAC = '"+ALLTRIM(cTpAcao)+"' "
			lExistNUQ := .T.
		Endif
	Endif

	If !Empty(cComarca)
		if lExistNUQ
			cQryVinc+=" AND NUQ.NUQ_CCOMAR = '"+ALLTRIM(cComarca)+"' "
		Else
			cQryVinc+= cCondNUQ + " AND NUQ.NUQ_CCOMAR = '"+ALLTRIM(cComarca)+"' "
			lExistNUQ := .T.
		Endif
	Endif

	If !Empty(cForo)
		if lExistNUQ
			cQryVinc+=" AND NUQ.NUQ_CLOC2N = '"+ALLTRIM(cForo)+"' "
		Else
			cQryVinc+= cCondNUQ + " AND NUQ.NUQ_CLOC2N = '"+ALLTRIM(cForo)+"' "
			lExistNUQ := .T.
		Endif
	Endif

	If !Empty(cVara)
		if lExistNUQ
			cQryVinc+=" AND NUQ.NUQ_CLOC3N = '"+ALLTRIM(cVara)+"' "
		Else
			cQryVinc+= cCondNUQ + " AND NUQ.NUQ_CLOC3N = '"+ALLTRIM(cVara)+"' "
			lExistNUQ := .T.
		Endif
	Endif

	if lExistNUQ
		cQryVinc+= ')'
	Endif

	If !Empty(cAutor)
		cQryVinc+= cCondNT9 +	"AND UPPER(NT9AUT.NT9_NOME) LIKE UPPER('%"+ALLTRIM(cAutor)+"%') "
		lExistNT9 := .T.
	Endif

	If !Empty(cReu)
		if lExistNT9
			cQryVinc+=" AND UPPER(NT9REU.NT9_NOME) LIKE UPPER('%"+ALLTRIM(cReu)+"%') "
		Else
			cQryVinc+= cCondNT9 + " AND UPPER(NT9REU.NT9_NOME) LIKE UPPER('%"+ALLTRIM(cReu)+"%') "
			lExistNT9 := .T.
		Endif
	Endif

	if lExistNT9
		cQryVinc+= ')'
	Endif

	cQryVinc+=" ORDER BY NSZ_COD"

	If Select("TRB")>0
		TRB->(DbCloseArea())
	Endif
	cQryVinc := ChangeQuery(cQryVinc)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryVinc),"TRB",.F.,.T.)

	aVetor:={}
	DbSelectArea("TRB")
	If TRB->(!Eof())
		DbSelectArea("TRB")
		Do While TRB->(!Eof())

			cCodNsz:=Upper(TRB->NSZ_COD)
			cDesNQU:=Upper(TRB->NQU_DESC)
			cNomST9:=Upper(TRB->REU)
			cNomSA1:=Upper(TRB->AUTOR)
			cNumPro:=TRB->NUQ_NUMPRO
			cNomST9:=Substr(cNomST9,1,Len(cNomST9)-1)

			aadd(aArray,{.F.,cNumPro,cCodNSZ,cNomSA1,cNomST9,cDesNQU, TRB->NUQ_FILIAL})
			aadd(aText,Upper(cTxtPub))

			TRB->(DbSkip())
		End
	Else
		aadd(aArray, {.F., "", "", "", "", ""} )
		aadd(aText,"")
	Endif
	oLbx:aArray:={}
	oLbx:aArray:=aArray
	aVetor:=aArray
	aSize(aFiliais,0)
Return aText

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcJur020
Importação e refresh de importações

@param  cOpc    1 = Faz Importação,
2 = Processa registros do arquivo indicado,
3 = Processa registros de todos os arquivos
@param  oModel  Modelo de dados de importação de documentos
@param  oView   View de dados de importação de documentos
@param  lConc   Indica se é conciliação

@author Jorge Luis Branco Martins Junior
@since 06/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ProcJur020(cOpc, oModel, oView, lConc)
Local nCont       := 0
Local nChv        := 0
Local nDupCod     := 0
Local nI          := 0
Local nJ          := 0
Local nQtdImp     := 0
Local cTipo       := ""
Local cNomArq     := ""
Local cCaminho    := ""
Local cCodImp     := ""
Local cCodProc    := ""
Local cTmpCodPro  := ""
Local cSituac     := ""
Local cChave      := ""
Local cCtrlInst   := ""
Local cProcNUQ    := ""
Local cProcErro   := "" //Armazena o nº dos processos localizados sem Instância Atual
Local aUltXml     := {}
Local aPalChv     := {}
Local aInfXml     := {}
Local aCtrl       := {}
Local aDup        := {}
Local aRetDup     := {}
Local lOk         := .F.
Local lUltXML     := .F.
Local lImpAnt     := .F.
Local lInstAtua   := .F. //Confirma se há cadastro de Instância Atual
Local lCtrlAtu    := .T. //Controle de Refresh na tela
Local lExibChv    := .F.
Local lSuces	  := .F.
//Local lMskProNUQ := .T.
Local dDtIni      := IIF(!lXml, MV_PAR01, CToD( '  /  /  '  ))
Local dDtFim      := IIF(!lXml, MV_PAR02, CToD( '  /  /  '  ))
Local cLocaliz    := AllTrim(oModel:GetValue("NR0MASTER","NR0__PCAM"))
Local cPalChv     := ""
Local cCodDoc     := IIF(lXml, MV_PAR02, "")
Local oModelLoc   := oModel:GetModel( "NR0DETAIL1" )
Local oModelDup   := IIF(lXml, oModel:GetModel( "NR0DETAIL2" ), )
Local oModelNLoc  := IIF(lXml, oModel:GetModel( "NR0DETAIL3" ), )
Local oModelExc   := oModel:GetModel( "NR0DETAIL4" )
Local oModelImp   := oModel:GetModel( "NR0DETAIL5" )
Local oModelPro   := IIF(!lXml, oModel:GetModel( "NR0DETAIL6" ), )
Local cDetail     := J20GetModel(oView:GetFolderActive('FOLDER_01',2)[1])
Local nSaveSX8    := GetSX8Len()		// Número gerado para identificação do registro
Local aFiliais    := {} //Filiais do usuário logado
Local cFiliais    := ''
Local cFilialPro  := ''
Local cTmpCodFil	 :=''
Local lOutraInst	:= IIF(SuperGetMV('MV_J020INS',, '1')= '1',.T.,.F.) // Exibe caixa de dialogo dos processos encontrados em outra intância / 1=Sim, 2=Não
Default cOpc   := "3"
Default lConc  := .F.

If lXml
	cPalChv := JurGetDados("NS8",1,XFILIAL("NS8")+MV_PAR02, "NS8_DESCHV")
Else
	cPalChv := JurGetDados("NS8",1,XFILIAL("NS8")+MV_PAR03, "NS8_DESCHV")
EndIf

lExibChv   := !Empty(AllTrim(cPalChv))

DbSelectArea("NS8")
NS8->(DbSetOrder(2))//NS8_FILIAL+NS8_DESCHV
NS8->(DbGoTop())
Do While NS8->(!Eof())
	Aadd(aPalChv,Alltrim(UPPER(NS8->NS8_DESCHV)))
	NS8->(DbSkip())
End

If lXml
	cTipo := SubStr(oModel:GetValue("NR0MASTER","NR0__TPARQ"),1,1)
EndIf
//===========================================
//Gerando informacoes referente a publicacoes
//===========================================

aInfXml := {}
aCtrl   := {}  //Controle do NQZ_COD já inserido
cCodImp := ""
cSituac := ""
lImpAnt := .F. //Importação Antiga?
If cOpc == "1" .And. !Empty(cLocaliz)

	If File(cLocaliz)
		//==========================================
		//Arquivo Importado efetuada via XML ou TXT
		//==========================================
		cNomArq := cLocaliz
		Do While (AT("\" ,UPPER(cNomArq))>0)
			cNomArq := Substr(cNomArq,AT("\" ,UPPER(cNomArq))+1,Len(cNomArq))
		End

		If "XML" $ UPPER(cNomArq) .Or. "TXT" $ UPPER(cNomArq)
			DbSelectArea("NQZ")
			NQZ->(DbSetOrder(2))//NQZ_FILIAL+NQZ_COD
			NQZ->(DbGoTop())
			If NQZ->(DbSeek(xFilial("NQZ") + AVKEY(Alltrim(cTipo), "NQZ_TIPARQ") + AVKEY(UPPER(cNomArq),"NQZ_NOMARQ")))
				If !Empty(cCodDoc)
					Aviso(STR0050 + Dtoc(NQZ->NQZ_DTIMPO) , STR0047 + " " + Alltrim(NQZ->NQZ_NOMARQ) + " " + STR0051, {"Ok"} )//"Data da Importacao:"#"Arquivo"#"importado anteriormente."

					lImpAnt := .T.
					cCodDoc := NQZ->NQZ_COD
					cNomArq := NQZ->NQZ_NOMARQ
					cNomDoc := UPPER(cNomArq)

				Endif
			Else
				Begin Transaction
					//Processando o arquivo XML ou TXT
					Processa( {||aInfXml := RunCont(cLocaliz,cTipo, @lSuces) })
				End Transaction
				If Len(aInfXml)>0
					//Gravando Importacoes Publicacoes
					cCodImp	 := GETSX8Num("NQZ","NQZ_COD")
					DbSelectArea("NQZ")
					RecLock("NQZ",.T.)
					NQZ->NQZ_FILIAL := xFilial("NQZ")
					NQZ->NQZ_COD    := cCodImp
					NQZ->NQZ_NOMARQ := UPPER(cNomArq)
					NQZ->NQZ_TIPARQ := Alltrim(cTipo)
					NQZ->NQZ_DTIMPO := dDataBase
					NQZ->NQZ_USRIMP := __cUserId
					NQZ->( MsUnlock() )

					//<-  O sistema confirmara somente os codigos da Sx8 abertos entre o inicio da
					//<-  função até o momento do Confirm. ->
					While ( GetSX8Len() > nSaveSx8 )
							ConfirmSx8()
					End
				Endif
				cCodDoc := cCodImp
				cNomDoc := UPPER(cNomArq)
			Endif
		Endif
	Else
		MsgAlert(STR0052,STR0053)//"Arquivo nao encontrado"#"Verifique"
	Endif

ElseIf cOpc == "2" .And. !Empty(cCodDoc)//Arquivo Importado Anteriormente

	DbSelectArea("NQZ")
	NQZ->(DbSetOrder(1))
	NQZ->(DbGoTop())

	If lUltXML
		cCodDoc := JA020UltXML()
	Endif

	If NQZ->(DBSEEK(XFILIAL("NQZ")+AVKey(cCodDoc,"NQZ_COD")))
		cTipo := NQZ->NQZ_TIPARQ
		DbSelectArea("NR0")
		NR0->(DbSetOrder(2))//NR0_FILIAL+NR0_CODIMP+NR0_CAJURI+NR0_NUMPRO
		NR0->( DbGoTop() )

		If NR0->(DbSeek(xFilial("NR0") + NQZ->NQZ_COD))
			Do While NR0->(!Eof()) .AND. NR0->NR0_CODIMP == NQZ->NQZ_COD
				If NR0->NR0_DTPUBL >= dDtIni .And. Iif( !Empty(dDtFim), NR0->NR0_DTPUBL <= dDtFim, .T.) .And. Iif(lExibChv,UPPER(ALLTRIM(cPalChv))$UPPER(NR0->NR0_TEORPB),.T.)
					Aadd(aUltXML, { NR0->NR0_CAJURI,;   //1
					NR0->NR0_DTPUBL,;   //2
					" ",;               //3
					NR0->NR0_NUMPRO,;   //4
					NR0->NR0_TEORPB,;   //5
					NR0->NR0_SITUAC,;   //6
					NR0->NR0_CODIMP,;   //7
					NR0->NR0_DTEXCL,;   //8
					NR0->NR0_USREXC,;   //9
					NR0->NR0_CODREL,;   //10
					NR0->NR0_NOME,;     //11
					NR0->NR0_PAGINA,;   //12
					NR0->NR0_JORNAL,;   //13
					NR0->NR0_OBS,;      //14
					NR0->NR0_ORGAO,;    //15
					NR0->NR0_CIDADE,;   //16
					NR0->NR0_VARA,;     //17
					NR0->NR0_CODSEQ } ) //18

				Endif
				NR0->(DbSkip())
			End
		Endif
	Endif

	aInfXml := {}

	If lUltXML .And. Len(aUltXML) > 0
		For nI := 1 To Len(aUltXML)
			aInfXml := aUltXml
			aSort(aUltXML,,, { |x,y| y[7]+DTOS(y[2]) > x[7]+DTOS(x[2])} )
			Aadd(aInfXML, {aUltXML[Len(aUltXml)][1],;
			aUltXML[Len(aUltXml)][2],;
			" ",;
			aUltXML[Len(aUltXml)][4],;
			aUltXML[Len(aUltXml)][5],;
			aUltXML[Len(aUltXml)][6],;
			aUltXML[Len(aUltXml)][7],;
			aUltXML[Len(aUltXml)][8],;
			aUltXML[Len(aUltXml)][9],;
			aUltXML[Len(aUltXml)][10],;
			aUltXML[Len(aUltXml)][11],;
			aUltXML[Len(aUltXml)][12],;
			aUltXML[Len(aUltXml)][13],;
			aUltXML[Len(aUltXml)][14],;
			aUltXML[Len(aUltXml)][15],;
			aUltXML[Len(aUltXml)][16],;
			aUltXML[Len(aUltXml)][17],;
			aUltXML[Len(aUltXml)][18] } )
		Next nI
	Else
		aInfXml := aUltXml
	EndIf

ElseIf cOpc == "3"

	DbSelectArea("NR0")
	NR0->(DbSetOrder(2))//NR0_FILIAL+NR0_CODIMP+NR0_CAJURI+NR0_NUMPRO
	NR0->(DbGoTop())

	If lUltXML
		//Posiciona no ultimo registro baseado no indice que nem sempre sera o ultimo registro importado.
		NR0->(DbGobottom())
	Endif

	Do While NR0->(!Eof())
		If NR0->NR0_DTPUBL >= dDtIni .And. Iif(!Empty(dDtFim), NR0->NR0_DTPUBL <= dDtFim, .T.) .And. Iif(lExibChv, UPPER(ALLTRIM(cPalChv))$UPPER(NR0->NR0_TEORPB), .T.)
			Aadd(aUltXML, { NR0->NR0_CAJURI,;   //1
			NR0->NR0_DTPUBL,;   //2
			" ",;               //3
			NR0->NR0_NUMPRO,;   //4
			NR0->NR0_TEORPB,;   //5
			NR0->NR0_SITUAC,;   //6
			NR0->NR0_CODIMP,;   //7
			NR0->NR0_DTEXCL,;   //8
			NR0->NR0_USREXC,;   //9
			NR0->NR0_CODREL,;   //10
			NR0->NR0_NOME,;     //11
			NR0->NR0_PAGINA,;   //12
			NR0->NR0_JORNAL,;   //13
			NR0->NR0_OBS,;      //14
			NR0->NR0_ORGAO,;    //15
			NR0->NR0_CIDADE,;   //16
			NR0->NR0_VARA,;     //17
			NR0->NR0_CODSEQ } ) //18

		EndIf

		NR0->(DbSkip())
	End

	aInfXml:={}
	If lUltXML
		aSort(aUltXML,,, { |x,y| y[7]+DTOS(y[2]) > x[7]+DTOS(x[2])} )
		Aadd(aInfXML, { aUltXML[Len(aUltXml)][1],;
		aUltXML[Len(aUltXml)][2],;
		" ",;
		aUltXML[Len(aUltXml)][4],;
		aUltXML[Len(aUltXml)][5],;
		aUltXML[Len(aUltXml)][6],;
		aUltXML[Len(aUltXml)][7],;
		aUltXML[Len(aUltXml)][8],;
		aUltXML[Len(aUltXml)][9],;
		aUltXML[Len(aUltXml)][10],;
		aUltXML[Len(aUltXml)][11],;
		aUltXML[Len(aUltXml)][12],;
		aUltXML[Len(aUltXml)][13],;
		aUltXML[Len(aUltXml)][14],;
		aUltXML[Len(aUltXml)][15],;
		aUltXML[Len(aUltXml)][16],;
		aUltXML[Len(aUltXml)][17],;
		aUltXML[Len(aUltXml)][18] } )
	Else
		aInfXml := aUltXml
	Endif
Endif
//-------------------------------------------------------------------------------------------------

aSort(aInfXML,,, { |x,y| DTOS(y[2]) > DTOS(x[2])} )

//===========================================
//Processando informacoes para alimentar a tela
//===========================================
nQtdImp   := 0
lCtrlAtu  := .T.  //controle de Refresh na tela
lInstAtua := .F.  //confirma se há cadastro de Instância Atual
cCtrlInst := ""
cProcErro := "" //Armazena o nº dos processos localizados sem Instância Atual
aFiliais  := FWEmpLoad()

For nCont := 1 To Len(aFiliais)
	cFiliais := cFiliais + "'" + aFiliais[nCont][3] + "'" + ","
Next nCont

	cFiliais := SUBSTR(cFiliais, 1, Len(cFiliais)-1)

If Len(aInfXml) > 0
	For nCont := 1 To Len(aInfXml)
		nQtdImp++

		//===========================================
		//verificando se o arquivo texto possui alguma palavra chave
		//===========================================
		lInstAtua  := .F.
		cCtrlInst  := ""
		cChave     := ""
		cCodProc   := ""
		cSituac    := ""
		cProcNUQ   := ""
		cTmpCodPro := ""
		cFilialPro := ""
		//lMskProNUQ := .F.

		If Len(aPalChv) > 0
			For nChv := 1 To Len(aPalChv)
				If aPalChv[nChv]$UPPER(aInfXml[nCont][5])
					cChave += aPalChv[nChv] + "/"
				EndIf
			Next nChv
		Endif

		DbSelectArea("NUQ")
		NUQ->(DbSetOrder(3))//NUQ_FILIAL+NUQ_NUMPRO+NUQ_CAJURI+NUQ_INSATU

		cProcNUQ   := J20MskPro( aInfXml[nCont][4] )
		cProcNUQ   := AVKEY( cProcNUQ , "NUQ_NUMPRO" )

		If !aInfXml[nCont][6]$"1/4/5" .And. (( NUQ->(DbSeek(xFilial("NUQ") + cProcNUQ )) ) .Or. J20SqlNuq(J20MskPro(aInfXml[nCont][4])))

			nDupCod := 0
			cTmpCodPro := Alltrim( NUQ->NUQ_CAJURI )
			cTmpCodFil := NUQ->NUQ_FILIAL

			//Verifica se existe arquivo duplicado
			//Do While NUQ->(!Eof()) .And. NUQ->NUQ_FILIAL == xFilial("NUQ") .And. (  J20MskPro(Alltrim(NUQ->NUQ_NUMPRO)) == J20MskPro(Alltrim(aInfXml[nCont][4])) )
			Do While NUQ->(!Eof()) .And. (NUQ->NUQ_FILIAL $ cFiliais) .And. (  J20MskPro(Alltrim(NUQ->NUQ_NUMPRO)) == J20MskPro(Alltrim(aInfXml[nCont][4])) )

				aSize(aCodDup,0)

				If NUQ->NUQ_INSATU == '1'
					aRetDup   := J20NuqDup(J20MskPro(Alltrim(NUQ->NUQ_NUMPRO)))
					nDupCod   := aRetDup[1] //Qtd de processos
					aDup      := aRetDup[2] //Dados dos processos
					lInstAtua := .T. //Controle para caso tenha uma Instância Atual não de erro

					If nDupCod > 1 .And. Len(aDup) == nDupCod
						aCodDup := aDup

						For nJ := 1 to nDupCod
							If nJ == 1
								cCodProc += Alltrim(aDup[nJ][2])
							Else
								cCodProc += "/" + Alltrim(aDup[nJ][2])
							EndIf
						Next nJ

					Else
						cCodProc   := Alltrim(NUQ->NUQ_CAJURI)
						cFilialPro := NUQ->NUQ_FILIAL
					EndIf


				ElseIf NUQ->NUQ_INSATU <> '1'
			//	ElseIf !Alltrim(aInfXml[nCont][4]) $ cCtrlInst .And. (J20NuqDup(Alltrim(cProcNUQ))[1]) == 0
					cCtrlInst:= Alltrim(aInfXml[nCont][4])
				EndIf
				NUQ->(DbSkip())

			End


			//Acumulador dos processos que não foram localizados com Instância Principal
			If !Alltrim(aInfXml[nCont][4])$cProcErro .And. !lInstAtua
				IIF(Empty(cProcErro), cProcErro := cCtrlInst, cProcErro += ", " + cCtrlInst)
			EndIf

			//Alimenta a inf. para a pasta localizados ou duplicados
			If ( nDupCod > 1 .And. !aInfXml[nCont][6] == "2" ) .Or. aInfXml[nCont][6] == "2"
				If !Empty(Alltrim(aInfXml[nCont][7])) .Or. !Empty(Alltrim(cCodImp))
					cSituac := '2'
				Else
					cSituac := aInfXml[nCont][6]
				EndIf
			Else
				If !Empty(Alltrim(aInfXml[nCont][7])) .Or. !Empty(Alltrim(cCodImp))
					cSituac := '1'
				Else
					cSituac := aInfXml[nCont][6]
				EndIf
			EndIf
			lOk := .T.

		Else

			DbSelectArea("NUQ")
			NUQ->(DbSetOrder(1))//NUQ_FILIAL+NUQ_CAJURI
			NUQ->(DbGoTop())
			//				If NUQ->(DbSeek(xFilial("NUQ") + AVKEY(aInfXml[nCont][1],"NUQ_CAJURI"))) .And. aInfXml[nCont][6] == "1" //Neste caso quando houve o vinculo
			If NUQ->(DbSeek(xFilial("NUQ") + AVKEY(cCodProc,"NUQ_CAJURI")))
				cSituac := '1'
			Endif
			If Empty(aInfXml[nCont][6]) .Or. aInfXml[nCont][6] == "3" //Pasta nao localizados
				cSituac := '3'
				lOk := .T.
			ElseIf aInfXml[nCont][6] == "4" //Pasta excluidos
				lOk := .F.
			ElseIf aInfXml[nCont][6] == "5" //Pasta Importadas
				lOk := .F.
			ElseIf aInfXml[nCont][6] == "6" //Pasta Provaveis
				cSituac := '6'
				lOk := .T.
			Endif

		Endif

		If lOk
			//===========================================
			//Gravando informacoes da publicacoes
			//===========================================
			If cOpc == "1"//Arquivo importado(Registro Novo)
				//aInfXml[nCont][1]-Codigo do Processo(CAJURI) //Errado nao existe esse codigo
				//aInfXml[nCont][2]-Data da Publicacao
				//aInfXml[nCont][4]-Numero do Processo
				//aInfXml[nCont][5]-Texto
				//aInfXml[nCont][6]-Situacao
				//aInfXml[nCont][7]-Codigo Importacao
				//aInfXml[nCont][8]-Data da Exclusao
				//aInfXml[nCont][9]-Usuario da Exclusao
				//aInfXml[nCont][10]-Codigo Relacional
				//aInfXml[nCont][11]-Nome
				//aInfXml[nCont][12]-Pagina
				//aInfXml[nCont][13]-Diario
				//aInfXml[nCont][14]-Obs
				//aInfXml[nCont][15]-Orgao
				//aInfXml[nCont][16]-Cidade
				//aInfXml[nCont][17]-Vara

				RecLock("NR0",.T.)

				NR0->NR0_CAJURI := IIF(Empty(cCodProc),cTmpCodPro,cCodProc)
				NR0->NR0_FILIAL := xFilial("NR0")
				NR0->NR0_CODIMP := cCodImp
				NR0->NR0_CODSEQ := StrZero(nQtdImp,TamSX3('NR0_CODSEQ')[1])
				NR0->NR0_SITUAC := cSituac
				NR0->NR0_DTPUBL := aInfXml[nCont][2]
				NR0->NR0_NUMPRO := aInfXml[nCont][4]
				NR0->NR0_TEORPB := aInfXml[nCont][5]
				NR0->NR0_CODREL := aInfXml[nCont][10]
				NR0->NR0_NOME   := aInfXml[nCont][11]
				NR0->NR0_PAGINA := aInfXml[nCont][12]
				NR0->NR0_JORNAL := aInfXml[nCont][13]
				NR0->NR0_OBS    := aInfXml[nCont][14]
				NR0->NR0_ORGAO  := aInfXml[nCont][15]
				NR0->NR0_CIDADE := aInfXml[nCont][16]
				NR0->NR0_VARA   := aInfXml[nCont][17]
				NR0->NR0_FILPRO := IIF(!Empty(cFilialPro),cFilialPro,cTmpCodFil)


				NR0->( MsUnlock() )

				MV_PAR02 := cCodImp

			ElseIf !lConc
				DbSelectArea("NR0")
				NR0->(DbsetOrder(1))
				If NR0->(DbSeek(xFilial("NR0") + aInfXml[nCont][7] + aInfXml[nCont][18] ))
					If NR0->NR0_SITUAC == '3' .And. cSituac == '1'
						RecLock("NR0",.F.)
						NR0->NR0_CAJURI := cCodProc
						NR0->NR0_SITUAC := cSituac
						NR0->(MsUnlock())
					EndIf
				Else
					DbSelectArea("NR0")
					NR0->(DbsetOrder(2))
					NR0->(DbGoTop())
					If NR0->(DbSeek(xFilial("NR0") + IIF(Empty(aInfXml[nCont][7]),AVKEY(cCodImp,"NR0_CODIMP"),AVKEY(aInfXml[nCont][7],"NR0_CODIMP"));
					+AVKEY(cCodProc,"NR0_CAJURI")+AVKEY(aInfXml[nCont][4],"NR0_NUMPRO"))) .And. NR0->NR0_SITUAC <> '5'
						RecLock("NR0",.F.)
						NR0->NR0_SITUAC := cSituac
						NR0->(MsUnlock())
					Endif
				Endif
			EndIf
		Endif
	Next nCont

ElseIf cOpc == "1" .And. !Empty(cNomArq) .And. !lImpAnt
	MsgAlert(STR0054,STR0053)//"Arquivo nao compativel com o Tipo de Arquivo XML"#"Verifique"
	lCtrlAtu := .F. //Não faz Refresh
EndIf

If lCtrlAtu
	If cOpc == "1" .And. !Empty(cProcErro) .And. lOutraInst // Exibe caixa de dialogo dos processos encontrados em outra intância / 1=Sim, 2=Não
		MsgInfo(STR0094 + STR0095 + CRLF + cProcErro, STR0053)//"Importação realiza, mas não foi identificado a Instância Atual nos processo(s) abaixo,"
	Endif

	If oModel:VldData()
		If cOpc <> "1"
			oModel:CommitData()
		EndIf
		oModel:Deactivate()
		dbSelectArea( 'NR0' )
		oModel:Activate()
		oView:Refresh()
		TeorRefresh(,oView, , cDetail)
	Endif

Endif

If lSuces .And. lOk .And. lCtrlAtu
	MsgAlert(STR0155) //" Arquivo importado com sucesso! "
Endif

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} RunCont
Montagem da informacao via arquivo

@param  cLocaliz  Caminho do arquivo XML
@param  cTipo     1 = Procergs;
2 = Da-Justi;
3 = Destaque

@Return aDadXML	 	Array com Publicações

@author Jorge Luis Branco Martins Junior
@since 07/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RunCont(cLocaliz,cTipo, lSuces)
	Local cFile    := ""
	Local cError   := ""
	Local cWarning := ""
	Local oXml     := ""
	Local aDadXml  := {}

	// Tratativa para leitura de arquivo local ( temporário no servidor rootpath\spool )
	If Substr(cLocaliz,1,1) == '\'
		cFile:= cLocaliz
		oXml:= XmlParserFile( cFile, "_", @cError, @cWarning )
	Else
		If CpyT2S( cLocaliz, "\spool",.T. )
			cFile:= "\spool" + Substr(cLocaliz,RAT("\",cLocaliz),len(cLocaliz))
		Else
			JurMsgErro(STR0096)
			Return NIL
		EndIf
		oXml:= XmlParserFile( cFile, "_", @cError, @cWarning )
		IF FERASE(cFile) == -1
			JurMsgErro(STR0181+ " "+ cFile + " " + STR(FERROR()))
			Return NIL
		Endif
	EndIf

	If oXml <> Nil .And. Empty(cError) .And. Empty(cWarning)

		If cTipo == '1' //Procergs
			aDadXML := JA020Proce(oXml, cLocaliz)
		ElseIf cTipo == '2' //Da-Justi
			aDadXML := JA020DaJus(oXML, cLocaliz)
		Elseif cTipo == '3' //Destaque
			aDadXML := JA020Desta(oXml, cLocaliz)
		EndIF

		lSuces:= .T.
	Else
		// "Erro ao abrir o arquivo XML"
		JurMsgErro(STR0096)
		lSuces:= .F.
	EndIf

	Return aDadXML

	//-------------------------------------------------------------------
	/*/{Protheus.doc} JA020Proce(oXml, cLocaliz)
	Retorna os dados contidos no XML com a formatação da Procergs

	@param  oXML	 	    Objeto com dados do XML indicado no caminho(cLocaliz)
	@param  cLocaliz  Caminho do arquivo XML

	@Return aDadXML	 	Comando para filtro

	@sample JA020Proce(oXml)

	@author Clóvis Eduardo Teixeira
	@since 28/11/11
	@version 1.0
	/*/
//-------------------------------------------------------------------
Static Function JA020Proce(oXml, cLocaliz)
	Local cBuffer   := ''
	Local cData     := ''
	Local cProcesso := ''
	Local cTexto    := ''
	Local cCodigo   := ''
	Local cXML      := ''
	Local dData     := cToD("//")
	Local lAbre     := .T.
	Local nCont     := 0
	Local nI        := 0
	Local aDadXML   := {}

	FT_FUSE(cLocaliz) //ABRIR
	FT_FGOTOP()       //PONTO NO TOPO
	cXML := FT_FREADLN()
	ProcRegua(FT_FLASTREC()) //QTOS REGISTROS LER

	if AT("00#",UPPER(Alltrim(cXML))) > 0

		While !FT_FEOF() //FACA ENQUANTO NAO FOR FIM DE ARQUIVO
			IncProc(nI++)
			// Capturar dados
			cBuffer := FT_FREADLN() //LENDO LINHA

			//**************************************************************************************
			//1-PROCERGS
			//======================================================================================
			If SubStr(Alltrim(cBuffer),1,2)=="05"
				lAbre:=.T.
			ElseIf lAbre .And. SubStr(Alltrim(cBuffer),1,2)=="15"
				cData:=Substr(cBuffer,AT("#" ,UPPER(cBuffer))+1,8)
				If At("/",cData)>0//Formato:31/12/09
					dData:=CtoD(cData)
				Else//Formato:20091231
					dData:=StoD(cData)
				Endif
			ElseIf lAbre .And. SubStr(Alltrim(cBuffer),1,2)=="35"
				For nCont:=1 To 2
					cBuffer:=Substr(cbuffer,AT("#" ,UPPER(cBuffer))+1,Len(cBuffer)-AT("#" ,UPPER(cBuffer)))
				Next
				cProcesso:=substr(cbuffer,1,AT("#" ,UPPER(cBuffer))-1)
			ElseIf lAbre .And. SubStr(Alltrim(cBuffer),1,2)$"20/40/45/50"
				If SubStr(Alltrim(cBuffer),1,2)=="20"
					cTexto += STR0150 // "ABERTURA DA NOTA: "
					For nCont:=3 To Len(cBuffer)
						IF Substr(cBuffer,nCont,1)=="#"
							cTexto+=Space(1)
						Else
							cTexto+=Substr(cBuffer,nCont,1)
						Endif
					Next
					cTexto+=+CHR(13)+CHR(10)
				ElseIf SubStr(Alltrim(cBuffer),1,2)=="40"
					cTexto += STR0151 // "ADVOGADOS DO PROCESSO: "
					For nCont:=3 To Len(cBuffer)
						If Substr(cBuffer,nCont,1)=="#"
							cTexto+=Space(1)
						Else
							cTexto+=Substr(cBuffer,nCont,1)
						Endif
					Next
					cTexto+=CHR(13)+CHR(10)
				ElseIf SubStr(Alltrim(cBuffer),1,2)=="45"
					cTexto += STR0152 // "PARTES DO PROCESSO: "
					For nCont:=3 To Len(cBuffer)
						If Substr(cBuffer,nCont,1)=="#"
							cTexto+=Space(1)
						Else
							cTexto+=Substr(cBuffer,nCont,1)
						Endif
					Next
					cTexto+=CHR(13)+CHR(10)
					cTexto += STR0153 // "DESCRICAO: "
					cTexto+=CHR(13)+CHR(10)
				Else
					If Alltrim(cBuffer)=="50#"
						lAbre:=.F.
						Aadd(aDadXML,{Alltrim(cCodigo),dData,"",cProcesso,cTexto," "," ",""," ","","","","","","","",""})
						cCodigo 	:= ""
						cData   	:= ""
						dData		:=ctod("//")
						cProcesso 	:= ""
						cTexto  	:= ""
					Else
						For nCont:=3 To Len(cBuffer)
							If Substr(cBuffer,nCont,1)=="#"
								cTexto+=Space(1)
							Else
								cTexto+=Substr(cBuffer,nCont,1)
							Endif
						Next
						cTexto+=CHR(13)+CHR(10)
					Endif
				Endif
			Endif

			FT_FSKIP() //próximo registro no arquivo xml
		EndDo
		FT_FUSE()
	Endif

	Return aDadXML
	//-------------------------------------------------------------------
	/*/{Protheus.doc} JA020DaJus(oXml, cLocaliz)
	Retorna os dados contidos no XML com a formatação da Da-Justi

	@param oXML	 	    Objeto com dados do XML indicado no caminho(cLocaliz)
	@param  cLocaliz  Caminho do arquivo XML

	@Return aDadXML	 	Array com Publicações

	@sample JA020DaJus(oXml)
	@author Clóvis Eduardo Teixeira
	@since 28/11/11
	@version 1.0
	/*/
//-------------------------------------------------------------------
Static Function JA020DaJus(oXml, cLocaliz)
	Local cDiario   := ''
	Local cXML      := ''
	Local aDadXML   := {}
	Local nI

	cXML := MEMOREAD(cLocaliz) 

	if AT("<ROOT>",UPPER(Alltrim(cXML))) > 0

		//<-1 Elemento igual a Object ->
		IF ValType( oXml:_ROOT:_ROW ) == "O"

			//Insere no array
			Aadd(aDadXML,;
			{ Alltrim(oXML:_ROOT:_ROW:_CODIGO:TEXT),;
			DateFormat( oXML:_ROOT:_ROW:_DATA:TEXT),;
			" " ,;
			oXML:_ROOT:_ROW:_PROCESSO:TEXT,;
			oXML:_ROOT:_ROW:_TEXTO:TEXT,;
			" " ,;
			" " ,;
			CtoD("//"),;
			" ",;
			'',;
			oXML:_ROOT:_ROW:_NOME:TEXT,;
			oXML:_ROOT:_ROW:_PAGINA:TEXT, ;
			cDiario,;
			'',;
			oXML:_ROOT:_ROW:_ORGAO:TEXT,;
			oXML:_ROOT:_ROW:_CIDADE:TEXT,;
			oXML:_ROOT:_ROW:_VARA:TEXT		})

		ElseIF ValType( oXml:_ROOT:_ROW ) == "A" // 2 Elementos igual a Array

			nTotal := Len(XMLChildEx( oXml:_ROOT , '_ROW' ))

			ProcRegua(nTotal)

			If nTotal > 0
				For nI = 1 to nTotal

					IncProc(nI)

					//Insere no array
					Aadd(aDadXML,;
					{ Alltrim(oXML:_ROOT:_ROW[nI]:_CODIGO:TEXT),;
					DateFormat( oXML:_ROOT:_ROW[nI]:_DATA:TEXT) ,;
					" ",;
					oXML:_ROOT:_ROW[nI]:_PROCESSO:TEXT,;
					oXML:_ROOT:_ROW[nI]:_TEXTO:TEXT,;
					" ",;
					" ",;
					CtoD("//"),;
					" ",;
					'',;
					oXML:_ROOT:_ROW[nI]:_NOME:TEXT,;
					oXML:_ROOT:_ROW[nI]:_PAGINA:TEXT, ;
					cDiario,;
					'',;
					oXML:_ROOT:_ROW[nI]:_ORGAO:TEXT,;
					oXML:_ROOT:_ROW[nI]:_CIDADE:TEXT,;
					oXML:_ROOT:_ROW[nI]:_VARA:TEXT ;
					})
				Next
			Endif
		EndIf
	Endif

Return aDadXML

//-------------------------------------------------------------------
/*/{Protheus.doc} JA020Desta
Retorna os dados contidos no XML com a formatação da Destaque

@param oXML	 	    Objeto com dados do XML indicado no caminho(cLocaliz)
@param  cLocaliz  Caminho do arquivo XML

@Return aDadXML	 	Array com Publicações

@sample JA020Desta(oXml)
@author Clóvis Eduardo Teixeira
@since 28/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA020Desta(oXml, cLocaliz)
	Local cCidade   := ''
	Local cCodigo   := ''
	Local cData     := ''
	Local cNome     := ''
	Local cOrgao    := ''
	Local cPagina   := ''
	Local cProcesso := ''
	Local cTexto    := ''
	Local cVara     := ''
	Local cCodRel   := ''
	Local cDiario   := ''
	Local cObs      := ''
	Local cXML      := ''
	Local dData	    := CtoD("//")
	Local aDadXML   := {}
	Local nTotal    := 0
	Local nI

	cXML := MEMOREAD(cLocaliz)
	if AT("<PUBLICACAO>",UPPER(Alltrim(cXML))) > 0

		If ValType(oXml:_NEWDATASET:_PUBLICACAO) == "A"
			nTotal:= Len(oXml:_NEWDATASET:_PUBLICACAO)

			ProcRegua(nTotal)

			For nI := 1 to nTotal
				IncProc(nI)
				cCodigo   := oXml:_NEWDATASET:_PUBLICACAO[nI]:_CODIGO:TEXT
				cData     := oXml:_NEWDATASET:_PUBLICACAO[nI]:_DATAPUBLICACAO:TEXT
				cCodRel   := oXml:_NEWDATASET:_PUBLICACAO[nI]:_CODIGORELACIONAL:TEXT
				cNome     := oXml:_NEWDATASET:_PUBLICACAO[nI]:_NOME:TEXT
				cProcesso := oXml:_NEWDATASET:_PUBLICACAO[nI]:_PROCESSO:TEXT
				cPagina   := oXml:_NEWDATASET:_PUBLICACAO[nI]:_PAGINA:TEXT
				cDiario   := oXml:_NEWDATASET:_PUBLICACAO[nI]:_DIARIO:TEXT
				cObs      := oXml:_NEWDATASET:_PUBLICACAO[nI]:_OBS:TEXT
				cTexto    := oXml:_NEWDATASET:_PUBLICACAO[nI]:_TEXTO:TEXT

				If At("/",cData)>0
					dData:= cToD(cData)
				Else
					dData:= sToD(cData)
				Endif

				Aadd(aDadXML,{Alltrim(cCodigo),dData," ",cProcesso,cTexto," "," ",CtoD("//")," ",cCodRel,cNome,cPagina,cDiario,cObs,cOrgao,cCidade,cVara})
			Next
		Else
			cCodigo   := oXml:_NEWDATASET:_PUBLICACAO:_CODIGO:TEXT
			cData     := oXml:_NEWDATASET:_PUBLICACAO:_DATAPUBLICACAO:TEXT
			cCodRel   := oXml:_NEWDATASET:_PUBLICACAO:_CODIGORELACIONAL:TEXT
			cNome     := oXml:_NEWDATASET:_PUBLICACAO:_NOME:TEXT
			cProcesso := oXml:_NEWDATASET:_PUBLICACAO:_PROCESSO:TEXT
			cPagina   := oXml:_NEWDATASET:_PUBLICACAO:_PAGINA:TEXT
			cDiario   := oXml:_NEWDATASET:_PUBLICACAO:_DIARIO:TEXT
			cObs      := oXml:_NEWDATASET:_PUBLICACAO:_OBS:TEXT
			cTexto    := oXml:_NEWDATASET:_PUBLICACAO:_TEXTO:TEXT

			If At("/",cData)>0
				dData:= cToD(cData)
			Else
				dData:= sToD(cData)
			Endif

			Aadd(aDadXML,{Alltrim(cCodigo),dData," ",cProcesso,cTexto," "," ",CtoD("//")," ",cCodRel,cNome,cPagina,cDiario,cObs,cOrgao,cCidade,cVara})
		EndIf

	Endif

Return aDadXML

//-------------------------------------------------------------------
/*/{Protheus.doc} JA020UltXML
Retorna o código do último XML

@Return cCodUlt	 	Código do último XML

@sample JA020UltXML()

@author Clóvis Eduardo Teixeira
@since 28/08/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA020UltXML()
	Local cAliasQry := GetNextAlias()
	Local cCodUlt   := ''

	BeginSql Alias cAliasQry

	SELECT MAX(NQZ_COD) NQZ_COD
	FROM %Table:NQZ% NQZ
	WHERE NQZ.NQZ_FILIAL =  %xFilial:NQZ%
	AND NQZ.%NotDel%

	EndSql

	dbSelectArea(cAliasQry)
	dbGoTop()

	If !(cAliasQry)->( EOF())
		cCodUlt := (cAliasQry)->NQZ_COD
	End

	(cAliasQry)->(dbCloseArea())

Return cCodUlt

//-------------------------------------------------------------------
/*/{Protheus.doc} J20MskPro
Função para alterar a mascara do numero do processo
caso exista,

@param cProcesso Indica o número do processo a ser tratado

@return cNum      Indica o número do processo já tratado

@author Rafael Rezende Costa
@since 19/11/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J20MskPro(cProcesso)
	Local cNum := cProcesso
	Local aVer := {"ª","º",")", "(","\", "/","_","-",".","," }
	Local nY := 0

	For nY := 1 to LEN(aVer)
		cNum := STRTRAN(cNum, aVer[nY],'')
	Next nY

Return cNum

//-------------------------------------------------------------------
/*/{Protheus.doc} J20SqlNuq
Função para selecionar os registros da NUQ necessários para
analise com xml.

@param cNumProc Indica o número do processo para busca de dados

@Return lRet Indica se encontrou e posicionou no processo

@author Rafael Rezende Costa
@since 21/11/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J20SqlNuq(cNumProc)
	Local lRet     := .F.
	Local cSql     := ''
	Local cTmpProc := ''
	Local nRecno   := 0
	Local cLista
	Local aFiliais := {} //Filiais do usuário logado
	Local cFiliais := ''
	Local nCont    := 0

	Default cNumProc := ''

	If !EMPTY(cNumProc)

		aFiliais := FWEmpLoad()

		For nCont := 1 To Len(aFiliais)
			cFiliais := cFiliais + "'" + aFiliais[nCont][3] + "'" + ","
		Next nCont

		cFiliais := SUBSTR(cFiliais, 1, Len(cFiliais)-1)

		cTmpProc:= Alltrim(cNumProc)		// Numero do processo

		cSql := "SELECT MIN(R_E_C_N_O_) REC"
		cSql += "  FROM "+RetSqlName("NUQ")+" NUQ " + CRLF
		//cSql += " WHERE NUQ_FILIAL = '"+ xFilial("NUQ")+"'"
		cSql += " WHERE NUQ_FILIAL IN( "+ cFiliais+")"

		cSql += "  AND NUQ.D_E_L_E_T_ = ' ' "

		If 'MSSQL' $ Upper(TcGetDb())	// Se o banco de dados do cliente for MSSQL
			cSql += "  AND RTRIM(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(NUQ.NUQ_NUMPRO,'-','###'),'/','###'),',','###'),'.','###'),'_','###'),'\','###'),'º','###'),'ª','###')) = '"+ cTmpProc + "'"
		Else
			/* Demais banco de dados */
			cSql += "  AND TRIM(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(NUQ.NUQ_NUMPRO,'-','###'),'/','###'),',','###'),'.','###'),'_','###'),'\','###'),'º','###'),'ª','###')) = '"+ cTmpProc + "'"
		EndIf

		cSQL := ChangeQuery(cSQL)
		cSQL := StrTran( cSQL, "'###'", "''" )

		cLista  := GetNextAlias()
		dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cLista, .T., .F.)

		nRecno	:= (cLista)->REC

		If !EMPTY(nRecno)
			lRet := .T.
			NUQ->(DBGoTo(nRecno))
		EndIf

		(cLista)->( dbcloseArea() )
	EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J20NuqDup
Função para selecionar os registros da NUQ necessários para
analise com xml.

@param cNumProc Indica o número do processo para busca de dados

@return nRet Indica número de processos duplicados
@return aDup Dados dos processos duplicados

@author Rafael Rezende Costa
@since 21/11/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J20NuqDup(cNumProc)
	Local nRet 	   := 0
	Local cSql	   := ''
	Local cTmpProc := ''
	Local cLista   := GetNextAlias()
	Local aDup     := {}
	Local aFiliais := {} //Filiais do usuário logado
	Local cFiliais := ''
	Local nI       := 0

	Default cNumProc := ''

	aFiliais  := FWEmpLoad()

	For nI := 1 To Len(aFiliais)
		cFiliais := (cFiliais + "'" + aFiliais[nI][3] + "'" + ",")
	Next nI

	cFiliais := UPPER(SUBSTR(cFiliais, 1, Len(cFiliais)-1))

	If !EMPTY(cNumProc)
		cTmpProc:= Alltrim(cNumProc)		// Numero do processo

		cSQL := "SELECT NUQ_CAJURI CAJURI, NUQ_NUMPRO NUMPRO, NUQ_FILIAL"
		cSql += "  FROM "+RetSqlName("NUQ")+" NUQ " + CRLF
		cSql += " WHERE NUQ.NUQ_FILIAL IN ("+cFiliais+")"
		cSql += "   AND NUQ.D_E_L_E_T_ = ' ' "
		cSQL += "   AND NUQ.NUQ_INSTAN = '1' "
		cSql += "   AND REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(NUQ.NUQ_NUMPRO,'-','###'),'/','###'),',','###'),'.','###'),'_','###'),'\','###'),'º','###'),'ª','###') = '"+ cTmpProc + "'"

		cSQL := ChangeQuery(cSQL)
		cSQL := StrTran( cSQL, "'###'", "''" )

		dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cLista, .T., .F.)

		If !(cLista)->( EOF() )
			While !(cLista)->( EOF() )
				aAdd(aDup, { (cLista)->CAJURI, (cLista)->NUMPRO,  (cLista)->NUQ_FILIAL  } )
				nRet++
				(cLista)->( dbSkip() )
			End
		EndIf

		(cLista)->( dbcloseArea() )
	EndIF

	aSize(aFiliais,0)

Return {nRet, aDup}
//-------------------------------------------------------------------
/*/{Protheus.doc} DateFormat

Função para correção da data do XML

@author Rafael Rezende Costa
@since 30/04/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static function DateFormat(cString)
	local aDate := {}

	aDate := StrTokArr(cString, '-')

	If Len(aDate) = 3
		cString := aDate[3] +'/' + aDate[2] + '/' + aDate[1]
	endif

Return CtoD(cString)

//-------------------------------------------------------------------
/*/{Protheus.doc} Set020lMsg
Indica se será exibida mensagem da validação da rotina de andamentos

@param lExibe Indica se será exibida mensagem de validação da rotina
de andamentos.

@author Jorge Luis Branco Martins Junior
@since 12/05/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function Set020lMsg(lExibe)
	lMsg := lExibe
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J020FilAsj
Retorna os assunto jurídicos que estão no filtro.

@param cClien Indica o cliente para filtro
@param cLoja  Indica a loja para filtro
@param cArea  Indica o área para filtro

@Return cCajuri Retorna assuntos jurídicos que foram filtrados

@author Jorge Luis Branco Martins Junior
@since 24/05/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J020FilAsj(cClien, cLoja, cArea)
	Local cCajuri := ""
	Local cQuery  := ""
	Local nI      := 0
	Local cAlias  := GetNextAlias()

	cQuery += "SELECT NSZ_COD CAJURI "
	cQuery += " FROM "+RetSqlName("NSZ")+" NSZ "
	cQuery += " WHERE NSZ.D_E_L_E_T_ = ' '"
	cQuery += "   AND NSZ_FILIAL = '"+xFilial("NSZ")+"'"
	If !Empty(Alltrim(cClien)) .And. !Empty(AllTrim(cLoja))
		cQuery += " AND NSZ.NSZ_CCLIEN = '" + cClien + "' AND NSZ.NSZ_LCLIEN = '" + cLoja + "'
	EndIf
	If !Empty(AllTrim(cArea))
		cQuery += " AND NSZ.NSZ_CAREAJ = '" + cArea + "'"
	EndIf

	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	If !(cAlias)->( EOF() )
		cCajuri := "{"
		While !(cAlias)->( EOF() )
			If nI == 0
				cCajuri += "'" + (cAlias)->CAJURI + "'"
				nI++
			Else
				cCajuri += ",'" + (cAlias)->CAJURI + "'"
			EndIf
			(cAlias)->( dbSkip() )
		End
		cCajuri += "}"
	EndIf

	(cAlias)->( dbcloseArea() )

Return cCajuri

//-------------------------------------------------------------------
/*/{Protheus.doc} J020TeorPb
Retorna uma mensagem caso a palavra não exista no cadastro e limpa o
filtro.

@Param  nMsg   1 = Irá emitir mensagem.

@Return cChave Retorna palavra-chave ou valor em branco caso não
exista palavra no cadastro.

@author Jorge Luis Branco Martins Junior
@since 30/05/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function J020TeorPb(nMsg)
	Local cChave   := ""
	Local cPalavra := IIF(lXml, MV_PAR02, MV_PAR03)
	Default nMsg   := 0

	cChave := AllTrim(JurGetDados("NS8",2,XFILIAL("NS8")+cPalavra, "NS8_DESCHV"))

	If Empty(AllTrim(cChave)) .And. nMsg == 1
		MsgAlert(STR0163)//"Palavra não existe no cadastro de palavra-chave, portanto esse filtro será desconsiderado."
	EndIf

Return cChave

//-------------------------------------------------------------------
/*/{Protheus.doc} J20Upd78
Verifica a existência da pergunta JURA020A que faz parte do update 78
de integração Kurier, pois como a tela foi refeita não foi possível apenas
fazer a proteção. Caso não exista a pergunta, é emitida mensagem orientando
o usuário a baixá-lo e aplicá-lo.

@author Cristina Cintra
@since 05/11/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J20Upd78()
	Local aArea     := GetArea()
	Local aAreaSX1  := SX1->( GetArea() )
	Local lRet      := .F.

	SX1->( dbSetOrder( 1 ) )
	If SX1->( dbSeek("JURA020A") )
		lRet := .T.
	EndIf

	RestArea(aAreaSX1)
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JU020CAS
Filtra a consulta padrão de caso conforme o cliente
Uso na pesquisa de processo da tela importação de publicações
@Return lRet	.T./.F. As informações são válidas ou não
@author Clóvis Eduardo Teixeira
@since 19/08/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU020CAS()
	Local cRet := "@#@#"

	If !(Empty(cClient) .And. Empty(cLoja))
		cRet := "@#NVE->NVE_CCLIEN == '"+AllTrim(cClient)+"' .AND. NVE->NVE_LCLIEN == '"+AllTrim(cLoja)+"'@#"
	EndIF

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JU020NQC
Filtra consulta padrão de localização de 2. nivel conforme comarca
@Return cRet	 	Comando para filtro
@sample @#JURA95NQC()
@author Clóvis Eduardo Teixeira
@since 28/08/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU020NQC()
	Local cRet := "@#@#"

	If !Empty(cComarca)
		cRet := "@#NQC->NQC_CCOMAR == '"+AllTrim(cComarca)+"'@#"
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JU020NQE
Filtra consulta padrão de localização de 3. nivel conforme localização de 2. nivel
@Return cRet	 	Comando para filtro
@sample #JURA95NQE()
@author Clóvis Eduardo Teixeira
@since 28/08/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU020NQE()
	Local cRet := "@#@#"

	If !Empty(cForo)
		cRet := "@#NQE->NQE_CLOC2N == '"+AllTrim(cForo)+"'@#"
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J20Filtrar
Permite que o usuário escolha mais de uma palavra chave do cadastro da NS8
e permite que o usuário digite palavras separadas por vírgula (,).

@author Antonio C Ferreira
@since 09/03/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J20Filtrar(oView)

	Local aArea          := GetArea()
	Local lRet           := .F.
	Local oDlg           := Nil
	Local cTitulo        := STR0172     //"Filtro de Justificativas"
	Local aHeader        := {}
	Local oCheck         := LoadBitmap( GetResources(), "CHECKED" )      // Legends : CHECKED  / LBOK  /LBTIK
	Local oNoCheck       := LoadBitmap( GetResources(), "UNCHECKED" )    // Legends : UNCHECKED /LBNO
	Local oFWLayer       := nil
	Local oPnlACima      := nil
	Local oPnlMeio       := nil
	Local oPnlABaixo     := nil
	Local oPalavraChaves := nil
	Local cCodPalavra    := If(lXml, Alltrim(MV_PAR01), "")
	Local cChave         := ""
	Local lPalavras      := .F.

	If  !( Empty(cCodPalavra) )
		cChave := AllTrim(JurGetDados("NS8",1,xFilial("NS8")+cCodPalavra, "NS8_DESCHV"))
	EndIf

	//------------------------------ aHeader ------------------------------

	aHeader  := {"", STR0157}

	//----------------------------- aPalavra -----------------------------

	DbSelectArea("NS8")  //Palavra-Chave
	DbSetOrder(2) //NS8_FILIAL+NS8_DESCHV
	DbGoTop()

	aPalavras      := {}  //Variavel estatica - Zera para obter dados novos do cadastro de palavras-chaves.

	Do  While !( Eof() )
		If  !( Empty(NS8_DESCHV) )
			aadd(aPalavras, {!Empty(cChave) .And. (Alltrim(NS8_DESCHV) == cChave), NS8_DESCHV})
			lPalavras := .T.
		EndIf

		DbSkip()
	EndDo

	If  !( lPalavras )

		aadd(aPalavras, {.F., STR0179})  //"[Nenhuma palavra chave cadastrada!]"

	EndIf

	//+-----------------------------------------------+
	//| Monta a tela para usuario visualizar consulta |
	//+-----------------------------------------------+
	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 6,6 TO 500,550 PIXEL

	oFWLayer := FWLayer():New()
	oFWLayer:Init(oDlg, .F., .F.)

	// Painel Superior
	oFWLayer:AddLine('ACIMA', 50, .F.)
	oFWLayer:AddCollumn('ALL', 100, .T., 'ACIMA')
	oPnlACima := oFWLayer:GetColPanel( 'ALL', 'ACIMA' )

	// Painel Intermediario
	oFWLayer:AddLine('MEIO', 30, .F. )
	oFWLayer:AddCollumn('ALL' , 100, .T., 'MEIO')
	oPanelMeio := oFWLayer:GetColPanel('ALL' , 'MEIO')

	// Painel Resultado
	oFWLayer:AddLine('RESULTADO', 06, .F. )
	oFWLayer:AddCollumn('ALL' , 100, .T., 'RESULTADO')
	oPanelResultado := oFWLayer:GetColPanel('ALL' , 'RESULTADO')

	// Painel Inferior
	oFWLayer:AddLine('ABAIXO', 14, .F. )
	oFWLayer:AddCollumn('ALL' , 100, .T., 'ABAIXO')
	oPanelABaixo := oFWLayer:GetColPanel('ALL' , 'ABAIXO')

	//------------------------- ACima -------------------------------------------------------------------------------------------------

	@ 005,005 Say STR0173 Size 200,008 Color CLR_BLUE PIXEL OF oPnlACima   //"DOIS CLIQUES PARA SELECIONAR A PALAVRA-CHAVE:"

	oListBox1 := TwBrowse():New(015,3,Int(oPnlACima:nWidth/2.05),Int(oPnlACima:nHeight/2.4),,aHeader,,oPnlACima,,,,,,,,,,,,.T.,,.T.,,.F.,,,)
	oListBox1:SetArray( aPalavras )
	oListBox1:bLine := {|| {If(aPalavras[oListBox1:nAt,1], oCheck , oNoCheck ), aPalavras[oListBox1:nAt,2]}}
	If  lPalavras
		oListBox1:BLDblClick := {|| aPalavras[ oListBox1:nAt , 1 ] := !aPalavras[ oListBox1:nAt , 1 ] , oListBox1:Refresh()}
	EndIf

	//------------------------- Meio -------------------------------------------------------------------------------------------------------

	@ 005,005 Say STR0174 Size 200,008 Color CLR_BLUE PIXEL OF oPanelMeio    //"DIGITE AS PALAVRAS-CHAVES SEPARADAS POR VÍRGULA:"
	@ 015,003 Get oPalavraChaves Var cPalavraChaves Memo Size Int(oPanelMeio:nWidth/2.05),Int(oPanelMeio:nHeight/2.6) Pixel Of oPanelMeio

	//------------------------- Resultado --------------------------------------------------------------------------------------------------

	@ 005,005 Say STR0175 Size 080,008 Color CLR_BLUE PIXEL OF oPanelResultado   //"Resultado do teste de filtragem:"
	@ 005,083 Say oSay Prompt "0000" Picture "9999"  Size 080,008 Color CLR_RED  PIXEL OF oPanelResultado

	//------------------------- ABaixo -----------------------------------------------------------------------------------------------------

	@ 005,120 Button STR0176      Size 037,012 	PIXEL OF oPanelABaixo ACTION ( J20TstFiltro(aPalavras, cPalavraChaves, @oDlg, @oSay) )  //"Testar"
	@ 005,170 Button STR0177      Size 037,012 	PIXEL OF oPanelABaixo ACTION ( (J20ProcFiltro(oView, cChave), oDlg:End()) )  //"Filtrar"
	@ 005,220 Button STR0178      Size 037,012 	PIXEL OF oPanelABaixo ACTION oDlg:End()  //"Cancelar"

	ACTIVATE MSDIALOG oDlg CENTER

	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J20TstFiltro
Verifica a quantidade de registros filtrados atraves das palavras chaves
escolhidas e digitadas pelo usuário.

@author Antonio C Ferreira
@since 10/03/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J20TstFiltro(aPalavras, cPalavraChaves, oDlg, oSay)

	Local aArea      := GetArea()
	Local cCodDoc    := If(lXml, MV_PAR02, "")
	Local cLikeSQL   := J20LikeSQL(aPalavras, cPalavraChaves)
	Local cQuery     := "Select Count(*) As NRegs From " + RetSqlName("NR0") + " Where "
	Local cAlias     := GetNextAlias()

	Begin Sequence

		If  Empty(cLikeSQL)
			MsgAlert(STR0170) //"Nenhuma palavra-chave selecionada ou digitada!"
			Break
		EndIf

		If  !( Empty(cCodDoc) )
			cQuery += " NR0_CODIMP = " + ValToSQL(cCodDoc) + " And "
		EndIf

		cQuery += cLikeSQL

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cQuery ) , cAlias, .T., .F.)

		oSay:cCaption := StrZero((cAlias)->NRegs,4)

		dbCloseArea()

		oDlg:Refresh()

		MsgAlert(STR0171 + oSay:cCaption) //"Total de registros filtrados: "

	End Sequence

	RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} J20LikeSQL
Separa as palavras chaves e monta a condicao SQL com like de cada palavra.

@author Antonio C Ferreira
@since 10/03/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J20LikeSQL(aPalavras, cPalavraChaves)

	Local nA          := 0
	Local nB          := 0
	Local cLikeSQL    := ""
	Local cPalavra    := If(lXml, MV_PAR01, "")
	Local aDados      := &('{"' + StrTran(cPalavraChaves,',','","') + '"}')
	Local cCodPalavra := If(lXml, Alltrim(MV_PAR01), "")
	Local cChave      := ""

	If  !( Empty(cCodPalavra) )
		cChave := AllTrim(JurGetDados("NS8",1,xFilial("NS8")+cCodPalavra, "NS8_DESCHV"))
	EndIf

	For nA := 1 to Len(aPalavras)
		If  aPalavras[nA][1]
			aadd(aDados, aPalavras[nA][2])
		EndIf
	Next nA

	If  !( Empty(cChave) )
		aadd(aDados, cChave)
	EndIf

	For nA := 1 to Len(aDados)
		If  !( Empty(aDados[nA]) )
			cLikeSQL += If(++nB > 1, ' And ', '') + "NR0_TEORPB Like '%" + Alltrim(aDados[nA]) + "%'"
		EndIf
	Next nA

Return cLikeSQL

//-------------------------------------------------------------------
/*/{Protheus.doc} J020CodSeq
Filtra pela palavra chave e retorna todos os processos filtrados.

@author Antonio C Ferreira
@since 11/03/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function J020CodSeq(lProcessa)

	Local aArea      := GetArea()
	Local cCodDoc    := If(lXml, MV_PAR02, "")
	Local cLikeSQL   := J20LikeSQL(aPalavras, cPalavraChaves)  //Variaveis estaticas
	Local cQuery     := 'Select NR0_CODSEQ From ' + RetSqlName('NR0') + ' Where '
	Local cAlias     := GetNextAlias()
	Local cProcs     := ""

	Begin Sequence

		If  Empty(cLikeSQL) .Or. !( lProcessa )
			Break  //Nenhuma palavra selecionada ou executando pela segunda vez.
		EndIf

		cProcessos := "" //Variavel estatica - Zera quando for processar pela primeira vez

		If  !( Empty(cCodDoc) )
			cQuery += ' NR0_CODIMP = ' + ValToSQL(cCodDoc) + ' And '
		EndIf

		cQuery += cLikeSQL

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cQuery ) , cAlias, .T., .F.)

		dbSelectArea(cAlias)

		Do  While !( Eof() )

			If  !(Alltrim(NR0_CODSEQ) $ cProcs)
				cProcs += "'" + NR0_CODSEQ + "',"
			EndIf

			DbSkip()
		EndDo

		If  !( Empty(cProcs) )
			cProcs     := Left(cProcs, Len(cProcs)-1)  //Retira a ultima virgula
			cProcessos := "{" + cProcs + "}"           //monta o vetor caractere para enviar para a grid do MVC.
		EndIf

		dbCloseArea()

	End Sequence

	RestArea(aArea)

Return cProcessos

//-------------------------------------------------------------------
/*/{Protheus.doc} J20ProcFiltro
Executa o refresh da tela para aplicar o filtro das justificativas.

@author Antonio C Ferreira
@since 10/03/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J20ProcFiltro(oView, cChave)

	Local nA         := 0
	Local oModel     := FWModelActive()
	Local cDetail    := J20GetModel(oView:GetFolderActive('FOLDER_01',2)[1])

	If  !( Empty(cChave) )
		For nA := 1 to Len(aPalavras)
			If  (Alltrim(aPalavras[nA][2]) == cChave)
				If  !( aPalavras[nA][1] )
					MV_PAR01 := ""  //A partir deste momento o controle sai do parametro e passa para a tela de filtragem.
				EndIf
				Exit
			EndIf
		Next nA
	EndIf

	oModel:Deactivate()
	dbSelectArea( 'NR0' )
	oModel:Activate()
	oView:Refresh()
	TeorRefresh(,oView, , cDetail)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JCall182
Função que chama a JURA182.

@author André Spirigoni Pinto
@since 01/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCall182(oView)
	Local cAceAnt  := AcBrowse
	Local cFunName := FunName()
	Local oModel     := FwModelActive(,.T.)
	Local cDetail    := J20GetModel(oView:GetFolderActive('FOLDER_01',2)[1])

	// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA100 inserida no XNU.
	AcBrowse := Replicate("x",10)
	SetFunName( 'JURA182' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA182

	JURA182()

	SetFunName( cFunName )
	AcBrowse := cAceAnt

	FwModelActive(oModel)
	oModel:Deactivate()
	dbSelectArea( 'NR0' )
	oModel:Activate()
	oView:Refresh()
	TeorRefresh(,oView, , cDetail)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JU020NQE
Função para verificar se o arquivo de XML já tenha sido carregado e importado
anteriormente.

@Return lExist 	 Retorna se o nome do arquivo já tenha sido importado
Se não encontrar o arquivo retorna falso;
caso já exista retorna true

@author Rafael Rezende Costa
@since 30/04/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function ExistNQZ(oModel)
	Local lExist	:= .F.
	Local cLocaliz	:= AllTrim(oModel:GetValue("NR0MASTER","NR0__PCAM"))
	Local cTipo		:= SubStr(oModel:GetValue("NR0MASTER","NR0__TPARQ"),1,1)
	Local cNomArq	:= ''

	If !Empty(cLocaliz)
		cNomArq	:= SubStr( cLocaliz, RAT( "\" , cLocaliz) +1) // Nome do arquivo

		If !EMPTY(cTipo) .AND. ( "XML" $ UPPER(cNomArq) .Or. "TXT" $ UPPER(cNomArq) )
			DbSelectArea("NQZ")
			NQZ->(DbSetOrder(2))  //NQZ_FILIAL+NQZ_COD
			NQZ->(DbGoTop())

			If NQZ->( DbSeek( xFilial("NQZ") + AVKEY(Alltrim(cTipo), "NQZ_TIPARQ") + AVKEY(UPPER(cNomArq),"NQZ_NOMARQ")))
				lExist := .T.
			EndIf

			If lExist
				MsgAlert( STR0047 + ' '+STR0051 , STR0053)// "Arquivo" + ' ' + "Importado anteriormente."
			EndIF
		EndIF
	EndIf

Return lExist


//-------------------------------------------------------------------
/*/{Protheus.doc} J20Marcar(oView, oBotao)
Menu da rotina para marcar todos os registros do Grid.

@Param  oView  Objeto da View
@Param  oBotao Objeto do AddUserButon

@Return Nil

@author Luciano Pereira dos Santos
@since 19/12/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20Marcar(oView, oBotao)
Local oMenuAnexo  := Nil
Local oMenuItem   := {}

oMenu := MenuBegin(,,,, .T.,,oBotao, )
aAdd( oMenuItem, MenuAddItem( STR0199,,, .T.,,,, oMenuAnexo, {|| J20MarcarP(oView, '1') } ,,,,, {||.T.} )) // "Marcar Todos"
aAdd( oMenuItem, MenuAddItem( STR0200,,, .T.,,,, oMenuAnexo, {|| J20MarcarP(oView, '2') } ,,,,, {||.T.} )) // "Desmarcar Todos"
aAdd( oMenuItem, MenuAddItem( STR0201,,, .T.,,,, oMenuAnexo, {|| J20MarcarP(oView, '3') } ,,,,, {||.T.} )) // "Inverter Seleção"
MenuEnd()

oMenu:Activate( 10, 10, oBotao )

Return .F.


//-------------------------------------------------------------------
/*/{Protheus.doc} J20MarcarP(oView, cOpcao)
Rotina para marcar todos os registros do Grid.

@Param  oView  Objeto da View
@Param  cOpcao  '1'- Marca; '2'- Desmarca; '3'-Inverte

@Return lRet  .T. se conseguiu marcar os itens esperados

@author Luciano Pereira dos Santos
@since 19/12/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function J20MarcarP(oView, cOpcao)
Local lRet      := .T.
Local lMarca    := .T.
Local oModel    := oView:GetModel()
Local oModelNR0 := Nil
Local cAba      := oView:GetFolderActive("FOLDER_01", 2)[2]
Local cModelId  := ""
Local nI        := 0
Local nNR0Line  := 0

Do Case
	Case cAba == STR0137 //"Publicações localizadas"
		cModelId := "NR0DETAIL1"
	Case cAba == STR0138 //"Publicações não localizadas"
		cModelId := "NR0DETAIL3"
	Case cAba == STR0139 //"Processos duplicados"
		cModelId := "NR0DETAIL2"
	Case cAba == STR0140 //"Publicações excluídas"
		cModelId := "NR0DETAIL4"
	Case cAba == STR0141 ////"Publicações prováveis"
		cModelId := "NR0DETAIL6"
End Case

If !Empty(cModelId)
	oModelNR0 := oModel:GetModel(cModelId)
	nNR0Line  := oModelNR0:GetLine()
	If !oModelNR0:IsEmpty()
		For nI := 1 to oModelNR0:GetQtdLine()
			oModelNR0:Goline(nI)
			If cOpcao == '1'
				lMarca := .T.
			ElseIf cOpcao == '2'
				lMarca := .F.
			ElseIf cOpcao == '3'
				lMarca := !oModelNR0:GetValue("NR0__TICK")
			EndIf

			If !(lRet := oModelNR0:SetValue("NR0__TICK", lMarca))
				Exit
			EndIf
		Next nI
		oModelNR0:Goline(nNR0Line)
		oView:Refresh(cModelId)
	EndIf
EndIf

Return lRet



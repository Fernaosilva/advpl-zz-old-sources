#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFES002 

Função que le os dados do txt e permite ao usuario fazer uma leitura e ate importação dos mesmos

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
User Function GFES002()
	Local oDlg      := Nil
	Local cSenhaImp := Space(100)

	Private lAbriuSM0 := .F.

	// Abertura de ambiente só pode ser executada se o programa não for acessado pelo GFE/Protheus
	If Select("SM0") <= 0 
		OpenSM0()

		dbSelectArea( "SM0" )
		dbGoTop()

		RpcSetType( 3 )
		RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )
		lClearEnv := .T.
		lAbriuSM0 := .T.
	EndIf

	DEFINE MSDIALOG oDlg TITLE 'Digite a Senha' From 10,0 To 15,50 OF oMainWnd

		@05,05 MSGET oGet VAR cSenhaImp SIZE 190,12 OF oDlg WHEN .T. PICTURE "@!" PIXEL

		oButtonOK   := tButton():New(25,5,'OK',oDlg,{|| Iif(GFESSenha(cSenhaImp) == .T.,oDlg:End(),nil)},25,10,,,,.T.)
		oButtonCanc := tButton():New(25,35,'Cancelar',oDlg,{||(oDlg:End())},25,10,,,,.T.)

	ACTIVATE MSDIALOG oDlg

Return .T.

//---------------------------------------------------------------------

Function GFESSenha(cSenhaImp)

	If AllTrim(Upper(cSenhaImp)) == AllTrim(Upper(SuperGetMV("MV_SENHA",.F.,"ATENDIMENTOTOTVS")))
		GFES0021()
	Else
		MsgStop("Senha incorreta!")
		Return .F.
	EndIf

Return .T.

//-----------------------------------------------------------------
Function GFES0021()
Local cValAnt := ""
Local cArqLog := ""

//Define a tela
Define MsDialog oDlgPrin Title "Informe o diretorio do arquivo..." FROM 200,200 TO 18,770 PIXEL

//Painel dos botões
oPanel := tPanel():New(23,0,,oDlgPrin,,,,,RGB( 215, 215, 215 ),300,14,.F.,.F.)

//Diretorio de exportação
@ 09 , 10  Say "Arquivo:"  COLOR CLR_BLACK Pixel of oDlgPrin SIZE 40,8
@ 07 , 35  Get   oGet     Var cArqLog SIZE 200,7 Pixel OF oDlgPrin
oButtonOK :=tButton():New( 07 , 238 ,"Browse",oDlgPrin,{|| cValAnt := ArquivoDir() , If(!Empty(cValAnt), cArqLog := cValAnt, "")},25,10,,,,.T.) //"Browser" ### "Diretórios"

oGet:bChange   := {||}

@ 02 , 170 BUTTON "Ok"       SIZE 50,10 Pixel OF oPanel ACTION Processa( {|| IIf(GFES002A( cValAnt ) == .T. , oDlgTab:End() , Nil ) }, "Aguarde...", "Lendo arquivo informado...",.F.)
@ 02 , 230 BUTTON "Cancelar" SIZE 50,10 Pixel OF oPanel ACTION oDlgPrin:End()

ACTIVATE MSDIALOG oDlgPrin CENTERED

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFES002A

Função que monta a tela

@ Param - cValAnt -> Diretorio do log

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GFES002A( cValAnt )
	Local oDlg                                      // Janela Principal
	Local aSize        := MsAdvSize()               // Dimensionamento/Posicionamento
	Local windowHeight := (aSize[6] - aSize[7]) / 2 // Altura da janela
	Local aNewButton   := {}                        // Novos botões

	// Definição dos Gris
	Private oGetTab // GetDados da tabela de Frete
	Private oGetChv // GetDados da tabela de Negociação
	Private oGetDds // GetDados da tabela de Rotas

	// Definição das temp-tables
	Private  aHeadTab := {} // Header da temp-table de Tabela
	Private  aHeadChv := {} // Header da temp-table da Chave
	Private  aHeadDds := {} // Header da temp-table de

	// aCols das temp-tables
	Private aColsTab  := {} // Cols da temp-table de Negociação
	Private aColsChv  := {} // Cols da temp-table de Negociação
	Private aColsDds  := {} // Cols da temp-table de Rotas

	Private aIndex    := {}

	Private cTexto    := ""
	
	Private lClear    := .F.

	If Empty( cValAnt )
		Alert("Nenhum arquivo foi informado!!!")
		Return .F.
	EndIf

	//Importação de parâmetros
	If At("PAR",cValAnt) > 0
		MsgInfo( "Na versão 12 do Protheus não é mais possível realizar gravação no dicionário de dados (SX6)." )
		Return
	EndIf


	aHeadTab  := DefTab()    // Definição da Temp-table Tabela de Frete
	aHeadChv  := DefTabChv() // Definição da Temp-table Negociação
	aHeadDds  := DefTabDds() // Definição da Temp-table Rotas

	Define MsDialog oDlg Title "" From aSize[7],00 To aSize[6],aSize[5] Pixel

	//Cria os painéis
	oPanelTop := tPanel():New(0,0,"",oDlg,,,,,,00,70)
	oPanelTop:align:= CONTROL_ALIGN_TOP

	//Painel principal
	oPanelMain := tPanel():New(0,0,"",oDlg,,,,,,00,30)
	oPanelMain:align:= CONTROL_ALIGN_ALLCLIENT

	//Painel das tabelas
	oPanelTab := tPanel():New(0,0,"",oPanelMain,,,,,,00, (windowHeight / 4) + 10)
	oPanelTab:align:= CONTROL_ALIGN_TOP

	//Painel da chave das tabelas
		oPanelCha := tPanel():New(0,0,"",oPanelMain,,,,,,00, 00)
		oPanelCha:align:= CONTROL_ALIGN_ALLCLIENT

		//Painel dos dados da tabela
		oPanelDados := tPanel():New(0,0,"",oPanelMain,,,,,,00, (windowHeight / 4) + 40,)
		oPanelDados:align:= CONTROL_ALIGN_BOTTOM

		// Grid Tabela de Fretes
		oGetTab := MsNewGetDados():New( 005, 005, 120, 265,,,,,,,,,,, oPanelTab  , aHeadTab , )
		oGetTab:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oGetTab:oBrowse:bSeekChange := { || LoadTabChv() }
		oGetTab:oBrowse:bDrawSelect   := { || LoadTabChv() }

		// Grid Negociação
		oGetChv := MsNewGetDados():New( 005, 005, 120, 265,,,,,,,,,,, oPanelCha  , aHeadChv , )
		oGetChv:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		oGetChv:oBrowse:bSeekChange   := { || LoadTabDds() }
		oGetChv:oBrowse:bDrawSelect   := { || LoadTabDds() }

		// Grid Rotas
		oGetDds := MsNewGetDados():New( 005, 005, 120, 265,,,,,,,,,,, oPanelDados, aHeadDds , )
		oGetDds:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	// Usando o New
	oTMultiget1 := TMultiget():New(01,01,{|u|if(Pcount()>0,cTexto:=u,cTexto)},oPanelTop,290,67,,,,,,.T.,,,,,,.T.,,,,,)

	oPanel := tGroup():New( 04  , 300 , 45 , 400 , "Importar dados para base local?" , oPanelTop ,, CLR_BLACK , .T. )
	@ 15 , 325 BUTTON "Importar" SIZE 50,10 Pixel OF oPanelTop ACTION Importar(aColsTab)

	//Checkbox que indica se os dados da base serão apagados antes da importação
	@ 30 , 305 CHECKBOX oCheckBox VAR lClear PROMPT "Limpar base antes da importação" SIZE 90, 010 OF oPanelTop PIXEL

	LoadTab( cValAnt )
	oGetTab:Refresh()

	ACTIVATE MSDIALOG oDlg CENTERED

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadTab

Função que carrega os dados da tabela no log

@ Param - cValAnt -> Diretorio do log

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadTab( cValAnt )
Local aTadelas := {}
Local cTab
Local cCampo
Local cTipo
Local cValor
Local cTitulo
Local cDEscricao
Local cChave

	//Define o diretorio do arquivo
	cTexto := "Diretório do arquivo: " + cValAnt + CRLF + CRLF

	// Abre o arquivo
	nHandle := FT_FUse( cValAnt )

	// Se houver erro de abertura abandona processamento
	if nHandle = -1
		return
	endif

	// Posiciona na primeria linha
	FT_FGoTop()

	ProcRegua( FT_FLastRec() )

	//Percorre todo o arquivo
	While !FT_FEOF()
		IncProc()

		cLine  := FT_FReadLn() // Retorna a linha corrente
		cTab   := SubStr( cLine , 1 , 3 )

		If "=" $ cLine .Or. "°" $ cLine
			cTexto += cLine + CRLF
		Endif

		//Se não existir a tabela cria no array
		If aScan( aColsTab , {|x| x[1] == cTab } ) == 0 .And. cTab != "---" .And. cTab != "===" .And. !( "°" $ cTab )

			AAdd(aColsTab,Array(Len(aHeadTab)+2))
			aColsTab[Len(aColsTab),1] := cTab

			dbSelectArea("SX2")
			dbSetOrder(1)
			If dbSeek( cTab )
				aColsTab[Len(aColsTab),2] := X2Nome()
			EndIf

				aColsTab[Len(aColsTab),Len(aHeadTab)+2]:=.F.

		Endif

		If "CHAVIN" $ cLine
			aadd(aIndex , { cLine } )
			cChave := SubStr( cLine , 17 , 450 )
			If aScan( aColsChv , {|x| x[2] == SubStr( cLine , 17 , 450 ) } ) == 0
				AAdd(aColsChv,Array(Len(aHeadChv)+2))
				aColsChv[Len(aColsChv),1] := cTab
				aColsChv[Len(aColsChv),2] := cChave
					aColsChv[Len(aColsChv),Len(aHeadChv)+2]:=.F.
			Endif
		Else
			cCampo := SubStr( cLine , 1  , 10  )
			cTipo  := SubStr( cLine , 14 , 1   )
			cValor := SubStr( cLine , 17 , 300 )

			AAdd(aColsDds,Array(Len(aHeadDds)+2))
			aColsDds[Len(aColsDds),1] := cCampo

			dbSelectArea("SX3")
			dbSetOrder(2)
			If dbSeek( cCampo )
					cTitulo    := X3Titulo()
				cDEscricao := X3Descric()
			EndIf

			aColsDds[Len(aColsDds),2] := cTitulo
			aColsDds[Len(aColsDds),3] := cDEscricao
			aColsDds[Len(aColsDds),4] := cTipo
			aColsDds[Len(aColsDds),5] := cValor
			aColsDds[Len(aColsDds),6] := cChave
			aColsDds[Len(aColsDds),Len(aHeadDds)+2]:=.F.
		Endif

		// Pula para próxima linha
		FT_FSKIP()
	EndDo

	// Fecha o Arquivo
	FT_FUSE()

	If Len(aColsTab) > 0
		// Atualiza os dados da grid de Tabela de Frete
		oGetTab:SetArray(aColsTab, .T.)
		oGetTab:oBrowse:GoTop()

		// Limpa os dados da grid de Negociação
		oGetChv:SetArray({}, .T.)
		LoadTabChv()
	Else
		oGetTab:SetArray({}, .T.)
	EndIf
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadTabChv

Carrega os dados da tabela que contem a chave primaria dos registros do visualizador do log

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadTabChv()
	Local cTabela := GDFieldGet( 'TABELA', oGetTab:nAt,, oGetTab:aHeader, oGetTab:aCols )
	Local aCols := {}
	Local nCount := 0

	For nCount := 1 To Len(aColsChv)
		If aColsChv[nCount,1] == cTabela
			AAdd(aCols,Array(Len(aHeadChv)+2))
			aCols[Len(aCols),1]   := aColsChv[nCount,1]
			aCols[Len(aCols),2]   := aColsChv[nCount,2]
			aCols[Len(aCols),Len(aHeadChv)+2]:=.F.
		EndIf
	Next nCount

	// Atualiza os dados da grid de Tabela de Frete
	oGetChv:SetArray(aCols, .T.)
	oGetChv:oBrowse:Refresh()

	//Limpa os dados das grids Rotas, Faixas e Componentes
	oGetDds:SetArray({}, .T.)
	oGetDds:oBrowse:Refresh()

	If Len(aCols) > 0
		LoadTabDds()
	EndIf
Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadTabDds

Carrega todos os dados da tabela que esta no log

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadTabDds()
	Local cTabela := GDFieldGet( "TABCHA", oGetChv:nAt,, oGetChv:aHeader, oGetChv:aCols )
	Local cChave  := GDFieldGet( "CHAVIN", oGetChv:nAt,, oGetChv:aHeader, oGetChv:aCols )
	Local aCols   := {}
	Local nCount  := 0

	// Mostra na grid as Rotas relacionados a negociação selecionada
	For nCount := 1 To Len(aColsDds)
		If cTabela $ aColsDds[nCount,1] .And. cChave $ aColsDds[nCount,6]
			If aScan( aCols , {|x| x[1] == aColsDds[nCount,1] .And. x[6] == cChave } ) == 0
				AAdd(aCols,Array(Len(aHeadDds)+2))
				aCols[Len(aCols),1]  := aColsDds[nCount,1]
				aCols[Len(aCols),2]  := aColsDds[nCount,2]
				aCols[Len(aCols),3]  := aColsDds[nCount,3]
				aCols[Len(aCols),4]  := aColsDds[nCount,4]
				aCols[Len(aCols),5]  := aColsDds[nCount,5]
				aCols[Len(aCols),6]  := cChave
				aCols[Len(aCols),Len(aHeadDds)+2]:=.F.
			Endif
		Endif
	NExt nCount
	// Atualiza os dados da grid de Rotas
	oGetDds:SetArray(aCols, .T.)
	oGetDds:oBrowse:Refresh()

Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} DefTab

Definição do Grid das tabelas

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefTab()
	Local aHeadTab    := {}

	AddTabHead( @aHeadTab , "Tabela"    , "TABELA" , "C" , 10 , 0 , "@!")
	AddTabHead( @aHeadTab , "Descrição" , "DSTABE" , "C" , 50 , 0 , "@!")

Return aHeadTab

//-------------------------------------------------------------------
/*/{Protheus.doc} DefTabChv

Definição do Grid das chaves

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefTabChv()
	Local aHead    := {}

	AddTabHead( @aHead , "Tabela" , "TABCHA" , "C" , 10  , 0 , "@!" )
	AddTabHead( @aHead , "Chave"  , "CHAVIN" , "C" , 450 , 0 , "@!" )

Return aHead

//-------------------------------------------------------------------
/*/{Protheus.doc} DefTabDds

Definição do Grid dos dados

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefTabDds()
	Local aHead    := {}

	AddTabHead( @aHead , "Campo"     , "CAMPO"  , "C" , 15  , 0 , "@!" )
	AddTabHead( @aHead , "Titulo"    , "TITULO" , "C" , 20  , 0 , "@!" )
	AddTabHead( @aHead , "Descrição" , "DESC"   , "C" , 50  , 0 , "@!" )
	AddTabHead( @aHead , "Tipo"      , "TIPO"   , "C" , 06  , 0 , "@!" )
	AddTabHead( @aHead , "Valor"     , "VALOR"  , "C" , 450 , 0 , "@!" )

Return aHead

//-------------------------------------------------------------------
/*/{Protheus.doc} AddTabHead

Função auxiliar para incluir o Header (Definição) da temp-table

@author Israel A. Possoli
@since 17/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AddTabHead(aHead, Titulo, Nome, TipoDado, Tamanho, Decimal, Mascara,cValid)
Default cValid := ''

	aAdd( aHead, { ;
	Titulo         , ;    // 01 - Titulo
	Nome        , ;    // 02 - Campo
	Mascara           , ;    // 03 - Picture
	Tamanho           , ;    // 04 - Tamanho
	Decimal           , ;    // 05 - Decimal
	cValid            , ;    // 06 - Valid
	''             , ;    // 07 - Usado
	TipoDado          , ;    // 08 - Tipo
	''             , ;    // 09 - F3
	'R'            , ;    // 10 - Contexto
	''             , ;    // 11 - ComboBox
	''          , ;    // 12 - Relacao
	'.T.'             , ;    // 13 - Alterar
	''             , ;    // 14 - Visual
	''             } )    // 15 - Valid Usuario

Return



//-------------------------------------------------------------------
/*/{Protheus.doc} ArquivoDir

Mostra uma tela para procura do arquivo

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ArquivoDir()
Local cDirectory := ""
Local aArquivos := {}
Local nArq := 0
Local lSelecao
Local cRetorno

PRIVATE aParamFile:= ARRAY(1)

// Exibe a estrutura de diretório e permite a seleção dos arquivos que serão processados
cDirectory := ALLTRIM(cGetFile("","Selecione o arquivo...", 0,'c:\p11\system', .T., GETF_MULTISELECT + GETF_LOCALHARD + GETF_RETDIRECTORY ,.T.))

If !Empty(cDirectory)
	aArquivos := Directory(cDirectory+"*.txt")

	If Len(aArquivos) > 0
		aArquivos := MARKFILE(aArquivos,cDirectory,".txt",@lSelecao)
	
		For nArq := 1 To Len(aArquivos)
			If aArquivos[nArq][1]
				cRetorno := Upper(aArquivos[nArq][3] + aArquivos[nArq][2])
				Exit
			Endif
		Next nArq
	Else
		Alert("Nenhum arquivo foi localizado!!!")
		cRetorno := ""
	EndIf
EndIf

Return cRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} MARKFILE

Tela principal aonde é informado o diretorio com o arquivo de log

@ Param aArquivos  - Arquivos encontrados
@ Param cDiretorio - Diretorio dos arquivos
@ Param lSelecao   - Se foi selecionado um arquivo

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MARKFILE(aArquivos,cDiretorio,lSelecao)
Local aChaveArq := {}
Local cTitulo := "Arquivos para importação: "
Local bCondicao := {|| .T.}
// Variáveis utilizadas na seleção de categorias
Local oChkQual,lQual,oQual,cVarQ
// Carrega bitmaps
Local oOk := LoadBitmap( GetResources(), "LBOK")
Local oNo := LoadBitmap( GetResources(), "LBNO")
// Variáveis utilizadas para lista de filiais
Local nx := 0
Local nAchou := 0
//Local oDlg
//+--------------------------------------------------------------------+
//| Carrega os arquivos do diretório no array da ListBox |
//+--------------------------------------------------------------------+
For nX := 1 to Len(aArquivos)
	//+--------------------------------------------------------------------+
	//| aChaveArq - Contem os arquivos que serão exibidos para seleção |
	//+--------------------------------------------------------------------+
	AADD(aChaveArq,{.F.,aArquivos[nX][1],cDiretorio})
Next nX

//+--------------------------------------------------------------------+
//| Monta tela para seleção dos arquivos contidos no diretório |
//+--------------------------------------------------------------------+
DEFINE MSDIALOG oDlg TITLE cTitulo STYLE DS_MODALFRAME From 145,0 To 445,628 OF oMainWnd PIXEL
oDlg:lEscClose := .T.

@ 20,20 LISTBOX oQual VAR cVarQ Fields HEADER "","Código","Descrição" SIZE 283,090 ON DBLCLICK (aChaveArq:=Troca(oQual:nAt,aChaveArq),oQual:Refresh()) NoScroll OF oDlg PIXEL
oQual:SetArray(aChaveArq)
oQual:bLine := { || {If(aChaveArq[oQual:nAt,1],oOk,oNo),aChaveArq[oQual:nAt,2],aChaveArq[oQual:nAt,3]}}

DEFINE SBUTTON FROM 134,240 TYPE 1 ACTION IIF(MarcaOk(aChaveArq),(lSelecao := .T., oDlg:End(),.T.),.F.) ENABLE OF oDlg
DEFINE SBUTTON FROM 134,270 TYPE 2 ACTION (lSelecao := .F., oDlg:End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED

RETURN aChaveArq

//-------------------------------------------------------------------
/*/{Protheus.doc} Troca

@ Param nIt    - Posição no array
@ Param aArray - Array com os dados

Troca o check do registro

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
STATIC FUNCTION Troca(nIt,aArray)
Local nI
Local nReg := 1

If !aArray[nIt,1]
	For nI := 1 to Len(aArray)
		IF aArray[nI,1]
			nReg ++
		Endif
	Next nI

	If nReg > 1
		Alert("Apenas um registro pode ser selecionado!!!")
	Else
		aArray[nIt,1] := !aArray[nIt,1]
	Endif
Else
	aArray[nIt,1] := !aArray[nIt,1]
Endif

Return aArray

//-------------------------------------------------------------------
/*/{Protheus.doc} MarcaOk

@ Param aArray - Array com os dados

Verifica se foi informado pelo menos 1 registro com check

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
STATIC FUNCTION MarcaOk(aArray)
Local lRet:=.F.
Local nx:=0

// Checa marcações efetuadas
For nx:=1 To Len(aArray)
	If aArray[nx,1]
		lRet:=.T.
	EndIf
Next nx

// Checa se existe algum item marcado na confirmação
If !lRet
	HELP("SELFILE",1,"HELP","Erro!","Não existem itens marcados",1,0)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Importar

@ Param aColsTab - Array com os dados

Função que mostra a tela para ser selecionadas as tabelas para importação

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Importar(aColsTab)
Local aChaveArq := {}
Local cTitulo := "Tabelas para importação: "
Local bCondicao := {|| .T.}
// Variáveis utilizadas na seleção de categorias
Local oChkQual,lQual,oQual,cVarQ
// Carrega bitmaps
Local oOk := LoadBitmap( GetResources(), "LBOK")
Local oNo := LoadBitmap( GetResources(), "LBNO")
// Variáveis utilizadas para lista de filiais
Local nx := 0
Local nAchou := 0
Local lChk   := .F.

If lClear .And. MsgYesNo("Tem certeza que deseja limpar a base antes da importação? Esta ação irá apagar todas as informações do banco de dados.","Importação de Dados")
	ZeraTab()
EndIf

//+--------------------------------------------------------------------+
//| Carrega os arquivos do diretório no array da ListBox |
//+--------------------------------------------------------------------+
For nX := 1 to Len(aColsTab)
	//+--------------------------------------------------------------------+
	//| aChaveArq - Contem os arquivos que serão exibidos para seleção |
	//+--------------------------------------------------------------------+
	AADD(aChaveArq,{.F.,aColsTab[nX][1],aColsTab[nX][2]})
Next nX

//+--------------------------------------------------------------------+
//| Monta tela para seleção dos arquivos contidos no diretório |
//+--------------------------------------------------------------------+
DEFINE MSDIALOG oDlgTab TITLE cTitulo STYLE DS_MODALFRAME From 145,0 To 445,628 OF oMainWnd PIXEL
oDlgTab:lEscClose := .T.

@ 05, 20 CheckBox oChkMar Var lChk Prompt "Marca Todos"   Message  Size 40, 007 Pixel Of oDlgTab on Click MarcaTodos( lChk, @aChaveArq, oQual )

@ 20,20 LISTBOX oQual VAR cVarQ Fields HEADER "","Código","Descrição" SIZE 283,090 ON DBLCLICK (aChaveArq:=Troca(oQual:nAt,aChaveArq),oQual:Refresh()) NoScroll OF oDlgTab PIXEL
oQual:SetArray(aChaveArq)
oQual:bLine := { || {If(aChaveArq[oQual:nAt,1],oOk,oNo),aChaveArq[oQual:nAt,2],aChaveArq[oQual:nAt,3]}}

DEFINE SBUTTON FROM 134,240 TYPE 1 ACTION Processa( {|| IIf(GravaImpo( aChaveArq ) == .T. , oDlgTab:End() , Nil ) }, "Aguarde...", "Gravando dados na base local...",.F.) ENABLE OF oDlgTab
DEFINE SBUTTON FROM 134,270 TYPE 2 ACTION oDlgTab:End() ENABLE OF oDlgTab

ACTIVATE MSDIALOG oDlgTab CENTERED

RETURN aChaveArq

//-------------------------------------------------------------------
/*/{Protheus.doc} GravaImpo

@ Param aChaveArq - Array com os dados

Grava as tabelas selecionadas

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GravaImpo(aChaveArq)
Local nI
Local lVazio := .F.
Local nCont  := 0
Local lRet   := .T.
Private lImp := .F.

For nI := 1 to Len(aChaveArq)
	If aChaveArq[nI][1]
		nCont ++
	Endif
Next nI

ProcRegua( nCont )

For nI := 1 to Len(aChaveArq)
	If aChaveArq[nI][1]
		Do Case
			Case "GW1" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs( aChaveArq[nI][2] )
			Case "GWM" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GUE" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GUF" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GWA" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GUS" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GV5" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GWL" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GWD" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GU6" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GU4" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GU5" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GW4" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GW3" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GVT" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GU3" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GW6" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GWJ" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GWB" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GWH" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GWF" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GW8" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GUB" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GUR" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GUT" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GUQ" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GWU" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GWN" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GUU" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GU8" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GW2" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GW5" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GWI" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GWG" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GV9" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GV2" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GUY" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GUZ" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GV4" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GV7" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GV3" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GVA" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GVB" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GV6" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GV1" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GV8" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GU7" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GU9" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GUL" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GUC" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GUA" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GW7" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
			Case "GWK" $ aChaveArq[nI][2]
				IncProc()
				GravaTabs(aChaveArq[nI][2])
		EndCase
		lVazio := .T.
	Endif
Next nI

If !lVazio
	Alert("Nenhuma tabela foi selecionada!!!")
	lRet := .F.
Else
	If lImp
		MsgInfo("Importação realizada com sucesso!!!")
	Else
		Alert( "Nenhuma tabela foi importada!!! " + CRLF + "Registros duplicados foram encontrados na base local")
	Endif
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GravaTabs

@ Param cTabela - Nome da tabela

Grava as tabelas selecionadas

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GravaTabs( cTabela )
Local nX

	Do Case
		Case cTabela $ "GW1"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFilDc  := xFilial( cTabela )
					cCdTpDc := SubStr( aColsChv[nX][2] , 31 , TamSx3("GW1_CDTPDC")[1]  )
					cEmiss  := SubStr( aColsChv[nX][2] , 51 , TamSx3("GW1_EMISDC")[1] )
					cSerDc  := SubStr( aColsChv[nX][2] , 79 , TamSx3("GW1_SERDC")[1]  )
					cNrDoc  := SubStr( aColsChv[nX][2] , 97 , TamSx3("GW1_NRDC")[1]  )

					//Seta a tabela
					dbSelectArea( "GW1" )
					//Seta o indice utilizado
					GW1->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GW1->( dbSeek( cFilDc + PadR( cCdTpDc , TamSx3("GW1_CDTPDC")[1]  ) + PadR( cEmiss , TamSx3("GW1_EMISDC")[1] ) + PadR( cSerDc , TamSx3("GW1_SERDC")[1]) + PadR( cNrDoc , TamSx3("GW1_NRDC")[1] ) ) )
						RecLock( "GW1" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GW1" , aColsChv[nX][2] )

						MsUnLock( "GW1" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GWM"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFilRat := xFilial( cTabela )
					cTpDoc  := SubStr( aColsChv[nX][2] , 30  , 1   )
					cCdEsp  := SubStr( aColsChv[nX][2] , 45  , TamSx3("GW3_CDESP")[1]	)
					cCdtrp  := SubStr( aColsChv[nX][2] , 64  , TamSx3("GU3_CDEMIT")[1]	)
					cSerDoc := SubStr( aColsChv[nX][2] , 93  , TamSx3("GW1_SERDC")[1]	)
					cNrDoc  := SubStr( aColsChv[nX][2] , 112 , TamSx3("GW1_NRDC")[1]	)
					dDtEmis := SubStr( aColsChv[nX][2] , 143 , 8   )
					cCdTpDc := SubStr( aColsChv[nX][2] , 166 , TamSx3("GW1_CDTPDC")[1]	)
					cEmisDc := SubStr( aColsChv[nX][2] , 186 , TamSx3("GW1_EMISDC")[1]	)
					cSerDc  := SubStr( aColsChv[nX][2] , 214 , TamSx3("GW1_SERDC")[1]	)
					cNrDc   := SubStr( aColsChv[nX][2] , 232 , TamSx3("GW1_NRDC")[1]	)
					cGrpCtb  := SubStr( aColsChv[nX][2] , 263 , 140 )

					//Seta a tabela
					dbSelectArea("GWM")
					//Seta o indice utilizado
					GWM->( dbSetOrder(1) )
					//Posiciona no registro de acordo com os parametros
					If !GWM->( dbSeek( cFilRat + cTpDoc + cCdEsp + cCdtrp + cSerDoc + cNrDoc + dDtEmis + cCdTpDc + cEmisDc + cSerDc + cNrDc ) )
						RecLock( "GWM" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GWM" , aColsChv[nX][2] )

						MsUnLock( "GWM" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GUE"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFilCtb := xFilial( cTabela )
					cCtaCtb := SubStr( aColsChv[nX][2] , 31 , 20 )

					//Seta a tabela
					dbSelectArea( "GUE" )
					//Seta o indice utilizado
					GUE->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GUE->( dbSeek( cFilCtb + cCtaCtb ) )
						RecLock( "GUE" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GUE" , aColsChv[nX][2] )

						MsUnLock( "GUE" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GUF"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFilCtb := xFilial( cTabela )
					cCtaCtb := SubStr( aColsChv[nX][2] , 29 , 20 )

					//Seta a tabela
					dbSelectArea( "GUF" )
					//Seta o indice utilizado
					GUF->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GUF->( dbSeek( cFilCtb + cCtaCtb ) )
						RecLock( "GUF" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GUF" , aColsChv[nX][2] )

						MsUnLock( "GUF" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GWA"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
						cFilMov := xFilial( cTabela )
						cTpDoc  := SubStr( aColsChv[nX][2] , 30  , 1  )
						cCdEsp  := SubStr( aColsChv[nX][2] , 45  , TamSx3("GW3_CDESP")[1]	)
						cCdEmit := SubStr( aColsChv[nX][2] , 65  , TamSx3("GW1_EMISDC")[1]	)
						cSerie  := SubStr( aColsChv[nX][2] , 93  , TamSx3("GW1_SERDC")[1]	)
						cNrDoc  := SubStr( aColsChv[nX][2] , 112 , TamSx3("GW1_NRDC")[1] 	)
						dDtEmis := SubStr( aColsChv[nX][2] , 143 , 8  )
						cCdTran := SubStr( aColsChv[nX][2] , 166 , TamSx3("GW3_EMISDF")[1]	)
						cSeq    := SubStr( aColsChv[nX][2] , 188 , 3 )

					//Seta a tabela
					dbSelectArea( "GWA" )
					//Seta o indice utilizado
					GWA->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GWA->( dbSeek( cFilMov + cTpDoc + cCdEsp + cCdEmit + cSerie + cNrDoc + dDtEmis + cCdTran + cSeq ) )
						RecLock( "GWA" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GWA" , aColsChv[nX][2] )

						MsUnLock( "GWA" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GUS"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cFilCtb := xFilial( "GUE" )

					//Seta a tabela
					dbSelectArea( "GUS" )
					//Seta o indice utilizado
					GUS->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GUS->( dbSeek( cFil + cFilCtb ) )
						RecLock( "GUS" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GUS" , aColsChv[nX][2] )

						MsUnLock( "GUS" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GV5"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdTpDc := SubStr( aColsChv[nX][2] , 31 , TamSx3("GW1_CDTPDC")[1]  )

					//Seta a tabela
					dbSelectArea( "GV5" )
					//Seta o indice utilizado
					GV5->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GV5->( dbSeek( cFil + cCdTpDc ) )
						RecLock( "GV5" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GV5" , aColsChv[nX][2] )

						MsUnLock( "GV5" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GWL"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrOco  := SubStr( aColsChv[nX][2] , 30  , 8  )
					cFilDc  := SubStr( aColsChv[nX][2] , 52  , 2  )
					cEmitDc := SubStr( aColsChv[nX][2] , 69  , TamSx3("GW1_EMISDC")[1]	)
					cSerDc  := SubStr( aColsChv[nX][2] , 97  , TamSx3("GW1_SERDC")[1]	)
					cNrDc   := SubStr( aColsChv[nX][2] , 115 , TamSx3("GW1_NRDC")[1]	)

					//Seta a tabela
					dbSelectArea( "GWL" )
					//Seta o indice utilizado
					GWL->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GWL->( dbSeek( cFil + cNrOco + cFilDc + cEmitDc + cSerDc + cNrDc ) )
						RecLock( "GWL" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GWL" , aColsChv[nX][2] )

						MsUnLock( "GWL" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GWD"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrOco  := SubStr( aColsChv[nX][2] , 30 , 8 )

					//Seta a tabela
					dbSelectArea( "GWD" )
					//Seta o indice utilizado
					GWD->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GWD->( dbSeek( cFil + cNrOco ) )
						RecLock( "GWD" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GWD" , aColsChv[nX][2] )

						MsUnLock( "GWD" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GU6"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdMot  := SubStr( aColsChv[nX][2] , 30 , 6 )

					//Seta a tabela
					dbSelectArea( "GU6" )
					//Seta o indice utilizado
					GU6->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GU6->( dbSeek( cFil + cCdMot ) )
						RecLock( "GU6" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GU6" , aColsChv[nX][2] )

						MsUnLock( "GU6" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GU4"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdMot  := SubStr( aColsChv[nX][2] , 30 , 6 )
					cCdTipo := SubStr( aColsChv[nX][2] , 51 , 6 )

					//Seta a tabela
					dbSelectArea( "GU4" )
					//Seta o indice utilizado
					GU4->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GU4->( dbSeek( cFil + cCdMot + cCdTipo ) )
						RecLock( "GU4" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GU4" , aColsChv[nX][2] )

						MsUnLock( "GU4" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GU5"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdTipo := SubStr( aColsChv[nX][2] , 31 , 6 )

					//Seta a tabela
					dbSelectArea( "GU5" )
					//Seta o indice utilizado
					GU5->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GU5->( dbSeek( cFil + cCdTipo ) )
						RecLock( "GU5" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GU5" , aColsChv[nX][2] )

						MsUnLock( "GU5" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GW4"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cEmisDf := SubStr( aColsChv[nX][2] , 31  , TamSx3("GW3_EMISDF")[1]	)
					cCdEsp  := SubStr( aColsChv[nX][2] , 59  , TamSx3("GW3_CDESP")[1]	)
					cSerDf  := SubStr( aColsChv[nX][2] , 78  , TamSx3("GW3_SERDF")[1]	)
					cNrDf   := SubStr( aColsChv[nX][2] , 96  , TamSx3("GW3_NRDF")[1]	)
					cDtEmis := SubStr( aColsChv[nX][2] , 127 , 8  )
					cEmisDc := SubStr( aColsChv[nX][2] , 150 , TamSx3("GW1_EMISDC")[1]	)
					cSerDc  := SubStr( aColsChv[nX][2] , 178 , TamSx3("GW1_SERDC")[1]	)
					cNrDc   := SubStr( aColsChv[nX][2] , 196 , TamSx3("GW1_NRDC")[1]	)
					cTpDc   := SubStr( aColsChv[nX][2] , 225 , TamSx3("GW1_CDTPDC")[1]	)

					//Seta a tabela
					dbSelectArea( "GW4" )
					//Seta o indice utilizado
					GW4->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GW4->( dbSeek( cFil + cEmisDf + cCdEsp + cSerDf + cNrDf + cDtEmis + cEmisDc + cSerDc + cNrDc + cTpDc ) )
						RecLock( "GW4" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GW4" , aColsChv[nX][2] )

						MsUnLock( "GW4" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GW3"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdEsp  := SubStr( aColsChv[nX][2] , 30  , TamSx3("GW3_CDESP")[1] 	)
					cEmisDf := SubStr( aColsChv[nX][2] , 50  , TamSx3("GW3_EMISDF")[1]	)
					cSerDf  := SubStr( aColsChv[nX][2] , 78  , TamSx3("GW3_SERDF")[1] 	)
					cNrDf   := SubStr( aColsChv[nX][2] , 96  , TamSx3("GW3_NRDF")[1]	)
					dDtEmis := SubStr( aColsChv[nX][2] , 127 , 8  )

					//Seta a tabela
					dbSelectArea( "GW3" )
					//Seta o indice utilizado
					GW3->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GW3->( dbSeek( cFil + cCdEsp + cEmisDf + cSerDf + cNrDf + dDtEmis ) )
						RecLock( "GW3" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GW3" , aColsChv[nX][2] )

						MsUnLock( "GW3" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GVT"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil   := xFilial( cTabela )
					cCdEsp := SubStr( aColsChv[nX][2] , 30 , TamSx3("GW3_CDESP")[1] )

					//Seta a tabela
					dbSelectArea( "GVT" )
					//Seta o indice utilizado
					GVT->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GVT->( dbSeek( cFil + cCdEsp ) )
						RecLock( "GVT" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GVT" , aColsChv[nX][2] )

						MsUnLock( "GVT" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GU3"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdEmit := SubStr( aColsChv[nX][2] , 31 , 14 )

					//Seta a tabela
					dbSelectArea( "GU3" )
					//Seta o indice utilizado
					GU3->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GU3->( dbSeek( cFil + cCdEmit ) )
						RecLock( "GU3" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GU3" , aColsChv[nX][2] )

						MsUnLock( "GU3" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GW6"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cEmiFat := SubStr( aColsChv[nX][2] , 31 , TamSx3("GW6_EMIFAT")[1]	)
					cSerFat := SubStr( aColsChv[nX][2] , 60 , TamSx3("GW6_SERFAT")[1]	)
					cNrFat  := SubStr( aColsChv[nX][2] , 79 , TamSx3("GW6_NRFAT")[1]	)

					//Seta a tabela
					dbSelectArea( "GW6" )
					//Seta o indice utilizado
					GW6->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GW6->( dbSeek( cFil + cEmiFat + cSerFat + cNrFat ) )
						RecLock( "GW6" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GW6" , aColsChv[nX][2] )

						MsUnLock( "GW6" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GWJ"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil  := xFilial( cTabela )
					cNrPf := SubStr( aColsChv[nX][2] , 29 , 8 )

					//Seta a tabela
					dbSelectArea( "GWJ" )
					//Seta o indice utilizado
					GWJ->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GWJ->( dbSeek( cFil + cNrPf ) )
						RecLock( "GWJ" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GWJ" , aColsChv[nX][2] )

						MsUnLock( "GWJ" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GWB"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil   := xFilial( cTabela )
					cNrDoc := SubStr( aColsChv[nX][2] , 29 , TamSx3("GW1_NRDC")[1] )

					//Seta a tabela
					dbSelectArea( "GWB" )
					//Seta o indice utilizado
					GWB->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GWB->( dbSeek( cFil + cNrDoc ) )
						RecLock( "GWB" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GWB" , aColsChv[nX][2] )

						MsUnLock( "GWB" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GWH"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrCalc := SubStr( aColsChv[nX][2] , 31  , 8  )
					 cCdTpDc := SubStr( aColsChv[nX][2] , 54  , TamSx3("GW1_CDTPDC")[1]  	)
					 cEmisDc := SubStr( aColsChv[nX][2] , 74  , TamSx3("GW1_EMISDC")[1]	)
					 cSerDc  := SubStr( aColsChv[nX][2] , 102 , TamSx3("GW1_SERDC")[1]		)
					 cNrDc   := SubStr( aColsChv[nX][2] , 120 , TamSx3("GW1_NRDC")[1]		)

					//Seta a tabela
					dbSelectArea( "GWH" )
					//Seta o indice utilizado
					GWH->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GWH->( dbSeek( cFil + cNrCalc + cCdTpDc + cEmisDc + cSerDc + cNrDc ) )
						RecLock( "GWH" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GWH" , aColsChv[nX][2] )

						MsUnLock( "GWH" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GWF"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrCalc := SubStr( aColsChv[nX][2] , 31  , 8  )

					//Seta a tabela
					dbSelectArea( "GWF" )
					//Seta o indice utilizado
					GWF->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GWF->( dbSeek( cFil + cNrCalc ) )
						RecLock( "GWF" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GWF" , aColsChv[nX][2] )

						MsUnLock( "GWF" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GW8"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdTpDc := SubStr( aColsChv[nX][2] , 31  , TamSx3("GW1_CDTPDC")[1]	)
					cEmisDc := SubStr( aColsChv[nX][2] , 51  , TamSx3("GW1_EMISDC")[1]	)
					cSerDc  := SubStr( aColsChv[nX][2] , 79  , TamSx3("GW1_SERDC")[1]	)
					cNrDc   := SubStr( aColsChv[nX][2] , 97  , TamSx3("GW1_NRDC")[1] 	)
					cItem   := SubStr( aColsChv[nX][2] , 126 , 16 )

					//Seta a tabela
					dbSelectArea( "GW8" )
					//Seta o indice utilizado
					GW8->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GW8->( dbSeek( cFil + cCdTpDc + cEmisDc + cSerDc + cNrDc + cItem ) )
						RecLock( "GW8" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GW8" , aColsChv[nX][2] )

						MsUnLock( "GW8" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GUB"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdClFr := SubStr( aColsChv[nX][2] , 31  , 4  )

					//Seta a tabela
					dbSelectArea( "GUB" )
					//Seta o indice utilizado
					GUB->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GUB->( dbSeek( cFil + cCdClFr ) )
						RecLock( "GUB" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GUB" , aColsChv[nX][2] )

						MsUnLock( "GUB" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GUR"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrCalc := SubStr( aColsChv[nX][2] , 31  , 8  )

					//Seta a tabela
					dbSelectArea( "GUR" )
					//Seta o indice utilizado
					GUR->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GUR->( dbSeek( cFil + cNrCalc ) )
						RecLock( "GUR" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GUR" , aColsChv[nX][2] )

						MsUnLock( "GUR" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GUT"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrCalc := SubStr( aColsChv[nX][2] , 31  , 8  )

					//Seta a tabela
					dbSelectArea( "GUT" )
					//Seta o indice utilizado
					GUT->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GUT->( dbSeek( cFil + cNrCalc ) )
						RecLock( "GUT" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GUT" , aColsChv[nX][2] )

						MsUnLock( "GUT" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GUQ"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrCalc := SubStr( aColsChv[nX][2] , 31  , 8  )

					//Seta a tabela
					dbSelectArea( "GUQ" )
					//Seta o indice utilizado
					GUQ->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GUQ->( dbSeek( cFil + cNrCalc ) )
						RecLock( "GUQ" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GUQ" , aColsChv[nX][2] )

						MsUnLock( "GUQ" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GWU"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdTpDc := SubStr( aColsChv[nX][2] , 31  , TamSx3("GW1_CDTPDC")[1]	)
					cEmisDc := SubStr( aColsChv[nX][2] , 51  , TamSx3("GW1_EMISDC")[1]	)
					cSerDc  := SubStr( aColsChv[nX][2] , 79  , TamSx3("GW1_SERDC")[1]	)
					cNrDc   := SubStr( aColsChv[nX][2] , 97  , TamSx3("GW1_NRDC")[1]	)
					cSeq    := SubStr( aColsChv[nX][2] , 125 , 2  )

					//Seta a tabela
					dbSelectArea( "GWU" )
					//Seta o indice utilizado
					GWU->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GWU->( dbSeek( cFil + cCdTpDc + cEmisDc + cSerDc + cNrDc + cSeq ) )
						RecLock( "GWU" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GWU" , aColsChv[nX][2] )

						MsUnLock( "GWU" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GWN"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil   := xFilial( cTabela )
					cNrRom := SubStr( aColsChv[nX][2] , 30  , TamSx3("GWN_NRROM")[1]  )

					//Seta a tabela
					dbSelectArea( "GWN" )
					//Seta o indice utilizado
					GWN->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GWN->( dbSeek( cFil + cNrRom ) )
						RecLock( "GWN" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GWN" , aColsChv[nX][2] )

						MsUnLock( "GWN" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GUU"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil   := xFilial( cTabela )
					cCdMtr := SubStr( aColsChv[nX][2] , 30  , 6  )

					//Seta a tabela
					dbSelectArea( "GUU" )
					//Seta o indice utilizado
					GUU->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GUU->( dbSeek( cFil + cCdMtr ) )
						RecLock( "GUU" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GUU" , aColsChv[nX][2] )

						MsUnLock( "GUU" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GU8"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrCalc := SubStr( aColsChv[nX][2] , 31  , 8  )

					//Seta a tabela
					dbSelectArea( "GU8" )
					//Seta o indice utilizado
					GU8->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GU8->( dbSeek( cFil + cNrCalc ) )
						RecLock( "GU8" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GU8" , aColsChv[nX][2] )

						MsUnLock( "GU8" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GW2"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrCont := SubStr( aColsChv[nX][2] , 31  , 8  )

					//Seta a tabela
					dbSelectArea( "GW2" )
					//Seta o indice utilizado
					GW2->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GW2->( dbSeek( cFil + cNrCont ) )
						RecLock( "GW2" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GW2" , aColsChv[nX][2] )

						MsUnLock( "GW2" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GW5"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrCont := SubStr( aColsChv[nX][2] , 31  , 8  )
					cCdVlAd := SubStr( aColsChv[nX][2] , 64  , 20 )

					//Seta a tabela
					dbSelectArea( "GW5" )
					//Seta o indice utilizado
					GW5->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GW5->( dbSeek( cFil + cNrCont + cCdVlAd ) )
						RecLock( "GW5" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GW5" , aColsChv[nX][2] )

						MsUnLock( "GW5" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GWI"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrCalc := SubStr( aColsChv[nX][2] , 31  , 8  )
					 cCdClFr := SubStr( aColsChv[nX][2] , 54  , 4  )
					cCdTpOp := SubStr( aColsChv[nX][2] , 73  , 10 )
					cCdComp := SubStr( aColsChv[nX][2] , 98  , 20 )

					//Seta a tabela
					dbSelectArea( "GWI" )
					//Seta o indice utilizado
					GWI->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GWI->( dbSeek( cFil + cNrCalc + cCdClFr + cCdTpOp + cCdComp ) )
						RecLock( "GWI" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GWI" , aColsChv[nX][2] )

						MsUnLock( "GWI" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GWG"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrCalc := SubStr( aColsChv[nX][2] , 31  , 8  )
					 cCdClFr := SubStr( aColsChv[nX][2] , 54  , 4  )
					cCdTpOp := SubStr( aColsChv[nX][2] , 73  , 10 )

					//Seta a tabela
					dbSelectArea( "GWG" )
					//Seta o indice utilizado
					GWG->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GWG->( dbSeek( cFil + cNrCalc + cCdClFr + cCdTpOp ) )
						RecLock( "GWG" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GWG" , aColsChv[nX][2] )

						MsUnLock( "GWG" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GV9"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdEmit := SubStr( aColsChv[nX][2] , 31  , 14 )
					 cNrTab  := SubStr( aColsChv[nX][2] , 59  , 6  )
					 cNrNeg  := SubStr( aColsChv[nX][2] , 79  , 6  )

					//Seta a tabela
					dbSelectArea( "GV9" )
					//Seta o indice utilizado
					GV9->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GV9->( dbSeek( cFil + cCdEmit + cNrTab + cNrNeg ) )
						RecLock( "GV9" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GV9" , aColsChv[nX][2] )

						MsUnLock( "GV9" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GV2"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdComp := SubStr( aColsChv[nX][2] , 31  , 20 )

					//Seta a tabela
					dbSelectArea( "GV2" )
					//Seta o indice utilizado
					GV2->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GV2->( dbSeek( cFil + cCdComp ) )
						RecLock( "GV2" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GV2" , aColsChv[nX][2] )

						MsUnLock( "GV2" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GUY"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdEmit := SubStr( aColsChv[nX][2] , 31  , 14 )
					cNrTab  := SubStr( aColsChv[nX][2] , 59  , 6  )
					cNrNeg  := SubStr( aColsChv[nX][2] , 79  , 6  )
					cCdComp := SubStr( aColsChv[nX][2] , 100 , 20 )

					//Seta a tabela
					dbSelectArea( "GUY" )
					//Seta o indice utilizado
					GUY->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GUY->( dbSeek( cFil + cCdEmit + cNrTab + cNrNeg + cCdComp ) )
						RecLock( "GUY" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GUY" , aColsChv[nX][2] )

						MsUnLock( "GUY" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GUZ"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdEmit := SubStr( aColsChv[nX][2] , 31  , 14 )
					cNrTab  := SubStr( aColsChv[nX][2] , 59  , 6  )
					cNrNeg  := SubStr( aColsChv[nX][2] , 79  , 6  )
					cSeqFai := SubStr( aColsChv[nX][2] , 100 , 4 )

					//Seta a tabela
					dbSelectArea( "GUZ" )
					//Seta o indice utilizado
					GUZ->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GUZ->( dbSeek( cFil + cCdEmit + cNrTab + cNrNeg + cSeqFai ) )
						RecLock( "GUZ" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GUZ" , aColsChv[nX][2] )

						MsUnLock( "GUZ" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GV4"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdTpOp := SubStr( aColsChv[nX][2] , 31  , 5 )

					//Seta a tabela
					dbSelectArea( "GV4" )
					//Seta o indice utilizado
					GV4->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GV4->( dbSeek( cFil + cCdTpOp ) )
						RecLock( "GV4" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GV4" , aColsChv[nX][2] )

						MsUnLock( "GV4" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GV7"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdEmit := SubStr( aColsChv[nX][2] , 31  , 14 )
					cNrTab  := SubStr( aColsChv[nX][2] , 59  , 6  )
					cNrNeg  := SubStr( aColsChv[nX][2] , 79  , 6  )
					cCdFxTv := SubStr( aColsChv[nX][2] , 100 , 4 )

					//Seta a tabela
					dbSelectArea( "GV7" )
					//Seta o indice utilizado
					GV7->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GV7->( dbSeek( cFil + cCdEmit + cNrTab + cNrNeg + cCdFxTv ) )
						RecLock( "GV7" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GV7" , aColsChv[nX][2] )

						MsUnLock( "GV7" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GV3"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdTpVc := SubStr( aColsChv[nX][2] , 31  , 10 )

					//Seta a tabela
					dbSelectArea( "GV3" )
					//Seta o indice utilizado
					GV3->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GV3->( dbSeek( cFil + cCdTpVc ) )
						RecLock( "GV3" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GV3" , aColsChv[nX][2] )

						MsUnLock( "GV3" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GVA"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdEmit := SubStr( aColsChv[nX][2] , 31  , 14 )
					cNrTab  := SubStr( aColsChv[nX][2] , 59  , 6  )

					//Seta a tabela
					dbSelectArea( "GVA" )
					//Seta o indice utilizado
					GVA->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GVA->( dbSeek( cFil + cCdEmit + cNrTab ) )
						RecLock( "GVA" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GVA" , aColsChv[nX][2] )

						MsUnLock( "GVA" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GVB"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdEmit := SubStr( aColsChv[nX][2] , 31  , 14 )
					cNrTab  := SubStr( aColsChv[nX][2] , 59  , 6  )
					cCdComp := SubStr( aColsChv[nX][2] , 80  , 20  )

					//Seta a tabela
					dbSelectArea( "GVB" )
					//Seta o indice utilizado
					GVB->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GVB->( dbSeek( cFil + cCdEmit + cNrTab + cCdComp ) )
						RecLock( "GVB" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GVB" , aColsChv[nX][2] )

						MsUnLock( "GVB" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GV6"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdEmit := SubStr( aColsChv[nX][2] , 31  , 14 )
					cNrTab  := SubStr( aColsChv[nX][2] , 59  , 6  )
					cNrNeg  := SubStr( aColsChv[nX][2] , 79  , 6  )
					cCdFxTv := SubStr( aColsChv[nX][2] , 100 , 4  )
					cNrRota := SubStr( aColsChv[nX][2] , 119 , 4  )

					//Seta a tabela
					dbSelectArea( "GV6" )
					//Seta o indice utilizado
					GV6->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GV6->( dbSeek( cFil + cCdEmit + cNrTab + cNrNeg + cCdFxTv + cNrRota ) )
						RecLock( "GV6" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GV6" , aColsChv[nX][2] )

						MsUnLock( "GV6" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GV1"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdEmit := SubStr( aColsChv[nX][2] , 31  , 14 )
					cNrTab  := SubStr( aColsChv[nX][2] , 59  , 6  )
					cNrNeg  := SubStr( aColsChv[nX][2] , 79  , 6  )
					cCdFxTv := SubStr( aColsChv[nX][2] , 100 , 4  )
					cNrRota := SubStr( aColsChv[nX][2] , 119 , 4  )
					cCdComp := SubStr( aColsChv[nX][2] , 138 , 20 )

					//Seta a tabela
					dbSelectArea( "GV1" )
					//Seta o indice utilizado
					GV1->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GV1->( dbSeek( cFil + cCdEmit + cNrTab + cNrNeg + cCdFxTv + cNrRota + cCdComp ) )
						RecLock( "GV1" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GV1" , aColsChv[nX][2] )

						MsUnLock( "GV1" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GV8"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdEmit := SubStr( aColsChv[nX][2] , 31  , 14 )
					cNrTab  := SubStr( aColsChv[nX][2] , 59  , 6  )
					cNrNeg  := SubStr( aColsChv[nX][2] , 79  , 6  )
					cNrRota := SubStr( aColsChv[nX][2] , 100 , 4  )

					//Seta a tabela
					dbSelectArea( "GV8" )
					//Seta o indice utilizado
					GV8->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GV8->( dbSeek( cFil + cCdEmit + cNrTab + cNrNeg + cNrRota ) )
						RecLock( "GV8" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GV8" , aColsChv[nX][2] )

						MsUnLock( "GV8" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GU7"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdCida := SubStr( aColsChv[nX][2] , 30  , 7 )

					//Seta a tabela
					dbSelectArea( "GU7" )
					//Seta o indice utilizado
					GU7->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GU7->( dbSeek( cFil + cCdCida ) )
						RecLock( "GU7" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GU7" , aColsChv[nX][2] )

						MsUnLock( "GU7" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GU9"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdCida := SubStr( aColsChv[nX][2] , 30  , 6 )

					//Seta a tabela
					dbSelectArea( "GU9" )
					//Seta o indice utilizado
					GU9->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GU9->( dbSeek( cFil + cCdCida ) )
						RecLock( "GU9" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GU9" , aColsChv[nX][2] )

						MsUnLock( "GU9" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GUL"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrReg  := SubStr( aColsChv[nX][2] , 29  , 6 )
					cNrCep  := SubStr( aColsChv[nX][2] , 49  , 8 )

					//Seta a tabela
					dbSelectArea( "GUL" )
					//Seta o indice utilizado
					GUL->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GUL->( dbSeek( cFil + cNrReg + cNrCep ) )
						RecLock( "GUL" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GUL" , aColsChv[nX][2] )

						MsUnLock( "GUL" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GUC"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cCdEmit := SubStr( aColsChv[nX][2] , 31   , 14 )
					cNrTab  := SubStr( aColsChv[nX][2] , 59   , 6  )
					cNrNeg  := SubStr( aColsChv[nX][2] , 79   , 6  )
					cCdFxTv := SubStr( aColsChv[nX][2] , 100  , 4  )
					cNrRota := SubStr( aColsChv[nX][2] , 119  , 4  )
					cCdComp := SubStr( aColsChv[nX][2] , 138  , 20 )
					cEmiCom := SubStr( aColsChv[nX][2] , 173  , 14 )

					//Seta a tabela
					dbSelectArea( "GUC" )
					//Seta o indice utilizado
					GUC->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GUC->( dbSeek( cFil + cCdEmit + cNrTab + cNrNeg + cCdFxTv + cNrRota + cCdComp + cEmiCom ) )
						RecLock( "GUC" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GUC" , aColsChv[nX][2] )

						MsUnLock( "GUC" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GUA" 
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFil    := xFilial( cTabela )
					cNrReg  := SubStr( aColsChv[nX][2] , 29  , 6 )
					cNrCid  := SubStr( aColsChv[nX][2] , 49  , 7 )

					//Seta a tabela
					dbSelectArea( "GUA" )
					//Seta o indice utilizado
					GUA->( dbSetOrder(1) )
					//Posiciona no registro que foi digitado na tela
					If !GUA->( dbSeek( cFil + cNrReg + cNrCid ) )
						RecLock( "GUA" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GUA" , aColsChv[nX][2] )

						MsUnLock( "GUA" )
					EndIf
				EndIf
			Next nX
		Case cTabela $ "GW7"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFilRat  := xFilial( cTabela )
					cEmiFat  := SubStr( aColsChv[nX][2] , 30  , TamSx3("GW6_EMIFAT")[1]	)
					cSerFat  := SubStr( aColsChv[nX][2] , 45  , TamSx3("GW6_SERFAT")[1]	)
					cNrFat   := SubStr( aColsChv[nX][2] , 64  , TamSx3("GW6_NRFAT")[1]		)
					dDtEmiss := SubStr( aColsChv[nX][2] , 93  , 8   )
					cSeq     := SubStr( aColsChv[nX][2] , 112 , 5   )
					
					//Seta a tabela
					dbSelectArea("GW7")
					//Seta o indice utilizado
					GW7->( dbSetOrder(1) )
					//Posiciona no registro de acordo com os parametros
					If !GW7->( dbSeek( cFilRat + cEmiFat + cSerFat + cNrFat + dDtEmiss + cSeq ) )
						RecLock( "GW7" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GW7" , aColsChv[nX][2] )

						MsUnLock( "GW7" )
					Endif
				Endif
			Next nX
		Case cTabela $ "GWK"
			For nX := 1 to Len( aColsChv )
				If aColsChv[nX][1] $ cTabela
					cFilRatPF := xFilial( cTabela )
					cNrPF    := SubStr( aColsChv[nX][2] , 30  , 8  )
					cSeq        := SubStr( aColsChv[nX][2] , 45  , 5   )
					
					//Seta a tabela
					dbSelectArea("GWK")
					//Seta o indice utilizado
					GWK->( dbSetOrder(1) )
					//Posiciona no registro de acordo com os parametros
					If !GWK->( dbSeek( cFilRatPF + cNrPF + cSeq  ) )
						RecLock( "GWK" , .T. )
						lImp := .T.

						//Função para criar todos os dados na tabela
						GravaDados( "GWK" , aColsChv[nX][2] )

						MsUnLock( "GWK" )
					Endif
				Endif
			Next nX
	EndCase

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MarcaTodos

@ Param lMarca - Diz se marca ou desmarca o registro
@ Param aVetor - Tabelas da tela
@ Param oLbx   - Bronwe para regresf

Seleciona todos os registros

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MarcaTodos( lMarca, aVetor, oLbx )
Local  nI := 0

For nI := 1 To Len( aVetor )
	aVetor[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} GravaDados

@ Param cAlias - Nome da tabela que esta sendo criada
@ Param cChave - Chave para não serem gravados registros em tabelas erradas

@author  Jorge Matos Valcanaia
@since   03/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GravaDados( cAlias , cChave )
Local nY

	For nY := 1 to Len(aColsDds)
		If aColsDds[nY][6] == cChave
			Do Case
				Case aColsDds[nY][4] == "C"
					If "_FIL" $ aColsDds[nY][1]
						(cAlias)->&( aColsDds[nY][1] ) := xFilial( cAlias )
					Else
						(cAlias)->&( aColsDds[nY][1] ) := Alltrim( aColsDds[nY][5] )
					Endif
				Case aColsDds[nY][4] == "N"
					(cAlias)->&( aColsDds[nY][1] ) := Val( Alltrim( aColsDds[nY][5] ) )
				Case aColsDds[nY][4] == "D"
					xAux := Alltrim( aColsDds[nY][5] )

					(cAlias)->&( aColsDds[nY][1] ) := Stod( xAux )
			EndCase
		Endif
	Next nY

Return

Static Function ZeraTab()

	Local aTabelas := {"GU1", "GU2", "GU3", "GU4", "GU5", "GU6", "GU7", "GU8", "GU9",;
						"GUA", "GUB", "GUC", "GUD", "GUE", "GUF", "GUG", "GUH", "GUI",;
						"GUJ", "GUK", "GUL", "GUM", "GUP", "GUQ", "GUR", "GUS", "GUT",;
						"GUU", "GUV", "GUW", "GUX", "GUY", "GUZ", "GV0", "GV1", "GV2",;
						"GV3", "GV4", "GV5", "GV6", "GV7", "GV8", "GV9", "GVA", "GVB",;
						"GVC", "GVD", "GVE", "GVF", "GVG", "GVH", "GVI", "GVJ", "GVK",;
						"GVL", "GVM", "GVN", "GVO", "GVP", "GVT", "GW0", "GW1", "GW2",;
						"GW3", "GW4", "GW5", "GW6", "GW7", "GW8", "GW9", "GWA", "GWB",;
						"GWD", "GWF", "GWG", "GWH", "GWI", "GWJ", "GWK", "GWL", "GWM",;
						"GWN", "GWO", "GWU", "GWV", "GWW", "GWX", "GWY", "GWZ", "GX1",;
						"GX2", "GX3", "GX4", "GX5", "GX6", "GX7", "GX8", "GXA", "GXB",;
						"GXE", "GXF", "GXG", "GXH", "GXI", "GXJ", "GXL"}

	Local nCont, lErro := .F.

	For nCont := 1 to len(aTabelas)
		cQuery := "DELETE FROM " + RetSqlName(aTabelas[nCont])
		If TCSQLExec(cQuery) < 0
			MsgStop("A exclusão dos registros da tabela " +  RetSqlName(aTabelas[nCont]) + " não pode ser efetuada por um erro desconhecido. Exclua os registros manualmente." )
			lErro := .T.
		EndIf
	Next nCont

	If !lErro
		MsgInfo("Todos os registros foram excluidos.")
	EndIf

Return

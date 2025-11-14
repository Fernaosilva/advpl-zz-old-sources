#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"
#INCLUDE "FILEIO.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Avalia SX3ºAutor  ³Rafael M.Quadrotti  º Data ³  06/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Este programa tem como objetivo avaliar os arquivos SX3 de  º±±
±±º          ³acordo com uma seleção e tambem avaliar os campos nao usadosº±±
±±º          ³SERAO GERADOS DOIS ARQUIVOS TEXTOS NO DIRETóRIO JUNTO AOS   º±±
±±º          ³ARQUIVOS SX.												  º±±
±±º          ³1."SX3_Document.txt"-Selecao de acordo com o filtro definidoº±±
±±º          ³2."SX3_Usados.txt".-Caso selecionada a chave Usados sera ge-º±±
±±º          ³rado um arquivo com todos os campos NAO USADOS              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TkTXTSX3  ºAutor  ³Rafael M.Quadrotti  º Data ³  06/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função principal. Interface para definição da pesquisa      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function TkTXTSX3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local oDlg							// Objeto da Tela
Local oGrp1							// Objeto do Group , 3- Bitmap lateral
Local oBmp 							// Objeto do Bitmap lateral
local oNUsa							// 0bjeto do checkbox 	
Local lNUsa  						//Variável logica do checkbox
Local oCallCenter
Local lCallCenter 					// Uso exclusivo do CallCenter
Local cFiltro:= ""  				// Selecao para verificacao do arquivo SX3
Local cEnvServ  := GetEnvServer() 	// Variavel para formação do cRootPath
Local cIniFile  := GetADV97()     	// Variavel para formação do cRootPath
Local cRootPath := GetPvProfString(cEnvServ,"RootPath","",cIniFile) // RootPath onde os textos foram gerados.
Local cMes      := "" 				//variavel para mensagem de finalizacao das operacoes.
Local lOk	    := .F.
Local oSIX
Local lSIX 		:= .F.				// Emite Sindex
Local oSX2
Local lSX2 		:= .F. 				// Emite SX2
Local oSX6
Local lSX6 		:= .F. 				// Emite SX6

// Arrays com os titulos para impressao declarados neste ponto para a tela de configuracao.
Local aTitSix := {	{"INDICE",3},{"ORDEM",1},{"CHAVE",100}} //chave 160

Local aTitSX2 := {	{"X2_CHAVE",3},{"X2_PATH                            ",40},{"X2_ARQUIVO",8},{"X2_NOME                    ",30},{"X2_MODO",1} }

Local aTitSX6 := {	{"X6_VAR    ",10},{"X6_TIPO",1},{"X6_CONTEUD",50},{"X6_DESCRIC",50},{"X6_DESC1",50},{"X6_DESC2",50}}

Local aTitulo := {	{"ARQ",3} ,{"CAMPO     ",10} 	,{"TIP",3} 			,{"TAM",3} ,;
					{"DEC",3} ,{"TITULO    ",12} 	,{"PICTURE                                      ",45} 	,;
					{"VALID                                                                                                                           ",128} ,;
					{"F3 ",3} ,{"NIV",3}  ,{"BROW",3} }
					
Private nModulo    := 99    					//O listner nao conta como novo usuario
Private lRefresh   := .T.   					//Atualizacao de Tela 
Private lMSHelpAuto:= NIL   					//Atualizacao de Tela 
Private __cInterNet:= NIL   					//Indica se esta sendo utilizado pelo browser

nSaveMod  := nModulo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define o ambiente de trabalho			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RPCSETTYPE(3)
PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01" FUNNAME "TKTXTSX3" TABLES "SX3","SIX","SX2","SX6","SXB","SX5"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seta as variaveis para a exibicao dos helps ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqHlp     := "SIGAADV" + RetExtHlp() 	// Nome do arquivo de HELP
__cInterNet := NIL
Help        := .F.
lMSHelpAuto := NIL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dialog principal.			                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE OemToAnsi("Impressão dos dicionarios da versão 8.11") FROM 200,01 TO 450,380 PIXEL

	// GroupBox
	@ 05,02 TO 28,153 LABEL 'Objetivo' OF oDlg  PIXEL
	@ 10,004  SAY Iif(Empty(cMes), "Arquivos: SX3_Document.txt "+"/ SX3_Usados.txt",cMes)	OF oDlg SIZE 140,8 PIXEL
	
	// GroupBox
	@ 28,02 TO 53,153 LABEL 'Seleção' OF oDlg  PIXEL
	
	@ 35,004  SAY " Selecione o filtro dos arquivos : "	OF oDlg SIZE 120,8 PIXEL // Selecao para avaliação do SX3 - Opicional.
	DEFINE SBUTTON FROM 31,110 TYPE 17 ENABLE OF oDlg ACTION TkFiltro(@cFiltro,"SX3")
	
	
	//Objeto group que envolve as informacoes da tela.
	oGrp1             := TGROUP():Create(oDlg)
	oGrp1:cName       := "oGrp1"
	oGrp1:cCaption    := "Entidades"
	oGrp1:nLeft       := 05
	oGrp1:nTop        := 113
	oGrp1:nWidth      := 300
	oGrp1:nHeight     := 125
	oGrp1:lShowHint   := .F.
	oGrp1:lReadOnly   := .F.
	oGrp1:Align       := 0
	oGrp1:lVisibleControl := .T.
	
	// Bitmap lateral
	oBmp := TBITMAP():Create(oDlg)
	oBmp:cName := "oBmp"
	oBmp:cCaption := "oBmp"
	oBmp:nLeft := 316
	oBmp:nTop := 0
	oBmp:nWidth := 68
	oBmp:nHeight := 255
	oBmp:lShowHint := .F.
	oBmp:lReadOnly := .F.
	oBmp:Align := 0
	oBmp:lVisibleControl := .T.
	oBmp:cResName := "PROJETOAP"
	oBmp:lStretch := .F.
	oBmp:lAutoSize := .F.
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³CheckBox que define a geração do relatório de arquivos não usados. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 068,010 CHECKBOX oNUsa       VAR lNUsa       SIZE 130,8 PIXEL OF oDlg PROMPT "Gera arquivo dos campos não usados."
	@ 078,010 CHECKBOX oCallCenter VAR lCallCenter SIZE 130,8 PIXEL OF oDlg PROMPT "Avalia somente as tabelas do Call Center." ON CHANGE(Iif(lCallCenter,nModulo := 13,nModulo:=nSaveMod))
	@ 088,010 CHECKBOX oSIX 	   VAR lSix 	   SIZE 130,8 PIXEL OF oDlg PROMPT "Emite Sindex."
	@ 098,010 CHECKBOX oSX2 	   VAR lSX2 	   SIZE 130,8 PIXEL OF oDlg PROMPT "Emite SX2."
	@ 108,010 CHECKBOX oSX6 	   VAR lSX6 	   SIZE 130,8 PIXEL OF oDlg PROMPT "Emite SX6."
	
	//OK
	DEFINE SBUTTON FROM 82,160 TYPE 1 ENABLE OF oDlg ACTION TkCheckOK(	@lNUsa		,@cFiltro	,@lOk		,@lCallCenter,;
																		@lSIX		,@lSX2		,@lSX6		,@cMes,;
																		@cRootpath	,aTitSix	,aTitSX2	,aTitSX6,;
																		aTitulo)
	
	//Cancela
	DEFINE SBUTTON FROM 95,160 TYPE 2 ENABLE OF oDlg ACTION oDlg:End()
	
	//Parâmetros
	DEFINE SBUTTON FROM 108,160 TYPE 5 ENABLE OF oDlg ACTION TkTxtPar(@aTitSix,@aTitSX2,@aTitSX6,@aTitulo) WHEN .F.
	
ACTIVATE MSDIALOG oDlg CENTERED

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Reseta o ambiente de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RESET ENVIRONMENT

Return(NIL)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TKCHECKOK ºAutor  ³Microsiga           º Data ³  12/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Avalia o inicio do processo                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TKCHECKOK(	lNUsa		,cFiltro	,lOk		,lCallCenter,;
							lSIX		,lSX2		,lSX6		,cMes,;
							cRootpath	,aTitSix	,aTitSX2	,aTitSX6,;
							aTitulo)

If Empty(cFiltro)
	If TmkOk("Não foi definida a selecao do SX3. Deseja emitir o dicionário sem selecionar um filtro? ")
		cFiltro := 'X3_ARQUIVO != ""'
		PROCESSA({|lEnd|TkAvalia(	lNUsa	,cFiltro	,@lOk	,lCallCenter,;
									lSIX	,lSX2		,lSX6	,aTitSix,;
									aTitSX2	,aTitSX6	,aTitulo)},"Avaliando SX3...")
	Else
		// Caso exista a selecao de nao usados efetua somente esta.
		If lNUsa
			PROCESSA({|lEnd|TkAvalia(	lNUsa	,cFiltro	,@lOk	,lCallCenter,;
										lSIX	,lSX2		,lSX6	,aTitSix,;
										aTitSX2	,aTitSX6	,aTitulo)},"Avaliando SX3 - Não usados...")
		Endif
	Endif
	
Else
	PROCESSA({|lEnd|TkAvalia(	lNUsa	,cFiltro	,@lOk	,lCallCenter,;
								lSIX	,lSX2		,lSX6	,aTitSix,;
								aTitSX2	,aTitSX6	,aTitulo)},"Avaliando SX3...")
Endif

If lOk
	cMes :=" Arquivos gerados em:"+cRootpath+CurDir()
Endif

Return(lOk)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³TKfiltro  ºAutor  ³Rafael Quadrotti    º Data ³  06/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Selecao para validacao do arquivo SX3                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function TkFiltro(cFiltro,cEntidade)

Local oWnd		 := GetWndDefault() // Dialog com a seleção
Local lRet 		 := .F.
Local cDescFiltro:= ""
Local oDlgFiltro
Local oDescFiltro
Default cFiltro := ""

cDescFiltro := IIF(!Empty(cFiltro),MontDescr(cEntidade,cFiltro),"")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a descricao da selecao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgFiltro FROM  00,00 TO 200,310 TITLE OemToAnsi("Filtro") PIXEL

	@02,02 TO 75,153 LABEL OemtoAnsi("Descricao do Filtro") OF oDlgFiltro PIXEL
	@10,05 MSGET oDescFiltro VAR cDescFiltro PICTURE "@!" SIZE 145,60 OF oDlgFiltro PIXEL COLOR CLR_RED WHEN .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtro para a selecao dos registros da entidade³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE SBUTTON FROM 80,55  TYPE 17 ENABLE OF oDlgFiltro ACTION (lRet:=.T.,;
																	cFiltro  := BuildExpr(cEntidade,oWnd),;
																	cDescFiltro := MontDescr(cEntidade,cFiltro),;
																	oDescFiltro:Refresh())//Monta o filtro
	
	DEFINE SBUTTON FROM 80,90  TYPE 1 ENABLE OF oDlgFiltro ACTION oDlgFiltro:End() //Fecha a tela e mantem o filtro
	
	DEFINE SBUTTON FROM 80,125 TYPE 2 ENABLE OF oDlgFiltro ACTION (	lRet:=.F.,;
																	cDescFiltro:="",;
																	oDescFiltro:Refresh(),;
																	oDlgFiltro:End())// Cancela o filtro
	
	ACTIVATE MSDIALOG oDlgFiltro CENTERED

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³TKAvalia  ºAutor  ³Rafael Quadrotti    º Data ³  06/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Executa as validacoes definidas para o SX3 somente nas ta- º±±
±±º          ³ belas do Call Center                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TkAvalia(	lNUsa	,cFiltro	,lOk	,lCallCenter,;
							lSIX	,lSX2		,lSX6	,aTitSix,;
							aTitSX2	,aTitSX6	,aTitulo)

Local aRegFil  := {} // Registros que serao impressos de acordo com a selecao do usuario
Local aRegNusa := {} // Registros de campos NAO USADOS
Local aSIX	   := {} // Registros do Sindex
Local aSX2	   := {} // Registros do SX2
Local nHandle      	 // Arquivo TXT SX3
Local nHndUsa		 // Arquivo TXT Nao usados
Local lRet     := .F.

// Trata criacao e abertura do arquivo.
If (nHandle := FCREATE("SX3_Document.txt", 0)) == -1
	MsgStop("File cannot be created:" )
	Return lRet
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se as duas operacoes possiveis nao foram definidas não permite a execucao da rotina.³
//³Caso contrrário executa. 														   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !Empty(cFiltro) .OR. lNusa
	
	//ÚÄÄÄÄÄÄÄÄÄÄ¿
	//³Avalia SX3³
	//ÀÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea("SX3")
	DbSetOrder(1)
	ProcRegua(LastRec())
	DbGoTop()
	While (!Eof())
		
		If lCallCenter
			If  (!ALLTRIM(X3_ARQUIVO) == "AC6") .AND. (!ALLTRIM(X3_ARQUIVO) == "AC7") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "ACD") .AND. (!ALLTRIM(X3_ARQUIVO) == "ACE") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "ACF") .AND. (!ALLTRIM(X3_ARQUIVO) == "ACG") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "ACH") .AND. (!ALLTRIM(X3_ARQUIVO) == "ACI") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "SK0") .AND. (!ALLTRIM(X3_ARQUIVO) == "SK1") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "SK2") .AND. (!ALLTRIM(X3_ARQUIVO) == "SK3") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "SK4") .AND. (!ALLTRIM(X3_ARQUIVO) == "SK5") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "SK6") .AND. (!ALLTRIM(X3_ARQUIVO) == "SK7") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "SK8") .AND. (!ALLTRIM(X3_ARQUIVO) == "SK9") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "ACJ") .AND. (!ALLTRIM(X3_ARQUIVO) == "AC8") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "SKC") .AND. (!ALLTRIM(X3_ARQUIVO) == "SKD") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "SKE") .AND. (!ALLTRIM(X3_ARQUIVO) == "SKF") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "SKG") .AND. (!ALLTRIM(X3_ARQUIVO) == "SKH") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "SKI") .AND. (!ALLTRIM(X3_ARQUIVO) == "SKJ") .AND. ;
				(!ALLTRIM(X3_ARQUIVO) == "SKK") .AND.;
				(!SubStr(ALLTRIM(X3_ARQUIVO),1,2) == "SU") //Somente tabelas do Call Center
				IncProc()
				DbSkip()
				Loop
			Endif
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Avalia campos nao usados.                                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lNUsa
			If !X3USO(X3_USADO) .AND.  !("_FILIAL" $ X3_CAMPO) // Exclui os campos filiais.
				Aadd(aRegNUsa,{	X3_ARQUIVO,;
								X3_CAMPO,;
								X3_TIPO,;
								X3_TAMANHO,;
								X3_DECIMAL,;
								X3_TITULO,;
								X3_PICTURE,;
								X3_VALID,;
								X3_F3,;
								X3_NIVEL,;
								X3_BROWSE})
			Endif
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa validacao definida pelo usuario.                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cFiltro)
			IF  &(cFiltro)
				Aadd(aRegFil,{	X3_ARQUIVO,;
								X3_CAMPO,;
								X3_TIPO,;
								X3_TAMANHO,;
								X3_DECIMAL,;
								X3_TITULO,;
								X3_PICTURE,;
								X3_VALID,;
								X3_F3,;
								X3_NIVEL,;
								X3_BROWSE})
			Endif
		Endif
		IncProc()
		SX3->(DbSkip())
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Lista Sindex ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lSIX
		DbSelectArea("SIX")
		DbSetOrder(1) // INDICE+ORDEM
		DbGoTop()
		While !EOF()
			If lCallCenter
				If (!ALLTRIM(INDICE) == "AC6") .AND. (!ALLTRIM(INDICE) == "AC7") .AND. ;
					(!ALLTRIM(INDICE) == "ACD") .AND. (!ALLTRIM(INDICE) == "ACE") .AND. ;
					(!ALLTRIM(INDICE) == "ACF") .AND. (!ALLTRIM(INDICE) == "ACG") .AND. ;
					(!ALLTRIM(INDICE) == "ACH") .AND. (!ALLTRIM(INDICE) == "ACI") .AND. ;
					(!ALLTRIM(INDICE) == "SK0") .AND. (!ALLTRIM(INDICE) == "SK1") .AND. ;
					(!ALLTRIM(INDICE) == "SK2") .AND. (!ALLTRIM(INDICE) == "SK3") .AND. ;
					(!ALLTRIM(INDICE) == "SK4") .AND. (!ALLTRIM(INDICE) == "SK5") .AND. ;
					(!ALLTRIM(INDICE) == "SK6") .AND. (!ALLTRIM(INDICE) == "SK7") .AND. ;
					(!ALLTRIM(INDICE) == "SK8") .AND. (!ALLTRIM(INDICE) == "SK9") .AND. ;
					(!ALLTRIM(INDICE) == "ACJ") .AND. (!ALLTRIM(INDICE) == "AC8") .AND. ;
					(!ALLTRIM(INDICE) == "SKC") .AND. (!ALLTRIM(INDICE) == "SKD") .AND. ;
					(!ALLTRIM(INDICE) == "SKE") .AND. (!ALLTRIM(INDICE) == "SKF") .AND. ;
					(!ALLTRIM(INDICE) == "SKG") .AND. (!ALLTRIM(INDICE) == "SKH") .AND. ;
					(!ALLTRIM(INDICE) == "SKI") .AND. (!ALLTRIM(INDICE) == "SKJ") .AND. ;
					(!ALLTRIM(INDICE) == "SKK") .AND. ;
					(!SubStr(ALLTRIM(INDICE),1,2) == "SU") //Somente tabelas do Call Center
					IncProc()
					DbSkip()
					Loop
				Endif
			Endif
			
			Aadd(aSIX,{INDICE,ORDEM,CHAVE})
			DbSkip()
		End
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Lista SX2	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lSX2
		DbSelectArea("SX2")
		DbSetOrder(1) // X2_CHAVE
		DbGoTop()
		While !EOF()
			
			If lCallCenter
				If (!ALLTRIM(X2_CHAVE) == "AC6") .AND. (!ALLTRIM(X2_CHAVE) == "AC7") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "ACD") .AND. (!ALLTRIM(X2_CHAVE) == "ACE") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "ACF") .AND. (!ALLTRIM(X2_CHAVE) == "ACG") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "ACH") .AND. (!ALLTRIM(X2_CHAVE) == "ACI") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "SK0") .AND. (!ALLTRIM(X2_CHAVE) == "SK1") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "SK2") .AND. (!ALLTRIM(X2_CHAVE) == "SK3") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "SK4") .AND. (!ALLTRIM(X2_CHAVE) == "SK5") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "SK6") .AND. (!ALLTRIM(X2_CHAVE) == "SK7") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "SK8") .AND. (!ALLTRIM(X2_CHAVE) == "SK9") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "ACJ") .AND. (!ALLTRIM(X2_CHAVE) == "AC8") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "SKC") .AND. (!ALLTRIM(X2_CHAVE) == "SKD") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "SKE") .AND. (!ALLTRIM(X2_CHAVE) == "SKF") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "SKG") .AND. (!ALLTRIM(X2_CHAVE) == "SKH") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "SKI") .AND. (!ALLTRIM(X2_CHAVE) == "SKJ") .AND. ;
					(!ALLTRIM(X2_CHAVE) == "SKK") .AND. ;
					(!SubStr(ALLTRIM(X2_CHAVE),1,2) == "SU") //Somente tabelas do Call Center
					IncProc()
					DbSkip()
					Loop
				Endif
			Endif
			
			Aadd(aSX2,{X2_CHAVE,X2_PATH,X2_ARQUIVO,X2_NOME,X2_MODO })
			DbSkip()
		End
	Endif
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera arquivos textos caso existam registros nos arrays de selecao.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lSIX
		If Len(aSIX) > 0
			Processa({|lEnd|TkGerTxt(	NIL		,NIL		,NIL		,NIL,;
										@lRet	,lSIX		,.F.		,.F.,;
										aSIX	,NIL		,@nHandle	,@nHndUsa,;
										aTitSix	,aTitSX2	,aTitSX6	,aTitulo)},"Gerando arquivo Texto SINDEX...")
		Endif
	Endif
	
	If lSX2
		If Len(aSX2) > 0
			Processa({|lEnd|TkGerTxt(	NIL		,NIL		,NIL		,NIL,;
										@lRet	,.F.		,lSX2		,.F.,;
										NIL		,aSX2		,@nHandle	,@nHndUsa,;
										aTitSix	,aTitSX2	,aTitSX6	,aTitulo)},"Gerando arquivo Texto SX2...")
		Endif
	Endif
	
	If lSX6
		Processa({|lEnd|TkGerTxt(NIL		,NIL		,NIL		,NIL,;
								 @lRet		,.F.		,.F.		,lSX6,;
								 NIL		,NIL		,@nHandle	,@nHndUsa,;
								 aTitSix	,aTitSX2	,aTitSX6	,aTitulo)},"Gerando arquivo Texto SX6...")
	Endif
	
	If Len(aRegFil) > 0
		Processa({|lEnd|TkGerTxt(cFiltro,aRegFil,NIL,NIL,@lRet,.F.,.F.,.F.,NIL,NIL,@nHandle,@nHndUsa,aTitSix,aTitSX2,aTitSX6,aTitulo)},"Gerando arquivo Texto SX3...")
	Endif
	
	If Len(aRegNUsa) > 0
		FCLOSE(nHandle) // Fecha arquivo do sx3
		Processa({|lEnd|TkGerTxt(cFiltro,NIL,lNUsa,aRegnUsa,@lRet,.F.,.F.,.F.,,,@nHandle,@nHndUsa,aTitSix,aTitSX2,aTitSX6,aTitulo)},"Gerando arquivo Texto NAO USADOS...")
	Endif
	
	
	If !lRet//(Len(aRegNUsa) > 0) .AND. (Len(aRegFil) > 0)
		MsgStop("Nao foi encontrado nenhum registro de acordo com a selecao definida.")
	Endif
Else
	If lSIX
		If TmkOk("Nao foi definido nenhum tipo de seleção. Deseja emitir somente o Sindex?")
			If Len(aSIX) > 0
				Processa({|lEnd|TkGerTxt(,,,,@lRet,lSIX,.F.,.F.,aSIX,,@nHandle,@nHndUsa,aTitSix,aTitSX2,aTitSX6,aTitulo)},"Gerando arquivo Texto SINDEX...")
			Endif
			lRet := .T.
		Endif
	Endif
	
	If lSX2
		If TmkOk("Nao foi definido nenhum tipo de seleção. Deseja emitir somente o SX2?")
			If Len(aSX2) > 0
				Processa({|lEnd|TkGerTxt(,,,,@lRet,.F.,lSX2,.F.,,aSX2,@nHandle,@nHndUsa,aTitSix,aTitSX2,aTitSX6,aTitulo)},"Gerando arquivo Texto SX2...")
			Endif
			lRet := .T.
		Endif
	Endif
	
	If lSX6
		If TmkOk("Nao foi definido nenhum tipo de seleção. Deseja emitir somente o SX6?")
			Processa({|lEnd|TkGerTxt(,,,,@lRet,.F.,.F.,lSX6,,,@nHandle,@nHndUsa,aTitSix,aTitSX2,aTitSX6,aTitulo)},"Gerando arquivo Texto SX6...")
			lRet := .T.
		Endif
	Endif
	If !lRet
		MsgStop("A selecao do filtro esta vazia. Por favor Insira sua selecao para que o programa seja executado.")
	Endif
Endif

FCLOSE(nHandle)
lOk := lRet

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³TKGerTxt  ºAutor  ³Rafael Quadrotti    º Data ³  06/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera arquivos textos de acordo com os arrays de selecao.   º±±
±±º          ³SERAO GERADOS DOIS ARQUIVOS TEXTOS NO DIRETóRIO JUNTO AOS   º±±
±±º          ³ARQUIVOS SX.												  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function TkGerTxt(	cFiltro		,aRegFil	,lNusa		,aRegNUSA,;
							lConfirma	,lSIX		,lSX2		,lSX6,;
							aSIX		,aSX2		,nHandle	,nHndUsa,;
							aTitSix		,aTitSX2	,aTitSX6	,aTitulo)

Local nRegs   := 0 // Contadores
Local nregs2  := 0 // Contadores
Local nRegTIT := 0 // Contator do titulo
Local lRet  := .F.

Local cPula   := ""

If lNUsa == Nil
	
	Do Case
		Case lSIX
			//ProcRegua(Len(aSIX))
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, "Emissão  dos INDICES do sistema." + CRLF)
			FWRITE(nHandle, CRLF)
			
			For nRegs := 1 To len(aTitSIX)
				FWRITE(nHandle, aTitSIX[nRegs][1] + "|")
			Next nRegs
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, "------------------------------------------------------------------------------"+CRLF)
			
			cPula := aSix[1][1]
			For nRegs := 1 TO Len(aSIX)
				
				// Verifica se mudou o ALIAS para pular uma linha
				If cPula <> aSIX[nRegs,1]
					FWRITE(nHandle, CRLF)
					cPula := aSIX[nRegs,1]
				Endif
				
				For nRegs2 := 1 To Len(aSIX[nRegs])
					
					If (Len(aSix[nRegs][nRegs2]) > aTitSix[nRegs2][2])//Tamanho do dado maior que tamanho definido para o campo
						aSix[nRegs][nRegs2] := SubStr(aSix[nRegs][nRegs2],1,aTitSix[nRegs2][2]) //trunca
					Endif
					
					FWRITE(nHandle, Transform(aSix[nRegs][nRegs2],"@!")+ "|")
					
				Next nRegs2
				
				FWRITE(nHandle, CRLF)  // Pula linha
				IncProc()
			Next nRegs
			
		Case lSX2
			
			//ProcRegua(Len(aSX2))
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, "Emissão dos ARQUIVOS do sistema." + CRLF)
			FWRITE(nHandle, CRLF)
			
			For nRegs := 1 To len(aTitSX2)
				FWRITE(nHandle, aTitSX2[nRegs][1] + "|")
			Next nRegs
			
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, "------------------------------------------------------------------------------"+CRLF)
			
			For nRegs := 1 TO Len(aSX2)
				For nRegs2 := 1 To Len(aSX2[nRegs])
					
					If (Len(aSX2[nRegs][nRegs2]) > aTitSX2[nRegs2][2])//Tamanho do dado maior que tamanho definido para o campo
						aSX2[nRegs][nRegs2] := SubStr(aSX2[nRegs][nRegs2],1,aTitSX2[nRegs2][2]) //trunca
					Endif
					FWRITE(nHandle, Transform(aSX2[nRegs][nRegs2],"@!")+ "|")
					
				Next nRegs2
				
				FWRITE(nHandle, CRLF)  // Pula linha
			Next nRegs
			
		Case lSX6
			
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, "EMISSAO DO SX6."+ CRLF)
			FWRITE(nHandle, CRLF)
			
			For nRegs := 1 To len(aTitSX6)
				FWRITE(nHandle, aTitSX6[nRegs][1] + "|")
			Next nRegs
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, "------------------------------------------------------------------------------"+CRLF)
			
			
			DbSelectArea("SX6")
			DbSetOrder(1)
			DbGoTop()
			While !EOF()
				FWRITE(nHandle,      SubStr(SX6->X6_VAR    , 1, aTitSX6[1][2]);
				+"|"+SubStr(SX6->X6_TIPO   , 1, aTitSX6[2][2]);
				+"|"+SubStr(SX6->X6_CONTEUD, 1, aTitSX6[3][2]);
				+"|"+SubStr(SX6->X6_DESCRIC, 1, aTitSX6[4][2]);
				+"|"+SubStr(SX6->X6_DESC1  , 1, aTitSX6[5][2]);
				+"|"+SubStr(SX6->X6_DESC2  , 1, aTitSX6[6][2]);
				+"|"+CRLF)
				
				DbSkip()
			End
			
		Case Len(aRegFil) > 0
			ProcRegua(Len(aRegFil))
			
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, "EMISSAO DO SX3.  Selecao definida : "+ cFiltro + CRLF)
			FWRITE(nHandle, CRLF)
			
			
			FWRITE(nHandle, aRegFil[1,1]+" - "+ Posicione('SX2',1,aRegFil[1,1],'X2_NOME') +CRLF)
			For nRegs := 1 To len(aTitulo)
				FWRITE(nHandle, aTitulo[nRegs][1] + "|")
			Next nRegs
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, Replicate("-",226)+CRLF)
			
			cPula := aRegFil[1,1]
			
			For nRegs := 1 TO Len(aRegFil)
				
				// Verifica se mudou o ALIAS para pular uma linha
				If cPula <> aRegFil[nRegs,1]
					FWRITE(nHandle, CRLF)
					cPula := aRegFil[nRegs,1]
					
					FWRITE(nHandle, aRegFil[nRegs,1]+" - "+ Posicione('SX2',1,aRegFil[nRegs,1],'X2_NOME') +CRLF)
					For nRegTIT := 1 To len(aTitulo)
						FWRITE(nHandle, aTitulo[nRegTIT][1] + "|")
					Next nRegTIT
					FWRITE(nHandle, CRLF)
					FWRITE(nHandle, Replicate("-",226)+CRLF)
					
				Endif
				
				For nRegs2 := 1 To Len(aRegFil[nRegs])
					
					// trunca de acordo com o tamanho definido por campo .
					If ValType(aRegFil[nRegs][nRegs2]) <> "N" // diferente de numerico
						If (Len(aRegFil[nRegs][nRegs2]) > aTitulo[nRegs2][2])//Tamanho do dado maior que tamanho definido para o campo
							aRegFil[nRegs][nRegs2] := SubStr(aRegFil[nRegs][nRegs2],1,aTitulo[nRegs2][2]) //trunca
						Endif
					Endif
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Imprime os dados.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ValType(aRegFil[nRegs][nRegs2]) <> "N"
						FWRITE(nHandle, Transform(aRegFil[nRegs][nRegs2],"@!")+ "|")
					Else
						FWRITE(nHandle, Transform(aRegFil[nRegs][nRegs2],"999")+ "|")
					Endif
					
				Next nRegs2
				FWRITE(nHandle, CRLF)  // Pula linha
				
				
			Next nRegs
			
			lRet := .T.
			
			
	EndCase
	
ElseIf lNUsa
	
	FCLOSE(nHandle) // Fecha arquivo do sx3
	
	ProcRegua(Len(aRegNusa))
	
	IF (nHndUsa := FCREATE("SX3_Usados.txt", 0)) == -1
		If FERASE("SX3_Usados.txt", 0) == -1
			MsgStop ("O Arquivo não pode ser apagado")
		Else
			If FCREATE("SX3_Usados.txt", 0) == -1
				MsgStop ("O Arquivo não pode ser criado:" )
			Endif
		Endif
	Else
		FWRITE(nHndUsa, "CAMPOS NÃO USADOS "+  CRLF)
		FWRITE(nHndUsa, CRLF)
		
		
		FWRITE(nHndUsa, aRegNUSA[1,1]+" - "+ Posicione('SX2',1,aRegNUSA[1,1],'X2_NOME') +CRLF)
		For nRegs := 1 To len(aTitulo)
			FWRITE(nHndUsa, aTitulo[nRegs][1] + "|")
		Next nRegs
		FWRITE(nHndUsa, CRLF)
		FWRITE(nHndUsa, Replicate("-",226)+CRLF)
		
		cPula := aRegnUSA[1,1]
		
		For nRegs := 1 TO Len(aRegnuSA)
			
			// Verifica se mudou o ALIAS para pular uma linha
			If cPula <> aRegnuSA[nRegs,1]
				FWRITE(nHndUsa, CRLF)
				cPula := aRegnuSA[nRegs,1]
				
				FWRITE(nHndUsa, aRegnuSA[nRegs,1]+" - "+ Posicione('SX2',1,aRegnuSA[nRegs,1],'X2_NOME') +CRLF)
				For nRegTIT := 1 To len(aTitulo)
					FWRITE(nHndUsa, aTitulo[nRegTIT][1] + "|")
				Next nRegTIT
				FWRITE(nHndUsa, CRLF)
				FWRITE(nHndUsa, Replicate("-",226)+CRLF)
				
			Endif
			
			
			For nRegs2 := 1 To Len(aRegnuSA[nRegs])
				
				// trunca de acordo com  o tamanho definido por campo .
				If ValType(aRegnuSA[nRegs][nRegs2]) <> "N" // diferente de numerico
					If (Len(aRegnuSA[nRegs][nRegs2]) > aTitulo[nRegs2][2])//Tamanho do dado maior que tamanho definido para o campo
						aRegNUSA[nRegs][nRegs2] := SubStr(aRegNUSA[nRegs][nRegs2],1,aTitulo[nRegs2][2]) //trunca
					Endif
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime os dados.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ValType(aRegnuSA[nRegs][nRegs2]) <> "N"
					FWRITE(nHndUsa, Transform(aRegnuSA[nRegs][nRegs2],"@!")+ "|")
				Else
					FWRITE(nHndUsa, Transform(aRegnuSA[nRegs][nRegs2],"999")+ "|")
				Endif
				
			Next nRegs2
			FWRITE(nHndUsa, CRLF)  // Pula linha
			
			
		Next nRegs
		
		lRet := .T.
		FCLOSE(nHndUsa)// Fecha o arquivo
	Endif
Endif
If lRet
	lConfirma := lRet
	MsgInfo("Operacao concluida com sucesso")
Endif
Return (lRet)

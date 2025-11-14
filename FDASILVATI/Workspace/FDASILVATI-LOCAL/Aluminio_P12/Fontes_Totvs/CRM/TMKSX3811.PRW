#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAvalia SX3บAutor  ณRafael M.Quadrotti  บ Data ณ  06/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEste programa tem como objetivo avaliar os arquivos SX3 de  บฑฑ
ฑฑบ          ณacordo com uma sele็ใo e tambem avaliar os campos nao usadosบฑฑ
ฑฑบ          ณSERAO GERADOS DOIS ARQUIVOS TEXTOS NO DIRET๓RIO JUNTO AOS   บฑฑ
ฑฑบ          ณARQUIVOS SX.												  บฑฑ
ฑฑบ          ณ1."SX3_Document.txt"-Selecao de acordo com o filtro definidoบฑฑ
ฑฑบ          ณ2."SX3_Usados.txt".-Caso selecionada a chave Usados sera ge-บฑฑ
ฑฑบ          ณrado um arquivo com todos os campos NAO USADOS              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTMKSX     บAutor  ณRafael M.Quadrotti  บ Data ณ  06/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo principal. Interface para defini็ใo da pesquisa      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณPROTHEUS 8                                                  บฑฑ
ฑฑฬออออออออออุอออออออออออออออัออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAnalista  ณ Data/Bops/Ver ณManutencao Efetuada                         บฑฑ
ฑฑฬออออออออออุออออออออัออออออุออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบMarcelo K ณ06/06/02ณ710   ณ-Revisao do fonte                           บฑฑ
ฑฑบ          ณ        ณ      ณ                                            บฑฑ
ฑฑบ          ณ        ณ      ณ                                            บฑฑ
ฑฑศออออออออออฯออออออออฯออออออฯออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Main Function TMKSX()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local oGeraTxt						// 1-Tela 
Local oGrp1                 		// 2- Group 
Local oBmp 							// 3- Bitmap lateral	
local onUsa 
Local lnUsa  						// 2- Variavel logica do checkbox
Local oCallCenter
Local lCallCenter 					// Uso exclusivo do CallCenter
Local oSigaGpr   					
Local lSigaGpr    					// Uso exclusivo do SIGAGPR
Local cFiltro	:= ""  				// Selecao para verificacao do arquivo SX3
Local cEnvServ  := GetEnvServer() 	// Variavel para forma็ใo do cRootPath
Local cIniFile  := GetADV97()     	// Variavel para forma็ใo do cRootPath
Local cRootPath := GetPvProfString(cEnvServ,"RootPath","",cIniFile) // RootPath onde os textos foram gerados.
Local cMes      := "" 				//variavel para mensagem de finalizacao das operacoes.
Local lOk	    := .F.
Local oSIX
Local lSIX 		:= .F.				// Emite Sindex
Local oSX2
Local lSX2 		:= .F. 				// Emite SX2
Local oSX6
Local lSX6 		:= .F. 				// Emite SX6
Local oSX9
Local lSX9 		:= .F. 				// Emite SX9

// Arrays com os titulos para impressao declarados neste ponto para a tela de configuracao.
Local aTitSix := {	{"INDICE",3},;
					{"ORDEM",1},;
					{"CHAVE",100}} //chave 160

Local aTitSX2 := {	{"X2_CHAVE",3},;
					{"X2_PATH                            ",40},;
					{"X2_ARQUIVO",8},;
					{"X2_NOME                    ",30},;
					{"X2_MODO",1},; 
					{"X2_UNICO                                                                                                                                                                                                                                                 ",2501} }

Local aTitSX6 := {	{"X6_VAR     ",10},;
					{"X6_TIPO    ",10},;
					{"X6_CONTEUD      ",15},;
					{"X6_DESCRIC                                       ",50},;
					{"X6_DESC1                                         ",50},;
					{"X6_DESC2                                         ",50}}

Local aTitulo := {	{"ARQ",3} ,;
					{"CAMPO     ",10} 	,;
					{"TIP",3} 			,;
					{"TAM",3} ,;
					{"DEC",3} ,;
					{"TITULO    ",12} 		,;
					{"PICTURE                                      ",45} 	,;
					{"VALID                                                                                                                           ",128} ,;
					{"F3 ",3},;
					{"NIV",3},;
					{"BROW",3} }

Local aTitSX9 := {	{"DOM",3},;
					{"LIGA",4},;
					{"EXPRESSAO DOMINIO                                                              ",80} ,;
					{"ORD",3},;
					{"LCONTRA",4} ,;
					{"CONTRA",3},;
					{"EXPRESSAO CONTA                                                                ",80} ,;
					{"CONDICAO SQL                                                                   ",80} }
Private nModulo 

nSaveMod  := nModulo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine o ambiente de trabalho			   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RPCSETTYPE(3)
PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeta as variaveis para a exibicao dos helps ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cArqHlp     := "SIGAADV" + RetExtHlp() 	// Nome do arquivo de HELP
__cInterNet := NIL
help        := .F.
lMSHelpAuto := NIL

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDialog principal.			                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oGeraTxt TITLE OemToAnsi("Impressใo dos dicionarios da versใo 8.11") From 200,01 TO 480,380 PIXEL

	// GroupBox
	@ 05,02 TO 28,183 LABEL OF oGeraTxt  PIXEL
	@ 10,004  SAY Iif(Empty(cMes), "Arquivos: SX3_Document.txt "+"/ SX3_Usados.txt",cMes)	OF oGeraTxt SIZE 140,8 PIXEL
	
	// GroupBox
	@ 28,02 TO 53,153 LABEL "Sele็ใo" OF oGeraTxt  PIXEL
	
	@ 35,004  SAY " Selecione o filtro dos arquivos : "	OF oGeraTxt SIZE 120,8 PIXEL // Selecao para avalia็ใo do SX3 - Opicional.
	DEFINE SBUTTON FROM 31,110 TYPE 17 ENABLE OF oGeraTxt ACTION TkFiltro(@cFiltro,"SX3")
	
	
	//Objeto group que envolve as informacoes da tela.
	oGrp1             := TGROUP():Create(oGeraTxt)
	oGrp1:cName       := "oGrp1"
	oGrp1:cCaption    := "Entidades"
	oGrp1:nLeft       := 05
	oGrp1:nTop        := 113
	oGrp1:nWidth      := 300
	oGrp1:nHeight     := 150
	oGrp1:lShowHint   := .F.
	oGrp1:lReadOnly   := .F.
	oGrp1:Align       := 0
	oGrp1:lVisibleControl := .T.
	
	// Bitmap lateral
	oBmp := TBITMAP():Create(oGeraTxt)
	oBmp:cName 				:= "oBmp"
	oBmp:cCaption 			:= "oBmp"
	oBmp:nLeft 				:= 316
	oBmp:nTop 				:= 0
	oBmp:nWidth 			:= 68
	oBmp:nHeight 			:= 255
	oBmp:lShowHint 			:= .F.
	oBmp:lReadOnly 			:= .F.
	oBmp:Align 				:= 0
	oBmp:lVisibleControl 	:= .T.
	oBmp:cResName 			:= "PROJETOAP"
	oBmp:lStretch 			:= .F.
	oBmp:lAutoSize 			:= .F.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCheckBox que define a gera็ใo do relatorio de arquivos nใo usados  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	@ 068,010 CHECKBOX onUsa       VAR lnUsa       SIZE 130,8 PIXEL OF oGeraTxt PROMPT "Gera arquivo dos campos nใo usados."
	@ 078,010 CHECKBOX oCallCenter VAR lCallCenter SIZE 130,8 PIXEL OF oGeraTxt PROMPT "Avalia somente as tabelas do CALL CENTER." ON CHANGE(Iif(lCallCenter,nModulo := 13,nModulo:=nSaveMod))
	@ 088,010 CHECKBOX oSigaGpr	   VAR lSigaGpr    SIZE 130,8 PIXEL OF oGeraTxt PROMPT "Avalia somente as tabelas do SIGAGPR    ." ON CHANGE(Iif(lSIGAGPR,nModulo:= 46,nModulo:=nSaveMod))
	@ 098,010 CHECKBOX oSIX 	   VAR lSix 	   SIZE 130,8 PIXEL OF oGeraTxt PROMPT "Emite Sindex."
	@ 108,010 CHECKBOX oSX2 	   VAR lSX2 	   SIZE 130,8 PIXEL OF oGeraTxt PROMPT "Emite SX2."
	@ 118,010 CHECKBOX oSX6 	   VAR lSX6 	   SIZE 130,8 PIXEL OF oGeraTxt PROMPT "Emite SX6."
	@ 128,010 CHECKBOX oSX9 	   VAR lSX9 	   SIZE 130,8 PIXEL OF oGeraTxt PROMPT "Emite SX9."
	
	//OK
	DEFINE SBUTTON FROM 82,160 TYPE 1 ENABLE OF oGeraTxt ACTION TkCheckOK(	@lnUsa		,@cFiltro	,@lOk		,@lCallCenter,;
																			@lSIX		,@lSX2		,@lSX6		,@cMes,;
																			@cRootpath	,aTitSix	,aTitSX2	,aTitSX6,;
																			aTitulo		,aTitSx9	,@lSX9		,@lSigaGpr)
	//Cancela
	DEFINE SBUTTON FROM 95,160 TYPE 2 ENABLE OF oGeraTxt ACTION oGeraTxt:End()
	
	//Parโmetros
	//DEFINE SBUTTON FROM 108,160 TYPE 5 ENABLE OF oGeraTxt ACTION TKTxtPar(@aTitSix,@aTitSX2,@aTitSX6,@aTitulo) WHEN .F.

ACTIVATE MSDIALOG oGeraTxt CENTERED
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณReseta o ambiente de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RESET ENVIRONMENT

Return(NIL)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTKCHECKOK บAutor  ณMicrosiga           บ Data ณ  12/03/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Avalia o inicio do processo                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PROTHEUS 8                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TKCHECKOK(	lnUsa		,cFiltro	,lOk		,lCallCenter,;
							lSIX		,lSX2		,lSX6		,cMes,;
							cRootpath	,aTitSix	,aTitSX2	,aTitSX6,;
							aTitulo		,aTitSx9	,lSX9		,lSigaGpr)

If TRIM(cFiltro) <> "X3_ARQUIVO !="
	If TmkOk("Nใo foi definida a selecao do SX3. Deseja emitir o dicionแrio sem selecionar um filtro? ")
		cFiltro := 'X3_ARQUIVO != ""'
		PROCESSA({|lEnd|TkAvalia(	lnUsa	,cFiltro	,@lOk		,lCallCenter,;
									lSIX	,lSX2		,lSX6		,aTitSix,;
									aTitSX2	,aTitSX6	,aTitulo	,aTitSx9,;
									lSX9	,lSigaGpr	) },"Avaliando SX3...")
	Else
		// Caso exista a selecao de nao usados efetua somente esta.
		If lnUsa
			PROCESSA({|lEnd|TkAvalia(	lnUsa	,cFiltro	,@lOk		,lCallCenter,;
										lSIX	,lSX2		,lSX6		,aTitSix,;
										aTitSX2	,aTitSX6	,aTitulo	,aTitSx9,;
										lSX9	,lSigaGpr) },"Avaliando SX3 - Nใo usados...")
		Endif
	Endif
	
Else
	PROCESSA({|lEnd|TkAvalia(	lnUsa	,cFiltro	,@lOk		,lCallCenter,;
								lSIX	,lSX2		,lSX6		,aTitSix,;
								aTitSX2	,aTitSX6	,aTitulo	,aTitSx9,;
								lSX9	,lSigaGpr)},"Avaliando SX3...")
Endif

If lOk
	cMes :=" Arquivos gerados em:"+cRootpath+CurDir()
Endif

Return(lOk)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณTKfiltro  บAutor  ณRafael Quadrotti    บ Data ณ  06/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Selecao para validacao do arquivo SX3                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PROTHEUS 8                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function TkFiltro(cFiltro,cEntidade)

Local oWnd		 := GetWndDefault() // Dialog com a sele็ใo
Local lRet 		 := .F.
Local cDescFiltro:= ""
Local oDlgFiltro
Local oDescFiltro
Default cFiltro  := ""

cDescFiltro := IIF(!Empty(cFiltro),MontDescr(cEntidade,cFiltro),"")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza a descricao da selecao.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlgFiltro FROM  00,00 TO 200,310 TITLE OemToAnsi("Filtro") PIXEL

	@02,02 TO 75,153 LABEL OemtoAnsi("Descricao do Filtro") OF oDlgFiltro PIXEL
	@10,05 MSGET oDescFiltro VAR cDescFiltro PICTURE "@!" SIZE 145,60 OF oDlgFiltro PIXEL COLOR CLR_RED WHEN .F.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFiltro para a selecao dos registros da entidadeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณTKAvalia  บAutor  ณRafael Quadrotti    บ Data ณ  06/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Executa as validacoes definidas para o SX3 somente nas     บฑฑ
ฑฑบ          ณ Tabelas do Call Center                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PROTHEUS 8                                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function TkAvalia(	lnUsa	,cFiltro	,lOk		,lCallCenter,;
							lSIX	,lSX2		,lSX6		,aTitSix,;
							aTitSX2	,aTitSX6	,aTitulo	,aTitSx9,;
							lSX9	,lSigaGpr)

Local aRegFil  := {}	// Registros que serao impressos de acordo com a selecao do usuario
Local aRegNusa := {} 	// Registros de campos NAO USADOS
Local aSIX	   := {} 	// Registros do Sindex
Local aSX2	   := {} 	// Registros do SX2
Local aSX9	   := {} 	// Registros do SX9	
Local aSX6	   := {}	// Registros do SX6
Local nHandle      	 	// Arquivo TXT SX3
Local nHndUsa		 	// Arquivo TXT Nao usados
Local lRet     := .F.

// Trata criacao e abertura do arquivo.
IF (nHandle := FCREATE("SX3_Document.txt", 0)) == -1
	MsgStop("O arquivo nao pode ser criado" )
	Return(lRet)
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe as duas operacoes possiveis nao foram definidas nใo permite a execucao da rotina.ณ
//ณCaso contrario executa. 														       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !Empty(cFiltro <> "X3_ARQUIVO!=") .OR. lnUsa
	
	//ฺฤฤฤฤฤฤฤฤฤฤฟ
	//ณAvalia SX3ณ
	//ภฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea("SX3")
	DbSetOrder(1)
	ProcRegua(LastRec())
	DbGoTop()
	While (!Eof())

		Do Case
			Case lCallCenter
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
					(!SubStr(ALLTRIM(X3_ARQUIVO),1,2) == "SU") //Somente tabelas do Call Center
					IncProc()
					DbSkip()
					Loop
				Endif        
			
        	Case lSigaGpr

				If  (!ALLTRIM(X3_ARQUIVO) == "SKA") .AND. (!ALLTRIM(X3_ARQUIVO) == "SKB") .AND. ;
					(!ALLTRIM(X3_ARQUIVO) == "SKC") .AND. (!ALLTRIM(X3_ARQUIVO) == "SKD") .AND. ;
					(!ALLTRIM(X3_ARQUIVO) == "SKE") .AND. (!ALLTRIM(X3_ARQUIVO) == "SKF") .AND. ;
					(!ALLTRIM(X3_ARQUIVO) == "SKG") .AND. (!ALLTRIM(X3_ARQUIVO) == "SKH") .AND. ;
					(!ALLTRIM(X3_ARQUIVO) == "SKI") .AND. (!ALLTRIM(X3_ARQUIVO) == "SKJ") .AND. ;
					(!ALLTRIM(X3_ARQUIVO) == "SKK")
					IncProc()
					DbSkip()
					Loop
				Endif        

		EndCase
				
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAvalia campos nao usados.                                                           ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If lnUsa
			If !X3USO(X3_USADO)
				AAdd(aRegNUsa,{	X3_ARQUIVO,;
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
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณExecuta validacao definida pelo usuario.                                            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If (cFiltro <> "X3_ARQUIVO!=")
			 &(cFiltro)
		Endif
        
		Aadd(aRegFil,{	X3_ARQUIVO	,;
						X3_CAMPO	,;
						X3_TIPO		,;
						X3_TAMANHO	,;
						X3_DECIMAL	,;
						X3_TITULO	,;
						X3_PICTURE	,;
						X3_VALID	,;
						X3_F3		,;
						X3_NIVEL 	,;
						X3_BROWSE})
						
		IncProc()
		DbSkip()
	End
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLista Sindex ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lSIX
		DbSelectArea("SIX")
		DbSetOrder(1) // INDICE+ORDEM
		DbGoTop()
		While !EOF()                
		
			Do Case
				Case lCallCenter
					If  (!ALLTRIM(INDICE) == "AC6") .AND. (!ALLTRIM(INDICE) == "AC7") .AND. ;
						(!ALLTRIM(INDICE) == "ACD") .AND. (!ALLTRIM(INDICE) == "ACE") .AND. ;
						(!ALLTRIM(INDICE) == "ACF") .AND. (!ALLTRIM(INDICE) == "ACG") .AND. ;
						(!ALLTRIM(INDICE) == "ACH") .AND. (!ALLTRIM(INDICE) == "ACI") .AND. ;
						(!ALLTRIM(INDICE) == "SK0") .AND. (!ALLTRIM(INDICE) == "SK1") .AND. ;
						(!ALLTRIM(INDICE) == "SK2") .AND. (!ALLTRIM(INDICE) == "SK3") .AND. ;
						(!ALLTRIM(INDICE) == "SK4") .AND. (!ALLTRIM(INDICE) == "SK5") .AND. ;
						(!ALLTRIM(INDICE) == "SK6") .AND. (!ALLTRIM(INDICE) == "SK7") .AND. ;
						(!ALLTRIM(INDICE) == "SK8") .AND. (!ALLTRIM(INDICE) == "SK9") .AND. ;
						(!ALLTRIM(INDICE) == "ACJ") .AND. (!ALLTRIM(INDICE) == "AC8") .AND. ;
						(!SubStr(ALLTRIM(INDICE),1,2) == "SU") //Somente tabelas do Call Center
						IncProc()
						DbSkip()
						Loop
					Endif

				Case lSigaGpr

					If  (!ALLTRIM(INDICE) == "SKA") .AND. (!ALLTRIM(INDICE) == "SKB") .AND. ;
						(!ALLTRIM(INDICE) == "SKC") .AND. (!ALLTRIM(INDICE) == "SKD") .AND. ;
						(!ALLTRIM(INDICE) == "SKE") .AND. (!ALLTRIM(INDICE) == "SKF") .AND. ;
						(!ALLTRIM(INDICE) == "SKG") .AND. (!ALLTRIM(INDICE) == "SKH") .AND. ;
						(!ALLTRIM(INDICE) == "SKI") .AND. (!ALLTRIM(INDICE) == "SKJ") .AND. ;
						(!ALLTRIM(INDICE) == "SKK")
						IncProc()
						DbSkip()
						Loop
					Endif        
			
			Endcase
			
			
			Aadd(aSIX,{	INDICE,;
						ORDEM,;
						CHAVE})
			DbSkip()
		End
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLista SX2	ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lSX2
		DbSelectArea("SX2")
		DbSetOrder(1) // X2_CHAVE
		DbGoTop()
		While !EOF()
			
			Do Case
				Case lCallCenter
					If  (!ALLTRIM(X2_CHAVE) == "AC6") .AND. (!ALLTRIM(X2_CHAVE) == "AC7") .AND. ;
						(!ALLTRIM(X2_CHAVE) == "ACD") .AND. (!ALLTRIM(X2_CHAVE) == "ACE") .AND. ;
						(!ALLTRIM(X2_CHAVE) == "ACF") .AND. (!ALLTRIM(X2_CHAVE) == "ACG") .AND. ;
						(!ALLTRIM(X2_CHAVE) == "ACH") .AND. (!ALLTRIM(X2_CHAVE) == "ACI") .AND. ;
						(!ALLTRIM(X2_CHAVE) == "SK0") .AND. (!ALLTRIM(X2_CHAVE) == "SK1") .AND. ;
						(!ALLTRIM(X2_CHAVE) == "SK2") .AND. (!ALLTRIM(X2_CHAVE) == "SK3") .AND. ;
						(!ALLTRIM(X2_CHAVE) == "SK4") .AND. (!ALLTRIM(X2_CHAVE) == "SK5") .AND. ;
						(!ALLTRIM(X2_CHAVE) == "SK6") .AND. (!ALLTRIM(X2_CHAVE) == "SK7") .AND. ;
						(!ALLTRIM(X2_CHAVE) == "SK8") .AND. (!ALLTRIM(X2_CHAVE) == "SK9") .AND. ;
						(!ALLTRIM(X2_CHAVE) == "ACJ") .AND. (!ALLTRIM(X2_CHAVE) == "AC8") .AND. ;
						(!SubStr(ALLTRIM(X2_CHAVE),1,2) == "SU") //Somente tabelas do Call Center
						IncProc()
						DbSkip()
						Loop
					Endif
					
				Case lSigaGpr					

					If  (!ALLTRIM(X2_ARQUIVO) == "SKA") .AND. (!ALLTRIM(X2_ARQUIVO) == "SKB") .AND. ;
						(!ALLTRIM(X2_ARQUIVO) == "SKC") .AND. (!ALLTRIM(X2_ARQUIVO) == "SKD") .AND. ;
						(!ALLTRIM(X2_ARQUIVO) == "SKE") .AND. (!ALLTRIM(X2_ARQUIVO) == "SKF") .AND. ;
						(!ALLTRIM(X2_ARQUIVO) == "SKG") .AND. (!ALLTRIM(X2_ARQUIVO) == "SKH") .AND. ;
						(!ALLTRIM(X2_ARQUIVO) == "SKI") .AND. (!ALLTRIM(X2_ARQUIVO) == "SKJ") .AND. ;
						(!ALLTRIM(X2_ARQUIVO) == "SKK")
						IncProc()
						DbSkip()
						Loop
					Endif
			Endcase
			
			Aadd(aSX2,{	X2_CHAVE,;
						X2_PATH,;
						X2_ARQUIVO,;
						X2_NOME,;
						X2_MODO,;
						X2_UNICO })
			DbSkip()
		End
	Endif

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLista SX6	ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lSX6
		DbSelectArea("SX6")
		DbSetOrder(1) // X6_CHAVE
		DbGoTop()
		While !EOF()
			
			Do Case
				Case lCallCenter
					If (LEFT(X6_VAR,6) <> "MV_TMK") .AND. (LEFT(X6_VAR,5) <> "MV_TK")  .AND. (TRIM(X6_VAR) <> "MV_OPFAT") //Somente tabelas do Call Center
						IncProc()
						DbSkip()
						Loop
					Endif
			
				Case lSigaGpr
					If (LEFT(X6_VAR,6) <> "MV_GPR")
						IncProc()
						DbSkip()
						Loop
					Endif
			Endcase
			
			Aadd(aSX6,{	X6_VAR,;
						X6_TIPO,;
						X6_CONTEUD,;
						X6_DESCRIC,;
						X6_DESC1,;
						X6_DESC2 })
			DbSkip()
		End
	Endif


	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณLista SX9	ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lSX9
		DbSelectArea("SX9")
		DbSetOrder(1) //X9_DOM 
		DbGoTop()
		While !EOF()
			
            Do Case
				Case lCallCenter
					If  (!ALLTRIM(X9_DOM) == "AC6") .AND. (!ALLTRIM(X9_DOM) == "AC7") .AND. ;
						(!ALLTRIM(X9_DOM) == "ACD") .AND. (!ALLTRIM(X9_DOM) == "ACE") .AND. ;
						(!ALLTRIM(X9_DOM) == "ACF") .AND. (!ALLTRIM(X9_DOM) == "ACG") .AND. ;
						(!ALLTRIM(X9_DOM) == "ACH") .AND. (!ALLTRIM(X9_DOM) == "ACI") .AND. ;
						(!ALLTRIM(X9_DOM) == "SK0") .AND. (!ALLTRIM(X9_DOM) == "SK1") .AND. ;
						(!ALLTRIM(X9_DOM) == "SK2") .AND. (!ALLTRIM(X9_DOM) == "SK3") .AND. ;
						(!ALLTRIM(X9_DOM) == "SK4") .AND. (!ALLTRIM(X9_DOM) == "SK5") .AND. ;
						(!ALLTRIM(X9_DOM) == "SK6") .AND. (!ALLTRIM(X9_DOM) == "SK7") .AND. ;
						(!ALLTRIM(X9_DOM) == "SK8") .AND. (!ALLTRIM(X9_DOM) == "SK9") .AND. ;
						(!ALLTRIM(X9_DOM) == "ACJ") .AND. (!ALLTRIM(X9_DOM) == "AC8") .AND. ;
						(!SubStr(ALLTRIM(X9_DOM),1,2) == "SU") //Somente tabelas do Call Center
						IncProc()
						DbSkip()
						Loop
					Endif

				Case lSigaGpr

					If  (!ALLTRIM(X9_DOM) == "SKA") .AND. (!ALLTRIM(X9_DOM) == "SKB") .AND. ;
						(!ALLTRIM(X9_DOM) == "SKC") .AND. (!ALLTRIM(X9_DOM) == "SKD") .AND. ;
						(!ALLTRIM(X9_DOM) == "SKE") .AND. (!ALLTRIM(X9_DOM) == "SKF") .AND. ;
						(!ALLTRIM(X9_DOM) == "SKG") .AND. (!ALLTRIM(X9_DOM) == "SKH") .AND. ;
						(!ALLTRIM(X9_DOM) == "SKI") .AND. (!ALLTRIM(X9_DOM) == "SKJ") .AND. ;
						(!ALLTRIM(X9_DOM) == "SKK")
						IncProc()
						DbSkip()
						Loop
					Endif        
			Endcase
			
			Aadd(aSX9,{	X9_DOM		,;
						X9_LIGDOM	,;
						X9_EXPDOM	,;
						X9_IDENT	,;
						X9_LIGCDOM	,;
						X9_CDOM		,;
						X9_EXPCDOM })
			DbSkip()
		End
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGera arquivos textos caso existam registros nos arrays de selecao.                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lSIX
		If Len(aSIX) > 0
			Processa({|lEnd|TkGerTxt(	NIL		,NIL		,NIL		,NIL,;
										@lRet	,lSIX		,.F.		,.F.,;
										aSIX	,NIL		,@nHandle	,@nHndUsa,;
										aTitSix	,aTitSX2	,aTitSX6	,aTitulo,;
										aSX6	,aTitSx9	,.F. 		,aSX9)},"Gerando arquivo Texto SINDEX...")
		Endif
	Endif
	
	If lSX2
		If Len(aSX2) > 0
			Processa({|lEnd|TkGerTxt(	NIL		,NIL		,NIL		,NIL,;
										@lRet	,.F.		,lSX2		,.F.,;
										NIL		,aSX2		,@nHandle	,@nHndUsa,;
										aTitSix	,aTitSX2	,aTitSX6	,aTitulo,;
										aSX6	,aTitSx9	,.F. 		,aSX9)},"Gerando arquivo Texto SX2...")
		Endif
	Endif

	
	If lSX6
		Processa({|lEnd|TkGerTxt(	NIL		,NIL		,NIL		,NIL,;
									@lRet	,.F.		,.F.		,lSX6,;
									NIL		,NIL		,@nHandle	,@nHndUsa,;
									aTitSix	,aTitSX2	,aTitSX6	,aTitulo,;
									aSX6	,aTitSx9	,.F. 		,aSX9)},"Gerando arquivo Texto SX6...")
	Endif
	
	If lSX9
		If Len(aSX9) > 0
			Processa({|lEnd|TkGerTxt(	NIL		,NIL		,NIL		,NIL,;
										@lRet	,.F.		,.F. 		,.F.,;
										NIL		,NIL 		,@nHandle	,@nHndUsa,;
										NIL    	,NIL    	,NIL    	,aTitulo,;
										aSX6	,aTitSx9	,lSX9		,aSX9)},"Gerando arquivo Texto SX2...")
		Endif
	Endif

	If Len(aRegFil) > 0
		Processa({|lEnd|TkGerTxt(	cFiltro		,aRegFil	,NIL		,NIL,;
									@lRet		,.F.		,.F.		,.F.,;
									NIL			,NIL		,@nHandle	,@nHndUsa,;
									aTitSix		,aTitSX2	,aTitSX6	,aTitulo,;
									aSX6		,aTitSx9	,.F. 		,aSX9)},"Gerando arquivo Texto SX3...")
	Endif


	If Len(aRegNUsa) > 0
		FCLOSE(nHandle) // Fecha arquivo do sx3
		Processa({|lEnd|TkGerTxt(	cFiltro		,NIL		,lnUsa		,aRegnUsa,;
									@lRet		,.F.		,.F.		,.F.,;
									NIL			,NIL		,@nHandle	,@nHndUsa,;
									aTitSix		,aTitSX2	,aTitSX6	,aTitulo,;
									aSX6		,aTitSx9	,.F. 		,aSX9)},"Gerando arquivo Texto NAO USADOS...")
	Endif

Else

	If lSIX
		If TmkOk("Nao foi definido nenhum tipo de sele็ใo. Deseja emitir somente o Sindex?")
			If Len(aSIX) > 0
				Processa({|lEnd|TkGerTxt(	NIL			,NIL		,NIL		,NIL,;
											@lRet		,lSIX		,.F.		,.F.,;
											aSIX		,NIL		,@nHandle	,@nHndUsa,;
											aTitSix		,aTitSX2	,aTitSX6	,aTitulo,;
											aSX6		,aTitSx9	,.F. 		,aSX9)},"Gerando arquivo Texto SINDEX...")
			Endif
			lRet := .T.
		Endif
	Endif
	
	If lSX2
		If TmkOk("Nao foi definido nenhum tipo de sele็ใo. Deseja emitir somente o SX2?")
			If Len(aSX2) > 0
				Processa({|lEnd|TkGerTxt(	NIL		,NIL		,NIL		,NIL,;
											@lRet	,.F.		,lSX2		,.F.,;
											NIL		,aSX2		,@nHandle	,@nHndUsa,;
											aTitSix	,aTitSX2	,aTitSX6	,aTitulo,;
											aSX6	,aTitSx9	,.F. 		,aSX9)},"Gerando arquivo Texto SX2...")
			Endif
			lRet := .T.
		Endif
	Endif
	
	If lSX6
		If TmkOk("Nao foi definido nenhum tipo de sele็ใo. Deseja emitir somente o SX6?")
			Processa({|lEnd|TkGerTxt(	NIL		,NIL		,NIL		,NIL,;
										@lRet	,.F.		,.F.		,lSX6,;
										NIL		,NIL		,@nHandle	,@nHndUsa,;
										aTitSix	,aTitSX2	,aTitSX6	,aTitulo,;
										aSX6	,aTitSx9	,.F. 		,aSX9)},"Gerando arquivo Texto SX6...")
			lRet := .T.
		Endif
	Endif                                       
	
	If lSX9
		If TmkOk("Nao foi definido nenhum tipo de sele็ใo. Deseja emitir somente o SX9?")
			Processa({|lEnd|TkGerTxt(	NIL		,NIL		,NIL		,NIL,;
										@lRet	,.F.		,.F.		,lSX6,;
										NIL		,NIL		,@nHandle	,@nHndUsa,;
										aTitSix	,aTitSX2	,aTitSX6	,aTitulo,;
										aSX6	,aTitSx9	,lSX9		,aSX9)},"Gerando arquivo Texto SX9...")
			lRet := .T.
		Endif
	Endif                                       
	
	If !lRet
		MsgStop("A selecao do filtro esta vazia. Por favor Insira sua selecao para que o programa seja executado.")
	Endif
Endif

FCLOSE(nHandle)

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณTKGerTxt  บAutor  ณRafael Quadrotti    บ Data ณ  06/10/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera arquivos textos de acordo com os arrays de selecao.   บฑฑ
ฑฑบ          ณSERAO GERADOS DOIS ARQUIVOS TEXTOS NO DIRET๓RIO JUNTO AOS   บฑฑ
ฑฑบ          ณARQUIVOS SX.												  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function TkGerTxt(	cFiltro		,aRegFil	,lnUsa		,aRegNUSA,;
							lConfirma	,lSIX		,lSX2		,lSX6,;
							aSIX		,aSX2		,nHandle	,nHndUsa,;
							aTitSix		,aTitSX2	,aTitSX6	,aTitulo,;
							aSX6		,aTitSX9	,lSX9		,aSX9)
							
Local nRegs   	:= 0 // Contadores
Local nregs2  	:= 0 // Contadores
Local nRegTIT 	:= 0 // Contator do titulo
Local lRet  	:= .F.
Local cPula		:= ""
					
If lnUsa == Nil
	
	Do Case
		Case lSIX
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, "Emissใo  dos INDICES do sistema." + CRLF)
			FWRITE(nHandle, CRLF)
			
			For nRegs := 1 To len(aTitSIX)
				FWRITE(nHandle, aTitSIX[nRegs][1] + "|")
			Next nRegs
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, Replicate("-",226)+CRLF)
	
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
			
			lRet := .T.
			
		Case lSX2
			
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, "Emissใo dos ARQUIVOS do sistema." + CRLF)
			FWRITE(nHandle, CRLF)
			
			For nRegs := 1 To len(aTitSX2)
				FWRITE(nHandle, aTitSX2[nRegs][1] + "|")
			Next nRegs
			
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, Replicate("-",226)+CRLF)
			
			For nRegs := 1 TO Len(aSX2)
				For nRegs2 := 1 To Len(aSX2[nRegs])
					
					If (Len(aSX2[nRegs][nRegs2]) > aTitSX2[nRegs2][2])//Tamanho do dado maior que tamanho definido para o campo
						aSX2[nRegs][nRegs2] := SubStr(aSX2[nRegs][nRegs2],1,aTitSX2[nRegs2][2]) //trunca
					Endif
					FWRITE(nHandle, Transform(aSX2[nRegs][nRegs2],"@!")+ "|")
					
				Next nRegs2
				
				FWRITE(nHandle, CRLF)  // Pula linha
			Next nRegs 
			
			lRet := .T.

		Case lSX6
			
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, "EMISSAO DO SX6."+ CRLF)
			FWRITE(nHandle, CRLF)
			
			For nRegs := 1 To len(aTitSX6)
				FWRITE(nHandle, aTitSX6[nRegs][1] + "|")
			Next nRegs
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, Replicate("-",226)+CRLF)

			For nRegs := 1 TO Len(aSX6)
				For nRegs2 := 1 To Len(aSX6[nRegs])
					
					If (Len(aSX6[nRegs][nRegs2]) > aTitSX6[nRegs2][2])//Tamanho do dado maior que tamanho definido para o campo
						aSX6[nRegs][nRegs2] := SubStr(aSX6[nRegs][nRegs2],1,aTitSX6[nRegs2][2]) //trunca
					Endif
					FWRITE(nHandle, Transform(aSX6[nRegs][nRegs2],"@!")+ "|")
					
				Next nRegs2
				
				FWRITE(nHandle, CRLF)  // Pula linha
			Next nRegs 
			
			lRet := .T.			
			
		Case lSX9
			
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, "Emissใo dos RELACIONAMENTOS do sistema." + CRLF)
			FWRITE(nHandle, CRLF)
			
			For nRegs := 1 To len(aTitSX9)
				FWRITE(nHandle, aTitSX9[nRegs][1] + "|")
			Next nRegs
			
			FWRITE(nHandle, CRLF)
			FWRITE(nHandle, Replicate("-",226)+CRLF)
			
			For nRegs := 1 TO Len(aSX9)
				For nRegs2 := 1 To Len(aSX9[nRegs])
					
					If (Len(aSX9[nRegs][nRegs2]) > aTitSX9[nRegs2][2])//Tamanho do dado maior que tamanho definido para o campo
						aSX9[nRegs][nRegs2] := SubStr(aSX9[nRegs][nRegs2],1,aTitSX9[nRegs2][2]) //trunca
					Endif
					FWRITE(nHandle, Transform(aSX9[nRegs][nRegs2],"@!")+ "|")
					
				Next nRegs2
				
				FWRITE(nHandle, CRLF)  // Pula linha
			Next nRegs
			
			lRet := .T.
			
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
					FWRITE(nHandle, Replicate("-",226)+ CRLF )
				Endif	

				For nRegs2 := 1 To Len(aRegFil[nRegs])
					
					// trunca de acordo com o tamanho definido por campo .
					If ValType(aRegFil[nRegs][nRegs2]) <> "N" // diferente de numerico
						If (Len(aRegFil[nRegs][nRegs2]) > aTitulo[nRegs2][2])//Tamanho do dado maior que tamanho definido para o campo
							aRegFil[nRegs][nRegs2] := SubStr(aRegFil[nRegs][nRegs2],1,aTitulo[nRegs2][2]) //trunca
						Endif
					Endif
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณImprime os dados.ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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
	
ElseIf lnUsa

	FCLOSE(nHandle) // Fecha arquivo do sx3

	ProcRegua(Len(aRegNusa))
	
	IF (nHndUsa := FCREATE("SX3_Usados.txt", 0)) == -1
		If FERASE("SX3_Usados.txt", 0) == -1
			MsgStop ("O Arquivo nใo pode ser apagado")
		Else
			If FCREATE("SX3_Usados.txt", 0) == -1
				MsgStop ("O Arquivo nใo pode ser criado:" )
			Endif	
		Endif
	Else
		FWRITE(nHndUsa, "CAMPOS NรO USADOS "+  CRLF)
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
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณImprime os dados.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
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

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณTKTxtPar  บAutor  ณRafael M. Quadrotti บ Data ณ  12/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Configuracao das colunas de impressao dos arquivos.        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP8                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

Static Function TKTxtPar(aTitSix,aTitSX2,aTitSX6,aTitulo)
Local oPar 		// Diaog para cfg dos parametros.                  
Local lOk:= .F.	// Controle do botใo 
Local oScroll
Local cINDICESIX := SPACE(3)
Local oINDICESIX

estou fazendo a telinha de parametros.
/*
Local aTitSix := {	{"INDICE",3},{"ORDEM",1},{"CHAVE",100}} //chave 160

Local aTitSX2 := {	{"X2_CHAVE",3},{"X2_PATH                            ",40},{"X2_ARQUIVO",8},{"X2_NOME                    ",30},{"X2_MODO",1} }

Local aTitSX6 := {	{"X6_VAR    ",10},{"X6_TIPO",1},{"X6_CONTEUD",50},{"X6_DESCRIC",50},{"X6_DESC1",50},{"X6_DESC2",50}}

Local aTitulo := {	{"ARQ",3} ,{"CAMPO     ",10} 	,{"TIP",3} 			,{"TAM",3} ,;
					{"DEC",3} ,{"TITULO    ",12} 		,{"PICTURE   ",10} 	,;
					{"VALID                                                                                                                           ",128} ,;
					{"F3 ",3} ,{"NIV",3}  ,{"BROW",3} }

  */
/*

DEFINE MSDIALOG oPar TITLE OemToAnsi("Configura็ใo das colunas de Impressใo") From 200,01 to 450,380 PIXEL
	@ 05,02 TO 90,153 LABEL OF oPar  PIXEL

    // Scroll
   	@ 06,05 SCROLLBOX oScroll SIZE 100,145 OF oPar PIXEL


    // Sindex
    @ 00,00 SAY "Colunas Sindex" OF oSCroll PIXEL

    @ 05,00 SAY "Indice:" OF oScroll SIZE 8,50 PIXEL
	@ 05,45 MSGET oINDICESIX VAR cINDICESIX PICTURE "999" SIZE 20,9 OF oScroll PIXEL WHEN .T.

    @ 10,00 SAY "Ordem:" OF oScroll SIZE 8,50 PIXEL
	@ 10,45 MSGET oORDEM VAR cORDEMSIX PICTURE "999" SIZE 20,9 OF oScroll PIXEL WHEN .T.

    @ 15,00 SAY "Chave:" OF oScroll SIZE 8,50 PIXEL
	@ 15,45 MSGET oCHAVESIX VAR cCHAVESIX PICTURE "999" SIZE 20,9 OF oScroll PIXEL WHEN .T.

    
	// SX2


/*	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณArray com as colunas do SX2.   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    aTitSX2[1,2]:= Val(cCHAVESX2)
    aTitSX2[2,2]:= Val(cPathSX2)
    aTitSX2[3,2]:= Val (cArqSX2)        
	aTitSX2[4,2]:= Val (cNomeSX2)        
	aTitSX2[5,2]:= Val (cModoSX2)        

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณArray com as colunas do SX6.   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    aTitSX6[1,2]:= Val(cVARSX6)
    aTitSX6[2,2]:= Val(cTIPOSX6)
    aTitSX6[3,2]:= Val(cCONTSX6)
    aTitSX6[4,2]:= Val(cDESCSX6)
    aTitSX6[5,2]:= Val(cDESC1SX6)
	aTitSX6[5,2]:= Val(cDESC2SX6)    

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณArray com as colunas do SX3.   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aTitulo[01,2]:= Val(cArqSx3)
	aTitulo[02,2]:= Val(cCPOSx3)	
	aTitulo[03,2]:= Val(cTIPSx3)	
	aTitulo[04,2]:= Val(cTAMSx3)		
	aTitulo[05,2]:= Val(cDECSx3)		
	aTitulo[06,2]:= Val(cTITSx3)		
	aTitulo[07,2]:= Val(cPICSx3)		
	aTitulo[08,2]:= Val(cVALSx3)		
	aTitulo[09,2]:= Val(cF3Sx3)		
	aTitulo[10,2]:= Val(cNIVSx3)	
	aTitulo[11,2]:= Val(cBROSx3)	

	*/
	
	/*
	
	DEFINE SBUTTON FROM 095,160 TYPE 1 ENABLE OF oPar ACTION (lOk := .T.,oPar:End())
	DEFINE SBUTTON FROM 108,160 TYPE 2 ENABLE OF oPar ACTION (lOk := .F. ,oPar:End())


ACTIVATE MSDIALOG oPar CENTERED  

If lOk 
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณArray com as colunas do sindex.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aTitSix[1,2] := Val(cINDICESIX)
	aTitSix[2,2] := Val(cORDEMSIX)
	aTitSix[3,2] := Val(cCHAVESIX)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณArray com as colunas do SX2.   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    aTitSX2[1,2]:= Val(cCHAVESX2)
    aTitSX2[2,2]:= Val(cPathSX2)
    aTitSX2[3,2]:= Val (cArqSX2)        
	aTitSX2[4,2]:= Val (cNomeSX2)        
	aTitSX2[5,2]:= Val (cModoSX2)        

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณArray com as colunas do SX6.   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    aTitSX6[1,2]:= Val(cVARSX6)
    aTitSX6[2,2]:= Val(cTIPOSX6)
    aTitSX6[3,2]:= Val(cCONTSX6)
    aTitSX6[4,2]:= Val(cDESCSX6)
    aTitSX6[5,2]:= Val(cDESC1SX6)
	aTitSX6[5,2]:= Val(cDESC2SX6)    

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณArray com as colunas do SX3.   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aTitulo[01,2]:= Val(cArqSx3)
	aTitulo[02,2]:= Val(cCPOSx3)	
	aTitulo[03,2]:= Val(cTIPSx3)	
	aTitulo[04,2]:= Val(cTAMSx3)		
	aTitulo[05,2]:= Val(cDECSx3)		
	aTitulo[06,2]:= Val(cTITSx3)		
	aTitulo[07,2]:= Val(cPICSx3)		
	aTitulo[08,2]:= Val(cVALSx3)		
	aTitulo[09,2]:= Val(cF3Sx3)		
	aTitulo[10,2]:= Val(cNIVSx3)	
	aTitulo[11,2]:= Val(cBROSx3)	

Endif

Return Nil */
 

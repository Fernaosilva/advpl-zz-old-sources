#INCLUDE "PROTHEUS.CH"
#INCLUDE 'DBTREE.CH'
#INCLUDE 'UPDGCT.CH'    
#DEFINE _CRLF CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³UPDGCT   ³Autor ³TOTVS S.A.             ³Data ³ 11/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Compatibilizador de dicionarios do modulo SIGAGCT       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Versao    ³ P10                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATERIAIS                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Main Function UPDGCT()
Local oOk        	:= LoadBitmap( GetResources(), "LBOK" )
Local oNOk       	:= LoadBitmap( GetResources(), "LBNO" )
Local aTitulos      := {' ', 'Id', 'Update', 'Status'}
Local i             := 0
Local j             := 0

Private __cInterNet	:= Nil
Private aArqUpd    	:= {}
Private aEmpresas 	:= {}
Private oDlgUpd

Private cTitulo    	:= STR0001
Private cAcao      	:= '' //STR0002+ STR0003
Private cItemAju   	:= STR0004
Private cEscEmp    	:= STR0005
Private cArqEmp    	:= STR0006
Private cApresenta 	:= ''
Private cTerAceite 	:= ''
Private cLogUpdate 	:= 'Para verificar as atualizações realizadas, clicar no botão HISTÓRICO'
Private cEmpAtu    	:= ''
Private cModulo    := 'GCT'

Private lConcordo  	:= .F.
Private lOpen       := .F.

Private nTela      	:= 1
Private nAtuTotal  	:= 0
Private nAtuParci  	:= 0
Private aResumo     := {}

Private oTitulo
Private oAcao

Private oEmpAtu
Private oSelEmp

Private oMemo1
Private oMemo2
Private oMemo3
Private oMemo4
Private oMemo5

Private oPanel1
Private oPanel2
Private oPanel3
Private oPanel4
Private oPanel5
Private oPanel6

Private oMtTotal
Private oMtParci
Private oItemAju

Private oAtuTotal

Private oAtuParc1
Private oAtuParc2
Private oAtuParc3

Private oApresenta

Private oTerAceite
Private oChkAceite

Private oBtnAvanca                                   
Private oBtnCancelar
Private oBtnExecutar         
                                             
cApresenta := OemToAnsi(STR0007) +_CRLF
cApresenta += _CRLF
cApresenta += OemToAnsi(STR0008) +_CRLF
//cApresenta += _CRLF
//cApresenta += OemToAnsi(STR0009) +_CRLF

cTerAceite := OemToAnsi(STR0010) +_CRLF
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0011) +_CRLF
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0012) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0013) +_CRLF
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0014) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0015) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0016) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0017)
cTerAceite += OemToAnsi(STR0018) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0019) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0020) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0021)		
cTerAceite += OemToAnsi(STR0022) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0023)
cTerAceite += OemToAnsi(STR0024) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0025) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0026) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0027) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0028) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0029) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0030) +_CRLF	
cTerAceite += _CRLF
cTerAceite += OemToAnsi(STR0031) +_CRLF

SET DELETED ON

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de Empresas de forma exclusiva     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lOpen := OpenSM0(.T.) )

	SM0->(DbGotop())

	//-- Nao consome licensas
	RpcSetType(3) 
	//-- Inicializa as variaveis genericas e abre a empresa/filial
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,"GCT")   
	
	Do While !SM0->(Eof())
		If !Empty(SM0->M0_CODIGO) .And. aScan(aEmpresas, {|x| x[2] == SM0->M0_CODIGO}) == 0
			aAdd(aEmpresas, {.F.,SM0->M0_CODIGO,SM0->M0_NOME,SM0->M0_CODFIL,SM0->M0_FILIAL})
		EndIf
		
		SM0->(DbSkip())
	EndDo     
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ DIALOG PRINCIPAL                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE DIALOG oDlgUpd TITLE OemToAnsi(STR0032) FROM 0, 0 TO 22, 75 SIZE 620, 350 PIXEL
	@ 000,000 BITMAP oBmp RESNAME OemToAnsi(STR0033) OF oDlgUpd SIZE 120, oDlgUpd:nBottom NOBORDER WHEN .F. PIXEL
	@ 005,000 SAY oTitulo     VAR cTitulo OF oDlgUpd PIXEL FONT (TFont():New('Arial',0,-13,.T.,.T.))
	@ 015,000 SAY oAcao       VAR cAcao   OF oDlgUpd PIXEL
	@ 155,160 BUTTON oBtnCancelar PROMPT OemToAnsi(STR0034) SIZE 60, 14 ACTION If(oBtnCancelar:cCaption=="&Cancelar", oDlgUpd:End(), 	ViewLog(aResumo)) OF oDlgUpd PIXEL
	@ 155,230 BUTTON oBtnAvanca   PROMPT OemToAnsi(STR0035) SIZE 60, 14 ACTION If(oBtnAvanca:cCaption=='&Finalizar' , (GravaLog( aResumo ), oDlgUpd:End()), IIf(oBtnAvanca:cCaption=='&Executar',(ProcUpdate(aListUpd, aEmpresas), SelePanel(@nTela)),SelePanel(@nTela))) OF oDlgUpd PIXEL

	oDlgUpd:nStyle := nOR( DS_MODALFRAME, WS_POPUP, WS_CAPTION, WS_VISIBLE )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PAINEL 1                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel1 := TPanel():New( 025, 060, ,oDlgUpd, , , , , , 250, 125, .F.,.T. )

	@ 002,005 SAY oApresenta VAR OemToAnsi(STR0036) 	OF oPanel1  	              	FONT (TFont():New('Arial',0,-13,.T.,.T.))	PIXEL	//"Bem-Vindo!"
	@ 015,005 GET oMemo1     VAR cApresenta OF oPanel1 MEMO PIXEL SIZE 230,100	FONT (TFont():New('Verdana',,-12,.T.)) NO	BORDER
	oMemo1:lReadOnly := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PAINEL 2                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel2 := TPanel():New( 025, 060, ,oDlgUpd, , , , , , 250, 125, .F.,.T. )
	@ 002,005 SAY oTerAceite 		VAR OemToAnsi(STR0037) 	OF oPanel2                         	FONT (TFont():New('Arial',0,-13,.T.,.T.))	PIXEL
	@ 015,005 GET oMemo2     		VAR cTerAceite  OF oPanel2 MEMO PIXEL 	SIZE 230,100 FONT (TFont():New('Verdana',,-12,.T.)) NO	BORDER
	@ 115,145 CheckBox oChkAceite 	VAR lConcordo PROMPT OemToAnsi(STR0038)	SIZE 80,10 Of oPanel2 									PIXEL
	oMemo2:lReadOnly   := .T.
	oChkAceite:bChange := {|| Concordo(lConcordo)}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PAINEL 3                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel3 := TPanel():New( 025, 060, ,oDlgUpd, , , , , , 250, 125, .F.,.T. )
	oList := TWBrowse():New( 000, 000, 240, 100,,{ "", OemToAnsi(STR0039), OemToAnsi(STR0040) },,oPanel3,,,,,,,,,,,,.F.,,.T.,,.F.,,,)//"Código"##"Empresa"
	oList:SetArray(aEmpresas)
	oList:bLine      := { || { If( aEmpresas[oList:nAT,1], oOk, oNOK ), aEmpresas[oList:nAt,2], aEmpresas[oList:nAT,3] } }
	oList:bLDblClick := { || aEmpresas[oList:nAt,1] := !aEmpresas[oList:nAt,1] } 
	
	@ 105,005 GET oMemo3 VAR cEscEmp OF oPanel3 MEMO PIXEL SIZE 233,18 FONT (TFont():New('Verdana',,-10,.T.)) NO BORDER
	oMemo3:lReadOnly := .T.
	                              
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PAINEL 4                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel4 := TPanel():New( 025, 060, ,oDlgUpd, , , , , , 255, 125, .F.,.T. )

	//-- Obtem a lista de Updates disponiveis para execucao:
	aListUpd := GetListUpd()

	If Len(aListUpd) > 0 

		oListUpd := TWBrowse():New(	05,15,245,118,,aTitulos,,oPanel4,,,,,,,,,,,,,"ARRAY",.T.)
		oListUpd:bLDblClick := {|| aListUpd[oListUpd:nAt,1] := !aListUpd[oListUpd:nAt,1], oListUpd:Refresh()}
		oListUpd:SetArray( aListUpd )
		oListUpd:bLine      := {|| {	If(aListUpd[oListUpd:nAt,1], oOk, oNok),; 	//Marca
										   aListUpd[oListUpd:nAT,2],; 				//Update
										   aListUpd[oListUpd:nAT,3],;				//Status
										   aListUpd[oListUpd:nAT,4] } }				//Descricao
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PAINEL 5                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel5 := TPanel():New( 028, 060, ,oDlgUpd, , , , , , 200, 120, .F.,.T. )
	@ 010,000 SAY oSay       VAR OemToAnsi(STR0041)  OF oPanel5        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))
	@ 050,000 SAY oItemAju   VAR cItemAju   	      OF oPanel5        PIXEL FONT (TFont():New('Arial',0,-11,.T.,.T.))
	@ 037,000 SAY oAtuTotal  VAR Space(40)      	  OF oPanel5        PIXEL
	@ 077,000 SAY oAtuParc1  VAR Space(40)            OF oPanel5        PIXEL
	@ 087,000 SAY oAtuParc2  VAR Space(40)            OF oPanel5        PIXEL
	@ 097,000 SAY oAtuParc3  VAR Space(40)            OF oPanel5        PIXEL
	@ 020,000 METER oMtTotal VAR nAtuTotal TOTAL 1000  SIZE 190, 15	OF oPanel5 UPDATE PIXEL
	@ 060,000 METER oMtParci VAR nAtuParci TOTAL 1000  SIZE 190, 15	OF oPanel5 UPDATE PIXEL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PAINEL 6                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ              
	oPanel6 := TPanel():New( 025, 060, ,oDlgUpd, , , , , , 250, 125, .F.,.T. )

	@ 002,005 SAY oLogUpdate VAR OemToAnsi(STR0042)	OF oPanel6 FONT (TFont():New('Arial',0,-13,.T.,.T.))PIXEL
	@ 015,005 GET oMemo5     VAR cLogUpdate	OF oPanel6 MEMO PIXEL SIZE 180,90 FONT (TFont():New('Verdana',,-12,.T.)) NO BORDER
	oMemo5:lReadOnly   := .T.
	
	ACTIVATE DIALOG oDlgUpd CENTER ON INIT SelePanel(@nTela)

EndIf
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SelePanel ³ Autor ³Microsiga S/A          ³ Data ³ 03/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao utilizada para selecao atraves de painel            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Versao    ³ P10                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATERIAIS                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SelePanel(nTela)
Local lRet := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza variaveis da janela principal ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTitulo:nLeft           := 120; oTitulo:Refresh()
oAcao:nLeft             := 120; oAcao:Refresh()
oBmp:lVisibleControl    := .T.
oPanel1:lVisibleControl := .F.
oPanel2:lVisibleControl := .F.
oPanel3:lVisibleControl := .F.
oPanel4:lVisibleControl := .F.
oPanel5:lVisibleControl := .F.
oPanel6:lVisibleControl := .F.

Do Case
	Case nTela == 1 //-- Apresentacao
		oPanel1:lVisibleControl := .T.
	Case nTela == 2 //-- Termo de aceite
		cAcao := OemToAnsi(STR0043)
		oPanel2:lVisibleControl := .T.
		oBtnAvanca:lActive      := .F.
	Case nTela == 3 //-- Selecao da empresa
		cAcao := OemToAnsi(STR0044)
		oPanel3:lVisibleControl := .T.
	Case nTela == 4 //-- Execucao do ajuste
	   If (aScan(aEmpresas,{|x| x[1]}) > 0)
			// Caso nao tenha atualizacoes nao processar.
			If Len(aListUpd) == 0 
				Alert(OemToAnsi(STR0045))
				Final(OemToAnsi(STR0046))
			EndIf
			cAcao := OemToAnsi(STR0047)
			oPanel4:lVisibleControl := .T.
			oBtnAvanca:lActive      := .T.
		Else
			lRet := .F.
			cAcao := OemToAnsi(STR0048)
			oPanel3:lVisibleControl := .T.
			Alert(STR0048)
		EndIf
	Case nTela == 5 //-- Selecao de Update para Atualizacao
		cAcao := OemToAnsi(STR0049);oAcao:Refresh()
		oPanel5:lVisibleControl := .T.

		oBtnAvanca:lActive      := .T.
		oBtnCancelar:lActive    := .F. //-- A partir deste ponto nao pode mais ser cancelado
		oBtnAvanca:lActive      := .F.
		oBtnAvanca:cCaption     := OemToAnsi(STR0050)
		cItemAju                := OemToAnsi(STR0051) ;	oItemAju:Refresh()
		oAtuTotal:cCaption      := '' /*OemToAnsi(STR0052)*/ ;	oAtuTotal:Refresh()
		oAtuParc1:cCaption      := '' /*OemToAnsi(STR0053)*/ ;	oAtuParc1:Refresh()
		oAtuParc2:cCaption      := ''; 		oAtuParc2:Refresh()
		oAtuParc3:cCaption      := ''; 		oAtuParc3:Refresh()
		oBtnAvanca:lActive      := .T.

	Case nTela == 6 //-- Finalizacao
		cAcao := OemToAnsi(STR0054)
		cAcao                   := OemToAnsi(STR0052) ; oAcao:Refresh()
		oPanel6:lVisibleControl := .T.
		oBtnCancelar:cCaption   := OemToAnsi(STR0055)
		oBtnCancelar:lActive    := .T.
		oBtnAvanca:cCaption     := OemToAnsi(STR0056)
EndCase

If lRet
	nTela ++
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ProcUpdate³ Autor ³TOTVS S.A.             ³ Data ³ 11/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Processa a atualizacao do dicionario de dados              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Versao    ³ P10                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATERIAIS                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcUpdate( aListUpd, aEmpresas )
Local nAux       := 0
Local nEmpresa   := 0
Local nTamFil	:= 0

Local aEstrutSIX := {}
Local aEstrutSX2 := {}
Local aEstrutSX3 := {}
Local aEstrutSX5 := {}
Local aEstrutSX6 := {}
Local aEstrutSX7 := {}
Local aEstrutSXA := {}
Local aEstrutSXB := {}

Local aSX2       := {}
Local aSX3       := {}
Local aSX5       := {}
Local aSX6       := {}
Local aSX7       := {}
Local aSIX       := {}
Local aSXA       := {}
Local aSXB       := {}
Local aSX9       := {}
Local aExcFun    := {}
Local aExcHlpFun := {}
Local aAtualiza  := {{},{},{},{},{},{},{},{},{},{}}

Local aArqUpd    := {}
Local lDelInd    := .F.

Local i          := 0
Local j          := 0    

Local cPath 	:= ''
Local cNome 	:= ''
Local cModo		:= ''

Private aTarefas := {}

aEstrutSX2 := {"X2_CHAVE"   ,"X2_PATH"     ,"X2_ARQUIVO"    ,"X2_NOME"    ,"X2_NOMESPA"    ,"X2_NOMEENG"   ,"X2_ROTINA"    ,"X2_MODO"     ,;
               "X2_DELET"   ,"X2_TTS"       ,"X2_UNICO"     ,"X2_PYME" }

aEstrutSIX := {	"INDICE"	, "ORDEM"		, "CHAVE"		, "DESCRICAO"	, "DESCSPA"		, "DESCENG"		, "PROPRI"		, "F3"			,;
				"NICKNAME", "SHOWPESQ"}

aEstrutSX3 := {	"X3_ARQUIVO", "X3_ORDEM"	, "X3_CAMPO"	, "X3_TIPO"		, "X3_TAMANHO"	, "X3_DECIMAL"	, "X3_TITULO"	, "X3_TITSPA"	,;
				"X3_TITENG" , "X3_DESCRIC"	, "X3_DESCSPA"	, "X3_DESCENG"	, "X3_PICTURE"	, "X3_VALID"	, "X3_USADO"	, "X3_RELACAO"	,;
				"X3_F3"		, "X3_NIVEL"	, "X3_RESERV"	, "X3_CHECK"	, "X3_TRIGGER"	, "X3_PROPRI"	, "X3_BROWSE"	, "X3_VISUAL"	,;
				"X3_CONTEXT", "X3_OBRIGAT"	, "X3_VLDUSER"	, "X3_CBOX"		, "X3_CBOXSPA"	, "X3_CBOXENG"	, "X3_PICTVAR"	, "X3_WHEN"		,;
				"X3_INIBRW"	, "X3_GRPSXG"	, "X3_FOLDER"	, "X3_PYME"		, "X3_ORTOGRA"	, "X3_IDXFLD"}

aEstrutSX5 := {	"X5_TABELA"	, "X5_CHAVE"	, "X5_DESCRI"	, "X5_DESCSPA"	, "X5_DESCENG"}

aEstrutSX7 := {	"X7_CAMPO"	, "X7_SEQUENC"	, "X7_REGRA"	, "X7_CDOMIN"	, "X7_TIPO"		, "X7_SEEK"		, "X7_ALIAS"	, "X7_ORDEM"	,;
				"X7_CHAVE"	, "X7_CONDIC" 	, "X7_PROPRI"}

aEstrutSXA := { "XA_ALIAS"	, "XA_ORDEM"	, "XA_DESCRIC"	, "XA_DESCSPA"	, "XA_DESCENG"	, "XA_PROPRI"	}

aEstrutSXB := { "XB_ALIAS"	, "XB_TIPO"		, "XB_SEQ"		, "XB_COLUNA"	, "XB_DESCRI"	, "XB_DESCSPA"	, "XB_DESCENG"	, "XB_CONTEM"	,;
				"XB_WCONTEM" }

aEstrutSX6 := {	"X6_FIL"	, "X6_VAR"		, "X6_TIPO"		, "X6_DESCRIC"	, "X6_DSCSPA"	, "X6_DSCENG"	, "X6_DESC1"	, "X6_DSCSPA1"	,;
				"X6_DSCENG1", "X6_DESC2"	, "X6_DSCSPA2"	, "X6_DSCENG2"	, "X6_CONTEUD"	, "X6_CONTSPA"	, "X6_CONTENG"	, "X6_PROPRI"	,;
				"X6_PYME"	, "X6_VALID"	, "X6_INIT"		, "X6_DEFPOR"	, "X6_DEFSPA"	, "X6_DEFENG" 	}

aEstrutSX9 := {"X9_DOM"		,"X9_IDENT"		,"X9_CDOM"		,"X9_EXPDOM"	,"X9_EXPCDOM"	,"X9_PROPRI"	,"X9_LIGDOM"	,"X9_LIGCDOM"	,;
				"X9_CONDSQL","X9_USEFIL"	,"X9_ENABLE"	}

For nEmpresa := 1 To Len(aEmpresas)
	If aEmpresas[nEmpresa,1]

		cEmpAtu := aEmpresas[nEmpresa,2]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre o arquivo de Empresas de forma exclusiva e alimenta |
		//| array com todas as Filiais que terao o ajuste processado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !OpenSM0(.F.)
			Final(OemToAnsi(STR0057))
		EndIf

		SM0->(dbGotop())
		Do While !SM0->(Eof())
			If SM0->M0_CODIGO == SubStr(cEmpAtu,1,2)
				RpcSetType(3) //-- Nao consome licensas
				RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,"GCT")
				lMsFinalAuto := .F.
				Exit
			EndIf
			SM0->(dbSkip())
		EndDo
		
		If !Empty(SM0->M0_CODIGO)   
		
	 		MsgRun(OemToAnsi(STR0058)+AllTrim(SM0->M0_CODIGO+' - '+SM0->M0_NOME)+'...',OemToAnsi(STR0059),{|| CursorWait(), AbreEmpre(SM0->M0_CODIGO, SM0->M0_CODFIL, "69") ,CursorArrow()})

			aTarefas   := {}
			aSX2       := {}
			aSX3       := {}
			aSX5       := {}
			aSX6       := {}
			aSX7       := {}
			aSIX       := {}
			aSXA       := {}
			aSXB       := {}
			aSX9       := {}
			aAtualiza  := {{},{},{},{},{},{},{},{},{},{}}
			nTamFil 	:= FWSizeFilial()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³INICIO DAS ATUALIZACOES³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nAux := 1 To Len(aListUpd)
				If aListUpd[nAux,1]

					//-- Obtem a lista de tarefas conforme updates selecionados na lista
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ ESTRUTURA DO ARRAY aRET:                                             ³
					//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
					//³ aRet[01] - Array com os dados SX2                                    ³
					//³ aRet[02] - Array com os dados SX3                                    ³
					//³ aRet[03] - Array com os dados SX5                                    ³
					//³ aRet[04] - Array com os dados SX6                                    ³
					//³ aRet[05] - Array com os dados SX7                                    ³
					//³ aRet[06] - Array com os dados SIX                                    ³
					//³ aRet[07] - Array com os dados SXA                                    ³
					//³ aRet[08] - Array com os dados SXB                                    ³
					//³ aRet[09] - Array com os dados SX9 (Integridade Referencial)          ³
					//³ aRet[10] - Array com o nome da funcao de ajuste de Help e Pergunta   ³
					//³ aRet[11] - Array com o nome da funcao de Carga de Dados              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
															
					aTarefas := &( aListUpd[nAux,2] + '()' )

					For i := 1 To Len(aTarefas[1]) //-- SX2
						AAdd( aSX2, aTarefas[1,i] )
					Next

					For i := 1 To Len(aTarefas[2]) //-- SX3
						If "FILIAL" $ aTarefas[2][i][3]
							aTarefas[2][i][5] := nTamFil
						EndIf
						AAdd( aSX3, aTarefas[2,i] )
					Next

					For i := 1 To Len(aTarefas[3]) //-- SX5
						AAdd( aSX5, aTarefas[3,i] )
					Next

					For i := 1 To Len(aTarefas[4]) //-- SX6
						AAdd( aSX6, aTarefas[4,i] )
					Next

					For i := 1 To Len(aTarefas[5]) //-- SX7
						AAdd( aSX7, aTarefas[5,i] )
					Next

					For i := 1 To Len(aTarefas[6]) //-- SIX
						AAdd( aSIX, aTarefas[6,i] )
					Next

					For i := 1 To Len(aTarefas[7]) //-- SXA
						AAdd( aSXA, aTarefas[7,i] )
					Next

					For i := 1 To Len(aTarefas[8]) //-- SXB
						AAdd( aSXB, aTarefas[8,i] )
					Next

					For i := 1 To Len(aTarefas[9]) //-- SX9
						AAdd( aSX9, aTarefas[9,i] )
					Next

					For i := 1 To Len(aTarefas[10]) //--Rotinas de ajuste
						If FindFunction( aTarefas[10,i] )
							AAdd( aExcFun, aTarefas[10,i] )
						EndIf
					Next
				EndIf
			Next

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³PROCESSA ATUALIZACOES - SX2³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SX2->(dbSeek("CN9"))
			cPath := SX2->X2_PATH
			cNome := Substr(SX2->X2_ARQUIVO,4,5)
			cModo := SX2->X2_MODO
	
			SX2->(DbSetOrder(1))
			For i := 1 To Len(aSX2)
				If !SX2->(MsSeek(aSX2[i,1]))
					RecLock("SX2",.T.)
				
					For j:=1 To Len(aSX2[i])
						If SX2->(FieldPos(aEstrutSX2[j])) > 0
							SX2->(FieldPut(FieldPos(aEstrutSX2[j]),aSX2[i,j]))
						EndIf
					Next j
					
					SX2->X2_PATH    := cPath
					SX2->X2_ARQUIVO := aSX2[i,1]+cNome
					SX2->X2_MODO    := cModo
					SX2->X2_MODOUN  := cModo
					SX2->X2_MODOEMP := cModo
					SX2->X2_PYME    := "S"

					SX2->(dbCommit())
					SX2->(MsUnLock())           
					
					AAdd(aAtualiza[1], aSX2[i] )
				Else
					//Assegura o nome da tabela conforme a tabela CN9
					RecLock("SX2",.F.)
					
					SX2->X2_PATH    := cPath
					SX2->X2_ARQUIVO := aSX2[i,1]+cNome
					SX2->X2_UNICO 	:= aSX2[i,11]
					
					SX2->(dbCommit())
					SX2->(MsUnLock())    
				EndIf

				If Len(aSX2[i]) > 11
					If !( StrTran( Upper( AllTrim( SX2->X2_UNICO ) ), ' ', '' ) == StrTran( Upper( AllTrim( aSX2[i,11]  ) ), ' ', '' ) )
						If MSFILE( RetSqlName( aSX2[i,1] ),RetSqlName( aSX2[i,1] ) + '_UNQ' )
							TcInternal(60,RetSqlName(aSX2[i,1]) + "|" + RetSqlName(aSX2[i,1]) + "_UNQ") //Exclui sem precisar baixar o TOP
						EndIf
					EndIf
				EndIf

				
			Next i

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SX3 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SX3->(DbSetOrder(2))
			For i := 1 To Len(aSX3)
				If !Empty(aSX3[i,1])
					If !SX3->(dbSeek(Padr(aSX3[i,3],Len(SX3->X3_CAMPO))))
						If AScan(aArqUpd,aSX3[i,1]) == 0
							aAdd(aArqUpd,aSX3[i,1])
						EndIf
						RecLock("SX3",.T.)
					Else
						If AScan(aArqUpd,aSX3[i,1]) == 0
							aAdd(aArqUpd,aSX3[i,1])
						EndIf
						RecLock("SX3",.F.)
					EndIf
					For j:=1 To Len(aSX3[i])
						If SX3->(FieldPos(aEstrutSX3[j])) > 0 .And. aSX3[i,j] != NIL
							SX3->(FieldPut(FieldPos(aEstrutSX3[j]),aSX3[i,j]))
						EndIf
					Next j
					SX3->(dbCommit())
					SX3->(MsUnLock())

					AAdd( aAtualiza[2], aSX3[i] )

				EndIf
			Next i

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³PROCESSA ATUALIZACOES - SIX³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SIX->(DbSetOrder(1))
			For i := 1 To Len(aSIX)
				If !Empty(aSIX[i,1])
					If !SIX->(MsSeek(aSIX[i,1]+aSIX[i,2]))
						RecLock("SIX",.T.)
						lDelInd := .F.
					Else
						RecLock("SIX",.F.)
						lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
					EndIf

					If UPPER(AllTrim(SIX->CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
						If AScan( aArqUpd, aSIX[i,1] ) == 0
							aAdd(aArqUpd,aSIX[i,1])
						EndIf
						For j := 1 To Len(aSIX[i])
							If SIX->(FieldPos(aEstrutSIX[j])) > 0
								SIX->(FieldPut(FieldPos(aEstrutSIX[j]),aSIX[i,j]))
							EndIf
						Next j
						SIX->(dbCommit())
						SIX->(MsUnLock())

						If lDelInd
							TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
						Endif					

					EndIf                         
					
					AAdd( aAtualiza[6], aSIX[i] )
				EndIf
			Next i

			__SetX31Mode(.F.)
			For i := 1 To Len(aArqUpd)
				If Select(aArqUpd[i]) > 0
					DbSelectArea(aArqUpd[i])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[i])
				If __GetX31Error()
					MsgAlert(__GetX31Trace())
					Aviso(OemToAnsi(STR0060)+OemToAnsi(STR0061)+ aArqUpd[i] +OemToAnsi(STR0062),{"Continuar"},2)
				EndIf
			Next i

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SX5 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SX5->(DbSetOrder(1)) //--X5_FILIAL+X5_TABELA+X5_CHAVE
			For i := 1 To Len(aSX5)
				If !Empty(aSX5[i,1])
					If !SX5->(Msseek(xFilial('SX5') + PadR(aSX5[i,1],Len(SX5->X5_TABELA)) + PadR(aSX5[i,2],Len(SX5->X5_CHAVE))))
						RecLock("SX5",.T.)
						SX5->X5_FILIAL := xFilial('SX5')
					Else	
						RecLock("SX5",.F.)
					Endif	
					For j :=1 To Len(aSX5[i])
						If !Empty(SX5->(FieldName(FieldPos(aEstrutSX5[j]))))
							SX5->(FieldPut(FieldPos(aEstrutSX5[j]),aSX5[i,j]))
						EndIf
					Next j
					SX5->(dbCommit())
					SX5->(MsUnLock())

					AAdd( aAtualiza[3], aSX5[i] )

				EndIf
			Next i

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SX7 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SX7->(DbSetOrder(1))
			For i := 1 To Len(aSX7)
				If !Empty(aSX7[i][1])
					If !SX7->(Msseek( PadR(aSX7[i,1],Len(SX7->X7_CAMPO)) + aSX7[i,2] ))
						RecLock("SX7",.T.)
					Else
						RecLock("SX7",.F.)
					Endif
					For j :=1 To Len(aSX7[i])
						If !Empty(SX7->(FieldName(FieldPos(aEstrutSX7[j]))))
							SX7->(FieldPut(FieldPos(aEstrutSX7[j]),aSX7[i,j]))
						EndIf
					Next j
					SX7->(dbCommit())
					SX7->(MsUnLock())

					AAdd( aAtualiza[5], aSX7[i] )

				EndIf
			Next i

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SXA ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SXA->(DbSetOrder(1))
			For i := 1 To Len(aSXA)
				If !Empty(aSXA[i,1])
					If !SXA->(Msseek( aSXA[i,1] + aSXA[i,2]))
						RecLock("SXA",.T.)
					Else
						RecLock("SXA",.F.)
					Endif
					For j :=1 To Len(aSXA[i])
						If !Empty(SXA->(FieldName(FieldPos(aEstrutSXA[j]))))
							SXA->(FieldPut(FieldPos(aEstrutSXA[j]),aSXA[i,j]))
						EndIf
					Next j
					SXA->(dbCommit())
					SXA->(MsUnLock())

					AAdd( aAtualiza[7], aSXA[i] )

				EndIf
			Next i

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ATUALIZANDO O SXB ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SXB->(DbSetOrder(1)) //--XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA
			For i := 1 To Len(aSXB)
				If !Empty(aSXB[i,1])
					If !SXB->(MsSeek(aSXB[i,1]+"5"))
						RecLock("SXB",.T.)
						SX5->X5_FILIAL := xFilial('SX5')
					Else
						RecLock("SXB",.F.)
					Endif
					For j :=1 To Len(aSXB[i])
						If !Empty(SXB->(FieldName(FieldPos(aEstrutSXB[j]))))
							SXB->(FieldPut(FieldPos(aEstrutSXB[j]),aSXB[i,j]))
						EndIf
					Next j
					SXB->(dbCommit())
					SXB->(MsUnLock())

					AAdd( aAtualiza[8], aSXB[i] )

				EndIf
			Next i

			//--Rotinas de ajuste de base apos criacao de tabelas, campos e indices.
			For i := 1 To Len(aExcFun)
				cMesg := &(AllTrim(aExcFun[i]) + '()' )
				AAdd( aAtualiza[10], aExcFun[i] + ' - ' + cMesg )
			Next i
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³PROCESSA ATUALIZACOES - SX6³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SX6->(DbSetOrder(1))
			For i := 1 To Len(aSX6)
				If !SX6->(MsSeek(aSX6[i,1]+aSX6[i,2]))
					RecLock("SX6",.T.)
				
					For j:=1 To Len(aSX6[i])
						If SX6->(FieldPos(aEstrutSX6[j])) > 0
							SX6->(FieldPut(FieldPos(aEstrutSX6[j]),aSX6[i,j]))
						EndIf
					Next j

					SX6->(dbCommit())
					SX6->(MsUnLock())
					AAdd(aAtualiza[4], aSX6[i] )
				EndIf
			Next i

			AAdd(aResumo, {aEmpresas[nEmpresa,2] + ' - ' + aEmpresas[nEmpresa,3] + ': ' + aEmpresas[nEmpresa,4], aAtualiza} )

			dbSelectArea("SX9")
			dbSetOrder(2) // X9_CDOM + X9_DOM
			
			For i:= 1 To Len(aSX9)
				If !Empty(aSX9[i][1])
					If !dbSeek(aSX9[i,3]+aSX9[i,1] )	
						RecLock("SX9",.T.)
						For j:=1 To Len(aSX9[i])		
							If !Empty(FieldName(FieldPos(aEstrut[j])))
								FieldPut(FieldPos(aEstrut[j]),aSX9[i,j])
							EndIf
						Next j
						dbCommit()        
						MsUnLock()
					EndIf
				EndIf
				AAdd( aAtualiza[9], aSX9[i] )
			Next i

		EndIf
	EndIf
	RpcClearEnv()
Next
GravaLog( aResumo,.F. )
oBtnAvanca:cCaption := OemToAnsi(STR0035)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GetListUpd³ Autor ³TOTVS S.A.             ³ Data ³ 11/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Retorna a lista de Updates disponiveis                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Versao    ³ P10                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATERIAIS                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetListUpd()
Local aList := {}
Local nAux  := 0
                                                
For nAux := 1 To 999
	cUpdate := StrZero(nAux,3)
	If FindFunction( 'GCTUPD' + cUpdate + "D")
		aRet := &('GCTUPD' + cUpdate + 'D()')                                              
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ESTRUTURA DO ARRAY aRET:                                             ³
		//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
		//³ aRet[01] - (C) Nome da Function                                      ³
		//³ aRet[02] - (C) Descritivo do Update                                  ³
		//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
		//³ aRet[04] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AAdd( aList, {	.F.,;
						aRet[1],;
						aRet[2],;
						IF(aRet[3], 'Executado', 'Pendente'),;
						aRet[4] } )
	EndIf
Next    

Return(aList)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ViewLog    ³ Autor ³TOTVS S.A.            ³ Data ³ 16.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Exibe o LOG das atualizacoes realizadas                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ViewLog( aResumo )
Local oDlg
Local oTree
Local oFont
Local oPanel
Local lSair := .F.
Private cTxtShow := ''

DEFINE FONT oFont NAME "Tahoma" SIZE 0, -10

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0064)PIXEL FROM 00,00 TO 450,650

oPanel := tPanel():New(005,114,"",oDlg,,,,,CLR_WHITE,210, 202, .T.)
oPanel:Hide()

oTree           := DbTree():New(005,005,220,110,oDlg,,,.T.)
oTree:LShowHint := .F.
oTree:oFont     := oFont
oTree:bChange   := {|| ShowItem( oPanel, oTree, aResumo) }

//-- Chama a rotina de construcao do Tree
MsgRun(OemToAnsi(STR0063),,{||TreeLog(oTree, aResumo)} )

ACTIVATE MSDIALOG oDlg CENTERED   
Release Object oTree


Return    

Function Teste1()
MsFreeObj(@oPanel, .T.)
oPanel:Hide()

MsFreeObj(@oTree, .T.)
oTree:Hide()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TreeLog    ³ Autor ³TOTVS S.A.            ³ Data ³ 11/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Monta o Tree com as atualizacoes realizadas                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TreeLog(oTree, aResumo)
Local j
Local cQuebra:= ''
Local nCount := 0
For nCount := 1 To Len( aResumo )

	oTree:AddTree(aResumo[nCount,1] + Space(30),.T.,,,OemToAnsi(STR0066),OemToAnsi(STR0067),Space(15))

		//-- SX2
		oTree:AddTree('SX2 - Arquivos',.T.,,,OemToAnsi(STR0066),OemToAnsi(STR0067),Space(15))
		If Len(aResumo[nCount,2,1]) > 0
			For j := 1 To Len( aResumo[nCount,2,1] )
				oTree:AddTreeItem( 'Arquivo: ' + aResumo[nCount,2,1,j,3],'',, 'SX2' + StrZero(nCount,3) + ',2,1,' + StrZero(j,3) )
			Next j
		Else
			oTree:AddTreeItem(OemToAnsi(STR0065),'',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SIX
		oTree:AddTree('SIX - Indices',.T.,,,OemToAnsi(STR0066),OemToAnsi(STR0067),Space(15))
		If Len(aResumo[nCount,2,6]) > 0
			For j := 1 To Len( aResumo[nCount,2,6] )
				oTree:AddTreeItem( 'Indice: ' + aResumo[nCount,2,6,j,3],'',,'SIX' + StrZero(nCount,3) + ',2,6,' + StrZero(j,3) )
			Next j
		Else
			oTree:AddTreeItem( OemToAnsi(STR0065),'',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SX3
		oTree:AddTree('SX3 - Dicionario de Dados',.T.,,,OemToAnsi(STR0066),OemToAnsi(STR0067),Space(15))
		If Len(aResumo[nCount,2,2]) > 0
			For j := 1 To Len( aResumo[nCount,2,2] )
				If cQuebra <> aResumo[nCount,2,2,j,1]
					If !Empty(cQuebra)
						oTree:EndTree()
					EndIf
					oTree:AddTree('Tabela: ' + aResumo[nCount,2,2,j,1],.T.,,,OemToAnsi(STR0066),OemToAnsi(STR0067),Space(15))
					cQuebra := aResumo[nCount,2,2,j,1]
				EndIf
				oTree:AddTreeItem( 'Campo: ' + aResumo[nCount,2,2,j,3],'',,'SX3' + StrZero(nCount,3) + ',2,2,' + StrZero(j,3))
			Next j
			oTree:EndTree()
		Else
			oTree:AddTreeItem( OemToAnsi(STR0065),'',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SX5
		oTree:AddTree('SX5 - Tabelas Genericas',.T.,,,OemToAnsi(STR0066),OemToAnsi(STR0067),Space(15))
		If Len(aResumo[nCount,2,3]) > 0
			For j := 1 To Len( aResumo[nCount,2,3] )
				oTree:AddTreeItem( 'Tabela: ' + aResumo[nCount,2,3,j,2],'',,'SX5' + StrZero(nCount,3) + ',2,3,' + StrZero(j,2))
			Next j
		Else
			oTree:AddTreeItem( OemToAnsi(STR0065),'',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SX6
		oTree:AddTree('SX6 - Parametros',.T.,,,OemToAnsi(STR0066),OemToAnsi(STR0067),Space(15))
		If Len(aResumo[nCount,2,4]) > 0
			For j := 1 To Len( aResumo[nCount,2,4] )
				oTree:AddTreeItem( 'Parametro: ' + aResumo[nCount,2,4,j,1] + aResumo[nCount,2,4,j,2],'',,'SX6' + StrZero(nCount,3) + ',2,4,' + StrZero(j,3))
			Next j
		Else
			oTree:AddTreeItem( OemToAnsi(STR0065),'',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SX7
		oTree:AddTree('SX7 - Gatilhos',.T.,,,OemToAnsi(STR0066),OemToAnsi(STR0067),Space(15))
		If Len(aResumo[nCount,2,5]) > 0
			For j := 1 To Len( aResumo[nCount,2,5] )
				oTree:AddTreeItem( 'Gatilho: ' + aResumo[nCount,2,5,j,1] + '/' + aResumo[nCount,2,5,j,2],'',,'SX7' + StrZero(nCount,3) + ',2,5,' + StrZero(j,3))
			Next j
		Else
			oTree:AddTreeItem( OemToAnsi(STR0065),'',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SXA
		oTree:AddTree('SXA - Pastas (Folders)',.T.,,,OemToAnsi(STR0066),OemToAnsi(STR0067),Space(15))
		If Len(aResumo[nCount,2,7]) > 0
			For j := 1 To Len( aResumo[nCount,2,7] )
				oTree:AddTreeItem( 'Pasta: ' + aResumo[nCount,2,7,j,3],'',, 'SXA' + StrZero(nCount,3) + ',2,7,' + StrZero(j,3))
			Next j
		Else
			oTree:AddTreeItem(OemToAnsi(STR0065),'',,Space(15))
		EndIf
		oTree:EndTree()

		//-- SXB
		oTree:AddTree('SXB - Consultas Padroes',.T.,,,OemToAnsi(STR0066),OemToAnsi(STR0067),Space(15))
		If Len(aResumo[nCount,2,8]) > 0
			For j := 1 To Len( aResumo[nCount,2,8] )
				If aResumo[nCount,2,8,j,2] == '1'
					oTree:AddTreeItem( 'Consulta: ' + aResumo[nCount,2,8,j,5],'',, 'SXB' + StrZero(nCount,3) + ',2,8,' + StrZero(j,3))
				EndIf
			Next j
		Else
			oTree:AddTreeItem(OemToAnsi(STR0065),'',,Space(15))
		EndIf
		oTree:EndTree()          
		
		If Type("aResumo[" + AllTrim(Str(nCount))+ ",2,10]") == "A"
			//-- Rotinas de ajuste de base de dados
			oTree:AddTree(OemToAnsi(STR0068),.T.,,,OemToAnsi(STR0066),OemToAnsi(STR0067),Space(15))
			If Len(aResumo[nCount,2,10]) > 0
				For j := 1 To Len( aResumo[nCount,2,10] )
					oTree:AddTreeItem( 'Rotina: ' + aResumo[nCount,2,10,j],'',, 'Rot' + StrZero(nCount,3) + ',2,10,' + StrZero(j,3))
				Next j
			Else
				oTree:AddTreeItem(OemToAnsi(STR0065),'',,Space(15))
			EndIf
			oTree:EndTree()
		EndIf
	oTree:EndTree()
Next nCount

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ShowItem   ³ Autor ³TOTVS S.A.            ³ Data ³11/01/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Visualiza o item selecionado no Tree                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ShowItem( oPanel, oTree, aResumo )
Local cTab     := Left( oTree:GetCargo(), 3 )
Local cElem    := SubStr( oTree:GetCargo(), 4, 12)
Local oFont
Local cTpParam := ''

aDados := aClone(aResumo)

DEFINE FONT oFont NAME 'Arial' SIZE 0, -12 BOLD

MsFreeObj(@oPanel, .T.)  
oPanel:Hide()

If !Empty(cTab)
	If cTab == 'SX2'

		@ 005,005 To 020, 205 Label 'Tabela:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,100  Label 'Arquivo:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,105 To 040,205 Label 'Path:' Of oPanel Pixel
		@ 030,108 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,005 To 060,100 Label 'Descrição:' Of oPanel Pixel
		@ 050,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,105 To 060,205 Label 'Modo de Acesso:' Of oPanel Pixel
		@ 050,108 Say IF(Upper(&('aDados[' + cElem +',8]')) ==  'E', 'Exclusivo', 'Compartilhado'); 
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,005 To 080,205 Label 'Rotina:' Of oPanel Pixel
		@ 070,008 Say &('aDados[' + cElem +',10]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SIX'

		@ 005,005 To 020, 205 Label 'Arquivo:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,030 Label 'Ordem:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,035 To 040,205 Label 'Chave:' Of oPanel Pixel
		@ 030,038 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,005 To 060,205 Label 'Descrição:' Of oPanel Pixel
		@ 050,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SX3'

		@ 005,005 To 020,205 Label 'Arquivo:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') + ' - ' + Posicione('SX2',1,&('aDados[' + cElem +',1]'),'X2_NOME');
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,070 Label 'Campo:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,075 To 040,170 Label 'Titulo:' Of oPanel Pixel
		@ 030,078 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,175 To 040,205 Label 'Ordem:' Of oPanel Pixel
		@ 030,178 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,005 To 060,205 Label 'Descrição:' Of oPanel Pixel
		@ 050,008 Say &('aDados[' + cElem +',10]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,005 To 080,040 Label 'Tamanho:' Of oPanel Pixel
		@ 070,008 Say &('aDados[' + cElem +',5]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,045 To 080,080 Label 'Decimal:' Of oPanel Pixel
		@ 070,048 Say &('aDados[' + cElem +',6]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,085 To 080,170 Label 'Picture' Of oPanel Pixel
		@ 070,088 Say &('aDados[' + cElem +',13]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,175 To 080,205 Label 'Usado:' Of oPanel Pixel
		@ 070,178 Say If(x3uso(&('aDados[' + cElem +',15]')), 'Sim', 'Não') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 085,005 To 100,205 Label 'Validação:' Of oPanel Pixel
		@ 090,008 Say Left(&('aDados[' + cElem +',14]'),55) + ;
					If(Len(&('aDados[' + cElem +',14]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 105,005 To 120,205 Label 'Inicializador Padrão:' Of oPanel Pixel
		@ 110,008 Say Left(&('aDados[' + cElem +',16]'),55) + ;
					If(Len(&('aDados[' + cElem +',16]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 125,005 To 140,205 Label 'Inicializador Padrão (Browse):' Of oPanel Pixel
		@ 130,008 Say Left(&('aDados[' + cElem +',33]'),55) +; 
					If(Len(&('aDados[' + cElem +',33]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 145,005 To 160,205 Label 'Modo de Edição:' Of oPanel Pixel
		@ 150,008 Say Left(&('aDados[' + cElem +',32]'),55) +;
					If(Len(&('aDados[' + cElem +',32]')) > 55, '...','') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 165,005 To 180,040 Label 'Contexto:' Of oPanel Pixel
		@ 170,008 Say If(Upper(&('aDados[' + cElem +',25]')) == 'V', 'Virtual', 'Real') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 165,045 To 180,085 Label 'Propriedade:' Of oPanel Pixel
		@ 170,048 Say If(Upper(&('aDados[' + cElem +',24]')) == 'A', 'Alterar', 'Visualizar') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 165,090 To 180,125 Label 'Browse:' Of oPanel Pixel
		@ 170,093 Say If(Upper(&('aDados[' + cElem +',23]')) == 'S', 'Sim', 'Não') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 165,130 To 180,175 Label 'Cons. Padrão:' Of oPanel Pixel
		@ 170,133 Say &('aDados[' + cElem +',17]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 165,180 To 180,205 Label 'Pasta:' Of oPanel Pixel
		@ 170,183 Say &('aDados[' + cElem +',35]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 185,005 To 200,205 Label 'Lista de Opções:' Of oPanel Pixel
		@ 190,008 Say &('aDados[' + cElem +',28]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SX5'
		@ 005,005 To 020,040 Label 'Tabela:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 005,045 To 020,085 Label 'Chave:' Of oPanel Pixel
		@ 010,048 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label 'Descrição:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont	

	ElseIf cTab == 'SX6'
		@ 005,005 To 020,085 Label 'Parametro:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		cTpParam := &('aDados[' + cElem +',3]')
		If cTpParam == 'C'
			cTpParam := 'Caracter'
		ElseIf cTpParam == 'D'
			cTpParam := 'Data'
		ElseIf cTpParam == 'L'
			cTpParam := 'Logico'
		ElseIf cTpParam == 'N'
			cTpParam := 'Numerico'
		EndIf

		@ 005,090 TO 020,150 Label 'Tipo:' Of oPanel Pixel
		@ 010,093 Say cTpParam Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 060,205 Label 'Descrição:' Of oPanel Pixel
		@ 032,008 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		@ 039,008 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		@ 046,008 Say &('aDados[' + cElem +',10]')Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,005 To 080,205 Label 'Conteúdo:' Of oPanel Pixel
		@ 072,008 Say &('aDados[' + cElem +',13]')Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SX7'

		@ 005,005 To 020,050 Label 'Origem:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont	

		@ 005,055 To 020,105 Label 'Destino:' Of oPanel Pixel
		@ 010,058 Say &('aDados[' + cElem +',4]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 005,110 To 020,145 Label 'Seq.:' Of oPanel Pixel
		@ 010,113 Say &('aDados[' + cElem +',2]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 005,150 To 020,205 Label 'Tipo:' Of oPanel Pixel
		@ 010,153 Say If(AllTrim(&('aDados[' + cElem +',5]')) == 'P', 'Primario', If(AllTrim(&('aDados[' + cElem +',4]')) == 'E', 'Estrangeiro', 'Posicionamento')); 
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label 'Regra:' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,005 To 060,035 Label 'Posiciona?' Of oPanel Pixel
		@ 050,008 Say If(Upper(&('aDados[' + cElem +',6]')) == 'S', 'Sim', 'Não') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,040 To 060,070 Label 'Alias:' Of oPanel Pixel
		@ 050,043 Say &('aDados[' + cElem +',7]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 045,075 To 060,105 Label 'Ordem:' Of oPanel Pixel
		@ 050,078 Say &('aDados[' + cElem +',8]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 065,005 To 080,205 Label 'Chave:' Of oPanel Pixel
		@ 070,008 Say Left(&('aDados[' + cElem +',9]'),55) + IF(Len(&('aDados[' + cElem +',9]')) > 55, '...', '') ;
					Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 085,005 To 100,205 Label 'Condicao:' Of oPanel Pixel
		@ 090,008 Say &('aDados[' + cElem +',11]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SXA'

		@ 005,005 To 020,045 Label 'Alias:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 005,050 To 020,090 Label 'Ordem:' Of oPanel Pixel
		@ 010,053 Say &('aDados[' + cElem +',02]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label 'Descrição' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',3]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'SXB'
		@ 005,005 To 020,045 Label 'Alias:' Of oPanel Pixel
		@ 010,008 Say &('aDados[' + cElem +',1]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

		@ 025,005 To 040,205 Label 'Descrição' Of oPanel Pixel
		@ 030,008 Say &('aDados[' + cElem +',5]') Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	ElseIf cTab == 'Rot'
		@ 005,005 To 050,210 Label 'Mensagens:' Of oPanel Pixel
		@ 010,008 Say SubStr(&('aDados[' + cElem +']'),1,60) Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		@ 018,008 Say SubStr(&('aDados[' + cElem +']'),61,60) Of oPanel Pixel COLOR CLR_BLUE FONT oFont
		@ 026,008 Say SubStr(&('aDados[' + cElem +']'),121,60) Of oPanel Pixel COLOR CLR_BLUE FONT oFont  
		@ 034,008 Say SubStr(&('aDados[' + cElem +']'),181,60) Of oPanel Pixel COLOR CLR_BLUE FONT oFont

	EndIf

	oPanel:Refresh(.T.)
	oPanel:Show()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GravaLog   ³ Autor ³TOTVS S.A.            ³ Data ³ 11/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Grava os Dados da Execucao do LOG                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GravaLog( aResumo,lDialog )
Local cTexto := ''
Local i      := 0
Local j      := 0
Local cFile  := ''
Local cMask  := "Arquivos Texto (*.TXT) |*.txt|"     

Default lDialog :=.T.

If lDialog
	cFile := cGetFile(cMask,"Gravar Histórico",,,.T.)
EndIf

If !Empty(cFile) .Or. !lDialog
	For i := 1 To Len(aResumo)

		cTexto += Repl('=',220)
		cTexto += _CRLF
		cTexto += 'Empresa: ' + aResumo[i,1] + _CRLF
		cTexto += Repl('=',220)

		cTexto += _CRLF
		cTexto += 'Atualizacoes - SX2: Tabelas' + _CRLF
		If Len(aResumo[i,2,1]) > 0
			cTexto += 'Alias  Path                                      Arquivo   Descricao                       Modo Acesso' + _CRLF
			For j := 1 To Len( aResumo[i,2,1] )
			cTexto +=	aResumo[i,2,1,j,1] + Space(04) +;
						aResumo[i,2,1,j,2] + Space(02) +;
						aResumo[i,2,1,j,3] + Space(02) +;
						PadR(aResumo[i,2,1,j,4],30) + Space(02) +;
						If(Upper(aResumo[i,2,1,j,8]) == 'E', 'Exclusivo', 'Compartilhado') + _CRLF 
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
		EndIf

		cTexto +=  _CRLF
		cTexto += 'Atualizacoes - SIX: Indices' + _CRLF
		If Len(aResumo[i,2,6]) > 0
			cTexto += 'Indice  Ordem  Chave                                               Descricao' + _CRLF
			For j := 1 To Len( aResumo[i,2,6] )
				cTexto +=	aResumo[i,2,6,j,1] + Space(09) +;
							aResumo[i,2,6,j,2] + Space(02) +;
							PadR(Left(aResumo[i,2,6,j,3],50),50) + Space(02) +;
							Left(aResumo[i,2,6,j,4],50) + _CRLF
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
		EndIf

		cTexto += _CRLF
		cTexto += 'Atualizacoes - SX3: Dicionario de Dados' + _CRLF
		If Len(aResumo[i,2,2]) > 0
			cTexto += 'Arquivo  Ordem  Campo       Tipo  Tamanho  Decimais  Titulo        Descricao' + _CRLF
			For j := 1 To Len( aResumo[i,2,2] )
				cTexto +=	aResumo[i,2,2,j,1] + Space(09) +;
							aResumo[i,2,2,j,2] + Space(02) +;
							PadR(aResumo[i,2,2,j,3],10) + Space(05) +;
							aResumo[i,2,2,j,4] + Space(06) +;
							Str(aResumo[i,2,2,j,5],3) + Space(09) +;
							Str(aResumo[i,2,2,j,6],1) + Space(02) +;
							PadR(aResumo[i,2,2,j,7],12) + Space(02) +;
							aResumo[i,2,2,j,10] + _CRLF
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
		EndIf

		cTexto +=  _CRLF
		cTexto += 'Atualizacoes - SX5: Tabelas Genericas' + _CRLF
		If Len(aResumo[i,2,3]) > 0
			cTexto += 'Tabela  Chave   Descricao' + _CRLF
			For j := 1 To Len( aResumo[i,2,3] )
				cTexto +=	aResumo[i,2,3,j,1] + Space(06) +;
							aResumo[i,2,3,j,2] + Space(02) +;
							aResumo[i,2,3,j,3] + _CRLF
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
		EndIf

		cTexto += _CRLF
		cTexto += 'Atualizacoes - SX7: Gatilhos' + _CRLF
		If Len(aResumo[i,2,5]) > 0
			cTexto += 'Origem      Destino     Seq  Regra' + _CRLF
			For j := 1 To Len( aResumo[i,2,5] )
				cTexto +=	PadR(aResumo[i,2,5,j,1],10) + Space(02) +;
							PadR(aResumo[i,2,5,j,4],10) + Space(02) +;
							aResumo[i,2,5,j,2] + Space(02) +;
							aResumo[i,2,5,j,3] + _CRLF
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
		EndIf

		cTexto +=  _CRLF
		cTexto += 'Atualizacoes - SXA: Pastas' + _CRLF
		If Len(aResumo[i,2,7]) > 0
			cTexto += 'Arquivo  Ordem  Descricao' + _CRLF
			For j := 1 To Len( aResumo[i,2,7] )
				cTexto +=	aResumo[i,2,7,j,1] + Space(10) +;
							aResumo[i,2,7,j,2] + Space(02) +;
							aResumo[i,2,7,j,3] + _CRLF

			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
		EndIf

		cTexto +=  _CRLF
		cTexto += 'Atualizacoes - SXB: Consultas Padroes' + _CRLF
		If Len(aResumo[i,2,8]) > 0
			cTexto += 'Arquivo  Tipo  Sq  Coluna  Descricao             Conteudo' + _CRLF
			For j := 1 To Len( aResumo[i,2,8] )
				cTexto +=	PadR(aResumo[i,2,8,j,1],6) + Space(06) +;
							aResumo[i,2,8,j,2] + Space(02) +;
							aResumo[i,2,8,j,3] + Space(06) +;
							PadR(aResumo[i,2,8,j,4],2) + Space(02) +;
							PadR(aResumo[i,2,8,j,5],20) + Space(06) +;
							Left(aResumo[i,2,8,j,8],160) + _CRLF
			Next j
		Else
			cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
		EndIf
		If Type("aResumo[" + AllTrim(Str(i))+ ",2,10]") == "A"
			cTexto +=  _CRLF
			cTexto += 'Atualizacoes de rotinas' + _CRLF
			If Len(aResumo[i,2,10]) > 0
				cTexto += 'Rotina            Status' + _CRLF
				For j := 1 To Len( aResumo[i,2,10] )
					cTexto += aResumo[i,2,10,j] + _CRLF
				Next j
			Else
				cTexto += 'Nenhuma atualizacao realizada.' + _CRLF
			EndIf
		EndIf
	Next
        
	If lDialog
		MemoWrite(cFile,cTexto)
		MsgInfo('Arquivo de LOG salvo com sucesso!')
	EndIf
EndIf

cLogUpdate := cTexto
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ OpenSM0   ³ Autor ³TOTVS S.A.            ³ Data ³11/01/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Versao    ³ P10                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATERIAIS                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OpenSM0(lCompart)

Local lOpen      := .F.
Local nLoop      := 0

If Select('SM0') > 0
	dbSelectArea('SM0')
	dbCloseArea()
EndIf

For nLoop := 1 To 20
	dbUseArea(.T.,, 'SIGAMAT.EMP', 'SM0', lCompart, lCompart )
	If Select('SM0') > 0
		lOpen := .T.
		dbSetIndex('SIGAMAT.IND')
		Exit
	EndIf
	Sleep(500)
Next nLoop

If !lOpen .And. !lCompart
	MsgAlert( "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !" )
EndIf

Return lOpen

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Concordo   ³ Autor ³TOTVS S.A.            ³ Data ³11/01/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Termo de Aceite                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Versao    ³ P10                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATERIAIS                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Concordo(lConcordo)

If lConcordo
	oBtnAvanca:lActive    := .T.
Else
	oBtnAvanca:lActive    := .F.
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AbreEmpre  ³ Autor ³TOTVS S.A.            ³ Data ³12/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura da Empresa                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Versao    ³ P10                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATERIAIS                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AbreEmpre(cCodEmp, cCodFil, cModulo)

//-- Nao consome licensas
RpcSetType(3) 
//-- Inicializa as variaveis genericas e abre a empresa/filial
RpcSetEnv(cCodEmp, cCodFil,,,cModulo) 
Return Nil              

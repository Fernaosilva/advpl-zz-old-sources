#INCLUDE "sm2a040.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "ISAMQRY.CH"
#INCLUDE "SDIC.CH"        
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2A040  ³ Autor ³ Edson Maricate        ³ Data ³ 27-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao de Cadastro de Condicao de Pagamento   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM2A040()
Local oLicense := SmGetLicense()
PRIVATE aRotina 	:= menudef()				

//Abre o Video de Treinamento da rotina
M2A040Video(.F.)

mBrowse("SE6",STR0001,aRotina) //"Condição de Pagamento"

Return

Static Function menudef()
Local aRotina    := {}
Local lAllMenu := FWIsAllMenu()
Local oLicense

If !lAllMenu
	oLicense := SmGetLicense()
EndIf

Aadd(aRotina,{ STR0012,	"AxPesqui"	,1}) //"Pesquisar"
Aadd(aRotina,{ STR0013,	"M2A040Dlg"	,2})  //"Visualizar"
Aadd(aRotina,{ STR0014,	"M2A040Dlg"	,3})  //"Incluir"
Aadd(aRotina,{ STR0015,	"M2A040Dlg"	,4}) //"Alterar"
Aadd(aRotina,{ STR0016,	"M2A040Dlg"	,5}) //"Excluir"
Aadd(aRotina,{ STR0024,"AxPrint"	,7})  //"Imprimir"
Aadd(aRotina,{ STR0034,"M2A040Video(.T.)" ,3})	//"Vídeo de Treinamento" 						

If lAllMenu .Or. oLicense:GetMaxMobi() > 0
	Aadd(aRotina,{STR0035, "M2A040UMOV()",2})
EndIf

return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A040Video(lForce)
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Rafael Machado
@since 25/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A040Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0001, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/LQiRhY21GdY"},;
			{"SHARE","http://www.youtube.com/watch?v=LQiRhY21GdY"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A040Dlg³ Autor ³ Edson Maricate         ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de Inclusao/Alteracao/Visualizacao/Exclusao        ³±±
±±³          ³das condicoes de pagamento.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2A040Dlg(ExpC1,ExpN1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpN1 = Numero do registro 								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A040Dlg(cAlias,nReg,nOpc)

Local oDlg
Local oMsmGet
Local oPanel
Local oPanel2
Local bCampo 	:= {|n| FieldName(n) }
Local dM2040Dat	:= dDataBase()
Local nM2040Val	:= 100
Local oWnd		:= GetMainWnd()
Local lOk		:= .F.
Local l040Visual:= .F.
Local l040Inclui:= .F.
Local l040Altera:= .F.
Local l040Deleta:= .F.
Local oApp := GetAppDefault()
Local aList	:= {{"",CTOD("  /  /  "),0}}
Local lContinua	:= .T.
Local nX		:= 0
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
local nM2040IPI := 0
Local nM2040SOL := 0
Local nRecno  := Recno()
Local lUMovMe := (E6_UMOVME == "1") 

PRIVATE bRefresh := {|| A040Refresh(@oList,aList,nM2040Val,dM2040Dat,nM2040IPI,nM2040SOL) }
PRIVATE cTpCond  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclusao)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case nOpc == 2
		l040Visual := .T.
	Case nOpc == 3
		l040Inclui	:= .T.
	Case nOpc == 4
		l040Altera	:= .T.
		cTpCond	 := SE6->E6_TIPO
	Case nOpc == 5
		l040Deleta	:= .T.
		l040Visual	:= .T.
EndCase

If l040Deleta .And. !SmCanDel(.T.,{ {"SC7",1,.F.,{|| SC7->C7_COND == SE6->E6_CODCND }},;
									 {"SF2",1,.F.,{|| SF2->F2_COND == SE6->E6_CODCND }},;
									 {"SC5",1,.F.,{|| SC5->C5_COND == SE6->E6_CODCND }},;
									 {"SF1",1,.F.,{|| SF1->F1_COND == SE6->E6_CODCND }},;
									 {"SA1",1,.F.,{|| SA1->A1_COND == SE6->E6_CODCND }},; 
									 {"SZ1",1,.F.,{|| SZ1->Z1_COND == SE6->E6_CODCND }}},SE6->E6_CODCND,"SE6")
	lContinua := .F.
EndIf

If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize(,.F.,460)
	aObjects := {}

	AAdd( aObjects, { 100 , 40 ,.T. ,.T. } )
	AAdd( aObjects, { 100 , 60 ,.T. ,.F. ,.T. } )
	AAdd( aObjects, { 100 , 30 ,.T. ,.T. ,.T. } )
	
	aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj	:= MsObjSize( aInfo, aObjects )
	
	aPosGet := MsObjGetPos( aSize[3]-aSize[1],310;
						   ,{{15,15,65,150,205}} )

	DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
	DEFINE MSDIALOG oDlg TITLE STR0017 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL //"Condicao de Pagamento"
	
	oDlg:lMaximized := .F.	

	oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],cAlias,nOpc ,,,,oDlg )	
	oPanel := TPanel():New(aPosObj[2,1],aPosObj[2,2],'',oDlg,oDlg:oFont, .T., .T.,, ,aPosObj[2,3],aPosObj[2,4],.T.,.T. )
	
	@  5,aPosGet[1,1] SAY STR0018 of oPanel PIXEL FONT oBold //"Simulacao "
	@ 15,10 to 16,400 Label "" of oPanel PIXEL
	@ 21,aPosGet[1,2] SAY STR0019 of oPanel PIXEL //"Valor Referencia "
	@ 20,aPosGet[1,3] MsGet nM2040Val Valid Positivo(nM2040Val) .And. Eval(bRefresh) of oPanel PIXEL SIZE 70,9 Picture "@E 999,999,999,999.99"
	@ 21,aPosGet[1,4] SAY STR0020 of oPanel PIXEL //"Data de Referencia "
	@ 20,aPosGet[1,5] MsGet dM2040Dat Valid Eval(bRefresh) of oPanel PIXEL SIZE 55,9
	@ 41,aPosGet[1,2] SAY STR0032 of oPanel PIXEL // Valor de IPI
	@ 40,aPosGet[1,3] MsGet nM2040IPI Valid Positivo(nM2040IPI) .And. Eval(bRefresh) of oPanel PIXEL SIZE 70,9 Picture "@E 999,999,999.99"
	@ 41,aPosGet[1,4] SAY STR0033 of oPanel PIXEL // Valor de ICMS Solid.
	@ 40,aPosGet[1,5] MsGet nM2040SOL Valid Positivo(nM2040SOL) .And. Eval(bRefresh) of oPanel PIXEL SIZE 70,9 Picture "@E 999,999,999.99"
	 
	oPanel2 := TPanel():New(aPosObj[3,1],aPosObj[3,2],'',oDlg,oDlg:oFont, .T., .T.,, ,aPosObj[3,3],aPosObj[3,4],.T.,.T. )
	oList := TWBrowse():New( aPosObj[3,1] ,aPosObj[3,2] ,(aPosObj[3,4])-10,(aPosObj[3,3])-40,,{STR0021,STR0022,STR0023},{35,35,40},oPanel2,,,,,,,,,,,,.F.,,.T.,,.F.) //"Parcela"###"Data"###"Valor"
	oList:SetArray(aList)
	oList:bLine := {|| {aList[oList:nAT][1],aList[oList:nAT][2],Transform(aList[oList:nAT][3],"@E 999,999,999,999.99") } }
	oList:Align := CONTROL_ALIGN_ALLCLIENT
	
	ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{|| If(oMsmGet:ChkRequired(),(lOk:=.T.,oDlg:End()),lOk:=.F.) },{|| oDlg:End()}) ,If(!l040Inclui,Eval(bRefresh),Nil) ,oMsmget:oBox:Align := CONTROL_ALIGN_TOP ,oPanel:Align := CONTROL_ALIGN_ALLCLIENT ,oPanel2:Align := CONTROL_ALIGN_BOTTOM)
	
	If (l040Inclui .Or. l040Altera .Or. l040Deleta ).And. lOk
		If !empty(aList[1,1]) // Verifica se pelo menos uma parcela foi montada
			Begin Transaction
			If !l040Deleta
				If l040Altera
					RecLock("SE6",.F.)
				Else
					RecLock("SE6",.T.)			
				EndIf                 				
				For nx := 1 TO FCount()
					FieldPut(nx,M->&(EVAL(bCampo,nx)))
				Next nx              
				SE6->E6_FILIAL := xFilial("SE6")
				MsUnlock()
				
				// Excuta a integração da Condição de Pagamento com o Mobilidade(UMov.me) 
				If (FieldPos("E6_UMOVME") > 0 .And. E6_UMOVME == "1" .And. Empty(E6_MSEXP)) .Or.;
				   (FieldPos("E6_IPDV") > 0 .And. E6_IPDV == "1")
				   //
					Sm010Integra("SE6", {Recno()}, GetMV("MV_UMOVMAN"))
				EndIf
			Else
				nRecno  := Recno()
				lUMovMe := (E6_UMOVME == "1")
				 
				RecLock("SE6",.F.,.T.)
				dbDelete()
				MsUnlock()
				
				// Excuta a integração da Condição de Pagamento com o Mobilidade(UMov.me) 
				If FieldPos("E6_UMOVME") > 0 .And. lUMovMe
					Sm010Integra("SE6", {nRecno}, GetMV("MV_UMOVMAN"))
				EndIf
			EndIf
			End Transaction
		Else
			HELP(2,"M2A040CNV",STR0003,STR0004)
		EndIf
	EndIf
EndIf
		
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A2040Cond ³ Autor ³ Marcelo Pimentel      ³ Data ³ 16/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa a Validacao da Condicao de Pagamento               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A2040Cond()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A2040Cond()
Local lRet		:= .T.
Local nNumEl	:= 0

If !A2040CndEr( M->E6_TIPO,M->E6_COND,@nNumEl )
	Help(2,"A2040TIPO",STR0003,STR0004) //"A descrição da Cond. Pagto, deve ser preenchido somente com valores numéricos separados por vírgulas."###"Preencha a descrição de pagamento corretamente."
	lRet := .F.
Else
	If M->E6_TIPO == "1" .And. nNumEl < 01
		Help(2,"A2040TIP1",STR0005) //"A descrição da condição do tipo 1, deve conter no mínimo um valor numérico. Ou vários separados por vírgulas."
		lRet := .F.
	ElseIf M->E6_TIPO == "2" .And. nNumEl # 01
		Help(2,"A2040TIP2",STR0006) //"A descrição da condição do tipo 2, deve conter um único valor numérico."
		lRet := .F.
	ElseIf M->E6_TIPO == "3" .And. nNumEl < 03
		Help(2,"A2040TIP3",STR0007) //"A descrição da condição do tipo 3, deve conter no mínimo, três valores numéricos separados por vírgulas."
		lRet := .F.
	ElseIf M->E6_TIPO == "4" .And. nNumEl # 03
		Help(2,"A2040TIP4",STR0008) //"A descrição da condição do tipo 4, deve conter três valores numéricos, separados por vírgulas."
		lRet := .F.
	ElseIf M->E6_TIPO == "5" .And. nNumEl # 03
		Help(2,"A2040TIP5",STR0009) //"A descrição da condição do tipo 5, deve conter três valores numéricos, separados por vírgulas."
		lRet := .F.
	ElseIf M->E6_TIPO == "6" .And. nNumEl # 04
		Help(2,"A2040TIP6",STR0010) //"A descrição da condição do tipo 6, deve conter quatro valores numéricos, separados por vírgulas."
		lRet := .F.
	ElseIf M->E6_TIPO == "7" .And. nNumEl # 13
		Help(2,"A2040TIP7",STR0011) //"A descrição da condição do tipo 7, deve conter treze valores numéricos, separados por vírgulas."
		lRet := .F.
	EndIf
EndIf
Return( lRet )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A2040CndEr³ Autor ³ Marcelo Pimentel      ³ Data ³ 16/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ VerIfica o Tipo e  Condicao Digitados.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A2040CndEr( ExpC1,ExpC2,@ExpN1 )             			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna .T. se Erro Ocorreu e .F. se Ok              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Tipo da Condicao de Pagamento                	  ³±±
±±³      	 ³ ExpC2 - Condicao da Condicao de Pagamento                  ³±±
±±³      	 ³ ExpN1 - Variavel Por Referencia que Sera Preenchida com    ³±±
±±³      	 ³      o Numero de Itens Dentro do Campo Condicao.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A2040CndEr( cTipo,cCondicao,nNumEl )
Local lRet		:= .F.
Local nCnt01	:= 0
Local cLetra	:= ""
Local aNumEl	:= { "" }

If (At( cTipo,"1234567" ) # 0) .And. !Empty( (cCondicao := AllTrim( cCondicao )) )
	If (Left( cCondicao,1 ) $ "1234567890")
		lRet := .T.
		For nCnt01 := 1 To Len( cCondicao )
			If IsDigit( (cLetra := SubStr( cCondicao,nCnt01,1 )) )
				aNumEl[ Len( aNumEl ) ] += cLetra
			ElseIf cLetra == ","
				AAdd( aNumEl,"" )
			Else
				lRet := .F.
				Exit
			EndIf
		Next
	EndIf
EndIf

nNumEl := (Len( aNumEl )-If( Empty( ATail( aNumEl ) ),1,0 ))
Return( lRet )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A040Refresh³ Autor ³ Edson Maricate       ³ Data ³27/03/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o refresh na pasta de simulacoes.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040Refresh(oList,aList,nValor,dDataRef,nIPI,nSolid)

Local aVenc
Local nTotDup	:= 0
Local nX		:= 0          
Local lRet := .T.

aList := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a descricao do tipo da condicao de Pagto     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ReadVar() == "M->E6_TIPO"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa o conteudo da Cond.Pagto, na mudanca do tipo da Cond.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpCond != M->E6_TIPO
		M->E6_COND	:= Space(FieldDic("E6_COND",SD_FSIZE,"SE6"))
		cTpCond		:= M->E6_TIPO
	EndIf
	
	Do Case
		Case M->E6_TIPO == "1"
			M->E6_DESCTP	:= STR0031 //"Informe o deslocamento em dias a partir da Data Base. Ex.:00,30 - 1a. parc. à vista - 2a. parc. 30 dias."
		Case M->E6_TIPO == "2"
			M->E6_DESCTP	:= STR0025 //"Intervalo entre a primeira x multiplicador(7), nr. de dupl. e intervalo de dias entre duplicatas.: Ex.341"
		Case M->E6_TIPO == "3"
			M->E6_DESCTP	:= STR0026 //"Parcelas fixas com intervalos e dias de pagamentos padronizados. Ex.: 3,42,7,14,21,28"
		Case M->E6_TIPO == "4"
			M->E6_DESCTP	:= STR0027 //"Parcelas fixas com intervalos de dias, com vencimento fixo pelo dia da semana. Ex.: 4,17,2"
		Case M->E6_TIPO == "5"
			M->E6_DESCTP	:= STR0028 //"Informe a carência, nr. de parcelas e intervalos entre as parcelas. Ex.: 10,12,30"
		Case M->E6_TIPO == "6"
			M->E6_DESCTP	:= STR0029 //"Parcelas com intervalos de dias até o pagto com intervalos entre as parcelas. Ex.:6,15,4,30"
		Case M->E6_TIPO == "7"
			M->E6_DESCTP	:= STR0030 //"Dias fixos de vencto. mês a mês. Ex.:03,05,10,15,20,25,30,05,10,15,20,25,30."
	EndCase		
EndIf

If !Empty(M->E6_COND) .And. !Empty(M->E6_TIPO) 
	aVenc	:= 	Condicao(nValor,M->E6_CODCND,nIPI,dDataRef,nSolid,,{M->E6_CODCND,M->E6_COND,M->E6_TIPO,M->E6_DDD})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se condicao de pagamento e' valida          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aVenc)==0
		aVenc:={{Ctod("  /  /  "),0}}
		lRet := .F.
	EndIf	
	cParcela:= IIF(Len(aVenc)>=1,"01","  ")
	aRet := {}
	For nX := 1 To Len(aVenc)
		If nX == Len(aVenc)
			aADD(aList,{cParcela,aVenc[nX][1],NoRound(nValor-nTotDup,2)})
		Else
			aADD(aList,{cParcela,aVenc[nX][1],aVenc[nX][2]})
			nTotDup += aVenc[nx][2]
		EndIf
		cParcela := IIF(cParcela=="  ","01",SmParcela(cParcela))
	Next nX
	oList:SetArray(aRet)
	oList:bLine := {|| M2M040Line(oList,aRet) }
	oList:Refresh()
Else
	aList	:= {{"",CTOD("  /  /  "),0}}
EndIf	

oList:SetArray(aList)
oList:bLine := {|| {aList[oList:nAT][1],aList[oList:nAT][2],Transform(aList[oList:nAT][3],"@E 999,999,999,999.99") } }
oList:Refresh()

Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A040UMOV()
Atualiza campo flag do UMov.me

@author Wilson Jorge Tedokon
@since 09/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A040UMOV(cMob)
Local nI         := 0
Local nRecno     := 0
Local aRecno     := {}
Local aArea      := GetArea()
Local oTH        := TableHash():New("SE6")
Local aPergs     := 	{;
							"CODCND" ;
						}
Local aCondPag  := oTH:DoFilter(aPergs, GetCols(),, 1 ;
						, cFilAnt+FunName()+"CondPag" ;
						, "Selecione as Condições de Pagamento")
Local oActions
Default cMob       := ""

IF Len(aCondPag) > 0
	If Empty(cMob)
		oActions   := SmActions():New("Mobilidade")
		oActions:AddAction("Ativar para uso na mobilidade", {|| cMob := "1" })
		oActions:AddAction("Inativar o uso na mobilidade", {|| cMob := "2"})
		oActions:Execute("Agora escolha a ação que será tomada nos registros selecionados. Você pode ativar eles na mobilidade, fazendo-os ficar disponíveis para lançamento de orçamentos no celular, ou inativá-las")
	EndIf

	If !Empty(cMob)

		For nI := 1 to Len(aCondPag)
			nRecno := aTail(aCondPag[nI])
			aAdd(aRecno, nRecno)
			SE6->(DbGoto(nRecno))
			//Se ambos forem iguais a um ou ambos diferentes de um, é necessário alterar o registros
			If cMob != "2" .Or. E6_UMOVME == "1"
				RecLock("SE6")
				SE6->E6_UMOVME := "1"
				SE6->E6_UMOVATV := cMob
				SE6->(MsUnLock())
			EndIf
		Next nI
	EndIf
EndIf

// Excuta a integração de Produtos com o Mobilidade(UMov.me)
If Len(aRecno) > 0
	Sm010Integra("SE6", aRecno, GetMV("MV_UMOVMAN"))
EndIf

RestArea( aArea )

Return

/*/{Protheus.doc} GetCols
Retorna as colunas exibidas nas pesquisas de título a receber deste prw
	
@author Wilson Jorge Tedokon
@since 09/07/2014
@version 1.0
		
@return array, Colunas a exibir para os títulos
/*/
Static Function GetCols()

Return 	{;
				"CODCND"		;
				,"DESCRI"	;
				,{"Registro", "Recno()", "", {0,0}} ; //cField, cValue, cTitle, cPicture, aTamanho
			}
			

/*/{Protheus.doc} SmPDV
Identifica se a empresa possui integração com o PDV para apresentação do campo E1_CONDPDV
	
@author Janaina de Jesus
@since 17/12/2014
@version 1.0
		
@return array, Colunas a exibir para os títulos
/*/
Function SmPDV()
Local lRet := (Type("cFilAnt") == "C" .And. !Empty(cFilAnt)) //verifica filial ativa
Local cEntidade  := ""
Local cToken     := ""
Local cMensagem  := ""

If lRet .And. !( Sm520IToken(@cEntidade, @cToken, @cMensagem) )
       lRet:= .F.
EndIf

Return lRet
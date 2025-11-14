#INCLUDE "CCTXFUN.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSGRAPHI.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³CCTSelGrp ³ Autor ³ Fabio Rogerio Pereira ³ Data ³ 23/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Selecionar grupo orgao para calcular % correcao do produto  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CCTSelGrp() 											      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 											  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTSelGrp()
Local cTitulo := ""
Local cRet    := ""
Local cCampo  := ""
Local aArea   := GetArea()
Local aGrupos := {}
Local aStrut  := {}
Local nCpoDesc:= ""
Local nCpoCod := ""
Local cAlias  := ParamIxb[1]
Local cTabela := ParamIxb[2]
Local nTam    := ParamIxb[3]

ChkTemplate("CCT")

DEFAULT cAlias := ""
DEFAULT cTabela:= ""
DEFAULT nTam   := 1

cCampo  := Alltrim(ReadVar())

If !Empty(cAlias)
	cTitulo := Posicione("SX2",1,cAlias,"X2Nome()")
	aStrut  := &(cAlias+"->(dbStruct())")	
	nCpoCod := aScan(aStrut,{|x| SubStr(x[1],AT("_",x[1]) + 1,Len(x[1])) $ "COD/CODIGO/NUM/PROJET/ORCAME/TAREFA/GRUPO/" })
	nCpoDesc:= aScan(aStrut,{|x| SubStr(x[1],AT("_",x[1]) + 1,Len(x[1])) $ "DESC/DESCRI/NOME/" })
	nTam    := TamSX3(FieldName(nCpoCod))[1]

	If (nCpoCod > 0) .And. (nCpoDesc > 0)
		dbSelectArea(cAlias)
		dbSetOrder(1)
		If MsSeek(xFilial(cAlias))
			While !Eof()
			
	    	    Aadd(aGrupos,{AllTrim(FieldGet(nCpoDesc)),FieldGet(nCpoCod)})
				dbSkip()
			End
		Endif
    EndIf
ElseIf !Empty(cTabela)
	cTitulo := Posicione("SX5",1,xFilial("SX5") + "00" + cTabela,"X5Descri()")
	
	dbSelectArea("SX5")
	dbSetOrder(1)
	If MsSeek(xFilial("SX5")+cTabela)
		While !Eof() .And. (SX5->X5_TABELA == cTabela)
	        Aadd(aGrupos,{AllTrim(X5Descri()),Left(SX5->X5_CHAVE,nTam)})
			dbSkip()
		End
	Endif
EndIf
	
If (Len(aGrupos) > 0)
	cRet   := CCTOpcoes(cTitulo,aGrupos,nTam,&cCampo,.T.)
	&cCampo:= cRet
EndIf

RestArea(aArea)
Return(.T.)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTOpcoes ³ Autor ³Fabio Rogerio Pereira  ³ Data ³22/08/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Selecionar Opcoes dentro de um Achoice                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCTOpcoes													  												³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ <Vide Parametros Formais>								  								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CCTOpcoes(	cTitulo,aOpcoes,nTam,cVarRet,lMultSelect)

Local aSize         := MsAdvSize( .T., .T., 400 )
Local aInfo         := {}						
Local aObjects      := {}						
Local aPosObj       := {}						
Local aListBox		:= {}
Local cRet			:= Space(Len(cVarRet))
Local nOpca			:= 0
Local nFor			:= 0
Local oOk			:= LoadBitmap( GetResources(), "LBOK" )
Local oNo			:= LoadBitmap( GetResources(), "LBNO" )
Local bMarcaTudo    := {|x| x[1]:= .T.}
Local bDesmarcaTudo := {|x| x[1]:= .F.}
Local bInverte      := {|x| x[1]:= !x[1]}
Local oDlg
Local oListbox
Local oBtnMarcTod
Local oBtnDesmTod
Local oBtnInverte

DEFAULT cTitulo    := cCadastro
DEFAULT aOpcoes	   := {}
DEFAULT lMultSelect:= .T.

For nFor := 1 To Len(aOpcoes)
	aAdd( aListBox , { .F. ,aOpcoes[nFor,1] } )

	If ( aOpcoes[nFor,2] $ cVarRet )
		aListBox[Len(aListBox),1] := .T.
	EndIf
Next


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Divide a tela entre os objetos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aObjects, { 100, 80, .T., .T.} )
AAdd( aObjects, { 100, 20, .T., .T.} )
	
aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
aPosObj  := MsObjSize( aInfo, aObjects, .T., .F. )

DEFINE MSDIALOG oDlg TITLE OemToAnsi( STR0001 ) FROM aSize[7],0 TO aSize[6],aSize[5] OF GetWndDefault() PIXEL //"Escolha Padr”es"

	@ aPosObj[1,1],aPosObj[1,2] LISTBOX oListBox FIELDS HEADER "" , OemToAnsi(cTitulo)  SIZE aPosObj[1,4],aPosObj[1,3];
		ON DBLCLICK (aListBox[oListBox:nAt,1]:= !aListBox[oListBox:nAt,1],oListBox:Refresh()) NOSCROLL PIXEL
	oListBox:SetArray(aListBox)
	oListBox:bLine := { || { IF(aListBox[oListBox:nAt,1],oOk,oNo),aListBox[oListBox:nAt,2] } }
    
	If lMultSelect
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Divide a tela entre os objetos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aObjects:= {}
		AAdd( aObjects, { 100, 100, .T., .T., .T.} )
		AAdd( aObjects, { 100, 100, .T., .T., .T.} )
		AAdd( aObjects, { 100, 100, .T., .T., .T.} )
			
		aInfo    := { aPosObj[2,2], aPosObj[2,1], aPosObj[2,4], aPosObj[2,3], 10, 10 }
		aPosObj  := MsObjSize( aInfo, aObjects, .T., .T. )
		
		@ aPosObj[1,1]+5,aPosObj[1,2] BUTTON oBtnMarcTod	PROMPT OemToAnsi( STR0002 )		SIZE aPosObj[1,3],aPosObj[1,4] OF oDlg	PIXEL ACTION (AEval(aListBox,bMarcaTudo),oListBox:Refresh()) //"Marca Todos"
		@ aPosObj[2,1]+5,aPosObj[2,2] BUTTON oBtnDesmTod	PROMPT OemToAnsi( STR0003 )	SIZE aPosObj[2,3],aPosObj[2,4] OF oDlg	PIXEL ACTION (AEval(aListBox,bDesmarcaTudo),oListBox:Refresh()) //"Desmarca Todos"
		@ aPosObj[3,1]+5,aPosObj[3,2] BUTTON oBtnInverte	PROMPT OemToAnsi( STR0004 ) 	SIZE aPosObj[3,3],aPosObj[3,4] OF oDlg	PIXEL ACTION (AEval(aListBox,bInverte),oListBox:Refresh()) //"Inverte Sele‡„o"
	EndIf

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg ,{||nOpca:= 1,oDlg:End()},{||nOpca:= 2,oDlg:End()})

If nOpca == 1
	cRet:= ""
    For nFor := 1 To Len( aListBox )
		cRet += IF( aListBox[nFor,1] , aOpcoes[nFor,2] + ";" , "" )
    Next nFor
EndIf

Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMSAF1BD  º Autor ³Fabio Rogerio Pereiraº Data ³  28/08/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de Entrada para a criacao de opcoes na tela de 	  	º±±
±±º          ³ orcamentos												  												º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*
User Function PMSAF1BD()
Local aButton:= {}

ChkTemplate("CCT")

//aAdd(aButton,{"Custos",{|| ExecTemplate("CCTANALISE",.F.,.F.,{"AF3"})}})

Return(aButton)
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMSAF8BD  º Autor ³Fabio Rogerio Pereiraº Data ³  28/08/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de Entrada para a criacao de opcoes na tela de 	  	º±±
±±º          ³ projetos 												  												º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*
User Function PMSAF8BD()
Local aButton:= {}

ChkTemplate("CCT")

//aAdd(aButton,{"Custos",{|| ExecTemplate("CCTANALISE",.F.,.F.,{"AFA"})}})

Return(aButton)                  
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTAnalise   º Autor ³Fabio Rogerio Pereiraº Data ³28/08/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Realiza a analise dos custos do orcamento/projeto		  		º±±
±±º          ³ 															  														º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CCTAnalise()
Local cAliasPrd:= IIf(Type("ParamIxb[1]") == "U","AFA",ParamIxb[1])
Local aArea    := GetArea()
Local aSize    := MsAdvSize(,,400)
Local aObjects := {} 
Local aInfo    := {} 
Local aPosObj1 := {} 
Local aPosObj2 := {} 
Local aTitles  := {"Grupos Orgao","Custos"} 
Local aPages   := {}
Local aGrupos  := {{"","",0}}
Local aTotais  := {{"","",0}}
Local aRet     := {}
Local aSerie   := {}
Local nI       := 0
Local nSerie1  := 0
Local nSerie2  := 0
Local nCor     := 0
Local oDlg
Local oFolder
Local oScroll
Local oPanel
Local oSay
Local oListGrupo
Local oListTotal
Local oGraphGrupo
Local oGraphTotal
Local aCores   := {	CLR_BLUE,;
					CLR_GREEN,;
					CLR_CYAN,;
					CLR_RED,;
					CLR_MAGENTA,;
					CLR_BROWN,;
					CLR_HGRAY,;
					CLR_LIGHTGRAY,;
					CLR_GRAY,;
					CLR_HBLUE,;
					CLR_HGREEN,;
					CLR_HCYAN,;
					CLR_HRED,;
					CLR_HMAGENTA,;
					CLR_YELLOW,;
					CLR_WHITE,;
					CLR_BLACK}
Local aButtons	:=	{}

ChkTemplate("CCT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula os valores dos grupos de orgao e os totais da tarefa.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistTemplate("CCTV"+cAliasPrd)
	aRet:= ExecTemplate("CCTV"+cAliasPrd)
	aGrupos:= aRet[1]
	aTotais:= aRet[2]	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os arrays dos valores.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Len(aGrupos) == 0)
	aAdd(aGrupos,{"","",0})
ElseIf (Len(aTotais) == 0)
	aAdd(aTotais,{"","",0})
EndIf

If ExistBlock("CCTANABTN")
	aButtons:= ExecBlock("CCTANABTN",.F.,.F.,{aGrupos, aTotais})
EndIf

aAdd( aObjects, { 100, 100 , .T., .T. } )
aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 2, 2 }
aPosObj1:= MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oDlg TITLE "Resumo dos Custos Previstos" From aSize[7],0 TO aSize[6],aSize[5] PIXEL
    	
	oFolder := TFolder():New(aPosObj1[1,1],aPosObj1[1,2],aTitles,aPages,oDlg,,,, .T., .T.,aPosObj1[1,4]-aPosObj1[1,2],aPosObj1[1,3]-aPosObj1[1,1])

	For nI := 1 to Len(oFolder:aDialogs)
		DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[ni]
	Next	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Divide a area para os panels.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aObjects:= {}
	AAdd( aObjects, { 100, 100 , .T., .T.} )
	AAdd( aObjects, { 100, 100 , .T., .T., .T.} )

	aInfo    := { 0, 0, aPosObj1[1,4]-2, aPosObj1[1,3]-25, 2, 2 }
	aPosObj2 := MsObjSize( aInfo, aObjects , .T., .F.)


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria os objetos para os dados do grupo do orgao licitador.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 0, 0 MSPANEL oPanel PROMPT "Grupos Orgao" OF oFolder:aDialogs[1] CENTER COLOR CLR_WHITE,CLR_BLUE SIZE aPosObj2[1,4]-2,10

	oListGrupo:= TWBrowse():New( aPosObj2[1,1]+10,aPosObj2[1,2],aPosObj2[1,4],aPosObj2[1,3],,{"Grupo","Valor"},,oFolder:aDialogs[1],,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oListGrupo:SetArray(aGrupos)
	oListGrupo:bLine := { || {	aGrupos[oListGrupo:nAT][2],;
							Transform(aGrupos[oListGrupo:nAT][3],PesqPict(cAliasPrd,cAliasPrd+"_CUSTD"))}}

	@ aPosObj2[2,1]+12,aPosObj2[2,2] MSGRAPHIC oGraphGrupo SIZE aPosObj2[2,3],aPosObj2[2,4]-5 OF oFolder:aDialogs[1]
	oGraphGrupo:SetMargins( 0, 10, 10,10 )
	oGraphGrupo:SetGradient( GDBOTTOMTOP, CLR_HGRAY, CLR_WHITE )
	oGraphGrupo:SetLegenProp( GRP_SCRRIGHT, CLR_WHITE, GRP_AUTO, GRP_FOOT)
	nSerie1:= oGraphGrupo:CreateSerie(4)

	nCor:= 0
	For nI:= 1 To Len(aGrupos)                                      
		nCor:= IIf(nCor >= Len(aCores),1,nCor+1)
		oGraphGrupo:Add(nSerie1,aGrupos[nI,3],aGrupos[nI,2],aCores[nCor])
	Next nI


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Divide a area para os listbox³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aObjects:= {}
	AAdd( aObjects, { 100, 100 , .T., .T.} )
	AAdd( aObjects, { 100, 100 , .T., .T., .T.} )

	aInfo   := { aInfo[1], aInfo[2], aInfo[3], aInfo[4], 2, 2 }
	aPosObj3:= MsObjSize( aInfo, aObjects , .T., .F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria os objetos para os dados dos totais .				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 0,0 MSPANEL oPanel PROMPT "Totais" OF oFolder:aDialogs[2] CENTER COLOR CLR_WHITE,CLR_RED SIZE aPosObj3[1,4]-2,10

	oListTotal:= TWBrowse():New( aPosObj3[1,1]+10,aPosObj3[1,2],aPosObj3[1,4],aPosObj3[1,3],,{"Descricao","Valor"},,oFolder:aDialogs[2],,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oListTotal:SetArray(aTotais)
	oListTotal:bLine := { || {	aTotais[oListTotal:nAT][2],;
								Transform(aTotais[oListTotal:nAT][3],PesqPict(cAliasPrd,cAliasPrd+"_CUSTD"))}}

	@ aPosObj3[2,1]+12,aPosObj3[2,2] MSGRAPHIC oGraphTotal SIZE aPosObj3[2,3],aPosObj3[2,4]-5 OF oFolder:aDialogs[2]
	oGraphTotal:SetMargins( 0, 10, 10,10 )
	oGraphTotal:SetGradient( GDBOTTOMTOP, CLR_HGRAY, CLR_WHITE )
	oGraphTotal:SetLegenProp( GRP_SCRRIGHT, CLR_WHITE, GRP_AUTO, GRP_FOOT)
	nSerie2:= oGraphTotal:CreateSerie(4)

	nCor:= 0
	For nI:= 1 To Len(aTotais)
		nCor:= IIf(nCor >= Len(aCores),1,nCor+1)
		oGraphTotal:Add(nSerie2,aTotais[nI,3],aTotais[nI,2],aCores[nCor])
	Next nI

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()},,aButtons)

RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTVAF3      º Autor ³Fabio Rogerio Pereiraº Data ³28/08/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Realiza a analise dos custos do orcamento				  				º±±
±±º          ³ 															  														º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTVAF3()
Local aArea     := GetArea()
Local aGrupos	:= {}
Local aTotais	:= {}
Local nPos      := 0
Local nUnit     := 0
Local nQuant    := 0
Local nValor    := 0
Local nTotEnc   := 0
Local nTotSemEnc:= 0
Local nTotComEnc:= 0
Local nTotComBDI:= 0
Local nBDITarefa:= 0
Local nPCod     := 0
Local nPQuant   := 0
Local nPCustd   := 0
Local nPValor   := 0
Local nPMoedaP  := 0
Local nPMoedaD  := 0
Local nPDMT     := 0
Local aColsPrd  := {}
Local aColsDes  := {}
Local aColsRec	:= {}      
Local nGet	    := 0
Local nX				:= 0
Local aHeaderPrd
Local aHeaderDes
Local aHeaderRec 
Local cTrunca
Local nDecCst	:= TamSX3("AF2_CUSTO")[2]


ChkTemplate("CCT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega todos os grupos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX5")
dbSetOrder(1)
If MsSeek(xFilial("SX5")+"I1")
	While !Eof() .And. (xFilial("SX5")+"I1" == SX5->X5_FILIAL+SX5->X5_TABELA)
	    If Len(AllTrim(SX5->X5_CHAVE))==1
			aAdd(aGrupos,{SX5->X5_CHAVE,AllTrim(X5DESCRI()),0})
		EndIf
		dbSkip()
	End
EndIf
aAdd(aGrupos,{"SEM","Sem Grupo",0})

If AF1->(FieldPos("AF1_TRUNCA")) > 0
	cTrunca:=AF1->AF1_TRUNCA
Else
	cTrunca:="1"
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se esta sendo chamado atraves de getdados ou nao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Type("aCols") == "A") .And. (Type("aHeader") == "A")
	nBDITarefa:= M->AF2_VALBDI
	nGet:= oFolder:nOption
	
	If nGet == 1 //getdados de produtos
		nPCod   := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_PRODUT"})
		nPQuant := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_QUANT"})
		nPCustd := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_CUSTD"})	
		nPMoedaP:= aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_MOEDA"})	
		nPGrOrga:= aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_GRORGA"})
		nPMoedaD:= aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AF4_MOEDA"})
		nPValor := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AF4_VALOR"})
		nPDMT   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AF4_DMT"})
		nPRRec   := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_RECURS"})
		nPRCod   := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_PRODUT"})
		nPRQuant := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_QUANT"})
		nPRCustd := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_CUSTD"})	
		nPRMoedaP:= aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_MOEDA"})	
		nPRGrOrga:= aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_GRORGA"})
		aColsPrd:= aClone(aCols)
		aColsDes:= aClone(aColsSV[2])
		aColsRec:= aClone(aColsSV[4])
		aHeaderPrd:= aClone(aHeader)
		aHeaderDes:= aClone(aHeaderSV[2])
		aHeaderRec:= aClone(aHeaderSV[4])

	ElseIf (nGet == 2) //Getdados de despesas
		nPValor := aScan(aHeader,{|x| AllTrim(x[2]) == "AF4_VALOR"})
		nPMoedaD:= aScan(aHeader,{|x| AllTrim(x[2]) == "AF4_MOEDA"})
		nPDMT   := aScan(aHeader,{|x| AllTrim(x[2]) == "AF4_DMT"})
		nPCod   := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_PRODUT"})
		nPMoedaP:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_MOEDA"})
		nPQuant := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_QUANT"})
		nPCustd := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_CUSTD"})	
		nPGrOrga:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_GRORGA"})
		nPRRec   := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_RECURS"})		
		nPRCod   := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_PRODUT"})
		nPRQuant := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_QUANT"})
		nPRCustd := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_CUSTD"})	
		nPRMoedaP:= aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_MOEDA"})	
		nPRGrOrga:= aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_GRORGA"})
		aColsPrd:= aClone(aColsSV[1])
		aColsDes:= aClone(aCols)
		aColsRec:= aClone(aColsSV[4])
		aHeaderPrd:= aClone(aHeaderSV[1])
		aHeaderDes:= aClone(aHeader)
		aHeaderRec:= aClone(aHeaderSV[4])


	ElseIf nGet == 4 //getdados de recursos 
		nPRRec   := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_RECURS"})	
		nPRCod   := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_PRODUT"})
		nPRQuant := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_QUANT"})
		nPRCustd := aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_CUSTD"})	
		nPRMoedaP:= aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_MOEDA"})	
		nPRGrOrga:= aScan(aHeader,{|x| AllTrim(x[2]) == "AF3_GRORGA"})
		nPCod   := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_PRODUT"})
		nPQuant := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_QUANT"})
		nPCustd := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_CUSTD"})	
		nPMoedaP:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_MOEDA"})	
		nPGrOrga:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_GRORGA"})
		nPMoedaD:= aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AF4_MOEDA"})
		nPValor := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AF4_VALOR"})
		nPDMT   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AF4_DMT"})
		aColsPrd:= aClone(aColsSV[1])
		aColsDes:= aClone(aColsSV[2])
		aColsRec:= aClone(aCols)
		aHeaderPrd:= aClone(aHeaderSV[1])
		aHeaderDes:= aClone(aHeaderSV[2])
		aHeaderRec:= aClone(aHeader)


	Else
		nPValor := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AF4_VALOR"})
		nPMoedaD:= aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AF4_MOEDA"})
		nPDMT   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AF4_DMT"})
		nPCod   := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_PRODUT"})
		nPMoedaP:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_MOEDA"})
		nPQuant := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_QUANT"})
		nPCustd := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_CUSTD"})	
		nPGrOrga:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AF3_GRORGA"})
		nPRRec   := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_RECURS"})		
		nPRCod   := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_PRODUT"})
		nPRQuant := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_QUANT"})
		nPRCustd := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_CUSTD"})	
		nPRMoedaP:= aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_MOEDA"})	
		nPRGrOrga:= aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AF3_GRORGA"})
		aColsPrd:= aClone(aColsSV[1])
		aColsDes:= aClone(aColsSV[2])
		aColsRec:= aClone(aColsSV[4])
		aHeaderPrd:= aClone(aHeaderSV[1])
		aHeaderDes:= aClone(aHeaderSV[2])
		aHeaderRec:= aClone(aHeaderSV[4])

	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo dos produtos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nPQuant > 0) .And. (nPCustd > 0)

		For nX:= 1 To Len(aColsPrd)
			If !aColsPrd[nX][Len(aColsPrd[nX])]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a quantidade do produto.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nQuant	:= PmsAF3Quant(AF1->AF1_ORCAME,M->AF2_TAREFA,aColsPrd[nX,nPCod],M->AF2_QUANT,aColsPrd[nX,nPQuant])

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calcula o custo horario.  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nUnit:= aColsPrd[nX,nPCustd]
   			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calcula os totais sem encargos e com encargos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nTotSemEnc+= xMoeda(PmsTrunca(cTrunca,(nUnit * nQuant),nDecCst,M->AF2_QUANT),,aColsPrd[nX,nPMoedaP],1,If(!Empty(AF1->AF1_DTCONV),AF1->AF1_DTCONV,Nil),4)
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Adiciona o valor do produto em seu grupo.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == Alltrim(aColsPrd[nX,nPGrOrga])})
				nPos:= IIf(nPos == 0, Len(aGrupos), nPos)
				aGrupos[nPos,3]+= xMoeda(PmsTrunca(cTrunca,(nUnit * nQuant),nDecCst,M->AF2_QUANT),,aColsPrd[nX,nPMoedaP],1,If(!Empty(AF1->AF1_DTCONV),AF1->AF1_DTCONV,Nil),4)
   			EndIf
		Next nX
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo das despesas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nPValor > 0)
		For nX:= 1 To Len(aColsDes)
			If !aColsDes[nX][Len(aColsDes[nX])]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o valor da despesa.     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nValor:= PmsAF4Valor(M->AF2_QUANT,aColsDes[nX,nPValor])

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calcula os totais sem encargos .				 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nTotSemEnc+= xMoeda(PmsTrunca(cTrunca,nValor,nDecCst,M->AF2_QUANT),,1,If(!Empty(AF1->AF1_DTCONV),AF1->AF1_DTCONV,Nil),4)
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Adiciona o valor do produto em seu grupo.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(aColsDes[nX,nPDMT])
					nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "F"})
				Else
					nPos:= Len(aGrupos)
				EndIf
					
				aGrupos[nPos,3]+= xMoeda(PmsTrunca(cTrunca,nValor,nDecCst,M->AF2_QUANT),,1,If(!Empty(AF1->AF1_DTCONV),AF1->AF1_DTCONV,Nil),4)
			EndIf
		Next nX
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo dos recursos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nPRQuant > 0) .And. (nPRCustd > 0)
		For nX:= 1 To Len(aColsRec)
			If !aColsRec[nX][Len(aColsRec[nX])]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a quantidade do produto.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nQuant	:= PmsAF3Quant(AF1->AF1_ORCAME,M->AF2_TAREFA,aColsRec[nX,nPRCod],M->AF2_QUANT,aColsRec[nX,nPRQuant],,,aColsRec[nX,nPRRec])

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calcula o custo horario.  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nUnit:= aColsRec[nX,nPRCustd]

  			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calcula os totais sem encargos e com encargos.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nTotSemEnc+= xMoeda(PmsTrunca(cTrunca,(nUnit * nQuant),nDecCst,M->AF2_QUANT),,aColsRec[nX,nPRMoedaP],1,If(!Empty(AF1->AF1_DTCONV),AF1->AF1_DTCONV,Nil),4)
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Adiciona o valor do produto em seu grupo.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == Alltrim(aColsRec[nX,nPRGrOrga])})
				nPos:= IIf(nPos == 0, Len(aGrupos), nPos)
				aGrupos[nPos,3]+= xMoeda(PmsTrunca(cTrunca,(nUnit * nQuant),nDecCst,M->AF2_QUANT),,aColsRec[nX,nPRMoedaP],1,If(!Empty(AF1->AF1_DTCONV),AF1->AF1_DTCONV,Nil),4)
   			EndIf
		Next nX
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o total de encargos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "B"})
If (nPos > 0)
	nTotEnc:= aGrupos[nPos,3] * AF1->AF1_ENCARG / 100
	aGrupos[nPos,3]	+= nTotEnc	
EndIf
nTotComEnc:= nTotSemEnc + nTotEnc
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Incrementa o BDI do Orcamento.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotComBDI:= nTotComEnc + nBDITarefa

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Armazena os totais.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aTotais,{"TOTSEMENC","Total Sem Encargos",nTotSemEnc})
aAdd(aTotais,{"TOTENC"   ,"Total De Encargos" ,nTotEnc})
aAdd(aTotais,{"TOTCOMENC","Total Com Encargos",nTotComEnc})
aAdd(aTotais,{"TOTCOMBDI","Total Com BDI"     ,nTotComBDI})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os arrays dos valores.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Len(aGrupos) == 0)
	aAdd(aGrupos,{"","",0})
EndIf

RestArea(aArea)

Return({aGrupos,aTotais})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTVAFA      º Autor ³Fabio Rogerio Pereiraº Data ³28/08/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Realiza a analise dos custos do projeto  				  				º±±
±±º          ³ 															  														º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTVAFA()
Local aArea     := GetArea()
Local aGrupos	:= {}
Local aTotais	:= {}
Local nPos      := 0
Local nUnit     := 0
Local nQuant    := 0
Local nValor    := 0
Local nTotEnc   := 0
Local nTotSemEnc:= 0
Local nTotComEnc:= 0
Local nTotComBDI:= 0
Local nBDITarefa:= 0
Local nPCod     := 0
Local nPQuant   := 0
Local nPCustd   := 0
Local nPValor   := 0
Local nPMoedaP  := 0
Local nPMoedaD  := 0
Local nPHrProd  := 0
Local nPHrImpr  := 0
Local nPCusPrd  := 0
Local nPCusImp  := 0
Local nPGrOrga  := 0
Local nPDMT	    := 0
Local nPDMTD    := 0
Local nPTipoD  := ""
Local aColsPrd  := {}
Local aColsDes  := {}
Local aColsRec	:= {}      
Local aColsIns  := {}
Local aColsSub  := {}
Local nGet	    := 0
Local nX		:= 0
Local cTrunca
Local aCusto 	:= {0,0,0,0,0}
Local aTX2M		:= {0,0,0,0,0}
Local lCompUnic := AF8ComAJT(AF8->AF8_PROJET)
Local cGrOrga
Local nCusto
Local nFerram
Local aAux
Local nProduc
Local nDecCst	:= TamSX3("AF9_CUSTO")[2]


ChkTemplate("CCT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega todos os grupos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX5")
dbSetOrder(1)
If MsSeek(xFilial("SX5")+"I1")
	While !Eof() .And. (xFilial("SX5")+"I1" == SX5->X5_FILIAL+SX5->X5_TABELA)
	    If Len(AllTrim(SX5->X5_CHAVE))==1
			aAdd(aGrupos,{SX5->X5_CHAVE,AllTrim(X5DESCRI()),0})
		EndIf
		dbSkip()
	End
EndIf
aAdd(aGrupos,{"SEM","Sem Grupo",0})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se esta sendo chamado atraves de getdados ou nao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Type("aCols") == "A") .And. (Type("aHeader") == "A")
	dbSelectArea("AF8")
	If AF8->(FieldPos("AF8_TRUNCA")) > 0
		dbSetOrder(1)
		If (MSseek(XFILIAL("AF8")+M->AF9_PROJET))
			cTrunca:=AF8->AF8_TRUNCA
		EndIf
	Else
		cTrunca:="1"
	EndIf

	dbSelectArea("AF9")
	If AF9->(FieldPos("AF9_TXMO2")) > 0
		aTX2M[1]:=1
		aTX2M[2]:=M->AF9_TXMO2
		aTX2M[3]:=M->AF9_TXMO3
		aTX2M[4]:=M->AF9_TXMO4
		aTX2M[5]:=M->AF9_TXMO5
	Else
		aTX2M[1]:=1
		aTX2M[2]:=0
		aTX2M[3]:=0
		aTX2M[4]:=0
		aTX2M[5]:=0
	EndIf

	nBDITarefa:= M->AF9_VALBDI
	nGet:= oFolder:nOption

	//
	// Se for uma tarefa de um projeto do padrão
	//
	If !lCompUnic
		If nGet == 1
			nPCod    := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_PRODUT"})
			nPQuant  := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_QUANT"})
			nPCustd  := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_CUSTD"})	
			nPMoedaP := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_MOEDA"})	
			nPGrOrga := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_GRORGA"})
			nPMoedaD := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_MOEDA"})
			nPValor  := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_VALOR"})
			nPDMTD   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_DMT"})
			nPRCod   := aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_PRODUT"})
			nPRRec   := aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_RECURS"})
			nPRQuant := aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_QUANT"})
			nPRCustd := aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_CUSTD"})	
			nPRMoedaP:= aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_MOEDA"})	
			nPRGrOrga:= aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_GRORGA"})
			aColsPrd := aClone(aCols)
			aColsDes := aClone(aColsSV[2])
			aColsRec := aClone(aColsSV[5])         
		ElseIf (nGet == 2) //Getdados de despesas
			nPCod    := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_PRODUT"})
			nPMoedaP := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_MOEDA"})
			nPQuant  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_QUANT"})
			nPCustd  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_CUSTD"})	
			nPGrOrga := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_GRORGA"})
			nPValor  := aScan(aHeader,{|x| AllTrim(x[2]) == "AFB_VALOR"})
			nPMoedaD := aScan(aHeader,{|x| AllTrim(x[2]) == "AFB_MOEDA"})
			nPDMTD   := aScan(aHeader,{|x| AllTrim(x[2]) == "AFB_DMT"})
			nPRCod   := aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_PRODUT"})
			nPRRec   := aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_RECURS"})
			nPRQuant := aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_QUANT"})
			nPRCustd := aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_CUSTD"})	
			nPRMoedaP:= aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_MOEDA"})	
			nPRGrOrga:= aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_GRORGA"})
			aColsPrd := aClone(aColsSV[1])
			aColsDes := aClone(aCols)
			aColsRec := aClone(aColsSV[5])
		ElseIf (nGet == 5) //Getdados de Recursos
			nPCod    := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_PRODUT"})
			nPMoedaP := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_MOEDA"})
			nPQuant  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_QUANT"})
			nPCustd  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_CUSTD"})	
			nPGrOrga := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_GRORGA"})
			nPMoedaD := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_MOEDA"})
			nPValor  := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_VALOR"})
			nPDMTD   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_DMT"})
			nPRCod   := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_PRODUT"})
			nPRRec   := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_RECURS"})
			nPRQuant := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_QUANT"})
			nPRCustd := aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_CUSTD"})	
			nPRMoedaP:= aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_MOEDA"})	
			nPRGrOrga:= aScan(aHeader,{|x| AllTrim(x[2]) == "AFA_GRORGA"})
			aColsPrd := aClone(aColsSV[1])
			aColsDes := aClone(aColsSV[2])
			aColsRec := aClone(aCols)
		Else
			nPCod    := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_PRODUT"})
			nPMoedaP := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_MOEDA"})
			nPQuant  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_QUANT"})
			nPCustd  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_CUSTD"})	
			nPGrOrga := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AFA_GRORGA"})
			nPMoedaD := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_MOEDA"})
			nPValor  := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_VALOR"})
			nPDMTD   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_DMT"})
			nPRCod   := aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_PRODUT"})
			nPRRec   := aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_RECURS"})
			nPRQuant := aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_QUANT"})
			nPRCustd := aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_CUSTD"})	
			nPRMoedaP:= aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_MOEDA"})	
			nPRGrOrga:= aScan(aHeaderSV[5],{|x| AllTrim(x[2]) == "AFA_GRORGA"})
			aColsPrd := aClone(aColsSV[1])
			aColsDes := aClone(aColsSV[2])
			aColsRec := aClone(aColsSV[5])
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o custo dos produtos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nPQuant > 0) .And. (nPCustd > 0)
			For nX:= 1 To Len(aColsPrd)
				If !aColsPrd[nX][Len(aColsPrd[nX])]
  				
					aCusto 	:= {0,0,0,0,0}
					nQuantAFA	:=  PmsAFAQuant(M->AF9_PROJET,M->AF9_REVISA,M->AF9_TAREFA,aColsPrd[nX,nPCod],M->AF9_QUANT,aColsPrd[nX,nPQuant],M->AF9_HDURAC,,"")
					PmsConvCus((aColsPrd[nX,nPCustd] * nQuantAFA),aColsPrd[nX,nPMoedaP],M->AF9_CNVPRV,M->AF9_DTCONV,M->AF9_START,M->AF9_FINISH,aCusto,aTX2M,cTrunca,M->AF9_QUANT)
	
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calcula os totais sem encargos e com encargos.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nTotSemEnc+= aCusto[1]
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Adiciona o valor do produto em seu grupo.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == Alltrim(aColsPrd[nX,nPGrOrga])})
					nPos:= IIf(nPos == 0, Len(aGrupos), nPos)
						aGrupos[nPos,3]+= aCusto[1]
	   			EndIf
			Next nX
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o custo das despesas.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nPValor > 0)
			For nX:= 1 To Len(aColsDes)
				If !aColsDes[nX][Len(aColsDes[nX])]
					aCusto 	:= {0,0,0,0,0}
					nValorAFB:= PmsAFBValor(M->AF9_QUANT,aColsDes[nX,nPValor])
					PmsConvCus(nValorAFB,aColsDes[nX,nPMoedaD],M->AF9_CNVPRV,M->AF9_DTCONV,M->AF9_START,M->AF9_FINISH,aCusto,aTX2M,cTrunca,M->AF9_QUANT)
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calcula os totais sem encargos .				    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nTotSemEnc+= aCusto[1]
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Adiciona o valor do produto em seu grupo.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !Empty(aColsDes[nX,nPDMTD])
						nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "F"})
					Else
						nPos:= Len(aGrupos)
					EndIf
						
					aGrupos[nPos,3]+= aCusto[1]
				EndIf
			Next nX
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o custo dos recursos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nPRQuant > 0) .And. (nPRCustd > 0)
			For nX:= 1 To Len(aColsRec)
				If !aColsRec[nX][Len(aColsRec[nX])]
	  			
					aCusto 	:= {0,0,0,0,0}
					nQuantAFA:= PmsAFAQuant(M->AF9_PROJET,M->AF9_REVISA,M->AF9_TAREFA,aColsRec[nX,nPRCod],M->AF9_QUANT,aColsRec[nX,nPRQuant],M->AF9_HDURAC,,aColsRec[nX,nPRRec])
					PmsConvCus((aColsRec[nX,nPRCustd] * nQuantAFA),aColsRec[nX,nPRMoedaP],M->AF9_CNVPRV,M->AF9_DTCONV,M->AF9_START,M->AF9_FINISH,aCusto,aTX2M,cTrunca,M->AF9_QUANT)
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calcula os totais sem encargos e com encargos.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nTotSemEnc+= aCusto[1]
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Adiciona o valor do produto em seu grupo.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == Alltrim(aColsRec[nX,nPRGrOrga])})
					nPos:= IIf(nPos == 0, Len(aGrupos), nPos)
					aGrupos[nPos,3]+= aCusto[1]
	   			EndIf
			Next nX
		EndIf

	Else
	    //
		// Se for uma tarefa de um projeto que utiliza composicao aux
	    //
		If nGet == 1
			nPCod    := aScan(aHeader,{|x| AllTrim(x[2]) == "AEL_INSUMO"})
			nPQuant  := aScan(aHeader,{|x| AllTrim(x[2]) == "AEL_QUANT"})
			nPCustd  := aScan(aHeader,{|x| AllTrim(x[2]) == "AEL_CUSTD"})
			nPMoedaP := aScan(aHeader,{|x| AllTrim(x[2]) == "AEL_MOEDA"})
			nPHrProd := aScan(aHeader,{|x| AllTrim(x[2]) == "AEL_HRPROD"})
			nPHrImpr := aScan(aHeader,{|x| AllTrim(x[2]) == "AEL_HRIMPR"})
			nPCusPrd := aScan(aHeader,{|x| AllTrim(x[2]) == "AEL_CUSPRD"})
			nPCusImp := aScan(aHeader,{|x| AllTrim(x[2]) == "AEL_CUSIMP"})
			nPGrOrga := aScan(aHeader,{|x| AllTrim(x[2]) == "AEL_GRORGA"})
			nPDMT	 := aScan(aHeader,{|x| AllTrim(x[2]) == "AEL_DMT"})
			nPMoedaD := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_MOEDA"})
			nPValor  := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_VALOR"})
			nPDMTD   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_DMT"})
			nPTipoD	 := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_TIPOD"})
			nPRCod   := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AEN_SUBCOM"})
			nPRQuant := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AEN_QUANT"})
			nPRCustd := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AEN_CUSTO"})	
			aColsIns := aClone(aCols)
			aColsDes := aClone(aColsSV[2])
			aColsSub := aClone(aColsSV[3]) 
		ElseIf (nGet == 2) //Getdados de despesas
			nPCod    := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_INSUMO"})
			nPQuant  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_QUANT"})
			nPCustd  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_CUSTD"})
			nPMoedaP := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_MOEDA"})
			nPHrProd := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_HRPROD"})
			nPHrImpr := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_HRIMPR"})
			nPCusPrd := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_CUSPRD"})
			nPCusImp := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_CUSIMP"})
			nPGrOrga := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_GRORGA"})
			nPDMT	 := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_DMT"})
			nPMoedaD := aScan(aHeader,{|x| AllTrim(x[2]) == "AFB_MOEDA"})
			nPValor  := aScan(aHeader,{|x| AllTrim(x[2]) == "AFB_VALOR"})
			nPDMTD   := aScan(aHeader,{|x| AllTrim(x[2]) == "AFB_DMT"})
			nPTipoD	 := aScan(aHeader,{|x| AllTrim(x[2]) == "AFB_TIPOD"})
			nPRCod   := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AEN_SUBCOM"})
			nPRQuant := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AEN_QUANT"})
			nPRCustd := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AEN_CUSTO"})	
			aColsIns := aClone(aColsSV[1])
			aColsDes := aClone(aCols)
			aColsSub := aClone(aColsSV[3]) 
		ElseIf (nGet == 3) //Getdados de Subcomposicoes
			nPCod    := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_INSUMO"})
			nPQuant  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_QUANT"})
			nPCustd  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_CUSTD"})
			nPMoedaP := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_MOEDA"})
			nPHrProd := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_HRPROD"})
			nPHrImpr := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_HRIMPR"})
			nPCusPrd := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_CUSPRD"})
			nPCusImp := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_CUSIMP"})
			nPGrOrga := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_GRORGA"})
			nPDMT	 := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_DMT"})
			nPMoedaD := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_MOEDA"})
			nPValor  := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_VALOR"})
			nPDMTD   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_DMT"})
			nPTipoD  := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_TIPOD"})
			nPRCod   := aScan(aHeader,{|x| AllTrim(x[2]) == "AEN_SUBCOM"})
			nPRQuant := aScan(aHeader,{|x| AllTrim(x[2]) == "AEN_QUANT"})
			nPRCustd := aScan(aHeader,{|x| AllTrim(x[2]) == "AEN_CUSTO"})	
			aColsIns := aClone(aColsSV[1])
			aColsDes := aClone(aColsSV[2])
			aColsSub := aClone(aCols) 
		Else
			nPCod    := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_INSUMO"})
			nPQuant  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_QUANT"})
			nPCustd  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_CUSTD"})
			nPMoedaP := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_MOEDA"})
			nPHrProd := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_HRPROD"})
			nPHrImpr := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_HRIMPR"})
			nPCusPrd := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_CUSPRD"})
			nPCusImp := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_CUSIMP"})
			nPGrOrga := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_GRORGA"})
			nPDMT	 := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AEL_DMT"})
			nPMoedaD := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_MOEDA"})
			nPValor  := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_VALOR"})
			nPDMTD   := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_DMT"})
			nPTipoD  := aScan(aHeaderSV[2],{|x| AllTrim(x[2]) == "AFB_TIPOD"})
			nPRCod   := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AEN_SUBCOM"})
			nPRQuant := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AEN_QUANT"})
			nPRCustd := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AEN_CUSTO"})	
			aColsIns := aClone(aColsSV[1])
			aColsDes := aClone(aColsSV[2])
			aColsSub := aClone(aColsSV[3]) 
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o custo dos insumos.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nPQuant > 0) .And. (nPCustd > 0)
			For nX:= 1 To Len(aColsIns)
				If !aColsIns[nX][Len(aColsIns[nX])]
  				
					cGrOrga := aColsIns[nX,nPGrOrga]

					Do Case
						Case cGrOrga == "A" //Equipamentos
							nCusto := ( aColsIns[nX,nPHrProd] * aColsIns[nX,nPCusPrd] ) + ( aColsIns[nX,nPHrImpr] * aColsIns[nX,nPCusImp] )
							nCusto := PMSTrunca(cTrunca, aColsIns[nX,nPQuant] * nCusto, nDecCst)
					
						Case cGrOrga == "B" //Mao de Obra
							nCusto := PMSTrunca(cTrunca, aColsIns[nX,nPQuant] * aColsIns[nX,nPCustD], nDecCst)

						Case cGrOrga == "E" .Or. Empty(cGrOrga)
							nCusto := PMSTrunca(cTrunca, aColsIns[nX,nPQuant] * aColsIns[nX,nPCustD], nDecCst)
						
						Case cGrOrga == "F" //Transporte
							nCusto := aColsIns[nX,nPQuant] * aColsIns[nX,nPCustD]
							// DMT
							If aColsIns[nX,nPDMT] > 0
								nCusto *= aColsIns[nX,nPDMT]
							Else
								nCusto := 0
							EndIf
							nCusto := PMSTrunca(cTrunca, nCusto, nDecCst)
					
						OtherWise
							nCusto := PMSTrunca(cTrunca, aColsIns[nX,nPQuant] * aColsIns[nX,nPCustD], nDecCst)
					EndCase

					aCusto 	:= {0,0,0,0,0}
					PmsConvCus(nCusto,aColsIns[nX,nPMoedaP],M->AF9_CNVPRV,M->AF9_DTCONV,M->AF9_START,M->AF9_FINISH,aCusto,aTX2M,cTrunca,1)

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Adiciona o valor do produto em seu grupo.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == Alltrim(aColsIns[nX,nPGrOrga])})
					nPos:= IIf(nPos == 0, Len(aGrupos), nPos)
					aGrupos[nPos,3]+= aCusto[1]
	   			EndIf
			Next nX
		EndIf
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o custo das despesas.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nPValor > 0)
			For nX:= 1 To Len(aColsDes)
				If !aColsDes[nX][Len(aColsDes[nX])]
					aCusto 	:= {0,0,0,0,0}

					nCusto := xMoeda( aColsDes[nX,nPValor], aColsDes[nX,nPMoedaD], 1, , nDecCst)

					PmsConvCus(nCusto,aColsDes[nX,nPMoedaD],M->AF9_CNVPRV,M->AF9_DTCONV,M->AF9_START,M->AF9_FINISH,aCusto,aTX2M,cTrunca,1)

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Adiciona o valor do produto em seu grupo.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aColsDes[nX,nPTipoD]="9999"
						nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "F"})
					Else
						nPos:= Len(aGrupos)
					EndIf
						
					aGrupos[nPos,3]+= aCusto[1]
				EndIf
			Next nX
		EndIf


		nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "B"})
		nPos:= IIf(nPos == 0, Len(aGrupos), nPos)

		If M->AF9_FERRAM > 0
			nFerram := aGrupos[nPos,3] * M->AF9_FERRAM / 100
		Else
			nFerram := 0
		EndIf
		nFerram := Round( nFerram, nDecCst )

		If M->AF9_TIPO == "1" //Unitario
			nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "A"})
			aGrupos[nPos,3] += nFerram
		Else
			If "E" $ PmsTPPrdE( M->AF9_TPPRDE )
				nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "A"})
				aGrupos[nPos,3] += nFerram
				nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "A"})
				If nPos > 0
					aGrupos[nPos,3] /= M->AF9_PRODUC
				EndIf
				nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "B"})
				If nPos > 0
					aGrupos[nPos,3] /= M->AF9_PRODUC
				EndIf
				nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "E"})
				If nPos > 0
					aGrupos[nPos,3] /= M->AF9_PRODUC
				EndIf
				nPos:= Len(aGrupos)
				aGrupos[nPos,3] /= M->AF9_PRODUC
			Else
				nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "A"})
				If nPos > 0
					aGrupos[nPos,3] /= M->AF9_PRODUC
				EndIf
				nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "B"})
				If nPos > 0
					aGrupos[nPos,3] /= M->AF9_PRODUC
				EndIf
				nFerram /= M->AF9_PRODUC
				nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "A"})
				aGrupos[nPos,3] += nFerram
			EndIf
		EndIf
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o custo das subcomposicoes ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If M->AF9_TIPO <> "1" .And. "E" $ PmsTPPrdE( M->AF9_TPPRDE )
			nProduc := M->AF9_PRODUC
		Else
			nProduc := 1
		EndIf
		If (nPRQuant > 0) .And. (nPRCustd > 0)
			For nX:= 1 To Len(aColsSub)
				If !aColsSub[nX][Len(aColsSub[nX])]
	  			
					aAux:=CCTVAEN(,,aColsSub[nX,nPRCod], aColsSub[nX,nPRQuant]/nProduc, aTX2M, cTrunca, aGrupos)
					For nPos := 1 to Len(aGrupos)
						aGrupos[nPos,3] += aAux[nPos,3]
					Next
	
				EndIf
			Next nX

		EndIf

		nTotSemEnc:=0
		For nPos := 1 to Len(aGrupos)
			aGrupos[nPos,3] := pmsTrunca( "2", aGrupos[nPos,3], nDecCst )
			If GetMV( "MV_PMSCUST" ) == "2"
				aGrupos[nPos,3] := pmsTrunca( "2", ( aGrupos[nPos,3] * M->AF9_QUANT ), nDecCst )
			EndIf
			nTotSemEnc += aGrupos[nPos,3]
		Next

	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Calcula o total de encargos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPos:= aScan(aGrupos,{|x| AllTrim(x[1]) == "B"})
If (nPos > 0)
	nTotEnc:= aGrupos[nPos,3] * AF8->AF8_ENCARG / 100
	aGrupos[nPos,3]	+= nTotEnc	
EndIf
nTotComEnc:= nTotSemEnc + nTotEnc
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Incrementa o BDI do Orcamento.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotComBDI:= nTotComEnc + nBDITarefa

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Armazena os totais.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aTotais,{"TOTSEMENC","Total Sem Encargos",nTotSemEnc})
aAdd(aTotais,{"TOTENC"   ,"Total De Encargos" ,nTotEnc})
aAdd(aTotais,{"TOTCOMENC","Total Com Encargos",nTotComEnc})
aAdd(aTotais,{"TOTCOMBDI","Total Com BDI"     ,nTotComBDI})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os arrays dos valores.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Len(aGrupos) == 0)
	aAdd(aGrupos,{"","",0})
EndIf

RestArea(aArea)

Return({aGrupos,aTotais})


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTVAEN      º Autor ³Marcelo Akama        º Data ³06/05/09 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Realiza a analise dos custos da subcomposicao do projeto	  º±±
±±º          ³ 															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CCTVAEN(cProjeto, cRevisa, cCompun, nQtd, aTX, cTrunca, aGrupos)
Local aArea     := GetArea()
Local aCusto 	:= {0,0,0,0,0}
Local aAreaAJT	:= AJT->(GetArea())
Local aAreaAEG	:= AEG->(GetArea())
Local aAreaAJZ	:= AJZ->(GetArea())
Local aAreaAJU	:= {}
Local aAreaAJV	:= {}
Local aAreaAJX	:= {}
Local aAreaAJY	:= {}
Local aAreaAEH	:= {}
Local aAreaAEI	:= {}
Local aAreaAEJ	:= {}
Local nMoeda
Local nValor
Local nCusto
Local nFerram
Local nPos
Local nDecCst	:= TamSX3("AJZ_CUSTD")[2]
Local aRet
Local aAux
Local nProdun

DEFAULT cProjeto   := AF8->AF8_PROJET
DEFAULT cRevisa    := AF8->AF8_REVISA
DEFAULT cCompun    := AEN->AEN_SUBCOM
DEFAULT nQtd	   := 1
DEFAULT aTX		   := {0,0,0,0,0}
DEFAULT aGrupos	   := {,,}

aRet := aclone(aGrupos)
For nPos := 1 to len(aRet)
	aRet[nPos,3] := 0
Next nPos

// composicao aux
dbSelectArea("AEG")
dbSetOrder(1)
dbSelectArea("AJT")
dbSetOrder(2)
If AJT->(DbSeek( xFilial("AJT") + cProjeto + cRevisa + cCompun ) )

	aAreaAJU := AJU->(GetArea())
	aAreaAJV := AJV->(GetArea())
	aAreaAJX := AJX->(GetArea())
	aAreaAJY := AJY->(GetArea())
	
	// Insumos da composicao aux
	dbSelectArea("AJZ")
	dbSetOrder(1) //AJZ_FILIAL+AJZ_INSUMO
	dbSelectArea("AJY")
	dbSetOrder(1) //AJY_FILIAL+AJY_PROJET+AJY_REVISA+AJY_INSUMO
	dbSelectArea("AJU")
	dbSetOrder(2) //AJU_FILIAL+AJU_PROJET+AJU_REVISA+AJU_COMPUN
	MsSeek(xFilial("AJU") + cProjeto + cRevisa + AJT->AJT_COMPUN)
	While !AJU->(Eof()) .and. AJU->AJU_FILIAL+AJU->AJU_PROJET+AJU->AJU_REVISA+AJU->AJU_COMPUN==;
			xFilial("AJU") + cProjeto + cRevisa + AJT->AJT_COMPUN
		If AJY->(dbSeek(xFilial("AJY") + cProjeto + cRevisa + AJU->AJU_INSUMO))
			If AJZ->(dbSeek(xFilial("AJZ") + AJU->AJU_INSUMO))
				nMoeda := val(AJZ->AJZ_MCUSTD)
			Else
				nMoeda := 1
			EndIf

			Do Case
				Case AJU->AJU_GRORGA == "A" //Equipamentos
					nCusto := ( AJU->AJU_HRPROD * AJY->AJY_CUSTD ) + ( AJU->AJU_HRIMPR * AJY->AJY_CUSTIM )
					nCusto := PMSTrunca(cTrunca, AJU->AJU_QUANT * nCusto, nDecCst)
					
				Case AJU->AJU_GRORGA == "B" //Mao de Obra
					nCusto := PMSTrunca(cTrunca, AJU->AJU_QUANT * AJY->AJY_CUSTD, nDecCst)

				Case AJU->AJU_GRORGA == "E" .Or. Empty(AJU->AJU_GRORGA)
					nCusto := PMSTrunca(cTrunca, AJU->AJU_QUANT * AJY->AJY_CUSTD, nDecCst)
						
				Case AJU->AJU_GRORGA == "F" //Transporte
					nCusto := AJU->AJU_QUANT * AJY->AJY_CUSTD
					// DMT
					If AJU->AJU_DMT > 0
						nCusto *= AJU->AJU_DMT
					Else
						nCusto := 0
					EndIf
					nCusto := PMSTrunca(cTrunca, nCusto, nDecCst)
					
				OtherWise
					nCusto := PMSTrunca(cTrunca, AJU->AJU_QUANT * AJY->AJY_CUSTD, nDecCst)
			EndCase

			aCusto 	:= {0,0,0,0,0}
			PmsConvCus(nCusto, nMoeda, M->AF9_CNVPRV, M->AF9_DTCONV, M->AF9_START, M->AF9_FINISH, aCusto, aTX, cTrunca, 1)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Adiciona o valor do produto em seu grupo.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == Alltrim(AJY->AJY_GRORGA)})
			nPos:= IIf(nPos == 0, Len(aRet), nPos)
			aRet[nPos,3]+= aCusto[1]
		EndIf
		AJU->(dbSkip())
	EndDo
		
	// despesas da composicao aux
	dbSelectArea("AJV")
	dbSetOrder(2) //AJV_FILIAL+AJV_PROJET+AJV_REVISA+AJV_COMPUN
	MsSeek(xFilial() + cProjeto + cRevisa + AJT->AJT_COMPUN)
	While !AJV->(Eof()) .and. AJV->AJV_FILIAL+AJV->AJV_PROJET+AJV->AJV_REVISA+AJV->AJV_COMPUN==;
			xFilial("AJV") + cProjeto + cRevisa + AJT->AJT_COMPUN
			
		nCusto := xMoeda( AJV->AJV_VALOR, AJV->AJV_MOEDA, 1, , nDecCst)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona o valor do produto em seu grupo.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AJV->AJV_TIPOD="9999"
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "F"})
		Else
			nPos:= Len(aRet)
		EndIf
						
		aRet[nPos,3]+= nCusto
		
		AJV->(dbSkip())
	EndDo

	nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "B"})
	nPos:= IIf(nPos == 0, Len(aRet), nPos)

	If AJT->AJT_FERRAM > 0
		nFerram := aRet[nPos,3] * AJT->AJT_FERRAM / 100
	Else
		nFerram := 0
	EndIf
	nFerram := Round( nFerram, nDecCst )

	If AJT->AJT_TIPO == "1" //Unitario
		nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "A"})
		aRet[nPos,3] += nFerram
	Else
		If "E" $ PmsTPPrdE( AJT->AJT_TPPRDE )
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "A"})
			aRet[nPos,3] += nFerram
			If nPos > 0
				aRet[nPos,3] /= AJT->AJT_PRODUC
			EndIf
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "B"})
			If nPos > 0
				aRet[nPos,3] /= AJT->AJT_PRODUC
			EndIf
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "E"})
			If nPos > 0
				aRet[nPos,3] /= AJT->AJT_PRODUC
			EndIf
			nPos:= Len(aRet)
			aRet[nPos,3] /= AJT->AJT_PRODUC
		Else
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "A"})
			If nPos > 0
				aRet[nPos,3] /= AJT->AJT_PRODUC
			EndIf
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "B"})
			If nPos > 0
				aRet[nPos,3] /= AJT->AJT_PRODUC
			EndIf
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "A"})
			nFerram /= AJT->AJT_PRODUC
			aRet[nPos,3] += nFerram
		EndIf
	EndIf


	// subcomposicao da composicao aux
	If AJT->AJT_TIPO <> "1" .And. "E" $ PmsTPPrdE( AJT->AJT_TPPRDE )
		nProdun := AJT->AJT_PRODUC
	Else
		nProdun := 1
	EndIf
	dbSelectArea("AJX")
	dbSetOrder(2)
	MsSeek(xFilial() + cProjeto + cRevisa + AJT->AJT_COMPUN)
	While !AJX->(Eof()) .and. AJX->AJX_FILIAL+AJX->AJX_PROJET+AJX->AJX_REVISA+AJX->AJX_COMPUN==;
			xFilial("AJX") + cProjeto + cRevisa + AJT->AJT_COMPUN
		aAux:=CCTVAEN(cProjeto, cRevisa, AJX->AJX_SUBCOM, AJX->AJX_QUANT/nProdun, aTX, cTrunca, aGrupos)
		For nPos := 1 to Len(aRet)
			aRet[nPos,3] += aAux[nPos,3]
		Next
		AJX->(dbSkip())
	EndDo

	RestArea(aAreaAJU)
	RestArea(aAreaAJV)
	RestArea(aAreaAJX)
	RestArea(aAreaAJY)

ElseIf AEG->(DbSeek( xFilial("AEG") + cCompun ) )

	aAreaAEH := AEH->(GetArea())
	aAreaAEI := AEI->(GetArea())
	aAreaAEJ := AEJ->(GetArea())

	// Insumos da composicao aux
	dbSelectArea("AJZ")
	dbSetOrder(1) //AJZ_FILIAL+AJZ_INSUMO
	dbSelectArea("AEH")
	dbSetOrder(1) //AEH_FILIAL+AEH_COMPUN+AEH_ITEM
	MsSeek(xFilial("AEH") + AEG->AEG_COMPUN)
	While !AEH->(Eof()) .and. AEH->AEH_FILIAL+AEH->AEH_COMPUN==;
			xFilial("AEH") + AEH->AEH_COMPUN
		If AJZ->(dbSeek(xFilial("AJZ") + AEH->AEH_INSUMO))

			Do Case
				Case AEH->AEH_GRORGA == "A" //Equipamentos
					nCusto := ( AEH->AEH_HRPROD * AJZ->AJZ_CUSTD ) + ( AEH->AEH_HRIMPR * AJZ->AJZ_CUSTIM )
					nCusto := PMSTrunca(cTrunca, AEH->AEH_QUANT * nCusto, nDecCst)
					
				Case AEH->AEH_GRORGA == "B" //Mao de Obra
					nCusto := PMSTrunca(cTrunca, AEH->AEH_QUANT * AJZ->AJZ_CUSTD, nDecCst)

				Case AEH->AEH_GRORGA == "E" .Or. Empty(AEH->AEH_GRORGA)
					nCusto := PMSTrunca(cTrunca, AEH->AEH_QUANT * AJZ->AJZ_CUSTD, nDecCst)
						
				Case AEH->AEH_GRORGA == "F" //Transporte
					nCusto := AEH->AEH_QUANT * AJZ->AJZ_CUSTD
					// DMT
					If AEH->AEH_DMT > 0
						nCusto *= AEH->AEH_DMT
					Else
						nCusto := 0
					EndIf
					nCusto := PMSTrunca(cTrunca, nCusto, nDecCst)
					
				OtherWise
					nCusto := PMSTrunca(cTrunca, AEH->AEH_QUANT * AJZ->AJZ_CUSTD, nDecCst)
			EndCase

			aCusto 	:= {0,0,0,0,0}
			PmsConvCus(nCusto, val(AJZ->AJZ_MCUSTD), M->AF9_CNVPRV, M->AF9_DTCONV, M->AF9_START, M->AF9_FINISH, aCusto, aTX, cTrunca, 1)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Adiciona o valor do produto em seu grupo.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == Alltrim(AJZ->AJZ_GRORGA)})
			nPos:= IIf(nPos == 0, Len(aRet), nPos)
			aRet[nPos,3]+= aCusto[1]

		EndIf
		AEH->(dbSkip())
	EndDo
		
	// despesas da composicao aux
	dbSelectArea("AEI")
	dbSetOrder(1) //AEI_FILIAL+AEI_COMPUN+AEI_ITEM
	MsSeek(xFilial() + AEG->AEG_COMPUN)
	While !AEI->(Eof()) .and. AEI->AEI_FILIAL+AEI->AEI_COMPUN==;
			xFilial("AEI") + AEG->AEG_COMPUN
			
		nCusto := xMoeda( AEI->AEI_VALOR, AEI->AEI_MOEDA, 1, , nDecCst)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona o valor do produto em seu grupo.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AEI->AEI_TIPOD="9999"
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "F"})
		Else
			nPos:= Len(aRet)
		EndIf
						
		aRet[nPos,3]+= nCusto

		AEI->(dbSkip())
	EndDo

	nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "B"})
	nPos:= IIf(nPos == 0, Len(aRet), nPos)

	If AEG->AEG_FERRAM > 0
		nFerram := aRet[nPos,3] * AEG->AEG_FERRAM / 100
	Else
		nFerram := 0
	EndIf
	nFerram := Round( nFerram, nDecCst )

	If AEG->AEG_TIPO == "1" //Unitario
		nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "A"})
		aRet[nPos,3] += nFerram
	Else
		If "E" $ PmsTPPrdE( AEG->AEG_TPPRDE )
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "A"})
			aRet[nPos,3] += nFerram
			If nPos > 0
				aRet[nPos,3] /= AEG->AEG_PRODUC
			EndIf
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "B"})
			If nPos > 0
				aRet[nPos,3] /= AEG->AEG_PRODUC
			EndIf
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "E"})
			If nPos > 0
				aRet[nPos,3] /= AEG->AEG_PRODUC
			EndIf
			nPos:= Len(aRet)
			aRet[nPos,3] /= AEG->AEG_PRODUC
		Else
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "A"})
			If nPos > 0
				aRet[nPos,3] /= AEG->AEG_PRODUC
			EndIf
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "B"})
			If nPos > 0
				aRet[nPos,3] /= AEG->AEG_PRODUC
			EndIf
			nPos:= aScan(aRet,{|x| AllTrim(x[1]) == "A"})
			nFerram /= AEG->AEG_PRODUC
			aRet[nPos,3] += nFerram
		EndIf
	EndIf

	// subcomposicao da composicao aux
	If AEG->AEG_TIPO <> "1" .And. "E" $ PmsTPPrdE( AEG->AEG_TPPRDE )
		nProdun := AEG->AEG_PRODUC
	Else
		nProdun := 1
	EndIf
	dbSelectArea("AEJ")
	dbSetOrder(1) //AEJ_FILIAL+AEJ_COMPOS+AEJ_ITEM
	MsSeek(xFilial() + AEG->AEG_COMPUN)
	While !AEJ->(Eof()) .and. AEJ->AEJ_FILIAL+AEJ->AEJ_SUBCOM==;
			xFilial("AEJ") + AEG->AEG_COMPUN
		aAux:=CCTVAEN(cProjeto, cRevisa, AEJ->AEJ_SUBCOM, AEJ->AEJ_QUANT/nProdun, aTX, cTrunca, aGrupos)
		For nPos := 1 to Len(aRet)
			aRet[nPos,3] += aAux[nPos,3]
		Next
		AEJ->(dbSkip())
	EndDo

	RestArea(aAreaAEH)
	RestArea(aAreaAEI)
	RestArea(aAreaAEJ)
	
EndIf

For nPos := 1 to Len(aRet)
	aRet[nPos,3] := pmsTrunca( "2", ( aRet[nPos,3] * nQtd ), nDecCst )
Next

RestArea(aAreaAJZ)
RestArea(aAreaAEG)
RestArea(aAreaAJT)
RestArea(aArea)

Return aRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTCHorarioº Autor ³Fabio Rogerio Pereiraº Data ³  03/05/02 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para o calculo do custo horario do produto		  		º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTCHorario()
Local cAlias    := IIf(Type("ParamIxb[1]") == "U","AFA",ParamIxb[1])
Local nItem     := IIf(Type("ParamIxb[2]") == "U",0,ParamIxb[2])
Local nCHorario := 0
Local nPHrProd  := 0
Local nPCusPrd  := 0
Local nPHRImpr  := 0
Local nPCusImp  := 0
Local nCusProd  := 0
Local nCusImprod:= 0

ChkTemplate("CCT")

If (Type("aHeader") <> "U") .And. (Type("aCols") <> "U")
	nItem	:= IIf(Type("ParamIxb[2]") == "U",n,ParamIxb[2])

	nPHrProd:= aScan(aHeader,{|x| AllTrim(x[2]) == cAlias+"_HRPROD"})
	nPCusPrd:= aScan(aHeader,{|x| AllTrim(x[2]) == cAlias+"_CUSPRD"})
	nPCustd := aScan(aHeader,{|x| AllTrim(x[2]) == cAlias+"_CUSTD"})
	nPHrImpr:= aScan(aHeader,{|x| AllTrim(x[2]) == cAlias+"_HRIMPR"})
	nPCusImp:= aScan(aHeader,{|x| AllTrim(x[2]) == cAlias+"_CUSIMP"})
		
	If (nPHrProd > 0) .And. (nPCusPrd > 0) .And. (nPCustd > 0) .And. (nPHrImpr > 0) .And. (nPCusImp > 0)
		//Forço um "refresh" no aCols para que quando o gatilho for acionado
		//não seja o feito o cálculo do custo + encargos de forma incorreta
		aCols[n][nPCusTd]  := Posicione("SB1",1,xFilial("SB1")+M->AFA_PRODUT,"B1_CUSTD")
		aCols[n][nPCusPrd] := Posicione("SB1",1,xFilial("SB1")+M->AFA_PRODUT,"B1_CUSTD")
		aCols[n][nPCusImp] := Posicione("SB1",1,xFilial("SB1")+M->AFA_PRODUT,"B1_CUSTIMP")	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o custo produtivo.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nCusProd:= aCols[nItem,nPHrProd] * aCols[nItem,nPCusPrd]
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o custo improdutivo.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nCusImprod:= aCols[nItem,nPHrImpr] * aCols[nItem,nPCusImp]
	EndIf
Else
	Do Case
		Case (cAlias == "AF3")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula o custo produtivo.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCusProd:= AF3->AF3_HRPROD * AF3->AF3_CUSPRD
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ¿
			//³Calcula o custo improdutivo. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ù
			nCusImprod:= AF3->AF3_HRIMPR * AF3->AF3_CUSIMP

		Case (cAlias == "AFA")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula o custo produtivo.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCusProd:= AFA->AFA_HRPROD * AFA->AFA_CUSPRD
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ¿
			//³Calcula o custo improdutivo. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ù
			nCusImprod:= AFA->AFA_HRIMPR * AFA->AFA_CUSIMP
	EndCase
EndIf

nCHorario:= nCusProd +  nCusImprod

Return(nCHorario)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTAE2INI  º Autor ³                     º Data ³    .  .   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para inicializacao dos valores dos browses do       º±±
±±º          ³ cadastro de composicao.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAE2INI()

Local nPProd  := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_PRODUT"})
Local nPHrProd:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_HRPROD"})
Local nPCusPrd:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_CUSPRD"})
Local nPCustd := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_CUSTD"})
Local nPHrImpr:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_HRIMPR"})
Local nPCusImp:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_CUSIMP"})
Local nPGROrg := aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == "AE2_GRORGA"})

Local nPRec2   := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_RECURS"})
Local nPProd2  := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_PRODUT"})
Local nPHrProd2:= aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_HRPROD"})
Local nPCusPrd2:= aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_CUSPRD"})
Local nPCustd2 := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_CUSTD"})
Local nPHrImpr2:= aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_HRIMPR"})
Local nPCusImp2:= aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_CUSIMP"})
Local nPGROrg2 := aScan(aHeaderSV[4],{|x| AllTrim(x[2]) == "AE2_GRORGA"})

Local nPSubCom := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AE4_SUBCOM"})
Local nPCusSub := aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == "AE4_CUSTO"})
Local ny	   := 0
Local nSB1Recno:= 0

For ny := 1 to Len(aColsSV[1])
	dbSelectArea("SB1")
	dbSetOrder(1)
	MsSeek(xFilial()+aColsSV[1][ny][nPProd])
	aColsSV[1][ny][nPGROrg]  := SB1->B1_GRORGAO
	aColsSV[1][ny][nPCusPrd] := SB1->B1_CUSTD
	aColsSV[1][ny][nPCusImp] := SB1->B1_CUSTIMP

	If GetNewPar("MV_CCTBDIU", "1") == "1"
		aColsSV[1][ny][nPCustd] := (aColsSV[1][ny,nPHrImpr] * aColsSV[1][ny,nPCusImp]) + ;
		                           (aColsSV[1][ny,nPHrProd] * aColsSV[1][ny,nPCusPrd])
	Else
		aColsSV[1][ny][nPCustd] := Round((aColsSV[1][ny,nPHrImpr] * aColsSV[1][ny,nPCusImp]), 2) + ;
		                           Round((aColsSV[1][ny,nPHrProd] * aColsSV[1][ny,nPCusPrd]), 2)
	EndIf		
Next 

For ny := 1 to Len(aColsSV[3])
	aColsSV[3][ny][nPCusSub] := ExecTemplate("CCTAE1CALC",.F.,.F.,{aColsSV[3][ny][nPSubCom]})
Next

For ny := 1 to Len(aColsSV[4])

	aColsSV[4][ny][nPCusPrd2] := 0
	
	dbSelectArea("AE8")
	dbSetOrder(1)
	MsSeek(xFilial()+aColsSV[4][ny][nPRec2])

	//
	// Se nao houver produto associado, obtem o valor do recurso 
	//
	If Empty(AE8->AE8_PRODUT)
		aColsSV[4][ny][nPCusPrd2] := AE8->AE8_VALOR
		aColsSV[4][ny][nPGROrg2]  := AE8->AE8_GRORGA
		aColsSV[4][ny][nPCusImp2] := AE8->AE8_CUSTIM
	Else
		nSB1Recno := SB1->(Recno())
		SB1->(dbSetOrder(1))
		If SB1->(dbSeek(xFilial()+aColsSV[4][ny][nPProd2]))
			aColsSV[4][ny][nPCusPrd2] := SB1->B1_CUSTD
			aColsSV[4][ny][nPGROrg2]  := SB1->B1_GRORGAO
			aColsSV[4][ny][nPCusImp2] := SB1->B1_CUSTIMP
		EndIf
		SB1->(dbGoto(nSB1Recno))
	EndIf

	If GetNewPar("MV_CCTBDIU", "1") == "1"
		aColsSV[4][ny][nPCustd2] := (aColsSV[4][ny,nPHrImpr2] * aColsSV[4][ny,nPCusImp2]) + ;
		                            (aColsSV[4][ny,nPHrProd2] * aColsSV[4][ny,nPCusPrd2])
	Else
		aColsSV[4][ny][nPCustd2] := Round((aColsSV[4][ny,nPHrImpr2] * aColsSV[4][ny,nPCusImp2]), 2) + ;
		                            Round((aColsSV[4][ny,nPHrProd2] * aColsSV[4][ny,nPCusPrd2]), 2)
	EndIf
Next

aHeader		:= aClone(aHeaderSV[1])
aCols		:= aClone(aColsSV[1])
N := 1
ExecTemplate("CCTAE2UM",.F.,.F.)
ExecTemplate("CCTAE1CUST",.F.,.F.,{1,.F.})
aHeaderSV[1]	:= aClone(aHeader)
aColsSV[1]		:= aClone(aCols)

		
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CCtAE1Pad ³ Autor ³ Edson Maricate       ³ Data ³ 03-10-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta padrao das composicoes do orcamento/projeto.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPMS + CCT, SXB - Consulta AE1                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CCTAE1Pad()

Local cPertenc := SPACE(255)
Local lRet := .F.
Local oFont
Local oBold
Local oDlg
Local cFilter
Local aOrdens	:= {}
Local cOrdem	:= ""
Local oCBX
Local cPesq		:= SPACE(255)

dbSelectArea("SIX")
dbSeek("AE1")
While !Eof() .And. INDICE = "AE1"
	aAdd(aOrdens,AllTrim(DESCRICAO))
	dbSkip()
End

dbSelectArea("AE1")
dbSetOrder(1)
If Type(AllTrim(ReadVar()))!="U" .And. !Empty(&(ReadVar()))
	dbSeek(xFilial()+RTrim(&(ReadVar())))
Else
	dbSeek(xFilial())
EndIf


DEFINE FONT oFont NAME "Arial" SIZE 0, -10
DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
DEFINE MSDIALOG oDlg FROM 65,15  TO 410,565 TITLE "Pesquisa Composicoes" Of oMainWnd PIXEL 

oBrowse := MaMakeBrow(oDlg,"AE1",{12,15 , 215,100},,.T.,{},,,,,{|| lRet := .T.,oDlg:End() })


@ 120,15 SAY "Ordem"  Of oDlg PIXEL SIZE 27 ,9 
@ 120,60 COMBOBOX oCBX VAR cOrdem ITEMS aOrdens SIZE 80,140 OF oDlg PIXEL VALID PadSetOrder(oCBX:nAT,@oBrowse,cPesq) 

@ 135,15 SAY "Pesquisar"  Of oDlg PIXEL SIZE 57 ,9  
@ 135,60 MSGET cPesq Valid CCTAE1Pesq(oBrowse,cPesq,@cFilter) of oDLG PIXEL  SIZE 160,9

@ 150,15 SAY "Contendo"  Of oDlg PIXEL SIZE 57 ,9  
@ 150,60 MSGET cPertenc Valid CCTAE1Fil(oBrowse,cPertenc,@cFilter,cPesq) of oDLG PIXEL  SIZE 160,9


DEFINE SBUTTON FROM 12,238  TYPE 1   ACTION  {|| lRet := .T.,oDlg:End() } ENABLE OF oDlg 
DEFINE SBUTTON FROM 27,238  TYPE 2   ACTION  {|| oDlg:End() } ENABLE OF oDlg
DEFINE SBUTTON FROM 42,238  TYPE 4   ACTION  {|| dbClearFilter(),A010SXBInclui(),cFilter:=If(cFilter==NIl,'.T.',cFilter),dbSetFilter({|| &cFilter },cFilter),	oBrowse:Refresh() } ENABLE OF oDlg
DEFINE SBUTTON FROM 57,238  TYPE 15  ACTION  {|| A010SXBVisual() } ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg

dbClearFilter()

Return lRet

Static Function PadSetOrder(nOrder,oBrowse,cPesq)

AE1->(dbSetOrder(nOrder))
AE1->(dbSeek(xFilial()+RTRIM(cPesq)))
oBrowse:Refresh()

Return .T.

Function CCTAE1Fil(oBrowse,cPertenc,cFilter,cPesq)
Local cLinha		:= cPertenc
Local aFilter		:= {}
Local nx				:= 0

cFilter := ""

If At(";",cLinha) > 0
	While (At(";",cLinha) > 0)
		aAdd(aFilter,SubStr(cLinha,1,At(";",cLinha)-1))
		cLinha := StrTran(Substr(cLinha,At(";",cLinha)+1,Len(cLinha)-At(";",cLinha)),'"','')
	End 
					
	If Len(cLinha) > 0
		If At(";",cLinha)>0
			aAdd(aFilter,SubStr(cLinha,1,At(";",cLinha)-1))
		Else
			aAdd(aFilter,AllTrim(cLinha))
		EndIf
	EndIf	
		
	If Len(aFilter) > 0
		cFilter += "'"+AllTrim(aFilter[1])+"'$AE1_DESCRI+AE1_COMPOS+AE1_UM+AE1_BCOMPO"
		For nx := 2 to Len(aFilter)
			If !Empty(aFilter[nx])
				cFilter += ".And.'"+AllTrim(aFilter[nx])+"'$AE1_DESCRI+AE1_COMPOS+AE1_UM+AE1_BCOMPO"
			EndIf
		Next
	
		dbSetFilter({|| &cFilter },cFilter)
	
	EndIf
	dbSeek(xFilial()+RTrim(cPesq))
	oBrowse:Refresh()
Else
	If Empty(cPertenc)
		dbClearFilter()
	Else
		cFilter += "'"+AllTrim(cPertenc)+"'$AE1_DESCRI+AE1_COMPOS+AE1_UM+AE1_BCOMPO"
		dbSetFilter({|| &cFilter },cFilter)
	EndIf
	dbSeek(xFilial()+RTrim(cPesq))
	oBrowse:Refresh()	
EndIf

Return .T.

Static Function CCTAE1Pesq(oBrowse,cPesq,cFilter)

AE1->(dbSeek(xFilial()+RTrim(cPesq)))
oBrowse:Refresh()

Return .T.




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAE1CALC ³Autor ³Edson Maricate         ³ Data ³ 29-04-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de calculo do custo da composicao gravada              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAE1CALC()
Local aArea     := GetArea()
Local aAreaAE1  := AE1->(GetArea())
Local aAreaAE2  := AE2->(GetArea())
Local aAreaAE3  := AE3->(GetArea())
Local aAreaAE4  := AE4->(GetArea())
Local aAreaSB1  := SB1->(GetArea())
Local aAreaAE8  := AE8->(GetArea())
Local cCompos	:= IIf(Type("ParamIxb[1]") == "U","", ParamIxb[1])
Local cTrunca   := IIf(Type("ParamIxb[2]") == "U","1", ParamIxb[2])
Local nCustoA   := 0
Local nCustoB   := 0
Local nCustoE   := 0
Local nCustoF   := 0
Local nRet		:= 0
Local nDecCst   := TamSX3("AE1_CUSTO")[2]
Local cGrpOrgao := ""

If ! HasTemplate("CCT")
   Return
EndIf

ChkTemplate("CCT")

dbSelectArea("AE1")
dbSetOrder(1)
If !Empty(cCompos) .And. dbSeek(xFilial()+cCompos)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo dos produtos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("AE2")
	dbSetOrder(1)
	dbSeek(xFilial()+cCompos)
	While !Eof() .And. xFilial()+cCompos==AE2->AE2_FILIAL+AE2->AE2_COMPOS
	
		nCustoIt := ExecTemplate("CCTAE2CSTIT",.F.,.F.,{AE2->AE2_COMPOS ,AE2->AE2_ITEM ,AE2->AE2_PRODUT ,AE2->AE2_RECURS ,cTrunca})
		If Empty(AE2->AE2_RECURS)
			dbSelectArea("SB1")
			dbSetOrder(1)
			If dbSeek(xFilial()+AE2->AE2_PRODUT)
				cGrpOrgao := AE8->AE8_GRORGAO
			EndIf
		Else
			dbSelectArea("AE8")
			dbSetOrder(1)
			If dbSeek(xFilial()+AE2->AE2_RECURS)
				cGrpOrgao := SB1->B1_GRORGAO
			EndIf
		EndIf
		Do Case
			Case cGrpOrgao == "A" //Equipamentos
				nCustoA += nCustoIt
			Case cGrpOrgao == "B" //Mao de Obra
				nCustoB += nCustoIt
			Case cGrpOrgao == "E" .Or. Empty(cGrpOrgao)
				nCustoE += nCustoIt
			Case cGrpOrgao == "F" //Transporte
				nCustoF += nCustoIt
			OtherWise
				nCustoE += nCustoIt
		EndCase

		dbSelectArea("AE2")
		dbSkip()
	End
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo das despesas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("AE3")
	dbSetOrder(1)
	dbSeek(xFilial()+cCompos)
	While !Eof() .And. xFilial()+cCompos==AE3->AE3_FILIAL+AE3->AE3_COMPOS
		nCustoE += AE3->AE3_VALOR
		dbSelectArea("AE3")
		dbSkip()
	End
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo das subcomposicoes.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("AE4")
	dbSetOrder(1)
	dbSeek(xFilial()+cCompos)
	While !Eof() .And. xFilial()+cCompos==AE4->AE4_FILIAL+AE4->AE4_COMPOS
		nRet += PMSTrunca(cTrunca ,ExecTemplate("CCTAE1CALC",.F.,.F.,{AE4->AE4_SUBCOM,cTrunca})* AE4->AE4_QUANT ,nDecCst)
		dbSelectArea("AE4")
		dbSkip()
	End
	
	nRet += nCustoA + nCustoB + nCustoE + nCustoF 
		
EndIf
	
RestArea(aAreaAE8)
RestArea(aAreaSB1)
RestArea(aAreaAE4)
RestArea(aAreaAE3)
RestArea(aAreaAE2)
RestArea(aAreaAE1)
RestArea(aArea)
Return( nRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | RGBConv   ³ Autor ³ Reynaldo Miyashita     ³ Data ³ 05.08.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte os valores do RBG para o valor numerico da cor        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RGBConv(nRed ,nGreen ,nBlue)
Return( nRed + ( nGreen * 256 ) + ( nBlue * 65536 ) )

Template Function CCTSx1Revisa(cPerg,cOrdem)
Local aArea	:=	GetArea()
If Alltrim(cVersao) <> "AP710" .And. Alltrim(cVersao) <> "AP609" 
	DbSelectArea('SX1')
	DbSetOrder(1)
	If MsSeek(cPerg+cOrdem)
		If X1_TAMANHO <> 4 
			RecLock('SX1',.F.)
			X1_TAMANHO := 4
			MsUnLock()
		Endif	
	Endif
	RestArea(aArea)
Endif	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAE2CSTIT³ Autor ³ Reynaldo Miyashita	³ Data ³ 21-12-2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula o Custo Item do produto/recurso da composicao         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Template de CCTR												³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAE2CSTIT()
Local aArea    := GetArea()
Local aAreaAE1 := AE1->(GetArea())
Local aAreaAE2 := AE2->(GetArea())
Local aAreaSB1 := SB1->(GetArea())
Local aAreaAE8 := AE8->(GetArea())
Local cCompos  := IIf(Type("ParamIxb[1]") == "U","", ParamIxb[1])
Local cItem    := IIf(Type("ParamIxb[2]") == "U","", ParamIxb[2])
Local cProduto := IIf(Type("ParamIxb[2]") == "U","", ParamIxb[3])
Local cRecurso := IIf(Type("ParamIxb[2]") == "U","", ParamIxb[4])
Local cTrunca  := IIf(Type("ParamIxb[2]") == "U","1", ParamIxb[5])
Local nCustD   := 0
Local nDecCst  := TamSX3("AE1_CUSTO")[2]
Local nValor   := 0
Local nCustoIt := 0
Local nSB1Recno := 0

dbSelectArea("AE1")
dbSetOrder(1)
If !Empty(cCompos) .And. MsSeek(xFilial()+cCompos)
	dbSelectArea("AE2")
	dbSetOrder(1)
	If !Empty(cCompos) .And. !Empty(cItem) 
	
		If MsSeek(xFilial()+cCompos+cItem)
			lContinua := .F.
			While !lContinua 
				If (AE2->AE2_COMPOS==cCompos .AND. AE2->AE2_ITEM==cItem .AND. AE2->AE2_PRODUT==cProduto .and. AE2->AE2_RECURS==cRecurso)
					lContinua := .T.
				Else
					AE2->(dbSkip())
				Endif
			EndDo
		
			If lContinua
			
				If Empty(AE2->AE2_RECURS)
					dbSelectArea("SB1")
					dbSetOrder(1)
					If dbSeek(xFilial()+AE2->AE2_PRODUT)
					
						nCustD := ( AE2->AE2_HRPROD * SB1->B1_CUSTD ) + ( AE2->AE2_HRIMPR * SB1->B1_CUSTIMP )
						Do Case
							Case SB1->B1_GRORGAO == "A" //Equipamentos
								nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * nCustD/iIf(AE1->AE1_TIPO == "1",1,AE1->AE1_PRODUC)  ,nDecCst)
								
							Case SB1->B1_GRORGAO == "B" //Mao de Obra
								nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * nCustD/iIf(AE1->AE1_TIPO == "1",1,AE1->AE1_PRODUC)  ,nDecCst)
								
							Case SB1->B1_GRORGAO == "E" .Or. Empty(SB1->B1_GRORGAO)
								If AE1->AE1_TIPO != "1" .And. "E"$PmsTPPrdE(AE1->AE1_TPPRDE)
									nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * SB1->B1_CUSTD/AE1->AE1_PRODUC  ,nDecCst)
								Else
									nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * SB1->B1_CUSTD ,nDecCst)
								EndIf
								
							Case SB1->B1_GRORGAO == "F" //Transporte
								nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * SB1->B1_CUSTD ,nDecCst)
							OtherWise
								If AE1->AE1_TIPO != "1" .And. "E"$PmsTPPrdE(AE1->AE1_TPPRDE)
									nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * SB1->B1_CUSTD/AE1->AE1_PRODUC  ,nDecCst)
								Else
									nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * SB1->B1_CUSTD ,nDecCst)
								EndIf
						EndCase
					EndIf
				Else
					dbSelectArea("AE8")
					dbSetOrder(1)
					If dbSeek(xFilial()+AE2->AE2_RECURS)
						nValor := 0
						If AE8->AE8_VALOR >0 
							nValor := AE8->AE8_VALOR 
						Else
							nSB1Recno := SB1->(Recno())
							SB1->(dbSetOrder(1))
							If SB1->(dbSeek(xFilial()+AE8->AE8_PRODUT))
								nValor := SB1->B1_CUSTD
							EndIf
							SB1->(dbGoto(nSB1Recno))
						EndIf
						
						nCustD := ( AE2->AE2_HRPROD * nValor ) + ( AE2->AE2_HRIMPR * AE8->AE8_CUSTIM )
						
						Do Case
							Case AE8->AE8_GRORGAO == "A" //Equipamentos
								If AE1->AE1_TIPO == "1" //Unitario
									nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * nCustD ,nDecCst)
								Else
									nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * nCustD/AE1->AE1_PRODUC ,nDecCst)
								EndIf
							Case AE8->AE8_GRORGAO == "B" //Mao de Obra
								If AE1->AE1_TIPO == "1" //Unitario
									nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * nCustD ,nDecCst)
								Else
									nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * nCustD/AE1->AE1_PRODUC  ,nDecCst)
								EndIf
							Case AE8->AE8_GRORGAO == "E" .Or. Empty(AE8->AE8_GRORGAO)
								If AE1->AE1_TIPO != "1" .And. "E"$PmsTPPrdE(AE1->AE1_TPPRDE)
									nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * nValor/AE1->AE1_PRODUC ,nDecCst)
								Else
									nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * nValor ,nDecCst)
								EndIf
								
							Case AE8->AE8_GRORGAO == "F" //Transporte
								nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * nValor ,nDecCst)
							OtherWise
								If AE1->AE1_TIPO != "1" .And. "E"$PmsTPPrdE(AE1->AE1_TPPRDE)
									nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * nValor/AE1->AE1_PRODUC ,nDecCst)
								Else
									nCustoIt := PMSTrunca(cTrunca ,AE2->AE2_QUANT * nValor ,nDecCst)
								EndIf
						EndCase
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aAreaAE8)
RestArea(aAreaSB1)
RestArea(aAreaAE2)
RestArea(aAreaAE1)
RestArea(aArea)
Return nCustoIt

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAJUCSTIT³ Autor ³ Reynaldo Miyashita	³ Data ³ 28-01-2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula o Custo Item do produto/recurso da composicao aux,    ³±±
±±³ duplicada a partir da funcao CCTAE2CSTIT                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Template de CCTR												³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAJUCSTIT()
Local aArea    := GetArea()
Local aAreaAJT := AJT->(GetArea())
Local aAreaAJU := AJU->(GetArea())
Local aAreaAJY := AJY->(GetArea())
Local cCompos  := IIf(Type("ParamIxb[1]") == "U","", ParamIxb[1])
Local cItem    := IIf(Type("ParamIxb[2]") == "U","", ParamIxb[2])
Local cProjet  := IIf(Type("ParamIxb[3]") == "U",space(TamSx3("AF8_PROJET")[1]), ParamIxb[3])
Local cRevisa  := IIf(Type("ParamIxb[4]") == "U",space(TamSx3("AF8_REVISA")[1]), ParamIxb[4])
Local cTrunca  := IIf(Type("ParamIxb[5]") == "U","1", ParamIxb[5])
Local nCustD   := 0
Local nDecCst  := TamSX3("AJT_CUSTO")[2]
Local nCustoIt := 0

dbSelectArea("AJT")
dbSetOrder(1)
If !Empty(cCompos) .And. MsSeek(xFilial()+cCompos+cProjet+cRevisa)
	
	If !Empty(cItem) 
		dbSelectArea("AJU")
		dbSetOrder(1)
		If dbSeek(xFilial("AJU")+cCompos+cItem+cProjet+cRevisa)
			If !Empty(cProjet)
				dbSelectArea("AJY")
				dbSetOrder(1)
				If dbSeek(xFilial("AJY")+AJU->AJU_INSUMO+cProjet)
				
					Do Case
						Case AJU->AJU_GRORGA == "A" //Equipamentos
							nCustD   := ( AJU->AJU_HRPROD * AJY->AJY_CUSTD ) + ( AJU->AJU_HRIMPR * AJY->AJY_CUSTIM )
							nCustoIt := PMSTrunca(cTrunca ,AJU->AJU_QUANT * nCustD  ,nDecCst)
							
						Case AJU->AJU_GRORGA == "B" //Mao de Obra
							nCustoIt := PMSTrunca(cTrunca ,AJU->AJU_QUANT * AJY->AJY_CUSTD ,nDecCst)
							
						Case AJU->AJU_GRORGA == "E" .Or. Empty(AJU->AJU_GRORGA)
							nCustoIt := PMSTrunca(cTrunca ,AJU->AJU_QUANT * AJY->AJY_CUSTD ,nDecCst)
							
						Case AJU->AJU_GRORGA == "F" //Transporte
							nCustoIt := PMSTrunca(cTrunca ,AJU->AJU_QUANT * AJY->AJY_CUSTD ,nDecCst)
						OtherWise
							nCustoIt := PMSTrunca(cTrunca ,AJU->AJU_QUANT * AJY->AJY_CUSTD ,nDecCst)
					EndCase
				EndIf
			Else
				dbSelectArea("AJZ")
				dbSetOrder(1)
				If dbSeek(xFilial("AJZ")+AJU->AJU_INSUMO)
				
					Do Case
						Case AJU->AJU_GRORGA == "A" //Equipamentos
							nCustD   := ( AJU->AJU_HRPROD * AJZ->AJZ_CUSTD ) + ( AJU->AJU_HRIMPR * AJZ->AJZ_CUSTIM )
							nCustoIt := PMSTrunca(cTrunca ,AJU->AJU_QUANT * nCustD  ,nDecCst)
							
						Case AJU->AJU_GRORGA == "B" //Mao de Obra
							nCustoIt := PMSTrunca(cTrunca ,AJU->AJU_QUANT * AJZ->AJZ_CUSTD ,nDecCst)
							
						Case AJU->AJU_GRORGA == "E" .Or. Empty(AJU->AJU_GRORGA)
							nCustoIt := PMSTrunca(cTrunca ,AJU->AJU_QUANT * AJZ->AJZ_CUSTD ,nDecCst)
							
						Case AJU->AJU_GRORGA == "F" //Transporte
							nCustoIt := PMSTrunca(cTrunca ,AJU->AJU_QUANT * AJZ->AJZ_CUSTD ,nDecCst)
						OtherWise
							nCustoIt := PMSTrunca(cTrunca ,AJU->AJU_QUANT * AJZ->AJZ_CUSTD ,nDecCst)
					EndCase
				EndIf
			EndIf				
		EndIf
	EndIf
EndIf

RestArea(aAreaAJY)
RestArea(aAreaAJU)
RestArea(aAreaAJT)
RestArea(aArea)
Return nCustoIt

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAEHCSTIT³ Autor ³ Reynaldo Miyashita	³ Data ³ 28-01-2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula o Custo Item do produto/recurso da composicao aux,    ³±±
±±³ duplicada a partir da funcao CCTAE2CSTIT                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Template de CCTR												³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAEHCSTIT()
Local aArea    := GetArea()
Local aAreaAEG := AEG->(GetArea())
Local aAreaAEH := AEH->(GetArea())
Local aAreaAJZ := AJZ->(GetArea())
Local cCompos  := IIf(Type("ParamIxb[1]") == "U","", ParamIxb[1])
Local cItem    := IIf(Type("ParamIxb[2]") == "U","", ParamIxb[2])
Local cTrunca  := IIf(Type("ParamIxb[3]") == "U","1", ParamIxb[3])
Local nCustD   := 0
Local nDecCst  := TamSX3("AEG_CUSTO")[2]
Local nCustoIt := 0

dbSelectArea("AEG")
AEG->( dbSetOrder(1) )
If !Empty(cCompos) .And. MsSeek(xFilial()+cCompos)
	
	If !Empty(cItem) 
		dbSelectArea("AEH")
		dbSetOrder( 1 )
		If dbSeek(xFilial("AEH")+cCompos+cItem)
			dbSelectArea("AJZ")
			dbSetOrder(1)
			If dbSeek(xFilial("AJZ")+AEH->AEH_INSUMO)
			
				Do Case
					Case AEH->AEH_GRORGA == "A" //Equipamentos
						nCustD   := ( AEH->AEH_HRPROD * AJZ->AJZ_CUSTD ) + ( AEH->AEH_HRIMPR * AJZ->AJZ_CUSTIM )
						nCustoIt := PMSTrunca(cTrunca ,AEH->AEH_QUANT * nCustD  ,nDecCst)
					
					Case AEH->AEH_GRORGA == "B" //Mao de Obra
						nCustoIt := PMSTrunca(cTrunca ,AEH->AEH_QUANT * AJZ->AJZ_CUSTD ,nDecCst)

					Case AEH->AEH_GRORGA == "E" .Or. Empty(AEH->AEH_GRORGA)
						nCustoIt := PMSTrunca(cTrunca ,AEH->AEH_QUANT * AJZ->AJZ_CUSTD ,nDecCst)
						
					Case AEH->AEH_GRORGA == "F" //Transporte
						nCustoIt := PMSTrunca(cTrunca ,AEH->AEH_QUANT * AJZ->AJZ_CUSTD ,nDecCst)
					OtherWise
						nCustoIt := PMSTrunca(cTrunca ,AEH->AEH_QUANT * AJZ->AJZ_CUSTD ,nDecCst)
				EndCase
			EndIf				
		EndIf
	EndIf
EndIf

RestArea(aAreaAEG)
RestArea(aAreaAEH)
RestArea(aAreaAJZ)
RestArea(aArea)

Return nCustoIt

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAJTCALC ³Autor ³Reynaldo Miyashita     ³ Data ³ 28-01-2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de calculo do custo da composicao aux gravada,         ³±±
±±³ duplicada a partir da funcao CCAE1CALC                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAJTCALC()
Local aArea     := GetArea()
Local aAreaAJT  := AJT->(GetArea())
Local aAreaAJU  := AJU->(GetArea())
Local aAreaAJV  := AJV->(GetArea())
Local aAreaAJX  := AJX->(GetArea())
Local aAreaAJY  := AJY->(GetArea())
Local cCompos	:= IIf(Type("ParamIxb[1]") == "U","", ParamIxb[1])
Local cProjet	:= IIf(Type("ParamIxb[2]") == "U",space(TamSx3("AF8_PROJET")[1]), ParamIxb[2])
Local cRevisa	:= IIf(Type("ParamIxb[3]") == "U",space(TamSx3("AF8_REVISA")[1]), ParamIxb[3])
Local cTrunca   := IIf(Type("ParamIxb[4]") == "U","1", ParamIxb[4])
Local nCustoA   := 0
Local nCustoB   := 0
Local nCustoE   := 0
Local nCustoF   := 0
Local nFerram	:= 0
Local nDesp		:= 0
Local nSubComp	:= 0
Local nRet		:= 0
Local nDecCst   := TamSX3("AJT_CUSTO")[2]
Local cGrpOrgao := ""
Local cAlias    := ""
//Local cChave    := ""

If ! HasTemplate("CCT")
   Return
EndIf

ChkTemplate("CCT")

dbSelectArea("AJT")
dbSetOrder(1)
If !Empty(cCompos) .And. AJT->(dbSeek(xFilial("AJT")+cCompos+cProjet+cRevisa))
	cAlias := "AJY"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo dos produtos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("AJU")
	dbSetOrder(2)
	dbSeek(xFilial()+cProjet+cRevisa+cCompos)
	While !Eof() .And. xFilial()+cProjet+cRevisa+cCompos==AJU->AJU_FILIAL+AJU->AJU_PROJET+AJU->AJU_REVISA+AJU->AJU_COMPUN
	
		nCustoIt := ExecTemplate("CCTAJUCSTIT",.F.,.F.,{AJU->AJU_COMPUN ,AJU->AJU_ITEM ,AJU->AJU_PROJET, AJU->AJU_REVISA, cTrunca})

		cGrpOrgao := AJU->AJU_GRORGA

		Do Case
			Case cGrpOrgao == "A" //Equipamentos
				nCustoA += nCustoIt
			Case cGrpOrgao == "B" //Mao de Obra
				nCustoB += nCustoIt
			Case cGrpOrgao == "E" .Or. Empty(cGrpOrgao)
				nCustoE += nCustoIt
			Case cGrpOrgao == "F" //Transporte
				// DMT
				If AJU->AJU_DMT > 0
					nCustoIt *= AJU->AJU_DMT
				Else
					nCustoIt := 0
				EndIf
				nCustoF += nCustoIt
			OtherWise
				nCustoE += nCustoIt
		EndCase

		dbSelectArea("AJU")
		dbSkip()
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo das despesas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("AJV")
	dbSetOrder(2)
	dbSeek(xFilial()+cProjet+cRevisa+cCompos)
	While !Eof() .And. xFilial()+cProjet+cRevisa+cCompos==AJV->AJV_FILIAL+AJV->AJV_PROJET+AJV->AJV_REVISA+AJV->AJV_COMPUN
		If AJV->AJV_TIPOD="9999"
			nCustoF += xMoeda( AJV->AJV_VALOR, AJV->AJV_MOEDA, 1, , nDecCst)
		Else
			nDesp += xMoeda( AJV->AJV_VALOR, AJV->AJV_MOEDA, 1, , nDecCst)
		EndIf
		dbSelectArea("AJV")
		dbSkip()
	EndDo
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo das subcomposicoes.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("AJX")
	dbSetOrder(2)
	dbSeek(xFilial()+cProjet+cRevisa+cCompos)
	While !Eof() .And. xFilial()+cProjet+cRevisa+cCompos==AJX->AJX_FILIAL+AJX->AJX_PROJET+AJX->AJX_REVISA+AJX->AJX_COMPUN
		nSubComp += PMSTrunca(cTrunca ,ExecTemplate("CCTAJTCALC",.F.,.F.,{AJX->AJX_SUBCOM,AJX->AJX_PROJET,AJX->AJX_REVISA,cTrunca})* AJX->AJX_QUANT ,nDecCst)
		dbSelectArea("AJX")
		dbSkip()
	EndDo
	
	If AJT->AJT_FERRAM > 0
		nFerram := nCustoB * AJT->AJT_FERRAM / 100
	Else
		nFerram := 0
	EndIf

	If AJT->AJT_TIPO == "1" //Unitario
		nRet := pmsTrunca( "2", ( nCustoA + nCustoB + nCustoE + nCustoF + nFerram + nDesp + nSubComp ), nDecCst )
	Else
		If "E" $ PmsTPPrdE( AJT->AJT_TPPRDE )
			nRet := pmsTrunca( "2", ( ( nCustoA + nCustoB + nCustoE + nFerram + nDesp + nSubComp ) / AJT->AJT_PRODUC ) + nCustoF, nDecCst )
		Else
			nRet := pmsTrunca( "2", ( ( nCustoA + nCustoB + nFerram ) / AJT->AJT_PRODUC ) + nCustoE + nCustoF + nDesp + nSubComp, nDecCst )
		EndIf
	EndIf

		
EndIf
	
RestArea(aAreaAJY)
RestArea(aAreaAJX)
RestArea(aAreaAJV)
RestArea(aAreaAJU)
RestArea(aAreaAJT)
RestArea(aArea)
Return( nRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTAEGCALC ³Autor ³Totvs                  ³ Data ³ 09-06-2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de calculo do custo da composicao aux gravada,         ³±±
±±³ duplicada a partir da funcao CCAE1CALC                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPMS                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTAEGCALC()
Local aArea     := GetArea()
Local aAreaAEG  := AEG->(GetArea())
Local aAreaAEH  := AEH->(GetArea())
Local aAreaAEI  := AEI->(GetArea())
Local aAreaAEJ  := AEJ->(GetArea())
Local aAreaAJZ  := AJZ->(GetArea())
Local cCompos	:= IIf(Type("ParamIxb[1]") == "U","", ParamIxb[1])
Local cTrunca   := IIf(Type("ParamIxb[2]") == "U","1", ParamIxb[2])
Local nCustoA   := 0
Local nCustoB   := 0
Local nCustoE   := 0
Local nCustoF   := 0
Local nFerram	:= 0
Local nDesp		:= 0
Local nSubComp	:= 0
Local nRet		:= 0
Local nDecCst   := TamSX3("AEG_CUSTO")[2]
Local cGrpOrgao := ""
Local cAlias    := ""
//Local cChave    := ""

If ! HasTemplate("CCT")
   Return
EndIf

ChkTemplate("CCT")

dbSelectArea("AEG")
dbSetOrder(1)
If !Empty(cCompos) .And. AEG->(dbSeek(xFilial("AEG")+cCompos))
	cAlias := "AJZ"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo dos produtos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea( "AEH" )
	AEH->( DbSetOrder( 1 ) )
	AEH->( DbSeek( xFilial( "AEH" ) + cCompos ) )
	While AEH->( !Eof() ) .And. xFilial( "AEH" ) + cCompos == AEH->( AEH_FILIAL + AEH_COMPUN )
		nCustoIt := ExecTemplate("CCTAEHCSTIT",.F.,.F.,{AEH->AEH_COMPUN ,AEH->AEH_ITEM, cTrunca})

		cGrpOrgao := AEH->AEH_GRORGA
		
		Do Case
			Case cGrpOrgao == "A" //Equipamentos
				nCustoA += nCustoIt
			Case cGrpOrgao == "B" //Mao de Obra
				nCustoB += nCustoIt
			Case cGrpOrgao == "E" .Or. Empty(cGrpOrgao)
				nCustoE += nCustoIt
			Case cGrpOrgao == "F" //Transporte
				// DMT
				If AEH->AEH_DMT > 0
					nCustoIt *= AEH->AEH_DMT
				Else
					nCustoIt := 0
				EndIf
				nCustoF += nCustoIt
			OtherWise
				nCustoE += nCustoIt
		EndCase

		AEH->( DbSkip() )
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo das despesas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "AEI" )
	AEI->( dbSetOrder( 1 ) )
	AEI->( dbSeek( xFilial( "AEI" ) + cCompos ) )
	While AEI->( !Eof() ) .And. xFilial( "AEI" ) + cCompos == AEI->( AEI_FILIAL + AEI_COMPUN )
		If AEI->AEI_TIPOD="9999"
			nCustoF += xMoeda( AEI->AEI_VALOR, AEI->AEI_MOEDA, 1, , nDecCst)
		Else
			nDesp += xMoeda( AEI->AEI_VALOR, AEI->AEI_MOEDA, 1, , nDecCst)
		EndIf
		AEI->( dbSkip() )
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula o custo das subcomposicoes.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("AEJ")
	AEJ->( dbSetOrder( 1 ) )
	AEJ->( dbSeek( xFilial( "AEJ" ) + cCompos ) )
	While AEJ->( !Eof() ) .And. xFilial( "AEJ" ) + cCompos == AEJ->( AEJ_FILIAL + AEJ_COMPOS )
		nSubComp += PMSTrunca( cTrunca ,ExecTemplate("CCTAEGCALC",.F.,.F.,{AEJ->AEJ_SUBCOM,cTrunca}) * AEJ->AEJ_QUANT ,nDecCst)
		AEJ->( dbSkip() )
	End

	If AEG->AEG_FERRAM > 0
		nFerram := nCustoB * AEG->AEG_FERRAM / 100
	Else
		nFerram := 0
	EndIf
	nFerram := Round(nFerram, nDecCst)

	If AEG->AEG_TIPO == "1" //Unitario
		nRet := pmsTrunca( "2", ( nCustoA + nCustoB + nCustoE + nCustoF + nFerram + nDesp + nSubComp ), nDecCst )
	Else
		If "E" $ PmsTPPrdE( AEG->AEG_TPPRDE )
			nRet := pmsTrunca( "2", ( ( nCustoA + nCustoB + nCustoE + nFerram + nDesp + nSubComp ) / AEG->AEG_PRODUC ) + nCustoF, nDecCst )
		Else
			nRet := pmsTrunca( "2", ( ( nCustoA + nCustoB + nFerram ) / AEG->AEG_PRODUC ) + nCustoE + nCustoF + nDesp + nSubComp, nDecCst )
		EndIf
	EndIf

EndIf

RestArea(aAreaAEG)
RestArea(aAreaAEH)
RestArea(aAreaAEI)
RestArea(aAreaAEJ)
RestArea(aAreaAJZ)
RestArea(aArea)

Return( nRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CCTAJUINI  º Autor ³ Reynaldo Miyashita  º Data ³ 02.02.2009º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Funcao para inicializacao dos valores dos browses do       º±±
±±º          ³ cadastro de composicao aux, duplicada a partir a           º±±
±±º          ³ funcao CCTAE2INI.                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template CCT                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function CCTAJUINI()

Local cAliasAtu	:= ParamIXB[1]
Local cAliasBco	:= IIf( cAliasAtu == "AJT", "AJU", "AEH" )
Local cAliasIns := IIf( cAliasAtu == "AJT", "AJY", "AJZ" )
Local cAliasSub	:= IIf( cAliasAtu == "AJT", "AJX", "AEJ" )
Local nPProd	:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliasBco + "_INSUMO"})
Local nPHrProd	:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliasBco + "_HRPROD"})
Local nPCusPrd	:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliasBco + "_CUSPRD"})
Local nPCustd 	:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliasBco + "_CUSTD"})
Local nPHrImpr	:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliasBco + "_HRIMPR"})
Local nPCusImp	:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliasBco + "_CUSIMP"})
Local nPGROrg 	:= aScan(aHeaderSV[1],{|x| AllTrim(x[2]) == cAliasBco + "_GRORGA"})

Local nPSubCom 	:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == cAliasSub + "_SUBCOM"})
Local nPCusSub 	:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == cAliasSub + "_CUSTO"})
Local nPQtdSub 	:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == cAliasSub + "_QUANT"})
Local nPTotSub 	:= aScan(aHeaderSV[3],{|x| AllTrim(x[2]) == cAliasSub + "_CUSIT"})
Local ny	   	:= 0

For ny := 1 to Len(aColsSV[1])                          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua o calculo do custo standard do insumo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAliasAtu == "AJZ"
		DbSelectArea( "AJZ" )
		AJZ->( DbSetOrder( 1 ) )
		AJZ->( DbSeek( xFilial( "AJZ" ) + aColsSV[1][ny][nPProd] ) )

		aColsSV[1][ny][nPGROrg]  := (cAliasIns)->&(cAliasIns + "_GRORGAO")
		aColsSV[1][ny][nPCusPrd] := (cAliasIns)->&(cAliasIns + "_CUSTD")
		aColsSV[1][ny][nPCusImp] := (cAliasIns)->&(cAliasIns + "_CUSTIMP")
	EndIf
Next nY 

//
// Calculo do custo da subcomposicao apenas se for composicao aux do projeto
//                                                                   =-=-=-=
If cAliasAtu == "AJT"
	For ny := 1 to Len(aColsSV[3])
		aColsSV[3][ny][nPCusSub] := PmsCusAJT( M->AJT_PROJET, M->AJT_REVISA, aColsSV[3][ny][nPSubCom]/*, aColsSV[3][ny][nPQtdSub]*/ )
		//aColsSV[3][ny][nPCusSub] := ExecTemplate("CCTAJTCALC",.F.,.F.,{aColsSV[3][ny][nPSubCom]})
		aColsSV[3][ny][nPTotSub] := aColsSV[3][ny][nPCusSub] * aColsSV[3][ny][nPQtdSub]
	Next nY
Else
	For ny := 1 to Len(aColsSV[3])
		aColsSV[3][ny][nPCusSub] := ExecTemplate("CCTAEGCALC",.F.,.F.,{aColsSV[3][ny][nPSubCom],'2'})
	Next nY
EndIf


aHeader		:= aClone(aHeaderSV[1])
aCols		:= aClone(aColsSV[1])

N := 1

If cAliasAtu == "AJT"
	ExecTemplate( "CCTAJTCUST", .F., .F., { 1, .F., cAliasAtu } )
Else
	ExecTemplate( "CCTAEGCUST", .F., .F., { 1, .F., cAliasAtu } )
EndIf

aHeaderSV[1]	:= aClone(aHeader)
aColsSV[1]		:= aClone(aCols)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o   ³CCTGetInsumos³ Autor ³ Totvs                 ³ Data ³ 17/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o³ Verifica quais insumos sao usados na composicao auxiliar      ³±±
±±³         ³ dentro de suas sub-composicoes e sub-insumos.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Params   ³ ExpC1 = Codigo do projeto                                     ³±±
±±³         ³ ExpC2 = Revisao do Projeto                                    ³±±
±±³         ³ ExpC3 = Tarefa                                                ³±±
±±³         ³ ExpC4 = Composicao Auxiliar                                   ³±±
±±³         ³ ExpA1 = Array com os inumos usados em toda a estrutura        ³±±
±±³         ³ ExpL1 = Considera os insumos da tarefa ou apenas da composicao³±±
±±³         ³ ExpN1 = Quantidade da Tarefa                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CCTGetInsumos( cProjet, cRevisa, cTarefa, cCompos, aInsumos, lInsPrj )
	Local aArea		:= {}
	Local aAreaAF9	:= AF9->( GetArea() )
	Local aAreaAEL	:= AEL->( GetArea() )
	Local aAreaAJY	:= AJY->( GetArea() )
	Local aAreaAJT	:= AJT->( GetArea() )
	Local aAreaAJU	:= AJU->( GetArea() )
	Local aAreaAEM	:= AEM->( GetArea() )
	Local aAreaAJX	:= AJX->( GetArea() )
	Local nInc		:= 0	
	Local nPosIns	:= 0

	Default cTarefa	:= ""
	Default cCompos	:= ""
	Default lInsPrj	:= .F.	

	// Estrutura: aInsumos
	// aInsumos[1] -> Codigo do Insumo
	// aInsumos[2] -> Quantidade

	// Se considera os insumos do projeto (considerando que o usuario pode 
	// alterar a quantidade na tarefa) ou a estrutura legitima da composicao.
	If lInsPrj
		DbSelectArea( "AF9" )
		AF9->( DbSetOrder( 1 ) )
		AF9->( DbSeek( xFilial( "AF9" ) + cProjet + cRevisa + cTarefa ) )
		While AF9->( !Eof() ) .AND. AF9->( AF9_FILIAL + AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == xFilial( "AF9" ) + cProjet + cRevisa + cTarefa
			DbSelectArea( "AEL" )
			AEL->( DbSetOrder( 1 ) )
			AEL->( DbSeek( xFilial( "AEL" ) + cProjet + cRevisa + cTarefa ) )
			While AEL->( !Eof() ) .AND. AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA ) == xFilial( "AEL" ) + cProjet + cRevisa + cTarefa
				If !Empty( cInsumo ) .AND. AEL->AEL_INSUMO <> cInsumo
					AEL->( DbSkip() )
					Loop
				EndIf

				nPosIns := aScan( aInsumos, { |x| x[1] == AEL->AEL_INSUMO } )
				If nPosIns > 0
					aInsumos[nPosIns][2] += AEL->AEL_QUANT
				Else
					aAdd( aInsumos, { AEL->AEL_INSUMO, AEL->AEL_QUANT } )
				EndIf

				AEL->( DbSkip() )
			End

			AF9->( DbSkip() )
		End

		// Verifico os insumos das sub-composicoes
		DbSelectArea( "AEN" )
		AEN->( DbSetOrder( 1 ) )
		AEN->( DbSeek( xFilial( "AEN" ) + cProjet + cRevisa + cTarefa ) )
		While AEN->( !Eof() ) .AND. AEN->( AEN_FILIAL + AEN_PROJET + AEN_REVISA + AEN_TAREFA ) == xFilial( "AEN" ) + cProjet + cRevisa + cTarefa
			CCTGetInsumos( cProjet, cRevisa, cTarefa, AEN->AEN_SUBCOM, @aInsumos, .F. )
			AJX->( DbSkip() )
		End
	Else
		DbSelectArea( "AJT" )                                                   		
		AJT->( DbSetOrder( 2 ) )
		AJT->( DbSeek( xFilial( "AJT" ) + cProjet + cRevisa + cCompos ) )
		While AJT->( !Eof() ) .AND. AJT->( AJT_FILIAL + AJT_PROJET + AJT_REVISA + AJT_COMPUN ) == xFilial( "AJT" ) + cProjet + cRevisa + cCompos
			DbSelectArea( "AJU" )
			AJU->( DbSetOrder( 2 ) )
			AJU->( DbSeek( xFilial( "AJU" ) + cProjet + cRevisa + cCompos ) )
			While AJU->( !Eof() ) .AND. AJU->( AJU_FILIAL + AJU_PROJET + AJU_REVISA + AJU_COMPUN ) == xFilial( "AJU" ) + cProjet + cRevisa + cCompos
				nPosIns := aScan( aInsumos, { |x| x[1] == AJU->AJU_INSUMO } )
				If nPosIns > 0
					aInsumos[nPosIns][2] += AJU->AJU_QUANT
				Else
					aAdd( aInsumos, { AJU->AJU_INSUMO, AJU->AJU_QUANT } )
				EndIf

				AJU->( DbSkip() )
			End

			AJT->( DbSkip() )
		End

		// Verifico os insumos das sub-composicoes
		DbSelectArea( "AJX" )
		AJX->( DbSetOrder( 2 ) )
		AJX->( DbSeek( xFilial( "AJX" ) + cProjet + cRevisa + cCompos ) )
		While AJX->( !Eof() ) .AND. AJX->( AJX_FILIAL + AJX_PROJET + AJX_REVISA + AJX_COMPUN ) == xFilial( "AJX" ) + cProjet + cRevisa + cCompos
			CCTGetInsumos( cProjet, cRevisa, cTarefa, AJX->AJX_SUBCOM, @aInsumos, .F. )
	
			AJX->( DbSkip() )
		End
	EndIf

	// Verifica os sub-insumos
	For nInc := 1 To Len( aInsumos )
		CCTGetSubIns( cProjet, cRevisa, aInsumos[nInc][1], @aInsumos )
	Next

	RestArea( aAreaAF9 )
	RestArea( aAreaAEL )
	RestArea( aAreaAJY )
	RestArea( aAreaAJT )
	RestArea( aAreaAJU )
	RestArea( aAreaAEM )
	RestArea( aAreaAJX )
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o   ³CCTGetSubIns ³ Autor ³ Totvs                 ³ Data ³ 17/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o³ Verifica quais insumos sao usados na composicao auxiliar      ³±±
±±³         ³ dentro de suas sub-composicoes e sub-insumos.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Params   ³ ExpC1 = Codigo do projeto                                     ³±±
±±³         ³ ExpC2 = Revisao do Projeto                                    ³±±
±±³         ³ ExpC3 = cInsumo                                               ³±±
±±³         ³ ExpA1 = Array com os inumos usados em toda a estrutura        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CCTGetSubIns( cProjet, cRevisa, cInsumo, aInsumos )
	Local aArea		:= {}
	Local nPosIns	:= 0

	// Verifico os sub-insumos
	DbSelectArea( "AEM" )
	AEM->( DbSetOrder( 2 ) )
	AEM->( DbSeek( xFilial( "AEM" ) + cProjet + cRevisa + cInsumo ) )
	While AEM->( !Eof() ) .AND. AEM->( AEM_FILIAL + AEM_PROJET + AEM_REVISA + AEM_INSUMO ) == xFilial( "AEM" ) + cProjet + cRevisa + cInsumo
		aArea := AEM->( GetArea() )

		If !Empty( AEM->AEM_SUBINS )
			nPosIns := aScan( aInsumos, { |x| x[1] == AEM->AEM_SUBINS } )
			If nPosIns > 0
				aInsumos[nPosIns][2] += AEM->AEM_QUANT
			Else
				aAdd( aInsumos, { AEM->AEM_SUBINS, AEM->AEM_QUANT } )
			EndIf

			// Verifica se o sub-insumos tambem tem sub-insumos
			CCTGetSubIns( cProjet, cRevisa, AEM->AEM_SUBINS, @aInsumos )
		EndIf

		RestArea( aArea )

		AEM->( DbSkip() )
	End
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AEJChkLoop º Autor ³Marcelo Akama          º Data ³26/09/09 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se uma composicao auxiliar entrara em loop se	  º±±
±±º          ³ inserida em outra composicao auxiliar (banco)              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AEJChkLoop(cComp, cPai)
Local aPai		:= {}
Local aFilho	:= {}
Local aArea		:= GetArea()
Local aAreaAEJ	:= AEJ->(GetArea())
Local cAux
Local nPos
Local lRet		:= .T.

dbSelectArea("AEJ")

dbSetOrder(1)
If AEJ->( dbSeek(xFilial("AEJ")+cPai) )
	AADD( aPai, AEJ->AEJ_COMPOS )
Else
	AADD( aPai, cPai )
EndIf
dbSetOrder(2)
cAux:=cPai
Do While AEJ->( dbSeek(xFilial("AEJ")+cAux) )
	cAux := AEJ->AEJ_COMPOS
	AADD( aPai, cAux )
EndDo

dbSetOrder(1)
If AEJ->( dbSeek(xFilial("AEJ")+cComp) )
	AADD( aFilho, {AEJ->AEJ_COMPOS, 0} )
	nPos := 1
	Do While nPos > 0
		aFilho[nPos][2]:=1
		AEJ->( dbSeek(xFilial("AEJ")+aFilho[nPos][1]) )
		Do While !AEJ->(Eof()) .And. AEJ->(AEJ_FILIAL+AEJ_COMPOS)==xFilial("AEJ")+aFilho[nPos][1]
			AADD( aFilho, {AEJ->AEJ_SUBCOM, 0} )
			AEJ->(dbSkip())
		EndDo
		nPos := ASCAN( aFilho, {|x| x[2]==0} )
	EndDo
Else
	AADD( aFilho, {cComp, 1} )
EndIf

nPos:=1
Do While lRet .And. nPos<=Len(aFilho)
	If ASCAN(aPai, aFilho[nPos][1])>0
		Aviso( STR0006, STR0005, { "Ok" } ) // "Erro de recursividade na estrutura da composicao"
		lRet:=.F.
	EndIf
	nPos++
EndDo

RestArea(aAreaAEJ)
RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJXChkLoop º Autor ³Marcelo Akama          º Data ³26/09/09 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se uma composicao auxiliar entrara em loop se	  º±±
±±º          ³ inserida em outra composicao auxiliar (projeto)			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AJXChkLoop(cProj, cRev, cComp, cPai)
Local aPai		:= {}
Local aFilho	:= {}
Local aArea		:= GetArea()
Local aAreaAJX	:= AJX->(GetArea())
Local cAux
Local nPos
Local lRet		:= .T.

dbSelectArea("AJX")

dbSetOrder(2)
If AJX->( dbSeek(xFilial("AJX")+cProj+cRev+cPai) )
	AADD( aPai, AJX->AJX_COMPUN )
Else
	AADD( aPai, cPai )
EndIf
dbSetOrder(5)
cAux:=cPai
Do While AJX->( dbSeek(xFilial("AJX")+cProj+cRev+cAux) )
	cAux := AJX->AJX_COMPUN
	AADD( aPai, cAux )
EndDo

dbSetOrder(2)
If AJX->( dbSeek(xFilial("AJX")+cProj+cRev+cComp) )
	AADD( aFilho, {AJX->AJX_COMPUN, 0} )
	nPos := 1
	Do While nPos > 0
		aFilho[nPos][2]:=1
		AJX->( dbSeek(xFilial("AJX")+cProj+cRev+aFilho[nPos][1]) )
		Do While !AJX->(Eof()) .And. AJX->(AJX_FILIAL+AJX_PROJET+AJX_REVISA+AJX_COMPUN)==xFilial("AJX")+cProj+cRev+aFilho[nPos][1]
			AADD( aFilho, {AJX->AJX_SUBCOM, 0} )
			AJX->(dbSkip())
		EndDo
		nPos := ASCAN( aFilho, {|x| x[2]==0} )
	EndDo
Else
	AADD( aFilho, {cComp, 1} )
EndIf

nPos:=1
Do While lRet .And. nPos<=Len(aFilho)
	If ASCAN(aPai, aFilho[nPos][1])>0
		Aviso( STR0006, STR0005, { "Ok" } ) // "Erro de recursividade na estrutura da composicao"
		lRet:=.F.
	EndIf
	nPos++
EndDo

RestArea(aAreaAJX)
RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AEJGetSubs º Autor ³Marcelo Akama          º Data ³05/10/09 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna uma array com as subcomposicoes filhas (banco)	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AEJGetSubs(cComp, aRet, lSelf)
Local aFilhos	:= {}
Local aArea		:= GetArea()
Local aAreaAEJ	:= AEJ->(GetArea())
Local nPos
Local nComp

DEFAULT lSelf	:= .F.
DEFAULT aRet	:= {}

dbSelectArea("AEJ")
dbSetOrder(1)
If AEJ->( dbSeek(xFilial("AEJ")+cComp) )
	AADD( aFilhos, {AEJ->AEJ_COMPOS, 2} )
	nPos := 1
	Do While nPos > 0
		aFilhos[nPos][2]:=1
		AEJ->( dbSeek(xFilial("AEJ")+aFilhos[nPos][1]) )
		Do While !AEJ->(Eof()) .And. AEJ->(AEJ_FILIAL+AEJ_COMPOS)==xFilial("AEJ")+aFilhos[nPos][1]
		    If ASCAN( aFilhos, {|x| x[1] == AEJ->AEJ_SUBCOM} ) == 0
				AADD( aFilhos, {AEJ->AEJ_SUBCOM, 0} )
			EndIf
			AEJ->(dbSkip())
		EndDo
		nPos := ASCAN( aFilhos, {|x| x[2]==0} )
	EndDo
Else
	AADD( aFilhos, {cComp, 2} )
EndIf

nComp := IIf(lSelf,2,1)
AEVAL(aFilhos, { |x| IIf(x[2]<=nComp .And. ASCAN( aRet, x[1] ) == 0, AADD(aRet, x[1]), ) })
aRet:=ASORT(aRet)

RestArea(aAreaAEJ)
RestArea(aArea)

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJXGetSubs º Autor ³Marcelo Akama          º Data ³05/10/09 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna uma array com as subcomposicoes filhas (projeto)	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AJXGetSubs(cProj, cRev, cComp, aRet, lSelf)
Local aFilhos	:= {}
Local aArea		:= GetArea()
Local aAreaAEJ	:= AJX->(GetArea())
Local nPos
Local nComp

DEFAULT lSelf	:= .F.
DEFAULT aRet	:= {}

dbSelectArea("AJX")
dbSetOrder(2)
If AJX->( dbSeek(xFilial("AJX")+cProj+cRev+cComp) )
	AADD( aFilhos, {AJX->AJX_COMPUN, 2} )
	nPos := 1
	Do While nPos > 0
		aFilhos[nPos][2]:=1
		AJX->( dbSeek(xFilial("AJX")+cProj+cRev+aFilhos[nPos][1]) )
		Do While !AJX->(Eof()) .And. AJX->(AJX_FILIAL+AJX_PROJET+AJX_REVISA+AJX_COMPUN)==xFilial("AJX")+cProj+cRev+aFilhos[nPos][1]
		    If ASCAN( aFilhos, {|x| x[1] == AJX->AJX_SUBCOM} ) == 0
				AADD( aFilhos, {AJX->AJX_SUBCOM, 0} )
			EndIf
			AJX->(dbSkip())
		EndDo
		nPos := ASCAN( aFilhos, {|x| x[2]==0} )
	EndDo
Else
	AADD( aFilhos, {cComp, 2} )
EndIf

nComp := IIf(lSelf,2,1)
AEVAL(aFilhos, { |x| IIf(x[2]<=nComp .And. ASCAN( aRet, x[1] ) == 0, AADD(aRet, x[1]), ) })
aRet:=ASORT(aRet)

RestArea(aAreaAEJ)
RestArea(aArea)

Return aRet


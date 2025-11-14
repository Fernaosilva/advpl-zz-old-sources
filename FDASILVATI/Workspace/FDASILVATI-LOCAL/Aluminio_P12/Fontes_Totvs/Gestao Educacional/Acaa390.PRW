#INCLUDE "Acaa390.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA390  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 03/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calendario Academico                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³                                          ³ Data ³          ³±±
±±³          ³                                          ³      ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Acaa390()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o dicionario de dados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()          
//Verifica se existem ou não tabelas novas na base
Private lExistJDW := TCCanOpen(RetSqlName("JDW"))
Private lExistJDY := TCCanOpen(RetSqlName("JDY"))

Private aRotina	:= MenuDef()	// Implementa Menu Funcional
Private cCadastro := STR0006 //"Cadastro de Calendario Academico"
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {} 
Private aPosObj   := {} 
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario

Private aMemos 	  := 	{{ "JBV_MEMO1  ", "JBV_OBS   " }}

Private aCursos  := {}
Private AHCursos := {}
Private aReque   := {}
Private AHReque  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

AAdd( aObjects, { 315,  70, .T., .T. } )
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACmBrowse( 6, 1,22,75,"JBV")

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA390Inc ³ Autor ³ Priscila Arruda Prado ³ Data ³ 03/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de inclusao de Calendario Academico                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA390Inc(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA390                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA390Inc(cAlias,nReg,nOpc)
Local oDlg 		                        							   							// Janela de dados
Local nSavRec := JBV->(RecNo())    			 													// Guarda posicao da linha da MBrowse      
Local aExibe  := {"JBV_COD","JBV_DESC","JBV_ANOLET","JBV_PERLET","JBV_UNIDAD","JBV_DUNID"}		// Campos exibidos na Enchoice()
Local aAltera := {"JBV_DESC","JBV_ANOLET","JBV_PERLET","JBV_UNIDAD"}							// Campo editavel da Enchoice()
Local nOpca   := 0  																			// Recebe o valor de saida da DIALOG - Quando "1" 
Local cCampos := "JBV_ITEM|JBV_TIPOAT|JBV_ATIVID|JBV_DTINI|JBV_DTFIM|JBV_TIPO|JBV_DTIPO|JBV_OBS"// Campos a serem exibidos na GetDados
Local nSaveSX8:= GetSX8Len()
Local cCpoVar := "JBV_COD|JBV_DESC|JBV_ANOLET|JBV_PERLET|JBV_UNIDAD|JBV_DUNID"					// Campos para criacao de variaveis de memoria
Local aButtons := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis Privates   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nUsado := 0
Private nCnt   := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private oGetd 

aCursos  := {}
AHCursos := {}
aReque   := {}
AHReque  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para geracao de variaveis de memoria  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAMemory(cAlias,cCpoVar)

dbSelectArea("SX3")
MsSeek(cAlias)

If lExistJDW
	aadd(aButtons,{"BUDGET"   ,{|| ACA390REQ(nOpc,nreg)},STR0015})
Endif
If lExistJDY
	aadd(aButtons,{"AUTOM"    ,{|| ACA390CUR(nOpc,nreg)},STR0016})
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (x3_arquivo == cAlias)
	
	If X3USO(x3_usado) .And. cNivel >= x3_nivel .and. Trim(x3_Campo)$cCampos
	
		nUsado++
		
		Aadd(aHeader,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_arquivo, x3_context } )
			
	EndIf
	
	If X3_PROPRI = "U" .and. x3_CONTEXT = "R"     
   		Aadd(aAltera, Alltrim(X3_CAMPO))
	EndIf

	dbSkip()
	
Enddo
		
Private aCols[1][nUsado+1]

dbSelectArea("SX3")
MsSeek(cAlias)

nUsado:=0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o aCols com 1 linha vazia para Inclusao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (x3_arquivo == cAlias)

	If X3USO(x3_usado) .And. cNivel >= x3_nivel .and. Trim(x3_Campo)$cCampos
		
		nUsado++
		
		If x3_tipo == "C"
			aCols[1][nUsado] := Space(x3_tamanho)
		ElseIf x3_tipo == "N"
			aCols[1][nUsado] := 0
		ElseIf x3_tipo == "D"
			aCols[1][nUsado] := CtoD("  /  /  ")
		Elseif X3_TIPO == "M"
			aCols[1][nUsado] := " "
		Else
			aCols[1][nUsado] := .F.
		Endif
		If x3_context == "V"
			aCols[1][nUsado] := CriaVar(alltrim(x3_campo))
		Endif

		If AllTrim(aHeader[nUsado][2]) == "JBV_ITEM"                         	
			aCols[1][nUsado] := "01"
		EndIf

	Endif

	dbSkip()

Enddo 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCols[1][nUsado+1] := .F.

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( cAlias, nReg, nOpc,,,,aExibe, aPosObj[1], aAltera, , , , , , ,.T. )

	nCnt	:= Len(aCols)
	oGetd	:=MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"ACA390LOk","ACA390TOk","+JBV_ITEM",.T.)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,aButtons) 

IF nOpcA == 1 // Operacao de inclusao confirmada
	Begin Transaction
		ACA390Grava(nOpc,nSaveSX8)
	End Transaction

Else

	RollBackSX8()

Endif

JBV->( msUnlockAll() )
dbSelectArea(cAlias)
dBGoTo(nSavRec)

Return nOpca

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA390Vis ³ Autor ³ Priscila Arruda Prado ³ Data ³ 03/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de visualizacao do Calendario Academico             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA390Vis(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA390                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA390Vis(cAlias,nReg,nOpc)
Local oDlg                          			        											// Janela de dados
Local nSavRec := JBV->(RecNo())    			 													// Guarda posicao da linha da MBrowse      
Local cKeyJBV := cFilial+JBV->JBV_COD																// Chave para busca de registros na tabela
Local aExibe  := {"JBV_COD","JBV_DESC","JBV_ANOLET","JBV_PERLET","JBV_UNIDAD","JBV_DUNID"}			// Campos exibidos na Enchoice()
Local cCpoVar := "JBV_COD|JBV_DESC|JBV_ANOLET|JBV_PERLET|JBV_UNIDAD|JBF_DUNID"						// Campos para criacao de variaveis de memoria
Local nCnt    := 0			 																		// Contador de registros para geracao do aCols
Local cCampos := "JBV_ITEM|JBV_TIPOAT|JBV_ATIVID|JBV_DTINI|JBV_DTFIM|JBV_TIPO|JBV_DTIPO|JBV_OBS"	// Campos a serem exibidos na GetDados
Local nOpca   := 0 				 																	// Recebe o valor de saida da DIALOG - Quando "1" 
Local nA      := 0																					// operacao foi confirmada
Local aButtons := {}
Local lExistJDW := TCCanOpen(RetSqlName("JDW"))
Local lExistJDY := TCCanOpen(RetSqlName("JDY"))


Private nUsado := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private oGetd 

If lExistJDW
	aadd(aButtons,{"BUDGET"   ,{|| ACA390REQ(nOpc,nreg)},STR0015})
Endif
If lExistJDY
	aadd(aButtons,{"AUTOM"    ,{|| ACA390CUR(nOpc,nreg)},STR0016})
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para geracao de variaveis de memoria  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAMemory(cAlias,cCpoVar)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para campos Memos Virtuais.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("aMemos") == "A"
	For nA := 1 To Len(aMemos)
		cMemo := aMemos[nA][2]

		If ExistIni(cMemo)
			&cMemo := InitPad(SX3->X3_RELACAO)
		Else
			&cMemo := ""
		EndIf
	Next nA
EndIf

dbSelectArea("SX3")
MsSeek(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (x3_arquivo == cAlias)
	
	If X3USO(x3_usado) .And. cNivel >= x3_nivel .and.Trim(x3_Campo)$cCampos
	
		nUsado++
		
		Aadd(aHeader,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_arquivo, x3_context } )
			
	EndIf

	dbSkip()
	
Enddo
		
dbSelectArea("JBV")
dbSetOrder(1)   

MsSeek(cKeyJBV,.t.)

nCnt := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varre tabela para apurar com quantas linhas devera ser gerado o aCols ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While JBV->JBV_FILIAL+JBV->JBV_COD == cKeyJBV
	
	nCnt++
	
	dbSkip()
	
EndDo
DbGotop()
Private aCols[nCnt][nUsado+1]

MsSeek(cKeyJBV,.t.)

nCnt := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varre tabela para alimentar as colunas do aCols ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While JBV->JBV_FILIAL+JBV->JBV_COD == cKeyJBV

	nCnt++

	dbSelectArea("SX3")
	MsSeek(cAlias)
	
	nUsado:=0
	
	While !Eof() .And. (x3_arquivo == cAlias)
	
		If X3USO(x3_usado) .And. cNivel >= x3_nivel .and.Trim(x3_Campo)$cCampos
			
			nUsado++

			If x3_context == "V"  // Campo virtual
				aCols[nCnt][nUsado] := CriaVar(AllTrim(x3_campo))
			Else
				aCols[nCnt][nUsado] := &(cAlias+"->"+x3_campo)
			EndIf	
			
		Endif
		
		dbSkip()
		
	Endd 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols[nCnt][nUsado+1] := .F.

	dbSelectArea("JBV")
	dbSkip()
	
EndDo

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( cAlias, nReg, nOpc,,,,aExibe, aPosObj[1],, , , , , , ,.T. )

	oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"AllwaysTrue","AllwaysTrue",,.T.)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| oDlg:End()},{||oDlg:End()},,aButtons)

dbSelectArea(cAlias)
dBGoTo(nSavRec)

Return nOpca


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA390Alt ³ Autor ³ Priscila Arruda Prado ³ Data ³ 03/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de alteracao do Calendario Academico                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA390Alt(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA390                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA390Alt(cAlias,nReg,nOpc)
Local oDlg                              	  			   					// Janela de dados
Local nSavRec := JBV->(RecNo()) 		    								// Guarda posicao da linha da MBrowse      
Local cKeyJBV := cFilial+JBV->JBV_COD										// Chave para busca de registros na tabela
Local cCampos := "JBV_ITEM|JBV_TIPOAT|JBV_ATIVID|JBV_DTINI|JBV_DTFIM|JBV_TIPO|JBV_DTIPO|JBV_OBS"	// Campos a serem exibidos na GetDados
Local aExibe  := {"JBV_COD","JBV_DESC","JBV_ANOLET","JBV_PERLET","JBV_UNIDAD","JBV_DUNID"}			// Campos exibidos na Enchoice()
Local aAltera := {"JBV_DESC","JBV_ANOLET","JBV_PERLET","JBV_UNIDAD"}						// Campo editavel da Enchoice()
Local nCnt    := 0 															// Contador de registros para geracao do aCols
Local nOpca   := 0  														// Recebe o valor de saida da DIALOG - Quando "1" 
Local aButtons := {}
																			// operacao foi confirmada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis Privates   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nUsado := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private oGetd 

aCursos  := {}
AHCursos := {}
aReque   := {}
AHReque  := {}

If lExistJDW
	aadd(aButtons,{"BUDGET"   ,{|| ACA390REQ(nOpc,nreg)},STR0015})
Endif
If lExistJDY
	aadd(aButtons,{"AUTOM"    ,{|| ACA390CUR(nOpc,nreg)},STR0016})
Endif

if !SoftLock("JBV") // bloqueia o registro nas rotinas de alteracao e exclusao
	Return
endif

ACAMemory(cAlias,cCampos)

dbSelectArea("SX3")
MsSeek(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (x3_arquivo == cAlias)
	
	If X3USO(x3_usado) .And. cNivel >= x3_nivel .and.Trim(x3_Campo)$cCampos
	
		nUsado++
		
		Aadd(aHeader,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_arquivo, x3_context } )
			
	EndIf

	dbSkip()
	
Enddo
		
dbSelectArea("JBV")
dbSetOrder(1)   

MsSeek(cKeyJBV,.T.)

nCnt := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varre tabela para apurar com quantas linhas devera ser gerado o aCols ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While JBV->JBV_FILIAL+JBV->JBV_COD == cKeyJBV
	
	nCnt++
	
	dbSkip()
	
EndDo

DbGoTop()

Private aCols[nCnt][nUsado+1]

MsSeek(cKeyJBV)

nCnt := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varre tabela para alimentar as colunas do aCols ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While JBV->JBV_FILIAL+JBV->JBV_COD == cKeyJBV

	nCnt++

	dbSelectArea("SX3")
	MsSeek(cAlias)
	
	nUsado:=0
	
	While !Eof() .And. (x3_arquivo == cAlias)
	
		If X3USO(x3_usado) .And. cNivel >= x3_nivel .and.Trim(x3_Campo)$cCampos
			
			nUsado++

			If x3_context == "V" 
				aCols[nCnt][nUsado] := CriaVar(AllTrim(x3_campo))
			Else
				aCols[nCnt][nUsado] := &(cAlias+"->"+x3_campo)
			EndIf	
			
		Endif
		
		dbSkip()
		
	Enddo 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols[nCnt][nUsado+1] := .F.

	dbSelectArea("JBV")
	dbSkip()
	               
EndDo

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
EnChoice( cAlias, nReg, nOpc,,,,aExibe, aPosObj[1], aAltera, , , , , , ,.T. )

oGetd	:=MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"ACA390LOk","ACA390TOk","+JBV_ITEM",.T.)

ACA390Lok()

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,aButtons) 
          
If nOpcA == 1 // Operacao de alteracao confirmada
	Begin Transaction
		ACA390Grava(nOpc)
	End Transaction
Endif
                                  
JBV->( msUnlockAll() )

dbSelectArea(cAlias)
dBGoTo(nSavRec)

Return nOpca

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA390Exc ³ Autor ³ Priscila Arruda Prado ³ Data ³ 03/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de exclusao de Calendario Academico                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA390Exc(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA390                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA390Exc(cAlias,nReg,nOpc)
Local oDlg                          			       					 	// Janela de dados
Local lRet    := .T.
Local nSavRec := JBV->(RecNo())   			  							 	// Guarda posicao da linha da MBrowse      
Local cQuery  := ""
Local cKeyJBV := cFilial+JBV->JBV_COD						               	// Chave para busca de registros na tabela
Local cCampos := "JBV_ITEM|JBV_TIPOAT|JBV_ATIVID|JBV_DTINI|JBV_DTFIM|JBV_TIPO|JBV_DTIPO|JBV_OBS"	// Campos a serem exibidos na GetDados
Local aExibe  := {"JBV_COD","JBV_DESC","JBV_ANOLET","JBV_PERLET","JBV_UNIDAD","JBV_DUNID"}			// Campos exibidos na Enchoice()
Local nCnt    := 0 															// Contador de registros para geracao do aCols
Local nOpca   := 0  														// Recebe o valor de saida da DIALOG - Quando "1" 
Local aButtons := {}
aCursos  := {}
AHCursos := {}
aReque   := {}
AHReque  := {}

If lExistJDW
	aadd(aButtons,{"BUDGET"   ,{|| ACA390REQ(nOpc,nreg)},STR0015})
Endif
If lExistJDY
	aadd(aButtons,{"AUTOM"    ,{|| ACA390CUR(nOpc,nreg)},STR0016})
Endif
																			// operacao foi confirmada
if !SoftLock("JBV") // bloqueia o registro nas rotinas de alteracao e exclusao
	Return
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o calendario pode ser excluido ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "Select Count(*) QUANT "
cQuery += "  From " + RetSqlName("JAR") + " JAR "
cQuery += " Where JAR_FILIAL = '" + xFilial("JAR")  + "' "
cQuery += "   and JAR_CALACA = '" + JBV->JBV_COD + "' "
cQuery += "   and D_E_L_E_T_ != '*' "
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )

lRet := ( QRYEXC->QUANT == 0 )

QRYEXC->( dbCloseArea() )
dbSelectArea("JBV")

If ! lRet

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclusao nao podera ser efetuada pois este calendario esta sendo usado ³
	//³por algum curso vigente.                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA390_06")
	
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicao de variaveis Privates   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private nUsado := 0
	Private aTela[0][0]
	Private aGets[0]
	Private aHeader[0]
	Private oGetd 
	
	ACAMemory(cAlias,cCampos)
	
	dbSelectArea("SX3")
	MsSeek(cAlias)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera o aHeader para os campos da GetDados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof() .And. (x3_arquivo == cAlias)
		
		If X3USO(x3_usado) .And. cNivel >= x3_nivel .and.Trim(x3_Campo)$cCampos
		
			nUsado++
			
			Aadd(aHeader,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
				x3_tamanho, x3_decimal, x3_valid,;
				x3_usado, x3_tipo, x3_arquivo, x3_context } )
				
		EndIf
	
		dbSkip()
		
	Enddo
			
	dbSelectArea("JBV")
	dbSetOrder(1)   
	
	MsSeek(cKeyJBV,.T.)
	
	nCnt := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Varre tabela para apurar com quantas linhas devera ser gerado o aCols ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While JBV->JBV_FILIAL+JBV->JBV_COD == cKeyJBV
		
		nCnt++
		
		dbSkip()
		
	EndDo
	
	DbGoTop()
	
	Private aCols[nCnt][nUsado+1]
	
	MsSeek(cKeyJBV,.T.)
	
	nCnt := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Varre tabela para alimentar as colunas do aCols ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While JBV->JBV_FILIAL+JBV->JBV_COD == cKeyJBV
	
		nCnt++
	
		dbSelectArea("SX3")
		MsSeek(cAlias)
		
		nUsado:=0
		
		While !EOF() .And. (x3_arquivo == cAlias)
		
			IF X3USO(x3_usado) .And. cNivel >= x3_nivel .and.TRIM(x3_Campo)$cCampos
				
				nUsado++
	
				If x3_context == "V"
					aCols[nCnt][nUsado] := CriaVar(AllTrim(x3_campo))
				Else
					aCols[nCnt][nUsado] := &(cAlias+"->"+x3_campo)
				EndIf	
				
			Endif
			
			dbSkip()
			
		End 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCOLS[nCnt][nUsado+1] := .F.
	
		dbSelectArea("JBV")
		dbSkip()
		
	EndDo
	
	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
		EnChoice( cAlias, nReg, nOpc,,,,aExibe, aPosObj[1],, , , , , , ,.T. )
	
		oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"AllwaysTrue","AllwaysTrue",,.T.)
	ACA390Lok()
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| (nOpca:=1,oDlg:End())},{||oDlg:End()},,aButtons) 
	
	IF nOpcA == 1  // Operacao de exclusao confirmada
		Begin Transaction
			ACA390Grava(nOpc)
		End Transaction
	Endif
	
EndIf

JBV->( msUnlockall() )

dbSelectArea("JBV")
dBGoTo(nSavRec)

Return nOpca


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA390Tok³ Autor ³ Priscila Arruda Prado ³ Data ³ 03/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linhas da Getdados   								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA390Tok()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA390		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA390Tok()
Local lRet 			:= .T. 	// Conteudo de retorno
Local nInd 			:= 0		// Indexador de laco For/Next  		
Local nPosDtIni 	:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_DTINI"})
Local nPosDtFim 	:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_DTFIM"})
Local nPosTipo  	:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_TIPO"})
Local nPosTipoAt	:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_TIPOAT"})
Local lExclui		:= aScan( aCols, {|x| !x[len(x)] } ) == 0

if lExclui
	if Aviso( STR0007, STR0008, { STR0009, STR0010 }, 2 ) == 1 	//"Aviso"###"A eliminação de todas a linhas irá causar a exclusão do Calendário."###"Confirma"###"Cancela"
		JAR->( dbSetOrder(2) )
		JAR->( dbSeek( xFilial("JAR")+M->JBV_ANOLET+M->JBV_PERLET ) )
		while lRet .and. JAR->( !eof() ) .and. JAR->( JAR_FILIAL+JAR_ANOLET+JAR_PERIOD ) == xFilial("JAR")+M->JBV_ANOLET+M->JBV_PERLET
			if JAR->JAR_CALACA == M->JBV_COD
				Help(" ",1,"ACAA390_06")
				lRet := .F.
			endif
			JAR->( dbSkip() )
		end
	else
		lRet := .F.
	endif
endif

if lRet
	For nInd:=1 To Len(aCols)
		If nPosTipoAt > 0
			If !GDDeleted( nInd ) .and. ( Empty( aCols[nInd][nPosDtIni]) .or. Empty( aCols[nInd][nPosDtFim]) .or. Empty( aCols[nInd][nPosTipo]) .or. Empty( aCols[nInd][nPosTipoAt]))
				Help(" ",1,"ACAA390_03")
				lRet := .F.
				Exit
			EndIf
		Else
			If !GDDeleted( nInd ) .and. ( Empty( aCols[nInd][nPosDtIni]) .or. Empty( aCols[nInd][nPosDtFim]) .or. Empty( aCols[nInd][nPosTipo]))
				Help(" ",1,"ACAA390_03")
				lRet := .F.
				Exit
			EndIf		
		Endif
	Next
endif

Return ( lRet )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA390Lok³ Autor ³ Priscila Arruda Prado ³ Data ³ 03/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados   								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA390Lok()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA390		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA390Lok()
Local lRet 			:= .T.  // Conteudo de retorno
Local nPosDtIni 	:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_DTINI"})
Local nPosDtFim 	:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_DTFIM"})
Local nPosTipo  	:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_TIPO" })
Local nPosTipoAt	:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_TIPOAT" })
Local lValid    	:= GetNewPar("MV_ACCALAC",.F.)    // Veirifica se deve ou não ser efetuada a validação do período de inclusão 
                                                  // no Calendário Acadêmico
If GdDeleted(n)
	Return .T.
Endif

If nPosTipoAt > 0

	If	( !aCols[n][Len(aHeader)+1] ) .and. ( Empty( aCols[n][nPosDtIni]) .or. Empty( aCols[n][nPosDtFim]) .or. Empty( aCols[n][nPosTipo]) .or. Empty( aCols[n][nPosTipoAt]) ) 

		Help(" ",1,"ACAA390_03")
		
		lRet := .F.
	
	Else
		
		if Year( aCols[n][nPosDtIni] ) <> Val( M->JBV_ANOLET )  .OR. Year( aCols[n][nPosDtFim] )  <> Val( M->JBV_ANOLET )
			if !lValid
				If aCols[n][nPosTipoAt] == '2' //Matricula
					If Year( aCols[n][nPosDtIni] ) < Val( M->JBV_ANOLET )  .OR. Year( aCols[n][nPosDtFim] )  < Val( M->JBV_ANOLET )
						lRet := .T.
					Endif
				Else
			    	MsgAlert(STR0011) 	// A data informada nao coincide com o ano letivo informado
					lRet := .F.
				Endif
			else
				lRet := .T.
			Endif
		else
			lRet := .T.
		endif
		
	EndIf
Else
	If	( !aCols[n][Len(aHeader)+1] ) .and. ( Empty( aCols[n][nPosDtIni]) .or. Empty( aCols[n][nPosDtFim]) .or. Empty( aCols[n][nPosTipo]))
	
		Help(" ",1,"ACAA390_03")
		
		lRet := .F.
	
	Else
		
		if Year( aCols[n][nPosDtIni] ) <> Val( M->JBV_ANOLET )  .OR. Year( aCols[n][nPosDtFim] )  <> Val( M->JBV_ANOLET )
			if !lValid
		    	MsgAlert(STR0011) 	// A data informada nao coincide com o ano letivo informado
				lRet := .F.
			else
				lRet := .T.
			Endif
		else
			lRet := .T.
		endif
		
	Endif
Endif

While lRet .AND. Len(aCursos) <> Len(aCols)
	aadd(aCursos,{})
Enddo

While lRet .AND. Len(aReque) <> Len(aCols)
	aadd(aReque,{})
Enddo

Return ( lRet )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA390Grava³ Autor ³ Priscila Arruda Prado ³ Data ³ 03/12/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao dos dados na tabela JBV (Calendario Academico)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA390Grava(nOpc)					    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc = 3-Inclusao,4-Alteracao,5-Exclusao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA390	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA390Grava(nOpc,nSaveSX8)
Local lRet 		:= .T.	// Conteudo de retorno 
Local nInd   	:= 0	// Indexador de laco For/Next
Local nPosItem  := aScan(aHeader,{|x| Alltrim(x[2]) == "JBV_ITEM" })
Local nPosDtIni := Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_DTINI"})
Local nPosDtFim := Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_DTFIM"})
Local nPosTipo  := Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_TIPO" })
Local nPosTipoAt:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_TIPOAT" })
Local nPosObs   := Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_OBS"  })
Local i         := 0
//Posicao do aHeader de Cursos
Local nPosCurPad := aScan(aHCursos,{|x| Alltrim(x[2]) == "JDY_CURPAD" })
Local nPosTurno  := Ascan(aHCursos,{|x| Alltrim(x[2]) == "JDY_TURNO"})
Local nPosPerLet := Ascan(aHCursos,{|x| Alltrim(x[2]) == "JDY_PERLET"})
//Posicao do aHeader de Requerimentos
Local nPosTipreq := Ascan(aHReque,{|x| Alltrim(x[2]) == "JDW_TIPREQ"})
Local nPosPago   := Ascan(aHReque,{|x| Alltrim(x[2]) == "JDW_PAGO"})
Local nPosTipoPag:= Ascan(aHReque,{|x| Alltrim(x[2]) == "JDW_TIPO"})
Local nPosAtivid := Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_ATIVID"})
Local aArea 	 := GetArea()  
Local cQuery     := ""
Local nCont		 := 0
dbSelectArea("JBV") // Calendario financeiro
dbSetOrder(1) 		// Codigo

If (nOpc == 5) // Exclusao

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui os registros do Arquivo JBV             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MsSeek(xFilial("JBV")+M->JBV_COD)

		While JBV_FILIAL+JBV->JBV_COD == xFilial("JBV")+M->JBV_COD
	
			RecLock("JBV", .F.)
			
			dbDelete()
			
			JBV->(MsUnLock())
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exclui campo memo ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  	MSMM(JBV->JBV_MEMO1,,,,2) 

			dbSelectArea("JBV")
			dbSkip()
		
		EndDo
        
	EndIf
	
	If lExistJDY

		DbSelectArea("JDY")
		DbSetOrder(1)
		If MsSeek(xFilial("JDY")+M->JBV_COD)
	
			While JDY_FILIAL+JDY->JDY_COD == xFilial("JDY")+M->JBV_COD
		
				RecLock("JDY", .F.)
				dbDelete()
				JDY->(MsUnlock())
				dbSelectArea("JDY")
				dbSkip()
			EndDo
		Endif	
	Endif
	If lExistJDW

		DbSelectArea("JDW")
		DbSetOrder(1)
		If MsSeek(xFilial("JDW")+M->JBV_COD)
	
			While JDW_FILIAL+JDW->JDW_COD == xFilial("JDW")+M->JBV_COD
		
				RecLock("JDW", .F.)
				dbDelete()
				JDW->(MsUnlock())
				dbSelectArea("JDW")
				dbSkip()
			EndDo
		Endif	
	Endif
	dbSelectArea("JBV")
	
EndIf

If (nOpc == 3) .or. (nOpc == 4) // Inclusao ou Alteracao

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Varre aCols considerando somente linhas validas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aCols := aSort( aCols,,, { |x,y| x[2]+x[3] < y[2]+y[3] } )

	For nInd:=1 To Len(aCols)
	    aCols[nInd][nPosItem] := STRZERO(nInd,TamSX3("JBV_ITEM")[1])
		If ( aCols[nInd][Len(aHeader)+1] ) 

			If JBV->(MsSeek(xFilial("JBV")+M->JBV_COD+aCols[nInd][nPosItem]))

				RecLock("JBV",.F.)

				JBV->(dbDelete())
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exclui campo memo ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  	MSMM(JBV->JBV_MEMO1,,,,2) 
			  	
				JBV->(MsUnLock())
				
			EndIf
			If lExistJDW

				JDW->(dbSetOrder(1))
				If JDW->(MsSeek(xFilial("JDW")+M->JBV_COD+aCols[nInd][nPosItem]))
					While JDW->(!EOF()) .AND. JDW->(JDW_FILIAL+JDW_COD+JDW_ITEM) == xFilial("JDW")+M->JBV_COD+aCols[nInd][nPosItem]
						RecLock("JDW",.F.)
						JDW->(dbDelete())
						JDW->(MsUnLock())
						JDW->(dbSkip())
					End
				
				Endif
			Endif
			If lExistJDY

				JDY->(dbSetOrder(1))
				If JDY->(MsSeek(xFilial("JDY")+M->JBV_COD+aCols[nInd][nPosItem]))
					While JDY->(!EOF()) .AND. JDY->(JDY_FILIAL+JDY_COD+JDY_ITEM) == xFilial("JDY")+M->JBV_COD+aCols[nInd][nPosItem]
						RecLock("JDY",.F.)
						JDY->(dbDelete())
						JDY->(MsUnLock())
						JDY->(dbSkip())
					End
	
				Endif
			Endif
		Else
			If JBV->(MsSeek(xFilial("JBV")+M->JBV_COD+aCols[nInd][nPosItem]))
				RecLock("JBV",.F.)
			Else	
				RecLock("JBV",.T.)
				JBV->JBV_FILIAL := xFilial("JBV")
				JBV->JBV_COD    := M->JBV_COD
				JBV->JBV_ANOLET := M->JBV_ANOLET
				JBV->JBV_PERLET := M->JBV_PERLET
				JBV->JBV_ITEM   := aCols[nInd][nPosItem]
			EndIf    
			JBV->JBV_DESC   := M->JBV_DESC

			If !Empty(JBV->( FieldPos("JBV_UNIDAD") ))
				JBV->JBV_UNIDAD := M->JBV_UNIDAD
			Endif

			JBV->JBV_DTINI  := aCols[nInd][nPosDtIni]
			JBV->JBV_DTFIM  := aCols[nInd][nPosDtFim] 
			JBV->JBV_TIPO   := aCols[nInd][nPosTipo]
			If nPosTipoAt > 0 
				JBV->JBV_TIPOAT := aCols[nInd][nPosTipoat]
			Endif
			If !Empty(JBV->( FieldPos("JBV_ATIVID") ))
				JBV->JBV_ATIVID := aCols[nInd][nPosAtivid]
			Endif

			If	nOpc == 3		//Inclusao
				MSMM(,TamSx3("JBV_OBS")[1],,aCols[nInd][nPosObs],1,,,"JBV","JBV_MEMO1")
			Else
				MSMM(JBV_MEMO1,TamSx3("JBV_OBS")[1],,aCols[nInd][nPosObs],1,,,"JBV","JBV_MEMO1")
			EndIf
			
			If ExistBlock("AC390Grv")
				ExecBlock("AC390Grv",.F.,.F.)
			Endif

			JBV->(MsUnLock())

			If lExistJDY

	            DbSelectArea("JDY")
	            For i = 1 to len(aCursos[nInd])
					If MsSeek(xFilial("JDY")+M->JBV_COD+aCols[nInd][nPosItem]+aCursos[nInd][i][nPosCurPad]+aCursos[nInd][i][nPosPerLet]+aCursos[nInd][i][nPosTurno])
						If aCursos[nInd][i][len(aCursos[nInd][i])]
							RecLock("JDY",.F.)
							dbDelete()
		            		JDY->(MsUnLock())
		            		Loop
						Endif
					Endif
				Next
				For i = 1 to len(aCursos[nInd])
					If MsSeek(xFilial("JDY")+M->JBV_COD+aCols[nInd][nPosItem]+aCursos[nInd][i][nPosCurPad]+aCursos[nInd][i][nPosPerLet]+aCursos[nInd][i][nPosTurno])
						If !aCursos[nInd][i][len(aCursos[nInd][i])]
							RecLock("JDY",.F.)					
							JDY->JDY_CURPAD := aCursos[nInd][i][nPosCurPad]
							JDY->JDY_TURNO  := aCursos[nInd][i][nPosTurno]
				            JDY->JDY_PERLET := aCursos[nInd][i][nPosPerLet]
				            JDY->(MsUnLock())
				   		Endif
					Else
						If !aCursos[nInd][i][len(aCursos[nInd][i])]
							RecLock("JDY",.T.)
							JDY->JDY_FILIAL := xFilial("JDY")
							JDY->JDY_COD    := M->JBV_COD
							JDY->JDY_ITEM   := aCols[nInd][nPosItem]//JBV->JBV_ITEM
							JDY->JDY_CURPAD := aCursos[nInd][i][nPosCurPad]
							JDY->JDY_TURNO  := aCursos[nInd][i][nPosTurno]
				            JDY->JDY_PERLET := aCursos[nInd][i][nPosPerLet]
				            JDY->(MsUnLock())
				   		Endif
					EndIf
		   		Next
		   	Endif
		   	If lExistJDW
	            DbSelectArea("JDW")
	            For i = 1 to len(aReque[nInd])
					If MsSeek(xFilial("JDW")+M->JBV_COD+aCols[nInd][nPosItem]+aReque[nInd][i][nPosTipreq])
						If 	aReque[nInd][i][len(aReque[nInd][i])]
							RecLock("JDW",.F.)
							dbDelete()
							JDW->(MsUnlock())
						Endif
					Endif
				Next
				For i = 1 to len(aReque[nInd])
					If MsSeek(xFilial("JDW")+M->JBV_COD+aCols[nInd][nPosItem]+aReque[nInd][i][nPosTipreq])
						If !aReque[nInd][i][len(aReque[nInd][i])]
							RecloCk("JDW",.F.)
							JDW->JDW_TIPREQ := aReque[nInd][i][nPosTipreq]
							JDW->JDW_PAGO   := aReque[nInd][i][nPosPago]
				            JDW->JDW_TIPO   := aReque[nInd][i][nPosTipoPag]
						Endif
					Else
						If !aReque[nInd][i][len(aReque[nInd][i])]
							RecloCk("JDW",.T.)
							JDW->JDW_FILIAL := xFilial("JDW")
							JDW->JDW_COD    := M->JBV_COD
							JDW->JDW_ITEM   := aCols[nInd][nPosItem]
							JDW->JDW_TIPREQ := aReque[nInd][i][nPosTipreq]
							JDW->JDW_PAGO   := aReque[nInd][i][nPosPago]
				            JDW->JDW_TIPO   := aReque[nInd][i][nPosTipoPag]
			    	        JDW->(MsUnLock())
			    		Endif
					EndIf
		   		Next
			Endif
			DbSelectArea("JBV")
	    EndIf
	    
	Next nInd  
	If !nOpc == 3  
   		cQuery := "Select R_E_C_N_O_ REC"
		cQuery += "  From " + RetSqlName("JBV") + " JBV "
   		cQuery += " Where JBV_FILIAL = '" + xFilial("JBV")  + "' "
   		cQuery += "   and JBV_COD = '" + M->JBV_COD + "' "
		cQuery += "   and D_E_L_E_T_ != '*' "  
   		cQuery += "	Order by JBV_ITEM  "
   		cQuery := ChangeQuery( cQuery )

		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYALT", .F., .F. )
    
   
   		nCont := 1
    	While QRYALT->( !EOF() ) 
        	JBV->( dbGoTo( QRYALT->REC ) )
    		RecLock("JBV", .F.)
	    	JBV->JBV_ITEM := STRZERO(nCont,TamSX3("JBV_ITEM")[1])
	    
	    	JBV->(MsUnLock())
	   		nCont++
	   		QRYALT->(DbSkip())
   		End
   		QRYALT->( DbClosearea() )
	Endif
	
	If nOpc == 3
		While (GetSX8Len() > nSaveSX8)
			ConfirmSX8()
		End
	EndIf
EndIf
Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA390Lok³ Autor ³ Priscila Arruda Prado ³ Data ³ 03/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados   								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA390Lok()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA390		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A390VerTipo()
Local lRet 			:= .T.  // Conteudo de retorno
Local nPosDtIni 	:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_DTINI"})
Local nPosDtFim 	:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_DTFIM"})
Local nPosTipo  	:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_TIPO" })
Local nPosTipoAt	:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_TIPOAT" })
Local nInd   		:= 0	// Indexador de laco For/Next

For nInd:=1 To Len(aCols)

	If	( !aCols[n][Len(aHeader)+1] .and. (n # nInd) )
	
		If	DtoS(aCols[nInd][nPosDtIni])+DtoS(aCols[nInd][nPosDtFim])+aCols[nInd][nPosTipo ] ==; 
			DtoS(aCols[n][nPosDtIni])+DtoS(aCols[n][nPosDtFim])+M->JBV_TIPO

			If nPosTipoAt > 0
				If M->JBV_TIPOAT == aCols[nInd][nPosTipoAt]
					Help(" ",1,"ACAA390_04")				
				Else
					lRet := .T.
				Endif
			Else
				Help(" ",1,"ACAA390_04")

				lRet := .F.
			
				Exit
			Endif
			
		EndIf
		
	EndIf
	
Next nInd

Return ( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A390VldData³ Autor ³ Priscila Arruda Prado ³ Data ³ 03/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados   								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA390Lok()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA390		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A390VldData()

Local cCpoData  := ReadVar()
Local dData     := &(ReadVar())
Local lRet      := .T.
Local nPosDtIni := Ascan(aHeader, { |x| AllTrim(x[2]) == "JBV_DTINI" })
Local nPosDtFim := Ascan(aHeader, { |x| AllTrim(x[2]) == "JBV_DTFIM" })

If cCpoData == "M->JBV_DTINI"
	lRet := !( ( dData > aCols[n][nPosDtFim] ) .and. !Empty(aCols[n][nPosDtFim]) )
ElseIf cCpoData == "M->JBV_DTFIM"
	lRet := !( dData < aCols[n][nPosDtIni] .and. !Empty(aCols[n][nPosDtIni]) )
EndIf

If !lRet
	MsgStop(STR0023,STR0007)
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A390VldAP³ Autor ³ Marco Aurelio         ³ Data ³ 16/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida alteracao dos campos JBV_ANOLET e JBV_PERLET e o    ³±±
±±³          ³conteudo digitado nestes.                                  ³±±
±±³          ³Chamada a partir do X3_VALID.                          	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A390VldAP()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA390		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A390VldAP()
Local lRet := .t.  // Conteudo de retorno

If Len(AllTrim(&(ReadVar()))) == TamSx3(StrTran(ReadVar(),"M->",""))[1]

	dbSelectArea("JAR") // Curso Vigente X Periodo Letivo
	dbSetOrder(2) 		// Ordem: Calendario Academico

	If MsSeek(xFilial("JAR")+M->JBV_COD)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alteracao nao podera ser efetuada pois este calendario esta sendo usado ³
		//³por algum curso vigente.                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ",1,"ACAA390_05")
	
		lRet := .f.
	Else
		lRet := .t.
	EndIf
Else
	lRet := .f.
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA390SXB ³ Autor ³ Cesar Eduardo Valadao ³ Data ³18/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao da Consulta Analitica do SXB                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Chamada pelo SXB Tipo 8                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA390SXB
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {} 
Private aPosObj   := {} 
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario

AAdd( aObjects, { 315,  70, .T., .T. } )
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 } 
aPosObj := MsObjSize( aInfo, aObjects ) 

ACA390Vis("JBV", JBV->(Recno()), 2)
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Fabio Pereira       º Data ³ 02/Ago/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua o ajuste do X3_USADO no campo JGM_CODDIS            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA500                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza X3_USADO dos campos JGM_CODDIS, JGM_DDISCI quando necessario.
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(2) )
if SX3->( dbSeek( "JBV_PERLET" ) ) .and. ! (SX3->X3_TRIGGER == "S")
	RecLock("SX3",.F.)
	SX3->X3_TITULO := "Período/Ano"
	SX3->X3_TRIGGER:= "S"
	SX3->(MsUnlock())
endif     
//cria gatilho para alterar campo sempre para 2 caracter
SX7->( dbSetOrder(1) )
if SX7->( !dbSeek( "JBV_PERLET" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO   := "JBV_PERLET"
	SX7->X7_SEQUENC := "001"
	SX7->X7_REGRA   := "STRZERO(Val(M->JBV_PERLET),TamSX3('JBV_PERLET')[1])"
	SX7->X7_CDOMIN  := "JBV_PERLET"
	SX7->X7_TIPO    := "P"
	SX7->X7_SEEK    := "N"
	SX7->X7_ORDEM   := 0
	SX7->X7_PROPRI  := "S"
	SX7->(MsUnlock())	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA390CUR ³ Autor ³ Alessandro Eric       ³ Data ³01/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastro de cursos ao evento específico do calendário      ³±±
±±³          ³ acadêmico.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ 										                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA390CUR(nOpc, nReg)
Local aArea 	:= GetArea()
Local nCalen 	:= N
Local aColsAux  := Acols
Local aHeaderAux:= aHeader
Local oDlg
Local cCpoVar 	:= "JBV_COD|JBV_DTINI|JBV_DTFIM"					// Campos para criacao de variaveis de memoria
Local aExibe  	:= {"JBV_COD","JBV_DESC","JBV_DTINI","JBV_DTFIM"}		// Campos exibidos na Enchoice()
Local aAltera 	:= {}
Local nOpca   	:= 0
Local cCampos 	:= "JDY_ITEM|JDY_CURPAD|JDY_CURPA|JDY_TURNO|JDY_DTURNO|JDY_PERLET"
local nPosTipoAt:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_TIPOAT"})
local nPosDtIni := Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_DTINI"})
local nPosDtFim := Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_DTFIM"})
Local nPosItem  := Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_ITEM"})
Local i := 0

If ! ACA390LOk()
	Return
Endif	

If nPosTipoAt > 0 .And. !aCols[n][nPosTipoAt] $ "2346"
	MsgAlert(STR0012 + aCols[n][nPosTipoAt] )
	Return
Endif
      
Acols := {}
//Acols := aCursos[n]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis Privates   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nUsado := 0
Private nCnt   := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader := {}
Private oGetd 
Private cAlias := "JBV"
Private cAux := M->JBV_COD
Private cAux1 := M->JBV_DESC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para geracao de variaveis de memoria  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAMemory(cAlias,cCpoVar)
M->JBV_COD   := cAux
M->JBV_DESC  := cAux1
M->JBV_DTINI := aColsAux[nCalen][nPosDtINI]
M->JBV_DTFIM := aColsAux[nCalen][nPosDtFIM]

cAlias := "JDY"

dbSelectArea("SX3")
MsSeek(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (x3_arquivo == cAlias)
	
	If X3USO(x3_usado) .And. cNivel >= x3_nivel .and. Trim(x3_Campo)$cCampos
	
		nUsado++
		
		Aadd(aHeader,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_arquivo, x3_context } )
			
	EndIf

	dbSkip()
	
Enddo

aHCursos := aHeader
		
dbSelectArea("SX3")
MsSeek(cAlias)

Acols := aClone(aCursos[nCalen])

If Empty(aCols)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o aCols com 1 linha vazia para Inclusao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iF nOpc == 3
	
		aCols := {Array(nUsado + 1)}
		aCols[1][nUsado + 1] := .F.
		
		For i := 1 to nUsado
			aCols[1][i] := CriaVar(aHeader[i][2])
		Next i
		
		nUsado := 0
		While !Eof() .And. (x3_arquivo == cAlias)
		
			If X3USO(x3_usado) .And. cNivel >= x3_nivel .and. Trim(x3_Campo)$cCampos
				
				nUsado++
				
				If x3_tipo == "C"
					aCols[1][nUsado] := Space(x3_tamanho)
				ElseIf x3_tipo == "N"
					aCols[1][nUsado] := 0
				ElseIf x3_tipo == "D"
					aCols[1][nUsado] := CtoD("  /  /  ")
				Elseif X3_TIPO == "M"
					aCols[1][nUsado] := " "
				Else
					aCols[1][nUsado] := .F.
				Endif
				If x3_context == "V"
					aCols[1][nUsado] := CriaVar(alltrim(x3_campo))
				Endif
		
			Endif
		
			dbSkip()
		
		Enddo 
		If len(aCursos[nCalen]) > 0
			aCols := aCursos[nCalen]
		Else
			aCols[1][nUsado+1] := .F.
		Endif

	ElseIf nOpc == 4 .OR. nOpc = 2 .OR. nOpc == 5
	
		DbSelectArea("JDY")
		DbSetOrder(1)
		If Len(aCursos[n]) <> 0
	
			aCols := {Array(nUsado + 1)}
			aCols[1][nUsado + 1] := .F.
				
			For i := 1 to nUsado
				aCols[1][i] := CriaVar(aHeader[i][2])
			Next i	
			acols := aCursos[n]
		Else
			IF dbSeek(xFilial("JDY") + M->JBV_COD + acolsAux[nCalen][nPosItem])
				While !EOF() .AND. xFilial("JDY") + M->JBV_COD + acolsAux[nCalen][nPosItem] == JDY->JDY_FILIAL + JDY->JDY_COD + JDY->JDY_ITEM
					aAdd(aCols, Array(nUsado + 1))

					For i := 1 to nUsado
						If rTrim(aHeader[i][2]) == "JDY_CURPAD"
							aCols[Len(aCols)][i] := JDY->JDY_CURPAD
						ElseIf rTrim(aHeader[i][2]) == "JDY_CURPA"
							DbSelectArea("JAF")
							DbSetOrder(1)
				        	If dbSeek(xFilial("JAF") + JDY->JDY_CURPAD)
					        	aCols[Len(aCols)][i] := JAF->JAF_DESC
					        Endif
						ElseIf rTrim(aHeader[i][2]) == "JDY_TURNO"
							aCols[Len(aCols)][i] := CriaVar(aHeader[i][2])
							aCols[Len(aCols)][i] := JDY->JDY_TURNO
						ElseIf rTrim(aHeader[i][2]) == "JDY_DTURNO"
							aCols[Len(aCols)][i] := CriaVar(aHeader[i][2])
						ElseIf rTrim(aHeader[i][2]) == "JDY_PERLET"					
							aCols[Len(aCols)][i] := JDY->JDY_PERLET
						Else
							aCols[Len(aCols)][i] := FieldGet(FieldPos(aHeader[i][2]))
						EndIf
					Next i
	
		        	aCols[Len(aCols)][i] := .F.
					dbSelectArea("JDY")
					dbSkip()
				End
			Else
				aCols := {Array(nUsado + 1)}
				aCols[1][nUsado + 1] := .F.
				
				For i := 1 to nUsado
					aCols[1][i] := CriaVar(aHeader[i][2])
				Next i
			Endif
		Endif
	
	Endif

Else
	Acols := aClone(aCursos[nCalen])
Endif

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

EnChoice( "JBV", nReg, nopc,,,,aExibe, aPosObj[1], aAltera, , , , , , ,.T. )

nCnt	:= Len(aCols)
oGetd	:=MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"ACA390LCOK",.T.,"+JDY_ITEM",.T.)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||If(ACA390LCOK(),(nopca := 1,oDlg:End()),nOpca:= 0)},{||oDlg:End()})

If nOpca == 1 .AND. (nOpc == 3 .or. nOpc == 4)
	aCursos[nCalen] := Acols
Endif

Acols   := AcolsAux
aHeader := aHeaderAux
N := nCalen
RestArea(aArea)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA390LCOK| Autor ³ Alessandro Eric       ³ Data ³02/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Consiste as informações do aCols no cadastro de cursos.    ³±±
±±³			 ³                                                      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Gestão Educacional	                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACA390LCOK
Local lRet := .T.
Local nPosCurPad := Ascan(aHeader,{|x| Alltrim(x[2]) == "JDY_CURPAD"})
Local nPosPerLet := Ascan(aHeader,{|x| Alltrim(x[2]) == "JDY_PERLET"})
Local nPosTurno  := Ascan(aHeader,{|x| Alltrim(x[2]) == "JDY_TURNO"})
Local i := 0
Local y := 0
If GDDeleted( n )
	lRet := .T.
Else
	If Empty(aCols[n][nPosCurPad])
		MsgAlert(STR0017)
		lRet := .F.
	Else
		For i = 1 to Len(aCols)
			if aCols[i][len(aCols[i])]
				lRet := .T.
			Else
				For y := i + 1 to Len(aCols)
				
					If GdFieldGet("JDY_PERLET" ,y) == GdFieldGet("JDY_PERLET" ,i).AND.;
					   GdFieldGet("JDY_CURPAD",y)  == GdFieldGet("JDY_CURPAD",i).AND.;
					   GdFieldGet("JDY_TURNO"  ,y) == GdFieldGet("JDY_TURNO"  ,i).AND.;
					   !aCols[y][len(aCols[y])] .AND. !aCols[i][len(aCols[i])]
						MsgStop(STR0018,STR0007)
						lRet := .F.
						i := Len(aCols)
						y := Len(aCols)
					Endif
				Next y
			Endif
		Next i
	Endif
    
	iF lRet .and. Empty(GdFieldGet("JDY_PERLET",n)) .AND. Empty(GdFieldGet("JDY_TURNO",n))
		lRet := .F.
		MsgAlert(STR0024)//"É necessário informar o turno e/ou o período letivo para inclusão de um novo item de curso."
	Endif
	If lRet .and. !Empty(GdFieldGet("JDY_PERLET",n))//Verifica se o periodo informado existe no curso padrao
		JAF->(dbSetOrder(1))
		JAW->(dbSetOrder(1))
		
		cChave := xFilial("JAF")+GdFieldGet("JDY_CURPAD",n)
		
        JAF->(MsSeek(cChave + "ZZ", .T.))
        JAF->(DbSkip(-1))
        
        If JAF->JAF_FILIAL+JAF->JAF_COD == cChave //ULTIMA VERSAO
			JAW->(MsSeek(cChave+JAF->JAF_VERSAO+GdFieldGet("JDY_PERLET",n)))
			If JAW->(EOF()) //Nao existe periodo para o curso padrao.
				lRet := .F.
				MsgAlert(STR0022)
			Endif
		Else
			lRet := .F.
			MsgAlert(STR0022)		
		Endif

	Endif
	
Endif
Return ( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA390REQ ³ Autor ³ Alessandro Eric       ³ Data ³01/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastro de requerimento ao evento específico do calendário³±±
±±³          ³ acadêmico.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ 										                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA390REQ(nOpc, nReg)
Local aArea 	:= GetArea()
Local nCalen 	:= N
Local aColsAux  := Acols
Local aHeaderAux:= aHeader
Local oDlg
Local cCpoVar 	:= "JBV_COD|JBV_DTINI|JBV_DTFIM"					// Campos para criacao de variaveis de memoria
Local aExibe  	:= {"JBV_COD","JBV_DESC","JBV_DTINI","JBV_DTFIM"}		// Campos exibidos na Enchoice()
Local aAltera 	:= {}
Local nOpca   	:= 0
Local cCampos 	:= "JDW_TIPREQ|JDW_DTIPRE|JDW_PAGO|JDW_TIPO"
local nPosTipoAt:= Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_TIPOAT"})
local nPosDtIni := Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_DTINI"})
local nPosDtFim := Ascan(aHeader,{|x| Alltrim(x[2]) == "JBV_DTFIM"})
Local i 		:= 0
Local aColsBKP 	:= {}

If !ACA390LOk()
	Return
Endif	
If nPosTipoAt > 0 .And. !aCols[n][nPosTipoAt] $ "2346"
	MsgAlert(STR0013 + aCols[n][nPosTipoAt] )
	Return
Endif

Acols := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis Privates   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nUsado := 0
Private nCnt   := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader := {}
Private oGetd 
Private cAlias := "JBV" //JDW
Private cAux := M->JBV_COD
Private cAux1 := M->JBV_DESC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para geracao de variaveis de memoria  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAMemory(cAlias,cCpoVar)
M->JBV_COD   := cAux
M->JBV_DESC  := cAux1
M->JBV_DTINI := aColsAux[nCalen][nPosDtINI]
M->JBV_DTFIM := aColsAux[nCalen][nPosDtFIM]

cAlias := "JDW"
dbSelectArea("SX3")
MsSeek(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (x3_arquivo == cAlias)
	
	If X3USO(x3_usado) .And. cNivel >= x3_nivel .and. Trim(x3_Campo)$cCampos
	
		nUsado++
		
		Aadd(aHeader,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_arquivo, x3_context } )
			
	EndIf

	dbSkip()
	
Enddo

aHReque := aHeader

dbSelectArea("SX3")
MsSeek(cAlias)
Acols := aClone(aReque[nCalen])
If Empty( aCols )	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o aCols com 1 linha vazia para Inclusao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	iF nOpc == 3
	
		aCols := {Array(nUsado + 1)}
		aCols[1][nUsado + 1] := .F.
		
		For i := 1 to nUsado
			aCols[1][i] := CriaVar(aHeader[i][2])
		Next i
		
		nUsado := 0
		While !Eof() .And. (x3_arquivo == cAlias)
	
			If X3USO(x3_usado) .And. cNivel >= x3_nivel .and. Trim(x3_Campo)$cCampos
	
				nUsado++
	
				If x3_tipo == "C"
					aCols[1][nUsado] := Space(x3_tamanho)
				ElseIf x3_tipo == "N"
					aCols[1][nUsado] := 0
				ElseIf x3_tipo == "D"
					aCols[1][nUsado] := CtoD("  /  /  ")
				Elseif X3_TIPO == "M"
					aCols[1][nUsado] := " "
				Else
					aCols[1][nUsado] := .F.
				Endif
				If x3_context == "V"
					aCols[1][nUsado] := CriaVar(alltrim(x3_campo))
				Endif
		
			Endif
		
			dbSkip()
		
		Enddo 
		If len(aReque[nCalen]) > 0
			aCols := aReque[nCalen]
		Else
			aCols[1][nUsado+1] := .F.
		Endif
	ElseIf nOpc == 4 .OR. nOpc == 2 .OR. nOpc == 5
	
		DbSelectArea("JDW")
		DbSetOrder(1)
		If Len(aReque[n]) <> 0
	
			aCols := {Array(nUsado + 1)}
			aCols[1][nUsado + 1] := .F.
				
			For i := 1 to nUsado
				aCols[1][i] := CriaVar(aHeader[i][2])
			Next i	
			acols := aReque[n]
		Else
			IF dbSeek(xFilial("JDW") + M->JBV_COD + aColsAux[nCalen][1])
				While !EOF() .AND. xFilial("JDW") + M->JBV_COD + aColsAux[nCalen][1] == JDW->JDW_FILIAL + JDW->JDW_COD + JDW->JDW_ITEM
					aAdd(aCols, Array(nUsado + 1))
				
					For i := 1 to nUsado
						If	aHeader[i,10] = "V"
							aCols[Len(aCols), i] := CriaVar(aHeader[i,2])
						Else
							aCols[Len(aCols)][i] := FieldGet(FieldPos(aHeader[i][2]))
						EndIf
					Next i
	
		        	aCols[Len(aCols)][i] := .F.
					dbSelectArea("JDW")
					dbSkip()
				End
			Else
				aCols := {Array(nUsado + 1)}
				aCols[1][nUsado + 1] := .F.
				
				For i := 1 to nUsado
					aCols[1][i] := CriaVar(aHeader[i][2])
				Next i
			Endif
		Endif
	Endif
Else
	Acols := aClone(aReque[nCalen])
Endif	
DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
EnChoice( "JBV", nReg, nopc,,,,aExibe, aPosObj[1], aAltera, , , , , , ,.T. )

nCnt	:= Len(aCols)

oGetd	:=MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"ACA390LROK","ACA390LROK","+JDW_ITEM",.T.)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||If(ACA390LROK(),(nopca := 1,oDlg:End()),nopca:= 0)},{||nopca := 0,oDlg:End()})

If nOpca == 1 .AND. (nOpc == 3 .or. nOpc == 4)
	aReque[nCalen] := Acols
Endif

Acols   := AcolsAux
aHeader := aHeaderAux
N := nCalen
RestArea(aArea)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA390LROK| Autor ³ Alessandro Eric       ³ Data ³02/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Consiste as informações do aCols no cadastro de            ³±±
±±³			 ³ requerimento.                                          	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Gestão Educacional	                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACA390LROK
Local lRet := .T.
Local nInd
Local nIndA
Local nPosTipReq  := Ascan(aHeader,{|x| Alltrim(x[2]) == "JDW_TIPREQ" })

If Empty(aCols[n][nPosTipReq])
	cMens := STR0021
	lRet := .F.
Else
	For nInd := 1 to len(aCols)
		For nIndA := nInd + 1 to Len(aCols)
			If !GDDeleted( nInd ) .AND. !GdDeleted(nIndA) .AND. aCols[nInd][nPosTipReq] == aCols[nIndA][nPosTipReq]
				lRet := .F.
				cMens := STR0014
			Endif
		Next nIndA
	Next nInd
Endif
If !lRet
	MsgAlert(cMens)
Endif

Return ( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA390LRPA| Autor ³ Alessandro Eric       ³ Data ³02/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica se o campo JDW_PAGO pode ser alterado.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Gestão Educacional	                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACA390LRPA
Return ( Posicione("JBF",1,xFilial("JBF")+GdFieldGet("JDW_TIPREQ",n),"JBF_VALOR") <> 0 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRotina :=	{{ STR0001, "AxPesqui"  , 0, 1},; 	  //"Pesquisar"
				 { STR0002, "ACA390Vis" , 0, 2},;	 	  //"Visualizar"
				 { STR0003, "ACA390Inc" , 0, 3, 81},;	  //"Incluir"
				 { STR0004, "ACA390Alt" , 0, 4, 82},;	  //"Alterar"
				 { STR0005, "ACA390Exc" , 0, 5, 3}} 	  //"Excluir"
	
Return aRotina

#INCLUDE "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CCTA040   ³ Autor ³ Rodrigo Antonio       ³ Data ³29/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Fabr.Tradicional ³Contato ³rodrigo.antonio@microsiga.com.br³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Confirmacao de TAREFAS por frente                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function CCTA040()
Local cAlias	
Local nRecView	
Local aSize		:= MsAdvSize(,.F.,430)

PRIVATE aGetCpo


//oTree 
//lVisual 
//cArquivo

If oTree == Nil
	cAlias	 := (cArquivo)->ALIAS
	nRecView := (cArquivo)->RECNO
Else
	cAlias	 := SubStr(oTree:GetCargo(),1,3)
	nRecView := Val(SubStr(oTree:GetCargo(),4,12))
EndIf

// valida se esta posicionado em uma edt
If cAlias <> "AF9" //cAliasAtual <> "AFC" .OR. 
	Aviso("Apontamento por Frente","Selecione uma Tarefa para efetuar o Progresso Fisíco por Frente.",{"Cancelar"})
	Return(.F.)
Endif

Private aRotina := MenuDef()

	If cAlias == "AF9" .And. nRecView<>0
		AF9->(dbGoto(nRecView))
		_cTAREFA := AF9->AF9_TAREFA   //variavel utilizada x3_relacao Funcao PmsCpoInic()
		LL2->(dbSetOrder(2))
		aGetCpo := {	{"LL2_PROJET",AF9->AF9_PROJET,.F.},;
						{"LL2_REVISA",AF9->AF9_REVISA,.F.},;
						{"LL2_TAREFA",AF9->AF9_TAREFA,.F.} }
	
		INCLUI := .F.
		
		MaWndBrowse(aSize[7],0,aSize[6],aSize[5],cCadastro+" - Confirmação por Frente ["+AllTrim(AF9->AF9_PROJET)+"/"+AF9->AF9_TAREFA+"]","LL2",,aRotina,,;  //" - Recursos -["
		'xFilial("LL2")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA',;
		'xFilial("LL2")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA',;
		.F.,,,{{"Projeto+Revisa+Frente+Tarefa+Data",2}},xFilial("LL2")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA) 
	EndIf
Return( .T. )

Template Function CCTA040DLG(cAlias,nOpc,aGetCpos,cUser )

// Variaveis Locais da Funcao
Local aArea          := GetArea()
Local aAreaAE8       := AE8->(GetArea())
Local aAreaAFC       := AFC->(GetArea())
Local cgetDataRe	 := Space(25)
Local cgetDescri	 := Space(25)
Local cgetFrente	 := Space(15)
Local ogetDataRe
Local ogetDescri
Local ogetFrente
Local nRecAlias
Local aButtons	  := {}
Local cCodUsr     := RetCodUsr()
Local lContinua   := .T.
Local lGrava := .F.
Local cCpo	:= ""
Local aCampos	:= {}
Local nX := 0
Local la040Exclui := .F.
Local cVld_DATA := ""

Private oDlg				// Dialog Principal
Private lCCT040 := .T.

Private ogdFrente
Private aTarefs := {}

If nOPC == 5
	la040Exclui := .T.	
EndIf

	INCLUI := nOPC == 3
	ALTERA := nOPC == 4

	dbSelectArea(cAlias)
	RegToMemory("LL2",(nOPC == 3))
	If aGetCpos <> Nil
		aCampos	:= {}
		dbSelectArea("SX3")
		dbSetOrder(1)
		dbSeek("LL2")
		While !Eof() .and. SX3->X3_ARQUIVO == "LL2"
			IF X3USO(x3_usado) .AND. cNivel >= x3_nivel
				nPosCpo	:= aScan(aGetCpos,{|x| x[1]==Alltrim(X3_CAMPO)})
				If nPosCpo > 0
					If aGetCpos[nPosCpo][3]
						aAdd(aCampos,AllTrim(X3_CAMPO))
					EndIf
				Else
					aAdd(aCampos,AllTrim(X3_CAMPO))
				EndIf
			EndIf
			dbSkip()
		End
		For nX := 1 to Len(aGetCpos)
			cCpo	:= "M->"+Trim(aGetCpos[nX][1])
			&cCpo	:= aGetCpos[nX][2]
		Next nX
		
		If !PmsVldFase("AF8",AF8->AF8_PROJET,"91")
			lContinua := .F.
		EndIf 
		
	EndIf

	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek("LL2_DATA")
		cVld_DATA := iIf( Empty( SX3->x3_valid ), ".T.",  SX3->x3_valid )
	EndIf

If lContinua 
	AF9->(DbSetOrder(1))//AF9_FILIAL, AF9_PROJET, AF9_REVISA, AF9_TAREFA, AF9_ORDEM
	If AF9->(DbSeek(xFilial("AF9") + M->LL2_PROJET+M->LL2_REVISA+M->LL2_TAREFA))
		M->LL2_DESCRI := AF9->AF9_DESCRI
	EndIf
	
	// valida as permissoes do usuario
	If lContinua .and. ! PmsChkUser(AF8->AF8_PROJET,,,,3,"RECURS",Space(Len(AF8->AF8_REVISA)) )
		Aviso("Acessos do Usuario","Usuario sem acesso a efetuar esta operacao.",{"Ok"})
		lContinua := .F.
	Endif

	getArrayTar(M->LL2_PROJET,M->LL2_REVISA,M->LL2_TAREFA,@aTarefs)
	If Empty(aTarefs )
		Aviso("Apontamento por Frente","Não foi Encontradas Frentes para Tarefa.",{"Cancelar"})
		lContinua := .F.
	EndIF
Endif

If lContinua 
	
	DEFINE MSDIALOG oDlg TITLE "Controle de Execução" FROM C(212),C(259) TO C(670),C(870) PIXEL OF oMainWnd
//		fEnchoLL2( nOPC )
		// "LL2_TAREFA"
		@ C(020),C(007) SAY "Tarefa" SIZE 18, 07 OF oDlg PIXEL
		@ C(019),C(027) MSGET oTarefa VAR M->LL2_TAREFA F3 "AF9" SIZE 70,10 OF oDlg PIXEL HASBUTTON When .F.

		// "LL2_DESCRI"
		@ C(019),C(110) MSGET oDescr VAR M->LL2_DESCRI SIZE 150,10 OF oDlg PIXEL HASBUTTON When .F.

		// "LL2_DATA"
		@ C(035),C(007) SAY "Data" SIZE 18, 07 OF oDlg PIXEL
		@ C(034),C(027) MSGET oData VAR M->LL2_DATA VALID &(cVld_DATA) SIZE 57,10 OF oDlg PIXEL HASBUTTON When (nOpc ==3) //READONLY 

		fgdFrente("1",M->LL2_CODFRT,INCLUI .Or. ALTERA,la040Exclui)
	
	ACTIVATE MSDIALOG oDlg CENTERED  ON INIT EnchoiceBar(oDlg, {|| iIf(la040Exclui ,{lGrava:= .T. ,oDlg:End()},IIf( CCTA40VLD(),{lGrava:= .T. ,oDlg:End()},Nil))},{||{lGrava := .F.,oDlg:End()}},,aButtons)

	If lGrava
		Begin TRANSACTION
			CCTA40Grv( la040Exclui )
		End  TRANSACTION

	EndIf
EndIf

RestArea(aAreaAFC)
RestArea(aAreaAE8)
RestArea(aArea)

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³fgdFrente() ³ Autor ³ Rodrigo Antonio           ³ Data ³29/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Montagem da GetDados                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ O Objeto ogdFrente  foi criado como Private no inicio do Fonte   ³±±
±±³           ³ desta forma voce podera trata-lo em qualquer parte do            ³±±
±±³           ³ seu programa:                                                    ³±±
±±³           ³                                                                  ³±±
±±³           ³ Para acessar o aCols desta MsNewGetDados: ogdFrente:aCols[nX,nY] ³±±
±±³           ³ Para acessar o aHeader: ogdFrente:aHeader[nX,nY]                 ³±±
±±³           ³ Para acessar o "n"    : ogdFrente:nAT                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fgdFrente(cModo,cFrente,lEdita,lExclui)
// Variaveis deste Form
Local nX			:= 0
Local aCpoGDa       :=  {"LL2_CODFRT","LL2_DESCFR","LL2_PERC","LL2_QUANT"}
// Vetor com os campos que poderao ser alterados
Local aAlter       	:= {"LL2_CODFRT","LL2_PERC","LL2_QUANT"}
Local nSuperior    	:= C(052)           // Distancia entre a MsNewGetDados e o extremidade superior do objeto que a contem
Local nEsquerda    	:= C(003)           // Distancia entre a MsNewGetDados e o extremidade esquerda do objeto que a contem
Local nInferior    	:= C(228)           // Distancia entre a MsNewGetDados e o extremidade inferior do objeto que a contem
Local nDireita     	:= C(304)           // Distancia entre a MsNewGetDados e o extremidade direita  do objeto que a contem
// Posicao do elemento do vetor aRotina que a MsNewGetDados usara como referencia
Local nOpc         	:= 0 //GD_DELETE+GD_UPDATE
Local cLinOk       	:= "AllwaysTrue"    // Funcao executada para validar o contexto da linha atual do aCols
Local cTudoOk      	:= "AllwaysTrue"    // Funcao executada para validar o contexto geral da MsNewGetDados (todo aCols)
Local cIniCpos     	:= ""               // Nome dos campos do tipo caracter que utilizarao incremento automatico.
                                         // Este parametro deve ser no formato "+<nome do primeiro campo>+<nome do
                                         // segundo campo>+..."
Local nFreeze      	:= 000              // Campos estaticos na GetDados.
Local nMax         	:= 999              // Numero maximo de linhas permitidas. Valor padrao 99
Local cFieldOk     	:= "t_a40VldCampo"    // Funcao executada na validacao do campo
Local cSuperDel     := ""              // Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
Local cDelOk        := "AllwaysTrue"   // Funcao executada para validar a exclusao de uma linha do aCols
// Objeto no qual a MsNewGetDados sera criada
Local oWnd          := oDlg
Local aHead        	:= {}               // Array a ser tratado internamente na MsNewGetDados como aHeader
Local aCol         	:= {}               // Array a ser tratado internamente na MsNewGetDados como aCols
Local aAux 			:= {}
LOCAL NY := 0
Local nLin := 0

Default cFrente := ""

If Empty(cFrente)
	cFrente 	:= ""
EndIF

If ExistBlock("CCT040BRW",.F.,.F.)
	aRet := ExecBlock("CCT040BRW",.F.,.F.,{aCpoGDa,aAlter} )
	aCpoGDa := aRet[1]
	aAlter  := aRet[2]
EndIf

If !lEdita
	aAlter := {}
EndIf

// Carrega aHead
DbSelectArea("SX3")
SX3->(DbSetOrder(2)) // Campo
For nX := 1 to Len(aCpoGDa)
	If SX3->(DbSeek(aCpoGDa[nX]))
		Aadd(aHead,{ AllTrim(X3Titulo()),;
			SX3->X3_CAMPO	,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_F3 		,;
			SX3->X3_CONTEXT,;
			SX3->X3_CBOX	,;
			SX3->X3_RELACAO})
			
		
	Endif
Next nX
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pesquisa na LL1 por todas tarefas relacionada a Frente.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("LL1")
DbsetOrder(1)
LL1->(DbSeek(xFilial("LL1") + AF8->AF8_PROJET + AF8->AF8_REVISA + PadR(M->LL2_TAREFA,TamSX3("LL1_TAREFA")[1])))
While LL1->( !EOF() .And. LL1_FILIAL == xFilial("LL1") .AND. LL1_PROJET == AF8->AF8_PROJET .AND. LL1_REVISA == AF8->AF8_REVISA .AND.;
		     LL1_TAREFA == PadR(M->LL2_TAREFA,TamSX3("LL1_TAREFA")[1]))
		     
	aAux := Array(Len(aHead)+1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Implementar aqui O Load do Progresso fisico feito anteriormente.³				
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LL2->(DbSetOrder(2))
	If LL2->(DbSeek(xFilial("LL2")+LL1->LL1_PROJET+LL1->LL1_REVISA+PadR(LL1->LL1_TAREFA,TamSX3("LL2_TAREFA")[1])+LL1->LL1_CODFRT+DToS(M->LL2_DATA)))
		For ny := 1 to Len(aHead)
			If ( aHead[ny][10] != "V")
				aAux[nY] := LL2->(FieldGet(FieldPos(aHead[ny][2])))
			Else
				Do Case
					Case Alltrim(aHead[ny][2]) == "LL2_DESCFR"
						aAux[nY] := SubStr(Alltrim(GetAdvFVal("LJM","LJM_DESCRI",xFilial("LJM")+ LL1->LL1_CODFRT,1,"")),1,35)
					OtherWise
						aAux[ny] := CriaVar(aHead[ny][2])
				EndCase
			EndIf
			If Alltrim(aHead[ny][2]) == "LL2_PERC"
				aAux[nY] := t_CCTA40QT(LL2->LL2_TAREFA,LL2->LL2_QUANT,LL2->LL2_CODFRT)
			EndIf
		Next nY
		aAux[nY] := .F.
		Aadd(aCol,aAux)
	Endif
	LL1->(DbSkip())
Enddo

If Empty(aCol)
	aAux := Array(Len(aHead)+1)
	For ny := 1 to Len(aHead)
		aAux[ny] := CriaVar(aHead[ny][2])
	Next nY
	aAux[Len(aHead)+1] := .F.
	aAdd( aCol ,aAux )

EndIf
aAux := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Modo igual a 1 cria o objeto.        ³
//³Modo igual a 2 faz um reload da aCol.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cModo == "1"

	If lEdita 
		nOpc := GD_INSERT+GD_DELETE+GD_UPDATE
	Else
		If lExclui                  
			nOpc := GD_DELETE
		Else
			nOpc := 0
		EndIf
	EndIf

	ogdFrente:= MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,nOpc,cLinOk,cTudoOk,cIniCpos,;
    	                             aAlter,nFreeze,nMax,cFieldOk,cSuperDel,cDelOk,oWnd,aHead,aCol)
Else
	If Empty(aCol)
		DbSelectArea("SX3")
		SX3->(DbSetOrder(2)) // Campo
		aAux := {} 
		For nX := 1 to Len(aCpoGDa)
			If dbSeek(aCpoGDa[nX]) 
				Aadd(aAux,CriaVar(SX3->X3_CAMPO))
			Endif
		Next nX
		MsgStop("Não foi encontradas FRENTES para esta tarefa")
		Aadd(aAux,.F.)
		Aadd(aCol,aAux)
	Endif
		
	nLin := n 
	ogdFrente:aCols := aCol
	ogdFrente:Refresh()
	n := nLin
	
Endif

Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CCTA40VLD  ³ Autor ³ Rodrigo Antonio	   ³ Data ³31/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Valida os camapos da GetDados, caso seja Inclusao/alteracao  ³±±
±±³           ³ chama a funcao responsavel pela gravacao				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ 															 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CCTA40VLD()
Local nX
Local lOk := .T.

If !t_CTTValidFrt(.F.)
	lOk := .F.
Endif 

If lOk
	For nX := 1 to Len(ogdFrente:aCols)
		If !NwDeleted(ogdFrente,nX)
			If NwFieldGet(ogdFrente,"LL2_PERC",nX) > 100 
				MsgStop("Percetual informado maior de 100%")
				lOk := .F.
				Exit
			Endif
		Endif
	Next nX
EndIf
Return lOk

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CCTA40Grv  ³ Autor ³ Rodrigo Antonio	   ³ Data ³01/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Grava o Progresso Fisico na LL2 e seu correspondente na AFF  ³±±
±±³           ³ 															 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ 															 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CCTA40Grv( lExclui )			
Local nLenaCols		:= Len(ogdFrente:aCols)
Local nX
Local cTarefa       
Local nCnt := 0
Local nQtd := 0

If ! lExclui
	For nX := 1 to nLenaCols   
	//	cTarefa := NwFieldGet(ogdFrente,"LL2_TAREFA",nX)
		cTarefa := m->LL2_TAREFA
		cFrente := NwFieldGet(ogdFrente,"LL2_CODFRT",nX)
		
		nQtd := NwFieldGet(ogdFrente,"LL2_QUANT",nX)
		
		If !NwDeleted(ogdFrente,nX)
			LL2->(DbSetOrder(1))//LL2_FILIAL, LL2_PROJET, LL2_REVISA, LL2_CODFRT, LL2_TAREFA, LL2_DATA, 
			RecLock("LL2", !LL2->(DbSeek(xFilial("LL2") + AF8->AF8_PROJET + AF8->AF8_REVISA + cFrente + cTarefa +DTOS(M->LL2_DATA))))
			
			For nCnt := 1 To Len(ogdFrente:aHeader)-1
				If ( ogdFrente:aHeader[nCnt][10] != "V" )
					LL2->(FieldPut(FieldPos(ogdFrente:aHeader[nCnt,2]),ogdFrente:aCols[nX,nCnt]) )
				EndIf
			Next nCnt
			
			LL2->LL2_FILIAL := xFilial ("LL2")		
			LL2->LL2_PROJET := AF8->AF8_PROJET
			LL2->LL2_REVISA := AF8->AF8_REVISA
			LL2->LL2_TAREFA := cTarefa		
			LL2->LL2_CODFRT := cFrente 
			LL2->LL2_DATA :=  M->LL2_DATA   
			LL2->LL2_QUANT := nQtd
			MsUnlock()	
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso esteja com a linha deletada ,exclui.      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("LL2")
			DbSetOrder(1)//LL2_FILIAL, LL2_PROJET, LL2_REVISA, LL2_CODFRT, LL2_TAREFA, LL2_DATA, 
			If DbSeek(xFilial("LL2") + AF8->AF8_PROJET + AF8->AF8_REVISA + cFrente + cTarefa +DTOS(M->LL2_DATA))
				RecLock("LL2",.F. )
					dbDelete()
				MsUnLock()
			EndIf
			
			nQtd *= -1 

		EndIf
	
		DbSelectArea("AFF")
		AFF->(DbSetOrder(1))
		If AFF->(DbSeek(xFilial("AFF") + AF8->AF8_PROJET + AF8->AF8_REVISA + cTarefa + DtoS(M->LL2_DATA)))
			RecLock ("AFF",.F.)
			PMSAvalAFF("AFF",2)
			AFF->AFF_QUANT  := RECACAFFFRT(AF8->AF8_PROJET, AF8->AF8_REVISA,cTarefa ,M->LL2_DATA)
			PMSAvalAFF("AFF",1)
			MsUnlock()
		Else	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso não temos ainda Apontamento para essa tarefa ainda.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("AFF",.T.)
			AFF->AFF_FILIAL	:= xFilial("AFF")
			AFF->AFF_USER	:= RetCodUsr()					
			AFF->AFF_PROJET := AF8->AF8_PROJET
			AFF->AFF_REVISA := AF8->AF8_REVISA
			AFF->AFF_DATA   := M->LL2_DATA
			AFF->AFF_TAREFA := LL1->LL1_TAREFA
			AFF->AFF_QUANT  := RECACAFFFRT(AF8->AF8_PROJET, AF8->AF8_REVISA,cTarefa ,M->LL2_DATA)
			AFF->AFF_OCORRE := ""
			AFF->AFF_CONFIR := "2"		
			PMSAvalAFF("AFF",1)
			MsUnlock()
		Endif
	Next Nx
	
Else
	dbSelectArea("LL2")
	DbSetOrder(1)//LL2_FILIAL, LL2_PROJET, LL2_REVISA, LL2_CODFRT, LL2_TAREFA, LL2_DATA, 
	For nX := 1 to nLenaCols   
		cTarefa := m->LL2_TAREFA
		cFrente := NwFieldGet(ogdFrente,"LL2_CODFRT",nX)
		If DbSeek(xFilial("LL2")+AF8->AF8_PROJET+AF8->AF8_REVISA+cFrente+PadR(cTarefa,TamSX3("LL2_TAREFA")[1])+DTOS(M->LL2_DATA))
			RecLock("LL2",.F. )
				dbDelete()
			MsUnLock()
		EndIf
	Next nX

	DbSelectArea("AFF")
	AFF->(DbSetOrder(1))
	AFF->(DbSeek(xFilial("AFF") + AF8->AF8_PROJET + AF8->AF8_REVISA + cTarefa + DtoS(M->LL2_DATA)))
	RecLock ("AFF",.F.)
	PMSAvalAFF("AFF",3)
	MsUnlock()
	
EndIf

Return( .T. )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³CTTValidFrt ³ Autor ³ Rodrigo Antonio       ³ Data ³31/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao para repopular a getDados de Tarefas da Frente		 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ 															 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function CTTValidFrt(lVldCampo)
Local lRetorno := .T.
Default lVldCampo := .T.
	If Empty(M->LL2_DATA)
		MsgStop("Informe a Data do Progresso Fisíco primeiro")
		lRetorno := .F.
	Endif
//	If lRetorno
//		LJM->(DbSetOrder(1))
//		IF !LJM->(DbSeek(xFilial("LJM") + Alltrim(M->LL2_CODFRT)))
//			MsgStop("Não foi possivel encotrar a Frente com o codigo: " + M->LL2_CODFRT)
//			lRetorno := .F.
//		EndIf	
		If lRetorno .and. lVldCampo 
			fgdFrente("2",M->LL2_CODFRT,(INCLUI .OR. ALTERA),.F.)	
		Endif
//	EndIF
Return lRetorno

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³getArrayTar ³ Autor ³ Rodrigo Antonio       ³ Data ³31/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna todas as tarefas de um EDT para baixo				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ A funcao considera as demais EDT que tiverem em nivel interno³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function getArrayTar(cProjet,cRevisao,cTarefa,aRet)
Local aArea := AF9->(GetArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama recursivamente a si  mesmo ate achar uma EDT³
//³que nao possue edts abaixo dela.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava as Tarefas no  Array.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AF9->(DbSetOrder(1)) //AF9_FILIAL, AF9_PROJET, AF9_REVISA, AF9_EDTPAI, AF9_ORDEM
If AF9->(DbSeek(xFilial("AF9") + cProjet+cRevisao+PadR(cTarefa,TamSX3("AF9_TAREFA")[1])))
	aRet := {}
	dbSelectArea("LL1")
	dbSetORDER(1)
	dbSeek(xFilial("LL1")+cProjet+cRevisao+PadR(cTarefa,TamSX3("LL1_TAREFA")[1]))
	While LL1->(!EOF()) .And. LL1->LL1_FILIAL+LL1->LL1_PROJET+LL1->LL1_REVISA+LL1->LL1_TAREFA == xFilial("LL1")+cProjet+cRevisao+PadR(cTarefa,TamSX3("LL1_TAREFA")[1])
		aAdd( aRet,LL1_CODFRT )
		LL1->(dbSkip())
	End
Endif                           
RestArea(aArea)
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTA40PERC³ Autor ³Rodrigo Antonio        ³ Data ³ 01/08/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de preenchimento da Quantidade referente ao percentual ³±±
±±³          ³digitado.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CCTA040													    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CCTA40PERC(cFrente)
Local nQuant	:= 0
Local aArea		:= GetArea()
Local aAreaAF9	:= AF9->(GetArea())
Local cTaref := M->LL2_TAREFA//NwFieldGet(ogdFrente,"LL2_TAREFA")
Local nPartic 
Default cFrente := NwFieldGet(ogdFrente,"LL2_CODFRT") //M->
LL1->(DbSetOrder(1)) //LL1_FILIAL, LL1_PROJET, LL1_REVISA, LL1_TAREFA, LL1_CODFRT
LL1->(DbSeek(xFilial("LL1")+AF8->AF8_PROJET+AF8->AF8_REVISA+PadR(cTaref,TamSX3("LL1_TAREFA")[1])+cFrente))
nPartic := LL1->LL1_EXEC
dbSelectArea("AF9")
dbSetOrder(1)
If !Empty(cTaref)
	If dbSeek(xFilial()+AF8->AF8_PROJET+AF8->AF8_REVISA+PadR(cTaref,TamSX3("AF9_TAREFA")[1]))
		nQuant := 	NoRound((AF9->AF9_QUANT*(nPartic/100))*(M->LL2_PERC/100), TamSX3("AFF_QUANT")[2])
	EndIf
Else
	nQuant := NoRound(M->LL2_PERC/100, TamSX3("LL2_QUANT")[2])
EndIf

RestArea(aAreaAF9)
RestArea(aArea)
Return nQuant

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCTA40QT  ³ Autor ³Rodrigo Antonio        ³ Data ³ 01/08/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de preenchimento do Percentual referente a quantidade  ³±±
±±³          ³digitado.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³CCTA040													    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//
Template Function CCTA40QT(cTaref,nQuant,cFrente)
Local nPerc		:= 0
Local aArea		:= GetArea()
Local aAreaAF9	:= AF9->(GetArea())
Local nPartic := 0

Default	cTaref := M->LL2_TAREFA //NwFieldGet(ogdFrente,"LL2_TAREFA")
Default	nQuant := NwFieldGet(ogdFrente,"LL2_QUANT") //M->LL2_QUANT
Default	cFrente := NwFieldGet(ogdFrente,"LL2_CODFRT") //M->LL2_CODFRT

LL1->(DbSetOrder(1)) //LL1_FILIAL, LL1_PROJET, LL1_REVISA, LL1_TAREFA, LL1_CODFRT
LL1->(DbSeek(xFilial("LL1")+AF8->AF8_PROJET+AF8->AF8_REVISA+PadR(cTaref,TamSX3("LL1_TAREFA")[1])+cFrente))
nPartic := LL1->LL1_EXEC

If !Empty(cTaref)
	dbSelectArea("AF9")
	dbSetOrder(1)
	If dbSeek(xFilial()+AF8->AF8_PROJET+AF8->AF8_REVISA+PadR(cTaref,TamSX3("AF9_TAREFA")[1]))
		nPerc := NoRound((nquant/(af9->af9_quant*(nPartic/100))) *100,TamSX3("LL2_PERC")[2])
	EndIf
Else
	nPerc := NoRound(100,TamSX3("LL2_PERC")[2])
EndIf
	
RestArea(aAreaAF9)
RestArea(aArea)
Return nPerc

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³RECACAFFFRT ³ Autor ³ Rodrigo Antonio       ³ Data ³02/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna o Quant de todas as frentes para uma tarefa		 	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao ³ 															 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RECACAFFFRT(cProjet ,cRevisa ,cTarefa ,dData )
Local nQtdTrf := 0
Local nQtdFrt := 0

dbSelectArea("LL1")
DbSetOrder(1) //LL1_FILIAL, LL1_PROJET, LL1_REVISA, LL1_TAREFA, LL1_CODFRT
DbSeek(xFilial("LL1") + AF8->AF8_PROJET + AF8->AF8_REVISA + cTarefa)
While LL1->(!EOF() .And.  LL1_FILIAL == xFilial("LL1") .AND. LL1_PROJET == AF8->AF8_PROJET .AND. LL1_REVISA == AF8->AF8_REVISA;
			 .AND. LL1_TAREFA == cTarefa )
	dbSelectArea("LL2")
	DbSetOrder(1) //LL2_FILIAL, LL2_PROJET, LL2_REVISA, LL2_CODFRT, LL2_TAREFA, LL2_DATA, 
	DbSeek(xFilial("LL2") +cProjet+cRevisa+ LL1->LL1_CODFRT + PadR(cTarefa,TamSX3("LL2_TAREFA")[1]) ) //DToS(dData)))
	While LL2->(!EOF() .And. LL2_FILIAL == xFilial("LL2")  .And. LL2_PROJET == cProjet .And. LL2_REVISA ==cRevisa .And. ;
				 LL2_CODFRT ==LL1->LL1_CODFRT .And.  LL2_TAREFA == PadR(cTarefa,TamSX3("LL2_TAREFA")[1]))
		
		nQtdFrt := LL2->LL2_QUANT
		LL2->(DbSkip())
	Enddo
	
	nQtdTrf += nQtdFrt
	
	LL1->(DbSkip())
	
Enddo
Return nQtdTrf


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)                                                         
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor     
	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)  
		nTam *= 0.8                                                                
	ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600                
		nTam *= 1                                                                  
	Else	// Resolucao 1024x768 e acima                                           
		nTam *= 1.28                                                               
	EndIf                                                                         
                                                                                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                               
	//³Tratamento para tema "Flat"³                                               
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                               
	If "MP8" $ oApp:cVersion                                                      
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()                      
			nTam *= 0.90                                                            
		EndIf                                                                      
	EndIf                                                                         
Return Int(nTam)                                                                

                                                                                
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ NwFieldGet ³ Autor ³ Ricardo Mansano       ³ Data ³06/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Retorna Valor da Celula da NewGetDados                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ oObjeto := Objeto da NewGetDados                             ³±±
±±³           ³ cCampo  := Nome do Campo a ser localizado                    ³±±
±±³           ³ nLinha  := Linha da GetDados, caso o parametro nao seja      ³±±
±±³           ³            preenchido o Default sera o nAt da NewGetDados    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ xRet := O Valor da Celula independente de seu TYPE           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NwFieldGet(oObjeto,cCampo,nLinha)                               
Local nCol := aScan(oObjeto:aHeader,{|x| AllTrim(x[2]) == Upper(cCampo)})       
Local xRet                                                                      
// Se nLinha nao for preenchida Retorna a Posicao de nAt do Objeto              
Default nLinha := oObjeto:nAt                                                   
	xRet := oObjeto:aCols[nLinha,nCol]                                             
Return(xRet)                                                                    
                                                                                
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ NwDeleted  ³ Autor ³ Ricardo Mansano       ³ Data ³06/09/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Verifica se a linha da NewGetDados esta Deletada.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ oObjeto := Objeto da NewGetDados                             ³±±
±±³           ³ nLinha  := Linha da GetDados, caso o parametro nao seja      ³±±
±±³           ³            preenchido o Default sera o nAt da NewGetDados    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³ lRet := True = Linha Deletada / False = Nao Deletada         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function NwDeleted(oObjeto,nLinha)                                       
Local nCol := Len(oObjeto:aCols[1])                                             
Local lRet := .T.                                                               
// Se nLinha nao for preenchida Retorna a Posicao de nAt do Objeto              
Default nLinha := oObjeto:nAt                                                   
	// Alimenta Celula com novo Valor                                              
	lRet := oObjeto:aCols[nLinha,nCol]                                             
Return(lRet)                                                                    

Function A040toFRT(cAlias,nReg,nOpcx)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclu.)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case nOpcx == 1
		t_CCTA040Dlg(,2)
	Case nOpcx == 2
		t_CCTA040Dlg(,3,aGetCpo)
	Case nOpcx == 3
		t_CCTA040Dlg(,4,aGetCpo)
	Case nOpcx == 4
		t_CCTA040Dlg(,5,aGetCpo)
EndCase

Return .T.


Template Function a40VldCampo()
Local lRet := .T.
Local aArea := GetArea()
Local uValor := &(ReadVar())
Local nX := 0
	If ReadVar() == "M->LL2_CODFRT"
		dbSelectArea("LL1")
		dbSetORDER(1)
		If !dbSeek(xFilial("LL1") + M->LL2_PROJET + M->LL2_REVISA + M->LL2_TAREFA + uValor )
			msgAlert("Frente nao faz parte da tarefa")
			lRet := .F.
		EndIf
		
		For nX := 1 to Len(ogdFrente:aCols)
			If !NwDeleted(ogdFrente,nX)
				If n <> nX
					If NwFieldGet(ogdFrente,"LL2_CODFRT",nX) == uValor
						msgAlert("Frente já informada para a tarefa")
						lRet := .F.
					EndIf
				EndIf
			EndIf
		Next nX
	EndIf
	
RestArea(aArea)	
	
Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³08/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados     ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local lHabVis 	:= .T.
Local lHabInc	:= .T.
Local lHabAlt	:= .T.
Local lHabExc	:= .T.
Local lVisual := ParamIXB[1]

Local aRotina	:= If(lVisual,{{ "Visualizar","A040toFRT", 0 , 2,,lHabVis}} ;  //"Visualizar"
					 ,{{ "Visualizar","A040toFRT", 0 , 2,  ,lHabVis},;  //"Visualizar"
					  { "Incluir","A040toFRT" , 0 , 3,  ,lHabInc},; //"Incluir"
					  { "Alterar","A040toFRT" , 0 , 4,  ,lHabAlt},;//"Alterar"
					  { "Excluir","A040toFRT" , 0 , 5, 5,lHabExc} } ) //"Excluir"
Return(aRotina)					  

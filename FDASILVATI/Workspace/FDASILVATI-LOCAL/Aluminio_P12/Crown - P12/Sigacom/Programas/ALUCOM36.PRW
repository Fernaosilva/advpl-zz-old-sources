#INCLUDE "PROTHEUS.CH"

#DEFINE MAXGETDAD 99999                      
#DEFINE MAXSAVERESULT 999

/*/  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUCOM36 ³ Autor ³ Felipe Geraldo        ³ Data ³ 19/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Manutencao da Tabela de Preco                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A033/10 - TABELA DE PRECOS - Chamado 268694			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista       ³  Data     ³ Chamado³ Manutencao Efetuada               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes  ³20/02/2014 ³ 287774 ³ Atualizado Calculo do preço       ³±±
±±³Adriano Guedes  ³12/03/2014 ³ 280090 ³ Ajuste posicionamento tabela AIA  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM36()

//Variaveis Locais
Local aCores     := {}

//Variaveis Privadas
Private aRotina   := COM36MNU() //Menu de opcoes
Private cCadastro := "Manutenção da Tabela de Preços"

//Verifica as cores da MBrowse
Aadd(aCores,{"PC6_APROVA<>'S' .AND. PC6_DATDE<=dDataBase .AND. PC6_DATATE>=dDataBase" , "BR_VERMELHO"})
Aadd(aCores,{"PC6_APROVA<>'S' .AND. (PC6_DATDE>=dDataBase .OR. PC6_DATATE<=dDataBase)", "BR_PRETO"})
Aadd(aCores,{"PC6_APROVA=='S' .AND. (PC6_DATDE>=dDataBase .OR. PC6_DATATE<=dDataBase)", "BR_AMARELO"})
Aadd(aCores,{"PC6_APROVA=='S' .AND. PC6_DATDE<=dDataBase .AND. PC6_DATATE>=dDataBase" , "BR_VERDE"})

//Posiona no primeiro registro da filial
dbSelectArea("PC6")
dbSetOrder(1)
dbSeek(xFilial("PC6"))

//Endereca para a funcao MBrowse
mBrowse(06,01,22,75,"PC6",,,,,,aCores)

//Restaura a Integridade da Rotina
dbSelectArea("PC6")
dbSetOrder(1)
dbClearFilter()

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ COM36MNU ³ Autor ³ Felipe Geraldo	    ³ Data ³ 19.04.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definição do aRotina (Menu funcional)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum				                            	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum				                            	      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM36MNU()

Local _aRotina := {	{ "Pesquisar"	, "AxPesqui"	,0,1,0,.F.},;
					{ "Visualizar"	, "U_COM36Tab"	,0,2,,.T.},;
					{ "Incluir"		, "U_COM36Tab"	,0,3,,.T.},; 
					{ "Alterar"		, "U_COM36Tab"	,0,4,,.T.},;
					{ "Excluir"		, "U_COM36Tab"	,0,5,,.T.},;
					{ "Copiar"		, "U_COM36Tab"	,0,3,,.T.},;
					{ "Legenda"		, "U_COM36Leg"	,0,2,,.T.}}

Return(_aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM36TAB ³ Autor ³ Felipe Geraldo        ³ Data ³ 19/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Manutencao da Tabela de Preco                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do Arquivo                                       ³±±
±±³          ³ExpN1: Numero do Registro                                     ³±±
±±³          ³ExpN2: Opcao do aRotina                                       ³±±
±±³          ³ExpL1: Comanda visualiz:se por outra rotina atraves do produto³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum				                            	        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM36TAB(cAlias,nReg,nOpc,lConsulta)

//Variaveis Locais
Local aArea     := GetArea()
Local aPosObj   := {}
Local aObjects  := {}
Local aSize     := {}
Local aInfo     := {}
Local aButtons  := {{"PESQUISA",{|| GdSeek(oGetDad,OemtoAnsi("Busca Produto"),,,.T.) }, OemtoAnsi("Busca Produto"), OemtoAnsi("Busca") }}
Local aStruPC7  := {}
Local nStyle    := 0
Local nX        := 0
Local nOpcA     := 0
Local nCntFor   := 0
Local cQuery    := ""
Local cAliasPC7 := "PC7"
Local lCopia    := nOpc==6
Local lAltera   := nOpc==4
Local lContinua := .T.
Local lQuery    := .F.
Local oDlg
Local oGetD

//Variaveis Privadas
Private _lSincro  := .T.
Private aHeader := {}
Private aCols   := {}
Private aTELA[0][0]
Private aGETS[0]
Private oGetDad

//Declaracao Default de variaveis
Default cCadastro := "Tabela de Preços - Suprimentos"
Default nOpc      := 2
Default INCLUI    := .F.
Default ALTERA    := .F.
Default lConsulta := .F.

//Verifica a Operacao
If INCLUI .Or. lCopia
	nStyle := GD_INSERT+GD_UPDATE+GD_DELETE
ElseIf ALTERA
	nStyle := GD_UPDATE
Else
	nStyle := 0
EndIf

//Verifica se a tabela PC6 esta Eof()
lContinua := If( nOpc = 2 .And. PC6->(Eof()), .F. , .T.)

//Verifica se a tabela pode ser excluida
If lContinua .AND. nOpc  = 5
	lContinua := COM36EXC()
EndIf

//Se continua
If lContinua
    
	//Adiciona botao exceto para visualizar e excluir
	If nOpc <> 2 .AND. nOpc <> 5
		aAdd(aButtons,{"BUDGETY",{||U_COM36REC()},"Recalcula","Recalcula"})
	EndIf
	
	//Inicializa as variaveis da Enchoice
	If INCLUI .OR. lCopia
		RegToMemory( "PC6", .T., .F. )
	EndIf

	If !INCLUI .OR. lCopia		
		
		If lCopia .OR. nOpc == 2 .OR. SoftLock("PC6")
		
			If !lCopia
				RegToMemory( "PC6" , .F., .F. )
			Else
				M->PC6_CODFOR := PC6->PC6_CODFOR
				M->PC6_LOJFOR := PC6->PC6_LOJFOR
				M->PC6_NOMFOR := PC6->PC6_NOMFOR
				M->PC6_DESCRI := PC6->PC6_DESCRI
				M->PC6_DATDE  := PC6->PC6_DATDE
				M->PC6_DATATE := PC6->PC6_DATATE
				M->PC6_PTAX   := PC6->PC6_PTAX
				M->PC6_VAR1   := PC6->PC6_VAR1
				M->PC6_VAR2   := PC6->PC6_VAR2
				M->PC6_VAR3   := PC6->PC6_VAR3
				M->PC6_APROVA := "N"
			EndIf

			dbSelectArea("PC7")
			dbSetOrder(1)			
			
			//Guarda a Estrutura da PC7
			aStruPC7 := PC7->(dbStruct())

			cAliasPC7 := "PC7"
			lQuery    := .T.
			cQuery := " SELECT PC7.* FROM "	
			cQuery += RetSqlName("PC7")+ " PC7 "
			cQuery += " WHERE "
			If lCopia .AND. PC6->PC6_FILIAL <> xFilial("PC6")
				cQuery += " PC7.PC7_FILIAL = '" + PC6->PC6_FILIAL + "' AND "
			Else
				cQuery += " PC7.PC7_FILIAL = '" + xFilial("PC7") + "' AND "
			EndIf
			cQuery += " PC7.PC7_CODTAB = '"+PC6->PC6_CODTAB+"' AND "
			cQuery += " PC7.D_E_L_E_T_ = ' ' "
			cQuery += " ORDER BY "+SqlOrder(PC7->(IndexKey()))
			cQuery := ChangeQuery(cQuery)
			PC7->(dbCloseArea())

			//Monta aHeader e aCols utilizando a funcao FillGetDados
			If !INCLUI .OR. lCopia
				FillGetDados(nOpc,"PC7",1,,,,,,,cQuery,,,aHeader,aCols, ,,, "PC7")
				If lQuery
					dbSelectArea(cAliasPC7)
					dbCloseArea()
					ChkFile("PC7",.F.)
					dbSelectArea("PC6")
				EndIf	
			EndIf
		
		Else
			lContinua := .F.
		EndIf
		
	Else
	
		//Monta aHeader e aCols utilizando a funcao FillGetDados
		If Empty(aCols)
			FillGetDados(nOpc,"PC7",1,,,,,,,,,.T.,aHeader,aCols,,,)
			aCols[1][aScan(aHeader,{|x| Trim(x[2])=="PC7_ITEM"})] := StrZero(1,Len(PC7->PC7_ITEM))
		EndIf
		
	EndIf
	
Else
	
	If nOpc == 2
		Help(" ",1,"REGNOIS")
	EndIf
	
EndIf

If lContinua

	//Faz o calculo automatico de dimensoes de objetos
	aSize := MsAdvSize()
	AAdd( aObjects, { 100, 100, .T., .T. } )
	AAdd( aObjects, { 200, 200, .T., .T. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
	aPosObj 	:= MsObjSize( aInfo, aObjects,.T.)

	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 To aSize[6],aSize[5] of oMainWnd PIXEL
	EnChoice( "PC6", nReg, nOpc,,,,,aPosObj[1], , 3, , , , , ,.F. )	
	oGetD := MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nStyle,"U_COM36LOK()","U_COM36TOK()","+PC7_ITEM",,,MAXGETDAD,,/*cSuperDel*/,/*cDelOk*/,oDlg,@aHeader,@aCols)
	oGetDad := oGetD
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||aCols:=oGetD:Acols,nOpcA := 1,If(oGetd:TudoOk(),If(!Obrigatorio(aGets,aTela),nOpcA := 0,oDlg:End()),nOpcA := 0)},{||oDlg:End()},,aButtons )

	//Rotina de Gravacao da Tabela de preco
	If nOpcA == 1 .And. nOpc <> 2

		//Recalcula se nao eh exclusao
		If nOpc <> 5
			U_COM36REC()
		EndIf

		//Se eh alteracao e a tabela esta aprovada sincroniza as tabelas no padrao AIA e AIB
		If ALTERA .AND. PC6->PC6_APROVA == "S" 
		    Processa({||COM36SIN()}, "Aguarde, sincronizando tabelas..." )
		EndIf
		
		//Se esta sincronizado AIAxPC6 e AIBxPC7 grava a tabela no especifico PC6 e PC7
		If _lSincro
			Processa({||COM36GRV(nOpc-2)}, "Aguarde, gravando a Tabela de Preços..." )
			If INCLUI .Or. lCopia  //Envia email aos aprovadores na inclusao ou copia
				Processa({||COM36EML()}, "Aguarde, enviando email ao(s) aprovador(es)..." )
			EndIf
		EndIf
		
	EndIf

EndIf

//Restaura a entrada da Rotina
MsUnLockAll()
FreeUsedCode()
RestArea(aArea)

Return(nOpcA)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM36GRV ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Gravacao da Tabela de Preco                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Opcao da Gravacao sendo:                               ³±±
±±³          ³       [1] Inclusao                                           ³±±
±±³          ³       [2] Alteracao                                          ³±±
±±³          ³       [3] Exclusao                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum				                            	        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM36GRV(nOpcao)

Local nX      := 0
Local nY      := 0
Local nCntfor := 0
Local bCampo  := {|nCPO| Field(nCPO) }
Local cItem   := Repl("0",Len(PC7->PC7_ITEM))   
Local nCol	  := ASCAN(aHeader, {|x| Alltrim(x[2]) == "PC7_ITEM" })
Local _aCols  := oGetDad:aCols

//Ordena o aCols pela ordem de itens
aSort(_aCols,,,{|x,y|x[1] <= y[1]})

//Se nao eh exclusao
If nOpcao <> 3
	
	dbSelectArea("PC7")
	dbSetOrder(1)

	For nX := 1 To Len(_aCols)

		//Atualiza a PC6 (cabecalho)
		If nX = 1
		 
			dbSelectArea("PC6")
			dbSetOrder(1)
			If dbSeek( xFilial("PC6") + M->PC6_CODTAB )
				RecLock("PC6",.F.)
			Else
				RecLock("PC6",.T.)
			EndIf
			
			For nCntFor := 1 TO FCount()
				FieldPut(nCntFor,M->&(EVAL(bCampo,nCntFor)))
			Next nCntFor
			
			PC6->PC6_FILIAL := xFilial("PC6")
			PC6->(MsUnLock())
			
		EndIf		
		
		//Se a linha nao esta deletada
		If !_aCols[nX,Len(_aCols[nX])]
		
			dbSelectArea("PC7")		
			dbSetOrder(1)
			If dbSeek(xFilial("PC7") + M->PC6_CODTAB + _aCols[nX][nCol] )
				RecLock("PC7",.F.)
			Else
				RecLock("PC7",.T.)			
			EndIf

			For nY := 1 to Len(aHeader)
				If aHeader[nY][10] <> "V"
					PC7->(FieldPut(FieldPos(aHeader[nY][2]),_aCols[nX][nY]))
				EndIf
			Next nY

			cItem := Soma1(cItem,Len(PC7->PC7_ITEM))
			PC7->PC7_FILIAL := xFilial("PC7")
			PC7->PC7_CODTAB := PC6->PC6_CODTAB
			PC7->PC7_ITEM   := cItem
			PC7->(MsUnLock())

		EndIf

	Next nX
	
//Exclusao
Else

	//Apaga itens
	dbSelectArea("PC7")
	dbSetOrder(1)
	dbSeek( xFilial("PC7") + M->PC6_CODTAB )
	While ( PC7->(!Eof()) .And. xFilial("PC7") == PC7->PC7_FILIAL .And. M->PC6_CODTAB == PC7->PC7_CODTAB )
		
		//Lock e apaga o registro
		PC7->(RecLock("PC7",.F.))
		PC7->(dbDelete())
		PC7->(MsUnLock())

		//Proximo item
		PC7->(dbSkip())
		
	End

	//Apaga cabecalho
	dbSelectArea("PC6")
	dbSetOrder(1)
	If dbSeek( xFilial("PC6") + M->PC6_CODTAB )
		PC6->(RecLock("PC6",.F.))
		PC6->(dbDelete())
		PC6->(MsUnLock())
	EndIf
	
EndIf

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM36LOK ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Validacao da linha Ok                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Validou .T. ou .F.                            	        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM36LOK()

//Variaveis Locais
Local aArea     := GetArea()
Local lRetorno  := .T.
Local nPosProd  := aScan(aHeader,{|x| AllTrim(x[2])=="PC7_CODPRO"})
Local nPosTpCo  := aScan(aHeader,{|x| AllTrim(x[2])=="PC7_TPCOMP"})
Local nPosTpTr  := aScan(aHeader,{|x| AllTrim(x[2])=="PC7_TPTRAN"})
Local nUsado    := Len(aHeader)
Local nX        := 0
Local _aCols    := oGetDad:aCols

//Verifica os campos obrigatorios
If CheckCols(n,_aCols)

	//Se a linha nao esta deletada
	If lRetorno .And. !_aCols[n][nUsado+1]

		//Verifica se nao ha valores duplicados
		For nX := 1 To Len(_aCols)
			If nX <> N .And. !_aCols[nX][nUsado+1]		
				If ( nPosProd == 0 .Or. _aCols[nX][nPosProd] + _aCols[nX][nPosTpCo] + _aCols[nX][nPosTpTr] == _aCols[N][nPosProd] + _aCols[N][nPosTpCo] + _aCols[N][nPosTpTr] )
					lRetorno := .F.
					Help(" ",1,"JAGRAVADO")
				EndIf
			EndIf
		Next nX

		//Verifica se foi informado o produto
		If Empty(_aCols[n,nPosProd])
			Help(" ",1,"OBRIGAT")
			lRetorno := .F.
		EndIf
	EndIf

EndIf

//Restaura area
RestArea(aArea)

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM36TOK ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Validacao da Tudok                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Validou .T. ou .F.                            	        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM36TOK()

//Variaveis Locais
Local aArea    := GetArea()
Local lLinAti  := .F.
Local lRetorno := .T.
Local _aCols   := oGetDad:aCols

//Valida datas
If !Empty( M->PC6_DATDE ) .And. !Empty( M->PC6_DATATE ) .And. ( M->PC6_DATDE > M->PC6_DATATE )
	Help(" ",1,"DATA2INVAL")
	lRetorno := .F.
Endif

//Valida se existe alguma linha ativa na aCols
If lRetorno
	For _ni:=1 To Len(_aCols)
		If !(_aCols[_ni,Len(_aCols[_ni])])
			lLinAti := .T.
			Exit
		EndIf
	Next
	lRetorno := lLinAti
EndIf

//Restaura area
RestArea(aArea)

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM36LEG ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Legenda das tabelas                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM36LEG()

Local aLegenda := {{"BR_VERMELHO" , "Bloqueada e Dentro da Vigência"},;
					{"BR_PRETO"   , "Bloqueada e Fora da Vigência"}  ,;
					{"BR_AMARELO" , "Liberada e Fora da Vigência"}   ,;
					{"BR_VERDE"   , "Liberada e Dentro da Vigência"}}

BrwLegenda( cCadastro, "Status" , aLegenda )

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM36REC ³ Autor ³ Felipe Geraldo        ³ Data ³ 23/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Recalcula o preco final dos itens da aCols					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM36REC()

//Variaveis Locais
Local _nRetPrc := 0
Local _nPosVF1 := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF1"})
Local _nPosVF2 := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF2"})
Local _nPosVF3 := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF3"})
Local _nPosVF4 := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF4"})
Local _nPosVF5 := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF5"})
Local _nPosVF6 := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF6"})
Local _nPosVF7 := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF7"})
Local _nPosVF8 := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF8"})
Local _nPosVF9 := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF9"})
Local _nPosPrc := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_PRECO"})
Local _nValorF1 := 0
Local _nValorF2 := 0
Local _nValorF3 := 0
Local _nValorF4 := 0
Local _nValorF5 := 0
Local _nValorF6 := 0
Local _nValorF7 := 0
Local _nValorF8 := 0  
Local _nValorF9 := 0

//Recalcula o preco de cada item
For _nj:=1 To Len(oGetDad:aCols)
	
	//Se a linha nao esta deletada
	If !oGetDad:aCols[_nj, Len(oGetDad:aCols[_nj]) ]

		//Atualiza as variaveis
		_nValorF1 := oGetDad:aCols[_nj,_nPosVF1]
		_nValorF2 := oGetDad:aCols[_nj,_nPosVF2]
		_nValorF3 := oGetDad:aCols[_nj,_nPosVF3]
		_nValorF4 := oGetDad:aCols[_nj,_nPosVF4]
		_nValorF5 := oGetDad:aCols[_nj,_nPosVF5]
		_nValorF6 := oGetDad:aCols[_nj,_nPosVF6]
		_nValorF7 := oGetDad:aCols[_nj,_nPosVF7]
		_nValorF8 := oGetDad:aCols[_nj,_nPosVF8] 
		_nValorF9 := oGetDad:aCols[_nj,_nPosVF9]
	
		//Calculo do Preco
		_nRetPrc := (((((((M->PC6_VAR1*_nValorF9/100)+M->PC6_VAR2)*(_nValorF3/100))+((((M->PC6_VAR1+M->PC6_VAR2)*;
		                  (M->PC6_VAR3/100)))*(_nValorF4/100))+_nValorF1+(_nValorF2*(_nValorF7/100)))*;
		                   M->PC6_PTAX)+_nValorF5)/_nValorF6)+_nValorF8
	
		
		
			//Atualiza o preco o objeto e na aCols
		If _nPosPrc > 0			
			oGetDad:aCols[_nj,_nPosPrc] := _nRetPrc 
			If Len(aCols) >= _nj
				aCols[_nj,_nPosPrc] := _nRetPrc 
			EndIf
		EndIf
	EndIf

Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM36PRC ³ Autor ³ Felipe Geraldo        ³ Data ³ 24/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gatilho que Retorna o Preco chamado pelos campos da PC7		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ _nRetPrc (Preco do Item da tabela)                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM36PRC()

//Variaveis Locais
Local _nRetPrc  := 0 
Local _nPosVF1  := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF1"})
Local _nPosVF2  := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF2"})
Local _nPosVF3  := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF3"})
Local _nPosVF4  := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF4"})
Local _nPosVF5  := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF5"})
Local _nPosVF6  := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF6"})
Local _nPosVF7  := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF7"})
Local _nPosVF8  := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF8"}) 
Local _nPosVF9  := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_VARF9"})
Local _nPosPrc  := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_PRECO"})
Local _nValorF1 := Iif(Alltrim(SX7->X7_CAMPO)=="PC7_VARF1",M->PC7_VARF1,oGetDad:aCols[oGetDad:nAT,_nPosVF1])
Local _nValorF2 := Iif(Alltrim(SX7->X7_CAMPO)=="PC7_VARF2",M->PC7_VARF2,oGetDad:aCols[oGetDad:nAT,_nPosVF2])
Local _nValorF3 := Iif(Alltrim(SX7->X7_CAMPO)=="PC7_VARF3",M->PC7_VARF3,oGetDad:aCols[oGetDad:nAT,_nPosVF3])
Local _nValorF4 := Iif(Alltrim(SX7->X7_CAMPO)=="PC7_VARF4",M->PC7_VARF4,oGetDad:aCols[oGetDad:nAT,_nPosVF4])
Local _nValorF5 := Iif(Alltrim(SX7->X7_CAMPO)=="PC7_VARF5",M->PC7_VARF5,oGetDad:aCols[oGetDad:nAT,_nPosVF5])
Local _nValorF6 := Iif(Alltrim(SX7->X7_CAMPO)=="PC7_VARF6",M->PC7_VARF6,oGetDad:aCols[oGetDad:nAT,_nPosVF6])
Local _nValorF7 := Iif(Alltrim(SX7->X7_CAMPO)=="PC7_VARF7",M->PC7_VARF7,oGetDad:aCols[oGetDad:nAT,_nPosVF7])
Local _nValorF8 := Iif(Alltrim(SX7->X7_CAMPO)=="PC7_VARF8",M->PC7_VARF8,oGetDad:aCols[oGetDad:nAT,_nPosVF8]) 
Local _nValorF9 := Iif(Alltrim(SX7->X7_CAMPO)=="PC7_VARF9",M->PC7_VARF9,oGetDad:aCols[oGetDad:nAT,_nPosVF9])

//Calculo do Preco   
//Alterado Adriano Guedes em 20/02/2014 ***
//  Chamado 287774
//------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//_nRetPrc := ((((((M->PC6_VAR1+M->PC6_VAR2)*(_nValorF3/100))+((((M->PC6_VAR1+M->PC6_VAR2)*(M->PC6_VAR3/100)))*(_nValorF4/100))+_nValorF1+(_nValorF2*(_nValorF7/100)))*M->PC6_PTAX)+_nValorF5)/_nValorF6)+_nValorF8
  _nRetPrc :=((((((M->PC6_VAR1*_nValorF9/100)+M->PC6_VAR2)*(_nValorF3/100))  +    ((((M->PC6_VAR1+M->PC6_VAR2)*(M->PC6_VAR3/100)));
                     *(_nValorF4/ 100))+_nValorF1+(_nValorF2*(_nValorF7/100)))*M->PC6_PTAX) +_nValorF5)/_nValorF6+_nValorF8

 //------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//Atualiza o preco o objeto e na aCols
If _nPosPrc > 0 
	oGetDad:aCols[oGetDad:nAT,_nPosPrc] := _nRetPrc
	aCols[oGetDad:nAT,_nPosPrc] := _nRetPrc 
EndIf

Return _nRetPrc

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM36EXC ³ Autor ³ Felipe Geraldo        ³ Data ³ 24/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se a tabela pode ser excluida							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ _lRet (.T. Permite Exclusao ou .F. Nao Permite Exclusao		³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM36EXC()

Local _lRet := .T.

If PC6->PC6_APROVA == "S"
	_lRet := .F.
	MsgInfo( "A tabela " + PC6->PC6_CODTAB + " não pode ser excluída pois já está liberada!!!" , "Não Permitido" )
EndIf

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM36SIN ³ Autor ³ Felipe Geraldo        ³ Data ³ 24/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Sincroniza os registros das tabelas do padrao e especifico 	³±±
±±³          ³ (AIA X PC6 e  AIB X PC7)										³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM36SIN()

//Variaveis Locais
Local _aAreaAtu := GetArea()
Local _aCols    := oGetDad:aCols
Local _nQtdReg  := Len(_aCols)
Local _nPosItem := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_ITEM"})
Local _nPosPrc  := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_PRECO"})

//Tamanho da regua de processamento
ProcRegua(_nQtdReg)

//Abre nova transacao
Begin Transaction

//Sincroniza o preco de cada item
For _nk:=1 To _nQtdReg
	
	//Regua Processamento
	IncProc( "Aguarde, Sincronizando Tabelas...")
	
	dbSelectArea("AIB")
	dbSetOrder(1)
	If dbSeek( xFilial("AIB") + PC6->PC6_CODFOR + PC6->PC6_LOJFOR + PC6->PC6_CODTAB + _aCols[_nk,_nPosItem] )
	
		AIB->(Reclock("AIB",.F.))
		AIB->AIB_PRCCOM := _aCols[_nk,_nPosPrc]
		AIB->(MsUnlock())
	
	Else
			
		//Controle de sincronismo
		_lSincro := .F.
			
		//Aborta a transacao
		DisarmTransaction()
			
		//Aviso
		MsgInfo( "Falha no sincronismo da tabela " + PC6->PC6_CODTAB + ". A alteração da tabela não será efetivada. Favor enrar em contato com a área de TI!!!" , "Inconsistência PC7" )
			
		//Restaura areas
		RestArea(_aAreaAtu)
	
		Return nil
	
	EndIf

Next

//Atualiza registro na AIA
	dbSelectArea("AIA")                                                             
// Adriano chamado 280090  , nao estava atulaizando as datas no cabeçalho AIA, pois nao estava posicionado
	dbSetorder(1)
	If dbSeek( xFilial("AIB") + PC6->PC6_CODFOR + PC6->PC6_LOJFOR + PC6->PC6_CODTAB)
		AIA->(Reclock("AIA",.F.))
		AIA->AIA_DATDE  := M->PC6_DATDE
		AIA->AIA_DATATE := M->PC6_DATATE
		AIA->(MsUnlock())
		
	Else
		//Controle de sincronismo
		_lSincro := .F.
			
		//Aborta a transacao
		DisarmTransaction()
			
		//Aviso
		MsgInfo( "Falha no sincronismo da tabela " + PC6->PC6_CODTAB + ". A alteração da tabela não será efetivada. Favor enrar em contato com a área de TI!!!" , "Inconsistência PC7" )
			
		//Restaura areas
		RestArea(_aAreaAtu)
	
		Return nil
	
	EndIf	
//-----------------------------------------------------------------------------------------------------------
//Encerra transacao
End Transaction

//Restaura areas
RestArea(_aAreaAtu)

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM36EML ³ Autor ³ Felipe Geraldo        ³ Data ³ 25/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia email aos aprovadores									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM36EML()

Local _cEOL     := CHR(13)+CHR(10)	 
Local _cHoraTP	:= Time()
Local _cMensag  := ""
Local _cDestina := ""
Local _cDestAux := ""
Local _cAprovad := Alltrim(GetNewPar("CE_USERTPS",""))
Local _dDataTP	:= Date()
Local _aDestina := {}
Local _aRetPSW  := {}

_cMensag := "Foi cadastrada uma nova tabela de preços, com as informações abaixo, que precisa ser aprovada. <br>"
_cMensag += "<br>"
_cMensag += "=> Filial: "           + Alltrim(SM0->M0_FILIAL) + "<br>"
_cMensag += "=> Código da Tabela: " + PC6->PC6_CODTAB         + "<br>"
_cMensag += "=> Fornecedor: "       + PC6->PC6_CODFOR + "/"   + PC6->PC6_LOJFOR + " - " + Alltrim(PC6->PC6_NOMFOR) + "<br>"
_cMensag += "=> Vigência: "         + DtoC(PC6->PC6_DATDE)   + " a " + DtoC(PC6->PC6_DATATE) + "<br>"
_cMensag += "<br>"
_cMensag += "Favor verificar. <br><br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
_cMensag += "Data: " + DtoC(_dDataTP) + " Hora: " + _cHoraTP + _cEOL + "<br>"
_cMensag += "Mensagem gerada automaticamente pelo Gerenciador de Mensagens do Protheus <br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"

//Grava o codigo dos aprovadores em um array para buscar o email de cada um
For _nl:=1 To Len(_cAprovad)
	If Substr(_cAprovad,_nl,1) == "/" .OR. Substr(_cAprovad,_nl,1) == "\"
		aAdd(_aDestina,_cDestAux)
		_cDestAux := ""
	Else
		_cDestAux := _cDestAux + Substr(_cAprovad,_nl,1)
	EndIf
Next

//Grava no array o codigo do ultimo aprovador
If !Empty(_cDestAux)
	aAdd(_aDestina,_cDestAux)
EndIf

//Busca o email dos usuarios aprovadores
For _nZ:=1 To Len(_aDestina)
	PSWOrder(1)
	If PSWSeek(_aDestina[_nZ],.T.)
		_aRetPSW := PSWRet(1)
		If Len(_aRetPSW) > 0
			If Empty(_cDestina)
				_cDestina := Alltrim(_aRetPSW[1,14])
			Else
				_cDestina := _cDestina + ";" + Alltrim(_aRetPSW[1,14])
			EndIf
		EndIf
	EndIf
Next

//Envia o email
If !Empty(_cDestina)
	U_EnviaEml(_cDestina,"informatica@crowncork.com.br","Tabela de Preços para Aprovação",_cMensag,"",.T.)
Else
	MsgInfo( "Não foi encontrado um aprovador cadastrado. O e-mail não será enviado!!!" , "CE_USERTPS" )
EndIf

Return
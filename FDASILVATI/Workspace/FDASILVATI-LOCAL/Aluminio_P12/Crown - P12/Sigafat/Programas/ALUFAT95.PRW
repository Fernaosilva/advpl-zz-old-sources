#INCLUDE "PROTHEUS.CH"
#Include "TOPCONN.CH"

#DEFINE MAXGETDAD 99999
#DEFINE MAXSAVERESULT 999

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFAT95 ³ Autor ³ Felipe Geraldo        ³ Data ³ 21/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Manutencao da Pre Tabela de Precos Compartilhada   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A018/13 Tabela Precos Compartilhada - Chamado 296733 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe    ³15/04/15³319838 ³ Projeto A021/14 - FRETE EXPORTACAO			³±±
±±³Geraldo   ³        ³       ³Atualiza o frete p/ as exportacoes na tabela ³±±
±±³          ³        ³       ³de grupo de produtos (PBS) e nao mais no ca- ³±±
±±³          ³        ³       ³becalho da tabela de precos (SZR)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe    ³18/09/15³329899 ³ Valida se o cadastro cliente x produto nao  ³±±
±±³Geraldo   ³        ³       ³esta bloqueado								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe    ³04/11/15³303631 ³ PROJETO A002/14 - COMPARTILHAMENTO CADASTRO ³±±
±±³Geraldo   ³        ³       ³ Busca dados no ZZG e nao mais no SA1        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO   ³16/12/16³356121 ³ Inclui usuario de inclusao ou alteracao na  ³±±
±±³LIMA		 ³		  ³       ³ tabela de aprovacao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO   ³21/03/17³362908 ³ Retira Validacao do campo ZZG_A_TES2        ³±±
±±³LIMA		 ³		  ³       ³ tabela de aprovacao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO   ³17/05/17³360685 ³ nao gera tabela de preco para produto       ³±±
±±³LIMA		 ³		  ³       ³ bloqueado na copia e inclui TES para o PIA  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFAT95()

//Variaveis Locais
Local aCores     := {}

//Variaveis Privadas
Private aRotina   := FAT95MNU() //Menu de opcoes
Private cCadastro := "Pré Tabela de Preços"

//Verifica as cores da MBrowse
Aadd(aCores,{"PC9_APROVA<>'S' .OR. ( PC9_APROVA=='S' .AND. (PC9_DATADE>=dDataBase .OR. PC9_DATATE<=dDataBase) )" , "BR_VERMELHO"})
Aadd(aCores,{"PC9_APROVA=='S' .AND. PC9_DATADE<=dDataBase .AND. PC9_DATATE>=dDataBase" , "BR_VERDE"})

//Posiona no primeiro registro da filial
dbSelectArea("PC9")
dbSetOrder(1)
dbSeek(xFilial("PC9"))

//Endereca para a funcao MBrowse
mBrowse(06,01,22,75,"PC9",,,,,,aCores)

//Restaura a Integridade da Rotina
dbSelectArea("PC9")
dbSetOrder(1)
dbClearFilter()

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ FAT95MNU ³ Autor ³ Felipe Geraldo	    ³ Data ³ 21.01.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do aRotina (Menu funcional)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum				                            	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum				                            	      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT95MNU()

Local _aRotina := {	{ "Pesquisar"	, "AxPesqui"	,0,1,0,.F.},;
					{ "Visualizar"	, "U_FAT95Tab"	,0,2,,.T.},;
					{ "Incluir"		, "U_FAT95Tab"	,0,3,,.T.},; 
					{ "Alterar"		, "U_FAT95Tab"	,0,4,,.T.},;
					{ "Excluir"		, "U_FAT95Tab"	,0,5,,.T.},;
					{ "Copiar"		, "U_FAT95Tab"	,0,3,,.T.},;
					{ "Gerar"		, "U_FAT95Fec"	,0,3,,.T.},;
					{ "Legenda"		, "U_FAT95Leg"	,0,2,,.T.}}

Return(_aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT95TAB ³ Autor ³ Felipe Geraldo        ³ Data ³ 21/01/2014 ³±±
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

User Function FAT95TAB(cAlias,nReg,nOpc,lConsulta)

//Variaveis Locais
Local aArea     := GetArea()
Local aPosObj   := {}
Local aObjects  := {}
Local aSize     := {}
Local aInfo     := {}
Local aButtons  := {{"PESQUISA",{|| GdSeek(oGetDad,OemtoAnsi("Busca PA"),,,.T.) }, OemtoAnsi("Busca PA"), OemtoAnsi("Busca") }}
Local aStruPCA  := {}
Local nStyle    := 0
Local nX        := 0
Local nOpcA     := 0
Local nCntFor   := 0
Local cQuery    := ""
Local cAliasPCA := "PCA"
Local lCopia    := nOpc==6
Local lAltera   := nOpc==4
Local lContinua := .T.
Local lQuery    := .F.
Local oDlg
Local oGetD

//Variaveis Privadas
Private _lSincro := .T.
Private aHeader  := {}
Private aCols    := {}
Private aTELA[0][0]
Private aGETS[0]
Private oGetDad

//Declaracao Default de variaveis
Default cCadastro := "Pré Tabela de Preços"
Default nOpc      := 2
Default INCLUI    := .F.
Default ALTERA    := .F.
Default lConsulta := .F.

//Verifica a Operacao
If INCLUI .OR. lCopia .OR. ALTERA
	nStyle := GD_INSERT+GD_UPDATE+GD_DELETE
//ElseIf ALTERA
//	nStyle := GD_UPDATE
Else
	nStyle := 0
EndIf

//Verifica se a tabela PC9 esta Eof()
lContinua := If( nOpc = 2 .And. PC9->(Eof()), .F. , .T.)

//Verifica se a tabela pode ser alterada
If lContinua .AND. nOpc  = 4
	lContinua := FAT95ALT()
EndIf

//Verifica se a tabela pode ser excluida
If lContinua .AND. nOpc  = 5
	lContinua := FAT95EXC()
EndIf

//Se continua
If lContinua

	//Inicializa as variaveis da Enchoice
	If INCLUI .OR. lCopia
		RegToMemory( "PC9", .T., .F. )
	EndIf

	If !INCLUI .OR. lCopia		
		
		If lCopia .OR. nOpc == 2 .OR. SoftLock("PC9")
		
			If !lCopia
				RegToMemory( "PC9" , .F., .F. )
			Else
				M->PC9_DESCRI := PC9->PC9_DESCRI
				M->PC9_GRPCLI := PC9->PC9_GRPCLI
				M->PC9_DESGRP := PC9->PC9_DESGRP
				M->PC9_PTAX   := PC9->PC9_PTAX
				M->PC9_DTEMIS := Date()
				M->PC9_DATADE := PC9->PC9_DATADE
				M->PC9_DATATE := PC9->PC9_DATATE
				M->PC9_APROVA := "N"
				M->PC9_CLOSED := "N"
			EndIf

			dbSelectArea("PCA")
			dbSetOrder(1)			
			
			//Guarda a Estrutura da PCA
			aStruPCA := PCA->(dbStruct())
			cAliasPCA := "PCA"

			lQuery    := .T.
			cQuery := " SELECT PCA.* FROM "	
			cQuery += RetSqlName("PCA")+ " PCA "
			cQuery += " WHERE "
			cQuery += " PCA.PCA_FILIAL = '" + xFilial("PCA") + "' AND "
			cQuery += " PCA.PCA_CODTAB = '" + PC9->PC9_CODTAB + "' AND "
			cQuery += " PCA.D_E_L_E_T_ = ' ' "
			cQuery += " ORDER BY " + SqlOrder(PCA->(IndexKey()))
			cQuery := ChangeQuery(cQuery)
			PCA->(dbCloseArea())

			//Monta aHeader e aCols utilizando a funcao FillGetDados
			If !INCLUI .OR. lCopia
				FillGetDados(nOpc,"PCA",1,,,,,,,cQuery,,,aHeader,aCols, ,,, "PCA")
				If lQuery
					dbSelectArea(cAliasPCA)
					dbCloseArea()
					ChkFile("PCA",.F.)
					dbSelectArea("PC9")
				EndIf	
			EndIf
		
		Else
			lContinua := .F.
		EndIf
		
	Else
	
		//Monta aHeader e aCols utilizando a funcao FillGetDados
		If Empty(aCols)
			FillGetDados(nOpc,"PCA",1,,,,,,,,,.T.,aHeader,aCols,,,)
			aCols[1][aScan(aHeader,{|x| Trim(x[2])=="PCA_ITEM"})] := StrZero(1,Len(PCA->PCA_ITEM))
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
	EnChoice( "PC9", nReg, nOpc,,,,,aPosObj[1], , 3, , , , , ,.F. )	
	oGetD := MsNewGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nStyle,"U_FAT95LOK()","U_FAT95TOK()","+PCA_ITEM",,,MAXGETDAD,,/*cSuperDel*/,/*cDelOk*/,oDlg,@aHeader,@aCols)
	oGetDad := oGetD
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||aCols:=oGetD:Acols,nOpcA := 1,If(oGetd:TudoOk(),If(!Obrigatorio(aGets,aTela),nOpcA := 0,oDlg:End()),nOpcA := 0)},{||oDlg:End()},,aButtons )

	//Rotina de Gravacao da Tabela de preco
	If nOpcA == 1 .And. nOpc <> 2

		//Grava a PRE tabela de precos
		Processa({||FAT95GRV(nOpc-2)}, "Aguarde, gravando a Pré Tabela de Preços..." )
		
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
±±³Fun‡…o    ³ FAT95GRV ³ Autor ³ Felipe Geraldo        ³ Data ³ 21/01/2014 ³±±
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

Static Function FAT95GRV(nOpcao)

Local nX      := 0
Local nY      := 0
Local nCntfor := 0
Local bCampo  := {|nCPO| Field(nCPO) }
Local cItem   := Repl("0",Len(PCA->PCA_ITEM))   
Local nCol	  := ASCAN(aHeader, {|x| Alltrim(x[2]) == "PCA_ITEM" })
Local _aCols  := oGetDad:aCols

//Ordena o aCols pela ordem de itens
aSort(_aCols,,,{|x,y|x[1] <= y[1]})

//Se nao eh exclusao
If nOpcao <> 3
	
	dbSelectArea("PCA")
	dbSetOrder(1)

	For nX := 1 To Len(_aCols)

		//Atualiza a PC9 (cabecalho)
		If nX = 1
		 
			dbSelectArea("PC9")
			dbSetOrder(1)
			If dbSeek( xFilial("PC9") + M->PC9_CODTAB )
				RecLock("PC9",.F.)
			Else
				RecLock("PC9",.T.)
			EndIf
			
			For nCntFor := 1 TO FCount()
				FieldPut(nCntFor,M->&(EVAL(bCampo,nCntFor)))
			Next nCntFor
			
			PC9->PC9_FILIAL := xFilial("PC9")
			PC9->PC9_USRAPR := ""
			PC9->PC9_HORAPR := ""
			PC9->PC9_DATAPR := sTod("")
			PC9->(MsUnLock())
			
		EndIf		
		
		//Se a linha nao esta deletada
		If !_aCols[nX,Len(_aCols[nX])]
		
			dbSelectArea("PCA")		
			dbSetOrder(1)
			If dbSeek(xFilial("PCA") + M->PC9_CODTAB + _aCols[nX][nCol] )
				RecLock("PCA",.F.)
			Else
				RecLock("PCA",.T.)			
			EndIf

			For nY := 1 to Len(aHeader)
				If aHeader[nY][10] <> "V"
					PCA->(FieldPut(FieldPos(aHeader[nY][2]),_aCols[nX][nY]))
				EndIf
			Next nY

			cItem := Soma1(cItem,Len(PCA->PCA_ITEM))
			PCA->PCA_FILIAL := xFilial("PCA")
			PCA->PCA_CODTAB := PC9->PC9_CODTAB
			PCA->PCA_ITEM   := cItem
			PCA->(MsUnLock())

		EndIf

	Next nX

//Exclusao
Else

	//Apaga itens
	dbSelectArea("PCA")
	dbSetOrder(1)
	dbSeek( xFilial("PCA") + M->PC9_CODTAB )
	While ( PCA->(!Eof()) .And. xFilial("PCA") == PCA->PCA_FILIAL .And. M->PC9_CODTAB == PCA->PCA_CODTAB )
		
		//Lock e apaga o registro
		PCA->(RecLock("PCA",.F.))
		PCA->(dbDelete())
		PCA->(MsUnLock())

		//Proximo item
		PCA->(dbSkip())
		
	End

	//Apaga cabecalho
	dbSelectArea("PC9")
	dbSetOrder(1)
	If dbSeek( xFilial("PC9") + M->PC9_CODTAB )
		PC9->(RecLock("PC9",.F.))
		PC9->(dbDelete())
		PC9->(MsUnLock())
	EndIf
	
EndIf

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT95LOK ³ Autor ³ Felipe Geraldo        ³ Data ³ 21/01/2014 ³±±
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

User Function FAT95LOK()

//Variaveis Locais
Local aArea     := GetArea()
Local lRetorno  := .T.
Local nPosGrp   := aScan(aHeader,{|x| AllTrim(x[2])=="PCA_GRPPRO"})
Local nPosDesc  := aScan(aHeader,{|x| AllTrim(x[2])=="PCA_DESCGR"})
Local nUsado    := Len(aHeader)
Local nX        := 0
Local _aCols    := oGetDad:aCols

//Verifica os campos obrigatorios
If CheckCols(n,_aCols)

	//Se a linha nao esta deletada
	If lRetorno .And. !_aCols[n][nUsado+1]

		//Verifica se nao ha grupo de produto duplicado
		For nX := 1 To Len(_aCols)
			If nX <> N .And. !_aCols[nX][nUsado+1]		
				If ( nPosGrp == 0 .Or. _aCols[nX][nPosGrp] == _aCols[N][nPosGrp] )
					//If Alltrim(Substr(_aCols[nX][nPosDesc],1,25)) == Alltrim(Substr(_aCols[N][nPosDesc],1,25))
					lRetorno := .F.
					MsgInfo( "Já existe uma linha para esse grupo de produtos (PA)!!!" , "JAGRAVADO" )
					//EndIf
				EndIf
			EndIf
		Next nX

		//Verifica se foi informado o produto
		If Empty(_aCols[n,nPosGrp])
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
±±³Fun‡…o    ³ FAT95TOK ³ Autor ³ Felipe Geraldo        ³ Data ³ 21/01/2014 ³±±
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

User Function FAT95TOK()

//Variaveis Locais
Local aArea    := GetArea()
Local lLinAti  := .F.
Local lRetorno := .T.
Local _aCols   := oGetDad:aCols

//Valida datas
If !Empty( M->PC9_DATADE ) .And. !Empty( M->PC9_DATATE ) .And. ( M->PC9_DATADE > M->PC9_DATATE )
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
±±³Fun‡…o    ³ FAT95LEG ³ Autor ³ Felipe Geraldo        ³ Data ³ 21/01/2014 ³±±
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

User Function FAT95LEG()

Local aLegenda := {{"BR_VERMELHO" , "Bloqueada ou Fora da Vigência"},;
				   {"BR_VERDE"   , "Liberada e Vigente"}}

BrwLegenda( cCadastro, "Status" , aLegenda )

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT95ALT ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se a tabela pode ser alterada							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ _lRet (.T. Permite Exclusao ou .F. Nao Permite Exclusao		³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT95ALT()

Local _lRet := .T.

If PC9->PC9_CLOSED == "S"
	_lRet := .F.
	MsgInfo( "A Pré tabela " + PC9->PC9_CODTAB + " não pode ser alterada pois já gerou as tabelas de preço!!!" , "Não Permitido" )
EndIf

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT95EXC ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/01/2014 ³±±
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

Static Function FAT95EXC()

Local _lRet := .T.

If PC9->PC9_APROVA == "S"
	_lRet := .F.
	MsgInfo( "A tabela " + PC9->PC9_CODTAB + " não pode ser excluída pois já está liberada!!!" , "Não Permitido" )
EndIf

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT95COD ³ Autor ³ Felipe Geraldo        ³ Data ³ 21/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicializador padrao do campo PC9_CODTAB que retorna o codigo³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FAT95COD()

//Variaveis Locais
Local _aAreaAtu := GetArea()
Local _cRet   := ""
Local _cQuery := ""

//Valida se ja existe o alias
If Select("TRBPC9") > 0
	TRBPC9->(dbCloseArea())
EndIf

//Executa a seleção dos registros
_cQuery	:= " SELECT MAX(PC9_CODTAB) CODTAB "
_cQuery	+= " FROM " + RetSqlName("PC9") + " PC9 "
_cQuery	+= " WHERE PC9.D_E_L_E_T_ <> '*' "
_cQuery	+= " AND PC9_FILIAL = '" + xFilial("PC9") + "' "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBPC9",.T.,.T.)

//Busca o maior valor do campo PC9_CODTAB na filial atual
dbSelectArea("TRBPC9")
TRBPC9->(dbGoTop())

//Incrementa o maior CODTAB
_cRet := Soma1(TRBPC9->CODTAB)

//Fecha os Alias
TRBPC9->(dbCloseArea())

//Restaura Areas
RestArea(_aAreaAtu)

Return (_cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT95FEC ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Fecha a pre tabela											³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FAT95FEC()

//Variaveis locais
Local _aAreaAtu := GetArea()

//Variaveis privadas
Private _lComita   := .T.
Private _lSA1Exc   := .T.
Private _aClientes := {}
Private _aProdutos := {}
Private _aGrpProds := {}

If SM0->M0_CODIGO + SM0->M0_CODFIL <> "0101" //Soh permite fechar tabelas atraves da filial CEMA Manaus
	MsgInfo( "Para gerar as tabelas de preço acesse essa rotina através da filial CEMA Manaus!!!" , "Já Fechada" )
ElseIf PC9->PC9_CLOSED == "S" //Se a tabela ja foi fechada
	MsgInfo( "A pré tabela " + PC9->PC9_CODTAB + " já gerou as tabelas de preço!!!" , "Já Fechada" )
Else
	If MsgYesNo("Deseja realmente gerar as tabelas de preço através da Pré Tabela " + PC9->PC9_CODTAB + "? Ela não poderá mais ser alterada!!! " ,"AVISO")
		BeginTran() //Abre a transacao
		If FAT95PRO() //Se processamento foi ok
			RecLock("PC9",.F.)
			PC9->PC9_CLOSED := "S" //Flega a tabela como fechada
			PC9->(MsUnLock())
		Else //Se houve problema no processamento
			DisarmTransaction() //Aborta a transacao
			MsUnlockAll() //Libera todos os registros lockados
			Return
		EndIf
		EndTran() //Finaliza a transacao e grava os registros
		MsUnlockAll() //Libera todos os registros lockados
	EndIf
EndIf

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT95PRO ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que chama rotina de geracao das tabelas no SZR		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT95PRO()

//Variaveis locais
Local _lRet     := .F.
Local _aAreaAtu := GetArea()
Local _aAreaPC8 := PC8->(GetArea())
Local _aAreaPC9 := PC9->(GetArea())
Local _aAreaPCA := PCA->(GetArea())
Local _aAreaPCB := PCB->(GetArea())

dbSelectArea("PCB")
dbSetOrder(1)
PCB->(dbGoTop())
While PCB->(!Eof())

	//Retorna os clientes e produtos da filial
	Processa({||FAT95GET(PCB->PCB_EMP,PCB->PCB_FIL)}, "Buscando os dados na filial " + PCB->PCB_EMP + "/" + PCB->PCB_FIL )
	
	//Gera as tabelas se houver clientes e produtos na filial
	If Len(_aClientes) > 0 .AND. Len(_aProdutos) > 0
		Processa({||FAT95ATU(PCB->PCB_EMP,PCB->PCB_FIL)}, "Gerando as tabelas na filial " + PCB->PCB_EMP + "/" + PCB->PCB_FIL )
	EndIf
	
	//Se houve problema aborta a transacao e nao grava nenhum tabela
	If !_lComita
		Exit
	EndIf
	
	//Proxima filial
	PCB->(dbSkip())

End

//Variavel de retorno
_lRet := _lComita

//Restaura areas
RestArea(_aAreaPC8)
RestArea(_aAreaPC9)
RestArea(_aAreaPCA)
RestArea(_aAreaPCB)
RestArea(_aAreaAtu)

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT95GET ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca os dados de clientes e produtos						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT95GET(_cEmpr,_cFil)

//Variaveis locais
Local _cQuery    := ""
Local _cIndex    := CriaTrab(nil,.f.)
Local _cChave    := "X2_CHAVE"
Local _lTemSB1   := .F.
Local _nQtdReg   := 2 //PCB->(LastRec())
Local _aAreaAnt  := GetArea()

//Zera os arrays
_aClientes := {}
_aProdutos := {}
_aGrpProds := {}

//Tamanho da regua de processamento
ProcRegua(_nQtdReg)

//CLIENTES

//Valida se ja existe o alias
If Select("TMPSX2") > 0
	TMPSX2->(dbCloseArea())
EndIf

//Verifica o modo de acesso do cadastro de clientes
dbUseArea(.T.,__LocalDriver,"\SYSTEM\SX2" + _cEmpr + "0.DTC","TMPSX2")
IndRegua("TMPSX2",_cIndex,_cChave,,,"Selecionando Registros...") 
TMPSX2->(dbSeek("SA1"))
If TMPSX2->X2_MODO == "C"
	_lSA1Exc := .F.
EndIf

//Fecha o alias
TMPSX2->(dbCloseArea())

//Valida se ja existe o alias
If Select("TRBSA1") > 0
	TRBSA1->(dbCloseArea())
EndIf

//Executa a seleção dos registros (clientes do grupo)
_cQuery	:= " SELECT * "
//_cQuery	+= " FROM SA1" + _cEmpr + "0 SA1 "
_cQuery	+= " FROM SA1010 SA1 "
_cQuery	+= " INNER JOIN "+ RetSqlName("ZZG") +" ZZG ON ZZG_A_CL=A1_COD AND ZZG_A_LJ=A1_LOJA AND ZZG_FILIAL = '" + _cFil + "' AND ZZG.D_E_L_E_T_ = ' ' "
_cQuery	+= " WHERE SA1.D_E_L_E_T_ <> '*' "
If _lSA1Exc
	_cQuery	+= " AND A1_FILIAL = '" + _cFil + "' "
Else
	_cQuery	+= " AND A1_FILIAL = ' ' "
EndIf
_cQuery	+= " AND A1_GRPCLI = '" + PC9->PC9_GRPCLI + "' "
_cQuery	+= " AND A1_MSBLQL <> '1' "
_cQuery	+= " ORDER BY A1_COD,A1_LOJA "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBSA1",.T.,.T.)

//Busca os clientes do grupo
dbSelectArea("TRBSA1")
TRBSA1->(dbGoTop())
While TRBSA1->(!Eof())
	aAdd( _aClientes , { TRBSA1->A1_COD , TRBSA1->A1_LOJA })
	TRBSA1->(dbSkip())
End

//Regua Processamento - CLIENTES
IncProc( "Buscando Clientes do Grupo..." )

//Fecha o alias
TRBSA1->(dbCloseArea())

//Se nao houver clientes no grupo na filial
If Len(_aClientes) = 0
	RestArea(_aAreaAnt)
	Return
EndIf

//PRODUTOS

//Adiciona todos os produtos do grupo
dbSelectArea("PCA")
dbSetOrder(1)
dbSeek( xFilial("PCA") + PC9->PC9_CODTAB )
While PCA->(!Eof()) .AND. PCA->PCA_FILIAL + PCA->PCA_CODTAB == PC9->PC9_FILIAL + PC9->PC9_CODTAB

	_lTemSB1 := .F.
	
	//Valida se ja existe o alias
	If Select("TRBSB1") > 0
		TRBSB1->(dbCloseArea())
	EndIf
	
	//Executa a seleção dos registros (produto do grupo)
	_cQuery	:= " SELECT * "
	_cQuery	+= " FROM SB1" + _cEmpr + "0 SB1 "
	_cQuery	+= " WHERE D_E_L_E_T_ <> '*' "
	_cQuery	+= " AND B1_FILIAL = '" + _cFil + "' "
	_cQuery	+= " AND SUBSTR(B1_COD,1,1) = '4' "	
	_cQuery	+= " AND B1_GRUPO  = '" + PCA->PCA_GRPPRO + "' "
	_cQuery	+= " AND B1_MSBLQL <> '1' "
	_cQuery	+= " ORDER BY B1_COD "
	_cQuery := ChangeQuery(_cQuery)
	dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBSB1",.T.,.T.)
	
	//Busca os produtos do grupo
	dbSelectArea("TRBSB1")
	TRBSB1->(dbGoTop())
	While TRBSB1->(!Eof())
		_lTemSB1 := .T.
		If aScan(_aProdutos, {|x| x[1] == TRBSB1->B1_COD }) = 0 //Verifica se o codigo ja esta no array
			aAdd( _aProdutos , { TRBSB1->B1_COD , TRBSB1->B1_DESC , PCA->PCA_VLRPRO , PCA->PCA_GRPPRO , "" , "" , .F. }) //SZS
		EndIf
		TRBSB1->(dbSkip())
	End
	
	//Soh coloca o grupo uma vez no array
	If _lTemSB1
		If aScan(_aGrpProds, {|x| x[1] == PCA->PCA_GRPPRO }) = 0 //Verifica se o codigo ja esta no array
			aAdd( _aGrpProds , { PCA->PCA_GRPPRO , PCA->PCA_VLRPRO , .F.}) //PBS
		EndIf
	EndIf

	PCA->(dbSkip())

End

//Regua Processamento - PRODUTOS
IncProc( "Buscando Produtos dos Grupos..." )

//Fecha o alias
TRBSB1->(dbCloseArea())

//Se nao houver produtos no grupo na filial
If Len(_aProdutos) = 0
	RestArea(_aAreaAnt)
	Return
EndIf

//Restaura area
RestArea(_aAreaAnt)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT95ATU ³ Autor ³ Felipe Geraldo        ³ Data ³ 27/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza e cria as tabelas no SZR / SZS / PBS				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT95ATU(_cEmpr,_cFil)

//Variaveis locais
Local _aAreaAnt := GetArea()
Local _cModo    := "" //"C"
Local _cAlsSA1  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"SA1")
Local _cAlsSA7  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"SA7")
Local _cAlsSB1  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"SB1")
Local _cAlsSBM  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"SBM")
Local _cAlsSZR  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"SZR")
Local _cAlsSZS  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"SZS")
Local _cAlsPBS  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"PBS")
Local _cAlsPBD  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"PBD")
Local _cAlsDA0  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"DA0")
Local _cAlsDA1  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"DA1")
Local _cAlsZZG  := Iif(Alltrim(_cEmpr)<>Alltrim(SM0->M0_CODIGO),GetNextAlias(),"ZZG") //Felipe - 04/11/15 - Chamado 303631 - Cadastro auxiliar de cliente
Local _aAreaSA1 := Iif(Alltrim(_cEmpr)==Alltrim(SM0->M0_CODIGO),(_cAlsSA1)->(GetArea()),{})
Local _aAreaSB1 := Iif(Alltrim(_cEmpr)==Alltrim(SM0->M0_CODIGO),(_cAlsSB1)->(GetArea()),{})
Local _aAreaSBM := Iif(Alltrim(_cEmpr)==Alltrim(SM0->M0_CODIGO),(_cAlsSBM)->(GetArea()),{})
Local _cTpFrete := ""
Local _cCondPag := "" //Felipe - 04/11/15 - Chamado 303631 - Cond pagto do cadastro auxiliar de cliente
Local _cTes1    := "" //Felipe - 04/11/15 - Chamado 303631 - Tes aliquota do cadastro auxiliar de cliente
Local _cTes2    := "" //Felipe - 04/11/15 - Chamado 303631 - Tes pauta do cadastro auxiliar de cliente
Local _cTes3    := "" //Felipe - 04/11/15 - Chamado 303631 - Tes isento do cadastro auxiliar de cliente
Local _cTes4    := "" // Ricardo Lima - 17/05/17
Local _cCodFre  := ""
Local _cCodSZR  := ""
Local _cItemTab := ""
Local _nItemTab := 0
Local _nPrcVen  := 0
Local _nValFre  := 0
Local _nValPrd  := 0
Local _lExport  := .F.

//Abre as tabelas de outra empresa
If Alltrim(_cEmpr) <> Alltrim(SM0->M0_CODIGO)

	If !EmpOpenFile(_cAlsSA1,"SA1",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro de clientes da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	Else
		_aAreaSA1 := (_cAlsSA1)->(GetArea())
	EndIf
	
	If !EmpOpenFile(_cAlsSA7,"SA7",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro de clientes x produtos da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	EndIf
	
	If !EmpOpenFile(_cAlsSB1,"SB1",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro de produtos da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	Else
		_aAreaSB1 := (_cAlsSB1)->(GetArea())
	EndIf

	If !EmpOpenFile(_cAlsSBM,"SBM",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro de grupos de produtos da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	Else
		_aAreaSBM := (_cAlsSBM)->(GetArea())
	EndIf

	If !EmpOpenFile(_cAlsSZR,"SZR",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro da tabela de preços (SZR) da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	EndIf
	
	If !EmpOpenFile(_cAlsSZS,"SZS",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro da tabela de preços (SZS) da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	EndIf

	If !EmpOpenFile(_cAlsPBS,"PBS",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro da tabela de preços (PBS) da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	EndIf

	If !EmpOpenFile(_cAlsPBD,"PBD",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro da tabela de preços (PBD) da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	EndIf

	If !EmpOpenFile(_cAlsDA0,"DA0",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro da tabela de preços (DA0) da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	EndIf

	If !EmpOpenFile(_cAlsDA1,"DA1",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro da tabela de preços (DA1) da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	EndIf

	//Felipe - 04/11/15 - Chamado 303631 - Abre a tabela ZZG
	If !EmpOpenFile(_cAlsZZG,"ZZG",1,.T.,_cEmpr,@_cModo)
		_lComita := .F.
		MsgInfo( "Falha na abertura do cadastro auxiliar de clientes (ZZG) da empresa 03 (ARUMÃ).  Processo abortado!!!" , "Abortado" )
		Return
	EndIf			

EndIf

//Percorre o array de clientes
For _nI:=1 To Len(_aClientes)

	//Posiciona SA1
	If _lSA1Exc
		dbSelectArea(_cAlsSA1)
		dbSetOrder(1)
		dbSeek( _cFil + _aClientes[_nI,1] + _aClientes[_nI,2] )
	Else
		dbSelectArea(_cAlsSA1)
		dbSetOrder(1)
		dbSeek( xFilial(_cAlsSA1) + _aClientes[_nI,1] + _aClientes[_nI,2] )
	EndIf

	//Valida cadastro de cliente x produto
	_lTemSA7 := FAT95VAL(PCB->PCB_EMP,PCB->PCB_FIL,_aClientes[_nI,1],_aClientes[_nI,2],_cAlsSA7)
    
	//Se existe registro do cliente no relacionamento com produtos
	If _lTemSA7

		//Felipe - 04/11/15 - Chamado 303631 - Busca dados no cadastro auxiliar de cliente
		dbSelectArea(_cAlsZZG)
		dbSetOrder(1)
		If !dbSeek( _cFil + (_cAlsSA1)->(A1_COD) + (_cAlsSA1)->(A1_LOJA) )
			_lComita := .F.
			MsgInfo( "Cliente " + _aClientes[_nI,1] + " da filial " + PCB->PCB_EMP + "/" + PCB->PCB_FIL + " não cadastrado na tabela auxiliar (tabela ZZG). Procssamento interrompido!!!" , "Abortado" )
			Return
		Else
			_cTpFrete := (_cAlsZZG)->(ZZG_A_TPFR)
			_cCondPag := (_cAlsZZG)->(ZZG_A_COND)
			_cTes1    := (_cAlsZZG)->(ZZG_A_TES1)
			//_cTes2    := (_cAlsZZG)->(ZZG_A_TES2)  // Ricardo Lima - 21/03/17
			_cTes3    := (_cAlsZZG)->(ZZG_A_TES3)
			_cTes4    := (_cAlsZZG)->(ZZG_TES4) // Ricardo Lima - 17/05/17
		EndIf					

		//Felipe - 04/11/15 - Chamado 303631 - Busca dados no cadastro auxiliar de cliente
		//Valida campos do cadastro de clientes
		If Empty(_cTpFrete)
			_lComita := .F.
			MsgInfo( "Tipo de frete não informado no cadastro auxiliar do cliente (tabela ZZG) " + _aClientes[_nI,1] + " da filial " + PCB->PCB_EMP + "/" + PCB->PCB_FIL + " .Procssamento interrompido!!!" , "Abortado" )
			Return
		//ElseIf Empty((_cAlsSA1)->(A1_COND))
		ElseIf Empty(_cCondPag)
			_lComita := .F.
			MsgInfo( "Condição de pagamento não informado no cadastro auxiliar do cliente (tabela ZZG) " + _aClientes[_nI,1] + " da filial " + PCB->PCB_EMP + "/" + PCB->PCB_FIL + " .Procssamento interrompido!!!" , "Abortado" )
			Return
		//ElseIf Empty((_cAlsSA1)->(A1_A_TES1))
		ElseIf Empty(_cTes1)
			_lComita := .F.
			MsgInfo( "TES aliquota não informado no cadastro auxiliar do cliente (tabela ZZG) " + _aClientes[_nI,1] + " da filial " + PCB->PCB_EMP + "/" + PCB->PCB_FIL + " .Procssamento interrompido!!!" , "Abortado" )
			Return
		//ElseIf Empty((_cAlsSA1)->(A1_A_TES2))
		// Ricardo Lima - 21/03/17
		/*ElseIf Empty(_cTes2)
			_lComita := .F.
			MsgInfo( "TES pauta não informado no cadastro auxiliar do cliente (tabela ZZG) " + _aClientes[_nI,1] + " da filial " + PCB->PCB_EMP + "/" + PCB->PCB_FIL + " .Procssamento interrompido!!!" , "Abortado" )
			Return
		*/				
		EndIf

		//Atualiza as variaveis
		_cItemTab := ""        
        _nItemTab := 0
        _nValFre  := 0
		_lExport  := IIf((_cAlsSA1)->(A1_EST)=="EX",.T.,.F.) //Se eh exportacao
		_cCodSZR  := U_FAT96NEX(_cEmpr,_cFil) //Retorna o proximo codigo de tabela disponivel
		_cCodFre  := U_FAT96FRE(_cEmpr,_cFil,(_cAlsSA1)->(A1_COD),(_cAlsSA1)->(A1_LOJA)) //Retorna o codigo da tabela de fretes ativa
		
		//Se nao ha tabela de fretes ativa pro cliente CIF, pergunta se deseja continuar com valor de frete 0
		If Empty(_cCodFre) .AND. _cTpFrete == "C"
			If MsgYesNo("Não foi localizada tabela de fretes ativa e aprovada na filial " + PCB->PCB_EMP + " / " + PCB->PCB_FIL + ", para o cliente " + (_cAlsSA1)->(A1_COD) + "-" + Alltrim((_cAlsSA1)->(A1_NREDUZ)) + ". Deseja continuar com o valor do frete zerado para esse cliente nessa filial?")
				_nValFre := 0
			Else //Aborta o processo
				_lComita := .F.
				RestArea(_aAreaSB1)
				RestArea(_aAreaSA1)
				RestArea(_aAreaAnt)
				Return
			EndIf
		EndIf

		//Grava SZR - Cabecalho da tabela Especifica
		dbSelectArea(_cAlsSZR)
		Reclock((_cAlsSZR),.T.)
		(_cAlsSZR)->(ZR_FILIAL)  := _cFil
		(_cAlsSZR)->(ZR_CODTAB)  := _cCodSZR
		(_cAlsSZR)->(ZR_DESCRI)  := Alltrim(PC9->PC9_DESCRI) + " - " + Alltrim((_cAlsSA1)->(A1_NREDUZ))
		(_cAlsSZR)->(ZR_DATADE)  := PC9->PC9_DATADE
		(_cAlsSZR)->(ZR_HORADE)  := "00:00"
		(_cAlsSZR)->(ZR_DATAATE) := PC9->PC9_DATATE
		(_cAlsSZR)->(ZR_HORAATE) := "23:59"
		(_cAlsSZR)->(ZR_CONDPAG) := _cCondPag //Felipe - 04/11/15 - Chamado 303631 - vem do cadastro auxiliar de cliente
		(_cAlsSZR)->(ZR_PTAX)    := PC9->PC9_PTAX
		(_cAlsSZR)->(ZR_CLIENTE) := (_cAlsSA1)->(A1_COD)
		(_cAlsSZR)->(ZR_LOJACLI) := (_cAlsSA1)->(A1_LOJA)
		(_cAlsSZR)->(ZR_STATUS)  := "B"
		(_cAlsSZR)->(ZR_A_FRETE) := 0 //Felipe - 15/04/15 - Nao atualiza mais o SZR para exportacoes
		(_cAlsSZR)->(ZR_A_TES)   := _cTes1 //Felipe - 04/11/15 - Chamado 303631 - vem do cadastro auxiliar de cliente
		//(_cAlsSZR)->(ZR_A_TES1)  := _cTes2 //Felipe - 04/11/15 - Chamado 303631 - vem do cadastro auxiliar de cliente // Ricardo Lima - 21/03/17
		(_cAlsSZR)->(ZR_A_TES2)  := _cTes3 //Felipe - 04/11/15 - Chamado 303631 - vem do cadastro auxiliar de cliente
		(_cAlsSZR)->(ZR_TESPIA)  := _cTes4 // Ricardo Lima - 17/05/17
		(_cAlsSZR)->(ZR_TABFRET) := _cCodFre
		(_cAlsSZR)->(ZR_PRETAB)  := PC9->PC9_CODTAB
		(_cAlsSZR)->(MsUnlock())
		
		//Grava PBD - Aprovacao
		dbSelectArea(_cAlsPBD)
		Reclock((_cAlsPBD),.T.)
		(_cAlsPBD)->(PBD_FILIAL) := _cFil
		(_cAlsPBD)->(PBD_CODTAB) := _cCodSZR
		(_cAlsPBD)->(PBD_SEQUEN) := "001"
		(_cAlsPBD)->(PBD_DESCRI) := Alltrim(PC9->PC9_DESCRI) + " - " + Alltrim((_cAlsSA1)->(A1_NREDUZ))
		(_cAlsPBD)->(PBD_DATADE) := PC9->PC9_DATADE
		(_cAlsPBD)->(PBD_DATAAT) := PC9->PC9_DATATE
		(_cAlsPBD)->(PBD_DATA)   := DDATABASE
		(_cAlsPBD)->(PBD_PTAX)   := PC9->PC9_PTAX
		(_cAlsPBD)->(PBD_CLIENT) := (_cAlsSA1)->(A1_COD)
		(_cAlsPBD)->(PBD_LOJACL) := (_cAlsSA1)->(A1_LOJA)
		(_cAlsPBD)->(PBD_PRETAB) := PC9->PC9_CODTAB
		(_cAlsPBD)->(PBD_TPACAO) := iif(INCLUI,"I","A")  // Ricardo Lima - 16/12/16
		(_cAlsPBD)->(PBD_USERAL) := ALLTRIM(SubStr(CUSERNAME,1,15))  // Ricardo Lima - 16/12/16
		(_cAlsPBD)->(MsUnlock())

		//Grava DA0 - Cabecalho da tabela padrao
		dbSelectArea(_cAlsDA0)
		Reclock((_cAlsDA0),.T.)
		(_cAlsDA0)->(DA0_FILIAL) := _cFil
		(_cAlsDA0)->(DA0_CODTAB) := _cCodSZR
		(_cAlsDA0)->(DA0_DESCRI) := Alltrim(PC9->PC9_DESCRI) + " - " + Alltrim((_cAlsSA1)->(A1_NREDUZ))
		(_cAlsDA0)->(DA0_DATDE)  := PC9->PC9_DATADE
		(_cAlsDA0)->(DA0_HORADE) := "00:00"
		(_cAlsDA0)->(DA0_DATATE) := PC9->PC9_DATATE
		(_cAlsDA0)->(DA0_HORATE) := "23:59"
		(_cAlsDA0)->(DA0_CONDPG) := _cCondPag //Felipe - 04/11/15 - Chamado 303631 - vem do cadastro auxiliar de cliente
		(_cAlsDA0)->(DA0_ATIVO)  := "1"
		(_cAlsDA0)->(DA0_TPHORA) := "1"
		(_cAlsDA0)->(DA0_A_PTX)  := PC9->PC9_PTAX
		(_cAlsDA0)->(MsUnlock())

		//Percorre o array de grupos
		For _nY:=1 To Len(_aGrpProds)
			
			//Se ha produtos no grupo no SA7 para o cliente
			If _aGrpProds[_nY,3]

				//Posiciona SBM
				dbSelectArea(_cAlsSBM)
				dbSetOrder(1)
				dbSeek( _cFil + _aGrpProds[_nY,1] )
				
				//Valida modalidade do frete no SBM
				If Empty((_cAlsSBM)->(BM_A_MODAL))
					_lComita := .F.
					MsgInfo( "Modalidade de frete não informado no cadastro do grupo " + _aGrpProds[_nY,1] + " da filial " + PCB->PCB_EMP + "/" + PCB->PCB_FIL + " .Procssamento interrompido!!!" , "Abortado" )
					Return
				EndIf

				//Valida qtde da carga no SBM
				If ((_cAlsSBM)->(BM_A_QTCAR)) = 0
					_lComita := .F.
					MsgInfo( "Quantidade da carga não informado no cadastro do grupo " + _aGrpProds[_nY,1] + " da filial " + PCB->PCB_EMP + "/" + PCB->PCB_FIL + " .Procssamento interrompido!!!" , "Abortado" )
					Return
				EndIf
	
				//Preco do produto informado na pre tabela
				_nValPrd := _aGrpProds[_nY,2]
		
				//Busca o valor do frete na tabela de fretes conforme o grupo do produto
				If !_lExport .AND. !Empty(_cCodFre)
					_nValFre := U_FAT96VLR(2,_cCodFre,PC9->PC9_CODTAB,_cEmpr,_cFil,_aGrpProds[_nY,1],_aClientes[_nI,1],_aClientes[_nI,2],"",_cCodSZR,_cAlsSBM,_cAlsPBS,_cAlsSB1,_cAlsSA1,_cTes1,_cTes2,_cTes3)
				EndIf
	
				//Grava PBS - Grupos da tabela de preco especifica
				dbSelectArea(_cAlsPBS)
				Reclock((_cAlsPBS),.T.)
				(_cAlsPBS)->(PBS_FILIAL) := _cFil
				(_cAlsPBS)->(PBS_A_CODT) := _cCodSZR
				(_cAlsPBS)->(PBS_A_CODG) := _aGrpProds[_nY,1]
				(_cAlsPBS)->(PBS_A_DESG) := Alltrim((_cAlsSBM)->(BM_DESC))
				(_cAlsPBS)->(PBS_A_TIPG) := (_cAlsSBM)->(BM_TIPGRU)
				(_cAlsPBS)->(PBS_A_TPFR) := _cTpFrete 
				(_cAlsPBS)->(PBS_A_VLFR) := _nValFre //Felipe - 15/04/15 - Atualiza o frete para exportacoes na PBS mas nao soma no total
				(_cAlsPBS)->(PBS_A_VLPR) := _nValPrd
				(_cAlsPBS)->(PBS_A_PVUS) := Iif(_lExport,0,_nValFre) + _nValPrd //Se eh exportacao nao soma o frete no valor
				(_cAlsPBS)->(MsUnlock())			
		    
			EndIf
			
		Next _nY

		//Percorre o array de produtos
		For _nJ:=1 To Len(_aProdutos)
		
			//Se o produto esta no SA7 para o cliente
			If _aProdutos[_nJ,7]

			 //Posiciona SB1
			 dbSelectArea(_cAlsSB1)
			 dbSetOrder(1)
			 dbSeek( _cFil + _aProdutos[_nJ,1] )
			 // Ricardo Lima - 17/05/17	
			 if B1_MSBLQL <> '1'
				
				//Calcula o preco
				_nPrcVen := Iif( _lExport, PC9->PC9_PTAX * _aProdutos[_nJ,3] , U_FAT96VLR(3,_cCodFre,PC9->PC9_CODTAB,_cEmpr,_cFil,_aProdutos[_nJ,4],_aClientes[_nI,1],_aClientes[_nI,2],_aProdutos[_nJ,1],_cCodSZR,_cAlsSBM,_cAlsPBS,_cAlsSB1,_cAlsSA1,_cTes1,_cTes2,_cTes3) )				
				
				//Controle de numeracao do itens
				_nItemTab := _nItemTab + 1
				_cItemTab := StrZero(_nItemTab,Len((_cAlsSZS)->(ZS_ITEM)))
				
				//Grava SZS = Itens da tabela de preco especifica
				dbSelectArea(_cAlsSZS)
				Reclock((_cAlsSZS),.T.)
				(_cAlsSZS)->(ZS_FILIAL)  := _cFil
				(_cAlsSZS)->(ZS_CODTAB)  := _cCodSZR
				(_cAlsSZS)->(ZS_ITEM)    := _cItemTab
				(_cAlsSZS)->(ZS_CODPRO)  := _aProdutos[_nJ,1]
				(_cAlsSZS)->(ZS_DESCRI)  := Alltrim(_aProdutos[_nJ,2])
				(_cAlsSZS)->(ZS_PRCVEN)  := _nPrcVen
				(_cAlsSZS)->(ZS_A_PEDCL) := _aProdutos[_nJ,5]
				(_cAlsSZS)->(ZS_A_ITPCL) := _aProdutos[_nJ,6]				
				(_cAlsSZS)->(MsUnlock())
				
				//Grava DA1 = Itens da tabela de preco padrao
				dbSelectArea(_cAlsDA1)
				Reclock((_cAlsDA1),.T.)
				(_cAlsDA1)->(DA1_FILIAL) := _cFil
				(_cAlsDA1)->(DA1_ITEM)   := _cItemTab
				(_cAlsDA1)->(DA1_CODTAB) := _cCodSZR
				(_cAlsDA1)->(DA1_CODPRO) := _aProdutos[_nJ,1]
				(_cAlsDA1)->(DA1_PRCVEN) := _nPrcVen
				(_cAlsDA1)->(DA1_ATIVO)  := "1"
				(_cAlsDA1)->(DA1_TPOPER) := "4"
				(_cAlsDA1)->(DA1_QTDLOT) := 999999.99
				(_cAlsDA1)->(DA1_MOEDA)  := 1				
				(_cAlsDA1)->(MsUnlock())	
			 endif		
			
			EndIf            

		Next _nJ
	
	EndIf    

Next _nI

//Restaura areas
RestArea(_aAreaSBM)
RestArea(_aAreaSB1)
RestArea(_aAreaSA1)
RestArea(_aAreaAnt)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT95VAL ³ Autor ³ Felipe Geraldo        ³ Data ³ 10/06/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida os registros no cadastro Cliente X Produto			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT95VAL(_cEmpr,_cFil,_cCli,_cLojaCli,_cAlsSA7)

//Variaveis locais
Local _lRet     := .F.
Local _nPosGrp  := 0
Local _aAreaAnt := GetArea()
Local _aAreaSA7 := (_cAlsSA7)->(GetArea())

//Percorre o array de grupo de produtos para zerar os flags do cliente anterior
For _nA:=1 To Len(_aGrpProds)
	_aGrpProds[_nA,3] := .F.
Next _nA

//Percorre o array de produtos
For _nZ:=1 To Len(_aProdutos)

	_aProdutos[_nZ,7] := .F. //Zera o flag no produto do cliente anterior
	
	//Valida se o produto esta no SA7 para o cliente
	dbSelectArea(_cAlsSA7)
	dbSetOrder(1)
	If dbSeek( _cFil + _cCli + _cLojaCli + _aProdutos[_nZ,1] ) .AND. (_cAlsSA7)->(A7_MSBLQL) <> "1" //Felipe - 18/09/15 - 329899 - Valida se o cadastro cliente x produto nao esta bloqueado
		_lRet := .T.
		_aProdutos[_nZ,5] :=  Alltrim((_cAlsSA7)->(A7_A_PEDCL)) //Nro do Pedido do Cliente
		_aProdutos[_nZ,6] :=  Alltrim((_cAlsSA7)->(A7_A_ITPCL)) //Nro do item do Pedido do Cliente
		_aProdutos[_nZ,7] := .T. //Flega que o produto vai entrar na tabela
		_nPosGrp := aScan(_aGrpProds, {|x| x[1] == _aProdutos[_nZ,4] }) //Busca o grupo
		_aGrpProds[_nPosGrp,3] := .T. //Flega que o grupo vai entrar na tabela
	EndIf

Next _nZ

//Restura areas
RestArea(_aAreaSA7)
RestArea(_aAreaAnt)

Return _lRet

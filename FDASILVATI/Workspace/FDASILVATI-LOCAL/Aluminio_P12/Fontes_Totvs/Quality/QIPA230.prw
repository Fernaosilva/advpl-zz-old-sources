#INCLUDE "QIPA230.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIPA230   ºAutor  ³Cleber Souza        º Data ³  02/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de Administracao do Cadastro OP x Lote              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIPA230                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local   aRotAdic := {}
Private aRotina  := {}

Aadd(aRotina,{OemToAnsi(STR0002)   , "AxPesqui",   0, 1,,.F.})  //"Pesquisar"
Aadd(aRotina,{OemToAnsi(STR0003)   , "QP230Atu",   0, 2})  //"Visualizar"
Aadd(aRotina,{OemToAnsi(STR0004 )  , "QP230Atu",   0, 3})  //"Incluir"
Aadd(aRotina,{OemToAnsi(STR0005)   , "QP230Atu",   0, 4})  //"Alterar"
Aadd(aRotina,{OemToAnsi(STR0006)   , "QP230Atu",   0, 5})  //"Excluir"
Aadd(aRotina,{OemToAnsi(STR0007)   , "QP215LegOp", 0, 6,,.F.})  //"Legenda"

If ExistBlock("QIP230ENT")
	aRotAdic := ExecBlock("QIP230ENT", .F., .F.)
	If ValType(aRotAdic) == "A" .And. Len(aRotAdic)==1
		AEval(aRotAdic,{|x| AAdd(aRotina,x)})
	EndIF
EndIF

Return aRotina

Function QIPA230()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSitEnt   := {}
               
Aadd(aSitEnt,{"QP215LdoPe()","BR_CINZA"})    //OP sem medicoes cadastradas 
Aadd(aSitEnt,{"QP215EntSM()","BR_AZUL"})    //Laudo Pedente
Aadd(aSitEnt,{"QP215LdoAp()","BR_VERDE"})    //Laudo Aprovado 
Aadd(aSitEnt,{"QP215LdoRe()","BR_VERMELHO"}) //Laudo Reprovado	
Aadd(aSitEnt,{"QP215LdoUr()","BR_AMARELO"})  //Liberacao Urgente
Aadd(aSitEnt,{"QP215LdoCo()","BR_LARANJA"})  //Laudo Condicional
Aadd(aSitEnt,{"QP215LdoSM()","BR_AZUL_OCEAN"})     //Laudo sem Movimentacao de Estoque

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := OemtoAnsi(STR0001) //"Relacionamento OP x Lote"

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
Private aRotina := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza consulta SXB do campo QP_OP. (SC2Q)                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ChkCons()
AjustaSX3()
AjustaSX7()                      
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse(06,1,22,75,"QPK",,"QPK_SITOP",,,,aSitEnt)

dbSelectArea('QPK') 
dbClearFilter()

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QP230Atu  ºAutor  ³Cleber Souza        º Data ³  02/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de Administracao do Cadastro OP x Lote              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIPA230                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QP230Atu(cAlias,nReg,nOpc)

Local oGet 
Local oDlg
Local aCpoInc    := {{},{}}
Local nOpcA      := 0
Local bOk        := {||nOpcA := 1,QP230TOKRel(),IIF(lTudoOk,oDlg:End(),.f.)}
Local bCancel    := {||nOpcA := 0,oDlg:End()}
Local nY         := 0   
Local cChaveQPK  := ""   
Local oSize  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Indica onde sera realizada a Inspecao do Material, quando houver   ³
//³ integracao entre o QIP e PCP,sendo as seguintes opcoes:			   ³
//³ 1 - Ordens de Producoes											   ³
//³ 2 - Apontamento das Producoes									   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cInspecao := GetMV("MV_QINSPEC",.T.,"1") 

Local aQHelpPor := {{"O parametro MV_QINSPEC esta com o cont","eudo igual a '2'."},; 
					 {"As movimentacoes devem ser efetuadas ","pelas rotinas - Producao PCP Mod 1 - ou"," - Producao PCP Mod 2 -.              "}} 
Local aQHelpEng := {{"O parametro MV_QINSPEC esta com o cont","eudo igual a '2'."},; 
					 {"As movimentacoes devem ser efetuadas ","pelas rotinas - Producao PCP Mod 1 - ou"," - Producao PCP Mod 2 -.              "}} 
Local aQHelpSpa := {{"O parametro MV_QINSPEC esta com o cont","eudo igual a '2'."},; 
					 {"As movimentacoes devem ser efetuadas ","pelas rotinas - Producao PCP Mod 1 - ou"," - Producao PCP Mod 2 -.              "}} 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajuste o help do "QA_NCURSO"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutHelp("PQA_QINSPEC",aQHelpPor[1],aQHelpEng,aQHelpSpa,.T.) //Problema
PutHelp("SQA_QINSPEC",aQHelpPor[2],aQHelpEng,aQHelpSpa,.T.) //Solucao

Private lTudoOk  := .t. 
Private nOpcx    := nOpc 
Private aAltera  := {"QPK_TAMLOT"}


If cInspecao == "2" .And. (nOpc == 3 .or. nOpc == 4 .or. nOpc == 5)
	Help (" ",1,"QA_QINSPEC" )
	Return .T.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica na exclusao, se existem medicoes cadastradas, para  ³
//³ OPs sem Laudos Informados.			    					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 5 .or. nOpc == 4
	If !(QPA230VerMed(QPK->QPK_OP,QPK->QPK_LOTE,QPK->QPK_NUMSER))
		Return(NIL)  
	EndIf       
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o vetor com os campos a serem utilizados na Enchoice OPE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(1))
SX3->(MsSeek("QPK"))
While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "QPK") 
	If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL)
		Aadd(aCpoInc[1],SX3->X3_CAMPO)
		Aadd(aCpoInc[2],SX3->X3_CONTEXT)
	EndIf
	SX3->(dbSkip())
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula dimensões                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSize := FwDefSize():New( .F. )

oSize:AddObject( "BAIXO",  100, 100, .T., .T., .T. ) // Totalmente dimensionavel

oSize:lProp := .T. // Proporcional             
oSize:aMargins := { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3 

oSize:Process() // Dispara os calculos  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Dialog                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFINE MSDIALOG oDlg TITLE cCadastro ;  //"Relacionamento OP x Lote"
						FROM oSize:aWindSize[1],oSize:aWindSize[2] TO oSize:aWindSize[3],oSize:aWindSize[4] OF oMainWnd PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os vetores das Enchoices de Laudos da Operacao		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
RegToMemory("QPK")
If nOpc==3
	//Limpa Variaveis
	For nY:=1 to Len(aCpoInc[1]) 
		If aCpoInc[2][nY]#"V" 
			&("M->"+Alltrim(aCpoInc[1][nY])) := CriaVar(Alltrim(aCpoInc[1][nY]))
		EndIF          
	Next nY

Else 
	//Carrega conteudo tabela QPK
	For nY:=1 to Len(aCpoInc[1]) 
		If aCpoInc[2][nY]#"V" 
			&("M->"+Alltrim(aCpoInc[1][nY])) := &("QPK->"+Alltrim(aCpoInc[1][nY]))
		EndIF          
	Next nY
    M->QPK_DESCPO := Posicione("SB1",1,xFilial("SB1")+M->QPK_PRODUT,"B1_DESC")
	If nOpc==4 
    	AADD(aAltera,"QPK_LOTE")
    	AADD(aAltera,"QPK_NUMSER")
    	AADD(aAltera,"QPK_CLIENT")
    	AADD(aAltera,"QPK_LOJA") 
    	
   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica os campos de usuario 	         					³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SX3->(dbSetOrder(1))
		SX3->(MsSeek("QPK"))
		While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "QPK") 
			If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL) .And. SX3->X3_PROPRI == "U"
				dbSelectArea("SG2")
				RecLock("SG2",.F.)
			   	AADD(aAltera,Alltrim(SX3->X3_CAMPO)) 
				MsUnlock()
			EndIf
			SX3->(dbSkip())
		EndDo
    	
	EndIf
EndIf                                                  

cChaveQPK := M->QPK_OP+M->QPK_LOTE+M->QPK_NUMSER

If nOpc==4 
	oGet:=MsMGet():New("QPK",nReg,nOPC,,,,,oSize:aPosObj[1],aAltera,3,,,,oDlg,,.T.,,,,,,,.T.)
Else
	oGet:=MsMGet():New("QPK",nReg,nOPC,,,,,oSize:aPosObj[1],aCpoInc[1],3,,,,oDlg,,.T.,,,,,,,.T.)
EndIF

oGet:oBox:Align := CONTROL_ALIGN_ALLCLIENT

If (nOpc <> 2)             
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOk,bCancel,,) CENTERED;
		VALID Qp230VldQtd()
Else
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOk,bCancel,,) CENTERED
EndIf	  

If (nOpc==3 .or. nOpc==4) .And. nOpcA==1
	dbSelectArea("QPK")
	dbSetOrder(1)
	If !dbSeek(xFilial("QPK")+cChaveQPK)
		RecLock("QPK",.t.) 
		QPK->QPK_FILIAL := xFilial("QPK")
	Else 
		RecLock("QPK",.F.) 
	EndIF
	For nY:=1 to Len(aCpoInc[1]) 
		If aCpoInc[2][nY]#"V" 
			&("QPK->"+Alltrim(aCpoInc[1][nY])) := &("M->"+Alltrim(aCpoInc[1][nY]))
		EndIF          
	Next nY
	MsUnlock()

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de Entrada criado para Chamada do relatorio OP X Lote  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("Q230RELO")               
		ExecBlock("Q230RELO",.F., .F., {nOpc,aCpoInc})
	EndIf

ElseIf nOpc==5 .and. nOpcA==1

	dbSelectArea("QPK")
	RecLock("QPK",.F.)
	dbDelete()
	MsUnlock()
    
EndIf      

//Limpa Variaveis
For nY:=1 to Len(aCpoInc[1]) 
	If aCpoInc[2][nY]#"V" 
		&("M->"+Alltrim(aCpoInc[1][nY])) :=  CriaVar(Alltrim(aCpoInc[1][nY]))
	EndIF          
Next nY

Return .t.   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QP230ValRelºAutor  ³Cleber Souza       º Data ³  01/28/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao do tamanho do Lote e Numero de Serie digitdos na º±±
±±º          ³ rotina de inclusao do Relacionamento Lote x OP             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIPA230                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QP230ValRel()

Local lRet       := .t.
Local cVar       := Alltrim(ReadVar())
Local nSomLot    := 0   
Local nRecQPK    := 0


If cVar == "M->QPK_TAMLOT"

	If Empty(M->QPK_OP) 
		MsgAlert(STR0009) //"Favor informaro numero da OP antes do tamanho do Lote"
		lRet := .f.
	EndIF                       
	
	If M->QPK_TAMLOT <= 0
		lRet := .F.
	EndIf	
	
	If lRet 
		//Posiciona na tabela SC2
		dbSelectArea("SC2")                
		dbSetOrder(1)   
		dbSeek(xFilial("SC2")+M->QPK_OP)
		                                           
		nRecQPK := QPK->(Recno())
		
		///Soma todas as qtds dos lotes para essa OP.
		dbSelectArea("QPK")
		dbSetOrder(1)
		If dbSeek(xFilial("QPK")+M->QPK_OP)
			While QPK->(!EOF()) .and. QPK->QPK_OP == M->QPK_OP
				nSomLot += QPK->QPK_TAMLOT
				dbSkip()
			EndDo
		EndIF

		QPK->(dbGoTo(nRecQPK))
		     
		//Na Alteracao subtrai a quantidade que esta sendo alterada
		If nOpcX == 4
			nSomLot -= QPK->QPK_TAMLOT
		EndIF
		
   		If nSomLot+M->QPK_TAMLOT > SC2->C2_QUANT
			MsgAlert(STR0010 + M->QPK_OP + STR0011) //"A soma de todos os lotes para a OP "###" esta acima da quantidade produzida."
			lRet := .f.
        EndIf
        
    EndIF

	If lRet
		//Verifica se possui numero de serie
		If !Empty(M->QPK_NUMSER) .and. M->QPK_TAMLOT > 1
			MsgAlert(STR0012) //"Nao eh permitdo mais de 1 produto por numero de serie."
			lRet := .f.
	    EndIf
    EndIf

ElseIf cVar == "M->QPK_NUMSER"
	
	If !Empty(M->QPK_NUMSER) .and. M->QPK_TAMLOT > 1
		MsgAlert(STR0012) //"Nao eh permitdo mais de 1 produto por numero de serie."
		lRet := .f.
    EndIf

EndIf

Return(lRet)

     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QP230TOKRelºAutor  ³Cleber Souza       º Data ³  01/28/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao do TudoOk da tela de inclusao do QPK.            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIPA230			                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QP230TOKRel()

Local nRecQPK    := QPK->(Recno())
Local nCount     := 0
Local cOP        := QPK->QPK_OP

lTudoOk := .T.
If nOpcx == 3
	//Verifica se esta com lote + numedo de serie duplicado
	dbSelectArea("QPK")
	dbSetOrder(1)
	If dbSeek(xFilial("QPK")+M->QPK_OP+M->QPK_LOTE+M->QPK_NUMSER)
		Help(" ",1,"QPH23001")  //Existem medicoes cadastradas para esse relaciomanto.
		lTudoOk := .f.
	EndIF

	//Verifica se o produto tem especificacao cadastrada
	dbSelectArea("QP6")
	dbSetOrder(1)
	If lTudoOk .And. !dbSeek(xFilial("QP6")+M->QPK_PRODUT)
		If Empty(QP6->QP6_GRUPO) //Especificacao por produto
			MessageDlg(STR0014,,1) //"Nao existe especificacao para o produto em questao. Favor cadastrar a espeficifacao."
			lTudoOk := .f.
		Endif	
	Endif

	If lTudoOk .And. !Empty(M->QPK_CLIENT) .And. !Empty(M->QPK_LOJA)
		dbSelectArea("QQ4")
		dbSetOrder(1)
		If !dbseek(xFilial("QQ4")+M->QPK_PRODUTO+M->QPK_CLIENT+M->QPK_LOJA)
			lTudoOk:=.F.
			MsgAlert(STR0016)
		Endif 
	EndIf

ElseIf nOpcx == 4
	If !Empty(M->QPK_CLIENT) .And. !Empty(M->QPK_LOJA)
		dbSelectArea("QQ4")
		dbSetOrder(1)
		If !dbseek(xFilial("QQ4")+M->QPK_PRODUTO+M->QPK_CLIENT+M->QPK_LOJA)
			lTudoOk:=.F.
			MsgAlert(STR0016)
		Endif 
	EndIf
		
ElseIf nOpcx == 5
	dbSelectArea("QPR")
	dbSetOrder(9)
	If dbSeek(xFilial("QPP")+M->QPK_OP+M->QPK_LOTE+M->QPK_NUMSER)
		Help(" ",1,"QPH23002")  //Existem medicoes cadastradas para esse relaciomanto.
		lTudoOk := .f.
	EndIf
	
	If lTudoOk
		dbSelectArea("QPK")
		dbSetOrder(1)
		dbGoTop()
		If dbSeek(xFilial("QPK")+cOP)
			While QPK->(!EOF()) .and. cOP==QPK->QPK_OP
				nCount ++
				QPK->(dbSkip())
			EndDo
			If nCount == 1
				Help(" ",1,"QPH23004")  //Não é permitida a exclusão desse relacionamento pois é o único existente para essa Ordem de Produção.
				lTudoOk := .f.
			EndIF
		EndIf
		QPK->(dbGoTo(nRecQPK))
	EndIF
	
EndIf

Return(NIL)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QP230CalTlo ºAutor  ³Cleber Souza		 º Data ³  01/28/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Calcula tamamnho do Lote na tela de inclusao do QPK.       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIPA230                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QP230CalTlo()

Local aArea		:= GetArea()
Local nSomLot	:= 0

dbSelectArea("SC2")                
dbSetOrder(1)   
dbSeek(xFilial("SC2")+M->QPK_OP)
		
//Soma todas as qtds dos lotes para essa OP.
dbSelectArea("QPK")
dbSetOrder(1)
If dbSeek(xFilial("QPK")+M->QPK_OP)
	While QPK->(!EOF()) .and. QPK->QPK_OP == M->QPK_OP
		nSomLot += QPK->QPK_TAMLOT		
		dbSkip()
	EndDo
EndIF

RestArea(aArea)
Return(SC2->C2_QUANT-nSomLot)     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QP230VALOP ºAutor  ³Cleber Souza		 º Data ³  05/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida OP digitado no relacionamento com Lote do Estoque.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIPA230                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QP230VALOP()  

Local  lRet  := .T.
Local  aArea := GetArea()
               
dbSelectArea("SC2")
dbSetOrder(1)                   
dbSeek(xFilial("SC2")+M->QPK_OP) 
If !GetMV("MV_QPOPINT",.F.,.T.) //Parametro identifica se o usuário deseja inspecionar OPs intermediárias.
	If !Empty(SC2->C2_SEQPAI)
		Help(" ",1,"QPH23003")  //"Nao é permitido relacinar essa OP a qualquer numero de Lote pois a mesma foi gerada a partir de uma OP pai."
		lRet := .F.
	EndIF
EndIF

RestArea(aArea)

Return(lRet) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Qp230VldQtd º Autor ³Paulo Emidio      º Data ³  16/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida a Quantidade informada para a Inspecao			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIPA230                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Qp230VldQtd()
Local lRetorno  

If M->QPK_TAMLOT <=0
	MsgAlert(STR0013) //"A quantidade informada nao podera ser menor ou igual a Zero"
	lRetorno := .F.
EndIf

Return(lRetorno)    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³QPA230VerMed³ Autor ³Cleber Souza          ³Data ³19/08/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica a existencia de medicoes cadastradas com a OP     ³±±
±±³			 ³ x Lote x Num.Serie a ser manipulada.	    				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ QPA230VerMed(cOP,cLote,cNumSer)  						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 = Numero da Ordem de Produção						  ³±±
±±³			 ³ EXPC2 = Numero do Lote									  ³±±
±±³			 ³ EXPC3 = Numero de Serie									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPL1 = .T. possui medicoes								  ³±±
±±³			 ³ 		 = .F. nao possui medicoes							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ QIPA010													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QPA230VerMed(cOP,cLote,cNumSer)
Local lRetorno := .T.
Local aAreaAnt := GetArea()

//Inserir o tratamento para verificar as Ordens de Producoes
dbSelectArea("QPR")
dbSetOrder(9)
If dbSeek(xFilial("QPR")+cOP+cLote+cNumSer)
	//*verificar se existe a Ordem de Producao*
	Help(" ",1,"QPH23002")  //Existem medicoes cadastradas para esse relaciomanto.
	lRetorno := .F.
EndIf 
If lRetorno
	dbSelectArea("QPL")
	dbSetOrder(2)
	If dbSeek(xFilial("QPL")+cOP+cLote)
		Help(" ",1,"QPH23005")//A ordem de Produção já possui laudo. Não poderá efetuar alteração.
		lRetorno := .F.
	EndIf 
Endif	

RestArea(aAreaAnt)
Return(lRetorno)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ChkCons   ³ Autor ³ Cleber L. Souza      ³ Data ³ 12/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Corrige consulta parametro MV_QPOPINT					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAQIP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ChkCons()

SXB->(dbSetOrder(1))
If SXB->(dbSeek("SC2Q  601  "))
	RecLock("SXB",.F.)
	SXB->XB_CONTEM := 'IIF(GetMV("MV_QPOPINT",.F.,.T.),.T.,Empty(C2_SEQPAI))'
	MsUnlock()
EndIf
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIPA230   ºAutor  ³Renata Cavalcante   º Data ³  11/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta o SX3                                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Ajusta SX3                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function AjustaSX3  

Local aArea  := GetArea()
Local nIndex := SX3->(IndexOrd())

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("QPK_CLIENT")
	If SX3->X3_F3 <> "SA1" .or. SX3->X3_VALID <> "Existcpo('SA1',M->QPK_CLIENT,,,,.F.)" .or. SX3->X3_TRIGGER <> "S"    
		RecLock("SX3",.F.)
   		SX3->X3_F3 := "SA1"
   	  	SX3->X3_VALID:="Existcpo('SA1',M->QPK_CLIENT,,,,.F.)" 
   		SX3->X3_TRIGGER:="S"                         
		MsUnlock() 
	Endif
EndIf                                                      
If dbSeek("QPK_LOJA")
	If SX3->X3_VALID <> "Existcpo('SA1',M->QPK_CLIENT+ M->QPK_LOJA,,,,.F.)"
		RecLock("SX3",.F.)
   		SX3->X3_VALID:="Existcpo('SA1',M->QPK_CLIENT+ M->QPK_LOJA,,,,.F.)"
		MsUnlock() 
	Endif
EndIf                                                      
SX3->(Dbgotop()) 

If dbSeek("QPK_DESCPO")
	If SX3->X3_RELACAO <> 'IF(!INCLUI,Posicione("SB1",1,xFilial("SB1")+QPK->QPK_PRODUT,"B1_DESC"),"")'
		RecLock("SX3",.F.)
   		SX3->X3_RELACAO:='IF(!INCLUI,Posicione("SB1",1,xFilial("SB1")+QPK->QPK_PRODUT,"B1_DESC"),"")'
		MsUnlock() 
	Endif
EndIf  
                                                          
If dbSeek("QPK_DESCRI")
	If SX3->X3_RELACAO <> 'IF(!INCLUI,Posicione("SA1",1,xFilial("SA1")+QPK->QPK_CLIENT+QPK->QPK_LOJA,"A1_NOME"),"")'
		RecLock("SX3",.F.)
   		SX3->X3_RELACAO:='IF(!INCLUI,Posicione("SA1",1,xFilial("SA1")+QPK->QPK_CLIENT+QPK->QPK_LOJA,"A1_NOME"),"")'
		MsUnlock() 
	Endif
EndIf  

SX3->(dbSetOrder(nIndex))

RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIPA230   ºAutor  ³Microsiga           º Data ³  11/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria gatilho para o campo QPK_Client                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Cria gatilho para o campo QPK_Client                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function AjustaSX7
Local cSeq	 :="0"        
Local lAchou :=.F.
Local aArea  :=GetArea()

dbSelectArea("SX7")
dbSetOrder(1)
If dbSeek("QPK_CLIENT")
    While SX7->(!Eof()) .AND. X7_CAMPO == "QPK_CLIENT"
    	If (Alltrim(SX7->X7_CDOMIN) == "QPK_LOJA" .AND. Alltrim(SX7->X7_REGRA) == "SA1->A1_LOJA") .OR. (Alltrim(SX7->X7_CDOMIN) == "QPK_DESCRI" .AND. Alltrim(SX7->X7_REGRA) == "SA1->A1_NOME")
    		lAchou:=.T.
    	Endif
        cSeq:= SX7->X7_SEQUENC
        SX7->(DbSkip())
    Enddo              	    
Endif

If !lAchou
	Reclock("SX7",.T.)  
	SX7->X7_CAMPO  := "QPK_CLIENT"  
	SX7->X7_SEQUENC:= STRZERO(val(cSeq)+1,3)
	SX7->X7_REGRA  := "SA1->A1_LOJA"
	SX7->X7_CDOMIN := "QPK_LOJA" 
	SX7->X7_TIPO   := "P"
	SX7->X7_SEEK   := "N"
	SX7->X7_PROPRI := "S"			
	MsUnLock()
		
	Reclock("SX7",.T.)  
	SX7->X7_CAMPO  := "QPK_CLIENT"  
	SX7->X7_SEQUENC:= STRZERO(val(cSeq)+2,3)
	SX7->X7_REGRA  := "SA1->A1_NOME"
	SX7->X7_CDOMIN := "QPK_DESCRI" 
	SX7->X7_TIPO   := "P"
	SX7->X7_SEEK   := "N"
	SX7->X7_PROPRI := "S"			
	MsUnLock()	
Endif			
RestArea(aArea)	
Return  




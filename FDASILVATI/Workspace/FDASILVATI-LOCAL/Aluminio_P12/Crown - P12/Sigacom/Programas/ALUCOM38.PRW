#include "Protheus.ch"                               

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUCOM38 ³ Autor ³ Felipe Geraldo        ³ Data ³ 29/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Aprovacao Tabela de Preco                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A033/10 - TABELA DE PRECOS - Chamado 268694			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM38()

//Variaveis Locais
Local _cFiltraPC6 := ""
Local _aCores     := {}

//Variaveis Privadas
Private _aIndexPC6	:= {}
Private _bFilPC6Brw := {|| Nil}
Private _cUserTPr   := Alltrim(RetCodUsr())
Private	_cNomeApr   := Alltrim(UsrRetName(_cUserTPr))
Private cCadastro   := OemToAnsi("Aprovação da Tabela de Preços - Suprimentos")
Private aRotina     := {{OemToAnsi("Pesquisar")       , "AxPesqui"   , 0 , 1},;     //"Pesquisar"
	                    {OemToAnsi("Consulta Tabela") , "U_COM38CON" , 0 , 2},;     //"Consultar tabela"
	                    {OemToAnsi("Aprovar")         , "U_COM38APR" , 0 , 4},;     //"Aprovar tabela"
			   		    {OemToAnsi("Legenda") 		  , "U_COM38LEG"  , 0 ,2,,.T.}} //"Legenda"	                  

//Perguntas
COM38PER()

//Se confirmou as perguntas
If Pergunte("Z_ALUCOM38",.T.)

	//Abre a tabela PC6
	dbSelectArea("PC6")
	dbSetOrder(1)

	//Filtra conforme informado pelo usuario
	If MV_PAR01 == 1
		_cFiltraPC6 := "PC6_FILIAL=='" + xFilial("PC6") + "' .And. PC6_APROVA<>'S' "
	Else
		_cFiltraPC6 := "PC6_FILIAL=='" + xFilial("PC6") + "'"
	EndIf

	//Cores da Legenda
	Aadd(_aCores, { "PC6_APROVA <> 'S' " , "BR_VERMELHO"}) //Tabela Pendente de Aprovacao
	Aadd(_aCores, { "PC6_APROVA == 'S' " , "BR_VERDE"})    //Tabela Aprovada
	
	//Cria o filtro na mBrowse utilizando a função FilBrowse
	_bFilPC6Brw := {|| FilBrowse("PC6",@_aIndexPC6,@_cFiltraPC6) }
 	Eval(_bFilPC6Brw)
	
	//Abre o posiciona no topo da PC6
	dbSelectArea("PC6")
	PC6->(dbGoTop())
	
	//Endereca a mBrowse
	mBrowse( 6, 1,22,75,"PC6",,,,,,_aCores)
	
	//Deleta o filtro utilizado na função FilBrowse
	EndFilBrw("PC6",_aIndexPC6)
	
	//Verifica se o alias esta em uso
	If Select("PC7TMP") > 0
		PC7TMP->(dbCloseArea())
	EndIf

EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM38CON ³ Autor ³ Felipe Geraldo        ³ Data ³ 29/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta/Visualiza de Tabela de Preco                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM38CON(cAlias,nReg,nOpcx)

//Variaveis Locais
Local _aAreaAtu := GetArea()

//Chamada da rotina p/ visualizacao da tabela
U_COM36TAB()

//Restaura Area
RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM38APR ³ Autor ³ Felipe Geraldo        ³ Data ³ 29/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Abre a janela para Aprovacao da Tabela de Preco              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM38APR(cAlias,nReg,nOpcx)

//Variaveis Locais
Local _aAreaAtu  := GetArea()
Local _aDadosPC7 := {}
Local _aPosObj   := {}
Local _aObjects  := {}
Local _aSize     := {}
Local _aInfo     := {}
Local _nStyle    := 0
Local _nOpcA     := 0
Local _lContinua := .T.
Local _cQuery    := ""
Local _cAprovad  := Alltrim(GetNewPar("CE_USERTPS",""))
Local _oDlg
Local _oGetD

//Variaveis Privadas
Private nOpc    := 2
Private aHeader := {}
Private aCols   := {}
Private aTELA[0][0]
Private aGETS[0]
Private oGetDad

//Valida se o usuario eh aprovador
If _lContinua .And. !_cUserTPr $ _cAprovad
	MsgInfo( "Usuário sem permissão para aprovar tabela de preço de suprimentos!!!" , "Não Autorizado" )
	_lContinua := .F.
Endif   

//Valida se a tabela ja esta aprovada
If _lContinua .And. PC6->PC6_APROVA == "S"
	MsgInfo( "Esta tabela já foi aprovada anteriormente. Somente as tabelas bloqueadas (legenda em vermelho) podem ser aprovadas." , "Não Permitido" )
	_lContinua := .F.
EndIf

//Se tudo OK
If _lContinua

    //Inicializa as variaveis de memoria
	RegToMemory( "PC6" , .F., .F. )

	//Abre a tabela PC7
	dbSelectArea("PC7")
	dbSetOrder(1)			

	//Verifica se o alias esta em uso
	If Select("PC7TMP") > 0
		PC7TMP->(dbCloseArea())
	EndIf

	//Query para buscar os itens da tabela
	_cQuery := " SELECT * "
	_cQuery += " FROM " + RetSqlName("PC7") + " PC7 "
	_cQuery += " WHERE PC7_FILIAL = '" + xFilial("PC7") + "' "
	_cQuery += " AND PC7_CODTAB  = '" + PC6->PC6_CODTAB + "' "
	_cQuery += " AND D_E_L_E_T_ = ' ' "
	_cQuery += " ORDER BY PC7_FILIAL , PC7_ITEM "
	MemoWrite("\SYSTEM\QUERY\ALUCOM38.SQL",_cQuery)
	_cQuery := ChangeQuery(_cQuery)
	PC7->(dbCloseArea())
	
	//Monta aHeader e aCols utilizando a funcao FillGetDados
	FillGetDados(nOpc,"PC7",1,,,,,,,_cQuery,,,aHeader,aCols, ,,, "PC7")

	//Faz o calculo automatico de dimensoes de objetos
	_aSize := MsAdvSize()
	AAdd( _aObjects, { 100, 100, .T., .T. } )
	AAdd( _aObjects, { 200, 200, .T., .T. } )
	_aInfo := { _aSize[ 1 ], _aSize[ 2 ], _aSize[ 3 ], _aSize[ 4 ], 5, 5 }
	_aPosObj := MsObjSize( _aInfo, _aObjects,.T.)
    
	//Monta a tela
	DEFINE MSDIALOG _oDlg TITLE cCadastro From _aSize[7],0 To _aSize[6],_aSize[5] of oMainWnd PIXEL
	EnChoice( "PC6", nReg, nOpc,,,,,_aPosObj[1], , 3, , , , , ,.F. )	
	_oGetD := MsNewGetDados():New(_aPosObj[2,1],_aPosObj[2,2],_aPosObj[2,3],_aPosObj[2,4],_nStyle,,,,,,,,,,_oDlg,@aHeader,@aCols)
	oGetDad := _oGetD
	ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar(_oDlg,{||aCols:=_oGetD:aCols,_nOpcA := 1,If(_oGetd:TudoOk(),If(!Obrigatorio(aGets,aTela),_nOpcA := 0,_oDlg:End()),_nOpcA := 0)},{||_oDlg:End()} )

	//Se confirmou a aprovacao
	If _nOpcA = 1
		If COM38GRV() //Chama funcao que grava a aprovacao
			Processa({||COM38SIN()}, "Aguarde, Sincronizando Tabela de Preços..." ) //Funcao que cria os registros no padrao
			MsgInfo( "Tabela de Preços aprovada com sucesso!!!" , "Aprovada" )
		Else
			MsgInfo( "A tabela está em uso por outro usuário e não pode ser aprovada. Tente novamente mais tarde!!!" , "Em uso" )
		EndIf
	EndIf

EndIf

//Restaura Area
RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM38GRV ³ Autor ³ Felipe Geraldo        ³ Data ³ 29/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava a Aprovacao da Tabela de Preco                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet (.T. Se aprovou ou .F. Se nao aprovou)					³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM38GRV()

Local _lRet := .F.

If PC6->(Reclock("PC6",.F.))
	PC6->PC6_APROVA := "S"
	PC6->PC6_USRAPR := Upper(_cNomeApr)
	PC6->PC6_DATAPR := Date()
	PC6->PC6_HORAPR := Time()
	PC6->(MsUnlock())
	_lRet := .T.
EndIf

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM38SIN ³ Autor ³ Felipe Geraldo        ³ Data ³ 30/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Sincronza com a tabela do padrao Protheus	                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet (.T. Se aprovou ou .F. Se nao aprovou)					³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM38SIN()

//Variaveis Locais
Local _aAreaAtu := GetArea()
Local _aCols    := oGetDad:aCols
Local _nQtdReg  := Len(_aCols)
Local _nPosItem := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_ITEM"})
Local _nPosProd := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_CODPRO"})
Local _nPosPrc  := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_PRECO"})
Local _nPosMoe  := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_MOEDA"})
Local _nPosComp := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_TPCOMP"})
Local _nPosTran := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_TPTRAN"})
Local _nPosFret := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_TPFRET"})
Local _nPosCond := aScan(oGetDad:aHeader,{|x| Trim(x[2])=="PC7_CONDPG"})

//Tamanho da regua de processamento
ProcRegua(_nQtdReg)

//Cria registro na AIA
AIA->(Reclock("AIA",.T.))
AIA->AIA_FILIAL := xFilial("AIA")
AIA->AIA_CODFOR := PC6->PC6_CODFOR
AIA->AIA_LOJFOR := PC6->PC6_LOJFOR
AIA->AIA_CODTAB := PC6->PC6_CODTAB
AIA->AIA_DESCRI := PC6->PC6_DESCRI
AIA->AIA_DATDE  := PC6->PC6_DATDE
AIA->AIA_DATATE := PC6->PC6_DATATE
AIA->(MsUnlock())

//Sincroniza todos os itens
For _ni:=1 To _nQtdReg

	//Regua Processamento
	IncProc( "Aguarde, Sincronizando Tabela de Preços: " + PC6->PC6_CODTAB + " Item: " + _aCols[_ni,_nPosItem] )
	
	//Cria registro na AIB
	AIB->(Reclock("AIB",.T.))
	AIB->AIB_FILIAL := xFilial("AIB")
	AIB->AIB_CODFOR := PC6->PC6_CODFOR
	AIB->AIB_LOJFOR := PC6->PC6_LOJFOR
	AIB->AIB_CODTAB := PC6->PC6_CODTAB
	AIB->AIB_ITEM   := _aCols[_ni,_nPosItem]
	AIB->AIB_CODPRO := _aCols[_ni,_nPosProd]
	AIB->AIB_PRCCOM := _aCols[_ni,_nPosPrc]
	AIB->AIB_MOEDA  := _aCols[_ni,_nPosMoe]
	AIB->AIB_DATVIG := ddatabase
	AIB->AIB_QTDLOT := 999999.99
	AIB->AIB_INDLOT := "000000000999999.99"
	AIB->AIB_A_TPCO := _aCols[_ni,_nPosComp]
	AIB->AIB_A_TPTR := _aCols[_ni,_nPosTran]
	AIB->AIB_A_TPFR := _aCols[_ni,_nPosFret]
	AIB->AIB_A_COND := _aCols[_ni,_nPosCond]
	AIB->(MsUnlock())	
	
Next

//Restaura Area
RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM38LEG ³ Autor ³ Felipe Geraldo        ³ Data ³ 29/04/2013 ³±±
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

User Function COM38LEG()

Local _aLegenda := {{"BR_VERMELHO" , "Tabela Bloqueada"  },;
					{"BR_VERDE"    , "Tabela Aprovada" }}

BrwLegenda( "Aprovação de Tabela de Preços - Legenda" , "Status" , _aLegenda )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ COM38PER ³ Autor ³ Felipe Geraldo        ³ Data ³ 29/04/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria as perguntas no SX1, caso nao existam					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM38PER()

PutSX1("Z_ALUCOM38","01","Apenas bloqueadas?","Apenas bloqueadas?","Apenas bloqueadas?","MV_CH1","N",1,0,0,"C","","","",,"MV_PAR01","Sim","","","","Nao","","","","","","","","","","","",{"Tipo de Seleção de Dados"})

Return
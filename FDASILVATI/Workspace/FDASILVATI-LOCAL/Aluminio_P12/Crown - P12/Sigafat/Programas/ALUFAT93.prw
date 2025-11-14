#include "Protheus.ch"                               

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUCOM93 ³ Autor ³ Felipe Geraldo        ³ Data ³ 17/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Aprovacao Tabela de Fretes				            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A018/13 - Tabela Preco Compartilhada - Chamado 268694³±±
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

User Function ALUFAT93()

//Variaveis Locais
Local _cFiltraPC8 := ""
Local _aCores     := {}

//Variaveis Privadas
Private _aIndexPC8	:= {}
Private _bFilPC8Brw := {|| Nil}
Private _cUserTFr   := Alltrim(RetCodUsr())
Private	_cNomeApr   := Alltrim(UsrRetName(_cUserTFr))
Private _cAlias1    := "PC8"
Private _cFilPC8    := xFilial(_cAlias1)
Private cCadastro   := OemToAnsi("Aprovação da Tabela de Fretes")
Private aRotina     := {{OemToAnsi("Pesquisar")       , "AxPesqui"   , 0 , 1},;     //"Pesquisar"
	                    {OemToAnsi("Consulta Tabela") , "U_FAT93CON" , 0 , 2},;     //"Consultar tabela"
	                    {OemToAnsi("Aprovar")         , "U_FAT93APR" , 0 , 4},;     //"Aprovar tabela"
			   		    {OemToAnsi("Legenda") 		  , "U_FAT93LEG"  , 0 ,2,,.T.}} //"Legenda"	                  

//Perguntas
FAT93PER()

//Se confirmou as perguntas
If Pergunte("Z_ALUFAT93",.T.)

	//Abre a tabela PC8
	dbSelectArea("PC8")
	dbSetOrder(1)

	//Filtra conforme informado pelo usuario
	If MV_PAR01 == 1
		_cFiltraPC8 := "PC8_FILIAL=='" + xFilial("PC8") + "' .And. PC8_APROVA<>'S' "
	Else
		_cFiltraPC8 := "PC8_FILIAL=='" + xFilial("PC8") + "'"
	EndIf

	//Cores da Legenda
	Aadd(_aCores, { "PC8_APROVA <> 'S' " , "BR_VERMELHO"}) //Tabela Pendente de Aprovacao
	Aadd(_aCores, { "PC8_APROVA == 'S' " , "BR_VERDE"})    //Tabela Aprovada
	
	//Cria o filtro na mBrowse utilizando a função FilBrowse
	_bFilPC8Brw := {|| FilBrowse("PC8",@_aIndexPC8,@_cFiltraPC8) }
 	Eval(_bFilPC8Brw)
	
	//Abre o posiciona no topo da PC8
	dbSelectArea("PC8")
	dbSetOrder(1)
	dbSeek(xFilial("PC8"))
	
	//Endereca a mBrowse
	mBrowse( 6, 1,22,75,"PC8",,,,,,_aCores)
	
	//Deleta o filtro utilizado na função FilBrowse
	EndFilBrw("PC8",_aIndexPC8)
	
	//Verifica se o alias esta em uso
	If Select("PC8TMP") > 0
		PC8TMP->(dbCloseArea())
	EndIf

EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT93CON ³ Autor ³ Felipe Geraldo        ³ Data ³ 17/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta/Visualiza de Tabela de Frete                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FAT93CON(cAlias,nReg,nOpcx)

//Variaveis Locais
Local _aAreaAtu := GetArea()

//Chamada da rotina p/ visualizacao da tabela
U_FAT92VIS()

//Restaura Area
RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT93APR ³ Autor ³ Felipe Geraldo        ³ Data ³ 29/04/2013 ³±±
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

User Function FAT93APR()

//Variaveis Locais
Local _aAreaAtu  := GetArea()
Local _nCnt      := 0
Local _nOpcA     := 0
Local _cVarTemp  := ""
Local _cAprovad  := Alltrim(GetNewPar("CE_USERTPR",""))
Local _lContinua := .T.
Local oDlg       := Nil
Local oGet       := Nil

//Variaveis Privadas
Private _cCodTab  := PC8->PC8_CODTAB
Private _cDescTab := PC8->PC8_DESCRI
Private _dDtEmis  := PC8->PC8_DTEMIS
Private _nUsado   := 0
Private aHeader   := {}
Private aCOLS     := {}

//Valida se o usuario eh aprovador
If _lContinua .And. !_cUserTFr $ _cAprovad
	MsgInfo( "Usuário sem permissão para aprovar tabela de fretes!!!" , "Não Autorizado" )
	_lContinua := .F.
Endif   

//Valida se a tabela ja esta aprovada
If _lContinua .And. PC8->PC8_APROVA == "S"
	MsgInfo( "Esta tabela já foi aprovada anteriormente. Somente as tabelas bloqueadas (legenda em vermelho) podem ser aprovadas." , "Não Permitido" )
	_lContinua := .F.
EndIf

//Se tudo OK
If _lContinua

	//Campos da aHeader
	dbSelectArea("SX3")
	dbSetOrder(1)
	dbSeek(_cAlias1)
	While SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == _cAlias1
		If Alltrim(SX3->X3_CAMPO) <> "PC8_CODTAB" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DESCRI" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DTEMIS"	
			If ( X3USO(X3_USADO) .AND. cNivel >= SX3->X3_NIVEL ) .OR. Alltrim(SX3->X3_CAMPO) == "PC8_ITEM" .OR. Alltrim(SX3->X3_CAMPO) == "PC8_NREDUZ"	
				_nUsado++
				AADD(aHeader,{ TRIM(X3Titulo()) ,;
				                X3_CAMPO        ,;
				                X3_PICTURE      ,;
				                X3_TAMANHO      ,; 
				                X3_DECIMAL      ,; 
				                X3_VALID        ,;
				                X3_USADO        ,;
				                X3_TIPO         ,;
				                X3_ARQUIVO      ,;
				                X3_CONTEXT      })
			Endif
		EndIf
		SX3->(dbSkip())
	End
	
	//Dados da acols
	dbSelectArea(_cAlias1)
	dbSetOrder(1)
	dbSeek(xFilial("PC8") + _cCodTab)
	While (_cAlias1)->(!Eof()) .AND. PC8->PC8_FILIAL + PC8->PC8_CODTAB == xFilial("PC8") + _cCodTab
	   
	   dbSelectArea("SA1")
	   dbSetOrder(1)
	   dbSeek( xFilial("SA1") + PC8->PC8_CODCLI + PC8->PC8_LOJA )
	   
		//Variaveis de controle
		_nCnt++
		_nUsado:=0
		aAdd( aCOLS, Array(Len(aHeader)))
		
		dbSelectArea("SX3")
		dbSeek(_cAlias1)
		While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == _cAlias1
			If Alltrim(SX3->X3_CAMPO) <> "PC8_CODTAB" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DESCRI" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DTEMIS"	
				If ( X3USO(X3_USADO) .AND. cNivel >= SX3->X3_NIVEL ) .OR. Alltrim(SX3->X3_CAMPO) == "PC8_ITEM" .OR. Alltrim(SX3->X3_CAMPO) == "PC8_NREDUZ"
					_nUsado++
					_cVarTemp := _cAlias1+"->"+(X3_CAMPO)
					If SX3->X3_CONTEXT # "V"
						aCOLS[_nCnt][_nUsado] := &_cVarTemp
					ElseIf X3_CONTEXT == "V" .AND. Alltrim(SX3->X3_CAMPO) == "PC8_NREDUZ"
						aCOLS[_nCnt][_nUsado] := Alltrim(SA1->A1_NREDUZ)
					ElseIf X3_CONTEXT == "V"
						aCOLS[_nCnt][_nUsado] := CriaVar(AllTrim(X3_CAMPO))						
					Endif
				Endif
			EndIf
			SX3->(dbSkip())
		End
		
		dbSelectArea(_cAlias1)
		(_cAlias1)->(dbSkip())
	
	End
	
	//Monta a tela
	DEFINE MSDIALOG oDlg TITLE cCadastro From 8,0 To 28,80 OF oMainWnd
	@ 15, 002 TO 395,608 LABEL "" OF oDlg PIXEL
	@ 24, 006 SAY "Codigo:"  SIZE 70,7 PIXEL OF oDlg
	@ 24, 062 SAY "Nome:"    SIZE 70,7 PIXEL OF oDlg
	@ 24, 170 SAY "Emissão:" SIZE 70,7 PIXEL OF oDlg
	@ 23, 026 MSGET _cCodTab  When .F. SIZE 030,7 PIXEL OF oDlg
	@ 23, 080 MSGET _cDescTab When .F. SIZE 078,7 PIXEL OF oDlg
	@ 23, 200 MSGET dToC(_dDtEmis) When .F. SIZE 030,7 PIXEL OF oDlg
	oGet := MSGetDados():New(41,2,385,605,2)
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||_nOpcA:=1,oDlg:End()},{||oDlg:End()})

	//Se confirmou a aprovacao
	If _nOpcA == 1
		Processa({||FAT93GRV()}, "Aguarde, liberando tabela de fretes..." )
	Endif

EndIf

//Restaura Area
RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT93GRV ³ Autor ³ Felipe Geraldo        ³ Data ³ 17/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava a Aprovacao da Tabela de Fretes                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT93GRV()

Local _aAreaAtu := GetArea()
Local _aAreaPC8 := PC8->(GetArea())
Local _nQtdReg  := Len(aCols)
Local _lAprovou := .F.

//Tamanho da regua de processamento
ProcRegua(_nQtdReg)

dbSelectArea(_cAlias1)
dbSetOrder(1)
dbSeek( xFilial("PC8") + _cCodTab )
While (_cAlias1)->(!Eof()) .AND. PC8->PC8_FILIAL + PC8->PC8_CODTAB == xFilial("PC8") + _cCodTab

	//Regua Processamento
	IncProc( "Aguarde, Liberando Tabela de Fretes...")

	If PC8->(Reclock("PC8",.F.))
		_lAprovou := .T.
		PC8->PC8_APROVA := "S"
		PC8->PC8_USRAPR := Upper(_cNomeApr)
		PC8->PC8_DATAPR := Date()
		PC8->PC8_HORAPR := Time()
		PC8->(MsUnlock())
	EndIf
	(_cAlias1)->(dbSkip())
End

If _lAprovou
	MsgInfo( "Tabela de Fretes aprovada com sucesso!!!" , "Aprovada" )
EndIf

RestArea(_aAreaPC8)
RestArea(_aAreaAtu)

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT93LEG ³ Autor ³ Felipe Geraldo        ³ Data ³ 17/01/2014 ³±±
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

User Function FAT93LEG()

Local _aLegenda := {{"BR_VERMELHO" , "Tabela Bloqueada"  },;
					{"BR_VERDE"    , "Tabela Aprovada" }}

BrwLegenda( "Aprovação de Tabela de Fretes - Legenda" , "Status" , _aLegenda )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT93PER ³ Autor ³ Felipe Geraldo        ³ Data ³ 17/01/2014 ³±±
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

Static Function FAT93PER()

PutSX1("Z_ALUFAT93","01","Apenas bloqueadas?","Apenas bloqueadas?","Apenas bloqueadas?","MV_CH1","N",1,0,0,"C","","","",,"MV_PAR01","Sim","","","","Nao","","","","","","","","","","","",{"Tipo de Seleção de Dados"})

Return
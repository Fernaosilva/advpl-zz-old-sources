#INCLUDE "Protheus.Ch"
#DEFINE MAXGETDAD 99999
#DEFINE MAXSAVERESULT 999
#DEFINE ENTER Chr(13)+Chr(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFAT92 ³ Autor ³ Felipe Geraldo        ³ Data ³ 07/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de Manutencao da Tabela de Fretes                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A018/13 - Tabela Preco Compartilhada - Chamado 268694³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³AlexBorges³10/07/17³362811 ³ Ajuste de Layout Protheus 12                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFAT92()

//Varaveis Locais
Local aCores     := {}

//Varaveis Privadas
Private _cAlias1  := "PC8"
Private _cFilPC8  := xFilial(_cAlias1)
Private cCadastro := "Tabela de Fretes"
Private aRotina	  := {}
Private xCord     := 08  // Coordenada x1 da Janela
Private yCord     := 00  // Coordenada y1 da janela
Private _xCord    := 48  // Coordenada x2 da Janela
Private _yCord    := 130 // Coordenada y2 da Janela
Private _gdx1     := 65  // Coordenada x1 do grid (MSGetDados) 
Private _gdy1     := 10  // Coordenada y1 do grid (MSGetDados)
Private _gdx2     := 260 // Coordenada x2 do grid (MSGetDados)
Private _gdy2     := 500 // Coordenada y2 do grid (MSGetDados)
Private grpx1	  := 40  // Coordenada x1 do grupo
Private grpy1 	  := 02  // Coordenada y1 do grupo
Private grpx2     := 280 //Coordenada x2 do grupo
Private gpry2     := 508 // Coordenada y2 do grupo        


//Opcoes da Rotina
aAdd( aRotina, {"Pesquisar"  ,"AxPesqui"     ,0 ,1})
aAdd( aRotina, {"Visualizar" ,"U_FAT92VIS()" ,0 ,2})
aAdd( aRotina, {"Incluir"    ,"U_FAT92INC()" ,0 ,3})
aAdd( aRotina, {"Alterar"    ,"U_FAT92ALT()" ,0 ,4})
aAdd( aRotina, {"Copiar"     ,"U_FAT92COP()" ,0 ,3})
aAdd( aRotina, {"Excluir"    ,"U_FAT92EXC()" ,0 ,5})
aAdd( aRotina, {"Legenda"    ,"U_FAT92LEG()" ,0 ,5,0,.F.})

//Cores da Legenda
aAdd(aCores,{"PC8_ATIVA=='S'","BR_VERDE"})    //Tabela de Frete Ativa
aAdd(aCores,{"PC8_ATIVA<>'S'","BR_VERMELHO"}) //Tabela de Frete Inativa

//Abre o alias
dbSelectArea(_cAlias1)
dbSetOrder(1)
dbGoTop()

//Endereca a funcao de BROWSE
mBrowse(6,1,22,75,"PC8",,,,,,aCores)

dbSelectArea(_cAlias1)
dbSetOrder(1)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT92VIS ³ Autor ³ Felipe Geraldo        ³ Data ³ 07/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de visualizacao das tabelas de fretes		            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

User Function FAT92VIS()

//Variaveis locais
Local _nCnt     := 0
Local _nOpcA    := 0
Local _cVarTemp := ""
Local oDlg      := Nil
Local oGet      := Nil

//Variaveis Privadas
Private _cCodTab  := PC8->PC8_CODTAB
Private _cDescTab := PC8->PC8_DESCRI
Private _dDtEmis  := PC8->PC8_DTEMIS
Private _nUsado   := 0
Private aHeader   := {}
Private aCOLS     := {}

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
   
	//Variaveis de controle
	_nCnt++
	_nUsado:=0
	aAdd( aCOLS, Array(Len(aHeader)))

   dbSelectArea("SA1")
   dbSetOrder(1)
   dbSeek( xFilial("SA1") + PC8->PC8_CODCLI + PC8->PC8_LOJA )
	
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
DEFINE MSDIALOG oDlg TITLE cCadastro From xCord,yCord To _xCord,_yCord OF oMainWnd
//@ 40, 005 TO 395,508 LABEL "" OF oDlg PIXEL    
@ grpx1, grpy1 TO grpx2,gpry2 LABEL "" OF oDlg PIXEL
@ 50, 009 SAY "Codigo:"  SIZE 70,7 PIXEL OF oDlg
@ 50, 065 SAY "Nome:"    SIZE 70,7 PIXEL OF oDlg
@ 50, 173 SAY "Emissão:" SIZE 70,7 PIXEL OF oDlg
@ 50, 031 MSGET _cCodTab  When .F. SIZE 030,7 PIXEL OF oDlg
@ 50, 085 MSGET _cDescTab When .F. SIZE 078,7 PIXEL OF oDlg
@ 50, 204 MSGET dToC(_dDtEmis) When .F. SIZE 030,8 PIXEL OF oDlg
//oGet := MSGetDados():New(65,2,385,500,2)
oGet := MSGetDados():New(_gdx1,_gdy1,_gdx2,_gdy2,2)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||_nOpcA:=1,oDlg:End()},{||oDlg:End()})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT92INC ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de inclusao das tabelas de fretes		            	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

User Function FAT92INC()

Local _nOpcA := 0
Local oDlg   := Nil
Local oGet   := Nil

Private _cCodTab := FAT92COD()
Private _cDescTab:= Space(Len(PC8->PC8_DESCRI))
Private _dDtEmis := Date()
Private _nUsado  := 0
Private aHeader  := {}
Private aCOLS    := {}

dbSelectArea("SX3")
dbSeek(_cAlias1)
While SX3->(!Eof()) .And. X3_ARQUIVO == _cAlias1
	If Alltrim(SX3->X3_CAMPO) <> "PC8_CODTAB" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DESCRI" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DTEMIS"
		If ( X3USO(X3_USADO) .AND. cNivel >= SX3->X3_NIVEL ) .OR. Alltrim(SX3->X3_CAMPO) == "PC8_NREDUZ"
			AADD(aHeader,{ TRIM(X3Titulo()) ,;
			               X3_CAMPO    ,;
		    	           X3_PICTURE  ,;
		        	       X3_TAMANHO  ,;
		            	   X3_DECIMAL  ,;
			               X3_VALID    ,;
			               X3_USADO    ,;
			               X3_TIPO     ,;
		    	           X3_ARQUIVO  ,;
		        	       X3_CONTEXT  })
		EndIf
	Endif
	SX3->(dbSkip())
End

aAdd( aCOLS,Array(Len(aHeader)+1))

dbSelectArea("SX3")
dbSeek(_cAlias1)
While SX3->(!Eof()) .And. X3_ARQUIVO == _cAlias1
	If Alltrim(SX3->X3_CAMPO) <> "PC8_CODTAB" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DESCRI" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DTEMIS"
		If ( X3USO(X3_USADO) .AND. cNivel >= SX3->X3_NIVEL ) .OR. Alltrim(SX3->X3_CAMPO) == "PC8_NREDUZ"
			_nUsado++
			If X3_TIPO == "C"
				aCOLS[1][_nUsado] := SPACE(x3_tamanho)
			ElseIf X3_TIPO == "N"
				aCOLS[1][_nUsado] := 0
			ElseIf X3_TIPO == "D"
				If Alltrim(SX3->X3_CAMPO) == "PC8_DATADE"
					aCOLS[1][_nUsado] := dDataBase
				Else
					aCOLS[1][_nUsado] := CToD("")
				EndIf
			ElseIf X3_TIPO == "M"
				aCOLS[1][_nUsado] := CriaVar(AllTrim(X3_CAMPO))
			Else
				aCOLS[1][_nUsado] := .F.
			Endif
			If X3_CONTEXT == "V"
				aCols[1][_nUsado] := CriaVar(AllTrim(X3_CAMPO))
			Endif
		Endif
	EndIf
	SX3->(dbSkip())
End

dbSelectArea(_cAlias1)
dbSetOrder(1)

aCOLS[1][_nUsado+1] := .F.

DEFINE MSDIALOG oDlg TITLE cCadastro From 8,0 To _xCord,_yCord OF oMainWnd
//@ 40, 002 TO 395,608 LABEL "" OF oDlg PIXEL
@ grpx1, grpy1 TO grpx2,gpry2 LABEL "" OF oDlg PIXEL
@ 50, 006 SAY "Codigo:"  SIZE 70,7 PIXEL OF oDlg
@ 50, 062 SAY "Nome:"    SIZE 70,7 PIXEL OF oDlg
@ 50, 170 SAY "Emissão:" SIZE 70,7 PIXEL OF oDlg
@ 50, 026 MSGET _cCodTab  When .F. SIZE 030,7 PIXEL OF oDlg
@ 50, 080 MSGET _cDescTab SIZE 078,7 PIXEL OF oDlg
@ 50, 200 MSGET dToC(_dDtEmis) When .F. SIZE 030,8 PIXEL OF oDlg
//oGet := MSGetDados():New(65,2,385,605,3,"U_FAT92LOK()","U_FAT92TOK()",,.F.)
oGet := MSGetDados():New(_gdx1,_gdy1,_gdx2,_gdy2,3,"U_FAT92LOK()","U_FAT92TOK()",,.F.)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||_nOpcA:=1,Iif(U_FAT92TOK(),oDlg:End(),_nOpcA:=0)},{||oDlg:End()})

If _nOpcA == 1
	Processa({||FAT92GRV(1)}, "Aguarde, gravando nova tabela de fretes..." )
Endif

dbSelectArea(_cAlias1)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT92ALT ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de alteracao das tabelas de fretes	            	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

User Function FAT92ALT()

Local _nCnt     := 0
Local _nOpcA    := 0
Local _cVarTemp := ""
Local oDlg      := Nil
Local oGet      := Nil

Private _cCodTab  := PC8->PC8_CODTAB
Private _cDescTab := PC8->PC8_DESCRI
Private _dDtEmis  := PC8->PC8_DTEMIS
Private _nUsado   := 0
Private aHeader   := {}
Private aCOLS     := {}

dbSelectArea("SX3")
dbSeek(_cAlias1)
While SX3->(!Eof()) .And. X3_ARQUIVO == _cAlias1
	If Alltrim(SX3->X3_CAMPO) <> "PC8_CODTAB" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DESCRI" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DTEMIS"
		If ( X3USO(X3_USADO) .AND. cNivel >= SX3->X3_NIVEL ) .OR. Alltrim(SX3->X3_CAMPO) == "PC8_ITEM" .OR. Alltrim(SX3->X3_CAMPO) == "PC8_NREDUZ"
			_nUsado++
			AADD(aHeader,{ TRIM(X3Titulo()) ,;
			               X3_CAMPO         ,;
			               X3_PICTURE       ,;
			               X3_TAMANHO       ,;
			               X3_DECIMAL       ,;
			               X3_VALID         ,;
			               X3_USADO         ,;
			               X3_TIPO          ,;
			               X3_ARQUIVO       ,;
			               X3_CONTEXT       })
		Endif
	EndIf
	SX3->(dbSkip())
End

dbSelectArea(_cAlias1)
dbSetOrder(1)
dbSeek(xFilial("PC8") + _cCodTab)
While (_cAlias1)->(!Eof()) .AND. PC8->PC8_FILIAL + PC8->PC8_CODTAB == xFilial("PC8") + _cCodTab
   
	_nCnt++
	_nUsado:=0
   aAdd( aCOLS, Array(Len(aHeader)+1))

   dbSelectArea("SA1")
   dbSetOrder(1)
   dbSeek( xFilial("SA1") + PC8->PC8_CODCLI + PC8->PC8_LOJA )   
   
	dbSelectArea("SX3")
	dbSeek(_cAlias1)
	While SX3->(!Eof()) .And. X3_ARQUIVO == _cAlias1
		If Alltrim(SX3->X3_CAMPO) <> "PC8_CODTAB" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DESCRI" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DTEMIS"	
			If ( X3USO(X3_USADO) .AND. cNivel >= SX3->X3_NIVEL ) .OR. Alltrim(SX3->X3_CAMPO) == "PC8_ITEM" .OR. Alltrim(SX3->X3_CAMPO) == "PC8_NREDUZ"
				_nUsado++
				_cVarTemp := _cAlias1+"->"+(X3_CAMPO)
				If X3_CONTEXT # "V"
					aCOLS[_nCnt][_nUsado] := &_cVarTemp
				ElseIf X3_CONTEXT == "V" .AND. Alltrim(SX3->X3_CAMPO) == "PC8_NREDUZ"
					aCOLS[_nCnt][_nUsado] := Alltrim(SA1->A1_NREDUZ)
				ElseIF X3_CONTEXT == "V"
					aCOLS[_nCnt][_nUsado] := CriaVar(AllTrim(X3_CAMPO))
				Endif
			Endif
		EndIf
		SX3->(dbSkip())
	End

	aCOLS[_nCnt][_nUsado+1] := .F.
	dbSelectArea(_cAlias1)
	(_cAlias1)->(dbSkip())
	
End

DEFINE MSDIALOG oDlg TITLE cCadastro From 8,0 To _xCord,_yCord OF oMainWnd
//@ 40, 002 TO 395,608 LABEL "" OF oDlg PIXEL
@ grpx1, grpy1 TO grpx2,gpry2 LABEL "" OF oDlg PIXEL
@ 50, 006 SAY "Codigo:"  SIZE 70,7 PIXEL OF oDlg
@ 50, 062 SAY "Nome:"    SIZE 70,7 PIXEL OF oDlg
@ 50, 170 SAY "Emissão:" SIZE 70,7 PIXEL OF oDlg
@ 50, 026 MSGET _cCodTab  When .F. SIZE 030,7 PIXEL OF oDlg
@ 50, 080 MSGET _cDescTab SIZE 078,7 PIXEL OF oDlg
@ 50, 200 MSGET dToC(_dDtEmis) When .F. SIZE 030,8 PIXEL OF oDlg
//oGet := MSGetDados():New(65,2,385,605,4,"U_FAT92LOK()","U_FAT92TOK()","+PC8_ITEM",.F., , , , , "U_FAT92FOK()" )
oGet := MSGetDados():New(_gdx1,_gdy1,_gdx2,_gdy2,4,"U_FAT92LOK()","U_FAT92TOK()","+PC8_ITEM",.F., , , , , "U_FAT92FOK()" )
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||_nOpcA:=1,Iif(U_FAT92TOK(),oDlg:End(),_nOpcA:=0)},{||oDlg:End()})

If _nOpcA == 1
	Processa({||FAT92GRV(2)}, "Aguarde, gravando alterações na tabela de fretes..." )
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT92COP ³ Autor ³ Felipe Geraldo        ³ Data ³ 17/07/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de copia da tabelas de fretes		            		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

User Function FAT92COP()

Local _nOpcA := 0
Local _nCnt  := 0
Local _cCodT := PC8->PC8_CODTAB
Local _cItem := PC8->PC8_ITEM
Local oDlg   := Nil
Local oGet   := Nil

Private _cCodTab := FAT92COD()
Private _cDescTab:= Space(Len(PC8->PC8_DESCRI))
Private _dDtEmis := Date()
Private _nUsado  := 0
Private aHeader  := {}
Private aCOLS    := {}

dbSelectArea("SX3")
dbSeek(_cAlias1)
While SX3->(!Eof()) .And. X3_ARQUIVO == _cAlias1
	If Alltrim(SX3->X3_CAMPO) <> "PC8_CODTAB" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DESCRI" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DTEMIS"
		If X3USO(X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .OR. Alltrim(SX3->X3_CAMPO) == "PC8_NREDUZ"
			AADD(aHeader,{ TRIM(X3Titulo()) ,;
			               X3_CAMPO    ,;
		    	           X3_PICTURE  ,;
		        	       X3_TAMANHO  ,;
		            	   X3_DECIMAL  ,;
			               X3_VALID    ,;
			               X3_USADO    ,;
			               X3_TIPO     ,;
		    	           X3_ARQUIVO  ,;
		        	       X3_CONTEXT  })
		EndIf
	Endif
	SX3->(dbSkip())
End

dbSelectArea(_cAlias1)
dbSetOrder(1)
(_cAlias1)->(dbGoTop())
dbSeek(xFilial("PC8") + _cCodT)
While (_cAlias1)->(!Eof()) .AND. PC8->PC8_FILIAL + PC8->PC8_CODTAB == xFilial("PC8") + _cCodT
   
	_nCnt++
	_nUsado:=0
   aAdd( aCOLS, Array(Len(aHeader)+1))

   dbSelectArea("SA1")
   dbSetOrder(1)
   dbSeek( xFilial("SA1") + PC8->PC8_CODCLI + PC8->PC8_LOJA )   
   
	dbSelectArea("SX3")
	dbSeek(_cAlias1)
	While SX3->(!Eof()) .And. X3_ARQUIVO == _cAlias1
		If Alltrim(SX3->X3_CAMPO) <> "PC8_CODTAB" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DESCRI" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DTEMIS"	
			If ( X3USO(X3_USADO) .AND. cNivel >= SX3->X3_NIVEL ) .OR. Alltrim(SX3->X3_CAMPO) == "PC8_NREDUZ"
				_nUsado++
				_cVarTemp := _cAlias1+"->"+(X3_CAMPO)
				If Alltrim(SX3->X3_CAMPO) == "PC8_ATIVA"
					aCOLS[_nCnt][_nUsado] := "N"
				ElseIf Alltrim(SX3->X3_CAMPO) == "PC8_APROVA"
					aCOLS[_nCnt][_nUsado] := "N"
				ElseIf Alltrim(SX3->X3_CAMPO) == "PC8_DATADE"
					aCOLS[_nCnt][_nUsado] := Date()
				ElseIf X3_CONTEXT # "V"
					aCOLS[_nCnt][_nUsado] := &_cVarTemp
				ElseIf X3_CONTEXT == "V" .AND. Alltrim(SX3->X3_CAMPO) == "PC8_NREDUZ"
					aCOLS[_nCnt][_nUsado] := Alltrim(SA1->A1_NREDUZ)
				ElseIF X3_CONTEXT == "V"
					aCOLS[_nCnt][_nUsado] := CriaVar(AllTrim(X3_CAMPO))
				Endif
			Endif
		EndIf
		SX3->(dbSkip())
	End

	aCOLS[_nCnt][_nUsado+1] := .F.
	dbSelectArea(_cAlias1)
	(_cAlias1)->(dbSkip())
	
End

DEFINE MSDIALOG oDlg TITLE cCadastro From 8,0 To _xCord,_yCord OF oMainWnd
//@ 40, 002 TO 395,608 LABEL "" OF oDlg PIXEL
@ grpx1, grpy1 TO grpx2,gpry2 LABEL "" OF oDlg PIXEL
@ 50, 006 SAY "Codigo:"  SIZE 70,7 PIXEL OF oDlg
@ 50, 062 SAY "Nome:"    SIZE 70,7 PIXEL OF oDlg
@ 50, 170 SAY "Emissão:" SIZE 70,7 PIXEL OF oDlg
@ 50, 026 MSGET _cCodTab  When .F. SIZE 030,7 PIXEL OF oDlg
@ 50, 080 MSGET _cDescTab SIZE 078,7 PIXEL OF oDlg
@ 50, 200 MSGET dToC(_dDtEmis) When .F. SIZE 030,8 PIXEL OF oDlg
//oGet := MSGetDados():New(65,2,385,605,3,"U_FAT92LOK()","U_FAT92TOK()",,.T.)
oGet := MSGetDados():New(_gdx1,_gdy1,_gdx2,_gdy2,3,"U_FAT92LOK()","U_FAT92TOK()",,.T.)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||_nOpcA:=1,Iif(U_FAT92TOK(),oDlg:End(),_nOpcA:=0)},{||oDlg:End()})

If _nOpcA == 1
	Processa({||FAT92GRV(1)}, "Aguarde, gravando nova tabela de fretes..." )
Else
	dbSelectArea(_cAlias1)
	dbSetOrder(1)
	dbSeek(xFilial("PC8") + _cCodT + _cItem)
Endif

dbSelectArea(_cAlias1)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT92EXC ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de exclusao das tabelas de fretes	            		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

User Function FAT92EXC()

Local _cVarTemp := ""
Local _nCnt     := 0
Local _nOpcA    := 0
Local nX	    := 0
Local oDlg      := Nil
Local oGet      := Nil

Private _cCodTab  := PC8->PC8_CODTAB
Private _cDescTab := PC8->PC8_DESCRI
Private _dDtEmis  := PC8->PC8_DTEMIS
Private _nUsado   := {}
Private aHeader   := {}
Private aCOLS     := {}

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek(_cAlias1)
While SX3->(!Eof()) .And. X3_ARQUIVO == _cAlias1
	If Alltrim(SX3->X3_CAMPO) <> "PC8_CODTAB" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DESCRI" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DTEMIS"	
		If ( X3USO(X3_USADO) .AND. cNivel >= SX3->X3_NIVEL ) .OR. Alltrim(SX3->X3_CAMPO) == "PC8_ITEM" .OR. Alltrim(SX3->X3_CAMPO) == "PC8_NREDUZ"
			_nUsado++
			AADD(aHeader,{ TRIM(X3Titulo()) ,;
			               X3_CAMPO         ,;
			               X3_PICTURE       ,;
			               X3_TAMANHO       ,;
			               X3_DECIMAL       ,;
			               X3_VALID         ,;
			               X3_USADO         ,;
			               X3_TIPO          ,;
			               X3_ARQUIVO       ,;
			               X3_CONTEXT       })
		Endif
	EndIf
	SX3->(dbSkip())
End

dbSelectArea(_cAlias1)
dbSetOrder(1)
dbSeek(xFilial("PC8") + _cCodTab)
While (_cAlias1)->(!Eof()) .And. PC8->PC8_FILIAL + PC8->PC8_CODTAB == xFilial("PC8") + _cCodTab

	//Variaveis de controle
	_nCnt++
	_nUsado:=0
	aAdd( aCOLS, Array(Len(aHeader)))

   dbSelectArea("SA1")
   dbSetOrder(1)
   dbSeek( xFilial("SA1") + PC8->PC8_CODCLI + PC8->PC8_LOJA )	

	dbSelectArea("SX3")
	dbSeek(_cAlias1)
	While SX3->(!Eof()) .And. X3_ARQUIVO == _cAlias1
		If Alltrim(SX3->X3_CAMPO) <> "PC8_CODTAB" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DESCRI" .AND. Alltrim(SX3->X3_CAMPO) <> "PC8_DTEMIS"	
			If ( X3USO(X3_USADO) .AND. cNivel >= SX3->X3_NIVEL ) .OR. Alltrim(SX3->X3_CAMPO) == "PC8_ITEM" .OR. Alltrim(SX3->X3_CAMPO) == "PC8_NREDUZ"
				_nUsado++
				_cVarTemp := _cAlias1+"->"+(X3_CAMPO)
				If X3_CONTEXT # "V"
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

DEFINE MSDIALOG oDlg TITLE cCadastro From 8,0 To _xCord,_yCord OF oMainWnd
//@ 40, 002 TO 395,608 LABEL "" OF oDlg PIXEL
@ grpx1, grpy1 TO grpx2,gpry2 LABEL "" OF oDlg PIXEL
@ 50, 006 SAY "Codigo:"  SIZE 70,7 PIXEL OF oDlg
@ 50, 062 SAY "Nome:"    SIZE 70,7 PIXEL OF oDlg
@ 50, 170 SAY "Emissão:" SIZE 70,7 PIXEL OF oDlg
@ 50, 026 MSGET _cCodTab  When .F. SIZE 030,7 PIXEL OF oDlg
@ 50, 080 MSGET _cDescTab When .F. SIZE 078,7 PIXEL OF oDlg
@ 50, 200 MSGET dToC(_dDtEmis) When .F. SIZE 030,8 PIXEL OF oDlg
//oGet := MSGetDados():New(65,2,385,605,5)
oGet := MSGetDados():New(_gdx1,_gdy1,_gdx2,_gdy2,5)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||_nOpcA:=1,Iif(U_FAT92EOK(),oDlg:End(),_nOpcA:=0)},{||oDlg:End()})

If _nOpcA == 1

	dbSelectArea(_cAlias1)
	dbSetOrder(1)
	dbSeek(xFilial("PC8") + _cCodTab)
	While (_cAlias1)->(!Eof()) .AND. PC8->PC8_FILIAL + PC8->PC8_CODTAB == xFilial("PC8") + _cCodTab
		(_cAlias1)->(RecLock(_cAlias1,.F.))
		(_cAlias1)->(dbDelete())
		(_cAlias1)->(MsUnLock())
		(_cAlias1)->(dbSkip())
	End

Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT92LOK ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de validacao das linhas da tabela	            		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

User Function FAT92LOK()

Local _lRet := .T.
Local _cMsg := ""
Local _nPosCli := aScan(aHeader,{|x| AllTrim(x[2])=="PC8_CODCLI"})
Local _nPosLoj := aScan(aHeader,{|x| AllTrim(x[2])=="PC8_LOJA"})
Local _nPosTip := aScan(aHeader,{|x| AllTrim(x[2])=="PC8_TIPO"})

//Verifica os campos obrigatorios
If !aCols[n][_nUsado+1] //Se a linha nao estiver deletada.
	If aCols[n,FAT92PES("PC8_DATADE")] > aCols[n,FAT92PES("PC8_DATATE")]
		_cMsg := "Data de inicio da vigencia não pode ser maior que a data final!!!"
		_lRet := .F.
		Help("",1,"","FAT92LOK1",_cMsg,1,0)
	ElseIf Empty(aCols[n,_nPosCli])
		_cMsg := "Código do cliente não informado!!!"
		_lRet := .F.
		Help("",1,"","FAT92LOK2",_cMsg,1,0)
	ElseIf Empty(aCols[n,_nPosLoj])
		_cMsg := "Loja do cliente não informado!!!"
		_lRet := .F.
		Help("",1,"","FAT92LOK3",_cMsg,1,0)	
	ElseIf Empty(aCols[n,_nPosTip])
		_cMsg := "Modal não informado!!!"
		_lRet := .F.
		Help("",1,"","FAT92LOK4",_cMsg,1,0)	
	EndIf	
Endif

//Verifica se nao ha cliente e tipo de frete duplicado
If _lRet
	For nX := 1 To Len(aCols)
		If nX <> N .And. !aCols[nX][_nUsado+1]		
			If ( aCols[nX][_nPosCli] + aCols[nX][_nPosLoj] + aCols[nX][_nPosTip] == aCols[N][_nPosCli] + aCols[N][_nPosLoj] + aCols[N][_nPosTip] )
				_lRet := .F.
				MsgInfo( "Já existe uma linha para esse cliente com o mesmo tipo de frete!!!" , "JAGRAVADO" )
			EndIf
		EndIf
	Next nX
EndIf

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT92TOK ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de validacao da tabela			            		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FAT92TOK()

Local _lRet := .T.

//Valida a ultima linha
_lRet := U_FAT92LOK()

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT92EOK ³ Autor ³ Felipe Geraldo        ³ Data ³ 15/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de validacao de exclusao da tabela			        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FAT92EOK()

//Variaveis Locais
Local _aAreaAnt := GetArea()
Local _cQuery   := ""
Local _lRet     := .T.

//Valida se ja existe o alias
If Select("TRBSZR") > 0
	TRBSZR->(dbCloseArea())
EndIf

//Executa a seleção dos registros
_cQuery	:= " SELECT * "
_cQuery	+= " FROM " + RetSqlName("SZR") + " SZR "
_cQuery	+= " WHERE SZR.D_E_L_E_T_ <> '*' "
_cQuery	+= " AND ZR_FILIAL = '" + xFilial("SZR") + "' "
_cQuery	+= " AND ZR_TABFRET = '" + _cCodTab + "' "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBSZR",.T.,.T.)

//Verifica se tabela de frete ja foi utilizada em alguma tabela de precos
dbSelectArea("TRBSZR")
TRBSZR->(dbGoTop())
If TRBSZR->(!Eof())
	_lRet := .F.
	MsgInfo( "Essa tabela de fretes já foi utilizada em uma tabela de preços e não pode ser excluída!!!" , "JAUSADO" )
EndIf

//Fecha os Alias
TRBSZR->(dbCloseArea())

//Restaura Areas
RestArea(_aAreaAnt)

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT92FOK ³ Autor ³ Felipe Geraldo        ³ Data ³ 15/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de validacao na alteracao dos campos					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FAT92FOK()

Local _lRet := .T.
Local _cMsg := ""
Local _cField   := Alltrim(ReadVar())
Local _aAreaAtu := GetArea()
Local _aAreaPC8 := (_cAlias1)->(GetArea())

dbSelectArea(_cAlias1)
dbSetOrder(1)
If dbSeek( xFilial("PC8") + _cCodTab + aCols[n,FAT92PES("PC8_ITEM")] )
	If _cField <> "M->PC8_DATATE"
		_lRet := .F.
		_cMsg := "Não é permitido alterar um registro cadastrado anteriormente!!!"
		Help("",1,"","FAT92FOK",_cMsg,1,0)
	EndIf
EndIf

RestArea(_aAreaPC8)
RestArea(_aAreaAtu)

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT92PES ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retornar a posicao do campo no vetor aHeader					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT92PES(_cCampo)

Local _nPos := 0

_nPos := aScan(aHeader,{|x|AllTrim(Upper(x[2]))==_cCampo})

Return(_nPos)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT92GRV ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de para gravar os dados								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT92GRV(_nOpc)

Local _nQtdReg := Len(aCols)
Local nI       := 0
Local nY       := 0
Local _nNroIt  := 1
Local _cVar    := ""
Local _cMsg    := ""

//Tamanho da regua de processamento
ProcRegua(_nQtdReg)

dbSelectArea(_cAlias1)
dbSetOrder(1)

If _nOpc = 1 //Se eh inclusao

	For nI := 1 To Len(aCols)
	
		//Regua Processamento
		IncProc( "Aguarde, Gravando Nova Tabela...")
	
		If !aCols[nI][_nUsado+1] //Se nao esta deletado
		
			(_cAlias1)->(RecLock(_cAlias1,.T.))
			PC8->PC8_FILIAL := xFilial("PC8")
			PC8->PC8_CODTAB := _cCodTab
			PC8->PC8_DESCRI := _cDescTab
			PC8->PC8_DTEMIS := _dDtEmis
			PC8->PC8_ITEM   := Alltrim(Strzero(_nNroIt,6))
		            
			For nY := 1 to Len(aHeader)
				If aHeader[nY][10] # "V"
					_cVar := Trim(aHeader[nY][2])
					Replace &_cVar. With aCols[nI][nY]
				Endif
			Next nY
			
			_nNroIt := _nNroIt + 1
			(_cAlias1)->(MsUnLock())
		
		EndIf
	
	Next nI

ElseIf _nOpc = 2 // Se eh alteracao

	For nI := 1 To Len(aCols)

		//Regua Processamento
		IncProc( "Aguarde, Gravando as Alterações da Tabela...")

		If !aCols[nI][_nUsado+1]

			If dbSeek( xFilial("PC8") + _cCodTab + aCols[nI][FAT92PES("PC8_ITEM")] )
				(_cAlias1)->(RecLock(_cAlias1,.F.))
				PC8->PC8_DESCRI := _cDescTab
			Else
				(_cAlias1)->(RecLock(_cAlias1,.T.))
				PC8->PC8_FILIAL := xFilial("PC8")
				PC8->PC8_CODTAB := _cCodTab
				PC8->PC8_DESCRI := _cDescTab
				PC8->PC8_DTEMIS := _dDtEmis
			Endif

			For nY = 1 to Len(aHeader)
				If aHeader[nY][10] # "V"
					_cVar := Trim(aHeader[nY][2])
					Replace &_cVar. With aCols[nI][nY]
				Endif
			Next nY
			
			(_cAlias1)->(MsUnLock())

		Endif
	
	Next nI

EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT92COD ³ Autor ³ Felipe Geraldo        ³ Data ³ 14/01/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o proximo codigo disponivel				     		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                     									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 

Static Function FAT92COD()

//Variaveis Locais
Local _aAreaAtu := GetArea()
Local _cRet     := ""
Local _cQuery   := ""

//Valida se ja existe o alias
If Select("TRBPC8") > 0
	TRBPC8->(dbCloseArea())
EndIf

//Executa a seleção dos registros
_cQuery	:= " SELECT MAX(PC8_CODTAB) CODTAB "
_cQuery	+= " FROM " + RetSqlName("PC8") + " PC8 "
_cQuery	+= " WHERE PC8.D_E_L_E_T_ <> '*' "
_cQuery	+= " AND PC8_FILIAL = '" + xFilial("PC8") + "' "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TRBPC8",.T.,.T.)

//Busca o maior valor do campo PC8_CODTAB na filial atual
dbSelectArea("TRBPC8")
TRBPC8->(dbGoTop())

//Incrementa o maior CODTAB
_cRet := Soma1(TRBPC8->CODTAB)

//Fecha os Alias
TRBPC8->(dbCloseArea())

//Restaura Areas
RestArea(_aAreaAtu)

Return _cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT92LEG ³ Autor ³ Felipe Geraldo        ³ Data ³ 03/06/2014 ³±±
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

User Function FAT92LEG()

Local aLegenda := {{"BR_VERMELHO" , "Tabela Inativa"},;
				   {"BR_VERDE"    , "Tabela Ativa"}}

BrwLegenda( cCadastro, "Status" , aLegenda )

Return(.T.)
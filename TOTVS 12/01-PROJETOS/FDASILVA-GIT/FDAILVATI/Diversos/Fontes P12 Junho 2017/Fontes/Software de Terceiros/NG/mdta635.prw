#INCLUDE "Mdta635.ch"
#Include "Protheus.ch"
#INCLUDE "COLORS.CH" 

#DEFINE _nVERSAO 2 //Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} MDTA635()
Programa de Cadastro do Mandato  

@author Thiago Olis Machado 
@since 03/05/01
@version MP11
@return .T.
/*/
//---------------------------------------------------------------------   
Function MDTA635
//------------------------------------------------        
// Armazena variaveis p/ devolucao (NGRIGHTCLICK)
//------------------------------------------------
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

PRIVATE lUpdMdt48 := NGCADICBASE("TNN_CODORI","A","TNN",.F.)//Verifica update
PRIVATE aRotina := MenuDef()  
PRIVATE cCadastro 
Private cPrograma := "MDTA635"

Private lSigaMdtPS := SuperGetMv("MV_MDTPS",.F.,"N") == "S"
PRIVATE lUpdExec
PRIVATE lUPDMDT35, lTk8Tippar:= .F. 
PRIVATE lTipoTNN := .T. // Variavel para Tipo do mandato, padrão ou extraordinario.

If AMiIn( 35 ) // Somente autorizado para SIGAMDT
	lUPDMDT35 := NGCADICBASE("TNN_VTBRAN","D","TNN",.F.) //Verifica se existe o campo "TNN_VTBRAN" na base.
	lTk8Tippar := NGCADICBASE("TK8_TIPPAR","D","TK8",.F.) //Verifica se existe o campo "TK8_TIPPAR" na base.
	
	If lSigaMdtPS .And. lTk8Tippar     
		Dbselectarea("SX2")
		Dbsetorder(01)
		If DBSEEK("TK8")
			If ALLTRIM(SX2->X2_UNICO) <> "TK8_FILIAL+TK8_CLIENT+TK8_LOJA+TK8_TIPPAR+TK8_MANDAT+TK8_FILRE+TK8_MATRE+TK8_NOMPAR"
				MsgInfo(STR0041,"Atenção")//"No ambiente Prestador após executar o UPDMDT98 é necessário a execução do update UPDMDTPS."##"Atenção"
				Return
			EndIf
		Endif					
	EndIf
	
	dbSelectArea("SX3")
	dbSetOrder(1)
	If DbSeek("TK8")
		lUpdExec := .T.
	Else
		lUpdExec := .F.
	EndIf
	
	If lSigaMdtps
		cCadastro := OemtoAnsi(STR0031)  //"Clientes"
		
		DbSelectArea("SA1")
		DbSetOrder(1)
		
		mBrowse( 6, 1,22,75,"SA1")
	Else
	
		//---------------------------------------------
		// Define o cabecalho da tela de atualizacoes
		//---------------------------------------------
		PRIVATE aCHKDEL := {}, bNGGRAVA
		cCadastro := OemtoAnsi(STR0006) //"Mandatos"
		
		//-----------------------------------------------------------------
		// aCHKDEL array que verifica a INTEGRIDADE REFERENCIAL na exclu-
		// s„o do registro.
		//
		// 1 - Chave de pesquisa
		// 2 - Alias de pesquisa
		// 3 - Ordem de pesquisa
		//------------------------------------------------------------------
		aCHKDEL := { {'TNN->TNN_MANDAT'    , "TNO", 1},;
		             {'TNN->TNN_MANDAT'    , "TNR", 1},;
		             {'TNN->TNN_MANDAT'    , "TNV", 1},;
		             {'TNN->TNN_MANDAT'    , "TNQ", 1}}
		
		If lUPDMDT35
			NGSX3ORDER("TNN_VTNULO","TNN","TNN_VOTOS")//Posiciona o campo "TNN_VTNULO" embaixo do campo "TNN_VOTOS". 
			NGSX3ORDER("TNN_VTBRAN","TNN","TNN_VTNULO")
		Endif
		
		//------------------------------
		// Endereca a funcao de BROWSE
		//------------------------------
		DbSelectArea("TNN")
		If lUpdMdt48 .And. !lSigaMdtPS
			Set Filter To  Empty(TNN->TNN_CODORI) 
		EndIf 
		DbSetOrder(1)
		mBrowse( 6, 1,22,75,"TNN")
	
	Endif
EndIf

//-----------------------------------------------
// Devolve variaveis armazenadas (NGRIGHTCLICK)
//-----------------------------------------------
NGRETURNPRM(aNGBEGINPRM)

Return .T.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635EXC ³ Autor ³ Denis Hyroshi de Souza  Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de exclusao                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
*/
Function MDT635EXC(cAlias,nReg,nOpcX)
Local aArea
Local cCodMand := TNN->TNN_MANDAT
Local cFilOld := cFilAnt
Local nIndTNW 
Local cSeekTNW
Local cCondTNW
Local lExtra := .T.

dbSelectArea("SX3")
dbSetOrder(1)
If DbSeek("TK8")
	lUpdExec := .T.
Else
	lUpdExec := .F.
EndIf

If lSigaMdtps
	nIndTNW  := 6  //TNW_FILIAL+TNW_CLIENT+TNW_LOJA+TNW_CODIGO+DTOS(TNW_DTINIC)+TNW_HRINIC
	cSeekTNW := xFilial("TNW")+cCliMdtps+cCodMand
	cCondTNW := "TNW->(TNW_FILIAL+TNW_CLIENT+TNW_LOJA+TNW_CODIGO)"
Else
	nIndTNW  := 4  //TNW_FILIAL+TNW_CODIGO+DTOS(TNW_DTINIC)+TNW_HRINIC
	cSeekTNW := xFilial("TNW")+cCodMand
	cCondTNW := "TNW->(TNW_FILIAL+TNW_CODIGO)"
Endif

bNGGRAVA := {|| CHKTA635() }

//Verifica se o mandato possui um mandato extra relacionado
aArea := TNN->(getArea())
dbSelectArea("TNN")
dbSetOrder(1)
dbGoTop()
While TNN->(!EoF()) .AND. lExtra
	If TNN->TNN_CODORI == M->TNN_MANDAT
		HELP(" ",1,"ERRO",,STR0070,2,1) //"Exclusão não permitida. Existe um mandato extra vinculado a este mandato."
		lExtra := .F.
	EndIf
	TNN->(dbSkip())
End
RestArea(aArea)
If lExtra
	If lUpdExec
		aArea := GetArea()
		dbSelectArea("TNW")
		dbSetOrder(nIndTNW)
		dbSeek(cSeekTNW)
		While !Eof() .and. cSeekTNW == &cCondTNW
		   RecLock("TNW",.f.)
		   dbDelete()
		   TNW->(MsUnLock())
			dbSkip()
		End	
		RestArea(aArea)
	Else
		If NGCAD01(cAlias,nReg,nOpcX) == 1
			aArea := GetArea()
			dbSelectArea("TNW")
			dbSetOrder(nIndTNW)
			dbSeek(cSeekTNW)
			While !Eof() .and. cSeekTNW == &cCondTNW
				RecLock("TNW",.f.)
			   dbDelete()
			   TNW->(MsUnLock())
				dbSkip()
			End	
			RestArea(aArea)
		Endif
	Endif
EndIf
bNGGRAVA := {}
cFilAnt  := cFilOld
Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CHKTA635 ³ Autor ³ Denis Hyroshi de Souza  Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao no momento da exclusao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
*/
Function CHKTA635()
Local lRet := .t.
Local aArea := GetArea()

If !Altera .and. !Inclui
	
	Dbselectarea("TNT")
	
	If lSigaMdtps
		
		Dbsetorder(3)  //TNT_FILIAL+TNT_CLIENT+TNT_LOJA+TNT_MANDAT+TNT_ACIDEN+TNT_CODPLA
		If Dbseek(xFilial("TNT")+cCliMdtps+M->TNN_MANDAT)
			lRet := .f.
			SX2->(DbSeek("TNT"))
			cError := AllTrim(sx2->x2_nome) + " (" + sx2->x2_chave + ")"
			HELP(" ",1,"MA10SC",,cError,5,1)
		End	
			
	Else
		
		Dbsetorder(1)  //TNT_FILIAL+TNT_ACIDEN+TNT_MANDAT+TNT_CODPLA
		Dbseek(xFilial("TNT"))
		While !eof() .and. xFilial("TNT") == TNT->TNT_FILIAL
			If M->TNN_MANDAT == TNT->TNT_MANDAT
				lRet := .f.
				SX2->(DbSeek("TNT"))
				cError := AllTrim(sx2->x2_nome) + " (" + sx2->x2_chave + ")"
				HELP(" ",1,"MA10SC",,cError,5,1)
				Exit
			Endif
			Dbskip()
		End	
		
	Endif
	
Endif
   
RestArea(aArea)
Return lRet
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT635INC³ Autor ³ Denis Hyroshi de Souza  Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de inclusao                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
*/
Function MDT635INC(cAlias,nRecno,nOpcao)
Local cFilOld := cFilAnt
Local aNaoF1    := {}, aNaoF2    := {}, aNaoF3     := {}
Local aNaoF4    := {}, aNaoFO    := {}, aTitles    := {}
Private lCpFil635
Private lUpdExec
PRIVATE lTipoTNN := If(Type("lTipoTNN") == "L",lTipoTNN,.T.)

dbSelectArea("SX3")
dbSetOrder(1)
If DbSeek("TK8")
	lUpdExec := .T.
Else
	lUpdExec := .F.
EndIf

If lUpdExec
	lCpFil635 := If(NGCADICBASE("TNN_FILPRE","A","TNN",.F.) .and. ;
							NGCADICBASE("TNN_FILSEC","A","TNN",.F.) .and. ;
							NGCADICBASE("TNN_FILPSE","A","TNN",.F.) .and. ;
							NGCADICBASE("TNN_FILSSE","A","TNN",.F.) , .t. , .f. )
Else
	lCpFil635 := If(NGCADICBASE("TNN_FILRE1","A","TNN",.F.) .and. ;
							NGCADICBASE("TNN_FILRE2","A","TNN",.F.) .and. ;
							NGCADICBASE("TNN_FILPRE","A","TNN",.F.) .and. ;
							NGCADICBASE("TNN_FILSEC","A","TNN",.F.) .and. ;
							NGCADICBASE("TNN_FILPSE","A","TNN",.F.) .and. ;
							NGCADICBASE("TNN_FILSSE","A","TNN",.F.) , .t. , .f. )
Endif

If !lTipoTNN                                                                                              
	M->TNN_DTINIC := cDataini
	M->TNN_DTTERM := cDatafim	
	M->TNN_CODORI := cMandatoOri 
	M->TNN_CC     := cTNNCC 
EndIf
If nOpcao == 3
	If lSigaMdtps
		If cPrograma == "MDTA111"
			If Len(aEventos[1]) == 9
				cCliMdtPs := aEventos[oList:nAt,7]+aEventos[oList:nAt,8]	
			Elseif Len(aEventos[1]) == 10
				cCliMdtPs := aEventos[oList:nAt,8]+aEventos[oList:nAt,9]	
			Endif
			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial("SA1")+cCliMdtps)
		Endif
	Endif
Endif

//Retira o campo de mandato extraordinário de tela (quando tela antiga)
If NGCADICBASE("TNN_CODORI","D","TNN",.F.)
	aChoice := NGCAMPNSX3("TNN",{"TNN_CODORI"})
EndIf

bNGGRAVA := {|| fA635Grv() }
nOpcCad := NGCAD01(cAlias,nRecno,nOpcao)
bNGGRAVA := {}

DbSelectArea("SX3")
DbSetOrder(1)
If DbSeek("TNN")
	While !Eof() .AND. AllTrim(SX3->X3_ARQUIVO) == "TNN" 
		// o campo TNN_CODORI não deve aparecer quando usuario estiver incluindo mandato original  
		If AllTrim(SX3->X3_CAMPO) == "TNN_CODORI" .And. lTipoTNN    
			AADD(aNaoF1,X3_CAMPO)
			AADD(aNaoF2,X3_CAMPO)
			AADD(aNaoF3,X3_CAMPO)
			AADD(aNaoF4,X3_CAMPO)
			AADD(aNaoFO,X3_CAMPO)
			DbSkip()
			Loop
		EndIf
		If Val(Alltrim(SX3->X3_FOLDER)) == 1
			AADD(aNaoF2,X3_CAMPO)
			AADD(aNaoF3,X3_CAMPO)
			AADD(aNaoF4,X3_CAMPO)
			AADD(aNaoFO,X3_CAMPO)
		Elseif Val(Alltrim(SX3->X3_FOLDER)) == 2
			AADD(aNaoF1,X3_CAMPO)
			AADD(aNaoF3,X3_CAMPO)			
			AADD(aNaoF4,X3_CAMPO)
			AADD(aNaoFO,X3_CAMPO)
		Elseif Val(Alltrim(SX3->X3_FOLDER)) == 3
			AADD(aNaoF1,X3_CAMPO)
			AADD(aNaoF2,X3_CAMPO)			
			AADD(aNaoF4,X3_CAMPO)
			AADD(aNaoFO,X3_CAMPO)
		Elseif Val(Alltrim(SX3->X3_FOLDER)) == 4
			AADD(aNaoF1,X3_CAMPO)
			AADD(aNaoF2,X3_CAMPO)			
			AADD(aNaoF3,X3_CAMPO)
			AADD(aNaoFO,X3_CAMPO)
		Else
			AADD(aNaoF1,X3_CAMPO)
			AADD(aNaoF2,X3_CAMPO)
			AADD(aNaoF3,X3_CAMPO)
			AADD(aNaoF4,X3_CAMPO)
		Endif
		DbSkip()
	End
Endif   
aChoiceF1 := NGCAMPNSX3("TNN",aNaoF1)
aChoiceF2 := NGCAMPNSX3("TNN",aNaoF2)
aChoiceF3 := NGCAMPNSX3("TNN",aNaoF3)
aChoiceF4 := NGCAMPNSX3("TNN",aNaoF4)
aChoiceFO := NGCAMPNSX3("TNN",aNaoFO) 
nDiasAntes := GetMv("MV_CIPADIA")

If nOpcCad == 1 .and. nOpcao == 3
	MDT635INCE()
Endif

If nOpcCad == 1
//Esta sendo chamado em 2 locais, pois possui uma validação se a TK8 existe, fazendo que entre em funções diferentes.
	If ExistBlock("MDTA6351")
		ExecBlock("MDTA6351",.F.,.F.)
	Endif
EndIf

cFilAnt := cFilOld
Return nOpcCad
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef  ³ Autor ³ Rafael Diogo Richter  ³ Data ³29/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Utilizacao de Menu Funcional.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local lMdtMin := If( SuperGetMv("MV_MDTMIN",.F.,"N") == "S", .t. , .f. )
Local lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )
Local aRotina
Local lUpdExec
Local lEleiExt := If(Type("lUpdMdt48") == "L", lUpdMdt48 , .F.)

dbSelectArea("SX3")
dbSetOrder(1)
If DbSeek("TK8")
	lUpdExec := .T.
Else
	lUpdExec := .F.
EndIf

If lUpdExec
	cFuncao   := "MDTA111TCD"
	cFuncExc  := cFuncao
	cFuncVis  := cFuncao
Else
	cFuncao   := "MDT635INC"
	cFuncExc  := "MDT635EXC"
	cFuncVis  := "NGCAD01"
Endif
						 
If lSigaMdtps
	aRotina := { { STR0001,   "AxPesqui"  , 0 , 1},;  //"Pesquisar"
	             { STR0002,    cFuncVis   , 0 , 2},;  //"Visualizar"
	             { STR0006,   "MDT635TNN" , 0 , 4} }  //"Mandatos"
Else
	aRotina :=	{ { STR0001,  "AxPesqui"  , 0 , 1},;   //"Pesquisar"
                  { STR0002,  cFuncao , 0 , 2},;   //"Visualizar"
                  { STR0003,  cFuncao , 0 , 3},;   //"Incluir"
                  { STR0004,  cFuncao , 0 , 4},;   //"Alterar"
                  { STR0005,  cFuncExc , 0 , 5, 3} } //"Excluir"
             
   If lEleiExt        
	 	AAdd( aRotina, { STR0058 , "Mdt635Ext", 0, 2 } )   //"Eleição extra."
   EndIf
	If lMdtMin
		aADD( aRotina , { STR0032, "MDT635AREA" , 0 , 4 } ) //"Áreas"
	Endif                  
	lPyme := Iif(Type("__lPyme") <> "U",__lPyme,.F.)
	If !lPyme
		AAdd( aRotina, { STR0037, "MsDocument", 0, 4 } )  //"Conhecimento"
	EndIf                  
Endif

Return aRotina                 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT635TNN  ³ Autor ³ Andre Perez Alvarez     ³ Data ³11/10/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta um browse com mandatos do cliente.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MDT635TNN()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³  SIGAMDT                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Function MDT635TNN()

Local aArea	:= GetArea()
Local oldROTINA := aCLONE(aROTINA)
Local oldCad := cCadastro
Local lMdtMin := If( SuperGetMv("MV_MDTMIN",.F.,"N") == "S", .t. , .f. )
Local lEleiExt := If(Type("lUpdMdt48") == "L", lUpdMdt48 , .F.)
cCliMdtPs := SA1->A1_COD+SA1->A1_LOJA

If lUpdExec
	cFuncao   := "MDTA111TCD"
	cFuncExc  := cFuncao
	cFuncVis  := cFuncao
Else
	cFuncao   := "MDT635INC"
	cFuncExc  := "MDT635EXC"
	cFuncVis  := "NGCAD01"
Endif

aRotina :=	{ { STR0001,  "AxPesqui"  , 0 , 1},;    //"Pesquisar"
              { STR0002,  cFuncao , 0 , 2},;    //"Visualizar"
              { STR0003,  cFuncao , 0 , 3},;    //"Incluir"
              { STR0004,  cFuncao , 0 , 4},;    //"Alterar"
              { STR0005,  cFuncExc , 0 , 5, 3} } //"Excluir"
If lEleiExt                
 	AAdd( aRotina, { STR0058 , "Mdt635Ext", 0, 2 } )   //"Eleição extra."
EndIf

If lMdtMin
	aADD( aRotina , { STR0032, "MDT635AREA" , 0 , 4 } ) //"Áreas"
Endif                   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := OemtoAnsi(STR0006) //"Mandatos"
PRIVATE aCHKDEL := {}, bNGGRAVA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³aCHKDEL array que verifica a INTEGRIDADE REFERENCIAL na exclu-³
//³s„o do registro.                                              ³
//³                                                              ³
//³1 - Chave de pesquisa                                         ³
//³2 - Alias de pesquisa                                         ³
//³3 - Ordem de pesquisa                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCHKDEL := { {'TNN->TNN_CLIENT+TNN->TNN_LOJAC+TNN->TNN_MANDAT'    , "TNO", 3},;
             {'TNN->TNN_CLIENT+TNN->TNN_LOJAC+TNN->TNN_MANDAT'    , "TNR", 2},;
             {'TNN->TNN_CLIENT+TNN->TNN_LOJAC+TNN->TNN_MANDAT'    , "TNV", 2},;
             {'TNN->TNN_CLIENT+TNN->TNN_LOJAC+TNN->TNN_MANDAT'    , "TNQ", 3},;
             {'TNN->TNN_CLIENT+TNN->TNN_LOJAC+TNN->TNN_MANDAT'    , "TNT", 3} }             

aCHOICE := {}
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("TNN")
While !Eof() .and. SX3->X3_ARQUIVO == "TNN"
    If SX3->X3_CAMPO != "TNN_CLIENT" .AND. SX3->X3_CAMPO != "TNN_LOJA" .AND. SX3->X3_CAMPO != "TNN_FILIAL" .And. ;
    	SX3->X3_CAMPO != "TNN_CODORI" //Desconsidera o campo mandato de origem para aparecer em tela
    	AADD(aCHOICE, SX3->X3_CAMPO)
	Endif
	dbSkip()
End	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TNN")
If lUpdMdt48
	Set Filter To TNN->(TNN_CLIENT+TNN_LOJAC) == cCliMdtps  .And. Empty(TNN->TNN_CODORI)
Else
Set Filter To TNN->(TNN_CLIENT+TNN_LOJAC) == cCliMdtps
EndIf  
DbSetOrder(1)
mBrowse( 6, 1,22,75,"TNN")

DbSelectArea("TNN")
Set Filter To

aROTINA := aCLONE(oldROTINA)
RestArea(aArea)
cCadastro := oldCad

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635LOK ³ Autor ³ Denis Hyroshi de Souza  Data ³11/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao da Linha                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MDT635LOK()

Local xx := 0, nX
Local nPos1 := aScan( aHEADER, { |x| Trim( Upper(x[2]) ) == "TLJ_CC"})
Local nPos2 := aScan( aHEADER, { |x| Trim( Upper(x[2]) ) == "TLJ_AREA"})

If acols[n][len(Acols[n])]
	Return .t.
Endif

For nX := 1 to Len(aCOLS)
	If nx <> n
		If aCOLS[nX][nPos1] == aCOLS[n][nPos1] .and. ;
			aCOLS[nX][nPos2] == aCOLS[n][nPos2] .and. ;
			!acols[nX][len(Acols[nX])]

	       	 xx++
		Endif
	EndIf    
Next

If xx > 0
   Help(" ",1,"JAEXISTINF")
   Return .F.
Endif

Return .t.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635TOK ³ Autor ³ Denis Hyroshi de Souza  Data ³11/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao da getdados                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MDT635TOK()
/*
Local xx := 0, nX
Local nPos1 := aScan( aHEADER, { |x| Trim( Upper(x[2]) ) == "TLJ_CC"})
Local nPos2 := aScan( aHEADER, { |x| Trim( Upper(x[2]) ) == "TLJ_AREA"})

If acols[n][len(Acols[n])]
	Return .t.
Endif

For nX := 1 to Len(aCOLS)
	If !acols[nX][len(Acols[nX])]
		If Empty(aCOLS[nX][nPos1])
			MsgInfo("Campo Centro de Custo é Obrigatório. Linha: "+Alltrim(Str(nX,9)),"Atenção")
			Return .f.
		Endif
		If Empty(aCOLS[nX][nPos2])
			MsgInfo("Campo Área CIPA é Obrigatório. Linha: "+Alltrim(Str(nX,9)),"Atenção")
			Return .f.
		Endif
	Endif
Next
*/
Return .t.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635AREA³ Autor ³ Denis Hyroshi de Souza  Data ³11/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastramento das Areas da CIPA                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MDT635AREA(cAlias,nRecno,nOpcss)

LOCAL LVar01:=1,nLinhas:=0,bCampo,cSaveMenuh,nCnt
LOCAL GetList:={},nSavRec
LOCAL aArea := GetArea()
LOCAL oDlg, oGet, i, oPanel
nSavRec := RecNo()
PRIVATE aCOLS
Private aSize := MsAdvSize(,.f.,100), aObjects := {}

Aadd(aObjects,{10,10,.t.,.t.})
Aadd(aObjects,{050,050,.t.,.t.})
aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],0,0}
aPosObj := MsObjSize(aInfo, aObjects,.t.)

PRIVATE cAliasCC := "CTT"
PRIVATE cFilCC   := "CTT->CTT_FILIAL"
PRIVATE cCodCC   := "CTT->CTT_CUSTO"
PRIVATE cDesCC   := "CTT->CTT_DESC01"

nOpcx := 4

If Alltrim(GETMV("MV_MCONTAB")) != "CTB"
	cAliasCC := "SI3"
	cFilCC   := "SI3->I3_FILIAL"
	cCodCC   := "SI3->I3_CUSTO"
	cDesCC   := "SI3->I3_DESC"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe algum dado no arquivo                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TNN")
dbSetOrder(1)
For i := 1 TO FCount()
    x   := "m->" + FieldName(i)
    &x. := FieldGet(i)
Next i

nCnt := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aTELA[0][0],aGETS[0],aHeader[0],nUsado:=0
bHotArea := {|| HotAreas(12, 2,20,74,nUsado)}
bCampo := {|nCPO| Field(nCPO) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o cabecalho                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea(cAliasCC)
dbSetOrder(1)
dbSeek(xFilial(cAliasCC))
While !Eof() .and. xFilial(cAliasCC) == &(cFilCC)

	dbSelectArea("TLJ")
	dbSetOrder(1)
	If !dbSeek(xFilial("TLJ") + TNN->TNN_MANDAT + &(cCodCC))
		RecLock("TLJ",.t.)
		TLJ->TLJ_FILIAL := xFilial("TLJ")
		TLJ->TLJ_MANDAT := TNN->TNN_MANDAT
		TLJ->TLJ_CC     := &(cCodCC)
		TLJ->(MsUnLock())
	Endif
	
	nCnt ++

	dbSelectArea(cAliasCC)	
	dbSkip()
End

If nCnt == 0
	MsgInfo(STR0033+; //"Não será possível cadastrar as áreas que serão representadas na CIPA, "
			STR0034,STR0035) //"pois não existe Centro de Custo cadatrado."###"Atenção"
	RestArea(aArea)
	Return
Endif

dbSelectArea("SX3")
dbSeek("TLJ")
While !EOF() .And. x3_arquivo == "TLJ"
	If X3USO(x3_usado) .And. cNivel >= x3_nivel .And.;
		Trim(x3_campo) != "TLJ_MANDAT"

		nUsado++
		AADD(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			" ", x3_tipo, x3_arquivo, x3_context } )
	Endif
	dbSkip()
End

aCols:=Array(nCnt,nUsado+1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona ponteiro do arquivo cabeca e inicializa variaveis  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nCnt := 0

dbSelectArea(cAliasCC)
dbSetOrder(1)
dbSeek(xFilial(cAliasCC))
While !Eof() .and. xFilial(cAliasCC) == &(cFilCC)

	aAreaCTT := (cAliasCC)->(GetArea())

	dbSelectArea("TLJ")
	dbSetOrder(1)
	If dbSeek(xFilial("TLJ") + TNN->TNN_MANDAT + &(cCodCC))
	
		nCnt++
		nUsado:=0
		dbSelectArea("SX3")
		dbSeek("TLJ")
		While !EOF() .And. x3_arquivo == "TLJ"
			IF X3USO(x3_usado) .AND. cNivel >= x3_nivel .And.;
				Trim(x3_campo) != "TLJ_MANDAT"
	
				nUsado++
				If x3_context # "V"
					aCOLS[nCnt][nUsado] := &("TLJ" + "->" + x3_campo)
				ElseIf x3_context == "V"
					If Trim(x3_campo) == "TLJ_NOMECC"
						aCOLS[nCnt][nUsado] := NGSeek(cAliasCC,TLJ->TLJ_CC,1,cDesCC)
					ElseIf Trim(x3_campo) == "TLJ_NOAREA"
						aCOLS[nCnt][nUsado] := NGSeek(cAliasCC,TLJ->TLJ_AREA,1,cDesCC)
					Else
						aCOLS[nCnt][nUsado] := CriaVar(Alltrim(x3_campo))
					Endif
				Endif
			Endif
			dbSelectArea("SX3")
			dbSkip()
		End
	
		aCOLS[nCnt][nUsado+1] := .F.
    Endif

    RestArea(aAreaCTT)

	dbSelectArea(cAliasCC)
	dbSkip()
End

//Tela
	nOpca := 0
	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL
	
	@ 020,020 MSPANEL oPanel OF oDlg

	@ 12,08 SAY OemtoAnsi(STR0006) of oPanel Pixel //"Mandato"
	@ 12,35 MSGET TNN->TNN_MANDAT SIZE 20,09 WHEN .F. of oPanel Pixel
	@ 12,72 SAY OemToAnsi(STR0036) of oPanel Pixel //"Descricao"
	@ 12,99 MSGET TNN->TNN_DESCRI SIZE 150,09 WHEN .F. of oPanel Pixel

	dbSelectArea("TLJ")

	oGet := MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"MDT635LOK()","MDT635TOK()","",.F.,,,,3000,,,,"AllwaysTrue")

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,if(oGet:TudoOk(),oDlg:End(),nOpca := 0)},{||oDlg:End(),nOpca := 0},;
                  AlignObject(oDlg,{oPanel,oGet:oBrowse},1,,{80}))

	If nOpcA == 1
		Begin Transaction
			lGravaOk := MDT635GRAV()
			If lGravaOk
				//Processa Gatilhos
				EvalTrigger()
			EndIf
		End Transaction
	Endif

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635GRAV³ Autor ³ Denis Hyroshi de Souza  Data ³11/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava as areas da CIPA para mineradoras                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MDT635GRAV()

Local xInd
Local nPos1 := aScan( aHEADER, { |x| Trim( Upper(x[2]) ) == "TLJ_CC"})
Local nPos2 := aScan( aHEADER, { |x| Trim( Upper(x[2]) ) == "TLJ_AREA"})

For xInd := 1 To Len(aCols)

	dbSelectArea("TLJ")
	dbSetOrder(1)
	lIncTLJ := !dbSeek(xFilial("TLJ") + TNN->TNN_MANDAT + aCols[xInd,nPos1] )

	RecLock("TLJ",lIncTLJ)
	TLJ->TLJ_FILIAL := xFilial("TLJ")
	TLJ->TLJ_MANDAT := TNN->TNN_MANDAT
	TLJ->TLJ_CC     := aCols[xInd,nPos1]
	TLJ->TLJ_AREA   := aCols[xInd,nPos2]
	TLJ->(MsUnLock())

Next xInd

Return .t.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635GRAV³ Autor ³ Denis Hyroshi de Souza  Data ³11/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava as areas da CIPA para mineradoras                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MDT635VLCC(cTLJ_CC, nTipoVld)

Local aArea := GetArea()

If Empty(cTLJ_CC)
	If nTipoVld == 1
		nPos1 := aScan( aHEADER, { |x| Trim( Upper(x[2]) ) == "TLJ_NOMECC"})
		aCols[n,nPos1] := Space( Len(aCols[n,nPos1]) )
	Else
		nPos1 := aScan( aHEADER, { |x| Trim( Upper(x[2]) ) == "TLJ_NOAREA"})
		aCols[n,nPos1] := Space( Len(aCols[n,nPos1]) )
	Endif
	Return .t.
Endif

lRet := ExistCpo(cAliasCC,cTLJ_CC)

If lRet
	dbSelectArea(cAliasCC)
	dbSetOrder(1)
	dbSeek(xFilial(cAliasCC)+cTLJ_CC)
	If nTipoVld == 1
		nPos1 := aScan( aHEADER, { |x| Trim( Upper(x[2]) ) == "TLJ_NOMECC"})
		aCols[n,nPos1] := &(cDesCC)
	Else
		nPos1 := aScan( aHEADER, { |x| Trim( Upper(x[2]) ) == "TLJ_NOAREA"})
		aCols[n,nPos1] := &(cDesCC)
	Endif
Endif

RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635WHFL³ Autor ³ Denis Hyroshi de Souza  Data ³11/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ When dos campos relacionados a tabela de funcionarios (SRA)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MDT635WHFL(nTipo)
Local cVarCpo := Alltrim(ReadVar())
Local	nFILRE  := aScan( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_FILRE"})

dbSelectArea("SX3")
dbSetOrder(1)
If DbSeek("TK8")
	lUpdExec := .T.
Else
	lUpdExec := .F.
EndIf

If lUpdExec
	If cVarCpo == "M->TK8_MATRE"
		If Type("aCols[n][nFILRE]") == "C"
			If !Empty(aCols[n][nFILRE])
				cFilAnt := aCols[n][nFILRE]
			Endif
		Endif
	ElseIf cVarCpo == "M->TNN_PRESID"
		If Type("M->TNN_FILPRE") == "C"
			If !Empty(M->TNN_FILPRE)
				cFilAnt := M->TNN_FILPRE
			Endif
		Endif
	ElseIf cVarCpo == "M->TNN_SECRET"
		If Type("M->TNN_FILSEC") == "C"
			If !Empty(M->TNN_FILSEC)
				cFilAnt := M->TNN_FILSEC
			Endif
		Endif
	ElseIf cVarCpo == "M->TNN_PRESES"
		If Type("M->TNN_FILPSE") == "C"
			If !Empty(M->TNN_FILPSE)
				cFilAnt := M->TNN_FILPSE
			Endif
		Endif
	ElseIf cVarCpo == "M->TNN_SECSES"
		If Type("M->TNN_FILSSE") == "C"
			If !Empty(M->TNN_FILSSE)
				cFilAnt := M->TNN_FILSSE
			Endif
		Endif
	Endif
Else
	If cVarCpo == "M->TNN_MATRE1"
		If Type("M->TNN_FILRE1") == "C"
			If !Empty(M->TNN_FILRE1)
				cFilAnt := M->TNN_FILRE1
			Endif
		Endif
	ElseIf cVarCpo == "M->TNN_MATRE2"
		If Type("M->TNN_FILRE2") == "C"
			If !Empty(M->TNN_FILRE2)
				cFilAnt := M->TNN_FILRE2
			Endif
		Endif
	ElseIf cVarCpo == "M->TNN_PRESID"
		If Type("M->TNN_FILPRE") == "C"
			If !Empty(M->TNN_FILPRE)
				cFilAnt := M->TNN_FILPRE
			Endif
		Endif
	ElseIf cVarCpo == "M->TNN_SECRET"
		If Type("M->TNN_FILSEC") == "C"
			If !Empty(M->TNN_FILSEC)
				cFilAnt := M->TNN_FILSEC
			Endif
		Endif
	ElseIf cVarCpo == "M->TNN_PRESES"
		If Type("M->TNN_FILPSE") == "C"
			If !Empty(M->TNN_FILPSE)
				cFilAnt := M->TNN_FILPSE
			Endif
		Endif
	ElseIf cVarCpo == "M->TNN_SECSES"
		If Type("M->TNN_FILSSE") == "C"
			If !Empty(M->TNN_FILSSE)
				cFilAnt := M->TNN_FILSSE
			Endif
		Endif
	Endif
Endif

Return .t.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635FLVL³ Autor ³ Denis Hyroshi de Souza  Data ³11/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida filial dos campos relacionados a tabela SRA         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MDT635FLVL(nTipo)
Local aArea    := GetArea()
Local aAreaSM0 := SM0->(GetArea())
Local lRet     := .T.
Local cFilTmp  := ""

If nTipo == 1
	cFilTmp := M->TNN_FILRE1
ElseIf nTipo == 2
	cFilTmp := M->TNN_FILRE2
ElseIf nTipo == 3
	cFilTmp := M->TNN_FILPRE
ElseIf nTipo == 4
	cFilTmp := M->TNN_FILSEC
ElseIf nTipo == 5
	cFilTmp := M->TNN_FILPSE
ElseIf nTipo == 6
	cFilTmp := M->TNN_FILSSE
Endif

dbSelectArea("SM0")
IF !dbSeek(cEmpAnt+cFilTmp)
	Help(" ",1,"REGNOIS")
	lRet := .F.
EndIF

If lRet
	cMatTmp := " "
	If nTipo == 1
		cMatTmp := "M->TNN_MATRE1"
	ElseIf nTipo == 2
		cMatTmp := "M->TNN_MATRE2"
	ElseIf nTipo == 3
		cMatTmp := "M->TNN_PRESID"
	ElseIf nTipo == 4
		cMatTmp := "M->TNN_SECRET"
	ElseIf nTipo == 5
		cMatTmp := "M->TNN_PRESES"
	ElseIf nTipo == 6
		cMatTmp := "M->TNN_SECSES"
	Endif

    dbSelectArea("SRA")
	dbSetOrder(01)
	If !dbSeek(xFilial("SRA",cFilTmp)+ &(cMatTmp) )
		If !Empty(cMatTmp)
			&(cMatTmp) := Space( Len(SRA->RA_MAT) )
		Endif
	Endif
Endif

RestArea(aAreaSM0)
RestArea(aArea)
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635FLVL³ Autor ³ Denis Hyroshi de Souza  Data ³11/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida filial dos campos relacionados a tabela SRA         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MDT635VMAT(nTipo)
Local aOldAli  := Alias()
Local lRet     := .T.
Local cMatTmp  := ""
Local cFilTmp  := ""

If nTipo == 1
	cMatTmp := M->TNN_MATRE1
	cFilTmp := "M->TNN_FILRE1"
ElseIf nTipo == 2
	cMatTmp := M->TNN_MATRE2
	cFilTmp := "M->TNN_FILRE2"
ElseIf nTipo == 3
	cMatTmp := M->TNN_PRESID
	cFilTmp := "M->TNN_FILPRE"
ElseIf nTipo == 4
	cMatTmp := M->TNN_SECRET
	cFilTmp := "M->TNN_FILSEC"
ElseIf nTipo == 5
	cMatTmp := M->TNN_PRESES
	cFilTmp := "M->TNN_FILPSE"
ElseIf nTipo == 6
	cMatTmp := M->TNN_SECSES
	cFilTmp := "M->TNN_FILSSE"
Endif

If !Empty(cMatTmp)
	If !ExCpoMDT("SRA",cMatTmp)
		lRet := .F.
	Endif
Endif

If lRet
	If !Empty(cMatTmp)
		&(cFilTmp) := cFilAnt
		dbSelectArea("SRA")
		dbSetOrder(1)
		dbSeek(xFilial("SRA")+cMatTmp)
		If nTipo ==5
			M->TNN_NOMPRE:=SRA->RA_NOME
		Endif
		If nTipo ==6
			M->TNN_NOMSEC:=SRA->RA_NOME
		Endif
	Else
		&(cFilTmp) := Space( Len(SRA->RA_FILIAL) )
	Endif
Endif

dbSelectArea(aOldAli)
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635FLVL³ Autor ³ Denis Hyroshi de Souza  Data ³11/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida filial dos campos relacionados a tabela SRA         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function fA635Grv()
Local cTmp := Space( Len( SRA->RA_FILIAL ) )
If lCpFil635
   If !lUpdExec
		If !Empty(M->TNN_FILRE1) .and. Empty(M->TNN_MATRE1)
			M->TNN_FILRE1 := cTmp
		Endif
		If !Empty(M->TNN_FILRE2) .and. Empty(M->TNN_MATRE2)
			M->TNN_FILRE2 := cTmp
		Endif
	Endif
	If !Empty(M->TNN_FILPRE) .and. Empty(M->TNN_PRESID)
		M->TNN_FILPRE := cTmp
	Endif
	If !Empty(M->TNN_FILSEC) .and. Empty(M->TNN_SECRET)
		M->TNN_FILSEC := cTmp
	Endif
	If !Empty(M->TNN_FILPSE) .and. Empty(M->TNN_PRESES)
		M->TNN_FILPSE := cTmp
	Endif
	If !Empty(M->TNN_FILSSE) .and. Empty(M->TNN_SECSES)
		M->TNN_FILSSE := cTmp
	Endif
Endif    
If IsInCallStack('Mdt635Ext')
	If Empty(M->TNN_ELEICA)
		MsgInfo(STR0043)
		Return .F.
	EndIf
EndIf
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MDTA111   ºAutor  ³Microsiga           º Data ³  09/15/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria tela de cadastro de Mandatos                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDTA111TCD(cAliasX,nRecnoX,nOpcx)
Local aChoiceF1 := {}, aChoiceF2 := {}, aChoiceF3  := {}
Local aChoiceF4 := {}, aChoiceFO := {}, aPages     := {} 
Local aNaoF1    := {}, aNaoF2    := {}, aNaoF3     := {}
Local aNaoF4    := {}, aNaoFO    := {}, aTitles    := {}
Local oDlg, oFolder, oCodVar
Local cFilOld := cFilAnt
Local lTk8Tippar := NGCADICBASE("TK8_TIPPAR","D","TK8",.F.) .And. NGRetOrdem( "TK8", "TK8_FILIAL+TK8_TIPPAR+TK8_MANDAT+TK8_FILRE+TK8_MATRE+TK8_NOMPAR" ) > 0 //Verifica se existe o campo "TK8_TIPPAR" na base.
Local aArea := GetArea()  

Private aSvATelaF1 := {}
Private aSvATelaF2 := {}
Private aSvATelaF3 := {}
Private aSvATelaF4 := {}
Private aSvATelaF5 := {}
Private aTela 		 := {}
Private aGets 		 := {}
Private aSVHEADER	 := {}
Private aSVCOLS    := {}
Private aRotina 	 := {}
Private lGETD		 := .T.
Private lFO			 := .F.
Private oGET
Private lInclui    := If((nOpcx == 3),.T.,.F.)
Private nTIPPAR:= 0
PRIVATE lTipoTNN := If(Type("lTipoTNN") == "L",lTipoTNN,.T.)

If nOpcx != 3
	dbSelectArea("TNN")
	dbGoTo(nRecnoX)
Endif
nRecno := TNN->(Recno())

dbSelectArea("TNN")
dbSetOrder(1)
RegToMemory("TNN",lInclui)

DbSelectArea("SX3")
DbSetOrder(1)
If DbSeek("TNN")
	While !Eof() .AND. AllTrim(SX3->X3_ARQUIVO) == "TNN"
		// o campo TNN_CODORI não deve aparecer quando usuario estiver incluindo mandato original  
	   	If AllTrim(SX3->X3_CAMPO) == "TNN_CODORI" .And. lTipoTNN    
			AADD(aNaoF1,X3_CAMPO)
			AADD(aNaoF2,X3_CAMPO)
			AADD(aNaoF3,X3_CAMPO)
			AADD(aNaoF4,X3_CAMPO)
			AADD(aNaoFO,X3_CAMPO)
			DbSkip()
			Loop
		EndIf           
		//
		If Val(Alltrim(SX3->X3_FOLDER)) == 1
			AADD(aNaoF2,X3_CAMPO)
			AADD(aNaoF3,X3_CAMPO)
			AADD(aNaoF4,X3_CAMPO)
			AADD(aNaoFO,X3_CAMPO)
		Elseif Val(Alltrim(SX3->X3_FOLDER)) == 2
			AADD(aNaoF1,X3_CAMPO)
			AADD(aNaoF3,X3_CAMPO)			
			AADD(aNaoF4,X3_CAMPO)
			AADD(aNaoFO,X3_CAMPO)
		Elseif Val(Alltrim(SX3->X3_FOLDER)) == 3
			AADD(aNaoF1,X3_CAMPO)
			AADD(aNaoF2,X3_CAMPO)			
			AADD(aNaoF4,X3_CAMPO)
			AADD(aNaoFO,X3_CAMPO)
		Elseif Val(Alltrim(SX3->X3_FOLDER)) == 4
			AADD(aNaoF1,X3_CAMPO)
			AADD(aNaoF2,X3_CAMPO)			
			AADD(aNaoF3,X3_CAMPO)
			AADD(aNaoFO,X3_CAMPO)
		Else
			AADD(aNaoF1,X3_CAMPO)
			AADD(aNaoF2,X3_CAMPO)
			AADD(aNaoF3,X3_CAMPO)
			AADD(aNaoF4,X3_CAMPO)
		Endif
		DbSkip()
	End
Endif

aChoiceF1 := NGCAMPNSX3("TNN",aNaoF1)
aChoiceF2 := NGCAMPNSX3("TNN",aNaoF2)
aChoiceF3 := NGCAMPNSX3("TNN",aNaoF3)
aChoiceF4 := NGCAMPNSX3("TNN",aNaoF4)
aChoiceFO := NGCAMPNSX3("TNN",aNaoFO)

//Retira os campos de usuário, apenas deixa os habilitados
aAdd( aChoiceF1 , "NOUSER" )
aAdd( aChoiceF2 , "NOUSER" )
aAdd( aChoiceF3 , "NOUSER" )
aAdd( aChoiceF4 , "NOUSER" )
If Len( aChoiceFO ) > 0
	aAdd( aChoiceFO , "NOUSER" )
EndIf

//Tamanho da tela
Private aAC := {"Titulo 1","Titulo 2"},aCRA:= {"Titulo 3","Titulo 4","Titulo 5"} //"Abandona"###"Confirma"###"Confirma"###"Redigita"###"Abandona"
Private aHeader[0],Continua,nUsado:=0
Private aSize := MsAdvSize(,.f.,430), aObjects := {}
Aadd(aObjects,{200,200,.t.,.f.})
aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],0,0}
aPosObj := MsObjSize(aInfo, aObjects,.t.)

Aadd(aTitles,OemToAnsi(STR0006)) //"Mandato"
Aadd(aTitles,OemToAnsi(STR0060)) //"Comissão Eleitoral"
Aadd(aTitles,OemToAnsi(STR0061)) //"Eleição"
Aadd(aTitles,OemToAnsi(STR0062)) //"Sessão de Instalação e Posse"
Aadd(aPages,"Header 1")
Aadd(aPages,"Header 2")
Aadd(aPages,"Header 3")
Aadd(aPages,"Header 4")
If !Empty(aChoiceFO)
Aadd(aTitles,OemToAnsi("Outros")) //"Outros"
Aadd(aPages,"Header 5")
Endif
nControl := 4

aRotina := {{STR0001, "AxPesqui", 0, 1},;//"Pesquisar"
                    {STR0002, "AxVisual", 0, 2},;//"Visualizar"
                    {STR0003, "AxInclui", 0, 3},;//"Incluir"
                    {STR0004, "AxAltera", 0, 4},;//"Alterar"
                    {STR0005, "AxDeleta", 0, 5}}//"Excluir"


nOpca:=0
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0063) From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL//"Cadastro de Mandatos"

//-----------------------------------------------
//- Folders                                     -    
//-----------------------------------------------
oFolder := TFolder():New(1,0,aTitles,aPages,oDlg,,,,.f.,.f.,aSize[3],aSize[4],)
oFolder:Align := CONTROL_ALIGN_ALLCLIENT  
//-----------------------------------------------
//- Folder 1 - Mandato                          -  
//-----------------------------------------------
If !Empty(aChoiceF1)
	oFolder:aDialogs[1]:oFont := oDlg:oFont
	oEnc01   := MsMGet():New("TNN",nRecno,nOpcx,,,,aChoiceF1,{13,0,89,500},,,,,,oFolder:aDialogs[1],,,.f.,"aSvATelaF1",.T.)
	oEnc01:oBox:Align := CONTROL_ALIGN_ALLCLIENT
	aSvATelaF1 := aClone(aTela)
	aSvAGetsF1 := aClone(aGets) 
Endif   
If !lTipoTNN
  // Mandato 	M->TNN_MANDAT := cMandatoOri                                                                  
	M->TNN_DTINIC := cDataini
	M->TNN_DTTERM := cDatafim	
	M->TNN_CODORI := cMandatoOri 
  //	M->TNN_DESCRI := cTNNDescri
	M->TNN_CC     := cTNNCC
EndIf
//-----------------------------------------------
//- Folder 2 - Comissao Eleitoral               -                                       								
//-----------------------------------------------
aHeader 	 := {}
aCols   	 := {}
aNoFields := {}

DbSelectArea("TK8")   
DbSeTOrder(1)
cGetWhlFon := "TK8->TK8_FILIAL == '"+xFilial("TK8")+"' .AND. TK8->TK8_MANDAT == '"+TNN->TNN_MANDAT+"'"
FillGetDados( nOpcx, "TK8", 1, "TNN->TNN_MANDAT", {|| }, {|| .T.},aNoFields,,,,{|| NGMontaAcols("TK8", TNN->TNN_MANDAT,cGetWhlFon)})

nTK8 := Len(aCols)

DbSelectArea("TK8")
dbGoTop()
Dbgobottom()
If Empty(aCOLS) .OR. nOpcx == 3
	PutFileInEof("TK8")
   aCOLS := BLANKGETD(aHEADER)
EndIf   
nTK8FILIAL    := aSCAN(aHEADER,{|x| Trim(Upper(x[2])) == "TK8_FILIAL"})
nTK8MATRE     := aSCAN(aHEADER,{|x| Trim(Upper(x[2])) == "TK8_MATRE"})
nTK8NOMRE     := aSCAN(aHEADER,{|x| Trim(Upper(x[2])) == "TK8_NOMRE"})
nFILRE		  := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_FILRE"})
aSVHEADER     := aCLONE(aHEADER)
aSVCOLS   	  := aCLONE(aCOLS)
n             := Len(aCOLS)
oGET := MSGETDADOS():New(0,0,135,315,nOpcx,"MDTA635LIN() .and. PutFileInEof( 'TK8' )","AllwaysTrue()","",lGETD,,,,300,,,,,oFOLDER:aDIALOGS[2])
oGET:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oGET:oBROWSE:Default()	
oGET:oBROWSE:REFRESH()
	
//-----------------------------------------------
//- Folder 3 - Eleicao                          - 
//-----------------------------------------------
If !Empty(aChoiceF3)
	aTela := {}
	aGets := {}
	oFolder:aDialogs[3]:oFont := oDlg:oFont
	oEnc03   := MsMGet():New("TNN",nRecno,nOpcx,,,,aChoiceF3,{13,0,89,500},,,,,,oFolder:aDialogs[3],,,.f.,"aSvATelaF3",.T.)
	oEnc03:oBox:Align := CONTROL_ALIGN_ALLCLIENT
	aSvATelaF3 := aClone(aTela)
	aSvAGetsF3 := aClone(aGets) 
Endif

//-----------------------------------------------
//- Folder 4 - Instalacao e Posse               - 
//-----------------------------------------------
If !Empty(aChoiceF4)
	aTela := {}
	aGets := {}
	oFolder:aDialogs[4]:oFont := oDlg:oFont
	oEnc04   := MsMGet():New("TNN",nRecno,nOpcx,,,,aChoiceF4,{13,0,89,500},,,,,,oFolder:aDialogs[4],,,.f.,"aSvATelaF4",.T.)
	oEnc04:oBox:Align := CONTROL_ALIGN_ALLCLIENT
	aSvATelaF4 := aClone(aTela)
	aSvAGetsF4 := aClone(aGets)
Endif

//-----------------------------------------------
//- Folder 5 - Outros                           - 
//-----------------------------------------------
If !Empty(aChoiceFO)
	lFO := .T.
	aTela := {}
	aGets := {}
	oFolder:aDialogs[5]:oFont := oDlg:oFont
	oEnc05   := MsMGet():New("TNN",nRecno,nOpcx,,,,aChoiceFO,{13,0,89,500},,,,,,oFolder:aDialogs[5],,,.f.,"aSvATelaF5",.T.)
	oEnc05:oBox:Align := CONTROL_ALIGN_ALLCLIENT
	aSvATelaFO := aClone(aTela)
	aSvAGetsFO := aClone(aGets)
Endif
dbSelectArea("TK8")
dbGoTop()
//PutFileInEof("TK8")
If nOpcx == 5
	Activate MsDialog oDlg On Init EnchoiceBar(oDlg,{||nOpca := 1,If(oGET:TudoOK(),If(!A635DELOK(),nOpca := 0, oDlg:End()),nOpca := 0)},{||oDlg:End()}) CENTERED
Else
	Activate MsDialog oDlg On Init EnchoiceBar(oDlg,{||nOpca := 1,If(oGET:TudoOK(),If(!A111TUDOOK(),nOpca := 0, oDlg:End()),nOpca := 0)},{||oDlg:End()}) CENTERED
EndIf

cFilAnt := cFilOld

If nOpca == 1
	A635GRAVA(cAliasX,nRecnoX,nOpcx)
	
	//Esta sendo chamado em 2 locais, pois possui uma validação se a TK8 existe, fazendo que entre em funções diferentes.
	If ExistBlock("MDTA6351")
		ExecBlock("MDTA6351",.F.,.F.)
	Endif

Endif

RestArea(aArea)

Return nOpca

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A635DELOK	 ³Autor ³ Rodrigo Soledade      ³ Data ³ 27/05/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exclusao de registro										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA635                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A635DELOK()

Local nIndTN0 := 1
Local nIndTNR := 1
Local nIndTNV := 1
Local nIndTNQ := 1   
lOCAL cTemp := ""
Local lRet := .T.
Local aAreaTNN := {}

If lSigaMdtps
	cTemp := cClimdtps
	nIndTN0 := 4
	nIndTNR := 2
	nIndTNV := 4
	nIndTNQ := 8
Endif

//Riscos
dbSelectArea("TNO")
dbSetOrder(nIndTN0)
If dbSeek(xFilial("TNO")+cTemp+M->TNN_MANDAT) .AND. lRet
	SX2->(DbSeek("TNO"))
	cError := AllTrim(sx2->x2_nome) + " (" + sx2->x2_chave + ")"
	HELP(" ",1,"NGINTMOD",,cError,5,1)	
	lRet := .F.
Endif 

dbSelectArea("TNR")
dbSetOrder(nIndTNR)
If dbSeek(xFilial("TNR")+cTemp+M->TNN_MANDAT) .AND. lRet
	SX2->(DbSeek("TNR"))
	cError := AllTrim(sx2->x2_nome) + " (" + sx2->x2_chave + ")"
	HELP(" ",1,"NGINTMOD",,cError,5,1)	
	lRet := .F.
Endif

dbSelectArea("TNV")
dbSetOrder(nIndTNV)
If dbSeek(xFilial("TNV")+cTemp+M->TNN_MANDAT) .AND. lRet
	SX2->(DbSeek("TNV"))
	cError := AllTrim(sx2->x2_nome) + " (" + sx2->x2_chave + ")"
	HELP(" ",1,"NGINTMOD",,cError,5,1)	
	lRet := .F.
Endif   

dbSelectArea("TNQ")
dbSetOrder(nIndTNQ)
If dbSeek(xFilial("TNQ")+cTemp+M->TNN_MANDAT) .AND. lRet
	SX2->(DbSeek("TNQ"))
	cError := AllTrim(sx2->x2_nome) + " (" + sx2->x2_chave + ")"
	HELP(" ",1,"NGINTMOD",,cError,5,1)	
	lRet := .F.
Endif

//Verifica se o mandato possui um mandato extra relacionado
aAreaTNN := TNN->(getArea())
dbSelectArea("TNN")
dbSetOrder(1)
dbGoTop()
While TNN->(!EoF()) .AND. lRet
	If TNN->TNN_CODORI == M->TNN_MANDAT
		HELP(" ",1,"ERRO",,STR0070,2,1) //"Exclusão não permitida. Existe um mandato extra vinculado a este mandato."
		lRet := .F.
	EndIf
	TNN->(dbSkip())
End
RestArea(aAreaTNN)

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A635GRAVA ³Autor ³ Hugo Rizzo Pereira    ³ Data ³ 21/09/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna aCols e aHeader quando se foca a GETDADOS          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA111                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A635GRAVA(cAliasX,nRecnoX,nOpcx)

Local i, j, ny
Local aArea := GetArea()
Local nMATRE := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TK8_MATRE"})
Local nFILRE:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_FILRE"}) 
Local nTIPPAR:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_TIPPAR"})   
Local nNOMPAR:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_NOMPAR"})   
Local lTk8Tippar := NGCADICBASE("TK8_TIPPAR","D","TK8",.F.) .And. NGRetOrdem( "TK8", "TK8_FILIAL+TK8_TIPPAR+TK8_MANDAT+TK8_FILRE+TK8_MATRE+TK8_NOMPAR" ) > 0//Verifica se existe o campo "TK8_TIPPAR" na base.   
Private lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

If nOpcx <> 5 .AND. nOpcx <> 2
	lInclui := If((nOpcx == 3),.T.,.F.)
	DbSelectArea("TNN")
	RecLock("TNN",lInclui)
	For ny := 1 To FCount()
		nx := "M->" + FieldName(ny)
	   If "_FILIAL"$Upper(nx)
	   	TNN->TNN_FILIAL := xFilial("TNN")	
	   Else
		   FieldPut(ny, &nx.)
	   Endif
	Next ny
	TNN->(MsUnLock())

	dbSelectArea("TK8")
	ASORT(aCols,,, { |x, y| x[Len(aCols[n])] .and. !y[Len(aCols[n])] } )
	
	dbSelectArea("TK8")
	If lTk8Tippar
		nInd := If(lSigaMdtPS,5,3) 
		dbSetOrder(nInd)  
	Else
		nInd := If(lSigaMdtPS,3,1)
		dbSetOrder(nInd)  	
	EndIf	
	dbSeek(XFILIAL("TK8")+If(lSigaMdtPS,cCliMdtPs,"")+TNN->TNN_MANDAT)
	While !Eof() .and. XFILIAL("TK8")+TNN->TNN_MANDAT == TK8->(TK8_FILIAL+TK8_MANDAT) .and. If(lSigaMdtPS,cCliMdtPs==TK8->(TK8_CLIENT+TK8_LOJA),.T.)
		If aScan(aCols, {|x| x[nFILRE]+x[nMATRE] == TK8->(TK8_FILRE+TK8_MATRE)}) == 0
			RecLock("TK8",.F.)
			dbDelete()
			MsUnlock("TK8")
		Endif
		dbSkip()
	End
	
	For i:=1 To Len(aCols)
		If !aCols[i][Len(aCols[i])] //.AND. !Empty(aCols[i][nFILRE]) .AND. !Empty(aCols[i][nMATRE])
 			dbSelectArea("TK8")		
			If lTk8Tippar 
				If lSigaMdtPS
					dbSetOrder(5)//"TK8_FILIAL+TK8_CLIENT+TK8_LOJA+TK8_TIPPAR+TK8_MANDAT+TK8_FILRE+TK8_MATRE+TK8_NOMPAR"         
					If dbSeek(XFILIAL("TK8")+cCliMdtPs+aCols[i][nTIPPAR]+TNN->TNN_MANDAT+aCols[i][nFILRE]+aCols[i][nMATRE]+aCols[i][nNOMPAR]) 									
					RecLock("TK8",.F.)
				Else
					RecLock("TK8",.T.)
					Endif				
				Else
					dbSetOrder(3) //TK8_FILIAL+TK8_TIPPAR+TK8_MANDAT+TK8_FILRE+TK8_MATRE+TK8_NOMPAR        
					If dbSeek(XFILIAL("TK8")+aCols[i][nTIPPAR]+TNN->TNN_MANDAT+aCols[i][nFILRE]+aCols[i][nMATRE]+aCols[i][nNOMPAR]) 									
						RecLock("TK8",.F.)
					Else
						RecLock("TK8",.T.)
					Endif
				EndIf	
			Else 
				dbSetOrder(1) 
	  			If dbSeek(XFILIAL("TK8")+TNN->TNN_MANDAT+aCols[i][nFILRE]+aCols[i][nMATRE])
					RecLock("TK8",.F.)
				Else
					RecLock("TK8",.T.)
				Endif			
			EndIf				
			For j:=1 to FCount()
				If "_FILIAL"$Upper(FieldName(j)) .or. "_MANDAT"$Upper(FieldName(j)) .or.;
					"_CLIENT"$Upper(FieldName(j)) .or. "_LOJA"$Upper(FieldName(j))
					Loop
				Endif
				If (nPos := aScan(aHeader, {|x| AllTrim(Upper(x[2])) == AllTrim(Upper(FieldName(j))) })) > 0
					FieldPut(j, aCols[i][nPos])
				Endif
			Next j
			If lSigaMdtPS
				TK8->TK8_CLIENT := SA1->A1_COD
				TK8->TK8_LOJA   := SA1->A1_LOJA
			Endif
			TK8->TK8_FILIAL := xFilial("TK8")
			TK8->TK8_MANDAT := TNN->TNN_MANDAT
			MsUnlock("TK8")
		ElseIf !Empty(aCols[i][nMATRE]) .AND. !Empty(aCols[i][nFILRE]) .Or. aCols[i][nTIPPAR] == "2" 
			dbSelectArea("TK8")
		 
			If lTk8Tippar 
				If !lSigaMdtPS
					dbSetOrder(3)
					If dbSeek(XFILIAL("TK8")+aCols[i][nTIPPAR]+TNN->TNN_MANDAT+aCols[i][nFILRE]+aCols[i][nMATRE]+aCols[i][nNOMPAR]) 									
						RecLock("TK8",.F.)
						dbDelete()
						MsUnlock("TK8")
					EndIf					
				Else  
					dbSetOrder(5)
					If dbSeek(XFILIAL("TK8")+cCliMdtPs+aCols[i][nTIPPAR]+TNN->TNN_MANDAT+aCols[i][nFILRE]+aCols[i][nMATRE]+aCols[i][nNOMPAR]) 									
						RecLock("TK8",.F.)
						dbDelete()
						MsUnlock("TK8")
					EndIf							
				EndIf
			Else
				dbSetOrder(If(lSigaMdtPS,3,1))
				If dbSeek(XFILIAL("TK8")+If(lSigaMdtPS,cCliMdtPs,"")+TNN->TNN_MANDAT+aCols[i][nFILRE]+aCols[i][nMATRE])
					RecLock("TK8",.F.)
					dbDelete()
					MsUnlock("TK8")
				Endif
			Endif	
		Endif
	Next i
ElseIf nOpcx == 5
	DbSelectArea("TNN")
	RecLock("TNN",.F.)
	dbDelete()
	TNN->(MsUnLock())

	dbSelectArea("TK8")
	dbSetOrder(If(lSigaMdtPS,3,1))
	dbSeek(XFILIAL("TK8")+If(lSigaMdtPS,cCliMdtPs,"")+TNN->TNN_MANDAT)
	While !Eof() .and. XFILIAL("TK8")+TNN->TNN_MANDAT == TK8->(TK8_FILIAL+TK8_MANDAT) .and. If(lSigaMdtPS,cCliMdtPs==TK8->(TK8_CLIENT+TK8_LOJA),.T.)
		RecLock("TK8",.F.)
		dbDelete()
		MsUnlock("TK8")
		dbSkip()
	End
	MDT635EXC(cAliasX,nRecnoX,nOpcX)
Endif

If nOpcx == 3
	MDT635INCE()
Endif             

RestArea(aArea)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635VCOD³ Autor ³ Denis                 ³ Data ³ 25/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida campo TNN_MANDAT                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT635VCOD()
Local lPrest := .F.

If Type("cCliMdtPs") == "C"
	If !Empty(cCliMdtPs)
		lPrest := .T.
	Endif
Endif

If lPrest
	Return EXISTCHAV("TNN",M->TNN_CLIENT+M->TNN_LOJAC+M->TNN_MANDAT,3)
Else
	Return EXISTCHAV("TNN",M->TNN_MANDAT)
Endif

Return .t.
//---------------------------------------------------------------------
/*/{Protheus.doc} MDTA635VLF()
Função de validação de campos

@param nField Numeric Campo a ser validado ( 1 - Filial , 2 - Matrícula )

@author Denis
@since 25/10/07
/*/
//---------------------------------------------------------------------   
Function MDTA635VLF( nField )
	
	Local nPosFil := 0
	Local nPosMat := 0
	Local nPosNom := 0
	Local nPosNo2 := 0
			
	Default nField := 1
	
	If nField == 1
		If !SM0->(DbSeek(cEmpAnt+M->TK8_FILRE))
			MsgStop("Este Código de filial não existe.","ATENÇÃO") //"Este código de filial não existe."###"ATENÇÃO"
			Return .F.
		Endif
	ElseIf nField == 2
		If Type( "aCols" ) == "A"
			nPosFil := aScan( aHeader , { | x | AllTrim( Upper( x[ 2 ] ) ) == "TK8_FILRE" } )
			nPosMat := aScan( aHeader , { | x | AllTrim( Upper( x[ 2 ] ) ) == "TK8_MATRE" } )
			nPosNom := aScan( aHeader , { | x | AllTrim( Upper( x[ 2 ] ) ) == "TK8_NOMRE" } )
			nPosNo2 := aScan( aHeader , { | x | AllTrim( Upper( x[ 2 ] ) ) == "TK8_NOMPAR" } )
			dbSelectArea( "SRA" )
			dbSetOrder( 1 )
			dbSeek( xFilial( "SRA" , aCols[ n , nPosFil ] ) + M->TK8_MATRE )
			If nPosNom > 0
				aCols[ n , nPosNom ] := SRA->RA_NOME
			Else
				aCols[ n , nPosNo2 ] := SRA->RA_NOME
			EndIf
			oGet:oBrowse:Refresh()
		EndIf
	EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635VCOD³ Autor ³ Denis                 ³ Data ³ 25/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se existe Filial                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT635INCE
Local nMan
Local lUltra   := .F.
Local aDataVal := {}

nDiasAntes := GetMv("MV_CIPADIA")

// Nos eventos de resultado e curso, seria incoerente retornar para sexta caso este sejam em um final de semana.
// Alterado para considerar o proximo dia util para estes eventos.
aAdd( aDataVal , { STR0007 , If(lTipoTNN,TNN->TNN_DTINIC-60,TNN->TNN_ELEICA-15 )                   ,.T.})
aAdd( aDataVal , { STR0009 , If(lTipoTNN,TNN->TNN_DTINIC-56,TNN->TNN_ELEICA-13 )                   ,.T.})
aAdd( aDataVal , { STR0011 , If(lTipoTNN,TNN->TNN_DTINIC-55,TNN->TNN_ELEICA-12 )                   ,.T.})
aAdd( aDataVal , { STR0012 , If(lTipoTNN,TNN->TNN_DTINIC-51,TNN->TNN_ELEICA-10 )                   ,.T.})
aAdd( aDataVal , { STR0014 , If(lTipoTNN,TNN->TNN_DTINIC-46,TNN->TNN_ELEICA-8 )                    ,.T.})
aAdd( aDataVal , { STR0016 , If(lTipoTNN,TNN->TNN_DTINIC-37,TNN->TNN_ELEICA-3 )                    ,.T.})
aAdd( aDataVal , { STR0018 , If(lTipoTNN,TNN->TNN_DTINIC-31,TNN->TNN_ELEICA )                      ,.F.})
aAdd( aDataVal , { STR0020 , If( lTipoTNN , TNN->TNN_DTINIC-30 , TNN->TNN_ELEICA+1 )               ,.T.})
aAdd( aDataVal , { STR0022 , If( lTipoTNN , TNN->TNN_DTINIC-29 , TNN->TNN_ELEICA+1 )               ,.T.})
aAdd( aDataVal , { STR0024 , If( lTipoTNN , TNN->TNN_DTINIC-16 ,TNN->TNN_ELEICA+8  )               ,.T.})
aAdd( aDataVal , { STR0025 , DataValida( If( lTipoTNN , TNN->TNN_DTINIC , TNN->TNN_ELEICA+16 ) )   ,.T.})
aAdd( aDataVal , { STR0027 , DataValida( If( lTipoTNN , TNN->TNN_DTINIC , TNN->TNN_ELEICA+16 ) )   ,.T.})
aAdd( aDataVal , { STR0029 , If( lTipoTNN , TNN->TNN_DTINIC+5  ,TNN->TNN_ELEICA+18 )               ,.T.})
If !lTipoTNN
	For nMan := 1 To Len(aDataVal)
		If aDataVal[nMan,2] > TNN->TNN_DTTERM
			lUltra := .T.
		EndIf
	Next nMan
	If lUltra
		fDtManExt(@aDataVal,TNN->TNN_DTINIC,TNN->TNN_DTTERM)
	EndIf    	
EndIf

fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt 
		aDataVal[1,2],"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
	nDiasAntes,STR0007,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"EDITAL DE CONVOCAÇÃO PARA INSCRIÇÃO NAS ELEIÇÕES CIPA"
	"2",STR0008," "}) // Tipo / Des Tipo / User Fim //"EDITAL DE CONVOCACAO PARA INSCRICAO NAS ELEICOES CIPA"

fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt 
	aDataVal[2,2],"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
	nDiasAntes,STR0009,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"DESIGNAÇÃO / FORMAÇÃO DA COMISSÃO ELEITORAL"
	"3",STR0010," "}) // Tipo / Des Tipo / User Fim //"DESIGNACAO / FORMACAO DA COMISSAO ELEITORAL"
                                                                            	
fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt 
	aDataVal[3,2],"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
	nDiasAntes,STR0011,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"ENVIAR AVISO AO SINDICATO SOBRE INICIO DO PROCESSO ELEITORAL"
	"4",STR0011," "}) // Tipo / Des Tipo / User Fim //"ENVIAR AVISO AO SINDICATO SOBRE INICIO DO PROCESSO ELEITORAL"
	
fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt 
	aDataVal[4,2],"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
	nDiasAntes,STR0012,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"INÍCIO INSCRIÇÕES CANDIDATOS"
	"5",STR0013," "}) // Tipo / Des Tipo / User Fim //"INICIO INSCRICOES CANDIDATOS"
	
fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt 
	aDataVal[5,2],"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
	nDiasAntes,STR0014,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"PUBLICAÇÃO EDITAL DE INSCRIÇÃO DE CANDIDATOS"
	"6",STR0015," "}) // Tipo / Des Tipo / User Fim //"PUBLICACAO EDITAL DE INSCRICAO DE CANDIDATOS"

fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt 
	aDataVal[6,2],"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
	nDiasAntes,STR0016,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"TÉRMINO INSCRIÇÕES CANDIDATOS"
	"7",STR0017," "}) // Tipo / Des Tipo / User Fim //"TERMINO INSCRICOES CANDIDATOS"

fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt 
	aDataVal[7,2],"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
	nDiasAntes,STR0018,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"REALIZAÇÃO DA ELEIÇÃO (VOTAÇÃO)"
	"8",STR0019," "}) // Tipo / Des Tipo / User Fim //"REALIZACAO DA ELEICAO (VOTACAO)"

fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt 
	aDataVal[8,2],"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
	nDiasAntes,STR0020,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"RESULTADO DA ELEIÇÃO - ATA DA ELEIÇÃO"
	"9",STR0021," "}) // Tipo / Des Tipo / User Fim //"RESULTADO DA ELEICAO - ATA DA ELEICAO"

fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt 
	aDataVal[9,2],"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
	nDiasAntes,STR0022,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"CURSO PARA CIPEIROS (DATA MÍNIMA)"
	"A",STR0023," "}) // Tipo / Des Tipo / User Fim //"CURSO PARA CIPEIROS (DATA MINIMA)"

fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt 
	aDataVal[10,2],"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
	nDiasAntes,STR0024,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"COMUNICAR AO SINDICATO DO RESULTADO E DATA POSSE"
	"B",STR0024," "}) // Tipo / Des Tipo / User Fim //"COMUNICAR AO SINDICATO DO RESULTADO E DATA POSSE"

fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt 
	aDataVal[11,2],"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
	nDiasAntes,STR0025,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"REALIZAÇÃO DA POSSE - ATA DE POSSE NOVOS MEMBROS"
	"C",STR0026," "}) // Tipo / Des Tipo / User Fim //"REALIZACAO DA POSSE - ATA DE POSSE NOVOS MEMBROS"

fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt 
	aDataVal[12,2],"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
	nDiasAntes,STR0027,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"ORGANIZAÇÃO DO CALENDÁRIO REUNIÕES MENSAIS"
	"D",STR0028," "}) // Tipo / Des Tipo / User Fim //"ORGANIZACAO DO CALENDARIO REUNIOES MENSAIS"

fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt 
	aDataVal[13,2],"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
	nDiasAntes,STR0029,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"REGISTRO DA CIPA DA DRT"
	"E",STR0029," "}) // Tipo / Des Tipo / User Fim //"REGISTRO DA CIPA DA DRT"
	
If lTipoTNN
	fGRAVA_TNW({"CIPA","   ",; //Usuario / Cod. Sesmt
		TNN->TNN_DTTERM-90,"00:00",TNN->TNN_DTTERM,"23:59",; // DtInicio / HrInicio / DtFim / HrFim
		nDiasAntes,STR0030,"1",TNN->TNN_MANDAT,; // Dias Antes / Mensagem / Mostra / Codigo //"INCLUIR PROXIMO MANDATO CIPA"
		"1",STR0030," "})// Tipo / Des Tipo / User Fim //"INCLUIR PROXIMO MANDATO CIPA"
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635LIMP  ³ Autor ³Rodrigo Soledade       ³ Data ³09/09/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpa campos da getdados.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT635LIMP()
Local nPOS, nPOS1, nPOS2, nPOS3   
Local nSizeFil := If((TAMSX3("TK8_FILRE")[1]) < 1,8,(TAMSX3("TK8_FILRE")[1]))

nPOS	:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_NOMPAR"})   
nPOS1	:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_TIPPAR"})       
nPOS2	:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_FILRE"})
nPOS3	:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_MATRE"})        

If M->TK8_TIPPAR == "1"  .And. Empty(aCols[n,nPOS3])//TK8_MATRE
	aCols[n,nPOS] := Space(40) 
Elseif M->TK8_TIPPAR == "2" .And. !Empty(aCols[n,nPOS3])//TK8_MATRE
	aCols[n,nPOS] := Space(40)
	aCols[n,nPOS2] := Space(nSizeFil)
	aCols[n,nPOS3] := Space(6) 
Elseif M->TK8_TIPPAR == "2" 
	aCols[n,nPOS] := Space(40)
	aCols[n,nPOS2] := Space(nSizeFil)//"TK8_FILRE"
Endif

Return .T.   

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635HABL  ³ Autor ³Rodrigo Soledade       ³ Data ³09/09/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida campo TK8_TIPPAR.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT635HABL()
Local nPOS1, lRet := .F. 

nPOS1 := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_TIPPAR"}) 
If aCols[n,nPos1] == "1"   
	lRet := .F.	

Elseif aCols[n,nPos1] == "2"
	lRet := .T. 
Endif

Return lRet     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT635HABT  ³ Autor ³Rodrigo Soledade       ³ Data ³09/09/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Bloqueida campo dependendo do Parametro TK8_TIPPAR.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT635HABT()
Local lRet := .F.  
Local nPOS1 := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_FILRE"}) 
Local nPOS2 := aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_TIPPAR"})

cFilAnt := aCols[n,nPos1] 

If aCols[n,nPos2] == "1"   
	lRet := .T.
Elseif aCols[n,nPos2] == "2"
	lRet := .F. 
Endif

Return lRet  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDTA635LIN³ Autor ³Hugo Rizzo Pereira     ³ Data ³21/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o conteudo LIMMIN e' memor que o LIMAX         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTA635LIN()

Local nFilRe	:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_FILRE"})
Local nMatRe	:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_MATRE"})
Local nNomePar	:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_NOMPAR"})
Local nTipPar	:= aSCAN( aHEADER, { |x| Trim( Upper(x[2]) ) == "TK8_TIPPAR"})
Local lTk8Tippar := NGCADICBASE("TK8_TIPPAR","D","TK8",.F.) .And. NGRetOrdem( "TK8", "TK8_FILIAL+TK8_TIPPAR+TK8_MANDAT+TK8_FILRE+TK8_MATRE+TK8_NOMPAR" ) > 0//Verifica se existe o campo "TK8_TIPPAR" na base.  
Local i , nDelet := 0 

If lTk8Tippar            
	If aCols[n][nTipPar] == "1"
	  	If !aCols[n][Len(aCols[n])]
			If Empty(aCols[n][nFilRe]) 
				HELP(" ",1,"OBRIGAT",,CHR(13)+STR0038+Space(35),3) //"Filial Resp."
				Return .F.
			Endif
			If Empty(aCols[n][nMatRe])
				HELP(" ",1,"OBRIGAT",,CHR(13)+STR0039+Space(35),3) //"Responsável"  
				Return .F.
			Endif
		Endif
				
		For i := 1 to Len(aCols)
			If !aCols[n][Len(aCols[i])]
				If i <> n .and. !aCols[n][Len(aCols[n])] .and. !aCols[i][Len(aCols[i])]
					If aCols[i][nMatRe] == aCols[n][nMatRe] .And. aCols[i][nFilRe] == aCols[n][nFilRe]
						Help(" ",1,"JAEXISTINF")
						Return .F.
					Endif
				Endif
			Endif
		Next i
		
		If !Empty(aCols[n][nFilRe]) .and. !Empty(aCols[n][nMatRe]) .and. !aCols[n][Len(aCols[n])]
		    dbSelectArea("SRA")
			dbSetOrder(01)
			If !dbSeek(xFilial("SRA",aCols[n][nFilRe])+ aCols[n][nMatRe] )
				Help(" ",1,"REGNOIS")
				Return .F.
			Endif
		Endif  
	Else 
		If aCols[n][nTipPar] == "2" .And. Empty(aCols[n][nNomePar]) 
			HELP(" ",1,"OBRIGAT",,CHR(13)+STR0040+Space(35),3) //"Nome Partic."  
			Return .F.
		Endif
		For i := 1 to Len(aCols)
			If !aCols[n][Len(aCols[i])] .and. !aCols[i][Len(aCols[i])]
				If i <> n .and. !aCols[n][Len(aCols[n])] .and. !aCOLS[i][Len(aCOLS[i])]
					If aCols[i][nNomePar] == aCols[n][nNomePar] .and. !aCOLS[i][Len(aCOLS[i])]
						Help(" ",1,"JAEXISTINF")
						Return .F.
					Endif
				Endif
			Endif
		Next i
	Endif   
Else
	If (!Empty(aCols[n][nFilRe]) .or. !Empty(aCols[n][nMatRe])) .and. !aCols[n][Len(aCols[n])]
		If Empty(aCols[n][nFilRe]) .or. Empty(aCols[n][nMatRe])
			HELP(" ",1,"OBRIGAT")
			Return .F.
		Endif
	Endif

	For i := 1 to Len(aCols)
		If !aCols[n][Len(aCols[i])]
			If i <> n .and. !aCols[n][Len(aCols[n])]
				If aCols[i][nMatRe] == aCols[n][nMatRe] .And. aCols[i][nFilRe] == aCols[n][nFilRe]
					Help(" ",1,"JAEXISTINF")
					Return .F.
				Endif
			Endif
		Endif
	Next i
	
	If !Empty(aCols[n][nFilRe]) .and. !Empty(aCols[n][nMatRe]) .and. !aCols[n][Len(aCols[n])]
	    dbSelectArea("SRA")
		dbSetOrder(01)
		If !dbSeek(xFilial("SRA",aCols[n][nFilRe])+ aCols[n][nMatRe] )
			Help(" ",1,"REGNOIS")
			Return .F.
		Endif
	Endif 
EndIf	
For i := 1 to Len(aCols) 
	If	!aCols[i][Len(aCols[i])]
		nDelet++
	EndIf	
Next i
If lTk8Tippar .And. nOpcA == 1
	If (nDelet == 0 .And. !Empty(M->TNN_COMISS)) .Or. (Len(aCols) == 1 .And.  Empty(aCols[n][nTipPar]) .And. !Empty(M->TNN_COMISS))
		MsgInfo(STR0042,STR0035)//"É necessário informar um responsável da comissão eleitoral." ##"Atenção"		  
		Return .F.
	EndIf	
ElseIf !lTk8Tippar .And. nOpcA == 1  
	If (nDelet == 0 .And. !Empty(M->TNN_COMISS)) .Or. (Len(aCols) == 1 .And.  Empty(aCols[n][nMatRe]) .And. !Empty(M->TNN_COMISS)) 
		MsgInfo(STR0042,STR0035)//"É necessário informar um responsável da comissão eleitoral." ##"Atenção"		  
		Return .F.
	EndIf	
EndIf		                                                     

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MDTA635   ºAutor  ³Pedro Cardoso Furst º Data ³  04/09/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Browse do Mandato Extraordinário                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MDTA635                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Mdt635Ext()         
 
Local aArea	:= GetArea()
Local oldROTINA := aCLONE(aROTINA)
Local oldCad := cCadastro                              
Local cFilter := "" 
Private cMandatoOri := TNN->TNN_MANDAT  
Private cDataini    := TNN->TNN_DTINIC
Private cDatafim    := TNN->TNN_DTTERM 
Private cTNNDescri  := Space(40)   
Private cTNNCC      := TNN->TNN_CC
 

lTipoTNN := .F.
If lUpdExec  
	cFuncao   := "MDTA111TCD"
	cFuncExc  := cFuncao
Else    
	cFuncao   := "MDT635INC"
	cFuncExc  := "MDT635EXC"
Endif

aRotina :=	{ { STR0001,  "AxPesqui"  , 0 , 1},;    //"Pesquisar"
              { STR0002,  cFuncao , 0 , 2},;    //"Visualizar"
              { STR0003,  cFuncao , 0 , 3},;    //"Incluir"
              { STR0004,  cFuncao , 0 , 4},;    //"Alterar"
              { STR0005,  cFuncExc , 0 , 5, 3} } //"Excluir"
                
             

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro := OemtoAnsi(STR0006) //"Mandatos"
PRIVATE aCHKDEL := {}, bNGGRAVA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³aCHKDEL array que verifica a INTEGRIDADE REFERENCIAL na exclu-³
//³s„o do registro.                                              ³
//³                                                              ³
//³1 - Chave de pesquisa                                         ³
//³2 - Alias de pesquisa                                         ³
//³3 - Ordem de pesquisa                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCHKDEL := { {'TNN->TNN_MANDAT'    , "TNO", 1},;
	             {'TNN->TNN_MANDAT'    , "TNR", 1},;
	             {'TNN->TNN_MANDAT'    , "TNV", 1},;
	             {'TNN->TNN_MANDAT'    , "TNQ", 1}}       

aCHOICE := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TNN") 
cFilter := DbFilter()
Set Filter To  TNN->TNN_CODORI == cMandatoOri
DbSetOrder(1)
mBrowse( 6, 1,22,75,"TNN")

DbSelectArea("TNN")   
If !Empty(cFilter)
	Set Filter to &cFilter
Else
	Set Filter To 
EndIf

aROTINA := aCLONE(oldROTINA)
RestArea(aArea)
cCadastro := oldCad
lTipoTNN := .T.
bNGGRAVA := {}

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MDTA635   ºAutor  ³Pedro C. Furst      º Data ³  04/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Função que controla o WHEN dos campos quando for Eleição  º±±
±±º          ³  Extraordinária                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±s±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TNNEXTRAWH(cWhenOri)
Return If(Type("lTipoTNN") == "L",lTipoTNN, If(Empty(cWhenOri),.T.,&cWhenOri))

//---------------------------------------------------------------------
/*/{Protheus.doc} fDtManExt
Retorna as datas corretas para os eventos.
Uso MDTA635

@return

@sample
fDtManExt({'21/02/11','Posse'},'20/02/11')

@param 	aDatas     - Array contendo as datas a serem corrigidas
		dDtTermino - Data de termino do mandato
				
@author Jackson Machado
@since 27/11/2012
@version 1.0
/*/
//--------------------------------------------------------------------- 
Static Function fDtManExt( aDatas , dDtInicio , dDtTermino )
Local nRet   := 0
Local nDatas := 0
Local nOk    := 0
Local cVar
Local oDlg, oPanel
Local oBtn, oFonte

nRet := Aviso( UPPER( STR0035 ) , ;//"ATENÇÃO"
				STR0045 , ;//"Uma ou mais datas dos eventos podem ultrapassar a data de termino. Deseja utilizar a data de termino como referência ou informar as datas correspondentes?"
				{ STR0046 , STR0047 };//"Referência"###"Informar"
			)

If nRet == 2
	DEFINE MSDIALOG oDlg TITLE STR0048 + DTOC( dDtTermino ) From 3 , 0 to 50  +( 25 * ( Len( aDatas ) - 1 ) ) + 40 , 530 PIXEL//"Informe as datas correspondentes. Data de Termino: "
	oDlg:lEscClose := .F.
	
		oPanel := TPanel():New( , , , oDlg , , , , , , , )
			oPanel:Align := CONTROL_ALIGN_ALLCLIENT
		
		oFonte := TFont():New( /*cName*/ , /*uPar2*/ , /*nHeight*/ , /*uPar4*/ , .T. , /*uPar6*/ , /*uPar7*/ ,;
			 /*uPar8*/ , /*uPar9*/ , /*lUnderline*/ , /*lItalic*/ )
		For nDatas := 1 To Len( aDatas )
			
			cVar	:= "dData" + cValToChar( nDatas )
			&(cVar)	:= aDatas[ nDatas , 2 ]
			
			TSay():New( 12 * nDatas , 10  , &( "{|| '"+aDatas[nDatas,1]+"' }" ) , oPanel , , If( aDatas[ nDatas , 2 ] > dDtTermino , oFonte , ) , ;
				.F. , .F. , .F. , .T. , If( aDatas[ nDatas , 2 ] > dDtTermino, CLR_RED , ) , , , )
			
			TGet():New( ( 12 * nDatas ) - 2 , 210 , &( "{|u| If( PCount() > 0 , "+cVar+" := u , "+cVar+" ) }" ), oPanel , 048 , 008 ,;
				"" , {|| } , , , , , , .T. , "" , , &( "{|| "+cValToChar( aDatas[ nDatas , 3 ] )+" }" ) , .F. , .F. , , .F. , .F. ,;
				"" , cVar , , , , .T. )
				
		Next nDatas
		
		oBtn  := SButton():New( ( ( 50 + ( 25 * ( Len( aDatas ) - 1 ) ) + 40 ) / 2 ) - 15 , 235 , 1 , ;
				{|| nOk := 1 , If( fValDatas( aDatas , dDtInicio , dDtTermino ) , oDlg:End() , nOk := 0 ) } , oPanel , .T. , /*cMsg*/ , /*bWhen*/ )
	
	ACTIVATE MSDIALOG oDlg CENTER
	
	If nOk == 1
		For nDatas := 1 To Len( aDatas )	
			aDatas[ nDatas , 2 ] := &( "dData"+cValToChar( nDatas ) )
		next nDatas
	EndIf
EndIf

If nRet <> 2 .Or. nOk <> 1
	If nRet == 2 .AND. nOk <> 1
		MsgInfo( STR0049 )//"Como não foram definidas novas datas para os eventos, aqueles que ultrapassarem a data de termino tomaram esta como referência."
	EndIf
	For nDatas := 1 To Len( aDatas )
		If aDatas[ nDatas , 2 ] > dDtTermino
			aDatas[ nDatas , 2 ] := dDtTermino
		EndIf
	Next nDatas
EndIF

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fValDatas
Valida as datas de evento
Uso MDTA635

@return

@sample
fValDatas({'21/02/11','Posse'},'20/02/11')

@param 	aDatas     - Array contendo as datas a serem corrigidas
		dDtTermino - Data de termino do mandato
				
@author Jackson Machado
@since 27/11/2012
@version 1.0
/*/
//--------------------------------------------------------------------- 
Static Function fValDatas( aDatas , dDtInicio , dDtTermino )

	Local nDatas := 0
	Local lRet   := .T.
	Local lMenor := .F.
	Local lMaior := .F.
	Local lEmpty := .F.
	Local lDatas := .F.
	Local aDtVal := {}
	
	For nDatas := 1 To Len( aDatas )
		If !lDatas
			If Len( aDatas ) >= nDatas+1
				lDatas := &( "dData" + cValToChar( nDatas ) ) > &( "dData" + cValToChar( nDatas + 1 ) )
				If lDatas
					aAdd( aDtVal , { aDatas[ nDatas , 1 ]   , &( "dData" + cValToChar( nDatas ) )     } )
					aAdd( aDtVal , { aDatas[ nDatas+1 , 1 ] , &( "dData" + cValToChar( nDatas + 1 ) ) } )
				EndIf
			EndIf
		EndIf
		If !lEmpty
			lEmpty := Empty(&( "dData" + cValToChar( nDatas ) ) )
		EndIf
		If !lMaior
			lMaior := &( "dData" + cValToChar( nDatas ) ) > dDtTermino
		EndIf
		If !lMenor
			lMenor := &( "dData" + cValToChar( nDatas ) ) < dDtInicio
		EndIf
	Next nDatas
	
	If lDatas
		ShowHelpDlg( UPPER( STR0035 ) , { STR0050 + AllTrim( aDtVal[ 1 , 1 ] ) + " ("+DTOC( aDtVal[ 1 , 2 ] ) + ") " + STR0051 + ;//"Atenção"###"A data do evento "###"não pode ser superior a data do evento "
			AllTrim( aDtVal[ 2 , 1 ] ) + " ("+DTOC( aDtVal[ 2 , 2 ] ) + ")." } , 2 , { STR0052 + AllTrim( aDtVal[ 1 , 1 ] ) + "." } , 2 )//"Informe uma data menor para o evento "
		lRet := .F.
	EndIf
	
	If lMaior .AND. lRet
		ShowHelpDlg( UPPER( STR0035 ) , { STR0053 } , 2 , { STR0054 + DTOC( dDtTermino ) + "." } , 2 )//"Atenção"###"Uma ou mais datas superam a data de termino do mandato."###"Informe datas inferiores a "
		lRet := .F.
	EndIf
	
	If lMenor .AND. lRet
		ShowHelpDlg( UPPER( STR0035 ) , { STR0055 } , 2 , { STR0056 + DTOC( dDtInicio ) + "." } , 2 )//"Atenção"###"Uma ou mais datas são inferiores a data de início do mandato."###"Informe datas superiores a "
		lRet := .F.
	EndIf
	
	If lEmpty .AND. lRet
		ShowHelpDlg(UPPER(STR0035),{STR0057},2,{STR0044},2)//"Atenção"###"Uma ou mais datas estão em branco."###"Informe todas as datas dos eventos."
		lRet := .F.
	EndIf

Return lRet

//---------------------------------------------------------------------
/*/{Protheus.doc} MDT635Data()
Valida Data Inicio e Data Termino do Mandato.

@author Rodrigo Soledade 
@since 29/09/2013
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------       
Function MDT635Data(lValid)

If lValid
	If M->TNN_DTINIC > M->TNN_DTTERM .And. !Empty(M->TNN_DTTERM)
		MsgStop("A Data Inicio. não pode ser maior que a Data Termino.")
		Return .F.
	EndIf	
Else
	If M->TNN_DTINIC > M->TNN_DTTERM .And. !Empty(M->TNN_DTTERM)
		MsgStop(STR0059) //"A Data Termino não pode ser menor que a Data Inicio."
		Return .F.
	EndIf
EndIf

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} MDT635VSRA()
Valida Visualização da SRA

@author Jackson Machado 
@since 10/05/2016
/*/
//---------------------------------------------------------------------    
Function MDT635VSRA()
	
	Local lReturn	:= .T.
	Local lAccess 	:= .F.
	Local nPosFil	:= If( Type( "aHeader" ) == "A" , aScan( aHeader , { | x | AllTrim( Upper( x[ 2 ] ) ) == "TK8_FILRE" } ) , 0 )
	Local aFilAcs	:= FwLoadSM0()
	Local cFilVld 	:= ""
	Local cEmpVld 	:= cEmpAnt
	Local nPosFAcs	:= SM0_USEROK	// Verifica se o usuario possui acesso a filial
	
	//Verifica se utilização é pela GetDados e que existe a Filial no aHeader
	If nPosFil > 0
		//Localiza o Usuário
		cFilVld := aCols[ n , nPosFil ]
		lAccess := aScan( aFilAcs , { | x | AllTrim( x[ 1 ] ) == cEmpVld .And. AllTrim( x[ 2 ] ) == AllTrim( cFilVld ) .And. x[ nPosFAcs ] } ) > 0
		
		If lAccess
			AxVisual( "SRA" , SRA->( Recno() ) , 2 )
		Else
			MsgInfo( STR0069 )//"Usuário sem permissão para visualizar registros desta filial."
			lReturn := .F.
		EndIf	
	EndIf
	
Return lReturn
#Include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ UPDRN395  ³ Autor ³ Microsiga		     ³ Data ³ 24/03/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ 	                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPLS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDRN395()
Local nOpca       := 0
Local aSays       := {}, aButtons := {}   
Local aRecnoSM0   := {}  
Local lOpen       := .F.

Private nModulo   := 33 // modulo SIGAPLS
Private cMessage  := ""
Private aArqUpd	  := {}
Private aREOPEN	  := {} 
Private oMainWnd 
Private cCadastro := "Compatibilizador de Dicionários x Banco de dados"
Private cFNC      := "TUJLBV"
Private cRef      := "Resolução Normativa 395  "
Private cRef1     := "Protocolos Atendimento Presencial e Telefônico"
Private cAlias    := ''

Set Dele On

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta texto para janela de processamento                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSays,"Esta rotina irá efetuar a compatibilização dos dicionários e banco de dados,")	
aadd(aSays,"e demais ajustes referentes a FNC abaixo:")				
aadd(aSays,"   Chamado: " + cFnc)
aadd(aSays,"   Referência: " + cRef)	
aadd(aSays,cRef1)
aadd(aSays,"Atenção: efetuar backup dos dicionários e do banco de dados previamente ")   	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta botoes para janela de processamento                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe janela de processamento                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FormBatch( cCadastro , aSays , aButtons ,, 230 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  nOpca == 1
	If  Aviso("Compatibilizador", "Deseja confirmar o processamento do compatibilizador ?" , {"Sim","Não"}) == 1
          Processa( {|| UpdEmp( aRecnoSM0 , lOpen ) } , "Processando " , "Aguarde , processando preparação dos arquivos" , .F. ) 
    Endif
Endif

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLSProc  ³ Autor ³ Sandro Hoffman Lopes  ³ Data ³ 08.01.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PLSProc( lEnd , aRecnoSM0 , lOpen )

Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local lSel      := .T.
Local cCodigo:= ""
	
ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
ProcessMessage()

If lOpen

	lSel:=.F.

	For nI := 1 To Len(aRecnoSM0)
	
		DbSelectArea("SM0")
  		DbGotop()
 		SM0->(dbGoto(aRecnoSM0[nI,9]))
		 			
		If !aRecnoSM0[nI,1] .OR. SM0->M0_CODIGO == cCodigo   // Se for o mesmo Grupo Empresa nao e necessario rodar novamente
			loop
		Endif 
		lSel:=.T.   
		
		RpcSetType(2)
		RpcSetEnv(  SM0->M0_CODIGO, FWGETCODFILIAL)
		cCodigo := SM0->M0_CODIGO
 		nModulo := 33 // modulo SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)
		cTexto += "Grupo Empresa: " + aRecnoSM0[nI][2] + CHR(13) + CHR(10)
		
		ProcRegua(8)
		
		IncProc("Analisando Arquivo de Campos...")
		ProcessMessage()  

		IncProc("Atualizando dicionário de campos...")
		ProcessMessage()    
	
	    cTexto += GeraSX2()
	    cTexto += Replicate("-",50)+CHR(13)+CHR(10)
		
		cTexto += PlsAtuSX3()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)  
		
		cTexto += PLSAtuSXB()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)  
		
  	    cTexto += GeraSIX()
	  	cTexto += Replicate("-",50)+CHR(13)+CHR(10)  
	  	
	  	cTexto += PLSAtuSX7()
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)    
		
		cTexto += PLSAtuSXA()  
		cTexto += Replicate("-",50)+CHR(13)+CHR(10)   
		
	
		cCodigo := SM0->M0_CODIGO
		__SetX31Mode(.F.)
		
		For nX := 1 To Len(aArqUpd)
		
			IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
			
			ProcessMessage()
			
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			
			X31UpdTable(aArqUpd[nx])
			
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atenção!", "Ocorreu um erro desconhecido durante a atualização da tabela: "+ aArqUpd[nx] + ". Verifique a integridade do dicionário e da tabela.",{"Continuar"},2)
				cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela: "+aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
			
			dbSelectArea(aArqUpd[nx])
	  			  		
		Next nX

		RpcClearEnv()
		
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
		
	Next nI 
	   
	If lOpen
	
		cTexto := "Log da atualização "+CHR(13)+CHR(10)+cTexto 
		
		if !lSel 
			cTexto+= "Não foram selecionadas nenhuma empresa para Atualização"
		Endif
		
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		
		DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
		
		DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 3,0 to 340,417 PIXEL
		
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
		
		oMemo:bRClicked := {||AllwaysTrue() } 
		
		oMemo:oFont:=oFont
		
		DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		
		DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		
		ACTIVATE MSDIALOG oDlg CENTER
		
	EndIf
	
EndIf
		
Return(.T.)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PlsAtuSX3 ³ Autor ³ Diogo Ximenes         ³ Data ³ 01.01.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza SX3                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compatibilizador PLS                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PlsAtuSX3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aSX3           := {}
Local ni              := 0
Local nj              := 0
Local lSX3	         := .F.
Local cTexto         := ""
Local cAlias         := ""   
Local cOrdem         := ""
Local aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
                   "X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
                   "X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
                   "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
                   "X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
                   "X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME",;
                   "X3_IDXSRV","X3_ORTOGRA" ,"X3_IDXFLD"}     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Usado, Reservado e Nivel                                                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                       
DbSelectarea("SX3")
SX3->(DbSetOrder(2))
// Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("BA1_CODEMP")) // Este campo nao eh obrigatorio e permite alterar
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cReserv := "şA"//SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_NIVEL"  $ SX3->(FieldName(nI))
			nNivel  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf    

If SX3->(MsSeek("BA1_FILIAL")) // campo filial
	For nI := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(nI))
			cResfil := "†A" //SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(nI))
			cUsFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
		If "X3_NIVEL"  $ SX3->(FieldName(nI))
			nNivFil  := SX3->(FieldGet(FieldPos(FieldName(nI))))
		EndIf
	Next
EndIf     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta Folder B00                                                          |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
If SX3->(MsSeek("B00"))    
	While SX3->X3_ARQUIVO == "B00"
		If Alltrim(SX3->X3_CAMPO) $ "B00_COD/B00_CONTAT/B00_DTPROT/B00_HRPROT/B00_TPENVI/B00_STATUS/B00_EMAILD/B00_QTDGER/B00_DTENCE/B00_HRENCE" .And. SX3->X3_FOLDER <> "1"
			SX3->(RecLock("SX3",.F.))
			SX3->X3_FOLDER 	:= "1"
			SX3->( MsUnlock() )    
		EndIf   
		
		If Alltrim(SX3->X3_CAMPO) $ "B00_NUMGUI/B00_DTATEN/B00_HRATEN/B00_OBSERV/B00_ALIGUI/B00_INTERC/B00_STATE " .And. SX3->X3_FOLDER <> "2"
			SX3->(RecLock("SX3",.F.))
			SX3->X3_FOLDER 	:= "2"
			SX3->( MsUnlock() )    
		EndIf   
		
		SX3->(DbSkip())
	EndDo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Demais ajustes                                                             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))
If SX3->(MsSeek("BE1_USUARI")) .And. SX3->X3_VALID <> 'If(Empty(M->BE1_USUARI),.T.,PLSA090USR(M->BE1_USUARI,M->BE1_DATPRO,M->BE1_HORPRO,"BE1",,,,,,,,,,,,,,,,,,.T.))'    
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID 	:= 'If(Empty(M->BE1_USUARI),.T.,PLSA090USR(M->BE1_USUARI,M->BE1_DATPRO,M->BE1_HORPRO,"BE1",,,,,,,,,,,,,,,,,,.T.))'
	SX3->( MsUnlock() )    
	cTexto += 'Alterado o campo "BE1_USUARI" com sucesso' + CHR(13) + CHR(10) 
Endif      
                                                    	
If SX3->(MsSeek("BE4_USUARI")) .And. SX3->X3_VALID <> 'If(Empty(M->BE4_USUARI),.T.,PLSA090USR(M->BE4_USUARI,dDataBase,M->BE4_HORPRO,"BE4",,,,,,,,,,,,,,,,,,.T.))'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID 	:= 'If(Empty(M->BE4_USUARI),.T.,PLSA090USR(M->BE4_USUARI,dDataBase,M->BE4_HORPRO,"BE4",,,,,,,,,,,,,,,,,,.T.))'
	SX3->( MsUnlock() )    
	cTexto += 'Alterado o campo "BE4_USUARI" com sucesso' + CHR(13) + CHR(10) 
EndIf          

If SX3->(MsSeek("B44_USUARI")) .And. SX3->X3_VALID <> "If(Empty(M->B44_USUARI),.T.,PLSA090USR(M->B44_USUARI,dDataBase,'', 'B44',,,,,,,,,,,,,,,,,,.T. )) .and. P001Cli()"
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID 	:= "If(Empty(M->B44_USUARI),.T.,PLSA090USR(M->B44_USUARI,dDataBase,'', 'B44',,,,,,,,,,,,,,,,,,.T. )) .and. P001Cli()"
	SX3->( MsUnlock() )    
	cTexto += 'Alterado o campo "B44_USUARI" com sucesso' + CHR(13) + CHR(10) 
EndIf          

If SX3->(MsSeek("BQV_CODPRO")) .And. SX3->X3_VALID <> 'PLSMUDCOD("BQV") .AND. PLSA092Aut(M->BQV_SEQUEN,M->BQV_CODPAD,M->BQV_CODPRO,M->BQV_QTDPRO,"1","BQV","BE4","BQZ",1,nil,.T.)'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID 	:= 'PLSMUDCOD("BQV") .AND. PLSA092Aut(M->BQV_SEQUEN,M->BQV_CODPAD,M->BQV_CODPRO,M->BQV_QTDPRO,"1","BQV","BE4","BQZ",1,nil,.T.)'
	SX3->( MsUnlock() )    
	cTexto += 'Alterado o campo "BQV_CODPRO" com sucesso' + CHR(13) + CHR(10) 
EndIf
 
If SX3->(MsSeek("B01_USUARI")) .And. SX3->X3_VALID <> 'If(Empty(M->B01_USUARI),.T.,PLSA090USR(M->B01_USUARI,M->B01_DATPRO,M->B01_HORPRO,"B01",,,,,,,,,,,,,,,,,,.T.))' 
	SX3->(RecLock("SX3",.F.))
	SX3->X3_VALID 	:= 'If(Empty(M->B01_USUARI),.T.,PLSA090USR(M->B01_USUARI,M->B01_DATPRO,M->B01_HORPRO,"B01",,,,,,,,,,,,,,,,,,.T.))'    
	SX3->( MsUnlock() )    
	cTexto += 'Alterado o campo "B01_USUARI" com sucesso' + CHR(13) + CHR(10) 
Endif      

If SX3->(MsSeek("B00_NUMGUI")) .And. SX3->X3_WHEN <> 'INCLUI .OR. EMPTY(M->B00_NUMGUI) .And. M->B00_TIPPRO == "1"' .Or. !Empty(SX3->X3_OBRIGAT)
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN 	:= 'INCLUI .OR. EMPTY(M->B00_NUMGUI) .And. M->B00_TIPPRO == "1"' 
	SX3->X3_OBRIGAT := ""
	SX3->( MsUnlock() )    
	cTexto += 'Alterado o campo "B00_NUMGUI" com sucesso' + CHR(13) + CHR(10) 
Endif    
       
If SX3->(MsSeek("B00_OBSERV")) .And. SX3->X3_WHEN <> 'M->B00_TIPPRO $ "13"'
	SX3->(RecLock("SX3",.F.))
	SX3->X3_WHEN 	:= 'M->B00_TIPPRO $ "13"'
	SX3->( MsUnlock() )    
	cTexto += 'Alterado o campo "B00_OBSERV" com sucesso' + CHR(13) + CHR(10) 
Endif  

SX3->(DbSetOrder(2))
If SX3->(MsSeek("B00_COD"))
	AADD(aSX3,{"B00",; 					// 1 - X3_ARQUIVO
			nil,; 							// X3_ORDEM
			"B00_COD",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			nil,; 				  			// X3_TITULO
			nil,; 				  			// X3_TITSPA
			nil,; 				   			// X3_TITENG
			nil,;  						// X3_DESCRIC
			nil,; 							// X3_DESCSPA
			nil,; 							// X3_DESCENG
			nil,; 							// X3_PICTURE
			nil,;    						// X3_VALID
			nil,; 					  		// X3_USADO			
			nil,;							// X3_RELACAO
			nil,;							// X3_F3
			nil,; 							// X3_NIVEL
			nil,; 					 		// X3_RESERV
			nil,; 							// X3_CHECK
			nil,;							// X3_TRIGGER
			nil,; 							// X3_PROPRI
			nil,; 							// X3_BROWSE
			nil,; 							// X3_VISUAL
			nil,;							// X3_CONTEXT
			nil,; 							// X3_OBRIGAT
			nil,; 							// X3_VLDUSER
			nil,; 							// X3_CBOX
			nil,; 							// X3_CBOXSPA
			nil,;							// X3_CBOXENG
			nil,;							// X3_PICTVAR
			nil,; 							// X3_WHEN
			nil,; 							// X3_INIBRW
			nil,;							// X3_GRPSXG
			nil,;							// X3_FOLDER
			nil,;                        	// PYME    
			nil,;                           // X3_IDXSRV
			nil,;                           // X3_ORTOGRA 
			nil,;                           // X3_IDXFLD     
			{"Código do protocolo de atendimento",;
			 "do paciente."}})	// HELP 
	cTexto += 'Foi alterado o campo "B00_COD" com sucesso' + CHR(13) + CHR(10) 
EndIf
           
SX3->(DbSetOrder(2))         
If SX3->(MsSeek("B00_ALIGUI"))  
	cOrdem := SX3->X3_ORDEM
Else
	SX3->(DbSetOrder(1))
	SX3->(MsSeek("B00"+"ZZ",.T.))
	SX3->(DbSkip(-1))
	
	If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B00"
		cOrdem := Soma1(SX3->X3_ORDEM,2)
	EndIf	
EndIf

	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 				     	// X3_ORDEM
			"B00_ALIGUI",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			3,;				   				// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Tipo de Guia",;	  			// X3_TITULO
			"Tipo de Guia",; 	  			// X3_TITSPA
			"Tipo de Guia",; 	   			// X3_TITENG
			"Tipo de Guia",;  				// X3_DESCRIC
			"Tipo de Guia",; 				// X3_DESCSPA
			"Tipo de Guia",; 				// X3_DESCENG
			"@!",; 							// X3_PICTURE
			nil,;    						// X3_VALID
			nil,; 					  		// X3_USADO			
			"'BEA'",;						// X3_RELACAO
			nil,;							// X3_F3
			nil,; 							// X3_NIVEL
			nil,; 					 		// X3_RESERV
			nil,; 							// X3_CHECK
			nil,;							// X3_TRIGGER
	 		"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			nil,; 							// X3_VLDUSER
			"BEA=Atendimento;B44=Reembolso;B4A=Anexos Clinicos",; // X3_CBOX
			"BEA=Atendimento;B44=Reembolso;B4A=Anexos Clinicos",; // X3_CBOXSPA
			"BEA=Atendimento;B44=Reembolso;B4A=Anexos Clinicos",; // X3_CBOXENG
			nil,;							// X3_PICTVAR
			'INCLUI .OR. EMPTY(M->B00_NUMGUI) .And. M->B00_TIPPRO == "1"',; 	// X3_WHEN
			nil,; 							// X3_INIBRW
			nil,;							// X3_GRPSXG
			"2",;							// X3_FOLDER
			nil,;                        	// PYME    
			nil,;                           // X3_IDXSRV
			nil,;                           // X3_ORTOGRA 
			nil,;                           // X3_IDXFLD     
			{"Tipo de Guia (atendimento/reembolso)"}})	// HELP   
			
	cTexto += 'Foi alterado o campo "B00_ALIGUI" com sucesso' + CHR(13) + CHR(10) 


SX3->(DbSetOrder(2))
If SX3->(MsSeek("B00_STATUS"))
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			nil,; 					  		// X3_ORDEM
			"B00_STATUS",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;						  		// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Status Impr." ,; 	  			// X3_TITULO
			"Status Impr.",; 	  			// X3_TITSPA
			"Status Impr.",; 	   			// X3_TITENG
			"Status Impressão/Enviado",; 	// X3_DESCRIC
			"Status Impressão/Enviado",; 	// X3_DESCSPA
			"Status Impressão/Enviado",;	// X3_DESCENG
			nil,; 							// X3_PICTURE
			nil,;    						// X3_VALID
			nil,; 					  		// X3_USADO			
			nil,;							// X3_RELACAO
			nil,;							// X3_F3
			nil,; 							// X3_NIVEL
			nil,; 					 		// X3_RESERV
			nil,; 							// X3_CHECK
			nil,;							// X3_TRIGGER
			nil,; 							// X3_PROPRI
			nil,; 							// X3_BROWSE
			nil,; 							// X3_VISUAL
			nil,;							// X3_CONTEXT
			nil,; 							// X3_OBRIGAT
			nil,; 							// X3_VLDUSER
			"1=Pendente;2=Impresso/E-mail enviado",;// X3_CBOX
			"1=Pendente;2=Impresso/E-mail enviado",;// X3_CBOXSPA
			"1=Pendente;2=Impresso/E-mail enviado",;// X3_CBOXENG
			nil,;							// X3_PICTVAR
			nil,; 							// X3_WHEN
			nil,; 							// X3_INIBRW
			nil,;							// X3_GRPSXG
			nil,;							// X3_FOLDER
			nil,;                        	// PYME    
			nil,;                           // X3_IDXSRV
			nil,;                           // X3_ORTOGRA 
			nil,;                           // X3_IDXFLD     
			{"Status de impressão do protocolo"}})	// HELP 
	cTexto += 'Foi alterado o campo "B00_STATUS" com sucesso' + CHR(13) + CHR(10) 
EndIf

SX3->(DbSetOrder(1))
SX3->(MsSeek("B00"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B00"     

	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_TIPPRO",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Tipo Protoc.",; 				// X3_TITULO
			"Tipo Protoc.",; 				// X3_TITSPA
			"Tipo Protoc.",; 				// X3_TITENG
			"Tipo Protocolo",; 				// X3_DESCRIC
			"Tipo Protocolo",; 				// X3_DESCSPA
			"Tipo Protocolo",; 				// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"S",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"€",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"1=Atend. PLS;2=Atend. TMK;3=Atend. PLS e TMK",; // X3_CBOX
			"1=Atend. PLS;2=Atend. TMK;3=Atend. PLS e TMK",; // X3_CBOXSPA
			"1=Atend. PLS;2=Atend. TMK;3=Atend. PLS e TMK",; // X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Tipo do protocolo."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_TIPPRO" com sucesso' + CHR(13) + CHR(10)  
	
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_INTERC",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Interc.",; 					// X3_TITULO
			"Interc.",; 					// X3_TITSPA
			"Interc.",; 					// X3_TITENG
			"Atendimento Intercâmbio",; 	// X3_DESCRIC
			"Atendimento Intercâmbio",; 	// X3_DESCSPA
			"Atendimento Intercâmbio",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"0=Não;1=Sim",; 				// X3_CBOX
			"0=No;1=Si",; 					// X3_CBOXSPA
			"0=No;1=Yes",;					// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"2",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Indica se é atendimento de intercâmbio."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_INTERC" com sucesso' + CHR(13) + CHR(10)  
	

	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_STATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			1,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Status Atend.",; 				// X3_TITULO
			"Status Atend.",; 				// X3_TITSPA
			"Status Atend.",; 				// X3_TITENG
			"Status Atendimento",; 			// X3_DESCRIC
			"Status Atendimento",; 			// X3_DESCSPA
			"Status Atendimento",; 			// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"'0'",;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"0=Não informado;1=Autorizada;2=Autorizada Parcialmente;3=Nao Autorizada;4=Pendente Auditoria",;	// X3_CBOX
			"0=Não informado;1=Autorizada;2=Autorizada Parcialmente;3=Nao Autorizada;4=Pendente Auditoria",; // X3_CBOXSPA
			"0=Não informado;1=Autorizada;2=Autorizada Parcialmente;3=Nao Autorizada;4=Pendente Auditoria",;	// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"2",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Status do Atendimento."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_STATE" com sucesso' + CHR(13) + CHR(10)    
	           
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_CODATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			6,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Cód.Atend.",; 				// X3_TITULO
			"Cód.Atend.",; 				// X3_TITSPA
			"Cód.Atend.",; 				// X3_TITENG
			"Código Atendimento",; 			// X3_DESCRIC
			"Código Atendimento",; 			// X3_DESCSPA
			"Código Atendimento",; 			// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"",;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;  							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;  							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"3",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Código do Atendimento Call Center."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_CODATE" com sucesso' + CHR(13) + CHR(10)   
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_OCOTMK",; 					// X3_CAMPO
			"M",; 							// X3_TIPO
			100,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Ocorrência",; 			 		// X3_TITULO
			"Ocorrência",; 			  		// X3_TITSPA
			"Ocorrência",; 			  		// X3_TITENG
			"Ocorrência Call Center",; 		// X3_DESCRIC
			"Ocorrência Call Center",; 		// X3_DESCSPA
			"Ocorrência Call Center",; 		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"",;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"A",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;  							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;  							// X3_CBOXENG
			"",;							// X3_PICTVAR
			'M->B00_TIPPRO $ "23"',; 		// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"3",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Ocorrência registrada no Call Center."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_OCOTMK" com sucesso' + CHR(13) + CHR(10)      
	  
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_SOLTMK",; 					// X3_CAMPO
			"M",; 							// X3_TIPO
			100,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Solução",; 			 		// X3_TITULO
			"Solução",; 			  		// X3_TITSPA
			"Solução",; 			  		// X3_TITENG
			"Solução Call Center",; 		// X3_DESCRIC
			"Solução Call Center",; 		// X3_DESCSPA
			"Solução Call Center",; 		// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"",;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"A",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;  							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;  							// X3_CBOXENG
			"",;							// X3_PICTVAR
			'M->B00_TIPPRO $ "23"',; 		// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"3",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Ocorrência registrada no Call Center."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_SOLTMK" com sucesso' + CHR(13) + CHR(10)
	
	
	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_MATRIC",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			17,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Matrícula",; 			 		// X3_TITULO
			"Matrícula",; 			  		// X3_TITSPA
			"Matrícula",; 			  		// X3_TITENG
			"Matrícula",; 					// X3_DESCRIC
			"Matrícula",; 					// X3_DESCSPA
			"Matrícula",; 					// X3_DESCENG
			"@R !.!!!.!!!!.!!!!!!-!!.!",; 	// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"",;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"S",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;  							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;  							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Matrícula do beneficiário."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_MATRIC" com sucesso' + CHR(13) + CHR(10)  
	

	cOrdem := Soma1(cOrdem,2)
	AADD(aSX3,{"B00",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B00_NOMUSR",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			70,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Nome Usuario",; 		 		// X3_TITULO
			"Nome Usuario",; 		  		// X3_TITSPA
			"Nome Usuario",; 		  		// X3_TITENG
			"Nome Usuario",; 				// X3_DESCRIC
			"Nome Usuario",; 				// X3_DESCSPA
			"Nome Usuario",; 				// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"",;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"S",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",;  							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;  							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Nome do beneficiário."}})	// HELP 
	cTexto += 'Foi incluído o campo "B00_NOMUSR" com sucesso' + CHR(13) + CHR(10)  
	
EndIf

SX3->(DbSetOrder(1))
SX3->(MsSeek("BE1"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE1"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BE1",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BE1_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'If(Inclui,"",BEA->BEA_PROATE)',;// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"V",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "BE1_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf
 

SX3->(MsSeek("BEA"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BEA"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BEA",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BEA_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "BEA_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf     
              

SX3->(MsSeek("B44"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B44"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"B44",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B44_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "B44_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf 

SX3->(MsSeek("BE4"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE4"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BE4",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BE4_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;               	   	// PYME    
			"N",;                     // X3_IDXSRV
			"N",;                  	// X3_ORTOGRA 
			"N",;                  	// X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "BE4_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf


SX3->(MsSeek("BQV"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BQV"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"BQV",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"BQV_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			"cNumProto",;					// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"",;							// X3_FOLDER
			"N",;               	     	// PYME    
			"N",;                  		    // X3_IDXSRV
			"N",;                    		// X3_ORTOGRA 
			"N",;                    		// X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "BQV_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf

SX3->(MsSeek("B01"+"ZZ",.T.))
SX3->(DbSkip(-1))
 
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B01"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"B01",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B01_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'If(Inclui,"",BEA->BEA_PROATE)',;// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"V",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "B01_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf
 
SX3->(MsSeek("B4A"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "B4A"
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"B4A",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"B4A_PROATE",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protocolo",; 					// X3_TITULO
			"Protocolo",; 					// X3_TITSPA
			"Protocolo",; 					// X3_TITENG
			"Protocolo de Atendimento",; 	// X3_DESCRIC
			"Protocolo de Atendimento",; 	// X3_DESCSPA
			"Protocolo de Atendimento",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento do paciente."}})	// HELP 
	cTexto += 'Foi incluído o campo "B4A_PROATE" com sucesso' + CHR(13) + CHR(10) 
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos Call Center - SUC                                                   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(MsSeek("SUC"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SUC"     

	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"SUC",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"UC_MOTPLS",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			6,;								// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Motivo.ANS",; 					// X3_TITULO
			"Motivo.ANS",; 					// X3_TITSPA
			"Protoc.ANS",; 					// X3_TITENG
			"Motivo.ANS",; 					// X3_DESCRIC
			"Motivo.ANS",; 					// X3_DESCSPA
			"Motivo.ANS",; 					// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"PLMotANSCC()",;				// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"B3BTMK",;						// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"S",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"A",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"€",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento ANS."}})	// HELP 
	cTexto += 'Foi incluído o campo "UC_MOTPLS" com sucesso' + CHR(13) + CHR(10) 
	
	
	cOrdem := Soma1(SX3->X3_ORDEM,2)
	AADD(aSX3,{"SUC",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"UC_DESCPLS",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			30,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Descricao",; 					// X3_TITULO
			"Descricao",; 					// X3_TITSPA
			"Descricao",; 					// X3_TITENG
			"Descricao do Motivo PLS",;     // X3_DESCRIC
			"Descricao do Motivo PLS",; 	// X3_DESCSPA
			"Descricao do Motivo PLS",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;			   				// X3_VALID
			cUsado,; 						// X3_USADO			
			'IIF(!INCLUI,Posicione("B3B",1,xFilial("B3B") + SUC->UC_MOTPLS, "B3B_DESCRI"),"")',;// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"V",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Descrição do motivo de atendimento PLS."}})	// HELP 
	cTexto += 'Foi incluído o campo "UC_DESCPLS" com sucesso' + CHR(13) + CHR(10) 
	
	
	
	cOrdem := Soma1(cOrdem ,2)
	AADD(aSX3,{"SUC",; 						// 1 - X3_ARQUIVO
			cOrdem,; 						// X3_ORDEM
			"UC_PROTANS",; 					// X3_CAMPO
			"C",; 							// X3_TIPO
			20,;							// X3_TAMANHO
			0,;								// X3_DECIMAL
			"Protoc.ANS",; 					// X3_TITULO
			"Protoc.ANS",; 					// X3_TITSPA
			"Protoc.ANS",; 					// X3_TITENG
			"Protocolo de Atend. ANS",; 	// X3_DESCRIC
			"Protocolo de Atend. ANS",; 	// X3_DESCSPA
			"Protocolo de Atend. ANS",; 	// X3_DESCENG
			"@!",; 							// X3_PICTURE
			"",;    						// X3_VALID
			cUsado,; 						// X3_USADO			
			'',;							// X3_RELACAO
			"",;							// X3_F3
			0,; 							// X3_NIVEL
			cReserv,; 						// X3_RESERV
			"",; 							// X3_CHECK
			"",;							// X3_TRIGGER
			"S",; 							// X3_PROPRI
			"N",; 							// X3_BROWSE
			"V",; 							// X3_VISUAL
			"R",;							// X3_CONTEXT
			"",; 							// X3_OBRIGAT
			"",; 							// X3_VLDUSER
			"",; 							// X3_CBOX
			"",; 							// X3_CBOXSPA
			"",;							// X3_CBOXENG
			"",;							// X3_PICTVAR
			"",; 							// X3_WHEN
			"",; 							// X3_INIBRW
			"",;							// X3_GRPSXG
			"1",;							// X3_FOLDER
			"N",;                        	// PYME    
			"N",;                           // X3_IDXSRV
			"N",;                           // X3_ORTOGRA 
			"N",;                           // X3_IDXFLD     
			{"Protocolo de atendimento ANS."}})	// HELP 
	cTexto += 'Foi incluído o campo "UC_PROTANS" com sucesso' + CHR(13) + CHR(10) 
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B3S                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B3S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3S_FILIAL",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Filial",;		         			// Titulo
			"Filial",; 							// Titulo SPA
			"Filial",; 							// Titulo ENG
			"Filial",;	    					// Descricao
			"Filial",;						    // Descricao SPA
			"Filial",;		 	    			// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResFil,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Filial do sistema."}})	// HELP 
    cTexto += 'Foi incluído o campo "B3S_FILIAL" com sucesso' + CHR(13) + CHR(10)   
           
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3S_SUSEP",;					  	  // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Reg. ANS",;		    	 	 	// Titulo
			"Reg. ANS",; 			 			// Titulo SPA
			"Reg. ANS",; 			 			// Titulo ENG
			"Registro ANS",;	 				// Descricao
			"Registro ANS",;					// Descricao SPA
			"Registro ANS",; 				    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Registro ANS da Operadora."}})			// HELP 
    cTexto += 'Foi incluído o campo "B3S_SUSEP" com sucesso' + CHR(13) + CHR(10)    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3S_ANO",;					  	  // Campo
			"C",;								// Tipo
			 4,;								// Tamanho
			 0,;								// Decimal
			"Ano",;		    	 	 			// Titulo
			"Ano",; 			 				// Titulo SPA
			"Ano",; 			 				// Titulo ENG
			"Ano",;	 				    		// Descricao
			"Ano",;								// Descricao SPA
			"Ano",; 					 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Ano do protocolo"}})			// HELP 
    cTexto += 'Foi incluído o campo "B3S_ANO" com sucesso' + CHR(13) + CHR(10)     
    
 
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3S_MES",;					  	  // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Mês",;		    	 	 			// Titulo
			"Mês",; 			 				// Titulo SPA
			"Mês",; 			 				// Titulo ENG
			"Mês",;	 				    		// Descricao
			"Mês",;								// Descricao SPA
			"Mês",; 					 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Ano do protocolo"}})			// HELP 
    cTexto += 'Foi incluído o campo "B3S_MES" com sucesso' + CHR(13) + CHR(10)     


cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3S_DIA",;					  	  // Campo
			"C",;								// Tipo
			 2,;								// Tamanho
			 0,;								// Decimal
			"Dia",;		    	 	 			// Titulo
			"Dia",; 			 				// Titulo SPA
			"Dia",; 			 				// Titulo ENG
			"Dia",;	 				    		// Descricao
			"Dia",;								// Descricao SPA
			"Dia",; 					 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Dia do protocolo"}})			// HELP 
    cTexto += 'Foi incluído o campo "B3S_DIA" com sucesso' + CHR(13) + CHR(10) 
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3S",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3S_CODIGO",;					   // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Código",;		    	 	 		// Titulo
			"Código",; 			 				// Titulo SPA
			"Código",; 			 				// Titulo ENG
			"Código",;	 				    	// Descricao
			"Código",;							// Descricao SPA
			"Mês",; 					 	    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"N",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								  // When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código sequencial diário."}})			// HELP 
    cTexto += 'Foi incluído o campo "B3S_CODIGO" com sucesso' + CHR(13) + CHR(10)     
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos B3B                                                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrdem := "01"
aAdd(aSX3,{	"B3B",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3B_FILIAL",;					    // Campo
			"C",;								// Tipo
			 8,;								// Tamanho
			 0,;								// Decimal
			"Filial",;		         			// Titulo
			"Filial",; 							// Titulo SPA
			"Filial",; 							// Titulo ENG
			"Filial",;	    					// Descricao
			"Filial",;						    // Descricao SPA
			"Filial",;		 	    			// Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsFil,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivFil,;		 				   	// Nivel
	   		cResFil,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Filial do sistema."}})	// HELP 
    cTexto += 'Foi incluído o campo "B3B_FILIAL" com sucesso' + CHR(13) + CHR(10)   
           
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3B",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3B_CODIGO",;					   // Campo
			"C",;								// Tipo
			 6,;								// Tamanho
			 0,;								// Decimal
			"Cód.Motiv",;		    	 	 	// Titulo
			"Cód.Motiv",; 			 			// Titulo SPA
			"Cód.Motiv",; 			 			// Titulo ENG
			"Código Motivo",;	 				// Descricao
			"Código Motivo",;					// Descricao SPA
			"Código Motivo",; 				    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			'GETSX8Num("B3B","B3B_CODIGO")',;   // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"S",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"V",;								// Visual
			"R",;								// Context
			"S",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Código do motivo."}})			// HELP 
    cTexto += 'Foi incluído o campo "B3B_CODIGO" com sucesso' + CHR(13) + CHR(10)   
    

cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3B",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3B_DESCRI",;					   // Campo
			"C",;								// Tipo
			 30,;								// Tamanho
			 0,;								// Decimal
			"Desc.Motiv",;		    	 	 	// Titulo
			"Desc.Motiv",; 			 			// Titulo SPA
			"Desc.Motiv",; 			 			// Titulo ENG
			"Descrição Motivo",; 				// Descricao
			"Descrição Motivo",;				// Descricao SPA
			"Descrição Motivo",;			    // Descricao ENG
			"@!",;        						// Picture           			
			"",; 								// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"",;			 					// CBox
			"",;			 					// CBox SPA
			"",;		 						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Descrição motivo."}})			// HELP 
    cTexto += 'Foi incluído o campo "B3B_DESCRI" com sucesso' + CHR(13) + CHR(10) 
    
    
cOrdem := Soma1(cOrdem)
aAdd(aSX3,{	"B3B",;						  		// Arquivo
			cOrdem,;							// Ordem
			"B3B_GERPRO",;					   // Campo
			"C",;								// Tipo
			 1,;								// Tamanho
			 0,;								// Decimal
			"Gera Protoc.",;	    	 	 	// Titulo
			"Gera Protoc.",; 		 			// Titulo SPA
			"Gera Protoc.",; 		 			// Titulo ENG
			"Gera Protocolo",; 			  		// Descricao
			"Gera Protocolo",;			  		// Descricao SPA
			"Gera Protocolo",;			  	  // Descricao ENG
			"@!",;        						// Picture           			
			"Vazio() .Or. Pertence('01')",;		// Valid
			cUsado,;							// Usado
			"",;                                // Relacao
			"",;    					  		// F3
			nNivel,;		 				   	// Nivel
	   		cReserv,;	   	 					// Reserv
			"",;								// Check
			"",;								// Trigger
			"S",;								// Propri
			"S",;								// Browse
			"A",;								// Visual
			"R",;								// Context
			"",;								// Obrigat
			"",;								// VldUser
			"0=Não;1=Sim",;	 					// CBox
			"0=Não;1=Sim",;	 					// CBox SPA
			"0=Não;1=Sim",;						// CBox ENG
			"",;							    // PictVar
			"",;								// When
			"",;								// IniBrw
			"",;								// SXG
			"",;				   				// Folder			
			"N",;                        		// PYME    
			"N",;                               // X3_IDXSRV
			"N",;                               // X3_ORTOGRA 
			"N",;                               // X3_IDXFLD  
			{"Indica se gera protocolo no ",;
			"padrão RN 395 no Atendimento TMK."}})		// HELP 
			
    cTexto += 'Foi incluído o campo "B3B_DESCRI" com sucesso' + CHR(13) + CHR(10) 
    
                        
ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))	
dBSelectArea("SX3")	
For nI:= 1 To Len(aSX3)
		
	If !Empty(aSX3[nI][1])
		If !dbSeek(aSX3[nI,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		EndIf
		lSX3	:= .T.
		If !(aSX3[nI,1]$cAlias)
			cAlias += CHR(13)+CHR(10)+aSX3[nI,1]+CHR(13)+CHR(10)                                            
			aAdd(aArqUpd,aSX3[nI,1])
		EndIf
		For nJ:=1 To Len(aSX3[nI])
			If nJ < 40
				If FieldPos(aEstrut[nJ])>0 .And. aSX3[nI,nJ] != Nil
					FieldPut(FieldPos(aEstrut[nJ]),aSX3[nI,nJ])
				EndIf              
				If aEstrut[nJ] == "L_DELETED"
					If Len(aSX3[nI]) == nJ .and. aSX3[nI,nJ] != Nil .and. aSX3[nI,nJ] == .T.
						DbDelete()
					 Endif
				Endif
			Else 
				PutHelp("P"+aSX3[nI,3],aSX3[nI,40],aSX3[nI,40],aSX3[nI,40],.T.)	
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...") 
	EndIf
next nI        

Return(cTexto)       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()
LOCAL lOpen 	:= .F. 
LOCAL nLoop 	:= 0       

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. ) 
	If !Empty( Select( "SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep( 500 ) 
Next nLoop 

If !lOpen
	Aviso("Atenção !", "Não foi possível a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf            

Return( lOpen )
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UpdEmp   ³ Autor ³ Luciano Aparecido     ³ Data ³ 15.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Trata Empresa. Verifica as Empresas para Atualizar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PLS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function UpdEmp( aRecnoSM0 , lOpen )
		
Local cVar		:= Nil
Local oDlg		:= Nil
Local cTitulo	:= "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
Local lMark		:= .F.
Local oOk		:= LoadBitmap( GetResources() , "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo		:= LoadBitmap( GetResources() , "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk		:= Nil
Local bCode		:= {|| oDlg:End() , Processa( {|lEnd| PLSProc( @lEnd , aRecnoSM0 , lOpen ) } , "Processando " , "Aguarde , processando preparação dos arquivos" , .F. ) }
Local nI		:=0
Local aRecSM0	:={}

Private lChk	:= .F.
Private oLbx	:= Nil


If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
		
	aRecSM0:=FWLoadSM0()		

	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI 

	If Len( aRecnoSM0 ) == 0
   		Aviso( cTitulo, "Não existem bancos a consultar...", {"Ok"} )
	   	Return()
	Endif

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
	@ 10,10	LISTBOX oLbx VAR cVar FIELDS HEADER " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" SIZE 430,095 OF oDlg PIXEL ;
			ON dblClick( aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1] , oLbx:Refresh() )

	oLbx:SetArray( aRecnoSM0 )
	oLbx:bLine := {|| {Iif(	aRecnoSM0[oLbx:nAt,1],oOk,oNo)			,;
    	                   	aRecnoSM0[oLbx:nAt,2]					,;
        	               	aRecnoSM0[oLbx:nAt,3]					,;
            	           	aRecnoSM0[oLbx:nAt,4]					,;
                	       	aRecnoSM0[oLbx:nAt,5]					,;
                    	   	aRecnoSM0[oLbx:nAt,6]					,;
	                       	aRecnoSM0[oLbx:nAt,7]					,;
    	                   	aRecnoSM0[oLbx:nAt,8]					,;
        	               	Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))	}}
     
	@ 110,10 CHECKBOX oChk VAR lChk PROMPT "Marca/Desmarca" SIZE 60,007 PIXEL OF oDlg ON CLICK( aEval( aRecnoSM0 , {|x| x[1] := lChk } ) , oLbx:Refresh() )
 
	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTER
	
Endif 

Return()         

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun?ao    ³ GeraSX2  ³ Autor ³ Saude                 ³ Data ³04/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri?ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GeraSX2()
LOCAL cPath	 := ''		
LOCAL aSX2	 := {}
LOCAL aEstrut:= {}
LOCAL I		 := 0
LOCAL J		 := 0
LOCAL lSX2	 := .F.
LOCAL cAlias := ''
LOCAL cTexto := ""  

aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
            "X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
            "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

dbSelectArea("SX2")

SX2->(dbSetOrder(1))
If SX2->(DbSeek("B00")) .And. SX2->X2_NOME <> "Protocolo de Atendimento" 
	SX2->(RecLock("SX2",.F.))
	SX2->X2_NOME    := "Protocolo de Atendimento"
	SX2->X2_NOMESPA := "Protocolo de Atendimento"
	SX2->X2_NOMEENG := "Protocolo de Atendimento"
	SX2->( MsUnlock() )                         
	
	cTexto += 'Alterado a descrição da tabela "B00" com sucesso' + CHR(13) + CHR(10) 
EndIf

SX2->(dbGoTop())
cPath := SX2->X2_PATH
cEmpr := Substr(SX2->X2_ARQUIVO,4)


aAdd( aSX2,{	'B3S',; //X2_CHAVE
				cPath,; //X2_PATH
				'B3S'+cEmpr,; //X2_ARQUIVO
				'Protocolos RN 395',; //X2_NOME
				'Protocolos RN 395',; //X2_NOMESPA
				'Protocolos RN 395',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME
				'B3S_FILIAL+B3S_SUSEP+B3S_ANO+B3S_MES+B3S_DIA+B3S_CODIGO',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				33} ) //X2_MODULO

aAdd( aSX2,{	'B3B',; //X2_CHAVE
				cPath,; //X2_PATH
				'B3B'+cEmpr,; //X2_ARQUIVO
				'Motivo Atend PLS TMK',; //X2_NOME
				'Motivo Atend PLS TMK',; //X2_NOMESPA
				'Motivo Atend PLS TMK',; //X2_NOMEENG
				NIL,; //X2_DELET
				'C',; //X2_MODO
				NIL,; //X2_TTS
				NIL,; //X2_ROTINA
				'N',; //X2_PYME
				'B3B_FILIAL+B3B_CODIGO',; //X2_UNICO
				NIL,; //X2_MODOEMP
				NIL,; //X2_MODOUN
				33} ) //X2_MODULO
				
dbSelectArea( "SX2" )
dbSetOrder( 1 )

SX2->(DbSetOrder(1))
For i:= 1 To Len(aSX2)
	
	If !Empty(aSX2[i][1])
		
		If !MsSeek(aSX2[i,1])
			RecLock("SX2",.T.)
		Else
			RecLock("SX2",.F.)
		EndIf
		
		lSX2	:= .T.
		
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+CHR(13)+CHR(10)
			aAdd(aArqUpd,aSX2[i,1])
		EndIf
		
		For j:=1 To Len(aSX2[i])
			If FieldPos(aEstrut[j])>0 .And. aSX2[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		
		dbCommit()
		MsUnLock()
	EndIf
Next i

if lSX2
	cTexto += "As seguintes tabelas foram criadas/alteradas no SX2 : "+CHR(13)+CHR(10)+cAlias+CHR(13)+CHR(10)
endIf

Return (cTexto)          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSIX  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao generica para copia de dicionarios                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSIX()
Local aArea 		:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"B3S","1","B3S_FILIAL+B3S_SUSEP+B3S_ANO+B3S_MES+B3S_DIA+B3S_CODIGO","Reg.Ans+Mes+Ano+Dia+Seq.","Reg.Ans+Mes+Ano+Dia+Seq.","Reg.Ans+Mes+Ano+Dia+Seq.","U"," ","          ","S"})
AADD(aRegs,{"B3B","1","B3B_FILIAL+B3B_CODIGO","Filial+Código","Filial+Código","Filial+Código","U"," ","          ","S"})
AADD(aRegs,{"B00","3","B00_FILIAL+B00_MATRIC","Filial+Matrícula","Filial+Matrícula","Filial+Matrícula","U"," ","          ","S"})
AADD(aRegs,{"B00","4","B00_FILIAL+B00_NOMUSR","Filial+Nome Usuário","Filial+Nome Usuário","Filial+Nome Usuário","U"," ","          ","S"})                            

dbSelectArea("SIX")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(1)
 lInclui := !DbSeek(aRegs[i, 1] + aRegs[i, 2])
 If !lInclui
  TcInternal(60,RetSqlName(aRegs[i, 1]) + "|" + RetSqlName(aRegs[i, 1]) + aRegs[i, 2])
 Endif

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SIX", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "X3_ORDEM"
     Loop
    Else
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i


RestArea(aArea)
Return('SIX : ' + cTexto  + CHR(13) + CHR(10))     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXB ³ Autor ³ Alexander Santos		³ Data ³ 22/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao das consultas SXB	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ 				                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''
aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ B00PLS                                                                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSXB,{ "B00PLS",; 		// Alias
			"1",;			// Tipo
			"01",;			// Sequencia
			"DB",;			// Coluna
			"Protocolo",;	// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"B00"})			// Contem

aAdd(aSXB,{ "B00PLS",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Protocolo",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			''})		// Contem

aAdd(aSXB,{ "B00PLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Protocolo",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"B00->B00_COD"})		// Contem       

aAdd(aSXB,{ "B00PLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"02",;		// Coluna
			"Data Protoc.",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'B00->B00_DTPROT' } )		// Contem

aAdd(aSXB,{ "B00PLS",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"03",;		// Coluna
			"Hora Protoc",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'Substr(B00->B00_HRPROT,1,2)+":"+Substr(B00->B00_HRPROT,3,2)'})		// Contem

aAdd(aSXB,{ "B00PLS",; // Alias
			"5",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"B00->B00_COD"})	// Contem


aAdd(aSXB,{ "B00PLS",; // Alias
			"6",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"B00->B00_STATUS == '1' .And. B00->B00_TIPPRO == '1' .And. Empty(B00->B00_NUMGUI)"})	// Contem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ B00TMK                                                                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSXB,{ "B00TMK",; 		// Alias
			"1",;			// Tipo
			"01",;			// Sequencia
			"DB",;			// Coluna
			"Protocolo",;	// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"B00"})			// Contem

aAdd(aSXB,{ "B00TMK",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Protocolo",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			''})		// Contem

aAdd(aSXB,{ "B00TMK",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Protocolo",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"B00->B00_COD"})		// Contem       

aAdd(aSXB,{ "B00TMK",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"02",;		// Coluna
			"Data Protoc.",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'B00->B00_DTPROT' } )		// Contem

aAdd(aSXB,{ "B00TMK",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"03",;		// Coluna
			"Hora Protoc",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'Substr(B00->B00_HRPROT,1,2)+":"+Substr(B00->B00_HRPROT,3,2)'})		// Contem

aAdd(aSXB,{ "B00TMK",; // Alias
			"5",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"B00->B00_COD"})	// Contem


aAdd(aSXB,{ "B00TMK",; // Alias
			"6",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"B00->B00_STATUS == '1' .And. B00->B00_TIPPRO == '2' .And. Empty(B00->B00_CODATE)"})	// Contem
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ B3BTMK                                                                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aSXB,{ "B3BTMK",; 		// Alias
			"1",;			// Tipo
			"01",;			// Sequencia
			"DB",;			// Coluna
			"Código",;		// Desc Portugues
			"",;			// Desc Espanhol
			"",;			// Desc Ingles
			"B3B"})			// Contem

aAdd(aSXB,{ "B3BTMK",; // Alias
			"2",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Código",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			''})		// Contem

aAdd(aSXB,{ "B3BTMK",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"01",;		// Coluna
			"Código",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"B3B->B3B_CODIGO"})		// Contem       

aAdd(aSXB,{ "B3BTMK",; // Alias
			"4",;		// Tipo
			"01",;		// Sequencia
			"02",;		// Coluna
			"Descrição",; 	// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			'B3B->B3B_DESCRI' } )		// Contem


aAdd(aSXB,{ "B3BTMK",; // Alias
			"5",;		// Tipo
			"01",;		// Sequencia
			"",;		// Coluna
			"",;		// Desc Portugues
			"",;		// Desc Espanhol
			"",;		// Desc Ingles
			"B3B->B3B_CODIGO"})	// Contem
			
			
ProcRegua(Len(aSXB))
dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	
	If !MsSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	Endif
	cTexto += aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]+CHR(13)+CHR(10)
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc("Atualizando dicionário de consultas...")
Next i

cTexto := "Foram alteradas/criadas as seguintes consultas: "+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10) //

Return(cTexto) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ PLSAtuSX7³ Autor ³ Helio F. R. Lecchi    ³ Data ³ 17.11.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSX7()

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ""

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_CONDIC", "X7_PROPRI"}

aAdd(aSX7,{	'UC_MOTPLS',; 		// X7_CAMPO
			'001',;			// X7_SEQUENC
			'Posicione("B3B",1,xFilial("B3B") + M->UC_MOTPLS,"B3B_DESCRI")',;			// X7_REGRA
			'UC_DESCPLS',;			// X7_CDOMIN
			'P',;			// X7_TIPO
			'N',;			// X7_SEEK
			'BI4',;			// X7_ALIAS
			1,;			    // X7_ORDEM
			'',;			// X7_CHAVE
			'',;			// X7_CONDIC
			'S'})

dbSelectArea("SX7")
SX7->(DbSetOrder(1))
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !Msseek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
		Else
			RecLock("SX7",.F.)
		Endif
		For j:=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Gatilhos...")
	EndIf
Next i
cTexto := "Atualizado o gatilho para o campo UC_MOTPLS"+CHR(13)+CHR(10)+cTexto+CHR(13)+CHR(10)
Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSAtuSXA ³ Autor ³ Microsiga			    ³ Data ³ 11/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PLSAtuSXA()
LOCAL aSXA           := {}
LOCAL aEstrut        := {}
LOCAL i              := 0
LOCAL j              := 0
LOCAL lSXA	         := .F.
LOCAL cTexto         := ''
LOCAL cAlias         := ''

aEstrut:= { "XA_ALIAS","XA_ORDEM","XA_DESCRIC","XA_DESCSPA","XA_DESCENG","XA_PROPRI"} 

aAdd(aSXA,{	"B00",; //XA_ALIAS
      '1',; //XA_ORDEM
      'Informações gerais',; //XA_DESCRIC
      'Informações gerais',; //XA_DESCSPA
      'Informações gerais',; //XA_DESCENG
      'S'}) //XA_PROPRI

aAdd(aSXA,{	"B00",; //XA_ALIAS
      '2',; //XA_ORDEM
      'Guias',; //XA_DESCRIC
      'Guias',; //XA_DESCSPA
      'Guias',; //XA_DESCENG
      'S'}) //XA_PROPRI
      
aAdd(aSXA,{	"B00",; //XA_ALIAS
      '3',; //XA_ORDEM
      'Call Center',; //XA_DESCRIC
      'Call Center',; //XA_DESCSPA
      'Call Center',; //XA_DESCENG
      'S'}) //XA_PROPRI      

DBSELECTAREA("SXA")             
ProcRegua(Len(aSXA))

SXA->(DbSetOrder(1))
For i:= 1 To Len(aSXA)
	If !Empty(aSXA[i][1]+aSXA[i][2])
		If !MsSeek(aSXA[i][1]+aSXA[i][2])
			RecLock("SXA",.T.)
		Else
			RecLock("SXA",.F.)
		EndIf
		lSXA	:= .T.
		If !(aSXA[i,1]$cAlias)
			cAlias += aSXA[i,1]
			aAdd(aArqUpd,aSXA[i,1])
		EndIf
		For j:=1 To Len(aSXA[i])
			If FieldPos(aEstrut[j])>0 .And. aSXA[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSXA[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...("+aSXA[i,1]+")")
		ProcessMessage()
	EndIf
Next i

If lSXA
	cTexto := 'As seguintes tabelas foram criadas/alteradas no SXA : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto    
#INCLUDE "Protheus.ch"

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdEST07  ³ Autor ³Marcos V. Ferreira     ³ Data ³ 16.11.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao da tabela de saldos iniciais FIFO / LIFO       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaEST                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdEST07()

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| ESTProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ESTProc   ³ Autor ³Marcos V. Ferreira     ³ Data ³16/11/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao EST                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ESTProc(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 04 //SIGAEST
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			//-- Atualiza o dicionario de dados (SX2)
			IncProc(OemToAnsi('Analisando Dicionario de Dados...'))
			cTexto += ESTAtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += ESTAtuSX3()
			                    
			IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			cTexto += EstAtuSIX()

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ESTAtuSX2| Autor ³ Marcos V. Ferreira       ³Data³16.11.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processamento da gravacao do SX2 - Arquivos                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function ESTAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local n1Cnt  := 0
Local n2Cnt  := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME"}

ProcRegua(Len(aSX2))

DbSelectArea('SX2')
DbSetOrder(1)
MsSeek('SD8')
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

AAdd(aSX2,	{	'SCC',;							//Chave
				cPath,;							//Path
				'SCC'+cNome,;					//Nome do Arquivo
				'SALDOS INICIAIS FIFO  ',;		//Nome Port
				'SALDOS INICIALES FIFO  ',;		//Nome Esp
				'OPENING BALANCES FIFO  ',;		//Nome Ing
				0,;								//Delete
				'E',;							//Modo - (C)Compartilhado ou (E)Exclusivo
				'',;							//TTS
				'',;							//Rotina
				'S'})							//Pyme
		
For n1Cnt := 1 To Len(aSX2)
	If	!Empty(aSX2[n1Cnt,1])
		If !MsSeek(aSX2[n1Cnt,1])
			lSX2	:= .T.
			If	!(aSX2[n1Cnt,1]$cAlias)
				cAlias += aSX2[n1Cnt,1]+'/'
			EndIf
			RecLock('SX2',.T.)
			For n2Cnt := 1 To Len(aSX2[n1Cnt])
				If FieldPos(aEstrut[n2Cnt]) > 0
					FieldPut(FieldPos(aEstrut[n2Cnt]),aSX2[n1Cnt,n2Cnt])
				EndIf
			Next
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[n1Cnt,1]+cNome
			DbCommit()
			MsUnLock()
			IncProc('Atualizando Dicionario de Arquivos...')
		EndIf
	EndIf
Next
Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ESTAtuSX3 ³ Autor ³Marcos V. Ferreira     ³ Data ³16/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao EST                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ESTAtuSX3()
Local aEstrut      := {}
Local lSX3	       := .F.
Local cTexto       := ''
Local cReserv      := ''
Local cUsado       := ''
Local nI           := 0
Local lRet         := .T.
Local i            := 0
Local j            := 0 
Local cAlias       := ''
Local aSX3         := {}

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

If lRet

	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	
// -- CAMPO CC_FILIAL ------------------------------------------------------------------------

	If SX3->(MsSeek("BD_FILIAL"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		
	
	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"01",;							//Ordem
				"CC_FILIAL",;	    			//Campo
				"C",;							//Tipo
				2,;								//Tamanho
				0,;								//Decimal
				"Filial",;	 					//Titulo
				"Surcusal" ,;	 				//Titulo SPA
				"Branch",; 		     			//Titulo ENG
				"Filial",;	        		 	//Descricao
				"Surcusal",;    	        	//Descricao SPA
				"Branch",;		        	    //Descricao ENG
				"@!",;							//Picture
				"",;							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_PRODUTO ------------------------------------------------------------------------

	If SX3->(MsSeek("B2_COD"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		
	
	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"02",;							//Ordem
				"CC_PRODUTO",;	    			//Campo
				"C",;							//Tipo
				15,;							//Tamanho
				0,;								//Decimal
				"Produto",; 					//Titulo
				"Producto" ,;	 				//Titulo SPA
				"Product",; 	     			//Titulo ENG
				"Produto",;	        		 	//Descricao
				"Producto",;    	        	//Descricao SPA
				"Product",;		        	    //Descricao ENG
				"@!",;							//Picture
				"A228IniCpo().And.A228Desc()",;	//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"SB1",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	


// -- CAMPO CC_LOCAL --------------------------------------------------------------------------

	If SX3->(MsSeek("B2_LOCAL"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"03",;							//Ordem
				"CC_LOCAL",;	    			//Campo
				"C",;							//Tipo
				2,;								//Tamanho
				0,;								//Decimal
				"Armazem",; 					//Titulo
				"Deposito" ,;	 				//Titulo SPA
				"Warehouse",; 	     			//Titulo ENG
				"Armazem",;	        		 	//Descricao
				"Deposito",;    	        	//Descricao SPA
				"Warehouse",;	        	    //Descricao ENG
				"@!",;							//Picture
				"",;							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_SEQ ----------------------------------------------------------------------------

	If SX3->(MsSeek("BD_SEQ"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"04",;							//Ordem
				"CC_SEQ",;		    			//Campo
				"C",;							//Tipo
				6,;								//Tamanho
				0,;								//Decimal
				"Sequencial",; 					//Titulo
				"Secuencial" ,;	 				//Titulo SPA
				"Sequential",; 	     			//Titulo ENG
				"Numeracao Sequencial",;	 	//Descricao
				"Numero Secuencial",;        	//Descricao SPA
				"Sequential Number",;      	    //Descricao ENG
				"@!",;							//Picture
				"",;							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_DATA ---------------------------------------------------------------------------

	If SX3->(MsSeek("BD_SEQ"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"05",;							//Ordem
				"CC_DATA",;		    			//Campo
				"D",;							//Tipo
				8,;								//Tamanho
				0,;								//Decimal
				"Data Saldo",;					//Titulo
				"Fecha Saldo",;					//Titulo SPA
				"Balance Date",; 	    		//Titulo ENG
				"Data Saldo Inicial",;		 	//Descricao
				"Fecha Saldo Inicial",;     	//Descricao SPA
				"Beginning Balance Date",;		//Descricao ENG
				"",;							//Picture
				"",;							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_QINI ---------------------------------------------------------------------------

	If SX3->(MsSeek("BD_QINI"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"06",;							//Ordem
				"CC_QINI",;		    			//Campo
				"N",;							//Tipo
				12,;							//Tamanho
				2,;								//Decimal
				"Qtd.Inicio",; 					//Titulo
				"Ctd.Inicial",;	 				//Titulo SPA
				"Ini.Quantity",; 	    		//Titulo ENG
				"Quantidade Inicio",;		 	//Descricao
				"Cantidad Inicial",;        	//Descricao SPA
				"Initial Quantity",;      	    //Descricao ENG
				"@E 999,999,999.99",;			//Picture
				"Positivo().And.A228Quant()",;	//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_QINI2UM ------------------------------------------------------------------------

	If SX3->(MsSeek("BD_QINI2UM"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"07",;							//Ordem
				"CC_QINI2UM",;	    			//Campo
				"N",;							//Tipo
				12,;							//Tamanho
				2,;								//Decimal
				"Qtd.Ini 2aUM",;				//Titulo
				"Ctd.Ini 2aUM",;				//Titulo SPA
				"Ini.Qty S.U.",; 	    		//Titulo ENG
				"Quantidade Inicio 2aUM",;	 	//Descricao
				"Cantidad Inicial 2aUM",;     	//Descricao SPA
				"Ini. Quantity Meas Unit.",;	//Descricao ENG
				"@E 999,999,999.99",;			//Picture
				"Positivo().And.A228Quant()",;	//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	


// -- CAMPO CC_VINIFF1 ---------------------------------------------------------------------------

	If SX3->(MsSeek("BD_QINI"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"08",;							//Ordem
				"CC_VINIFF1",;	    			//Campo
				"N",;							//Tipo
				14,;							//Tamanho
				4,;								//Decimal
				"Cus.Ini.1a M",;				//Titulo
				"Cos.Ini.1Mon",;				//Titulo SPA
				"Int.Cst C1",;		    		//Titulo ENG
				"Custo Ini. na 1a. Moeda",;	 	//Descricao
				"Costo Ini. na 1a. Moneda",;   	//Descricao SPA
				"Initial Cost Currency 1",;		//Descricao ENG
				"@E 999,999,999.9999",;			//Picture
				"Positivo()",;					//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_VINIFF2 ---------------------------------------------------------------------------

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"09",;							//Ordem
				"CC_VINIFF2",;	    			//Campo
				"N",;							//Tipo
				14,;							//Tamanho
				4,;								//Decimal
				"Cus.Ini.2a M",;				//Titulo
				"Cos.Ini.2Mon",;				//Titulo SPA
				"Int.Cst C2",;		    		//Titulo ENG
				"Custo Ini. na 2a. Moeda",;	 	//Descricao
				"Costo Ini. na 2a. Moneda",;   	//Descricao SPA
				"Initial Cost Currency 2",;		//Descricao ENG
				"@E 999,999,999.9999",;			//Picture
				"Positivo()",;					//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_VINIFF3 ---------------------------------------------------------------------------

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"10",;							//Ordem
				"CC_VINIFF3",;	    			//Campo
				"N",;							//Tipo
				14,;							//Tamanho
				4,;								//Decimal
				"Cus.Ini.3a M",;				//Titulo
				"Cos.Ini.3Mon",;				//Titulo SPA
				"Int.Cst C3",;		    		//Titulo ENG
				"Custo Ini. na 3a. Moeda",;	 	//Descricao
				"Costo Ini. na 3a. Moneda",;   	//Descricao SPA
				"Initial Cost Currency 3",;		//Descricao ENG
				"@E 999,999,999.9999",;			//Picture
				"Positivo()",;					//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_VINIFF4 ---------------------------------------------------------------------------

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"11",;							//Ordem
				"CC_VINIFF4",;	    			//Campo
				"N",;							//Tipo
				14,;							//Tamanho
				4,;								//Decimal
				"Cus.Ini.4a M",;				//Titulo
				"Cos.Ini.4Mon",;				//Titulo SPA
				"Int.Cst C4",;		    		//Titulo ENG
				"Custo Ini. na 4a. Moeda",;	 	//Descricao
				"Costo Ini. na 4a. Moneda",;   	//Descricao SPA
				"Initial Cost Currency 4",;		//Descricao ENG
				"@E 999,999,999.9999",;			//Picture
				"Positivo()",;					//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	


// -- CAMPO CC_VINIFF5 ---------------------------------------------------------------------------

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"12",;							//Ordem
				"CC_VINIFF5",;	    			//Campo
				"N",;							//Tipo
				14,;							//Tamanho
				4,;								//Decimal
				"Cus.Ini.5a M",;				//Titulo
				"Cos.Ini.5Mon",;				//Titulo SPA
				"Int.Cst C5",;		    		//Titulo ENG
				"Custo Ini. na 5a. Moeda",;	 	//Descricao
				"Costo Ini. na 5a. Moneda",;   	//Descricao SPA
				"Initial Cost Currency 5",;		//Descricao ENG
				"@E 999,999,999.9999",;			//Picture
				"Positivo()",;					//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	


// -- CAMPO CC_QFIM ---------------------------------------------------------------------------

	If SX3->(MsSeek("BD_QFIM"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"13",;							//Ordem
				"CC_QFIM",;		    			//Campo
				"N",;							//Tipo
				12,;							//Tamanho
				2,;								//Decimal
				"Qtd.Final",; 					//Titulo
				"Ctd.Final",;	 				//Titulo SPA
				"End Quantity",; 	    		//Titulo ENG
				"Quantidade Inicio",;		 	//Descricao
				"Cantidad Inicial",;        	//Descricao SPA
				"Initial Quantity",;      	    //Descricao ENG
				"@E 999,999,999.99",;			//Picture
				"Positivo().And.A228Quant()",;	//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_QFIM2UM ------------------------------------------------------------------------

	If SX3->(MsSeek("BD_QFIM2UM"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"14",;							//Ordem
				"CC_QFIM2UM",;	    			//Campo
				"N",;							//Tipo
				12,;							//Tamanho
				2,;								//Decimal
				"Qtd.Fin.2aUM",;				//Titulo
				"Ctd.Fin.2aUM",;				//Titulo SPA
				"End.Qty S.U.",; 	    		//Titulo ENG
				"Quantidade Final 2aUM",;	 	//Descricao
				"Cantidad Final 2aUM",;     	//Descricao SPA
				"End. Quantity Meas Unit.",;	//Descricao ENG
				"@E 999,999,999.99",;			//Picture
				"Positivo().And.A228Quant()",;	//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	


// -- CAMPO CC_VFIMFF1 ---------------------------------------------------------------------------

	If SX3->(MsSeek("BD_QFIM"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"15",;							//Ordem
				"CC_VFIMFF1",;	    			//Campo
				"N",;							//Tipo
				14,;							//Tamanho
				4,;								//Decimal
				"Cus.Fin.1a M",;				//Titulo
				"Cos.Fin.1Mon",;				//Titulo SPA
				"End Cst C1",;		    		//Titulo ENG
				"Custo Fin. na 1a. Moeda",;	 	//Descricao
				"Costo Fin. na 1a. Moneda",;   	//Descricao SPA
				"End Cost Currency 1",;			//Descricao ENG
				"@E 999,999,999.9999",;			//Picture
				"Positivo()",;					//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_VFIMFF2 ---------------------------------------------------------------------------

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"16",;							//Ordem
				"CC_VFIMFF2",;	    			//Campo
				"N",;							//Tipo
				14,;							//Tamanho
				4,;								//Decimal
				"Cus.Fin.2a M",;				//Titulo
				"Cos.Fin.2Mon",;				//Titulo SPA
				"End.Cst C2",;		    		//Titulo ENG
				"Custo Fin. na 2a. Moeda",;	 	//Descricao
				"Costo Fin. na 2a. Moneda",;   	//Descricao SPA
				"End Cost Currency 2",;			//Descricao ENG
				"@E 999,999,999.9999",;			//Picture
				"Positivo()",;					//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_VFIMFF3 ---------------------------------------------------------------------------

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"17",;							//Ordem
				"CC_VFIMFF3",;	    			//Campo
				"N",;							//Tipo
				14,;							//Tamanho
				4,;								//Decimal
				"Cus.Fin.3a M",;				//Titulo
				"Cos.Fin.3Mon",;				//Titulo SPA
				"End Cst C3",;		    		//Titulo ENG
				"Custo Fin. na 3a. Moeda",;	 	//Descricao
				"Costo Fin. na 3a. Moneda",;   	//Descricao SPA
				"End Cost Currency 3",;			//Descricao ENG
				"@E 999,999,999.9999",;			//Picture
				"Positivo()",;					//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_VFIMFF4 ---------------------------------------------------------------------------

 	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"18",;							//Ordem
				"CC_VFIMFF4",;	    			//Campo
				"N",;							//Tipo
				14,;							//Tamanho
				4,;								//Decimal
				"Cus.Fin.4a M",;				//Titulo
				"Cos.Fin.4Mon",;				//Titulo SPA
				"End.Cst C4",;		    		//Titulo ENG
				"Custo Fin. na 4a. Moeda",;	 	//Descricao
				"Costo Fin. na 4a. Moneda",;   	//Descricao SPA
				"End Cost Currency 4",;			//Descricao ENG
				"@E 999,999,999.9999",;			//Picture
				"Positivo()",;					//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	


// -- CAMPO CC_VFIMFF5 ---------------------------------------------------------------------------

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"19",;							//Ordem
				"CC_VFIMFF5",;	    			//Campo
				"N",;							//Tipo
				14,;							//Tamanho
				4,;								//Decimal
				"Cus.Fin.5a M",;				//Titulo
				"Cos.Fin.5Mon",;				//Titulo SPA
				"End Cst C5",;		    		//Titulo ENG
				"Custo Fin. na 5a. Moeda",;	 	//Descricao
				"Costo Fin. na 5a. Moneda",;   	//Descricao SPA
				"End Cost Currency 5",;			//Descricao ENG
				"@E 999,999,999.9999",;			//Picture
				"Positivo()",;					//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_STATUS ----------------------------------------------------------------------------

	If SX3->(MsSeek("BD_STATUS"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"20",;							//Ordem
				"CC_STATUS",;	    			//Campo
				"C",;							//Tipo
				1,;								//Tamanho
				0,;								//Decimal
				"Status",;						//Titulo
				"Status",;						//Titulo SPA
				"Status",;		    			//Titulo ENG
				"Status",;					 	//Descricao
				"Status",; 					  	//Descricao SPA
				"Status",;						//Descricao ENG
				"",;							//Picture
				"Pertence('AE ')",;				//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	


// -- CAMPO CC_OP -----------------------------------------------------------------------------

	If SX3->(MsSeek("BD_OP"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"21",;							//Ordem
				"CC_OP",;		    			//Campo
				"C",;							//Tipo
				13,;							//Tamanho
				0,;								//Decimal
				"Ordem Produc",;				//Titulo
				"Orden Produc",;				//Titulo SPA
				"Prod. Order",; 	    		//Titulo ENG
				"Ordem de Producao",;		 	//Descricao
				"Orden de Produccion",;     	//Descricao SPA
				"Production Order",;			//Descricao ENG
				"@9",;							//Picture
				"",;							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

// -- CAMPO CC_DTORIG---------------------------------------------------------------------------

	If SX3->(MsSeek("BD_SEQ"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		

	Aadd(aSX3,{	"SCC",;							//Arquivo
		 		"22",;							//Ordem
				"CC_DTORIG",;	    			//Campo
				"D",;							//Tipo
				8,;								//Tamanho
				0,;								//Decimal
				"Dt.Orig. Lote",;				//Titulo
				"Fch.Orig. Lote",;				//Titulo SPA
				"Dt.Orig. Lot",; 	    		//Titulo ENG
				"Data Original do Lote",;	 	//Descricao
				"Fecha Original do Lote",;     	//Descricao SPA
				"Date Original Lot",;	     	//Descricao ENG
				"",;							//Picture
				"",;							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"S",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	

	If SX3->(MsSeek("BD_STATUS"))
		For nI := 1 To SX3->(FCount())
			If "X3_RESERV" $ SX3->(FieldName(nI))
				cReserv := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
			If "X3_USADO"  $ SX3->(FieldName(nI))
				cUsado  := SX3->(FieldGet(FieldPos(FieldName(nI))))
			EndIf
		Next 							
	EndIf		

SX3->(DbSetOrder(1))
SX3->(MsSeek("SD8"+"Z",.T.))
SX3->(dbSkip(-1))
cOrdem  := Soma1(SX3->X3_ORDEM)

// -- CAMPO D8_QFIMDEV ------------------------------------------------------------------------
	Aadd(aSX3,{	"SD8",;							//Arquivo
		 		cOrdem,;						//Ordem
				"D8_QFIMDEV",;	    			//Campo
				"N",;							//Tipo
				14,;							//Tamanho
				2,;								//Decimal
				"Qtd.Devolucao",;				//Titulo
				"Ctd.Devolucao" ,;				//Titulo SPA
				"Ini.Devolucao",;     			//Titulo ENG
				"Qtd.Devolucao Final",; 	 	//Descricao
				"Ctd.Devolucao Final",;       	//Descricao SPA
				"Ini.Devolucao Final",;    	    //Descricao ENG
				"@E 999,999,999.99",;			//Picture
				"",;							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"",;							//VISUAL
				"",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;						    //CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"S"})							//PYME 	


EndIf

ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
			MsUnLock()
			IncProc("Atualizando Dicionario de Dados...") //
		Endif
	EndIf
Next i

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³EstAtuSIX ³ Autor ³Marcos V. Ferreira     ³ Data ³17/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao EST                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function EstAtuSIX()
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

	aadd(aSIX,{"SCC",;   														//Indice
				"1",;     														//Ordem
				"CC_FILIAL+CC_PRODUTO+CC_LOCAL+CC_DATA",;						//Chave
				"Produto+Local+Data",;											//Descicao Port.
				"Producto+Deposito+Data+Sequencia",;							//Descicao Spa.
				"Product+Warehouse+Data+Sequencia",;							//Descicao Eng.
				"S",; 															//Proprietario
				"",;  															//F3
				"",;  															//NickName
				"S"}) 															//ShowPesq
				
	aadd(aSIX,{"SCC",;   														//Indice
				"2",;     														//Ordem
				"CC_FILIAL+CC_PRODUTO+CC_LOCAL+CC_SEQ+CC_DATA",;				//Chave
				"Produto+Local+Sequencial+Data",;								//Descicao Port.
				"Producto+Deposito+Sequencial+Data",;							//Descicao Spa.
				"Product+Warehouse+Sequencial+Data",;							//Descicao Eng.
				"S",; 															//Proprietario
				"",;  															//F3
				"",;  															//NickName
				"S"}) 															//ShowPesq
	
	aadd(aSIX,{"SCC",;   														//Indice
				"3",;     														//Ordem
				"CC_FILIAL+CC_STATUS",;											//Chave
				"Data",;														//Descicao Port.
				"Data",;														//Descicao Spa.
				"Data",;														//Descicao Eng.
				"S",; 															//Proprietario
				"",;  															//F3
				"",;  															//NickName
				"S"}) 															//ShowPesq


ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao EST                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

Local lOpen := .F. 
Local nLoop := 0 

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
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen )
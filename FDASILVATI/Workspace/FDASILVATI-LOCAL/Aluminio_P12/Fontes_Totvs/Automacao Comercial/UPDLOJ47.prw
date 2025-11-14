#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLOJ47.CH"

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdTelServ³ Autor ³Michel W. Mosca        ³ Data ³ 03/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas para utilizacao do TeleAtendimento.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MP8                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpdLoj47()

cArqEmp     := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002) //"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0003 //"Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| UpdDB(@lEnd)},STR0004,STR0005,.F.),oMainWnd:End() , STR0006),oMainWnd:End()) //"Processando"###"Aguarde, processando preparação dos arquivos"###"Atualização efetuada!"

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdDB        ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa as rotina de criacao no dicionario de dados na ordemº±±
±±º          |correta.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdDB(lEnd)                      
Local cFile     :=""									//Nome do arq. de log
Local cMask     := STR0007 								//"Arquivos Texto (*.TXT) |*.txt|" 
Local cTexto    := ''									//Texto a ser gravado no Log
Local nRecno    := 0									//Nr. do registro
Local nI        := 0									//Usada em lacos For...Next
Local nX        := 0									//Usada em lacos For...Next
Local aRecnoSM0 := {}     								//Array com os Recnos da tab. de empresas
Local lOpen     := .F.									//Indica se conseguiu fazer a abertura

ProcRegua(1)
IncProc(STR0008) //"Verificando integridade dos dicionários...."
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
			nModulo := 24 // SIGALOJ
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			
			ProcRegua(8)

			// Cria os campos do arquivo no dicionário
			cTexto += STR0010 + CRLF	// "Criando campos da tabela SLR e SL2 no dicionário de dados"
			UpdSX3() 
			
			// Cria gatilhos das tabelas AGA, AGB
			cTexto += STR0021 + CRLF	// "Adicionando índice número 5 na tabela AB6 e índice número 6 na tabela AB7"
			UpdSIX()			
						
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen
			
			cTexto := STR0012+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0013 From 3,0 to 340,417 PIXEL //"Atualizacao concluida com sucesso"
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 		

    EndIf
EndIf   
lEnd := .T.     

Return .T.  
                           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MyOpenSM0Ex()

Local lOpen := .F.		//Indica se conseguiu fazer a abertura
Local nLoop := 0 		//Usada em lacos For...Next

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
	Aviso( STR0002, STR0014, { "Ok" }, 2 )  //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen )    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX3       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os campos das tabelas no dicionario de dados.          º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSX3()
Local aSX3   		:= {}
Local aEstrut		:= {}
Local i      		:= 0
Local j      		:= 0
Local lSX3	 		:= .F.
Local cNum			:= ""
Local cAlias 		:= '' 
Local nX       		:= 0	            // Contador para laco
Local cUsadoKey		:= ""				// String que servira para cadastrar um campo como "USADO" em campos chave
Local cReservKey	:= ""				// String que servira para cadastrar um campo como "Reservado" em campos chave
Local cUsadoObr		:= ""				// String que servira para cadastrar um campo como "USADO" em campos obrigatorios
Local cReservObr	:= ""				// String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
Local cUsadoOpc		:= ""				// String que servira para cadastrar um campo como "USADO" em campos opcionais
Local cReservOpc	:= ""				// String que servira para cadastrar um campo como "Reservado" em campos opcionais
Local cUsadoNao		:= ""				// String que servira para cadastrar um campo como "USADO" em campos fora de uso
Local cReservNao	:= ""				// String que servira para cadastrar um campo como "Reservado" em campos fora de uso
Local aPHelpPor		:= {}

dbSelectArea("SX3")
SX3->(DbSetOrder(2))

If SX3->( dbSeek("A1_COD") ) //Este campo eh chave
	cUsadoKey	:= SX3->X3_USADO
	cReservKey	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_NOME") ) //Este campo eh obrigatorio e permite alterar
	cUsadoObr	:= SX3->X3_USADO
	cReservObr	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_DDI") ) //Este campo eh opcional e permite alterar
	cUsadoOpc	:= SX3->X3_USADO
	cReservOpc	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("A1_FILIAL") ) //Este campo nao eh usado
	cUsadoNao	:= SX3->X3_USADO
	cReservNao	:= SX3->X3_RESERV
EndIf

aEstrut := {	"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
				"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
				"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
				"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"	}

DbSetOrder(1)
DbSeek( "SL3" )
DbSkip(-1)
cNum := SX3->X3_ORDEM
				
If !DbSeek("L2_FDTMONT")				
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"SL2",;						// Arquivo
				cNum,;						// Ordem
				"L2_FDTMONT",;				// Campo
				"D",;						// Tipo
				8,;							// Tamanho
				0,;							// Decimal
				"Dt. Montagem",;			// Titulo
				"Dt. Montagem",;			// Titulo SPA
				"Dt. Montagem",;			// Titulo ENG
				"Data de montagem",;		// Descricao
				"Data de montagem",;		// Descricao SPA
				"Data de montagem",;		// Descricao ENG
				"",;						// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€ ",;		   	// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"þA",;						// RESERV
				"",;						// CHECK
				"S",;						// TRIGGER
				"S",;						// PROPRI
				"S",;						// BROWSE
				"",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER                       
				
	aPHelpPor := {	"Data de montagem do produto."	,;
					"Utilizada para a geração de "	,;
					"ordem de serviço."				}
	PutHelp("PL2_FDTMONT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

If SX3->(DbSeek( "LR_FDTENTR" ) )
	RecLock( "SX3", .F. )
	Replace SX3->X3_VALID	With "Lj7VLRENTR()"	
	SX3->(MsUnLock())
EndIf

DbSetOrder(1)
DbSeek( "SLT" )
DbSkip(-1)
cNum := SX3->X3_ORDEM

If !DbSeek( "LR_FDTMONT" )			
	cNum := Soma1( cNum, 2 )

	Aadd(aSX3,{"SLR",;						// Arquivo
				cNum,;						// Ordem
				"LR_FDTMONT",;				// Campo
				"D",;						// Tipo
				8,;							// Tamanho
				0,;							// Decimal
				"Dt. Montagem",;			// Titulo
				"Dt. Montagem",;			// Titulo SPA
				"Dt. Montagem",;			// Titulo ENG
				"Data de montagem",;		// Descricao
				"Data de montagem",;		// Descricao SPA
				"Data de montagem",;		// Descricao ENG
				"",;						// Picture
				"Lj7VLRMONT()",;			// VALID
				"€€€€€€€€€€€€€€ ",;			// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"þA",;			   			// RESERV
				"",;						// CHECK
				"S",;						// TRIGGER
				"S",;						// PROPRI
				"S",;						// BROWSE
				"",;						// VISUAL
				"",;						// CONTEXT
				"",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER	 
				
	aPHelpPor := {	"Data de montagem do produto."	,;
					"Utilizada para a geração de "	,;
					"ordem de serviço."				}
					
	PutHelp("PLR_FDTMONT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)															
EndIf

DbSetOrder(1)
DbSeek( "SB6" )
DbSkip(-1)
cNum := SX3->X3_ORDEM

If !DbSeek( "B5_MONTA" )
	cNum := Soma1( cNum, 2 )
	
	Aadd(aSX3,{"SB5",;								// Arquivo
				cNum,;								// Ordem
				"B5_MONTA",;						// Campo
				"C",;								// Tipo
				1,;									// Tamanho
				0,;									// Decimal
				"Montagem",;						// Titulo
				"Montagem",;						// Titulo SPA
				"Montagem",;						// Titulo ENG
				"Efetua montagem?",;				// Descricao
				"Efetua montagem?",;				// Descricao SPA
				"Efetua montagem?",;				// Descricao ENG
				"9",;								// Picture
				"Vazio() .Or. Pertence('12')",;		// VALID
				"€€€€€€€€€€€€€€ ",;		   			// USADO
				"",;								// RELACAO
				"",;								// F3
				1,;									// NIVEL
				"þA",;								// RESERV
				"",;								// CHECK
				"S",;								// TRIGGER
				"S",;								// PROPRI
				"S",;								// BROWSE
				"",;								// VISUAL
				"",;								// CONTEXT
				"",;								// OBRIGAT
				"",;								// VLDUSER
				"1=Sim;2=Nao",;						// CBOX
				"1=Sim;2=Nao",;						// CBOX SPA
				"1=Sim;2=Nao",;						// CBOX ENG
				"",;								// PICTVAR
				"",;								// WHEN
				"",;								// INIBRW
				"",;								// SXG				
				""})								// FOLDER
	aPHelpPor := {"Se o produto precisa que seja"," efetuada uma montagem."}
	PutHelp("PB5_MONTA",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

DbSetOrder(1)
DbSeek( "AB7" )
DbSkip(-1)
cNum := SX3->X3_ORDEM

If !DbSeek( "AB6_NUMLOJ" )
	cNum := Soma1( cNum, 2 )
	
	Aadd(aSX3,{"AB6",;								// Arquivo
				cNum,;								// Ordem
				"AB6_NUMLOJ",;						// Campo
				"C",;								// Tipo
				6,;									// Tamanho
				0,;									// Decimal
				"Orc. Loja",;						// Titulo
				"Orc. Loja",;						// Titulo SPA
				"Orc. Loja",;						// Titulo ENG
				"Orçamento SIGALOJA",;				// Descricao
				"Orçamento SIGALOJA",;				// Descricao SPA
				"Orçamento SIGALOJA",;				// Descricao ENG
				"@!",;								// Picture
				"",;									// VALID
				"€€€€€€€€€€€€€€€",;		   			// USADO
				"",;									// RELACAO
				"",;									// F3
				1,;									// NIVEL
				"þA",;								// RESERV
				"",;									// CHECK
				"S",;								// TRIGGER
				"S",;								// PROPRI
				"N",;								// BROWSE
				"",;									// VISUAL
				"",;									// CONTEXT
				"",;									// OBRIGAT
				"",;									// VLDUSER
				"",;									// CBOX
				"",;									// CBOX SPA
				"",;									// CBOX ENG
				"",;									// PICTVAR
				"",;									// WHEN
				"",;									// INIBRW
				"",;									// SXG				
				""})								// FOLDER
	aPHelpPor := {"Orçamento no SIGALOJA."}
	PutHelp("PAB6_NUMLOJ",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

SX3->( DbSetOrder(1) )
SX3->( DbSeek( "AB8" ) )
SX3->( DbSkip(-1) )
cNum := SX3->X3_ORDEM

If !SX3->( DbSeek( "AB7_CODCONT" ) )
	cNum := Soma1( cNum, 2 )
	
	Aadd(aSX3,{"AB7",;								// Arquivo
				cNum,;								// Ordem
				"AB7_CODCONT",;						// Campo
				"C",;								// Tipo
				6,;									// Tamanho
				0,;									// Decimal
				"Contato",;							// Titulo
				"Contato",;							// Titulo SPA
				"Contato",;							// Titulo ENG
				"Codigo do contato",;				// Descricao
				"Codigo do contato",;				// Descricao SPA
				"Codigo do contato",;				// Descricao ENG
				"@!",;								// Picture
				'Vazio() .Or. TkVldContato("SA1", M->AB6_CODCLI+M->AB6_LOJA)',;	// VALID
				"€€€€€€€€€€€€€€ ",;		  			// USADO
				"",;								// RELACAO
				"CNTOS",;							// F3
				1,;									// NIVEL
				"þA",;								// RESERV
				"",;								// CHECK
				"",;								// TRIGGER
				"S",;								// PROPRI
				"S",;								// BROWSE
				"S",;								// VISUAL
				"R",;								// CONTEXT
				"N",;								// OBRIGAT
				"",;								// VLDUSER
				"",;								// CBOX
				"",;								// CBOX SPA
				"",;								// CBOX ENG
				"",;								// PICTVAR
				"",;								// WHEN
				"",;								// INIBRW
				"",;								// SXG				
				""})								// FOLDER
	aPHelpPor := {"Código do contato da entrega/montagem."}
	PutHelp("PAB7_CODCONT",aPHelpPor,aPHelpPor,aPHelpPor,.T.)								
EndIf

If SX3->(DbSeek( "LR_NSERIE" ) )
	RecLock( "SX3", .F. )
	Replace SX3->X3_VALID	With "Lj7Serial() .And. Lj7VLRSERIE()"
	SX3->(MsUnLock())
EndIf

ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(PadR(aSX3[i,3], Len(X3_CAMPO)))
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				if aScan(aArqUpd, aSX3[i,1] ) == 0
					aAdd(aArqUpd,aSX3[i,1])
				endif				
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0016)//"Atualizando Dicionario de Dados..."
		EndIf
	EndIf
Next i    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a estrutura do banco de dados, conforme o dicionário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)
	IncProc( dtoc( Date() )+" "+Time()+" "+STR0017+aArqUpd[nX])//"Inicio Atualizando Estruturas "
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf
	X31UpdTable(aArqUpd[nx])
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(STR0002,STR0018+ aArqUpd[nx] + STR0019,{STR0020},2)//"Ocorreu um erro desconhecido durante a atualizacao da tabela : " ## ". Verifique a integridade do dicionario e da tabela." ## "Continuar"
	EndIf
	IncProc( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
	Conout( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
Next nX       

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSXI       ºAutor  ³Vendas CRM       º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os indices no dicionario de dados.                     º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSIX()
Local aSXI 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"INDICE",	"ORDEM", 	"CHAVE", 	"DESCRICAO",; 	//Estrutura do SXA
					"DESCSPA",	"DESCENG",	"PROPRI",	"F3",;
					"NICKNAME", "SHOWPESQ"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens
Local nCols																		//Colunas

AAdd(aSXI,{	"AB6",; 								//INDICE
			"5",;									//ORDEM 
			"AB6_FILIAL+AB6_NUMLOJ",;				//CHAVE
			"Orc. Loja",;							//DESCRICAO
			"Orc. Loja",;							//DESCSPA
			"Orc. Loja",;							//DESCENG
			"S",;  									//PROPRI
			"",;									//F3
			"",;									//NICKNAME
			"S"})									//SHOWPESQ
			
AAdd(aSXI,{	"AB7",; 								//INDICE
			"6",;									//ORDEM 
			"AB7_FILIAL+AB7_CODCON",;				//CHAVE
			"Contato",;								//DESCRICAO
			"Contato",;								//DESCSPA
			"Contato",;								//DESCENG
			"S",;  									//PROPRI
			"",;									//F3
			"",;									//NICKNAME
			"S"})									//SHOWPESQ			

dbSelectArea("SIX")
dbSetOrder(1)
nItens := Len(aSXI)
For nCount := 1 To nItens  
	If !dbSeek(aSXI[nCount][1] + aSXI[nCount][2])
		RecLock("SIX",.T.)
		For nCols:=1 To Len(aSXI[nCount])
			If FieldPos(aEstrut[nCols])>0
				FieldPut(FieldPos(aEstrut[nCols]),aSXI[nCount,nCols])
			EndIf
		Next nCols
		dbCommit()
		MsUnLock()			
	EndIf
Next nCount

Return Nil 
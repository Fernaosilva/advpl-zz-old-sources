#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLOJ48.CH"

#define X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#define X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#define X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³UpdTelServ³ Autor ³Michel W. Mosca        ³ Data ³ 03/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Atualizacao das tabelas para utilizacao do TeleAtendimento ³±±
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
User Function UpdLoj48()

cArqEmp     := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002) // "Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !" "Atenção"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0003 // "Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| UpdDB(@lEnd)},STR0004,STR0005,.F.),oMainWnd:End() , STR0006),oMainWnd:End()) // "Processando" "Aguarde, processando preparação dos arquivos" "Atualização efetuada!"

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
Local cMask     := STR0007 + " (*.TXT) |*.txt|" // "Arquivos Texto"
Local cTexto    := ''									//Texto a ser gravado no Log
Local nRecno    := 0									//Nr. do registro
Local nI        := 0									//Usada em lacos For...Next
Local nX        := 0									//Usada em lacos For...Next
Local aRecnoSM0 := {}     								//Array com os Recnos da tab. de empresas
Local lOpen     := .F.									//Indica se conseguiu fazer a abertura

ProcRegua(1)
IncProc(STR0008) // "Verificando integridade dos dicionários...."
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
			nModulo := 13 //SIGATMK
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009 + ": "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) // "Empresa"
			
			ProcRegua(8)
			
			// Cria os campos do arquivo no dicionário
			cTexto += STR0010 + CRLF // "Criando campos da tabela MD3 e MD4 no dicionário de dados"
			UpdSX3() 			

			// Cria os parâmetros
			cTexto += STR0011 + CRLF // "Criando parâmetros: MV_LJILLIP, MV_LJILLPO, MV_LJILLEN, MV_LJILLCO, MV_LJILLBR, MV_LJILLIM, MV_LJILLDO, MV_LJILLAC, MV_LJILLKT, MV_LJILJLO, MV_LJILVLO"
			UpdSX6()
			
			cTexto += STR0012 + CRLF // "Selecionando tabelas de geração de carga padrões"
			UpdSX5()			

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen
			
			cTexto := STR0013 + CHR(13) + CHR(10) + cTexto // "Log da atualizacao"
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE STR0014 From 3,0 to 340,417 PIXEL // "Atualizacao concluida com sucesso"
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL // Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL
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
	Aviso( STR0015, STR0016, { "Ok" }, 2 ) // "Atencao !" "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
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

DbSelectArea("SX3")
SX3->(DbSetOrder(2))

If SX3->( DbSeek("A1_COD") ) //Este campo eh chave
	cUsadoKey	:= SX3->X3_USADO
	cReservKey	:= SX3->X3_RESERV
EndIf

If SX3->( DbSeek("A1_NOME") ) //Este campo eh obrigatorio e permite alterar
	cUsadoObr	:= SX3->X3_USADO
	cReservObr	:= SX3->X3_RESERV
EndIf

If SX3->( DbSeek("A1_DDI") ) //Este campo eh opcional e permite alterar
	cUsadoOpc	:= SX3->X3_USADO
	cReservOpc	:= SX3->X3_RESERV
EndIf

If SX3->( DbSeek("A1_FILIAL") ) //Este campo nao eh usado
	cUsadoNao	:= SX3->X3_USADO
	cReservNao	:= SX3->X3_RESERV
EndIf

aEstrut := {	"X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
				"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
				"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
				"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"	}

DbSetOrder(1)
DbSeek( "MD5" )
DbSkip(-1)
cNum := SX3->X3_ORDEM

DbSetOrder(2)				
If SX3->( !DbSeek("MD4_AMBPAI") )
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"MD4",;												// Arquivo
				cNum,;												// Ordem
				"MD4_AMBPAI",;										// Campo
				"C",;												// Tipo
				3,;													// Tamanho
				0,;													// Decimal
				STR0017,;											// Titulo "Amb. Pai"
				STR0017,;											// Titulo SPA
				STR0017,;											// Titulo ENG
				STR0018,;											// Descricao "Ambiente pai"
				STR0018,;											// Descricao SPA
				STR0018,;											// Descricao ENG
				"@E 999",;											// Picture
				'Vazio() .Or. ExistCPO( "MD4", M->MD4_AMBPAI )',;	// VALID
				"€€€€€€€€€€€€€€",; 									// USADO
				"",;												// RELACAO
				"MD4",;												// F3
				1,;													// NIVEL
				"þA",;												// RESERV
				"",;												// CHECK
				"",;												// TRIGGER
				"S",;												// PROPRI
				"S",;												// BROWSE
				"A",;												// VISUAL
				"R",;												// CONTEXT
				"N",;												// OBRIGAT
				"",;												// VLDUSER
				"",;												// CBOX
				"",;												// CBOX SPA
				"",;												// CBOX ENG
				"",;												// PICTVAR
				"",;												// WHEN
				"",;												// INIBRW
				"",;												// SXG
				""})												// FOLDER	
EndIf

DbSetOrder(1)
DbSeek( "MD4" )
DbSkip(-1)
cNum := SX3->X3_ORDEM

DbSetOrder(2)				
If SX3->( !DbSeek("MD3_NOMAMB") )
	cNum := Soma1( cNum, 2 )
	Aadd(aSX3,{"MD3",;						// Arquivo
				cNum,;						// Ordem
				"MD3_NOMAMB",;				// Campo
				"C",;						// Tipo
				60,;						// Tamanho
				0,;							// Decimal
				STR0019,;					// Titulo "Nome amb."
				STR0019,;					// Titulo SPA "Nome amb."
				STR0019,;					// Titulo ENG "Nome amb."
				STR0020,;					// Descricao "Nome do ambiente"
				STR0020,;					// Descricao SPA
				STR0020,;					// Descricao ENG
				"",;						// Picture
				"",;						// VALID
				"€€€€€€€€€€€€€€",; 			// USADO
				"",;						// RELACAO
				"",;						// F3
				1,;							// NIVEL
				"þA",;						// RESERV
				"",;						// CHECK
				"",;						// TRIGGER
				"S",;						// PROPRI
				"S",;						// BROWSE
				"A",;						// VISUAL
				"R",;						// CONTEXT
				"N",;						// OBRIGAT
				"",;						// VLDUSER
				"",;						// CBOX
				"",;						// CBOX SPA
				"",;						// CBOX ENG
				"",;						// PICTVAR
				"",;						// WHEN
				"",;						// INIBRW
				"",;						// SXG
				""})						// FOLDER	
EndIf

DbSetOrder(2)
If SX3->(DbSeek( "MD3_TIPO" ))
	RecLock( "SX3", .F. )
	Replace SX3->X3_CBOX With STR0021 // "I=Integração;E=Conexão Específica;R=RPC"
	Replace SX3->X3_CBOXSPA With STR0021 // "I=Integração;E=Conexão Específica;R=RPC"
	Replace SX3->X3_CBOXENG With STR0021 // "I=Integração;E=Conexão Específica;R=RPC"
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
			IncProc(STR0022) // "Atualizando Dicionario de Dados..."
		EndIf
	EndIf
Next i    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a estrutura do banco de dados, conforme o dicionário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)
	IncProc( dtoc( Date() )+" "+Time()+" "+STR0023 + " " + aArqUpd[nX]) // "Inicio Atualizando Estruturas"
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf
	X31UpdTable(aArqUpd[nx])
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(STR0015,STR0024 + " : "+ aArqUpd[nx] + ". " + STR0025,{STR0026},2) // "Atenção!" "Ocorreu um erro desconhecido durante a atualizacao da tabela" "Verifique a integridade do dicionario e da tabela." "Continuar"
	EndIf
	IncProc( dtoc( Date() )+" "+Time()+" "+STR0027 + " "+aArqUpd[nx]) // "Fim Atualizando Estruturas"
	Conout( dtoc( Date() )+" "+Time()+" "+STR0027 + " "+aArqUpd[nx]) // "Fim Atualizando Estruturas"
Next nX       

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ModAtuSX6 ³ Autor ³  Vendas e CRM    		³ Data ³09/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDLOJ17				                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function UpdSX6()

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= {	"X6_FIL",;
			"X6_VAR",;
			"X6_TIPO",;
			"X6_DESCRIC",;
			"X6_DESC1",;			
			"X6_DESC2",;			
			"X6_DSCSPA",;
			"X6_DSCSPA1",;			
			"X6_DSCSPA2",;
			"X6_DSCENG",;
			"X6_DSCENG1",;
			"X6_DSCENG2",;
			"X6_CONTEUD",;
			"X6_CONTSPA",;
			"X6_CONTENG",;
			"X6_PROPRI",;
			"X6_PYME"}

AADD(aSx6,{	"  ",;
			"MV_LJILTPA",;
			"C",;
			STR0028,; // "Caminho temporario onde sera armazenado os"
			STR0029,; // "arquivos da carga."
			"",;
			STR0028,; // "Caminho temporario onde sera armazenado os"
			STR0029,; // "arquivos da carga."
			"",;
			STR0028,; // "Caminho temporario onde sera armazenado os"
			STR0029,; // "arquivos da carga."
			"",;			
			"\Temp\",;
			"\Temp\",;
			"\Temp\",;
			"S",;
			"S"})
			
AADD(aSx6,{	"  ",;
			"MV_LJILLIP",;
			"C",;
			STR0030,; // "IP utilizado no wizard de importacao e carga de"
			STR0031,; // "dados."
			"",;
			STR0030,; // "IP utilizado no wizard de importacao e carga de"
			STR0031,; // "dados."
			"",;
			STR0030,; // "IP utilizado no wizard de importacao e carga de"
			STR0031,; // "dados."
			"",;
			"",;
			"",;
			"",;
			"S",;
			"S"})			
			
AADD(aSx6,{	"  ",;
			"MV_LJILLPO",;
			"C",;
			STR0032,; // "Porta utilizada no wizard de importação"
			STR0033,; // "e carga de dados."
			"",;
			STR0032,; // "Porta utilizada no wizard de importação"
			STR0033,; // "e carga de dados."
			"",;
			STR0032,; // "Porta utilizada no wizard de importação"
			STR0033,; // "e carga de dados."
			"",;
			"",;
			"",;
			"",;
			"S",;
			"S"})	
			
AADD(aSx6,{	"  ",;
			"MV_LJILLEN",;
			"C",;
			STR0034,; // "Nome do ambiente utilizado no wizard de"
			STR0035,; // "importação e carga de dados."
			"",;
			STR0034,; // "Nome do ambiente utilizado no wizard de"
			STR0035,; // "importação e carga de dados."
			"",;
			STR0034,; // "Nome do ambiente utilizado no wizard de"
			STR0035,; // "importação e carga de dados."
			"",;
			"",;
			"",;
			"",;
			"S",;
			"S"})	
			
AADD(aSx6,{	"  ",;
			"MV_LJILLCO",;
			"C",;
			STR0036,; // "Empresa utilizada no wizard de importação e"
			STR0037,; // "carga de dados."
			"",;
			STR0036,; // "Empresa utilizada no wizard de importação e"
			STR0037,; // "carga de dados."
			"",;
			STR0036,; // "Empresa utilizada no wizard de importação e"
			STR0037,; // "carga de dados."
			"",;
			"",;
			"",;
			"",;
			"S",;
			"S"})							
			
AADD(aSx6,{	"  ",;
			"MV_LJILLBR",;
			"C",;
			STR0038,; // "Filial utilizada no wizard de importação e"
			STR0039,; // "carga de dados."
			"",;
			STR0038,; // "Filial utilizada no wizard de importação e"
			STR0039,; // "carga de dados."
			"",;
			STR0038,; // "Filial utilizada no wizard de importação e"
			STR0039,; // "carga de dados."
			"",;
			"",;
			"",;
			"",;
			"S",;
			"S"})  
			
AADD(aSx6,{	"  ",;
			"MV_LJILLIM",;
			"C",;
			STR0040,; // "Se fará a importação dos dados."
			STR0041,; // "(0=Não, 1=Sim)"
			"",;
			STR0040,; // "Se fará a importação dos dados."
			STR0041,; // "(0=Não, 1=Sim)"
			"",;
			STR0040,; // "Se fará a importação dos dados."
			STR0041,; // "(0=Não, 1=Sim)"
			"",;
			"",;
			"",;
			"",;
			"S",;
			"S"})						

AADD(aSx6,{	"  ",;
			"MV_LJILLDO",;
			"C",;
			STR0042,; // "Se fará a baixa dos dados."
			STR0046,; // "(0=Não, 1=Sim)"
			"",;
			STR0042,; // "Se fará a baixa dos dados."
			STR0046,; // "(0=Não, 1=Sim)"
			"",;
			STR0042,; // "Se fará a baixa dos dados."
			STR0046,; // "(0=Não, 1=Sim)"
			"",;
			"",;
			"",;
			"",;
			"S",;
			"S"})
			
AADD(aSx6,{	"  ",;
			"MV_LJILLAC",;
			"C",;
			STR0047,; // "Se replicará as ações nos dependentes."
			STR0048,; // "(0=Não, 1=Sim)"
			"",;
			STR0047,; // "Se replicará as ações nos dependentes."
			STR0048,; // "(0=Não, 1=Sim)"
			"",;
			STR0047,; // "Se replicará as ações nos dependentes."
			STR0048,; // "(0=Não, 1=Sim)"
			"",;
			"",;
			"",;
			"",;
			"S",;
			"S"}) 
			
AADD(aSx6,{	"  ",;
			"MV_LJILLKT",;
			"C",;
			STR0049,; // "Se derrubará os outros processos ."
			STR0050,; // "(0=Não, 1=Sim)"
			"",;
			STR0049,; // "Se derrubará os outros processos ."
			STR0050,; // "(0=Não, 1=Sim)"
			"",;
			STR0049,; // "Se derrubará os outros processos ."
			STR0050,; // "(0=Não, 1=Sim)"
			"",;
			"",;
			"",;
			"",;
			"S",;
			"S"})															
			
AADD(aSx6,{	"  ",;
			"MV_LJILJLO",;
			"C",;
			STR0051,; // "Se utilizará sistema de travas"
			STR0052,; // "nos Jobs FRTA020, LOJA1115 e "
			STR0053,; // "LJGrvBatch. (0=Não, 1=Sim)"
			STR0051,; // "Se utilizará sistema de travas"
			STR0052,; // "nos Jobs FRTA020, LOJA1115 e "
			STR0053,; // "LJGrvBatch. (0=Não, 1=Sim)"
			STR0051,; // "Se utilizará sistema de travas"
			STR0052,; // "nos Jobs FRTA020, LOJA1115 e "
			STR0053,; // "LJGrvBatch. (0=Não, 1=Sim)"
			"",;
			"",;
			"",;
			"S",;
			"S"})	

AADD(aSx6,{	"  ",;
			"MV_LJILVLO",;
			"C",;
			STR0054,; // "Se utilizará sistema de travas "
			STR0055,; // "na venda. (Só utilizar em sistema"
			STR0056,; // "de venda Stand-Alone) (0=Não, 1=Sim)"
			STR0054,; // "Se utilizará sistema de travas "
			STR0055,; // "na venda. (Só utilizar em sistema"
			STR0056,; // "de venda Stand-Alone) (0=Não, 1=Sim)"
			STR0054,; // "Se utilizará sistema de travas "
			STR0055,; // "na venda. (Só utilizar em sistema"
			STR0056,; // "de venda Stand-Alone) (0=Não, 1=Sim)"
			"",;
			"",;
			"",;
			"S",;
			"S"})	
			
DbSelectArea("SX6")
DbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			If !(aSX6[i,2]$cAlias)
				If lSx6
					cAlias += " / "
				EndIf
				cAlias += aSX6[i,2]
			EndIf
			lSX6	:= .T.
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc(STR0043) // "Atualizando Parametros..."
		EndIf
	EndIf
Next i

If lSX6
	cTexto := STR0044 + cAlias + Chr(13) + Chr(10) // 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades: '
EndIf

Return cTexto


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ModAtuSX5  ³Autor  ³ Vendas Cliente       ³ Data ³ 18/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a manutenção da tabela SX5                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function UpdSX5()
Local aSX5   := {}							//Array que contem as informacoes das tabelas
Local aEstrut:= {}							//Array que contem a estrutura da tabela SX2
Local i      := 0							//Contador para laco
Local j      := 0							//Contador para laco
Local cTexto := ''							//Retorno da funcao, sera utilizado pela funcao chamadora
Local cAlias := ''     						//Nome da tabela

aEstrut:= {"X5_FILIAL","X5_TABELA","X5_CHAVE","X5_DESCRI","X5_DESCSPA","X5_DESCENG"}

/*
aAdd(aSX5,{	"  ",; 									//Filial
			"24    ",;								//Tabela
			"VP",;									//Chave
			"VALE PRESENTE",;						//Descricao
			"VALE PRESENTE",;						//Descricao SPA
			"VALE PRESENTE" })						//Descricao ENG
*/

ProcRegua(Len(aSX5))

dbSelectArea("SX5")
SX5->( dbSetOrder(1) )

For i:= 1 To Len(aSX5)
	If !Empty(aSX5[i][2])
		If SX5->( !dbSeek(aSX5[i,1]+aSX5[i,2]+aSX5[i,3]) )
			If !(aSX5[i,1]$cAlias)
				cAlias += aSX5[i,1]+"/"
			EndIf
			RecLock("SX5",.T.)
			For j:=1 To Len(aSX5[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX5[i,j])
				EndIf
			Next j
			MsUnLock()
			IncProc(STR0045) // "Atualizando Dicionario de Arquivos..."
		EndIf
	EndIf
Next i

Return cTexto
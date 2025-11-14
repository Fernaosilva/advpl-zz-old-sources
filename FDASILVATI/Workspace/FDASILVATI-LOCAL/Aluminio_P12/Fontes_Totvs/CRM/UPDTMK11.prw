#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDTMK11.CH"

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
User Function UpdTmk11()

cArqEmp     := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002)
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
			RpcSetEnv(SM0->M0_CODIGO, FWGETCODFILIAL)
			nModulo := 13 //SIGATMK
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			
			ProcRegua(8)
			SxDel()
			// Cria a tabela
			cTexto += STR0010 + CRLF	// "Criando tabela AGA e AGB no dicionário de dados"
			UpdSX2()

			// Cria os campos do arquivo no dicionário
			cTexto += STR0011 + CRLF	// "Criando campos da tabela AGA e AGB no dicionário de dados"
			UpdSX3() 

			// Cria novo indice na tabela ADE      
			cTexto += STR0012 + CRLF	// "Criando indices da tabela AGA e AGB no dicionário de dados"
			UpdSIX()                                                       
			
			// Cria gatilhos das tabelas AGA, AGB
			cTexto += STR0023 + CRLF	// "Criando gatilhos das tabelas AGA e AGB"
			UpdSX7()
			
			// Criando consulta padrão da tabela AGA
			cTexto += STR0024 + CRLF	// "Criando consulta padrão da tabela AGA e AGB"
			UpdSXB()

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		
		If lOpen
			
			cTexto := STR0014+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0015 From 3,0 to 340,417 PIXEL //"Atualizacao concluida com sucesso"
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
	Aviso( STR0002, STR0016, { "Ok" }, 2 )  //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen )    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX2       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria a tabela no dicionario de dados.                       º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
//Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath	 := ""
Local cNome	 := ""

aEstrut := {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_MODO","X2_PYME", "X2_UNICO"}

Aadd(aSX2,{"AGA",;						// X2_CHAVE
			"",;						// X2_PATH
			"",;						// X2_ARQUIVO
			"ENDERECOS X ENTIDADES",;	// X2_NOME
			"ENDERECOS X ENTIDADES",;	// X2_NOMESPA
			"ENDERECOS X ENTIDADES",;	// X2_NOMEENG
			"C",;						// X2_MODO
			"S",;						// X2_PYME
			""})						// X2_UNICO
			
Aadd(aSX2,{"AGB",;						// X2_CHAVE
			"",;						// X2_PATH
			"",;						// X2_ARQUIVO
			"TELEFONES X ENTIDADES",;	// X2_NOME
			"TELEFONES X ENTIDADES",;	// X2_NOMESPA
			"TELEFONES X ENTIDADES",;	// X2_NOMEENG
			"C",;						// X2_MODO
			"S",;						// X2_PYME
			""})						// X2_UNICO			
			
ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SA1")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH 	:= cPath
			SX2->X2_ARQUIVO	:= aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc(STR0017)//"Atualizando Dicionario de Arquivos..."
		EndIf
	EndIf
Next i

Return Nil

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
Local aCampos		:= {}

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

Aadd(aSX3,{"AGA",;						// Arquivo
			"01",;						// Ordem
			"AGA_FILIAL",;				// Campo
			"C",;						// Tipo
			FWGETTAMFILIAL,;			// Tamanho
			0,;							// Decimal
			"Filial",;					// Titulo
			"Filial",;					// Titulo SPA
			"Filial",;					// Titulo ENG
			"Filial do Sistema",;		// Descricao
			"Filial do Sistema",;		// Descricao SPA
			"Filial do Sistema",;		// Descricao ENG
			"@!",;						// Picture
			"",;						// VALID
			cUsadoNao,;		   			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			cReservNao,;				// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"N",;						// BROWSE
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
			
aHelpPor	:= 	{"Filial do sistema.                    "}
PutHelp("PAGA_FILIAL",aHelpPor,aHelpPor,aHelpPor,.T.)			
			
Aadd(aSX3,{"AGA",;									// Arquivo
			"02",;									// Ordem
			"AGA_CODIGO",;							// Campo
			"C",;									// Tipo
			6 ,;									// Tamanho
			0,;										// Decimal
			"Código",;								// Titulo
			"Código",;								// Titulo SPA
			"Código",;								// Titulo ENG
			"Código de identificação do endereço",;	// Descricao
			"Código de identificação do endereço",;	// Descricao SPA
			"Código de identificação do endereço",;	// Descricao ENG
			"",;									// Picture
			"",;									// VALID
			cUsadoObr,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservObr,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"N",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"S",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER 
			
aHelpPor	:= 	{"Código de identificação do endereço."}
PutHelp("PAGA_CODIGO",aHelpPor,aHelpPor,aHelpPor,.T.)				
			
Aadd(aSX3,{"AGA",;									// Arquivo
			"03",;									// Ordem
			"AGA_ENTIDA",;						// Campo
			"C",;									// Tipo
			3 ,;									// Tamanho
			0,;										// Decimal
			"Entidade",;							// Titulo
			"Entidade",;							// Titulo SPA
			"Entidade",;							// Titulo ENG
			"Entidade",;							// Descricao
			"Entidade",;							// Descricao SPA
			"Entidade",;							// Descricao ENG
			"",;									// Picture
			"",;									// VALID
			cUsadoObr,;			 					// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservObr,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"N",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"S",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER  
			
aHelpPor	:= 	{"Tabela da entidade relacionada.     "}
PutHelp("PAGA_ENTIDA",aHelpPor,aHelpPor,aHelpPor,.T.)			
			
Aadd(aSX3,{"AGA",;									// Arquivo
			"04",;									// Ordem
			"AGA_CODENT",;					  		// Campo
			"C",;									// Tipo
			25 ,;									// Tamanho
			0,;										// Decimal
			"Código entidade",;						// Titulo
			"Código entidade",;						// Titulo SPA
			"Código entidade",;						// Titulo ENG
			"Código da entidade",;					// Descricao
			"Código da entidade",;					// Descricao SPA
			"Código da entidade",;					// Descricao ENG
			"",;									// Picture
			"",;									// VALID
			cUsadoObr,;					 			// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservObr,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"N",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"S",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER	
			
aHelpPor	:= 	{"Código da entidade.                 "}
PutHelp("PAGA_CODENT",aHelpPor,aHelpPor,aHelpPor,.T.)			

Aadd(aSX3,{"AGA",;									// Arquivo
			"05",;									// Ordem
			"AGA_TIPO",;					  		// Campo
			"C",;									// Tipo
			1,;										// Tamanho
			0,;										// Decimal
			"Tipo",;								// Titulo
			"Tipo",;								// Titulo SPA
			"Tipo",;								// Titulo ENG
			"Tipo de endereço",;					// Descricao
			"Tipo de endereço",;					// Descricao SPA
			"Tipo de endereço",;					// Descricao ENG
			"9",;									// Picture
			"Pertence('12')",;						// VALID
			cUsadoObr,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservObr,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"S",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"S",;									// OBRIGAT
			"",;									// VLDUSER
			"1=Comercial;2=Residencial",;			// CBOX
			"1=Comercial;2=Residencial",;			// CBOX SPA
			"1=Comercial;2=Residencial",;			// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER	

aHelpPor := {	"Define o tipo de endereço.            "	,;
				"Este campo permite definir diferentes "	,;
				"tipos de endereço para cada endereço  "	,;
				"informado.							   "	}
				
PutHelp("PAGA_TIPO",aHelpPor,aHelpPor,aHelpPor,.T.)			

Aadd(aSX3,{"AGA",;									// Arquivo
			"06",;									// Ordem
			"AGA_PADRAO",;					  		// Campo
			"C",;									// Tipo
			1 ,;									// Tamanho
			0,;										// Decimal
			"Padrão?",;								// Titulo
			"Padrão?",;								// Titulo SPA
			"Padrão?",;								// Titulo ENG
			"Endereço Padrão?",;					// Descricao
			"Endereço Padrão?",;					// Descricao SPA
			"Endereço Padrão?",;					// Descricao ENG
			"9",;									// Picture
			"Pertence('12')",;						// VALID
			cUsadoOpc,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservOpc,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"S",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"N",;									// OBRIGAT
			"",;									// VLDUSER
			"1=Sim;2=Não",;							// CBOX
			"1=Sim;2=Não",;							// CBOX SPA
			"1=Sim;2=Não",;							// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER 

aHelpPor := {	"Define se o endereço deverá ser       "	,;
				"considerado como padrão.              "	,;
				"Este campo tem como objetivo manter   "	,;
				"atualizado os campos relativos ao     "	,;
				"endereço existentes no SU5.           "	}
			      
PutHelp("PAGA_PADRAO",aHelpPor,aHelpPor,aHelpPor,.T.)			

Aadd(aSX3,{"AGA",;									// Arquivo
			"07",;									// Ordem
			"AGA_END",;			  			  		// Campo
			"C",;									// Tipo
			40 ,;									// Tamanho
			0,;										// Decimal
			"Endereço",;							// Titulo
			"Endereço",;							// Titulo SPA
			"Endereço",;							// Titulo ENG
			"Endereço da entidade",;				// Descricao
			"Endereço da entidade",;				// Descricao SPA
			"Endereço da entidade",;				// Descricao ENG
			"@!",;									// Picture
			"Vazio() .OR. Texto()",;				// VALID
			cUsadoOpc,;				  				// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservOpc,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"S",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"N",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER  
			
aHelpPor	:= 	{	"Endereço da entidade."	}
PutHelp("PAGA_END",aHelpPor,aHelpPor,aHelpPor,.T.)			

Aadd(aSX3,{"AGA",;									// Arquivo
			"08",;									// Ordem
			"AGA_CEP",;			  			  		// Campo
			"C",;									// Tipo
			8,;										// Tamanho
			0,;										// Decimal
			"CEP",;									// Titulo
			"CEP",;									// Titulo SPA
			"CEP",;									// Titulo ENG
			"CEP da entidade",;						// Descricao
			"CEP da entidade",;						// Descricao SPA
			"CEP da entidade",;						// Descricao ENG
			"@R 99999-999",;						// Picture
			"TK070Cep()",;							// VALID
			cUsadoOpc,;	   							// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservOpc,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"S",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"N",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER 
			
aHelpPor	:= 	{	"CEP da entidade."	}
PutHelp("PAGA_CEP",aHelpPor,aHelpPor,aHelpPor,.T.)				
			
Aadd(aSX3,{"AGA",;									// Arquivo
			"09",;									// Ordem
			"AGA_BAIRRO",;			  		  		// Campo
			"C",;									// Tipo
			30,;									// Tamanho
			0,;										// Decimal
			"Bairro",;								// Titulo
			"Bairro",;								// Titulo SPA
			"Bairro",;								// Titulo ENG
			"Bairro da entidade",;					// Descricao
			"Bairro da entidade",;					// Descricao SPA
			"Bairro da entidade",;					// Descricao ENG
			"@!",;									// Picture
			"",;									// VALID
			cUsadoOpc,;		 						// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservOpc,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"S",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"N",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER 
			
aHelpPor	:= 	{	"Bairro da entidade."	}
PutHelp("PAGA_BAIRRO",aHelpPor,aHelpPor,aHelpPor,.T.)					 
						
Aadd(aSX3,{"AGA",;										// Arquivo
			"10",;										// Ordem
			"AGA_MUNDES",;			  		  			// Campo
			"C",;										// Tipo
			40,;		  								// Tamanho
			0,;											// Decimal
			"Município",;								// Titulo
			"Município",;								// Titulo SPA
			"Município",;								// Titulo ENG
			"Descrição do município",;					// Descricao
			"Descrição do município",;	  				// Descricao SPA
			"Descrição do município",; 					// Descricao ENG
			"@!",;										// Picture
			"",;										// VALID
			cUsadoOpc,;	  								// USADO
			"",;										// RELACAO
			"",;										// F3				
			1,;											// NIVEL
			cReservOpc,;								// RESERV
			"",;										// CHECK
			"",;										// TRIGGER
			"S",;										// PROPRI
			"S",;										// BROWSE
			"A",;										// VISUAL
			"R",;										// CONTEXT
			"N",;										// OBRIGAT
			"",;										// VLDUSER
			"",;										// CBOX
			"",;										// CBOX SPA
			"",;										// CBOX ENG
			"",;										// PICTVAR
			"",;										// WHEN
			"",;										// INIBRW
			"",;										// SXG
			""})										// FOLDER  
			
aHelpPor	:= 	{	"Descrição do município."	}
PutHelp("PAGA_MUNDES",aHelpPor,aHelpPor,aHelpPor,.T.)					 			
			
Aadd(aSX3,{"AGA",;										// Arquivo
			"11",;										// Ordem
			"AGA_EST",;				  		  			// Campo
			"C",;										// Tipo
			2,;		  	  								// Tamanho
			0,;											// Decimal
			"Estado",;							  		// Titulo
			"Estado",;							  		// Titulo SPA
			"Estado",;							  		// Titulo ENG
			"Código do estado",;				  		// Descricao
			"Código do estado",;	  			  		// Descricao SPA
			"Código do estado",; 				  		// Descricao ENG
			"@!",;										// Picture
			'ExistCpo("SX5","12"+M->AGA_EST)',;			// VALID
			cUsadoOpc,;	   								// USADO
			"",;										// RELACAO
			"12",;										// F3				
			1,;											// NIVEL
			cReservOpc,;								// RESERV
			"",;										// CHECK
			"",;										// TRIGGER
			"S",;										// PROPRI
			"S",;										// BROWSE
			"A",;										// VISUAL
			"R",;										// CONTEXT
			"N",;										// OBRIGAT
			"",;										// VLDUSER
			"",;										// CBOX
			"",;										// CBOX SPA
			"",;										// CBOX ENG
			"",;										// PICTVAR
			"",;										// WHEN
			"",;										// INIBRW
			"010",;										// SXG
			""}) 										// FOLDER 
			
aHelpPor	:= 	{	"Código do estado."	}
PutHelp("PAGA_EST",aHelpPor,aHelpPor,aHelpPor,.T.)			
			
Aadd(aSX3,{"AGA",;										// Arquivo
			"12",;										// Ordem
			"AGA_MUN",;				  		  			// Campo
			"C",;										// Tipo
			5,;			  								// Tamanho
			0,;											// Decimal
			"Cód. Município",;							// Titulo
			"Cód. Município",;							// Titulo SPA
			"Cód. Município",;							// Titulo ENG
			"Código do município",;	   					// Descricao
			"Código do município",;	   					// Descricao SPA
			"Código do município",;	   					// Descricao ENG
			"@9",;										// Picture
			'A70MunRel()',;								// VALID			
			cUsadoOpc,;	 								// USADO
			"",;										// RELACAO
			"CC2AGA",;									// F3
			1,;											// NIVEL
			cReservOpc,;								// RESERV
			"",;										// CHECK
			"",;										// TRIGGER
			"S",;										// PROPRI
			"S",;										// BROWSE
			"A",;										// VISUAL
			"R",;										// CONTEXT
			"N",;										// OBRIGAT
			"",;										// VLDUSER
			"",;										// CBOX
			"",;										// CBOX SPA
			"",;										// CBOX ENG
			"",;										// PICTVAR
			"",;										// WHEN
			"",;										// INIBRW
			"",;										// SXG
			""})										// FOLDER  			 
			
aHelpPor	:= 	{	"Código do município."	}
PutHelp("PAGA_MUN",aHelpPor,aHelpPor,aHelpPor,.T.)			
			
Aadd(aSX3,{"AGA",;											// Arquivo
			"13",;											// Ordem
			"AGA_PAIS",;				  		  			// Campo
			"C",;											// Tipo
			3,;		  	  									// Tamanho
			0,;												// Decimal
			"País",;							  			// Titulo
			"País",;							  			// Titulo SPA
			"País",;							  			// Titulo ENG
			"Código do país",;					  			// Descricao
			"Código do país",;		  			  			// Descricao SPA
			"Código do país",;		 				  		// Descricao ENG
			"@!",;											// Picture
			'Vazio() .or. ExistCpo("SYA",M->AGA_PAIS)',;	// VALID
			cUsadoOpc,;										// USADO
			"",;											// RELACAO
			"SYA",;											// F3				
			1,;												// NIVEL
			cReservOpc,;									// RESERV
			"",;											// CHECK
			"S",;											// TRIGGER
			"S",;											// PROPRI
			"S",;											// BROWSE
			"A",;											// VISUAL
			"R",;											// CONTEXT
			"N",;											// OBRIGAT
			"",;											// VLDUSER
			"",;											// CBOX
			"",;											// CBOX SPA
			"",;											// CBOX ENG
			"",;											// PICTVAR
			"",;											// WHEN
			"",;											// INIBRW
			"",;											// SXG
			""})											// FOLDER
			
aHelpPor	:= 	{	"Código do país."	}
PutHelp("PAGA_PAIS",aHelpPor,aHelpPor,aHelpPor,.T.)				
			
Aadd(aSX3,{"AGA",;										// Arquivo
			"14",;										// Ordem
			"AGA_PAISDE",;				  		  		// Campo
			"C",;										// Tipo
			25,;		    							// Tamanho
			0,;											// Decimal
			"Descrição",;						  		// Titulo
			"Descrição",;						  		// Titulo SPA
			"Descrição",;						  		// Titulo ENG
			"Descrição do país",;				  		// Descricao
			"Descrição do país",;	  			  		// Descricao SPA
			"Descrição do país",;	 				  	// Descricao ENG
			"@!",;										// Picture
			"",;										// VALID
			cUsadoOpc,;	   								// USADO
			'If(!INCLUI,Posicione("SYA",1,xFilial("SYA")+AGA->AGA_PAIS,"YA_DESCR"),"")',;	// RELACAO
			"",;										// F3				
			1,;											// NIVEL
			cReservOpc,;								// RESERV
			"",;										// CHECK
			"",;										// TRIGGER
			"S",;										// PROPRI
			"S",;										// BROWSE
			"V",;										// VISUAL
			"V",;										// CONTEXT
			"N",;										// OBRIGAT
			"",;										// VLDUSER
			"",;										// CBOX
			"",;										// CBOX SPA
			"",;										// CBOX ENG
			"",;										// PICTVAR
			"",;										// WHEN
			"",;										// INIBRW
			"",;										// SXG
			""})										// FOLDER  
			
aHelpPor	:= 	{	"Descrição do país."	}
PutHelp("PAGA_PAISDE",aHelpPor,aHelpPor,aHelpPor,.T.)							
			
Aadd(aSX3,{"AGA",;										// Arquivo
			"15",;										// Ordem
			"AGA_COMP",;				  		  		// Campo
			"C",;										// Tipo
			40,;		    								// Tamanho
			0,;											// Decimal
			"Complemento",;						  		// Titulo
			"Complemento",;						  		// Titulo SPA
			"Complemento",;						  		// Titulo ENG
			"Complemento",;						  		// Descricao
			"Complemento",;			  			  		// Descricao SPA
			"Complemento",;			 				  	// Descricao ENG
			"",;										// Picture
			"",;										// VALID
			cUsadoOpc,;	 								// USADO
			"",;										// RELACAO
			"",;										// F3				
			1,;											// NIVEL
			cReservOpc,;								// RESERV
			"",;										// CHECK
			"",;										// TRIGGER
			"S",;										// PROPRI
			"S",;										// BROWSE
			"A",;										// VISUAL
			"R",;										// CONTEXT
			"N",;										// OBRIGAT
			"",;										// VLDUSER
			"",;										// CBOX
			"",;										// CBOX SPA
			"",;										// CBOX ENG
			"",;										// PICTVAR
			"",;										// WHEN
			"",;										// INIBRW
			"",;										// SXG
			""})										// FOLDER																																													
			
aHelpPor	:= 	{	"Dados complementares do endereço."	}
PutHelp("PAGA_COMP",aHelpPor,aHelpPor,aHelpPor,.T.)				
			
Aadd(aSX3,{"AGB",;						// Arquivo
			"01",;						// Ordem
			"AGB_FILIAL",;				// Campo
			"C",;						// Tipo
			FWGETTAMFILIAL,;			// Tamanho
			0,;							// Decimal
			"Filial",;					// Titulo
			"Filial",;					// Titulo SPA
			"Filial",;					// Titulo ENG
			"Filial do Sistema",;		// Descricao
			"Filial do Sistema",;		// Descricao SPA
			"Filial do Sistema",;		// Descricao ENG
			"@!",;						// Picture
			"",;						// VALID
			cUsadoNao,;					// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			cReservNao,;				// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"N",;						// BROWSE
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
			
aHelpPor	:= 	{"Filial do sistema.                    "}
PutHelp("PAGB_FILIAL",aHelpPor,aHelpPor,aHelpPor,.T.)				
			
Aadd(aSX3,{"AGB",;									// Arquivo
			"02",;									// Ordem
			"AGB_CODIGO",;							// Campo
			"C",;									// Tipo
			6 ,;									// Tamanho
			0,;										// Decimal
			"Código",;								// Titulo
			"Código",;								// Titulo SPA
			"Código",;								// Titulo ENG
			"Código de identificação do telefone",;	// Descricao
			"Código de identificação do telefone",;	// Descricao SPA
			"Código de identificação do telefone",;	// Descricao ENG
			"",;									// Picture
			"",;									// VALID
			cUsadoObr,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservObr,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"N",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"S",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER 
			
	aHelpPor	:= 	{"Código de identificação do telefone."}
PutHelp("PAGB_CODIGO",aHelpPor,aHelpPor,aHelpPor,.T.)			
			
Aadd(aSX3,{"AGB",;									// Arquivo
			"03",;									// Ordem
			"AGB_ENTIDA",;						// Campo
			"C",;									// Tipo
			3 ,;									// Tamanho
			0,;										// Decimal
			"Entidade",;							// Titulo
			"Entidade",;							// Titulo SPA
			"Entidade",;							// Titulo ENG
			"Entidade",;							// Descricao
			"Entidade",;							// Descricao SPA
			"Entidade",;							// Descricao ENG
			"",;									// Picture
			"",;									// VALID
			cUsadoObr,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservObr,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"N",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"S",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER  
			
aHelpPor	:= 	{"Tabela da entidade relacionada.     "}
PutHelp("PAGB_ENTIDA",aHelpPor,aHelpPor,aHelpPor,.T.)						
			
Aadd(aSX3,{"AGB",;									// Arquivo
			"04",;									// Ordem
			"AGB_CODENT",;					  		// Campo
			"C",;									// Tipo
			25 ,;									// Tamanho
			0,;										// Decimal
			"Código entidade",;						// Titulo
			"Código entidade",;						// Titulo SPA
			"Código entidade",;						// Titulo ENG
			"Código da entidade",;					// Descricao
			"Código da entidade",;					// Descricao SPA
			"Código da entidade",;					// Descricao ENG
			"",;									// Picture
			"",;									// VALID
			cUsadoObr,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservObr,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"N",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"S",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER	
			
aHelpPor	:= 	{"Código da entidade.                 "}
PutHelp("PAGB_CODENT",aHelpPor,aHelpPor,aHelpPor,.T.)						
			
Aadd(aSX3,{"AGB",;									// Arquivo
			"05",;									// Ordem
			"AGB_TIPO",;					  		// Campo
			"C",;									// Tipo
			1,;										// Tamanho
			0,;										// Decimal
			"Tipo",;								// Titulo
			"Tipo",;								// Titulo SPA
			"Tipo",;								// Titulo ENG
			"Tipo de telefone",;					// Descricao
			"Tipo de telefone",;					// Descricao SPA
			"Tipo de telefone",;					// Descricao ENG
			"9",;									// Picture
			"Pertence('12345')",;						// VALID
			cUsadoObr,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservObr,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"S",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"S",;									// OBRIGAT
			"",;									// VLDUSER
			"1=Comercial;2=Residencial;3=Fax comercial;4=Fax residencial;5=Celular",;			// CBOX
			"1=Comercial;2=Residencial;3=Fax comercial;4=Fax residencial;5=Celular",;			// CBOX SPA
			"1=Comercial;2=Residencial;3=Fax comercial;4=Fax residencial;5=Celular",;			// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER	

aHelpPor := {	"Define o tipo de telefone.            "	,;
				"Cada tipo de telefone está relacionado"	,;
				"ao seu respectivo representante na    "	,;
				"tabela SU5.                           "	}			

PutHelp("PAGB_TIPO",aHelpPor,aHelpPor,aHelpPor,.T.)						

Aadd(aSX3,{"AGB",;									// Arquivo
			"06",;									// Ordem
			"AGB_PADRAO",;					  		// Campo
			"C",;									// Tipo
			1 ,;									// Tamanho
			0,;										// Decimal
			"Padrão?",;								// Titulo
			"Padrão?",;								// Titulo SPA
			"Padrão?",;								// Titulo ENG
			"Telefone Padrão?",;					// Descricao
			"Telefone Padrão?",;					// Descricao SPA
			"Telefone Padrão?",;					// Descricao ENG
			"9",;									// Picture
			"Pertence('12')",;						// VALID
			cUsadoOpc,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservOpc,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"S",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"N",;									// OBRIGAT
			"",;									// VLDUSER
			"1=Sim;2=Não",;							// CBOX
			"1=Sim;2=Não",;							// CBOX SPA
			"1=Sim;2=Não",;							// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER 	   
			
aHelpPor := {	"Define se o telefone deverá ser       "	,;
				"considerado como padrão.              "	,;
				"Este campo tem como objetivo manter   "	,;
				"atualizado o campo relativo ao tipo   "	,;
				"de telefone existente no SU5.         "	}
			      
PutHelp("PAGB_PADRAO",aHelpPor,aHelpPor,aHelpPor,.T.)						
			
Aadd(aSX3,{"AGB",;									// Arquivo
			"07",;									// Ordem
			"AGB_DDI",;					  			// Campo
			"C",;									// Tipo
			6,;										// Tamanho
			0,;										// Decimal
			"DDI",;			   						// Titulo
			"DDI",;			   						// Titulo SPA
			"DDI",;									// Titulo ENG
			"DDI do telefone",;						// Descricao
			"DDI do telefone",;						// Descricao SPA
			"DDI do telefone",;						// Descricao ENG
			"999999",;								// Picture
			'IIF(!EMPTY(M->AGB_DDI), ExistCpo("ACJ",M->AGB_DDI),.T.)',;						// VALID
			cUsadoOpc,;								// USADO
			"",;									// RELACAO
			"ACJ",;									// F3
			1,;										// NIVEL
			cReservOpc,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"S",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"N",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER 
			
aHelpPor	:= 	{	"DDI do telefone."	}
PutHelp("PAGB_DDI",aHelpPor,aHelpPor,aHelpPor,.T.)			
			
Aadd(aSX3,{"AGB",;									// Arquivo
			"08",;									// Ordem
			"AGB_DDD",;					  			// Campo
			"C",;									// Tipo
			3,;										// Tamanho
			0,;										// Decimal
			"DDD",;			   						// Titulo
			"DDD",;			   						// Titulo SPA
			"DDD",;									// Titulo ENG
			"DDD do telefone",;						// Descricao
			"DDD do telefone",;						// Descricao SPA
			"DDD do telefone",;						// Descricao ENG
			"999",;									// Picture
			"",;									// VALID
			cUsadoOpc,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservOpc,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"S",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"N",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER 
			
			
aHelpPor	:= 	{	"DDD do telefone."	}
PutHelp("PAGB_DDD",aHelpPor,aHelpPor,aHelpPor,.T.)			
			
Aadd(aSX3,{"AGB",;									// Arquivo
			"09",;									// Ordem
			"AGB_TELEFO",;			  				// Campo
			"C",;									// Tipo
			15,;									// Tamanho
			0,;										// Decimal
			"Telefone",;			   				// Titulo
			"Telefone",;			   				// Titulo SPA
			"Telefone",;							// Titulo ENG
			"Telefone da entidade",;				// Descricao
			"Telefone da entidade",;				// Descricao SPA
			"Telefone da entidade",;				// Descricao ENG
			"@R 9999-9999",;						// Picture
			"",;									// VALID
			cUsadoOpc,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservOpc,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"S",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"N",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER 	  
			
aHelpPor	:= 	{	"Telefone da entidade."	}
PutHelp("PAGB_TELEFO",aHelpPor,aHelpPor,aHelpPor,.T.)			
			
Aadd(aSX3,{"AGB",;									// Arquivo
			"10",;									// Ordem
			"AGB_COMP",;				  			// Campo
			"C",;									// Tipo
			40,;									// Tamanho
			0,;										// Decimal
			"Complemento",;			   				// Titulo
			"Complemento",;			   				// Titulo SPA
			"Complemento",;							// Titulo ENG
			"Complemento",;							// Descricao
			"Complemento",;							// Descricao SPA
			"Complemento",;							// Descricao ENG
			"",;									// Picture
			"",;									// VALID
			cUsadoOpc,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservOpc,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"S",;									// BROWSE
			"A",;									// VISUAL
			"R",;									// CONTEXT
			"N",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER 	  
						
aHelpPor	:= 	{	"Dados complementares do telefone."	}
PutHelp("PAGB_COMP",aHelpPor,aHelpPor,aHelpPor,.T.)			
			
DbSelectArea("SX3")
DbSetOrder(1)
If SX3->(DbSeek( "SU5" ))
	While SX3->(X3_ARQUIVO) == "SU5" .And. SX3->(!EOF())
		DbSkip()
	End
	DbSkip(-1)
	cNum := Soma1(X3_ORDEM,2)
EndIf

Aadd(aSX3,{"SU5",;									// Arquivo
			cNum,;									// Ordem
			"U5_CODAGA",;				  			// Campo
			"C",;									// Tipo
			6,;										// Tamanho
			0,;										// Decimal
			"Cód. End.",;	   	 					// Titulo
			"Cód. End.",;		   					// Titulo SPA
			"Cód. End.",;							// Titulo ENG
			"Código do endereço",;					// Descricao
			"Código do endereço",;					// Descricao SPA
			"Código do endereço",;					// Descricao ENG
			"",;									// Picture
			"",;									// VALID
			cUsadoNao,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservNao,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"N",;									// BROWSE
			"V",;									// VISUAL
			"R",;									// CONTEXT
			"N",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER  
			
aHelpPor	:= 	{	"Código da AGA com as informações"	,;
					"do endereço do contato."			}
PutHelp("PU5_CODAGA",aHelpPor,aHelpPor,aHelpPor,.T.)			

cNum := Soma1(cNum,2)
			
Aadd(aSX3,{"SU5",;									// Arquivo
			cNum,;									// Ordem
			"U5_AGBRES",;				  			// Campo
			"C",;									// Tipo
			6,;										// Tamanho
			0,;										// Decimal
			"Cód. Tel.",;	   						// Titulo
			"Cód. Tel.",;	   						// Titulo SPA
			"Cód. Tel.",;							// Titulo ENG
			"Código tel. residencial",;				// Descricao
			"Código tel. residencial",;				// Descricao SPA
			"Código tel. residencial",;				// Descricao ENG
			"",;									// Picture
			"",;									// VALID
			cUsadoNao,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservNao,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"N",;									// BROWSE
			"V",;									// VISUAL
			"R",;									// CONTEXT
			"N",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER
			
aHelpPor	:= 	{	"Código da AGB com as informações"	,;
					"do telefone residêncial."			}
PutHelp("PU5_AGBRES",aHelpPor,aHelpPor,aHelpPor,.T.)				
			
cNum := Soma1(cNum,2)			
			
Aadd(aSX3,{"SU5",;									// Arquivo
			cNum,;									// Ordem
			"U5_AGBCEL",;				  			// Campo
			"C",;									// Tipo
			6,;										// Tamanho
			0,;										// Decimal
			"Cód. Tel.",;	   						// Titulo
			"Cód. Tel.",;	   						// Titulo SPA
			"Cód. Tel.",;							// Titulo ENG
			"Código tel. celular",;					// Descricao
			"Código tel. celular",;					// Descricao SPA
			"Código tel. celular",;					// Descricao ENG
			"",;									// Picture
			"",;									// VALID
			cUsadoNao,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservNao,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"N",;									// BROWSE
			"V",;									// VISUAL
			"R",;									// CONTEXT
			"N",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER 
			
aHelpPor	:= 	{	"Código da AGB com as informações"	,;
					"do telefone celular."		   		}
PutHelp("PU5_AGBCEL",aHelpPor,aHelpPor,aHelpPor,.T.)					
			
cNum := Soma1(cNum,2)			
			
Aadd(aSX3,{"SU5",;									// Arquivo
			cNum,;									// Ordem
			"U5_AGBFAX",;				  			// Campo
			"C",;									// Tipo
			6,;										// Tamanho
			0,;										// Decimal
			"Cód. Tel.",;	   						// Titulo
			"Cód. Tel.",;	   						// Titulo SPA
			"Cód. Tel.",;							// Titulo ENG
			"Código tel. fax",;						// Descricao
			"Código tel. fax",;						// Descricao SPA
			"Código tel. fax",;						// Descricao ENG
			"",;									// Picture
			"",;									// VALID
			cUsadoNao,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservNao,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"N",;									// BROWSE
			"V",;									// VISUAL
			"R",;									// CONTEXT
			"N",;									// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER 
			
aHelpPor	:= 	{	"Código da AGB com as informações"	,;
					"do fax."					   		}
PutHelp("PU5_AGBFAX",aHelpPor,aHelpPor,aHelpPor,.T.)					
			
cNum := Soma1(cNum,2)			
			
Aadd(aSX3,{"SU5",;									// Arquivo
			cNum,;									// Ordem
			"U5_AGBCOM",;				  			// Campo
			"C",;									// Tipo
			6,;										// Tamanho
			0,;										// Decimal
			"Cód. Tel.",;	   						// Titulo
			"Cód. Tel.",;	   						// Titulo SPA
			"Cód. Tel.",;							// Titulo ENG
			"Código tel. comercial",;				// Descricao
			"Código tel. comercial",;				// Descricao SPA
			"Código tel. comercial",;				// Descricao ENG
			"",;									// Picture
			"",;									// VALID
			cUsadoNao,;								// USADO
			"",;									// RELACAO
			"",;									// F3
			1,;										// NIVEL
			cReservNao,;							// RESERV
			"",;									// CHECK
			"",;									// TRIGGER
			"S",;									// PROPRI
			"N",;									// BROWSE
			"V",;									// VISUAL
			"R",;									// CONTEXT
			"N",;			   						// OBRIGAT
			"",;									// VLDUSER
			"",;									// CBOX
			"",;									// CBOX SPA
			"",;									// CBOX ENG
			"",;									// PICTVAR
			"",;									// WHEN
			"",;									// INIBRW
			"",;									// SXG
			""})									// FOLDER 																			
			
aHelpPor	:= 	{	"Código da AGB com as informações"	,;
					"do telefone comercial."	   		}
PutHelp("PU5_AGBCOM",aHelpPor,aHelpPor,aHelpPor,.T.)			
			
DbSelectArea("SX3")
DbSetOrder(2)

aCampos := {	"U5_END"		,;
	   			"U5_BAIRRO"		,;
	   			"U5_MUN"		,;
	   			"U5_EST"		,;
	   			"U5_CEP"		,;
	   			"U5_CODPAIS"	,;
	   			"U5_DDD"		,;
	   			"U5_FONE"		,;
	   			"U5_CELULAR"	,;
	   			"U5_FAX"		,;
	   			"U5_FCOM1"		,;
	   			"U5_PAIS"		}			

For i := 1 To Len(aCampos)
	If DbSeek( aCampos[i] )
		RecLock("SX3", .F.)
		Replace SX3->(X3_VISUAL) With "V"
		SX3->(MsUnLock())
	EndIf
Next i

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
			IncProc(STR0018)//"Atualizando Dicionario de Dados..."
		EndIf
	EndIf
Next i    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a estrutura do banco de dados, conforme o dicionário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
__SetX31Mode(.F.)
For nX := 1 To Len(aArqUpd)
	IncProc( dtoc( Date() )+" "+Time()+" "+STR0019+aArqUpd[nX])//"Inicio Atualizando Estruturas "
	If Select(aArqUpd[nx])>0
		dbSelecTArea(aArqUpd[nx])
		dbCloseArea()
	EndIf
	X31UpdTable(aArqUpd[nx])
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(STR0002,STR0020+ aArqUpd[nx] + STR0021,{STR0022},2)//"Ocorreu um erro desconhecido durante a atualizacao da tabela : " ## ". Verifique a integridade do dicionario e da tabela." ## "Continuar"
	EndIf
	IncProc( dtoc( Date() )+" "+Time()+" "+STR0025+aArqUpd[nx])	// "Fim Atualizando Estruturas "
	Conout( dtoc( Date() )+" "+Time()+" "+STR0025+aArqUpd[nx])	// "Fim Atualizando Estruturas "
Next nX       

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSXI       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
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

AAdd(aSXI,{	"AGA",; 										//INDICE
			"1",;								  			//ORDEM 
			"AGA_FILIAL+AGA_ENTIDA+AGA_CODENT+AGA_TIPO",;	//CHAVE
			"Código+Código entidade+Tipo",;					//DESCRICAO
			"Código+Código entidade+Tipo",;					//DESCSPA
			"Código+Código entidade+Tipo",;					//DESCENG
			"S",;  											//PROPRI
			"",;											//F3
			"",;											//NICKNAME
			"S"})											//SHOWPESQ
			
AAdd(aSXI,{	"AGA",; 								//INDICE
			"2",;									//ORDEM 
			"AGA_FILIAL+AGA_CODIGO",;				//CHAVE
			"Código",;								//DESCRICAO
			"Código",;								//DESCSPA
			"Código",;								//DESCENG
			"S",;  									//PROPRI
			"",;									//F3
			"",;									//NICKNAME
			"S"})									//SHOWPESQ								
			
AAdd(aSXI,{	"AGB",; 											//INDICE
			"1",;												//ORDEM 
			"AGB_FILIAL+AGB_ENTIDA+AGB_CODENT+AGB_TIPO",;		//CHAVE
			"Entidade+Código entidade+Tipo",;					//DESCRICAO
			"Entidade+Código entidade+Tipo",;					//DESCSPA
			"Entidade+Código entidade+Tipo",;					//DESCENG
			"S",;  												//PROPRI
			"",;												//F3
			"",;												//NICKNAME
			"S"})												//SHOWPESQ
			
AAdd(aSXI,{	"AGB",; 											//INDICE
			"2",;												//ORDEM 
			"AGB_FILIAL+AGB_CODIGO",;  							//CHAVE
			"Código",;											//DESCRICAO
			"Código",;											//DESCSPA
			"Código",;											//DESCENG
			"S",;  												//PROPRI
			"",;												//F3
			"",;												//NICKNAME
			"S"})												//SHOWPESQ											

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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpdSX7       ºAutor  ³Michel W. Mosca  º Data ³  27/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os Gatilhos da base de dados.                          º±±
±±º          |                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSx7()
Local aSXI 		:= {}															//Registros a serem inseridos
Local aEstrut 	:= {"X7_CAMPO",	"X7_SEQUENC", 	"X7_REGRA", 	"X7_CDOMIN",; 	//Estrutura do SXA
					"X7_TIPO",	"X7_SEEK",	"X7_ALIAS",	"X7_ORDEM",;
					"X7_CHAVE", "X7_CONDIC", "X7_PROPRI"}
Local nCount																	//Contador utilizado no Loop
Local nItens																	//Total de itens
Local nCols																		//Colunas


			
AAdd(aSXI,{	"AGA_PAIS",;						// "X7_CAMPO"	
			"001",; 							// "X7_SEQUENC" 	
			"M->AGA_PAISDES:=SYA->YA_DESCR",; 	// "X7_REGRA" 	
			"AGA_PAISDES",;			 			// "X7_CDOMIN"
			"P",; 								// "X7_TIPO"	
			"S",; 								// "X7_SEEK"	
			"SYA",;								// "X7_ALIAS"	
			1,; 								// "X7_ORDEM"
			'xFilial("SYA")+M->AGA_PAIS',; 		// "X7_CHAVE" 
			"A70PaisGat()",;					// "X7_CONDIC" 
			"S"}) 								// "X7_PROPRI"	

dbSelectArea("SX7")
dbSetOrder(1)
nItens := Len(aSXI)
For nCount := 1 To nItens  
	If !dbSeek(aSXI[nCount][1] + Space(10-Len(aSXI[nCount][1])) + aSXI[nCount][2])
		RecLock("SX7",.T.)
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

Static Function SxDel()
	DbSelectArea("SX3")
	DbSetOrder(1)
	If DbSeek("AGA")
		While AllTrim(X3_ARQUIVO) == "AGA"
			RecLock("SX3",.F.)
			DbDelete()
			MsUnLock()
			DbSkip()
		End
	EndIf
	
	If DbSeek("AGB")
		While AllTrim(X3_ARQUIVO) == "AGB"
			RecLock("SX3",.F.)
			DbDelete()
			MsUnLock()
			DbSkip()
		End
	EndIf	
	
	DbSelectArea("SIX")
	DbSetOrder(1)
	If DbSeek("AGA")
		While AllTrim(INDICE) == "AGA"
			RecLock("SIX",.F.)
			DbDelete()
			MsUnLock()
			DbSkip()
		End
	EndIf
	
	If DbSeek("AGB")
		While AllTrim(INDICE) == "AGB"
			RecLock("SIX",.F.)
			DbDelete()
			MsUnLock()
			DbSkip()
		End
	EndIf	
	
	DbSelectArea("SX2")
	DbSetOrder(1)
	If DbSeek("AGA")
		While AllTrim(X2_CHAVE) == "AGA"
			RecLock("SX2",.F.)
			DbDelete()
			MsUnLock()
			DbSkip()
		End
	EndIf
	
	If DbSeek("AGB")
		While AllTrim(X2_CHAVE) == "AGB"
			RecLock("SX2",.F.)
			DbDelete()
			MsUnLock()
			DbSkip()
		End
	EndIf  
	
	DbSelectArea("SX7")
	DbSetOrder(1)
	
	If DbSeek("AGA_PAIS")
		While AllTrim(X7_CAMPO) == "AGA_PAIS"
			RecLock("SX7",.F.)
			DbDelete()
			MsUnLock()
			DbSkip()		
		End
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FISAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Aadd(aSXB,{"CC2AGA","1","01","DB","Municipios clientes","Municipios clientes","Municipios clientes","CC2"})
Aadd(aSXB,{"CC2AGA","2","01","01","Estado+cod.ibge","Estado+cod.ibge","Estado+cod.ibge",""})
Aadd(aSXB,{"CC2AGA","4","01","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2AGA","4","01","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2AGA","4","01","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2AGA","5","01","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2AGA","6","01","","","","","A70CC2Fil()"})
Aadd(aSXB,{"CC2AGA","1","02","DB","Municipios clientes","Municipios clientes","Municipios clientes","CC2"})
Aadd(aSXB,{"CC2AGA","2","02","02","Municipio","Municipio","Municipio",""})
Aadd(aSXB,{"CC2AGA","4","02","01","Estado","Estado","Estado","CC2_EST"})
Aadd(aSXB,{"CC2AGA","4","02","02","Cod.IBGE","Cod.IBGE","Cod.IBGE","CC2_CODMUN"})
Aadd(aSXB,{"CC2AGA","4","02","03","Municipio","Municipio","Municipio","CC2_MUN"})
Aadd(aSXB,{"CC2AGA","6","02","","","","","A70CC2Fil()"})

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			lSXB := .T.
			RecLock("SXB",.T.)

			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			Endif

			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i
Return
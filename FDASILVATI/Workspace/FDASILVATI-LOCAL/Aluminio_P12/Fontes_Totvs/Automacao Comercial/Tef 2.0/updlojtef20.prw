#INCLUDE "PROTHEUS.CH"
#INCLUDE "UpdLojTef20.CH"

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
User Function UpdLojTef20()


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
			nModulo := 13 //SIGATMK
			
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			
			ProcRegua(8)

			// Cria a tabela
			cTexto += "Criando tabela MDG no dicionário de dados" + CRLF	// "Criando tabela AG9 no dicionário de dados"
			UpdSX2()

			//Cria os campos do arquivo no dicionário
			cTexto += "Criando campos da tabela MDG no dicionário de dados" + CRLF	// "Criando campos da tabela AG9 no dicionário de dados"
			UpdSX3() 

			//Cria novo indice na tabela ADE      
			cTexto += "Criando indices da tabela MDG no dicionário de dados" + CRLF	// "Criando indices da tabela AG9 no dicionário de dados"
			UpdSIX()  
			
			//Criando parâmetros     
			cTexto += "Criando parâmetros no dicionário de dados" + CRLF	// "Criando parâmetros no dicionário de dados"
			
			UpdSX6()                                                     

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

Aadd(aSX2,{"MDG",;									// X2_CHAVE
			"",;									// X2_PATH
			"",;									// X2_ARQUIVO
			"Configurador TEF",;					// X2_NOME
			"Configurador TEF",;					// X2_NOMESPA
			"Configurador TEF",;					// X2_NOMEENG
			"C",;									// X2_MODO
			"S",;									// X2_PYME
			"MDG_FILIAL+MDG_CODEST"})	//X2_UNICO

		
			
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
Local aSX3   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX3	 := .F.
//Local cTexto := ''
Local cAlias := '' 
Local nX       		 := 0	            // Contador para laco
Local cUsadoKey		 := ""				// String que servira para cadastrar um campo como "USADO" em campos chave
Local cReservKey	 := ""				// String que servira para cadastrar um campo como "Reservado" em campos chave
Local cUsadoObr		 := ""				// String que servira para cadastrar um campo como "USADO" em campos obrigatorios
Local cReservObr	 := ""				// String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
Local cUsadoOpc		 := ""				// String que servira para cadastrar um campo como "USADO" em campos opcionais
Local cReservOpc	 := ""				// String que servira para cadastrar um campo como "Reservado" em campos opcionais
Local cUsadoNao		 := ""				// String que servira para cadastrar um campo como "USADO" em campos fora de uso
Local cReservNao	 := ""				// String que servira para cadastrar um campo como "Reservado" em campos fora de uso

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

aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_FILIAL                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"01",;						// Ordem
			"MDG_FILIAL",;				// Campo
			"C",;						// Tipo
			2,;				// Tamanho
			0,;							// Decimal
			"Filial",;					// Titulo
			"Filial",;					// Titulo SPA
			"Filial",;					// Titulo ENG
			"Filial do Sistema",;		// Descricao
			"Filial do Sistema",;		// Descricao SPA
			"Filial do Sistema",;		// Descricao ENG
			"@!",;						// Picture
			"",;						// VALID
			X3_USADO_NAOUSADO,;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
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


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_CODEST                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"02",;						// Ordem
			"MDG_CODEST",;				// Campo
			"C",;						// Tipo
			3,;							// Tamanho
			0,;							// Decimal
			"Estacao",;				// Titulo
			"Estacao",;				// Titulo SPA
			"Estacao",;				// Titulo ENG
			"Código da Estacao",;		// Descricao
			"Código da Estacao",;		// Descricao SPA
			"Código da Estacao",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			X3_USADO_NAOUSADO,;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_IPSIT                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"03",;						// Ordem
			"MDG_IPSIT",;				// Campo
			"C",;						// Tipo
			15,;						// Tamanho
			0,;							// Decimal
			"IP Sitef",;				// Titulo
			"IP Sitef",;				// Titulo SPA
			"IP Sitef",;				// Titulo ENG
			"Endereço IP do servidor Sitef",;		// Descricao
			"Endereço IP do servidor Sitef",;		// Descricao SPA
			"Endereço IP do servidor Sitef",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€‚€€€€€€€€€€€€€",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_EMPSIT                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"04",;						// Ordem
			"MDG_EMPSIT",;				// Campo
			"C",;						// Tipo
			8,;							// Tamanho
			0,;							// Decimal
			"Empresa",;					// Titulo
			"Empresa",;					// Titulo SPA
			"Empresa",;					// Titulo ENG
			"Empresa do Servidor de Sitef",;	// Descricao
			"Empresa do Servidor de Sitef",;	// Descricao SPA
			"Empresa do Servidor de Sitef",;	// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€‚€€€€€€€€€€€€€",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_TERSIT                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"05",;						// Ordem
			"MDG_TERSIT",;				// Campo
			"C",;						// Tipo
			8,;						// Tamanho
			0,;							// Decimal
			"Num Termin",;					// Titulo
			"Num Termin",;					// Titulo SPA
			"Num Termin",;					// Titulo ENG
			"Número do Terminal",;		// Descricao
			"Número do Terminal",;		// Descricao SPA
			"Número do Terminal",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_CARSIT                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"06",;						// Ordem
			"MDG_CARSIT",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Cartao Sit",;					// Titulo
			"Cartao Sit",;					// Titulo SPA
			"Cartao Sit",;					// Titulo ENG
			"Habilita / Desabilita transação de cartão Sitef",;		// Descricao
			"Habilita / Desabilita transação de cartão Sitef",;		// Descricao SPA
			"Habilita / Desabilita transação de cartão Sitef",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;			// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER	
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_CHQSIT                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"07",;						// Ordem
			"MDG_CHQSIT",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Cheque Sit",;					// Titulo
			"Cheque Sit",;					// Titulo SPA
			"Cheque Sit",;					// Titulo ENG
			"Habilita / Desabilita transação de cheque Sitef",;		// Descricao
			"Habilita / Desabilita transação de cheque Sitef",;		// Descricao SPA
			"Habilita / Desabilita transação de cheque Sitef",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;			// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER									

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_RCSIT                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"08",;						// Ordem
			"MDG_RCSIT",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Recarg Cel",;					// Titulo
			"Recarg Cel",;					// Titulo SPA
			"Recarg Cel",;					// Titulo ENG
			"Habilita / Desabilita transação de recarga de celular",;		// Descricao
			"Habilita / Desabilita transação de recarga de celular",;		// Descricao SPA
			"Habilita / Desabilita transação de recarga de celular",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;			// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER	
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_CBSIT                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"09",;						// Ordem
			"MDG_CBSIT",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Corresp Bc",;					// Titulo
			"Corresp Bc",;					// Titulo SPA
			"Corresp Bc",;					// Titulo ENG
			"Habilita / Desabilita transação de correspondente bancário Sitef",;		// Descricao
			"Habilita / Desabilita transação de correspondente bancário Sitef",;		// Descricao SPA
			"Habilita / Desabilita transação de correspondente bancário Sitef",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;			// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_PMBSIT                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"10",;						// Ordem
			"MDG_PBMSIT",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"PBM Sit",;					// Titulo
			"PBM Sit",;					// Titulo SPA
			"PBM Sit",;					// Titulo ENG
			"Habilita / Desabilita transação de PBM Sitef",;		// Descricao
			"Habilita / Desabilita transação de PBM Sitef",;		// Descricao SPA
			"Habilita / Desabilita transação de PBM Sitef",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;			// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER	  
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_TPCBSI                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"11",;						// Ordem
			"MDG_TPCBSI",;				// Campo
			"C",;						// Tipo
			2,;						// Tamanho
			0,;							// Decimal
			"Tipo CB",;					// Titulo
			"Tipo CB",;					// Titulo SPA
			"Tipo CB",;					// Titulo ENG
			"Identifica o tipo de correspondente bancário que está sendo utilizado Sitef.",;		// Descricao
			"Identifica o tipo de correspondente bancário que está sendo utilizado Sitef.",;		// Descricao SPA
			"Identifica o tipo de correspondente bancário que está sendo utilizado Sitef.",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_GPAPL                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"12",;						// Ordem
			"MDG_GPAPL",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Cam Apl GP",;					// Titulo
			"Cam Apl GP",;					// Titulo SPA
			"Cam Apl GP",;					// Titulo ENG
			"Caminho da aplicação (executável) responsável pelas transações (GP)",;		// Descricao
			"Caminho da aplicação (executável) responsável pelas transações (GP)",;		// Descricao SPA
			"Caminho da aplicação (executável) responsável pelas transações (GP)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_GPTX                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"13",;						// Ordem
			"MDG_GPTX",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Dir TX GP",;					// Titulo
			"Dir TX GP",;					// Titulo SPA
			"Dir TX GP",;					// Titulo ENG
			"Caminho do diretório onde serão gravados os arquivos de envio (GP)",;		// Descricao
			"Caminho do diretório onde serão gravados os arquivos de envio (GP)",;		// Descricao SPA
			"Caminho do diretório onde serão gravados os arquivos de envio (GP)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_GPRX                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"14",;						// Ordem
			"MDG_GPRX",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Dir RX GP",;					// Titulo
			"Dir RX GP",;					// Titulo SPA
			"Dir RX GP",;					// Titulo ENG
			"Caminho onde serão gravados os arquivos de respostas (GP)",;		// Descricao
			"Caminho onde serão gravados os arquivos de respostas (GP)",;		// Descricao SPA
			"Caminho onde serão gravados os arquivos de respostas (GP)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_CARGP                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"15",;						// Ordem
			"MDG_CARGP",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Cartao GP",;					// Titulo
			"Cartao GP",;					// Titulo SPA
			"Cartao GP",;					// Titulo ENG
			"Habilita / Desabilita transação de cartão GP",;		// Descricao
			"Habilita / Desabilita transação de cartão GP",;		// Descricao SPA
			"Habilita / Desabilita transação de cartão GP",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;			// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER		
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_CHQGP                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"16",;						// Ordem
			"MDG_CHQGP",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Cheque GP",;					// Titulo
			"Cheque GP",;					// Titulo SPA
			"Cheque GP",;					// Titulo ENG
			"Habilita / Desabilita transação de cheque GP",;		// Descricao
			"Habilita / Desabilita transação de cheque GP",;		// Descricao SPA
			"Habilita / Desabilita transação de cheque GP",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;			// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER	
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_TECAPL                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"17",;						// Ordem
			"MDG_TECAPL",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Cam Apl TB",;					// Titulo
			"Cam Apl TB",;					// Titulo SPA
			"Cam Apl TB",;					// Titulo ENG
			"Caminho da aplicação (executável) responsável pelas transações (TECBAN)",;		// Descricao
			"Caminho da aplicação (executável) responsável pelas transações (TECBAN)",;		// Descricao SPA
			"Caminho da aplicação (executável) responsável pelas transações (TECBAN)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
                               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_TECTX                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"18",;						// Ordem
			"MDG_TECTX",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Dir Tx TB",;					// Titulo
			"Dir Tx TB",;					// Titulo SPA
			"Dir Tx TB",;					// Titulo ENG
			"Caminho do diretório onde serão gravados os arquivos de envio (TECBAN)",;		// Descricao
			"Caminho do diretório onde serão gravados os arquivos de envio (TECBAN)",;		// Descricao SPA
			"Caminho do diretório onde serão gravados os arquivos de envio (TECBAN)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_TECRX                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"19",;						// Ordem
			"MDG_TECRX",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Dir Rx TB",;					// Titulo
			"Dir Rx TB",;					// Titulo SPA
			"Dir Rx TB",;					// Titulo ENG
			"Caminho do diretório onde serão gravados os arquivos de respostas (TECBAN)",;		// Descricao
			"Caminho do diretório onde serão gravados os arquivos de respostas (TECBAN)",;		// Descricao SPA
			"Caminho do diretório onde serão gravados os arquivos de respostas (TECBAN)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_CARTEC                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"20",;						// Ordem
			"MDG_CARTEC",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Cartao TB",;					// Titulo
			"Cartao TB",;					// Titulo SPA
			"Cartao TB",;					// Titulo ENG
			"Habilita / Desabilita transação de cartão TECBAN",;		// Descricao
			"Habilita / Desabilita transação de cartão TECBAN",;		// Descricao SPA
			"Habilita / Desabilita transação de cartão TECBAN",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;			// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER		
       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_CHQTEC                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"21",;						// Ordem
			"MDG_CHQTEC",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Cheque TB",;					// Titulo
			"Cheque TB",;					// Titulo SPA
			"Cheque TB",;					// Titulo ENG
			"Habilita / Desabilita transação de cheque TECBAN",;		// Descricao
			"Habilita / Desabilita transação de cheque TECBAN",;		// Descricao SPA
			"Habilita / Desabilita transação de cheque TECBAN",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;			// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER	
                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_HIPAPL                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"22",;						// Ordem
			"MDG_HIPAPL",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Cam Apl HC",;					// Titulo
			"Cam Apl HC",;					// Titulo SPA
			"Cam Apl HC",;					// Titulo ENG
			"Caminho da aplicação (executável) responsável pelas transações (HIPERCARD)",;		// Descricao
			"Caminho da aplicação (executável) responsável pelas transações (HIPERCARD)",;		// Descricao SPA
			"Caminho da aplicação (executável) responsável pelas transações (HIPERCARD)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_HIPTX                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"23",;						// Ordem
			"MDG_HIPTX",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Dir Tx HC",;					// Titulo
			"Dir Tx HC",;					// Titulo SPA
			"Dir Tx HC",;					// Titulo ENG
			"Caminho do diretório onde serão gravados os arquivos de envio (HIPERCARD)",;		// Descricao
			"Caminho do diretório onde serão gravados os arquivos de envio (HIPERCARD)",;		// Descricao SPA
			"Caminho do diretório onde serão gravados os arquivos de envio (HIPERCARD)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_HIPRX                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"24",;						// Ordem
			"MDG_HIPRX",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Dir Rx HC",;					// Titulo
			"Dir Rx HC",;					// Titulo SPA
			"Dir Rx HC",;					// Titulo ENG
			"Caminho do diretório onde serão gravados os arquivos de respostas (HIPERCARD)",;		// Descricao
			"Caminho do diretório onde serão gravados os arquivos de respostas (HIPERCARD)",;		// Descricao SPA
			"Caminho do diretório onde serão gravados os arquivos de respostas (HIPERCARD)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_CARHIP                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"25",;						// Ordem
			"MDG_CARHIP",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Cartao HC",;					// Titulo
			"Cartao HC",;					// Titulo SPA
			"Cartao HC",;					// Titulo ENG
			"Habilita / Desabilita transação de cartão de crédito HIPERCARD",;		// Descricao
			"Habilita / Desabilita transação de cartão de crédito HIPERCARD",;		// Descricao SPA
			"Habilita / Desabilita transação de cartão de crédito HIPERCARD",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;			// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER				

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_PAYAPL                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"26",;						// Ordem
			"MDG_PAYAPL",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Cam Apl PG",;					// Titulo
			"Cam Apl PG",;					// Titulo SPA
			"Cam Apl PG",;					// Titulo ENG
			"Caminho da aplicação (executável) responsável pelas transações (PAYGO)",;		// Descricao
			"Caminho da aplicação (executável) responsável pelas transações (PAYGO)",;		// Descricao SPA
			"Caminho da aplicação (executável) responsável pelas transações (PAYGO)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_PAYTX                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"27",;						// Ordem
			"MDG_PAYTX",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Dir Tx PG",;					// Titulo
			"Dir Tx PG",;					// Titulo SPA
			"Dir Tx PG",;					// Titulo ENG
			"Caminho do diretório onde serão gravados os arquivos de envio (PAYGO)",;		// Descricao
			"Caminho do diretório onde serão gravados os arquivos de envio (PAYGO)",;		// Descricao SPA
			"Caminho do diretório onde serão gravados os arquivos de envio (PAYGO)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_PAYRX                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"28",;						// Ordem
			"MDG_PAYRX",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Dir Rx PG",;					// Titulo
			"Dir Rx PG",;					// Titulo SPA
			"Dir Rx PG",;					// Titulo ENG
			"Caminho do diretório onde serão gravados os arquivos de respostas (PAYGO)",;		// Descricao
			"Caminho do diretório onde serão gravados os arquivos de respostas (PAYGO)",;		// Descricao SPA
			"Caminho do diretório onde serão gravados os arquivos de respostas (PAYGO)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_TERSIT                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"29",;						// Ordem
			"MDG_CARPAY",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Num Termin",;					// Titulo
			"Num Termin",;					// Titulo SPA
			"Num Termin",;					// Titulo ENG
			"Habilita / Desabilita transação de cartão PAYGO",;		// Descricao
			"Habilita / Desabilita transação de cartão PAYGO",;		// Descricao SPA
			"Habilita / Desabilita transação de cartão PAYGO",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_CHQPAY                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"30",;						// Ordem
			"MDG_CHQPAY",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Cheque PG",;					// Titulo
			"Cheque PG",;					// Titulo SPA
			"Cheque PG",;					// Titulo ENG
			"Habilita / Desabilita transação de cheque PAYGO",;		// Descricao
			"Habilita / Desabilita transação de cheque PAYGO",;		// Descricao SPA
			"Habilita / Desabilita transação de cheque PAYGO",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_TEFATV                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"31",;						// Ordem
			"MDG_TEFATV",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"TEF Ativo",;					// Titulo
			"TEF Ativo",;					// Titulo SPA
			"TEF Ativo",;					// Titulo ENG
			"Habilita / Desabilita transação com TEF",;		// Descricao
			"Habilita / Desabilita transação com TEF",;		// Descricao SPA
			"Habilita / Desabilita transação com TEF",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER				

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_EPHARM                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"32",;						// Ordem
			"MDG_EPHARM",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Epharma",;					// Titulo
			"Epharma",;					// Titulo SPA
			"Epharma",;					// Titulo ENG
			"Habilita / Desabilita PBM Epharma",;		// Descricao
			"Habilita / Desabilita PBM Epharma",;		// Descricao SPA
			"Habilita / Desabilita PBM Epharma",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;			// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER	  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_TRNCEN                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"33",;						// Ordem
			"MDG_TRNCEN",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Trn-Centre",;					// Titulo
			"Trn-Centre",;					// Titulo SPA
			"Trn-Centre",;					// Titulo ENG
			"Habilita / Desabilita PBM Trn-Centre",;		// Descricao
			"Habilita / Desabilita PBM Trn-Centre",;		// Descricao SPA
			"Habilita / Desabilita PBM Trn-Centre",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;			// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER	  






//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_DIRAPL                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"34",;						// Ordem
			"MDG_DIRAPL",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Cam Apl Di",;					// Titulo
			"Cam Apl Di",;					// Titulo SPA
			"Cam Apl Di",;					// Titulo ENG
			"Caminho da aplicação (executável) responsável pelas transações (Direção)",;		// Descricao
			"Caminho da aplicação (executável) responsável pelas transações (Direção)",;		// Descricao SPA
			"Caminho da aplicação (executável) responsável pelas transações (Direção)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_DIRTX                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"35",;						// Ordem
			"MDG_DIRTX",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Dir Tx Di",;					// Titulo
			"Dir Tx Di",;					// Titulo SPA
			"Dir Tx Di",;					// Titulo ENG
			"Caminho do diretório onde serão gravados os arquivos de envio (Direção)",;		// Descricao
			"Caminho do diretório onde serão gravados os arquivos de envio (Direção)",;		// Descricao SPA
			"Caminho do diretório onde serão gravados os arquivos de envio (Direção)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_DIRRX                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"36",;						// Ordem
			"MDG_DIRRX",;				// Campo
			"C",;						// Tipo
			250,;						// Tamanho
			0,;							// Decimal
			"Dir Rx Di",;					// Titulo
			"Dir Rx Di",;					// Titulo SPA
			"Dir Rx Di",;					// Titulo ENG
			"Caminho do diretório onde serão gravados os arquivos de respostas (Direção)",;		// Descricao
			"Caminho do diretório onde serão gravados os arquivos de respostas (Direção)",;		// Descricao SPA
			"Caminho do diretório onde serão gravados os arquivos de respostas (Direção)",;		// Descricao ENG
			"",;						// Picture
			"",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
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
           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_DIRSIT                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"37",;						// Ordem
			"MDG_CARDIR",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Cred/Deb",;					// Titulo
			"Cred/Deb",;					// Titulo SPA
			"Cred/Deb",;					// Titulo ENG
			"Habilita / Desabilita transação de cartão Direção",;		// Descricao
			"Habilita / Desabilita transação de cartão Direção",;		// Descricao SPA
			"Habilita / Desabilita transação de cartão Direção",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MDG_CHQDIR                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{"MDG",;						// Arquivo
			"38",;						// Ordem
			"MDG_CHQDIR",;				// Campo
			"C",;						// Tipo
			1,;						// Tamanho
			0,;							// Decimal
			"Cheque Di",;					// Titulo
			"Cheque Di",;					// Titulo SPA
			"Cheque Di",;					// Titulo ENG
			"Habilita / Desabilita transação de cheque Direção",;		// Descricao
			"Habilita / Desabilita transação de cheque Direção",;		// Descricao SPA
			"Habilita / Desabilita transação de cheque Direção",;		// Descricao ENG
			"",;						// Picture
			"Pertence('12')",;						// VALID
			"€€€€€€€€€€€€€€ ",;			// USADO
			"",;						// RELACAO
			"",;						// F3
			1,;							// NIVEL
			"",;						// RESERV
			"",;						// CHECK
			"",;						// TRIGGER
			"S",;						// PROPRI
			"S",;						// BROWSE
			"A",;						// VISUAL
			"R",;						// CONTEXT
			"",;						// OBRIGAT
			"",;						// VLDUSER
			"1=Sim;2=Nao",;						// CBOX
			"1=Sim;2=Nao",;						// CBOX SPA
			"1=Sim;2=Nao",;						// CBOX ENG
			"",;						// PICTVAR
			"",;						// WHEN
			"",;						// INIBRW
			"",;						// SXG
			""})						// FOLDER




ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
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
	IncProc( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
	Conout( dtoc( Date() )+" "+Time()+" "+"Fim Atualizando Estruturas "+aArqUpd[nx])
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

AAdd(aSXI,{	"MDG",; 								//INDICE
			"1",;									//ORDEM 
			"MDG_FILIAL+MDG_CODEST",;	//CHAVE
			"Estacao",;						//DESCRICAO
			"Estacao",;						//DESCSPA
			"Estacao",;						//DESCENG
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



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UpdSX6    ³Autor  ³ Vendas Cliente       ³ Data ³ 18/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza Parametros SX6                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function UpdSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cAlias := ''

aEstrut:= { "X6_FIL"	,"X6_VAR"		,"X6_TIPO"		,"X6_DESCRIC","X6_DSCSPA"	,"X6_DSCENG"	,"X6_DESC1"		,"X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2"	,"X6_DSCSPA2"	,"X6_DSCENG2"	,"X6_CONTEUD","X6_CONTSPA"	,"X6_CONTENG"	,"X6_PROPRI"	,"X6_PYME"}

AADD(aSx6,{space(FWGETTAMFILIAL),'MV_LJCUPL','N',"Numero de linhas cupom reduzido",'','','','','','','','','8','8','8','S','S'}) //
AADD(aSx6,{space(FWGETTAMFILIAL),'MV_LJEMLAD',"C","E-mail do administrador",'','','','','','','','','','','','S','S'}) //


ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !DbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i

Return 


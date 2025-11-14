#INCLUDE "Protheus.ch"

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdCNAB   ³ Autor ³Claudio Donizete Souza ³ Data ³ 25.07.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do modulo FINANCEIRO               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFIN                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdCnab()

cArqEmp := "SigaMat.Emp"
nModulo		:= 6 //SIGAFIN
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
	ON INIT If(lHistorico,(Processa({|lEnd| CnabProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CNABProc  ³ Autor ³Claudio D. de Souza    ³ Data ³25/07/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao CNAB                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CnabProc(lEnd)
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
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc("Analisando Dicionario de Arquivos...")
			cTexto += CNABAtuSX2()
			IncProc("Analisando Dicionario de Dados...")
			cTexto += CNABAtuSX3()			
			IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			cTexto += CNABAtuSIX()
			// atualiza SX6 - parametros
			IncProc("Analisando parâmetros. Empresa: " + AllTrim(SM0->M0_CODIGO) + " Filial : "+ AllTrim(SM0->M0_CODFIL) + "-" + SM0->M0_NOME)
			cTexto += CNABAtuSX6()

			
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
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CNABatuSX3³ Autor ³Claudio D. de Souza    ³ Data ³25/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao SIGAFIN                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CNABAtuSX3()
Local aSX3         := {}
Local aEstrut      := {}
Local i            := 0
Local j            := 0
Local lSX3	       := .F.
Local cTexto       := ''
Local cAlias       := ''
Local cOrdem       := "00"
Local cUsado  		 := ''
Local cReserv      := ''

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}
	
dbSelectArea("SX3")
SX3->(DbSetOrder(2))

//--Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("E1_FILIAL"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
EndIf
cOrdem := Soma1(cOrdem)
//Criacao das Tabelas FI0 e FI1 para tratamento no processanmento de arquivos CNAB
Aadd(	aSX3,{"FI0",;		//Arquivo
				cOrdem,;					//Ordem
				"FI0_FILIAL",;			//Campo
				"C",;						//Tipo
				2,;						//Tamanho
				0,;						//Decimal
				"Filial",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Filial do sistema",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"@!",;				   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 	

cOrdem := Soma1(cOrdem)

Aadd(	aSX3,{"FI0",;					//Arquivo
				cOrdem,;					//Ordem
				"FI0_DTPRC",;			//Campo
				"D",;						//Tipo
				8,;						//Tamanho
				0,;						//Decimal
				"Dt Proc",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Data Processamento",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 		
				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI0",;					//Arquivo
				cOrdem,;					//Ordem
				"FI0_HRPRC",;			//Campo
				"C",;						//Tipo
				5,;						//Tamanho
				0,;						//Decimal
				"Hora Proc",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"hora Processamento",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 		
				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI0",;					//Arquivo
				cOrdem,;					//Ordem
				"FI0_BCO",;			//Campo
				"C",;						//Tipo
				3,;						//Tamanho
				0,;						//Decimal
				"Bco Proc",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Bco Processamento",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"007",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 						
				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI0",;					//Arquivo
				cOrdem,;					//Ordem
				"FI0_AGE",;				//Campo
				"C",;						//Tipo
				5,;						//Tamanho
				0,;						//Decimal
				"Ag Proc",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Agencia Processamento",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"008",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 														
				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI0",;					//Arquivo
				cOrdem,;					//Ordem
				"FI0_CTA",;			//Campo
				"C",;						//Tipo
				10,;						//Tamanho
				0,;						//Decimal
				"Conta Proc",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Conta Processamento",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"009",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 										
				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI0",;					//Arquivo
				cOrdem,;					//Ordem
				"FI0_ARQ",;				//Campo
				"C",;						//Tipo
				40,;						//Tamanho
				0,;						//Decimal
				"Arq Proc",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Arquivo Processado",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 										
				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI0",;					//Arquivo
				cOrdem,;					//Ordem
				"FI0_IDARQ",;				//Campo
				"C",;						//Tipo
				10,;						//Tamanho
				0,;						//Decimal
				"Id Arq Proc",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Id Arquivo Processado",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 										
				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI0",;					//Arquivo
				cOrdem,;					//Ordem
				"FI0_USU",;				//Campo
				"C",;						//Tipo
				6,;						//Tamanho
				0,;						//Decimal
				"Usuario",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Usuario Processamento",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 														
				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI0",;					//Arquivo
				cOrdem,;					//Ordem
				"FI0_LASTLN",;				//Campo
				"N",;						//Tipo
				8,;						//Tamanho
				0,;						//Decimal
				"Ult. linha",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Ult Lin Processada",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 														

cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI0",;					//Arquivo
				cOrdem,;					//Ordem
				"FI0_SEQ",;			//Campo
				"C",;						//Tipo
				2,;						//Tamanho
				0,;						//Decimal
				"Seq Proc",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Sequencia Processamento",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 						
				
// FI1
cOrdem := "01"
Aadd(	aSX3,{"FI1",;		//Arquivo
				cOrdem,;					//Ordem
				"FI1_FILIAL",;			//Campo
				"C",;						//Tipo
				2,;						//Tamanho
				0,;						//Decimal
				"Filial",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Filial do sistema",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"@!",;				   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 	

cOrdem := Soma1(cOrdem)
//Criacao das Tabelas FI0 e FI1 para tratamento no processanmento de arquivos CNAB
Aadd(	aSX3,{"FI1",;					//Arquivo
				cOrdem,;					//Ordem
				"FI1_IDARQ",;				//Campo
				"C",;						//Tipo
				10,;						//Tamanho
				0,;						//Decimal
				"Arq Proc",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Arquivo Processado",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 										

cOrdem := Soma1(cOrdem)
//Criacao das Tabelas FI0 e FI1 para tratamento no processanmento de arquivos CNAB
Aadd(	aSX3,{"FI1",;					//Arquivo
				cOrdem,;					//Ordem
				"FI1_IDTIT",;				//Campo
				"C",;						//Tipo
				23,;						//Tamanho
				0,;						//Decimal
				"Id. Titulo",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Identificacao do titulo",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 														
				
				
cOrdem := Soma1(cOrdem)
//Criacao das Tabelas FI0 e FI1 para tratamento no processanmento de arquivos CNAB
Aadd(	aSX3,{"FI1",;					//Arquivo
				cOrdem,;					//Ordem
				"FI1_OCORB",;			//Campo
				"C",;						//Tipo
				3,;						//Tamanho
				0,;						//Decimal
				"Oc arq retorno",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Oco. Arq retorno",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 										
				
cOrdem := Soma1(cOrdem)
//Criacao das Tabelas FI0 e FI1 para tratamento no processanmento de arquivos CNAB
Aadd(	aSX3,{"FI1",;					//Arquivo
				cOrdem,;					//Ordem
				"FI1_OCORS",;			//Campo
				"C",;						//Tipo
				3,;						//Tamanho
				0,;						//Decimal
				"Ocor. Sistema",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Ocorrencia Sistema",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 														
				

//				
ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !MsSeek(aSX3[i,3])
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
			IncProc("Atualizando Dicionario de Dados...")
		Endif
	EndIf
Next i

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CNABAtuSIX³ Autor ³Eduardo de Souza       ³ Data ³29/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao TMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CNABAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

	aadd(aSIX,{"FI0",;   																					//Indice
		"1",;                 																				//Ordem
		"FI0_FILIAL+FI0_IDARQ+FI0_BCO+FI0_AGE+FI0_CTA",;  	//Chave
		"ID Arquivo + Banco + Agencia + Conta",;            					//Descicao Port.
		"ID Arquivo + Banco + Agencia + Conta",;									//Descicao Spa.
		"ID Arquivo + Banco + Agencia + Conta",;									//Descicao Eng.
		"S",; 															//Proprietario
		"",;  															//F3
		"",;  															//NickName
		"S"}) 															//ShowPesq
		
	aadd(aSIX,{"FI1",;   																					//Indice
		"1",;                 																				//Ordem
		"FI1_FILIAL+FI1_IDARQ+FI1_IDTIT",;  	//Chave
		"ID Arquivo + ID Titulo",;            					//Descicao Port.
		"ID Arquivo + ID Titulo",;									//Descicao Spa.
		"ID Arquivo + ID Titulo",;									//Descicao Eng.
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CnabAtuSX2³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao TMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function CNABAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome
Local cModo

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME"}

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
SX2->(DbSetOrder(1))	
MsSeek("SE1")
cPath := SX2->X2_PATH
cModo := SX2->X2_MODO
cNome := Substr(SX2->X2_ARQUIVO,4,5)

	aadd(aSX2,{	"FI0",; 								//Chave
		cPath,;											//Path
		"FI0"+cNome,;									//Nome do Arquivo
		"Cabecalho do LOG de processamento CNAB",;		//Nome Port
		"Cabecalho do LOG de processamento CNAB",;		//Nome Esp
		"Cabecalho do LOG de processamento CNAB",;		//Nome Ing
		0,;												//Delete
		cModo,;												//Modo - (C)Compartilhado ou (E)Exclusivo
		"",;												//TTS
		"",;												//Rotina
		"N"})												//Pyme
		
	aadd(aSX2,{	"FI1",; 								//Chave
		cPath,;											//Path
		"FI1"+cNome,;									//Nome do Arquivo
		"Detalhe do LOG de processamento CNAB",;			//Nome Port
		"Detalhe do LOG de processamento CNAB",;			//Nome Esp
		"Detalhe do LOG de processamento CNAB",;			//Nome Ing
		0,;												//Delete
		cModo,;												//Modo - (C)Compartilhado ou (E)Exclusivo
		"",;												//TTS
		"",;												//Rotina
		"N"})												//Pyme

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !MsSeek(aSX2[i,1])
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
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Arquivos...") //
		EndIf
	EndIf
Next i

Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CNABAtuSX6³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Financeiro																  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CNABAtuSX6()
//  X6_FIL   X6_VAR     X6_TIPO    X6_DESCRIC X6_DSCSPA  X6_DSCENG  X6_DESC1 X6_DSCSPA1 X6_DSCENG1
//  X6_DESC2 X6_DSCSPA2 X6_DSCENG2 X6_CONTEUD X6_CONTSPA X6_CONTENG X6_PROPRI

Local aSX6   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''
              
aEstrut := {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

aAdd(asx6,{"  ", "MV_CNABBC" , "C", "Identifica a gravacao da ocorrencia de processa- ",  "Identifica a gravacao da ocorrencia de processa- ", "Identifica a gravacao da ocorrencia de processa- ", "mento de arquivo CNAB no banco de conhecimento", "mento de arquivo CNAB no banco de conhecimento (1=Grava, 2=Nao grava)", "mento de arquivo CNAB no banco de conhecimento (1=Grava, 2=Nao grava)", "mento de arquivo CNAB no banco de conhecimento (1=Grava, 2=Nao grava)","","","1","1","1","S","S"})

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek("  "+aSX6[i,2]) .And. !dbSeek(cFilAnt+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2] //+ ":"+aSX6[i,4]+aSX6[i,7]+aSX6[i,10]+CHR(13)+CHR(10)
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
			cTexto += "Incluido o parametro " + aSX6[i,2] + Chr(13) + Chr(10)			
		Else
			cTexto += "O parametro " + aSX6[i,2] + " ja existe e nao foi alterado." + Chr(13) + Chr(10)
		EndIf
		
	EndIf
Next i

//If lSX6
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+ Chr(13) + Chr(10) + cTexto + Chr(13) + Chr(10)
//Else
//	cTexto := 'Incluídos novos parametros. Verifique as suas configuracoes e funcionalidades : '+ Chr(13) + Chr(10) + cTexto + Chr(13) + Chr(10)
//EndIf

Return cTexto
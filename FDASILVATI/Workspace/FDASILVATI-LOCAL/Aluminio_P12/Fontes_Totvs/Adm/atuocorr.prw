#INCLUDE "Protheus.ch"

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuOcorr  ³ Autor ³Claudio Donizete Souza ³ Data ³ 25.07.05 ³±±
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
User Function AtuOcorr()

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
	ON INIT If(lHistorico,(Processa({|lEnd| OcorrProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OcorrProc ³ Autor ³Claudio D. de Souza    ³ Data ³25/07/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao CNAB                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OcorrProc(lEnd)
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
			IncProc("Analisando Dicionario de Arquivos... "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			cTexto += OcorAtuSX2()
			IncProc("Analisando Dicionario de Dados... "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			cTexto += OcorAtuSX3()			
			IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			cTexto += OcorAtuSIX()
			IncProc("Analisando Dicionario de consultas "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			OcorAtuSxb()
			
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
Static Function OcorAtuSX3()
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
Aadd(	aSX3,{"FI2",;		//Arquivo
				cOrdem,;					//Ordem
				"FI2_FILIAL",;			//Campo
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

//--Pesquisa um campo existente para gravar o Reserv e o Usado
If SX3->(MsSeek("E1_OCORREN"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
EndIf
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_OCORR",;			//Campo
				"C",;						//Tipo
				LEN(SE1->E1_OCORREN),;						//Tamanho
				0,;						//Decimal
				"Ocorrencia",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Ocorrencia",;			//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"SEB",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"S",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;					//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 		
				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_DESCOC",;			//Campo
				"C",;						//Tipo
				LEN(SEB->EB_DESCRI),;	//Tamanho
				0,;						//Decimal
				"Desc Ocorr",;			//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Desc Ocorr",;			//Descricao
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
				"S",;						//BROWSE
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

If SX3->(MsSeek("E1_PREFIXO"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
EndIf				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_PREFIX",;			//Campo
				"C",;						//Tipo
				LEN(SE1->E1_PREFIXO),;						//Tamanho
				0,;						//Decimal
				"Prefixo",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Prefixo",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"SE1",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"S",;						//BROWSE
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

If SX3->(MsSeek("E1_NUM"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
EndIf				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_TITULO",;				//Campo
				"C",;						//Tipo
				LEN(SE1->E1_NUM),;						//Tamanho
				0,;						//Decimal
				"Titulo",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Titulo",;		//Descricao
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
				"S",;						//BROWSE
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
				
If SX3->(MsSeek("E1_PARCELA"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
EndIf
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_PARCEL",;			//Campo
				"C",;						//Tipo
				LEN(SE1->E1_PARCELA),;						//Tamanho
				0,;						//Decimal
				"Parcela",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Parcela",;		//Descricao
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
				"S",;						//BROWSE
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
				"011",;					//SXG
				"",;						//FOLDER
				"N"})						//PYME 										

If SX3->(MsSeek("E1_TIPO"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
EndIf				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_TIPO",;			//Campo
				"C",;						//Tipo
				LEN(SE1->E1_TIPO),;						//Tamanho
				0,;						//Decimal
				"Tipo",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Tipo",;		//Descricao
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
				"S",;						//BROWSE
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
If SX3->(MsSeek("E1_PARCELA"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
EndIf				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_CODCLI",;				//Campo
				"C",;						//Tipo
				LEN(SE1->E1_CLIENTE),;						//Tamanho
				0,;						//Decimal
				"Cliente",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Cliente",;		//Descricao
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
				"S",;						//BROWSE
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
				"001",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 										
				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_LOJCLI",;				//Campo
				"C",;						//Tipo
				LEN(SE1->E1_LOJA),;						//Tamanho
				0,;						//Decimal
				"Loja Cli.",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Loja Cli.",;		//Descricao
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
				"S",;						//BROWSE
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
				"002",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 														
If SX3->(MsSeek("E1_IDCNAB"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
EndIf				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_CODFOR",;				//Campo
				"C",;						//Tipo
				LEN(SE2->E2_FORNECE),;						//Tamanho
				0,;						//Decimal
				"Fornecedor",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Fornecedor",;		//Descricao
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
				"001",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 														

cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_LOJFOR",;			//Campo
				"C",;						//Tipo
				LEN(SE2->E2_LOJA),;						//Tamanho
				0,;						//Decimal
				"Loja Forn.",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Loja Forn.",;		//Descricao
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
Aadd(	aSX3,{"FI2",;		//Arquivo
				cOrdem,;					//Ordem
				"FI2_GERADO",;			//Campo
				"C",;						//Tipo
				1,;						//Tamanho
				0,;						//Decimal
				"Gerado",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Gerado",;		//Descricao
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
				"S",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"1=Sim;2=Não",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 	

cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_NUMBOR",;				//Campo
				"C",;						//Tipo
				LEN(SE1->E1_NUMBOR),;						//Tamanho
				0,;						//Decimal
				"Bordero",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Bordero",;		//Descricao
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
				"S",;						//BROWSE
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
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_CARTEI",;				//Campo
				"C",;						//Tipo
				1,;						//Tamanho
				0,;						//Decimal
				"Carteira",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Carteira",;		//Descricao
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
				"1=Receber;2=Pagar",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME 														
				
				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_DTGER",;			//Campo
				"D",;						//Tipo
				8,;						//Tamanho
				0,;						//Decimal
				"Data Geração",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Data Geração",;		//Descricao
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
				"S",;						//BROWSE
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
If SX3->(MsSeek("E1_NUM"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
EndIf				
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_DTOCOR",;			//Campo
				"D",;						//Tipo
				8,;						//Tamanho
				0,;						//Decimal
				"Data Ocorr.",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Data Ocorr.",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"",;					   //Picture
				"FI2_DTOCOR <= dDataBase",;			//VALID
				cUsado,;					//USADO
				"dDataBase",;			//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"S",;						//BROWSE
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
If SX3->(MsSeek("E1_IDCNAB"))
	cReserv := SX3->X3_RESERV
	cUsado  := SX3->X3_USADO
EndIf
cOrdem := Soma1(cOrdem)
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_VALANT",;			//Campo
				"C",;						//Tipo
				30,;						//Tamanho
				0,;						//Decimal
				"Valor Anter.",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Valor Anter.",;		//Descricao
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
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_VALNOV",;			//Campo
				"C",;						//Tipo
				30,;						//Tamanho
				0,;						//Decimal
				"Valor novo",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Valor novo",;		//Descricao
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
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_CAMPO",;			//Campo
				"C",;						//Tipo
				10,;						//Tamanho
				0,;						//Decimal
				"Campo",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Campo",;				//Descricao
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
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;					//Ordem
				"FI2_TIPCPO",;			//Campo
				"C",;						//Tipo
				1,;						//Tamanho
				0,;						//Decimal
				"Tipo Campo",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Tipo Campo",;		//Descricao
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
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;				//Ordem
				"FI2_MEMO",;			//Campo
				"M",;					//Tipo
				80,;						//Tamanho
				0,;						//Decimal
				"Historico",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Historico",;		//Descricao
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
				"V",;						//VISUAL
				"V",;						//CONTEXT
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
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;				//Ordem
				"FI2_HISTOR",;			//Campo
				"C",;					//Tipo
				6,;						//Tamanho
				0,;						//Decimal
				"Cod Histor",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Codigo do Historico",;		//Descricao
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
Aadd(	aSX3,{"FI2",;					//Arquivo
				cOrdem,;				//Ordem
				"FI2_SEQ",;			//Campo
				"C",;					//Tipo
				2,;						//Tamanho
				0,;						//Decimal
				"Sequencia",;				//Titulo
				"",;			   		//Titulo SPA
				"",;			      	//Titulo ENG
				"Sequencia do Historico",;		//Descricao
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
±±³Fun‡…o    ³OcorAtuSIX³ Autor ³Eduardo de Souza       ³ Data ³29/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao TMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OcorAtuSIX()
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

	aadd(aSIX,{"FI2",;   																					//Indice
		"1",;                 																				//Ordem
		"FI2_FILIAL+FI2_CARTEI+FI2_NUMBOR+FI2_PREFIX+FI2_TITULO+FI2_PARCEL+FI2_TIPO+FI2_CODCLI+FI2_LOJCLI+FI2_OCORR+FI2_GERADO",;  	//Chave
		"Carteira+Bordero+Prefixo+Titulo+Parcela+Tipo+Cliente+Loja+Ocorrencia+Gerado",;            					//Descicao Port.
		"Carteira+Bordero+Prefixo+Titulo+Parcela+Tipo+Cliente+Loja+Ocorrencia+Gerado",;									//Descicao Spa.
		"Carteira+Bordero+Prefixo+Titulo+Parcela+Tipo+Cliente+Loja+Ocorrencia+Gerado",;									//Descicao Eng.
		"S",; 															//Proprietario
		"",;  															//F3
		"",;  															//NickName
		"S"}) 															//ShowPesq
		
	aadd(aSIX,{"FI2",;   																					//Indice
		"2",;                 																				//Ordem
		"FI2_FILIAL+FI2_CARTEI+FI2_NUMBOR+FI2_PREFIX+FI2_TITULO+FI2_PARCEL+FI2_TIPO+FI2_CODFOR+FI2_LOJFOR+FI2_OCORR+FI2_GERADO",;  	//Chave
		"Carteira+Bordero+Prefixo+Titulo+Parcela+Tipo+Fornecedor+Loja+Ocorrencia+Gerado",;            					//Descicao Port.
		"Carteira+Bordero+Prefixo+Titulo+Parcela+Tipo+Fornecedor+Loja+Ocorrencia+Gerado",;									//Descicao Spa.
		"Carteira+Bordero+Prefixo+Titulo+Parcela+Tipo+Fornecedor+Loja+Ocorrencia+Gerado",;									//Descicao Eng.
		"S",; 															//Proprietario
		"",;  															//F3
		"",;  															//NickName
		"S"}) 															//ShowPesq

	aadd(aSIX,{"FI2",;   																					//Indice
		"3",;                 																				//Ordem
		"FI2_FILIAL+FI2_CARTEI+FI2_NUMBOR+FI2_PREFIX+FI2_TITULO+FI2_PARCEL+FI2_TIPO+FI2_CODFOR+FI2_LOJFOR+FI2_SEQ+FI2_GERADO",;  	//Chave
		"Carteira+Bordero+Prefixo+Titulo+Parcela+Tipo+Fornecedor+Loja+Sequencia+Gerado",;            					//Descicao Port.
		"Carteira+Bordero+Prefixo+Titulo+Parcela+Tipo+Fornecedor+Loja+Sequencia+Gerado",;									//Descicao Spa.
		"Carteira+Bordero+Prefixo+Titulo+Parcela+Tipo+Fornecedor+Loja+Sequencia+Gerado",;									//Descicao Eng.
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
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OcorAtuSX2³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Arquivos       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao TMS                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OcorAtuSX2()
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

aadd(aSX2,{	"FI2",; 								//Chave
		cPath,;											//Path
		"FI2"+cNome,;									//Nome do Arquivo
		"INSTRUCOES CNAB",;		//Nome Port
		"INSTRUCOES CNAB",;		//Nome Esp
		"INSTRUCOES CNAB",;		//Nome Ing
		0,;												//Delete
		cModo,;											//Modo - (C)Compartilhado ou (E)Exclusivo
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

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OcorAtuSxb³ Autor ³ Claudio D. de Souza   ³ Data ³ 27.09.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza SXB               	                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ OcorAtuSxb                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ AtuOcorr                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OcorAtuSxb

Local aSaveArea	:= GetArea()                                           
Local aGrava	:= {}, nGrava
Local aCpoGrava := { 	"XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI",;
						"XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }, nCpoGrava


dbSelectArea("SXB")
dbSetOrder(1)
If !MsSeek('SEB'+'1'+'01'+'DB')
	aGrava := { 	{ "1", "01", "DB", "Ocorrencias CNAB", "", "", "SEB" },;
						{ "2", "01", "01","Codigo do Banco+Ocor" ,"Codigo del Banco+Eve","Bank Code+Bank Ocurr" ,""},;
						{ "4", "01", "01","Banco" ,"Banco" , "Bank" ,"EB_BANCO"},;
						{ "4", "01", "02","Ocorr. Sist." ,"Event Sist." , "Ocurr System" ,"EB_OCORR"},;
						{ "4", "01", "03","Descricao" ,"Descripcion" , "Description" ,"EB_DESCRI"},;
						{ "4", "01", "04","Ocorr Banco" ,"Event Banco" , "Ocurrence" ,"EB_REFBAN"},;
						{ "5", "01", "","" ,"" , "" ,"SEB->EB_REFBAN"},;
						{ "5", "01", "","" ,"" , "" ,"SEB->EB_DESCRI"}}
					
	For nGrava := 1 To Len(aGrava)
		Reclock("SXB",.T.)
		SXB->XB_ALIAS := 'SEB'
		For nCpoGrava := 1 To Len(aCpoGrava)
			If Len(aGrava[nGrava]) >= nCpoGrava		// Nao precisa descrever todos os itens na matriz
				Replace &(aCpoGrava[nCpoGrava]) With aGrava[nGrava][nCpoGrava]
			Endif
		Next
	    MsUnlock()
	 Next
EndIf	

RestArea(aSaveArea)

Return
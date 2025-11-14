#INCLUDE "Protheus.ch"
#INCLUDE "UpdJURA.ch"
//ATENCAO NAO MUDAR OS DEFINES
#DEFINE N_USADO   "€€€€€€€€€€€€€€€"  // Não Usado
#DEFINE USADO_I   "€€€€€€€€€€€€€€ "  // Usado somente pelo SIGAJUR
#DEFINE N_RESERV  "€€"               // NO USADO / NO BROWSE
#DEFINE RESERV_I  "þÀ"               // USADO / NO BROWSE
#DEFINE OBRIGAT   "€"                // OBRIGATORIO

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDJURA  ³ Autor ³Cicero Odilio Cruz     ³ Data ³ 15.01.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do modulo JUR                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaJURA- Implementacao de Campos/Indices entre Versoes    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDJURA                  

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
__lPyme := .F.

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
PRIVATE lEnd     
PRIVATE nModulo	 := 65 // 65 SIGAGAV, 36 SIGAQDO

Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002) //"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0003 //"Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| JURProc(@lEnd)},STR0004,STR0005,.F.),IIf(lEnd,Final(STR0006),oMainWnd:End())),oMainWnd:End()) // "Processando"###"Aguarde , processando preparação dos arquivos"###"Atualização efetuada!"

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ JURProc  ³ Autor ³ Cicero Odilio Cruz    ³ Data ³ 24/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV & Sisjuri										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function JURProc(lEnd)
Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F.

ProcRegua(1)
IncProc(STR0007)    //"Verificando integridade dos dicionários...."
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
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,'GAV')
			//nModulo		 := 65             
			//cModulo		 := 'SIGAGAV'
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0008+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o Tabelas.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc(STR0009) //"Analisando Tabelas..."
			cTexto += JURAtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc(STR0010) //"Analisando Dicionario de Dados..."
			cTexto += JURAtuSX3()			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os Indices .³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc(STR0011) //"Analisando Indices..."
			cTexto += JURAtuSIX()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padroes.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0012) //"Analisando Parametros..."
			cTexto += JURAtuSX6()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os gatilhos (SX7)	  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Gatilhos...")
			cTexto += JURAtuSX7()
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padroes.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0013) //"Analisando Consulta Padrao..."
			cTexto += JURAtuSXB()
			
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(STR0014+" ["+aArqUpd[nx]+"]")    //"Atualizando estruturas. Aguarde..."
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0002,STR0015+ aArqUpd[nx] + STR0016,{STR0017},2) //"Ateção"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
					cTexto += STR0018+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX		
		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := STR0018+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0019 From 3,0 to 340,417 PIXEL //"Atualizacao concluida "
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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DicAtuSX2 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV & Sisjuri										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function JURAtuSX2()
//X2_CHAVE X2_PATH X2_ARQUIVOC,X2_NOME,X2_NOMESPAC X2_NOMEENGC X2_DELET X2_MODO X2_TTS X2_ROTINA
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPAC","X2_NOMEENGC","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA"}

// para criacao de novas tabelas ... 
// aAdd(aSX2,{"QDV","\DADOSADV\","QDV990","NORMAS X DOCUMENTOS","NORMAS X DOCUMENTOS","NORMAS X DOCUMENTOS",0,"C","N",""})	

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("FS0")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo := SX2->X2_MODO

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])	
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/ "
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH 	:= cPath
			SX2->X2_ARQUIVO	:= aSX2[i,1]+cNome
			SX2->X2_MODO	:= cModo
			dbCommit()
			MsUnLock()
			IncProc(STR0020) //"Atualizando Dicionario de Arquivos..."
		EndIf
	EndIf
Next i

cTexto := STR0021+cAlias+CHR(13)+CHR(10) //"Foram criadas as seguintes tabelas : "

Return cTexto    


/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³JURAtuSX3 ³ Autor ³ Cicero Odilio Cruz    ³ Data ³24/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV & Sisjuri										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
                                                                          

Static Function JURAtuSX3()
Local aSX3         := {}
Local aEstrut      := {}
Local i            := 0
Local j            := 0
Local lSX3	       := .F.
Local cTexto       := ''
Local cAlias       := ''
Local lRet         := .F.
Local cOrdem       := 1

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

cOrdem := "00"

Aadd(aSX3,{"FSB",;				   		//Arquivo
	cOrdem,;				   			//Ordem
	"FSB_SJCASO",;						//Campo
	"C",;								//Tipo
	9,;							   		//Tamanho
	0,;						   			//Decimal
	"Cod.Cliente",;						//Titulo
	"Cod.Cliente",;						//Titulo SPA
	"Cod.Cliente",;			      	   	//Titulo ENG
	"Cod.Cliente",;						//Descricao
	"Cod.Cliente",;						//Descricao SPA
	"Cod.Cliente",;						//Descricao ENG
	"",;		  		 				//Picture
	"",;   			  					//VALID
	USADO_I,;							//USADO
	"",;								//RELACAO
	"",;					   			//F3
	1,;									//NIVEL
	RESERV_I,;							//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;							    //OBRIGAT
	"",;					   			//VLDUSER
	"",;	   							//CBOX
	"",;								//CBOX SPA
	"",;								//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"FSB",;				   		//Arquivo
	cOrdem,;				   			//Ordem
	"FSB_SJCLIE",;						//Campo
	"C",;								//Tipo
	6,;						   			//Tamanho
	0,;						   			//Decimal
	"Cliente Bcs",;						//Titulo
	"Cliente Bcs",;						//Titulo SPA
	"Cliente Bcs",;		      	   		//Titulo ENG
	"Cliente Bcs",;						//Descricao
	"Cliente Bcs",;						//Descricao SPA
	"Cliente Bcs",;						//Descricao ENG
	"999999",;		  		 			//Picture
	"",;   			  					//VALID
	USADO_I,;							//USADO
	"",;								//RELACAO
	"",;					   			//F3
	1,;									//NIVEL
	RESERV_I,;							//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"V",;								//VISUAL
	"R",;								//CONTEXT
	"",;							    //OBRIGAT
	"",;					   			//VLDUSER
	"",;	   							//CBOX
	"",;								//CBOX SPA
	"",;								//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"FTJ",;				   		//Arquivo
	cOrdem,;				   			//Ordem
	"FTJ_TIMEK",;						//Campo
	"C",;								//Tipo
	8,;						   			//Tamanho
	0,;						   			//Decimal
	"Timekeeper",;						//Titulo
	"Timekeeper",;						//Titulo SPA
	"Timekeeper",;		      	   		//Titulo ENG
	"Timekeeper da despesa",;			//Descricao
	"Timekeeper da despesa",;			//Descricao SPA
	"Timekeeper da despesa",;			//Descricao ENG
	"@!",;	  		  		 			//Picture
	"Existcpo('FSA')",;					//VALID
	USADO_I,;							//USADO
	"",;								//RELACAO
	"BCSFSA",;					   		//F3
	0,;									//NIVEL
	RESERV_I,;							//RESERV
	"",;								//CHECK
	"S",;								//TRIGGER
	"S",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	"",;							    //OBRIGAT
	"",;					   			//VLDUSER
	"",;	   							//CBOX
	"",;								//CBOX SPA
	"",;								//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"FSI",;				   		//Arquivo
	cOrdem,;				   			//Ordem
	"FSI_SJCASO",;						//Campo
	"C",;								//Tipo
	9,;							   		//Tamanho
	0,;						   			//Decimal
	"Caso Sisjuri",;					//Titulo
	"Caso Sisjuri",;					//Titulo SPA
	"Caso Sisjuri",;		      	   	//Titulo ENG
	"Caso Sisjuri",;					//Descricao
	"Caso Sisjuri",;					//Descricao SPA
	"Caso Sisjuri",;					//Descricao ENG
	"",;		  		 				//Picture
	"",;   			  					//VALID
	USADO_I,;							//USADO
	"",;								//RELACAO
	"BCSFSB",;				   			//F3
	1,;									//NIVEL
	RESERV_I,;							//RESERV
	"",;								//CHECK
	"S",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	OBRIGAT,;						    //OBRIGAT
	"",;					   			//VLDUSER
	"",;	   							//CBOX
	"",;								//CBOX SPA
	"",;								//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"FSI",;				   		//Arquivo
	cOrdem,;				   			//Ordem
	"FSI_SJCLIE",;						//Campo
	"C",;								//Tipo
	6,;						   			//Tamanho
	0,;						   			//Decimal
	"Cod.Cliente",;						//Titulo
	"Cod.Cliente",;						//Titulo SPA
	"Cod.Cliente",;		      	   		//Titulo ENG
	"Cod.Cliente",;						//Descricao
	"Cod.Cliente",;						//Descricao SPA
	"Cod.Cliente",;						//Descricao ENG
	"999999",;		  		 			//Picture
	"",;   			  					//VALID
	USADO_I,;							//USADO
	"",;								//RELACAO
	"BCSSA1",;					   		//F3
	1,;									//NIVEL
	RESERV_I,;							//RESERV
	"",;								//CHECK
	"S",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	OBRIGAT,;						    //OBRIGAT
	"",;					   			//VLDUSER
	"",;	   							//CBOX
	"",;								//CBOX SPA
	"",;								//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME


Aadd(aSX3,{"FSI",;				   		//Arquivo
	cOrdem,;				   			//Ordem
	"FSI_LOJA",;						//Campo
	"C",;								//Tipo
	2,;							   		//Tamanho
	0,;						   			//Decimal
	"Loja",;							//Titulo
	"Loja",;							//Titulo SPA
	"Loja",;				      	   	//Titulo ENG
	"Codigo da Loja",;					//Descricao
	"Codigo da Loja",;					//Descricao SPA
	"Codigo da Loja",;					//Descricao ENG
	"",;		  		 				//Picture
	"",;   			  					//VALID
	USADO_I,;							//USADO
	"",;								//RELACAO
	"",;					   			//F3
	1,;									//NIVEL
	RESERV_I,;							//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	OBRIGAT,;						    //OBRIGAT
	"",;					   			//VLDUSER
	"",;	   							//CBOX
	"",;								//CBOX SPA
	"",;								//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"FSI",;				   		//Arquivo
	cOrdem,;				   			//Ordem
	"FSI_TIPOD",;						//Campo
	"C",;								//Tipo
	3,;							   		//Tamanho
	0,;						   			//Decimal
	"Tipo Despesa",;					//Titulo
	"Tipo Despesa",;					//Titulo SPA
	"Cost Type",;			      	   	//Titulo ENG
	"Tipo de Despesa",;					//Descricao
	"Tipo de Despesa",;					//Descricao SPA
	"Cost Type",;						//Descricao ENG
	"999",;		  		 				//Picture
	"GVM002CHG(@M->FSI_TIPOD,3,1) .and. Existcpo('FSG') .and. GVM002TDoc(M->FSI_TIPOD,If(AtIsRotina('GAVM002'),M->FTJ_TIPDOC,'1'))",;   //VALID
	USADO_I,;							//USADO
	"",;								//RELACAO
	"FSG",;					   			//F3
	1,;									//NIVEL
	RESERV_I,;							//RESERV
	"",;								//CHECK
	"S",;								//TRIGGER
	"S",;								//PROPRI
	"S",;								//BROWSE
	"A",;								//VISUAL
	"R",;								//CONTEXT
	OBRIGAT,;						    //OBRIGAT
	"",;					   			//VLDUSER
	"",;	   							//CBOX
	"",;								//CBOX SPA
	"",;								//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"S"})								//PYME

Aadd(aSX3,{"SE1",;				   		//Arquivo
	cOrdem,;				   			//Ordem
	"E1_E_BCS",;						//Campo
	"C",;								//Tipo
	1,;							   		//Tamanho
	0,;						   			//Decimal
	"Titulo Bcs",;						//Titulo
	"Titulo Bcs",;						//Titulo SPA
	"Titulo Bcs",;						//Titulo ENG
	"Titulo Bcs",;						//Descricao
	"Titulo Bcs",;						//Descricao SPA
	"Titulo Bcs",;						//Descricao ENG
	"",;		  		 				//Picture
	"",;   								//VALID
	USADO_I,;							//USADO
	"",;								//RELACAO
	"",;					   			//F3
	1,;									//NIVEL
	RESERV_I,;							//RESERV
	"",;								//CHECK
	"",;								//TRIGGER
	"S",;								//PROPRI
	"N",;								//BROWSE
	"V",;								//VISUAL
	"R",;								//CONTEXT
	"",;							    //OBRIGAT
	"",;					   			//VLDUSER
	"",;	   							//CBOX
	"",;								//CBOX SPA
	"",;								//CBOX ENG
	"",;								//PICTVAR
	"",;								//WHEN
	"",;								//INIBRW
	"",;								//SXG
	"",;								//FOLDER
	"N"})								//PYME


ProcRegua(Len(aSX3))

dbSelectArea("SX3")
SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)

	If !Empty(aSX3[i][1])

		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,aSX3[i,1])
		EndIf

		If !dbSeek(aSX3[i,3])

		    // busca a numeracao da Ordem
			// dbSelectArea("SX3")
			SX3->(DbSetOrder(1))	
			SX3->(MsSeek("FSI"+"Z",.T.))
			SX3->(dbSkip(-1))
			lRet   := .F.
			If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "FSI"
				aSX3[i,2]  := Soma1(SX3->X3_ORDEM)
			Else      
				aSX3[i,2]  := "01"
			EndIf

  			SX3->(DbSetOrder(2))	

//			campos a serem inclusos no dicionario
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Dados...")
			lSX3	:= .T.

		Else
//			campos ja existentes no dicionario com alteracao de propriedades
			RecLock("SX3",.F.)
			For j:=7 To Len(aSX3[i])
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

cTexto := STR0022+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "

If lSX3
	
//	Desativo os campos não mais utilizados 
//	If dbSeek("QDH_NORMA")
//		RecLock("SX3",.F.)
//		X3_USADO  := N_USADO
//		X3_RESERV := N_RESERV
//		X3_BROWSE := "N"
//	    MsUnLock()
//	EndIf 
//	cTexto := STR0022+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "

	//Help de Campos
	//Parametro logico .T. ele apenas regrava os dados
	//Parametro logico .F. ele insere os dados
	PutHelp("FSI_SJCLIE"    ,{"Codigo do Cliente Bcs                   ","                                        "},{},{},.F.)
	PutHelp("FSI_SJCASO"    ,{"Codigo do Caso Bcs                      ","                                        "},{},{},.F.)

	cTexto += STR0023+CHR(13)+CHR(10)  //"Inclusao dos Help s de campo"

EndIf


Return cTexto

/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³JURAtuSIX ³ Autor ³Adilson Soeiro         ³ Data ³01/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV & Sisjuri										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß /*/

Static Function JURAtuSIX()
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

Aadd(aSIX,{"FSB",;
	"C",;
	"FSB_FILIAL+FSB_CODCLI+FSB_SJCASO",;
	"Cliente+ Caso",;
	"Cliente+ Caso",;
	"Cliente+ Caso",;
	"S",;
	"",;
	"CASOBCS",;
	"S"})

//	Aadd(aSIX,{"QDV",;
//		"1",;
//		"QDV_FILIAL+QDV_DOCTO+QDV_RV+QDV_NORMA",;
//		"Documento+Revisao+Norma",;
//		"Documento+Revisao+Norma",;
//		"Documento+Revisao+Norma",;
//		"S",;
//		"",;
//		"",;
//		"S"})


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
	EndIf
Next i

If lSix
	cTexto := STR0024+CHR(13)+CHR(10)+ cTexto//"Indices atualizados  : "
EndIf

Return cTexto


/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³JURAtuSX6 ³ Autor ³ Cicero Cruz           ³ Data ³16/05/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX6                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV & Sisjuri										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Static Function JURAtuSX6()
Local aEstrut := {}
Local aSX6   := {}
Local i      := 0
Local j      := 0
Local cTexto := ''  
Local lAtu := .F.

aEstrut :=	{	"X6_FIL",;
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

cTexto += "Atualizando o arquivo de Parametros " + CRLF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MV_NFEARG1                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aSX6,{	"  ",;
			"MV_GAVBCSX",;
			"C",;
			"Define o recurso WEB para uso do sistema      ",;
			"Sisjuri/BCS (1=Recurso Bcs, 2=Recurso GAV)    ",;
			"                                              ",;
			"Define o recurso WEB para uso do sistema      ",;
			"Sisjuri/BCS (1=Recurso Bcs, 2=Recurso GAV)    ",;
			"                                              ",;
			"Define o recurso WEB para uso do sistema      ",;
			"Sisjuri/BCS (1=Recurso Bcs, 2=Recurso GAV)    ",;
			"                                              ",;
			"1",;
			"1",;
			"1",;
			"S",;
			"S"}) 

Aadd(aSX6,{	"  ",;
			"MV_GAVBCSW",;
			"C",;
			"Define o endereco WEB para uso do sistema     ",;
			"Sisjuri/BCS                                   ",;
			"                                              ",;
			"Define o endereco WEB para uso do sistema     ",;
			"Sisjuri/BCS                                   ",;
			"                                              ",;
			"Define o endereco WEB para uso do sistema     ",;
			"Sisjuri/BCS                                   ",;
			"                                              ",;
			"http://192.168.11.8:8080/SisjuriWS/DespesaWSService?wsdl",;
			"http://192.168.11.8:8080/SisjuriWS/DespesaWSService?wsdl",;
			"http://192.168.11.8:8080/SisjuriWS/DespesaWSService?wsdl",;
			"S",;
			"S"}) 

/*/

// Parametros utilizados:

// MV_VLRETIR
// VALOR MINIMO PARA DISPENSA DE RETENCAO DE IRRF
// 10,00

// MV_GAVTPD
// TIPO DE DOCUMENTO
// Na ausencia do parametro sera adotado como default o tipo de documento "NF" 

//                                                - codigo de natureza utilizado pelo produto -
// MV_GAVNTHO
// CODIGO DE NATUREZA PADRAO PARA DESPESA
// 412454

// MV_GAVNTDE
// CODIGO DE NATUREZA PADRAO PARA HONORARIO
// 311102

//                                                - codigo de produto de Honorario e Despesa -
// MV_GAVPHON
// CODIGO DO PRODUTO HONORÁRIO
// Na ausencia do parâmetro sera adotado como default o codigo de produto Honorario "CODBCSH" 

// MV_GAVPDES
// CODIGO DO PRODUTO DESPESAS
// Na ausencia do parametro sera adotado como default o codigo de produto Despesa "CODBCSD" 

// MV_MGV40D
// TAMANHO DA NUMERACAO DO TITULO (SE1)
// Na ausencia do parametro sera adotado como default o tamanho do titulo como 6 

Aadd(aSX6,{	"  ",;
			"MV_GAVNTHO",;
			"C",;
			"Clientes nacionais                            ",;
			"                                              ",;
			"                                              ",;
			"Clientes nacionais                            ",;
			"                                              ",;
			"                                              ",;
			"Clientes nacionais                            ",;
			"                                              ",;
			"                                              ",;
			"1010001",;
			"1010001",;
			"1010001",;
			"S",;
			"S"}) 

Aadd(aSX6,{	"  ",;
			"MV_GAVNTDE",;
			"C",;
			"Despesas reembonsaveis p/ Clientes nacionais  ",;
			"                                              ",;
			"                                              ",;
			"Despesas reembonsaveis p/ Clientes nacionais  ",;
			"                                              ",;
			"                                              ",;
			"Despesas reembonsaveis p/ Clientes nacionais  ",;
			"                                              ",;
			"                                              ",;
			"1010005",;
			"1010005",;
			"1010005",;
			"S",;
			"S"}) 

Aadd(aSX6,{	"  ",;
			"MV_MGV40A",;
			"C",;
			"Clientes externos                             ",;
			"                                              ",;
			"                                              ",;
			"Clientes externos                             ",;
			"                                              ",;
			"                                              ",;
			"Clientes externos                             ",;
			"                                              ",;
			"                                              ",;
			"1010002",;
			"1010002",;
			"1010002",;
			"S",;
			"S"}) 

Aadd(aSX6,{	"  ",;
			"MV_MGV40B",;
			"C",;
			"Clientes orgaos publicos                      ",;
			"                                              ",;
			"                                              ",;
			"Clientes orgaos publicos                      ",;
			"                                              ",;
			"                                              ",;
			"Clientes orgaos publicos                      ",;
			"                                              ",;
			"                                              ",;
			"1010003",;
			"1010003",;
			"1010003",;
			"S",;
			"S"}) 

Aadd(aSX6,{	"  ",;
			"MV_MGV40C",;
			"C",;
			"Despesas reembonsaveis p/ Clientes nacionais  ",;
			"                                              ",;
			"                                              ",;
			"Despesas reembonsaveis p/ Clientes nacionais  ",;
			"                                              ",;
			"                                              ",;
			"Despesas reembonsaveis p/ Clientes nacionais  ",;
			"                                              ",;
			"                                              ",;
			"1010004",;
			"1010004",;
			"1010004",;
			"S",;
			"S"}) 
/*/


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizacion de los parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX6")
ProcRegua(Len(aSX6))
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !dbSeek(aSX6[i,1]+aSX6[i,2])
		RecLock("SX6",.T.)
		cTexto += STR0025 + AllTrim(aSX6[i,2]) + CHR(13)+CHR(10)   //"    Criacao do Parametro : " 
	Else
		RecLock("SX6",.F.)
		cTexto += STR0026 + AllTrim(aSX6[i,2]) + CHR(13)+CHR(10) //"    Atualizacao do Parametro: "
	Endif

	For j:=1 To Len(aSX6[i])
		If FieldPos(aEstrut[j])>0
			FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
		EndIf
	Next j
	dbCommit()
	MsUnLock()
	lAtu := .T.
	IncProc(STR0027) //"Atualizando Parametros..."
Next i    

If lAtu
     cTexto += STR0028+CHR(13)+CHR(10)     //"Verifique  o conteúdo dos parametros atualizados!"
EndIf
Return (cTexto)


/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³JURAtuSXB ³ Autor ³ Cicero Cruz           ³ Data ³15/01/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV & Sisjuri										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Static Function JURAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

// Consulta do Tipo de Papel
//Tipo 1 - Cabeçalho e Tabela 
Aadd(aSXB,{"BCSSA1","1","01","RE","Cliente      ","Cliente      ","Cliente      ","SA1"           ,""}) 
//Tipo 2 - Campos da pesquisa
Aadd(aSXB,{"BCSSA1","2","01","01","             ","             ","             ","PesqClieBCS()" ,""}) 
//Tipo 3 - Deixa incluir um novo
//Tipo 4 - Campos do Browse
//Tipo 5 - Retorno
Aadd(aSXB,{"BCSSA1","5","01","01","             ","             ","             ","PADR(ALLTrim(str(val(SA1->A1_COD),LEN(SA1->A1_COD))),LEN(SA1->A1_COD))",""})
Aadd(aSXB,{"BCSSA1","5","01","02","             ","             ","             ","SA1->A1_LOJA",""})
//Tipo 6 - Filtro

// Consulta do Tipo de Papel
//Tipo 1 - Cabeçalho e Tabela 
Aadd(aSXB,{"BCSFSB","1","01","RE","Caso         ","Caso         ","Caso         ","FSB"           ,""}) 
//Tipo 2 - Campos da pesquisa
Aadd(aSXB,{"BCSFSB","2","01","01","             ","             ","             ","PesqCasoBCS(SA1->A1_COD)" ,""}) 
//Tipo 3 - Deixa incluir um novo
//Tipo 4 - Campos do Browse
//Tipo 5 - Retorno
Aadd(aSXB,{"BCSFSB","5","01","01","             ","             ","             ","FSB->FSB_SJCASO",""})
//Tipo 6 - Filtro

// Consulta do Tipo de Papel
//Tipo 1 - Cabeçalho e Tabela 
Aadd(aSXB,{"BCSFSA","1","01","RE","Timekeeper   ","Timekeeper   ","Timekeeper   ","FSA"           ,""}) 
//Tipo 2 - Campos da pesquisa
Aadd(aSXB,{"BCSFSA","2","01","01","             ","             ","             ","PesqTmkpBCS()" ,""}) 
//Tipo 3 - Deixa incluir um novo
//Tipo 4 - Campos do Browse
//Tipo 5 - Retorno
Aadd(aSXB,{"BCSFSA","5","01","01","             ","             ","             ","FSA->FSA_CODIGO",""}) 
//Tipo 6 - Filtro

// Consulta do Tipo de Papel
// Tipo 1 - Cabeçalho e Tabela 
//    Aadd(aSXB,{"QAK2  ","1","01","DB","Normas       ","Normas       ","Norms        ","QAK"           ,""}) 
// Tipo 2 - Campos da pesquisa
//    Aadd(aSXB,{"QAK2  ","2","01","01","Norma        ","Norma        ","Norm         ",""              ,""}) 
// Tipo 3 - Deixa incluir um novo
// Tipo 4 - Campos do Browse
//    Aadd(aSXB,{"QAK2  ","4","01","01","Norma        ","Norma        ","Norm         ","QAK->QAK_NORMA",""}) 
//    Aadd(aSXB,{"QAK2  ","4","01","02","Descricao    ","Descripcion  ","Description  ","QAK->QAK_DESC" ,""}) 
// Tipo 5 - Retorno
//    Aadd(aSXB,{"QAK2  ","5","01","01","             ","             ","             ","QAK->QAK_NORMA",""}) 
//    Aadd(aSXB,{"QAK2  ","5","01","02","             ","             ","             ","QAK->QAK_DESC" ,""}) 
// Tipo 6 - Filtro

procRegua(Len(aSXB))


//		If dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
//         while XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA == aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]
//				SXB->(RecLock("SXB",.F.))
//				SXB->(DbDelete())
//				SXB->(MsUnlock())
//              SXB->(dbskip())
//         enddo
//      endif


dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			RecLock("SXB",.F.)
		Else
			RecLock("SXB",.T.)
		endif
           
		lSXB := .T.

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
		IncProc(STR0029) //"Atualizando Consultas Padroes..."
	EndIf
Next i

If lSXB
	cTexto := STR0030+cAlias+CHR(13)+CHR(10) //"Foram incluídas as seguintes consultas padrão : "
EndIf

Return(cTexto)


/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³JURAtuSX7 ³ Autor ³Adilson Soeiro         ³ Data ³ 26.11.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV & Sisjuri                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Static Function JURAtuSX7()

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX7   := .F.
Local cTexto := ''

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

aAdd(aSX7,{	"FSI_SJCASO",;					//Campo
			"001",;							//Sequencia
			"FSB->FSB_SJCLIE",;				//Regra
			"FSI_SJCLIE",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"FSI_SJCASO",;					//Campo
			"002",;							//Sequencia
			"FSB->FSB_LOJA",;				//Regra
			"FSI_LOJA",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"FSI_SJCASO",;					//Campo
			"003",;							//Sequencia
			"'0001'",;						//Regra
			"FSI_LOCALI",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"FSI_SJCLIE",;					//Campo
			"001",;							//Sequencia
			"SA1->A1_LOJA",;				//Regra
			"FSI_LOJA",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"FSI_SJCLIE",;					//Campo
			"002",;							//Sequencia
			"'0001'",;						//Regra
			"FSI_LOCALI",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"FSI_PERCEN",;					//Campo
			"001",;							//Sequencia
			"GavMoedCon( NIL, cBCS_TCASO, M->FSI_VLRORI, DDATABASE, M->FTJ_MOEDA, .T.)[2]",;						//Regra
			"FSI_VLMCON",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			"AtIsRotina('GAVM002')"})		//Condicao

aAdd(aSX7,{	"FSI_VLRORI",;					//Campo
			"001",;							//Sequencia
			"GavMoedCon( NIL, cBCS_TCASO, M->FSI_VLRORI, DDATABASE, M->FTJ_MOEDA, .T.)[2]",;						//Regra
			"FSI_VLMCON",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"",;							//Alias
			0,;								//Ordem do Indice
			"",;							//Chave
			"S",;							//Proprietario
			"AtIsRotina('GAVM002')"})		//Condicao

/*/
aAdd(aSX7,{	"NN1_CODPRO",;					//Campo
			"001",;							//Sequencia
			"GavMoedCon( NIL, cBCS_TCASO, M->FSI_VLRORI, DDATABASE, M->FTJ_MOEDA, .T.)[2]",;	//Regra
			"FSI_VLMCON",;	      			//Campo Dominio
			"P",;              				//Tipo
			"N",;  							//Posiciona?
			"SB1",;							//Alias
			1,;								//Ordem do Indice
			'xFilial("SB1")+M->NN1_CODPRO',;	//Chave
			"S",;							//Proprietario
			""})							//Condicao
/*/

ProcRegua(Len(aSX7))

dbSelectArea("SX7")
SX7->(DbSetOrder(1))

For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)
		Else	
			RecLock("SX7",.F.)
		Endif
		lSX7 := .T.
		For j:=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Gatilhos...")
	
		If SX3->(MsSeek(aSX7[i,1])) .And. SX3->X3_TRIGGER <> "S"
			SX3->(RecLock("SX3",.F.))
			SX3->X3_TRIGGER:="S"	
			SX3->(MsUnLock())
		EndIf
	
	EndIf
Next i

If lSX7
	cTexto += "Gatilhos Atualizados"+CHR(13)+CHR(10)
EndIf

Return cTexto

/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV & Sisjuri										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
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
	Aviso( STR0002+" !", STR0031, { "Ok" }, 2 ) 
	lEnd := .F.
Else
	lEnd := .T.
EndIf                                 

Return( lOpen ) 

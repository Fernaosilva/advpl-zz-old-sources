#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDQMT01.CH"

#DEFINE N_USADO   "€€€€€€€€€€€€€€€"  // NAO ALTERAR
#DEFINE USADO     "€€€€€€€€€€€€€€ "  // NAO ALTERAR
#DEFINE RESERV_I  "þÀ"               // NAO ALTERAR
#DEFINE RESERV_II "þÀ"               // NAO ALTERAR
#DEFINE OBRIGAT   "€"                // OBRIGATORIO

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDQMT01 ³ Autor ³Cicero Odilio Cruz     ³ Data ³ 07.11.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do modulo QMT                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaQMT - Implementacao de Campos/Indices entre Versoes    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDQMT01                  

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
__lPyme := .F.

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
PRIVATE lEnd     
PRIVATE nModulo	 := 22 //SIGAQMT

Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002) //"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0003 //"Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| QMTProc(@lEnd)},STR0004,STR0005,.F.),IIf(lEnd,Final(STR0006),oMainWnd:End())),oMainWnd:End()) // "Processando"###"Aguarde , processando preparação dos arquivos"###"Atualização efetuada!"

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QMTProc  ³ Autor ³ Cicero Odilio Cruz    ³ Data ³ 24/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao QDO                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QMTProc(lEnd)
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
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo		:= 22 //SIGAQMT
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0008+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o Tabelas.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc(STR0009) //"Analisando Tabelas..."
			cTexto += QMTAtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc(STR0010) //"Analisando Dicionario de Dados..."
			cTexto += QMTAtuSX3()			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os Indices .³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc(STR0011) //"Analisando Indices..."
			cTexto += QMTAtuSIX()  
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os parametros       .³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0012) //"Analisando Parametros..."
			cTexto += QDOAtuSX6()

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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DicAtuSX2 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QMTAtuSX2()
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

aAdd(aSX2,{"QN4","\DADOSADV\","QN4990","MOVIMENTACAO INSTR. FILIAIS","MOVIMENTACAO INSTR. FILIAIS","MOVIMENTACAO INSTR. FILIAIS",0,"E","N",""})	
aAdd(aSX2,{"QN5","\DADOSADV\","QN5990","INSTRUMENTOS DISPONIVEIS   ","INSTRUMENTOS DISPONIVEIS   ","INSTRUMENTOS DISPONIVEIS   ",0,"E","N",""})	

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("QM2")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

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
			dbCommit()
			MsUnLock()
			IncProc(STR0020) //"Atualizando Dicionario de Arquivos..."
		EndIf
	EndIf
Next i

cTexto := STR0021+cAlias+CHR(13)+CHR(10) //"Foram criadas as seguintes tabelas : "

Return cTexto    

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QMTAtuSX3 ³ Autor ³ Cicero Odilio Cruz    ³ Data ³07/11/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao QDO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QMTAtuSX3()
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

dbSelectArea("SX3")
SX3->(DbSetOrder(1))	
SX3->(MsSeek("QN4"+"Z",.T.))
SX3->(dbSkip(-1))
lRet   := .F.
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QDV"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
Else      
	cOrdem  := "01"
	lRet := .T.
EndIf

If lRet //01
	Aadd(aSX3,{"QML",;				   		//Arquivo
		"21",;				   			//Ordem
		"QML_DESCR",;						//Campo
		"C",;								//Tipo
		30,;						   		//Tamanho
		0,;						   			//Decimal
		"Desc. Instr.",;					//Titulo
		"Desc. Instr.",;					//Titulo SPA
		"Inst. Name",;			      	   	//Titulo ENG
		"Descr. Instrum.",;				//Descricao
		"Descr. Instrum.",;				//Descricao SPA
		"Instr. Name",;					//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   		  					//VALID
		N_USADO,;							//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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

Endif

If lRet //01
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_FILIAL",;						//Campo
		"C",;								//Tipo
		2,;						   			//Tamanho
		0,;						   			//Decimal
		"Filial",;							//Titulo
		"Sucursal",;						//Titulo SPA
		"Branch",;			      	   		//Titulo ENG
		"Filial do Sistema",;				//Descricao
		"Sucursal",;						//Descricao SPA
		"Branch of the System",;			//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		N_USADO,;							//USADO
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
		"N"})								//PYME

Endif

cOrdem  := Soma1(cOrdem)

If lRet  //02
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_INSTR",;						//Campo
		"C",;								//Tipo
		16,;						   		//Tamanho
		0,;						   			//Decimal
		"Instrumento",;						//Titulo
		"Instrumento",;						//Titulo SPA
		"Instrument",;			      	   	//Titulo ENG
		"Codigo do Instrumento",;			//Descricao
		"Codigo del Instrumento",;			//Descricao SPA
		"Instrument Code",;					//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet  //03
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_REVINS",;						//Campo
		"C",;								//Tipo
		2,;						   			//Tamanho
		0,;						   			//Decimal
		"Rev. Instrum",;					//Titulo
		"Rev. Instrum",;					//Titulo SPA
		"Instrum Rev.",;			       	//Titulo ENG
		"Revisao do Instrumento",;			//Descricao
		"Revision del Instrumento",;		//Descricao SPA
		"Instrument Revision",;				//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //04
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_FILINS",;						//Campo
		"C",;								//Tipo
		2,;							   		//Tamanho
		0,;						   			//Decimal
		"Fil. Instrum",;					//Titulo
		"Fil. Instrum",;					//Titulo SPA
		"Fil. Instrum",;			      	//Titulo ENG
		"Filial Instrum",;		  			//Descricao
		"Filial Instrum",;		   			//Descricao SPA
		"Filial Instrum",;					//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //05
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_DTASAI",;						//Campo
		"D",;								//Tipo
		8,;						   	  		//Tamanho
		0,;						   			//Decimal
		"Data Saida",;						//Titulo
		"Fch Salida",;						//Titulo SPA
		"Exit Date",;			      	   	//Titulo ENG
		"Data Saida",;		   				//Descricao
		"Fecha Salida",;		   			//Descricao SPA
		"Exit Datea",;				   		//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //06
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_HORSAI",;						//Campo
		"C",;								//Tipo
		5,;						   			//Tamanho
		0,;						   			//Decimal
		"Hora Saida",;						//Titulo
		"Hora Salida",;						//Titulo SPA
		"Exit Date",;			      	   	//Titulo ENG
		"Hora Saida",;		   				//Descricao
		"Hora de Salida",;		  			//Descricao SPA
		"Leaving Time",;					//Descricao ENG
		"99:99",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //07
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_RESSAI",;						//Campo
		"C",;								//Tipo
		10,;						   		//Tamanho
		0,;						   			//Decimal
		"Resp. Saida",;						//Titulo
		"Resp. Saida",;						//Titulo SPA
		"Resp. Saida",;			      	   	//Titulo ENG
		"Responsavel Saida",;	   			//Descricao
		"Responsavel Saida",;		  		//Descricao SPA
		"Responsavel Saida",;				//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //08
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_FILRSA",;						//Campo
		"C",;								//Tipo
		2,;						  	 		//Tamanho
		0,;						   			//Decimal
		"Fil Resp Sai",;					//Titulo
		"Fil Resp Sai",;					//Titulo SPA
		"Fil Resp Sai",;			      	//Titulo ENG
		"Filial Responsavel Saida",;		//Descricao
		"Filial Responsavel Saida",;		//Descricao SPA
		"Filial Responsavel Saida",;		//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet  //09
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_DEPRSA",;						//Campo
		"C",;								//Tipo
		13,;						   		//Tamanho
		0,;						   			//Decimal
		"Dep. Res Sai",;					//Titulo
		"Dep. Res Sai",;					//Titulo SPA
		"Dep. Res Sai",;			       	//Titulo ENG
		"Departamento Resp. Saida",;		//Descricao
		"Departamento Resp. Saida",;		//Descricao SPA
		"Departamento Resp. Saida",;		//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet   //10
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_DTAENT",;						//Campo
		"D",;								//Tipo
		8,;						   	   		//Tamanho
		0,;						   			//Decimal
		"Data Entrada",;					//Titulo
		"Fch Entrada",;			 			//Titulo SPA
		"Inflow Date",;		      		   	//Titulo ENG
		"Data Entrada",;					//Descricao
		"Fecha Entrada",;					//Descricao SPA
		"Inflow date",;						//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //11
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_HORENT",;						//Campo
		"C",;								//Tipo
		5,;						   			//Tamanho
		0,;						   			//Decimal
		"Hora Entrada",;					//Titulo
		"Hora Entrada",;					//Titulo SPA
		"EntranceTime",;			  	   	//Titulo ENG
		"Hora de Entrada",;					//Descricao
		"Hora de Entrada",;					//Descricao SPA
		"Entrance Time",;					//Descricao ENG
		"99:99",;		  		 			//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet  //12
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_RESENT",;						//Campo
		"C",;								//Tipo
		10,;						   		//Tamanho
		0,;						   			//Decimal
		"Resp. Entrad",;					//Titulo
		"Resp. Entrad",;					//Titulo SPA
		"Resp. Entrad",;			       	//Titulo ENG
		"Responsavel Entrada",;				//Descricao
		"Responsavel Entrada",;		   		//Descricao SPA
		"Responsavel Entrada",;				//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //13
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_FILREN",;						//Campo
		"C",;								//Tipo
		2,;						   			//Tamanho
		0,;						   			//Decimal
		"Fil Res Entr",;						//Titulo
		"Fil Res Entr",;						//Titulo SPA
		"Fil Res Entr",;			      	   	//Titulo ENG
		"Filial do Resp da Entrada",;			//Descricao
		"Filial do Resp da Entrada",;			//Descricao SPA
		"Filial do Resp da Entrada",;					//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet  //14
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_DEPREN",;						//Campo
		"C",;								//Tipo
		13,;						   		//Tamanho
		0,;						   			//Decimal
		"Dep Res Entr",;					//Titulo
		"Dep Res Entr",;					//Titulo SPA
		"Dep Res Entr",;		      	   	//Titulo ENG
		"Depto do Resp. da Entrada",;		//Descricao
		"Depto do Resp. da Entrada",;		//Descricao SPA
		"Depto do Resp. da Entrada",;		//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //15
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_TPMOV",;						//Campo
		"C",;								//Tipo
		1,;				 			   		//Tamanho
		0,;						   			//Decimal
		"Tipo Movimen",;					//Titulo
		"Tipo Movimen",;					//Titulo SPA
		"Tipo Movimen",;		      	   	//Titulo ENG
		"Tipo Movimento",;		 			//Descricao
		"Tipo Movimento",;			//Descricao SPA
		"Tipo Movimento",;					//Descricao ENG
		"9",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"S",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;							    //OBRIGAT
		"",;					   			//VLDUSER
		"1=Emprestimo;2=Calibracao",;	 	//CBOX
		"1=Emprestimo;2=Calibracao",;		//CBOX SPA
		"1=Emprestimo;2=Calibracao",;		//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //16
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_TPDEV",;						//Campo
		"C",;								//Tipo
		1,;						   			//Tamanho
		0,;						   			//Decimal
		"Tipo Devoluc",;					//Titulo
		"Tipo Devoluc",;					//Titulo SPA
		"Tipo Devoluc",;			      	//Titulo ENG
		"Tipo de Devolução",;				//Descricao
		"Tipo de Devolução",;				//Descricao SPA
		"Tipo de Devolução",;				//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
		"S",;								//PROPRI
		"S",;								//BROWSE
		"A",;								//VISUAL
		"R",;								//CONTEXT
		"",;							    //OBRIGAT
		"",;					   			//VLDUSER
		"1=Devol. Obrigatoria;2=Devol. Nao Obrigatoria",;		//CBOX
		"1=Devol. Obrigatoria;2=Devol. Nao Obrigatoria",;		//CBOX SPA
		"1=Devol. Obrigatoria;2=Devol. Nao Obrigatoria",;		//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //17
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_DTADEV",;						//Campo
		"D",;								//Tipo
		8,;			   				   		//Tamanho
		0,;						   			//Decimal
		"Data Dev.",;						//Titulo
		"Data Dev.",;						//Titulo SPA
		"Data Dev.",;			      	   	//Titulo ENG
		"Data Devolucao",;			//Descricao
		"Data Devolucao",;			//Descricao SPA
		"Data Devolucao",;					//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //18
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_ULTMOV",;						//Campo
		"C",;								//Tipo
		1,;				 			   		//Tamanho
		0,;						   			//Decimal
		"Ultim Movim",;						//Titulo
		"Ultim Movim",;						//Titulo SPA
		"Ultim Movim",;			      	   	//Titulo ENG
		"Ultima Movimentacao",;				//Descricao
		"Ultima Movimentacao",;				//Descricao SPA
		"Ultima Movimentacao",;				//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //19
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_CODJUS",;						//Campo
		"C",;								//Tipo
		6,;		 					   		//Tamanho
		0,;						   			//Decimal
		"Texto Justif",;					//Titulo
		"Texto Justif",;					//Titulo SPA
		"Texto Justif",;			      	//Titulo ENG
		"Texto da Justificativa",;			//Descricao
		"Texto da Justificativa",;			//Descricao SPA
		"Texto da Justificativa",;			//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //20
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_SEQUEN",;						//Campo
		"C",;								//Tipo
		10,;						   		//Tamanho
		0,;						   			//Decimal
		"Sequencia",;						//Titulo
		"Sequencia",;						//Titulo SPA
		"Sequencia",;			      	   	//Titulo ENG
		"Sequencia",;						//Descricao
		"Sequencia",;						//Descricao SPA
		"Sequencia",;						//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet  //21
	Aadd(aSX3,{"QN4",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN4_TIPO",;						//Campo
		"C",;								//Tipo
		16,;						   		//Tamanho
		0,;						   			//Decimal
		"Familia",;							//Titulo
		"Familia",;							//Titulo SPA
		"Familia",;			      		   	//Titulo ENG
		"Codigo da Familia",;				//Descricao
		"Codigo da Familia",;				//Descricao SPA
		"Codigo da Familia",;				//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif
 
cOrdem  := "01"

If lRet //01
	Aadd(aSX3,{"QN5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN5_FILIAL",;		  				//Campo
		"C",;								//Tipo
		2,;							   		//Tamanho
		0,;		   				   			//Decimal
		"Filial",;	   						//Titulo
		"Sucursal",;	  					//Titulo SPA
		"Branch",;	  			      	   	//Titulo ENG
		"Filial do Sistema",;				//Descricao
		"Sucursal",;   						//Descricao SPA
		"Branch of the System",;			//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		N_USADO,;							//USADO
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
		"N"})								//PYME
Endif
 
cOrdem  := Soma1(cOrdem)

If lRet //02
	Aadd(aSX3,{"QN5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN5_CONFIT",;		  				//Campo
		"C",;								//Tipo
		1,;							   		//Tamanho
		0,;		   				   			//Decimal
		"Aprovacao",;	   					//Titulo
		"Aprovacao",;	  					//Titulo SPA
		"Aprovacao",;	   				    //Titulo ENG
		"Aprovacao",;						//Descricao
		"Aprovacao",;   					//Descricao SPA
		"Aprovacao",;	  					//Descricao ENG
		"@!",;		  		 				//Picture
		'Pertence("12")',;   			  	//VALID
		USADO,;								//USADO
		"1",;								//RELACAO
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
		"1=Sim;2=Nao",;	   					//CBOX
		"1=Si;2=No",;						//CBOX SPA
		"1=Yes;2=No",;						//CBOX ENG
		"",;								//PICTVAR
		"",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME
Endif
 
cOrdem  := Soma1(cOrdem)

If lRet //03
	Aadd(aSX3,{"QN5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN5_INSTR",;		 				//Campo
		"C",;								//Tipo
		16,;						   		//Tamanho
		0,;		   				   			//Decimal
		"Instrumento",;	   					//Titulo
		"Instrumento",;	  					//Titulo SPA
		"Instrumento",;	   			   	   	//Titulo ENG
		"Instrumento",;						//Descricao
		"Instrumento",;   					//Descricao SPA
		"Instrumento",;	  					//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		".F.",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME
Endif
 
cOrdem  := Soma1(cOrdem)

If lRet //04
	Aadd(aSX3,{"QN5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN5_REVINS",;		  				//Campo
		"C",;								//Tipo
		2,;							   		//Tamanho
		0,;		   				   			//Decimal
		"Rev. Instrum",;	   				//Titulo
		"Rev. Instrum",;	  				//Titulo SPA
		"Rev. Instrum",;	   	     	   	//Titulo ENG
		"Revisao Instrumento",;				//Descricao
		"Revisao Instrumento",;   			//Descricao SPA
		"Revisao Instrumento",;	  			//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		".F.",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //05
	Aadd(aSX3,{"QN5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN5_FILINS",;		  				//Campo
		"C",;								//Tipo
		2,;							   		//Tamanho
		0,;		   				   			//Decimal
		"Filial Instr",;	   				//Titulo
		"Filial Instr",;	  				//Titulo SPA
		"Filial Instr",;	   	      	   	//Titulo ENG
		"Filial Instrumento",;				//Descricao
		"Filial Instrumento",;   			//Descricao SPA
		"Filial Instrumento",;	  			//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		".F.",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //06
	Aadd(aSX3,{"QN5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN5_TPDEV",;		  				//Campo
		"C",;								//Tipo
		1,;							   		//Tamanho
		0,;		   				   			//Decimal
		"Tipo Devoluc",;	   				//Titulo
		"Tipo Devoluc",;	  				//Titulo SPA
		"Tipo Devoluc",;	  	      	   	//Titulo ENG
		"Tipo Devolução",;					//Descricao
		"Tipo Devolução",;   				//Descricao SPA
		"Tipo Devolução",;	  				//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		".F.",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet  //07
	Aadd(aSX3,{"QN5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN5_DTADEV",;		  				//Campo
		"D",;								//Tipo
		8,;							   		//Tamanho
		0,;		   				   			//Decimal
		"Data Devoluc",;	   				//Titulo
		"Data Devoluc",;	  				//Titulo SPA
		"Data Devoluc",;	   	     	   	//Titulo ENG
		"Data Devolução",;					//Descricao
		"Data Devolução",;   				//Descricao SPA
		"Data Devolução",;	  				//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //08
	Aadd(aSX3,{"QN5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN5_STATUS",;						//Campo
		"C",;								//Tipo
		1,;							   		//Tamanho
		0,;		   				   			//Decimal
		"Status",;	   						//Titulo
		"Status",;	  						//Titulo SPA
		"Status",;	   				   	   	//Titulo ENG
		"Status",;							//Descricao
		"Status",;   						//Descricao SPA
		"Status",;	  						//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //09
	Aadd(aSX3,{"QN5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN5_TIPO",;						//Campo
		"C",;								//Tipo
		16,;							   		//Tamanho
		0,;		   				   			//Decimal
		"Familia",;	   						//Titulo
		"Familia",;	  						//Titulo SPA
		"Familia",;	   				   	   	//Titulo ENG
		"Familia",;							//Descricao
		"Familia",;   						//Descricao SPA
		"Familia",;	  						//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		".F.",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet  //10
	Aadd(aSX3,{"QN5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN5_RESOBR",;						//Campo
		"C",;								//Tipo
		10,;						   		//Tamanho
		0,;						   			//Decimal
		"Resp. Obriga",;					//Titulo
		"Resp. Obriga",;					//Titulo SPA
		"Resp. Obriga",;			       	//Titulo ENG
		"Responsavel Obrigatório",;				//Descricao
		"Responsavel Obrigatório",;		   		//Descricao SPA
		"Responsavel Obrigatório",;				//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet //11
	Aadd(aSX3,{"QN5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN5_FILOBR",;						//Campo
		"C",;								//Tipo
		2,;						   			//Tamanho
		0,;						   			//Decimal
		"Fil Res Obri",;					//Titulo
		"Fil Res Obri",;					//Titulo SPA
		"Fil Res Obri",;			      	//Titulo ENG
		"Filial do Resp Obrigatorio",;		//Descricao
		"Filial do Resp Obrigatorio",;		//Descricao SPA
		"Filial do Resp Obrigatorio",;		//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif

cOrdem  := Soma1(cOrdem)

If lRet  //12
	Aadd(aSX3,{"QN5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN5_DEPOBR",;						//Campo
		"C",;								//Tipo
		13,;						   		//Tamanho
		0,;						   			//Decimal
		"Dep Res Obri",;					//Titulo
		"Dep Res Obri",;					//Titulo SPA
		"Dep Res Obri",;		      	   	//Titulo ENG
		"Depto do Resp Obrigatório",;		//Descricao
		"Depto do Resp Obrigatório",;		//Descricao SPA
		"Depto do Resp Obrigatório",;		//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		"N"})								//PYME
Endif
cOrdem  := Soma1(cOrdem)
If lRet //13
	Aadd(aSX3,{"QN5",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QN5_ULFILL",;						//Campo
		"C",;								//Tipo
		2,;							   		//Tamanho
		0,;		   				   			//Decimal
		"Ult. Fil",;	   					//Titulo
		"Ult. Fil",;	  					//Titulo SPA
		"Ult. Fil",;	   				   	//Titulo ENG
		"Ultima Filial",;					//Descricao
		"Ultima Filial",;   				//Descricao SPA
		"Ultima Filial",;	  				//Descricao ENG
		"@!",;		  		 				//Picture
		"",;   			  					//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"",;					   			//F3
		1,;									//NIVEL
		RESERV_I,;							//RESERV
		"",;								//CHECK
		"",;								//TRIGGER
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
		".F.",;								//WHEN
		"",;								//INIBRW
		"",;								//SXG
		"",;								//FOLDER
		"N"})								//PYME
Endif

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
			IncProc("Atualizando Dicionario de Dados...")
		Endif
	EndIf
Next i

If lSX3
	
	cTexto := STR0022+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "

	PutHelp("PQML_DESCR"   ,{"Descrição do instrumento movimentado. ","                                       "},{},{},.F.)
	PutHelp("PQN4_FILIAL"  ,{"Indica a qual filial pertence o       ","registro.                              "},{},{},.F.)
	PutHelp("PQN4_INSTR"   ,{"Código do Instrumento movimentado.    ","                                       "},{},{},.F.)
	PutHelp("PQN4_REVINS"  ,{"Revisão do instrumento movimentado.   ","                                       "},{},{},.F.)
	PutHelp("PQN4_FILINS"  ,{"Filial do Instrumento movimentado.    ","                                       "},{},{},.F.)
	PutHelp("PQN4_DTASAI"  ,{"Data de Saída do Instrumento.         ","                                       "},{},{},.F.)
	PutHelp("PQN4_HORSAI"  ,{"Hora de Saida do Instrumento.         ","                                       "},{},{},.F.)
	PutHelp("PQN4_RESSAI"  ,{"Responsável pela saída do Instrumento.","                                       "},{},{},.F.)
	PutHelp("PQN4_FILRSA"  ,{"Filial do responsável pela saída do   ","instrumento.                           "},{},{},.F.)
	PutHelp("PQN4_DEPRSA"  ,{"Departamento do responsável pela saída","do instrumento.                        "},{},{},.F.)
	PutHelp("PQN4_DTAENT"  ,{"Data de Entrada do Instrumento.       ","                                       "},{},{},.F.)
	PutHelp("PQN4_HORENT"  ,{"Hora de Entrada do Instrumento.       ","                                       "},{},{},.F.)
	PutHelp("PQN4_RESENT"  ,{"Responsável pela entrada do           ","Instrumento.                           "},{},{},.F.)
	PutHelp("PQN4_FILREN"  ,{"Filial do Responsável pela entrada do ","Instrumento.                           "},{},{},.F.)
	PutHelp("PQN4_DEPREN"  ,{"Departamento do responsável pela      ","entrada do Instrumento.                "},{},{},.F.)
	PutHelp("PQN4_TPMOV"   ,{"Tipo de movimentação do Instrumento   ","1 = Empréstimo / 2 = Calibração.       "},{},{},.F.)
	PutHelp("PQN4_TPDEV"   ,{"Tipo de devolução do Instrumento  1 = "," Obrigatória / 2 = Não Obrigatória.    "},{},{},.F.)
	PutHelp("PQN4_DTADEV"  ,{"Data de devolução do Instrumento.     ","                                       "},{},{},.F.)
	PutHelp("PQN4_ULTMOV"  ,{"Indica a ultima movimentação do       ","Instrumento.                           "},{},{},.F.)
	PutHelp("PQN4_CODJUS"  ,{"Código da Justificativa da rejeição da","Devolução ou Emprestimo do Instrumento."},{},{},.F.)
	PutHelp("PQN4_SEQUEN"  ,{"Sequencia de Movimentação do          ","instrumento.                           "},{},{},.F.)
	PutHelp("PQN4_TIPO"    ,{"Familia do instrumento.               ","                                       "},{},{},.F.)
	PutHelp("PQN5_FILIAL"  ,{"Indica a qual filial o registro       ","pertence.                              "},{},{},.F.)
	PutHelp("PQN5_CONFIT"  ,{"Indica a Aprovação da movimentação.   ","                                       "},{},{},.F.)
	PutHelp("PQN5_INSTR"   ,{"Código do Instrumento movimentado.    ","                                       "},{},{},.F.)
	PutHelp("PQN5_REVINS"  ,{"Revisão do Instrumento movimentado.   ","                                       "},{},{},.F.)
	PutHelp("PQN5_FILINS"  ,{"Filial do Instrumento.                ","                                       "},{},{},.F.)
	PutHelp("PQN5_TPDEV"   ,{"Tipo de Devolução do Instrumento.     ","                                       "},{},{},.F.)
	PutHelp("PQN5_DTADEV"  ,{"Data de Devolução do Instrumento.     ","                                       "},{},{},.F.)
	PutHelp("PQN5_STATUS"  ,{"Indica o status do Instrumento.       ","                                       "},{},{},.F.)
	PutHelp("PQN5_TIPO"    ,{"Indica a familia do Instrumento.      ","                                       "},{},{},.F.)
	PutHelp("PQN5_RESOBR"  ,{"Indica o Responsável caso a devolução ","seja obrigatória.                      "},{},{},.F.)
	PutHelp("PQN5_FILOBR"  ,{"Indica a Filial do responsável caso a ","devolução seja obrigatória.            "},{},{},.F.)
	PutHelp("PQN5_DEPOBR"  ,{"Indica o Departamento do responsável  ","caso a devolução seja obrigatória.     "},{},{},.F.)
	PutHelp("PQN5_ULFILL"  ,{"Ultima filial do Instrumento          ","                                       "},{},{},.F.)
	cTexto += STR0023+CHR(13)+CHR(10)  //"Inclusao dos Help s de campo"
	
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QDOAtuSIX ³ Autor ³Cicero Cruz            ³ Data ³01/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao QDO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QMTAtuSIX()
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

	Aadd(aSIX,{"QN4",;
		"1",;
		"QN4_FILIAL+QN4_INSTR+QN4_REVINS+QN4_FILINS+QN4_ULTMOV",;
		"Instrumento+Rev. Instrum+Fil. Instrum+Ultim Movim",;
		"Instrumento+Rev. Instrum+Fil. Instrum+Ultim Movim",;
		"Instrumento+Rev. Instrum+Fil. Instrum+Ultim Movim",;
		"S",;
		"",;
		"",;
		"S"})

		Aadd(aSIX,{"QN4",;
		"2",;
		"QN4_FILIAL+QN4_SEQUEN",;
		"Sequencia",;
		"Sequencia",;
		"Sequencia",;
		"S",;
		"",;
		"",;
		"S"})
		
		Aadd(aSIX,{"QN4",;
		"3",;
		"QN4_FILIAL+QN4_TIPO",;
		"Familia",;
		"Familia",;
		"Familia",;
		"S",;
		"",;
		"",;
		"S"})

	Aadd(aSIX,{"QN5",;
		"1",;
		"QN5_FILIAL+QN5_INSTR+QN5_REVINS+QN5_FILINS",;
		"Instrumento+Rev. Instrum+Fil. Instrum",;
		"Instrumento+Rev. Instrum+Fil. Instrum",;
		"Instrumento+Rev. Instrum+Fil. Instrum",;
		"S",;
		"",;
		"",;
		"S"})

	Aadd(aSIX,{"QN5",;
		"2",;
		"QN5_FILIAL+QN5_TIPO",;
		"Familia",;
		"Familia",;
		"Familia",;
		"S",;
		"",;
		"",;
		"S"})
		
	Aadd(aSIX,{"QN7",;
		"2",;
		"",;
		"Instrumento + Revisao do Instrumento",;
		"Instrumento + Revision del Instrumento",;
		"Instrumento + Revision of instrument",;
		"S",;
		"",;
		"",;
		"S"})
				
ProcRegua(Len(aSIX))
dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			If aSIX[i,1] == "QN7" .and. aSIX[i,2] == "2"
				Loop
			EndIf	
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			If !(aSIX[i,1] == "QN7" .and. aSIX[i,2] == "2")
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
			Else
				DbDelete()  
				lSix := .T.
			Endif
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao QDO                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDQMT01  ºAutor  ³Iolanda Vilanova    º Data ³  11/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao de processamento da gravacao do SX6                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QMT                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QDOAtuSX6()
Local aEstrut := {}
Local aSX6   := {}
Local i      := 0
Local j      := 0
Local cTexto := ''  
Local lAtu := .F.

dbSelectArea("SX6")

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
Aadd(aSX6,{	SPACE(len(SX6->X6_FIL)),;
			"MV_QMTPMOV",;
			"C",;
			"Define o tipo de movimentação a ser utilizada ",;
			"no QMT(1=Mov.entre Deptos de uma Filial/2=Mov ",;
			"entre Deptos de outra Filial                  ",;
			"Define o tipo de movimentação a ser utilizada ",;
			"no QMT(1=Mov.entre Deptos de uma Filial/2=Mov ",;
			"entre Deptos de outra Filial                  ",;
			"Define o tipo de movimentação a ser utilizada ",;
			"no QMT(1=Mov.entre Deptos de uma Filial/2=Mov ",;
			"entre Deptos de outra Filial                  ",;
			"1",;
			"1",;
			"1",;
			"S",;
			"N"}) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualizacion de los parametros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ProcRegua(Len(aSX6))
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !dbSeek(aSX6[i,1]+aSX6[i,2])
		RecLock("SX6",.T.)
		cTexto += STR0025 + AllTrim(aSX6[i,2]) + CHR(13)+CHR(10)   //"    Criação do Parametro : " 
	Else
		RecLock("SX6",.F.)
		cTexto += STR0026 + AllTrim(aSX6[i,2]) + CHR(13)+CHR(10) //"    Atualização do Parametro: "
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

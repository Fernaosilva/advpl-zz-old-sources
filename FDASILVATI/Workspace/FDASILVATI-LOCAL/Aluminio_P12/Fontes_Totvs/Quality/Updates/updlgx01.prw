#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLGX01.CH"

#DEFINE N_USADO   "€€€€€€€€€€€€€€€"  // NAO ALTERAR
#DEFINE USADO     "€€€€€€€€€€€€€€ "  // NAO ALTERAR
#DEFINE RESERV_I  "þÀ"               // NAO ALTERAR
#DEFINE RESERV_II "þÀ"               // NAO ALTERAR
#DEFINE OBRIGAT   "€"                // OBRIGATORIO

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDLGX01 ³ Autor ³Denis Martins		    ³ Data ³ 15.07.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas da integracao Quality Logix        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Integracao Quality - Logix							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDLGX01                  
                                           
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
__lPyme := .F.

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
PRIVATE lEnd     
//PRIVATE nModulo	 := 22 //SIGAQMT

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
±±³Fun‡…o    ³ QMTProc  ³ Autor ³ Denis Martins		    ³ Data ³ 15/07/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Integracao Quality - Logix                                 ³±±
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
//			nModulo		:= 22 //SIGAQMT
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

aAdd(aSX2,{"QNA","\DADOSADV\","QNA990","TRAT.EXCECOES QUALITY-LOGIX","TRAT.EXECOCES QUALITY-LOGIX","TRAT.EXECOCES QUALITY-LOGIX",0,"C","N",""})	
aAdd(aSX2,{"QNB","\DADOSADV\","QNB990","LOG INTEGRACAO QUALITY-LOGX","LOG INTEGRACAO QUALITY-LOGX","LOG INTEGRACAO QUALITY-LOGX",0,"C","N",""})	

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
±±³Fun‡…o    ³QMTAtuSX3 ³ Autor ³ Denis Martins		    ³ Data ³15/07/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Integracao Quality - Logix                                 ³±±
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
SX3->(MsSeek("QNA"+"Z",.T.))
SX3->(dbSkip(-1))
lRet   := .F.
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QNA"
	cOrdem  := Soma1(SX3->X3_ORDEM)
	lRet := .T.
Else      
	cOrdem  := "01"
	lRet := .T.
EndIf
If lRet //01
	Aadd(aSX3,{"QNA",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QNA_FILIAL",;						//Campo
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
	Aadd(aSX3,{"QNA",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QNA_TIPOPE",;						//Campo
		"C",;								//Tipo
		1,;						   		//Tamanho
		0,;						   			//Decimal
		"Tipo Oper",;						//Titulo
		"Tipo Oper",;						//Titulo SPA
		"Tipo Oper",;			      	   	//Titulo ENG
		"Tipo de Operacao",;			//Descricao
		"Tipo de Operacao",;			//Descricao SPA
		"Tipo de Operacao",;					//Descricao ENG
		"",;		  		 				//Picture
		"",;  				//VALID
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
		"1=Unidade de Medida",;	   			//CBOX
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
	Aadd(aSX3,{"QNA",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QNA_UNIMED",;						//Campo
		"C",;								//Tipo
		2,;						   			//Tamanho
		0,;						   			//Decimal
		"Un.Medida",;						//Titulo
		"Un.Medida",;						//Titulo SPA
		"Un.Medida",;			       		//Titulo ENG
		"Unidade de Medida",;				//Descricao
		"Unidade de Medida",;				//Descricao SPA
		"Unidade de Medida",;				//Descricao ENG
		"",;		  		 				//Picture
		'ExistCpo("SAH")',; 				//VALID
		USADO,;								//USADO
		"",;								//RELACAO
		"SAH",;					   			//F3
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
	Aadd(aSX3,{"QNA",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QNA_UNLGIX",;						//Campo
		"C",;								//Tipo
		3,;							   		//Tamanho
		0,;						   			//Decimal
		"Un Med Logix",;					//Titulo
		"Un Med Logix",;					//Titulo SPA
		"Un Med Logix",;			      	//Titulo ENG
		"Unidade de Medida Logix",;			//Descricao
		"Unidade de Medida Logix",;			//Descricao SPA
		"Unidade de Medida Logix",;			//Descricao ENG
		"",;		  		 				//Picture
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
	Aadd(aSX3,{"QNB",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QNB_FILIAL",;		  				//Campo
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
	Aadd(aSX3,{"QNB",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QNB_STATUS",;		  				//Campo
		"C",;								//Tipo
		1,;							   		//Tamanho
		0,;		   				   			//Decimal
		"Status",;	   						//Titulo
		"Status",;	  						//Titulo SPA
		"Status",;	   				    	//Titulo ENG
		"Status do Log",;					//Descricao
		"Status do Log",;   				//Descricao SPA
		"Status do Log",;					//Descricao ENG
		"",;		  		 				//Picture
		'Pertence("012")',;    			  	//VALID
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
		"0=Informacao;1=Reimportar;2=Reimportado",;	 //CBOX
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

If lRet //03
	Aadd(aSX3,{"QNB",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QNB_PROCED",;		 				//Campo
		"C",;								//Tipo
		10,;						   		//Tamanho
		0,;		   				   			//Decimal
		"Procedimento",;	   				//Titulo
		"Procedimento",;	  				//Titulo SPA
		"Procedimento",;	   		   	   	//Titulo ENG
		"Codigo do Procedimento",;			//Descricao
		"Codigo do Procedimento",;   		//Descricao SPA
		"Codigo do Procedimento",;	  		//Descricao ENG
		"",;		  		 				//Picture
		"",;					//VALID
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
		"",;								//CBOX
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
	Aadd(aSX3,{"QNB",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QNB_DESCRI",;		  				//Campo
		"C",;								//Tipo
		190,;							   	//Tamanho
		0,;		   				   			//Decimal
		"Descricao",;	   					//Titulo
		"Descricao",;	  					//Titulo SPA
		"Descricao",;	   	     	   		//Titulo ENG
		"Descricao do Erro de Proc",;		//Descricao
		"Descricao do Erro de Proc",;   	//Descricao SPA
		"Descricao do Erro de Proc",;	  	//Descricao ENG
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
	Aadd(aSX3,{"QNB",;				   		//Arquivo
		cOrdem,;				   			//Ordem
		"QNB_DATA",;		  				//Campo
		"D",;								//Tipo
		8,;							   		//Tamanho
		0,;		   				   			//Decimal
		"Data",;	   				//Titulo
		"Data",;	  				//Titulo SPA
		"Data",;	   	      	   	//Titulo ENG
		"Data do Log",;				//Descricao
		"Data do Log",;   			//Descricao SPA
		"Data do Log",;	  			//Descricao ENG
		"",;		  		 				//Picture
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

	PutHelp("PQNA_FILIAL"  ,{"Indica a qual filial pertence o       ","registro.                              "},{},{},.F.)
	PutHelp("PQNA_TIPOPE"   ,{"Indica o tipo de operacao realizada. ","                                       "},{},{},.F.)
	PutHelp("PQNA_UNIMED"  ,{"Indica a unidade de medida do Protheus","                                       "},{},{},.F.)
	PutHelp("PQNA_UNLGIX"  ,{"Indica a unidade de medida do Logix   ","                                       "},{},{},.F.)
	PutHelp("PQNB_FILIAL"  ,{"Indica a qual filial o registro       ","										  "},{},{},.F.)
	PutHelp("PQNB_STATUS"  ,{"Indica o status do registro / procedi ","mento.                                 "},{},{},.F.)
	PutHelp("PQNB_PROCED"  ,{"Indica o procedimento oriundo do Logix","                                       "},{},{},.F.)
	PutHelp("PQNB_DESCRI"   ,{"Indica a descricao do log de procedi  ","mento.                                 "},{},{},.F.)
	PutHelp("PQN5_DATA"    ,{"Indica a data da importacao do procedi","mento.                                 "},{},{},.F.)
	cTexto += STR0023+CHR(13)+CHR(10)  //"Inclusao dos Help s de campo"
	
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QDOAtuSIX ³ Autor ³Denis Martins          ³ Data ³15/07/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Integracao Quality - Logix                                 ³±±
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

	Aadd(aSIX,{"QNA",;
		"1",;
		"QNA_FILIAL+QNA_TIPOPE+QNA_UNLGIX",;
		"Tp.Operacao+Unidade Medida - Logix",;
		"Tp.Operacao+Unidade Medida - Logix",;
		"Tp.Operacao+Unidade Medida - Logix",;
		"S",;
		"",;
		"",;
		"S"})

	Aadd(aSIX,{"QNB",;
		"1",;
		"QNB_FILIAL+QNB_STATUS+QNB_PROCED",;
		"Status+Procedimento",;
		"Status+Procedimento",;
		"Status+Procedimento",;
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Integracao Quality - Logix                                 ³±±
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
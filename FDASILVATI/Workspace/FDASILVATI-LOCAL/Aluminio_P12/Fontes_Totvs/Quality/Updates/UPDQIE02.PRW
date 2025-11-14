#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDQIE02.CH"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao alterar o nome das DEFINE's  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE X3_USADO_EMUSO		"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO	"€€€€€€€€€€€€€€€"   
#DEFINE X3_RESERV			"”€"   	// Usado QIE / NO BROWSE

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UPDQIE02  ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 14.05.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Rotina de compatibilizacao das tabelas do ambiente SIGAQIE  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAQIE                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDQIE02()

Private cArqEmp		:= "SIGAMAT.EMP"
Private __cInterNet	:= NIL
Private __lPyme 	:= .F.
Private cMessage	:= NIL
Private aArqUpd	 	:= {}
Private aREOPEN	 	:= {}
Private oMainWnd 	:= NIL
Private lEnd     	:= NIL
Private nModulo	 	:= 21 		//SIGAQIE

Set Dele On

If MsgYesNo(STR0002,Upper(STR0001))  //"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
	
	DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0002 //"Atualização do Dicionário"
	
	ACTIVATE WINDOW oMainWnd ;
		ON INIT (Processa({|lEnd| QIEProc(@lEnd)},STR0004,STR0005,.F.),oMainWnd:End()) //"Processando"###"Aguarde , processando preparação dos arquivos"###"Atualização efetuada!"

Endif
	
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³QIEProc   ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 14.05.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao dos arquivos            ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QIEProc(lEnd)

Local cTexto    := ""
Local cFile     := ""
Local cMask     := STR0007	//"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicoes a serem consideradas na definicao dos campos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Titulo 		= 12 caracteres
// Descricao 	= 25 caracteres
// Help			= 40 caracteres por linha de help

ProcRegua(1)
IncProc(STR0008) 	//"Verificando integridade dos dicionários...."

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
			nModulo		:= 21 	//SIGAQIE
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0009+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)	//"Empresa : "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(4)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0013)	//"Analisando arquivos de indices..." 
			cTexto += QIEAtuSIX()				

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os Dicionario de Arquivos  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0011)//"Analisando Dicionario de Arquivos..."
			cTexto += QIEAtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os Dicionario de Dados     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0012)//"Analisando Dicionario de Dados..."
			cTexto += QIEAtuSX3()			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os Dicionario de Parametros³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0026)//"Analisando Dicionario de Dados..."
			cTexto += QIEAtuSX6()			

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(STR0015+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
				
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0001,STR0017+aArqUpd[nx]+STR0018,{STR0019},2)		//"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
					cTexto += STR0020+aArqUpd[nx]+CHR(13)+CHR(10) 				//"Ocorreu um erro desconhecido durante a atualizacao da tabela : "
				EndIf
			Next nX		
		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := STR0021+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0022 From 3,0 to 340,417 PIXEL //"Atualizacao concluida "
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
EndIf 	

Return( .T. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³QIEAtuSIX ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 14.05.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SIX - Indices        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Atualizacao QIE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function QIEAtuSIX()

Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

Aadd(aSIX,{"QEL",;
	"3",;
	"QEL_FILIAL+QEL_FORNEC+QEL_LOJFOR+QEL_PRODUT+QEL_NISERI+QEL_TIPONF+DTOS(QEL_DTENTR)+QEL_LOTE+QEL_LABOR+QEL_NUMSEQ",;
	"Fornecedor + Loja Fornec. + Produto + Agr.N.Fiscal + Tipo NF + Data En + Num Seq",;
	"Proveedor + Tda. Proveed + Producto + Agr. Fact. + Tipo Fact. + Fch En + Num Sec",;
	"Supplier + Suppl. Unit + Product + Grp.Invoice + Inv. Type + Delivery + Seq Num",;
	"S",;
	"",;
	"",;
	"N"})

Aadd(aSIX,{"QER",;
	"5",;
	"QER_FILIAL+QER_PRODUT+QER_REVI+QER_FORNEC+QER_LOJFOR+QER_NISERI+QER_TIPONF+QER_LOTE+QER_LABOR+QER_ENSAIO+DTOS(QER_DTMEDI)+QER_HRMEDI+QER_NUMSEQ",;
	"Produto + Revisao + Fornecedor + Loja Fornec. + Agr.N.Fiscal + Tipo de",;
	"Producto + Revision + Proveedor + Tda. Proveed + Agr. Factura + Tipo d",;
	"Product + Revision + Supplier + Suppl. Unit + Grp.Invoice + Inv. Type",;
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
			lDelInd := .T. 		//Se for alteracao precisa apagar o indice do banco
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
		IncProc(STR0028)	//"Atualizando índices..."
	EndIf
Next i

If lSix
	cTexto += STR0029+cAlias+CHR(13)+CHR(10)	//"indices atualizados  : "
EndIf

Return( cTexto )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³QIEAtuSX2 ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 14.05.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX2                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Atualizacao QIE                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function QIEAtuSX2()

Local 	aSX2   	:= 	{}
Local 	aEstrut	:= 	{}
Local 	nI     	:=	0
Local 	nJ     	:= 	0
Local 	lSX2 	:= 	.F.
Local	cTexto	:=	""
Local	lNew	:=	.F.

aEstrut := {"X2_CHAVE", "X2_UNICO"}

Aadd(aSX2,{"QEL",;
	"QEL_FILIAL+QEL_FORNEC+QEL_LOJFOR+QEL_PRODUT+QEL_NISERI+QEL_TIPONF+DTOS(QEL_DTENTR)+QEL_LOTE+QEL_LABOR+QEL_NUMSEQ"})

Aadd(aSX2,{"QEP",;
	"QEP_FILIAL+QEP_CODTAB+QEP_FORNEC+QEP_LOJFOR+QEP_PRODUT+DTOS(QEP_DTENTR)+QEP_LOTE+QEP_NTFISC+QEP_SERINF+QEP_ITEMNF+QEP_NUMSEQ"})

Aadd(aSX2,{"QER",;
	"QER_FILIAL+QER_PRODUT+QER_REVI+QER_FORNEC+QER_LOJFOR+QER_NISERI+QER_TIPONF+DTOS(QER_DTENTR)+QER_LOTE+QER_LABOR+QER_ENSAIO+DTOS(QER_DTMEDI)+QER_HRMEDI+QER_NUMSEQ"})

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
SX2->(dbSetOrder(1))

For nI := 1 To Len (aSX2)
	If SX2->(DbSeek (aSX2[nI][1]))
		lNew	:= .F.
		lSX2	:= .T.

		RecLock("SX2", lNew)
		For nJ := 1 To Len (aSX2[nI])
			If (SX2->(FieldPos (aEstrut[nJ]))>0)
				SX2->(FieldPut (FieldPos (aEstrut[nJ]), aSX2[nI, nJ]))
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
	EndIf
	IncProc(STR0031)	//"Atualizando Dicionario de Arquivos..."
Next nI

If (lSX2)
	cTexto := STR0032+CHR(13)+CHR(10) 	//"- Cadastro de tabelas foi alterada. Favor reindexar a tabela: SX2"
	cTexto += CHR(13)+CHR(10)
EndIf

Return( cTexto )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³QIEAtuSX3 ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 14.05.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX3 - Campos         ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function QIEAtuSX3()

Local aSX3		:= {}
Local aEstrut	:= {}
Local i			:= 0
Local j			:= 0
Local lSX3		:= .F.
Local lIncSX3	:= .F.
Local cTexto	:= ""
Local cAlias	:= ""
Local cOrdem	:= ""
Local aPHelpEng	:= {}
Local aPHelpSpa	:= {}
Local aPHelpPor := {}

aEstrut:= {	"X3_ARQUIVO"	,;	//01
			"X3_ORDEM"  	,;	//02
			"X3_CAMPO"  	,;	//03
			"X3_TIPO"   	,;	//04
			"X3_TAMANHO"	,;	//05
			"X3_DECIMAL"	,;	//06
			"X3_TITULO" 	,;	//07
			"X3_TITSPA" 	,;	//08
			"X3_TITENG" 	,;	//09
			"X3_DESCRIC"	,;	//10
			"X3_DESCSPA"	,;	//11
			"X3_DESCENG"	,;	//12
			"X3_PICTURE"	,;	//13
			"X3_VALID"  	,;	//14
			"X3_USADO"  	,;	//15
			"X3_RELACAO"	,;	//16
			"X3_F3"     	,;	//17
			"X3_NIVEL"  	,;	//18
			"X3_RESERV" 	,;	//19
			"X3_CHECK"  	,;	//20
			"X3_TRIGGER"	,;	//21
			"X3_PROPRI" 	,;	//22
			"X3_BROWSE" 	,;	//23
			"X3_VISUAL" 	,;	//24
			"X3_CONTEXT"	,;	//25
			"X3_OBRIGAT"	,;	//26
			"X3_VLDUSER"	,;	//27
			"X3_CBOX"   	,;	//28
			"X3_CBOXSPA"	,;	//29
			"X3_CBOXENG"	,;	//30
			"X3_PICTVAR"	,;	//31
			"X3_WHEN"   	,;	//32
			"X3_INIBRW" 	,;	//33
			"X3_GRPSXG" 	,;	//34
			"X3_FOLDER"		,;	//35
			"X3_PYME"		}	//36

dbSelectArea("SX3")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QEL_NUMSEQ                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSeek("QEL"+"Z",.T.)
dbSkip(-1)
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QEL"

	cOrdem := Soma1(SX3->X3_ORDEM)

	Aadd(aSX3,{	"QEL"						,;	//01 - X3_ARQUIVO
				cOrdem						,;	//02 - X3_ORDEM
				"QEL_NUMSEQ"				,;	//03 - X3_CAMPO
				"C"							,;	//04 - X3_TIPO
				TamSX3("QEK_NUMSEQ")[1]		,;	//05 - X3_TAMANHO
				TamSX3("QEK_NUMSEQ")[2]		,;	//06 - X3_DECIMAL
				"Num.Sequenc."				,;	//07 - X3_TITULO
				"Num.Secuenc."				,;	//08 - X3_TITSPA
				"Seq. Number"				,;	//09 - X3_TITENG
				"Numero Sequencial da Mov."	,;	//10 - X3_DESCRIC
				"Numero Secuencial de Mov."	,;	//11 - X3_DESCSPA
				"Movement Sequent. Number"	,;	//12 - X3_DESCENG
				"@!"						,;	//13 - X3_PICTURE
				""							,;	//14 - X3_VALID
				X3_USADO_NAOUSADO			,;	//15 - X3_USADO
				""							,;	//16 - X3_RELACAO
				""							,;	//17 - X3_F3
				1							,;	//18 - X3_NIVEL
				X3_RESERV					,;	//19 - X3_RESERV
				""							,;	//20 - X3_CHECK
				""							,;	//21 - X3_TRIGGER
				"S"							,;	//22 - X3_PROPRI
				"N"							,;	//23 - X3_BROWSE
				""							,;	//24 - X3_VISUAL
				""							,;	//25 - X3_CONTEXT
				""		 					,;	//26 - X3_OBRIGAT
				""							,;	//27 - X3_VLDUSER
				""							,;	//28 - X3_CBOX
				""							,;	//29 - X3_CBOXSPA
				""							,;	//30 - X3_CBOXENG
				""							,;	//31 - X3_PICTVAR
				""							,;	//32 - X3_WHEN
				""							,;	//33 - X3_INIBRW
				""							,;	//34 - X3_GRPSXG
				""							,;	//35 - X3_FOLDER
				"S"							})	//36 - X3_PYME 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ HELP DE CAMPO                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aPHelpPor := {"Indica o numero sequencial da movimenta-","cao."}
	aPHelpEng := {"Indica o numero sequencial da movimenta-","cao."}
	aPHelpSpa := {"Indica o numero sequencial da movimenta-","cao."}
	PutHelp("PQEL_NUMSEQ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ QER_NUMSEQ                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSeek("QER"+"Z",.T.)
dbSkip(-1)
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "QER"

	cOrdem := Soma1(SX3->X3_ORDEM)

	Aadd(aSX3,{	"QER"						,;	//01 - X3_ARQUIVO
				cOrdem						,;	//02 - X3_ORDEM
				"QER_NUMSEQ"				,;	//03 - X3_CAMPO
				"C"							,;	//04 - X3_TIPO
				TamSX3("QEK_NUMSEQ")[1]		,;	//05 - X3_TAMANHO
				TamSX3("QEK_NUMSEQ")[2]		,;	//06 - X3_DECIMAL
				"Num.Sequenc."				,;	//07 - X3_TITULO
				"Num.Secuenc."				,;	//08 - X3_TITSPA
				"Seq. Number"				,;	//09 - X3_TITENG
				"Numero Sequencial da Mov."	,;	//10 - X3_DESCRIC
				"Numero Secuencial de Mov."	,;	//11 - X3_DESCSPA
				"Movement Sequent. Number"	,;	//12 - X3_DESCENG
				"@!"						,;	//13 - X3_PICTURE
				""							,;	//14 - X3_VALID
				X3_USADO_NAOUSADO			,;	//15 - X3_USADO
				""							,;	//16 - X3_RELACAO
				""							,;	//17 - X3_F3
				1							,;	//18 - X3_NIVEL
				X3_RESERV					,;	//19 - X3_RESERV
				""							,;	//20 - X3_CHECK
				""							,;	//21 - X3_TRIGGER
				"S"							,;	//22 - X3_PROPRI
				"N"							,;	//23 - X3_BROWSE
				""							,;	//24 - X3_VISUAL
				""							,;	//25 - X3_CONTEXT
				""		 					,;	//26 - X3_OBRIGAT
				""							,;	//27 - X3_VLDUSER
				""							,;	//28 - X3_CBOX
				""							,;	//29 - X3_CBOXSPA
				""							,;	//30 - X3_CBOXENG
				""							,;	//31 - X3_PICTVAR
				""							,;	//32 - X3_WHEN
				""							,;	//33 - X3_INIBRW
				""							,;	//34 - X3_GRPSXG
				""							,;	//35 - X3_FOLDER
				"S"							})	//36 - X3_PYME 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ HELP DE CAMPO                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aPHelpPor := {"Indica o numero sequencial da movimenta-","cao."}
	aPHelpEng := {"Indica o numero sequencial da movimenta-","cao."}
	aPHelpSpa := {"Indica o numero sequencial da movimenta-","cao."}
	PutHelp("PQER_NUMSEQ",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

Endif

ProcRegua(Len(aSX3))

SX3->(dbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If Ascan(aArqUpd,aSX3[i,1]) == 0
			cTexto += STR0023 + aSX3[i,1] + CRLF //" Atualizacao da Tabela     "
			Aadd(aArqUpd,aSX3[i,1])
		Endif
		If !dbSeek(aSX3[i,3])
			RecLock("SX3",.T.)
			lIncSX3	:= .T.
			cTexto	+= STR0024 + aSX3[i,3] + CRLF //" Criacao do Campo   "
		Else
			RecLock("SX3",.F.)
			lIncSX3	:= .F.
			cTexto	+= STR0025 + aSX3[i,3] + CRLF  //"    Atualizacao do campo "
		Endif
		For j:=1 To Len(aSX3[i])
			If lIncSX3
				If FieldPos(aEstrut[j]) > 0 
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			EndIf
			If !lIncSX3   // Na atualizacao nao altera a ordem
				If FieldPos(aEstrut[j]) > 0 .And. !(aEstrut[j] $ "X3_ORDEM")
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf			
			EndIf
		Next j
		dbCommit()
		MsUnLock()
	EndIf
	IncProc(STR0026) //"Atualizando Dicionario de Dados..."
Next i

If lSX3
	cTexto := STR0027+cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "
EndIf

Return( cTexto )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³QIEAtuSX6 ³ Autor ³ Sergio S. Fuzinaka    ³ Data ³ 14.05.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX6 - Parametros     ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function QIEAtuSX6()

Local aSX6		:= {}
Local aEstrut	:= {}
Local i			:= 0
Local j			:= 0
Local lSX6		:= .F.
Local cTexto	:= ""
Local cAlias	:= ""

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Reinspecao de Produtos    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSx6,{"  ","MV_QREINSP","L",;
				"Habilita a reinspecao de produtos no mesmo dia.  ",;
				"T - Habilita o processo e F - Desabilita (Conteud",;
                "o Padrao)                                        ",;
                "",;
                "",;
                "",;
                "",;
                "",;
                "",;
                "T",;
                "T",;
                "T",;
                "S","N"})

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)

For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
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
			IncProc(OemToAnsi(STR0034))	//"Atualizando Parametros..."
		EndIf
	EndIf
Next i

If lSX6
	cTexto := OemToAnsi(STR0035)+cAlias+CHR(13)+CHR(10)
EndIf

Return( cTexto )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MyOpenSM0Ex³ Autor ³ Sergio Silveira      ³ Data ³ 07.01.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Efetua a abertura do SM0 exclusivo                          ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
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
	Aviso( STR0001, STR0033, { "Ok" }, 2 ) //"Atencao !"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	lEnd := .F.
Else
	lEnd := .T.
EndIf                                 

Return( lOpen ) 

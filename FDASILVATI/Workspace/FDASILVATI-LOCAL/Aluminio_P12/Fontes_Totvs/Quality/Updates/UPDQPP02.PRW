#INCLUDE "Protheus.ch"
#INCLUDE "UPDQPP02.CH"

#DEFINE N_USADO  "€€€€€€€€€€€€€€€"  // Não exibe
#DEFINE N_RESERV  "€€"  // Nao Usado
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDQPP02 ³ Autor ³Cicero Odilio Cruz     ³ Data ³ 11.08.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aumento do numero de linhas dos FMEAs Processo/Projeto -   ³±±
±±³          | BOPs                                                       ³±±
±±³          |                                                            ³±±
±±³          |                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaPPAP - Melhorias no ambiente na versão 8               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDQPP02                  

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
PRIVATE lEnd     
Set Dele On

lHistorico 	:= MsgYesNo(STR0001, STR0002) //"Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atenção"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE STR0003 //"Atualização do Dicionário"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| QPPProc(@lEnd)},STR0004,STR0005,.F.),IIf(lEnd,Final(STR0006),oMainWnd:End())),oMainWnd:End())    //"Processando"###"Aguarde , processando preparação dos arquivos"###"Atualização efetuada!"

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QPPProc  ³ Autor ³ Cicero Odilio Cruz    ³ Data ³ 11/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PPAP                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QPPProc(lEnd)
Local cTexto    := ''
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}     
Local lOpen     := .F.

ProcRegua(1)
IncProc(STR0007) //"Verificando integridade dos dicionários...."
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
			nModulo		:= 47 //SIGAPPAP
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0008+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)   //"Empresa : "
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc(STR0009) //"Analisando Dicionario de Dados..."
			cTexto += QPPAtuSX3()			

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(STR0010+" ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0002,STR0011+ aArqUpd[nx] + STR0012,{STR0013},2)  //"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."
					cTexto += STR0014+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX		
		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := STR0015+CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0016 From 3,0 to 340,417 PIXEL //"Atualizacao concluida."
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
±±³Fun‡…o    ³QPPAtuSX3 ³ Autor ³ Cicero Odilio Cruz    ³ Data ³24/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PPAP                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QPPAtuSX3()
Local aSX3         := {}
Local aEstrut      := {}
Local i            := 0
Local j            := 0
Local lSX3	       := .F.
Local cTexto       := ''
Local cAlias       := ''

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

dbSelectArea("SX3")

SX3->(DbSetOrder(2))
If SX3->(MsSeek("QK6_ITEM")) // Crio o Array com os campos existentes primeiramente.
	Aadd(aSX3,{	SX3->X3_ARQUIVO ,;
				SX3->X3_ORDEM   ,;
				SX3->X3_CAMPO   ,;
				SX3->X3_TIPO    ,;
				5				,;
				SX3->X3_DECIMAL ,;
				SX3->X3_TITULO  ,;
				SX3->X3_TITSPA  ,;
				SX3->X3_TITENG  ,;
			    SX3->X3_DESCRIC ,;
			    SX3->X3_DESCSPA ,;
			    SX3->X3_DESCENG ,;
			    "99999" 		,;
			    SX3->X3_VALID   ,;
			    SX3->X3_USADO   ,;
			    SX3->X3_RELACAO ,;
			    SX3->X3_F3      ,;
			    SX3->X3_NIVEL   ,;
			    SX3->X3_RESERV  ,;
			    SX3->X3_CHECK   ,;
			    SX3->X3_TRIGGER ,;
			    SX3->X3_PROPRI  ,;
			    SX3->X3_BROWSE  ,;
			    SX3->X3_VISUAL  ,;
			    SX3->X3_CONTEXT ,;
			    SX3->X3_OBRIGAT ,;
			    SX3->X3_VLDUSER ,;
			    SX3->X3_CBOX    ,;
			    SX3->X3_CBOXSPA ,;
			    SX3->X3_CBOXENG ,;
			    SX3->X3_PICTVAR ,;
			    SX3->X3_WHEN    ,;
			    SX3->X3_INIBRW  ,;
			    SX3->X3_GRPSXG  ,;
			    SX3->X3_FOLDER  ,;
			    SX3->X3_PYME    })
EndIf
If SX3->(MsSeek("QK6_SEQ")) // Crio o Array com os campos existentes primeiramente.
	Aadd(aSX3,{	SX3->X3_ARQUIVO ,;
				SX3->X3_ORDEM   ,;
				SX3->X3_CAMPO   ,;
				SX3->X3_TIPO    ,;
				5				,;
				SX3->X3_DECIMAL ,;
				SX3->X3_TITULO  ,;
				SX3->X3_TITSPA  ,;
				SX3->X3_TITENG  ,;
			    SX3->X3_DESCRIC ,;
			    SX3->X3_DESCSPA ,;
			    SX3->X3_DESCENG ,;
			    "99999" 		,;
			    SX3->X3_VALID   ,;
			    SX3->X3_USADO   ,;
			    SX3->X3_RELACAO ,;
			    SX3->X3_F3      ,;
			    SX3->X3_NIVEL   ,;
			    SX3->X3_RESERV  ,;
			    SX3->X3_CHECK   ,;
			    SX3->X3_TRIGGER ,;
			    SX3->X3_PROPRI  ,;
			    SX3->X3_BROWSE  ,;
			    SX3->X3_VISUAL  ,;
			    SX3->X3_CONTEXT ,;
			    SX3->X3_OBRIGAT ,;
			    SX3->X3_VLDUSER ,;
			    SX3->X3_CBOX    ,;
			    SX3->X3_CBOXSPA ,;
			    SX3->X3_CBOXENG ,;
			    SX3->X3_PICTVAR ,;
			    SX3->X3_WHEN    ,;
			    SX3->X3_INIBRW  ,;
			    SX3->X3_GRPSXG  ,;
			    SX3->X3_FOLDER  ,;
			    SX3->X3_PYME    })
EndIf

If SX3->(MsSeek("QK8_ITEM")) // Crio o Array com os campos existentes primeiramente.
	Aadd(aSX3,{	SX3->X3_ARQUIVO ,;
				SX3->X3_ORDEM   ,;
				SX3->X3_CAMPO   ,;
				SX3->X3_TIPO    ,;
				5				,;
				SX3->X3_DECIMAL ,;
				SX3->X3_TITULO  ,;
				SX3->X3_TITSPA  ,;
				SX3->X3_TITENG  ,;
			    SX3->X3_DESCRIC ,;
			    SX3->X3_DESCSPA ,;
			    SX3->X3_DESCENG ,;
			    "99999" 		,;
			    SX3->X3_VALID   ,;
			    SX3->X3_USADO   ,;
			    SX3->X3_RELACAO ,;
			    SX3->X3_F3      ,;
			    SX3->X3_NIVEL   ,;
			    SX3->X3_RESERV  ,;
			    SX3->X3_CHECK   ,;
			    SX3->X3_TRIGGER ,;
			    SX3->X3_PROPRI  ,;
			    SX3->X3_BROWSE  ,;
			    SX3->X3_VISUAL  ,;
			    SX3->X3_CONTEXT ,;
			    SX3->X3_OBRIGAT ,;
			    SX3->X3_VLDUSER ,;
			    SX3->X3_CBOX    ,;
			    SX3->X3_CBOXSPA ,;
			    SX3->X3_CBOXENG ,;
			    SX3->X3_PICTVAR ,;
			    SX3->X3_WHEN    ,;
			    SX3->X3_INIBRW  ,;
			    SX3->X3_GRPSXG  ,;
			    SX3->X3_FOLDER  ,;
			    SX3->X3_PYME    })
EndIf
If SX3->(MsSeek("QK8_SEQ")) // Crio o Array com os campos existentes primeiramente.
	Aadd(aSX3,{	SX3->X3_ARQUIVO ,;
				SX3->X3_ORDEM   ,;
				SX3->X3_CAMPO   ,;
				SX3->X3_TIPO    ,;
				5				,;
				SX3->X3_DECIMAL ,;
				SX3->X3_TITULO  ,;
				SX3->X3_TITSPA  ,;
				SX3->X3_TITENG  ,;
			    SX3->X3_DESCRIC ,;
			    SX3->X3_DESCSPA ,;
			    SX3->X3_DESCENG ,;
			    "99999" 		,;
			    SX3->X3_VALID   ,;
			    SX3->X3_USADO   ,;
			    SX3->X3_RELACAO ,;
			    SX3->X3_F3      ,;
			    SX3->X3_NIVEL   ,;
			    SX3->X3_RESERV  ,;
			    SX3->X3_CHECK   ,;
			    SX3->X3_TRIGGER ,;
			    SX3->X3_PROPRI  ,;
			    SX3->X3_BROWSE  ,;
			    SX3->X3_VISUAL  ,;
			    SX3->X3_CONTEXT ,;
			    SX3->X3_OBRIGAT ,;
			    SX3->X3_VLDUSER ,;
			    SX3->X3_CBOX    ,;
			    SX3->X3_CBOXSPA ,;
			    SX3->X3_CBOXENG ,;
			    SX3->X3_PICTVAR ,;
			    SX3->X3_WHEN    ,;
			    SX3->X3_INIBRW  ,;
			    SX3->X3_GRPSXG  ,;
			    SX3->X3_FOLDER  ,;
			    SX3->X3_PYME    })
EndIf

ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3]) //Criação de Campos
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			If !(aSX3[i,3]$cAlias)
				cAlias += aSX3[i,3]+"/"
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0017) //"Atualizando Dicionario de Dados..."
		Else // Alteracao de Campos
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			If !(aSX3[i,3]$cAlias)
				cAlias += aSX3[i,3]+"/"
			EndIf
			RecLock("SX3",.F.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc(STR0017) //"Atualizando Dicionario de Dados..."
		Endif
	EndIf
Next i

If lSX3
	cTexto := STR0018+cAlias+CHR(13)+CHR(10)
	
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
	Aviso( STR0002, STR0021, { "Ok" }, 2 ) 
	lEnd := .F.
Else
	lEnd := .T.
EndIf                                 

Return( lOpen ) 
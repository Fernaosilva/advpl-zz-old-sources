#INCLUDE "Protheus.ch"
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#DEFINE X3_OBRIGAT "Á€"
#DEFINE X3_NAOOBRIGAT "šÀ"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UDCLES03 ³ Autor ³VICCO                  ³ Data ³ 12/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao tabelas DCL_EST                Chamado: TIDZ16 ³±±
±±³          ³ - LBS - Cargas x Compartimentos                            ³±±
±±³          ³ - LBT - Compartimentos                                     ³±±
±±³          ³ - LBU - Lacres                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Template DCL_EST                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UDCLES03()
Local lRet  := .F.
cArqEmp     := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(OemToAnsi("Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"), OemToAnsi("Atenção"))
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi("Atualização do Dicionário")

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| lRet:=DCLProc(@lEnd)}, ;
	OemToAnsi("Processando"), ;
	OemToAnsi("Aguarde , processando preparação dos arquivos"),.F.), ;
	If(lRet,Final(OemToAnsi("Atualização efetuada!")),oMainWnd:End())),oMainWnd:End())
Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ DCLProc  ³ Autor ³VICCO                  ³ Data ³ 12/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao DCL_EST                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function DCLProc(lEnd)
Local cTexto    := ""
Local cFile     := ""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        := 0
Local aRecnoSM0 := {}
Local lOpen     := .F.

ProcRegua(1)
IncProc(OemToAnsi("Verificando integridade dos dicionários...."))
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
		//--So adiciona no aRecnoSM0 se a empresa for diferente
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf
		dbSkip()
	EndDo

	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			//-- Codigo do Modulo OMS (Ordering Management System)
			nModulo := 39
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			//-- Atualiza o dicionario de dados (SX3)
			IncProc(OemToAnsi("Analisando Dicionario de Dados..."))
			cTexto += DCLAtuSX3()
			PUTMV("MV_T_NRENV","00000000")
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi("Atualizando estruturas. Aguarde... [")+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atenção!","Ocorreu um erro desconhecido durante a atualização da tabela : "+ aArqUpd[nx]+". Verifique a integridade do dicionário e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "+aArqUpd[nx]+CHR(13)+CHR(10)
				EndIf
			Next nX
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit
			EndIf
		Next nI

		If lOpen
			cTexto := "Log da atualização "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualização concluída." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
		EndIf
	EndIf
EndIf

Return(lOpen)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DCLAtuSX3 ³ Autor ³VICCO                  ³ Data ³ 12/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao DCL_EST                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function DCLAtuSX3()
Local aSX3     := {}
Local aEstrut  := {}
Local n1Cnt    := 0
Local n2Cnt    := 0
Local lSX3	   := .F.
Local cTexto   := ''
Local cAlias   := ''
Local cReserv  := ''
Local cUsado   := ''
Local cOrdem   := ''

aEstrut:= {	"X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" ,;
			"X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  ,;
			"X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER",;
			"X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

dbSelectArea("SX3")
SX3->(DbSetOrder(1)) //X3_ARQUIVO+X3_ORDEM
If SX3->(MsSeek("SC6"))
	SX3->(dbSkip(-1))
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf
SX3->(DbSetOrder(2)) //X3_CAMPO

//--Pesquisa campo existente para gravar Reserv + Usado
If SX3->(MsSeek("B1_GRUPO"))
	For n1Cnt := 1 To SX3->(FCount())
		If "X3_RESERV" $ SX3->(FieldName(n1Cnt))
			cReserv := SX3->(FieldGet(FieldPos(FieldName(n1Cnt))))
		EndIf
		If "X3_USADO"  $ SX3->(FieldName(n1Cnt))
			cUsado  := SX3->(FieldGet(FieldPos(FieldName(n1Cnt))))
		EndIf
	Next n1Cnt
EndIf

//-- Alocacao de Cargas --//
Aadd(aSX3,{"LBS"									, ; //X3_ARQUIVO
	"09"											, ; //X3_ORDEM
	"LBS_NROENV"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	8												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Nro Envelope"									, ; //X3_TITULO
	"Nro Envelope"									, ; //X3_TITSPA
	"Nro Envelope"									, ; //X3_TITENG
	"Numero Envelope"								, ; //X3_DESCRIC
	"Numero Envelope"								, ; //X3_DESCSPA
	"Numero Envelope"								, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_NAOOBRIGAT									, ; //X3_RESERV
	""												, ; //X3_CHECK
	""												, ; //X3_TRIGGER
	"T"												, ; //X3_PROPRI
	"S"												, ; //X3_BROWSE
	"A"												, ; //X3_VISUAL
	"R"												, ; //X3_CONTEXT
	""												, ; //X3_OBRIGAT
	""												, ; //X3_VLDUSER
	""												, ; //X3_CBOX
	""												, ; //X3_CBOXSPA
	""												, ; //X3_CBOXENG
	""												, ; //X3_PICTVAR
	""												, ; //X3_WHEN
	""												, ; //X3_INIBRW
	""												, ; //X3_GRPSXG
	""												, ; //X3_FOLDER
	"N"												} ) //X3_PYME

//-- Pedido de Vendas --//
Aadd(aSX3,{"SC5"									, ; //X3_ARQUIVO
	cOrdem											, ; //X3_ORDEM
	"C5_T_ENVT"										, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	1												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Sol.Env.Seg."									, ; //X3_TITULO
	"Sol.Env.Seg."									, ; //X3_TITSPA
	"Sol.Env.Seg."									, ; //X3_TITENG
	"Sol.Env.Amostra-Testemunh"						, ; //X3_DESCRIC
	"Sol.Env.Amostra-Testemunh"						, ; //X3_DESCSPA
	"Sol.Env.Amostra-Testemunh"						, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	'"2"'											, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_NAOOBRIGAT									, ; //X3_RESERV
	""												, ; //X3_CHECK
	""												, ; //X3_TRIGGER
	"T"												, ; //X3_PROPRI
	"S"												, ; //X3_BROWSE
	"A"												, ; //X3_VISUAL
	"R"												, ; //X3_CONTEXT
	""												, ; //X3_OBRIGAT
	'Pertence("12")'								, ; //X3_VLDUSER
	"1=Sim;2=Nao"									, ; //X3_CBOX
	"1=Sim;2=Nao"									, ; //X3_CBOXSPA
	"1=Sim;2=Nao"									, ; //X3_CBOXENG
	""												, ; //X3_PICTVAR
	""												, ; //X3_WHEN
	""												, ; //X3_INIBRW
	""												, ; //X3_GRPSXG
	""												, ; //X3_FOLDER
	"N"												} ) //X3_PYME

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))
For n1Cnt := 1 To Len(aSX3)
	If !Empty(aSX3[n1Cnt][1])
		If !dbSeek(aSX3[n1Cnt,3])
			lSX3 := .T.
			If !(aSX3[n1Cnt,1]$cAlias)
				cAlias += aSX3[n1Cnt,1]+"/"
				aAdd(aArqUpd,aSX3[n1Cnt,1])
			EndIf
			RecLock("SX3",.T.)
			For n2Cnt := 1 To Len(aSX3[n1Cnt])
				If FieldPos(aEstrut[n2Cnt])>0 .And. aSX3[n1Cnt,n2Cnt] <> NIL
					FieldPut(FieldPos(aEstrut[n2Cnt]),aSX3[n1Cnt,n2Cnt])
				EndIf
			Next n2Cnt
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionário de Dados...")
		Endif
	EndIf
Next n1Cnt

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
	dbUseArea(.T.,,"SIGAMAT.EMP", "SM0", .F., .F.)
	If !Empty(Select("SM0"))
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep(500)
Next nLoop

If !lOpen
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
EndIf

Return(lOpen)

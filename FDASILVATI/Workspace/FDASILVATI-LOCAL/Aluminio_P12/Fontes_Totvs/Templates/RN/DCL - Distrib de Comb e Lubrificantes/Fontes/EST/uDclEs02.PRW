#INCLUDE "Protheus.ch"

#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#DEFINE X3_OBRIGA "Á€"
#DEFINE X3_NAOOBRIGAT "šÀ"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ UDCLES02 ³ Autor ³VICCO                  ³ Data ³ 12/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao tabelas DCL_EST                Chamado: TIDZ16 ³±±
±±³          ³ - LBS - Cargas x Compartimentos                            ³±±
±±³          ³ - SC5 - Pedidos de Vendas                                  ³±±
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
User Function UDCLES02()
Local lRet  := .F.
cArqEmp     := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd := {}
PRIVATE aREOPEN := {}
PRIVATE oMainWnd

Set Dele On

lHistorico	:= MsgYesNo(OemToAnsi("Deseja efetuar a atualização do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"), OemToAnsi("Atenção"))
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
			//-- Atualiza o dicionario de dados (SX2)
			IncProc(OemToAnsi("Analisando Tabelas..."))
			cTexto += DCLAtuSX2()
			//-- Atualiza o dicionario de dados (SX3)
			IncProc(OemToAnsi("Analisando Dicionario de Dados..."))
			cTexto += DCLAtuSX3()
			//-- Atualiza os indices (SIX)
			IncProc(OemToAnsi("Analisando arquivos de índices..."))
			cTexto += DCLAtuSIX()
			//-- Atualiza o dicionario de dados (SX5)
			IncProc(OemToAnsi("Analisando Dicionario de Dados..."))
			cTexto += DCLAtuSX5(SM0->M0_CODIGO)
			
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
±±³Fun‡„o    ³DCLAtuSX2 ³ Autor ³VICCO                  ³ Data ³ 12/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Tabelas       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao DCL_EST                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function DCLAtuSX2()
Local aSX2    := {}
Local aEstrut := {}
Local n1Cnt   := 0
Local n2Cnt   := 0
Local lSX2    := .F.
Local cTexto  := ""
Local cAlias  := ""
Local cPath   := ""
Local cNome   := ""

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO","X2_MODOUN","X2_MODOEMP"}

ProcRegua(Len(aSX2))

DbSelectArea("SX2")
SX2->(DbSetOrder(1))

//-- Pesquisa tabela existente para gravar Path + Arquivo
SX2->(MsSeek("DAK"))
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

AAdd(aSX2,{	"LBS"						, ; //Chave
			cPath						, ; //Path
			"LBS" + cNome				, ; //Nome do Arquivo
			"CARGAS X COMPARTIMENTOS"	, ; //Nome Port
			"CARGAS X COMPARTIMENTOS"	, ; //Nome Esp
			"CARGAS X COMPARTIMENTOS"	, ; //Nome Ing
			0							, ; //Delete
			"E"							, ; //Modo - (C)Compartilhado ou (E)Exclusivo
			""							, ; //TTS
			""							, ; //Rotina
			"N"							, ; //Pyme
			""							, ; //Unico
			"C"							, ; //Modo Unidade
			"C"							} ) //Modo Empresa

AAdd(aSX2,{	"LBT"						, ; //Chave
			cPath						, ; //Path
			"LBT" + cNome				, ; //Nome do Arquivo
			"COMPARTIMENTOS"			, ; //Nome Port
			"COMPARTIMENTOS"			, ; //Nome Esp
			"COMPARTIMENTOS"			, ; //Nome Ing
			0							, ; //Delete
			"C"							, ; //Modo - (C)Compartilhado ou (E)Exclusivo
			""							, ; //TTS
			""							, ; //Rotina
			"N"							, ; //Pyme
			""							, ; //Unico
			"C"							, ; //Modo Unidade
			"C"							} ) //Modo Empresa


AAdd(aSX2,{	"LBU"						, ; //Chave
			cPath						, ; //Path
			"LBU" + cNome				, ; //Nome do Arquivo
			"LACRES"					, ; //Nome Port
			"LACRES"					, ; //Nome Esp
			"LACRES"					, ; //Nome Ing
			0							, ; //Delete
			"E"							, ; //Modo - (C)Compartilhado ou (E)Exclusivo
			""							, ; //TTS
			""							, ; //Rotina
			"N"							, ; //Pyme
			"LBU_FILIAL+LBU_CORLAC+LBU_NROLAC+LBU_CDINST", ; //Unico
			"C"							, ; //Modo Unidade
			"C"							} ) //Modo Empresa

For n1Cnt := 1 To Len(aSX2)
	If	!Empty(aSX2[n1Cnt,1])
		lSX2 := .T.
		If	!(aSX2[n1Cnt,1]$cAlias)
			cAlias += aSX2[n1Cnt,1]+'/'
		EndIf
		If dbSeek(aSX2[n1Cnt,1])
			RecLock('SX2',.F.)
		Else
			RecLock('SX2',.T.)
		EndIf
		For n2Cnt := 1 To Len(aSX2[n1Cnt])
			If FieldPos(aEstrut[n2Cnt]) > 0
				FieldPut(FieldPos(aEstrut[n2Cnt]),aSX2[n1Cnt,n2Cnt])
			EndIf
		Next
		SX2->X2_PATH    := cPath
		SX2->X2_ARQUIVO := aSX2[n1Cnt,1]+cNome
		DbCommit()
		MsUnLock()
		IncProc('Atualizando Dicionario de Arquivos...')
	EndIf
Next n1Cnt

Return cTexto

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
Local lSX3     := .F.
Local cTexto   := ""
Local cAlias   := ""
Local cReserv  := ""
Local cUsado   := ""

aEstrut:= {	"X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" ,;
			"X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  ,;
			"X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER",;
			"X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

dbSelectArea("SX3")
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

SX3->(DbSetOrder(2))
If SX3->(dbSeek("B1_COLOR"))
	Aadd(aSX3,{SX3->X3_ARQUIVO, ; //X3_ARQUIVO
				SX3->X3_ORDEM	, ; //X3_ORDEM
				SX3->X3_CAMPO, ; //X3_CAMPO
				SX3->X3_TIPO, ; //X3_TIPO
				SX3->X3_TAMANHO, ; //X3_TAMANHO
				SX3->X3_DECIMAL, ; //X3_DECIMAL
				SX3->X3_TITULO, ; //X3_TITULO
				SX3->X3_TITSPA, ; //X3_TITSPA
				SX3->X3_TITENG, ; //X3_TITENG
				SX3->X3_DESCRIC, ; //X3_DESCRIC
				SX3->X3_DESCSPA, ; //X3_DESCSPA
				SX3->X3_DESCENG, ; //X3_DESCENG
				SX3->X3_PICTURE, ; //X3_PICTURE
				SX3->X3_VALID, ; //X3_VALID
				SX3->X3_USADO, ; //X3_USADO
				SX3->X3_RELACAO, ; //X3_RELACAO
				SX3->X3_F3	, ; //X3_F3
				SX3->X3_NIVEL, ; //X3_NIVEL
				SX3->X3_RESERV, ; //X3_RESERV
				SX3->X3_CHECK, ; //X3_CHECK
				SX3->X3_TRIGGER, ; //X3_TRIGGER
				SX3->X3_PROPRI, ; //X3_PROPRI
				SX3->X3_BROWSE, ; //X3_BROWSE
				SX3->X3_VISUAL, ; //X3_VISUAL
				SX3->X3_CONTEXT, ; //X3_CONTEXT
				SX3->X3_OBRIGAT, ; //X3_OBRIGAT
				'Pertence("AVCRPB")', ; //X3_VLDUSER
				"A=Amarelo;V=Verde;C=Cinza;R=Vermelho;P=Preto;B=Azul", ; //X3_CBOX
				"A=Amarelo;V=Verde;C=Cinza;R=Vermelho;P=Preto;B=Azul", ; //X3_CBOXSPA
				"A=Amarelo;V=Verde;C=Cinza;R=Vermelho;P=Preto;B=Azul", ; //X3_CBOXENG
				SX3->X3_PICTVAR, ; //X3_PICTVAR
				SX3->X3_WHEN, ; //X3_WHEN
				SX3->X3_INIBRW, ; //X3_INIBRW
				SX3->X3_GRPSXG, ; //X3_GRPSXG
				SX3->X3_FOLDER, ; //X3_FOLDER
				SX3->X3_PYME} ) //X3_PYME
EndIf

//-- Alocacao de Cargas --//
Aadd(aSX3,{"LBS"									, ; //X3_ARQUIVO
	"01"											, ; //X3_ORDEM
	"LBS_FILIAL"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	TAMSX3("DAK_FILIAL")[1]							, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Filial"										, ; //X3_TITULO
	"Sucursal"										, ; //X3_TITSPA
	"Branch"										, ; //X3_TITENG
	"Filial do Sistema"								, ; //X3_DESCRIC
	"Sucursal"										, ; //X3_DESCSPA
	"Branch of the System"							, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_NAOUSADO								, ; //X3_USADO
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
	"033"											, ; //X3_GRPSXG
	""												, ; //X3_FOLDER
	"N"												} ) //X3_PYME

Aadd(aSX3,{"LBS"									, ; //X3_ARQUIVO
	"02"											, ; //X3_ORDEM
	"LBS_CODCAR"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	6												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Cod. Carga"									, ; //X3_TITULO
	"Cod. Carga"									, ; //X3_TITSPA
	"Load Code"										, ; //X3_TITENG
	"Codigo da Carga"								, ; //X3_DESCRIC
	"Codigo de la Carga"							, ; //X3_DESCSPA
	"Branch of the System"							, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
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

Aadd(aSX3,{"LBS"									, ; //X3_ARQUIVO
	"03"											, ; //X3_ORDEM
	"LBS_SEQCAR"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	2												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Seq. Carga"									, ; //X3_TITULO
	"Sec. Carga"									, ; //X3_TITSPA
	"Load Seq."										, ; //X3_TITENG
	"Seq da Carga"									, ; //X3_DESCRIC
	"Sec. de la Carga"								, ; //X3_DESCSPA
	"Load Seq."										, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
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

Aadd(aSX3,{"LBS"									, ; //X3_ARQUIVO
	"04"											, ; //X3_ORDEM
	"LBS_PEDIDO"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	6												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Pedido"										, ; //X3_TITULO
	"Pedido"										, ; //X3_TITSPA
	"Order"											, ; //X3_TITENG
	"Pedido"										, ; //X3_DESCRIC
	"Pedido"										, ; //X3_DESCSPA
	"Order"											, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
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

Aadd(aSX3,{"LBS"									, ; //X3_ARQUIVO
	"05"											, ; //X3_ORDEM
	"LBS_CODPRO"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	TAMSX3("B1_COD")[1]								, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Produto"										, ; //X3_TITULO
	"Producto"										, ; //X3_TITSPA
	"Product"										, ; //X3_TITENG
	"Produto"										, ; //X3_DESCRIC
	"Producto"										, ; //X3_DESCSPA
	"Product"										, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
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
	"030"											, ; //X3_GRPSXG
	""												, ; //X3_FOLDER
	"N"												} ) //X3_PYME

Aadd(aSX3,{"LBS" 									, ; //X3_ARQUIVO
	"06"											, ; //X3_ORDEM
	"LBS_NROCOM"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	1												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Nro.Compart"									, ; //X3_TITULO
	"Nro.Compart"									, ; //X3_TITSPA
	"Nro.Compart"									, ; //X3_TITENG
	"Numero Compatimento"							, ; //X3_DESCRIC
	"Numero Compatimento"							, ; //X3_DESCSPA
	"Numero Compatimento"							, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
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

Aadd(aSX3,{"LBS"									, ; //X3_ARQUIVO
	"07"											, ; //X3_ORDEM
	"LBS_LACRES"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	100												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Lacres"										, ; //X3_TITULO
	"Lacres"										, ; //X3_TITSPA
	"Seals"											, ; //X3_TITENG
	"Lacres"										, ; //X3_DESCRIC
	"Lacres"										, ; //X3_DESCSPA
	"Seals"											, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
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

Aadd(aSX3,{"LBS"									, ; //X3_ARQUIVO
	"08"											, ; //X3_ORDEM
	"LBS_QTDPED"									, ; //X3_CAMPO
	"N"												, ; //X3_TIPO
	8												, ; //X3_TAMANHO
	2												, ; //X3_DECIMAL
	"Qtd. Pedido"									, ; //X3_TITULO
	"Qtd. Pedido"									, ; //X3_TITSPA
	"Qtd. Pedido"									, ; //X3_TITENG
	"Qtd. Pedido"									, ; //X3_DESCRIC
	"Qtd. Pedido"									, ; //X3_DESCSPA
	"Qtd. Pedido"									, ; //X3_DESCENG
	"@E 99,999.99"									, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_NAOOBRIGAT									, ; //X3_RESERV
	""												, ; //X3_CHECK
	""												, ; //X3_TRIGGER
	"T"												, ; //X3_PROPRI
	"N"												, ; //X3_BROWSE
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

Aadd(aSX3,{"LBS"									, ; //X3_ARQUIVO
	"10"											, ; //X3_ORDEM
	"LBS_LACANT"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	100												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Lacres Ant."									, ; //X3_TITULO
	"Lacres Ant."									, ; //X3_TITSPA
	"Seals"										, ; //X3_TITENG
	"Lacres"										, ; //X3_DESCRIC
	"Lacres"										, ; //X3_DESCSPA
	"Seals"										, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO								, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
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

Aadd(aSX3,{"LBS"									, ; //X3_ARQUIVO
	"11"											, ; //X3_ORDEM
	"LBS_MOTINU"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	2												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Motivo Inut."								, ; //X3_TITULO
	" "												, ; //X3_TITSPA
	" "												, ; //X3_TITENG
	"Motivo Inut."								, ; //X3_DESCRIC
	" "												, ; //X3_DESCSPA
	" "    										, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	'ExistCpo("SX5","EV"+M->LBS_MOTINU)'		, ; //X3_VALID
	X3_USADO_EMUSO								, ; //X3_USADO
	""												, ; //X3_RELACAO
	"EV"											, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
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

Aadd(aSX3,{"LBS"									, ; //X3_ARQUIVO
	"12"											, ; //X3_ORDEM
	"LBS_CDSIMP"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	10												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"SIMP ARI"										, ; //X3_TITULO
	"SIMP ARI"										, ; //X3_TITSPA
	"SIMP ARI"							  			, ; //X3_TITENG
	"Código SIMP do ARI"							, ; //X3_DESCRIC
	"Código SIMP do ARI"							, ; //X3_DESCSPA
	"Código SIMP do ARI"							, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	''												, ; //X3_VALID
	X3_USADO_EMUSO								, ; //X3_USADO
	""												, ; //X3_RELACAO
	""  											, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_NAOOBRIGAT									, ; //X3_RESERV
	""												, ; //X3_CHECK
	""												, ; //X3_TRIGGER
	""												, ; //X3_PROPRI
	"S"												, ; //X3_BROWSE
	"A"												, ; //X3_VISUAL
	""												, ; //X3_CONTEXT
	""												, ; //X3_OBRIGAT
	""												, ; //X3_VLDUSER
	""												, ; //X3_CBOX
	""												, ; //X3_CBOXSPA
	""												, ; //X3_CBOXENG
	""												, ; //X3_PICTVAR
	""						 						, ; //X3_WHEN
	""												, ; //X3_INIBRW
	""												, ; //X3_GRPSXG
	""												, ; //X3_FOLDER
	"N"												} ) //X3_PYME

Aadd(aSX3,{"LBS"									, ; //X3_ARQUIVO
	"13"											, ; //X3_ORDEM
	"LBS_CDINST"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	7												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Cod. Ins. ARI"								, ; //X3_TITULO
	"Cod. Ins. ARI"								, ; //X3_TITSPA
	"Cod. Ins. ARI"								, ; //X3_TITENG
	"Cod. Instalação do ARI"						, ; //X3_DESCRIC
	"Cod. Instalação do ARI"						, ; //X3_DESCSPA
	"Cod. Instalação do ARI"						, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	''												, ; //X3_VALID
	X3_USADO_EMUSO								, ; //X3_USADO
	""												, ; //X3_RELACAO
	""  											, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_NAOOBRIGAT									, ; //X3_RESERV
	""												, ; //X3_CHECK
	""												, ; //X3_TRIGGER
	""												, ; //X3_PROPRI
	"S"												, ; //X3_BROWSE
	"A"												, ; //X3_VISUAL
	""												, ; //X3_CONTEXT
	""												, ; //X3_OBRIGAT
	""												, ; //X3_VLDUSER
	""												, ; //X3_CBOX
	""												, ; //X3_CBOXSPA
	""												, ; //X3_CBOXENG
	""												, ; //X3_PICTVAR
	""						 						, ; //X3_WHEN
	""												, ; //X3_INIBRW
	""												, ; //X3_GRPSXG
	""												, ; //X3_FOLDER
	"N"												} ) //X3_PYME

//-- Compartimentos --//
Aadd(aSX3,{"LBT"									, ; //X3_ARQUIVO
	"01"											, ; //X3_ORDEM
	"LBT_FILIAL"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	TAMSX3("DAK_FILIAL")[1]							, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Filial"										, ; //X3_TITULO
	"Sucursal"										, ; //X3_TITSPA
	"Branch"										, ; //X3_TITENG
	"Filial do Sistema"								, ; //X3_DESCRIC
	"Sucursal"										, ; //X3_DESCSPA
	"Branch of the System"							, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_NAOUSADO								, ; //X3_USADO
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
	"033"											, ; //X3_GRPSXG
	""												, ; //X3_FOLDER
	"N"												} ) //X3_PYME

Aadd(aSX3,{"LBT"									, ; //X3_ARQUIVO
	"02"											, ; //X3_ORDEM
	"LBT_CODVEI"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	8												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Veiculo"										, ; //X3_TITULO
	"Vehiculo"										, ; //X3_TITSPA
	"Vehicle"										, ; //X3_TITENG
	"Codigo do Veiculo"								, ; //X3_DESCRIC
	"Codigo del Vehiculo"							, ; //X3_DESCSPA
	"Vehicle Code"									, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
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

Aadd(aSX3,{"LBT"									, ; //X3_ARQUIVO
	"03"											, ; //X3_ORDEM
	"LBT_NROCOM"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	1												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Nro.Compart"									, ; //X3_TITULO
	"Nro.Compart"									, ; //X3_TITSPA
	"Nro.Compart"									, ; //X3_TITENG
	"Numero Compatimento"							, ; //X3_DESCRIC
	"Numero Compatimento"							, ; //X3_DESCSPA
	"Numero Compatimento"							, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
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

Aadd(aSX3,{"LBT"									, ; //X3_ARQUIVO
	"04"											, ; //X3_ORDEM
	"LBT_CAPAC"										, ; //X3_CAMPO
	"N"												, ; //X3_TIPO
	8												, ; //X3_TAMANHO
	2												, ; //X3_DECIMAL
	"Capacidade"									, ; //X3_TITULO
	"Capacidade"									, ; //X3_TITSPA
	"Capacidade"									, ; //X3_TITENG
	"Capacidade"									, ; //X3_DESCRIC
	"Capacidade"									, ; //X3_DESCSPA
	"Capacidade"									, ; //X3_DESCENG
	"@E 99,999.99"									, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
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
	""					  							, ; //X3_CBOXENG
	""					  							, ; //X3_PICTVAR
	""					  							, ; //X3_WHEN
	""												, ; //X3_INIBRW
	""												, ; //X3_GRPSXG
	""												, ; //X3_FOLDER
	"N"												} ) //X3_PYME

Aadd(aSX3,{"LBT"									, ; //X3_ARQUIVO
	"05"											, ; //X3_ORDEM
	"LBT_NROLAC"									, ; //X3_CAMPO
	"N"												, ; //X3_TIPO
	1												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Nro.Lacres"									, ; //X3_TITULO
	"Nro.Lacres"									, ; //X3_TITSPA
	"Number Seals"									, ; //X3_TITENG
	"Numero de Lacres"								, ; //X3_DESCRIC
	"Numero de Lacres"								, ; //X3_DESCSPA
	"Number of Seals"								, ; //X3_DESCENG
	"9"												, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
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

//-- Lacres --//
Aadd(aSX3,{"LBU"									, ; //X3_ARQUIVO
	"01"											, ; //X3_ORDEM
	"LBU_FILIAL"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	TAMSX3("DAK_FILIAL")[1]							, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Filial"										, ; //X3_TITULO
	"Sucursal"										, ; //X3_TITSPA
	"Branch"										, ; //X3_TITENG
	"Filial do Sistema"								, ; //X3_DESCRIC
	"Sucursal"										, ; //X3_DESCSPA
	"Branch of the System"							, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	""												, ; //X3_VALID
	X3_USADO_NAOUSADO								, ; //X3_USADO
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
	"033"											, ; //X3_GRPSXG
	""												, ; //X3_FOLDER
	"N"												} ) //X3_PYME

Aadd(aSX3,{"LBU"									, ; //X3_ARQUIVO
	"02"											, ; //X3_ORDEM
	"LBU_NROLAC"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	7												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Nro.Lacre"										, ; //X3_TITULO
	"Nro.Lacre"										, ; //X3_TITSPA
	"Seal"											, ; //X3_TITENG
	"Numero do Lacre"								, ; //X3_DESCRIC
	"Numero do Lacre"								, ; //X3_DESCSPA
	"Seal Number"				 					, ; //X3_DESCENG
	"@! 9999999"									, ; //X3_PICTURE
	'IIF(Empty(M->LBU_CORLAC),.T.,ExistChav("LBU",M->LBU_CORLAC+M->LBU_NROLAC+M->LBU_CDINST,3))', ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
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

Aadd(aSX3,{"LBU"									, ; //X3_ARQUIVO
	"03"											, ; //X3_ORDEM
	"LBU_CORLAC"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	1												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Cor Lacre"									, ; //X3_TITULO
	"Color Lacre"									, ; //X3_TITSPA
	"Seal Color" 									, ; //X3_TITENG
	"Cor do Lacre"								, ; //X3_DESCRIC
	"Color de Lacre"								, ; //X3_DESCSPA
	"Seal Color"									, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	'Pertence("AVCRPB").And.ExistChav("LBU",M->LBU_CORLAC+M->LBU_NROLAC+M->LBU_CDINST,3)', ; //X3_VALID
	X3_USADO_EMUSO									, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
	""												, ; //X3_CHECK
	""												, ; //X3_TRIGGER
	"T"												, ; //X3_PROPRI
	"S"												, ; //X3_BROWSE
	"A"												, ; //X3_VISUAL
	"R"												, ; //X3_CONTEXT
	""												, ; //X3_OBRIGAT
	""												, ; //X3_VLDUSER
	"A=Amarelo;V=Verde;C=Cinza;R=Vermelho;P=Preto;B=Azul"	, ; //X3_CBOX
	"A=Amarelo;V=Verde;C=Cinza;R=Vermelho;P=Preto;B=Azul"	, ; //X3_CBOXSPA
	"A=Amarelo;V=Verde;C=Cinza;R=Vermelho;P=Preto;B=Azul"	, ; //X3_CBOXENG
	""									 			, ; //X3_PICTVAR
	""									 			, ; //X3_WHEN
	""									 			, ; //X3_INIBRW
	""					 			 				, ; //X3_GRPSXG
	""						  		   				, ; //X3_FOLDER
	"N"					   		 					} ) //X3_PYME

Aadd(aSX3,{"LBU"									, ; //X3_ARQUIVO
	"04"											, ; //X3_ORDEM
	"LBU_STATUS"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	1												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Status"										, ; //X3_TITULO
	"Status"										, ; //X3_TITSPA
	"Status"										, ; //X3_TITENG
	"Status"										, ; //X3_DESCRIC
	"Status"										, ; //X3_DESCSPA
	"Status"										, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	'Pertence("LUCI")'							, ; //X3_VALID
	X3_USADO_EMUSO								, ; //X3_USADO
	"'L'"											, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
	""												, ; //X3_CHECK
	""												, ; //X3_TRIGGER
	"T"												, ; //X3_PROPRI
	"S"												, ; //X3_BROWSE
	"A"												, ; //X3_VISUAL
	"R"												, ; //X3_CONTEXT
	""												, ; //X3_OBRIGAT
	""												, ; //X3_VLDUSER
	"L=Livre;U=Usado;C=Cancelado;I=Inutilizado"	, ; //X3_CBOX
	"L=Livre;U=Usado;C=Cancelado;I=Inutilizado"	, ; //X3_CBOXSPA
	"L=Livre;U=Usado;C=Cancelado;I=Inutilizado"	, ; //X3_CBOXENG
	""												, ; //X3_PICTVAR
	""						 						, ; //X3_WHEN
	""												, ; //X3_INIBRW
	""												, ; //X3_GRPSXG
	""												, ; //X3_FOLDER
	"N"												} ) //X3_PYME

Aadd(aSX3,{"LBU"									, ; //X3_ARQUIVO
	"05"											, ; //X3_ORDEM
	"LBU_MOTIVO"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	30												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Motivo Canc."								, ; //X3_TITULO
	"Motivo Canc."								, ; //X3_TITSPA
	"Motivo Canc."								, ; //X3_TITENG
	"Motivo Cancelamento"						, ; //X3_DESCRIC
	"Motivo Cancelamento"						, ; //X3_DESCSPA
	"Motivo Cancelamento"						, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	''												, ; //X3_VALID
	X3_USADO_EMUSO								, ; //X3_USADO
	""												, ; //X3_RELACAO
	""												, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_NAOOBRIGAT									, ; //X3_RESERV
	""												, ; //X3_CHECK
	""												, ; //X3_TRIGGER
	""												, ; //X3_PROPRI
	"S"												, ; //X3_BROWSE
	"V"												, ; //X3_VISUAL
	""												, ; //X3_CONTEXT
	""												, ; //X3_OBRIGAT
	""												, ; //X3_VLDUSER
	""												, ; //X3_CBOX
	""												, ; //X3_CBOXSPA
	""												, ; //X3_CBOXENG
	""												, ; //X3_PICTVAR
	""						 						, ; //X3_WHEN
	""												, ; //X3_INIBRW
	""												, ; //X3_GRPSXG
	""												, ; //X3_FOLDER
	"N"												} ) //X3_PYME

Aadd(aSX3,{"LBU"									, ; //X3_ARQUIVO
	"06"											, ; //X3_ORDEM
	"LBU_CDSIMP"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	10												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"SIMP ARI"										, ; //X3_TITULO
	"SIMP ARI"										, ; //X3_TITSPA
	"SIMP ARI"							  			, ; //X3_TITENG
	"Código SIMP do ARI"							, ; //X3_DESCRIC
	"Código SIMP do ARI"							, ; //X3_DESCSPA
	"Código SIMP do ARI"							, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	''												, ; //X3_VALID
	X3_USADO_EMUSO								, ; //X3_USADO
	""												, ; //X3_RELACAO
	"LJ7"											, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_NAOOBRIGAT									, ; //X3_RESERV
	""												, ; //X3_CHECK
	""												, ; //X3_TRIGGER
	""												, ; //X3_PROPRI
	"S"												, ; //X3_BROWSE
	"A"												, ; //X3_VISUAL
	""												, ; //X3_CONTEXT
	""												, ; //X3_OBRIGAT
	""												, ; //X3_VLDUSER
	""												, ; //X3_CBOX
	""												, ; //X3_CBOXSPA
	""												, ; //X3_CBOXENG
	""												, ; //X3_PICTVAR
	""						 						, ; //X3_WHEN
	""												, ; //X3_INIBRW
	""												, ; //X3_GRPSXG
	""												, ; //X3_FOLDER
	"N"												} ) //X3_PYME

Aadd(aSX3,{"LBU"									, ; //X3_ARQUIVO
	"07"											, ; //X3_ORDEM
	"LBU_CDINST"									, ; //X3_CAMPO
	"C"												, ; //X3_TIPO
	7												, ; //X3_TAMANHO
	0												, ; //X3_DECIMAL
	"Cod. Ins.ARI"								, ; //X3_TITULO
	"Cod. Ins.ARI"								, ; //X3_TITSPA
	"Cod. Ins.ARI"								, ; //X3_TITENG
	"Cod. Instalação do ARI"						, ; //X3_DESCRIC
	"Cod. Instalação do ARI"						, ; //X3_DESCSPA
	"Cod. Instalação do ARI"						, ; //X3_DESCENG
	"@!"											, ; //X3_PICTURE
	''												, ; //X3_VALID
	X3_USADO_EMUSO								, ; //X3_USADO
	""												, ; //X3_RELACAO
	"LJN"											, ; //X3_F3
	1												, ; //X3_NIVEL
	X3_OBRIGA										, ; //X3_RESERV
	""												, ; //X3_CHECK
	""												, ; //X3_TRIGGER
	""												, ; //X3_PROPRI
	"S"												, ; //X3_BROWSE
	"A"												, ; //X3_VISUAL
	""												, ; //X3_CONTEXT
	""												, ; //X3_OBRIGAT
	""												, ; //X3_VLDUSER
	""												, ; //X3_CBOX
	""												, ; //X3_CBOXSPA
	""												, ; //X3_CBOXENG
	""												, ; //X3_PICTVAR
	""						 						, ; //X3_WHEN
	""												, ; //X3_INIBRW
	""												, ; //X3_GRPSXG
	""												, ; //X3_FOLDER
	"N"												} ) //X3_PYME

ProcRegua(Len(aSX3))
SX3->(DbSetOrder(2))
For n1Cnt := 1 To Len(aSX3)
	If !Empty(aSX3[n1Cnt][1])
		lSX3 := .T.
		If !(aSX3[n1Cnt,1]$cAlias)
			cAlias += aSX3[n1Cnt,1]+"/"
			aAdd(aArqUpd,aSX3[n1Cnt,1])
		EndIf
		If dbSeek(aSX3[n1Cnt,3])
			RecLock("SX3",.F.)
		Else
			RecLock("SX3",.T.)
		EndIf
		For n2Cnt := 1 To Len(aSX3[n1Cnt])
			If	FieldPos(aEstrut[n2Cnt]) > 0 .And. aSX3[n1Cnt,n2Cnt] <> NIL
				FieldPut(FieldPos(aEstrut[n2Cnt]), aSX3[n1Cnt,n2Cnt])
			EndIf
		Next n2Cnt
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionário de Dados...")
	EndIf
Next n1Cnt

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DCLAtuSIX ³ Autor ³VICCO                  ³ Data ³ 12/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao DCL_EST                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function DCLAtuSIX()
Local lSix		:= .F.
Local aSix		:= {}
Local aEstrut	:= {}
Local n1Cnt		:= 0
Local n2Cnt		:= 0
Local cTexto	:= ""
Local cAlias	:= ""
Local lDelInd	:= .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

//-- Criando novos indices para tabela LBS - Alocacao de Cargas
AAdd(aSIX,{	"LBS"																, ; //Indice
			"1"																	, ; //Ordem
			"LBS_FILIAL+LBS_CODCAR+LBS_SEQCAR+LBS_PEDIDO+LBS_CODPRO+LBS_NROCOM" , ; //Chave
			"Carga + Seq.Carga + Pedido + Produto + Nro.Compart"				, ; //Descicao Port.
			"Carga + Seq.Carga + Pedido + Produto + Nro.Compart"				, ; //Descicao Spa.
			"Carga + Seq.Carga + Pedido + Produto + Nro.Compart"				, ; //Descicao Eng.
			"T"				   													, ; //Proprietario
			""																	, ; //F3
			""																	, ; //NickName
			"S"																	} ) //ShowPesq

//-- Criando novos indices para tabela LBT - Compartimentos
AAdd(aSIX,{	"LBT"																, ; //Indice
			"1"																	, ; //Ordem
			"LBT_FILIAL+LBT_CODVEI+LBT_NROCOM"									, ; //Chave
			"Veiculo + Nro.Compart"												, ; //Descicao Port.
			"Veiculo + Nro.Compart"												, ; //Descicao Spa.
			"Veiculo + Nro.Compart"												, ; //Descicao Eng.
			"T"																	, ; //Proprietario
			""																	, ; //F3
			""																	, ; //NickName
			"S"																	} ) //ShowPesq

//-- Criando novos indices para tabela LBU - Lacres
AAdd(aSIX,{	"LBU"																, ; //Indice
			"1"																	, ; //Ordem
			"LBU_FILIAL+LBU_NROLAC"												, ; //Chave
			"Nro. Lacre"														, ; //Descicao Port.
			"Nro. Lacre"														, ; //Descicao Spa.
			"Nro. Lacre"														, ; //Descicao Eng.
			"T"																	, ; //Proprietario
			""																	, ; //F3
			""																	, ; //NickName
			"S"																	} ) //ShowPesq

AAdd(aSIX,{	"LBU"																, ; //Indice
			"2"																	, ; //Ordem
			"LBU_FILIAL+LBU_CORLAC+LBU_NROLAC"									, ; //Chave
			"Cor Lacre + Nro. Lacre"											, ; //Descicao Port.
			"Cor Lacre + Nro. Lacre"											, ; //Descicao Spa.
			"Cor Lacre + Nro. Lacre"											, ; //Descicao Eng.
			"T"																	, ; //Proprietario
			""																	, ; //F3
			""																	, ; //NickName
			"S"																	} ) //ShowPesq

AAdd(aSIX,{	"LBU"															, ; //Indice
			"3"																	, ; //Ordem
			"LBU_FILIAL+LBU_CORLAC+LBU_NROLAC+LBU_CDINST"					, ; //Chave
			"Cor Lacre + Nro. Lacre + Cod Inst ARI"						, ; //Descicao Port.
			"Cor Lacre + Nro. Lacre + Cod Inst ARI"						, ; //Descicao Spa.
			"Cor Lacre + Nro. Lacre + Cod Inst ARI"						, ; //Descicao Eng.
			"T"																	, ; //Proprietario
			""																	, ; //F3
			""																	, ; //NickName
			"S"																	} ) //ShowPesq

AAdd(aSIX,{	"LBU"															, ; //Indice
			"4"																	, ; //Ordem
			"LBU_FILIAL+LBU_CORLAC+LBU_CDINST"								, ; //Chave
			"Cor Lacre + Cod Inst ARI"										, ; //Descicao Port.
			"Cor Lacre + Cod Inst ARI"										, ; //Descicao Spa.
			"Cor Lacre + Cod Inst ARI"										, ; //Descicao Eng.
			"T"																	, ; //Proprietario
			""																	, ; //F3
			""																	, ; //NickName
			"S"																	} ) //ShowPesq

ProcRegua(Len(aSIX))

DbSelectArea("SIX")
SIX->(DbSetOrder(1))

For n1Cnt := 1 To Len(aSIX)
	If !Empty(aSIX[n1Cnt,1])
		If !MsSeek(aSIX[n1Cnt,1]+aSIX[n1Cnt,2])
			RecLock('SIX',.T.)
			lDelInd := .F.
		Else
			RecLock('SIX',.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[n1Cnt,3]))
			aAdd(aArqUpd,aSIX[n1Cnt,1])
			lSix := .T.
			If !(aSIX[n1Cnt,1]$cAlias)
				cAlias += aSIX[n1Cnt,1]+'/'
			EndIf
			For n2Cnt := 1 To Len(aSIX[n1Cnt])
				If FieldPos(aEstrut[n2Cnt])>0
					FieldPut(FieldPos(aEstrut[n2Cnt]),aSIX[n1Cnt,n2Cnt])
				EndIf
			Next
			dbCommit()
			MsUnLock()
			cTexto  += (aSix[n1Cnt,1] + ' - ' + aSix[n1Cnt,3] + Chr(13) + Chr(10))
			If lDelInd
				TcInternal(60,RetSqlName(aSix[n1Cnt,1]) + '|' + RetSqlName(aSix[n1Cnt,1]) + aSix[n1Cnt,2]) //Exclui sem precisar baixar o TOP
			Endif
		EndIf
		IncProc('Atualizando índices...')
	EndIf
Next

If lSix
	cTexto += 'Índices atualizados  : '+cAlias+CHR(13)+CHR(10)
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


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DCLAtuSX5 ³ Autor ³Fabio Marchiori Sampaio³ Data ³ 04/02/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao DCL_EST                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function DCLAtuSX5(cFilSM0)

Local cTexto		:= ''
Local cCodMot		:= '01'
Local cCompEmp	:= FWModeAccess("SX5",1)
Local aArea		:= GetArea()

//-- Grava o Tipo do Documento na SX5.
dbSelectArea("SX5")
SX5->(DbSetOrder(1))

If cCompEmp = 'E' 

	dbSelectArea("SM0")
	dbGotop()
	While SM0->( ! Eof()) .And. SM0->M0_CODIGO = cFilSM0

		If !SX5->(MsSeek(SM0->M0_CODFIL+"EV"+cCodMot))
		
		      RecLock("SX5",.T.)
		      X5_FILIAL  := SM0->M0_CODFIL
		      X5_TABELA  := "EV"
		      X5_CHAVE   := "01"
		      X5_DESCRI  := "Lacre Inutilizado"
		      X5_DESCSPA := "Lacre Inutilizado"
		      X5_DESCENG := "Lacre Inutilizado"
		      SX5->(MsUnlock())
		      
		      RecLock("SX5",.T.)
		      X5_FILIAL  := SM0->M0_CODFIL
		      X5_TABELA  := "EV"
		      X5_CHAVE   := "02"
		      X5_DESCRI  := "Lacre Violado"
		      X5_DESCSPA := "Lacre Violado"
		      X5_DESCENG := "Lacre Violado"
		      SX5->(MsUnlock())
		
		EndIf
		SM0->( DbSkip() )
	EndDo
	
	
Else

	If !SX5->(MsSeek(xFilial("SX5")+"EV"+cCodMot))
	
	      RecLock("SX5",.T.)
	      X5_FILIAL  := xFilial("SX5")
	      X5_TABELA  := "EV"
	      X5_CHAVE   := "01"
	      X5_DESCRI  := "Lacre Inutilizado"
	      X5_DESCSPA := "Lacre Inutilizado"
	      X5_DESCENG := "Lacre Inutilizado"
	      SX5->(MsUnlock())
	      
	      RecLock("SX5",.T.)
	      X5_FILIAL  := xFilial("SX5")
	      X5_TABELA  := "EV"
	      X5_CHAVE   := "02"
	      X5_DESCRI  := "Lacre Violado"
	      X5_DESCSPA := "Lacre Violado"
	      X5_DESCENG := "Lacre Violado"
	      SX5->(MsUnlock())
	
	EndIf

EndIf

	cTexto := 'Foram alteradas as estruturas das seguintes tabelas SX5 EV : '+CHR(13)+CHR(10)

RestArea(aArea)
Return cTexto

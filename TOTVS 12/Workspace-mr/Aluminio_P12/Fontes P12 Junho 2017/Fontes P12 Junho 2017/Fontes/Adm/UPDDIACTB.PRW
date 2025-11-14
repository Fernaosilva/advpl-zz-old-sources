#include "protheus.ch"
#include "upddiactb.ch"
#define CTB_LAST_UPDATED "17/05/2012"

// 17/08/2009 -- Filial com mais de 2 caracteres

Static lFWCodFil := FindFunction("FWCodFil")
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ UPDDIACTB³ Autor ³ Alvaro Camillo Neto     ³ Data ³ 07/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Executa as funcoes de atualizacao do ambiente SIGACTB        ³±±
±±³          ³ para adequar e criar os campos de controle de numeração de   ³±±
±±³          ³ Diarios                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UPDDIACTB - PARA EXECUCAO PELA TELA DE ABERTURA DO REMOTE    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Main Function UPDDIACTB()
	
	//A partir da versão 12, o uso deste update foi descontinuado em função do novo procedimento para atualização do modelo de dados, o release incremental.
	BlockUpd12()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ UPDDIACTB³ Autor ³ Alvaro Camillo Neto     ³ Data ³ 07/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Executa as funcoes de atualizacao do ambiente SIGACTB        ³±±
±±³          ³ para adequar e criar os campos de controle de numeração de   ³±±
±±³          ³ Diarios                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UPDDIACTB - PARA EXECUCAO PELA TELA DE ABERTURA DO REMOTE    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function UPDDIACTB()
	
	//A partir da versão 12, o uso deste update foi descontinuado em função do novo procedimento para atualização do modelo de dados, o release incremental.
	BlockUpd12()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ UPDDIACTB³ Autor ³ Alvaro Camillo Neto     ³ Data ³ 07/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Executa as funcoes de atualizacao do ambiente SIGACTB        ³±±
±±³          ³ para adequar e criar os campos de controle de numeração de   ³±±
±±³          ³ Diarios                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UPDDIACTB - PARA EXECUCAO PELA TELA DE ABERTURA DO REMOTE    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function UPDDIARIO()

cArqEmp		:= "SigaMat.Emp"
nModulo		:= 34
__cInterNet	:= Nil

PRIVATE cMens := STR0002 + CRLF +; 	// "Esta rotina ira atualizar os dicionarios de dados"
                 STR0003 + CRLF +; 	// "para a utilizacao das novas funcionalidades do SIGACTB."
                 STR0004 + CRLF +; 	// "E importante realizar um bachup completo dos dicionarios e base de dados, "
                 STR0005 + CRLF +; 	// "antes da execução desta rotina."
                 STR0006 			// "Nao deve existir usuarios utilizando o sistema durante a atualizacao!"

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE __lPyme  := .F.

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

CTBOpenSm0()
DbGoTop()

lHistorico 	:= MsgYesNo(STR0044 + CRLF + CTB_LAST_UPDATED+ CRLF + cMens, STR0001)  // "Deseja efetuar a atualizacao do Dicionario ?" ###, "Atencao !"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,1 TITLE STR0045 // "Atualizacao do Dicionario"

ACTIVATE WINDOW oMainWnd ICONIZED;
ON INIT If(lHistorico,(Processa({|lEnd| CTBDiaProc(@lEnd)},STR0007,STR0008,.F.) , oMainWnd:End()),oMainWnd:End()) //### //"Processando"###"Aguarde , processando preparacao dos arquivos"


Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Função    ³ CTBDiaProc³ Autor ³ Alvaro Camillo Neto    ³ Data ³ 07/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descrição ³ Funcao de processamento da gravacao dos arquivos             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ ATUALIZACAO SIGACTB                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBDiaProc(lEnd)
Local cTexto   := ''
Local cFile    := ""
Local cMask    := STR0009 //"Arquivos Texto (*.TXT) |*.txt|"
Local nRecno   := 0
Local nX       := 0
Local nRecAtu
Local aAreaSM0
Local lAbriu

ProcRegua(1)
IncProc(STR0010) //"Verificando integridade dos dicionarios...."

OpenSm0Excl()
dbSelectArea("SM0")
dbGotop()

While SM0->(!Eof())

	nRecAtu  := SM0->(Recno())
	aAreaSM0 := SM0->(GetArea())

	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO, IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL ) )
	RestArea(aAreaSM0)

	SM0->(dbGoto(nRecAtu))
	RpcClearEnv()
	OpenSm0Excl()

	SM0->(dbGoto(nRecAtu))
	SM0->(dbSkip())

	If SM0->(! Eof())
		nRecno := SM0->(Recno())
		SM0->(DbGoTo(nRecno))
	EndIf

EndDo

dbSelectArea("SM0")
dbGotop()
While SM0->(!Eof())

	aArqUpd  := {}

	nRecAtu  := SM0->(Recno())
	aAreaSM0 := SM0->(GetArea())

	RpcSetType(3)
	RpcSetEnv(SM0->M0_CODIGO, IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL ) )
	RestArea(aAreaSM0)
	dbSelectArea("SM0")
	dbGoto(nRecAtu)

	cTexto += Replicate("-",128)+CRLF
	cTexto += STR0011+SM0->M0_CODIGO+STR0012+IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL )+"-"+SM0->M0_NOME+CRLF //"Empresa : "###" Filial : "
	ProcRegua(8)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o dicionario de arquivos.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0013) // //"Analisando Dicionario de Arquivos..."
	cTexto += CTBDAtuSX2()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o dicionario de dados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0014) // //"Analisando Dicionario de Dados..."
	cTexto += CTBDAtuSX3()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o dicionario de dados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0015) // //"Atualizando helps de campos..."
	cTexto += CTBdAtuHlp()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os parametros.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0017) // //"Analisando Parametros..."
	cTexto += CTBDAtuSX6()

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza as consultas padroes.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0020) // //"Analisando Consultas Padroes..."
	cTexto += CTBDAtuSXB()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//|Atualiza os indices.          |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcRegua(2)
	IncProc(STR0021) // //"Analisando Indices..."
	cTexto += CTBDAtuSIX()

	__SetX31Mode(.F.)
	For nX := 1 To Len(aArqUpd)
		lAbriu := .F.
		IncProc(STR0022+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
		If Select(aArqUpd[nx])>0
			lAbriu := .T.
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nx])
		If __GetX31Error()
			Alert(__GetX31Trace())
			Aviso(STR0001,STR0023+ aArqUpd[nx] + STR0024,{STR0025},2) //"Atencao!"###"Ocorreu um erro desconhecido durante a atualizacao da tabela : "###". Verifique a integridade do dicionario e da tabela."###"Continuar"
			cTexto += STR0026+aArqUpd[nx] +CRLF //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
		ElseIf ! lAbriu
			dbSelectArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
	Next nX
	
	dbSelectArea("SM0")
	dbGoto(nRecAtu)
	RpcClearEnv()
	OpenSm0Excl()
	
	dbSelectArea("SM0")
	dbGoto(nRecAtu)
	SM0->(dbSkip())
	
	If SM0->(! Eof())
		nRecno := SM0->(Recno())
		SM0->(DbGoTo(nRecno))
	EndIf
	
EndDo

dbSelectArea("SM0")
dbGotop()
RpcSetEnv(SM0->M0_CODIGO, IIf( lFWCodFil, FWGETCODFILIAL, SM0->M0_CODFIL ),,,,, { "AE1" })

cTexto     := STR0027+CRLF+cTexto	//	"Log da atualizacao "
__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)

DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg TITLE STR0028 From 3,0 to 340,417 PIXEL //"Atualizacao concluida."
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE  1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."


ACTIVATE MSDIALOG oDlg CENTER


Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³CTBDAtuSIX ³ Autor ³ Alvaro Camillo Neto     ³ Data ³ 07/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de processamento da gravacao do SIX                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBDAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME
Local cTexto := ''
Local lSIX   := .F.
Local lNew   := .F.
Local aSIX   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ''    

aEstrut := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

// Indices 
Aadd(aSIX,{'CN8','4','CN8_FILIAL+CN8_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'CN9','9','CN9_FILIAL+CN9_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'CTK','4','CTK_FILIAL+CTK_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'FIA','3','FIA_FILIAL+FIA_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SC7','K','C7_FILIAL+C7_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SD3','C','D3_FILIAL+D3_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SE1','K','E1_FILIAL+E1_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SE2','E','E2_FILIAL+E2_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SE5','E','E5_FILIAL+E5_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SEH','5','EH_FILIAL+EH_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})

If cPaisLoc <> "BRA"
	Aadd(aSIX,{'SEK','4','EK_FILIAL+EK_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
EndIf

Aadd(aSIX,{'SEL','9','EL_FILIAL+EL_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SET','2','ET_FILIAL+ET_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SEU','9','EU_FILIAL+EU_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SF1','7','F1_FILIAL+F1_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SF2','9','F2_FILIAL+F2_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SN1','6','N1_FILIAL+N1_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SN3','9','N3_FILIAL+N3_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})
Aadd(aSIX,{'SN4','8','N4_FILIAL+N4_NODIA','Seq. Diario','Sec. Diario','Tax Rec. Seq','S',"","",'S'})


Aadd(aSIX,{"CVL",'1',"CVL_FILIAL+CVL_COD","Codigo","Codigo","Codigo",'S',"","",'S'})

Aadd(aSIX,{"CVM",'1',"CVM_FILIAL+CVM_COD+DTOS(CVM_DTINI)+CVM_RAD","Codigo+Data Inicial + Quebra","Codigo+Data Inicial + Quebra","Codigo+Data Inicial + Quebra",'S',"","",'S'})
Aadd(aSIX,{"CVM",'2',"CVM_FILIAL+CVM_COD+CVM_TIPOSE+CVM_SEQINI+CVM_RAD","Codigo+Tipo Sequencial + Sequencial inicial + Quebra","Codigo+Tipo Sequencial + Sequencial inicial + Quebra","Codigo+Tipo Sequencial + Sequencial inicial + Quebra",'S',"","",'S'})
Aadd(aSIX,{"CVM",'3',"CVM_FILIAL+CVM_TIPOSE","Tipo Sequencial","Tipo Sequencial","Tipo Sequencial",'S',"","",'S'})

aAdd(aSIX,{"CT2", "C",	"CT2_FILIAL+CT2_SEGOFI+CT2_SBLOTE+DTOS(CT2_DATA)"	, "Correlativo + Sub Lote + Data Lcto"	, "Correlativo + Sub Lote + Data Lcto"	, "Correlativo + Sub Lote + Data Lcto"	, "S", "", "CT2CORRELA" })
aAdd(aSIX,{"CT2", "D",	"CT2_FILIAL+CT2_ORIGEM"							 			, "Origem"								, "Origem"								, "Origem"								, "S", "", "CT2ORIGEM" })
aAdd(aSIX,{"CT2", "E",	"CT2_FILIAL+CT2_NODIA+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC+CT2_LINHA+CT2_EMPORI+CT2_FILORI+CT2_MOEDLC+CT2_SEQIDX", 'Nro Diario + Data Lcto + Numero Lote + Sub Lote + Numero Doc + Numero','Nro Diario + Data Lcto + Numero Lote + Sub Lote + Numero Doc + Numero','Nro Diario + Data Lcto + Numero Lote + Sub Lote + Numero Doc + Numero','S',"",""})
aAdd(aSIX,{"CT2", "F",	"CT2_FILIAL+CT2_DIACTB+CT2_NODIA"				 		, "Cod.Diario + Nro Diario"				, "Cod.Diario + Nro Diario"				, "Cod.Diario + NroDiario"				, 'S', "", "" })
aAdd(aSIX,{"CT2", "G",	"CT2_FILIAL+CT2_NODIA"							 			, "Nro Diario"							, "Nro Diario"							, "Nro Diario"							, 'S', "", "" })
                                                                     	
Aadd(aSIX,{	"CTG","4","CTG_FILIAL+CTG_EXERC+CTG_PERIOD"						,"Exercicio + Periodo"					,"Exercicio + Periodo"					, "Exercicio + Periodo"					, "S", "", "" })
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !dbSeek(aSIX[i,1]+aSIX[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf
		
		If  lNew .OR.;
			!(UPPER(AllTrim(CHAVE))==UPPER(Alltrim(aSIX[i,3]))) .OR.;
			!(UPPER(AllTrim(NICKNAME))==UPPER(Alltrim(aSIX[i,9])))
			
			If Ascan(aArqUpd,aSIX[i,1]) == 0
				aAdd(aArqUpd,aSIX[i,1])
			EndIf
			lSIX := .T.

			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			
			RecLock("SIX",lNew)

			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf

		IncProc(STR0029) // //"Atualizando Indices..."
	EndIf
Next i

IncProc(STR0048) // // "Apagando Indices atualizados..."

If lSIX
	cTexto += STR0030+cAlias+CRLF //"Indices atualizados  : "
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ CTBDAtuSX2 ³ Autor ³ Alvaro Camillo Neto     ³ Data ³ 07/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³ Funcao de processamento da gravacao do SX2                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBDAtuSX2()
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
Local lGrava:= .T.
Local cCompart := ""

If (cPaisLoc == "BRA")
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO"}
Else
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME","X2_UNICO"}
EndIf

//		"X2_CHAVE"	,"X2_PATH"	,"X2_ARQUIVO"	,"X2_NOME"				,"X2_NOMESPA"			, "X2_NOMEENG"				,"X2_DELET"	,"X2_MODO"	,"X2_TTS"	,"X2_ROTINA"	,"X2_PYME"	,"X2_UNICO"
aadd(asx2,{"CVL","\DADOSADV\","CVL990","Controle de diario cabec" ,"Controle de diario cabec","Controle de diario cabec"	,0,"E","","","N","CVL_FILIAL+CVL_COD"})
aadd(asx2,{"CVM","\DADOSADV\","CVM990","Controle de diario item","Controle de diario item","Controle de diario item"		  	,0,"E","","","N","CVM_FILIAL+CVM_COD+CVM_TIPOSE+CVM_SEQINI+CVM_RAD"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mantem o compartilhamento antigo caso a tabela já exista³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For i:= 1 to Len(aSX2)
	If AliasInDic(aSX2[i][1])
		cCompart := IIF(Empty(xFilial(aSX2[i][1])),"C","E")
		aSX2[i][8] := cCompart 
	EndIf
Next i

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("CTQ")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo := SX2->X2_MODO

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		lGrava:= !MsSeek(aSX2[i,1])
		lSX2 := .T.
		If !(aSX2[i,1]$cAlias)
			cAlias += aSX2[i,1]+"/"
		EndIf
		RecLock("SX2",lGrava)
		For j:=1 To Len(aSX2[i])
			If FieldPos(aEstrut[j]) > 0
				FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
			EndIf
		Next j
		//Comentado linha abaixo pois esta cadastrando todas 
		//as tabelas com modo igual a "E", pois esta igua-
		//lando a tabela CTQ conforme definodo acima
		//SX2->X2_MODO    := cModo
		SX2->X2_PATH    := cPath
		SX2->X2_ARQUIVO := aSX2[i,1]+cNome
		dbCommit()
		MsUnLock()
		IncProc(STR0033) // //"Atualizando Dicionario de Arquivos..."
	EndIf
Next i

If lSX2
	cTexto += STR0049+cAlias+CRLF //"Incluidas novas perguntas no SX1."
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ CTBDAtuSX3 ³ Autor ³ Alvaro Camillo Neto     ³ Data ³ 07/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBDAtuSX3()
//	X3_ARQUIVO X3_ORDEM   X3_CAMPO   X3_TIPO    X3_TAMANHO X3_DECIMAL X3_TITULO  X3_TITSPA  X3_TITENG
//  X3_DESCRIC X3_DESCSPA X3_DESCENG X3_PICTURE X3_VALID   X3_USADO   X3_RELACAO X3_F3      X3_NIVEL
//  X3_RESERV  X3_CHECK   X3_TRIGGER X3_PROPRI  X3_BROWSE  X3_VISUAL  X3_CONTEXT X3_OBRIGAT X3_VLDUSER
//  X3_CBOX    X3_CBOXSPA X3_CBOXENG X3_PICTVAR X3_WHEN    X3_INIBRW  X3_GRPSXG  X3_FOLDER

Local aSXG      := {}
Local aSX3      := {} // Novos campos
Local aSX3Alter := {} // Campos que deverao ser alterados, caso existam
Local aSX3Ordem := {} // Redefine apenas a ordem dos campos informado no array
Local aEstrut   := {}
Local aSX3Copia := {}
Local i         := 0
Local j         := 0
Local lSX3	    := .F.
Local cTexto    := ''
Local cAlias    := ''
Local cUltCpo   := ''
Local nOrdSX3   := SX3->( IndexOrd() )
Local lGrava	 := .T.


aEstrut := { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
             "X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
             "X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
             "X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"	  }

/* Identificando os campos do SX3 na matriz aEstrut
01-X3_ARQUIVO  02-X3_ORDEM	  03-X3_CAMPO    04-X3_TIPO     05-X3_TAMANHO  06-X3_DECIMAL  07-X3_TITULO  08-X3_TITSPA
09-X3_TITENG   10-X3_DESCRIC  11-X3_DESCSPA  12-X3_DESCENG  13-X3_PICTURE  14-X3_VALID    15-X3_USADO   16-X3_RELACAO
17-X3_F3       18-X3_NIVEL    19-X3_RESERV   20-X3_CHECK    21-X3_TRIGGER  22-X3_PROPRI   23-X3_BROWSE  24-X3_VISUAL
25-X3_CONTEXT  26-X3_OBRIGAT  27-X3_VLDUSER  28-X3_CBOX     29-X3_CBOXSPA  30-X3_CBOXENG  31-X3_PICTVAR 32-X3_WHEN
33-X3_INIBRW   34-X3_GRPSXG   35-X3_FOLDER   36-X3_PYME
*/

//Grupos de campos para definicao de tamanho
SXG->(DbGoTop())
While SXG->(!Eof())
	aAdd(aSXG	,{SXG->XG_GRUPO,SXG->XG_SIZE})
	SXG->(DbSkip())
End

// Campos do SX3 a terem copiados o X3_USADO e X3_RESERV
aSX3Copia := {	{"CT5_FILIAL"}, {"A1_NOME"}, {"CT5_HIST"}, {"CTS_CODPLA"}, {"CTS_CTASUP"}} // 1- campo filial, 2-campo obrigatorio, 3-campo nao visivel, 4-campo nao visivel obrigatorio

SX3->( DbSetOrder(2) )
For i := 1 to Len( aSX3Copia )
	SX3->( DbSeek(aSX3Copia[i,1]) )
	Aadd( aSX3Copia[i], SX3->X3_USADO )
	Aadd( aSX3Copia[i], SX3->X3_RESERV )
Next

//			01                     , 02           	, 03              , 04 , 05, 06, 07            , 08            , 09           , 10							, 11						 , 12						, 13		 , 14															, 15			 , 16    , 17   , 18, 19             , 20 , 21, 22, 23 , 24, 25, 26, 27	, 28					, 29					, 30					, 31, 32, 33, 34   , 35 , 36
Aadd(aSX3,{	"CVM", ProxSX3("CVM","CVM_FILIAL")	, "CVM_FILIAL"   , "C", 02, 0, "Filial"        , "Sucursal"	     , "Branch"   	   , "Filial do Sistema"	     , "Sucursal del Sistema"      , "System Branch"        	 , "@!"       , ""                                                         	   , aSX3Copia[01,2],   "" ,    "", 1 , aSX3Copia[01,3], "", "", "",  "", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "N"})
Aadd(aSX3,{	"CVM", ProxSX3("CVM","CVM_COD")		, "CVM_COD" 	  , "C", 02, 0, "Cod. do Diario", "Cod. do Diario" , "Cod. do Diario", "Cod. do Diario"     	     , "Cod. do Diario"            , "Cod. do Diario"     	     , "@!"       , ""	                                                           , aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[03,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "N"})
Aadd(aSX3,{	"CVM", ProxSX3("CVM","CVM_DESCR")	, "CVM_DESCR"    , "C", 30, 0, "Descricao "    , "Descripcion"    , "Description"   , "Descricao do Diario" 	     , "Descricao do Diario"       , "Descricao do Diario"	     , "@!"       , ""                                 	                       , aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[02,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "N"})
Aadd(aSX3,{	"CVM", ProxSX3("CVM","CVM_TIPOSE")	, "CVM_TIPOSE"   , "C", 01, 0, "Tipo"          , "Tipo"           , "TIPO"          , "Tipo do Controle do Diario", "Tipo do Controle do Diario", "Tipo do Controle do Diario", "@!"       , ""                                                	           , aSX3Copia[02,2],   "",     "", 1 , aSX3Copia[03,3], "", "", "", "S", "", "", "", ""	, "0=Desabilitada;1=Ininterrupta;2=Mes;3=Ano\Exercicio;4=Periodo", "0=Desabilitada;1=Ininterrupta;2=Mes;3=Ano\Exercicio;4=Periodo", "0=Desabilitada;1=Ininterrupta;2=Mes;3=Ano\Exercicio;4=Periodo", "", "", "", ""   , "", "N"})
Aadd(aSX3,{	"CVM", ProxSX3("CVM","CVM_DTINI")	, "CVM_DTINI"    , "D", 08, 0, "Data Inicio"   , "Data Inicio"    , "Data Inicio"   , "Data Inicio do Controle"   , "Data Inicio do Controle"   , "Data Inicio do Controle"   , "@!"       , ""                                        	                   , aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[02,2], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "N"})
Aadd(aSX3,{	"CVM", ProxSX3("CVM","CVM_DTFIM")	, "CVM_DTFIM"    , "D", 08, 0, "Data Fim"      , "Data Fim"       , "Data Fim"      , "Data Fim do Controle"  	 , "Data Fim do Controle"      , "Data Fim do Controle"  	 , "@!"       , ""															   , aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[03,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "N"})
Aadd(aSX3,{	"CVM", ProxSX3("CVM","CVM_DTSEQ")	, "CVM_DTSEQ"    , "D", 08, 0, "Data da Sequencia", "Data da Sequencia", "Data da Sequencia", "Data da ultima Sequencia" , "Data da ultima Sequencia", "Data da ultima Sequencia", "@!"    , "" 												 	       , aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[03,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "N"})
Aadd(aSX3,{	"CVM", ProxSX3("CVM","CVM_SEQINI")	, "CVM_SEQINI"   , "C", 06, 0, "Cod. Inicio"    , "Cod Inicio"     , "Cod Inicio"    , "Codigo inicial desta sequencia"	, "Codigo inicial desta sequencia", "Codigo inicial desta sequencia", "@!", ""													   , aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[02,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "N"})
Aadd(aSX3,{	"CVM", ProxSX3("CVM","CVM_SEQULT")	, "CVM_SEQULT"   , "C", 06, 0, "Cod. Fim"       , "Cod. Fim"       , "Cod. Fim"      , "Ultimo codigo desta sequencia"  	, "Ultimo codigo desta sequencia" , "Ultimo codigo desta sequencia"	, "@!", "" 												   , aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[03,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "N"})
Aadd(aSX3,{	"CVM", ProxSX3("CVM","CVM_INCRE")	, "CVM_INCRE"    , "N", 01, 0, "Valor Padrao"   , "Valor Padrao"   , "Valor Padrao"  , "Valor Padrao do incremento"	    , "Valor Padrao do incremento"    , "Valor Padrao do incremento"    , "@!", ""    												   , aSX3Copia[02,2],   "1" ,    "", 1 , aSX3Copia[02,3], "", "", "", "S", "", "", "", ""	, ""	 				, ""					, ""					, "", "", "", ""   , "", "N"})
Aadd(aSX3,{	"CVM", ProxSX3("CVM","CVM_RAD")		, "CVM_RAD"      , "C", 02, 0, "Detalhamento"   , "Detalhamento"   , "Detalhamento"  , "Detalhamento da quebra da sequencia", "Detalhamento da quebra da sequencia", "Detalhamento da quebra da sequencia", "@!", ""                                      , aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[02,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "N"})
Aadd(aSX3,{	"CVM", ProxSX3("CVM","CVM_CALEND")	, "CVM_CALEND"   , "C", 03, 0, "Calendario"     , "Calendario"     , "Calendario"    , "Calendario contabil vinculado a sequencia do diario", "Calendario contabil vinculado a sequencia do diario", "Calendario contabil vinculado a sequencia do diario", "@!", "", aSX3Copia[02,2],   "" ,    "CTG", 1 , aSX3Copia[03,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "N"})

//			01                           , 02        , 03          , 04 , 05, 06, 07            , 08            , 09           , 10							, 11						 , 12						, 13		 , 14															, 15			 , 16    , 17   , 18, 19             , 20 , 21, 22, 23 , 24, 25, 26, 27	, 28					, 29					, 30					, 31, 32, 33, 34   , 35 , 36
Aadd(aSX3,{	"CVL", ProxSX3("CVL","CVL_FILIAL"), "CVL_FILIAL"   , "C", 02, 0, "Filial"        , "Sucursal"	     , "Branch"   	   , "Filial do Sistema"	     , "Sucursal del Sistema"      , "System Branch"        	 , "@!"       , ""                                                         	, aSX3Copia[01,2],   "" ,    "", 1 , aSX3Copia[01,3], "", "", "",  "", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "N"})
Aadd(aSX3,{	"CVL", ProxSX3("CVL","CVL_COD"), "CVL_COD"	    , "C", 02, 0, "Cod. do Diario", "Cod. do Diario" , "Cod. do Diario", "Cod. do Diario"     	     , "Cod. do Diario"            , "Cod. do Diario"     	     , "@!"       , "CVLValCod(M->CVL_COD)"	, aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[02,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "N"})
Aadd(aSX3,{	"CVL", ProxSX3("CVL","CVL_DESCR"), "CVL_DESCR"    , "C", 50, 0, "Descricao "    , "Descripcion"    , "Description"   , "Descricao do Diario" 	     , "Descricao do Diario"       , "Descricao do Diario"	     , "@!"       , ""                                 	                        , aSX3Copia[02,2],   "" ,    "", 1 , aSX3Copia[02,3], "", "", "", "S", "", "", "", ""	, ""					, ""					, ""					, "", "", "", ""   , "", "N"})

// Criação dos campos XX_NODIA
Aadd(aSX3,{'CN8',ProxSx3('CN8','CN8_NODIA'),'CN8_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S" } )
Aadd(aSX3,{'CN9',ProxSx3('CN9','CN9_NODIA'),'CN9_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S" } )

Aadd(aSX3,{'CT2',ProxSx3('CT2','CT2_NODIA'),'CT2_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S" } )
Aadd(aSX3,{'CT2',ProxSx3('CT2','CT2_SEGOFI'),'CT2_SEGOFI',"C",10,0,"Correlativo ","Correlativo ","Correlativo ","Numero Correlativo  ","Numero Correlativo  ","Numero Correlativo    "," @!"," "			  ,aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S" } )

Aadd(aSX3,{'CTK',ProxSx3('CTK','CTK_NODIA'),'CTK_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S" } )
Aadd(aSX3,{'FIA',ProxSx3('FIA','FIA_NODIA'),'FIA_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S" } )
Aadd(aSX3,{'SC7',ProxSx3('SC7','C7_NODIA'),'C7_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1 ,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S" } )
Aadd(aSX3,{'SD3',ProxSx3('SD3','D3_NODIA'),'D3_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1 ,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S" } )
Aadd(aSX3,{'SE1',ProxSx3('SE1','E1_NODIA'),'E1_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1 ,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S" } )
Aadd(aSX3,{'SE2',ProxSx3('SE2','E2_NODIA'),'E2_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SE5',ProxSx3('SE5','E5_NODIA'),'E5_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SEH',ProxSx3('SEH','EH_NODIA'),'EH_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
If cPaisLoc <> "BRA"
	Aadd(aSX3,{'SEK',ProxSx3('SEK','EK_NODIA'),'EK_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
EndIf
Aadd(aSX3,{'SEL',ProxSx3('SEL','EL_NODIA'),'EL_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SET',ProxSx3('SET','ET_NODIA'),'ET_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SEU',ProxSx3('SEU','EU_NODIA'),'EU_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SF1',ProxSx3('SF1','F1_NODIA'),'F1_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SF2',ProxSx3('SF2','F2_NODIA'),'F2_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SN1',ProxSx3('SN1','N1_NODIA'),'N1_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SN3',ProxSx3('SN3','N3_NODIA'),'N3_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SN4',ProxSx3('SN4','N4_NODIA'),'N4_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SRC',ProxSx3('SRC','RC_NODIA'),'RC_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )
Aadd(aSX3,{'SRD',ProxSx3('SRD','RD_NODIA'),'RD_NODIA',"C",10,0," Seq. Diario"," Sec. Diario"," Tax Rec. Seq"," Seq. Diario Contabilidade"," Sec. diario Contabilidad"," Acc. Tax Rec. Sequence"," @!"," ",aSX3Copia[03,2]," "," ",1,aSX3Copia[03,3]," "," "," "," ","V"," "," "," "," "," "," "," "," "," "," "," ","S"} )

// Criação dos campos XX_DIACTB
Aadd(aSX3,{'CN8',ProxSx3('CN8','CN8_DIACTB'),'CN8_DIACTB',"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'CN9',ProxSx3('CN9','CN9_DIACTB'),'CN9_DIACTB',"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'CTK',ProxSx3('CTK','CTK_DIACTB'),'CTK_DIACTB',"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'FIA',ProxSx3('FIA','FIA_DIACTB'),'FIA_DIACTB',"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SC7',ProxSx3('SC7','C7_DIACTB') ,'C7_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SD3',ProxSx3('SD3','D3_DIACTB') ,'D3_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SE1',ProxSx3('SE1','E1_DIACTB') ,'E1_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SE2',ProxSx3('SE2','E2_DIACTB') ,'E2_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SE5',ProxSx3('SE5','E5_DIACTB') ,'E5_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SEH',ProxSx3('SEH','EH_DIACTB') ,'EH_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )

Aadd(aSX3,{'CT2',ProxSx3('CT2','CT2_DIACTB'),'CT2_DIACTB',"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[01,2],"","CVL",1,aSX3Copia[01,3]," "," "," "," ","R"," "," "," "," "," "," "," ","AlwaysFalse()"		  ," "," "," ","S"} )

If cPaisLoc <> "BRA"
	Aadd(aSX3,{'SEK',ProxSx3('SEK','EK_DIACTB') ,'EK_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
EndIf

Aadd(aSX3,{'SEL',ProxSx3('SEL','EL_DIACTB') ,'EL_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SET',ProxSx3('SET','ET_DIACTB') ,'ET_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SEU',ProxSx3('SEU','EU_DIACTB') ,'EU_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SF1',ProxSx3('SF1','F1_DIACTB') ,'F1_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SF2',ProxSx3('SF2','F2_DIACTB') ,'F2_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SN1',ProxSx3('SN1','N1_DIACTB') ,'N1_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SN3',ProxSx3('SN3','N3_DIACTB') ,'N3_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SN4',ProxSx3('SN4','N4_DIACTB') ,'N4_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SRC',ProxSx3('SRC','RC_DIACTB') ,'RC_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )
Aadd(aSX3,{'SRD',ProxSx3('SRC','RD_DIACTB') ,'RD_DIACTB' ,"C",02,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","IIF( FindFunction('VldCodSeq') , VldCodSeq() , .T. )",aSX3Copia[03,2],"IIF( FindFunction('CtbRDia') , CtbRDia() , '' )","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","IIF( FindFunction('CtbWDia') , CtbWDia() , .F. )"," "," "," ","S"} )


Aadd(aSX3,{'CT5',ProxSx3('CT5','CT5_DIACTB'),'CT5_DIACTB',"C",50,0,"Cod Diario  ","Cod Diario  ","Tax Rec. Cd.","Cod Diario Contabilidade","Cod Diario Contabilidad","Accounting Tax Rec. Code"," @!","Ctb080Form()",aSX3Copia[03,2],"","CVL",1,aSX3Copia[03,3]," "," "," "," ","R"," "," "," "," "," "," "," ","AlwaysTrue()"," "," "," ","S"} )


dbSelectArea("SX3")
dbSetOrder(2)

aSort(aSx3,,,{|x,y| x[1]+x[2] < y[1]+y[2]})
ProcRegua(Len(aSX3))

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		lGrava := SX3->(!dbSeek(aSX3[i,3]))
				lSX3	:= .T.
				If !(aSX3[i,1]$cAlias)
					cAlias += aSX3[i,1]+"/"
					If Ascan(aArqUpd,aSX3[i,1]) == 0
						aAdd(aArqUpd,aSX3[i,1])
					EndIf
				EndIf
			RecLock("SX3",lGrava)
				For j:=1 To Len(aSX3[i])		
					If FieldPos(aEstrut[j])>0
						FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
					EndIf
				Next j
				dbCommit()        
				MsUnLock()
			IncProc(STR0034) //"Atualizando Dicionario de Dados..."
	EndIf
Next i

If lSX3
	cTexto := STR0035+cAlias+CRLF //'Tabelas atualizadas : '
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ProxSX3  ³ Autor ³ --------------------- ³ Data ³ 23/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a próxima ordem disponivel no SX3 para o ALIAS     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxSX3(cAlias,cCpo)
Local aArea 	:= GetArea()
Local aAreaSX3 	:= SX3->(GetArea())
Local nOrdem	:= 0
Local nPosOrdem	:= 0

Static aOrdem	:= {}

Default cCpo	:= ""

IF !Empty(cCpo)
	SX3->(DbSetOrder(2))
	IF SX3->(MsSeek(cCpo))
		nOrdem := Val(RetAsc(SX3->X3_ORDEM,3,.F.))
	ENDIF
ENDIF

IF Empty(cCpo) .OR. nOrdem == 0

	IF (nPosOrdem := aScan(aOrdem, {|aLinha| aLinha[1] == cAlias})) == 0
	
		SX3->(dbSetOrder(1))
		SX3->(MsSeek(cAlias))
		WHILE SX3->(!EOF()) .AND. SX3->X3_ARQUIVO == cAlias
			nOrdem++
			SX3->(dbSkip())
		END	
		nOrdem++
		AADD(aOrdem,{cAlias,nOrdem})
	
	ELSE
    	aOrdem[nPosOrdem][2]++
		nOrdem := aOrdem[nPosOrdem][2]

    ENDIF

ENDIF

RestArea(aAreaSX3)
RestArea(aArea)
Return RetAsc(Str(nOrdem),2,.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ CTBDAtuSX6 ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBDAtuSX6()
//  X6_FIL   X6_VAR     X6_TIPO    X6_DESCRIC X6_DSCSPA  X6_DSCENG  X6_DESC1 X6_DSCSPA1 X6_DSCENG1
//  X6_DESC2 X6_DSCSPA2 X6_DSCENG2 X6_CONTEUD X6_CONTSPA X6_CONTENG X6_PROPRI

Local aSX6   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX6	 	:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''
Local lGrava	:= .T.
Local nTamFilial:= IIf( lFWCodFil, FWGETTAMFILIAL, 2 )

If (cPaisLoc == "BRA")
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}
Else
	aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}
EndIf


AADD(aSX6,{ SPACE(nTamFilial),"MV_SEGOFI" ,"C",;
			"Controle do diario 0-desabilita,1-continuo,"       ,"Controle do diario 0-desabilita,1-continuo,"       ,"Controle do diario 0-desabilita,1-continuo,"       ,;
			"2-mes,3-ano,4-periodo,5-configurado    "	    ,"2-mes,3-ano,4-periodo,5-configurado       "	     ,"2-mes,3-ano,4-periodo,5-configurado       "		  ,;
			"6- controle por tipo comprovante"	        ,"6- controle por tipo comprovante"         ,"6- controle por tipo comprovante"						  ,;
			"0","0","0",;
			"S"})
			
AADD(aSX6,{ SPACE(nTamFilial),"MV_CTBCRPI","C",;
			"Periodo inicial de acordo com o MV_SEGOFI  "		,"periodo inicial de acordo com o MV_SEGOFI  "		 ,"periodo inicial de acordo com o MV_SEGOFI  "       ,;
			"para o tipo 4-periodo                      "		,"para o tipo 4-periodo                      "		 ,"para o tipo 4-periodo                      "	  	  ,;
			""													,""													 ,""												  ,;
			"0101","0101","0101",;
			"S"})
AADD(aSX6,{ SPACE(nTamFilial),"MV_CTBCRPF","C",;
			"Periodo final   de acordo com o mv_segofi  "	 	,"periodo final   de acordo com o mv_segofi  "		 ,"periodo final   de acordo com o mv_segofi  "		  ,;
			"para o tipo 4-periodo                      "		,"para o tipo 4-periodo                      "		 ,"para o tipo 4-periodo                      "		  ,;
			""											        ,""											         ,""												  ,;
			"0101","0101","0101",;
			"S"})
			
AADD(aSX6,{ SPACE(nTamFilial),"MV_SQSUB01","C",;
			"Lançamentos padrão de Ingresso"	 	,"Lançamentos padrão de Ingresso"		 ,"Lançamentos padrão de Ingresso"		  ,;
			""		,""		 ,""		  ,;
			""											        ,""											         ,""												  ,;
			"500|501|502|563|565|575|576|581","500|501|502|563|565|575|576|581","500|501|502|563|565|575|576|581",;
			"S"})
AADD(aSX6,{ SPACE(nTamFilial),"MV_SQSUB02","C",;
			"Lançamentos padrão de Egresso"	 	,"Lançamentos padrão de Egresso"		 ,"Lançamentos padrão de Egresso"		  ,;
			"                      "		,"      "		 ,"                "		  ,;
			""											        ,""											         ,""												  ,;
			"510|513|514|560|561|562|564|570|571|590|591|597","510|513|514|560|561|562|564|570|571|590|591|597","510|513|514|560|561|562|564|570|571|590|591|597",;
			"S"})
AADD(aSX6,{ SPACE(nTamFilial),"MV_SQSUB03","C",;
			"Lançamentos padrão de Transpasso"	 	,"Lançamentos padrão de Transpasso","Lançamentos padrão de Transpasso" ,;
			""		,"       "		 ,"         "		  ,;
			""											        ,""											         ,""												  ,;
			"","","",;
			"S"})

AADD(aSX6,{ SPACE(nTamFilial),"MV_SEQCORR","C",;
			"Define se o tipo para controle de criacao dos corr","Define se o tipo para controle de criacao dos corr","Define se o tipo para controle de criacao dos corr" ,;
			"Elativos comprovantes contabeis sera unico ou nao,"		,"Elativos comprovantes contabeis sera unico ou nao,"		 ,"Elativos comprovantes contabeis sera unico ou nao,"		  ,;
			"Com quebra mensal/anual e se vincula com sublote. ","Com quebra mensal/anual e se vincula com sublote.","Com quebra mensal/anual e se vincula com sublote. ",;
			"1AN","1AN","1AN",;
			"S"})

dbSelectArea("SX6")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mantem o compartilhamento antigo caso a tabela já exista³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For i:= 1 to Len(aSX6)
	If SX6->(dbSeek(aSX6[i,1]+aSX6[i,2]))
		aSX6[i][13]	:= IIF(!Empty(SX6->X6_CONTEUD),SX6->X6_CONTEUD,aSX6[i][13])
		aSX6[i][14]	:= IIF(!Empty(SX6->X6_CONTSPA),SX6->X6_CONTSPA,aSX6[i][14])
		aSX6[i][15]	:= IIF(!Empty(SX6->X6_CONTENG),SX6->X6_CONTENG,aSX6[i][15])
	EndIf
Next i

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		lGrava:= !dbSeek(aSX6[i,1]+aSX6[i,2])
		lSX6	:= .T.
		If !(aSX6[i,2]$cAlias)
			cAlias += aSX6[i,2]+"/"
		EndIf
		RecLock("SX6",lGrava)
		For j:=1 To Len(aSX6[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
			EndIf
		Next j
		
		dbCommit()
		MsUnLock()
		IncProc(STR0037) // //"Atualizando Parametros..."
	EndIf
Next i

If lSX6
	cTexto := STR0038+cAlias+CRLF //'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ CTBDAtuSXB ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBDAtuSXB()
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM

Local aSXB   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local cAlias := ''
Local lSXB   := .F.

If (cPaisLoc == "BRA")
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Else
	aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
EndIf

// -------------------------------------------------------
aAdd(aSXB,{"CVL"   ,"1","01","DB","Codigo do diario    " ,"Codigo do diario    " ,"Codigo do diario    " 	,"CVL"})
aAdd(aSXB,{"CVL"   ,"2","01","01","Codigo"              	,"Codigo"             	,"Code"                		,""})
aAdd(aSXB,{"CVL"   ,"2","02","02","Descricao"           	,"Descricao"            ,"Descricao"              	,""})
aAdd(aSXB,{"CVL"   ,"4","01","01","Codigo"         		,"Codigo"   				,"Codigo"        				,"CVL_COD "})
aAdd(aSXB,{"CVL"   ,"4","01","02","Descricao "     	  	,"Descricao "      		,"Descricao "       			,"CVL_DESCR"})
aAdd(aSXB,{"CVL"   ,"4","02","03","Codigo"        			,"Codigo"   				,"Codigo"        				,"CVL_COD "})
aAdd(aSXB,{"CVL"   ,"4","02","04","Descricao "     	 	,"Descricao "      		,"Descricao "     		  ,"CVL_DESCR"})
aAdd(aSXB,{"CVL"   ,"5","01",""  ,""                   	 ,""                    ,""               	     ,"CVL->CVL_COD"})



ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(Padr(aSXB[i,1], Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			lSXB := .T.
			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			EndIf
			
			RecLock("SXB",.T.)
			
			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
			
			dbCommit()
			MsUnLock()
			IncProc(STR0042) // //"Atualizando Consultas Padroes..."
		EndIf
	EndIf
Next i

If lSXB
	cTexto := STR0043+cAlias+CRLF //'Consultas Padroes Atualizadas : '
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ CTBdAtuHlp ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBdAtuHlp()

Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpEsp	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adicionar aqui as tabelas atualizadas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cTexto	:= "CVL"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Help de campos         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Tabela CVL

aHelpPor :=	{"Código de Diario Inválido"}
aHelpEng :=	{"Código de Diario Inválido"}
aHelpEsp :=	{"Código de Diario Inválido"}

PutHelp("PNOCODDIA",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Os códigos 01/02/03/04/06/07/08/09 são","reservados para uso interno"}
aHelpEng :=	{"Os códigos 01/02/03/04/06/07/08/09 são","reservados para uso interno"}
aHelpEsp :=	{"Os códigos 01/02/03/04/06/07/08/09 são","reservados para uso interno"}

PutHelp("PRESCODDIA",aHelpPor,aHelpEng,aHelpEsp,.T.)


Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Função    ³ CTBOpenSM0 ³ Autor ³ Eduardo Nunes Cirqueira ³ Data ³ 16/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza abertura do SIGAMAT.EMP de forma exclusiva             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ATUALIZACAO SIGACTB                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBOpenSM0()

Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea(.T., , "SIGAMAT.EMP", "SM0", .T., .F.)
	If !Empty(Select("SM0"))
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep(500)
Next nLoop

If !lOpen
	Aviso( STR0001, STR0046 , {STR0047}, 2)		//"Atencao!"###"Nao foi possivel a abertura da tabela de empresas de forma exclusiva!"###"Finalizar"
EndIf

Return lOpen


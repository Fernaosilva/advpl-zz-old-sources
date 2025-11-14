#INCLUDE "DBTREE.CH"
#include "MSGRAPHI.CH"
#INCLUDE "TBICONN.CH"
#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"
#include "apvt100.ch"

#DEFINE POSPRODUTO  1
#DEFINE POSQTD      2
#DEFINE POSNOTA     4
#DEFINE POSSERIE    5
#DEFINE POSFORNECE  6
#DEFINE POSLOJA     7
#DEFINE POSLOCALI   9
#DEFINE POSLOCAL   10
#DEFINE POSOP      11
#DEFINE POSNUMSEQ  12

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUEST32  º Autor ³ Luis Alberto       º Data ³  05/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Transferencia para HFI por lote. Atraves dos parametros    º±±
±±º          ³ informados os sistema irah transferir todos os palets que  º±±
±±º          ³ se enquadrem nos parametros.Chamado xxxxxx Projeto HFI por º±±
±±º          ³ lote.  Chamado 278756                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Estoque                                                    º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alterado por³ Data   ³ Chamado|Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³30/08/13³278756  |Inclusao do parametro codigo ate        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³11/11/13³278756  |Alteracao nos parametros para considerar³±±
±±³            ³        ³        |um codigo e uma data.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³12/11/13³278756  |Inclusao de tela para que o usuario     ³±±
±±³            ³        ³        |possa selecionar as etiquetas a serem   ³±±
±±³            ³        ³        |enviadas para HFI.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³14/08/15³326447  |Correção do motivo e observacao.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC  ³01/10/15³330766  ³ Envia email quando etiqueta for trans- ³±±
±±³            ³        ³        ³ ferida para HFI                   	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³Alex Borges ³26/07/17³362811  ³ Protheus 12. Ajuste de Layoult.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUEST32()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local _cdesc1       := "Este programa tem como objetivo efetuar a transferencia para HFI"
Local _cdesc2       := "de todos os palets disponiveis que se enquadrem nos parametros "
Local _cdesc3       := "informados.        "
Local _cPict        := ""
Local _ctitulo      := "Transferencia HFI por lote "
Local _nLin         := 80
Local _cCabec1      := ""
Local _cCabec2      := ""
Local _aOrd         := {}
Private _cCabec     := ""
Private lEnd        := .F.
Private lAbortPrint := .F.
Private _CbTxt      := ""
Private _climite    := 132
Private _cTamanho   := "G"
Private _cnomeprog  := "ALUEST32" // Coloque aqui o nome do programa para impressao no cabecalho
Private _nTipo      := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private _cPerg      := "ALUEST32"
Private _cbtxt      := Space(10)
Private _cbcont     := 00
Private m_pag       := 01
Private _wnrel      := "ALUEST32" // Coloque aqui o nome do arquivo usado para impressao em disco
Private _cString    := "CB0"
Private _nOpca1	    := 0
Private _aOldArea   :=GetArea()
Private _nUsado	    := 0
Private aHeader	    := {}
Private aCols       := {}
Private _nItens     :=0
Private _lInverte	:= .F.
Private _cMarca     := Getmark()
Private aRotina     := {{"","",0,1},{"","",0,2},{"","",0,3},{"","",0,4},{"","",0,5},{"","",0,6},{"","",0,7}}
Private aSize  	    := MsAdvSize(,.F.,400)
Private aObjects    := { { 50, 25, .T., .F. } , { 250, 900, .T., .T. }}
Private aInfo       := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
Private aPosObj     := MsObjSize( aInfo, aObjects, .T. )
Private _aButton    := {}
Private _aCores     := {{'CB0_LOJACL = "  "', 'BR_AMARELO' }}
Private aCpoBrw     := {}
Private _nMarcadas  := 0

dbSelectArea("CB0")
dbSetOrder(1)

VerPerg()
pergunte(_cPerg,.F.)

Private _cCodMot   := MV_PAR07
Private _cObserv   := MV_PAR08
Private _apos        := {}
Private _aDados      := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

_wnrel := SetPrint(_cString,_cnomeprog,_cPerg,@_ctitulo,_cdesc1,_cdesc2,_cdesc3,.F.,_aOrd,.T.,_cTamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,_cString)

If nLastKey == 27
	Return
Endif

_nTipo := If(aReturn[4]==1,15,18)

//Alex Borges - 14/08/15 - Chamado 326447
_cCodMot   := MV_PAR07
_cObserv   := MV_PAR08

_cCabec := "Filial;Produto;Descricao;Etiqueta;Data Mov;Data Etiq;Linha;Turno;Hora;Qtde;Localização;Motivo;Observação;"

			//0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
			//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
_cCabec1 :=  "Filial Produto(CAB)    Descricao                                                    Etiqueta   Data Mov  Data Etiq  Linha Turno Hora          Qtde Localizacao Motivo Observacao"
//            xx     XXXXXXXXXXXXXXX xxxxxxxxxxxxxxXXXXXXXXXXXXXXXXXXXXXXXXXXxxxxxxxxxxxxxxxxxxxx XXXXXXXXXX 99/99/99  99/99/99   x     x     99:99 999,999.9999 xxxx        xxxxxx xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx 
_apos :=    {00,    07,             23,                                                          84,        95,      105,        116,  122,  128,  134,        147,        159,   166   }
//            1      2               3                                       4           5        6    7     8      9           10
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MONTA ARQUIVO DE TRABALHO ATRAVES DE QUERY                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MQUERYCB0()

//Alberto-12/11/13- Criacao de tela para o usuario selecionar as etiquetas
define msDialog _oDlg title 'HFI por Lote' from 00,00 to 480,980 pixel

TRBCB0->(DbGotop())
_oMark:=MsSelect():New("TRBCB0","CB0_LOJACL","",aCpoBrw,_lInverte,@_cMarca,{030, 005, 240, 490},,,,,_aCores)
_oMark:bMark:= {|| FECHMark(_cMarca)}
_oMark:oBrowse:bAllMark := {||RdMarkAll("TRBCB0", _oMark, _cMarca,"CB0_LOJACL")}
_oMark:oBrowse:lhasMark = .T.
_oMark:oBrowse:lCanAllmark := .F.

_nOpca1    := 0

ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar(_oDlg,{||iif(VldTela(),(_nOpca1:=1,_oDlg:End()),_oDlg:refresh())},{||(_nOpca1:=2, _oDlg:End())},,_aButton)

If _nOpca1 == 1 // Se confirmado o processamento
	RptStatus({|| RunReport(_cCabec1,_cCabec2,_ctitulo,_nLin) },_ctitulo)
Endif

If SELECT("TRBCB0")<>0
	TRBCB0->(dbclosearea())
EndIf
RestArea(_aOldArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  05/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(_cCabec1,_cCabec2,_ctitulo,_nLin)

Local nOrdem,_cQuery
Local _cEti      := space(10)
Local _cAlmoxHFI := GetNewPar("MV_ALMOHFI","98")
Local _cTmpLocal := padr(GetNewPar("MV_LOCATMP","T01"),15)
Local _cHFILocal := padr(GetNewPar("MV_LOCAHFI","T98"),15)
Local _lDistOk   := .T.
Local _cAlmoxAnt := ""
Local _cLocalAnt := ""
Local _nH
Local _lTransf   := .F.
Local _cFlagME   := GetMv("CE_FLAGME") //Alberto 14/06/11 - Projeto controle mat.embalagem(parametro que identifica se a rotina sera utilizada na filial)
Local lEnvEmHFI  := GetNewPar("CE_ENVEHFI",.F.) //Felipe - 01/10/15 - Chamado 330766 - Envio de email HFI habilitado/desabilitado
Local cEmailHFI  := Alltrim(GetNewPar("CE_EMLHFI",""))   //Felipe - 01/10/15 - Chamado 330766 - Email que recebera aviso de HFI

PRIVATE aEtiqueta := {}
Private lMsErroAuto := .f.
Private _lDistribuido:= .t.
Private _aAux := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

TRBCB0->(dbgotop())
While !TRBCB0->(EOF())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lAbortPrint
		@_nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If _nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(_ctitulo,_cCabec1,_cCabec2,_cnomeprog,_cTamanho,_nTipo)
		_nLin := 08
	Endif

	if  TRBCB0->CB0_LOJACL = '  '
		TRBCB0->(dbskip())
		Loop
	Endif
    	
	//Valida etiqueta
	_cEti      := TRBCB0->CB0_CODETI
	aEtiqueta := CBRetEti(_cEti,"01")
	_cObs := " "	

	If Empty(aEtiqueta)
		ALERT("Etiqueta invalida. "+_cEti)
	    _cObs :="Etiqueta invalida"
		_cDesc := GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+TRBCB0->CB0_CODPRO,1,"")
		@_nLin,_apos[1] PSAY TRBCB0->CB0_FILIAL
		@_nLin,_apos[2] PSAY TRBCB0->CB0_CODPRO
		@_nLin,_apos[3] PSAY SUBSTR(_cDesc,1,50)
		@_nLin,_apos[4] PSAY _cEti
		@_nLin,_apos[5] PSAY U_RetData()
		@_nLin,_apos[6] PSAY TRBCB0->CB0_DTNASC
		@_nLin,_apos[7] PSAY TRBCB0->CB0_CLINHA
		@_nLin,_apos[8] PSAY TRBCB0->CB0_CTURNO
		@_nLin,_apos[9] PSAY TRBCB0->CB0_CRWHOR
		@_nLin,_apos[10] PSAY TRBCB0->CB0_QTDE PICTURE  "@E 999,999.9999"
		@_nLin,_apos[11] PSAY TRBCB0->CB0_LOCALI
		@_nLin,_apos[12] PSAY _cCodMot	
		@_nLin,_apos[13] PSAY _cObs

		_nLin := _nLin + 1 // Avanca a linha de impressao
	
		aadd(_aDados,{TRBCB0->CB0_FILIAL,;
		TRBCB0->CB0_CODPRO,;
		_cDesc,;
		_cEti,;
		U_RetData(),;
		TRBCBO->CB0_DTNASC,;
		TRBCB0->CB0_CLINHA,;
		TRBCB0->CB0_CTURNO,;
		TRBCB0->CB0_CRWHOR,;
		TRBCB0->CB0_QTDE,;
		TRBCB0->CB0_LOCALI,;
		_cCodMot,;
		_cObs})


		TRBCB0->(dbskip())
		Loop
	EndIf
	
//	If !U_CRCArea('HFI',_cEti)
//		Dbskip()
//		Loop
//	EndIf
	
	Begin Transaction
	If ! VldApont()
	    _cObs :="Falha no apontamento"
		_cDesc := GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+TRBCB0->CB0_CODPRO,1,"")
		@_nLin,_apos[1] PSAY TRBCB0->CB0_FILIAL
		@_nLin,_apos[2] PSAY TRBCB0->CB0_CODPRO
		@_nLin,_apos[3] PSAY SUBSTR(_cDesc,1,50)
		@_nLin,_apos[4] PSAY _cEti
		@_nLin,_apos[5] PSAY U_RetData()
		@_nLin,_apos[6] PSAY TRBCB0->CB0_DTNASC
		@_nLin,_apos[7] PSAY TRBCB0->CB0_CLINHA
		@_nLin,_apos[8] PSAY TRBCB0->CB0_CTURNO
		@_nLin,_apos[9] PSAY TRBCB0->CB0_CRWHOR
		@_nLin,_apos[10] PSAY TRBCB0->CB0_QTDE PICTURE  "@E 999,999.9999"
		@_nLin,_apos[11] PSAY TRBCB0->CB0_LOCALI
		@_nLin,_apos[12] PSAY _cCodMot
		@_nLin,_apos[13] PSAY _cObs
	
		_nLin := _nLin + 1 // Avanca a linha de impressao
	
		aadd(_aDados,{TRBCB0->CB0_FILIAL,;
		TRBCB0->CB0_CODPRO,;
		_cDesc,;
		_cEti,;
		U_RetData(),;
		TRBCBO->CB0_DTNASC,;
		TRBCB0->CB0_CLINHA,;
		TRBCB0->CB0_CTURNO,;
		TRBCB0->CB0_CRWHOR,;
		TRBCB0->CB0_QTDE,;
		TRBCB0->CB0_LOCALI,;
		_cCodMot,;
		_cObs})

		DisarmTransaction()
		Break
	EndIf
	
	aEtiqueta[POSNUMSEQ] := CB0->CB0_NUMSEQ
	
	_lDistribuido := !Empty(alltrim(aEtiqueta[POSLOCALI]))
	
	_cAlmoxAnt := aEtiqueta[POSLOCAL]
	_cLocalAnt := aEtiqueta[POSLOCALI]
	
	// Se a etiqueta ja foi distribuida, transfere do endereco atual para o HFI
	// Se a etiqueta nao foi distribuida, transfere para o endereco TMP  e depois para para o HFI
	// Verifica se o pallet foi transferido apos ter sido produzido e enderecado...
	If _lDistribuido
		//*** Transferencia para o HFI
		If !U_CRCTra(aEtiqueta,_cAlmoxAnt,_cLocalAnt,_cAlmoxHFI,_cHFILocal,,_cEti)
			ALERT("Falha no processo de transferencia.")
		    _cObs :="Falha no processo de transferencia."
			_cDesc := GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+TRBCB0->CB0_CODPRO,1,"")
			@_nLin,_apos[1] PSAY TRBCB0->CB0_FILIAL
			@_nLin,_apos[2] PSAY TRBCB0->CB0_CODPRO
			@_nLin,_apos[3] PSAY SUBSTR(_cDesc,1,50)
			@_nLin,_apos[4] PSAY _cEti
			@_nLin,_apos[5] PSAY U_RetData()
			@_nLin,_apos[6] PSAY TRBCB0->CB0_DTNASC
			@_nLin,_apos[7] PSAY TRBCB0->CB0_CLINHA
			@_nLin,_apos[8] PSAY TRBCB0->CB0_CTURNO
			@_nLin,_apos[9] PSAY TRBCB0->CB0_CRWHOR
			@_nLin,_apos[10] PSAY TRBCB0->CB0_QTDE PICTURE  "@E 999,999.9999"
			@_nLin,_apos[11] PSAY TRBCB0->CB0_LOCALI
			@_nLin,_apos[12] PSAY _cCodMot
			@_nLin,_apos[13] PSAY _cObs
	
			_nLin := _nLin + 1 // Avanca a linha de impressao
	
			aadd(_aDados,{TRBCB0->CB0_FILIAL,;
			TRBCB0->CB0_CODPRO,;
			_cDesc,;
			_cEti,;
			U_RetData(),;
			TRBCB0->CB0_DTNASC,;
			TRBCB0->CB0_CLINHA,;
			TRBCB0->CB0_CTURNO,;
			TRBCB0->CB0_CRWHOR,;
			TRBCB0->CB0_QTDE,;
			TRBCB0->CB0_LOCALI,;
			_cCodMot,;
			_cObs})

			DisarmTransaction()
			Break
		Else
			//Alberto 14/06/11 - Projeto controle material de embalagem
			If _cFlagME ="S"
				//1=Nao se aplica;2=Entrada Crown;3=Entrada Crown Saida Cliente;4=Saida Crown Entrada Cliente;5=Saida Crown
				_cCodCli:= SUBSTR(GetMv("CE_CODEMP"),1,6)
				_cLojCli:= SUBSTR(GetMv("CE_CODEMP"),7,2)
				Dbselectarea("PBZ")
				Dbsetorder(1)
				Dbseek(xfilial("PBZ")+CB0->CB0_A_TPEM)
				U_EST18I("PBW",0,3,"SD3","S",PBZ->PBZ_A_PAL," ",SD3->D3_DOC,_cCodCli,_cLojCli,1,"2","HFI "+CB0->CB0_CODETI)
				U_EST18I("PBW",0,3,"SD3","E",PBZ->PBZ_A_PAL," ",SD3->D3_DOC,_cCodCli,_cLojCli,1,"1","HFI "+CB0->CB0_CODETI)
				_nQtdPapel:=Int(CB0->CB0_QTDE/0.389)+1
				U_EST18I("PBW",0,3,"SD3","S",PBZ->PBZ_A_FOL," ",SD3->D3_DOC,_cCodCli,_cLojCli,_nQtdPapel,"2","HFI "+CB0->CB0_CODETI)
				U_EST18I("PBW",0,3,"SD3","E",PBZ->PBZ_A_FOL," ",SD3->D3_DOC,_cCodCli,_cLojCli,_nQtdPapel,"1","HFI "+CB0->CB0_CODETI)
				U_EST18I("PBW",0,3,"SD3","S",PBZ->PBZ_A_QUA," ",SD3->D3_DOC,_cCodCli,_cLojCli,1,"2","HFI "+CB0->CB0_CODETI)
				U_EST18I("PBW",0,3,"SD3","E",PBZ->PBZ_A_QUA," ",SD3->D3_DOC,_cCodCli,_cLojCli,1,"1","HFI "+CB0->CB0_CODETI)
			Endif
		EndIf
	Else
		// Distribuicao area temporaria
		If !U_CRCDistr(_cAlmoxAnt,_cTmpLocal,_cEti)
			ALERT("Falha no processo de distribuicao temporaria")
		    _cObs :="Falha no processo de distribuicao temporaria"
			_cDesc := GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+TRBCB0->CB0_CODPRO,1,"")
			@_nLin,_apos[1] PSAY TRBCB0->CB0_FILIAL
			@_nLin,_apos[2] PSAY TRBCB0->CB0_CODPRO
			@_nLin,_apos[3] PSAY SUBSTR(_cDesc,1,50)
			@_nLin,_apos[4] PSAY _cEti
			@_nLin,_apos[5] PSAY U_RetData()
			@_nLin,_apos[6] PSAY TRBCB0->CB0_DTNASC
			@_nLin,_apos[7] PSAY TRBCB0->CB0_CLINHA
			@_nLin,_apos[8] PSAY TRBCB0->CB0_CTURNO
			@_nLin,_apos[9] PSAY TRBCB0->CB0_CRWHOR
			@_nLin,_apos[10] PSAY TRBCB0->CB0_QTDE PICTURE  "@E 999,999.9999"
			@_nLin,_apos[11] PSAY TRBCB0->CB0_LOCALI
			@_nLin,_apos[12] PSAY _cCodMot
			@_nLin,_apos[13] PSAY _cObs
	
			_nLin := _nLin + 1 // Avanca a linha de impressao
	
			aadd(_aDados,{TRBCB0->CB0_FILIAL,;
			TRBCB0->CB0_CODPRO,;
			_cDesc,;
			_cEti,;
			U_RetData(),;
			TRBCB0->CB0_DTNASC,;
			TRBCB0->CB0_CLINHA,;
			TRBCB0->CB0_CTURNO,;
			TRBCB0->CB0_CRWHOR,;
			TRBCB0->CB0_QTDE,;
			TRBCB0->CB0_LOCALI,;
			_cCodMot,;
			_cObs})
			DisarmTransaction()
			Break
		EndIF
		// Transferencia para o HFI
		If !U_CRCTra(aEtiqueta,_cAlmoxAnt,_cTmpLocal,_cAlmoxHFI,_cHFILocal,,_cEti)
			ALERT("Falha no processo de transferencia.")
		    _cObs :="Falha no processo de transferencia."
			_cDesc := GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+TRBCB0->CB0_CODPRO,1,"")
			@_nLin,_apos[1] PSAY TRBCB0->CB0_FILIAL
			@_nLin,_apos[2] PSAY TRBCB0->CB0_CODPRO
			@_nLin,_apos[3] PSAY SUBSTR(_cDesc,1,50)
			@_nLin,_apos[4] PSAY _cEti
			@_nLin,_apos[5] PSAY U_RetData()
			@_nLin,_apos[6] PSAY TRBCB0->CB0_DTNASC
			@_nLin,_apos[7] PSAY TRBCB0->CB0_CLINHA
			@_nLin,_apos[8] PSAY TRBCB0->CB0_CTURNO
			@_nLin,_apos[9] PSAY TRBCB0->CB0_CRWHOR
			@_nLin,_apos[10] PSAY TRBCB0->CB0_QTDE PICTURE  "@E 999,999.9999"
			@_nLin,_apos[11] PSAY TRBCB0->CB0_LOCALI
			@_nLin,_apos[12] PSAY _cCodMot
			@_nLin,_apos[13] PSAY _cObs
	
			_nLin := _nLin + 1 // Avanca a linha de impressao
	
			aadd(_aDados,{TRBCB0->CB0_FILIAL,;
			TRBCB0->CB0_CODPRO,;
			_cDesc,;
			_cEti,;
			U_RetData(),;
			TRBCB0->CB0_DTNASC,;
			TRBCB0->CB0_CLINHA,;
			TRBCB0->CB0_CTURNO,;
			TRBCB0->CB0_CRWHOR,;
			TRBCB0->CB0_QTDE,;
			TRBCB0->CB0_LOCALI,;
			_cCodMot,;
			_cObs})
			DisarmTransaction()
			Break
		EndIf
	Endif
	
	dbSelectArea("CB0")
	If _cEti # CB0_CODETI
		DbSeek(xFilial("CB0")+_cEti)
	EndIf
	
	RecLock('CB0',.F.)
	CB0_CCAREA := "H"
	MsUnLock()
	
	M->PA2_CODETI := _cEti
	M->PA2_CODMOT := _cCodMot
	M->PA2_OBS    := _cObserv
	
	U_CRCGrPA2("ENTRADAHFI")
	
	dbSelectArea("TRBCB0")
	
	_cDesc := GetAdvFVal("SB1","B1_DESC",XFILIAL("SB1")+TRBCB0->CB0_CODPRO,1,"")
	
	@_nLin,_apos[1] PSAY TRBCB0->CB0_FILIAL
	@_nLin,_apos[2] PSAY TRBCB0->CB0_CODPRO
	@_nLin,_apos[3] PSAY SUBSTR(_cDesc,1,50)
	@_nLin,_apos[4] PSAY _cEti
	@_nLin,_apos[5] PSAY U_RetData()
	@_nLin,_apos[6] PSAY TRBCB0->CB0_DTNASC
	@_nLin,_apos[7] PSAY TRBCB0->CB0_CLINHA
	@_nLin,_apos[8] PSAY TRBCB0->CB0_CTURNO
	@_nLin,_apos[9] PSAY TRBCB0->CB0_CRWHOR
	@_nLin,_apos[10] PSAY TRBCB0->CB0_QTDE PICTURE  "@E 999,999.9999"
	@_nLin,_apos[11] PSAY _cLocalAnt
	@_nLin,_apos[12] PSAY _cCodMot
	@_nLin,_apos[13] PSAY _cObserv
	
	_nLin := _nLin + 1 // Avanca a linha de impressao
	
	aadd(_aDados,{TRBCB0->CB0_FILIAL,;
	TRBCB0->CB0_CODPRO,;
	_cDesc,;
	_cEti,;
	U_RetData(),;
	TRBCB0->CB0_DTNASC,;
	TRBCB0->CB0_CLINHA,;
	TRBCB0->CB0_CTURNO,;
	TRBCB0->CB0_CRWHOR,;
	TRBCB0->CB0_QTDE,;
	_cLocalAnt,;
	_cCodMot,;
	_cObserv})
	
	
	End Transaction
	
	dbCommitAll()
	
	If lMsErroAuto
		cFileLog := ""
		cPath := ""
		
		AutoGrLog("INICIANDO O LOG")
		AutoGrLog("---------------")
		AutoGrLog("Etiqueta...........: "+_cEti)
		AutoGrLog("Localizacao........: "+_cLocalAnt)
		AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
		AutoGrLog("DATA...............: "+Dtoc(MsDate()))
		AutoGrLog("HORA...............: "+Time())
		AutoGrLog("PRODUTO............: "+SD1->D1_COD)
		AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
		AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
		AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
		AutoGrLog("VERSÃO.............: "+GetVersao())
		AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
		AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
		AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
		AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
		AutoGrLog("USUÁRIO............: "+SubStr(cUsuario,7,15))
		
		cFileLog := NomeAutoLog()
		
		If cFileLog <> ""
			MostraErro(cPath,cFileLog)
		Endif
	EndIf
	
	
	TRBCB0->(dbskip())
	
End

dbSelectArea("TRBCB0")
TRBCB0->(dbclosearea())

//Felipe - 01/10/15 - Chamado 330766 - Se habilitado, envia email 
If lEnvEmHFI .AND. !Empty(cEmailHFI)
	MONTAEML( _aDados , Alltrim(MV_PAR07) , Alltrim(MV_PAR08) , Alltrim(cUserName) , cEmailHFI ) 
EndIf

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(_wnrel)
Endif

MS_FLUSH()

If len(_aDados) > 0
	Processa( { || ProcExQ(_aDados,_cCabec,1) } )
	
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±ÍÍ±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MQueryCB0 ºAutor  ³Luis Alberto        º Data ³  05/07/13     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta query do Arquivo CB0                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MQueryCB0()

Local _cQuery := " "

If SELECT("TRBCB0") <> 0
	TRBCB0->(dbCloseArea())
EndIf

//Alberto - 30/08/13-Inclusao parametro codigo ate
_cQuery := " SELECT CB0_LOJACL,CB0_FILIAL,CB0_CODETI,CB0_CODPRO,CB0_QTDE,CB0_LOCALI,CB0_LOCAL,CB0_DTNASC,CB0_CLINHA,CB0_CTURNO,CB0_CRWHOR "
_cQuery += "   FROM "   +RETSQLNAME('CB0')+" CB0
_cQuery += " WHERE CB0_FILIAL='"+xFilial("CB0")+"'"
_cQuery += "   AND  CB0_CODPRO = '" + mv_par01 + "'  "
_cQuery += "   AND  CB0_LOCALI  NOT IN ('HFI','RETR','RETRABALHO','SSSS') "
_cQuery += "   AND  CB0_NFSAI  = ' ' "
_cQuery += "   AND  CB0_CCAREA NOT IN('R','S','H') "
_cQuery += "   AND  CB0_DTNASC BETWEEN '" + Dtos(mv_par02) + "' AND '" + Dtos(mv_par02) + "' "
_cQuery += "   AND  CB0_CLINHA BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
_cQuery += "   AND  CB0_CRWHOR BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
_cQuery += "   AND  CB0.D_E_L_E_T_<>'*' "
_cQuery += " ORDER BY CB0_CODETI"

memowrite("ALUEST32.SQL",_cQuery)

_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "TRBTEMP", .T., .T.)
// Acerta os tipos dos campos
TcSetField("TRBTEMP","CB0_DTNASC","D",8,0)
//TcSetField("TRBF2","F2_PBRUTO" ,"N",20,2)

// array contendo a formatação dos campos que serão vistos na markbrowse
aCpoBrw := {{ "CB0_LOJACL"     ,, " "         , "@!"					},;
{ "CB0_FILIAL" ,, "Filial"   , "@!"				},;
{ "CB0_CODETI" ,, "Etiqueta"   , "@!"				},;
{ "CB0_CODPRO" ,, "Produto"   , "@!"					},;
{ "CB0_QTDE"   ,, "Qtde"      , "@E 9,999,999.99"      			},;
{ "CB0_LOCALI" ,, "Rua"	     , "@!"					},;
{ "CB0_LOCAL"  ,, "Local"	 , "@!"					},;
{ "CB0_DTNASC" ,, "Data"		 , " "					},;
{ "CB0_CLINHA"  ,, "Linha"    , "@!"					},;
{ "CB0_CTURNO"  ,, "Turno"	 , "@!"	},;
{ "CB0_CRWHOR" ,, "Hora"		, "@!"		}}

// array contendo os campos que serão vistos na markbrowse
aArqBrw := {{ "CB0_LOJACL"     ,"C", 02, 00},;
{ "CB0_FILIAL"    ,"C", 02, 00},;
{ "CB0_CODETI"    ,"C", 10, 00},;
{ "CB0_CODPRO"    ,"C", 15, 00},;
{ "CB0_QTDE"      ,"N", 12, 4},;
{ "CB0_LOCALI"    ,"C", 15, 00},;
{ "CB0_LOCAL"     ,"C", 02, 00},;
{ "CB0_DTNASC"    ,"D", 08, 00},;
{ "CB0_CLINHA"     ,"C", 01, 00},;
{ "CB0_CTURNO"     ,"C", 01, 01},;
{ "CB0_CRWHOR"    ,"C", 05, 02}}

cArqBrw := CriaTrab(aArqBrw,.t.)
dbUseArea(.T., ,cArqBrw, 'TRBCB0', .T., .F.)

// Grava os campos selecionados no arquivo de trabalho
dbSelectArea("TRBTEMP")
dbGoTop()
_aCpo := {"CB0_LOJACL","CB0_FILIAL","CB0_CODETI","CB0_CODPRO","CB0_QTDE","CB0_LOCALI","CB0_LOCAL","CB0_DTNASC","CB0_CLINHA","CB0_CTURNO","CB0_CRWHOR"}
While ! Eof()
	RecLock("TRBCB0",.T.)
	TRBCB0->CB0_LOJACL	:= "  "
	TRBCB0->CB0_FILIAL	:= TRBTEMP->CB0_FILIAL
	TRBCB0->CB0_CODETI 	:= TRBTEMP->CB0_CODETI
	TRBCB0->CB0_CODPRO	:= TRBTEMP->CB0_CODPRO
	TRBCB0->CB0_QTDE	:= TRBTEMP->CB0_QTDE
	TRBCB0->CB0_LOCALI	:= TRBTEMP->CB0_LOCALI
	TRBCB0->CB0_LOCAL	:= TRBTEMP->CB0_LOCAL
	TRBCB0->CB0_DTNASC  := TRBTEMP->CB0_DTNASC
	TRBCB0->CB0_CLINHA	:= TRBTEMP->CB0_CLINHA
	TRBCB0->CB0_CTURNO	:= TRBTEMP->CB0_CTURNO
	TRBCB0->CB0_CRWHOR	:= TRBTEMP->CB0_CRWHOR
	MsUnlock()
	dbSelectArea("TRBTEMP")
	dbSkip()
Enddo

// Fecha a query
dbCloseArea()


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³    ProcExQ³ Autor ³ Luis Alberto         ³ Data ³ 05-07-2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Processa a exportacao da planilha de trabalho para o Excel.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcExQ(_aDados,_cCabec,_nOpcao)

LOCAL _cDirDocs   := MsDocPath()

Local _cArquivo := alltrim(MV_PAR09)
Local _cPath		:= AllTrim(GetTempPath())

Local _cFileName := Alltrim(MV_PAR09)
Local _cDirPad	 := ""

Local _oExcelApp
Local _nHandle
Local _cCrLf 	:= Chr(13) + Chr(10)
Local _nX
Local _aCont
Local _nCabec

ProcRegua(Len(_aDados)+2)

_cArquivo := cGetFile(_cDirPad, "Selecione o diretório para salvar o arquivo EXCEL...",,,,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE)

_cArquivo += _cFileName

_nHandle := MsfCreate(_cArquivo+".CSV",0)

If _nHandle > 0
	
	// Grava o cabecalho do arquivo
	IncProc("Aguarde! Gerando arquivo de integração com Excel...") //
	//	aEval(_aCabec, {|e, nX| fWrite(nHandle, e[1] + If(nX < Len(_aCabec), ";", "") ) } )
	
	fWrite(_nHandle,_cCabec)
	fWrite(_nHandle, _cCrLf ) // Pula linha
	
	For _nX := 1 to Len(_aDados)
		
		fWrite(_nHandle, Transform(_aDados[_nX,1],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,2],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,3],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,4],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,5],"@D") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,6],"@D") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,7],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,8],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,9],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nx,10],"@E 999,999,999.9999") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,11],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,12],"@!") + ";" )
		fWrite(_nHandle, Transform(_aDados[_nX,13],"@!") + ";" )
		
		fWrite(_nHandle, _cCrLf ) // Pula linha
		
	Next
	
	IncProc("Aguarde! Abrindo o arquivo...") //
	
	fClose(_nHandle)
	
	alert("Gerada Planilha em " + _cArquivo)
	
	If ! ApOleClient( 'MsExcel' )
		MsgAlert('Falha ao Abrir Excel') //
		Return
	EndIf
	
	_oExcelApp := MsExcel():New()
	_oExcelApp:WorkBooks:Open( _cArquivo+".CSV" ) // Abre uma planilha
	_oExcelApp:SetVisible(.T.)
Else
	MsgAlert( "Falha na criação do arquivo excel" ) //
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ESTVLDMO ³ Autor ³                       ³ Data ³ 05/08/13   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida Motivo                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Crown                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER Function ESTVldMo(_cCodMot)

If Empty(_cCodMot)
	return .f.
EndIf

If ALLTRIM(_cCodMot) == 'PA'
	ALERT("Codigo nao pode ser utilizado. Entrar em contato com depto qualidade")
	Return .f.
EndIf

If ! ExistCpo('SX5','44'+_cCodMot,1,"Codigo nao encontrado na tabela 44")
	return .f.
Endif

Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VldApont ³ Autor ³                       ³ Data ³ 05/08/13   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida apontamento / transferencia                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe       ³08/06/06³      ³ Atualiza o SC2->C2_APNA com qtde do real ³±±
±±³              ³        ³      ³ do pallet que esta sendo transferido     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldApont()

Local aMATA250 := {}
Local _cDoc
Local _aArea:= GetArea('SD3')
Local _nH

Private lMSErroAuto := .F.

If ! Empty(CB0->CB0_NUMSEQ)
	Return .t.
EndIf

SD3->(DbOrderNickName("D3ETIQ"))
If SD3->(DbSeek(xFilial('SD3')+CB0->CB0_CODETI))
	RecLock("CB0",.f.)
	CB0->CB0_NUMSEQ := SD3->D3_NUMSEQ
	MsUnlock()
	RestArea(aArea)
	Return .t.
EndIf

If SC2->(DbSeek(xFilial('SC2')+CB0->CB0_OP))
	_cUM := SC2->C2_UM
Endif

_nH := u_SemD3Lock()
_cDoc := u_ProxDoc()

aMata250      :={{"D3_TM"     ,CB0->CB0_TM		, NIL},;
{"D3_COD"    ,CB0->CB0_CODPRO	, NIL},;
{"D3_UM"     ,_cUM     		, NIL},;
{"D3_OP"     ,CB0->CB0_OP		, NIL},;
{"D3_LOCAL"  ,CB0->CB0_LOCAL	, NIL},;
{"D3_CLINHA" ,CB0->CB0_CLINHA	, NIL},;
{"D3_CTURNO" ,CB0->CB0_CTURNO	, NIL},;
{"D3_EMISSAO",CB0->CB0_DTNASC	, NIL},;
{"D3_DOC"    ,_cDoc 			, NIL},;
{"D3_QUANT"  ,CB0->CB0_QTDE  	, NIL},;
{"D3_ETIQ"   ,CB0->CB0_CODETI	, NIL},;
{"D3_HORA"   ,CB0->CB0_CRWHOR	, NIL},; //Incluido por Marion em 09/02/09 - Projeto Aruma
{"D3_CRWSEQ" ,CB0->CB0_CRWSEQ	, NIL}}

MSExecAuto({|x|MATA250(x)},aMata250)

If lMsErroAuto
	u_SemD3UnLock(_nH)
	conout(replicate("-",80))
	conout("E R R O")
	conout("Falha no apontamento da producao")
	conout("Data: "+dtoc(ddataBase))
	conout("Hora: "+Time())
	conout("Verifique o arquivo AUTOERRO.LOG")
	conout(replicate("-",80))
	Aviso("ERRO","Falha no apontamento da producao, verifique o arquivo AUTOERRO.LOG para maiores detalhes.",{"OK"})
	Return .F.
Else
	dbSelectArea("SC2")
	If SC2->(DbSeek(xFilial('SC2')+CB0->CB0_OP))  //Alberto - 06/12/10- Posiciona a OP para atualizar o registro correto.
		If RecLock("SC2",.F.)
			SC2->C2_APNA := SC2->C2_APNA - CB0->CB0_QTDE
			msUnLock()
		EndIf
	Endif
	
	DbSelectArea("SD3")
	DbSetOrder(2)
	DbSeek(xFilial("SD3") + _cDoc)
	
	While SD3->(! Eof() .and. xFilial('SD3')+_cDoc == D3_FILIAL+D3_DOC)
		If SD3->D3_CF=='PR0'
			RecLock("CB0",.f.)
			CB0->CB0_NUMSEQ := SD3->D3_NUMSEQ
			MsUnlock()
		EndIf
		SD3->(DbSkip())
	Enddo
	
	u_SemD3UnLock(_nH)
EndIf

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ValidHora³ Autor ³                       ³ Data ³ 05/08/13   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida hora                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

user Function ESTVLDHR(_hora)
If SUBSTR(_hora,1,2) > "23" .OR. SUBSTR(_hora,1,2) < "00"
	Alert ("Hora Invalida!!")
	Return .F.
ElseIf SUBSTR(_hora,4,2) > "59" .OR. SUBSTR(_hora,4,2) < "00"
	Alert ("Hora Invalida!!")
	Return .F.
Else
	Return(.t.)
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³Verperg    ³ Autor ³ Luis Alberto         ³ Data ³ 05-07-2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Monta pergunta no SX1                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function VerPerg()

// cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3, cGrpSxg,cPyme,;
// cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4, cDef05,cDefSpa5,cDefEng5
PutSx1(_cPerg,"01","Produto de(CAB)    ?","","","mv_ch1","C",15,0,0,"G","NaoVazio()","SB1","","","mv_par01","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"02","Data               ?","","","mv_ch3","D",08,0,0,"G","NaoVazio()","","","","mv_par02","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"03","Linha de           ?","","","mv_ch5","C",1,0,0,"G","","PBH","",,"mv_par03","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"04","Linha ate          ?","","","mv_ch6","C",1,0,0,"G","","PBH","",,"mv_par04","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"05","Hora de            ?","","","mv_ch7","C",5,0,0,"G","u_ESTVLDHR(mv_par05)",""	,"",,"mv_par05","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"06","Hora ate           ?","","","mv_ch8","C",5,0,0,"G","u_ESTVLDHR(mv_par06)",""	,"",,"mv_par06","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"07","Motivo             ?","","","mv_ch9","C",6,0,0,"G","U_ESTVLDMO(mv_par07)","44","",,"mv_par07","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"08","Observacao         ?","","","mv_cha","C",20,0,0,"G","NaoVazio()","","",,"mv_par08","","","","","","","","","","","","","","","","",{"",""},{},{})
PutSx1(_cPerg,"09","Nome Arquivo Excel ?","","","mv_chb","C",20,0,0,"G","NaoVazio()",""	,"",,"mv_par09","","","","","","","","","","","","","","","","",{"",""},{},{})

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldTela   ºAutor  ³Luis Alberto        º Data ³  12/11/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida a tela toda na Transferencia de FECHueta            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function VldTela()
local _lRet := .T.

TRBCB0->(dbgotop())
_nItens:=0
While !TRBCB0->(EOF())
	If !Empty(TRBCB0->CB0_LOJACL)
		_nItens++
	Endif
	TRBCB0->(dbskip())
	
Enddo
If  _nItens<=0
	MsgStop("Não há itens marcados!!","ATENÇÃO!!!")
	_lRet:=.f.
EndIf

If _lRet
	If MsgYesNo("CONFIRMA "+ALLTRIM(STR(_nItens))+" itens selecionados","AVISO")
	ELSE
		_lRet:=.F.
	ENDIF
	
Endif
return(_lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FECHMark  ºAutor  ³Luis Alberto        º Data ³  12/11/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca ou desmarca as FECHuetas de selecao                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FECHMark(_cMarca)

// Desmarca o registro ja marcado

If !Empty(TRBCB0->CB0_LOJACL)
	_lMarcart:=.f.
	_nItens++
	IsMark("CB0_LOJACL",_cMarca,_lInverte)
	
Else
	_lMarcart:=.t.
	_nItens--
Endif

Return( .F. )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ MONTAEML ³ Autor ³ Felipe Geraldo        ³ Data ³ 01.10.15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envia email quando pallet eh enviado para HFI			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MONTAEML( _aEtiqs , _cCodMoti , _cObservac , _cUsuario , _cDestina )

Local _aAreaAnt := GetArea()
Local _cEOL     := CHR(13)+CHR(10)	 
Local _cHoraHFI	:= Time()
Local _cMensag  := ""
Local _dDataHFI	:= Date()

_cMensag := "As etiquetas abaixo foram transferidas para HFI por Lote pelo usuário " + _cUsuario + " em " + DtoC(_dDataHFI) + ": <br><br>"
For _nI:=1 to Len(_aEtiqs)
	_cMensag += _aDados[_nI,4] + "<br>"
Next
_cMensag += "<br>"
_cMensag += "Planta: <br>"
_cMensag += Alltrim(SM0->M0_FILIAL) + "<br><br>"
_cMensag += "Motivo: <br>"
_cMensag += _cCodMoti + "<br><br>"
_cMensag += "Observação: <br>"
_cMensag += _cObservac + "<br><br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
_cMensag += "Data: " + DtoC(_dDataHFI) + " Hora: " + _cHoraHFI + _cEOL + "<br>"
_cMensag += "Mensagem gerada automaticamente pelo Gerenciador de Mensagens do Protheus <br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
	
U_EnviaEml( _cDestina , "" , "Pallets Transfeirdos para HFI por Lote" , _cMensag , "" , .T. )

RestArea(_aAreaAnt)

Return
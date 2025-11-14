#include "kaplsxs.ch"
#include "protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKAPLSXS   บAutor  ณRonaldo Ricardo     บFecha ณ  02-10-2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa para atualizar arquivos SX's do cliente, apos sua บฑฑ
ฑฑบ          ณ execucao sera chamado o programa KRESDBF para refazer os   บฑฑ
ฑฑบ          ณ arquivos do diretorio DADOSADV.							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
FUNCTION KAPLSXS()

PRIVATE _oDlg, _oFont, _oBmp, _oObj, _oConfirma, _oMtr1, _oMtr2, _oMsg, _oFim

PRIVATE _cEmp   := "XXXXXX"
PRIVATE _cMsg   := OemToAnsi(STR0001) // "Processando: "
PRIVATE _nMtr1  := 0
PRIVATE _nMtr2  := 0
PRIVATE _aEmp   := {}
PRIVATE _aOpc   := {""}

PRIVATE _oSim   := LoadBitmap(GetResources(), "LBTIK")
PRIVATE _oNao   := LoadBitmap(GetResources(), "LBNO")

Private _cMens := "", _oMens
Private _aArqs := {}
Private _aCDX
Private _lOk   := .F.
Private _aAlias := {}

//Arquivos SX's que sao verificados pela rotina
//Estrutura - Arquivo, Descricao, Indice
AADD(_aArqs,{"SX1.DBF",STR0002,"X1_GRUPO+X1_ORDEM"})		               //"Perguntas"
AADD(_aArqs,{"SX2.DBF",STR0003,"X2_CHAVE"})		                        //"Arquivos"
//AADD(_aArqs,{"SX3.DBF",STR0004,"X3_ARQUIVO+X3_ORDEM"})	               //"Estrutura"
AADD(_aArqs,{"SX3.DBF",STR0004,"X3_CAMPO"})		                        //"Estrutura"
AADD(_aArqs,{"SX5.DBF",STR0005,"X5_FILIAL+X5_TABELA+X5_CHAVE"})		   //"Tabelas"
AADD(_aArqs,{"SX6.DBF",STR0006,"X6_FIL+X6_VAR"})		                  //"Parametros"
AADD(_aArqs,{"SX7.DBF",STR0007,"X7_CAMPO+X7_SEQUENC"})		            //"Gatilhos"
AADD(_aArqs,{"SXB.DBF",STR0008,"XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA"})		//"Consultas"
AADD(_aArqs,{"SIX.DBF",STR0009,"INDICE+ORDEM"})		                     //"Indices"

Set Delete ON

// Verifica as empresas disponiveis
DBUSEAREA(.T.,,"SIGAMAT.EMP","SM0")
DBSETINDEX("SIGAMAT.IND")
DBGOTOP()
WHILE !EOF()
	IF FILE("SX2"+SM0->M0_CODIGO+"0.DBF")
		IF SM0->M0_CODIGO != _cEmp
			AADD(_aEmp,{SM0->M0_NOME,SM0->M0_CODIGO})
			AADD(_aOpc,SM0->M0_NOME)
			_cEmp := SM0->M0_CODIGO
		ENDIF
	ENDIF
	DBSKIP()
ENDDO
DBCLOSEAREA()

// Monta a janela
DEFINE FONT _oFont NAME "Arial" SIZE 0,-12 BOLD
DEFINE DIALOG _oDlg FROM 000,000 TO 500,500 TITLE OemToAnsi(STR0010) PIXEL	//"Atualizador de arquivos SX's"

@ 000,000 BITMAP _oBmp RESNAME "PROJETOAP" OF _oDlg SIZE 070,500 NOBORDER WHEN .F. PIXEL

@ 190,055 SAY _oMsg VAR _cMsg              SIZE 180,007 OF _oDlg PIXEL FONT _oFont

@ 001,055 To 030,240 OF _oDlg PIXEL 

@ 004,059 SAY _oObj VAR OemToAnsi(STR0011) SIZE 180,007 OF _oDlg PIXEL FONT _oFont	//"Este programa efetua a aplicacao de alteracoes nos"
@ 012,059 SAY _oObj VAR OemToAnsi(STR0012) SIZE 180,007 OF _oDlg PIXEL FONT _oFont	//"arquivos de configuracao do diretorio SIGAADV."
@ 020,059 SAY _oObj VAR OemToAnsi(STR0013) SIZE 180,007 OF _oDlg PIXEL FONT _oFont	//"A alteracao sera efetuada em todas as empresas."

@ 032,055 SAY _oObj VAR OemToAnsi(STR0014) SIZE 080,007 OF _oDlg PIXEL FONT _oFont	//"Operacao"
@ 040,055 Get _oMens VAR _cMens MultiLine ReadOnly Size 185,120 Of _oDlg PIXEL 

@ 200,055 METER _oMtr1 VAR _nMtr1 TOTAL 100 SIZE 185,007 OF _oDlg PIXEL
@ 210,055 METER _oMtr2 VAR _nMtr2 TOTAL 100 SIZE 185,007 OF _oDlg PIXEL

DEFINE SBUTTON _oConfirma FROM 230,185 TYPE 1 ENABLE OF _oDlg PIXEL ACTION KProcessa()
DEFINE SBUTTON _oFim      FROM 230,215 TYPE 2 ENABLE OF _oDlg PIXEL ACTION _oDlg:END()

_oMsg:Disable()
_oMtr1:Disable()
_oMtr2:Disable()
_oConfirma:Enable()

ACTIVATE DIALOG _oDlg CENTERED ON INIT KLogin()

If _lOk
	KRESDBF(,,.F.)
EndIf

RETURN NIL      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKProcessa()บAutor  ณFabio Fongaro      บFecha ณ  10-02-2003 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua o processamento da atualizacao das bases de dados   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KProcessa()

LOCAL _nTotArq  := 0
LOCAL _nCont    := 0
LOCAL _nAux     := 0
LOCAL cArqCopy  := ""
LOCAL cArqBK    := ""
Local _nX , _nI


If !MsgYesNo(STR0015)	//"Confirma atualizacao ?"
	Return NIL
EndIf

_lOk   := .T.

// Habilita os objetos da tela
_oMsg:Enable()
_oMtr1:Enable()
_oMtr2:Enable()
_oConfirma:Disable()
_oFim:Disable()
_cMens := ""
_oMens:Refresh()

// Qtde de registros que serao lidos
_nTotArq := Len(_aArqs)

// Inicia os objetos de regua
_nMtr1 := 0
_oMtr1:Set(_nMtr1)
_oMtr1:Refresh()

_nMtr2 := 0
_oMtr2:Set(_nMtr2)
_oMtr2:Refresh()

For _nI := 1 To Len(_aEmp)
	
	_cMens := _cMens + STR0016 + _aEmp[_nI,2] + " - " + _aEmp[_nI,1]	//"Atualizando Empresa : "
	_oMens:Refresh()
	
	For _nX := 1 to Len(_aArqs)
		
		If File(_aArqs[_nX,1])

			cArqCopy  := Left(_aArqs[_nX,1],3)+_aEmp[_nI,2]+"0.DBF"
			cArqBK    := Left(_aArqs[_nX,1],3)+_aEmp[_nI,2]+"0.BKP"	

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCaso estiver usando o SINDEX em vez SIX, adapta para considera-loณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If _aArqs[_nX,1] == "SIX.DBF" .And. !File(cArqCopy)

				cArqCopy := "SINDEX.DBF"
				cArqBK   := "SINDEX.BKP"
				
			EndIf

			_cMens := _cMens +CHR(13)+CHR(10)+STR0018+cArqCopy+STR0019+cArqBK	
			//"Efetuando copia do arquivo : "  ### " para "				

			_oMens:Refresh()				
				
			//Efetua copia do arquivo SX			
			__CopyFile(cArqCopy,cArqBK)

			_cMens := _cMens +CHR(13)+CHR(10)+STR0020+_aArqs[_nX,1]+" - "+_aArqs[_nX,2]	//"Verificando arquivo : "
			_oMens:Refresh()
			
			_nAux ++
			_cMsg := OemToAnsi(STR0001)+Left(_aArqs[_nX,1],3)	//"Processando: "
			_oMsg:Refresh()
			
			_nMtr1 := ROUND((_nAux/_nTotArq)*100,0)
			_oMtr1:Set(_nMtr1)
			_oMtr1:Refresh()
			
			KProcArq(_aEmp[_nI,2],_aArqs[_nX,1],_aArqs[_nX,3])
			
		EndIf
		
	Next _nX

	_cMens := _cMens + CHR(13) +CHR(10)	
	_cMens := _cMens + CHR(13) +CHR(10)		
	_oMens:Refresh()	
	
Next _nI

// Finaliza a regua de processamento
_nMtr1 := 100
_oMtr1:Set(_nMtr1)
_oMtr1:Refresh()

MsgInfo(OemToAnsi(STR0021),OemToAnsi(STR0000))		//"Operacao concluida"	### "Atencao!"

_aCDX := Directory("*.CDX")

KInicio()

RETURN NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKInicio   บAutor  ณFabio Fongaro       บFecha ณ  10-02-2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Restaura o dialogo como tela inicial                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KInicio()

Local _nCDX
Local _nArq

//Apaga arquivos de indice
For _nCDX := 1 To Len(_aCDX)
	Ferase(_aCDX[_nCDX,1])
Next _nCDX

//Renomeia arquivos
For _nArq := 1 To Len(_aArqs)
	If File(_aArqs[_nArq,1])
		FRename(_aArqs[_nArq,1],Left(_aArqs[_nArq,1],3)+".OLD")	
		Ferase(_aArqs[_nArq,1])
	EndIf
Next _nArq

_cMsg   := OemToAnsi(STR0001) // "Processando: "
_nMtr1  := 0
_nMtr2  := 0

_oMtr1:Set(_nMtr1)
_oMtr2:Set(_nMtr2)

_oMtr1:Disable()
_oMtr2:Disable()
_oMsg:Disable()
_oConfirma:Enable()
_oFim:Enable()

_oMtr1:Refresh()
_oMtr2:Refresh()
_oMsg:Refresh()
_oMens:Refresh()

RETURN NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKLogin    บAutor  ณ Fabio Fongaro      บFecha ณ  10-02-2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de validacao para entrar na rotina						  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KLogin()
Local cSenhaLoja := "" 

If ljGetsenha("", @cSenhaLoja)
	__Ap5NoMv(.T.)
  	PswOrder(3)
	lPswSeek := PswSeek(cSenhaLoja)
	If ( lPswSeek .And. PswRet()[1][1] <> "000000" ) .Or. !lPswSeek   // Administrador
		MsgAlert(OemToAnsi(STR0025)) // "Usuario/senha nao autorizado"
		_oDlg:End()	
	Endif 
	__Ap5NoMv(.F.)
ELSE
	MsgAlert(OemToAnsi(STR0026)) // "Este programa foi fechado pelo usuario"
	_oDlg:End()		
Endif

RETURN NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKProcArq  บAutor  ณ Ronaldo Ricardo    บFecha ณ  10-02-2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza a regua 02 quando esta fazendo o APPEND FROM      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบDescricao ณ Vanderlei Piasse - 08/04/2004                              บฑฑ
ฑฑบ          ณ Correcao da atualizacao do sx3 para pesquisar pelo         บฑฑ
ฑฑบ          ณ x3_campo antes de atualizar para nao gerar registro        บฑฑ
ฑฑบ          ณ duplicado.                                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KProcArq(_cEmpresa,_cSXS,_cChave)

Local _cArq    := "", _cNomArq := ""
Local _nLidos  := 0,_nTam := 0
Local _cOrdem  := ""
Local _cAlias  := ""
Local _cNewOrd
Local cSX2Path := ""
Local cSX2Arq  := ""
Local _nCont


If _cSXS == "SIX.DBF" .And. !File(Left(_cSXS,3)+_aEmp[_nI,2]+"0.DBF")
	_cNomArq := "SINDEX"
	_cArq    := "SINDEX.DBF"
Else
	_cNomArq := Left(_cSXS,at(".",_cSXS)-1)+_cEmpresa+"0"
	_cArq    := Left(_cSXS,at(".",_cSXS)-1)+_cEmpresa+"0.DBF"
EndIf

// Limpa a regua de contagem
_nMtr2 := 0
_oMtr2:Set(_nMtr2)
_oMtr2:Refresh()

// Abre o arquivo que foi enviado para atualizar a base de dados
dbUseArea(.T.,,_cSXS,"SX")
_nTam := RecCount()
dbGoTop()

//Abre o arquivo SX atual do cliente
Ferase(_cNomArq+".CDX")
dbUseArea(.T.,,_cNomArq,"ATUSX")
If !File(_cNomArq+".CDX")
	Index On &_cChave To &_cNomArq
	//Cria o 2.o indice apenas quando for sx3.
	If Alltrim(_cNomArq) == "SX3"+_cEmpresa+"0"
		Index On X3_ARQUIVO+X3_ORDEM TAG "SX3"+_cEmpresa+"2" To &_cNomArq
	Endif
Endif

dbSetIndex(_cNomArq)
dbSetOrder(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณQuando se tratar de atualizacao do SX2, o conteudo do campo X2_PATCH sera gravado com o conteudo ณ
//ณdo campo X2_PATCH da tabela original da empresa que se esta trabalhando, considerando para tanto,ณ
//ณ a tabela SA1 como referencia de pesquisa.                                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If "SX2"$_cSXS .And. dbSeek("SA1")
	cSX2Path := X2_PATH
EndIf

dbSelectArea("SX")
dbGoTop()

While !Eof()
	
	_nLidos++
	
	dbSelectArea("ATUSX")
	If !dbSeek(&("SX"+"->"+"("+_cChave+")"))
		
		// Caso seja SX3, procura pelo campo, se nao encontrar obtem a ultima ordem e grava.
		If Alltrim(_cNomArq) == "SX3"+_cEmpresa+"0"
			_cAlias := SX->X3_ARQUIVO
			dbSetOrder(2)
			If dbSeek(_cAlias)
				While !Eof() .and. (X3_ARQUIVO == _cAlias)
					_cOrdem := X3_ORDEM
					dbSkip()
				Enddo
				_cNewOrd := Soma1(_cOrdem)
				dbSetOrder(1)
			Endif
		Endif
		
		// Cria o registro em branco
		dbAppend()
		
	EndIf
	
	Rlock()
	
	// Verifica qual fcount e o menor, porque podem existir diferencas nas bases de dados
	// dependendo das datas de instalacao e da versao do CD
	dbSelectArea("SX")
	_nFCount := Fcount()
	dbSelectArea("ATUSX")
	_nFCount := Iif( Fcount()>_nFCount,_nFCount,Fcount())
	
	For _nCont  := 1 To _nFCount
		_cCampo  := Fieldname(_nCont)
		_nPosOrg := SX->(Fieldpos(_cCampo))
		_nPosDes := Fieldpos(_cCampo)
		
		If Alltrim(Upper(_cCampo)) <> "X2_DELET"
			// Atualiza a ordem somente quando for um novo registro.
			If Alltrim(_cNomArq) == "SX3"+_cEmpresa+"0" .and. Alltrim(Upper(_cCampo)) == "X3_ORDEM"
				If !Empty(_cNewOrd)
					ATUSX->X3_ORDEM := _cNewOrd
					_cNewOrd := ""
				Endif
			Else
				If Alltrim(Upper(_cCampo)) == "X2_PATH"
					Fieldput( _nPosDes , cSX2Path )
				ElseIf Alltrim(Upper(_cCampo)) == "X2_ARQUIVO"

					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณQuando se tratar de atualizacao do campo X2_ARQUIVO, o nome da tabela a ser gravada deveraณ
					//ณconsiderar como parte do nome, o codigo da empresa atual.                                 ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					cSX2Arq := &("SX"+"->"+"("+_cChave+")")+_cEmpresa+"0"
					
					Fieldput( _nPosDes , cSX2Arq )
					
				Else	
					Fieldput( _nPosDes , SX->(Fieldget(_nPosOrg)) )
				EndIf	
			Endif
		EndIf
		
	Next _nCont
	
	// Libera o registro
	dbUnlock()
	
	// Atualiza o controle da regua
	_nMtr2 := Round((_nLidos/_nTam)*100,0)
	_oMtr2:Set(_nMtr2)
	_oMtr2:Refresh()
	
	dbSelectArea("SX")
	dbSkip()
	
End

DbSelectArea("SX")
DBCLOSEAREA()
DbSelectArea("ATUSX")
DBCLOSEAREA()

Return NIL

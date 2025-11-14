#include "tbiconn.ch"
#include "rwmake.ch"
#include "fileio.ch"
#include "kexa554.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA554   บAutor  ณMarcelo L. Hruschka บ Data ณ  21/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a exportacao dos arquivos configurados e envia por   บฑฑ
ฑฑบ          ณpor email.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXJ554   บAutor  ณMarcelo L. Hruschka บ Data ณ  21/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a exportacao via job dos arquivos configurados e en- บฑฑ
ฑฑบ          ณvia por email.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXJ554()

Private _lJob    := .T.

_aRet := RetEmpJob()

If Len(_aRet) <= 0
	_cEmpresa := "01"
	_cFilial  := "01"
Else
	_cEmpresa := _aRet[1]
	_cFilial  := _aRet[2]
	
	If Empty(_cEmpresa) .OR. Empty(_cFilial)
		_cEmpresa := "01"
		_cFilial  := "01"
	Endif
Endif

PREPARE ENVIRONMENT EMPRESA _cEmpresa FILIAL _cFilial TABLES "PD8"

KConOut(STR0001)	//"--> EXP: Processos inicializados"
    
KJobConnect("KEXA554a()")
	//KEXA554a()

KConOut(STR0002)	//"--> EXP: Processos finalizados"

RESET ENVIRONMENT

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA554   บAutor  ณMarcelo L. Hruschka บ Data ณ  21/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a exportacao via tela dos arquivos configurados e en-บฑฑ
ฑฑบ          ณvia por email.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXA554()

Private aExpTudo := {}
Private aExpAlt  := {}

If MsgYesNo(OemToAnsi(STR0003))		//"Confirma a exportacao dos arquivos?"
	KEXA554a()
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA554A  บAutor  ณMarcelo L. Hruschka บ Data ณ  21/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de exportacao dos arquivos.						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXA554a()

Private _aTable  := {}
Private _lMsgJob := .F.

aExpTudo := {}
aExpAlt  := {}

If Type("_lJob") <> "U"
	If _lJob
		_lMsgJob := .T.
	Endif
Endif

If _lMsgJob
	KConOut(STR0005)	//"--> EXP: Abrindo tabelas... aguarde..."
Endif

KCheckPDC()      // verifica se o PDC esta criado.
KLimpaShared()     // limpa diretorio \ENVIAR\SHARED
ProcPDC() 		   // Exportando Filiais

// Finaliza exportacao
If _lMsgJob
	KConOut(STR0042)	//"--> EXP: Exportacao finalizada..."
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณkMoveArq  บAutor  ณMarcelo L. Hruschka บ Data ณ  10/07/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMove arquivo para uma outra pasta, verificando a existencia บฑฑ
ฑฑบ          ณe renomeando arquivo mais antigo.                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function kMoveArq(_cArq,_cPasta)
      
Local _nX      

MontaDir(_cPasta)

_cRet := ""
_nPos := 0

For _nX := 1 to Len(_cArq)
	If Substr(_cArq,_nX,1) == "\"
		_nPos := _nX+1
	Endif
Next

_cTmp := AllTrim(Substr(_cArq,_nPos,Len(_cArq)))

// Verifica se o arquivo ja existe na pasta nova
// se existir, muda a extensao do arquivo a ser movido
_cExt := "001"
_cNew := _cPasta + Left(_cTmp,Len(_cTmp)-3) + _cExt
While File(_cNew)
	_cExt := Soma1(_cExt)
	_cNew := _cPasta+Left(_cTmp,Len(_cTmp)-3)+_cExt
End

// Assim que for definido para qual nome sera movido, efetua a mudanca...
__CopyFile(_cArq,_cNew)

If !"SHARED"$_cArq .AND. File(_cNew)
	Ferase(_cArq)
	_cRet := _cNew
Endif

// Retorna o nome do arquivo, juntamente com a pasta para onde foi movido
Return(_cRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA554   บAutor  ณMarcelo L. Hruschka บ Data ณ  21/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a exportacao via job dos arquivos configurados e en- บฑฑ
ฑฑบ          ณvia por email.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function RetEmpJob()

Local _cEmpresa := ""
Local _cFilial  := ""
Local _aRet     := {}

Private cArqTab := ""

_cEmpresa := GetPvProfString( "ONSTART", "Empresa" , "" , GetAdv97() )
_cFilial  := GetPvProfString( "ONSTART", "Filial"  , "" , GetAdv97() )

If Empty(_cEmpresa); _cEmpresa := "99"; Endif
If Empty(_cFilial); _cFilial := "01"; Endif

AADD(_aRet,_cEmpresa)
AADD(_aRet,_cFilial)

Return(_aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKExpFilialบAutor  ณSergio Morilo       บ Data ณ  22/01/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera o pacote de arquivos de uma filial selecionada atraves บฑฑ
ฑฑบ          ณdo PDC configurado.                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑณ                         ATUALIZACOES SOFRIDAS                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAnalista    ณ Data   ณ BOPS ณ           Motivo da Alteracao            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFabio Fonga-ณ28.06.05ณ083670ณSe o parametro MV_KDIR554 estiver preenchiณฑฑ
ฑฑณro          ณ        ณ      ณdo, a exportacao KRMS nao devera gerar o  ณฑฑ
ฑฑณ            ณ        ณ      ณenvio por email, devera copiar o conteudo ณฑฑ
ฑฑณ            ณ        ณ      ณdo arquivo MZP ou TR<n> qdo nao consegue  ณฑฑ
ฑฑณ            ณ        ณ      ณcompactar para a pasta indicada no param. ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDanilo Calilณ31.01.06ณ092015ณTenta realizar n (conforme o parametro    ณฑฑ
ฑฑณ            ณ        ณ      ณMV_KMTDIAL)  conexoes para envio de e-mailณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function KExpFilial(_cFilial)
Local _aArqExp    := {}
Local _aAreaSM0   := SM0->(GetArea())
Local aRegDel     := {}  // array com os registros deletados de exportacao
Local aIndex      := {}
Local bWhile
Local _cHora      := Substr(TIME(),1,5)
Local _cKDir554   := KAjustaDir(GetNewPar("MV_KDIR554",""))
Local _cNomFil    := ""
Local _cSX2Filtro := SX2->(DbFilter())
Local _cPreSX6
Local _cFilSX6    := ""
Local _cDirProt   := GetSrvProfString("RootPath","")
Local _cSufixo    := ""
Local _cTmp       := ""
Local _cDirExp
Local _dData      := IIF(_cHora>="00:00".AND._cHora<="06:00",DATE()-1,DATE())
Local _lExpSX6    := .F.
Local lGerado     := .F.
Local lShared     := .F.
Local nArqExp
Local _nI

// Compacta movimento
Local _xArqZip  := ""
Local _xArqZip2 := ""
Local _aArqZip  := {}
Local _aArqExc  := {}
Local _cArqExp  := ""   // Variavel com arquivos para compactar (somente separado com espaco)
Local _cArqEnv  := ""   // Variavel com arquivos para enviar via email (separacao por virgula)

// Envia e-mail para kodak com o arquivo zipado em anexo
Local aAttach   := ""
Local cEmail    := PDC->PDC_EMAIL  //GetNewPar("MV_MAILDES","")
Local cAccount  := GetNewPar("MV_RELACNT","")
Local cPass     := GetNewPar("MV_RELPSW","")
Local cServer   := GetNewPar("MV_SERVER","")
Local cFrom     := GetNewPar("MV_MAILORI","")
Local cAssunto  := "KDK-001 - " + OemToAnsi(STR0045) + DTOC(_dData) + "(" + Alltrim(PDC->PDC_NOMFIL) + ")"		//"Atualizacoes - "
Local cMensagem := ""
Local cEmailCc  := GetNewPar("MV_KMCC","")
Local cEmailBcc := GetNewPar("MV_KMBCC","")
Local _cParametros := ""
Local lRet      := .F.

Local nTenta   := GetNewPar("MV_KMTDIAL",5) // Usar o mesmo numero de tentativas de conexao dial-up para o reenvio
Local _nC  , _nJ   , _nX , _nA , _nE

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCaso o conteudo do parametro estiver em branco,ณ
//ณpreenche com 1 (para uma tentativa de conexao).ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

nTenta   := If(nTenta<1,1,nTenta) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se parametro MV_KDIR554 habilitado, nao precisa ler/receber ณ
//ณe-mails - Ignorar informacoes                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Empty(_cKDir554)

	If Empty(cEmail)	
	     _cParametros += "PDC->PDC_EMAIL" 	+ Chr(13) 
	Endif
	
	If Empty(cAccount)	
	     _cParametros += "MV_RELACNT" 		+ Chr(13) 
	Endif
	
	If Empty(cPass)		
		 _cParametros += "MV_RELPSW" 		+ Chr(13) 
	Endif
	
	If Empty(cServer)	
		 _cParametros += "MV_SERVER" 		+ Chr(13) 
	Endif
	
	If Empty(cFrom)		
		 _cParametros += "MV_MAILORI" 		+ Chr(13) 
	Endif

	If !Empty(_cParametros)
		If _lMsgJob
			KConOut(STR0033)	//"--> EXP: ERRO: parametros para envio de e-mail nao estao configurados"
			KConOut(STR0048)	// "--> Nenhuma tabela foi exportada"
		Else
			AVISO(STR0009,OemToAnsi(STR0034) + CHR(13) + CHR(13) + _cParametros,{"OK"})
			//"ERRO" ### "Parametros para envio de e-mail nao estao configurados"
		Endif  
	
		Return .F.
	Endif
EndIf

_aTable   := {}
_cDirProt := Left(_cDirProt,Len(_cDirProt)-1)

DbSelectArea("PD8")
PD8->(DbGoTop())
_cPreSX6 := PD8->PD8_PREFIX

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGera array com as tabelas a serem exportadasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While !PD8->(Eof())
	If PD8->PD8_LEXP == "S" .AND. PD8->PD8_FILEXP == _cFilial
		For _nI := 1 to Len(Alltrim(PD8->PD8_TABELA))
			If Substr(PD8->PD8_TABELA,_nI,1) $ ", "
				If !Empty(_cTmp)
					
					lShared := Iif(Posicione("SX2",1,_cTmp,"X2_MODO") == "C",.T.,.F.)
					
					AADD(_aTable,{_cTmp,PD8->PD8_PREFIX,PD8->PD8_FILEXP,PD8->PD8_EXPTOT,lShared})
					
					// matriz _aTable:
					//   _cTmp: Alias
					//   PD8->PD8_PREFIX: prefixo do arquivo a gerar (LJ)
					//   PD8->PD8_FILEXP: filial para a exportacao dos dados (esse dado fara parte do nome do arq gerado)
					//   PD8->PD8_EXPTOT: exporta todos os registros
					//   True/False: se true indica que eh arquivo compartilhado (pasta \ENVIAR\SHARED); se nao, exclusivo.
					//
					// Sergio Morilo, 22/01/04.
					//
				Endif
				_cTmp := ""
			Else
				_cTmp += Substr(PD8->PD8_TABELA,_nI,1)
			Endif
		Next
		If !Empty(_cTmp)
    		lShared := Iif(Posicione("SX2",1,_cTmp,"X2_MODO") == "C",.T.,.F.)
			AADD(_aTable,{_cTmp,PD8->PD8_PREFIX,PD8->PD8_FILEXP,PD8->PD8_EXPTOT,lShared})
		Endif
		
		_cTmp := ""
		
		For _nI := 1 to Len(Alltrim(PD8->PD8_INDICE))
			If Substr(PD8->PD8_INDICE,_nI,1) $ ", "
				If !Empty(_cTmp)
					AADD(aIndex, _cTmp)
				Endif
				_cTmp := ""
			Else
				_cTmp += Substr(PD8->PD8_INDICE,_nI,1)
			Endif
		Next
		If !Empty(_cTmp)
			AADD(aIndex, _cTmp)
		Endif
		
		_cTmp := ""
	Endif
	
	PD8->(DbSkip())
End        

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSolicitacao da Kodak (Humberto) que avise ao cliente   ณ
//ณantes de realizar a exportacao caso ja existam arquivosณ
//ณque foram exportados no mesmo dia.                     ณ
//ณ                                                       ณ
//ณIsto evita a exportacao de arquivos vazios             ณ
//ณ                                                       ณ
//ณ22/03/2005 - Fabio Fongaro                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !_lMsgJob // Somente se nao for Job
   If KJaExp(_dData,_aTable)
      IF !MsgYesNo(OemToAnsi(STR0050)+DTOC(_dData)+OemToAnsi(STR0051)) // "Ja foram exportados dados para o dia " // ". Deseja realmente continuar com a exporta็ใo?"
         Return .F.
      EndIf
   EndIf
EndIf

If !_lMsgJob
	ProcRegua(Len(_aTable)+4)
Else
	KConOut(STR0006)	//"--> EXP: Iniciando a exportacao..."
Endif

// Verifica se o diretorio \ENVIAR existe
MONTADIR("\ENVIAR\")
MONTADIR("\ENVIAR\SHARED\")

SET(11,"OFF") // SET DELETED OFF

// Inicia a exportacao das tabelas
For _nI := 1 to Len(_aTable)
	
	_cAlias  := _aTable[_nI,1]
	_cSufixo := SM0->M0_CODIGO + _aTable[_nI,3] + StrZero(Day(_dData),2)
	
	If _aTable[_nI,5]   // eh arquivo compartilhado
		_cDirExp := "\ENVIAR\SHARED\"
	Else
		_cDirExp := "\ENVIAR\"
	EndIf
	
	// Verifica se e' exportacao do SX6
	If _cAlias == "SX6"
		_lExpSX6 := .T.
		_cPreSX6 := _aTable[_nI,2]
		_cFilSX6 := _aTable[_nI,3]
		Loop
	Endif
	
	// Posiciona no SX2
	DbSelectArea("SX2")
	Set Filter to
	DbSetOrder(1)
	If !MsSeek(_cAlias)
		If _lMsgJob
			KConOut(STR0007 + _cAlias + STR0008)
			//"--> EXP: ERRO: tabela " ### " nao foi encontrada no SX2"
		Else
			AVISO(STR0009,OemtoAnsi(STR0010) + _cAlias + OemtoAnsi(STR0011),{"OK"})
			//"ERRO" ### "Tabela " ### " nao foi encontrada no SX2"
			IncProc()
		Endif
		
		Loop
	Endif
	
	If !_lMsgJob
		IncProc(_cAlias + " - " + AllTrim(SX2->X2_NOME))
	Endif
	
	// Abre a tabela compartilhada
	_lAbrAlias := .F.
	If _lMsgJob
		ChkFile(_cAlias,.F.)
		_lAbrAlias := .T.
	Endif
	
	If Select(_cAlias) <= 0
		ChkFile(_cAlias,.F.)
	EndIf
	
	If Select(_cAlias) <= 0
		If _lMsgJob
			KConOut(STR0012 + _cAlias)	//"--> EXP: ERRO: problemas com a abertura da tabela "
		Else
			AVISO(STR0009,OemtOansi(STR0013) + _cAlias,{"OK"})
			//"ERRO" ### "Problemas com a abertura da tabela "
		Endif
		
		Loop
	Endif             
	
	// Se a tabela nao tiver registros, pula para proxima
	DbSelectArea(_cAlias)
	DbGoTop()
	If Eof()
	   Loop
	EndIf
	
	// Pega a estrutura do Arquivo
	_aEstruArq := DbStruct()
	
	// Verifica se tabela tem os campos MSEXP e MSIMP
	_lMsExp := _lMsImp := .F.
	For _nC := 1 To Len(_aEstruArq)
		If "MSEXP" $ AllTrim(_aEstruArq[_nC,1])
			_lMsExp := .T.
		Endif
		If "MSIMP" $ AllTrim(_aEstruArq[_nC,1])
			_lMsImp := .T.
		Endif
	Next
	
	If !_lMsImp .OR. !_lMsExp
		If _lMsgJob
			KConOut(STR0014 + _cAlias + STR0015)
			//"--> EXP: ERRO: tabela " ###  " nao possui os campos MSEXP e MSIMP"
		Else
			AVISO(STR0009,OemtoAnsi(STR0010) + _cAlias + OemtoAnsi(STR0015),{"OK"})
			//"ERRO" ### "Tabela " ### " nao possui os campos MSEXP e MSIMP"
		Endif
		Loop
	Endif
	
	// Se passar por todas as consistencias, inicia a exportacao da tabela
	If _lMsgJob
		KConOut(STR0016 + _cAlias + " - " + SX2->X2_NOME)	//"--> EXP: Analizando tabela "
	Endif
	
	// gera o nome da tabela de exportacao
	_cArqTrb := _cDirExp + Substr(_cAlias,2,2) + _cSufixo + "." + IIF(Left(_cAlias,1)=="P","TRE","TRF")
	
	If File(_cArqTrb) .AND. !_aTable[_nI,5]     // se existir o arquivo e for exclusivo remove.
		Ferase(_cArqTrb)
	Endif
	
	lGerado := .f.
	
	If _aTable[_nI,5] // Tratamento para tabelas compartilhada
		
		If ( nArqExp :=aScan(Iif(_aTable[_nI,4] == "S",aExpTudo,aExpAlt),{|x| x[1] == _cAlias})) == 0
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณGera o arquivo caso ainda nao tenha sido gerado e atualiza o array correspondente ณ
			//ณao tipo de exportacao. Todos ou somente alterados.                                ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			
			Aadd(Iif(_aTable[_nI,4] == "S",aExpTudo,aExpAlt),{_cAlias,_cArqTrb})
			
		Else
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCopia o arquivo gerado para a nova filial conforme o tipo de exportacao. ณ
			//ณTodos ou somente alterados. 												ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			
			If _aTable[_nI,4] == "S"
				
				If _CopyFile(aExpTudo[nArqExp,2],_cArqTrb)
					AADD(_aArqExp,{_cAlias,_aTable[_nI,2],_cArqTrb})
				EndIf
				
			Else
				
				If _CopyFile(aExpAlt[nArqExp,2],_cArqTrb)
					AADD(_aArqExp,{_cAlias,_aTable[_nI,2],_cArqTrb})
				EndIf
				
			EndIf
			
			lGerado := .t.
			
		EndIf
		
	EndIf
	
	If !lGerado
		
		If !File(_cArqTrb)
			//
			// caso o arquivo seja compartilhado nesse teste o mesmo nao sera gerado novamente, apenas
			// copiado na ultima secao da preparacao de exportacao
			//
			DbSelectArea(_cAlias)
			&(_cAlias)->(DbGoTop())
			
			COPY STRUCTURE TO &(_cArqTrb)
			USE &(_cArqTrb) ALIAS "TRB" NEW EXCLUSIVE
			ZAP
			
			// Define nome dos campos de exportacao
			If Left(_cAlias,1) == "P"
				_cCpoFil := _cAlias + "_FILIAL"
				_cCpoExp := _cAlias + "_MSEXP"
				_cCpoImp := _cAlias + "_MSIMP"
			Else
				_cCpoFil := Right(_cAlias,2) + "_FILIAL"
				_cCpoExp := Right(_cAlias,2) + "_MSEXP"
				_cCpoImp := Right(_cAlias,2) + "_MSIMP"
			Endif
			
			// Exporta somente se oo campo MSEXP estiver em branco, ou se a tabela for exportacao total
			If _aTable[_nI,4] == "S"
				
				bWhile := {||!&(_cAlias)->(Eof())}
				
				dbGoTop()
				
			Else
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณBusca o indice referente ao campo MSEXP da tabela que esta sendo processada    ณ
				//ณpara ordena-lo por esta ordem e possibilitar que somente os registros ainda naoณ
				//ณexportados sejam tratados pela rotina.                                         ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณCaso nao encontre um indice referente a campo MSEXP para a tabela    ณ
				//ณque esta sendo processada, considera todos os registros desta tabela.ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If KIndExp(_cAlias) > 0 
					If _aTable[_nI,5]   // eh arquivo compartilhado
						bWhile := {||MsSeek(Space(2)+Space(8))}
					Else
						bWhile := {||MsSeek(_cFilial+Space(8))}
					EndIf
					
				Else
					
					bWhile := {||!&(_cAlias)->(Eof())}
					
					dbGoTop()
					
				EndIf
				
			EndIf
			
			aRegDel     := {}
			cChave := RetChave(_cAlias, aIndex[_nI])  // chave unica do arquivo
			
			// Inicia a exportacao dos registros em que o campo ???_MSEXP e ???_MSIMP estiverem em branco
			While Eval(bWhile)
				// Valida filial quando tabela for exclusiva
				DbSelectArea(_cAlias)
				If SX2->X2_MODO == "E"
					If &(_cCpoFil) <> _aTable[_nI,3]
						&(_cAlias)->(DbSkip())
						Loop
					Endif
				Endif
				
				// Se o registro estiver deletado, grava no array de deletados
				DbSelectArea(_cAlias)
				If Deleted()
					nPos := aScan(aRegDel, {|x| x[1] == &(cChave)})
					
					If  nPos == 0  // chave NAo existe no array de regs. deletados
						Aadd(aRegDel, { &(cChave), &(_cAlias)->(RecNo()) })
					Else
						aRegDel[nPos,2] := &(_cAlias)->(RecNo())
					Endif
					
					If RecLock(_cAlias,.F.)
						Replace &(_cCpoExp) with DTOS(_dData)
						Replace &(_cCpoImp) with Space(8)
						MsUnlock()
					Endif
					
					&(_cAlias)->(DbSkip())
					Loop
				Endif
				
				If Len(aRegDel) > 0   // array de registros deletados nao vazio
					nPos := aScan(aRegDel, {|x| x[1] == &(cChave)})
					If  nPos > 0  // chave ja existe no array de regs. deletados retira do array o registro
						aDel(aRegDel, nPos)
						aSize(aRegDel, Len(aRegDel) - 1)
					Endif
				Endif
				
				// Exporta registro para o arquivo temporario
				If RecLock("TRB",.T.)
					For _nJ := 1 To Len(_aEstruArq)
						// Nao grava conteudo de campo
						// Pega conteudo do Campo
						dbSelectArea(_cAlias)
						_cCampo    := AllTrim(_aEstruArq[_nJ,1])      		   // Campo - Exemplo: E1_NUM
						_cConteudo := &(_cCampo)				  						// Conteudo do campo - Exemplo : 000001
						// Grava o conteudo do campo no arquivo temporario
						DbSelectArea("TRB")
						Replace &("TRB->"+_cCampo) with _cConteudo
					Next
					
					// Libera registro
					MsUnlock()
				Endif
				
				// Se o registro estiver deletado, marca como deletado no TRB
				DbSelectArea(_cAlias)
				If Deleted()
					DbSelectArea("TRB")
					If RecLock("TRB",.F.)
						Delete
						MsUnlock()
					Endif
				Endif
				
				DbCommit()
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualizar o campo referente a data de exportacao mesmo quando          ณ
				//ณo campo PD8_EXPTOT for diferente de "S".                               ณ
				//ณde acordo com o BOPS 948368 item 1.                                    ณ
				//ณAnteriormente isto era evitado pela condicใo : If _aTable[_nI,4] # "S" ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				
				// Grava a data no campo ??_MSEXP
				DbSelectArea(_cAlias)
				If RecLock(_cAlias,.F.)
					Replace &(_cCpoExp) with DTOS(_dData)
					Replace &(_cCpoImp) with Space(8)
					MsUnlock()
				Endif
				
				&(_cAlias)->(DbSkip())
				
			End
			
			// Grava o array de deletados no arquivo de exportacao
			If Len(aRegDel) > 0
				For _nX := 1 to Len(aRegDel)
					
					DbSelectArea(_cAlias)
					DbGoTo(aRegDel[_nx,2])
					
					// Exporta registro para o arquivo temporario
					If RecLock("TRB",.T.)
						For _nJ := 1 To Len(_aEstruArq)
							// Nao grava conteudo de campo
							// Pega conteudo do Campo
							dbSelectArea(_cAlias)
							_cCampo    := AllTrim(_aEstruArq[_nJ,1])      		   // Campo - Exemplo: E1_NUM
							_cConteudo := &(_cCampo)				  						// Conteudo do campo - Exemplo : 000001
							// Grava o conteudo do campo no arquivo temporario
							DbSelectArea("TRB")
							Replace &("TRB->"+_cCampo) with _cConteudo
						Next
						
						// Libera registro
						MsUnlock()
					Endif
					
					// Se o registro estiver deletado, marca como deletado no TRB
					DbSelectArea(_cAlias)
					If Deleted()
						DbSelectArea("TRB")
						If RecLock("TRB",.F.)
							Delete
							MsUnlock()
						Endif
					Endif
					
					
				Next
			Endif
			
			// Fecha arquivo temporario
			DbSelectArea("TRB")
			If TRB->(RecCount()) > 0
				AADD(_aArqExp,{_cAlias,_aTable[_nI,2],_cArqTrb})
				_lApaga := .F.
			Else
				_lApaga := .T.
			Endif
			
			DbSelectArea("TRB")
			DbCloseArea()
			
			If _lApaga
				Ferase(_cArqTrb)
			Endif
			
			// Fecha arquivo do alias, se este foi aberto
			If _lAbrAlias
				DbSelectArea(_cAlias)
				dbCloseArea()
			Endif
			
		Else
			AADD(_aArqExp,{_cAlias,_aTable[_nI,2],_cArqTrb})
		EndIf
		
	EndIf
	
Next

SET(11,"ON") // SET DELETED ON

// Gera Arquivo SX6
If _lExpSX6
	If _lMsgJob
		KConOut(STR0017)	//"--> EXP: Analizando tabela SX6 - PARAMETROS DO SISTEMA"
	Else
		IncProc(OemtoAnsi(STR0018))	//"SX6 - PARAMETROS DO SISTEMA"
	Endif
	
	DbSelectArea("SX6")
	_cSufixo := SM0->M0_CODIGO + _cFilSX6 + StrZero(Day(_dData),2)
	_cArqTrb := "\ENVIAR\X6" + _cSufixo + "." + IIF(Left(_cAlias,1)=="P","TRE","TRF")
	If File(_cArqTrb)
		Ferase(_cArqTrb)
	Endif
	
	_aEstruArq := DbStruct()
	DbSelectArea("SX6")
	SX6->(DbGoTop())
	COPY STRUCTURE TO &(_cArqTrb)
	USE &(_cArqTrb) ALIAS "TRB" NEW EXCLUSIVE
	ZAP
	
	While !SX6->(Eof())
		
		// Valida Filial
		If !(SX6->X6_FIL == _cFilSX6)
			SX6->(DbSkip())
			Loop
		Endif
		
		// Exporta somente os parametros MV_ULMES e MV_DOCSEQ
		If "MV_ULMES" $ SX6->X6_VAR .OR. "MV_DOCSEQ" $ SX6->X6_VAR
			DbSelectArea("SX6")
			If RecLock("TRB",.T.)
				
				For _nJ := 1 To Len(_aEstruArq)
					// Pega conteudo do Campo
					dbSelectArea("SX6")
					_cCampo    := AllTrim(_aEstruArq[_nJ,1])      		   // Campo - Exemplo: E1_NUM
					_cConteudo := &(_cCampo)				  						// Conteudo do campo - Exemplo : 000001
					// Grava o conteudo do campo no arquivo temporario
					DbSelectArea("TRB")
					Replace &("TRB->"+_cCampo) with _cConteudo
				Next
				
				// Libera registro
				MsUnlock()
			Endif
			
		Endif
		
		SX6->(DbSkip())
		
	End
	
	// Fecha arquivo temporario
	DbSelectArea("TRB")
	If TRB->(RecCount()) > 0
		AADD(_aArqExp,{"SX6",_cPreSX6,_cArqTrb})
	Endif
	
	DbSelectArea("TRB")
	DbCloseArea()
	
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSerao verificados os arquivos selecionados se:    ณ
//ณ                                                  ณ
//ณ1. Tem registros                                  ณ
//ณ2. Foram fechados (DbCloseArea)                   ณ
//ณ                                                  ณ
//ณIsto para evitar o envio desnecessario ou erros naณ
//ณcompactacao                                       ณ
//ณ                                                  ณ
//ณ18/03/2005 - Fabio Fongaro                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

// Verifica se foram exportados alguma tabela
If !KValExpo(_aArqExp) // Len(_aArqExp) <= 0
	_cNomFil := ""
	DbSelectArea("SM0")
	DbSetOrder(1)
	If MsSeek(Left(cNumEmp,2)+_cFilial)
		_cNomFil := SM0->M0_FILIAL
	EndIf
	If _lMsgJob
		KConOut(STR0019 + _cNomFil)	//"--> EXP: Nao foi gerado nenhum arquivo para exportacao..."
	Else
		AVISO(OemtoAnsi(STR0020),OemtoAnsi(STR0021)+_cNomFil,{"OK"})
		//"Nao Exportado" ### "Nao foi gerado nenhum arquivo para exportacao..."
	Endif
	RestArea(_aAreaSM0)
	
	DbSelectArea("SX2")
	Set Filter to &(_cSX2Filtro)
	
	Return .F.
Endif

For _nA := 1 to Len(_aArqExp)
	_cArqZip := "\ENVIAR\" + _aArqExp[_nA,2] + _cSufixo + ".MZP"
	If File(_cArqZip)
		
		// Renomeia o arquivo
		_cExt := "001"
		_cRen := Left(_cArqZip,Len(_cArqZip)-3)+_cExt
		While File(_cRen)
			_cExt := Soma1(_cExt)
			_cRen := Left(_cArqZip,Len(_cArqZip)-3)+_cExt
		End
		
		__CopyFile(_cArqZip,_cRen)
		
		// Apaga o arquivo
		Ferase(_cArqZip)
	Endif
	
	// Monta array com os arquivos ZIP's que foram gerados
	If AT(_cArqZip,_xArqZip) <= 0
		If !Empty(_xArqZip); _xArqZip += ", "; Endif
		_xArqZip += _cArqZip
	Endif
	
	If ASCAN(_aArqZip,_cArqZip) <= 0
		AADD(_aArqZip,_cArqZip)
	Endif
	
	// Variavel com os arquivos a serem enviado por email caso nao seja compactado
	If Empty(_cArqEnv)
		_cArqEnv := _aArqExp[_nA,3]
	Else
		_cArqEnv += ", " + _aArqExp[_nA,3]
	Endif
	
	AADD(_aArqExc,AllTrim(_aArqExp[_nA,3]))
	
Next

// Tenta compactar os arquivos por 10 vezes
If !_lMsgJob
	IncProc(OemtoAnsi(STR0022) + _cArqZip)		//"Compactando movimento em "
Endif

_nZip := 1

While .T.
	If _lMsgJob
		KConOut(STR0023 + _cArqZip + STR0024 + AllTrim(Str(_nZip)))
		//"--> EXP: Compactando movimento em " ###  " tentativa "
	Endif             
	
	_lRes := MSCOMPRESS(_aArqExc,_cArqZip,"")
	_cArqExc := ""
	
	If File(_cArqZip)
		// Exclui os arquivos compactados
		For _nE := 1 To Len(_aArqExc)
			If !"SHARED" $ _aArqExc[_nE]
				Ferase(_aArqExc[_nE])
			EndIf
			_cArqExc+=_aArqExc[_nE]+Chr(13)+Chr(10)
		Next
		
		Exit
	Endif
	
	_nZip++
	
	If _nZip > 10
		Exit
	Endif
	
End

// Verifica se arquivo foi gerado
If File(_cArqZip)
	
	// Copia arquivo para outro diretorio, caso este esteja configurado em MV_KDIR554
	If !Empty(_cKDir554)
		For _nA := 1 To Len(_aArqZip)
			_cNewFile := _cKDir554+_aArqZip[_nA]    
			
			// Cria o diretorio caso nao exista
			MontaDir(SubStr(_cNewFile,1,RAT("\",_cNewFile)))
			
			//If _lMsgJob
				KConOut(STR0025 + _aArqZip[_nA] + STR0026 + _cNewFile)
				//"--> EXP: Copiando arquivo " ### " para "
			//Endif
			
			If File(_cNewFile)
				Ferase(_cNewFile)
			Endif
			
			__CopyFile(_cArqZip,_cNewFile)
			
		Next
		
	Endif
	
	_cDirProt := GetSrvProfString("RootPath","")
	_xArqZip2 := _cArqZip
	
Else
	
	If _lMsgJob
		KConOut(STR0027 + _cArqZip + STR0028)	//"--> EXP: Arquivo compactado " ### " nao foi criado"
		KConOut(STR0029)	//"--> EXP: Serao enviado os arquivos separadamente..."
	Else
		AVISO(STR0009,OemToansi(STR0030) + _cArqZip + OemtoAnsi(STR0031) + 	OemtoAnsi(STR0032),{"OK"})
		//"ERRO" ### "Arquivo compactado " ### " nao foi criado, " ### "serao enviado os arquivos separadamente..."
	Endif
	
	_xArqZip2 := _cArqEnv
Endif   

aAttach   := _xArqZip2
cMensagem := _cArqExc //""

If _lMsgJob
	KConOut(STR0035+"[" + cEmail + "]")	//"--> EXP: Enviando e-mail para: "
Else
	IncProc(OemtoAnsi(STR0036))	//"Enviando e-mail"
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o MV_KDIR554 esta em branco, caso contrarioณ
//ณnao tenta executar a exportacao                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If Empty(_cKDir554)
	// Conecta a internet, caso esteja configurado no cadastro de discadores
	// Caso nao exista conexao, subtende-se que a conexao sera via speedy
	_lConect := .F.
	If KExDialUp()
		_lConect:= kConect()
	Endif
	
	While nTenta > 0
		lRet := KSendMail(cAccount,cPass,cServer,cFrom,cEmail,cAssunto,cMensagem,aAttach,cEmailCc,cEmailBcc,_lMsgJob)
			
		If lRet
			Exit
		Endif
		
		nTenta--
		
	End
	
	If lRet
		If _lMsgJob
			
			KConOut(STR0037)	//"--> EXP: E-mail foi enviado com sucesso..."
			KConOut(STR0047)	//"--> TABELAS EXPORTADAS: "
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCaso a rotina estiver sendo executada em JOB, exibe mensagens no server sobre ณ
			//ณas tabelas que forma exportadas                                               ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If _lMsgJob
			
				For _nI:= 1 To Len(_aArqExp)
					KConOut(Space(6)+_aArqExp[_nI,1]+" - "+Iif(_aArqExp[_nI,1]=="SX6",OemToAnsi(STR0052),Posicione("SX2",1,_aArqExp[_nI,1],"X2_NOME"))) // "PARAMETROS DO SISTEMA"
				Next
			
			EndIf
		Else
		    Aviso(OemToAnsi(STR0036),OemToAnsi(STR0044)+" - "+_cFilial+"/"+Posicione("SM0",1,cEmpAnt+_cFilial,"M0_FILIAL"),{"OK"})
		    // "Enviando E-mail" // "Exportacao Finalizada"
		Endif
	
	Else
		If _lMsgJob
			KConOut(STR0040)	//"--> EXP: E-mail da movimentacao NAO foi enviado!"
			KConOut(STR0048)	// "--> Nenhuma tabela foi exportada"
		Else
			AVISO(STR0009,OemToAnsi(STR0041) + Chr(13) + Chr(13) + ;
			OemToAnsi(STR0046) + aAttach,{"OK"})
			//"ERRO" ### "E-mail da movimentacao NAO foi enviado!"
		Endif
	
	Endif
	
	If _lConect
		kDisconect(_lMsgJob)
	Endif
	
Else
	lRet := .T. // Coloca como verdadeiro	
EndIf

// Move arquivos enviado para a pasta \ENVIADOS\
If lRet
	// Variavel _xArqZip2 contem o(s) arquivo(s) enviado(s)
	_cTmp := ""
	For _nI := 1 to Len(_xArqZip2)
		If Substr(_xArqZip2,_nI,1) $ ",; "
			kMoveArq(_cTmp,"\ENVIADOS\")
			_cTmp := ""
		Else
			_cTmp += Substr(_xArqZip2,_nI,1)
		Endif
	Next
	kMoveArq(_cTmp,"\ENVIADOS\")
	
	//Move os arquivos que foram enviados no arquivo compactado
	For _nI := 1 to Len(_aArqExc)
		If File(_aArqExc[_nI])
			kMoveArq(_aArqExc[_nI],"\ENVIADOS\")
		EndIf
	Next _nI
Endif

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKCheckPDC บAutor  ณSergio Morilo       บ Data ณ  22/01/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCheca a existencia do arquivo PDC contendo as filiais para  บฑฑ
ฑฑบ          ณexportacao dos dados.                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KCheckPDC()
Local _lRet      := .T.
Local _aArea     := GetArea()
Local _lExistReg := .F.
Local _cEmpresa, _nRecNo

dbSelectArea("PDC")
dbGoTop()
While !EOF()
	_lExistReg := .T.
	Exit
End

If !_lExistReg    // PDC nao criado
	_cEmpresa := SM0->M0_CODIGO
	
	dbSelectArea("SM0")
	_nRecNo := RecNo()
	dbGoTop()
	While !EOF()
		If SM0->M0_CODIGO == _cEmpresa
			dbSelectArea("PDC")
			RecLock("PDC", .T.)
			PDC->PDC_FILEXP := SM0->M0_CODFIL
			PDC->PDC_NOMFIL := SM0->M0_FILIAL
			PDC->PDC_EMAIL  := GetNewPar("MV_MAILDES", "")
			PDC->PDC_EXPORT := "S"
			MSUnlock()
		EndIf
		
		dbSelectArea("SM0")
		dbSkip()
	End
	
	dbSelectArea("SM0")
	dbGoTo(_nRecNo)
EndIf

RestArea(_aArea)
Return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKLimpaSharedบAutorณSergio Morilo       บ Data ณ  22/01/04   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLimpa a pasta SHARED antes de iniciar a geracao da exporta- บฑฑ
ฑฑบ          ณcao das filiais.                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KLimpaShared()
Local _aArqs, _cArq, _nI

_aArqs := Directory("\ENVIAR\SHARED\*.*")
For _nI := 1 to Len(_aArqs)
	_cArq := "\ENVIAR\SHARED\" + _aArqs[_nI,1]
	FErase(_cArq)
Next
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKAjustaDirบAutor  ณMicrosiga           บ Data ณ  01/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KAjustaDir(_cDir)
Local _cResp := ""

_cDir  := AllTrim(_cDir)
If !Empty(_cDir)
	_cResp := If(Left(_cDir,1)<>"\",_cDir+"\",_cDir)
Else
	_cResp := _cDir
EndIf

Return _cResp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetChave  บAutor  ณMauricio Canalle    บ Data ณ  08/03/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Busca a chave de indice unica do arquivo                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                         
Static Function RetChave(cALias, cOrdem)
Local cRet := ""
Local aArea := GetArea()
Local cIndAlfa := "A10|B11|C12|E13|F14|G15|H16|I17|J18|K19|L20"

dbSelectArea("SIX")
MsSeek(cAlias)

While SIX->INDICE == cAlias .AND. !SIX->(Eof())
	If Val(cOrdem) > 0  // indice numerico
		If Val(cOrdem) < 10 .AND. Alltrim(Upper(cOrdem)) == Alltrim(Upper(SIX->ORDEM))
			cRet := SIX->CHAVE
		ElseIf Val(cOrdem) >= 10 .AND. Alltrim(Upper(Substring(cIndAlfa,AT(cOrdem,cIndAlfa)+1,2))) == Alltrim(Upper(SIX->ORDEM))
			cRet := SIX->CHAVE
		Endif
	Else  //nickname
		If Alltrim(Upper(cOrdem)) == Alltrim(Upper(SIX->NICKNAME))
			cRet := SIX->CHAVE
		Endif
	EndIf
	
	dbSkip()
	
End

RestArea(aArea)
Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKValExp   บAutor  ณFabio Fongaro       บ Data ณ  03/18/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida se os arquivos de exportacao nao estao abertos      บฑฑ
ฑฑบ          ณ e fecha, e se nao tem registros e retira da lista de expor บฑฑ
ฑฑบ          ณ tacao.                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function KValExpo(_aArqExp)
Local _aExtAlias := {"SM0","PROFALIAS","SIX","SX1","SX2","SX3","SX4","SX5","SX6","SX7","SXB","SXG","SXA","SXD","SX9","SXO","SXP","SX5"}
Local _aArea     := {} 
Local _aNew      := {}
Local _cAlias    := ""
Local _cArqEmp   := ""
Local _lResp     := .T.
Local _nAux      := ""

// Verifica se tem algum arquivo aberto que nao devia
For _nAux := 1 to 9999
    DbSelectArea(_nAux)
    _cAlias := Alias()
    // Se nao tem mais arquivo aberto sai da verificacao  
    If Empty(_cAlias)
       Exit
    EndIf
    
    // Se for arquivos do Protheus pula
    If AScan(_aExtAlias,{|x| x == _cAlias}) > 0
       Loop
    EndIf
    
    //Se tiver no SX2 e arquivo do sistema
    DbSelectArea("SX2")
    DbSetOrder(1)
    If MsSeek(_cAlias)
       Loop
    EndIf
    
    // caso contrario, forca fecha o arquivo
    DbSelectArea(_cAlias)
    DbCloseArea()
    _nAux --
Next _nAux    
    
// Verifica se o arquivo a ser enviado possui dados, caso contrario retira da lista de exportacao
For _nAux := 1 to Len(_aArqExp)
    _cArqExp := _aArqExp[_nAux][3]
    MsOpenDbf(.T.,"DBFCDX",_cArqExp,"TRB")
    DbGoTop()
    If !Eof()
       AADD(_aNew,_aArqExp[_nAux])
    EndIf
    DbCloseArea()
Next _nAux    

// Copia apenas os arquivos que realmente possuem dados       
_aArqExp := _aNew    

If Len(_aArqExp) <= 0
   _lResp := .F.
Else
Endif

Return _lResp


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKJaExpo   บAutor  ณ Fabio Fongaro      บ Data ณ  03/22/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se dos arquivos selecionados ja foram             บฑฑ
ฑฑบ          ณ exportados dados                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KJaExp(_dData,_aTable)
       Local _aArea := GetArea()
       Local _cArea := ""
       Local _cInd  := ""
       Local _lRet  := .F.
       Local _nX    := 0
       
       FOR _nX    := 1 TO LEN(_aTable)

           _cArea := _aTable[_nX][1]

           DbSelectArea(_cArea)
           If KIndExp(_cArea) > 0
              _lRet := MsSeek(xFilial(_cArea)+DTOS(_dData))
           EndIf
              
           If _lRet
              Exit
           Endif
       Next _nX 
       
       RestArea(_aArea)
RETURN _lRet       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKImpExp   บAutor  ณFabio Fongaro       บ Data ณ  03/22/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Posiciona na area indicada no indice que utiliza o MSEXP   บฑฑ
ฑฑบ          ณ e devolve a ordem deste indice                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KIndExp(_cArea)
       Local _cInd  := "A10|B11|C12|E13|F14|G15|H16|I17|J18|K19|L20|M21|N22|O23|P24|Q25|R26|S27|T28|U29"
       Local _nInd  := 0
       Local _nResp := 0   
       Local _nX    := 0
       
       _cArea := If(_cArea==nil,ALIAS(),_cArea)
       
       DbSelectArea("SIX")
       MsSeek(_cArea)
       While !Eof() .AND. SIX->Indice == _cArea

             If "_MSEXP" $ SIX->Chave
                DbSelectArea(_cArea)

                If !Empty(SIX->NickName)
                   dbOrderNickName(AllTrim(SIX->NICKNAME))
                Else   

                   If Val(SIX->Ordem) > 0
                      dbSetOrder(Val(SIX->Ordem))
                   Else
                      _nInd := Val(SubStr(_cInd,AT(SIX->Ordem,_cInd)+1,2))
                      dbSetOrder(_nInd)
                   EndIf

                EndIf
                
                _nResp := IndexOrd()

                Exit
             EndIf
             DbSkip()
       End
       
       DbSelectArea(_cArea)
RETURN _nResp       
       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณProdPDC   บAutor  ณFabio Fongaro       บ Data ณ  03/30/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua o processamento das filiais configuradas no PDC     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

STATIC FUNCTION ProcPDC()
       Local _lChk := .T.
       
       DbSelectArea("PDC")
       DbGoTop()
       While !Eof()
       
       		 If PDC->PDC_EXPORT == "S"                       
       		    Processa({|| _lChk := KExpFilial(PDC->PDC_FILEXP)},STR0004+" "+PDC->PDC_FILEXP+"-"+PDC->PDC_NOMFIL)		//"Exportando..."
       		    
       		    If !_lMsgJob
                   If !_lChk
                      If MsgYesNo(OemToAnsi(STR0053)) //"Deseja cancelar a exporta็ใo?"
                         Exit
                      EndIf
                   EndIf
                EndIf
             EndIf
             
             DbSelectArea("PDC")
             DbSkip()
       End
       
Return Nil           
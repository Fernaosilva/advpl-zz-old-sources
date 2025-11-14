#include "tbiconn.ch"
#include "rwmake.ch"
#include "fileio.ch"
#include "kexa556.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA556   บAutor  ณMarcelo L. Hruschka บ Data ณ  22/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a importacao via job dos arquivos transmitidos, se osบฑฑ
ฑฑบ          ณparametros estiverem configurados, recebe o email tambem.   บฑฑ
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
ฑฑบPrograma  ณKEXJ556   บAutor  ณMarcelo L. Hruschka บ Data ณ  22/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImportacao para ser executada via job, Schedule			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXJ556()

Private _lJob   := .T.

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

KConOut(STR0001)		//"--> IMP: Processos iniciados"

SET(11,"OFF") // SET DELETED ON

KJobConnect("KEXA556a()")
	// KEXA556a()

SET(11,"ON") // SET DELETED ON

KConOut(STR0002)		//"--> IMP: Processos finalizados"

RESET ENVIRONMENT

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA556   บAutor  ณMarcelo L. Hruschka บ Data ณ  22/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImportacao para ser executada via tela, ou pela rotina do   บฑฑ
ฑฑบ          ณgerenciador.																  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXA556()

Private _lGerenc := .F.

If Type("_cMsgMail") = "U"
	_cMsgMail := ""
Else
   _lGerenc := .T.
Endif

SET(11,"OFF") // SET DELETED ON

_nQtdArq := k556Arqs()

If !_lGerenc
	If MsgYesNo(STR0003)		//"Confirma a importacao dos arquivos?"
		Processa({||KEXA556a()},STR0004 + _cMsgMail)		//"Importando... "
	Endif
Else
	Processa({||KEXA556a()},STR0004 + _cMsgMail)		//"Importando... "
Endif

SET(11,"ON") // SET DELETED ON

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe nao for chamado por JOB         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If (Type("_lJob") == "U" .OR. !_lJob) .AND. !_lGerenc
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณReabre os Arquivos do Modulo       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbCloseAll()
	OpenFile(SubStr(cNumEmp,1,2))	
EndIf


Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA556A  บAutor  ณMarcelo L. Hruschka บ Data ณ  22/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina de importacao que e'chamada pelas rotinas KEXJ556 e  บฑฑ
ฑฑบ          ณKEXA556.													  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑณ                         ATUALIZACOES SOFRIDAS                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ           Motivo da Alteracao            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFabio Fonga-ณ28.06.05ณ083671ณSe parametro MV_KDIR556 esta preenchido, aณฑฑ
ฑฑณro          ณ        ณ      ณimportacao KRMS devera copiar os arquivos ณฑฑ
ฑฑณ            ณ        ณ      ณda pasta informada no parametro,          ณฑฑ
ฑฑณ            ณ        ณ      ณpara a pasta receber e proceder a importa-ณฑฑ
ฑฑณ            ณ        ณ      ณcao dos mesmos. Se o conteudo do parametroณฑฑ
ฑฑณ            ณ        ณ      ณestiver vazio, a importacao KRMS devera   ณฑฑ
ฑฑณ            ณ        ณ      ณbuscar os arquivos a serem importados do  ณฑฑ
ฑฑณ            ณ        ณ      ณservidor de email e copia-los na pasta    ณฑฑ
ฑฑณ            ณ        ณ      ณreceber para proceder a importacao.       ณฑฑ
ฑฑณ            ณ        ณ      ณ                                          ณฑฑ
ฑฑณMagh Moura  ณ19/07/05ณ082895ณCria a pasta \Receber se a mesma nao exis-ณฑฑ
ฑฑณ            ณ        ณ      ณtir.                                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXA556a()

Local _cTmp     := "", _nI
Local _lDel     := SET(11)		//Retorna .T. se estiver com o Set Delete ON
Local _cKDir556 := KAjustaDir(GetNewPar("MV_KDIR556",""))
Local _cAux
Local aDirect	 := {}

Private _aTable := {}
Private _aIndex := {}
Private _lMsgJob := .F.
Private _cTipo  := ""

If Type("_lJob") # "U"
	If _lJob
		_lMsgJob := .T.
	Endif
Endif

If Type("_lGerenc") == "U"
   _lGerenc := .F.
Endif

// Busca as tabelas e indeces que serao importados
If _lMsgJob
	KConOut(STR0007)	//"--> IMP: Abrindo tabelas... aguarde..."
Endif
     

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria a pasta \Receber se nao existir ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aDirect := Directory("\*.","D")
If AsCan(aDirect,{ |x| Upper(x[1]) == "RECEBER"} ) == 0		//Nome do diretorio nao sera traduzido
	MONTADIR(OemToAnsi("\RECEBER")) 	//Nome do diretorio nao sera traduzido
Endif

//Define o Set Delete como ON
SET(11,"ON") // SET DELETED ON
DbSelectArea("PD8")
PD8->(DbGoTop())
While !PD8->(Eof())

	If PD8->PD8_LIMP == "S" .AND. PD8->PD8_FILEXP == cFilAnt
	
		_cAux := Alltrim(Upper(PD8->PD8_TABELA))
		
		// Tabelas a serem importadas
		For _nI := 1 to Len(_cAux)
			If Substr(_cAux,_nI,1) $ ", "
				If !Empty(_cTmp)
					AADD(_aTable,_cTmp)
				Endif
				_cTmp := ""
			Else
				_cTmp += Substr(_cAux,_nI,1)
			Endif
		Next _nI
		
		If !Empty(_cTmp)
			AADD(_aTable,_cTmp)
			_cTmp := ""
		Endif

		_cAux := Alltrim(Upper(PD8->PD8_INDICE))
				
		// Indices das tabelas correspondentes
		For _nI := 1 to Len(_cAux)
			If Substr(_cAux,_nI,1) $ ", "
				If !Empty(_cTmp)
					AADD(_aIndex,_cTmp)
				Endif
				_cTmp := ""
			Else
				_cTmp += Substr(_cAux,_nI,1)
			Endif
		Next _nI
		
		If !Empty(_cTmp)
			AADD(_aIndex,_cTmp)
			_cTmp := ""
		Endif
		
	    //Busca o prefixo no 1o. registro
		If Empty(_cTipo)
			_cTipo := PD8->PD8_PREFIX
		Endif
		
	Endif
	
	PD8->(DbSkip())
End
//Retorna para a definicao do Set Deleted
SET(11,IIF(_lDel,"ON","OFF")) // SET DELETED ON

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se MV_KDIR556 preenchido, nao processa emails ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Empty(_cKDir556)
	// Buscar emails; desde que os parametros estejam corretos e salva na pasta RECEBER
	If !_lGerenc                                
		Processa( {||KBxEmail("KDK-001",_lMsgJob) }, STR0010)
	Endif        
Else         
	// Busca os arquivos na pasta definida em MV_KDIR556
	K556Dir()
EndIf

// Importa arquivos que estiverem em \RECEBER do protheus...
// Para nao correr o risco de quando descompactar, descompactar por cima
If !_lMsgJob
	ProcRegua(2)
	IncProc( OemToAnsi(STR0008)+"\RECEBER\") 	//"Buscando, e importando as tabelas de"
Else
	KConOut(STR0009+"\RECEBER\")		//"--> IMP: Buscando, e importando as tabelas de "
Endif
K556Import()

// Descompacta arquivos .ZIP e faz a importacao dos mesmos
If !_lMsgJob
	ProcRegua(2)
	IncProc(OemToAnsi(STR0010))	//"Buscando, e descompactando arquivos..."
Else
	KConOut(STR0011)	//"--> IMP: Buscando, e descompactando arquivos..."
Endif
k556Descom()

// Apagando arquivos temporarios
k556Indice()

Return            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK556Dir   บAutor  ณ Fabio Fongaro      บ Data ณ  06/27/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tras os arquivos da pasta MV_KDIR556                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function K556Dir()
        Local _aKDir556 := {}
		Local _cKDir556 := KAjustaDir(GetNewPar("MV_KDIR556",""))
		Local _cRecArq  := ""
		Local _cDirArq  := ""
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica existencia de arquivos na pasta definidaณ
		//ณno parametro MV_KDIR556 e tras para a pasta       ณ
		//ณ\RECEBER\                                         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If !Empty(_cKDir556)
			_aKDir556 := ARRAY(ADIR(_cKDir556+"*.*"))
			ADIR(_cKDir556+"*.*",_aKDir556)
			
			AEVAL(_aKDir556,{|_cArq| 	_cDirArq := _cKDir556+_cArq 						,;
										_cRecArq := "\RECEBER\"+_cArq						,;
										KConOut(STR0012 + _cDirArq + STR0013 + _cRecArq)	,;
										MontaDir("\RECEBER\")                               ,;
										__CopyFile(_cDirArq,_cRecArq) 						,;
										IIF(File(_cRecArq),FErase(_cDirArq),"")			})
		EndIf
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRecebidos บAutor  ณFabio Fongaro       บ Data ณ  06/27/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Devolve o nome do arquivo para gravar na pasta             บฑฑ
ฑฑบ          ณ \RECEBIDOS\                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Recebidos(_cArq)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Declara variaveis ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Local _cResp    := ""                               
		Local _cPathRec := "\RECEBIDOS\"
		Local _nCont    := 1
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica existencia de arquivo com mesmo nome ณ
		//ณ e sugere proxima numeracao                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		_cResp := _cPathRec+Left(_cArq,AT(".",_cArq)-1)
		
		While File(_cResp+"."+StrZero(_nCont,3))
				_nCont ++
		EndDo
		_cResp := "."+StrZero(_nCont,3)
		
Return _cResp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK556DescomบAutor  ณMarcelo L. Hruschka บ Data ณ  22/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a descompactacao dos arquivos e a importacao dos mes-บฑฑ
ฑฑบ          ณmos.														  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑณ                         ATUALIZACOES SOFRIDAS                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ           Motivo da Alteracao            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFabio Fonga-ณ28.06.05ณ083671ณSe parametro MV_KDIR556 esta preenchido, aณฑฑ
ฑฑณro          ณ        ณ      ณimportacao KRMS devera copiar os arquivos ณฑฑ
ฑฑณ            ณ        ณ      ณda pasta informada no parametro,          ณฑฑ
ฑฑณ            ณ        ณ      ณpara a pasta receber e proceder a importa-ณฑฑ
ฑฑณ            ณ        ณ      ณcao dos mesmos. Se o conteudo do parametroณฑฑ
ฑฑณ            ณ        ณ      ณestiver vazio, a importacao KRMS devera   ณฑฑ
ฑฑณ            ณ        ณ      ณbuscar os arquivos a serem importados do  ณฑฑ
ฑฑณ            ณ        ณ      ณservidor de email e copia-los na pasta    ณฑฑ
ฑฑณ            ณ        ณ      ณreceber para proceder a importacao.       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k556Descom()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de variaveis ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local _aArqZip  := {}
Local _cArqZip  := ""       
Local _cArqRec  := ""             
Local _lResp    := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Busca todos os arquivo .MZP que estiverem em \RECEBER ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_aArqZip := ARRAY(ADIR("\RECEBER\*.MZP",))
ADIR("\RECEBER\*.MZP",_aArqZip) 

If !_lMsgJob
	ProcRegua(Len(_aArqZip))
Endif
                                
AEVAL(_aArqZip, {|_cArq|	_cArqZip := "\RECEBER\"+_cArq   											,;
							_cArqRec := Recebidos(_cArq)												,;
							IIF(!_lMsgJob,IncProc(_cArqZip),KConOut(STR0014 + _cArqZip + STR0015)) 	,;
							MSDECOMP(_cArqZip,"\RECEBER\") 												,;
							MontaDir("\RECEBIDOS")														,;
							__CopyFile(_cArqZip,_cArqRec)												,;
							IIF(File(_cArqRec),FErase(_cArqZip),"") 									,;
							K556Import()																})
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK556importบAutor  ณMarcelo L. Hruschka บ Data ณ  22/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a importacao das tabelas que estiverem em \RECEBER doบฑฑ
ฑฑบ          ณProtheus.													  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function K556Import()

Local cChave      := ""
Local cChaveAux   := ""
Local cCampo      := ""
Local nIni        := 1
Local nFim        := 0
Local nInd        := 0
Local lLoop       := .t.
Local lAchou      := .f.
Local _cDirProt   := ""
Local _aArqImp    := {}
Local _cNaoImport := GetNewPar("MV_K556CPO","F1_EXPKOD/F2_EXPKOD/FI_EXPKOD")
Local _cCtrlFid   := Upper(Alltrim(GetNewPar("MV_FIDLJMT","L")))  //Controle da Fidelidade pela Loja ou Matriz
Local _cMatriz    := KMatriz()  //verifica se esta Loja e a Matriz
Local _cSX2Filtro := SX2->(DbFilter())
Local nReg        := 0
Local lDeletado   := .F.   
Local cLoopPrc    := ""
Local aAreaPA2    := {}
Local aArea       := {}       
local cConteudo  := "" 		//Armazena o conteudo do arquivo temporario
Local _nC , _nJ

If !_lMsgJob
	_cDirProt   := AllTrim(GetSrvProfString("RootPath",""))
	If Right(_cDirProt,1) <> "\"
	   _cDirProt += "\"
	Endif
	_cDirProt += "RECEBER\"
Else	
	_cDirProt := "\RECEBER\"
EndIf
	
_aArqImp  := Directory(_cDirProt+"*.TR*")

ProcRegua(Len(_aArqImp))

For _nJ := 1 To Len(_aArqImp)

	_cArqImp := UPPER(_aArqImp[_nJ,1])
	_cAlias  := IIF(Right(_cArqImp,3)=="TRF","S","P")+ Left(_cArqImp,2)
	_cArqTrb := "\RECEBER\" + UPPER(_aArqImp[_nJ,1])
	
	If !_lMsgJob
		IncProc(_cArqTrb + STR0013 + _cAlias)	//" para "
	Endif
	
	// Verifica se arquivo pode ser importado
	_nPos := ASCAN(_aTable,_cAlias)
	If _nPos > 0
	
		// Abre a tabela a ser importada
		MsOpenDbf(.T.,"DBFCDX",_cArqTrb,"TRB",.T.,.F.)
		
		If Select("TRB") <= 0
			If !_lMsgJob
				AVISO(_cArqTrb,STR0016,{"OK"})	//"Erro ao abrir a tabela a ser importada"
			Else
				KConOut(STR0017 + _cArqTrb)		//"--> IMP: ERRO: problemas com a abertura da tabela "
			Endif
			Loop
		Endif
		
		// Abre a tabela correspondente no sistema, somente se a tabela ainda nao estiver aberta
		If _cAlias <> "SX6" 
			DbSelectArea("SX2")
			Set Filter to
			DbSetOrder(1)
			If !MsSeek(_cAlias)
				If !_lMsgJob
					AVISO("SX2: " + _cAlias,STR0018,{"OK"})	//"Tabela nao foi encontrada no arquivo de dicionario"
				Else
					KConOut(STR0019 + _cAlias + STR0020)	//"--> IMP: ERRO: tabela " ### " nao encontrada no SX2..."
				Endif
				
				// Fecha o arquivo que foi aberto na MsOpenDBF
				DbSelectArea("TRB")
				DbCloseArea()				
				
				Loop
			Endif

			ChkFile(_cAlias,.F.)			
			If Select(_cAlias) <= 0
				If !_lMsgJob
					AVISO(_cAlias,STR0021,{"OK"})		//"Problemas com a abertura da tabela do sistema"
				Else
					KConOut(STR0017 + _cAlias)	//"--> IMP: ERRO: problemas com a abertura da tabela "
				Endif
				
				// Fecha o arquivo que foi aberto na MsOpenDBF
				DbSelectArea("TRB")
				DbCloseArea()				
								
				Loop
				_lAbrAlias := .T.					
			Else					
			_lAbrAlias := .F.				
			Endif
			
			// Busca o indice da importacao
			DbSelectArea("SIX")
			DbSetOrder(1)
			If _nPos <= Len(_aIndex) //<= _nPos
				_cIndex := _aIndex[_nPos]
				If Type("_cIndex") == "L"
				   _cIndex := "1"
				Endif
			Else
				_cIndex := "1"
			Endif
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณQuando o VAL de  _cIndex for igual a zero entende-se que o indice ณ
			//ณinformado refere-se a um NickName                             	 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If Val(_cIndex) > 0

				If !MsSeek(_cAlias+_cIndex)
					SIX->(DbGoTop())
					MsSeek(_cAlias)
				Endif
	
            EndIf
             
			// Posiciona no indice ou cria um se a tabela for aberta por MsOpenDBF

			If !_lAbrAlias			

				DbSelectArea(_cAlias)

				If Val(_cIndex) == 0
					dbOrderNickName(AllTrim(_cIndex))
				Else
					dbSetOrder(Val(_cIndex))
				EndIf

			Else            

				_cArqIndex := CriaTrab(Nil,.F.)		
				
				DbCreateIndex(AllTrim(SX2->X2_PATH)+_cArqIndex,AllTrim(SIX->CHAVE))
				
			EndIf

		Else
		
			_cArqIndex := CriaTrab(Nil,.F.)
			SX6->(DbSetOrder(1))
			_lAbrAlias := .F.
		Endif
		
		If _lMsgJob
			KConOut(STR0022 + _cArqTrb + STR0013 + _cAlias)		//"--> IMP: Importando arquivo " ### " para "
		Endif
		
		// Verifica os campos MSEXP e MSIMP
		If Left(_cAlias,1) == "P"
			_cCpoExp := _cAlias + "_MSEXP"
			_cCpoImp := _cAlias + "_MSIMP"
			_cExtBkp := "e"
		Else
			_cCpoExp := Right(_cAlias,2) + "_MSEXP"
			_cCpoImp := Right(_cAlias,2) + "_MSIMP"
			_cExtBkp := "f"
		Endif
		
		_aStruOfi := &(_cAlias)->(DbStruct())
		
		// Grava os registros na tabela do sistema
		DbSelectArea("TRB")
		_aStruTrb := TRB->(DbStruct())
             
        // Mauricio - 22/11/04
        // Indice temporario no arquivo TRB pela chave de importacao. BOPS 74448
        If _cAlias == "PA2"
			_cArqIndex2 := CriaTrab(Nil,.F.)		
			DbCreateIndex(AllTrim(SX2->X2_PATH)+_cArqIndex2,"PA2_FILIAL+PA2_ENVELO+PA2_CLIENT+PA2_LOJA")
        Endif
		
		TRB->(DbGoTop())
		While !TRB->(Eof())
		
			// Verifica chave a ser pesquisada
			DbSelectArea("TRB")
			If _cAlias <> "SX6"

				cChave := (_cAlias)->(IndexKey())
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณEsta validacao foi inserida porque quando se importa uma baseณ
				//ณproveniente da versao 5.08, nestas duas tabelas nao constam  ณ
				//ณcampos da chave de indice usada na versao 7.10               ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If _cAlias$"SF2|SL4"
                               
					cChaveAux := cChave
					lLoop     := .t.
					
					While lLoop

						If (nFim := ( At("+",cChaveAux)-1 )) > 0
							cCampo := Substr(cChaveAux,nIni,nFim)					
						Else	
							cCampo := Substr(cChaveAux,nIni)					
							lLoop  := .f.
						EndIf
						
						lAchou := aScan(_aStruTRB,{|x|, x[1] == cCampo}) > 0      
						
						If lAchou
							cChaveAux := Substr(cChaveAux,(nFim+2))
						Else

							If "("$cCampo                     
							
								cCampoAux := Right(_cAlias,2)
							 
								For nInd:=(At(Right(_cAlias,2),cCampo)+1) To Len(cCampo)
								
									cCampoAux += SubStr(AllTrim(cCampo),nInd,1)	
									
									lAchou := aScan(_aStruTRB,{|x|, x[1] == cCampoAux}) > 0 
									
									If lAchou 
									   
										cChaveAux := Substr(cChaveAux,(nFim+2))
										
										Exit
										
									EndIf     
									
								Next
							
							EndIf
							
							If !lAchou
								cChave := Substr(cChave,1,((Len(cChave)-Len(cChaveAux))-1))
								lLoop  := .f.     
							EndIf
							
						EndIf	
						
					EndDo
						
				EndIf
					
				_cPesq := &(cChave)     
				
			Else
				_cPesq := &("X6_FIL+X6_VAR")
			Endif
			
			If _cAlias == "SX6"
				If Empty(_cPesq)
					// Proximo registro
					TRB->(DbSkip())
					Loop
				Endif
			Endif
			                  
			// Mauricio - 22/11/04     
			// Quando o arquivo origem possuir algum registro deletado apaga todos registros do destino
			// para evitar duplica็๕es - BOPS 74448 
			If _cAlias == "PA2"		// Tratamento exclusivo do PA2
			   aArea     := GetArea()
			   nReg      := TRB->(Recno()) 
			   lDeletado := .F.   // Flag para sair do loop quando ja houver deletado os regs. de um envelope		                      
               cLoopPrc  := TRB->PA2_FILIAL+TRB->PA2_ENVELO+TRB->PA2_CLIENT+TRB->PA2_LOJA
		                                                   
     		   // Loop principal - varre todos os itens do envelope procurando algum deletado
			   While !TRB->(Eof()) .AND. !lDeletado .AND. ;
                     cLoopPrc == TRB->PA2_FILIAL+TRB->PA2_ENVELO+TRB->PA2_CLIENT+TRB->PA2_LOJA
			   			     
			       If TRB->(Deleted()) // registro deletado
			           		       
					   DbSelectArea("PA2")	
					   aAreaPA2 := PA2->(GetArea())
					   PA2->(DbSetOrder(1))
					   
					   If PA2->(MsSeek( cLoopPrc ))  // deleta todos registros do envelope do arquivo destino
					   
		    			   While !PA2->(Eof()) .AND.;
                                 cLoopPrc == PA2->PA2_FILIAL+PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA		    			         
                                 
		     			      RecLock("PA2", .F.)
		    			      PA2->(DbDelete())
		    			      PA2->(MsUnLock())
		    			      
		    			      PA2->(DbSkip()) 
		    			      lDeletado := .T.	 // for็a a saida do loop principal				      
		    			   End
		    			   
		    		   Endif	         
		    		    
		    		   RestArea(aAreaPA2)
	    		   Endif
	    		   
	    		   TRB->(DbSkip())
	    	   End

			   RestArea(aArea)	    	   
	    	   TRB->(DbGoTo(nReg))// reposiciona arquivo origem	   
			Endif
			
			// Pesquisa se o registro existe ou nao, e gera um novo registro se for necessario
			KSeek(_cAlias,_cPesq)
			DbSelectArea(_cAlias)
			
			// Grava os campos
			For _nC := 1 to Len(_aStruTRB)
				_cCampo := _aStruTRB[_nC,1]
				// Somente grava se campo nao for o flag de exp/imp
				If !("MSEXP" $ _cCampo .OR. "MSIMP" $ _cCampo .OR. AllTrim(_cCampo) $ _cNaoImport)
					// Verifica se o campo existe na tabela oficial
					If ASCAN(_aStruOfi,{|x| ALLTRIM(x[1]) == _cCampo }) > 0
						//Verifica se o controle da Fidelidade e na matriz se for soma os pontos
					    If Alltrim(_cCampo) == "A1_PTATUFI" .AND. _cCtrlFid == "M" .AND. _cMatriz == "0" 
					        Replace &(_cCampo) with &(_cCampo) + &("TRB->"+_cCampo)
					    Else	//Caso contrario somente grava os pontos do arquivo que esta sendo importado
	        
	   						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณ Evita gravar nulo em base Top ณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                

						   	cConteudo := &("TRB->"+_cCampo)    
							
							If _aStruTRB[_nC,2] $ "C" .AND. cConteudo == ""
								Replace &(_cCampo) with SPACE(_aStruTRB[_nC,3])
							Else 
								Replace &(_cCampo) with cConteudo
							EndIf

						EndIf
					Endif
				Endif
			Next _nC
			
			MsUnlock()
			
			// Atualiza campo MSIMP
			If _cAlias <> "SX6"
				If RecLock(_cAlias,.F.)
					&(_cAlias+"->"+_cCpoImp) := DTOS(Date())
					&(_cAlias+"->"+_cCpoExp) := DTOS(CTOD("01/01/50"))										
					MsUnlock()
				Endif
			Endif
			
			// Se registro estiver apagado, apaga na tabela oficial
			DbSelectArea("TRB")
			If Deleted()
				If RecLock(_cAlias,.F.)
					&(_cAlias+"->"+_cCpoExp) := DTOS(CTOD("01/01/50"))									
					Delete
					MsUnlock()
				Endif
			Endif
			
			// Proximo registro
			TRB->(DbSkip())
			
		End
		
		DbCommitAll()
		
		// Fecha arquivos
		DbSelectArea("TRB")
		DbCloseArea()
		
		// Fecha arquivo que foi importado
		If _lAbrAlias
			DbSelectArea(_cAlias)
			DbCloseArea()
			If File(AllTrim(SX2->X2_PATH)+_cArqIndex+".CDX")
				FERASE(AllTrim(SX2->X2_PATH)+_cArqIndex+".CDX")
			Endif
			If File(AllTrim(SX2->X2_PATH)+_cArqIndex2+".CDX")  // mauricio 23/11/04 - BOPS 74448
				FERASE(AllTrim(SX2->X2_PATH)+_cArqIndex2+".CDX")
			Endif			
		Endif
		
		// Renomeia arquivo de importacao
		/*
		_cArqBkp := Left(_cArqTrb,Len(_cArqTrb)-3) + "bk" + _cExtBkp
		If File(_cArqBkp)
		Ferase(_cArqBkp)
		Endif
		__CopyFile(_cArqTrb,_cArqBkp)
		*/
		kMoveArq(_cArqTrb,"\RECEBIDOS\")		
//		Ferase(_cArqTrb)
		
	Endif
	
Next _nJ

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRetIndex2 บAutor  ณMarcelo L. Hruschka บ Data ณ  22/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o indice de acordo com o SIX ou com o Nickname.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RetIndex2(cTabInd)

Local _nRet := ""
Local _aRet := {"1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","X","Y"}

If Len(_aIndex) < _nTable
	_nRet := 1
Else
	_nRet := Ascan(_aRet,Upper(cTabInd))
Endif

Return(_nRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK556Arqs  บAutor  ณMarcelo L. Hruschka บ Data ณ  22/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a quantidade de arquivos a serem importados.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑณ                         ATUALIZACOES SOFRIDAS                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ           Motivo da Alteracao            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFabio Fonga-ณ28.06.05ณ083671ณSe parametro MV_KDIR556 esta preenchido, aณฑฑ
ฑฑณro          ณ        ณ      ณimportacao KRMS devera copiar os arquivos ณฑฑ
ฑฑณ            ณ        ณ      ณda pasta informada no parametro,          ณฑฑ
ฑฑณ            ณ        ณ      ณpara a pasta receber e proceder a importa-ณฑฑ
ฑฑณ            ณ        ณ      ณcao dos mesmos. Se o conteudo do parametroณฑฑ
ฑฑณ            ณ        ณ      ณestiver vazio, a importacao KRMS devera   ณฑฑ
ฑฑณ            ณ        ณ      ณbuscar os arquivos a serem importados do  ณฑฑ
ฑฑณ            ณ        ณ      ณservidor de email e copia-los na pasta    ณฑฑ
ฑฑณ            ณ        ณ      ณreceber para proceder a importacao.       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k556Arqs()

Local _nRet := 0
Local _cKDir556 := KAjustaDir(GetNewPar("MV_KDIR556",""))

// Arquivos do diretorio MV_KDIR556
If !Empty(_cKDir556)
	_aDirRede := Directory(_cKDir556+"*.MZP")
	_nRet += Len(_aDirRede)
Endif

// Arquivos compactados em \RECEBER
_aDirTRF := Directory("\RECEBER\*.MZP")
_nRet += Len(_aDirTRF)

// Arquivos de importacao em \RECEBER
_aDirTRF := Directory("\RECEBER\*.TR*")
_nRet += Len(_aDirTRF)

Return(_nRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK556IndiceบAutor  ณMarcelo L. Hruschka บ Data ณ  22/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApaga os indices temporarios criados para a importacao.	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k556Indice()

Local _cSX2Filtro := SX2->(DbFilter())
Local _nJ , _nI

If _lMsgJob
	KConOut(STR0023)	//"--> IMP: Apagando indices temporarios"
Else
	ProcRegua(SX2->(RecCount()))
Endif

_aDir := {}

DbSelectArea("SX2")
Set Filter to

SX2->(DbGoTop())
While !SX2->(Eof())

	If !_lMsgJob
		IncProc(STR0024)	//"Buscando indices temporarios..."
	Endif
	
	_cDir := AllTrim(SX2->X2_PATH)
	
	If ASCAN(_aDir,_cDir) <= 0
		AADD(_aDir,_cDir)
	Endif
	
	SX2->(DbSkip())
End

For _nI := 1 to Len(_aDir)

	_aArqs := Directory(_aDir[_nI]+"*.CDX")
	
	If Len(_aArqs) > 0
		If !_lMsgJob
			ProcRegua(Len(_aArqs))
		Endif
		
		For _nJ := 1 to Len(_aArqs)
			If _lMsgJob
				IncProc(STR0025 + _aDir[_nI])		//"Apagando indices de "
			Endif
			
			_cArq := AllTrim(_aArqs[_nJ,1])
			
			If Len(_cArq) >= 11
				FERASE(_aDir[_nI]+_cArq)
			Endif
		Next
	Endif
	
Next

DbSelectArea("SX2")
Set Filter to &(_cSX2Filtro)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณK556Email บAutor  ณMarcelo L. Hruschka บ Data ณ  22/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณBusca e-mail desde os parametros de servidor pop e contas   บฑฑ
ฑฑบ          ณestejam configurados.								  		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP6 - KODAK IMAGINE                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function k556Email()

Local _cSrvPOP   := GetNewPar("MV_KMPOP3","")
Local _cUsuario  := GetNewPar("MV_KMACNT","")
Local _cSenha    := GetNewPar("MV_KMPSW" ,"")
Local _aBaixa    := {}
Local _nI

// Valida servidor pop
If Empty(_cSrvPop)
	Return
Endif

// Valida usuarios e senhas
If Empty(_cUsuario) .OR. Empty(_cSenha)

	// Pergunta usuario e senha
	If !_lMsgJob
		If !KAccount(@_cUsuario,@_cSenha,_cSrvPOP)
			AVISO(OemtoAnsi(STR0026),OemtoAnsi(STR0027),{"OK"})	
			//"Usuario/Senha" ### "ษ necessario definir usuario e senha"
			Return
		Endif
	Else   
	    KConOut("IMP-> "+OemToAnsi(STR0026)+" - "+OemToAnsi(STR0027))
		Return
	Endif
	
Endif

// Conecta a internet, caso esteja configurado no cadastro de discadores
// Caso nao exista conexao, subtende-se que a conexao sera via speedy
_lConect := .F.
If KExDialUp()
   _lConect:= kConect()
Endif

// Verifica quantos emails tem na conta
_nTotMsg := KCountMail(_cUsuario,_cSenha,_cSrvPOP)
If _nTotMsg <= 0
   If _nTotMsg = 0
      Return
   Endif
   
   Return
Endif

// Baixa email, salvando o anexo em \RECEBER
For _nI := 1 To _nTotMsg
    _cDirect := GetNewPar("MV_KMSLVA","\RECEBER\")
    _aInfo   := KReadMail(_cUsuario,_cSenha,_cSrvPOP,_nI,.T.,.F.,_cDirect,"KDK-001")
    
    If Len(_aInfo) <= 0
       Loop
    Endif
    
    // Grava array para excluir a mensagem
    AADD(_aBaixa,_nI)
    
End

// Exclui somente as mensagens baixadas
If Len(_aBaixa) > 0
   KReadMail(_cUsuario,_cSenha,_cSrvPOP,_aBaixa,.F.,.T.,"","KDK-001") // Entendo que seja apenas as de importacao "KDK")
Endif

If _lConect
   kDisconect(_lMsgJob)
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKSEEK     บAutor  ณ Fabio Fongaro      บ Data ณ  05/26/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para efetuar o Seek na base do sistema, com         บฑฑ
ฑฑบ          ณ o Set Delete On, para nao posicionar no registro ja        บฑฑ
ฑฑบ          ณ excluido.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION KSEEK(_cAlias,_cSeek)
     LOCAL _aArea   := GetArea()
     LOCAL _lSetDel := SET(11) // Guarda o valor do Set Delete

     SET(11,.T.) // Set Delete On

     DbSelectArea(_cAlias)
     DbGoTop()

     If MsSeek(_cSeek) 
        RecLock(_cAlias,.F.)
     Else
        RecLock(_cAlias,.T.)
     EndIf

     SET(11,IF(_lSetDel,"ON","OFF"))
     
     RestArea(_aArea)
RETURN .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKAjustaDirบAutor  ณFabio Fongaro       บ Data ณ  27/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KRMS                                                       บฑฑ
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

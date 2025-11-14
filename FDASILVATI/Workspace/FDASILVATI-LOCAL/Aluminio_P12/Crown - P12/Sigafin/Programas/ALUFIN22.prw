#INCLUDE "rwmake.ch"
#include "Protheus.ch" 
#INCLUDE "Fileio.ch"
#INCLUDE "TBIConn.ch"
#INCLUDE "APWIZARD.CH"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ALUFIN22 บAutor  ณJ.Castaldi          บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Programa que efetua a compensa็ใo automatica com titulos  บฑฑ
ฑฑบ          ณ  gerados pelo EIC                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafin,Sigaeic                                            บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Jose Franciscoณ20/09/10ณ Alterado pra nao mostrar a contabilizacao    ณฑฑ
ฑฑณ               ณ        ณ MV_PAR09 := .F. chamado do projeto 203331    ณฑฑ
ฑฑณ Jose Franciscoณ05/10/10ณ Alterado que permite apenas compensacao de   ณฑฑ
ฑฑณ               ณ        ณ titulo com divergencia <> 'S'                ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ALUFIN22(_aDados)
Local _nY := 1
Local _lRet := .F.
Local _cEmpFilial := ""
Default _aDados    := {.F.}

_lRepAuto := _aDados[1]

If File("EMPJOBFINCOM.PAR")   
   FT_FUSE("EMPJOBFINCOM.PAR")        //Abrir Arquivo pasta system conteudo igual a emp+fil
   FT_FGOTOP()                        //Ponto no Topo
   While !FT_FEOF()                   //FACA ENQUANTO NAO FOR FIM DE ARQUIVO
	      _cEmpFilial := FT_FREADLN() //LENDO LINHA
	      FT_FSKIP()                  //proximo registro no arquivo txt
   EndDo
   FT_FUSE()                          //fecha o arquivo txt
Endif

if  _lRepAuto
	FOR _nW := 1 to ( Len(_cEmpFilial) / 4)
		Conout(  Substr( _cEmpFilial,_nY,2) + Substr( _cEmpFilial,_nY+2,2) )
		_cInicio := "JOB ALUFIN22 Iniciado as " + Time()
		Conout( _cInicio )
		STARTJOB("U_Atucomp",getenvserver(),.T.,.T.,Substr( _cEmpFilial,_nY,2),Substr( _cEmpFilial,_nY+2,2))
		_cFim := "JOB ALUFIN22. Finalizado as " + Time()
		Conout( _cFim )
		RpcClearEnv()
		_nY := _nY + 4
	Next _nW
Else
	_cAltBco := GETMV("CE_ALTBCO")
	If ALLTRIM(UPPER(cUsername))$ UPPER(_cAltBco)
		_lRet := MsgYesNo("Confirma a Compensa็ใo Automแtica de Titulo do EIC"," Gera็ใo de Compensa็ใo Automแtica de Titulo do EIC ")
		if _lRet
			U_Atucomp(.F.,'00','00')
		Endif
	Else
		Alert('Usuario nao autorizado a executar rotina de compensa็ใo, conforme definicao no parametro CE_ALTBCO.Entre em contato com o depto financeiro.',"ATENCAO",.T.)
	Endif
Endif


Return   

/*

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Atucomp  บAutor  ณJ.Castaldi          บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza Compensa็ใo                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafin,Sigaeic                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function Atucomp(_lJob,_cCodEmp,_cCodFilial)
Local _nA := 2
Private _nQtdePa   := 0
PRIVATE VALOR := 0
PRIVATE VLRINSTR := 0
Private aTxMoedas := {}
Public _cTodosPro  := ''
Public _nReg       := 0
Public _cEnter     := Chr(13)
Public _nRegAtu    := 0
Public _aQtdtit    := {}
Public _lJob
Public _cCodEmp 
Public _cCodFilial 
Public _lRepAuto   := _lJob
Public _lTemVal := .F.

if _lJob
   RpcSetEnv(_cCodEmp,_cCodFilial,,,'FIN')
Endif  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Estrutura aTxMoedas         ณ
//ณ [1] -> Nome Moeda          	ณ
//ณ [2] -> Taxa a Ser Utilizada	ณ
//ณ [3] -> Picture          	ณ
//ณ [4] -> Taxa do dia atual    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd(aTxMoedas,{"",1,PesqPict("SM2","M2_MOEDA1"),1})
For _nA := 2	To MoedFin()
	cMoedaTx :=	Str(_nA,IIf(_nA <= 9,1,2))
	If !Empty(GetMv("MV_MOEDA"+cMoedaTx))
		nVlMoeda := RecMoeda(dDataBase,_nA)
		If nVlMoeda <> 0
			_lTemVal := .T.
		Endif
		Aadd(aTxMoedas,{GetMv("MV_MOEDA"+cMoedaTx),nVlMoeda,PesqPict("SM2","M2_MOEDA"+cMoedaTx),nVlMoeda })
	Else
		Exit
	Endif
Next _nA 

IF !_lTemVal .and. _lJob
	Conout( "Moeda nao Cadastrada" )
Else
	IF !_lTemVal .and. !_lJob
		Alert("Favor Atualizar Valores de Moedas Antes de Executar Rotina de CP Automแtica")
		Return
	Endif
	U_PROCEIC()
	if Len(_cTodosPro) > 0
	    U_PROCEIC1()
		if _nReg > 0
			if _lJob
				U_XAFCMPAD(_nReg,'P')
			Else
				Processa({|| U_XAFCMPAD(_nReg,'P') },"Processando...")
			Endif
		Endif
	Endif
	//_nReg      := 0
	//_nRegAtu   := 0
	//_aQtdtit   := {}
	
	//U_FINSPROC()
	//U_FINSPRO1()
	//if Len(_aQtdtit) > 0
	//   U_XAFCMPAD(_nReg,'I')
	//Endif
Endif


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ XAFCMPAD บAutor  ณJ.Castaldi          บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Realiza a compensa็ใo do titulo de adiantamento            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafin,Sigaeic                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function XAFCMPAD(_nQtdePa,_cTipRot)
Local _aArea    := GetArea()
Local _aAreaSE2 := SE2->(GetArea())
Local _aRecPA   := {} // Array contendo os Recnos dos titulos PA
Local _aRecAux  := {}
Local _nX       := 0
Local _ny       := 0
Local _lContabiliza := .F.
Local _lAglutina    := .F.
Local _lDigita      := .F.
//Local _aRecSE2      := {{SE2->(Recno()),IIF(SE2->E2_MOEDA=1,SE2->E2_SALDO,SE2->E2_SALDO*SE2->E2_TXMOEDA)}}
Local _aRecSE2      := {{SE2->(Recno()),IIF(SE2->E2_MOEDA=1,SE2->E2_SALDO,SE2-> E2_VLCRUZ)}}
Local _dBaixaCMP    := dDataBase 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega o pergunte da rotina de compensa็ใo financeiraณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
PERGUNTE("AFI340",.F.)
_lContabiliza := MV_PAR11 == 1
_lAglutina    := MV_PAR08 == 1
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterado Por ณ Jose Francisco ณ 20/09/10              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if _lRepAuto
   _lDigita      := .F.
Else
   ProcRegua(_nQtdePa) 
   _lDigita      := .F.
Endif
//ฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ
For _ny := 1 to _nQtdePa
	
	SE2->(dbSetOrder(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA 

    dbSelectArea("SE2")
    dbSetOrder(1)
    dbGoTo(_aQtdtit[_ny][1])
//	_aRecSE2      := {{SE2->(Recno()),IIF(SE2->E2_MOEDA=1,SE2->E2_SALDO,SE2->E2_SALDO*Iif(SE2->E2_TXMOEDA =0 ,SE2->(E2_VLCRUZ/E2_VALOR),SE2->E2_TXMOEDA ) )}}
	_aRecSE2      := {{SE2->(Recno()),IIF(SE2->E2_MOEDA=1,SE2->E2_SALDO,SE2->E2_VLCRUZ)}}

	_aRecAux := {}
	_aRecPA  := {}
    if !_lRepAuto
       IncProc()
    Endif     
	if _cTipRot == 'P'
		_aRecAux := XGetTitAd( _aRecSE2 )
	Else
		_aRecAux := XGetTitInv( _aRecSE2 )
	Endif
	_aRecSE2w:= {}
	_aRecPAw := {}
	_aRecPAv := {}
	
	For _nX := 1 To Len(_aRecAux)
		aADD(_aRecPA,{_aRecAux[_nX][1],_aRecAux[_nX][2]})
		aADD(_aRecPAw,_aRecAux[_nX][1])
		aADD(_aRecPAv,_aRecAux[_nX][2])
	Next _nX
	For _nX := 1 To Len(_aRecSE2)
		aADD(_aRecSE2w,_aRecSE2[_nX][1])
	Next _nX
	If !Empty(_aRecPA)
		If _aRecSE2[1][2] > _aRecpa[1][2]
			_NValorCmp :=  _aRecpa[1][2]
		Else
			_NValorCmp := _aRecSE2[1][2]
		Endif
		if !MaIntBxCP(2,_aRecSE2w,,_aRecPAw,,{_lContabiliza,_lAglutina,_lDigita,.F.,.F.,.F.},,,,,_dBaixaCMP)
//		if MaIntBxCP(2,_aRecSE2w,,_aRecPAw,,{_lContabiliza,_lAglutina,_lDigita,.F.,.F.,.F.},,,,_NValorCmp,_dBaixaCMP)
//		if MaIntBxCP(2,_aRecSE2w,,_aRecPAw,,{_lContabiliza,_lAglutina,_lDigita,.F.,.F.,.F.},,,_aRecPAv,,_dBaixaCMP)
//		    if !_lRepAuto
//			   MsgInfo("Compensa็ใo Automแtica Concluida    " + transform(_aRecSE2w[1], "@E 9999999" ),"Atencao")
//			Endif   
//		Else
		    if !_lRepAuto
			   MsgInfo("Compensa็ใo Automแtica Nao Efetuada " + transform(_aRecSE2w[1], "@E 9999999" ),"Atencao")
			Endif   
		Endif
	EndIf
	
Next _ny


RestArea(_aAreaSE2)
RestArea(_aArea)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ XGetTitAdบAutor  ณJ.Castaldi          บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna os titulos de adiantamento do Fornecedorบฑฑ
ฑฑบ          ณ e Loja Informados                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafin,Sigaeic                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function XGetTitAd( _aRecSE2 )
Local _aArea := GetArea()
Local _aRecPA := {} // Array contendo os Recnos dos titulos PA
Local _cQuery := ""

_cQuery := " SELECT WD_HAWB,E2_SALDO FROM " + RETSQLNAME("SE2") + " SE2 "  + _cEnter
_cQuery += " INNER JOIN " + RETSQLNAME("SWD") + " SWD "  + _cEnter
_cQuery += " ON E2_NUM = WD_CTRFIN1"  + _cEnter
_cQuery += " WHERE SE2.R_E_C_N_O_ = '" + transform(_aRecSE2[1][1], "@E 9999999" ) + "' "  + _cEnter
_cQuery += " AND E2_FILIAL = '" + xFilial("SE2") +"' "  + _cEnter
_cQuery += " AND E2_SALDO > 0"  + _cEnter
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterado Por ณ Jose Francisco ณ 05/10/10              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " AND E2_DIVERG <> 'S' "  + _cEnter
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " AND SWD.D_E_L_E_T_ <> '*' "  + _cEnter
_cQuery += " AND SE2.D_E_L_E_T_ <> '*' "  + _cEnter

//MEMOWRITE("C:\TEMP\ALUFIN22b.SQL",_cQuery)

_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "QUERY", .F., .T.)

_cQuery := " SELECT SE2.R_E_C_N_O_ AS SE2REC,E2_SALDO,E2_MOEDA,E2_TXMOEDA FROM " + RETSQLNAME("SWD") + " SWD "  + _cEnter
_cQuery += " INNER JOIN " + RETSQLNAME("SE2") + " SE2 "  + _cEnter
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterado Por ณ Jose Francisco ณ 05/10/10              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " ON (WD_FILIAL = E2_FILIAL AND WD_PREFIXO = E2_PREFIXO AND WD_CTRFIN1 = E2_NUM AND E2_SALDO>0 AND E2_TIPO='PA' AND E2_DIVERG<>'S' ) "   + _cEnter
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " WHERE WD_HAWB = '" + QUERY->WD_HAWB + "' "  + _cEnter
_cQuery += " AND WD_FILIAL = '" + xFilial("SWD") +"' "  + _cEnter
_cQuery += " AND WD_TIPO = 'PA' "  + _cEnter
_cQuery += " AND SWD.D_E_L_E_T_ <> '*'"  + _cEnter 
_cQuery += " AND SE2.D_E_L_E_T_ <> '*'"  + _cEnter

//MEMOWRITE("C:\TEMP\ALUFIN22c.SQL",_cQuery)
 
QUERY->(dbCloseArea())
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "CQUERY", .F., .T.)
CQUERY->(dbGoTop()) 

While CQUERY->(!EOF())
	aAdd(_aRecPA,{ CQUERY->SE2REC,IIF(CQUERY->E2_MOEDA=1,CQUERY->E2_SALDO,CQUERY->E2_VLCRUZ) })
//	aAdd(_aRecPA,{CQUERY->SE2REC,IIF(CQUERY->E2_MOEDA=1,CQUERY->E2_SALDO,CQUERY->E2_SALDO*Iif(CQUERY->E2_TXMOEDA =0 ,1,CQUERY->E2_TXMOEDA ) )})
	CQUERY->(dbSkip())
Enddo  

CQUERY->(dbCloseArea())
RestArea(_aArea)

Return _aRecPA

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณXGetTitInvบAutor  ณJ.Castaldi          บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo que retorna os titulos de adiantamento do Fornecedorบฑฑ
ฑฑบ          ณ e Loja Informados                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafin,Sigaeic                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function XGetTitInv( _aRecSE2 )

Local _aArea := GetArea()
Local _aRecPA := {} // Array contendo os Recnos dos titulos PA
Local _cQuery := ""

_cQuery := " SELECT WB_HAWB,E2_SALDO FROM " + RETSQLNAME("SE2") + " SE2 "   + _cEnter
_cQuery += " INNER JOIN " + RETSQLNAME("SWB") + " SWB "   + _cEnter
_cQuery += " ON E2_NUM = WB_NUMDUP"  + _cEnter
_cQuery += " WHERE SE2.R_E_C_N_O_ = '" + transform(_aRecSE2[1][1], "@E 9999999" ) + "' "  + _cEnter 
_cQuery += " AND E2_FILIAL = '" + xFilial("SE2") +"' "  + _cEnter
_cQuery += " AND E2_SALDO > 0"  + _cEnter
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterado Por ณ Jose Francisco ณ 05/10/10              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " AND E2_DIVERG <> 'S' "  + _cEnter
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " AND SWB.D_E_L_E_T_ <> '*' "  + _cEnter
_cQuery += " AND SE2.D_E_L_E_T_ <> '*' "  + _cEnter

//MEMOWRITE("C:\TEMP\ALUFIN22b.SQL",_cQuery)

_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "QUERY", .F., .T.)

_cQuery := " SELECT SE2.R_E_C_N_O_ AS SE2REC,E2_SALDO,E2_MOEDA,E2_TXMOEDA,E2_VLCRUZ,E2_VALOR FROM " + RETSQLNAME("SWB") + " SWB "  + _cEnter
_cQuery += " INNER JOIN " + RETSQLNAME("SE2") + " SE2 "  + _cEnter
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterado Por ณ Jose Francisco ณ 05/10/10              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " ON (WB_FILIAL = E2_FILIAL AND E2_FORNECE = WB_FORN AND E2_HIST LIKE '%" + Alltrim(QUERY->WB_HAWB) + "%' AND E2_SALDO>0 AND E2_TIPO='PA' AND E2_DIVERG<>'S' ) " + _cEnter
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " WHERE WB_HAWB = '" + QUERY->WB_HAWB + "' "  + _cEnter
_cQuery += " AND WB_FILIAL = '" + xFilial("SWB") +"' "  + _cEnter
_cQuery += " AND WB_TIPOTIT = 'PR' "  + _cEnter
_cQuery += " AND SWB.D_E_L_E_T_ <> '*'"  + _cEnter 
_cQuery += " AND SE2.D_E_L_E_T_ <> '*'"  + _cEnter

//MEMOWRITE("C:\TEMP\ALUFIN22c.SQL",_cQuery)
 
QUERY->(dbCloseArea())
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), "CQUERY", .F., .T.)
CQUERY->(dbGoTop())

While CQUERY->(!EOF())
//	aAdd(_aRecPA,{CQUERY->SE2REC,IIF(CQUERY->E2_MOEDA=1,CQUERY->E2_SALDO,CQUERY->E2_SALDO*Iif(CQUERY->E2_TXMOEDA =0 ,CQUERY->(E2_VLCRUZ/E2_VALOR),CQUERY->E2_TXMOEDA ) )})
	aAdd(_aRecPA,{CQUERY->SE2REC,IIF(CQUERY->E2_MOEDA=1,CQUERY->E2_SALDO,CQUERY->E2_VLCRUZ)})
	CQUERY->(dbSkip())
End

CQUERY->(dbCloseArea())
RestArea(_aArea)

Return _aRecPA


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ PROCEIC  บAutor  ณJ.Castaldi          บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Posiciona Registro a Compensar com Processo X Financeiro Okบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafin,Sigaeic                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function PROCEIC()
Local _cProcesso := {}
Local _nx         := 0

_cQuery := " SELECT DISTINCT WD_HAWB,WD_DESPESA, " + _cEnter
_cQuery += " (SELECT YB_DESCR FROM " + RETSQLNAME("SYB") + " WHERE YB_DESP = WD_DESPESA) AS DESCDESP,WD_FORN,WD_LOJA, " + _cEnter
_cQuery += " (SELECT A2_NREDUZ FROM " + RETSQLNAME("SA2") + " WHERE A2_FILIAL = WD_FILIAL AND A2_COD = WD_FORN AND A2_LOJA = WD_LOJA) AS FORNDESP, "  + _cEnter
_cQuery += " WD_PREFIXO,WD_CTRFIN1,E2_NUM,WD_TIPO,WD_PARCELA,SE2.R_E_C_N_O_,E2_TIPO,E2_VALOR,e2_saldo,e2_baixa,e2_diverg,e2_A_preic " + _cEnter
_cQuery += " FROM " + RETSQLNAME("SWD") + " SWD" + _cEnter 
_cQuery += " INNER JOIN " + RETSQLNAME("SW6") + " SW6" + _cEnter
_cQuery += " ON WD_FILIAL = W6_FILIAL AND WD_HAWB = W6_HAWB" + _cEnter
_cQuery += " INNER JOIN " + RETSQLNAME("SE2") + " SE2" + _cEnter
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterado Por ณ Jose Francisco ณ 05/10/10              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " ON  (W6_FILIAL = E2_FILIAL AND WD_PREFIXO = E2_PREFIXO AND WD_CTRFIN1 = E2_NUM AND E2_SALDO>0 AND e2_tipo IN ('PA') AND E2_DIVERG<>'S')" + _cEnter
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " WHERE WD_FILIAL ='"+xFilial("SWD")+"' " + _cEnter
_cQuery += " AND SW6.D_E_L_E_T_ <> '*' " + _cEnter 
_cQuery += " AND SWD.D_E_L_E_T_ <> '*' " + _cEnter 
_cQuery += " AND SE2.D_E_L_E_T_ <> '*' " + _cEnter 
_cQuery += " ORDER BY WD_FORN,WD_HAWB,WD_DESPESA" +_cEnter

//MEMOWRITE("C:\TEMP\ALUFIN22.SQL",_cQuery)

dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)
DBSELECTAREA("QUERY")

While QUERY->(!Eof())
        _cQuery := " SELECT Count(E2_TIPO) AS PAPAGO FROM " + RETSQLNAME("SE2") + " SE2" + _cEnter
        _cQuery += " WHERE E2_NUM = '" + QUERY->E2_NUM + "' "     + _cEnter
        _cQuery += " AND SE2.D_E_L_E_T_ <> '*' " + _cEnter
        _cQuery += " AND E2_FORNECE = '" + QUERY->WD_FORN + "' "     + _cEnter
        _cQuery += " AND E2_LOJA    = '" + QUERY->WD_LOJA + "' "     + _cEnter
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterado Por ณ Jose Francisco ณ 05/10/10              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        _cQuery += " AND E2_TIPO = 'XXX' AND E2_SALDO=0 AND E2_DIVERG<>'S' " + _cEnter
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"CQUERY", .F., .T.)
        DBSELECTAREA("CQUERY")
        DBSELECTAREA("QUERY")
        IF CQUERY->PAPAGO=0
           CQUERY->(DbCloseArea())
           QUERY->(DbSkip())
           Loop
        Endif   
        CQUERY->(DbCloseArea())
        aAdd( _cProcesso, {Alltrim(QUERY->WD_HAWB),QUERY->WD_FORN} )
        QUERY->(DbSkip())
Enddo

QUERY->(DbCloseArea())

if Len(_cProcesso) > 0
   _cTodosPro := "'"
   For _nx := 1 to Len(_cProcesso)
       _cTodosPro += _cProcesso[_nx,1]+_cProcesso[_nx,2] + "'"
       if Len(_cProcesso) <> _nx
          _cTodosPro += ",'"
       Endif
   Next _nx
Endif 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPROCEIC1  บAutor  ณJ.Castaldi          บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Posiciona Registro a Compensar com Processo X Financeiro Okบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafin,Sigaeic                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function PROCEIC1()
       
_cQuery := " SELECT DISTINCT WD_HAWB,WD_DESPESA, " + _cEnter
_cQuery += " (SELECT YB_DESCR FROM " + RETSQLNAME("SYB") + " WHERE YB_DESP = WD_DESPESA) AS DESCDESP,WD_FORN,WD_LOJA, " + _cEnter
_cQuery += " (SELECT A2_NREDUZ FROM " + RETSQLNAME("SA2") + " WHERE A2_FILIAL = WD_FILIAL AND A2_COD = WD_FORN AND A2_LOJA = WD_LOJA) AS FORNDESP, "  + _cEnter
_cQuery += " WD_PREFIXO,WD_CTRFIN1,WD_TIPO,WD_PARCELA,SE2.R_E_C_N_O_,E2_TIPO,E2_VALOR,e2_saldo,e2_baixa,e2_diverg,e2_A_preic " + _cEnter
_cQuery += " FROM " + RETSQLNAME("SWD") + " SWD" + _cEnter 
_cQuery += " INNER JOIN " + RETSQLNAME("SW6") + " SW6" + _cEnter
_cQuery += " ON WD_FILIAL = W6_FILIAL AND CONCAT(TRIM(WD_HAWB),WD_FORN) IN (" + _cTodosPro + ") " + _cEnter
_cQuery += " INNER JOIN " + RETSQLNAME("SE2") + " SE2" + _cEnter
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterado Por ณ Jose Francisco ณ 05/10/10              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " ON  (W6_FILIAL = E2_FILIAL AND WD_PREFIXO = E2_PREFIXO AND WD_CTRFIN1 = E2_NUM AND E2_SALDO>0 AND e2_tipo NOT IN ('PR','IN2','PA','XXX') AND E2_DIVERG<>'S' )" + _cEnter
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " WHERE WD_FILIAL ='"+xFilial("SWD")+"' " + _cEnter
_cQuery += " AND SW6.D_E_L_E_T_ <> '*' " + _cEnter 
_cQuery += " AND SWD.D_E_L_E_T_ <> '*' " + _cEnter 
_cQuery += " AND SE2.D_E_L_E_T_ <> '*' " + _cEnter 
_cQuery += " ORDER BY WD_FORN,WD_HAWB,WD_DESPESA" +_cEnter

//MEMOWRITE("C:\TEMP\ALUFIN22A.SQL",_cQuery)

dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)
DBSELECTAREA("QUERY")

While QUERY->(!Eof())
	  aAdd( _aQtdtit, {QUERY->R_E_C_N_O_,QUERY->WD_FORN} )
	  _nReg++
	  DBSKIP()
Enddo

QUERY->(DbCloseArea())

Return _nReg

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FINSPROC บAutor  ณJ.Castaldi          บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Posiciona Registro a Compensar com Financeiro S/Processo   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafin,Sigaeic                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FINSPROC()

Local _cProcesso := {}
Local _nx        := 0

_cQuery := " SELECT E2_FILIAL,E2_VALOR,E2_SALDO,E2_PREFIXO,E2_TIPO,E2_NUM, SE2.R_E_C_N_O_,E2_A_PREIC,E2_BAIXA,E2_HIST,E2_FORNECE,E2_LOJA,WD_HAWB,WD_CTRFIN1 " + _cEnter
_cQuery += " FROM " + RETSQLNAME("SE2") + " SE2" + _cEnter
_cQuery += " LEFT JOIN " + RETSQLNAME("SWD") + " SWD ON " + _cEnter 
_cQuery += " E2_NUM = WD_CTRFIN1 AND " + _cEnter 
_cQuery += " SWD.D_E_L_E_T_ <> '*' " + _cEnter
_cQuery += " WHERE " + _cEnter
_cQuery += " E2_FILIAL = '"+xFilial("SE2")+"' AND " + _cEnter
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterado Por ณ Jose Francisco ณ 05/10/10              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " E2_SALDO > 0 AND E2_DIVERG<>'S' AND " + _cEnter
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " SE2.D_E_L_E_T_ <> '*' AND " + _cEnter
_cQuery += " E2_TIPO IN ('PA') AND " + _cEnter
_cQuery += " (E2_HIST LIKE '%ICC-%' OR E2_HIST LIKE '%ICM-%' OR E2_HIST LIKE '%ICN-%' OR E2_HIST LIKE '%ICA-%' OR E2_HIST LIKE '%ICS-%') " + _cEnter
_cQuery += " AND WD_HAWB IS NULL " + _cEnter
_cQuery += " ORDER BY E2_FILIAL,E2_NUM " + _cEnter


//MEMOWRITE("C:\TEMP\ALUFIN22D.SQL",_cQuery)

dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)
DBSELECTAREA("QUERY")

While QUERY->(!Eof())

        _cQuery := " SELECT Count(E2_TIPO) AS PAPAGO FROM " + RETSQLNAME("SE2") + " SE2" + _cEnter
        _cQuery += " WHERE E2_NUM = '" + QUERY->E2_NUM + "' "     + _cEnter
        _cQuery += " AND SE2.D_E_L_E_T_ <> '*' " + _cEnter
        _cQuery += " AND E2_FORNECE = '" + QUERY->E2_FORNECE + "' "     + _cEnter
        _cQuery += " AND E2_LOJA    = '" + QUERY->E2_LOJA + "' "     + _cEnter
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterado Por ณ Jose Francisco ณ 05/10/10              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        _cQuery += " AND E2_TIPO = 'XXX' AND E2_SALDO=0 AND E2_DIVERG<>'S' " + _cEnter
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"CQUERY", .F., .T.)
        DBSELECTAREA("CQUERY")
        DBSELECTAREA("QUERY")
        IF CQUERY->PAPAGO=0
           CQUERY->(DbCloseArea())
           QUERY->(DbSkip())
           Loop
        Endif   

        CQUERY->(DbCloseArea())
        _cProcMont := U_MontaHist(QUERY->E2_HIST)

        _cQuery := " SELECT Count(W6_HAWB) AS SOMAHAWB FROM " + RETSQLNAME("SW6") + " SW6" + _cEnter
        _cQuery += " WHERE W6_HAWB = '" +_cProcMont + "' "     + _cEnter
        _cQuery += " AND SW6.D_E_L_E_T_ <> '*' " + _cEnter
        dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"CQUERY", .F., .T.)
        DBSELECTAREA("CQUERY")
        DBSELECTAREA("QUERY")
        IF CQUERY->SOMAHAWB=0
           CQUERY->(DbCloseArea())
           QUERY->(DbSkip())
           Loop
        Endif   
        CQUERY->(DbCloseArea())
                
        aAdd( _cProcesso, {Alltrim(_cProcMont),QUERY->E2_FORNECE} )
        QUERY->(DbSkip())
Enddo

QUERY->(DbCloseArea())

if Len(_cProcesso) > 0
   _cTodosPro := "'"
   For _nx := 1 to Len(_cProcesso)
       _cTodosPro += _cProcesso[_nx,1]+_cProcesso[_nx,2] + "'"
       if Len(_cProcesso) <> _nx
          _cTodosPro += ",'"
       Endif
   Next _nx
Endif

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINSPROC1 บAutor  ณJ.Castaldi          บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Posiciona Registro a Compensar com Financeiro S/Processo   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafin,Sigaeic                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function FINSPRO1()


_cQuery := " SELECT DISTINCT WB_FORN,WB_HAWB,WB_DESPESA, " + _cEnter
_cQuery += " (SELECT A2_NREDUZ FROM " + RETSQLNAME("SA2") + " WHERE A2_FILIAL = WB_FILIAL AND A2_COD = WB_FORN AND A2_LOJA = WB_LOJA) AS FORNDESP, "  + _cEnter
_cQuery += " WB_PREFIXO,WB_NUMDUP,WB_TIPOTIT,WB_PARCELA,SE2.R_E_C_N_O_,E2_PREFIXO,E2_TIPO,E2_VALOR,e2_saldo,e2_baixa,e2_diverg,e2_A_preic " + _cEnter
_cQuery += " FROM " + RETSQLNAME("SWB") + " SWB" + _cEnter
_cQuery += " INNER JOIN " + RETSQLNAME("SW6") + " SW6" + _cEnter
_cQuery += " ON WB_FILIAL = W6_FILIAL AND CONCAT(TRIM(WB_HAWB),WB_FORN) IN (" + _cTodosPro + ") " + _cEnter
_cQuery += " INNER JOIN " + RETSQLNAME("SE2") + " SE2" + _cEnter
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterado Por ณ Jose Francisco ณ 05/10/10              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " ON  (W6_FILIAL = E2_FILIAL AND WB_PREFIXO = E2_PREFIXO AND e2_A_preic = WB_HAWB AND WB_NUMDUP = E2_NUM AND E2_SALDO>0 AND e2_tipo NOT IN ('PR','PA','XXX') AND E2_DIVERG<>'S' )" + _cEnter
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
_cQuery += " WHERE WB_FILIAL ='"+xFilial("SWB")+"' " + _cEnter
_cQuery += " AND SW6.D_E_L_E_T_ <> '*' " + _cEnter
_cQuery += " AND SWB.D_E_L_E_T_ <> '*' " + _cEnter
_cQuery += " AND SE2.D_E_L_E_T_ <> '*' " + _cEnter
_cQuery += " ORDER BY WB_FORN,WB_HAWB,WB_NUMDUP" +_cEnter

//MEMOWRITE("C:\TEMP\ALUFIN22E.SQL",_cQuery)

dbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery),"QUERY", .F., .T.)
DBSELECTAREA("QUERY")

While QUERY->(!Eof())
      aAdd( _aQtdtit, {QUERY->R_E_C_N_O_,QUERY->WB_FORN} )
	  _nReg++
	  DBSKIP()
Enddo 

QUERY->(dbCloseArea())


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MontaHistบAutor  ณJ.Castaldi          บ Data ณ  16/08/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se consta no historico do titulo o Nr.do processo บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Sigafin,Sigaeic                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function MontaHist(_cHist)
Local _nw1 := 0
Local _cRetHist := ''
Local _cTipProc := "ICC-%ICM-%ICN-%ICA-%ICS-%"
For _nw1 := 1 to Len(_cHist)
    if Substr(_cHist,_nw1,4) $ _cTipProc
       _cRetHist := _cRetHist + Substr(_cHist,_nw1,9)
       if Substr(_cHist,_nw1+9,1) == ' '
          exit
       ElseIf Substr(_cHist,_nw1+9,1) == '/'
          _cRetHist += Substr(_cHist,_nw1+9,1)
       Else
          Exit
       Endif
    Endif
Next _nw1
Return _cRetHist


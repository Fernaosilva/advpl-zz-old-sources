#include 'protheus.ch'
#INCLUDE "LOJA901C.CH"

/*
	Job de envio
*/

//-------------------------------------------------------------------
/*/{Protheus.doc} LOJA900
Função de teste integracao Protheus e-commerce CiaShop recebimento de cadastros 
@author  Varejo
@version 	P11.8
@since   	27/10/2014
@sample LOJA900
/*/
//-------------------------------------------------------------------

User Function ECOM0017 //Teste e-commerce

	Loja901C("T1", "D MG 01")
	
REturn

//-------------------------------------------------------------------
/*/{Protheus.doc} LOJA900
Função de teste integracao Protheus e-commerce CiaShop recebimentod de cadastros
@param   	aParam - Array contendo os dados de execução em Schedule onde: [1] - Empresa, [2] - Filial, [4] - Tarefa
@author  Varejo
@version 	P11.8
@since   	27/10/2014
@obs     
@sample LOJA900()
/*/
//-------------------------------------------------------------------
Function LOJA901C(uParam, cFil)
local _lJob := .F. //Execução em Job
Local _cEmp := nil //Empresa
Local _cFil := nil //Filial
Local cFunction := "LOJA901C" //Rotina
Local lLock := .F. //Bloqueado
Local oLJCLocker	:= Nil               		// Obj de Controle de Carga de dados
Local lLJCLocker := .F.							//Variavel Locker
Local lCallStack := .T. 							//Se esta rotina estiver configurada, independente de job ou scheduler, será considerada uma pilha de chamadas
Local cName := "" //Chave de travamento

DEFAULT uParam := nil
DEFAULT cFil := NIL

If Valtype(uParam) != "A" 
	If ValType(uParam) <> "C" .AND. !Empty(cEmpAnt)
		_cEmp := cEmpAnt
		_cFil := cFilant
	Else
		_cEmp := uParam
		_cFil := cFil
		_lJob  := .T.
	EndIf
Else

	_lJob :=  .T.
	_cEmp := uParam[1]
	_cFil := uParam[2]
EndIf

//Aguarda para evitar erro de __CInternet
Sleep(5000)

If _lJob 
	RPCSetType(3)     
	RpcSetEnv(_cEmp, _cFil,,,"LOJ" ) 	// Seta Ambiente
EndIf


//Gera SEMAFORO - para não dar erro de execução simultanea
lLJCLocker 	:= FindFunction("LOJA0051") //.And. SuperGetMV( "MV_LJILJLO",,"2" ) == "1"
oLJCLocker  := If( lLJCLocker , LJCGlobalLocker():New(), Nil )	
cName := cFunction+cEmpAnt+cFilAnt

If !lLJCLocker
	lLock := LockByName(cName,.T.,.T.)
Else
	lLock := oLJCLocker:GetLock( cName )
EndIf

//Verifica a execução da rotina se for chamada em uma filha
Do While !_lJob .AND. !lLock .and. !lLJCLocker
	lLock := LockByName(cName,.T.,.T.)
EndDo



If lLock  //.OR. lCallStack

	Lj900XLg(STR0001 + cFunction + "[" + cEmpAnt+cFilAnt + "]"  + STR0002 + DTOC(Date()) + " - " + Time() ) //"INICIO DO PROCESSO "###" - EM: "
	
	LJ901CPr(_lJob, lCallStack)
	
	Lj900XLg(STR0003 + cFunction + "[" + cEmpAnt+cFilAnt + "]"  + STR0002 + DTOC(Date()) + " - " + Time()) //"FIM DO PROCESSO "######" - EM: "###" - "
	
Else
	If !IsBlind()
		MsgAlert(STR0004 + cFunction + "[" + cEmpAnt+cFilAnt + "]" ) //"Já existe execução da rotina"
	EndIf

	Lj900XLg( STR0004 + cFunction + "[" + cEmpAnt+cFilAnt + "]"   )	 //"Já existe execução da rotina"
EndIf

If lLock
	If !lLJCLocker
		UnLockByName(cName)
	Else
		oLJCLocker:ReleaseLock( cName )
	EndIf
EndIf

If _lJob
	RPCClearEnv()
EndIF


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LJ901CPr(_lJob, lCallStack)
Função de teste integracao Protheus e-commerce CiaShop recebimendo de dados
@param   	lAJob- Execução em Job - Default .f.
@param		lCallStack - Execução em pilha de chamadas default .F.
@author  Varejo
@version 	P11.8
@since   	27/10/2014
@obs     
@sample LJ900Pr(.F.)
/*/
//-------------------------------------------------------------------
Function LJ901CPr(lAJob, lCallStack) 

	Local cSeq      := "" //Sequencia de Execução
	Local lErro     := .F. //Erro WS
	Local dDataIni := Date() //Data Inicial do Job
	Local cHoraIni := Time() //Hora Inicial do Job

	Default lAJob := .F.
	Default lCallStack := .F.

	//Resultado da sincronização
	cSeq := GETSXENUM("MGM","MGM_SEQ")
	CONFIRMSX8()
	
	//Prepara a exeução das rotinas
	//Pedido
	LOJA901A(lCallStack)
	//Pilha de chamadas da rotina LOJA901A:
		//LOJA901 - Clientes
		//LOJA901A - Pedidos
		//Lj901BPr - Dados complementares de Pedido
		
	dbSelectArea("MGM")
	RECLOCK("MGM", .T.)
	MGM->MGM_FILIAL  := xFilial("MGM")
	MGM->MGM_SERVIC := "LOJA901C"
	MGM->MGM_SEQ     := cSeq
	MGM->MGM_DATA    := dDataIni
	MGM->MGM_HORAIN  := cHoraIni
	MGM->MGM_XMLENV := ""
	MGM->MGM_XMLRET  := ""
	MGM->MGM_HORAFI := Time()
	IF !lErro
		MGM->MGM_RESULT := "1"
	Else
		MGM->MGM_RESULT := "2"
	EndIF
	MGM->( msUnLock() )

Return 
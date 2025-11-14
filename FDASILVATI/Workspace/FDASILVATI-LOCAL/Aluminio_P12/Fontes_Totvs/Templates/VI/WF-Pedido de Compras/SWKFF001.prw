#include "ap5mail.ch"
#include "topconn.ch"
             
/*-----------------------------------------------------------------------------+
* Programa  * MontaEml  º Business Inteligence         * Data ³  27/03/2002    *
*------------------------------------------------------------------------------*
*Objetivo   * Montagem dos E-mails de envio, retorno, rejeição e liberação     *
*           * do Pedido de Compra				                               *
*----------------------------------------------------------------------------- */

User Function MontaEml(_cRotina, _cPedido,_cNomeDest, _cNivel, _cObs, oProcess)

Local ntotal := 0, nfrete := 0, nGeral := 0
Local _aPedido   := {}

if oProcess == nil
	oProcess := TWFProcess():New( "000001", "Pedido de Compras" )
endif

DbSelectArea("SC7")
DBSetOrder(1)
DbSeek ( xFilial("SC7") + _cpedido )

//Identificação do HTML a ser utilizado no envio
Do Case
	Case _cRotina == "H1" //Envio com aprovacao
		oProcess :NewTask( "Fluxo de Compras", "\WORKFLOW\SWKFH001.HTM" )
		oHtml    := oProcess:oHTML
		RecLock("SC7")
		SC7->C7_WFID := oProcess:fProcessID + oProcess:fTaskID
		MsUnlock()
	Case _crotina == "H2"
		oProcess :NewTask( "Fluxo de Compras", "\WORKFLOW\SWKFH002.HTM")
		oHtml    := oProcess:oHTML
EndCase

//Cabeçalho
oHtml:ValByName( "C7_NUM", _cpedido )
oHtml:ValByName( "C7_EMISSAO", SC7->C7_EMISSAO )
oHtml:ValByName( "C7_FORNECE", SC7->C7_FORNECE )
oHtml:ValByName( "CR_FILIAL", SC7->C7_FILIAL )

DbSelectArea("SA2")
DbSetOrder(1)
DbSeek( xFilial("SA2") + SC7->C7_FORNECE )
oHtml:ValByName( "A2_NREDUZ" , SA2->A2_NREDUZ  )

DbSelectArea("SCR")
DbSetOrder(1)

if Empty(_cnivel)
	DbSeek( xFilial('SCR') +'PC'+ _cpedido+SPACE(44))
else
	DbSeek( xFilial('SCR') +'PC'+ _cpedido +SPACE(44) + _cnivel )
endif

oHtml:ValByName( "CR_NIVEL", SCR->CR_NIVEL )
oHtml:ValByName( "CR_USER" , SCR->CR_USER  )

if _cObs == "seek"
    if !Empty(_cnivel)
	   DbSeek( xFilial("SCR") + 'PC'+_cPedido+SPACE(44) + STRZERO(VAL(_cnivel)-1,2) )
	else   
       DbSeek( xFilial("SCR") + 'PC'+_cPedido+SPACE(44) )	
	Endif
    oHtml:ValByName( "CR_OBSWF" , SCR->CR_OBSWF  )	
else
	oHtml:ValByName( "CR_OBSWF" , _cObs   )
endif

oHtml:ValByName( "APROVADOR" , _cNomeDest )

dbSelectArea("SE4")
dbSetOrder(1)
dbSeek( xFilial("SE4") + SC7->C7_COND )
oHtml:ValByName( "E4_DESCRI", SE4->E4_DESCRI )

//Itens do Pedido de Compra
dbSelectArea('SC7')
dbSetOrder(1)
dbSeek( xFilial('SC7') + _cpedido )
nFrete := SC7->C7_FRETE
while !SC7->(eof()) .and. SC7->C7_NUM == _cpedido
	nTotal := nTotal + SC7->C7_TOTAL
	AAdd( (oHtml:ValByName( "it.item"    )), SC7->C7_ITEM    )
	AAdd( (oHtml:ValByName( "it.produto" )), SC7->C7_PRODUTO )
	AAdd( (oHtml:ValByName( "it.descri"  )), SC7->C7_DESCRI  )
	AAdd( (oHtml:ValByName( "it.quant"   )), TRANSFORM( SC7->C7_QUANT,'@E 999,999.99' ) )
	AAdd( (oHtml:ValByName( "it.preco"   )), TRANSFORM( SC7->C7_PRECO,'@E 999,999.99' ) )
	AAdd( (oHtml:ValByName( "it.total"   )), TRANSFORM( SC7->C7_TOTAL,'@E 999,999.99' ) )
	AAdd( (oHtml:ValByName( "it.um"      )), SC7->C7_UM )
	AAdd( (oHtml:ValByName( "it.conta"   )), SC7->C7_CONTA )
	AAdd( (oHtml:ValByName( "it.cc"      )), SC7->C7_CC )
	//Procura Desc Centro de Custo
	DbSelectArea("SI3")
	DbSetOrder(1)
	DbSeek( xFilial("SI3") + SC7->C7_CC )
	AAdd( (oHtml:ValByName( "it.desccu"  )), SI3->I3_DESC )
	
	//Procura Desc Conta Contabil
	DbSelectArea("SI1")
	DbSetOrder(1)
	DbSeek( xFilial("SI1") + SC7->C7_CONTA )
	AAdd( (oHtml:ValByName( "it.desccc"  )), SI1->I1_DESC )
	
	aAdd( _apedido, { SC7->C7_PRODUTO, SC7->C7_FORNECE, SC7->C7_DESCRI, SC7->C7_PRECO, SC7->C7_NUMCOT } )
	
	SC7->(dbSkip())
enddo
nGeral := nTotal + nFrete
oHtml:ValByName( "VLRTOTAL" , TRANSFORM( nTotal,'@E 999,999.99' ) )
oHtml:ValByName( "VLRFRETE" , TRANSFORM( nFrete,'@E 999,999.99' ) )
oHtml:ValByName( "TOTGERAL" , TRANSFORM( nGeral,'@E 999,999.99' ) )

U_MontaDet( cFilAnt+_cPedido,_aPedido ) // Dados administrativos em arquivo html atachado

Return oProcess


/*-----------------------------------------------------------------------------+
* Programa  * MontaSC   º Business Inteligence         * Data ³  13/08/2002    *
*------------------------------------------------------------------------------*
*Objetivo   * Montagem dos E-mails de envio, retorno, rejeição e liberação     *
*           * de Solicitação de Compra  		                               *
*----------------------------------------------------------------------------- */

User Function MontaSC(_cRotina,_cNumsc,_cObs,_cAprovacao,oProcess)

if oProcess == nil
	oProcess := TWFProcess():New( "000002", "Solicitacao de Compras" )
endif
                    
oProcess:NewVersion(.T.)

DbSelectArea("SC1")
DBSetOrder(1)
DbSeek ( xFilial("SC1") + _cNumsc )

//Identificação do HTML a ser utilizado no envio
Do Case
	Case _cRotina == "H1" //Envio
		oProcess :NewTask( "Sol. de Compras", "\WORKFLOW\SWKFH003.htm" )
		oHtml    := oProcess:oHTML
	Case _crotina == "H2"
		oProcess :NewTask( "Sol. de Compras Ret. Solic.", "\WORKFLOW\SWKFH004.htm")
		oHtml    := oProcess:oHTML
EndCase

oHtml:ValByName( "FILIAL" , cFilAnt  )
if _crotina == "H1"
	oHtml:ValByName( "C1_NUM"    , SC1->C1_NUM )
else
	oHtml:ValByName( "C1_NUM"    , SC1->C1_NUM + ', '+iif(_cAprovacao == 'S','Aprovada','Reprovada')    )
endif
oHtml:ValByName( "C1_EMISSAO", SC1->C1_EMISSAO )
//oHtml:ValByName( "C1_CC"     , SC1->C1_CC      )
oHtml:ValByName( "C1_SOLICIT", SC1->C1_SOLICIT )

/*
dbSelectArea("SI3")
dbSetOrder(1)
dbSeek( xFilial("SI3") + SC1->C1_CC )
oHtml:ValByName( "I3_DESC" , SI3->I3_DESC  )  
*/

// Leva a Obs para o solicitante.
if _cRotina == "H2"
	oHtml:ValByName( "C1_OBS1" , _cObs   )
else
	oHtml:ValByName( "C1_OBS1" , ''  )
endif

//oHtml:ValByName( "APROVADOR" , _cNomeDest )

dbSelectArea("SC1")    
dbSetOrder(1)
dbSeek( xFilial("SC1") + SC1->C1_NUM )
_cSCAtu := SC1->C1_NUM
while !eof() .and. SC1->C1_NUM == _cscatu
	
	aAdd( (oHtml:ValByName( "it.it"   )), SC1->C1_ITEM    )
	aAdd( (oHtml:ValByName( "it.prod" )), SC1->C1_PRODUTO )
	
	dbSelectArea("SB5")
	dbSetOrder(1)
	if dbSeek( xFilial("SB5") + SC1->C1_PRODUTO)
	   aAdd( (oHtml:ValByName( "it.desc" )), SB5->B5_CEME )
	else
	   aAdd( (oHtml:ValByName( "it.desc" )), SC1->C1_DESCRI )
	endif
	
	dbSelectArea("SB2")
	dbSetOrder(1)
	dbSeek(xFilial("SB2") + SC1->C1_PRODUTO + SC1->C1_LOCAL)
	aAdd( (oHtml:ValByName( "it.qtd"  )), Transform( SB2->B2_QATU,'@E 99,999,999.99' ) )
	aAdd( (oHtml:ValByName( "it.um"   )), SC1->C1_UM )
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1") + SC1->C1_PRODUTO)              
	
	aAdd( (oHtml:ValByName( "it.pp"   )), SB1->B1_EMIN )
	aAdd( (oHtml:ValByName( "it.sal"  )), Transform(SC1->C1_QUANT-SC1->C1_QUJE, '@E 99,999,999.99') )
	aAdd( (oHtml:ValByName( "it.qe"   )), Transform(SB1->B1_QE, '@E 99,999,999.99') )
	aAdd( (oHtml:ValByName( "it.uprc" )), SB1->B1_UPRC )
	//aAdd( (oHtml:ValByName( "it.ccus" )), SC1->C1_CC   ) //Centro de Custo
	aAdd( (oHtml:ValByName( "it.lead" )), CalcPrazo(SC1->C1_PRODUTO,SC1->C1_QUANT) )
	aAdd( (oHtml:ValByName( "it.dtnec")), If(Empty(SC1->C1_DATPRF),SC1->C1_EMISSAO,SC1->C1_DATPRF) )
	aAdd( (oHtml:ValByName( "it.dtcom")), If(Empty(SC1->C1_DATPRF),SC1->C1_EMISSAO,SC1->C1_DATPRF)-CalcPrazo(SC1->C1_PRODUTO,SC1->C1_QUANT) )
	AAdd( (oHtml:ValByName( "it.c1obs"   )), SC1->C1_OBS )
	
	dbSelectArea("SC1")
	SC1->(dbskip())

ENDDO

Return oProcess

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ BuscaEml ³ Autor ³ Business Ingelligence ³ Data ³ 01.01.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Buscar email no cadastro de usuarios do Advanced Protheus  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo SIGAWF                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//Obs : Se e-mail estiver vazio buscar parametro MV_WFMAILT

User Function BuscaEml(_cCodDest)

IF _cCodDest == NIL
	_cCodDest := ""   
ENDIF
U_CONSOLE("BUSCAEML de :: "+_cCodDest)
PswOrder(1)
if PswSeek(_cCodDest,.t.)
	aInfo     := PswRet(1)
	if _cCodDest == "000000"
		_cCodDest := aconfig()[9]
	else
		_cCodDest := aInfo[1,14]
		cNomeAP   := aInfo[1,2]
	endIf
endif

_cCodDest := AllTrim(IIf(Empty(_cCodDest) .or. _cCodDest == NIL,GetMV("MV_WFMAILT"),_cCodDest))
U_CONSOLE("CODDEST" + _cCodDest )

Return Lower(_cCodDest)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ApFerias ³ Autor ³ Business Ingelligence ³ Data ³ 01.01.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se Aprovador utilizado para controle de  alçadas  ³±±
±±           ³ encontra-se ausente da empresa, em caso afirmativo define  ³±±
±±           ³ procura um substituto para continuidade no processo.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo SIGAWF                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ApFerias (_aAprovador)
Local _calias := Alias()
Local _nOrder := IndexOrd()
Local _nRecno := Recno()
Local _cSubst
Local _nHUteis

dbSelectArea('SAK')
dbSetOrder(2)
dbSeek( xFilial('SAK') + Padr(_aAprovador, 6) )
if dDataBase >= SAK->AK_INIAUS .and. dDataBase <= SAK->AK_FIMAUS
	_cSubst := SAK->AK_CODSUB
	dbSelectArea('SAK')
	dbSetOrder(2)
	dbSeek(xFilial('SAK') + Padr(_cSubst, 6))
else
	_cSubst := _aAprovador
endif

_nQtdEnv:= SAK->AK_REENVIO
_nHUteis:= SAK->AK_HRUTEIS

dbSelectArea(_cAlias)
dbSetOrder(_nOrder)
dbGoto(_nRecno)


Return {_cSubst , _nQtdEnv , _nHUteis}

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o ³ ConsisteData ³ Autor ³ Business Ingelligence ³ Data ³ 01.01.00 ³±±
±±ÃÄÄÄÄÄÄÄÁÄÄÂÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o horario de Time-out, considerando hora util       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo SIGAWF                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ConsisteData(periodo)

Local saldo := 0

Nowdata := ddatabase
periodo := Val(Left(periodo,2)) + Val(Substr(periodo,4,2))/60
nowhora := Val(Left(Time(),2)) + Val(Substr(Time(),4,2))/60

pi := Val(Left(GetMV("MV_WFHINI"),2)) + Val(Right(GetMV("MV_WFHINI"),2))/60
pf := Val(Left(GetMV("MV_WFHFIM"),2)) + Val(Right(GetMV("MV_WFHFIM"),2))/60

horasuteis := pf - pi
horasinuteis :=   24 - (pf - pi)

_dDay   :=  DataValida(nowdata, .T.)
While _dDay  <>  nowdata
	nowdata := nowdata + 1
	_dDay   :=  DataValida(nowdata, .T.)
	if nowhora > pi
		saldo := saldo + (( 24 - nowhora ) + pi)
	elseif nowhora < pi
		saldo := saldo + (pi - nowhora) + 24
	else
		saldo := saldo + 24
	endif
	nowhora := pi
enddo

if nowhora <= Pf
	if nowhora < pi
		Saldo   := saldo + (pi - nowhora)
		nowhora := pi
	endif
else
	saldo   := saldo + (24 - nowhora) + pi
	nowhora := pi
	nowdata := nowdata + 1
	_dDay   := nowdata
	nowdata := DataValida(nowdata, .T.)
	if _dDay  <>  nowdata
		saldo := saldo + ( 24 * (nowdata-_dDay))
	endif
endif

horafinal := nowhora + periodo

if horafinal <= pf
	saldo   := saldo + periodo
else
	saldo   := saldo + (pf - nowhora)
	periodo := periodo - (pf -nowhora)
	saldo   := saldo + horasinuteis
	nowdata := nowdata + 1
	_dDay   :=  nowdata
	nowdata := DataValida(nowdata, .T.)
	if _dDay  <>  nowdata
		saldo    := saldo + ( 24 * (nowdata - _dDay) )
	endif
	
	while periodo > horasuteis
		saldo    := saldo + 24
		nowdata  := nowdata + 1
		_dDay   :=  nowdata
		nowdata := DataValida(nowdata, .T.)
		if _dDay  <>  nowdata
			saldo    := saldo + ( 24 * ( nowdata-_dDay))
		endif
		periodo := periodo - horasuteis
	enddo
	saldo := saldo + periodo
endif

_nDias    := Int(saldo  /24)
_nHoras   := mod(int(saldo),24)

_nsaldo   := int(saldo)
if _nSaldo > saldo
	_nSaldo := _nSaldo - 1
endif

_nMinutos := round((saldo-int(saldo))*60,0)


RETURN {_nDias, _nHoras, _nMinutos}

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ Calchora ³ Autor ³ Business Intelligence ³ Data ³ 10.09.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o horario de Time-out, considerando hora util      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo SIGAWF                                              ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function calchora(_nReenv,_hTempo)
Local i
ConOut(_nReenv)
ConOut(_hTempo)
_a := {}
_hNovoTempo := "00:00"

_nTempMin := val(left(_hTempo,2)) * 60 + val(right(_hTempo,2))
_nTempMin := _nTempMin

_nHoras		:= Int (_nTempMin / 60)
_nMinutos	:= Int (_nTempMin - (_nHoras * 60) )

for i := 1 to _nReenv + 1
	
	_nHorasf := val(left(_hnovotempo,2)) + _nHoras
	_nMinutosf := val(right(_hnovotempo,2)) + _nMinutos
	
	while _nMinutosf >= 60
		_nMinutosf -= 60
		_nHorasf += 1
	enddo
	
	_hnovotempo := strzero(_nHorasf,2)+':'+ strzero(_nMinutosf,2)
	
	aadd(_a,_hnovotempo)
	
next

Return  _a

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ DefDest  ³ Autor ³ Business Intelligence ³ Data ³ 10.09.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define o destinatário do e-mail                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo SIGAWF                                              ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function DefDest(_cPedido, _cNivel, _cAprovador, _cAprovacao, _cObs)

Local _nFim := 0
Local _cmaildest := ""
Local _lOK := .T.

CHKFILE("SCR",,"SCRN")
// Atualiza a base
If _caprovacao == "S"
	
	dbSelectArea("SCRN")
	dbSetOrder(1)
	
	if dbSeek( xFilial("SCR") + 'PC'+Padr(_cPedido,6)+SPACE(44) + _cNivel )
	
		if SCRN->CR_STATUS <> "03"
			Reclock("SCRN",.F.)
			SCRN->CR_FILIAL  := xfilial("SCR")
			SCRN->CR_DataLib := dDataBase
			SCRN->CR_OBSWF   := _cObs
			SCRN->CR_WFFLAG  := "W"
			SCRN->CR_UserLib := _cAprovador
			SCRN->CR_STATUS  := "03"
			
			MSUnlock()
		endif
		_cNivel  := StrZero(val(_cNivel) + 1,2)
		
		DbSelectArea("SCRN")
		DbSetOrder(1)
		IF dbSeek(xFilial("SCR") + 'PC'+Padr(_cpedido,6)+SPACE(44) + _cNivel,.T.)
			Reclock("SCRN",.F.)
				SCRN->CR_STATUS  := "02"
			MSUnlock()
		ENDIF
		
	endif
		
elseif _caprovacao == "N"
	
	dbSelectArea("SCRN")
	DbSetOrder(1)
	if DbSeek(xFilial("SCR") + 'PC'+_cpedido+SPACE(44) + _cnivel,.T.)
		if SCRN->CR_STATUS <> "04"
	   		RecLock("SCRN",.f.)
			SCRN->CR_STATUS  := "04"
			SCRN->CR_DataLib := dDataBase
			SCRN->CR_UserLib := _cAprovador
			SCRN->CR_WFFLAG  := "W"
			SCRN->CR_OBSWF   := _cObs
			MSUnlock()
		_lOK := .F.
		endif
	endif
	
Endif // aprovacao

DBSelectArea("SC7")
DbSetOrder(1)
DBSeek ( xFilial("SC7") + _cpedido )

DbSelectArea("SCRN")
DbSetOrder(1)
if Empty(_cnivel) 
   U_CONSOLE("NIVEL VAZIO")
	_cNivel := ""
endif

If DbSeek( xFilial("SCR") + 'PC'+_cpedido+SPACE(44) + _cnivel,.T. )
	if SCRN->CR_STATUS == '02'
	   U_CONSOLE("STATUS 02")
    	_adest     := U_Ausencia( SCRN->CR_USER,_cAprovador)
		_cdestuser := _adest[1]
		_nqtreenv  := _adest[3]
		_ctmpresp  := _adest[2]
		_cNivel    := SCRN->CR_NIVEL
		
		if !Empty(_cdestuser)
			RecLock("SCRN")
			SCRN->CR_USER := _cdestuser
			MsUnlock()
		else
			U_MailConf(U_BuscaEml(SC7->C7_USER),,SC7->C7_NUM,"END")
			Return {,,,,,2}
		endif
		
	Else
		_cdestuser := SC7->C7_USER
		_nqtreenv  := 0
		_ctmpresp  := "00:00"
		_cNivel    := NIL
		_nFim      := 1
	endif
Else
    U_CONSOLE("LINHA 461 DEFDEST NAO ACHOU SCR")
	_cdestuser := SC7->C7_USER
	_nqtreenv  := 0
	_ctmpresp  := "00:00"
	_cNivel    := NIL
	_nFim      := 1
	
ENDIF
//Verifica se nao gravou SCR, se nao gravar sai fora
If !DbSeek( xFilial("SCR") + 'PC'+_cpedido+SPACE(44) )
	U_CONSOLE("NAO TEM PEDIDO NO SCR PEDIDO N" + _cpedido)
	_nFim      := 2
endif
U_CONSOLE("MAILDEST" + _cdestuser)
_cmaildest := U_BuscaEml(_cdestuser)

U_CONSOLE("APOS BUSCAEML"+_CPEDIDO)
DBSELECTAREA("SCRN")
DBCLOSEAREA()
IF _nfim == 1 .and. _lOK
	U_CONSOLE("NFIM" + _CPEDIDO)
	DBSelectArea("SC7")
	DbSetOrder(1)
	DBSeek ( xFilial("SC7") + _cpedido )
	U_CONSOLE("PEDIDO NFIM" + _CPEDIDO)
	While !EOF() .and. SC7->C7_NUM == _cpedido
		Reclock("SC7",.F.)
		  SC7->C7_CONAPRO := "L"
		MsUnlock()
		U_CONSOLE("LOOP")
		SC7->(dbSkip())
	enddo
endif
U_CONSOLE("PEDIDO" + _CPEDIDO)

Return { _cmaildest,_cdestuser, _cnivel, _nqtreenv, _ctmpresp, _nfim }

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ MailConf ³ Autor ³ Business Intelligence ³ Data ³ 12.09.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia e-mail de confirmacao e cancelamento do PC           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo SIGAWF                                              ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User function MailConf(_cMail,_cAprovacao,_cPedSC,_cTp)
Local i
if _cTp == "PC"
	_cMsg := "Sua "+iif(_cAprovacao == "S","aprovação ","reprovação ")+"do pedido número "+;
	_cPedSC+", foi recebida"
	_cSubject := "Sua mensagem foi recebida "
elseif _cTp == "LIMPA"
	_cMsg := "O pedido de compra nº " + _cPedSC + " foi cancelado."
	_cSubject := "Pedido de Compra nº " + _cPedSC + " Cancelado"
elseif _cTp == "END"
	_cMsg := "O processo de aprovação do pedido de compra nº " + _cPedSC + " expirou por Time-Out, favor contatar os aprovadores para dar continuidade ao processo."
	_cSubject := "Pedido de Compra nº " + _cPedSC + " Nao aprovado"
endif

_MailServer := GETMV("MV_WFSMTP")
_MailS := ""
for i := 1 to len(_MailServer)
	if Subst(_MailServer,i,1) <> ":"
		_MailS := _MailS + Subst(_MailServer,i,1)
	else
		exit
	endif
next

connect smtp server _MailS account GETMV("MV_WFACC") password GETMV("MV_WFPASSW") TimeOut 200
send mail from GETMV("MV_WFMAIL") to _cMail subject _cSubject body _cMsg FORMAT TEXT
GET MAIL ERROR cErrorMsg

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ão    ³ ExibeLog ³ Autor ³ Business Intelligence ³ Data ³ 05.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ão ³ Exibe no corpo do email informacoes sobre status das apro_ ³±±
±±³          ³ vacoes.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo SIGAWF                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ShowLog()
Local _aListAprov := U_GrpAprov(SC7->C7_NUM)
Local _nInd

for _nInd:= 1 to len(_aListAprov)
	aAdd( oHtml:ValByName( "g.aprov" ), UsrRetName(_aListAprov[_nInd][4]) )
	aAdd( oHtml:ValByName( "g.status"), _aListAprov[_nInd][6] )
next

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ão    ³ MontaDet ³ Autor ³ Business Intelligence ³ Data ³ 22.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ão ³ Monta html                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo SIGAWF                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function MontaDet( _cNumPed ,_aArray )

Local _aAreaSC8 := GetArea("SC8")
Local _aAreaSB1 := GetArea("SB1")
Local _aAreaSD1 := GetArea("SD1")
Local _cProduto
Local _nCnt           // Contador para comando for/next
Local _nQtdPed := 0  // Qtd. de ultimos pedidos a serem exibidas.
Local _nCMT := 0
Local _wHtml1 // variavel de armazenamento dinamico para campo html.
Local _ohtdet

u_console("................ :: Monta html para attachar :: ................")
_ohtdet := TWFHtml():New("\workflow\SWKFH001A.htm")

_oHtDet:ValByName("c7_num",_cNumPed)

for _nCnt:=1 to len( _aArray )
	if empty(_aArray[1][1] )
		aAdd( (_oHtDet:ValByName( "p7.detail" )), "Nao cadastrado pedidos para o produto " + _aArray[_nCnt][1])
		loop
	endif
	
	_cProduto := _aArray[_nCnt][1]
	_nQtdPed := 1
	_nUltPrc := 0
	
	_nCMT  := U_CMT(_cProduto)
	
	_phtml := "<table border='3' bordercolor ='#FFCC66' width='100%'><font face='Arial' size='2'>" +;
	"<tr><td width='309' bgcolor='#FFFFFF' height='19' align='left' colspan = '6' > " +;
	"Produto : " + _aArray[_nCnt][1] + "&nbsp" + _aArray[_nCnt][3] + "</td>" +;
	"<td width='309' bgcolor='#FFFFFF' height='19' align='left' colspan = '6'> " +;
	"&nbsp" + iif(_nCMT == 0 , "" ,"&nbsp&nbsp&nbsp Consumo mensal(Trimestral) : " +  transform( Round(_nCMT ,2),'@E 99,999,999.99' )) +  "</td>"+;
	"</tr>" +;
	"<tr>" +;
	"<td width='100' bgcolor='#FFCC66' height='19' align='center' colspan='6'>Vl Unitário</td>" +;
	"<td width='100' bgcolor='#FFCC66' height='19' align='center' colspan='6'>Emissão</td>" +;
	"</tr>"
	
	_cQuery := "SELECT D1_EMISSAO,D1_VUNIT,D1_ORIGLAN FROM "+RETSQLNAME("SD1")  
	_cQuery += " WHERE (D_E_L_E_T_ <> '*') AND"
	_cQuery += " D1_FILIAL ='"+xFilial("SD1")+"' AND"
	_cQuery += " D1_COD ='"+_cProduto+"' ORDER BY D1_FILIAL,D1_COD,D1_EMISSAO DESC" 
	
	TCQUERY _cQuery NEW ALIAS "TRD1"
	DBSELECTAREA("TRD1")
	DBGOTOP()

	_aPrecDif := {}
	
	While TRD1->(!EOF()) .and. _nQtdPed <= GetMV("MV_QTDPR")
		
		if ascan(_aPrecDif,TRD1->D1_VUNIT) == 0 .AND. TRD1->D1_ORIGLAN <> "FR"
			_phtml +="<tr>"+;
			"<td width='100' bgcolor='#FFFFFF' height='19' align='center' colspan='6'>" + transform(TRD1->D1_VUNIT, if(TRD1->D1_VUNIT < 1, PesqPict("SD1","D1_VUNIT"), '@E 99,999,999.99')) + "</td>"+;
			"<td width='100' bgcolor='#FFFFFF' height='19' align='center' colspan='6'>" + DTOC(STOD(TRD1->D1_EMISSAO))  +  "</td>"+;
			"</tr>"
			_nQtdPed += 1
			aadd(_aPrecDif,TRD1->D1_VUNIT)
		endif
		
		dbSkip()
		
	enddo
	
	IF SELECT("TRD1") > 0
		DBSELECTAREA("TRD1")
		dbclosearea()
	ENDIF

	_phtml += "</table>"
	aAdd( (_oHtDet:ValByName( "p7.detail" )), _phtml )
Next

RestArea( _aAreaSD1 )

for _nCnt:=1 to len(_aArray)
	
	if empty( _aArray[_nCnt][5] )
		_oHtDet:ValByName( "num_cot" , " " )
		_oHtDet:ValByName( "tip_ana" , " " )
		aAdd( (_oHtDET:ValByName( "c7.detail" )), "Nao cadastrada cotacao para o produto " + _aArray[_nCnt][1])
		loop
	endif
	
	dbSelectArea("SC8")
	dbSetOrder(3)
	dbSeek( xFilial("SC8") + _aArray[_nCnt][5] + _aArray[_nCnt][1] )
	
	//Verifica Tipo da Analise de Ganhador
	//Verificar no SC8->C8_numped se esta preenchido se estiver e automaticamente
	_cAnalise := ""
	if !EMPTY(SC8->C8_NUMPED)
		dbSelectArea("SCE")
		dbSetOrder(1)
		if dbSeek( xFilial("SCE") + SC8->C8_NUM )
			_cAnalise := "MANUAL"
		else
			_cAnalise := "AUTOMÁTICO"
		endif
	endif
	
	dbSelectArea("SB1")  // Tabela de Produtos
	dbSetOrder(1)
	dbSeek( xFilial("SB1") + SC8->C8_PRODUTO )
	
	_oHtDet:ValByName( "num_cot" , "Número: " + SC8->C8_NUM )
	_oHtDet:ValByName( "tip_ana" , "Tipo da Análise: " + _cAnalise )
	
	//Verifica Solicitante do produto
	dbSelectArea("SC1")
	dbSetOrder(1)
	dbSeek( xFilial("SC1") + SC8->C8_NUMSC )
	
	_cNomUser := iif(Empty(SC1->C1_USER),"NAO LOCALIZADO",U_BuscaNom(SC1->C1_USER))
	
	_cProduto := SC8->C8_PRODUTO
	
	//While para buscar ultimo valor presente do ganhador
	while !eof() .and. SC8->C8_FILIAL + SC8->C8_NUM == xFilial("SC8") + _aArray[_nCnt][5] .and. SC8->C8_PRODUTO == _cProduto
		_lGanha := iif(Subs(SC8->C8_NUMPED,1,1) <> "X",.T.,.F.)
		if _lGanha
			_nUltPrc  := transform( SC8->C8_PRECO , '@E 99,999,999.99')
			//IF !EMPTY(SC8->C8_TES)
			//	_aValPres := ValPres(SC8->C8_TES)
			//	_nUltPrc  := transform( (_aValPres[1]-SC8->C8_VALFRE)/SC8->C8_QUANT, '@E 99,999,999.99')
			//ELSE
			//	_nUltPrc  := transform( 0, '@E 99,999,999.99')
			//ENDIF
		ENDIF
		dbSelectArea("SC8")
		dbSkip()
	enddo
	
	dbSelectArea("SC8")
	dbSetOrder(3)
	dbSeek( xFilial("SC8") + _aArray[_nCnt][5] + _aArray[_nCnt][1] )
	
	_whtml1 := "<table border='3' width='100%' bordercolor='#DFEFFF' bordercolordark='#DFEFFF' bordercolorlight='#DFEFFF'>" +;
	"<tr><font face='Arial' size='1'><b>"+ ;
	"<td height='21'>Produto: " +  SC8->C8_PRODUTO +  "&nbsp" +  SB1->B1_DESC + "</td>"+ ;
	"<td colspan='4' height='21'>Ult.Preço: " + _nUltPrc + "</td>"+ ;
	"<td height='21'>Solicitante: " + UPPER(_cNomUser) + "</td>"+ ;
	"</b></font></tr>"+ ;
	"<tr><font face='Arial' size='1'><b>"+ ;
	"<td colspan='2' height='21'>Quantidade: " + transform( SC8->C8_QUANT, if(SC8->C8_QUANT < 1, PesqPict("SC8","C8_QUANT"), '@E 99,999,999.99')) + "</td>"+ ;
	"<td colspan='2' height='21'>Unidade: " + SC8->C8_UM + "</td>"+ ;
	"<td colspan='2' height='21'>Dt.Necessidade: " + Dtoc(SC8->C8_DATPRF) + "</td>"+ ;
	"</b></font></tr>"+ ;
	"<table border='3' width='100%' bordercolor='#DFEFFF' bordercolordark='#DFEFFF' bordercolorlight='#DFEFFF'>"+ ;
	"<tr><font face='Arial' size='1'>"+ ;
	"<td bgcolor='#FFCC66' align='center' bordercolor='#FFCC66' bordercolorlight='#FFCC66' bordercolordark='#FFCC66' colspan='2'><b>Fornecedor</b></td>"+ ;
	"<td bgcolor='#FFCC66' align='center' bordercolor='#FFCC66' bordercolorlight='#FFCC66' bordercolordark='#FFCC66' colspan='2'><b>Prz Entrega</b></td>"+ ;
	"<td bgcolor='#FFCC66' align='center' bordercolor='#FFCC66' bordercolorlight='#FFCC66' bordercolordark='#FFCC66' colspan='2'><b>Vl. Presente Unit.</b></td>"+ ;
	"<td bgcolor='#FFCC66' align='center' bordercolor='#FFCC66' bordercolorlight='#FFCC66' bordercolordark='#FFCC66' colspan='2'><b>IPI</b></td>"+ ;
	"<td bgcolor='#FFCC66' align='center' bordercolor='#FFCC66' bordercolorlight='#FFCC66' bordercolordark='#FFCC66' colspan='2'><b>Frete</b></td>"+ ;
	"<td bgcolor='#FFCC66' align='center' bordercolor='#FFCC66' bordercolorlight='#FFCC66' bordercolordark='#FFCC66' colspan='2'><b>Vl.Total</b></td>"+ ;
	"<td bgcolor='#FFCC66' align='center' bordercolor='#FFCC66' bordercolorlight='#FFCC66' bordercolordark='#FFCC66' colspan='2'><b>Vl. Presente Total</b></td>"+ ;
	"</font></tr>"
	
	dbSelectArea("SC8")
	dbSetOrder(3)
	dbSeek( xFilial("SC8") + _aArray[_nCnt][5] + _aArray[_nCnt][1] )
	while !eof() .and. SC8->C8_FILIAL + SC8->C8_NUM == xFilial("SC8") + _aArray[_nCnt][5] .and. SC8->C8_PRODUTO == _cProduto
		
		dbSelectArea("SA2")
		dbSetOrder(1)
		dbSeek( xFilial("SA2") + SC8->C8_FORNECE )
		
		_lGanha := iif(Subs(SC8->C8_NUMPED,1,1) <> "X",.T.,.F.)
		
		_whtml1 += "<tr><font face='Arial' size='2'><b>"
		if _lGanha
			_whtml1 +="<td bgcolor='#FFFFFF' align='center' bordercolor='#DFEFFF' bordercolorlight='#DFEFFF' bordercolordark='#DFEFFF' colspan='2'><img border='0' src='file://///it1-saopaulo/remote/check.gif' width='17' height='13' alt='Indica o fornecedor vencedor da cotacao'>" + UPPER(SA2->A2_NOME) + "</td>"
		else
			_whtml1 +="<td bgcolor='#FFFFFF' align='center' bordercolor='#DFEFFF' bordercolorlight='#DFEFFF' bordercolordark='#DFEFFF' colspan='2'>" + UPPER(SA2->A2_NOME) + "</td>"
		endif
		
		_whtml1 +="<td bgcolor='#FFFFFF' align='center' bordercolor='#DFEFFF' bordercolorlight='#DFEFFF' bordercolordark='#DFEFFF' colspan='2'>" + transform( SC8->C8_PRAZO, "9999") + "</td>"+;
		"<td bgcolor='#FFFFFF' align='center' bordercolor='#DFEFFF' bordercolorlight='#DFEFFF' bordercolordark='#DFEFFF' colspan='2'>" + transform( (SC8->C8_TOTAL-SC8->C8_VALFRE)/SC8->C8_QUANT, '@E 99,999,999.99')+ "</td>"+ ;
		"<td bgcolor='#FFFFFF' align='center' bordercolor='#DFEFFF' bordercolorlight='#DFEFFF' bordercolordark='#DFEFFF' colspan='2'>" + transform( SC8->C8_ALIIPI,'@E 9,999.99' )+ "</td>"+ ;
		"<td bgcolor='#FFFFFF' align='center' bordercolor='#DFEFFF' bordercolorlight='#DFEFFF' bordercolordark='#DFEFFF' colspan='2'>" + transform( SC8->C8_VALFRE,'@E 9,999.99' )+ "</td>"+ ;
		"<td bgcolor='#FFFFFF' align='center' bordercolor='#DFEFFF' bordercolorlight='#DFEFFF' bordercolordark='#DFEFFF' colspan='2'>" + transform( SC8->C8_TOTAL,'@E 99,999,999.99' ) + "</td>"+ ;
		"<td bgcolor='#FFFFFF' align='center' bordercolor='#DFEFFF' bordercolorlight='#DFEFFF' bordercolordark='#DFEFFF' colspan='2'>" + transform( (SC8->C8_PRECO - SC8->C8_VALFRE) * SC8->C8_QUANT,'@E 99,999,999.99' ) + "</td>"+ ;
		"</b></font></tr>"
		
		dbSelectArea("SC8")
		dbSkip()
		
	enddo
	_whtml1+= "</table>"
	aAdd( (_oHtDet:ValByName( "c7.detail" )), _whtml1 )
next

RestArea( _aAreaSC8 )
RestArea( _aAreaSB1 )

u_console("\workflow\Detalhes do pedido "+ ALLTRIM(_cNumPed) +".htm")

_ohtdet:savefile("\workflow\Detalhes do pedido "+ alltrim(_cNumPed) +".htm")

Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GrpAprov ³ Autor ³ Business Intelligence ³ Data ³ 03.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna array contendo o Grupo de aprovacao para o Pedido  ³±±
±±³          ³ de Compras, conforme tabela SCR.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ _cPedido - Numero do Pedido de Compras.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ _aGrpAprov    - Array contendo as seguintes informacoes:   ³±±
±±³          ³ _aGrpAprov[1] - Filial corrente                            ³±±
±±³          ³ _aGrpAprov[2] - Numero do Pedido de Compra                 ³±±
±±³          ³ _aGrpAprov[3] - Nivel de Aprovacao                         ³±±
±±³          ³ _aGrpAprov[4] - Usuario de Aprovacao                       ³±±
±±³          ³ _aGrpAprov[5] - Codigo de Status da Aprovacao              ³±±
±±³          ³ _aGrpAprov[6] - Descricao Status da Aprovacao              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo SIGAWF                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function GrpAprov( _cPedido )
Local _aAreaSCR := GetArea("SCR")
Local _aGrpAprov:= {}
Local _cStatus  := ""

dbSelectArea("SCR")
dbSetOrder(1)
dbSeek( xFilial("SCR") + 'PC'+_cPedido+SPACE(44) )

while !eof() .and. SCR->CR_FILIAL + SCR->CR_NUM == xFilial("SCR") + _cPedido
	Do Case
		Case SCR->CR_STATUS == "01"
			_cStatus := "Nivel Bloqueado"
		Case SCR->CR_STATUS == "02"
			_cStatus := "Aguardando Liberação"
		Case SCR->CR_STATUS == "03"
			_cStatus := "Nivel Aprovado"
		Case SCR->CR_STATUS == "04"
			_cStatus := "Pedido Bloqueado"
		Otherwise
			_cStatus := ""
	EndCase
	aAdd( _aGrpAprov, { SCR->CR_FILIAL, SCR->CR_NUM, SCR->CR_NIVEL, SCR->CR_USER, SCR->CR_STATUS, _cStatus } )
	dbSkip()
end

RestArea( _aAreaSCR )
Return _aGrpAprov


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ BuscaNom   Autor ³ Business Intelligence ³ Data ³ 13.09.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Nome do Usuario                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo SIGAWF                                              ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function BuscaNom(_cCodDest)
Local _cNomeAP
Local _calias := Alias()
Local _nOrder := IndexOrd()
Local _nRecno := Recno()

PswOrder(1)
if PswSeek(_cCodDest,.t.)
	aInfo     := PswRet(1)
	if _cCodDest == "000000"
		_cNomeAP := "Administrador"
	else
		_cNomeAP   := aInfo[1,2]
	endIf
endif
dbSelectArea(_cAlias)
dbSetOrder(_nOrder)
dbGoto(_nRecno)
Return Lower(_cNomeAP)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ CMT      ³ Autor ³ Business Intelligence ³ Data ³ 26.09.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Consumo Medio Trimestral Consid SD3              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo SIGAWF                                              ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//Funcao para teste do CMT
User function TesteCMT
U_CMT(_cProd)
Return

User Function CMT(_cproduto)
//Local _calias := Alias()
//Local _nOrder := IndexOrd()
//Local _nRecno := Recno()

//Local _nMes := month(ddatabase)
Local _nCMT := 0
/*
//Cadastro de Demandas - Substituido pelo calculo do SD3
dbSelectArea("SB3")
dbSetOrder(1)
if dbSeek(xFilial("SB3")+ _cproduto)
_nCMT := 0
for _ni := 1 to 3
_nMesRet := _nMes - _ni
if _nMesRet < 01
_nMesRet := _nMes + 12 - _ni
endif
_nCMT += &("SB3->B3_Q"+STRZERO(_nMesRet,2))
next
endif
*/
dbSelectArea("SD3")

cIndexD3 := CriaTrab(nil,.f.)

IF GETMV("MV_FILCMT")
	cFiltro := "D3_COD == '"+_cproduto+"' .AND. DTOS(D3_EMISSAO) >= '"+DTOS(DDATABASE - 90)+ "' .AND. D3_TM > '500'"
ELSE
	cFiltro := "D3_FILIAL == '"+XFILIAL("SD3")+"' .AND. D3_COD == '"+_cproduto+"' .AND. DTOS(D3_EMISSAO) >= '"+DTOS(DDATABASE - 90)+ "' .AND. D3_TM > '500'"
ENDIF

IndRegua("SD3",cIndexD3,"D3_FILIAL+D3_COD+DTOS(D3_EMISSAO)",,cFiltro,,.F.)
nIndex := RetIndex("SD3")
#IFNDEF TOP
	dbSetIndex(cIndexD3+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)
dbSelectArea("SD3")
dbGoTop()

While ! EOF()
	If !Empty(SD3->D3_ESTORNO)
		dbSkip()
		Loop
	Endif
	
	_nCMT := _nCMT + SD3->D3_QUANT
	
	dbSelectArea("SD3")
	dbSkip()
Enddo

DBSelectArea("SD3")
DBCloseArea()

FERASE(cIndexD3+ORDBAGEXT())
//dbSelectArea(_cAlias)
//dbSetOrder(_nOrder)
//dbGoto(_nRecno)

Return Round(_nCMT / 3,2)

/*/

±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Ausencia ³ Autor ³ Business Intelligence ³ Data ³ 03.07.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se Aprovador utilizado para controle de  alçadas  ³±±
±±³          ³ encontra-se ausente da empresa, em caso afirmativo define  ³±±
±±³          ³ procura um substituto para continuidade no processo.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ _cUser   - ID do usuario responsavel pela aprovacao.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ _cSubst  - ID do usuario substituto                        ³±±
±±³          ³ _nHUteis - Tempo em Horas Uteis para aprovacao             ³±±
±±³          ³ _nQtdEnv - Nivel de Aprovacao                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo SIGAWF                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

// Funcao para teste da ausencia

User Function Ausencia( _cUser, _cSup )
Local _aAreaSAK := GetArea("SAK")
Local _cSubst   := _cUser
Local _nHUteis
Local _lValido := .F.

ConOut(_cUser,_cSup)

While !_lValido .and. !Empty(_cUser)
	
	dbSelectArea("SAK")
	dbSetOrder(2)
	dbSeek( xFilial("SAK") + _cUser )
	
	_lSup := .F.
	if _cSup == "SUP"
		_cSubst := SAK->AK_APROSUP
		dbSelectArea("SAK") // Redefine novo aprovador caso ocorra rotina de timeout
		dbSetOrder(1)    //pelo AK_COD
		dbSeek( xFilial("SAK") + _cSubst )
		_lSup := .T.
		_cSup := ""
	elseif dDataBase >= SAK->AK_INIAUS .and. dDataBase <= SAK->AK_FIMAUS
		// Aprovador esta ausente, procura substituto
		if empty( SAK->AK_CODSUB )
	    	_cSubst := SAK->AK_APROSUP
		else
			_cSubst := SAK->AK_CODSUB
		endif
		_lSup := .T.
		dbSelectArea("SAK") // Redefine novo aprovador caso ocorra rotina de timeout
		dbSetOrder(1)
		dbSeek( xFilial("SAK") + _cSubst )
	endif
	// Nova validacao do novo usuario
	if dDataBase >= SAK->AK_INIAUS .and. dDataBase <= SAK->AK_FIMAUS
		_lValido := .F.
	else
		_lValido := .T.
	endif
	// Busca USER Siga com base no AK_COD
	_cSubst  := iif(_lSup == .T.,U_RetAKUsr(_cSubst) ,_cSubst)
	_cUser   := _cSubst
EndDO
_nHUteis:= SAK->AK_HRUTEIS
_nQtdEnv:= SAK->AK_REENVIO

RestArea( _aAreaSAK )

u_console("-----------Para quem vai valido "+_cSubst)
Return {_cSubst , _nHUteis, _nQtdEnv }

User Function RetAkUsr(_cCod)

Local _cAlias := GetArea()
_nReqAny   := recno()

DbSelectArea("SAK")
DBSETORDER(1)
DbSeek ( xFilial("SAK") + _cCod )
_cUsr := SAK->AK_USER
u_console("USUARIO :: "+_cusr)

RestArea(_cAlias)
DbGoto(_nReqAny)

Return _cUsr

User Function Console(_ctxt,_cArq)

if _ctxt == NIL
	_ctxt := 'nulo'
endif
if _cArq == NIL
	_cArq := 'conout.log'
endif

nHdl2:= FOPEN("\workflow\"+_cArq,2)
IIF(nHdl2 > 0,,nHdl2:=MSFCREATE("\workflow\"+_cArq,0))
fseek(nHdl2,0,2)
_cLogBody := DTOC(ddatabase) +" @ "+ time() +" "+ _cTxt + chr(13) + chr(10)
Fwrite(nHdl2,_cLogBody,len(_cLogBody))
FCLOSE(nHdl2)

Return



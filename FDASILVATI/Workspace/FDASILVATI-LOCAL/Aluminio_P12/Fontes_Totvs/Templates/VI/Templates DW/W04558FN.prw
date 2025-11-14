//#include "rwmake.ch"
#include "FiveWin.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณW04558FN  บAutor  ณJoao Marcelo        บ Data ณ  08/15/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Este programa contem todas as funcoes desenvolvidas para   บฑฑ
ฑฑบ          ณ uso especifico deste processo do WF.                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณ Felipe Fernandes - Geracao do Template                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Templates BI                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
//--------------------- TESTES

Template Function WF()
	T_AC({'99',1})    // ENVIO DE EMAIL

Template Function WF1()
	T_AC({'99',2})    // retorno resposta

Template Function WF2()
	T_AC({'99',3})    // reprovado
                 
Template Function WF3()
	T_AC({'99',4})    // aprovado

Template Function WF4()
	T_AC({'99',5})    // notificacao limite esgotado            
	

Template Function WF5()
Local cTitle, cBody

		PREPARE ENVIRONMENT Empresa "99" Filial "01"

		cTitle  := "Administrador do Workflow : NOTIFICAวรO" 
		cBody	:= REPLICATE('*',80) + CHR(10) + CHR(13)
		cBody	+= Dtoc(MSDate()) + " - " + Time() + ' * TESTE'+ CHR(10) + CHR(13)
		cBody	+= REPLICATE('*',80) 

		T_NotifyAdm(cTitle, cBody)
		RETURN	

//--------------------- ENVIO / RECEBIMENTO

Template Function REC()
	T_WFRECMAIL({'99'})

Template Function SEND()
	T_WFSENDMAIL({'99'})

//------------------------------------------------------------------------
// ENVIO DE EMAIL
//------------------------------------------------------------------------

Template Function WFSENDMAIL(aParam)
	If aParam == Nil .OR. VALTYPE(aParam) == "U"
		ConOut("Parametros nao recebidos => SENDMAIL(cEmp)" )
		RETURN
	EndIf
	
	ConOut('SENDMAIL() /' + aParam[1] )
	
	WFSENDMAIL({aParam[1],"01"})
	RETURN

//------------------------------------------------------------------------
// RETORNO DO WORKFLOW
//------------------------------------------------------------------------

Template Function WFRECMAIL( aParam )
	IF aParam == Nil .OR. VALTYPE(aParam) == "U"
		ConOut("Parametros nao recebidos => RECMAIL()")
		RETURN
	EndIf
	
	ConOut('RECMAIL() /' + aParam[1] )
	
	WFReturn({aParam[1],"01"})
	RETURN


//------------------------------------------------------------------------
// PARAMETROS DE FINANCEIRO - TITULOS EM ABERTO E TITULOS RECEBIDOS
//------------------------------------------------------------------------

Template Function FIC_WF
	
	Pergunte("FIC_WF")
	
   	ConOut("FIC_WF - Alterado parametro por " + RetCodUsr()+'-'+UsrRetName())
Return
                                                                       
//------------------------------------------------------------------------
// NOTIFYADMIN
//------------------------------------------------------------------------

Template Function NotifyAdm(cTitle, cBody)
Local oWf
	oWF := TWFObj()
	oWF:oMail:NotifyAdmin( cTitle, cBody)
	RETURN

//------------------------------------------------------------------------
// SEMAFORO
//------------------------------------------------------------------------

Template Function SEMAFORO(Params)
Local nHdl 	:= 0                  
Local cFile := ""

    IF Params == Nil .OR. ! ValType(Params) $ "N|C" 
    	ConOut("SEMAFORO - Parametro invalido")
    	RETURN
    ENDIF            

	IF VALTYPE(Params) == "C"	// Quando for caracter - fecha o semaforo
		cFile := TRIM(Params) + ".LCK"
		       
		IF !FILE(cFile)
			nHdl:=MSFCREATE(cFile,0)
			fClose(nHdl)
		ENDIF
			
		While .T.
			nHdl := FOPEN(cFile , 16)
			IF nHdl > 0
			   	EXIT
			ENDIF			    
		    
			SLEEP(5000)
		END
	ENDIF
	
	IF VALTYPE(Params) == "N"	// Quando for numerico - abre o semaforo
		fClose(Params)
	ENDIF
	
	RETURN IIF(nHdl <> 0, nHdl, Nil)
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC        บAutor  ณMicrosiga           บ Data ณ  08/15/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ WORKFLOW PEDIDO DE COMPRAS - EMPRESA 01 	                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function AC( aParam )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณO comando abaixo faz a verificacao se o template tem autorizacao para funcionar.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//CHKTEMPLATE("VIAC") 

	If aParam == Nil .OR. VALTYPE(aParam) == "U"
		ConOut("Parametros nao recebidos => AC()" )
		RETURN
	EndIf
	
	Prepare Environment Empresa aParam[1] Filial '01' 
	                                                   
	CHKFILE("SM0")
	
	DBSelectArea("SM0")
	DBSetOrder(1)
	DBSeek(aParam[1],.F.)
	
	ConOut('AC() /' + aParam[1] )
	
	WHILE !SM0->(EOF()) .AND. SM0->M0_CODIGO == aParam[1] 
		cFilAnt	:= SM0->M0_CODFIL
	
		ConOut('AC() /' + aParam[1] + cFilAnt)
		
		T_W04558AC(aParam[2])	// PROCESSO WORKFLOW APROVACAO DE CREDITO
		SM0->(DBSkip())
	END
	RETURN

	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSTOD  บAutor  ณMicrosiga           บ Data ณ  08/15/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ 
ฑฑบ          ณ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function STOD(_cData)
	local _dData
	
	_dData := ctod(substr(_cData,7,2) + "/" + substr(_cData,5,2) + "/" + substr(_cData,1,4))
	
	return(_dData)
	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCONSOLE   บAutor  ณMicrosiga           บ Data ณ  08/15/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ 
ฑฑบ          ณ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function Console(_ctxt)
	local _ctxt
	
	if _ctxt == NIL
		_ctxt := 'nulo'
	endif
	
	CONOUT(_cTXT)
	
	nHdl2:= FOPEN("conout.log",2)
	IIF(nHdl2 > 0,,nHdl2:=MSFCREATE("conout.log",0))
	fseek(nHdl2,0,2)
	
	_cLogBody := ''
	_cLogBody += DTOC(DATE()) +" @ "+ TIME() +" "+ _cTxt + chr(13) + chr(10)
	Fwrite(nHdl2,_cLogBody,len(_cLogBody))
	
	_cLogBody := replicate('-',80) + chr(13) + chr(10)
	Fwrite(nHdl2,_cLogBody,len(_cLogBody))
	
	FCLOSE(nHdl2)
	Return

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun...o ณ ConsisteData ณ Autor ณ Business Ingelligence ณ Data ณ 01.01.00 ณฑฑ
ฑฑรฤฤฤฤฤฤฤมฤฤยฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri...o ณ Calcula o horario de Time-out, considerando hora util       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Modulo SIGAWF                                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function GetTimeOut(dData,cTime,Periodo)
Local saldo 	:= 0
Local HoraDe	:= GetNewPar("MV_WFHORAI","00:00")
Local HoraAte	:= GetNewPar("MV_WFHORAF","24:00")

IF dData == Nil
	dData	:= MSDATE()
ENDIF

NowData := dData

IF cTime == Nil
	cTime 	:= Time()
	NowHora := Val(Left(cTime,2)) + Val(Substr(cTime,4,2))/60
Else                                                                
	NowHora := Val(Left(cTime,2)) + Val(Substr(cTime,4,2))/60	
ENDIF        

IF Periodo == Nil
	Periodo := "24:00"
ENDIF

pi := Val(Left(HoraDe,2)) + Val(Substr(HoraDe,4,2))/60
pf := Val(Left(HoraAte,2)) + Val(Substr(HoraAte,4,2))/60

horasuteis 		:= pf - pi
horasinuteis 	:= 24 - (pf - pi)

periodo := Val(Substr(periodo,1,2)) + Val(Substr(periodo,4,2))/60
 
_dDay :=  DataValida(nowdata, .T.)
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
 
_nDias    := Int(saldo/24)
_nHoras   := mod(int(saldo),24)
 
_nsaldo   := int(saldo)
if _nSaldo > saldo
 _nSaldo := _nSaldo - 1
endif
 
_nMinutos := round((saldo-int(saldo))*60,0)

dDataTimeout := dData + _nDias
cHoraTimeOut := cHoraTimeOut := STRZERO(Val(Left(cTime,2)) + _nHoras,2) + ":" + STRZERO(Val(Substr(cTime,4,2)) + _nMinutos,2) + ":00"

RETURN {dDataTimeOut, cHoraTimeOut}


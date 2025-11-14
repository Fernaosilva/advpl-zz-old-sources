#include "rwmake.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"

/*-----------------------------------------------------------------------------+
* Programa  * SWKFS001  º Business Inteligence         * Data ³  27/06/2002    *
*------------------------------------------------------------------------------*
*Objetivo   * Arquivo de Controle de Processos do Workflow do Pedido de        *
*           * Compra				                                           *
+------------------------------------------------------------------------------+
| Parametros| _nOpcao =  1   - Envio                                           |
|           |            2   - Retorno da Liberacao pelo SIGAWF/AP5            |
|           |            3   - Time-out                                        |
*---------------------------------------------------------------------------- */

User Function SWKFS001(_nOpcao, _cPedido, _cNivel, _cUltenv, oProcess)

Local _calias := Alias()
Local _nOrder := IndexOrd()
Local _nRecno := Recno()
Local _cCC    := '' ,i,n,_nTimeOut 

Local _lTimeout := .T.
Local _lReturn  := .T.
Local _lForn    := .F.
Local _cTout    := "1"

chkfile("SC1")
chkfile("SC7")
chkfile("SC8")
chkfile("SCE")
chkfile("SCR")
chkfile("SA2")
chkfile("SAK")
chkfile("SB1")
chkfile("SD1")
chkfile("SD3")
chkfile("SI1")
chkfile("SI3")
chkfile("SE4")
Do Case
	Case _nopcao == 1 // Envio
		if len(_cPedido) == 8
			cFilAnt  := left(_cPedido,2)
    		_cPedido := rigHT(_cPedido,6)
			U_console("1-----> Filial e Pedido ativos ------->" +cFilant+_cpEDIDO +"::")
		endif
		_aDest := U_DefDest(_cpedido,"","")
		//U_console("1-----> _aDest[1] : "+_ADEST[1])
		if _aDest[6] == 1
			oProcess  := U_MontaEml("H2", _cPedido, _aDest[2], _aDest[3],"Liberação Automática", oProcess) 
			_cSubject := "Pedido de Compra nº " + _cPedido + " liberado"
		    _lReturn  := .F.                     
		    _lForn    := .T.
		    _lTimeout := .F.
		elseif _aDest[6] == 2
			Return
		else
			_csubject := "Processo de Liberação - Pedido de Compra nº " + _cPedido
			oProcess  := U_MontaEml("H1", _cPedido, _aDest[2], _aDest[3], "seek",oProcess) 
//			oProcess:attachfile("\workflow\detalhes do pedido "+alltrim(cfilant+_cPedido)+".htm")
		endif
		
	Case _nopcao == 2 // Retorno (Liberação e Rejeição)
		oProcess:aAttFiles := {}
		U_console("2------->Passo 1") 
		cFilAnt 	:= oProcess:oHtml:RetByName("CR_FILIAL")
		_cNivel 	:= oProcess:oHtml:RetByName("CR_NIVEL")
		_cAprovacao := oProcess:oHtml:RetByName("APROVACAO")
		_cAprovador := oProcess:oHtml:RetByName("APROVADOR")
		_cObs       := oProcess:oHtml:RetByName("CR_OBSWF")   
		_cPedido	:= padr(oProcess:oHtml:RetByName("C7_NUM"),6)
//	    conout("carqtab :"+carqtab)
	    conout("cfilant :"+cfilant)
	    conout("2----->chave SCR :"+ xFilial("SCR") +":"+ Padr(_cPedido,6) +":"+ _cNivel)
		_cRet		:= oProcess:cRetFrom  // trocar por uid
     	dbselectarea("SCR")
 		dbsetorder(1)
 		if dbSeek( xFilial("SCR") + 'PC'+Padr(_cPedido,6)+SPACE(44) + _cNivel )
        	IF SCR->CR_STATUS <> '02' 
        		U_console("2----------> passo 2")
        		Return
        	ENDIF
 		else
 			Return
 		endif
 		_cRetOK := ""
 		for n := 1 to Len(_cRet)
  			if Subst(_cRet, n ,1) == "<"
   				_cRetOK := ""
  			else
   				_cRetOK := _cRetOK + Subst(_cRet, n ,1)
  			endif
 		next
 		_cRetOK := Subst(_cRetOK,1,Len(_cRetOK)-1)
		// busca eml.
		//U_MAILCONF(_cRetOK,_cAprovacao,_cPedido,"PC")    
		
		_aDest := U_DefDest(_cPedido,_cNivel,_cAprovador,_cAprovacao,_cObs) 
		If _cAprovacao == "S"       
		    if _aDest[6] == 1                                  
				oProcess  := U_MontaEml("H2",_cpedido, _aDest[2], _aDest[3],_cObs, oProcess)
				_cSubject := "Pedido de Compra nº " + _cPedido + " liberado"
	    		_lReturn  := .F.
	    		_lForn    := .T.
	    		_lTimeout := .F.
	    	elseif _aDest[6] == 2
				Return
		    else
				oProcess  := U_MontaEml("H1",_cpedido, _aDest[2], _aDest[3], _cObs, oProcess)
				_cSubject := "Processo de Liberação - Pedido de Compra nº " + _cPedido
//		    	oProcess:attachfile("\workflow\detalhes do pedido "+alltrim(cfilant+_cPedido)+".htm")
		    endif
		Else
			oProcess  := U_MontaEml("H2",_cpedido, _aDest[2],_aDest[3],_cObs, oProcess)
			_cSubject := "Pedido de Compra nº " + _cPedido + " Rejeitado."
    		_lReturn  := .F.
    		_lTimeout := .F.     
    		oProcess:oHtml:ValByName( "compobs", '' )
    		oProcess:oHtml:ValByName( "fornobs", '' )
		Endif
	Case _nopcao == 3 // Time-out
	    U_CONSOLE("Iniciando TimeOuts")
		_lTimeout := .F.
		dbSelectArea('SCR')
		dbSetOrder(1)
		dbSeek( xFilial("SCR") + 'PC'+Padr(_cPedido,6)+SPACE(44) + _cNivel )
        IF SCR->CR_STATUS <> '02'
        	Return
        ENDIF
        U_CONSOLE(_cUltenv)
	   	IF _cUltenv <> "0"  // DeadLine ultimo reenvio
	   		DBSelectArea("SC7")
			DbSetOrder(1)  
			IF DBSeek ( xFilial("SC7") + _cpedido )
				if _cUltenv == "1" 
				    U_CONSOLE("PEDIDO" + _CPEDIDO)
				    U_CONSOLE("NIVEL" + _CNIVEL)
				    ConOut("1")
					_aDest    := U_DefDest(_cpedido,_cNivel,"SUP")
		   	    	oProcess  := U_MontaEml("H1", _cpedido, _aDest[2], _aDest[3],"seek" ,NIL) 
				    _cSubject := "Processo de Liberação expirado por time-out - PC nº " + _cPedido + "."
		   	    	_lTimeout := .T.
					_cTout    := str(val(_cTout) + 1)
	   	    	    u_console("tout" + _cTout)
				    ConOut("2")	   	    	    
//	   	    	    oProcess:attachfile("\workflow\detalhes do pedido "+alltrim(cfilant+_cPedido)+".htm")	
	   	    	else  // veio com 2
	   	    		U_MailConf(U_BuscaEml(SC7->C7_USER),,SC7->C7_NUM,"END")    
	   	    		Return
	   	    	endif
	   	    ELSE
	   	        RETURN
	   	    ENDIF
	   	ELSE    //reenvio
        	_aDest := U_DefDest(_cpedido,_cNivel,"")
			oProcess  := U_MontaEml("H1", _cpedido, _aDest[2], _aDest[3], "seek" ,oProcess) 
			_cSubject := "Processo de Liberação - Pedido de Compra nº " + _cPedido +" reenvio."
//			oProcess:attachfile("\workflow\detalhes do pedido "+alltrim(cfilant+_cPedido)+".htm")	
		ENDIF
	Case _nopcao == 4 // Manual Aprovacao
		_aDest := U_DefDest(_cPedido,_cNivel,,"S",)
		if _aDest[6] == 1
			oprocess  := U_MontaEml("H2", _cPedido, _aDest[2], _aDest[3],"Liberacao Manual" ,oProcess) 
			oProcess:aAttFiles := {}
			_cSubject := "Pedido de Compra nº " + _cPedido + " liberado"
    		_lReturn  := .F.
    		_lForn    := .T.
    		_lTimeout := .F.
		elseif _aDest[6] == 2
			Return
		else
			oProcess  := U_MontaEml("H1", _cPedido, _aDest[2], _aDest[3],  "seek" , oProcess) 
			_csubject := "Processo de Liberação - Pedido de Compra nº " + _cPedido
//			oProcess:attachfile("\workflow\detalhes do pedido "+alltrim(cfilant+_cPedido)+".htm")
		endif 
	Case _nopcao == 5 // Manual Reprovacao
		_aDest := U_DefDest(_cPedido,_cNivel,,"N",)
		if _aDest[6] == 1
			oprocess  := U_MontaEml("H2", _cPedido, _aDest[2], _aDest[3],"Reprovacao Manual" ,oProcess) 
			_cSubject := "Pedido de Compra nº " + _cPedido + " reprovado"
    		_lReturn  := .F.
    		_lTimeout := .F.
    		oProcess:oHtml:ValByName( "compobs", '' )
    		oProcess:oHtml:ValByName( "fornobs", '' )
		elseif _aDest[6] == 2
			Return
		else
			Return
		endif 
EndCase
ConOut("3")
_cMailTo := _aDest[1]
_nQtdEnv := _aDest[4]
_nHUteis := _aDest[5]       

if .F. //_lForn
	_cBuscaA2 := Posicione("SC7",1,xFilial("SC7")+_cPedido,"C7_FORNECE")   
	dbselectarea("SA2")
	dbsetorder(1)
	if dbseek(xFilial("SA2")+_cBuscaA2)
		if SA2->A2_RECMAIL $ ('S/s/T/Y/y')
			_cCC := SA2->A2_EMAIL
			u_console(' cópia para fornecedor '+ _cCC)
			oProcess:oHtml:ValByName( "compobs", 'Sr. Comprador, Pedido de Compra já foi encaminhado para o fornecedor por e-mail')
			oProcess:oHtml:ValByName( "fornobs", 'Sr. Fornecedor, Esta é a confirmação do aceite deste pedido')
			
	    ELSE
			oProcess:oHtml:ValByName( "compobs", 'Sr. Comprador, favor encaminhar este Pedido de Compra para o Fornecedor: '+SA2->A2_NOME+', pelo Fax: '+SA2->A2_FAX )
			oProcess:oHtml:ValByName( "fornobs", '' )
			
		Endif
	 Endif
Endif
ConOut("4")
If _ltimeout
	oProcess:bTimeOut := {}
	aInterv := U_calchora(_nQtdEnv, _nHUteis)
	for _nTimeOut := 1 to _nQtdEnv+1 
		aHoras := U_ConsisteData(aInterv[_nTimeOut])
		aAdd(oProcess:bTimeOut, {'U_SWKFS001(3,"'+_cPedido+'","'+_aDest[3]+'","'+IIf(_nTimeOut=_nQtdEnv+1 ,_cTout+'")','0")'), aHoras[1] , aHoras[2] ,aHoras[3] })
	next
Else
	oProcess:lTimeOut := .F.
    oProcess:bTimeOut := {}
Endif                    
ConOut("5")
if _lReturn 
   	oProcess:bReturn  := "U_SWKFS001(2,,,)"
else
   	oProcess:bReturn  := ""       
   	_cBuscaC1		  := Posicione("SC7",1,xFilial("SC7")+_cPedido,"C7_NUMSC")  
	if !Empty(_cBuscaC1)
		_cEmlSolic := U_BuscaEml(Posicione("SC1",1,xFilial("SC1")+_cBuscaC1,"C1_USER"))
		_cCC += iif(Empty(_cCC),_cEmlSolic,';'+_cEmlSolic )
    endif
endif
ConOut("6")
u_console("::START:: Rotina->"+str(_nOpcao)+" <#Vai enviar->"+_csubject+" <-Para-> "+_cMailto)
oProcess:cSubject := _csubject
oProcess:cTo      := _cMailTo
if !Empty(_cCC)
	oProcess:cCC  := _cCC
endif           
oProcess:nEncodeMime := 2
oProcess:Start()
dbSelectArea(_cAlias)
dbSetOrder(_nOrder)
dbGoto(_nRecno)
Return

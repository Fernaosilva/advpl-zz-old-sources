#Include "rwmake.ch"
#Include "TbiConn.ch"
#Include "TbiCode.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Rcomw12  บAutor  ณ Valdir Faria       บ Data ณ  Dez/2007   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processa o retorno do job enviado pelo programa rcomw11 refบฑฑ
ฑฑao prazo de entrega. - PDconfirma.htm                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown - MR - Inntecnet                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function Rcomw12(aParams,oProcess)	

WfPrepEnv( aParams[1], aParams[2] )
ChkFile("SC7")
U_CONSOLE("12 - Processa O RETORNO DO EMAIL ")
U_CONSOLE("12 - Semaforo Vermelho" )
_cPedido  := ""
_aDEntre  := {}     
_aPedItem := {}
_cNumConf := "" 
IF oProcess <> NIL

	//cFilAnt		:= alltrim(oProcess:oHtml:RetByName("CFILANT"))
	cChaveSCR	:= Alltrim(oProcess:oHtml:RetByName("C7_FILIAL"))+alltrim(oProcess:oHtml:RetByName("C7_NUM"))
	cWFID     	:= alltrim(oProcess:oHtml:RetByName("WFID"))		
	oProcess:Finish() // FINALIZA O PROCESSO
        _cNumConf:=""
	U_CONSOLE("12 - Chave :" + cChaveSCR)
	//U_CONSOLE("11 - OPC   :" + cOPC)
	//ConOut('cObs: '+cObs)
		
Else
	cFilAnt		:= '01'
	cChaveSCR	:= '03SC908045'
	cWFID       := ""
ENDIF
DBSelectArea("SC7")
DBSetOrder(1)
DBSeek(cChaveSCR)
IF TRIM(SC7->C7_WFID) <> TRIM(cWFID) .OR. !Found()
	    //"Este processo nao foi encontrado e portanto deve ser descartado
	    // abre uma notificacao a pessoa que respondeu
	    _lFound := Found()
	    U_CONSOLE("12 - Primeira Critica F: "+IIF(!FOUND(),"Sim","Nao") )
	    U_CONSOLE("12 - Segunda Critica F: "+IIF(TRIM(SC1->C1_WFID) <> TRIM(cWFID),"Sim","Nao") )
	    Return .T.
Else
	    U_CONSOLE("Retorno da data: "+oProcess:oHtml:RetByName("xDDATABASE"))	
	    DbSelectArea("SC7")
	    IF CTOD(oProcess:oHtml:RetByName("xDDATABASE"))-dDatabase=0
               _aData1 :=oProcess:oHtml:RetByName("it.t19")
               _aAprov :=oProcess:oHtml:RetByName("it.Chk1")
	       For _nInd := 1 To Len(oProcess:oHtml:RetByName("it.Chk1"))
		       ConOut('oProcess:oHtml:RetByName("it.Chk1")[_nInd] -> '+oProcess:oHtml:RetByName("it.1")[_nInd])  
    	       DbSelectArea("SC7")
		       DbSetOrder(1)
	           If DbSeek( oProcess:oHtml:RetByName("C7_FILIAL")+oProcess:oHtml:RetByName("C7_NUM")+oProcess:oHtml:RetByName("it.1")[_nInd] )
	              If Alltrim(SC7->C7_WFID)  = Alltrim(cWFID)
                         If Empty(_cPedido) 
	                        _cPedido:= SC7->C7_FILIAL+SC7->C7_NUM
                            _cNumConf:=IF(Empty(SC7->C7_CEDATA1).and.Empty(SC7->C7_CEDATA2),"1a.",IF(!Empty(SC7->C7_CEDATA1).and.Empty(SC7->C7_CEDATA2),"2a.","3a." ))           	    
                         Endif 
       	                 AADD(_aDEntre,Dtoc(SC7->C7_DATPRF))
                         AADD(_aPedItem,SC7->C7_NUM+SC7->C7_ITEM)
      	                 If Reclock("SC7",.f.)
		    	            If oProcess:oHtml:RetByName("it.Chk1")[_nInd] == 'S' .OR. oProcess:oHtml:RetByName("it.vai")[_nInd] == 'N'
			                   SC7->C7_CECONFD := 'S' 
                            Else
           	                   _dData3:=If(!Empty(SC7->C7_CEDATA1),SC7->C7_CEDATA1,CTOD("//"))
           	                   _dData2:=SC7->C7_DATPRF
           	                   _dData1:=CtoD(oProcess:oHtml:RetByName("it.t19")[_nInd])
                               If Empty(SC7->C7_CEDATA2)           	   
                                  SC7->C7_CECONFD := 'N'
                                  SC7->C7_CEDATA2 := _dData3
                                  SC7->C7_CEDATA1 := _dData2
                                  SC7->C7_DATPRF  := _dData1
                                  SC7->C7_CEULTHO := ""
           	                   Else
           	                      SC7->C7_CE_FERW := '1'
           	                   Endif
                            Endif
		                 EndIf
                         dbUnlock()
	              Endif	
	           Else
		           ConOut('Chave NAO Encontrada.')
	           EndIf
		
		           	        /*/
           	  cExec := " UPDATE " +RetSqlName('SC7')+" SET C7_CECONFD = 'S' "
           	  cExec += " WHERE C7_FILIAL = '"+oProcess:oHtml:RetByName("C7_FILIAL")+"' "
           	  cExec += " AND   C7_ITEM    = '"+(oProcess:oHtml:RetByName("it.1")[_nInd])+"' "
           	  cExec += " AND   C7_NUM    = '"+oProcess:oHtml:RetByName("C7_NUM")+"' "
           	  cExec += " AND   D_E_L_E_T_<> '*' "
           	  cExec += " AND   C7_WFID  = '"+TRIM(cWFID)+"' "	   
           	  TcSqlExec( cExec )
           	  TcSqlExec( "COMMIT" )
		           	        
           	  cExec := " UPDATE " +RetSqlName('SC7')+" SET C7_CECONFD = 'N', C7_CEDATA2='"+ _dData3+"', C7_CEDATA1'"+_dData2+"', C7_DATPRF'"+_dData3 +"' "
           	  cExec += " WHERE C7_FILIAL = '"+oProcess:oHtml:RetByName("C7_FILIAL")+"' "
           	  cExec += " AND   C7_ITEM    = '"+(oProcess:oHtml:RetByName("it.1")[_nInd])+"' "
           	  cExec += " AND   C7_NUM    = '"+oProcess:oHtml:RetByName("C7_NUM")+"' "
           	  cExec += " AND   D_E_L_E_T_<> '*' "
           	  cExec += " AND   C7_WFID  = '"+TRIM(cWFID)+"' "	   
           	  TcSqlExec( cExec )
           	  TcSqlExec( "COMMIT" )
                  cExec := " UPDATE " +RetSqlName('SC7')+" SET C7_CE_FERW = '1' "
           	  cExec += " WHERE C7_FILIAL = '"+oProcess:oHtml:RetByName("C7_FILIAL")+"' "
           	  cExec += " AND   C7_ITEM    = '"+(oProcess:oHtml:RetByName("it.1")[_nInd])+"' "
           	  cExec += " AND   C7_NUM    = '"+oProcess:oHtml:RetByName("C7_NUM")+"' "
           	  cExec += " AND   D_E_L_E_T_<> '*' "
           	  cExec += " AND   C7_WFID  = '"+TRIM(cWFID)+"' "	   
           	  TcSqlExec( cExec )
           	  TcSqlExec( "COMMIT" )/*/
		
	       Next
	       If !Empty(_cPedido)
                  U_Rcomw15(aParams,_cPedido,_aData1,_aAprov,_aDEntre,_cNumConf,_aPedItem)
  	              _cPedido  :=""
                  _aDEntre  :={}
                  _aPedItem :={} 
	       Endif
	    Else
	        U_CONSOLE("12 - Data Invalida" )
	    Endif    
Endif
_lProcesso := .T.
U_CONSOLE("12 - Semaforo Verde" )
Return


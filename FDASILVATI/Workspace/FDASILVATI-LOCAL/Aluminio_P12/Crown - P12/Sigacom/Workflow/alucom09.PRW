/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ALUCOM09 บAutor  ณLuiz Cesar Silva    บ Data ณ 09/09/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processa o retorno do job enviado pelo programa rcomw17 refบฑฑ
ฑฑบ          ณ Envio do pedido PDConfirma2.htm                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Crown - MRC                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function ALUCOM09(_aParams,_oProcess)	

Local _cFilial		:= ""
Local _cMailComp	:= GETMV("CE_MAILCMP")
Local _cPedido		:= ""
Local _cRWFForne :=GETMV("CE_CERECWF")

WfPrepEnv( _aParams[1], _aParams[2] )
ChkFile("SC7")
U_CONSOLE("18 - Processa O RETORNO DO EMAIL ")
U_CONSOLE("18 - Semaforo Vermelho" )

If _oProcess <> NIL
	_cChaveSCR	:= Alltrim(_oProcess:oHtml:RetByName("C7_FILIAL"))+alltrim(_oProcess:oHtml:RetByName("C7_NUM"))
	_cWFID     	:= alltrim(_oProcess:oHtml:RetByName("WFID"))		

	_cFilial	:= Alltrim(_oProcess:oHtml:RetByName("C7_FILIAL"))
	_cPedido 	:= Alltrim(_oProcess:oHtml:RetByName("C7_NUM"))
	_oProcess:Finish() // FINALIZA O PROCESSO

	U_CONSOLE("18 - Chave :" + _cChaveSCR)		
Else
	_cFilAnt		:= '01'
	_cChaveSCR	:= '03SC908045'       
	_cWFID       := ""
EndIf

DBSelectArea("SC7")
DBSetOrder(1)
DBSeek(_cChaveSCR)
IF TRIM(SC7->C7_WFID) <> TRIM(_cWFID) .OR. !Found()
	//"Este processo nao foi encontrado e portanto deve ser descartado
	// abre uma notificacao a pessoa que respondeu
	_lFound := Found()
	U_CONSOLE("18 - Primeira Critica F: "+IIF(!FOUND(),"Sim","Nao") )
	U_CONSOLE("18 - Segunda Critica F:  "+IIF(TRIM(SC1->C1_WFID) <> TRIM(_cWFID),"Sim","Nao") )
	Return .T.
Else
	_oProcess:= TWFProcess():New("000009", "Pedido de Compras Respondido")
	_oProcess:NewVersion(.T.)
	_oProcess:NewTask( "Pedido de Compras Respondido", "\WORKFLOW\HTML\PDCONFIRMA3.HTM" ) 
	_oHtml   := _oProcess:oHTML
	_oHtml:ValByName( "CROWN"     , SM0->M0_NOMECOM  )
    _oHtml:ValByName("c1_filial"  , _cFilial)
	_oHtml:ValByName("c1_num"	 , _cPedido)
	    
    //GRAVACAO DO CAMPO NO PEDIDO
    _aArea:=GetArea() 
    SC7->(dbSetOrder(1))
    SC7->(dbSeek(_cFilial+_cPedido))
    
    SA2->(dbsetOrder(1))
    SA2->(dbSeek(xfilial("SA2")+SC7->C7_FORNECE+SC7->C7_LOJA))

    _oHtml:ValByName("c1_fornece"  , SC7->C7_FORNECE)
	_oHtml:ValByName("c1_nome"	  , SA2->A2_NOME)

	_aArea:=GetArea()
	PswOrder(2)
	If PswSeek(SC7->C7_COMPRAD)
		_cMailComp:=PswRet(1)[1][14]
	EndIf
	RestArea(_aArea)   

    While !SC7->(EOF()) .AND. _cFilial+_cPedido == SC7->C7_FILIAL+SC7->C7_NUM
		If RecLock("SC7",.F.)    	
			SC7->C7_CECONFD := "R"
		EndIf
    	SC7->(dbSkip())
    EndDo
    RestArea(_aArea)
           
	If Empty(Alltrim(_cMailComp)) 
		ConOut('SEM EMAIL '+_cNumero)
	Else
		ConOut('WPD : ENVIANDO WF PEDIDO '+_cPedido+' PARA '+_cMailComp)
		_oProcess:cTo      := _cMailComp
		_oProcess:cSubject := "Fornecedor Respondeu Confirmacao do PEDIDO "
		_oProcess:cCC:=nil
		_oProcess:cBCC:=nil
		_oProcess:Start()
		_oProcess:Finish()
	Endif
	
	U_CONSOLE("18 - Semaforo Verde" )
Endif

Return


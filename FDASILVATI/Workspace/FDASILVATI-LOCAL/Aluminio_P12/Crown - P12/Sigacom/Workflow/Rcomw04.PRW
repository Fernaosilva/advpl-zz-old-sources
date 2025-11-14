#include "rwmake.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Rcomw04  บAutor  ณ Sergio Oliveira    บ Data ณ  Jan/2006   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Processo de aprovacao de Solicitacao de Compras.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CROWN                                                      บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLuiz Cesar     ณ14/05/08ณ Correcao de busca do aprovador               ณฑฑ
ฑฑณLuiz Cesar     ณ28/07/08ณ Correcao envio de SC                         ณฑฑ
ฑฑณLuiz Cesar     ณ18/05/09ณ Correcao de inicializacao da variavel cxemailณฑฑ
ฑฑณLuiz Cesar     ณ06/11/09ณ Correcao de erro (processo sem email)        ณฑฑ
ฑฑณFernando Avelarณ24/05/11ณ Enviar e-mail com copia oculta               ณฑฑ
ฑฑศอออออออออออออออฯออออออออฯออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*--------------------------------------------------------------* 
* Alterado por Valdir Faria - Inntecnet - 21/11/2007 *
TIRAR O TRATAMENTO DO PCO - FALTA DEFINIR O CAMPO DISPONIVEL QUE SERA
APRESENTADO NO WORKFLOW "t1.11"
*--------------------------------------------------------------*

*/

User Function Rcomw04(_nOPC, oProcess)

Local _cIndex, _cFiltro, _cOrdem, _lProcesso := .F.
Local _cFilial, _cOPCao, _cObs

Local nSaldo 		:= 0 , 	nSalDif 	:= 0  ,	cTipoLim  	:= ""
Local aRetSaldo 	:={} ,	cAprov    	:= "" , cObs 		:= ""
Local nTotal    	:= 0 , 	cGrupo	 	:= "" , lLiberou	:= .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ1 - Prepara as Solicitacoes para aprovacao            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If _nOPC == 1
	
	U_CONSOLE("1 - Prepara as Solicitacoes a serem enviadas para aprovacao")
	
	CHKfile("SC1")	// Solicitacao de Compras
	CHKFile("SC1",.F.,"TMP")
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Seleciona os registros do SCR - DBF / INDREGUA                         ณ
	//ณ Abre um novo Alias para evitar problemas com filtros ja existentes.    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	_cIndex := CriaTrab(,.F.)
	
	_cFiltro := ""
	_cFiltro += " C1_FILIAL=='" + xFilial('SC1') + "' 	.AND."  // Filial
	_cFiltro += " C1_APROV #'L' .AND. "				// Solicitacao de compra
	_cFiltro += " C1_WF==' '    .AND.  "				// ' '-Nao Enviado / 3-rejeitado por saldo insuficiente no retorno

    _aTipoPro  := &(GETMV("CE_TPPROD"))
	    _lPrimeir:=.t.    
    _nPrimeir:=Len(_aTipoPro)
    For _ii:= 1 to _nPrimeir
	    _cFiltro += IF(_lPrimeir," ("," .or. ")+" Substr(C1_PRODUTO,1,"+STRZERO(Len(ALLTRIM(_aTipoPro[_II])),2,0)+")= '"+ALLTRIM(_aTipoPro[_II])+"' "
	    _lPrimeir:=.f.
	Next
	_cFiltro +=") "
	_cOrdem	 := "C1_FILIAL+C1_NUM"
	
	dbSelectArea("TMP")
	IndRegua("TMP",_cIndex,_cOrdem,,_cFiltro,"") //"Selecionando Registros..."
	
	#IFNDEF TOP
		DbSetIndex(_cIndex+OrdBagExt())
	#ENDIF
	
	DbGotop()
	While !TMP->(Eof())
		_cChave    := TMP->(C1_FILIAL+C1_NUM)
		_cWFId 	   := EnviaSC(TMP->C1_FILIAL, TMP->C1_NUM, TMP->C1_USER, TMP->(C1_FILIAL+C1_NUM), " " )
		_lProcesso := .T.
		
		// Fazer o tratamento quando houver o mesmo usuario na
		// alcada de aprovacao:
		
		DBSelectarea("TMP")
		While !Eof() .And. TMP->(C1_FILIAL+C1_NUM) == _cChave
			
			Reclock("TMP",.F.)
			TMP->C1_WF		:= "1"			// Status 1 - envio para aprovadores
			TMP->C1_WFID	:= _cWFId		// Rastreabilidade
			MSUnlock()
			DbSkip()
		ENDDO
		
	EndDo
	
	dbSelectArea("TMP")
	dbClearFilter()
	dbCloseArea()
	Ferase(_cIndex+OrdBagExt())
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ2 - Processa O RETORNO DO EMAIL                       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ElseIf _nOPC == 2
	
	U_CONSOLE("2 - Processa O RETORNO DO EMAIL")
	U_CONSOLE("2 - Semaforo Vermelho" )
	
	ChkFile("SC1")
	
	IF oProcess <> NIL
		cFilAnt		:= alltrim(oProcess:oHtml:RetByName("CFILANT"))
		cChaveSCR	:= alltrim(oProcess:oHtml:RetByName("CHAVE"))
		//cOPC     	:= alltrim(oProcess:oHtml:RetByName("OPC"))
		cWFID     	:= alltrim(oProcess:oHtml:RetByName("WFID"))
		cWF       	:= alltrim(oProcess:oHtml:RetByName("WF")) //cWF -> ' '-Nao Enviado / 3-rejeitado por saldo insuficiente no retorno
		
		oProcess:Finish() // FINALIZA O PROCESSO
		
		U_CONSOLE("2 - Chave :" + cChaveSCR)
		
	Else
		cFilAnt		:= '01'
		cChaveSCR	:= '03SC908045'
		cOPC     	:= 'S'
		cObs     	:= ''
		cWFID     	:= '     '
		cWF       	:= '1' //cWF -> ' '-Nao Enviado / 3-rejeitado por saldo insuficiente no retorno
		cOPC2    	:= 'S'
		
	ENDIF
	
	// Posiciona na tabela de Alcadas
	DBSelectArea("SC1")
	DBSetOrder(1)
	DBSeek(cChaveSCR)
	
	IF TRIM(SC1->C1_WFID) <> TRIM(cWFID) .OR. !Found()
		//"Este processo nao foi encontrado e portanto deve ser descartado
		// abre uma notificacao a pessoa que respondeu
		
		_lFound := Found()
		
		U_CONSOLE("2 - Primeira Critica: "+IIF(!FOUND(),"Sim","Nao") )
		U_CONSOLE("2 - Segunda Critica: "+IIF(TRIM(SC1->C1_WFID) <> TRIM(cWFID),"Sim","Nao") )
		
		Return .T.
	ENDIF
	
	DbSelectArea("SC1")
	// Caso o Produto tenha controle pelo SIGAPCO, faz o Tratamento.
	_lTrata:= .f.
	_lRet  := .f.
	
	For _nInd := 1 To Len(oProcess:oHtml:RetByName("t1.1"))
		ConOut('oProcess:oHtml:RetByName("t1.Chk1")[_nInd] -> '+oProcess:oHtml:RetByName("t1.Chk1")[_nInd])
		If DbSeek( oProcess:oHtml:RetByName("C1_FILIAL")+oProcess:oHtml:RetByName("C1_NUM")+oProcess:oHtml:RetByName("t1.1")[_nInd] )

			_aAreaSC1 := SC1->(GetArea())
			_lret:=.T.

			DbSelectArea('SC1')
			SC1->(RestArea(_aAreaSC1))
			DbSelectArea('SC1')
			Reclock("SC1",.F.)
			SC1->C1_WF := "2"
			SC1->C1_X_OBS := oProcess:oHtml:RetByName("OBS")
			If oProcess:oHtml:RetByName("t1.Chk1")[_nInd] == 'S' // "Ticado"
				SC1->C1_APROV   := "L"
				SC1->C1_LIBERAD := "S"
				SC1->C1_CRWUSUL := alltrim(oProcess:oHtml:RetByName("APROVA"))
				SC1->C1_CRWCOTL := "S"
				SC1->C1_DATALIB := Date()
			Else                                                  // Nao "Ticado"
				SC1->C1_APROV   := "R"
				SC1->C1_LIBERAD := " "
				SC1->C1_CRWUSUL := " "
				SC1->C1_CRWCOTL := " "
				SC1->C1_DATALIB := Ctod('')
			EndIf
			MSUnlock()
			
		Else
			ConOut('Chave NAO Encontrada.')
		EndIf
		
	Next
	
	_lProcesso := .T.

	If !_lRet
	   cExec := " UPDATE " +RetSqlName('SC1')+" SET C1_APROV = 'B',C1_LIBERAD = ' ', C1_CRWUSUL = ' ', C1_CRWCOTL = ' ', C1_DATALIB = ' ', C1_WF = '2' "
	   cExec += " WHERE C1_FILIAL = '"+oProcess:oHtml:RetByName("C1_FILIAL")+"' "
	   cExec += " AND   C1_NUM    = '"+oProcess:oHtml:RetByName("C1_NUM")+"' "
	   TcSqlExec( cExec )
	   TcSqlExec( "COMMIT" )
	EndIf
	
	U_CONSOLE("2 - Semaforo Verde" )
	
ElseIf _nOPC == 5 .Or. _nOPC == 3
	
	If _nOpc == 5
		U_CONSOLE("5 - Envia resposta de Solicitacao APROVADA para o Solicitante")
	Else
		U_CONSOLE("3 - Envia resposta de Solicitacao REAPROVADA para o Solicitante")
	EndIf
	
	CHKfile("SC1", .F., "TMP")	// Pedido de Compras
	CHKFile("SC1")
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Seleciona os registros do SCR - DBF / INDREGUA                         ณ
	//ณ Abre um novo Alias para evitar problemas com filtros ja existentes.    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	_cIndex := CriaTrab(,.F.)
	_cFiltro := ""
	_cFiltro += " C1_FILIAL=='" + xFilial('SC1') + "' 	.AND."  // Filial
	_cFiltro += " C1_APROV $ 'L/B/R' .AND. "	    // Solicitacao de compra(SC Aprovada)
	_cFiltro += " C1_WF == '2'       .AND. "							// ' ' - Nao enviado AQUI
	_cFiltro += " .T."
	_cOrdem	 := "C1_FILIAL+C1_NUM+C1_ITEM+C1_PEDIDO"
	
	DbSelectArea("TMP")
	IndRegua("TMP",_cIndex,_cOrdem,,_cFiltro,"") //"Selecionando Registros..."
	#IFNDEF TOP
		dbSetIndex(_cIndex+OrdBagExt())
	#ENDIF
	
	DbGotop()
	While !TMP->(Eof())
		_cChave    := TMP->(C1_FILIAL+C1_NUM)
		_cWFId 	   := EnviaSC(TMP->C1_FILIAL, TMP->C1_NUM, TMP->C1_USER, TMP->(C1_FILIAL+C1_NUM), StrZero( _nOpc,1 ) )
		_lProcesso := .T.
		
		DBSelectarea("TMP")
		While !Eof() .And. TMP->(C1_FILIAL+C1_NUM) == _cChave
			
			Reclock("TMP",.F.)
			TMP->C1_WF	 := "3"			// Status 3 - enviado
			TMP->C1_WFID := _cWFId		// Rastreabilidade
			MSUnlock()
			DbSkip()
		ENDDO
		
	EndDo
	
	dbSelectArea("TMP")
	dbClearFilter()
	dbCloseArea()
	Ferase(_cIndex+OrdBagExt())
	
EndIf

If 	_lProcesso
	U_CONSOLE(" Mensagem processada " )
Else
	U_CONSOLE(" Nao houve processamento")
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณEnviaSC   บAutor  ณ Sergio Oliveira    บ Data ณ  Jan/2006   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ _cWF ' ' - Envia email para aprovador                      บฑฑ
ฑฑบ          ณ _cWF '4' - Envia email para o solicitantinformando que o SCบฑฑ
ฑฑบ          ณ            estแ reprovado								  บฑฑ
ฑฑบ          ณ _cWF '5' - Envia email para o solicitantinformando que o SCบฑฑ
ฑฑบ          ณ            estแ aprovado								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Rcomw04                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function EnviaSC(_cFilial,_cNum, _cUser, _cChave, _cWF)

Local _cDesCon := '', _cEscolha := '', _cHora := '01', _cTemCt
Local _nPedAtu := 0, _y := 0, _nAchou := 0, _nTotSC := 0
Local _lEntrei := .f., _lAlcada := .f.
lDetalhe := .F.
lObs	 := .F.

_cNum := PadR(_cNum,6,' ')

ChkFile("SC8")
ChkFile("SA2")
ChkFile("SB1")
ChkFile("SBM")
ChkFile("SAL")
ChkFile("CTT")

DbSelectArea('SB1')
DbSetOrder(1)

DBSelectArea("SAL")
DBSetOrder(3)

DBSelectArea("SC7")
DBSetOrder(1)

DBSelectArea("SC1")
DBSetOrder(1)
DBSeek(_cFilial+_cNum)

DBSELECTAREA("CTT")
DBSetOrder(1)
DBSeek(xFilial("CTT")+SC1->C1_CC)

DBSelectArea("SA2")
DBSetOrder(1)
DBSeek(xFilial("SA2")+SC1->(C1_FORNECE+C1_LOJA))

// Luiz Cesar - 18/05/2009 - Revisao email para aprovacao
_cxEmail := " "   	

//--------------------------- 1 ENVIO DE EMAIL PARA APROVAวรO
IF EMPTY(TRIM(_cWF))

	DbSelectArea('SAK')
	DbSetOrder(1)

	_cAprov := U_LisAprSC(TMP->C1_USER)
	     
	_cxEmail := " "   	

	If SAK->( DbSeek( xFilial('SAK')+_cAprov ) ) 

       /* Luiz Cesar - 28/07/08 - Ajuste envio de email
       */
	   _cxEmail := if(SAK->AK_X_APSC='S',UPPER(UsrRetMail(SAK->AK_USER))," ")
	         	
   	   oProcess          	:= TWFProcess():New( "000001", "Envio Aprovacao SC :" + _cFilial + "/" +  TRIM(_cNum) )
	   oProcess          	:NewTask( "Envio SC : "+_cFilial + _cNum, "\workflow\html\SCAprovacao.htm" )
	   oProcess:cSubject 	:= _cFilial + "/" +  TRIM(_cNum)+' Aprovacao S.Compras'
	   oProcess:bReturn  	:= "U_Rcomw04(2)"
	   oProcess:cTo      	:= if(SAK->AK_X_APSC='S',UPPER(UsrRetMail(SAK->AK_USER)),"") //Email do aprovador
	   oProcess:cBCC := GetMv("CE_WFCBCC") //copia oculta
	   oProcess:UserSiga	:= _cUser
	   oProcess:NewVersion(.T.)
	   lObs		 := .T.
	   oHtml     			:= oProcess:oHTML
	
	   // Hidden Fields
	   oHtml:ValByName( "APROVA"	    , Left( USRRETNAME( SAK->AK_USER ),15 ) )
	   oHtml:ValByName( "CHAVE"	    , Left(_cChave,8) )
	   oHtml:ValByName( "CFILANT"	    , cFilAnt)
	   oHtml:ValByName( "WF"   		, Trim(_cWF))
	   oHtml:ValByName( "WFID"			, oProcess:fProcessId)
	
	   //Cabe็alho
	   oHtml:ValByName( "C1_FILIAL"	, SC1->C1_FILIAL )
	   oHtml:ValByName( "C1_NUM"		, SC1->C1_NUM )
	   oHtml:ValByName( "C1_EMISSAO"	, DTOC(SC1->C1_EMISSAO) )
	   oHtml:ValByName( "C1_USER"		, UsrFullName(SC1->C1_USER) )
	EndIf
ENDIF
                     
IF _cWF # " " 

      oProcess          	:= TWFProcess():New( "000004", "Envio p/solicitante SC Respondida : " + _cFilial + "/" +  TRIM(_cNum) )
	  oProcess          	:NewTask( "Envio SC aprovada : "+_cFilial + _cNum, "\workflow\HTML\SCAprovada.HTM" )
	  If !Empty(SC1->C1_PEDIDO)
		DbSelectArea('SC7')
		DbSeek( xFilial('SC7')+SC1->C1_PEDIDO )
		oProcess:cSubject 	:= "Gerado o PC "+ SC1->C1_PEDIDO + '/' + SC1->C1_FILIAL +" a Partir da SC "+ _cNum
	  Else
		oProcess:cSubject 	:=  _cFilial + "/" +  TRIM(_cNum)+" - "+" Solicitacao de Compras RESPONDIDA "
	  EndIf
	  oProcess:cTo      	:= UPPER( UsrRetMail(SC1->C1_USER) )
	  oProcess:cBCC := GetMv("CE_WFCBCC")		   
	  oProcess:UserSiga	:= SC1->C1_USER
	  oProcess:NewVersion(.T.)
	
	  oHtml     			:= oProcess:oHTML
	
	//Cabe็alho
	  oHtml:ValByName( "OBS"	        , SC1->C1_X_OBS )
	  oHtml:ValByName( "C1_FILIAL"	, SC1->C1_FILIAL )
	  oHtml:ValByName( "C1_NUM"		, SC1->C1_NUM )
	  oHtml:ValByName( "C1_EMISSAO"	, DTOC(SC1->C1_EMISSAO) )
	  oHtml:ValByName( "C1_USER"		, UsrFullName(SC1->C1_USER) )
	
Endif  
   
//-------------------------------------------------------------
// ALIMENTA A TELA DE ITENS DO SOLICITACAO DE COMPRAS
//-------------------------------------------------------------
While !SC1->(EOF()) .AND. SC1->C1_FILIAL == _cFilial .AND. SC1->C1_NUM == _cNum
	
      if _cWF = " " .and. _cxEmail = " " // email para aprovacao
         exit
      endif
      
	  DBSELECTAREA("SB1")
	  DBSetOrder(1)
	  DBSeek(xFilial('SB1')+SC1->C1_PRODUTO)
	
	  DBSELECTAREA("SBM")
	  DBSetOrder(1)
	  DBSeek(xFilial('SBM')+SB1->B1_GRUPO)
	
	  DBSELECTAREA("CTT")
	  DBSetOrder(1)
	  DBSeek(xFilial('CTT')+SC1->C1_CC)
	
	  DBSELECTAREA("CT1")
	  DBSetOrder(1)
	  DBSeek(xFilial('CT1')+SC1->C1_CONTA)
	

	   If Empty( _cWf ) 
	      AAdd( (oHtml:ValByName( "t1.chk1"   )), "")
	   Else
	      AAdd( (oHtml:ValByName( "t1.chk1"   )), IIF( SC1->C1_APROV == 'L','Aprovado','Reprovado' )  )
	   EndIf
	
	   AAdd( (oHtml:ValByName( "t1.1"  )), SC1->C1_ITEM)
	   AAdd( (oHtml:ValByName( "t1.2"  )), SB1->B1_COD)
	   AAdd( (oHtml:ValByName( "t1.3"  )), SC1->C1_DESCRI)
	   AAdd( (oHtml:ValByName( "t1.4"  )), SB1->B1_UM)
	   AAdd( (oHtml:ValByName( "t1.5"  )), TRANSFORM(SC1->C1_QUANT,'@E 999,999.99') )
	   AAdd( (oHtml:ValByName( "t1.6"  )), TRANSFORM(SC1->C1_VLUNIT,'@E 999,999.999'))
	   AAdd( (oHtml:ValByName( "t1.7" )), TRANSFORM(SC1->C1_QUANT * SC1->C1_VLUNIT,'@E 9,999,999.99') )
	   AAdd( (oHtml:ValByName( "t1.8"  )), SC1->C1_DATPRF)
	   AAdd( (oHtml:ValByName( "t1.9"  )), SC1->C1_CONTA+'/'+Trim(CT1->CT1_DESC01) )
	   AAdd( (oHtml:ValByName( "t1.10"  )), SC1->C1_CC+'/'+Trim(CTT->CTT_DESC01) )	   

       nDisponivel:=0 //fica 0 at้ uma decisใo de como atuar com a informa็ใo no WF
	
	  SC1->(dbSkip())
	
Enddo
   	   
//-------------------------------------------------------------
// ALIMENTA A TELA DE PROCESSO DE APROVACAOO DE SOLICITACAO DE COMPRAS
//-------------------------------------------------------------
_cCHAVESCR := SUBS(_cCHAVE, 1, 24)
DbSelectArea('SC1')
DbSetOrder(1)
DbSeek(xFilial('SC1')+_cNum)

// Luiz Cesar - 06/11/2009 - correcao de posicionamento de gravacao do _cWFID
_cWFID := ""

If _cWF == " " .And. GetNewPar('MV_X_LNKEM','L') == 'L' .and. _cxEmail <> " "
	
    // Luiz Cesar - 06/11/2009 - correcao de posicionamento de gravacao do _cWFID
    _cWFID := oProcess:fProcessId

	_cProcesso := "Queira por gentileza clicar no link ao lado para proceder com a aprovacao"
	_cProcesso  += " deste documento."
	
	cOldTo  := oProcess:cTo
	cOldCC  := oProcess:cCC
	cOldBCC := oProcess:cBCC
	
	//Uso um endereco invalido, apenas para criar o processo de workflow, mas sem envia-lo
	oProcess:cTo  := NIL
	oProcess:cCC  := NIL
	oProcess:cBCC := NIL
	
	oProcess:cSubject:="Aprovacao S.Compras"
	oProcess:cTo:=""
	cMailId := oProcess:Start("\WORKFLOW\CROWN")
	chtmlfile := cMailId + ".htm"	
	
	//A fc abaixo faz a criacao e envio do link para resposta
	U_EnviaLink(chtmlfile,cOldTo,cOldCC,cOldBCC,oProcess:cSubject, cFilAnt, 'SC', _cNum, _cProcesso, UsrFullName(SAK->AK_USER) )
	
Elseif _cWF <> " "
	
    // Luiz Cesar - 06/11/2009 - correcao de posicionamento de gravacao do _cWFID
    _cWFID := oProcess:fProcessId

	oProcess:Start()  // Crio o processo e gravo o ID do processo de Workflow	
EndIf

Return _cWFId

Static Function TiraBarra(cString)

Local cMonta   := ''
Local cEmails  := ''
Local _lTveBar := .f.

ChkFile('SAK')

DbSelectArea('SAK')
DbSetOrder(1) // AK_FILIAL + AK_COD

For _i := 1 To Len( cString )
	If SubStr( cString,_i,1 ) # '/'
		cMonta += SubStr( cString,_i,1 )
	Else
		_lTveBar := .t.
		If !Empty(UsrRetMail(cMonta))
			SAK->(DbSeek(xFilial('SAK')+cMonta))
			cEmails += SAK->AK_USER+IIF( _i < Len(cString),';','' )
		EndIf
	EndIf
Next

If !_lTveBar
	SAK->(DbSeek(xFilial('SAK')+cMonta))
	cEmails += SAK->AK_USER
EndIf

Return( cEmails )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ VerLibWF บAutor  ณ Sergio Oliveira    บ Data ณ  Abr/2007   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que verifica o saldo no Workflow atraves do Item po-บฑฑ
ฑฑบ          ณ sicionado.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Rcomw04.prw                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VerDispWF()

// *** Parametros criados para tratar as siglas no caso de Pedido de Compras:
//
// 1. Sigla para a Configura็ใo do Cubo a Somar..: MV_X_CFGCO
// 2. Sigla para a Configura็ใo do Cubo a Deduzir: MV_X_CFGCR
// 3. Siglas para Tipo de Saldo a Somar..........: MV_X_CFGSM (PR)
// 4. Siglas para Tipo de Saldo a Deduzir........: MV_X_CFGDE (SCEMRE)

// Verificar 4 saldos para exibir a analise orcamentaria.
//
// 1- PR - Orcado           (+)
// 2- SC - Sol. Compras     (-)
// 3- EM - Empenhado em PC  (-)
// 4- RE - Realizado        (-)
// 5- Total Disponivel      (=)

// *** Observacao: - Somar o PR e deduzir SC + EM + RE para calcular a disponibilidade;
//                 - Na inclusao do Pedido, o sistema ja esta alimentando o saldo empenhado.

cCpoCuo := GetMV('MV_X_CFGCO')          // '01'        PR -> 60.000,00
cCpoCur := GetMV('MV_X_CFGCR')          // '02'        SC -> 48.098.80 - aSaldo[1][1] - aSaldo[2][1]
cCpoSom := AllTrim(GetMV('MV_X_CFGSM')) // 'PR'        EM ->  5.001,80 - aSaldo[1][1] - aSaldo[2][1]
cCpoDed := AllTrim(GetMV('MV_X_CFGDE')) // 'SCEMRE'    RE ->  3.500,00 - aSaldo[1][1] - aSaldo[2][1]
nDisponivel := 0                                 // Saldo ->  3.399,40
_dData  := Ctod( '31/12/'+StrZero( Year( Date() ),4 ) )

// Efetuar a soma do Orcado (PR)Orcado

For _nSom := 1 To Len( cCpoSom) Step 2
	cCpoSld     := SubStr( cCpoSom, _nSom, 2 )
	//                          Cubo             CO                                                            CC                     TP     Data Ref.
	nDisponivel += PcoRetSld( cCpoCuo, PadR(SC1->C1_CONTA,TamSX3('AK5_CODIGO')[1],' ')+PadR(SC1->C1_CC,TamSX3('CTT_CUSTO')[1],' ')+cCpoSld,_dData )[1][1]
Next

// Efetuar a deducao do que ja foi (SCEM)Empenhado e (RE)Utilizado

For _nSom := 1 To Len( cCpoDed) Step 2
	cCpoSld     := SubStr( cCpoDed, _nSom, 2 )
	//                          Cubo             CO                                                               CC               TP       Data Ref.
	aDisp := PcoRetSld( cCpoCur, PadR(SC1->C1_CONTA,TamSX3('AK5_CODIGO')[1],' ')+PadR(SC1->C1_CC,TamSX3('CTT_CUSTO')[1],' ')+cCpoSld,_dData )
	nDisponivel -= aDisp[1][1] - aDisp[2][1]
Next

nDisponivel := nDisponivel - (SC1->C1_QUANT * SC1->C1_VLUNIT)

Return( nDisponivel )
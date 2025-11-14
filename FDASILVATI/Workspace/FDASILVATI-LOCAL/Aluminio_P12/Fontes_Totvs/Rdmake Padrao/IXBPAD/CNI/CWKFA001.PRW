#include "protheus.ch"
#include "topconn.ch"
#include "tbiconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CWKFA001 º Autor ³ Microsiga          º Data ³ 18/11/10    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Envio de Solicitação de Compras para aprovação              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 11 - PROJETO CNI                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function CWKFA001(_aParam,_cFil,_cSC)

Local cQry       := ""
Local lIniciaEmp := .F.
Local cCodEmp    := ""
Local cCodFil    := ""
Local cFuncName  := "CWKFA001"
Local lPrjCni    := FindFunction("PRJCNI") .Or. GetRpoRelease("R6")


If lPrjCni
	If ValType(_aParam) == "A" .and. Len(_aParam) == 2
		cCodEmp := _aParam[1]
		cCodFil := _aParam[2]
	EndIf

	ConOut(cFuncName+":: Paramentros Recebidos => cCodEmp:"+cCodEmp+"/cCodEmp:"+cCodFil+ "/_cFil:"+_cFil+"/_cSC:"+_cSC)

	IF _aParam # nil
		ConOut(cFuncName+":: Inicializacao do ambiente - Workflow SC Empresa/Filial: "+cCodEmp+"/"+cCodFil)
		WfPrepEnv(cCodEmp,cCodFil)
		lIniciaEmp := .T.
	EndIf

	_WFSendSC(_cFil,_cSC) // Envia email para aprovacao

	If lIniciaEmp
		Reset Environment 
		ConOut(cFuncName+":: Finalizacao do ambiente - Workflow SC Empresa/Filial: "+cCodEmp+"/"+cCodFil)
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³_WFSendSC ºAutor  ³Microsiga           º Data ³  18/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Envio dos solicitações para aprovação                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 11 - PROJETO CNI                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function _WFSendSC(_cFil,_cSC)

Local _nTotal    := 0
Local _nTotICM   := 0
Local _nTotIPI   := 0
Local _nTotFRE   := 0
Local _nTotDSP   := 0
Local _nTotSEG   := 0
Local _cWfDir    := Alltrim(GetNewPar("MV_WFDIRWF","\workflow") )
Local i		     := 0
Local cAlias     := GetNextAlias()
Local cHtmlModel := ""
Local cFuncName  := "_WFSendSC"
Local cDirHtml   := ""
Local cWFHTTP    := GetNewPar("MV_XWFHTTP","http://192.168.1.100:8089/workflow")
Local cDescProd  := ""

Private oHTML
Private cItem,cCod,cDesc,cUM,nQtde,nUprc,nTot,nToler,cUComp,dEnt,cCC,cCCDesc
Private lProcesso := .f.
                                                                                      
ConOut(cFuncName+":: Envio das Solicitacoes para Aprovacao. Parametros => _cFil:"+_cFil+"/_cSC:"+_cSC)

dbCloseArea()

If Select(cAlias) > 0
	TSC1->(dbCloseArea())
Endif                                 

_cQrySC1:= " SELECT DISTINCT C1_FILIAL,C1_NUM "
_cQrySC1+= " FROM "+RetSqlName("SC1")+" "
_cQrySC1+= " WHERE C1_FILIAL = '"+XFILIAL("SC1")+"' "
// condicao para identificar se trata-se de envio para primeiro ou proximo nivel
IF _cFil == nil // primeiro nivel
	_cQrySC1+= "AND C1_WFE = 'F' "
ELSE // chamada da funcao para envio para o proximo nivel de aprovacao
	_cQrySC1+= "AND C1_FILIAL = '"+_cFil+"' AND C1_NUM = '"+_cSC+"' "
ENDIF
_cQrySC1+= " AND D_E_L_E_T_ = ' ' AND C1_APROV = 'B' "
_cQrySC1+= " ORDER BY C1_NUM " 

_cQrySC1 := ChangeQuery(_cQrySC1)

TCQUERY _cQrySC1 NEW ALIAS &(cAlias) //VIA "TOPCONN"

(cAlias)->(dbGoTop())

While (cAlias)->(!Eof())
	
	lProcesso := .t.
	
	SCR->(dbSetOrder(1))
	SCR->(dbSeek(XFilial("SCR")+"SC"+(cAlias)->C1_NUM))
	
	_aLogApr  := {}
	
	While SCR->(!Eof()) .and. SCR->CR_FILIAL == XFilial("SCR") .and. Alltrim(SCR->CR_NUM) == Alltrim((cAlias)->C1_NUM) .and. SCR->CR_TIPO == "SC"
		
		_cSituaca := ""
		IF SCR->CR_STATUS == "01"
			_cSituaca := OemToAnsi("Aguardando")
		ELSEIF SCR->CR_STATUS == "02"
			_cSituaca := OemToAnsi("Em Aprovacao")
		ELSEIF SCR->CR_STATUS == "03"
			_cSituaca := "Solicitação Aprovada"
		ELSEIF SCR->CR_STATUS == "04"
			_cSituaca := "Solicitação Bloqueada"
		ELSEIF SCR->CR_STATUS == "05"
			_cSituaca := OemToAnsi("Nivel Liberado ")
		ENDIF
		
		Aadd(_aLogApr,{SCR->CR_NIVEL,UsrRetname(SCR->CR_USER),_cSituaca,Dtoc(SCR->CR_DATALIB),SCR->CR_OBS})
		
		SCR->(dbSkip())
	Enddo
	
	SCR->(dbSeek(XFilial("SCR")+"SC"+(cAlias)->C1_NUM))
	
	While SCR->(!Eof()) .and. SCR->CR_FILIAL == XFilial("SCR") .and. Alltrim(SCR->CR_NUM) == Alltrim((cAlias)->C1_NUM) .and. SCR->CR_TIPO == "SC"
		
		IF SCR->CR_STATUS <> "02" // nivel 02 indica proxima que recebe e-mail
			SCR->(dbSkip())
			Loop
		ENDIF
		
		SC1->(dbSetOrder(1))
		SC1->(dbSeek(xFilial("SC1")+Alltrim((cAlias)->C1_NUM)))
		
		If Right(RTrim(_cWfDir),1) # "\"
			_cWfDir := RTrim(_cWfDir) + "\"
		EndIf

		ConOut(cFuncName+":: Processando SC Filial/No.: "+SC1->C1_FILIAL+"/"+SC1->C1_NUM)
		//Abre o HTML
		oProcess := TWFProcess():New( "SOLICIT", "Solicitação de Compras" )
		oProcess:NewTask( "000001", _cWfDir+"AprovacaoSC.htm" )
		oProcess:cSubject := "Aprovação da Solicitação de Compra Nr. " +(cAlias)->C1_NUM
		oProcess:bReturn  := "U__fWFRetSC()"
		oProcess:UserSiga := SC1->C1_USER //- Alterado FSW
		oProcess:NewVersion(.T.)
		oHTML   := oProcess:oHTML
		
		oHtml:ValByName( "FILIAL"    , SC1->C1_FILIAL )
		oHtml:ValByName( "NUMSC"     , SC1->C1_NUM )
		oHtml:ValByName( "CAPROV"    , SCR->CR_USER )
		oHtml:ValByName( "APROVADOR" , UsrRetname(SCR->CR_USER)) //UsrRetname(SCR->CR_USER)  ) - Alterado FSW
		oHtml:ValByName( "SOLICIT"   , SC1->C1_SOLICIT )
		
		While !SC1->(Eof()) .and. SC1->C1_FILIAL == XFilial("SC1") .and. SC1->C1_NUM == Alltrim((cAlias)->C1_NUM)
			
			ConOut(cFuncName+":: Processando Item da SC Filial/No./Item: "+SC1->C1_FILIAL+"/"+SC1->C1_NUM+"/"+SC1->C1_ITEM)			
			SB1->(dbSetOrder(1))
			SB1->(dbSeek(XFilial("SB1")+SC1->C1_PRODUTO))
			
			cDescProd  := Posicione("SB5",1,xFilial("SB5")+SB1->B1_COD,"B5_CEME")
			DbSelectArea("SB1")
			
			AAdd( (oHtml:ValByName( "prod.cItem"    )),SC1->C1_ITEM )
			AAdd( (oHtml:ValByName( "prod.cCod"     )),SC1->C1_PRODUTO )
			AAdd( (oHtml:ValByName( "prod.cDesc"    )),Iif(Empty(cDescProd),SB1->B1_DESC,cDescProd) ) //pesquisar sempre pelo SB5 e depois no SB1 - em 29set11 Kley
			AAdd( (oHtml:ValByName( "prod.cUM"      )),SC1->C1_UM )
			AAdd( (oHtml:ValByName( "prod.nQuant"   )),TRANSFORM( SC1->C1_QUANT,'@E 999,999,999.99' ) )
			AAdd( (oHtml:ValByName( "prod.nVrUnit"  )),TRANSFORM( SC1->C1_VUNIT,'@E 999,999,999.99' ) )
			AAdd( (oHtml:ValByName( "prod.nVrTotal" )),TRANSFORM( SC1->(C1_QUANT*C1_VUNIT),'@E 999,999,999.99' ) )
			AAdd( (oHtml:ValByName( "prod.dEntrega" )),Dtoc(SC1->C1_DATPRF) )
			AAdd( (oHtml:ValByName( "prod.cObs" )),SC1->C1_OBS )
			WFSalvaID('SC1','SC1->C1_WFE', .T.)
			
			SC1->(DbSkip())
		Enddo
		
		For i := 1 to Len(_aLogApr)
			AAdd( (oHtml:ValByName( "proc.nivel"   )),_aLogApr[i,1] )
			AAdd( (oHtml:ValByName( "proc.cApov"   )),_aLogApr[i,2] )
			AAdd( (oHtml:ValByName( "proc.cSit"    )),_aLogApr[i,3] )
			AAdd( (oHtml:ValByName( "proc.dDtLib"  )),_aLogApr[i,4] )
			AAdd( (oHtml:ValByName( "proc.cObs"    )),_aLogApr[i,5] )
		Next
		             
		//oProcess:cTo := UsrRetMail(SCR->CR_USER) //"APROVSC"
		oProcess:cTo := Nil
		cDirHtml   := "emp"+cEmpAnt+"\html\"
		cMailID    := oProcess:Start(_cWfDir+cDirHtml)
		
		If File(_cWfDir+cDirHtml+cMailID+".htm")
			ConOut(cFuncName+":: Arquivo HTML copiado com sucesso: "+_cWfDir+cDirHtml+cMailID+".htm" )
		Else
			ConOut(cFuncName+":: ATENCAO! Arquivo HTML NAO copiado: "+_cWfDir+cDirHtml+cMailID+".htm")
		EndIf

		cHtmlModel := _cWfDir+"LinkSC.htm"
		cAssunto   := "Solicitação de Compras Nr. " +(cAlias)->C1_NUM
		
		oProcess:NewTask(cAssunto, cHtmlModel)
		ConOut(cFuncName+":: (INICIO|WFLINK)Processo: " + oProcess:fProcessID + " / Task: " + oProcess:fTaskID )
		oProcess:cSubject := cAssunto
		oProcess:cTo := Alltrim(UsrRetMail( SCR->CR_USER ))
		
		oProcess:ohtml:ValByName("CAPROVADOR",UsrRetname(SCR->CR_USER))
		oProcess:ohtml:ValByName("CSOLICIT",(cAlias)->C1_NUM)
		
		If Right(RTrim(cWFHTTP),1) # "/"
			cWFHTTP := RTrim(cWFHTTP) + "/"
		EndIf

		oProcess:ohtml:ValByName("proc_link",StrTran(cWFHTTP+cDirHtml+cMailID+".htm","\","/"))
		oProcess:Start()
		
		_nTotal := 0 // zera variavel p/ próximos pedidos
		
		SCR->(dbSkip())
	Enddo
	(cAlias)->(dbSkip())
Enddo

(cAlias)->(dbCloseArea())

If !lProcesso
	ConOut(cFuncName+":: Nao Houve Processamento (Envio)")
Else
	ConOut(cFuncName+":: Processamento (Envio) finalizado")
EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³_fWFRetSC ºAutor  ³Microsiga           º Data ³  18/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorno da Solicitação                                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 11 - PROJETO CNI                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function _fWFRetSC(oProcess)

Local cFuncName := "_fWFRetSC"

_cFilial  := alltrim(oProcess:oHtml:RetByName("FILIAL"))
_cFilial  := IIF(Alltrim(_cFilial)=="",Xfilial("SC1"),_cFilial)
_cNumSC	  := alltrim(oProcess:oHtml:RetByName("NUMSC"))
_cObs     := alltrim(oProcess:oHtml:RetByName("OBS"))
_cAprov	  := alltrim(oProcess:oHtml:RetByName("CAPROV"))
cOpc	  := alltrim(oProcess:oHtml:RetByName("OPC"))

oProcess:Finish() // FINALIZA O PROCESSO
lLiberou := .f.

SC1->(dbSetOrder(1))
SC1->(dbSeek(_cFilial+_cNumSC))

SCR->(dbSetOrder(2))
IF SCR->(dbSeek(XFilial("SCR")+"SC"+_cNumSC+Space(TamSx3("CR_NUM")[1]-Len(_cNumSC))+_cAprov))
	lLiberou := MaAlcDoc({SCR->CR_NUM,SCR->CR_TIPO,SCR->CR_TOTAL,SCR->CR_APROV,,SC1->C1_APROV,,,,,_cObs},dDataBase,IIF(cOpc == "APROVAR",4,6))
ELSE
	ConOut(cFuncName+":: Alcada nao encontrada!!!")
ENDIF

IF cOpc == "APROVAR"
	_fVerifSC(_cFilial,_cNumSC,_cObs,,_cAprov)
ELSE
	SC1->(dbSetOrder(1))
	SC1->(dbSeek(_cFilial+_cNumSC))
	
	_cEMail := Alltrim(UsrRetMail( SC1->C1_USER ))
	_cBody  := "Prezado(a) Solicitante,"+Chr(13)+Chr(10)+Chr(13)+Chr(10)
	_cBody  += "Informamos que sua Solicitação de Compras Nr. "+_cNumSC+" foi reprovada."
	_cBody  += Chr(13)+Chr(10)+Chr(13)+Chr(10)
	_cBody  += "Obs: "+_cObs
	ACSendMail( ,,,,_cEMail,"SC "+_cNumSC+" REPROVADA",_cBody)
	
	While SC1->(!Eof()) .And. SC1->(C1_FILIAL+C1_NUM) == _cFilial+_cNumSC
		RecLock("SC1",.F.)
		SC1->C1_APROV := "R" // rejeitado
		SC1->(msUnlock())
		SC1->(dbSkip())
	EndDo
ENDIF

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³_fVerifSC ºAutor  ³Microsiga           º Data ³  18/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica liberação da solicitação                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP 11 - PROJETO CNI                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function _fVerifSC(_cFil,_cSolicit,_cObs,_cNiv,_cAprov)
Local _cQuery  := ""
Local _cArqSCR := CriaTrab(nil,.f.)  
Local cParam   := GetMv("SI_XMED", .F.)
Local _cNome   := ""      
Local cTipo	   := "SC"
Local nOpc     := 2

Default _cAprov := "" //Caio.Santos - FSW - 10/02/2012 - Correcao na gravacao usuario workflow

_cNome := UsrRetname(_cAprov)

// verifica se o pedido foi totalmente liberado
_cQuery := "SELECT * FROM "+RetSqlName("SCR")+" "
_cQuery += "WHERE D_E_L_E_T_ = ' ' AND CR_FILIAL = '"+XFilial("SCR")+"' AND CR_NUM = '"+_cSolicit+"' AND CR_STATUS NOT IN ('03','05') AND CR_TIPO = 'SC' "
_cQuery := ChangeQuery(_cQuery)

dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),_cArqSCR,.t.,.t.)

IF (_cArqSCR)->(Eof())
	
	SC1->(dbSetOrder(1))
	SC1->(dbSeek(_cFil+_cSolicit))
	
	// envia email ao solicitante
	_cEMail := Alltrim(UsrRetMail( SC1->C1_USER ))
	_cBody  := "Prezado(a) "+SC1->C1_SOLICIT+Chr(13)+Chr(10)+Chr(13)+Chr(10)
	_cBody  += "Informamos que sua Solicitação de Compras Nr. "+_cNumSC+" foi aprovada e encaminhada para a Área de Aquisições."
	_cBody  += Chr(13)+Chr(10)+Chr(13)+Chr(10)
	_cBody  += "Obs: "+_cObs
	ACSendMail( ,,,,_cEMail,"SC "+_cNumSC+" APROVADA",_cBody)
	
	// Bruna - FSW - Teste para WF
	ConOut("INICIO WF SOLICITAÇÃO APROVADA POR ULTIMO FORNECEDOR.")
	ConOut("FILIAL WF: "+_cFil)
	ConOut("NÚMERO SC: "+_cSolicit)
	ConOut("PARAMETRO: "+cParam) 
	
	// FSW - Alteração para o Gap097 - CNI
	// Se parametro SI_XMED for igual a 1 deve fazer a medição na liberação da solicitação de compras	
	If (cParam == "1") 
		ConOut("CHAMADA DA FUNÇÃO U_CNI109AL")		
		U_CNI109AL(_cSolicit, cTipo, nOpc,_cAprov)  
		ConOut("FINAL DA EXECUÇÃO DA FUNÇÃO U_CNI109AL")
	EndIf
	
	// Posiciona novamente na Solicitação para liberar todos os itens da mesma.
	SC1->(dbSetOrder(1))
	SC1->(dbSeek(_cFil+_cSolicit))
	
	
	While SC1->(!Eof()) .and. SC1->(C1_FILIAL+C1_NUM) == _cFil+_cSolicit
		RecLock("SC1",.F.)
		SC1->C1_APROV	:= "L"
		SC1->(msUnlock())
		
		ConOut("EXECUÇÃO DO COMA080 - LOG ")   
		
		//FSW - 12/07/2011 - GRAVA DATA E HORA DA APROVACAO DA SC
		COMA080(SC1->C1_NUM,SC1->C1_ITEM,"COI_DTHAPR","COI_UAPR",/*lEstorno*/,_cNome,"COI_DOCAPR",SC1->C1_NUM) //Caio.Santos - FSW - 08/02/2012 - Correcao na gravacao usuario workflow
		
		SC1->(dbSkip())
	EndDo
	
ELSE
	_WFSendSC(_cFil,_cSolicit) // envia e-mail para o proximo aprovador
ENDIF

Return()
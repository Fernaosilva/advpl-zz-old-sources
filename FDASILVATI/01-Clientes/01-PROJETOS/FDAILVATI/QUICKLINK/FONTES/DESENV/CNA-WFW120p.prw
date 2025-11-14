#INCLUDE "PROTHEUS.CH"
#include "ap5mail.ch"

//#define cIPERetWF "http://erpservice.cna.com.br:11450/"  // IP Externo Retorno Workflow
//#define cIPIRetWF "http://192.168.38.6:11450/" // IP Interno Retorno Workflow

#define cIPERetWF "http://erpservice.cna.com.br:9096/"  // IP Externo Retorno Workflow
#define cIPIRetWF "http://192.168.38.6:9096/" // IP Interno Retorno Workflow
//#define cIPIRetWF "http://192.168.38.23:9096/" // IP Interno Retorno Workflow - AMBIENTE TESTE

#define cIPEHTML "http://erpservice.cna.com.br:9096/"	// IP Externo Pasta WEB p/ Aprovação
#define cIPIHTML "http://192.168.38.6:9095/"// IP Interno Pasta WEB p/ Aprovação            
//#define cIPIHTML "http://192.168.38.23:9095/"// IP Interno Pasta WEB p/ Aprovação - AMBIENTE TESTE            

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ WFW120pº Autor ³ Marcos Aurélio Feijó º Data ³  09/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ponto de entrada do sistema do pedido de compras que será  º±±
±±º          ³ executado tanto na inclusão como alteração do pedido de    º±±                                  	
±±º          ³ compras a partir do botão "OK".                            º±±
±±º          ³                                                            º±±
±±º          ³ Após a gravação dos itens do pedido de compras, no final daº±±
±±º          ³ condição que gera o Bloqueio do PC na tabela SCR, pode ser º±±
±±º          ³ usado para manipular os dados gravados do pedido de comprasº±±
±±º          ³ na tabela SC7, como também o seu bloqueio tabela SCR,      º±±
±±º          ³ recebe como parametro afilial e numero do pedido.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                     
±±ºUso       ³ Locar                    	                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function WFW120p()
Local aArea     := GetArea()
Local _cUser	:= RetCodUsr(Subs(cUsuario,7,15))
Local nRecnoSC7 := 0

	If cEmpAnt <> '01' .And. cEmpAnt <> '05'
		Return nil
	EndIf

	If SuperGetMV("CN_BUDEMP",,.F.)
		u_CadSZBRec(SC7->C7_ITEMCTA, Left(DtoS(SC7->C7_EMISSAO), 4))	// Atualiza saldo da Conta Contábil
		RestArea( aArea )
	EndIf


dbCommitAll()

cNumPed := SC7->C7_NUM

SC7->(dbSetOrder(1))
SC7->(dbSeek(xFilial("SC7") + cNumPed))
nRecnoSC7 := SC7->(Recno())

//Se a origem é o módulo de gestão de contrato o pedido não deve gerar workflow e deve entrar no sistema como liberado
If FunName() == "CNTA120"
/*
	While SC7->(!Eof()) .and. SC7->C7_NUM == cNumPed
		RecLock("SC7",.f.)
		SC7->C7_APROV	:= ""
		SC7->C7_CONAPRO	:= "L"
		MsUnLock("SC7")
		SC7->(dbSkip())
	EndDo
*/
	U_AtuPedSC7( xFilial("SC7"), cNumPed, 'L', "" )
EndIf

//SC7->(dbSetOrder(1))
//SC7->(dbSeek(xFilial("SC7") + cNumPed))
SC7->(dbGoTo(nRecnoSC7))

If SC7->C7_CONAPRO == "B" 		//n120TotLib > 300
	If Empty(SC7->C7_APROV)
		//Busco usuário na tabela SY1
		SY1->(dbSetOrder(3))
		If SY1->(dbSeek(xFilial("SY1") + _cUser))
			RecLock("SC7", .F. )
			SC7->C7_APROV := SY1->Y1_GRAPROV
			MsUnLock("SC7")
		EndIf		
	EndIf		

EndIf

SC7->(dbGoTo(nRecnoSC7))

If FunName()="MATA121" 

	If INCLUI .or. ALTERA .or. lCop

		_cGrpAprv := SC7->C7_APROV	//Grupo de aprovação do primeiro ítem

		U_AtuPedSC7( xFilial("SC7"), cNumPed, 'B',_cGrpAprv )
		
		SC7->(dbGoTo(nRecnoSC7))
	
		If !Empty(SC7->C7_APROV)
			U_APCIniciar(.T.)
		EndIf
	EndIf
EndIf 
       
If FunName()="MATA160" 

	nTotalPed := 0
	While SC7->(!Eof()) .and. SC7->C7_NUM = cNumPed
		nTotalPed += SC7->C7_TOTAL + SC7->C7_VALIPI
		SC7->(dbSkip())	
	EndDo

	SC7->(dbGoTo(nRecnoSC7))

	If INCLUI .or. ALTERA
		
		_cGrpAprv := SC7->C7_APROV	//Grupo de aprovação do primeiro ítem
		
		/*While SC7->(!Eof()) .and. SC7->C7_NUM = cNumPed
			RecLock("SC7",.F.)
			SC7->C7_APROV	:= _cGrpAprv
			SC7->C7_CONAPRO	:= "B"
			SC7->(MsUnLock())
			SC7->(dbSkip())             
		EndDo */
		U_AtuPedSC7( xFilial("SC7"), cNumPed, 'B', _cGrpAprv )

		SC7->(dbGoTo(nRecnoSC7))

		If !Empty(SC7->C7_APROV)
			U_APCIniciar(.T.)
		EndIf
	EndIf
		
EndIf 

RestArea( aArea )

Return

//Função atualiza o Status do Pedido
User Function AtuPedSC7( cFilialSC7, cPedSC7, cStatusSC7, cGrpSC7 )
Local   cQuery
DEFAULT cGrpSC7 := "" 

	cQuery := " UPDATE "+RetSqlName("SC7")
	cQuery += " SET C7_CONAPRO = '" +cStatusSC7+ "' "
	If ( FunName() == "CNTA120" .or. !Empty(cGrpSC7) )
		cQuery += ", "
		cQuery += " C7_APROV = '"+cGrpSC7+"' "   
	EndIf
	cQuery += " WHERE C7_FILIAL = '" + cFilialSC7 + "'"
	cQuery += " AND C7_NUM = '" + cPedSC7 + "'"
	TcSqlExec( cQuery )

Return nil

/*
// APCIniciar - Esta função é responsável por iniciar a criação do processo e o envio da mensagem para o destinatário.
*/
User Function APCIniciar(_lFlag, oObjeto)
Local oProcess, oHtml
Local cDestinatario, cShape, cArqHtml, cAssunto, cUsrCorrente
Local cCodigoStatus, cDescricao, cValor
Local cSolicit	:= ""
Local aCond 	:= {}
Local nTotal 	:= nFrete := nDesc := 0, nDias := 0, nHoras := 0, nMinutos := 30
Local cJustificativa := "" 
Local cDetCot := "" 
Private _cHtml  := ""
Private _cBody  := ""
Private _cAprov := ""
Private cNumPed := ""
Private _cCCo	:= Iif(GetMV("LC_WFCCO",.T.),GetMV("LC_WFCCO"),"") // Retorna o conteudo do parametro de copia oculta para envio do WF caso exista

If Pcount() > 1
	oProcess := oObjeto
EndIf

// Obtenho o número do pedido:
cNumPed := SC7->C7_NUM

// Obtenho o grupo de aprovador:
cGrpApv := SC7->C7_APROV  

// Obtenho a data de emissão:
dEmissao := SC7->C7_EMISSAO 

//Obtenho a Justificativa do Pedido
cJustificativa := "" /*SC7->C7_JUSTIFI*/

//Obtenho a Justificativa do Pedido
cCotacao := SC7->C7_NUMCOT

// Monto uma descrição para o assunto:
cAssunto := "Aprovacao do pedido de compras nº " + cNumPed

// Informo o caminho e o arquivo html que será usado. 
cArqHtml := "\Workflow\Pedido.html"

// Obtenho o nome do usuário corrente:
cUsrCorrente := SubStr(cUsuario,7,15)

If _lFlag
	// Inicialize a classe de processo:
	ConOut("Criando Novo Processo")
	oProcess := TWFProcess():New( "PEDCOM", cAssunto )
Else
	ConOut("Criando Nova Tarefa")
EndIf

// Crio uma nova tarefa, informando o html template a ser utilizado:
oProcess:NewTask( "Aprovação do pedido", cArqHtml )


// Informe a função que deverá ser executada quando as respostas chegarem ao Workflow.
oProcess:bReturn := "U_APCRetorno"
oProcess:cSubject := cAssunto

// Determino o tempo necessário para executar o timeout. 30 minutos será suficiente para respondermos o pedido. Caso contrário, será executado.
//oProcess:bTimeOut := {{"U_APCTimeout(1)", nDias, nHoras, nMinutos }}

// Informo qual usuário do Protheus será responsável por esta tarefa.
// Dessa forma, ele poderá ver a pendência na consulta por usuário.
oProcess:UserSiga := WFCodUser( "APROVADOR" )
oHtml := oProcess:oHTML


// Preencho os campos contidos no html com as informações colhidas no banco de dados.
SB1->(dbSetOrder(1))
SC7->(dbSetOrder(1))
SC7->(dbSeek(xFilial("SC7") + cNumPed))

SC1->(dbSetOrder(1))
if SC1->(dbSeek(xFilial("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC))
	cSolicit := SC1->C1_SOLICIT
endif

// Preencho a tabela de ítens do pedido do html chamada "t1." com seus respectivos campos.
While SC7->(!Eof()) .and. (SC7->C7_NUM == cNumPed)
	SB1->(dbSeek(xFilial("SB1") + SC7->C7_PRODUTO))
	
	aAdd((oHtml:ValByName("t1.1"))		, SC7->C7_ITEM)
	aAdd((oHtml:ValByName("t1.2"))		, SC7->C7_PRODUTO)
	aAdd((oHtml:ValByName("t1.3"))		, AllTrim(SB1->B1_DESC) + Iif(Empty(SC7->C7_OBS),""," (" + AllTrim(SC7->C7_OBS) + ")"))
	aAdd((oHtml:ValByName("t1.4"))		, SB1->B1_UM)
	aAdd((oHtml:ValByName("t1.5"))		, AllTrim(Transform(SC7->C7_QUANT,"@E 999,999,999,999.99")))
	aAdd((oHtml:ValByName("t1.6"))		, AllTrim(Transform(SC7->C7_PRECO,"@E 9,999,999,999.9999")))
	aAdd((oHtml:ValByName("t1.7"))		, AllTrim(Transform(SC7->C7_IPI  ,"@E 9,999,999,999.9999")))
	//aAdd((oHtml:ValByName("t1.8"))		, AllTrim(Transform(SC7->C7_TOTAL,"@E 999,999,999,999.99")))
	aAdd((oHtml:ValByName("t1.8"))		, AllTrim(Transform(SC7->C7_VALIPI + SC7->C7_TOTAL - SC7->C7_VLDESC + Iif(SC7->C7_TPFRETE=="C",SC7->C7_VALFRE,0),"@E 9,999,999,999.9999")))
	aAdd((oHtml:ValByName("t1.9"))		, SC7->C7_DATPRF)
	aAdd((oHtml:ValByName("t1.0"))		, SC7->C7_ITEMCTA)
	cDescVO := Posicione("CTD",1,xFilial("CTD")+SC7->C7_ITEMCTA,"CTD_DESC01") 
	aAdd((oHtml:ValByName("t1.11"))		, AllTrim(EnCodeUtf8(NoAcento(cDescVO))))    

	nTotal	+= SC7->C7_VALIPI + SC7->C7_TOTAL - SC7->C7_VLDESC + Iif(SC7->C7_TPFRETE=="C",SC7->C7_VALFRE,0)
	nFrete	+= SC7->C7_VALFRE
	nDesc	+= SC7->C7_VLDESC  

	_cHtml += PCDetalhe(SC7->C7_PRODUTO, SB1->B1_DESC, SC7->C7_NUMCOT)

	// Gravo o novo campo criado e o ID do processo juntamente com o ID da tarefa
	// para ser obtida a partir da pesquisa padrão na janela da rastreabilidade.
//	If RecLock("SC7",.f.)
//		SC7->C7_WFID := oProcess:fProcessID + oProcess:fTaskID
//		MsUnLock("SC7")
//	EndIf

	SC7->(dbSkip())
Enddo


// Informo o aprovador
_cAprov	:= ProxAprov(cGrpApv,cNumPed,nTotal,dEmissao,oProcess:fProcessID + oProcess:fTaskID)

SC7->(dbSeek(xFilial("SC7") + cNumPed))

SCR->(dbSetOrder(1))
If fdbSeekSCR(xFilial("SCR") + "PC" + Padr(cNumPed,Len(SCR->CR_NUM)))

	// Preencho a tabela de processos de aprovação do pedido do html chamada "t2." com seus respectivos campos.
	While SCR->(!Eof()) .and. (SCR->CR_NUM == Padr(cNumPed,Len(SCR->CR_NUM)) .and. (SCR->CR_TIPO == "PC"))
		cSituaca := "" 
		Do Case
		Case SCR->CR_STATUS == "01"
			cSituaca := 'Aguardando Aprova&ccedil;&atilde;o' 
			cTag 	 := "tag1"
		Case SCR->CR_STATUS == "02"
			cSituaca := 'Em Aprova&ccedil;&atilde;o'
			cTag 	 := "tag2"
		Case SCR->CR_STATUS == "03"
			cSituaca := 'Aprovado'
			cTag 	 := "tag3"
		Case SCR->CR_STATUS == "04"
			cSituaca := 'Bloqueado'
			cTag 	 := "tag4"
		Case SCR->CR_STATUS == "05"
			cSituaca := 'Liberado'
			cTag 	 := "tag5"
		EndCase	

		_cT4 := UsrRetName(SCR->CR_USERLIB)
		_cT6 := SCR->CR_OBS                  

		aAdd((oHtml:ValByName("t2.1"))	,SCR->CR_NIVEL)
		aAdd((oHtml:ValByName("t2.2"))	,UsrFullName(SCR->CR_USER))
		aAdd((oHtml:ValByName("t2.3"))	,cSituaca)
		aAdd((oHtml:ValByName("t2.4"))	,Iif(Empty(_cT4),"", _cT4))
		aAdd((oHtml:ValByName("t2.5"))	,DtoC(SCR->CR_DATALIB))
		aAdd((oHtml:ValByName("t2.6"))	,Iif(Empty(_cT6),"", _cT6))
		aAdd((oHtml:ValByName("t2.7"))	,cTag)        

		SCR->(dbSkip())
	Enddo
Else
	aAdd((oHtml:ValByName("t2.1"))	,"")
	aAdd((oHtml:ValByName("t2.2"))	,"")
	aAdd((oHtml:ValByName("t2.3"))	,"")
	aAdd((oHtml:ValByName("t2.4"))	,"")
	aAdd((oHtml:ValByName("t2.5"))	,"")
	aAdd((oHtml:ValByName("t2.6"))	,"")
	aAdd((oHtml:ValByName("t2.7"))	,"")
EndIf  
         
oHtml:ValByName("VOreal", AllTrim(Transform(0,"@E 999,999,999,999.99")))
oHtml:ValByName("VOorca", AllTrim(Transform(0,"@E 999,999,999,999.99")))
oHtml:ValByName("DEPreal",AllTrim(Transform(0,"@E 999,999,999,999.99")))
oHtml:ValByName("DEPorca",AllTrim(Transform(0,"@E 999,999,999,999.99")))

//VO - Orçado X Realizado
aOrcReal := GetOrcReal(SC7->C7_NUM)          
For nOrc := 1 To Len(aOrcReal)
	If SubStr(aOrcReal[nOrc,1],1,2) = 'RE'
		oHtml:ValByName("VOreal", AllTrim(Transform(aOrcReal[nOrc,2],"@E 999,999,999,999.99")))
	ElseIf SubStr(aOrcReal[nOrc,1],1,2) = 'OR'
		oHtml:ValByName("VOorca", AllTrim(Transform(aOrcReal[nOrc,2],"@E 999,999,999,999.99")))
	EndIf
Next nOrc
oHtml:ValByName("VOdesc", AllTrim(Posicione("CTD",1,xFilial("CTD")+SC7->C7_ITEMCTA,"CTD_DESC01")) )

//Departamento - Orçado X Realizado
aDepart := GetDepart() 
For nDep := 1 To Len(aDepart)
	If SubStr(aDepart[nDep,1],1,2) = 'RE'
		oHtml:ValByName("DEPreal", AllTrim(Transform(aDepart[nDep,2],"@E 999,999,999,999.99")))
	ElseIf SubStr(aDepart[nDep,1],1,2) = 'OR'
		oHtml:ValByName("DEPorca", AllTrim(Transform(aDepart[nDep,2],"@E 999,999,999,999.99")))
	EndIf
Next nDep
// ITUP - (INICIO) - GUILHERME CORONADO - 14/03/2018 - PARA NÃO DAR ERROR LOG CASO NAO RETORNE NADA NO ARRAY ADEPART
If Len(aDepart) > 0
   oHtml:ValByName("DEPdesc", aDepart[1,3] )
EndIf                                       
// ITUP - (FIM) - GUILHERME CORONADO - 14/03/2018 - PARA NÃO DAR ERROR LOG CASO NAO RETORNE NADA NO ARRAY ADEPART
//oHtml:ValByName("DEPdesc", aDepart[1,3] )
oHtml:ValByName("DtHora", DTOC(DDATABASE)+"-"+Time() )

aAnalitVO := OrcReaAnalit(1,SC7->C7_ITEMCTA)

For nVo1 := 1 To Len(aAnalitVO)
	aAdd((oHtml:ValByName("t3.1"))	,MesExtenso(aAnalitVO[nVo1,1]))
	aAdd((oHtml:ValByName("t3.2"))	,AllTrim(Transform(aAnalitVO[nVo1,2],"@E 999,999,999,999.99")))
	aAdd((oHtml:ValByName("t3.3"))	,AllTrim(Transform(aAnalitVO[nVo1,3],"@E 999,999,999,999.99")))
	aAdd((oHtml:ValByName("t3.4"))	,AllTrim(Transform(aAnalitVO[nVo1,2]-aAnalitVO[nVo1,3],"@E 999,999,999,999.99")))
Next nVo1

aAnalitDE := OrcReaAnalit(2,SC7->C7_ITEMCTA) 

For nDe1 := 1 To Len(aAnalitDE)
	aAdd((oHtml:ValByName("t4.1"))	,MesExtenso(aAnalitDE[nDe1,1]))
	aAdd((oHtml:ValByName("t4.2"))	,AllTrim(Transform(aAnalitDE[nDe1,2],"@E 999,999,999,999.99")))
	aAdd((oHtml:ValByName("t4.3"))	,AllTrim(Transform(aAnalitDE[nDe1,3],"@E 999,999,999,999.99")))
	aAdd((oHtml:ValByName("t4.4"))	,AllTrim(Transform(aAnalitDE[nDe1,2]-aAnalitDE[nDe1,3],"@E 999,999,999,999.99")))
Next nDe1 

oHtml:ValByName("Emergencial"	, "")

oHtml:ValByName("Pedido"		, SC7->C7_NUM)
oHtml:ValByName("Filial"		, SM0->M0_FILIAL)
//oHtml:ValByName("Justificativa"		, SC7->C7_JUSTIFI)
//oHtml:ValByName("Cotação"		, cCotacao)

oHtml:ValByName("Fornecedor"	,AllTrim(Posicione("SA2",1,xFilial("SA2") + SC7->C7_FORNECE + SC7->C7_LOJA,"A2_NOME")))
oHtml:ValByName("Solicitante"	, cSolicit  )
oHtml:ValByName("Comprador"		,UsrFullName(SC7->C7_USER))

oHtml:ValByName("Aprovador"		,UsrFullName(_cAprov))
oHtml:ValByName("Aprov"			,_cAprov)
oHtml:ValByName("Compr"			,SC7->C7_USER)
oHtml:ValByName("Grupo"			,cGrpApv + "-" + AllTrim(Posicione("SAL",1,xFilial("SAL") + cGrpApv,"AL_DESC")))

oHtml:ValByName("Emissao"		,dEmissao)
oHtml:ValByName("CondPg"		,AllTrim(Posicione("SE4",1,xFilial("SE4") + AllTrim(SC7->C7_COND),"E4_DESCRI")))
oHtml:ValByName("Frete"			,AllTrim(Transform(nFrete	,"@E 999,999,999,999.99")))
oHtml:ValByName("Desconto"		,AllTrim(Transform(nDesc	,"@E 999,999,999,999.99")))
oHtml:ValByName("VlrTotal"		,AllTrim(Transform(nTotal	,"@E 999,999,999,999.99")))

oHtml:ValByName("DetCot", cDetCot )
oHtml:ValByName( "Justificativa" , AllTrim( cJustificativa ) )
//oHtml:ValByName( "Cotação" , AllTrim( cCotacao ) )
//oHtml:ValByName("DetProd", _cHtml) //comentado 21/05/17

// Informo a lista de destinatários, separando-os entre ";" 
cDestinatario := UsrRetMail(_cAprov)
cLinkE := cIPEHTML+"pedido_" + cNumPed + "_" + oProcess:fProcessID + oProcess:fTaskID + ".htm"
cLinkI := cIPIHTML+"pedido_" + cNumPed + "_" + oProcess:fProcessID + oProcess:fTaskID + ".htm"

_cBody:= "<html> " 
_cBody+= "<style type='text/css'> "
_cBody+= "a:hover {color: White; background-color: Blue; text-decoration: underline overline;font-size:120%} "
//_cBody+= "a:link, a:visited, a:active {color: Blue;} "
_cBody+= "</style> "
/*_cBody+= "Prezado(a) Aprovador(a).<br><br>Para analisar o pedido de compra, caso esteja nas instalações do CNA, por favor <a href=" + cLinkI + "> clicar aqui.</a>"
_cBody+= ".<br>Caso esteja fora das instalações do CNA, por favor <a href=" + cLinkE + "> clicar aqui.</a>"*/
_cBody+= "Prezado(a) Aprovador(a).<br><br>Para analisar o pedido de compra, por favor <a href=" + cLinkE + "> clicar aqui.</a>"
_cBody+= "</html> "

//Coloco destinatário como nil para que o sistema não envie o email
oProcess:cTo 	:= nil			//cDestinatario
oProcess:cBody	:= _cBody


// Neste ponto, o processo será criado e será enviada uma mensagem para a lista de destinatários.
cMailID := oProcess:Start() 

cHtmlFile	:= cMailID + ".htm"
cMailTo		:= "mailto:" + AllTrim( GetMV('MV_WFMAIL') ) + '"'

If Len(oProcess:aAttFiles) == 0
	oHtml:SaveFile("\workflow\emp01\temp\"+cHtmlFile)
	aAdd(oProcess:aAttFiles, "\workflow\emp01\temp\"+cHtmlFile )
EndIf

cHtmlTexto	:= WFLoadFile(oProcess:aAttFiles[Len(oProcess:aAttFiles)])

cHtmlTexto	:= StrTran( cHtmlTexto, cMailTo, cIPERetWF+"WFHTTPRET.APL"  )
/*cHtmlTexto	:= StrTran( cHtmlTexto, cMailTo, cIPERetWF+"WFHTTPRET.APL" + '" onsubmit="return ValidLocalForm()"'  )
cHtmlTexto	+= "<script>function ValidLocalForm(){"
cHtmlTexto	+= "if (confirm('Você está na CNA?')){
cHtmlTexto	+= 		"document.FrontPage_Form1.action = '"+cIPIRetWF+"WFHTTPRET.APL';"
cHtmlTexto	+= "} return true;}</script>"*/

WFSaveFile("\workflow\web\pedido_" + cNumPed + "_" + oProcess:fProcessID + oProcess:fTaskID + ".htm", cHtmlTexto)

//u_ENVIAEMAIL(cDestinatario, ,cAssunto, _cBody)	// função e-mail dentro deste fonte - Cristiam em 02/11/2013  

//Função generica para envio de email em fila. 
If !Empty(oProcess:fProcessID + oProcess:fTaskID)    
	U_CMailGrv(cDestinatario, _cBody, cAssunto, FunName(), cNumPed, '001')
EndIf

fErase(oProcess:aAttFiles[Len(oProcess:aAttFiles)])

Return nil


/*
// APCRetorno - Esta função é responsável por atualizar o pedido de compras com as respostas vindas do aprovador.
*/
User Function APCRetorno(oProcess)
Local cFindKey, cAssunto, cShape, cAprov, cCodigoStatus, cDescricao, cAprSAL, cGprSAL
Private cNumPed

// Obtenho o número do pedido:
cNumPed := Padr(oProcess:oHtml:RetByName("Pedido")	,Len(SC7->C7_NUM))
ConOut("WF Retorno - Número do Pedido - " + cNumPed)

cAprov	:= Padr(oProcess:oHtml:RetByName("Aprov") 	,Len(SAL->AL_USER))
//ConOut("Retorno - Aprovador - " + cAprov)

cCompr  := Padr(oProcess:oHtml:RetByName("Compr")	,Len(SC7->C7_USER))
//ConOut("Compr - " + oProcess:oHtml:RetByName("Compr"))
//ConOut("Retorno - Comprador - " + cCompr)
//ConOut("Retorno - Resposta - " + Upper(oProcess:oHtml:RetByName("opc")))

//Posiciono no Pedido de compras
SC7->(dbSetOrder(1))
SC7->(dbSeek(xFilial("SC7") + cNumPed))
//ConOut("dbseek - Procurando SC7-" + xFilial("SC7") + cNumPed + " = " + Iif(SC7->(Found()),"Encontrou","Não Encontrou"))

cGprSAL := SC7->C7_APROV

// Monto a lista de argumentos para ser passada para o método track():
// Pode ser informado mais do que um nome de shape para uma mesma ação do fluxo. 
// Basta informá-los utilizando o ";" para identificar cada um deles.
cAssunto := "Pedido de compras nº " + cNumPed
//cShape := "RECEBE;REMETENTE;APROVADO?"
//cCodigoStatus := "100400"
//cDescricao := "Recebendo resultado aprovação..."
//oProcess:Track( cCodigoStatus, cDescricao)		//,,cShape  )
//ConOut(cCodigoStatus + "-" + cDescricao)

// Verifico se a resposta é diferente de "SIM", ou seja, reprovado.
If Upper(oProcess:oHtml:RetByName("opc")) <> "S"
	dbSelectarea("SCR")  // Posiciono na liberação
	dbSetorder(2)
            
	U_Bloqueia(cNumPed, cAprov, "04", cAssunto, oProcess, cCompr)		//Bloqueio por ordem do aprovador
Else
	// Verifico se o aprovador possui saldo para esta aprovação
//	ConOut("Verifica se o aprovador possui saldo " + cNumPed + cAprov)
	SAL->(dbSetOrder(3))
	SCR->(dbSetorder(2))

//	If SCR->(dbSeek(xFilial("SCR") + "PC" + Padr(cNumPed,Len(SCR->CR_NUM)) + cAprov)) .and. SAL->(dbSeek(xFilial("SAL") + cNumPed + cAprov))
	If fdbSeekSCR(xFilial("SCR") + "PC" + Padr(cNumPed,Len(SCR->CR_NUM)) + cAprov) .and. ;
	   fdbSeekSAL(xFilial("SAL") + Padr(SC7->C7_APROV,Len(SAL->AL_COD)) + Padr(SCR->CR_APROV,Len(SAL->AL_APROV)))
		If SAL->AL_LIBAPR == "A" .and. U_xAlcLim(SCR->CR_APROV,SCR->CR_TOTAL,SCR->CR_MOEDA,SCR->CR_TXMOEDA)		//MaAlcLim
			aRetSaldo 	:= MaSalAlc(SCR->CR_APROV,dDataBase)// Funcao do protheus
			nSaldo 	 	:= aRetSaldo[1]
			CRoeda 	 	:= A097Moeda(aRetSaldo[2])			// Funcao do protheus
			nTotal   	:= xMoeda(SCR->CR_TOTAL,SCR->CR_MOEDA,aRetSaldo[2],SCR->CR_EMISSAO,,SCR->CR_TXMOEDA)
			nSalDif 	:= nSaldo - nTotal
//			ConOut("Retorno - Saldo - " + Str(nSaldo))
//			ConOut("Retorno - Total - " + Str(nTotal))
//			ConOut("Retorno - Diferença - " + Str(nSalDif))
			If (nSalDif) < 0
				ConOut("WF 01 - Bloqueio por Insuficiencia de Saldo - " + cAssunto + cCompr)
				U_Bloqueia(cNumPed, cAprov, "05", cAssunto, oProcess, cCompr)	// Bloqueio por insufuciencia de saldo
				SC7->(dbSetOrder(1))
				SC7->(dbSeek(xFilial("SC7") + cNumPed))      					// Posiciona o Pedido
				U_APCIniciar(.F., oProcess)										// Passo para o segundo nível de aprovação
			Else																// Se possui saldo libero o pedido
				dbSelectArea("SCR")  
				dbSetOrder(2)

				If fdbSeekSCR(xFilial("SCR") + "PC" + Padr(cNumPed,Len(SCR->CR_NUM)) + cAprov)
//					ConOut("Retorno - Achou Registro na SCR")
					RecLock("SCR",.f.)
					SCR->CR_DATALIB := dDataBase
					SCR->CR_OBS 	:= oProcess:oHtml:RetByName('OBS')
					SCR->CR_STATUS	:= "03"					//Liberado
					MsUnLock()
				Else
//					ConOut("Retorno - Não Achou Registro na SCR")
				EndIf
	            
			    dbSelectArea("SAL")
 				SAL->(dbSetOrder(1))
                                                               
     			If SAL->(dbSeek(xFilial("SAL")+cGprSAL))
					while ! SAL->(EOF()) .and. xFilial("SAL") == SAL->AL_FILIAL .and. SAL->AL_COD == cGprSAL
           				If (cAprov == SAL->AL_USER)
               				cAprSAL := SAL->AL_APROV
                   		EndIf
                     	SAL->(dbSkip())
					EndDo
               	EndIf

				
//				ConOut("Retorno - Procura Saldo na tabela SCS-" + cAprov + dToS(dDataBase))
    			//SCS->(dbSetOrder(1))
				//If SCS->(dbSeek(xFilial("SCS") + cAprov + dToS(dDataBase)))
				SCS->(dbSetOrder(2))
				If SCS->(dbSeek(xFilial("SCS") + cAprSAL + dToS(dDataBase)))
//					ConOut("Retorno - Achou Registro na SCS")
					Reclock("SCS",.F.)
					SCS->CS_SALDO	:= CS_SALDO - nTotal
					SCS->(MsUnlock())
				Else
//					ConOut("Retorno - Não Achou Registro na SCS")
				EndIf

				dbselectarea("SC7")
				dbSetOrder(1)
				cFindKey := xFilial("SC7") + cNumPed
				dbSeek( cFindKey )      					// Posiciona o Pedido

				While !Eof() .and. ( C7_FILIAL + C7_NUM == cFindKey )
					RecLock("SC7",.f.)
					SC7->C7_CONAPRO := "L"
					MsUnLock()
					dbSkip()
				EndDo

				//cShape := "APROVA"
//				cCodigoStatus := "100500"
				cDescricao := cAssunto + " - APROVADO"
//				oProcess:Track( cCodigoStatus, cDescricao)		//,,cShape )
//				ConOut(cCodigoStatus + "-" + cDescricao)


 				cDescricao := "O Pedido "+cNumPed+" foi Aprovado!<br><br>Filial: "+cFilAnt+"  Pedido: "+cNumPed+"  Fornecedor: "+SC7->C7_FORNECE +"-"+ SC7->C7_LOJA+" "+SA2->A2_NOME

				// Execute a função responsável pela notificação ao usuário solicitante.
//				U_APCNotificar( oProcess, "Notificação ao Solicitante " + cDescricao, cCompr)
				U_APCNotificar( oProcess, cDescricao, cCompr, "Pedido "+cNumPed+" Aprovado")
			EndIf
		ElseIf SAL->AL_LIBAPR == "V"										//Apenas Vista
			dbSelectArea("SCR")  
			dbSetOrder(2)

			If fdbSeekSCR(xFilial("SCR") + "PC" + Padr(cNumPed,Len(SCR->CR_NUM)) + cAprov)
//				ConOut("Retorno - Achou Registro na SCR")
				RecLock("SCR",.f.)
				SCR->CR_DATALIB := dDataBase
				SCR->CR_OBS 	:= oProcess:oHtml:RetByName('OBS')
				SCR->CR_STATUS	:= "03"					//Liberado
				MsUnLock()
			Else
//				ConOut("Retorno - Não Achou Registro na SCR")
			EndIf
	
			//cShape := "APROVA"
			cCodigoStatus := "100500"
			cDescricao := cAssunto + " - APROVADO / VISTO"
//			oProcess:Track( cCodigoStatus, cDescricao)		//,,cShape )
//			ConOut(cCodigoStatus + "-" + cDescricao)

			// Execute a função responsável pela notificação ao usuário solicitante.
			U_APCNotificar( oProcess, "Notificação ao Solicitante " + cDescricao, cCompr)
            
            //Alison 13/05/2014                             
            SC7->(dbSetOrder(1))
			SC7->(dbSeek(xFilial("SC7") + cNumPed))      					// Posiciona o Pedido
			//U_APCIniciar(.F., oProcess)										// Passo para o segundo nível de aprovação


			
			_lAprovou := .T.		// Cristiam Rossi em 15/05/2014
			SCR->( dbSeek(xFilial("SCR") + "PC" + Padr(cNumPed,Len(SCR->CR_NUM)), .T.) )
			While SCR->(!Eof()) .and. (SCR->CR_NUM == Padr(cNumPed,Len(SCR->CR_NUM)) .and. (SCR->CR_TIPO == "PC"))
				if SCR->CR_STATUS != "03"	// existem status diferentes de aprovados
					_lAprovou := .F.
					exit
				endif

				SCR->( dbSkip() )
			end
			
			if _lAprovou
				dbselectarea("SC7")
				dbSetOrder(1)
				cFindKey := xFilial("SC7") + cNumPed
				dbSeek( cFindKey )      										// Posiciona o Pedido

				While !Eof() .and. ( C7_FILIAL + C7_NUM == cFindKey )
					RecLock("SC7",.f.)
					SC7->C7_CONAPRO := "L"
					MsUnLock()
					dbSkip()
				EndDo
			else
				SC7->(dbSetOrder(1))
				SC7->(dbSeek(xFilial("SC7") + cNumPed))      					// Posiciona o Pedido
				U_APCIniciar(.F., oProcess)										// Passo para o segundo nível de aprovação				
			endif

			
/*
			If SCR->CR_NUM <> Padr(cNumPed,Len(SCR->CR_NUM))					//Se for o último aprovador
				dbselectarea("SC7")
				dbSetOrder(1)
				cFindKey := xFilial("SC7") + cNumPed
				dbSeek( cFindKey )      										// Posiciona o Pedido

				While !Eof() .and. ( C7_FILIAL + C7_NUM == cFindKey )
					RecLock("SC7",.f.)
					SC7->C7_CONAPRO := "L"
					MsUnLock()
					dbSkip()
				EndDo
			Else
				SC7->(dbSetOrder(1))
				SC7->(dbSeek(xFilial("SC7") + cNumPed))      					// Posiciona o Pedido
				U_APCIniciar(.F., oProcess)										// Passo para o segundo nível de aprovação
			EndIf
*/

		Else
			ConOut("WF 02 - Bloqueio por Insuficiencia de Saldo - " + cAssunto + cCompr)
			U_Bloqueia(cNumPed, cAprov, "05", cAssunto, oProcess, cCompr)	// Bloqueio por insufuciencia de saldo
			SC7->(dbSetOrder(1))
			SC7->(dbSeek(xFilial("SC7") + cNumPed))      					// Posiciona o Pedido
			U_APCIniciar(.F., oProcess)										// Passo para o segundo nível de aprovação
		EndIf
	Else 
		ConOut("WF 03 - Bloqueio por Insuficiencia de Saldo - " + cAssunto + cCompr)
		U_Bloqueia(cNumPed, cAprov, "05", cAssunto, oProcess, cCompr)		// Bloqueio por insufuciencia de saldo
		SC7->(dbSetOrder(1))
		SC7->(dbSeek(xFilial("SC7") + cNumPed))      						// Posiciona o Pedido
		U_APCIniciar(.F., oProcess)							 				// Passo para o segundo nível de aprovação
	EndIf
EndIf

ConOut("WF PC: "+cNumPed+" - Processo Finalizado")

Return nil


/*
// Bloqueia   - Bloquia a aprovação atual
*/
User Function Bloqueia(cNumPed, cAprov, cStatus, cAssunto, oProcess, cCompr)

// Procuro a liberação atual
//ConOut("Procuro a liberação atual - " + cNumPed + cAprov)
If fdbSeekSCR(xFilial("SCR") + "PC" + Padr(cNumPed,Len(SCR->CR_NUM)) + cAprov)
//	ConOut("Achou a Liberação - " + Str(SCR->(Recno())))
   	RecLock("SCR",.f.)
	SCR->CR_DATALIB	:= dDataBase
	SCR->CR_OBS		:= oProcess:oHtml:RetByName('OBS')
	SCR->CR_STATUS	:= cStatus
	MsUnLock()
Else	
//	ConOut("Não Achou a Liberação - " + Padr(cNumPed,Len(SCR->CR_NUM)) + "-" + cAprov)
EndIf

// Gero novas informações a serem passadas para a rastreabilidade:
//cCodigoStatus := "100600"
//cDescricao := cAssunto + " - REPROVADO" + Iif(cStatus=="04",""," POR INSUFICIENCIA DE SALDO")

// Dessa vez, não informo nenhum shape associado à reprovação por não haver nenhum shape relacionado à reprovação.
//oProcess:Track( cCodigoStatus, cDescricao )
//ConOut(cCodigoStatus + "-" + cDescricao)

// Executo a função responsável pela notificação ao usuário solicitante.
If cStatus=="04"	//Só envio email para processo reprovados pelo aprovador
	//U_APCNotificar( oProcess, "Notificação ao Solicitante " + cDescricao, Iif(cStatus=="04",cCompr,cAprov))
	
	SC7->(dbSetOrder(1))
	SC7->(dbSeek(xFilial("SC7") + cNumPed))      						// Posiciona o Pedido
	
	SA2->(dbSetOrder(1))
	SA2->(dbSeek(xFilial("SA2") + SC7->C7_FORNECE + SC7->C7_LOJA))      						// Posiciona o Pedido

	cDescricao := "O Pedido "+cNumPed+" foi Reprovado!<br><br>Filial: "+cFilAnt+"  Pedido: "+cNumPed+"  Fornecedor: "+SC7->C7_FORNECE +"-"+ SC7->C7_LOJA+" "+SA2->A2_NOME

//	U_APCNotificar( oProcess, "Notificação ao Solicitante " + cDescricao, Iif(cStatus=="04",cCompr,cAprov))
	U_APCNotificar( oProcess, cDescricao, cCompr, "Pedido "+cNumPed+" Reprovado")  
	
	ReprovPed(cNumPed,cStatus,oProcess)//Reprova para os proximos aprovadores
Else				//Não disparo email quando foi reprovado por falta de saldo, apenas encerro o processo
	// Como não houve informações geradas para essa tarefa nos campos bReturn
	// e bTimeout, esse processo será finalizado automaticamente. De qualquer
	// forma, informe, na rastreabilidades sobre esse passo alcançado no fluxo.
	//cShape := "TERMINO"
	cCodigoStatus := "101000"
	cDescricao := "Termino do processo"
//	oProcess:Track( cCodigoStatus, cDescricao)		//,, cShape )
//	ConOut(cCodigoStatus + "-" + cDescricao)

	oProcess:Finish()
EndIf

Return 

//Reprova todos aprovadores
Static Function ReprovPed(cNumPed,cStatus,oProcess)
	Local aArea		:= GetArea()
	Local aAreaSCR	:= SCR->(GetArea())
    
	DbSelectArea("SCR")
	DbSetOrder()
	DbSeek(xFilial("SCR")+"PC"+Padr(cNumPed,Len(SCR->CR_NUM)))
	While !SCR->(Eof()) .And. SCR->(CR_FILIAL+CR_TIPO+CR_NUM) == xFilial("SCR")+"PC"+Padr(cNumPed,Len(SCR->CR_NUM))
	
		RecLock("SCR",.F.)
		SCR->CR_DATALIB	:= dDataBase
		SCR->CR_OBS		:= oProcess:oHtml:RetByName('OBS')
		SCR->CR_STATUS	:= cStatus
		MsUnLock()
		
		SCR->(DbSkip())	
	EndDo    
                                       
	RestArea(aAreaSCR)
	RestArea(aArea)
Return

/*
// APCNotificar - Essa função é responsável por notificar ao solicitante o resultado da aprovação do pedido.
*/
User Function APCNotificar( oProcess, cDescricao, cCompr, cAssunto)
Local oHtml
Local aValues := Array(17)
Local cNumPed, cShape, cCodigoStatus, cArqHtml
Local cCorpo
Private _cCCo	:= Iif(GetMV("LC_WFCCO",.T.),GetMV("LC_WFCCO"),"") // Retorna o conteudo do parametro de copia oculta para envio do WF caso exista
Default cAssunto := "Retorno da Aprovacao do Pedido de Compras"

// Informe o 2º html para notificação que é diferente do wfw120p1.htm
//cArqHtml := "\Workflow\wfw120p2.htm"

// Gere informações para a rastreabilidade:
//cShape := "NOTIFICACAO;SOLICITANTE"	
//cCodigoStatus := "100700"
//oProcess:Track( cCodigoStatus, cDescricao)		//,, cShape )
//ConOut(cCodigoStatus + "-" + cDescricao)

// Após obter as informações desejadas, crie uma nova tarefa:
////oProcess:NewTask("Resultado da Aprovação")	//, cArqHtml )

// Informe o endereço eletrônico do solicitante. Esta informação pode estar armazenada em um campo na tabela SC7, por exemplo:
//ConOut("Usuario que recebe o retorno" + cCompr)
oProcess:cTo := UsrRetMail(cCompr)
//ConOut("E-mail de retorno" + oProcess:cTo)
oProcess:cSubject := cAssunto
oProcess:cBody	:= cDescricao

// Envie a mensagem para o solicitante:
////oProcess:Start()

//ConOut("Enviando email de workflow@locar.com.br para " + AllTrim(oProcess:cTo) + " assunto " + AllTrim(oProcess:cSubject) + " corpo do email " + AllTrim(oProcess:cBody))
//ConOut("Linha de Comando U_MandaEmail( 'Retorno do Workflow <workflow@locar.com.br>', " + oProcess:cTo + ", '', " + oProcess:cSubject + ", " + oProcess:cBody + ", nil, '') ")
//U_MandaEmail( "locarti@uol.com.br", oProcess:cTo, "", oProcess:cSubject, oProcess:cBody, nil, "") 
//u_MandaEmail("Workflow <totvs@locar.com.br", cDestinatario,""	,cAssunto,_cBody,"",_cCCo) 


u_ENVIAEMAIL(oProcess:cTo, ,oProcess:cSubject, oProcess:cBody)	// função e-mail dentro deste fonte - Cristiam em 02/11/2013

// Como não houve informações geradas para essa tarefa nos campos bReturn
// e bTimeout, esse processo será finalizado automaticamente. De qualquer
// forma, informe, na rastreabilidades sobre esse passo alcançado no fluxo.
//cShape := "TERMINO"
cCodigoStatus := "101000"
cDescricao := "Termino do processo"
//oProcess:Track( cCodigoStatus, cDescricao)		//,, cShape )
//ConOut(cCodigoStatus + "-" + cDescricao)

oProcess:Finish()
//ConOut("Processo Finalizado")

Return

/*
// APCTimeout - Esta função é responsável pela execução do timeout
//		      do processo.
*/
User Function APCTimeOut( nVezes, oProcess )
Local nDias := 0, nHoras := 0, nMinutos := 10
Local cNumPed, cShape, cCodigoStatus, cDescricao, cArqHtml

// Informe o html:
cArqHtml := "\Workflow\wfw120p1.htm"

// Obtenha o número do pedido:
// Veja que o método Valbyname() deve ser usado na função de timeout.
cNumPed := oProcess:oHtml:ValByName("Pedido")


// Verifique o número de vezes que o timeout foi executado para este processo.
If ( nVezes == 1 ) 

     // Se for a primeira vez, finalize a tarefa anterior.
	oProcess:Finish()

     // Crie uma nova tarefa de reenvio, aproveitando as mesmas informações do
     // html preenchido anteriormente através do terceiro parâmetro do método
     // NewTask(), usando o valor .T. (verdadeiro).
     oProcess:NewTask("Reenvio de aprovação", cArqHtml, .t. )

     // Determine uma nova informação a ser gravada na rastreabilidade.
//cShape := "TIMEOUT"
	cCodigoStatus := "100800"
	cDescricao := "Executando timeout"
//oProcess:Track( cCodigoStatus, cDescricao)		//,, cShape )
//ConOut(cCodigoStatus + "-" + cDescricao)

	oProcess:cTo := getMV("MV_EMAIL2")
	oProcess:bReturn := "U_APCRetorno"

     // Desta vez, informe ao timeout que ser for executado, será pela segunda vez.
	oProcess:bTimeOut := {{"U_APCTimeout(2)", nDias, nHoras, nMinutos }}

     // Incremente o assunto da mensagem para ficar ressaltado que se trata
     // de um reenvio indicando o timeout.
	oProcess:cSubject := "(Timeout)" + oProcess:cSubject

     // Prepare novas informações a serem inseridas na rastreabilidade.
//cShape := "REENVIO;APROVADOR_B"
	cCodigoStatus := "100900"
	cDescricao := "Reenviando aprovacao do pedido de compras no. " + cNumPed
//oProcess:Track( cCodigoStatus, cDescricao)		//,, cShape )
//ConOut(cCodigoStatus + "-" + cDescricao)

     // Gere o processo e envie a mensagem.
	oProcess:Start()
else
     // Envie uma notificação ao usuário, indicando que o processo foi descartado.
	cDescricao := "Pedido de compras no. " + cNumPed + " não foi atendido."
	U_APCNotificar(oProcess, cDescricao)
end

Return 

/*
// ProxAprov  - Esta função é responsável pela identificação do próximo aprovador.
*/
Static Function ProxAprov(cGrpApv,cNumPed,nTotal,dEmissao,cProcessId)
Local aArea   := GetArea()
Local _cAprov := ""

	SCR->( dbSetOrder(1) )
	SCR->( dbSeek( xFilial('SCR')+"PC"+Padr(cNumPed,Len(SCR->CR_NUM)), .T.) )

    // Guilherme Coronado - ITUP - 21/02/2018 - Alterado para preencher em todas as linhas da SCR o campo CR_XWFID
	while ! SCR->( EOF() ) .and. SCR->CR_FILIAL == xFilial('SCR') .and. SCR->CR_TIPO == "PC" .and. trim(SCR->CR_NUM) == trim(cNumPed) 
		if Empty(SCR->CR_DATALIB)
			If Empty(_cAprov)
			   _cAprov := SCR->CR_USER
			   cEmail  := UsrRetMail(SCR->CR_USER)
			EndIf
			RecLock("SCR",.F.)
			SCR->CR_XWFID := cProcessId
			MsUnlock()
			exit
		EndIf
		SCR->( dbSkip() )
	end
    // Guilherme Coronado - ITUP - 21/02/2018 - (**) - Alterado para preencher em todas as linhas da SCR o campo CR_XWFID
    
    /*
	while ! SCR->( EOF() ) .and. SCR->CR_FILIAL == xFilial('SCR') .and. SCR->CR_TIPO == "PC" .and. trim(SCR->CR_NUM) == trim(cNumPed) .and. Empty(_cAprov)
		if Empty(SCR->CR_DATALIB)
			_cAprov := SCR->CR_USER
			cEmail  := UsrRetMail(SCR->CR_USER)
			
			RecLock("SCR",.F.)
			SCR->CR_XWFID := cProcessId
			MsUnlock()
			exit
		EndIf
		SCR->( dbSkip() )
	end
    */
	RestArea( aArea )
Return _cAprov


// estou desconsiderando o tratamento anterior - Cristiam em 18/03/2014

SAL->(dbSetOrder(2))
If !Empty(cGrpApv) .And. fdbSeekSAL(xFilial("SAL") + cGrpApv)
	While SAL->(!Eof()) .And. xFilial("SAL") + cGrpApv == SAL->AL_FILIAL + SAL->AL_COD
		//Procuro o registro correspondente na SCR
		SCR->(dbSetOrder(2))
/*
		If !(fdbSeekSCR(xFilial("SCR") + "PC" + Padr(cNumPed,Len(SCR->CR_NUM)) + SAL->AL_USER))	//Se não encontrar registro na SCR gravo o aprovador corrente
			Reclock("SCR",.T.)
			SCR->CR_FILIAL	:= xFilial("SCR")
			SCR->CR_NUM     := cNumPed
			SCR->CR_TIPO	:= "PC"
			SCR->CR_NIVEL	:= SAL->AL_NIVEL
			SCR->CR_USER	:= SAL->AL_USER
			SCR->CR_APROV	:= SAL->AL_APROV
			SCR->CR_STATUS	:= "02"
			SCR->CR_TOTAL	:= nTotal
			SCR->CR_EMISSAO	:= dEmissao
			SCR->CR_MOEDA	:=	1
			SCR->CR_TXMOEDA	:= 0
			MsUnlock()
		EndIf

		If Empty(SCR->CR_DATALIB) .and. Empty(_cAprov) 
			_cAprov			:= SAL->AL_USER
			cEmail			:= UsrRetMail(SAL->AL_USER)
		EndIf
*/		

		If (fdbSeekSCR(xFilial("SCR") + "PC" + Padr(cNumPed,Len(SCR->CR_NUM)) + SAL->AL_USER))
			If Empty(SCR->CR_DATALIB) .and. Empty(_cAprov) 
				_cAprov := SAL->AL_USER
				cEmail  := UsrRetMail(SAL->AL_USER)
			EndIf
		else
			_cAprov := SAL->AL_USER
			cEmail  := UsrRetMail(SAL->AL_USER)
		EndIf
		
		exit

		SAL->(dbSkip())
	EndDo
EndIf

Return _cAprov

/*
// PCDetalhe  - Esta função é responsável pela geração do html do detalhes do pedido.
*/
Static Function PCDetalhe(cCod, cDesc, cNumCot)
Local aViewSC7 := {}, aViewSC8 := {}
Local cHtml                      

If cCod == Nil
	Return
EndIf

If cDesc == Nil .or. Empty(Trim(cDesc))
	cDesc := "PRODUTO NAO ENCONTRADO"
EndIf

aViewSC7	:= MontaPC(cCod)
aViewSC8	:= MontaCT(cCod,cNumCot)
nLimC7		:= GetNewPar("MV_WFMAXC7",3)
nLimC8		:= GetNewPar("MV_WFMAXC8",3)
nLenSC7		:= Iif(Len(aViewSC7) > nLimC7, nLimC7, Len(aViewSC7))
nLenSC8  	:= Iif(Len(aViewSC8) > nLimC8, nLimC8, Len(aViewSC8))

//cHtml		:= "<Hr> <font color='Black' face='Tahoma' size='2'>" + cCOD + " - " + RTRIM(cDesc) + "</Font> &nbsp;<br> "
cHtml		:= "" + cCOD + " - " + RTRIM(cDesc) + "<br /> "


If Len(aViewSC7) > 0 
	cHtml += "<table border='0' cellspacing='1' width='100%'>"
	cHtml += "<tr>"
	cHtml += "<td bgcolor='#953735'><b><font face='Arial' color='#FFFFFF'>&Uacute;ltimos Pedidos</font></b></td>"
	cHtml += "</tr>"
	cHtml += "</table>"
	cHtml += "<br />"

	cHtml += "<table border='0' cellspacing='1' width='100%'>"
	cHtml += "<tr>"
	cHtml += "<td width='50px'>&nbsp;</td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Pedido</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Item</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Fornecedor</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Qtde</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Pre&ccedil;o</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Qtde Entregue</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Condi&ccedil;&atilde;o de Pgto</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Dt Entrega</b></td>"
	cHtml += "<td width='50px'>&nbsp;</td>"
	cHtml += "</tr>"
	 
	For nInd := 1 to nLenSC7
		cHtml += "<tr>"
		cHtml += "<td width='50px'>&nbsp;</td>"
		cHtml += "<td align='center'>" + aViewSC7[nInd][1] + "</td>"
		cHtml += "<td align='center'>" + aViewSC7[nInd][2] + "</td>"
		cHtml += "<td align='center'>" + aViewSC7[nInd][3] + "</td>"
		cHtml += "<td align='center'>" + aViewSC7[nInd][4] + "</td>"
		cHtml += "<td align='right'>"  + aViewSC7[nInd][5] + "</td>"
		cHtml += "<td align='center'>" + aViewSC7[nInd][6] + "</td>"
		cHtml += "<td align='center'>" + aViewSC7[nInd][7] + "</td>"
		cHtml += "<td align='center'>" + aViewSC7[nInd][8] + "</td>"
		cHtml += "<td width='50px'>&nbsp;</td>"
		cHtml += "</tr>"
		cHtml += "<tr>"
		cHtml += "<td width='50px'></td>"
		cHtml += "<td colspan='8' height='2px'><hr color='#D99795'></td>"
		cHtml += "<td width='50px'></td>"
		cHtml += "</tr>"
	Next nInd

	cHtml += "	</table> &nbsp;<br />"

Else
	cHtml += "	<table border='0' cellspacing='1' width='100%' bgcolor='#FFFFFF'>"  
	cHtml += "	  <tr>"  
	cHtml += "	    <td width='100%' align='left'><b>N&atilde;o h&aacute; "
	cHtml += "	      Pedido de Compras</b></td>"  
	cHtml += "	  </tr>"  
	cHtml += "	</table>"  
EndIf

If Len(aViewSC8) > 0 
	cHtml += "<table border='0' cellspacing='1' width='100%'>"
	cHtml += "<tr>"
	cHtml += "<td bgcolor='#953735'><b><font face='Arial' color='#FFFFFF'>Cota&ccedil;&otilde;es</font></b></td>"
	cHtml += "</tr>"
	cHtml += "</table>"
	cHtml += "<br />"

	cHtml += "<table border='0' cellspacing='1' width='100%'>"
	cHtml += "<tr>"
	cHtml += "<td width='50px'>&nbsp;</td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Cota&ccedil;&atilde;o</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Item</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Fornecedor</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Qtde</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Pre&ccedil;o</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Condi&ccedil;&atilde;o de Pgto</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Frete</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Desconto</b></td>"
	cHtml += "<td align='center' bgcolor='#D99795'><b>Dt Entrega</b></td>"
	cHtml += "<td width='50px'>&nbsp;</td>"
	cHtml += "</tr>"

	For nInd := 1 to nLenSC8
		cHtml += "<tr>"
		cHtml += "<td width='50px'>&nbsp;</td>"
		cHtml += "<td align='center'>" + aViewSC8[nInd][1] + "</td>"
		cHtml += "<td align='center'>" + aViewSC8[nInd][2] + "</td>"
		cHtml += "<td align='center'>" + aViewSC8[nInd][3] + "</td>"
		cHtml += "<td align='center'>" + aViewSC8[nInd][4] + "</td>"
		cHtml += "<td align='right'>"  + aViewSC8[nInd][5] + "</td>"
		cHtml += "<td align='center'>" + aViewSC8[nInd][6] + "</td>"
		cHtml += "<td align='right'>"  + aViewSC8[nInd][7] + "</td>"
		cHtml += "<td align='right'>"  + aViewSC8[nInd][8] + "</td>"
		cHtml += "<td align='center'>" + aViewSC8[nInd][9] + "</td>"
		cHtml += "<td width='50px'>&nbsp;</td>"
		cHtml += "</tr>"
		cHtml += "<tr>"
		cHtml += "<td width='50px'></td>"
		cHtml += "<td colspan='9' height='2px'><hr color='#D99795'></td>"
		cHtml += "<td width='50px'></td>"
		cHtml += "</tr>"
	Next nInd

	cHtml += "	</table> &nbsp;<br> "

Else
	cHtml += "	<table border='0' cellspacing='1' width='100%' bgcolor='#FFFFFF'>"  
	cHtml += "	  <tr>"  
	cHtml += "	    <td width='100%' align='left'><b>N&atilde;o h&aacute; "
	cHtml += "	      Cota&ccedil;&otilde;es</b></td>"  
	cHtml += "	  </tr>"  
	cHtml += "	</table>"  
EndIf

Return cHtml



/*
// MontaPC    - Esta função é responsável pela geração da query dos últimos pedidos de compra no detalhe do pedido
*/
Static Function MontaPC(cProduto)
Local aArea      := GetArea()
Local aViewSC7   := {}
Local cNumUltPed := "4"		// Quantidade de Últimos Pedidos de Compras que aparecerão nos detalhes do pedido, na aprovação WorkFlow

	dbSelectArea('SB1')
	dbSetOrder(1)
	If MsSeek(xFilial()+cProduto)
		cCursor:= CriaTrab(,.F.)
		lQuery := .T.

		cQuery := "SELECT TOP "+cNumUltPed+" * FROM "+RetSqlName("SC7")+" (nolock) WHERE "
		cQuery += "C7_FILIAL='"+xFilial("SC7")+"' AND "
		cQuery += "C7_PRODUTO='"+cProduto+"' AND "
		cQuery += "C7_NUM<>'"+cNumPed+"' AND "
		cQuery += "D_E_L_E_T_ <> '*' "
		cQuery += "ORDER BY C7_DATPRF DESC"
		SC7->(dbCommit())
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cCursor,.T.,.T.)

		aStruQuery	:= SC7->(dbStruct())
		For nLoop := 1 To Len( aStruQuery )
			If aStruQuery[nLoop,2] <> "C"
				TCSetField(cCursor,AllTrim(aStruQuery[nLoop,1]),aStruQuery[nLoop,2],aStruQuery[nLoop,3],aStruQuery[nLoop,4])
			EndIf 										
		Next nLoop

		While ( !Eof() )
			dbSelectArea("SE4")
			dbSetOrder(1)
			MsSeek(xFilial()+(cCursor)->C7_COND)

			dbSelectArea("SA2")
			dbSetOrder(1)
			MsSeek(xFilial()+(cCursor)->C7_FORNECE+(cCursor)->C7_LOJA)

			dbSelectArea(cCursor)
			aAdd(aViewSC7,{C7_NUM,C7_ITEM,SA2->A2_NOME,TransForm(C7_QUANT,PesqPict("SC7","C7_QUANT")),TransForm(C7_PRECO,PesqPict("SC7","C7_PRECO")),TransForm(C7_QUJE,PesqPict("SC7","C7_QUJE")),C7_COND+" - "+SE4->E4_DESCRI,DTOC(C7_DATPRF)})
			dbSkip()					
		EndDo
	EndIf	

	RestArea(aArea)
Return aViewSC7

/*
// MontaCT    - Esta função é responsável pela geração da query das últimos cotações no detalhe do pedido
*/
Static Function MontaCT(cProduto, cNumCot)
Local aArea    := GetArea()
Local aViewSC8 := {}

	dbSelectArea('SB1')
	dbSetOrder(1)
	If MsSeek(xFilial()+cProduto)
		
		cCursor:= CriaTrab(,.F.)
		lQuery := .T.

		cQuery := "SELECT * FROM "+RetSqlName("SC8")+" (nolock) WHERE "
		cQuery += "C8_FILIAL='"+xFilial("SC8")+"' AND "
		cQuery += "C8_PRODUTO='"+cProduto+"' AND "
		cQuery += "C8_NUM='"+cNumCot+"' AND "
		cQuery += "C8_PRECO <> 0  AND "
		cQuery += "D_E_L_E_T_ <> '*' "
		cQuery += "ORDER BY C8_DATPRF DESC"
		SC8->(dbCommit())
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cCursor,.T.,.T.)
		aStruQuery	:= SC8->(dbStruct())
		For nLoop := 1 To Len( aStruQuery )
			If aStruQuery[nLoop,2] <> "C"
				TCSetField(cCursor,AllTrim(aStruQuery[nLoop,1]),aStruQuery[nLoop,2],aStruQuery[nLoop,3],aStruQuery[nLoop,4])
			EndIf 										
		Next nLoop

		While ( !Eof() )
			dbSelectArea("SE4")
			dbSetOrder(1)
			MsSeek(xFilial()+(cCursor)->C8_COND)

			dbSelectArea("SA2")
			dbSetOrder(1)
			MsSeek(xFilial()+(cCursor)->C8_FORNECE+(cCursor)->C8_LOJA)

			dbSelectArea(cCursor)		
			aAdd(aViewSC8,{C8_NUM,C8_ITEM,SA2->A2_NOME,TransForm(C8_QUANT,PesqPict("SC8","C8_QUANT")),TransForm(C8_PRECO,PesqPict("SC8","C8_PRECO")),C8_COND+" - "+SE4->E4_DESCRI,TransForm(C8_DESPESA,PesqPict("SC8","C8_DESPESA")),TransForm(C8_VLDESC,PesqPict("SC8","C8_VLDESC")),DTOC(C8_DATPRF)})
			dbSkip()					
		EndDo
	EndIf	

	RestArea(aArea)
Return aViewSC8

//---------------------------------------------------------------------
Static Function fdbSeekSCR(cChave)
Local _lRet := .T.            

If SCR->(dbSeek(cChave))
	_lRet := .T.
Else
	_lRet := .F.
EndIf

//ConOut("dbSeek - Procurando SCR-" + cChave + " = " + Iif(_lRet,"Encontrou", "Não Encontrou"))
Return _lRet


//--------------------------------------------------------------------
Static Function fdbSeekSAL(cChave)
Local _lRet := .T.            

If SAL->(dbSeek(cChave))
	_lRet := .T.
Else
	_lRet := .F.
EndIf

//ConOut("dbSeek - Procurando SAL-" + cChave + " = " + Iif(_lRet,"Encontrou", "Não Encontrou"))

Return _lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MaAlcLim  ³ Autor ³ Aline Correa do Vale ³ Data ³ 24.03.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica os limites minimos e maximos do aprovador.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Aprovador.                               ³±±
±±³          ³ ExpN1 = Valor a ser verificado na moeda do Documento       ³±±
±±³          ³ ExpN2 = Moeda do documento                                 ³±±
±±³          ³ ExpN3 = Taxa da moeda do documento original                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function xAlcLim(cAprov,nValor,nMoeda,nTaxa)
Local cSavArea := Alias()
Local lRet := .F.
Local nSavOrd,nSavRec
DEFAULT nMoeda := 1
DEFAULT nTaxa	:= 0

dbSelectArea("SAK")
nSavOrd := IndexOrd()
nSavRec := Recno()
dbSetOrder(1)
If dbSeek(xFilial("SAK")+cAprov)
	If nTaxa > 0
		If SAL->AL_AUTOLIM == "S" 
			If  nValor >= xMoeda(SAK->AK_LIMMIN,SAK->AK_MOEDA,If(nMoeda > 1,nMoeda,1),dDataBase,,,nTaxa) .And.;
					nValor <= xMoeda(SAK->AK_LIMMAX,SAK->AK_MOEDA,If(nMoeda > 1,nMoeda,1),dDataBase,,,nTaxa)
				lRet := .T.
			EndIf
		Else
			If  nValor <= xMoeda(SAK->AK_LIMMAX,SAK->AK_MOEDA,If(nMoeda > 1,nMoeda,1),dDataBase,,,nTaxa)
				lRet := .T.
			EndIf
		EndIf
	Else
		If SAL->AL_AUTOLIM == "S" 
			If nValor >= xMoeda(SAK->AK_LIMMIN,SAK->AK_MOEDA,1,dDataBase) .And.;
					nValor <= xMoeda(SAK->AK_LIMMAX,SAK->AK_MOEDA,1,dDataBase)
				lRet := .T.
			EndIf
		Else
			If nValor <= xMoeda(SAK->AK_LIMMAX,SAK->AK_MOEDA,1,dDataBase)
				lRet := .T.
			EndIf
		EndIf
	EndIf
EndIf

dbSetOrder(nSavOrd)
dbGoto(nSavRec)
dbSelectArea(cSavArea)

Return lRet



//----------------------------------------------------------------------------------------------------------------------------------
User Function ENVIAEMAIL(cTO, cCC, cTitle, cMsg, cAttach)
Local lResult   := .F.
Local cPsw		:= GetMV("MV_RELPSW")
Local cSrv		:= GetMV("MV_RELSERV") 
Local cAcc		:= GetMV("MV_RELACNT")
Local cFrm		:= GetMV("MV_RELACNT")
Local lAuth    	:= GetMV("MV_RELAUTH")
Default cCC		:= ""  
Default cAttach	:= ""

	CONNECT SMTP SERVER cSrv ACCOUNT cAcc PASSWORD cPsw RESULT lResult

	If lAuth
		lRetAuth := MailAuth(cAcc, cPsw)
	Else
		lRetAuth := .T.
	EndIf

	If !lResult .or. !lRetAuth
		Help(" ",1,"ACAA170_01") 	// _cErro := MailGetErr()
	Else
		if lRetAuth 
			SEND MAIL FROM cFrm TO cTO CC cCC SUBJECT cTitle BODY cMsg ATTACHMENT cAttach RESULT lResult  
				//if lRetAuth //IF INCLUÍDO POR CAUÊ POLTRONIERI - 08/04/2014 - ENVIA COPIA OCULTA DO WF.  
					//SEND MAIL FROM cFrm TO cTO BCC GetMV("LC_WFCCO") SUBJECT cTitle BODY cMsg ATTACHMENT cAttach RESULT lResult
			DISCONNECT SMTP SERVER
		//endif 
	endif
endif  

Return lResult .and. lRetAuth   

Static Function GetOrcReal(cPed1)
	Local aArea := GetArea()   
	Local aRet	:= {}     
	             
	cVO := GetVOs(cPed1)
	
	cQuery := "SELECT BASE, ABS(SUM(VALOR)) VALOR "
	cQuery += "FROM BD_UNION_2019(NOLOCK) " 
	cQuery += "WHERE VERBA_ORC In "+FormatIn(cVO,"/")+" "
	cQuery += "GROUP BY BASE ORDER BY BASE " 
	
	If Select('ORCREAL') > 0
		ORCREAL->(dbCloseArea())	
	EndIf                       
	
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), 'ORCREAL', .T., .F. ) 
	
	DbSelectArea('ORCREAL')
	ORCREAL->(DbGoTop())
	While !ORCREAL->(eof()) 
    
    	Aadd(aRet,{ORCREAL->BASE,ORCREAL->VALOR})
    	 
    	ORCREAL->(DbSkip())
	EndDo	
    
	If Select('ORCREAL') > 0
		ORCREAL->(dbCloseArea())	
	EndIf                     

	RestArea(aArea)
Return(aRet)

Static Function GetVOs(cPed1)
	Local aArea := GetArea()   
	Local cRet	:= ""     
	
	cQuery := "SELECT DISTINCT C7_ITEMCTA FROM "+RetSqlName("SC7")+" (NOLOCK) "
	cQuery += "WHERE C7_FILIAL='"+xFilial("SC7")+"' AND D_E_L_E_T_<>'*' "
	cQuery += "AND C7_NUM = '"+cPed1+"' " 
	
	If Select('PEDVOS') > 0
		PEDVOS->(dbCloseArea())	
	EndIf                       
	
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), 'PEDVOS', .T., .F. ) 
	
	DbSelectArea('PEDVOS')
	PEDVOS->(DbGoTop())
	nIt1 := 1
	While !PEDVOS->(eof()) 
        
        If nIt1 > 1
        	cRet += "/"+PEDVOS->C7_ITEMCTA
        Else
    		cRet += PEDVOS->C7_ITEMCTA
    	EndIf
    	nIt1++
    	PEDVOS->(DbSkip())
	EndDo	
    
	If Select('PEDVOS') > 0
		PEDVOS->(dbCloseArea())	
	EndIf                     

	RestArea(aArea)
Return(cRet)

Static Function GetDepart()
	Local aArea 	:= GetArea()   
	Local aAreaCTD 	:= CTD->(GetArea())
	Local aRet		:= {}     
	             
	cDepart := AllTrim(Posicione("CTD",1,xFilial("CTD")+SC7->C7_ITEMCTA,"CTD_X_DEPA"))
	cDescri := AllTrim(Posicione("CTT",1,xFilial("CTT")+cDepart,"CTT_DESC01"))
	
	cQuery := "SELECT BASE, ABS(SUM(VALOR)) VALOR "
	cQuery += "FROM BD_UNION_2019(NOLOCK) " 
	cQuery += "WHERE PREFIXO_ORC In ('"+cDepart+"') "  
	cQuery += "AND VERBA_ORC Not In ('18007','18008','18009','18010') "
	cQuery += "GROUP BY BASE ORDER BY BASE " 
	
	If Select('DEPART') > 0
		DEPART->(dbCloseArea())	
	EndIf                       
	
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), 'DEPART', .T., .F. ) 
	
	DbSelectArea('DEPART')
	DEPART->(DbGoTop())
	While !DEPART->(eof()) 
    
    	Aadd(aRet,{DEPART->BASE,DEPART->VALOR,cDescri})
    	 
    	DEPART->(DbSkip())
	EndDo	
    
	If Select('DEPART') > 0
		DEPART->(dbCloseArea())	
	EndIf                     
            
	RestArea(aAreaCTD)
	RestArea(aArea)
Return(aRet) 

Static Function OrcReaAnalit(cOpc1,cVar1)
	Local aArea 	:= GetArea()
	Local aAreaCTD 	:= CTD->(GetArea())   
	Local aRet		:= {}   
	Local aDados	:= {}  
	
	If cOpc1 = 1 //VO
		cQuery := "SELECT MES, BASE, ABS(SUM(VALOR)) VALOR FROM ( "
		cQuery += "SELECT MONTH(DATA) MES, BASE, SUM(VALOR) VALOR "
		cQuery += "FROM BD_UNION_2019(NOLOCK) "
		cQuery += "WHERE VERBA_ORC In ('"+cVar1+"') "
		cQuery += "GROUP BY DATA,BASE  "
		cQuery += ") AS TAB "
		cQuery += "GROUP BY MES, BASE ORDER BY MES " 
	Else //Departamento
		cDepart := AllTrim(Posicione("CTD",1,xFilial("CTD")+cVar1,"CTD_X_DEPA"))
		
		cQuery := "SELECT MES, BASE, ABS(SUM(VALOR)) VALOR FROM ( "
		cQuery += "SELECT MONTH(DATA) MES, BASE, SUM(VALOR) VALOR "
		cQuery += "FROM BD_UNION_2019(NOLOCK) "
		cQuery += "WHERE PREFIXO_ORC In ('"+cDepart+"') "
		cQuery += "AND VERBA_ORC Not In ('18007','18008','18009','18010') "
		cQuery += "GROUP BY DATA,BASE  "
		cQuery += ") AS TAB "
		cQuery += "GROUP BY MES, BASE ORDER BY MES " 	
	EndIf
	
	If Select('ANALIT') > 0
		ANALIT->(dbCloseArea())	
	EndIf                       
	
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), 'ANALIT', .T., .F. ) 
	
	DbSelectArea('ANALIT')
	ANALIT->(DbGoTop())
	While !ANALIT->(eof()) 
    
    	Aadd(aDados,{ANALIT->MES,ANALIT->BASE,ANALIT->VALOR})
    	 
    	ANALIT->(DbSkip())
	EndDo	
    
	If Select('ANALIT') > 0
		ANALIT->(dbCloseArea())	
	EndIf   
	        
	For nIt := 1 To Len(aDados) 
		nPos := ASCAN(aRet,{|x| x[1] == aDados[nIt,1]}) 
		If nPos > 0
			nPvr := Iif(SubStr(aDados[nIt,2],1,2)='OR',2,3)
			aRet[nPos, nPvr] += aDados[nIt,3] 	
		Else
			Aadd(aRet,{aDados[nIt,1],Iif(SubStr(aDados[nIt,2],1,2)='OR',aDados[nIt,3],0),Iif(SubStr(aDados[nIt,2],1,2)='RE',aDados[nIt,3],0)})
		EndIf
	Next nIt
	        
    RestArea(aAreaCTD)          
	RestArea(aArea)
Return(aRet)

static FUNCTION NoAcento(cString)
Local cChar  := ""
Local nX     := 0 
Local nY     := 0
Local cVogal := "aeiouAEIOU"
Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
Local cTrema := "äëïöü"+"ÄËÏÖÜ"
Local cCrase := "àèìòù"+"ÀÈÌÒÙ" 
Local cTio   := "ãõÃÕ"
Local cCecid := "çÇ"

For nX:= 1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
		nY:= At(cChar,cAgudo)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCircu)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cTrema)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf
		nY:= At(cChar,cCrase)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
		EndIf		
		nY:= At(cChar,cTio)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("aoAO",nY,1))
		EndIf		
		nY:= At(cChar,cCecid)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("cC",nY,1))
		EndIf
	Endif
Next
For nX:=1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	If Asc(cChar) < 32 .Or. Asc(cChar) > 123
		cString:=StrTran(cString,cChar,".")
	Endif
Next nX
cString := _NoTags(cString)
Return cString
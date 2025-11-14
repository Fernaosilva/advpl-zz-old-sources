#INCLUDE "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSOPTCH  ³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³09.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicia a integração com o WebService da OpenTech									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSOPTCH(ExpC1,ExpC2,ExpC3)								        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Operação a ser realizada: 3 - Incluir, 5 - Excluir(Cancelar Viagem)       ³±±
±±³			 ³ 6 - Finalizar Viagem																³±±
±±³			 ³ExpC2 - Filial Origem da Viagem        						                    ³±±
±±³			 ³ExpC3 - Código da Viagem													        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil																				³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TMSOPTCH(nOpc, cFilOri, cViagem)

	Local cCodPais		:= ""
	
	Local aAreaDTQ		:= DTQ->( GetArea() )
	Local aAreaDUD		:= DUD->( GetArea() )
	Local aAreaDT6		:= DT6->( GetArea() )
	Local aVeics		:= {}
	
	Local oWsOpenTech	:= Nil // Objeto do WebService
	
	Local lRet			:= .F.
	Local lMot			:= .T.
	Local lVeic			:= .T.
	Local lReboc1		:= .T.
	Local lReboc2		:= .T.
	Local lOpTech		:= GetMv("MV_INTOPT" , .F. , .F.)
	Local lAltera		:= .T.
	Local aMsg			:= {}
	
	Private __cDocs	:= ""
	Private _oXmlRet	:= ""
	Private __cXML		:= ""
		
	Default cFilOri	:= ""
	Default cViagem	:= ""

	
	/*ABRIR PONTO DE ENTRADA AQUI PARA ALTERAÇÃO DO PARAMETRO de integração	*/
	
	If lOpTech
		//Função genérica para gravar o log de processamento
		TmsGrvLog( {} , .T. , .F. , "TMSOPTCH" , "Integração WebService OpenTech" )
		If TmsChkIntg()
			//Inicializa o objeto do webservice
			oWSOpenTech := WSsgrOpentech():New()
			If ValType(oWSOpenTech) == "O"
				//Função para autenticar sessão no webservice
				lRet := OptLogin(@oWsOpenTech)
				If lRet
					If nOpc == 3
						//Busca o código do pais
						DA8->(dbSetOrder(1))
						DA8->(dbSeek(xFilial("DA8")+DTQ->DTQ_ROTA))
						DUY->(dbSetOrder(1))
						DUY->(dbSeek(xFilial("DUY")+DA8->DA8_CDRORI))
						cCodPais := DUY->DUY_PAIS
						
						/*Incluir ponto de entrada aqui para mudar o código do pais*/
						
						//Busca o código na tabela De/Para (XXF)
						cCodPais := TMSSrcXXF("DUY","DUY_PAIS",cCodPais,.F.,"DUY")
						oWSOpenTech:nCDPaisOrigem := Val(cCodPais)
						//Busca os motoristas e veiculos da viagem
						DTR->(dbSetOrder(1))
						DUP->(dbSetOrder(1))
						If DTR->( MsSeek(xFilial("DTR")+cFilOri+cViagem) )
							While DTR->(!Eof()) .And. DTR->DTR_FILORI == cFilOri .And. DTR->DTR_VIAGEM == cViagem
								If DUP->( MsSeek(xFilial("DTR")+cFilOri+cViagem+DTR->DTR_ITEM) )
									//Função que verifica se os motoristas da viagem existem no opensil
									//Se não existir ira enviar os dados do cadastro
									lMot := TmsWsOTMot(@oWsOpenTech , DUP->DUP_CODMOT )
									lVeic:= TmsWsOTVei(@oWsOpenTech , DUP->DUP_CODVEI )
									If !Empty(DTR->DTR_CODRB1)
										lReboc1 := TmsWsOTVei(@oWsOpenTech , DTR->DTR_CODRB1 )
									EndIf
									If !Empty(DTR->DTR_CODRB2)
										lReboc2 := TmsWsOTVei(@oWsOpenTech , DTR->DTR_CODRB2 )
									EndIf
									If lMot .And. lVeic .And. lReboc1 .And. lReboc2
										Aadd(aVeics, {DUP->DUP_CODVEI , DTR->DTR_CODRB1 , DTR->DTR_CODRB2 ,DUP->DUP_CODMOT } )
									EndIf
								EndIf
								DTR->(dbSkip())
							EndDo
						EndIf
						
						If DTQ->(DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM) != (xFilial("DTQ")+cFilOri+cViagem)
							DTQ->(dbSetOrder(1))
							DTQ->(dbSeek(xFilial("DTQ")+cViagem))
						EndIf
						If Len(aVeics) > 0
							//Verifica se a viagem ja possui um numero de Autorização de Embarque
							//Isso é necessário devido as viagens de transporte, que são fechadas diversas vezes
							If Empty(DTQ->DTQ_IDOPT)
								//Envia a viagem para o OpenSil
								If TmsGrvViag(@oWsOpenTech , aVeics , DTQ->DTQ_SERTMS)
									If !Empty(oWsOpenTech:ncdviagem)
										If RecLock("DTQ",.F.)
											DTQ->DTQ_IDOPT := AllTrim(STR(oWsOpenTech:ncdviagem))
											DTQ->(MsUnlock())
										EndIf
									EndIf
								EndIf
							Else
								If isInCallStack("TmsA145Opt")
									lAltera := MsgYesNo("A viagem seleciona ja foi enviada para OpenTech. Deseja Re-enviar as informações?", "Integração OpenTech")
								EndIf
								If lAltera
									//Chama as fnções de alterar a viagem
									TmsAltViag(@oWsOpenTech , aVeics , DTQ->DTQ_SERTMS , DTQ->DTQ_IDOPT, cFilOri , cViagem)
								EndIf
							EndIf
						EndIf
						
					ElseIf nOpc == 5 //Cancelamento Via Protheus(Excluir)
				
						If DTQ->(DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM) != (xFilial("DTQ")+cFilOri+cViagem)
							DTQ->(dbSetOrder(1))
							DTQ->(dbSeek(xFilial("DTQ")+cViagem))
						EndIf
						If !Empty(DTQ->DTQ_IDOPT)
						
							oWSOpenTech:ncdviagem				:= Val(DTQ->DTQ_IDOPT)
							oWSOpenTech:nflencerramonitoracao	:= 1
							oWSOpenTech:cdsjustificativa		:= "Cancelamento via Protheus"
							oWSOpenTech:sgrCancelarViagem()
							
							If oWSOpenTech:oWSsgrCancelarViagemResult:NRETURNID == 0
								Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "sgrCancelarViagem" , "Viagem Cancelada Com Sucesso!"  })
								If RecLock("DTQ",.F.)
									DTQ->DTQ_IDOPT := ""
									DTQ->(MsUnlock())
								EndIf
							EndIf
						
						EndIf
						
					ElseIf nOpc == 6 //Finaliza a viagem no OpenSil
						
						If DTQ->(DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM) != (xFilial("DTQ")+cFilOri+cViagem)
							DTQ->(dbSetOrder(1))
							DTQ->(dbSeek(xFilial("DTQ")+cViagem))
						EndIf
						
						If !Empty(DTQ->DTQ_IDOPT)
							oWSOpenTech:ncdviagem := Val(DTQ->DTQ_IDOPT)
							//Método para finalizar a viagem
							oWSOpenTech:sgrFinalizarViagem()
							If oWSOpenTech:oWSsgrFinalizarViagemResult:cReturnDescription != "OK"
								Aadd(aMsg,{DtoC(dDataBase) + " - " + Time() ,  "TMSOPTCH" , oWSOpenTech:oWSsgrFinalizarViagemResult:cReturnDescription }) 
							EndIf
						EndIf
					
					ElseIf nOpc == 7 //Visualizar Posição do Motorista no OpenSil
					
						If DTQ->(DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM) != (xFilial("DTQ")+cFilOri+cViagem)
							DTQ->(dbSetOrder(1))
							DTQ->(dbSeek(xFilial("DTQ")+cViagem))
						EndIf
						
						If !Empty(DTQ->DTQ_IDOPT)
							TMGeraHash(@oWsOpenTech,cFilOri,DTQ->DTQ_IDOPT)
						EndIf
						
					ElseIf nOpc == 8 //Iniciar a Viagem
					
						If DTQ->(DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM) != (xFilial("DTQ")+cFilOri+cViagem)
								DTQ->(dbSetOrder(1))
								DTQ->(dbSeek(xFilial("DTQ")+cViagem))
						EndIf
							
						If !Empty(DTQ->DTQ_IDOPT)
							oWSOpenTech:ncdviagem := Val(DTQ->DTQ_IDOPT)
							oWSOpenTech:sgrIniciarViagem()
							If oWSOpenTech:oWSsgrIniciarViagemResult:cReturnDescription != "OK"
								Aadd(aMsg,{DtoC(dDataBase) + " - " + Time() , "TMSOPTCH" , oWSOpenTech:oWSsgrIniciarViagemResult:cReturnDescription })
							Else
								Aadd(aMsg,{DtoC(dDataBase) + " - " + Time() , "TMSOPTCH" , "Viagem Iniciada com Sucesso" })
							EndIf
						EndIf	
											
				   EndIf				   
				EndIF   
			EndIf
		EndIf
	EndIf
	//If Len(aMsg) > 0
	TmsGrvLog(,, .T.) //exibir log de erro
		//TmsGrvLog(aMsg,,  .T.)
	//EndIf
	RestArea( aAreaDTQ )
	RestArea( aAreaDUD )
	RestArea( aAreaDT6 )
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³OptLogin  ³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³10.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Função de faz o Login no WebService da OpenTech									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³OptLogin(ExpO1)											        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 - Objeto criado pelo cliente do WebService							        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet - Indica se conseguiu realizar o Login										³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OptLogin(oWsOpenTech)

	Local lRet		:= .T.
	Local lTMSXML	:= GetMV( 'MV_TMSXML',, .F. )

	Local cUsrWs	:= AllTrim( GetMv( "MV_OPTUSR", .F. , "" ) )
	Local cPswWs	:= AllTrim( GetMv( "MV_OPTPSW", .F. , "" ) )
	Local cDomWs	:= AllTrim( GetMv( "MV_OPTDOM", .F. , "" ) )

	Local aMsgErr	:= {}
	
	oWSOpenTech:cUsuario := cUsrWs
	oWSOpenTech:cSenha   := cPswWs
	oWSOpenTech:cDominio := cDomWs
	//Método para efetuar a autenticação
	oWSOpenTech:sgrLogin()
	If oWSOpenTech:oWSsgrLoginResult:cReturnDescription == "OK"
		oWSOpenTech:cChaveAcesso := oWSOpenTech:oWSsgrLoginResult:cReturnKey
	Else 
		If oWSOpenTech:oWSsgrLoginResult:cReturnDescription != Nil
			//Adiciona mensagem de erro no vetor para o log
			Aadd(aMsgErr ,{ DtoC(dDataBase) + " - " + Time() , "OptLogin" , oWSOpenTech:oWSsgrLoginResult:cReturnDescription } )
		Else
			Aadd(aMsgErr ,{ DtoC(dDataBase) + " - " + Time() , "OptLogin" , "Erro ao autenticar usuario/senha." } )
		EndIf
		lRet := .F.
	EndIf
	//Grava o xml enviado para o método
	If lTMSXML
		TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrLogin.XML' )
	EndIf
	
	If lRet
		//Verifica qual o código PAS do usuario - código necessário para todos os outros métodos utilizados nesta integração
		oWSOpenTech:sgrListaPASUsuario()
		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrListaPASUsuario.XML' )
		EndIf
		
		If oWSOpenTech:oWSsgrListaPASUsuarioResult:cReturnDescription == "OK"
			//_oXmlRet -> variavel private para que seja possivel obter o retorno do xml dos métodos
			oWSOpenTech:nCDPAS := Val(_oXmlRet:_sgrListaPASUsuarioResponse:_sgrListaPASUsuarioResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB:_CDPAS:Text)			
		Else
			Aadd(aMsgErr ,{ DtoC(dDataBase) + " - " + Time() , "OptLogin" , oWSOpenTech:oWSsgrListaPASUsuarioResult:cReturnDescription } )
			lRet := .F.
		EndIf
		If lRet
			//Verifica o código da empresa do usuario
			oWSOpenTech:sgrListaEmpresasPASUsuario()
			If oWSOpenTech:oWSsgrListaEmpresasPASUsuarioResult:cReturnDescription == "OK"
				oWSOpenTech:nCDCliente	:= Val(_oXmlRet:_sgrListaEmpresasPASUsuarioResponse:_sgrListaEmpresasPASUsuarioResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB:_CDCLI:Text)
				oWSOpenTech:ncdcli		:= oWSOpenTech:nCDCliente
			Else
				Aadd(aMsgErr ,{ DtoC(dDataBase) + " - " + Time() , "OptLogin" , oWSOpenTech:oWSsgrListaEmpresasPASUsuarioResult:cReturnDescription } )
				lRet := .F.
			EndIf
		EndIf
		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrListaPASUsuario.XML' )
		EndIf
	EndIf

	If Len(aMsgErr) > 0
		//Função genérica para gravar o log de processamento
		TmsGrvLog( aMsgErr )
	EndIf
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsGrvLog ³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³10.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Função generica para gravacao de log do processamento.							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TmsGrvLog(ExpA1,ExpL1,ExpL2,ExpC1,ExpC2)					        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 - Vetor Tridimensional com as informações a serem gravadas no arquivo,		³±±
±±³			 ³seguindo a seguinte estrutura: 	      						                    ³±±
±±³			 ³ x[1] - Data + Hora do processamento												³±±
±±³			 ³ x[2] - Rotina em que ocorreu o Erro/Mensagem Informativa       	                ³±±
±±³			 ³ x[3] - Texto do erro/informação.       						                    ³±±
±±³			 ³ExpL1 - .T. grava o cabeçalho no log, .F. não grava o cabeçalho	                ³±±
±±³			 ³ExpL2 - .T. exibe o log, .F. não exibe o log								        ³±±
±±³			 ³ExpC1 - Nome da rotina que ira aparecer no cabeçalho, caso esteja habilitado para ³±±
±±³			 ³gravar o cabeçalho do log															³±±
±±³			 ³ExpC2 - Informação complementar do cabeçalho, descrição da rotina Principal		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil																				³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TmsGrvLog( aLogs , lCabec , lExibe , cCabec , cDetalhe)

	Local nx		:= 0
	Local cTexto	:= ""
	Local cQuebra	:= ""
	Local cAux		:= ""
	
	Default aLogs	:= {}
	Default lCabec	:= .F.
	Default lExibe	:= .F.
	Default cCabec	:= "TmsGrvLog"
	Default cDetalhe:= ""
	
	If lCabec

		//Monta o cabeçalho do Log
		
		cTexto := "********************************************* " + CRLF
		cTexto += "| Rotina:   | " + PadR(cCabec , 30 , "" ) + "| " + CRLF
		cTexto += "********************************************* " + CRLF
		cTexto += "| Inicio:   | " + PadR(DtoC(dDataBase) + " - " + Time() , 30 , "" ) + "| " + CRLF
		cTexto += "********************************************* " + CRLF
		cQuebra:= Iif( Len(AllTrim(cDetalhe))> 30, SubStr(AllTrim(cDetalhe), 30 ) , "" )
		cTexto += "| Detalhe:  | " + SubStr(AllTrim(cDetalhe), 1 , 30 ) + "| " + CRLF
		While Len(cQuebra) > 0
			If Len(cQuebra) > 30
				cAux := SubStr(AllTrim(cQuebra), 30 )
			EndIf
			cQuebra := SubStr(AllTrim(cQuebra), 1 , 30 ) 
			cTexto	+= "|           | " + PadR(cQuebra , 30 , "") + "|" + CRLF
			cQuebra := cAux
		EndDo
		cTexto += "********************************************* " + CRLF

		AutoGrLog(cTexto)
		cTexto := ""
	EndIf
	//Escreve a mensagem de erro no log
	For nx:= 1 to Len(aLogs)
		If Valtype(aLogs[nx][3]) == "U"
			aLogs[nx][3] := "Erro Desconhecido"
		EndIf
		cTexto := aLogs[nx][1] +  " - " + aLogs[nx][2] + "() -> "+ aLogs[nx][3]
		AutoGrLog(cTexto) //Função padrão que gera um log na system do protheus
	Next nx
	
	If lExibe
		//Somente ira apresentar o log, caso o usuario deseje
		MostraErro()
	EndIf
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSSrcXXF ³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³10.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Função generica para buscar os valores na tabela de De/Para, para integracao		³±±
±±³			 ³ OpenTech						 	      						                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSSrcXXF(ExpC1,ExpC2,ExpC3,ExpL1)						        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Alias a ser buscado														³±±
±±³			 ³ExpC2 - Campo a ser considerado na busca											³±±
±±³			 ³ExpC3 - Informação utilizada como referencia de busca								³±±
±±³			 ³ExpL1 - Indica se o valor a ser retornado é o interno ou o externo				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cTexto - Informação digitada na Tabela De/Para									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSSrcXXF(cAlias, cCampo, cBusca , lInt, cTabela)
	
	Local cTexto	:= ""
	
	Default cAlias	:= ""
	Default cCampo	:= ""
	Default cBusca	:= ""
	Default cTabela	:= ""
	Default lInt	:= .F.
	
	If lInt
		cTexto := AllTrim( CFGA070INT( "OPENTECH" ,  cAlias , cCampo , cBusca, cTabela ) )//Busca o valor interno do De/Para
	Else
		cTexto := AllTrim( CFGA070EXT( "OPENTECH" ,  cAlias , cCampo , cBusca, cTabela ) ) //Busca o valor externo do De/Para
	EndIf
	
Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsWsOTMot³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³10.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Função que verifica se o motorista ja existe no Sistema OpenSil, se não existir	³±±
±±³			 ³irá cadastrar o motorista informado pelo parametro.			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TmsWsOTMot(ExpO1,ExpC1)									        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 - Objeto criado pela cliente do WebService OpenTech							³±±
±±³			 ³ExpC1 - Código do motorista a ser incluido.										³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet - .T. continuar o processamento, .F. abortar									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TmsWsOTMot(oWsOpenTech , cCodMot)
	
	Local aAreaDA4	:= DA4->( GetArea() )
	Local aMsg		:= {}
	
	Local cTipVinc	:= ""
	Local cUFCNH	:= ""
	//Local cCatCNH	:= ""
	Local cMsg		:= ""
	Local cFormato	:= "AAAA-MM-DD"
	
	Local lGrava	:= .T.
	Local lRet		:= .T.
	Local lTMSXML	:= GetMV( 'MV_TMSXML',, .F. )
	
	Local nPosMun	:= 0
	Local nPosUf	:= 0
	
	DA4->(dbSetOrder(1))
	DA4->( dbSeek(xFilial("DA4")+cCodMot) )
	                                        
	oWSOpenTech:cnrDocumento  := DA4->DA4_CGC
	oWSOpenTech:sgrConsultaPF() //Método para buscar se o motorista ja existe
	//Grava o xml enviado para o método
	If lTMSXML
		TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrConsultaPF.XML' )
	EndIf
		
	If oWSOpenTech:oWSsgrConsultaPFResult:cReturnDescription == "OK"
		Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTMot" , "Motorista: " + AllTrim(DA4->DA4_NOME) + "/ Cod:"+ cCodMot + " ja está cadastrado no sistema OpenSil."})
		lGrava := .F.
	ElseIf oWSOpenTech:oWSsgrConsultaPFResult:nReturnId != 3
		Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTMot" , oWSOpenTech:oWSsgrConsultaPFResult:cReturnDescription })
		lGrava := .F.
	EndIf
	//Envia as informaçoes do motorista para o OpenSil
	If lGrava
		oWSOpenTech:cdtDocEmissao		:= TMSTranDt(DtoC(DA4->DA4_DTECNH),cFormato)//StrZero(Year(DA4->DA4_DTECNH),4)+"-"+StrZero(Month(DA4->DA4_DTECNH),2)+"-"+StrZero(Day(DA4->DA4_DTECNH),2)
		oWSOpenTech:cdtDocEmissaoCNH	:= TMSTranDt(DtoC(DA4->DA4_DTECNH),cFormato)//StrZero(Year(DA4->DA4_DTECNH),4)+"-"+StrZero(Month(DA4->DA4_DTECNH),2)+"-"+StrZero(Day(DA4->DA4_DTECNH),2)
		oWSOpenTech:cdtDocVencCNH		:= TMSTranDt(DtoC(DA4->DA4_DTVCNH),cFormato)//StrZero(Year(DA4->DA4_DTVCNH),4)+"-"+StrZero(Month(DA4->DA4_DTVCNH),2)+"-"+StrZero(Day(DA4->DA4_DTVCNH),2) //DA4_RGDT
		oWSOpenTech:cdtDocVencMOOP		:= "" //Opcional nao enviar
		oWSOpenTech:cstrDocCPF			:= DA4->DA4_CGC
		oWSOpenTech:cstrDocRG			:= DA4->DA4_RG
		oWSOpenTech:cstrDocNrCNH		:= DA4->DA4_NUMCNH
		oWSOpenTech:nnumDocOrgExp		:= 1
		oWSOpenTech:cstrDocNrRegistro	:= DA4->DA4_REGCNH
		oWSOpenTech:cdtDpNascimento		:= TMSTranDt(DtoC(DA4->DA4_DATNAS),cFormato)//StrZero(Year(DA4->DA4_DATNAS),4)+"-"+StrZero(Month(DA4->DA4_DATNAS),2)+"-"+StrZero(Day(DA4->DA4_DATNAS),2) //DA4_DATNAS
		oWSOpenTech:nnumDpNacionalidade	:= oWSOpenTech:nCDPaisOrigem
		oWSOpenTech:cstrDpNome			:= DA4->DA4_NOME
		oWSOpenTech:cstrEndFone1		:= DA4->DA4_TEL
		oWSOpenTech:cstrEndFone2		:= DA4->DA4_TELREC
		oWSOpenTech:cstrEndFax			:= ""
		oWSOpenTech:ncdEntidadeMOPP		:= 0
		oWSOpenTech:cnrMOPP				:= ""
		oWSOpenTech:cdtContratacao		:= ""
		oWSOpenTech:cnrMatricula		:= ""
		oWSOpenTech:cstrDocCategoria	:= DA4->DA4_CATCNH
		
		
		//Busca o municipio pelo método da OpenTech
		oWSOpenTech:ctipopesquisa	:= "N"
		oWSOpenTech:cparametro		:= AllTrim(DA4->DA4_MUN)
		oWSOpenTech:sgrProcuraCidade()

		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrProcuraCidade.XML' )
		EndIf

		If oWSOpenTech:oWSsgrProcuraCidadeResult:cReturnDescription == "OK"
			If ValType(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB) == "O"
				oWSOpenTech:nnumEndCidade := Val(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB:_CDCID:Text)
			ElseIf ( nPosMun := AScan(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB,{|x| NoAcento(AllTrim(Upper(x:_DSCIDADE:TEXT))) == AllTrim(DA4->DA4_MUN) .And. x:_DSUF:TEXT == AllTrim(DA4->DA4_EST) }) ) > 0 
				oWSOpenTech:nnumEndCidade := Val(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB[nPosMun]:_CDCID:Text)
			Else
				Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTMot" , "Municipio " + AllTrim(DA3->DA3_MUNPLA) + ", não encontrado no método sgrProcuraCidade." } )
			EndIf
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTMot" , oWSOpenTech:oWSsgrProcuraCidadeResult:cReturnDescription } )
		EndIf
		
		//Busca o código do estado pelo método
		oWSOpenTech:sgrListaUF()
		If oWSOpenTech:oWSsgrListaUFResult:cReturnDescription == "OK"
			If ValType(_oXmlRet:_sgrListaUFResponse:_sgrListaUFResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB) == "A"
				If ( nPosUf := AScan(_oXmlRet:_sgrListaUFResponse:_sgrListaUFResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB,{|x| AllTrim(Upper(x:_DSSIGLAUF:TEXT)) == AllTrim(DA4->DA4_ESTCNH) }) ) > 0 
					oWSOpenTech:nnumDocUF := Val(_oXmlRet:_sgrListaUFResponse:_sgrListaUFResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB[nPosUf]:_CDUF:Text)
				EndIf
			EndIf
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTMot" , oWSOpenTech:oWSsgrListaUFResult:cReturnDescription } )
		EndIf
		//Atributos que precisam da tabela De/Para
		cTipVinc := TMSSrcXXF("DA4", "DA4_TIPMOT", DA4->DA4_TIPMOT , .F.,"DA4")
		If !Empty(cTipVinc)
			oWSOpenTech:cstrDocVinculo := cTipVinc
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTMot" , "Não foi encontrado relacionamento para o campo Tipo Motorista(DA4_TIPMOT) na tabela De/Para(XXF)" })
		EndIf
		/*
		cUFCNH := TMSSrcXXF("DA4", "DA4_ESTCNH", DA4->DA4_ESTCNH , .F.)
		If !Empty(cUFCNH)
			oWSOpenTech:nnumDocUF			:= Val(cUFCNH)
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTMot" , "Não foi encontrado relacionamento para o campo Estado CNH(DA4_ESTCNH) na tabela De/Para(XXF)" })
		EndIf
		*/
		//cCatCNH := TMSSrcXXF("DA4", "DA4_CATCNH", DA4->DA4_CATCNH , .F.)
		/*If !Empty(cCatCNH)
			oWSOpenTech:cstrDocCategoria := DA4->DA4_CATCNH
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTMot" , "Não foi encontrado relacionamento para o campo Categoria CNH(DA4_ESTCNH) na tabela De/Para(XXF)" })
		EndIf*/
		
		//Chama o método para gravar as informações do motorista
		oWSOpenTech:sgrAdicionarPessoaFisicaRapidoV2()
		If oWSOpenTech:oWSsgrAdicionarPessoaFisicaRapidoV2Result:cReturnDescription == "OK"
			cMsg := "Motorista " + AllTrim(DA4->DA4_NOME) + "/CPF: " + DA4->DA4_CGC + " foi incluido com sucesso no sistema OpenSil"
		Else
			cMsg := oWSOpenTech:oWSsgrAdicionarPessoaFisicaRapidoV2Result:cReturnDescription
			If ValType(cMsg) == "U"
				cMsg := GetWSCError()
			EndIf
			lRet := .F.
		EndIf
		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrAdicionarPessoaFisicaRapidoV2.XML' )
		EndIf
		/*If ValType(cMsg) == "U"
			cMsg := ""
		EndIf*/
		Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTMot" , cMsg } )
	EndIf
	//Grava as mensagens no log de processamento
	If Len(aMsg) > 0
		TmsGrvLog(aMsg)
	EndIf
	
	RestArea(aAreaDA4)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsWsOTVei³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³11.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Função que verifica se o veículo ja existe no Sistema OpenSil, se não existir		³±±
±±³			 ³irá cadastrar o veículo informado pelo parametro.				                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TmsWsOTVei(ExpO1,ExpC1)									        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 - Objeto criado pela cliente do WebService OpenTech							³±±
±±³			 ³ExpC1 - Código do veículo a ser incluido.											³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet - .T. continuar o processamento, .F. abortar									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TmsWsOTVei(oWsOpenTech , cCodVei )

	Local aAreaDA3	:= DA3->( GetArea() )
	Local aAreaDAW	:= DAW->( GetArea() )
	Local aMsg		:= {}
	
	Local cCodMarca	:= ""
	Local cCodCor	:= ""
	Local cCodMod	:= ""
	Local cCodTp	:= ""
	Local cCodFr	:= ""
	Local cCodCarr	:= ""
	Local cCodEmpR	:= ""
	
	Local nCount	:= 1
	
	Local lRet		:= .T.
	Local lGrava	:= .T.
	Local lTMSXML	:= GetMV( 'MV_TMSXML',, .F. )
	
	DA3->( dbSetOrder(1) )
	DA3->( dbSeek(xFilial("DA3")+cCodVei) )
	DUT->( dbSetOrder(1) )
	DUT->( dbSeek(xFilial("DUT")+DA3->DA3_TIPVEI) )
	oWSOpenTech:cnrPlaca  := STRTRAN(DA3->DA3_PLACA , "-" , "" ) //retira o - da placa

	oWSOpenTech:sgrConsultaVeic()

	//Grava o xml enviado para o método
	If lTMSXML
		TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrConsultaVeic.XML' )
	EndIf
	
	If oWSOpenTech:oWSsgrConsultaVeicResult:cReturnDescription == "OK"
		Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" , "Veículo de placa: " + AllTrim(DA3->DA3_PLACA) + " já cadastrado no OpenSil." } )
		oWSOpenTech:sgrRetornaVeicV2()
		lGrava := .F.
	ElseIf oWSOpenTech:oWSsgrConsultaVeicResult:nReturnId != 3
		Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" ,oWSOpenTech:oWSsgrConsultaVeicResult:cReturnDescription } )
		lGrava := .F.
	EndIf
	
	If lGrava
    	//Atributos que utilizam a tabela De/Para
		cCodMarca := TMSSrcXXF("DA3", "DA3_MARVEI", DA3->DA3_MARVEI , .F.,"DA3")
		If !Empty(cCodMarca)
			oWSOpenTech:nCDMarcaVeic := Val(cCodMarca)
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" , "Não foi encontrado relacionamento para o campo Marca(DA3_MARVEI) na tabela De/Para(XXF)" })
		EndIf
		
		cCodMod := TMSSrcXXF("DA3", "DA3_DESC", DA3->DA3_DESC , .F.,"DA3")
		If !Empty(cCodMod)
			oWSOpenTech:nCDModVeic :=Val(cCodMod)
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" , "Não foi encontrado relacionamento para o campo Modelo(DA3_DESC) na tabela De/Para(XXF)" })
		EndIf
		
		cCodTp := TMSSrcXXF("DA3", "DA3_TIPVEI", DA3->DA3_TIPVEI , .F.,"DA3")
		If !Empty(cCodTp)
			oWSOpenTech:nCDTpVeic := Val(cCodTp)
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" , "Não foi encontrado relacionamento para o campo Tipo Veiculo(DA3_TIPVEI) na tabela De/Para(XXF)" })
		EndIf
		cCodCor := TMSSrcXXF("DA3", "DA3_CORVEI", DA3->DA3_CORVEI , .F.,"DA3")
		If !Empty(cCodCor)
			oWSOpenTech:nCDCor := Val(cCodCor)
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" , "Não foi encontrado relacionamento para o campo Cor(DA3_CORVEI) na tabela De/Para(XXF)" })
		EndIf
		
		cCodCarr := TMSSrcXXF("DUT", "DUT_TIPCAR", DUT->DUT_TIPCAR , .F.,"DUT")
		If !Empty(cCodCarr)
			oWSOpenTech:nCDTipoCar := Val(cCodCarr)
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" , "Não foi encontrado relacionamento para o campo Tipo Carroceria(DUT_TIPCAR) na tabela De/Para(XXF)" })
		EndIf
		
		cCodFr := TMSSrcXXF("DA3", "DA3_FROVEI", DA3->DA3_FROVEI , .F.,"DA3")
		If !Empty(cCodFr)
			oWSOpenTech:cFlVinculo := cCodFr
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" , "Não foi encontrado relacionamento para o campo Frota(DA3_FROVEI) na tabela De/Para(XXF)" })
		EndIf

		//Busca o municipio pelo método da OpenTech
		oWSOpenTech:ctipopesquisa	:= "N"
		oWSOpenTech:cparametro		:= AllTrim(DA3->DA3_MUNPLA)
		oWSOpenTech:sgrProcuraCidade()

		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrProcuraCidade.XML' )
		EndIf

		If oWSOpenTech:oWSsgrProcuraCidadeResult:cReturnDescription == "OK"
			If ValType(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB) == "O"
				oWSOpenTech:ncdCidLicencia := Val(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB:_CDCID:Text)
			ElseIf ( nPosMun := AScan(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB,{|x| NoAcento(AllTrim(Upper(x:_DSCIDADE:TEXT))) == AllTrim(DA3->DA3_MUNPLA) .And. x:_DSUF:TEXT == AllTrim(DA3->DA3_ESTPLA) }) ) > 0 
				oWSOpenTech:ncdCidLicencia := Val(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB[nPosMun]:_CDCID:Text)
			Else
				Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" , "Municipio " + AllTrim(DA3->DA3_MUNPLA) + ", não encontrado no método sgrProcuraCidade." } )
			EndIf
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" , oWSOpenTech:oWSsgrProcuraCidadeResult:cReturnDescription } )
		EndIf
		//Busca as informações dos rastreadores a partir da tabela DAW
		DAW->(dbSetOrder(1))
		If DAW->( dbSeek(xFilial("DAW")+cCodVei) )
			While DAW->(!Eof()) .And. DAW->( DAW_FILIAL+DAW_CODVEI ) == ( xFilial("DAW")+cCodVei )
				If nCount == 1
					cCodEmpR := TMSSrcXXF("DAW", "DAW_CODRAS", DAW->(DAW_CODRAS+DAW_LOJRAS) , .F.,"DAW")
					If !Empty(cCodEmpR)
						oWSOpenTech:ncdEmpRastrea	:= Val(cCodEmpR)
						oWSOpenTech:ccdEnderRastr	:= DAW->DAW_IDRAS
					Else
						Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" , "Não foi encontrado relacionamento para o campo Fabricante(DAW_CODRAS) na tabela De/Para(XXF)" })
					EndIf
				ElseIf nCount == 2
					cCodEmpR := TMSSrcXXF("DAW", "DAW_CODRAS", DAW->DAW_CODRAS , .F.,"DAW")
					If !Empty(cCodEmpR)
						oWSOpenTech:ncdEmpRastrea2	:= Val(cCodEmpR)
						oWSOpenTech:ccdEnderRastr2	:= DAW->DAW_IDRAS
					Else
						Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" , "Não foi encontrado relacionamento para o campo Fabricante(DAW_CODRAS) na tabela De/Para(XXF)" })
					EndIf
				EndIf
				cCodEmpR := ""
				DAW->(dbSkip())
				nCount++
			EndDo
		Else
			oWSOpenTech:ncdEmpRastrea	:= -1
			oWSOpenTech:ccdEnderRastr	:= ""
		EndIf
		//Verifica se os valores do segundo rastreador foram preenchidos
		If Valtype(oWSOpenTech:ncdEmpRastrea2) == "U"
			oWSOpenTech:ncdEmpRastrea2	:= -1
			oWSOpenTech:ccdEnderRastr2	:= ""
		EndIf

		oWSOpenTech:nnrAnoFab		:= Val(DA3->DA3_ANOFAB)		
		oWSOpenTech:cnrFrota		:= ""
		oWSOpenTech:nvlCapPallets	:= 0
		oWSOpenTech:nvlTara			:= DA3->DA3_TARA
		oWSOpenTech:nvlCapVol		:= DA3->DA3_CAPACN //-> Capacidade nominal
		oWSOpenTech:nvlCapPeso		:= DA3->DA3_CAPACM //-> Capacidade Maxima
		
		oWSOpenTech:oWSacessorios:New()
		//Executa o método para enviar as informações do véiculo para o sistema OpenSil
		oWSOpenTech:sgrAdicionarVeiculoRapidoCompV4()
		If oWSOpenTech:oWSsgrAdicionarVeiculoRapidoCompV4Result:cReturnDescription == "OK"
			lRet := .T.
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" , "Veículo de placa:" + DA3->DA3_PLACA+ ", foi enviado com sucesso para o sistema OpenSil." })
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsWsOTVei" , oWSOpenTech:oWSsgrAdicionarVeiculoRapidoCompV4Result:cReturnDescription } )
			lRet := .F.
		EndIf
		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrAdicionarVeiculoRapidoCompV4.XML' )
		EndIf
	EndIf
	//Grava as mensagens no log de processamento
	If Len(aMsg) > 0
		TmsGrvLog(aMsg)
	EndIf
		
	RestArea(aAreaDA3)
	RestArea(aAreaDAW)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsChkIntg³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³11.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Função que verifica se todas as tabelas e campos que são utilizadas pela			³±±
±±³			 ³integração foram criadas no ambiente							                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TmsChkIntg()												        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³																					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet - .T. continuar o processamento, .F. abortar									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TmsChkIntg()
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsGrvViag³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³11.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Função que inclui a viagem no sistema OpenSil via metodos do WebService			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TmsGrvViag(ExpO1,ExpA1,ExpC1)								        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 - Objeto criado pela cliente do WebService OpenTech							³±±
±±³			 ³ExpA1 - Vetor com as informações dos veiculos e motoristas da viagem				³±±
±±³			 ³ x[1] - Código do veiculo principal						        			    ³±±
±±³			 ³ x[2] - código do 1º reboque, se existir					        			    ³±±
±±³			 ³ x[3] - código do 2º reboque, se existir					        			    ³±±
±±³			 ³ x[4] - código do motorista principal						        			    ³±±
±±³			 ³ExpC1 - Indica o serviço de transporte (Coleta, Transporte, Entrega) 			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet - .T. gravou no OpenSil, .F. não gravou										³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TmsGrvViag(oWsOpenTech, aVeic , cSerTMS)

	Local lRet		:= .F.
	Local lTMSXML	:= GetMV( 'MV_TMSXML',, .F. )
	
	Local cFilOri	:= DTQ->DTQ_FILORI
	Local cViagem	:= DTQ->DTQ_VIAGEM
	Local cCodEmpR	:= ""
	Local cCodTransp:= ""
	Local cMsgErr	:= ""
	Local cCliDes	:= ""
	Local cLojDes	:= ""
	Local cCodProd	:= AllTrim( GetMv("MV_OPTPROD" , .F. , "") )
	Local cDtPrevIni:= ""
	Local cDtPrevFim:= ""
	Local cCdCid	:= ""
	
	Local nValMer	:= 0
	//Local nQTDProd	:= 0
	Local nPesoMer	:= 0
	Local nCodReg	:= 0
	
	Local aCidade	:= {}
	Local aMsg		:= {}
	Local aAreaSX2	:= {}
	
	Local dDataPrev	:= StoD("")
	
	If Len(aVeic) > 1
		//Modifica o tamanho do array, pois só serão enviados 1 motorista e 1 veiculo
		aSize(aVeic,1)
	EndIf
	//Busca o código do tipo de documento
	oWSOpenTech:sgrListaTipoDocumento()
		
	//Grava o xml enviado para o método
	If lTMSXML
		TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrListaTipoDocumento.XML' )
	EndIf
		
	If oWSOpenTech:oWSsgrListaTipoDocumentoResult:cReturnDescription == "OK"
		If ( nPosTpDoc := AScan(_oXmlRet:_sgrListaTipoDocumentoResponse:_sgrListaTipoDocumentoResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB,{|x| NoAcento(AllTrim(Upper(x:_DSDOCUMENTO:TEXT))) == "CONHECIMENTO DE FRETE" }) ) > 0 //DT6_TIPDOC
			nTpDoc := Val(_oXmlRet:_sgrListaTipoDocumentoResponse:_sgrListaTipoDocumentoResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB[nPosTpDoc]:_CDDOC:Text)
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsGrvViag" , "Tipo de Documento não encontrado no método sgrListaTipoDocumento." } )
		EndIf
	Else
		Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsGrvViag" , oWSOpenTech:oWSsgrListaTipoDocumentoResult:cReturnDescription } )
	EndIf
	
	oWSOpenTech:ncdpaisorigemcavalo		:= oWSOpenTech:nCDPaisOrigem
	oWSOpenTech:cnrplacacavalo			:= AllTrim( STRTRAN(Posicione("DA3",1,xFilial("DA3")+aVeic[1][1],"DA3_PLACA"),"-","") )
	
	oWSOpenTech:ncdpaisorigemcarreta1	:= Iif( !Empty(aVeic[1][2]) , oWSOpenTech:nCDPaisOrigem,-1 )
	oWSOpenTech:cnrplacacarreta1		:= Iif( !Empty(aVeic[1][2]) , STRTRAN(Posicione("DA3",1,xFilial("DA3")+aVeic[1][2],"DA3_PLACA"),"-","") , "" )
	
	oWSOpenTech:ncdpaisorigemcarreta2	:= Iif( !Empty(aVeic[1][3]) , oWSOpenTech:nCDPaisOrigem,-1)
	oWSOpenTech:cnrplacacarreta2		:= Iif( !Empty(aVeic[1][3]) , STRTRAN(Posicione("DA3",1,xFilial("DA3")+aVeic[1][3],"DA3_PLACA"),"-","") , "" )
	
	oWSOpenTech:ncdpaisorigemmot1		:= oWSOpenTech:nCDPaisOrigem
	oWSOpenTech:cnrdocmotorista1		:= AllTrim( Posicione("DA4",1,xFilial("DA4")+aVeic[1][4],"DA4_CGC") )
	oWSOpenTech:cnomemot1				:= AllTrim( Posicione("DA4",1,xFilial("DA4")+aVeic[1][4],"DA4_NOME") )
	oWSOpenTech:ccdvincmot1				:= ""
	//Não ira utilizar segundo motorista
	oWSOpenTech:ncdpaisorigemmot2		:= -1 
	oWSOpenTech:cnrdocmotorista2		:= ""
	oWSOpenTech:cnomemot2				:= ""
	oWSOpenTech:ccdvincmot2				:= ""
	oWSOpenTech:ncdembarcador			:= oWSOpenTech:nCDCliente
	
	//Busca a data prevista inicial e final da viagem com base nas operações
	TmsDtPrev(cFilOri, cViagem, @cDtPrevIni , @cDtPrevFim , "AAAA-MM-DD" , .T. )
	
	oWSOpenTech:cdtprevini := cDtPrevIni
	oWSOpenTech:cdtprevfim := cDtPrevFim
	
	aAreaSX2 := SX2->( GetArea() )
	
	//Verifica se a tabela de Rastreadores existe
	SX2->(dbSetOrder(1))
	If SX2->(dbSeek("DAW"))
		//Posiciona no veículo para pegar informações do rastreador
		DAW->(dbSetOrder(1))
		If DAW->( dbSeek(xFilial("DAW")+aVeic[1][1]) )//Veiculo principal
			cCodEmpR := TMSSrcXXF("DAW", "DAW_CODRAS", DAW->DAW_CODRAS , .F.,"DAW")
			If !Empty(cCodEmpR)
				oWSOpenTech:crastreadorcavalo := AllTrim( DAW->DAW_IDRAS )
				oWSOpenTech:ncdemprastrcavalo := Val(cCodEmpR)
			Else
				Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsGrvViag" , "Não foi encontrado relacionamento para o campo Fabricante(DAW_CODRAS) na tabela De/Para(XXF)" })
			EndIf
		Else
			oWSOpenTech:crastreadorcavalo := ""
			oWSOpenTech:ncdemprastrcavalo := -1
		EndIf
		cCodEmpR := "-1" //caso não exista carreta
		
		//Procura o código do rastreador da carreta
		If DAW->( dbSeek(xFilial("DAW")+aVeic[1][2]) )
			cCodEmpR := TMSSrcXXF("DAW", "DAW_CODRAS", DAW->DAW_CODRAS , .F.,"DAW")
			If Empty(cCodEmpR)
				Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsGrvViag" , "Não foi encontrado relacionamento para o campo Fabricante(DAW_CODRAS) na tabela De/Para(XXF)" })
			EndIf
		EndIf
		
		oWSOpenTech:crastreadorcarreta1 := AllTrim(DAW->DAW_IDRAS) //Caso não encontre a variavel ficara em branco
		oWSOpenTech:ncdemprastrcarreta1 := Val(cCodEmpR)
	Else
		//Se não existir a tabela de rastreadores, não envia informações
		oWSOpenTech:crastreadorcavalo 	:= ""
		oWSOpenTech:ncdemprastrcavalo 	:= -1	
		oWSOpenTech:crastreadorcarreta1 := ""
		oWSOpenTech:ncdemprastrcarreta1 := -1
	EndIf
	RestArea(aAreaSX2)
	
	aCidade := TmsCidRot(cFilOri, cViagem)
	//Busca os códigos das cidades
	oWSOpenTech:ctipopesquisa := "N"
	oWSOpenTech:cparametro  := aCidade[1][3]
	oWSOpenTech:sgrProcuraCidade()

	//Grava o xml enviado para o método
	If lTMSXML
		TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrProcuraCidade.XML' )
	EndIf
	
	If oWSOpenTech:oWSsgrProcuraCidadeResult:cReturnDescription == "OK"
		If ValType(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB) == "O"
			oWSOpenTech:ncdcidorigem := Val(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB:_CDCID:Text)
		ElseIf ( nPosMun := AScan(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB,{|x| NoAcento(AllTrim(Upper(x:_DSCIDADE:TEXT))) == aCidade[1][3] .And. x:_DSUF:TEXT == aCidade[1][1] }) ) > 0 //DA4_MUN
			oWSOpenTech:ncdcidorigem := Val(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB[nPosMun]:_CDCID:Text)
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsGrvViag" , "Municipio" + aCidade[1][3] + ",não encontrado no método sgrProcuraCidade." } )
		EndIf
	Else
		Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsGrvViag" , oWSOpenTech:oWSsgrProcuraCidadeResult:cReturnDescription } )
	EndIf
	
	oWSOpenTech:cparametro  := aCidade[2][3]
	oWSOpenTech:sgrProcuraCidade()
	
	//Grava o xml enviado para o método
	If lTMSXML
		TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrProcuraCidade.XML' )
	EndIf
	
	If oWSOpenTech:oWSsgrProcuraCidadeResult:cReturnDescription == "OK"
		If ValType(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB) == "O"
			oWSOpenTech:ncdciddestino := Val(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB:_CDCID:Text)
		ElseIf ( nPosMun := AScan(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB,{|x| NoAcento(AllTrim(Upper(x:_DSCIDADE:TEXT))) == aCidade[2][3] .And. x:_DSUF:TEXT == aCidade[2][1] }) ) > 0 //DA4_MUN
			oWSOpenTech:ncdciddestino := Val(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB[nPosMun]:_CDCID:Text)
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsGrvViag" , "Municipio" + aCidade[2][3] + ",não encontrado no método sgrProcuraCidade." } )
		EndIf
	Else
		Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsGrvViag" , oWSOpenTech:oWSsgrProcuraCidadeResult:cReturnDescription } )
	EndIf
	
	If cSerTMS == STRZERO(3,Len(DTQ->DTQ_SERTMS))
		nTipOper := 3 //ENTREGA
	ElseIf cSerTMS == STRZERO(1,Len(DTQ->DTQ_SERTMS))
		nTipOper := 2 //COLETA
	ElseIf cSerTMS == STRZERO(2,Len(DTQ->DTQ_SERTMS))
		nTipOper := 1 //TRANSFERECIA
	EndIf
	
	oWSOpenTech:ncdtipooperacao	:= nTipOper //1=TRANSFERENCIA, 2=COLETA, 3=ENTREGA, 4=COLETA/ENTREGA	
	
	oWSOpenTech:ncdrota := -1 //Nao utilizar o metodo abaixo pois nao sera obrigatorio antes de gestao de risco.
	/*
	oWSOpenTech:sgrListaRotas()
	If oWSOpenTech:oWSsgrListaRotasResult:cReturnDescription == "OK"
		If ( nPosRot := AScan(_oXmlRet:_sgrListaRotasResponse:_sgrListaRotasResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB,{|x| "SAO PAULO" $ NoAcento(AllTrim(Upper(x:_DSROTA:TEXT)))  .And.  "BELO HORIZONTE" $ NoAcento(AllTrim(Upper(x:_DSROTA:TEXT))) }) ) > 0 //DA4_MUN
			oWSOpenTech:ncdrota := Val(_oXmlRet:_sgrListaRotasResponse:_sgrListaRotasResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB[nPosRot]:_CDROTA:Text)
		Else
			cMsgErr := "Rota não encontrado no método sgrListaRotas."
			Break
		EndIf
	Else
		cMsgErr := oWSOpenTech:oWSsgrListaRotasResult:cReturnDescription
		Break
	EndIf
	*/
	DUD->( dbSetOrder(2) )//DUD_FILIAL+DUD_FILORI+DUD_VIAGEM+DUD_SEQUEN+DUD_FILDOC+DUD_DOC+DUD_SERIE
	DT6->( dbSetOrder(1) )//DT6_FILIAL+DT6_FILDOC+DT6_DOC+DT6_SERIE	
	DT5->( dbsetOrder(1) )//DT5_FILIAL+DT5_FILORI+DT5_NUMSOL
	DUE->( dbSetOrder(1) )//DUE_FILIAL+DUE_DDD+DUE_TEL
	SA1->( dbSetOrder(1) )//A1_FILIAL+A1_COD+A1_LOJA
	DAR->( dbSetOrder(1) )//DAR_FILIAL+DAR_FILENT+DAR_ENTIDA+DAR_CODENT+DAR_LATITU+DAR_LONGIT
    
    DUD->( dbSeek( cChaveDUD:= xFilial("DUD")+cFilOri+cViagem ) )
    
    AAdd(oWSOpenTech:oWSdocumentos:oWSsgrDocumentoProduto,WsClassNew("sgrOpentech_sgrDocumentoProduto"))
    
    __cDocs := "<documentos>"
	While DUD->(!Eof()) .And. DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == cChaveDUD	
		
		DT6->(dbSeek(xFilial("DT6")+DUD->(DUD->DUD_FILDOC+DUD->DUD_DOC+DUD->DUD_SERIE) ) )
		nValMer		+= DT6->DT6_VALMER
		If DT6->DT6_PESO > DT6->DT6_PESOM3
			nPesoMer += DT6->DT6_PESO
		Else
			nPesoMer += DT6->DT6_PESOM3
		EndIf
		If cSerTMS == STRZERO(1,Len(DTQ->DTQ_SERTMS))
			//Se for coleta busca a data prevista de coleta no agendamento/solicitação de coleta
			DT5->( dbSeek(xFilial("DT5")+DT6->(DT6_FILDOC+DT6_DOC) ) )
			dDataPrev := DT5->DT5_DATPRV
			If !Empty(DT5->DT5_CLIDES) //Se não estiver preenchido usa o cliente solicitante como destinatario
				cCliDes	:= DT5->DT5_CLIDES
				cLojDes	:= DT5->DT5_LOJDES
			Else
				DUE->( dbSeek( xFilial("DUE")+DT5->(DT5_DDD+DT5_TEL) ) )
				cCliDes := DUE->DUE_CODCLI
				cLojDes	:= DUE->DUE_LOJCLI
			EndIf
		Else
			//Se for entrega ou transporte, pega o campo DT6_PRZENT
			dDataPrev	:= DT6->DT6_PRZENT
			cCliDes		:= DT6->DT6_CLIDES
			cLojDes		:= DT6->DT6_LOJDES
		EndIf
		SA1->( MsSeek( xFilial("SA1")+cCliDes+cLojDes ) )
		DAR->( MsSeek( xFilial("DAR")+xFilial("SA1")+"SA1"+cCliDes+cLojDes ) )// Tabela ENTIDADE X COORDENADA GEOPROC 
		
		
		If cSerTMS == STRZERO(1,Len(DTQ->DTQ_SERTMS))
			//Se for coleta busca o Código da Região de Origem do Solicitante
			DUE->(dbSetOrder(3))
			DUE->( dbSeek( xFilial("DUE")+cCliDes+cLojDes ) )
			DUY->( MsSeek( xFilial("DUY")+DUE->DUE_CDRSOL ) )
		Else
			DUY->( MsSeek(xFilial("DUY")+DUD->DUD_CDRCAL))
		EndIF
		
		CC2->( MsSeek(xFilial("CC2")+DUY->DUY_EST+DUY->DUY_CODMUN))
		//Verifica a cidade de destino do documento
		oWSOpenTech:cparametro  := AllTrim(CC2->CC2_MUN)
		oWSOpenTech:sgrProcuraCidade()
	
		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrProcuraCidade.XML' )
		EndIf
		
		If oWSOpenTech:oWSsgrProcuraCidadeResult:cReturnDescription == "OK"
			If ValType(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB) == "O"
				cCdCid := _oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB:_CDCID:Text
			ElseIf ( nPosMun := AScan(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB,{|x| NoAcento(AllTrim(Upper(x:_DSCIDADE:TEXT))) == AllTrim(CC2->CC2_MUN) .And. x:_DSUF:TEXT == AllTrim(CC2->CC2_EST) }) ) > 0 
				cCdCid := _oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB[nPosMun]:_CDCID:Text
			Else
				Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsGrvViag" , "Municipio" + CC2->CC2_MUN + ",não encontrado no método sgrProcuraCidade." } )
			EndIf
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsGrvViag" , oWSOpenTech:oWSsgrProcuraCidadeResult:cReturnDescription } )
		EndIf		
		
		nCodReg := TmsCodReg(SA1->A1_EST)
		//Monta o "vetor" de documentos.
		//Utilizado a string pois o método de criar este objeto não funciona. (Não reconhecido pelo protheus)
		__cDocs += "<sgrDocumentoProdutosSeqV2>"
		__cDocs += "<nrDoc>"+ DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE)+"</nrDoc>"
		__cDocs += "<tpDoc>"+AllTrim(Str(nTpDoc))+"</tpDoc>"
		__cDocs += "<valorDoc>"+AllTrim(Str(DT6->DT6_VALMER))+"</valorDoc>"
		__cDocs += "<tpOperacao>"+AllTrim(Str(oWSOpenTech:ncdtipooperacao))+"</tpOperacao>"
		__cDocs += "<dtPrevista>"+TMSTranDt(DtoC(dDataPrev),"AAAA-MM-DD") /*StrZero(Year(dDataPrev),4)+"-"+StrZero(Month(dDataPrev),2)+"-"+StrZero(Day(dDataPrev),2)*/+"</dtPrevista>" //Entrega
		__cDocs += "<dtPrevistaSaida>"+""+"</dtPrevistaSaida>"
		__cDocs += "<cdCid>"+AllTrim(cCdCid)+"</cdCid>"
		
		If !Empty(SA1->A1_ENDENT)
			__cDocs += "<dsRua>"+AllTrim(SubStr(SA1->A1_ENDENT,1, At(",",SA1->A1_ENDENT)-1 ))+"</dsRua>"
			__cDocs += "<nrRua>"+AllTrim(SubStr(SA1->A1_ENDENT,At(",",SA1->A1_ENDENT)+1 ))+"</nrRua>"
		Else
			__cDocs += "<dsRua>"+AllTrim(SubStr(SA1->A1_END,1, At(",",SA1->A1_END)-1 ))+"</dsRua>"
			__cDocs += "<nrRua>"+AllTrim(SubStr(SA1->A1_END,At(",",SA1->A1_END)+1 ))+"</nrRua>"
		EndIf
		__cDocs += "<complementoRua>"+""+"</complementoRua>"
		
		If !Empty(SA1->A1_BAIRROE)
			__cDocs += "<dsBairro>"+AllTrim(SA1->A1_BAIRROE)+"</dsBairro>"
		Else
			__cDocs += "<dsBairro>"+AllTrim(SA1->A1_BAIRRO)+"</dsBairro>"
		EndIf
		If !Empty(SA1->A1_CEPE)
			__cDocs += "<nrCep>"+AllTrim(SA1->A1_CEPE)+"</nrCep>"
		Else
			__cDocs += "<nrCep>"+AllTrim(SA1->A1_CEP)+"</nrCep>"
		EndIf
		
		__cDocs += "<nrFone1>"+AllTrim(SA1->A1_TEL)+"</nrFone1>"
		__cDocs += "<nrFone2>"+""+"</nrFone2>"
		__cDocs += "<cdEmbarcador>"+AllTrim(Str(oWSOpenTech:ncdembarcador))+"</cdEmbarcador>"
		__cDocs += "<cdPaisOrigemEmitente>"+ Alltrim(Str(oWSOpenTech:nCDPaisOrigem)) +"</cdPaisOrigemEmitente>"
		__cDocs += "<nrCnpjCpfEmitente>"+AllTrim(SM0->M0_CGC)+"</nrCnpjCpfEmitente>"
		__cDocs += "<cdPaisOrigemDestinatario>"+ Alltrim(Str(oWSOpenTech:nCDPaisOrigem)) +"</cdPaisOrigemDestinatario>"
		__cDocs += "<nrCnpjCPFDestinatario>"+AllTrim(SA1->A1_CGC)+"</nrCnpjCPFDestinatario>"
		__cDocs += "<nrCnpjCpfDestinatarioSequencia>"+""+"</nrCnpjCpfDestinatarioSequencia>"
		__cDocs += "<Latitude>"+IIf(!empty(DAR->DAR_LATITU),AllTrim(DAR->DAR_LATITU),"0")+"</Latitude>"
		__cDocs += "<Longitude>"+IIf(!empty(DAR->DAR_LONGIT),AllTrim(DAR->DAR_LONGIT),"0")+"</Longitude>"
		__cDocs += "<dsNome>"+AllTrim(SA1->A1_NOME)+"</dsNome>"
		__cDocs += "<qtVolumes>"+AllTrim(Str(DT6->DT6_QTDVOL))+"</qtVolumes>"
		__cDocs += "<qtPecas>"+AllTrim(Str(DT6->DT6_QTDVOL))+"</qtPecas>"
		__cDocs += "<nrLacreSIF>"+""+"</nrLacreSIF>"
		__cDocs += "<nrLacreArmador>"+""+"</nrLacreArmador>"
		__cDocs += "<dsNavio>"+""+"</dsNavio>"
		__cDocs += "<dsSiglaOrig>"+""+"</dsSiglaOrig>"
		__cDocs += "<dsSiglaDest>"+""+"</dsSiglaDest>"
		__cDocs += "<flRegiao>"+AllTrim(Str(nCodReg))+"</flRegiao>" //(Obrigatório) Código da Região do Destino (1 - Sul,2 - Sudoeste,3 - Centro-Oeste,4 - Nordeste,5 - Norte) 
		__cDocs += "<nrControleCliente1>"+DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE)+"</nrControleCliente1>" //DT6_FILDOC+DT6_DOC+DT6_SERIE
		__cDocs += "<nrControleCliente2>"+""+"</nrControleCliente2>"
		__cDocs += "<nrControleCliente3>"+""+"</nrControleCliente3>"
		__cDocs += "</sgrDocumentoProdutosSeqV2>"
		
		DUD->(dbSkip())
	EndDo
	__cDocs += "</documentos>"
	
    //Busca o código da transportadora
	oWSOpenTech:sgrListaTransportadoras()

	//Grava o xml enviado para o método
	If lTMSXML
		TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrListaTransportadoras.XML' )
	EndIf
	
	If oWSOpenTech:oWSsgrListaTransportadorasResult:cReturnDescription == "OK"
		If Valtype(_oXmlRet:_SGRLISTATRANSPORTADORASRESPONSE:_SGRLISTATRANSPORTADORASRESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB) == "A"
			If (nPos := aScan(_oXmlRet:_SGRLISTATRANSPORTADORASRESPONSE:_SGRLISTATRANSPORTADORASRESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB, {|x| x:_NRCGCCPF:TEXT == AllTrim(SM0->M0_CGC)} ) ) > 0
				oWSOpenTech:ncdtransp := Val( _oXmlRet:_SGRLISTATRANSPORTADORASRESPONSE:_SGRLISTATRANSPORTADORASRESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB[nPos]:_CDTRANSP:TEXT )
			Else
				Aadd(aMsg ,{ DtoC(dDataBase) + " - " + Time() , "TmsGrvViag" , "Não foi encontrado código para a transportadora:" + AllTrim(SM0->M0_NOME) + "- CPF/CNPJ:" + SM0->M0_CGC } )
			EndIf
		Else
			If _oXmlRet:_SGRLISTATRANSPORTADORASRESPONSE:_SGRLISTATRANSPORTADORASRESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB:_NRCGCCPF:TEXT == AllTrim(SM0->M0_CGC)
				oWSOpenTech:ncdtransp := Val( _oXmlRet:_SGRLISTATRANSPORTADORASRESPONSE:_SGRLISTATRANSPORTADORASRESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB:_CDTRANSP:TEXT )
			Else
				Aadd(aMsg ,{ DtoC(dDataBase) + " - " + Time() , "TmsGrvViag" , "Não foi encontrado código para a transportadora:" + AllTrim(SM0->M0_NOME) + "- CPF/CNPJ:" + SM0->M0_CGC } )
			EndIf
		EndIf
	Else
		Aadd(aMsg ,{ DtoC(dDataBase) + " - " + Time() , "TmsGrvViag" , oWSOpenTech:oWSsgrListaTransportadorasResult:cReturnDescription } )
	EndIf
	
	oWSOpenTech:nvlcarga			:= nValMer 
	oWSOpenTech:cnrfonecel			:= AllTrim( Posicione("DA4",1,xFilial("DA4")+aVeic[1][4],"DA4_TEL") )
	oWSOpenTech:cnrcontrolecarga	:= ""
	oWSOpenTech:cnrfrota			:= ""
	oWSOpenTech:ndistanciatotal		:= 0
	oWSOpenTech:npesocarga			:= nPesoMer
	oWSOpenTech:cdscontroleviag1	:= ""
	oWSOpenTech:cdscontroleviag2	:= ""
	oWSOpenTech:cdscontroleviag3	:= ""
	oWSOpenTech:cdscontroleviag4	:= ""
	oWSOpenTech:cdscontroleviag5	:= ""
	oWSOpenTech:cdscontroleviag6	:= ""
	
	// ----------------------------- PRODUTOS	
	//For nQTDProd := 1 To 1
		AAdd(oWSOpenTech:OWsProdutos:oWSsgrProduto,WsClassNew("sgrOpentech_sgrProduto"))
		oWSOpenTech:OWsProdutos:oWSsgrProduto[1]:nCDProd := Val(cCodProd) //Não pode repetir
		oWSOpenTech:OWsProdutos:oWSsgrProduto[1]:nValor  := nValMer
	//Next
	
	// ----------------------------- PONTO DE APOIO
	oWSOpenTech:oWSparadas:oWSsgrPontoApoioViagem := {}
	
	// ----------------------------- SENSOR DE TEMPERATURA
	oWSOpenTech:oWSsensorestemperatura:oWSsgrSensorTemperatura := {}
	
	oWSOpenTech:sgrGerarAEv6()

	//Grava o xml enviado para o método
	If lTMSXML
		TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrGerarAEv6.XML' )
	EndIf
	
	If oWSOpenTech:oWSsgrGerarAEv6Result:cReturnDescription == "OK"
		lRet := .T.
		oWsOpenTech:ncdviagem := Val( _oXmlRet:_SGRGERARAEV6RESPONSE:_sgrGerarAEv6RESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB:_CDVIAG:TEXT)
	Else
		If ValType(oWSOpenTech:oWSsgrGerarAEv6Result:cReturnDescription) != "U"
			cMsgErr := oWSOpenTech:oWSsgrGerarAEv6Result:cReturnDescription
			cMsgErr += CRLF
			If ValType(_oXmlRet:_sgrGerarAEv6Response:_sgrGerarAEv6Result:_ReturnDataSet:_DIFFGR_DIFFGRAM:_DSERROS:_TBERROS) == "A"
				If Len(_oXmlRet:_sgrGerarAEv6Response:_sgrGerarAEv6Result:_ReturnDataSet:_DIFFGR_DIFFGRAM:_DSERROS:_TBERROS) > 0
					AEval(_oXmlRet:_sgrGerarAEv6Response:_sgrGerarAEv6Result:_ReturnDataSet:_DIFFGR_DIFFGRAM:_DSERROS:_TBERROS,{|x,y| cMsgErr += AllTrim(x:_DSERRO:TEXT) + CRLF })
				EndIf
			Else
				cMsgErr += _oXmlRet:_sgrGerarAEv6Response:_sgrGerarAEv6Result:_ReturnDataSet:_DIFFGR_DIFFGRAM:_DSERROS:_TBERROS:_DSERRO:TEXT
			EndIf
		Else
			cMsgErr := GetWSCError()
		EndIf
		Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsGrvViag" , cMsgErr } )
	EndIf
	//Grava as mensagens no log de processamento
	If Len(aMsg) > 0
		TmsGrvLog(aMsg)
	EndIf
	
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsDtPrev ³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³12.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Função que retorna a data e hora previstas de saida e chega da viagem, baseada	³±±
±±³			 ³nas operações da viagem								        				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TmsDtPrev(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpL1)			        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Filial de origem da viagem												³±±
±±³			 ³ExpC2 - Código da viagem															³±±
±±³			 ³ExpC3 - Parametro por referecia para ser atualizado a data prevista de saida	    ³±±
±±³			 ³ExpC4 - Parametro por referecia para ser atualizado a data prevista de chegada    ³±±
±±³			 ³ExpC5 - Formato em que a data será retornada, segue os formatos suportados:		³±±
±±³			 ³DD/MM/AAAA ; MM/DD/AAAA ; AAAA/MM/DD ; AAAA/DD/MM ;DD-MM-AAAA ; MM-DD-AAAA ;		³±±
±±³			 ³AAAA-MM-DD ; AAAA-DD-MM															³±±
±±³			 ³ExpL1 - Indica se deverá concatenar a hora junto a data							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil																				³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TmsDtPrev(cFilOri, cViagem, cDtPrevIni , cDtPrevFim , cFormato , lHora )
	
	Local cAtvChg	:= AllTrim( GetMv( "MV_ATIVCHG" , .F. , "" ) )
	Local cAtvSai	:= AllTrim( GetMv( "MV_ATIVSAI" , .F. , "" ) )
	Local cHoraIni	:= ""
	Local cHoraFim	:= ""
	Local cChave	:= ""
	
	Local aAreaDTW	:= DTW->( GetArea() )
	
	Default cFormato	:= "DD/MM/AAAA"
	Default cDtPrevIni	:= ""
	Default cDtPrevFim	:= ""
	Default lHora		:= .F.
	
	//Busca data prevista de saida da viagem
	DTW->(dbSetOrder(4)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_ATIVID+DTW_FILATI
	If DTW->(dbSeek(xFilial("DTW")+cFilOri+cViagem+cAtvSai))
		cDtPrevIni	:= DtoC(DTW->DTW_DATPREV)
		cHoraIni	:= DTW->DTW_HORPREV
	Else
		cDtPrevIni := ""
	EndIf
	
	//Busca data prevista de chegada da viagem
	If DTW->(dbSeek(xFilial("DTW")+cFilOri+cViagem+cAtvChg)) 
					cDtPrevFim	:= DtoC(DTW->DTW_DATPREV)
					cHoraFim	:= DTW->DTW_HORPREV
	Else
		cDtPrevFim := ""
	EndIf
	//Função para transformar a data no formato desejado
	cDtPrevIni := TMSTranDt(cDtPrevIni,cFormato)
	cDtPrevFim := TMSTranDt(cDtPrevFim,cFormato)

	//Se deve concatenar a hora tambem
	If lHora
		cDtPrevIni += " " + Transform(cHoraIni,"@R 99:99")
		cDtPrevFim += " " + Transform(cHoraFim,"@R 99:99")
	EndIf
	
	RestArea(aAreaDTW)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSTranDt ³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³12.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Função que transforma a data passado por parametro no formato especifico desejado ³±±
±±³			 ³tambem passado por parametro.							        				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSTranDt(ExpC1,ExpC2)									        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Data a ser convertida														³±±
±±³			 ³ExpC2 - Formato em que a data será retornada, segue os formatos suportados:		³±±
±±³			 ³DD/MM/AAAA ; MM/DD/AAAA ; AAAA/MM/DD ; AAAA/DD/MM ;DD-MM-AAAA ; MM-DD-AAAA ;		³±±
±±³			 ³AAAA-MM-DD ; AAAA-DD-MM															³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cRetData - Data transformado no formato desejado									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSTranDt(cData,cFormato)

	Local nPosID	:= 0
	Local nPosIM	:= 0
	Local nPosIA	:= 0
	Local nSepT		:= 0
	Local nSepB		:= 0

	Local cSepara	:= ""
	Local cRetData	:= ""
		
	Default cData		:= DtoC(dDataBase)
	Default cFormato	:= "DD/MM/AAAA"
	
	//Verifica qual o formato a ser retornado de acordo com o parametro
	nPosID	:= At("D",cFormato)
	nPosIM	:= At("M",cFormato)
	nPosIA	:= At("A",cFormato)
	nSepT	:= At("-" ,cFormato)
	nSepB	:= At("/" ,cFormato)
	
	If nSepT > 0
		cSepara := "-"
	EndIf
	If nSepB > 0
		cSepara := "/"
	EndIf
		
	If nPosID < nPosIM .And. nPosID < nPosIA
		If nPosIM > nPosIA
			//DDAAAAMM
			cRetData:= SubSTR(cData,1,2) + cSepara + SubSTR(cData,7,4) + cSepara + SubSTR(cData,4,2)
		Else
			//Caso seja o formato normal de data, retira os separadores caso o formato não possua separadores
			If nSepT == 0 .And. nSepB == 0
				//Se não possuir separador tira o traço ou barra
				cRetData := StrTran(cData , "-" , "")
				cRetData := StrTran(cData , "/" , "")
			EndIf
		EndIf
	ElseIf nPosIM < nPosIA .And. nPosIM < nPosID 
		If nPosIA < nPosID
			//MMAAAADD
			cRetData:= SubSTR(cData,4,2) + cSepara + SubSTR(cData,7,4) + cSepara + SubSTR(cData,1,2) 
		Else
			//MMDDAAAA
			cRetData:= SubSTR(cData,4,2) + cSepara + SubSTR(cData,1,2) + cSepara + SubSTR(cData,7,4) 
		EndIf
	ElseIf nPosIA < nPosIM .And. nPosIA < nPosID
		If nPosIM < nPosID
			//AAAAMMDD
			cRetData:= SubSTR(cData,7,4)  + cSepara + SubSTR(cData,4,2) + cSepara + SubSTR(cData,1,2)
		Else
			//AAAADDMM
			cRetData:= SubSTR(cData,7,4)  + cSepara + SubSTR(cData,1,2) + cSepara + SubSTR(cData,4,2)
		EndIf
	EndIf	
Return cRetData

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsCidRot ³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³12.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Função que retorna a cidade de origem e destino da viagem de acordo com a rota	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TmsCidRot(ExpC1,ExpC2)									        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Filial de origem da viagem												³±±
±±³			 ³ExpC2 - Código da viagem															³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³aCidades - vetor multimensional de duas posições, onde a primeira é a cidade de	³±±
±±³			 ³origem e a segunda posição é a cidade de destino.									³±±
±±³			 ³	[1] - Uf da cidade.																³±±
±±³			 ³	[2] - código da cidade (IBGE)													³±±
±±³			 ³	[3] - Nome da cidade															³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TmsCidRot(cFilOri, cViagem)
	
	Local aCidades	:= {}
	Local aFilDca	:= {}

	Local cSerTMS	:= Posicione("DTQ",2,xFilial("DTQ")+cFilOri+cViagem, "DTQ_SERTMS")
	Local cRota		:= Posicione("DTQ",2,xFilial("DTQ")+cFilOri+cViagem, "DTQ_ROTA")
	Local cCodRgOri	:= ""
	Local cCodRgDes	:= ""
	
	DUY->( dbSetOrder(1) )
	CC2->( dbSetOrder(1) )
	DA8->( dbSetOrder(1) )
	
	If DA8->( dbSeek( xFilial("DA8")+cRota ) )
		cCodRgOri := DA8->DA8_CDRORI
	EndIf
	
	If !Empty(cCodRgOri)
		DUY->(dbSeek(xFilial("DUY")+cCodRgOri))
		CC2->(dbSeek(xFilial("CC2")+DUY->DUY_EST+DUY->DUY_CODMUN))
		Aadd(aCidades,{AllTrim(DUY->DUY_EST) , AllTrim(DUY->DUY_CODMUN) , AllTrim(CC2->CC2_MUN)} )
	EndIf
 	
 	If cSerTMS == STRZERO(2, Len(DTQ->DTQ_SERTMS) ) //Transporte
 	
		aFilDca := TMSRegDCA(cRota) //Função para buscar as filiais de descarga da rota
		If Len(aFilDca) > 0
			cCodRgDes	:= aFilDca[Len(aFilDca)][2] //Considera a ultima filial como destino final.
			If !Empty(cCodRgDes)
				DUY->(dbSeek(xFilial("DUY")+cCodRgDes))
				CC2->(dbSeek(xFilial("CC2")+DUY->DUY_EST+DUY->DUY_CODMUN))
				Aadd(aCidades,{AllTrim(DUY->DUY_EST) , AllTrim(DUY->DUY_CODMUN) , AllTrim(CC2->CC2_MUN)} )
			Else
				Aadd(aCidades,{aCidades[1][1],aCidades[1][2],aCidades[1][3]})
			EndIf
		Else
			Aadd(aCidades,{aCidades[1][1],aCidades[1][2],aCidades[1][3]})
		EndIf
	Else
		//Coleta ou Entrega a origem e destino são as mesmas
		Aadd(aCidades,{aCidades[1][1],aCidades[1][2],aCidades[1][3]})
	EndIf
Return aCidades

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsCodReg ³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³15.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Função que retorna o código da regiaão no OpenSil, de acordo com a UF				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TmsCodReg(ExpC1)											        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - UF da regição a ser analisada												³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³nCod - numero do códgo da região no OpenSIl										³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TmsCodReg(cCodEst)

	Local aRSul		:= { "PR","RS","SC" } // Região Sul
	Local aRSulDes	:= { "ES","MG","RJ","SP" } //Região Suldest
	Local aRNorte	:= { "AC","AM","AP","PA","RO","RR","TO" } //Região Norte
	Local aRNortD	:= { "AL","BA","CE","MA","PB","PE","PI","RN","SE" }//Região Nordeste
	Local aRCentr	:= { "GO","MS","MT" } //Região Centro-Oeste
	
	Local nCod		:= 0
	//Código da Região do Destino (1 - Sul,2 - Sudoeste,3 - Centro-Oeste,4 - Nordeste,5 - Norte) 
	Do Case
		Case aScan(aRSul	, cCodEst) > 0
			nCod := 1
		Case aScan(aRSulDes	, cCodEst) > 0
			nCod := 2
		Case aScan(aRNorte	, cCodEst) > 0
			nCod := 5
		Case aScan(aRNortD	, cCodEst) > 0
			nCod := 4
		Case aScan(aRCentr	, cCodEst) > 0
			nCod := 3
	End Case
	
Return nCod

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsAltViag³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³15.04.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Função que altera as informações da viagem no sistema OpenSil						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TmsAltViag(ExpO1,ExpA1,ExpC1,ExpC2,ExpC3,ExpC4)			        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 - Objeto criado pelo cliente do WebService									³±±
±±³			 ³ExpA1 - Vetor com as informações dos veiculso e Motoristas						³±±
±±³			 ³ x[1] - Código do veículo principal												³±±
±±³			 ³ x[2] - Código do 1 reboque, se existir											³±±
±±³			 ³ x[3] - Código do 2 reboque, se existir											³±±
±±³			 ³ x[4] - Código do motorista principal												³±±
±±³			 ³ExpC1 - Serviço de transporte da viagem											³±±
±±³			 ³ExpC2 - Código da Autorização de embarque											³±±
±±³			 ³ExpC3 - Filial de origem da viagem												³±±
±±³			 ³ExpC4 - Código da viagem															³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil																				³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TmsAltViag(oWsOpenTech , aVeics , cSerTMS , cCodAE , cFilOri , cViagem)
	
	Local lTrocaMot	:= .F.
	Local lTrocaCav	:= .F.
	Local lTrocaCar	:= .F.
	Local lTroca2Car:= .F.
	Local lTMSXML	:= GetMV( 'MV_TMSXML',, .F. )
	Local lIncDoc	:= .T.
	
	Local cPlacaCav	:= ""
	Local cPlacaCar	:= ""
	Local cPlaca2Car:= ""
	Local cCodProd	:= AllTrim( GetMv("MV_OPTPROD" , .F. , "") )
	Local cChaveDUD	:= ""
	Local cCliDes	:= ""
	Local cLojDes	:= ""
	Local cCGCAtu	:= ""
	Local cPlcCav	:= ""
	Local cPlcRb1	:= ""
	Local cPlcRb2	:= ""
	Local cCdCid	:= ""
	
	Local aMsg		:= {}
	Local aDocs		:= {}
	
	Local nx		:= 0
	Local nValMer	:= 0
	Local nPesoMer	:= 0
	Local nCodReg	:= 0
	Local nTipOper	:= 0
	Local nPos		:= 0

	Local dDataPrev	:= Stod("")
	
	Default cCodAE := 0
	
	If Len(aVeics) > 1
		aSize(aVeics , 1)
	EndIf

	If DTQ->(DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM) != (xFilial("DTQ")+cFilOri+cViagem)
		DTQ->(dbSetOrder(1))
		DTQ->(dbSeek(xFilial("DTQ")+cViagem))
	EndIf
	oWsOpenTech:ncdviag := Val(cCodAE)
	//Chama o método que retorna as informaçoes da viagem cadastrada no OpenSil
	oWsOpenTech:sgrRetornaAEV2()
	
	//Grava o xml enviado para o método
	If lTMSXML
		TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrRetornaAEV2.XML' )
	EndIf
		
	If oWsOpenTech:oWSsgrRetornaAEV2Result:cReturnDescription == "OK"
		//Verifica CPF do motorista no Protheus e no OpenSil
		DA4->( dbSetOrder(1) )//DA4_FILIAL+DA4_COD
		DA4->( dbSeek(xFilial("DA4")+aVeics[1][4]) )
		cCGCAtu	:= AllTrim(_oXmlRet:_SGRRETORNAAEV2RESPONSE:_SGRRETORNAAEV2RESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRVIAGEM:_NRCPFMOT1:TEXT)

		If  cCGCAtu != AllTrim(DA4->DA4_CGC)
			lTrocaMot:= .T.
		EndIf
		DA3->( dbSetOrder(1) )//DA3_FILIAL+DA3_COD
		DA3->( dbSeek(xFilial("DA3")+aVeics[1][1]) )
		cPlacaCav := STRTRAN( DA3->DA3_PLACA,"-","" )
		//placa atual no opensil
		cPlcCav	  := AllTrim(_oXmlRet:_SGRRETORNAAEV2RESPONSE:_SGRRETORNAAEV2RESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRVIAGEM:_NRPLACACAVALO:TEXT)
		//Verifica Placa do Cavalo/Truck no Protheus e no OpenSil
		If  cPlcCav != AllTrim( cPlacaCav )
			lTrocaCav := .T.
		EndIf

		If !Empty(aVeics[1][2])
			DA3->( dbSeek(xFilial("DA3")+aVeics[1][2]) )
			cPlacaCar := STRTRAN( DA3->DA3_PLACA,"-","" )
			//Verifica Placa da 1 Carreta, se existir, Protheus e no OpenSil
			cPlcRb1 := AllTrim(_oXmlRet:_SGRRETORNAAEV2RESPONSE:_SGRRETORNAAEV2RESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRVIAGEM:_NRPLACACARRETA:TEXT)
			If  cPlcRb1 != AllTrim( cPlacaCar )
				lTrocaCar := .T.
			EndIf
		EndIf

		If !Empty(aVeics[1][3])
			DA3->( dbSeek(xFilial("DA3")+aVeics[1][3]) )
			cPlaca2Car := STRTRAN( DA3->DA3_PLACA,"-","" )
			//Verifica Placa da 2 Carreta, se existir, Protheus e no OpenSil
			cPlcRb2 := AllTrim(_oXmlRet:_SGRRETORNAAEV2RESPONSE:_SGRRETORNAAEV2RESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRVIAGEM:_NRPLACACARRETA2:TEXT) 
			If cPlcRb2 != AllTrim( cPlaca2Car )
				lTroca2Car := .T.
			EndIf
		EndIf
		
	Else
		Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsAltViag" , oWsOpenTech:oWSsgrRetornaAEV2Result:cReturnDescription } )
	EndIf
	If ValType(_oXmlRet:_SGRRETORNAAEV2RESPONSE:_SGRRETORNAAEV2RESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRDOCUMENTOS) == "O"
		AADD(aDocs, _oXmlRet:_SGRRETORNAAEV2RESPONSE:_SGRRETORNAAEV2RESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRDOCUMENTOS )
	ElseIf ValType(_oXmlRet:_SGRRETORNAAEV2RESPONSE:_SGRRETORNAAEV2RESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRDOCUMENTOS) == "A"
		aDocs := _oXmlRet:_SGRRETORNAAEV2RESPONSE:_SGRRETORNAAEV2RESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRDOCUMENTOS
	EndIf
	/*
	If ValType(_oXmlRet:_SGRRETORNAAEV2RESPONSE:_SGRRETORNAAEV2RESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRPRODUTOS) == "O"
		cCodProd := _oXmlRet:_SGRRETORNAAEV2RESPONSE:_SGRRETORNAAEV2RESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRPRODUTOS:_CDPROD:TEXT
	ElseIf ValType(_oXmlRet:_SGRRETORNAAEV2RESPONSE:_SGRRETORNAAEV2RESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRPRODUTOS) == "A"
		//Protheus envia apenas 1 item, caso existam mais de 1 produto, irá apenas pegar o primeiro, generico
		cCodProd := _oXmlRet:_SGRRETORNAAEV2RESPONSE:_SGRRETORNAAEV2RESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRPRODUTOS[1]:_CDPROD:TEXT
	EndIf
	*/
	//Cancela os documentos para enviar novamente os que estão na viagem
	For nx:= 1 to Len(aDocs)
		oWsOpenTech:ncdviagem	:= Val( cCodAE )
		oWsOpenTech:cnrdoc		:= aDocs[nx]:_NRDOC:TEXT
		oWsOpenTech:cnrcnpjcpf	:= aDocs[nx]:_NRCGCCPF:TEXT
		oWsOpenTech:ncdprod		:= Val( cCodProd )
		
		oWsOpenTech:sgrCancelarEntrega()
		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrCancelarEntrega.XML' )
		EndIf
		
		If oWSOpenTech:oWSsgrCancelarEntregaResult:cReturnDescription != "OK"
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsAltViag" , oWSOpenTech:oWSsgrCancelarEntregaResult:cReturnDescription } )
			lIncDoc := .F.
		EndIf
	Next nx
	
	If lIncDoc
		//Busca o código do tipo de documento
		oWSOpenTech:sgrListaTipoDocumento()
			
		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrListaTipoDocumento.XML' )
		EndIf
			
		If oWSOpenTech:oWSsgrListaTipoDocumentoResult:cReturnDescription == "OK"
			If ( nPosTpDoc := AScan(_oXmlRet:_sgrListaTipoDocumentoResponse:_sgrListaTipoDocumentoResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB,{|x| NoAcento(AllTrim(Upper(x:_DSDOCUMENTO:TEXT))) == "CONHECIMENTO DE FRETE" }) ) > 0 //DT6_TIPDOC
				nTpDoc := Val(_oXmlRet:_sgrListaTipoDocumentoResponse:_sgrListaTipoDocumentoResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB[nPosTpDoc]:_CDDOC:Text)
			Else
				Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsAltViag" , "Tipo de Documento não encontrado no método sgrListaTipoDocumento." } )
			EndIf
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsAltViag" , oWSOpenTech:oWSsgrListaTipoDocumentoResult:cReturnDescription } )
		EndIf
	
		If cSerTMS == STRZERO(3,Len(DTQ->DTQ_SERTMS))
			nTipOper := 3 //ENTREGA
		ElseIf cSerTMS == STRZERO(1,Len(DTQ->DTQ_SERTMS))
			nTipOper := 2 //COLETA
		ElseIf cSerTMS == STRZERO(2,Len(DTQ->DTQ_SERTMS))
			nTipOper := 1 //TRANSFERECIA
		EndIf
			
		//Inclui os documentos da viagem
		DUD->( dbSetOrder(2) )//DUD_FILIAL+DUD_FILORI+DUD_VIAGEM+DUD_SEQUEN+DUD_FILDOC+DUD_DOC+DUD_SERIE
		DT6->( dbSetOrder(1) )//DT6_FILIAL+DT6_FILDOC+DT6_DOC+DT6_SERIE	
		DT5->( dbsetOrder(1) )//DT5_FILIAL+DT5_FILORI+DT5_NUMSOL
		DUE->( dbSetOrder(1) )//DUE_FILIAL+DUE_DDD+DUE_TEL
		SA1->( dbSetOrder(1) )//A1_FILIAL+A1_COD+A1_LOJA
		DAR->( dbSetOrder(1) )//DAR_FILIAL+DAR_FILENT+DAR_ENTIDA+DAR_CODENT+DAR_LATITU+DAR_LONGIT
	    
		DUD->( dbSeek( cChaveDUD:= xFilial("DUD")+cFilOri+cViagem ) )
	    
	    __cDocs := "<documentos>"
		While DUD->(!Eof()) .And. DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == cChaveDUD	
		
			DT6->(dbSeek(xFilial("DT6")+DUD->(DUD->DUD_FILDOC+DUD->DUD_DOC+DUD->DUD_SERIE) ) )
			nValMer		+= DT6->DT6_VALMER
			
			If DT6->DT6_PESO > DT6->DT6_PESOM3
				nPesoMer	+= DT6->DT6_PESO
			Else
				nPesoMer	+= DT6->DT6_PESOM3
			EndIf
			
			If cSerTMS == STRZERO(1,Len(DTQ->DTQ_SERTMS))
				//Se for coleta busca a data prevista de coleta no agendamento/solicitação de coleta
				DT5->( dbSeek(xFilial("DT5")+DT6->(DT6_FILDOC+DT6_DOC) ) )
				dDataPrev := DT5->DT5_DATPRV
				If !Empty(DT5->DT5_CLIDES) //Se não estiver preenchido usa o cliente solicitante como destinatario
					cCliDes	:= DT5->DT5_CLIDES
					cLojDes	:= DT5->DT5_LOJDES
				Else
					DUE->( dbSeek( xFilial("DUE")+DT5->(DT5_DDD+DT5_TEL) ) )
					cCliDes := DUE->DUE_CODCLI
					cLojDes	:= DUE->DUE_LOJCLI
				EndIf
			Else
				//Se for entrega ou transporte, pega o campo DT6_PRZENT
				dDataPrev	:= DT6->DT6_PRZENT
				cCliDes		:= DT6->DT6_CLIDES
				cLojDes		:= DT6->DT6_LOJDES
			EndIf
			SA1->( MsSeek( xFilial("SA1")+cCliDes+cLojDes ) )
			DAR->( MsSeek( xFilial("DAR")+xFilial("SA1")+cCliDes+cLojDes ) )// Tabela ENTIDADE X COORDENADA GEOPROC 
			
			nCodReg := TmsCodReg(SA1->A1_EST)
			
			DUY->( MsSeek(xFilial("DUY")+DUD->DUD_CDRCAL))
			CC2->( MsSeek(xFilial("CC2")+DUY->DUY_EST+DUY->DUY_CODMUN))
			//Verifica a cidade de destino do documento
			oWSOpenTech:cparametro  := CC2->CC2_MUN
			oWSOpenTech:sgrProcuraCidade()
		
			//Grava o xml enviado para o método
			If lTMSXML
				TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrProcuraCidade.XML' )
			EndIf
			
			If oWSOpenTech:oWSsgrProcuraCidadeResult:cReturnDescription == "OK"
				If ValType(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB) == "O"
					cCdCid := _oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB:_CDCID:Text
				ElseIf ( nPosMun := AScan(_oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB,{|x| NoAcento(AllTrim(Upper(x:_DSCIDADE:TEXT))) == AllTrim(CC2->CC2_MUN) .And. x:_DSUF:TEXT == AllTrim(CC2->CC2_EST) }) ) > 0 
					cCdCid := _oXmlRet:_sgrProcuraCidadeResponse:_sgrProcuraCidadeResult:_ReturnDataSet:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB[nPosMun]:_CDCID:Text
				Else
					Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsGrvViag" , "Municipio" + CC2->CC2_MUN + ",não encontrado no método sgrProcuraCidade." } )
				EndIf
			Else
				Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsGrvViag" , oWSOpenTech:oWSsgrProcuraCidadeResult:cReturnDescription } )
			EndIf
			//Monta o "vetor" de documentos.
			//Utilizado a string pois o método de criar este objeto não funciona. (Não reconhecido pelo protheus)
			__cDocs += "<sgrDocumentoProdutosSeqV2>"
			__cDocs += "<nrDoc>"+ DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE)+"</nrDoc>"
			__cDocs += "<tpDoc>"+AllTrim(Str(nTpDoc))+"</tpDoc>"
			__cDocs += "<valorDoc>"+AllTrim(Str(DT6->DT6_VALMER))+"</valorDoc>"
			__cDocs += "<tpOperacao>"+AllTrim(Str(nTipOper))+"</tpOperacao>"
			__cDocs += "<dtPrevista>"+TMSTranDt(DtoC(dDataPrev),"AAAA-MM-DD")/*StrZero(Year(dDataPrev),4)+"-"+StrZero(Month(dDataPrev),2)+"-"+StrZero(Day(dDataPrev),2)*/+"</dtPrevista>" //Entrega
			__cDocs += "<dtPrevistaSaida>"+""+"</dtPrevistaSaida>"
			__cDocs += "<cdCid>"+AllTrim(Str(oWSOpenTech:ncdciddestino))+"</cdCid>"
			If !Empty(A1_ENDENT)
				__cDocs += "<dsRua>"+AllTrim(SubStr(SA1->A1_ENDENT,1, At(",",SA1->A1_ENDENT)-1 ))+"</dsRua>"
				__cDocs += "<nrRua>"+AllTrim(SubStr(SA1->A1_ENDENT,At(",",SA1->A1_ENDENT)+1 ))+"</nrRua>"
			Else
				__cDocs += "<dsRua>"+AllTrim(SubStr(SA1->A1_END,1, At(",",SA1->A1_END)-1 ))+"</dsRua>"
				__cDocs += "<nrRua>"+AllTrim(SubStr(SA1->A1_END,At(",",SA1->A1_END)+1 ))+"</nrRua>"
			EndIf
			__cDocs += "<complementoRua>"+""+"</complementoRua>"
			
			If !Empty(SA1->A1_BAIRROE)
				__cDocs += "<dsBairro>"+AllTrim(SA1->A1_BAIRROE)+"</dsBairro>"
			Else
				__cDocs += "<dsBairro>"+AllTrim(SA1->A1_BAIRRO)+"</dsBairro>"
			EndIf
			
			If !Empty(SA1->A1_CEPE)
				__cDocs += "<nrCep>"+AllTrim(SA1->A1_CEPE)+"</nrCep>"
			Else
				__cDocs += "<nrCep>"+AllTrim(SA1->A1_CEP)+"</nrCep>"
			EndIf

			__cDocs += "<nrFone1>"+AllTrim(SA1->A1_TEL)+"</nrFone1>"
			__cDocs += "<nrFone2>"+""+"</nrFone2>"
			__cDocs += "<cdEmbarcador>"+AllTrim(Str(oWSOpenTech:nCDCliente))+"</cdEmbarcador>"
			__cDocs += "<cdPaisOrigemEmitente>"+ Alltrim(Str(oWSOpenTech:nCDPaisOrigem)) +"</cdPaisOrigemEmitente>"
			__cDocs += "<nrCnpjCpfEmitente>"+AllTrim(SM0->M0_CGC)+"</nrCnpjCpfEmitente>"
			__cDocs += "<cdPaisOrigemDestinatario>"+ Alltrim(Str(oWSOpenTech:nCDPaisOrigem)) +"</cdPaisOrigemDestinatario>"
			__cDocs += "<nrCnpjCPFDestinatario>"+AllTrim(SA1->A1_CGC)+"</nrCnpjCPFDestinatario>"
			__cDocs += "<nrCnpjCpfDestinatarioSequencia>"+""+"</nrCnpjCpfDestinatarioSequencia>"
			__cDocs += "<Latitude>"+IIf(!empty(DAR->DAR_LATITU),AllTrim(DAR->DAR_LATITU),"0")+"</Latitude>"
			__cDocs += "<Longitude>"+IIf(!empty(DAR->DAR_LONGIT),AllTrim(DAR->DAR_LONGIT),"0")+"</Longitude>"
			__cDocs += "<dsNome>"+AllTrim(SA1->A1_NOME)+"</dsNome>"
			__cDocs += "<qtVolumes>"+AllTrim(Str(DT6->DT6_QTDVOL))+"</qtVolumes>"
			__cDocs += "<qtPecas>"+AllTrim(Str(DT6->DT6_QTDVOL))+"</qtPecas>"
			__cDocs += "<nrLacreSIF>"+""+"</nrLacreSIF>"
			__cDocs += "<nrLacreArmador>"+""+"</nrLacreArmador>"
			__cDocs += "<dsNavio>"+""+"</dsNavio>"
			__cDocs += "<dsSiglaOrig>"+""+"</dsSiglaOrig>"
			__cDocs += "<dsSiglaDest>"+""+"</dsSiglaDest>"
			__cDocs += "<flRegiao>"+AllTrim(Str(nCodReg))+"</flRegiao>" //(Obrigatório) Código da Região do Destino (1 - Sul,2 - Sudoeste,3 - Centro-Oeste,4 - Nordeste,5 - Norte) 
			__cDocs += "<nrControleCliente1>"+DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE)+"</nrControleCliente1>" //DT6_FILDOC+DT6_DOC+DT6_SERIE
			__cDocs += "<nrControleCliente2>"+""+"</nrControleCliente2>"
			__cDocs += "<nrControleCliente3>"+""+"</nrControleCliente3>"
			__cDocs += "</sgrDocumentoProdutosSeqV2>"
			DUD->(dbSkip())
		EndDo
		__cDocs += "</documentos>"
	
	    //Busca o código da trnsportadora
		oWSOpenTech:sgrListaTransportadoras()
	
		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrListaTransportadoras.XML' )
		EndIf
		
		If oWSOpenTech:oWSsgrListaTransportadorasResult:cReturnDescription == "OK"
			If Valtype(_oXmlRet:_SGRLISTATRANSPORTADORASRESPONSE:_SGRLISTATRANSPORTADORASRESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB) == "A"
				If (nPos := aScan(_oXmlRet:_SGRLISTATRANSPORTADORASRESPONSE:_SGRLISTATRANSPORTADORASRESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB, {|x| x:_NRCGCCPF:TEXT == AllTrim(SM0->M0_CGC)} ) ) > 0
					oWSOpenTech:ncdtransp := Val( _oXmlRet:_SGRLISTATRANSPORTADORASRESPONSE:_SGRLISTATRANSPORTADORASRESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB[nPos]:_CDTRANSP:TEXT )
				Else
					Aadd(aMsg ,{ DtoC(dDataBase) + " - " + Time() , "TmsAltViag" , "Não foi encontrado código para a transportadora:" + AllTrim(SM0->M0_NOME) + "- CPF/CNPJ:" + SM0->M0_CGC } )
				EndIf
			Else
				If _oXmlRet:_SGRLISTATRANSPORTADORASRESPONSE:_SGRLISTATRANSPORTADORASRESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB:_NRCGCCPF:TEXT == AllTrim(SM0->M0_CGC)
					oWSOpenTech:ncdtransp := Val( _oXmlRet:_SGRLISTATRANSPORTADORASRESPONSE:_SGRLISTATRANSPORTADORASRESULT:_RETURNDATASET:_DIFFGR_DIFFGRAM:_SGRDS:_SGRTB:_CDTRANSP:TEXT )
				Else
					Aadd(aMsg ,{ DtoC(dDataBase) + " - " + Time() , "TmsAltViag" , "Não foi encontrado código para a transportadora:" + AllTrim(SM0->M0_NOME) + "- CPF/CNPJ:" + SM0->M0_CGC } )
				EndIf
			EndIf
		Else
			Aadd(aMsg ,{ DtoC(dDataBase) + " - " + Time() , "TmsAltViag" , oWSOpenTech:oWSsgrListaTransportadorasResult:cReturnDescription } )
		EndIf
		
		oWSOpenTech:dtemissaodoc := TMSTranDt( DtoC(dDataBase)	)
		//Método de incluir novos documentos a uma viagem (Autorização de Embarque)
		oWSOpenTech:sgrIncluirDocumentosEntregas()
		If oWSOpenTech:oWSsgrIncluirDocumentosEntregasResult:cReturnDescription == "OK"
			Aadd(aMsg ,{ DtoC(dDataBase) + " - " + Time() , "TmsAltViag" , "Documentos da viagem " + cFilOri + "/" + cViagem + " atualizados com sucesso!" } )
		Else
			Aadd(aMsg ,{ DtoC(dDataBase) + " - " + Time() , "TmsAltViag" ,oWSOpenTech:oWSsgrIncluirDocumentosEntregasResult:cReturnDescriptio } )
		EndIf
		
		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrIncluirDocumentosEntregas.XML' )
		EndIf
	EndIf
	
	If lTrocaMot
		//informações para troca
		oWsOpenTech:ncdviagem			:= Val( cCodAE )
		oWsOpenTech:cnrdocmotoristaatual:= cCGCAtu
		oWsOpenTech:cnrdocmotoristanovo	:= AllTrim(DA4->DA4_CGC)
		oWsOpenTech:ncdalvoopentech		:= -1
		//Trocar o motorista da viagem
		oWsOpenTech:sgrTrocarMotoristaAE()
		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrTrocarMotoristaAE.XML' )
		EndIf
		
		If oWSOpenTech:oWSsgrTrocarMotoristaAEResult:cReturnDescription == "OK"
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsAltViag" , "Motorista: " + AllTrim(DA4->DA4_NOME) + "/CPF: " + oWsOpenTech:cnrdocmotoristaatual + ;
																		 " da Viagem: " + AllTrim(DTQ->DTQ_VIAGEM) +;
																		 " foi trocado pelo motorista:" + AllTrim(DA4->DA4_NOME) + "/CPF: " +AllTrim(DA4->DA4_CGC) } )
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsAltViag" , oWSOpenTech:oWSsgrTrocarMotoristaAEResult:cReturnDescription } )
		EndIf
		
	EndIf
	
	If lTrocaCav
		//Informações para troca do cavalo
		oWsOpenTech:ncdviagem		:= Val( cCodAE )
		oWsOpenTech:cnrplacaatual	:= cPlcCav
		oWsOpenTech:cnrplacanova	:= cPlacaCav
		oWsOpenTech:ncdalvoopentech	:= -1
		
		//Troca o Cavalo da Viagem
		oWsOpenTech:sgrTrocarCavaloAE()
		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrTrocarCavaloAE.XML' )
		EndIf
		
		If oWSOpenTech:oWSsgrTrocarCavaloAEResult:cReturnDescription == "OK"
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsAltViag" , "Veiculo: " + oWsOpenTech:cnrplacacavaloatual + ;
																		 " da Viagem: " + AllTrim(DTQ->DTQ_VIAGEM) +;
																		 " foi trocado pelo veiculo:" + cPlacaCav } )
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsAltViag" , oWSOpenTech:oWSsgrTrocarCavaloAEResult:cReturnDescription } )
		EndIf
	EndIf
	
	If lTrocaCar
		//Informações para troca da carreta 1
		oWsOpenTech:ncdviagem			:= Val( cCodAE )
		oWsOpenTech:cnrPlacaCarretaAtual:= cPlcRb1
		oWsOpenTech:cnrPlacaCarretaNova	:= cPlacaCar
		oWsOpenTech:ncdalvoopentech		:= -1
		//Troca a carreta da Viagem
		oWsOpenTech:sgrTrocarCarretaAE()
		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrTrocarCarretaAE.XML' )
		EndIf
		
		If oWSOpenTech:oWSsgrTrocarCarretaAEResult:cReturnDescription == "OK"
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsAltViag" , "Veiculo: " + oWsOpenTech:cnrplacacarretaatual + ;
																		 " da Viagem: " + AllTrim(DTQ->DTQ_VIAGEM) +;
																		 " foi trocado pelo veiculo:" + cPlacaCar } )
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsAltViag" , oWSOpenTech:oWSsgrTrocarCarretaAEResult:cReturnDescription } )
		EndIf
	EndIf
	
	If lTroca2Car
		//Informações para troca da carreta 2
		oWsOpenTech:ncdviagem			:= Val( cCodAE )
		oWsOpenTech:cnrPlacaCarretaAtual:= cPlcRb2
		oWsOpenTech:cnrPlacaCarretaNova	:= cPlaca2Car
		oWsOpenTech:ncdalvoopentech		:= -1
		//Troca a carreta da Viagem
		oWsOpenTech:sgrTrocarCarretaAE()
		
		//Grava o xml enviado para o método
		If lTMSXML
			TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrTrocarCarretaAE.XML' )
		EndIf
		
		If oWSOpenTech:oWSsgrTrocarCarretaAEResult:cReturnDescription == "OK"
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsAltViag" , "Veiculo: " + oWsOpenTech:cnrplacacarretaatual + ;
																		 " da Viagem: " + AllTrim(DTQ->DTQ_VIAGEM) +;
																		 " foi trocado pelo veiculo:" + cPlacaCar } )
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TmsAltViag" , oWSOpenTech:oWSsgrTrocarCarretaAEResult:cReturnDescription } )
		EndIf
	EndIf
	
	//Função generica para gravar log de processamento
	If Len(aMsg) > 0
		TmsGrvLog(aMsg)
	EndIf
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMOptCanDc³ Autor ³ Alfredo A. Magalhaes						  ³ Data ³06.05.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Função que cancela os documentos da viagem no OpenSil								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMOptCanDc(ExpO1,ExpC1,ExpC2)								        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 - Objeto criado pelo cliente do WebService									³±±
±±³			 ³ExpC1 - Filial de origem da viagem												³±±
±±³			 ³ExpC2 - Código da viagem															³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet - .T. cancelou os documentos, .F. não cancelou								³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMOptCanDc(oWSOpenTech , cFilOri, cViagem )
	
	Local lTMSXML	:= GetMV( 'MV_TMSXML',, .F. )
	Local lRet		:= .T.
	
	Local aMsg		:= {}
	
	Local cCodAE	:= Posicione("DTQ",2,xFilial("DTQ")+cFilOri+cViagem, "DTQ_IDOPT")
	Local cCodProd	:= AllTrim( GetMv("MV_OPTPROD" , .F. , "") )
	
	Local nx		:= 0
	
	Default oWSOpenTech	:= WSsgrOpentech():New()
	
	If ValType(oWSOpenTech) == "O"
		//fazer login
		If !Empty(cCodAE)
			For nx:= 1 to Len(aDocs)
				oWsOpenTech:ncdviagem	:= Val( cCodAE )
				oWsOpenTech:cnrdoc		:= aDocs[nx][1]
				oWsOpenTech:cnrcnpjcpf	:= aDocs[nx][2]
				oWsOpenTech:ncdprod		:= Val( cCodProd )
				
				oWsOpenTech:sgrCancelarEntrega()
				//Grava o xml enviado para o método
				If lTMSXML
					TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrCancelarEntrega.XML' )
				EndIf
				
				If oWSOpenTech:oWSsgrCancelarEntregaResult:cReturnDescription != "OK"
					Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TMOptCanDc" , oWSOpenTech:oWSsgrCancelarEntregaResult:cReturnDescription } )
					lIncDoc := .F.
				EndIf
			Next nx
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TMOptCanDc" , "A Viagem: " + cFilOri + "/" + cViagem + ", não está integrada com o OpenSil." } )
			lRet := .F.
		EndIf
	Else
		Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TMOptCanDc" , "Não foi possivel se conectar com WebService da OPenTech." } )
		lRet := .F.
	EndIf	
	//Função generica para gravar log de processamento
	If Len(aMsg) > 0
		TmsGrvLog(aMsg)
	EndIf
Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMGeraHash³ Autor ³ Kaiam Guilherme   						  ³ Data ³02.04.2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Funcao para  Geracao de Codigo Hash, Visualizacao de Posicao Motorista			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMGeraHash(ExpO1,ExpC1,ExpC2)								        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 - Objeto criado pelo cliente do WebService									³±±
±±³			 ³ExpC1 - Filial de origem da viagem												³±±
±±³			 ³ExpC2 - Código da viagem															³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet - .T. cancelou os documentos, .F. não cancelou								³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMGeraHash(oWSOpenTech , cFilOri, cAE )
	
	Local lTMSXML		:= GetMV( 'MV_TMSXML',, .F. )
	Local lRet			:= .T.	
	Local aMsg			:= {}
	Local oIBrowser
	Local nx			:= 0
	Local lBrwIni
	Local oDlg1 
	Local cDest			:= GETMV('MV_OPTMAP',,.T.)//"http://silnovo2.opentechgr.com.br/NSIL.aspx?id="					 
	Local nRmtType		:= GetRemoteType()
	Local lBrw			:= GETMV('MV_ZBRWRSA',,.T.)
		
	Default oWSOpenTech	:= WSsgrOpentech():New()
	If !Empty(cDest)	
		If ValType(oWSOpenTech) == "O"
			
			If !Empty(cAE)
						
				oWsOpenTech:ncdviag     	    := Val( cAE )
				oWsOpenTech:ncdpas             := oWSOpenTech:nCDPAS
				oWsOpenTech:ncdclienteopentech  := oWSOpenTech:ncdcli				
				
				oWsOpenTech:sgrGerarHashCliente()
				//Grava o xml enviado para o método
				If lTMSXML
					TMSLogXML( __cXML, DtoS(dDataBase)+STRTRAN(TIME(),":","")+'_sgrGerarHashCliente.XML' )
				EndIf
				
				If !Empty(oWSOpenTech:csgrGerarHashClienteResult)
					//Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TMOptCanDc" , oWSOpenTech:csgrGerarHashClienteResult } )					
					lIncDoc := .F.
					
					cDest += oWSOpenTech:csgrGerarHashClienteResult
		
					//Configura a variavel lBrwIni de acordo com o tipo de client (LINUX/WINDOWS/ETC)
					If lBrwIni == nil
					   If nRmtType == 2 //LINUX
					      lBrwIni := .F.
					   Else //verifica configuração da chave BROWSERENABLED no INI
					  	  lBrwIni := (GetPvProfString("CONFIG","BROWSERENABLED","ERRO",GetRemoteIniName()) == "1")
					   EndIf
					EndIf			
		
			       //Verifica se o browse está habilitado no parametro e no smartclient.INI
			       If lBrw .AND. lBrwIni
			         oMainWnd:ReadClientCoords()
			         Define MsDialog oDlg1 Title "Posicao Atual do Veiculo" From oMainWnd:nTop-10    ,oMainWnd:nLeft     To ;
			                                             oMainWnd:nBottom-40 ,oMainWnd:nRight-10 Of oMainWnd Pixel
			            
			         aPos := PosDlg(oDlg1)	
			         oIBrowser := tIBrowser():New(aPos[1]-15,aPos[2],aPos[4],aPos[3]-5,cDest,oDlg1)
					    
			         Activate MsDialog oDlg1
			          
			       ElseIf nRmtType == 2  .OR. !lBrw //LINUX ou parametro .F. 
			         ShellExecute("open",cDest,"","",5) 
			       //Caso o SmartClient.ini não esteja configurado   
			       ElseIf !lBrwIni
			         MsgAlert("SmartClient.ini nao configurado corretamente verificar chave 'BROWSERENABLED'")
			       EndIf
						
				EndIf			
			Else
				Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TMOptVisu" , "Hash de Localizacao Nao foi Gerado." } )
				lRet := .F.
			EndIf
		Else
			Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TMOptVisu" , "Não foi possivel se conectar com WebService da OPenTech." } )
			lRet := .F.
		EndIf
	Else
		Aadd(aMsg, {DtoC(dDataBase)+" - " + Time() , "TMOptVisu" , "O Parametro MV_OPTMAP deve ser configurado corretamente." } )
		lRet := .F.
	EndIf		
	//Função generica para gravar log de processamento
	If Len(aMsg) > 0
		TmsGrvLog(aMsg)
	EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMValidMod³ Autor ³ Kaiam Guilherme   						  ³ Data ³07.04.2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Funcao para  Validacao na Tela Modelo X Marca		                            	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMValidMod(ExpO1,ExpC1,ExpC2)								        			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1 - Codigo da Marca 			                            					³±±
±±³			 ³ExpC1 - Codigo do Modelo          												³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet - .T. cancelou os documentos, .F. não cancelou								³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMValidMod(cCodMarca , cCodModel)            
Local lRet		:= .T.

	IF !Empty(cCodMarca)
		DYQ->(DbSelectArea("DYQ"))
		DYQ->(dbSetOrder(1))
		IF DYQ->(DbSeek(xFilial("DYQ")+cCodMarca+cCodModel))
        	Help( ,, 'Help',, 'Codigo do Modelo ja cadastrado', 1, 0 )
	       lRet := .F.	
		EndIF	
	Else
		   Help( ,, 'Help',, 'Codigo da Marca obrigatorio', 1, 0 )
		   lRet := .F.
	EndIF

Return lRet






#INCLUDE "PROTHEUS.CH"  
#INCLUDE "TBICONN.CH"   
#INCLUDE "LOJNFCE.CH" 
#INCLUDE "PARMTYPE.CH"
#INCLUDE 'AUTODEF.ch'
#INCLUDE "FILEIO.CH"

Static cGetIdEnt	:= Nil 					// Codigo da entidade no TSS
Static oSAT			:= Nil					// Objeto SAT
Static aSATTrib		:=	{}					// Tributação produto SAT
Static aSATImp		:=	{}					// Lei da Transparencia SAT
Static cFabSat		:= NIl					// Fabricante do SAt
Static lUseSAT 		:= Nil
Static lIsPOS		:= NIL					// TotvsPDV?
Static aTotVenda	:= {0,0}				// [1] - Total da venda Fiscal [2] - Total da venda nao fiscal
Static dDtComSFZ	:=  CtoD("  /  /    ")  // Data da ultima Comunicação com o SEFAZ 
Static aCNS			:= {} 
Static aSATSO		:= nil					// Status Operacional do SAT
Static cCondIni		:= ""					// Tag abertura para texto condensado 
Static cCondFim		:= ""					// Tag fechamento para texto condensado
Static nLarCup		:= 0					// Largura do cupom
Static lShowMsg		:= .T.					// Validação para exibir a mensagem de validação do Layout SAT somente a primeira vez que acessar o sistema

//-------------------------------------------------------------------
/*/{Protheus.doc} LJSATnSessao
Gera número aleatório de 6 dígitos
@param   	
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	cRet - Numero sessao
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJSATInicia(lRecovery)

Local lRet			:= .F.		// Retorno Função
Local aSATConsultar	:= {}		// Retorno consultar SAT
Local cRetorno		:= ""		// Retorno 
Local cMensagem		:= ""  
Local nX			:= 0		// Contador
Local lIsPOS		:= STFIsPOS()
Local cFabSat		:= IIF(lIsPOS,STFGetStation("FABSAT"),LjGetStation("FABSAT"))
Local cMVVERSAT		:= SuperGetMv("MV_VERSAT",,'0.07')	// Versão do layout do arquivo de dados do AC(Aplicativo Comercial)
Local nSATVer		:= 0								// Versão do Equipamento SAT
Local dDate			:= CtoD("")							// Date()
Local cVerAtual		:= "0.07"							// Versão corrente do layout SAT a partir de 01/07/17
Local dDtVer07		:= "30/06/2017"						// Data vigente para o layout SAT (0.07)
Local cAviso		:= ""

Default lRecovery	:= .F.

//valida versão do binário
If GetBuild() >= "7.00.131227A-20151103"
	If oSAT == Nil
 		oSAT := LJCSAT():New()
	ElseIf ValType(oSAT) <> "O"
		Alert("LJCSAT - Verifique se seu repositório está atualizado para o SAT.")
		Return .F.	
	EndIf	

	If oSAT:oTotvsAPI:lAtivo
		lRet := .T.
	Else
		lRet := .F.
	EndIf
	
	//Valida se existe DLL SAT
	lRet := lRet .And. LjSatValDll()
	
	If lRet .And. !lRecovery
		//Valida se o SAT esta operando
		aSATConsultar := LJSATComando({"12","ConsultarSAT",LJSATnSessao()}) 
		cRetorno := LJSATTrataRetorno("ConsultarSAT",aSATConsultar)
		If cRetorno == "OK"
			If Upper(cFabSat) == "EMULADOR"
				lRet := .T.
			Else
				lRet := LJSatComunic()
				
				If lRet
					lRet := LJSATCDataHora()
				EndIf
			
				If lRet
					nSATVer := Val(LjSatGetSO()[20])
					dDate   := Date()
					
					// Validação do Layout SAT versão (0.07) 
					If nSATVer < Val(cVerAtual)
						If DtoC(dDate) > dDtVer07
							cAviso := "Foi identificado que a versão do equipamento SAT está desatualizada." + CHR(10) + CHR(13)
							cAviso += "Versão do Equipamento SAT	(" + cValToChar(nSATVer) + ")" + CHR(10)
							cAviso += "Versão do Layout Atual	(" + cVerAtual + ")" + CHR(10) + CHR(13)
							cAviso += "Favor atualizar o equipamento SAT caso contrário não será possível realizar vendas." + CHR(10) + CHR(13)
							cAviso += "Para mais informações consulte nossa FAQ SAT em: http://tdn.totvs.com/pages/viewpage.action?pageId=212899653"
							lRet := .F.
						ElseIf lShowMsg
							cAviso := "Foi identificado que seu equipamento SAT está utilizando a versão (" + cValToChar(nSATVer) + ")." + CHR(10) + CHR(13)
							cAviso += "A partir de 01/07/2017 será obrigatório a utilização do equipamento SAT na versão (" + cVerAtual + "), pois em versões anteriores ocorrerá rejeições na SEFAZ." + CHR(10) + CHR(13)
							cAviso += "Caso o equipamento não seja atualizado até " + dDtVer07 + ", não será possível realizar vendas após esta data!" + CHR(10) + CHR(13)
							cAviso += "Para mais informações consulte nossa FAQ SAT em: http://tdn.totvs.com/pages/viewpage.action?pageId=212899653"
							
							lShowMsg := .F.
						EndIf
						
						If !Empty(cAviso)
							STPosMSG( "ATENÇÃO!!" , cAviso, .T., .F., .F.)
						EndIf
					EndIf
					
					If nSATVer <> Val(cMVVERSAT)
						PutMV("MV_VERSAT", cValToChar(nSATVer))
					EndIf
				EndIf
			EndIf
		Else		
			cMensagem := "Falha no comando de abertura do SAT" + CHR(10) + CHR(13)		
								
			If Len(aSATConsultar) > 0
				For nX:= 1 to Len(aSATConsultar)
					If !(AllTrim(aSATConsultar[nx]) $ "Header|Erro")
						cMensagem += aSATConsultar[nx] + CHR(10) + CHR(13)
					EndIf	
				Next
			EndIf
			
			cMensagem +=	" SOLUÇÃO: Verifique se a instalação do equipamento foi feita corretamente";
							+ " e se é possível efetuar os testes de comunicação do equipamento com o PDV e com a SEFAZ pelo software do fabricante." + CHR(10) + CHR(13);
							+ "Verifique nossa FAQ SAT em: tdn.totvs.com"
			
			If STFIsPOS()
				MsgInfo(cMensagem)
			Else
				Alert(cMensagem)
			EndIf
			
			lRet := .F.	
		EndIf
	EndIf
Else
	cMensagem := "ATENÇÃO - Para utilização do SAT é necessário que atualize a versão do seu binário." + CHR(10) + CHR(13) ;
		+ "Versão atual: " + GetBuild()	 + CHR(10) + CHR(13) ;
		+ "Versão minima: 7.00.131227A-20151202"
	Alert( cMensagem )
	LjGrvLog(Nil,cMensagem)
	lRet := .F.
EndIf

If lRet .And. !lRecovery .AND. !LJSATVlSer()
    lRet := .F.
EndIf

Return lRet
	
//-------------------------------------------------------------------
/*/{Protheus.doc} LJSATnSessao
Gera número aleatório de 6 dígitos

@param   	
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	cRet - Numero sessao
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJSATnSessao()

Local cRet 	:= ""				// Numero de sessao
Local nI		:= 0				// Contador

//Gera número aleatório para sessão do SAT que é obrigatória
For nI := 1 To 6
	cRet := cRet + CValToChar(RANDOMIZE(1,9))
Next nI

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} LJSATProceSessao
Retorna numeração última sessao processada

@param
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	cSessaoProcessada - Retorna numeração última sessao processada
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJSATProceSessao()

Local cSessaoProcessada := ""		// Retorno função

If oSAT <> Nil
	cSessaoProcessada := oSAT:cUltimaSessao
EndIf
	
Return cSessaoProcessada

//-------------------------------------------------------------------
/*/{Protheus.doc} LJSATComando
Enviar comando para o SAT

@param   	aParam 			Parâmetros do comando SAT
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	lRet - Retona se o comando foi executado
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJSATComando( aParam )

Local aRet			:= {}			// Retorno função
Local cRetorno		:= ""			// Retono String da classe do SAT
Local oParams		:= Nil			// Objeto parametros
Local nX			:= 0			//contador
Local lEnviaDadosVenda	:= .F.		//Se o comando é de enviar dados para venda
Local lEnviaDadCnc		:= .F.
Local lConsulSefaz      := .F.		//Se Consulta Sefaz
Local lBlindagemValid	:= ExistFunc("LjBldValid")			//Verifica se existe a função que faz a blindagem do SAT
Local lRet				:= .T.			//Retorno
Local aRetInfo			:= {}
Local cXMLRet			:= ""
Local cXMLEnv			:= ""
Local cSerie			:= ""
Local cStrTokArr2		:= "StrTokArr2"	//Se existe esta função na Lib

Default aParam := {}

If Len(aParam) < 3
	LjGrvLog( "SAT", ">>NC<< Uso indevido da Rotina - LJSATComando - Parametros Recebidos < 3")
ElseIf	Len(aParam) >= 2
	lEnviaDadosVenda	:= aParam[2] == "EnviarDadosVenda" .OR. aParam[2] == "EML_EnviarDadosVenda" //verifica se o comando enviado é de venda
	lEnviaDadCnc		:= aParam[2] == "CancelarUltimaVenda" .OR. aParam[2] == "EML_CancelarUltimaVenda"	
EndIf 

If lEnviaDadosVenda
	If lBlindagemValid .AND. !LjBldValid(1)		//Blindagem SAT
		lRet := .F.
	EndIf
EndIf

If lRet
	If lEnviaDadosVenda
		LjGrvLog( "SAT_VENDA", "ID_INICIO" )
		LjGrvLog( SL1->L1_NUM, "Envio de comando de Venda para o SAT" )
	Else
		LjGrvLog( "SAT", "Envio de comando para o SAT - Inicio" )
	EndIf
	
	If lEnviaDadCnc
		LjGrvLog( "SAT_CNC", "ID_INICIO" )
		LjGrvLog( SL1->L1_NUM, "Envio de comando de cancelamento para o SAT" )	
	EndIf

	LjGrvLog( "SAT", "Parametros enviados para executar no SAT - aParam: ", aParam )

	If Len(aparam) >= 2 .And. Upper(aparam[2]) == "CONSULTARSTATUSOPERACIONAL"
		lConsulSefaz := .T.
	EndIf

	If cFabSat = NIL
		If lIsPos = NIL
			lIsPos := STFIsPOS()	
		EndIf
		If !lIsPos
			cFabSat := LjGetStation("FABSAT")
		Else	
			cFabSat := STFGetStation("FABSAT")
		EndIf
	EndIf

	LjGrvLog( "SAT", "Fabricante equipamento/modelo - cFabSat(LG_FABSAT): ", cFabSat)
	If oSAT <> Nil
		LjGrvLog( "SAT", "Objeto SAT da instacia LJCSAT - oSAT foi iniciado")
		//Se for emulador SAT, coloca "EML" no prefixo, pois a tipagem de parâmetros e retorno é diferente
		If Upper(cFabSat) == "EMULADOR"
			aParam[2] := "EML_"+aParam[2]
		EndIf

		oSAT:cUltimaSessao := aParam[3]
		oParams := oSAT:PrepParam(aParam)
	
		If lEnviaDadosVenda .Or. lEnviaDadCnc
			If lEnviaDadosVenda
				LjGrvLog( "SAT", "Efetua gravacao da sessao em caso de recuperar a venda: ", aParam[3])
			Else
				LjGrvLog( "SAT_CNC", "Efetua gravacao da sessao em caso de recuperar o cancelamento: ", aParam[3])
			EndIf
			WritePProString("SAT","SESSAO",aParam[3], GetClientDir() + "sessaosat.txt")		
		EndIf
	
		cRetorno := oSAT:EnviarCom(oParams)
		If lConsulSefaz // usada essa função para que se mantenha as posições do Array caso algum seja enviando em branco
			/*
			Protegemos a execução da função StrTokArr2, pois como o robopatch utiliza a primeira versão da build para gerar os pacotes,
			esses pacotes podem não possuir essa função, causando o erro "Invalid Type Function" em tempo de execução.
			Esse procedimento foi recomendado pela equpe de TEC.
			*/
			If ExistFunc(cStrTokArr2)
				aRet := &cStrTokArr2.(cRetorno, "|",.T.)
			Else
				LjGrvLog( "SAT", "Função StrTokArr2 não compilada no RPO. Por favor, atualize a build." )
			EndIf
		Else
			aRet := STRTOKARR(cRetorno, "|")
		EndIf	

		LjGrvLog( "SAT", "Tamanho array de retorno comando para o equipamento aRet:", Len(aRet) )
	
		If Len(aRet) > 0
			For nX:= 1 to Len(aRet)
				If nX <> 5
					LjGrvLog( "SAT", "Varrendo Array de retorno aRet:"+cValToChar(nX), aRet[nX] )
				EndIf	
			Next			
		EndIf

		If lEnviaDadosVenda

			If Len(aRet) >= 4 .And. Len(aParam) > 4

				LjGrvLog("SAT","Grava registro da venda na MH2")

				cXMLEnv := aParam[5]	//Xml de envio

				//Gravação do log da venda
				//Retorno de venda com sucesso
				If Val(aRet[2]) == 6000

					cXMLRet := Decode64(aRet[5])	//Xml de retorno

					If !Empty(cXMLRet)
						//Pega numero Doc e Serie
						aRetInfo := LJSATRetDoc(cXmlRet,aRet,.T.)

						//Recupera a Serie
						cSerie := If(!Empty(SL1->L1_SERIE),SL1->L1_SERIE,STFGetStation("SERIE",,.F.))

						If Len(aRetInfo) >= 3 
							LjGrvLogSAT(;
											cSerie,; 				//Serie
											aRetInfo[1],;			//Doc
											aRetInfo[3],;			//Chave
						 					cXMLEnv,;				//Xml de envio
					 						cXMLRet,;				//Xml de retorno
					 						"VENDA",;				//Tipo
					 						"SUCESSO"; 			//Status
										)
						EndIf
					EndIf
	
				//Venda com erro
				Else
					LjGrvLogSAT(;
								/*serie da venda*/,;
								/*numero da venda*/,;
								/*chave da venda*/,;
								cXMLEnv,;
								/*xml retorno*/,;
								"VENDA",;
								"ERRO",;
								IIf( Len(aRet) > 1 , aRet[2], "Retorno inesperado.") + "-" + ;
								IIf( Len(aRet) > 3 .And. Type(aRet[4])=="C", DecodeUTF8(aRet[4]), "Retorno inesperado."))
				EndIf

			Else
				LjGrvLog( "SAT", "Variavel aRet", aRet)
				LjGrvLog( "SAT", "Variavel aParam", aParam)
			EndIf
		EndIf

	Else
		LjGrvLog( "SAT", "Objeto não iniciado oSAT")
	EndIf
	If lEnviaDadosVenda
		LjGrvLog( "SAT_VENDA", "ID_FIM")
	ElseIf lEnviaDadCnc
		LjGrvLog( "SAT_CNC", "ID_FIM")
	Else
	 	LjGrvLog( "SAT", "Envio de comando para o SAT - Fim" )
	EndIf	
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LJSatUltimo
Cancelar ultima venda no processo de recovery da venda caso 
não tenha sido registrada todas informações no sistema  
@param   	
@author  	Varejo
@version 	P11.8
@since   	07/03/2016
@return  	
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJSatUltimo(lRecovery)

Local aRet		:= {}
Local cPass		:= STFGetStation("CODSAT",,.F.) 		//Retorna o código de ativação do SAT
Local cCOd		:= ""
Local lRet		:= .T.
Local aVal		:= {}
Local cArqSessao:= GetClientDir() + "sessaosat.txt"
Local cXML		:= ""
Local lPOS 		:= STFIsPOS() //Pos?
Local lFront	:= IIF(nModulo == 23 .AND. !lPOS,.T.,.F.)  // Front?
Local lCancel	:= .F. //se conseguiu cancelar
Local cLiMsg	:= "" // ira alimentar o LI_MSG para enviar o doc de cancelamento para retaguarda quando for processado
Local cNFisCanc	:= "" //doc de cancelamento do sat
Local lLoja		:= nModulo == 12

Default lRecovery := .F.

LjGrvLog( "SAT", "Processo de Recuperacao de Venda - Inicio " )
	
cCOd := GetPvProfString("SAT","SESSAO","",cArqSessao )	
LjGrvLog( "SAT", "Codigo da sessao recuperado do arquivo:"+cArqSessao, cCOd )

aRet := GetConsNS()
If Len(aRet) == 0
	aRet := LJSATComando({"12","ConsultarNumeroSessao",LJSATnSessao(), cPass,cCOd})
EndIf

LjGrvLog( "SAT", "Tamanho do array retornado do comando enviado ao SAT - Len(aRet): ", Len(aRet))
If Len(aRet) > 2 .And. Val(aRet[2]) == 6000 //retorno de sucesso
	LjGrvLog( "SAT", "Venda recuperada do equipamento com sucesso" )
	
	cXML := Decode64(aRet[5]) //xml
	
	If !Empty(cXML)
		//instancia um objeto da classe TXML Manager
		oExtratoSAT := TXMLManager():New()

		//executa o PARSE na string XML
		lRet := oExtratoSAT:Parse( cXML )
		
		LjGrvLog("SAT","Efetuou o Parse do XML retornado do equipamento - lRet", lRet)
		
		If !lRet
			If !Empty( oExtratoSAT:Error() )
				LjGrvLog( "SAT", "ERRO AO EXECUTAR O METODO PARSE: ", oExtratoSAT:Error() )
			ElseIf !Empty( oExtratoSAT:Warning() )
				LjGrvLog( "SAT", "AVISO AO EXECUTAR O METODO PARSE: ", oExtratoSAT:Warning() )
			EndIf
		EndIf 		
	Else
		lRet := .F.
	EndIf

	If lRet .And. oExtratoSAT <> Nil

		LjGrvLog( "SAT", "Efetuou o Parse do cXML retornado" )

		aAdd(aVal,SUBSTR(OEXTRATOSAT:XPathGetAtt( "/CFe/infCFe", "Id" ),4))  //chave da venda

		If OEXTRATOSAT:XPathHasNode( "/CFe/infCFe/dest" )
			If OEXTRATOSAT:XPathHasNode( "/CFe/infCFe/dest/CPF" )
				aAdd(aVal,OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/dest/CPF" ))  //CPF
			ElseIf OEXTRATOSAT:XPathHasNode( "/CFe/infCFe/dest/CNPJ" )
				aAdd(aVal,OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/dest/CNPJ" ))  //CNPJ
			EndIf
		EndIf

		aAdd(aVal,OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/numeroCaixa" ))  //numero do caixa

		If lRecovery
			DbSelectArea("SL2")
			SL2->(DBSetorder(1)) //L2_FILIAL + L2_NUM
			If SL2->(DbSeek(xFilial("SL2")+SL1->L1_NUM))
				While !SL2->(EOF()) .And. SL2->(L2_FILIAL+L2_NUM) == xFilial("SL2")+SL1->L1_NUM
					If SL2->(RecLock("SL2",.F.))				
						SL2->L2_DOC := OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/nCFe" )
						SL2->(MsUnlock())
					EndIf
					SL2->(DbSkip())
				EndDo
		    EndIf

			If SL1->(RecLock("SL1",.F.))
				SL1->L1_DOC 		:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/nCFe" )
				SL1->L1_KEYNFCE 	:= SUBSTR(OEXTRATOSAT:XPathGetAtt( "/CFe/infCFe", "Id" ),4)
				SL1->L1_ESPECIE 	:= "SATCE"
				SL1->L1_SERSAT 	:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/nserieSAT" )
				SL1->(MsUnlock())
			EndIf
		EndIf
		
		LjGrvLog( "SAT", "Chamada da funcao LJSatxCanc para cancelamento da ultima venda" )
		lCancel := LJSatxCanc(.F., @cNFisCanc,aVal, lRecovery)
		
		If lCancel .And. lRecovery 
			LjSatAjTab(	lFront	, lLoja 		,	lPOS	,	cNFisCanc,;
						@cLiMsg	, OEXTRATOSAT	)
		Else
			LjGrvLog( "SAT", "Não foi possivel efetuar o cancelamento" )
		EndIf
	Else
		LjGrvLog( "SAT", "Nao conseguiu efetuar o Parse do cXML retornado" )
	EndIf
EndIf
SetConsNS()
WritePProString("SAT","SESSAO","", cArqSessao)

LjGrvLog( "SAT", "Processo de Recuperacao de Venda - Fim" )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LJSATTrataRetorno
Trata o Retorno do comando SAT

@param   	cComando		Comando enviado ao SAT
@param   	aParam 			Retorno do comando enviado ao SAT
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	aRet
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJSATTrataRetorno(cComando,aParam)

Local cRet				:= ""		// Retorno da função

If Len(aParam) > 0
	
	Do Case
	
		Case Upper(cComando) == Upper("AtivarSAT")
		
			If Len(aParam) > 1
				Do Case
				
					Case aParam[2] == "04000"
								
						cRet := "OK"
				
					Case aParam[2] == "04098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf	
						
		Case Upper(cComando) == Upper("ComunicarCertificadoICPBRASIL")
		
			If Len(aParam) > 1
				Do Case
				
					Case aParam[2] == "05000"
								
						cRet := "OK"
				
					Case aParam[2] == "05098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
							
		Case Upper(cComando) == Upper("EnviarDadosVenda")
			
			If Len(aParam) > 1		
				Do Case
				
					Case aParam[2] == "06000"
								
						cRet := "OK"
				
					Case aParam[2] == "06098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
									
		Case Upper(cComando) == Upper("CancelarUltimaVenda")

			If Len(aParam) > 1			
				Do Case
				
					Case aParam[2] == "07000"
								
						cRet := "OK"
				
					Case aParam[2] == "07098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
				
		Case Upper(cComando) == Upper("ConsultarSAT")
			
			If Len(aParam) > 1
				Do Case
						
					Case aParam[2] == "08000"
								
						cRet := "OK"
				
					Case aParam[2] == "08098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
				
		Case Upper(cComando) == Upper("TesteFimAFim")

			If Len(aParam) > 1
				Do Case
						
					Case aParam[2] == "09000"
								
						cRet := "OK"
				
					Case aParam[2] == "09098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
				
		Case Upper(cComando) == Upper("ConsultarStatusOperacional")
			
			If Len(aParam) > 1			
				Do Case
				
					Case aParam[2] == "10000"
								
						cRet := "OK"
				
					Case aParam[2] == "10098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
								
		Case Upper(cComando) == Upper("ConsultarNumeroSessao")

			If Len(aParam) > 1
				Do Case
						
					Case aParam[2] == "11000"
								
						cRet := "OK"
				
					Case aParam[2] == "11098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
				
		Case Upper(cComando) == Upper("ConfigurarInterfaceDeRede")

			If Len(aParam) > 1		
				Do Case
				
					Case aParam[2] == "12000"
								
						cRet := "OK"
				
					Case aParam[2] == "12098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
				
		Case Upper(cComando) == Upper("AssociarAssinatura")

			If Len(aParam) > 1	
				Do Case
				
					Case aParam[2] == "13000"
								
						cRet := "OK"
				
					Case aParam[2] == "13098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
				
		Case Upper(cComando) == Upper("AtualizarSoftwareSAT")

			If Len(aParam) > 1	
				Do Case
				
					Case aParam[2] == "14000"
								
						cRet := "OK"
				
					Case aParam[2] == "14098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
				
		Case Upper(cComando) == Upper("ExtrairLogs")

			If Len(aParam) > 1		
				Do Case
				
					Case aParam[2] == "15000"
								
						cRet := "OK"
				
					Case aParam[2] == "15098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
				
		Case Upper(cComando) == Upper("BloquearSAT")

			If Len(aParam) > 1		
				Do Case
				
					Case aParam[2] == "16000"
								
						cRet := "OK"
				
					Case aParam[2] == "16098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
				
		Case Upper(cComando) == Upper("DesbloquearSAT")

			If Len(aParam) > 1		
				Do Case
				
					Case aParam[2] == "17000"
								
						cRet := "OK"
				
					Case aParam[2] == "17098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
				
		Case Upper(cComando) == Upper("TrocarCodigoDeAtivacao")

			If Len(aParam) > 1	
				Do Case
				
					Case aParam[2] == "18000"
								
						cRet := "OK"
				
					Case aParam[2] == "18098"			
						
						cRet := "EM_PROCESSAMENTO"
						
					OtherWise
						
						cRet := "ERRO"
						
				EndCase
			Else
				cRet := "ERRO"	
			EndIf				
	
	EndCase
	
EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} LojSATMeioPag
Recebe o codigo e retorna a descrição do pagamento do XML SAT

@param   	
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	cDescPag - Retorna a descrição do pagamento
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LojSATMeioPag( cCodPag )

Local cDescPag := ""			// Retorna a descrição do pagamento

Default cCodPag := ""

If !Empty(cCodPag)

	Do Case
		Case Val(cCodPag) == 01
			cDescPag := "Dinheiro"
		Case Val(cCodPag) == 02
			cDescPag := "Cheque"
		Case Val(cCodPag) == 03
			cDescPag := "Cartao de Credito"
		Case Val(cCodPag) == 04
			cDescPag := "Cartao de Debito"
		Case Val(cCodPag) == 05
			cDescPag := "Credito Loja"
		Case Val(cCodPag) == 10
			cDescPag := "Vale Alimentacao"
		Case Val(cCodPag) == 11
			cDescPag := "Vale Refeicao"
		Case Val(cCodPag) == 12
			cDescPag := "Vale Presente"
		Case Val(cCodPag) == 13
			cDescPag := "Vale Combustivel"
		Case Val(cCodPag) == 99
			cDescPag := "Outros"
		Otherwise
			cDescPag := "Nao Relacionado"
	EndCase

EndIf

Return cDescPag


//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATXml
Geração XML venda SAT

@param   	
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	cXML              - String com parte do XML
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LjSATXml() 

Local cXML			:= ''		//Recebe a estrutura do XML
Local cVerCFe		:= SuperGetMv("MV_VERSAT",,'0.07') //Versão do layout do arquivo de dados do AC(Aplicativo Comercial)
Local aItensSat		:= {}

//Inicia as variaveis nao fiscal
LjZeraNFisc()

LjGrvLog( "SAT", "Geracao do XML venda SAT - Inicio" )
cXML	+= "<?xml version='1.0' encoding='UTF-8'?>"
cXML   += "<CFe>" 
cXML	+= "<infCFe versaoDadosEnt=" + "'" + cVerCFe + "'" + ">"

LjGrvLog( "SAT", "Versao do XML configurado para venda - cVerCFe: ", cVerCFe )
cXML	+= LjSATxIde()  //Grupo das informações de identificação do CF-e
cXML	+= LjSATxEmit() //Grupo de identificação do emitente do CF-e
cXML	+= LjSATxDest() //Grupo de identificação do Destinatário do CF-e
//cXML	+= LjSATxEntr() 
cXML	+= LjSATxDet(@aItensSat)  //Grupo do detalhamento de Produtos e Serviços do CF-e
cXML	+= LjSATxPag(@aItensSat)  //Informações do pagamento
//cXML	+= LjSATxTot()

cXML	+= "</infCFe>"
cXML	+= "</CFe>"

LjGrvLog( "SAT", "Geracao do XML venda SAT - Fim" )

//Limpa as variaveis nao fiscal
LjZeraNFisc()

Return cXML

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATxIde
Monta XML de Identificacao da SATCF-e

@param   	cChave				Chave
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	cXML              - String com parte do XML
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function LjSATxIde()

Local cXML			:= ""		//XML Venda
Local nIndexSF4		:= 0	//Posicionamento SF4
Local nIndexSL4		:= 0	//Posicionamento SL4
Local nRecnoSF4		:= 0	//Posicionamento SF4
Local nRecnoSL4		:= 0	//Posicionamento SL4
Local cNumPDV			:= IIF(LJGetStation("PDV",.F.) == Nil,"",LJGetStation("PDV",.F.))				

LjGrvLog( "SAT", "Monta tag ide (identificacao) - Inicio" )
nIndexSF4	:= SF4->( indexOrd() )
nRecnoSF4	:= SF4->( recno() )
                                                                 
nIndexSL4	:= SL4->( indexOrd() )
nRecnoSL4	:= SL4->( recnO() )

cXML	+= "<ide>"

//Se for de teste as informações fixas são da DIMEP
If !Empty(SuperGetMV("MV_SATTEST",,""))
	LjGrvLog( "SAT", "Utiliza o SAT de testes - MV_SATTEST: ", SuperGetMV("MV_SATTEST",,"") )
	If cFabSat = NIL
		If lIsPos = NIL
			lIsPos := STFIsPOS()
		EndIf
		If !lIsPos
			cFabSat := LjGetStation("FABSAT")
		Else	
			cFabSat := STFGetStation("FABSAT")
		EndIf
	EndIf

	If Upper(cFabSat) <> "EMULADOR"
		cXML	+= "<CNPJ>16716114000172</CNPJ>" //CNPJ Software House
		cXML	+= "<signAC>SGR-SAT SISTEMA DE GESTAO E RETAGUARDA DO SAT</signAC>" //Assinatura de (CNPJ Software House + CNPJ Emitente) que gerou o CF-e
	Else
		cXML	+= "<CNPJ>11111111111111</CNPJ>" //CNPJ Software House
		cXML	+= "<signAC>"+Replicate("1", 344) +"</signAC>" //Assinatura de (CNPJ Software House + CNPJ Emitente) que gerou o CF-e	
	EndIf
Else
	LjGrvLog( "SAT", "Utiliza o SAT padrao " )
	cXML	+= "<CNPJ>53113791000122</CNPJ>" //CNPJ Software House
	
	If ExistFunc("LjGetChSat")
		cXML	+= "<signAC>" + LjGetChSat() + "</signAC>" //Assinatura de (CNPJ Software House + CNPJ Emitente) que gerou o CF-e
		LjGrvLog( "SAT", "Assinatura ", LjGetChSat() )
	Else
		cXML	+= "<signAC></signAC>" //Assinatura de (CNPJ Software House + CNPJ Emitente) que gerou o CF-e
		LjGrvLog( "SAT", "Tag signAC em branco ", )	
	EndIf
	
EndIf
cXML	+= "<numeroCaixa>" + AllTrim(cNumPDV) + "</numeroCaixa>"

LjGrvLog( "SAT", "Numero do Caixa ", AllTrim(cNumPDV) )
If Len(AllTrim(cNumPDV)) > 3
	LjGrvLog( "SAT", "Numero do Caixa invalido, deve conter apenas 3 caracters numericos", AllTrim(cNumPDV) )
EndIf

cXML	+= "</ide>"
LjGrvLog( "SAT", "Monta tag ide (identificacao) - Fim" )

Return cXML


//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATxEmit
Monta XML dados do Emitente

@param   	
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	cXML              - String com parte do XML
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function LjSATxEmit()

Local cXML		:= ""

LjGrvLog( "SAT", "Monta tag emit (emitente) - Inicio" )
cXML	+= '<emit>'

//Se for de teste as informações fixas são da DIMEP
If !Empty(SuperGetMV("MV_SATTEST",,""))
	cXML	+= '<CNPJ>'+AllTrim(SuperGetMV("MV_SATTEST",,""))+'</CNPJ>' //CNPJ Emitente 
	cXML	+= '<IE>111111111111</IE>' //Inscrição Estadual
	cXML	+= '<IM>123123</IM>' //Inscrição Municipal
Else	
	cXML	+= '<CNPJ>'  + AllTrim( SM0->M0_CGC )    + '</CNPJ>' //CNPJ Emitente 
	LjGrvLog( "SAT", "CNPJ Emitente - SM0->M0_CGC: ", AllTrim( SM0->M0_CGC ) )
	cXML	+= '<IE>'    + AllTrim( SM0->M0_INSC )   + '</IE>' //Inscrição Estadual
	LjGrvLog( "SAT", "Inscricao Estadual - SM0->M0_INSC: ", AllTrim( SM0->M0_INSC ) )
	If !Empty(AllTrim( SM0->M0_INSCM ))
		cXML	+= '<IM>'    + AllTrim( SM0->M0_INSCM ) + '</IM>' //Inscrição Municipal
		LjGrvLog( "SAT", "Inscricao Municipal - SM0->M0_INSCM: ", AllTrim( SM0->M0_INSCM ) )
	EndIf	
EndIf

//Regime Especial de Tributação do ISSQN 
//cXML	+= '<cRegTribISSQN>1</cRegTribISSQN>'       
//Indicador de rateio do Desconto sobre subtotal entre itens sujeitos à tributação pelo ISSQN 
cXML	+= '<indRatISSQN>N</indRatISSQN>'

cXML	+= '</emit>'
LjGrvLog( "SAT", "Monta tag emit (emitente) - Fim" )

Return cXML


//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATxDest
Monta XML dados do Destinatario

@type 		Static Function   	
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	cXML , caracter ,String com parte do XML
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function LjSATxDest()

Local cCliPad	:= SuperGetMv( "MV_CLIPAD",, "" ) //Cliente Padrão
Local cLojaPad	:= SuperGetMv( "MV_LOJAPAD",, "" ) //Loja Padrão
Local cXML		:= "" //Xml da venda
Local lPOS 		:= STFIsPOS() //Pos?
Local lFront	:= IIF(nModulo == 23 .AND. !lPOS,.T.,.F.)  // Front?
Local cCGCCLI	:= ""	// CPF/CNPJ cliente
Local aAreaSL1	:= {}

LjGrvLog( "SAT", "Monta tag dest (destinatario) - Inicio" )

If lPOS .OR. lFront
	cCGCCLI := AllTrim(SL1->L1_CGCCLI)
Else
	cCGCCLI := AllTrim(M->LQ_CGCCLI)
EndIf

LjGrvLog( "SAT", "CPF/CNPJ Venda - cCGCCLI: ", cCGCCLI )
	
If !Empty(cCGCCLI) .And. LjVldCGC(cCGCCLI)
	aAreaSL1 := SA1->(GetArea())
	SA1->( dbSetOrder( 1 ) )
	If	SA1->(DbSeek(xFilial("SA1") + SL1->L1_CLIENTE + SL1->L1_LOJA)) ;
		.AND. ((AllTrim(SL1->L1_CLIENTE) + AllTrim(SL1->L1_LOJA)) <> (AllTrim(cCliPad) + AllTrim(cLojaPad))) ;
		.AND. !Empty(SA1->A1_CGC) .And. (AllTrim(SA1->A1_CGC) == cCGCCli)
		
		cCGCCLI := AllTrim(SA1->A1_CGC)
		LjGrvLog( "SAT", "CPF/CNPJ Venda Encontrado na SA1 - cCGCCLI: ", cCGCCLI )
	Endif	
	RestArea(aAreaSL1)
	
	cXML	+= '<dest>'
	IF LEN( cCGCCLI ) < 14
		cXML	+= '<CPF>' + cCGCCLI  + '</CPF>'
	ELSE
		cXML	+= '<CNPJ>' + cCGCCLI  + '</CNPJ>'
	ENDIF
	cXML	+= '</dest>'
ELSE
	cXML	+= '<dest/>'			
ENDIF

LjGrvLog( "SAT", "Monta tag dest (destinatario) - Fim" )
Return cXML


//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATxEntr
Monta XML dados do Destinatario	

@param   	
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	cXML              - String com parte do XML
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function LjSATxEntr()

Local cXml := ""

cXML	+= '<entrega>'
cXML	+= '<xLgr>'  + allTrim( SM0->M0_CGC )    + '</xLgr>'
cXML	+= '<nro>'   + allTrim( SM0->M0_INSC )   + '</nro>'
cXML	+= '<xCpl>'  + allTrim( SM0->M0_CODMUN ) + '</xCpl>'
cXML	+= '<xBairro></xBairro>'
cXML	+= '<xMun></xMun>'
cXML	+= '<UF></UF>'
cXML	+= '</entrega>'

Return cXml

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATxDet
Monta XML dados do detalhe da Venda(Itens)	

@type   	Function
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	cXML , caracter , String com parte do XML
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function LjSATxDet(aItensSat) 

Local cCodBar		:= ""		//Codigo de barras
Local cXML			:= ""		//Xml da venda
Local nIndexSF4		:= 0		//Posicionamento SF4
Local nIndexSL2		:= 0		//Posicionamento SL2
Local nRecnoSF4		:= 0		//Posicionamento SF4
Local nRecnoSL2		:= 0		//Posicionamento SL2
Local nX			:= 0		//Contador
Local lPOS 			:= STFIsPOS() //Pos?
Local lFront		:= IIF( nModulo == 23 .AND. !lPOS,.T.,.F.)  // Front?
Local nTotImpNCM 	:= 0		//Total Imposto
Local nTotVLRNCM 	:= 0		//Total do produto
Local nTotFed 		:= 0		//Total Federal
Local nTotEst 		:= 0		//Total Estadual
Local nTotMun 		:= 0		//Total Municipal
Local lImpEntTrb 	:=	SuperGetMv("MV_ENTETRB",.F.,.F.) //verifica se esta apto a utilizar a Nova Lei da Transparencia 
Local cCRT 			:= AllTrim( SuperGetMV("MV_CODREG",,"1") )	//Codigo do Regime Tributario			
Local lLj7013		:= ExistBlock("LJ7013")		    //Indica se existe o ponto de entrada	
Local cCodProd 		:= "" //codigo do produto
Local cDescriProd	:= "" //descrição do produto
Local nQuant 		:= 0  //quantidade do produto
Local nVrUnit		:= 0  //valor unitario do produto
Local nDesconto		:= 0  //valor desconto do produto
Local cSitTrib		:= "" //codigo situação tributaria
Local nVlrItem		:= 0  //valor final do item
Local aRetLj7013	:= {} //retorno do ponto de entrada
Local lMvLjCEST		:= cValToChar(SuperGetMv("MV_LJCEST",,0)) $ "2|3"	//indica que o CEST sera enviado independente da Situacao Tributaria
Local lItemGE		:= .F.	//item de garantia estendida
Local cTipoGE		:= PadR(SuperGetMV("MV_LJTPGAR",,"GE"), GetSx3Cache("B1_TIPO","X3_TAMANHO"))	//Tipo do produto Garantia Estendida
Local lContinua		:= .T. //Se o item é fiscal ou não
Local cAlias		:= ""	//Alias da tabela de produto (SB1 ou SBI)
Local lItemServ		:= .F.	//Item do tipo serviço
Local nAliqICMS		:= 0	//Valor da aliquota
Local nItem			:= 0	//Posição do item na cesta

Default aItensSat := {}

LjGrvLog( "SAT", "Monta tag det (detalhes da venda - produtos) - Inicio" )
LjGrvLog( "SAT", "Lei da transparencia - lImpEntTrb: ",lImpEntTrb )
LjGrvLog( "SAT", "Ponto de entrada para efetuar alteracao nos produtos enviados ao SAT - lLj7013: ",lLj7013 )
LjGrvLog( "SAT", "Parametro para utilizacao do CEST para produtos sendo ou nao ST (substituicao tributaria)- MV_LJCEST: ",lMvLjCEST)

nIndexSL2	:= SL2->( indexOrd() )
nRecnoSL2	:= SL2->( recno() )

nIndexSF4	:= SF4->( indexOrd() )
nRecnoSF4	:= SF4->( recno() )

If lFront
	aAreaSBx := SBI->( GetArea() )
	cAlias := "SBI"
	SBI->( DbSetOrder(2) ) //BI_FILIAL + BI_TIPO + BI_COD
Else
	aAreaSBx := SB1->( GetArea() )
	cAlias := "SB1"
	SB1->( DbSetOrder(2) ) //B1_FILIAL + B1_TIPO + B1_COD
EndIf

SL2->( dbSetOrder( 1 ) )
SF4->( dbSetOrder( 1 ) )
IF SL2->( DBSEEK( xFilial( "SL2" ) + SL1->L1_NUM ) )
	LjGrvLog( "SAT", "Efetua varredura nos produtos da SL2 adicionados na venda" )
	DO WHILE !SL2->( EOF() ) .And. SL2->L2_FILIAL == xFilial("SL1") .And. SL2->L2_NUM == SL1->L1_NUM

		nItem++ //Atualiza a posição do item

		LjGrvLog( "SAT", "Processando item: " + SL2->L2_ITEM + " - Contador do item: " + AllTrim(Str(nItem)) )

		lItemGE	:= &(cAlias)->( MsSeek(xFilial(cAlias) + cTipoGE + SL2->L2_PRODUTO) )
		lItemServ	:= IIf(ExistFunc("LjIsTesISS"), LjIsTesISS(SL1->L1_NUM,SL2->L2_TES), SL2->L2_VALISS > 0) .And. SUBSTR( SL2->L2_SITTRIB, 1, 1 ) == "S"
		
		lContinua :=	!lItemServ	.And.;													//item do tipo serviço
						!lItemGE	.And. ;		 									  	//item que não é Garantia Estendida
						((SL2->L2_ENTREGA == '1' .AND. !Empty(SL1->L1_ORCRES) ) ;	//item de orçamento filho de Retira Posterior
						.OR. SL2->L2_ENTREGA == '2' .OR. Empty(SL2->L2_ENTREGA) )	//item de orçamento Retira

		//Soma tota da venda por tipo de item (fiscal e nao fiscal)
		LjSetTotVenda(SL2->L2_VLRITEM + SL2->L2_DESCPRO, lContinua)
		
		//Caso este item não seja fiscal
		If !lContinua
			SL2->(DbSkip())
			loop
		EndIf

		//Lei da Transparencia 
		If lImpEntTrb
			nTotImpNCM 	+= SL2->L2_TOTIMP		
			nTotVLRNCM 	+= SL2->L2_VLRITEM		
			nTotFed 	+= SL2->L2_TOTFED		
			nTotEst 	+= SL2->L2_TOTEST		
			nTotMun 	+= SL2->L2_TOTMUN					
		EndIf
				
		cCodProd		:= SL2->L2_PRODUTO 
		cDescriProd	:= SL2->L2_DESCRI
		nQuant			:= SL2->L2_QUANT
		nVrUnit		:= SL2->L2_VLRITEM
		nDesconto		:= SL2->L2_VALDESC
		cSitTrib		:= SL2->L2_SITTRIB			
		nVlrItem		:= SL2->L2_VLRITEM + SL2->L2_VALIPI			

		LjGrvLog( "SAT", "Informacoes do produto ", {cCodProd, cDescriProd, AllTrim(Str(nQuant)), AllTrim(Str(nVrUnit)), AllTrim(Str(nDesconto)), cSitTrib, AllTrim(Str(nVlrItem))} )			

		If lLj7013
			
			LjGrvLog("SAT","Antes da Chamada do Ponto de Entrada:LJ7013",{cCodProd, cDescriProd, AllTrim(Str(nQuant)), AllTrim(Str(nVrUnit)), AllTrim(Str(nDesconto)), cSitTrib, AllTrim(Str(nVlrItem))})
			aRetLj7013 := ExecBlock("LJ7013",.F.,.F.,{cCodProd, cDescriProd, AllTrim(Str(nQuant)), AllTrim(Str(nVrUnit)), AllTrim(Str(nDesconto)), cSitTrib, AllTrim(Str(nVlrItem))})
			LjGrvLog("SAT","Apos a Chamada do Ponto de Entrada:LJ7083 - aRetLj7013", aRetLj7013)
			
			If ValType( aRetLj7013 ) == "A" .AND. Len( aRetLj7013 ) >= 7
				cCodProd		:= aRetLj7013[1] 
				cDescriProd	:= aRetLj7013[2]
				nQuant			:= Val(aRetLj7013[3])
				nDesconto		:= Val(aRetLj7013[5])
				nVlrItem		:= Val(aRetLj7013[7])	
			EndIf			
		EndIf
		
		nVlrItem := nVlrItem + nDesconto + SL2->L2_DESCPRO
	
		LjGrvLog( "SAT", "Valor do produto com desconto - nVlrItem", nVlrItem )
		nX++
		
		SF4->( DBSEEK( xFilial( "SF4" ) + SL2->L2_TES ) )
		
		cXML	+= "<det nItem='" + ALLTRIM( STR( nX ) ) + "'>" //Numeração do Item
		
		cXML	+= '<prod>'
		cXML	+= '<cProd>' + ALLTRIM( cCodProd ) + '</cProd>' //Código do Produto


		//Foi alinhado com o Paulo Henrique que o tratamento do cod de barras sera add quando disponibilizado na NFCe.
		//O mesmo cenario acontece com a NFCe quando o cliente possui codigo de barras próprio, ocorre a rejeição e a tag não é obrigatoria.
		/*cCodBar	:= ALLTRIM( SL2->L2_CODBAR )			
		If lEnvEan .AND. !(( LEN( cCodBar ) < 12 .AND. LEN( cCodBar ) <> 8 ) .OR. LEN( cCodBar ) > 14)
			cXML	+= '<cEAN>' + cCodBar + '</cEAN>' //Código de barras
		EndIf*/
		
		If ExistFunc("LjRmvChEs")
			cXML	+= '<xProd>' + ALLTRIM( EnCodeUTF8( LjRmvChEs(cDescriProd) ) ) + '</xProd>' //Descrição do Produto
			LjGrvLog( "SAT", "Descricao do produto - cDescriProd: ", ALLTRIM( EnCodeUTF8( LjRmvChEs(cDescriProd) ) ) )
		Else
			cXML	+= '<xProd>' + ALLTRIM( EnCodeUTF8( RmvChrEsp(cDescriProd) ) ) + '</xProd>' //Descrição do Produto
			LjGrvLog( "SAT", "Descricao do produto - cDescriProd: ", ALLTRIM( EnCodeUTF8( RmvChrEsp(cDescriProd) ) ) )
		EndIf

		cXML	+= '<CFOP>' + ALLTRIM( SL2->L2_CF ) + '</CFOP>' //Código fiscal
		If Len(ALLTRIM( SL2->L2_CF )) < 4
			LjGrvLog( "SAT", "CFOP Inválido - SL2->L2_CF: ", ALLTRIM( SL2->L2_CF ) )
		EndIf	
		
		cXML	+= '<uCom>' + ALLTRIM( SL2->L2_UM ) + '</uCom>' //Unidade de medida
		cXML	+= '<qCom>' + LjconvType( nQuant, 15, 4 ) + '</qCom>' //Quantidade do produto
		cXML	+= '<vUnCom>' + LjconvType( nVlrItem / nQuant, 21, 2 ) + '</vUnCom>' //Valor da Unidade do produto
		LjGrvLog( "SAT", "Valor unitario produto LjconvType( nVlrItem / nQuant, 21, 2 ) ", LjconvType( nVlrItem / nQuant, 21, 2 ) )
		AADD(aItensSat,{ nVlrItem , nQuant } )

		IF HasTemplate("PCL")
			cXML	+= '<indRegra>T</indRegra>'
		ELSE
			cXML	+= '<indRegra>A</indRegra>'
		ENDIF
		
		If nDesconto > 0
			cXML	+= '<vDesc>'+ LjconvType(nDesconto,7,2) +'</vDesc>'
			LjGrvLog( "SAT", "SAT - Desconto produto ", LjconvType(nDesconto,7,2) )
		EndIf	
		
		/*================================== FISCO =========================================*/
		If (lMvLjCEST .OR. SUBSTR( SL2->L2_SITTRIB, 1, 1 ) == "F")
			If !Empty(SB1->B1_CEST) .And. !Empty(SBI->BI_CEST)
				//Grupo do campo de uso livre do Fisco
				cXML	+= "<obsFiscoDet xCampoDet='"+ "Cod. CEST" +"' >" //Identificação do campo
				If lFront 
					cXML	+=	"<xTextoDet>" + LjFindTriSat(nItem,"IT_CEST") + "</xTextoDet>" //Conteúdo do campo
				Else	
					cXML	+=	"<xTextoDet>" + MaFisRet(nItem,'IT_CEST') + "</xTextoDet>" //Conteúdo do campo
				EndIf	
				cXML	+= "</obsFiscoDet>"
			Else
				LjGrvLog( "SAT", "B1_CEST ou BI_CEST não estão preenchidos ")	
			EndIf	
		Else
			LjGrvLog( "SAT", "B1_CEST ou BI_CEST não existem " )	
		EndIf
		/*===================================================================================*/
		
		cXML	+= '</prod>'
		
		cXML	+= '<imposto>'
		
		cXML	+= '<vItem12741>' + LjconvType( SL2->L2_TOTIMP, 15, 2) + '</vItem12741>' 
		LjGrvLog( "SAT", "Tributacao produto vItem12741 = LjconvType( SL2->L2_TOTIMP, 15, 2)", LjconvType( SL2->L2_TOTIMP, 15, 2) )
		
		// Em caso de produto, será gerado o imposto de ICMS
		/*====================================================================================*/
		/*================================== I C M S =========================================*/
		/*====================================================================================*/
		
		LjGrvLog( "SAT", "Codigo do Regime Tributario - cCRT: " + cCRT )
		LjGrvLog( "SAT", "CST ICMS - SF4->F4_SITTRIB: " + SF4->F4_SITTRIB )
		LjGrvLog( "SAT", "Orig - SL2->L2_ORIGEM: " + IIF(!Empty(SL2->L2_ORIGEM),SL2->L2_ORIGEM,"0") )
		LjGrvLog( "SAT", "CSOSN - SF4->F4_CSOSN: " + SF4->F4_CSOSN )
		LjGrvLog( "SAT", "SL2 SITTRIB: " + SL2->L2_SITTRIB )

		/*Alíquota de ICMS:
		Aproveitamos o campo L2_SITTRIB que armazenava a legenda do ECF, porém esse campo é do tipo Caracter,
		por isso realizamos a conversão para numérico, assim mantendo o padrão de conversão no momento da montagem do XML */
		If IsDigit( SubStr(cSitTrib, 1,1) )
			nAliqICMS	:= Val( cSitTrib )
		Else
			nAliqICMS	:= Val( SubStr(cSitTrib, 2, 2) + iIf(At(".",cSitTrib)>0,"",".") + SubStr(cSitTrib, 4, 2) )
		EndIf

		If cCRT <> "1"	//1 - Simples Nacional 
		
			DO CASE
				CASE SUBSTR( SL2->L2_SITTRIB, 1, 1 ) $ "TIN"
					cXML		+= '<ICMS>'
					IF ALLTRIM( SF4->F4_SITTRIB ) $ "00|20|90"	
						cXML		+= '<ICMS00>'	
						cXML		+= '<Orig>'  + IIF(!Empty(SL2->L2_ORIGEM),SL2->L2_ORIGEM,"0")  + '</Orig>' // Origem da mercadoria						
						cXML		+= '<CST>'   + SF4->F4_SITTRIB + '</CST>' //Tributação do ICMS
						cXML		+= '<pICMS>' + LjconvType( nAliqICMS, 5, 2 ) + '</pICMS>' //Alíquota efetiva do imposto
						cXML		+= '</ICMS00>'
					ELSEIF ALLTRIM( SF4->F4_SITTRIB ) $ "40|41|50|60"
						cXML		+= '<ICMS40>'			
						cXML		+= '<Orig>' + IIF(!Empty(SL2->L2_ORIGEM),SL2->L2_ORIGEM,"0")  + '</Orig>'	// Origem da mercadoria							
						cXML		+= '<CST>'  + SF4->F4_SITTRIB + '</CST>'//Tributação do ICMS
						cXML		+= '</ICMS40>'
					ENDIF
					cXML		+= '</ICMS>'

				// Substituição tributária
				CASE SUBSTR( SL2->L2_SITTRIB, 1, 1 ) == "F"
					cXML		+= '<ICMS>'
					IF ALLTRIM( SF4->F4_SITTRIB ) $ "00|20|90"	
						cXML		+= '<ICMS00>'	
						cXML		+= '<Orig>'  + IIF(!Empty(SL2->L2_ORIGEM),SL2->L2_ORIGEM,"0") + '</Orig>'		// Origem da mercadoria						
						cXML		+= '<CST>'   + SF4->F4_SITTRIB + '</CST>'		//Tributação do ICMS
						cXML		+= '<pICMS>' + LjconvType( nAliqICMS, 5, 2 ) + '</pICMS>' //Alíquota efetiva do imposto
						cXML		+= '</ICMS00>'
					ELSEIF ALLTRIM( SF4->F4_SITTRIB ) $ "40|41|50|60"
						cXML		+= '<ICMS40>'			
						cXML		+= '<Orig>' + IIF(!Empty(SL2->L2_ORIGEM),SL2->L2_ORIGEM,"0")  + '</Orig>'	// Origem da mercadoria								
						cXML		+= '<CST>'  + SF4->F4_SITTRIB + '</CST>'	//Tributação do ICMS
						cXML		+= '</ICMS40>'
					ENDIF
					cXML		+= '</ICMS>'
				
			ENDCASE
		
		Else
			
			Do Case
				
				Case AllTrim(SF4->F4_CSOSN) $ "102|300|500"
					cXML		+= '<ICMS>'
					cXML		+= "<ICMSSN102>"
					cXML		+= "<Orig>" + IIF(!Empty(SL2->L2_ORIGEM),SL2->L2_ORIGEM,"0") + "</Orig>"		// Origem da mercadoria
					cXML 		+= 	"<CSOSN>" + SF4->F4_CSOSN + "</CSOSN>" 	//Código de Situação da Operação – Simples Nacional
					cXML		+= "</ICMSSN102>" 
					cXML		+= '</ICMS>'
				 
				Case AllTrim(SF4->F4_CSOSN) $ "900"
					cXML		+= '<ICMS>'
					cXML		+= "<ICMSSN900>"
					cXML		+= "<Orig>" + IIF(!Empty(SL2->L2_ORIGEM),SL2->L2_ORIGEM,"0") + "</Orig>"		// Origem da mercadoria
					cXML 		+= 	"<CSOSN>" + SF4->F4_CSOSN + "</CSOSN>" 	//Código de Situação da Operação – Simples Nacional
					cXML		+= '<pICMS>' + LjconvType( nAliqICMS, 5, 2 ) + '</pICMS>' //Alíquota efetiva do imposto
					cXML		+= "</ICMSSN900>"
					cXML		+= '</ICMS>'
				
			EndCase
			
		EndIf
			
		/*====================================================================================*/
		/*================================== P I S ===========================================*/
		/*====================================================================================*/
		
		LjGrvLog( "SAT", "CST PIS - SF4->F4_CSTPIS: ", SF4->F4_CSTPIS )

		DO CASE
			CASE SF4->F4_CSTPIS $ "01|02|05"
				cXML		+= "<PIS>"
				cXML		+= "<PISAliq>"
				cXML		+= "<CST>" 	+ SF4->F4_CSTPIS 	+	"</CST>" //Código de Situação Tributária do PIS
				If lFront
					cXML		+= "<vBC>" 	+ LjconvType( LjFindTriSat(nItem,"IT_BASEPS2"),15,2 )	+	"</vBC>" //Valor da Base de Cálculo do PIS
					cXML		+= "<pPIS>" 	+ LjconvType( LjFindTriSat(nItem,"IT_ALIQPS2") / 100 ,10,4 )	+	"</pPIS>" //Alíquota do PIS (em percentual)
				Else
					cXML		+= "<vBC>" 	+ LjconvType( MaFisRet(nItem,'IT_BASEPS2'),15,2 )	+	"</vBC>" //Valor da Base de Cálculo do PIS
					cXML		+= "<pPIS>" 	+ LjconvType( MaFisRet(nItem,'IT_ALIQPS2') / 100 ,10,4 )	+	"</pPIS>" //Alíquota do PIS (em percentual)
				EndIf	
				cXML		+= "</PISAliq>"								
				cXML		+= "</PIS>"
								
			CASE SF4->F4_CSTPIS $ "03"
				cXML		+= "<PIS>"
				cXML		+= "<PISQtde>"
				cXML		+= "<CST>" 	+ SF4->F4_CSTPIS 	+	"</CST>" //Código de Situação Tributária do PIS
				cXML		+= "<qBCProd>" 	+ LjconvType( SL2->L2_QUANT, 15, 4 ) 	+	"</qBCProd>" //Quantidade Vendida
				If lFront
					cXML		+= "<vAliqProd>" 	+ LjconvType( LjFindTriSat(nItem,"IT_PAUTPIS"),10,4 )	+	"</vAliqProd>" //Alíquota do PIS (em reais)
				Else	
					cXML		+= "<vAliqProd>" 	+ LjconvType( MaFisRet(nItem,'IT_PAUTPIS'),10,4 )	+	"</vAliqProd>" //Alíquota do PIS (em reais)
				EndIf	
				cXML		+= "</PISQtde>"								
				cXML		+= "</PIS>"					
												
			CASE SF4->F4_CSTPIS $ "04|06|07|08|09"
				cXML		+= "<PIS>"
				cXML		+= "<PISNT>"
				cXML		+= "<CST>" 	+ SF4->F4_CSTPIS 	+	"</CST>" //Código de Situação Tributária do PIS
				cXML		+= "</PISNT>"								
				cXML		+= "</PIS>"			

			CASE SF4->F4_CSTPIS $ "49"
				cXML		+= "<PIS>"
				cXML		+= "<PISSN>"
				cXML		+= "<CST>" 	+ SF4->F4_CSTPIS 	+	"</CST>" //Código de Situação Tributária do PIS
				cXML		+= "</PISSN>"								
				cXML		+= "</PIS>"					

			CASE SF4->F4_CSTPIS $ "99"
				cXML		+= "<PIS>"
				cXML		+= "<PISOutr>"
				cXML		+= "<CST>" 	+ SF4->F4_CSTPIS 	+	"</CST>" //Código de Situação Tributária do PIS
				If lFront
					cXML		+= "<vBC>" 	+ LjconvType( LjFindTriSat(nItem,"IT_BASEPS2"),15,2 ) 	+	"</vBC>" //Valor da Base de Cálculo do PIS
					cXML		+= "<pPIS>" 	+ LjconvType( LjFindTriSat(nItem,"IT_ALIQPS2") / 100 ,10,4 )	+	"</pPIS>" //Alíquota do PIS (em percentual)
				Else
					cXML		+= "<vBC>" 	+ LjconvType( MaFisRet(nItem,'IT_BASEPS2'),15,2 ) 	+	"</vBC>" //Valor da Base de Cálculo do PIS
					cXML		+= "<pPIS>" 	+ LjconvType( MaFisRet(nItem,'IT_ALIQPS2') / 100 ,10,4 ) 	+	"</pPIS>" //Alíquota do PIS (em percentual)
				EndIf						
				cXML		+= "</PISOutr>"								
				cXML		+= "</PIS>"	
								
		ENDCASE
		
		LjGrvLog( "SAT", "PIS Substituicao Tributaria - SF4->F4_PSCFST:  ", SF4->F4_PSCFST )			
		
		If SF4->F4_PSCFST == "1"
			cXML		+= "<PISST>"
			If lFront
				cXML		+= "<vBC>"+ LjconvType( LjFindTriSat(nItem,"IT_BASEPS2"),15,2 ) 	+	"</vBC>" //Valor da Base de Cálculo do PIS
				cXML		+= "<pPIS>" 	+ LjconvType( LjFindTriSat(nItem,"IT_ALIQPS2") / 100 ,10,4 )	+	"</pPIS>" //Alíquota do PIS (em percentual)
			Else
				cXML		+= "<vBC>"+ LjconvType( MaFisRet(nItem,'IT_BASEPS2'),15,2 )	+	"</vBC>" //Valor da Base de Cálculo do PIS
				cXML		+= "<pPIS>" 	+ LjconvType( MaFisRet(nItem,'IT_ALIQPS2') / 100 ,10,4 )	+	"</pPIS>" //Alíquota do PIS (em percentual)
			EndIf
			cXML		+= "</PISST>"
		EndIf			
		
		/*====================================================================================*/
		/*============================ C O F I N S ===========================================*/
		/*====================================================================================*/
		
		LjGrvLog( "SAT", "COFINS CST - SF4->F4_CSTCOF: ", SF4->F4_CSTCOF )
			
		DO CASE
			CASE SF4->F4_CSTCOF $ "01|02|05"
				cXML		+= "<COFINS>"
				cXML		+= "<COFINSAliq>"
				cXML		+= "<CST>" 		+ SF4->F4_CSTCOF +	"</CST>" //Código de Situação Tributária do COFINS
				If lFront
					cXML		+= "<vBC>" 		+ LjconvType( LjFindTriSat(nItem,"IT_BASECF2"),15,2 )  +	"</vBC>" //Valor da Base de Cálculo do COFINS
					cXML		+= "<pCOFINS>" 	+ LjconvType( LjFindTriSat(nItem,"IT_ALIQCF2") / 100 ,10,4 ) +	"</pCOFINS>" //Alíquota do COFINS (em percentual)
				Else
					cXML		+= "<vBC>" 		+ LjconvType( MaFisRet(nItem,'IT_BASECF2'),15,2 )  +	"</vBC>" //Valor da Base de Cálculo do COFINS
					cXML		+= "<pCOFINS>" 	+ LjconvType( MaFisRet(nItem,'IT_ALIQCF2') / 100 ,10,4 ) +	"</pCOFINS>" //Alíquota do COFINS (em percentual)
				EndIf
				cXML		+= "</COFINSAliq>"
				cXML		+= "</COFINS>"			
					
			CASE SF4->F4_CSTCOF $ "03"
				cXML		+= "<COFINS>"
				cXML		+= "<COFINSQtde>"
				cXML		+= "<CST>" 	+ SF4->F4_CSTCOF 	+	"</CST>" //Código de Situação Tributária do COFINS
				cXML		+= "<qBCProd>" 	+ LjconvType( SL2->L2_QUANT, 15, 4 ) 	+	"</qBCProd>" //Quantidade Vendida
				If lFront
					cXML		+= "<vAliqProd>" 	+ LjconvType( LjFindTriSat(nItem,"IT_PAUTCOF"),10,4 )	+	"</vAliqProd>" //Alíquota do COFINS (em reais)
				Else
					cXML		+= "<vAliqProd>" 	+ LjconvType( MaFisRet(nItem,'IT_PAUTCOF'),10,4 ) 	+	"</vAliqProd>" //Alíquota do COFINS (em reais)
				EndIf	
				cXML		+= "</COFINSQtde>"								
				cXML		+= "</COFINS>"					
					
			CASE SF4->F4_CSTCOF $ "04|06|07|08|09"
				cXML		+= "<COFINS>"
				cXML		+= "<COFINSNT>"
				cXML		+= "<CST>" 		+ SF4->F4_CSTCOF +	"</CST>" //Código de Situação Tributária do COFINS
				cXML		+= "</COFINSNT>"
				cXML		+= "</COFINS>"			

			CASE SF4->F4_CSTCOF $ "49"
				cXML		+= "<COFINS>"
				cXML		+= "<COFINSSN>"
				cXML		+= "<CST>" 	+ SF4->F4_CSTCOF 	+	"</CST>" //Código de Situação Tributária do COFINS
				cXML		+= "</COFINSSN>"								
				cXML		+= "</COFINS>"		
				
			CASE SF4->F4_CSTCOF $ "99"		
				cXML		+= "<COFINS>"
				cXML		+= "<COFINSOutr>"
				cXML		+= "<CST>" 	+ SF4->F4_CSTCOF 	+	"</CST>" //Código de Situação Tributária do COFINS
				If lFront
					cXML		+= "<vBC>" 		+ LjconvType( LjFindTriSat(nItem,"IT_BASECF2"),15,2 )  +	"</vBC>" //Valor da Base de Cálculo do COFINS
					cXML		+= "<pCOFINS>" 	+ LjconvType( LjFindTriSat(nItem,"IT_ALIQCF2") / 100 ,10,4 ) +	"</pCOFINS>" //Alíquota do COFINS (em percentual)
				Else
					cXML		+= "<vBC>" 		+ LjconvType( MaFisRet(nItem,'IT_BASECF2'),15,2 )  +	"</vBC>" //Valor da Base de Cálculo do COFINS
					cXML		+= "<pCOFINS>" 	+ LjconvType( MaFisRet(nItem,'IT_ALIQCF2') / 100 ,10,4 ) +	"</pCOFINS>" //Alíquota do COFINS (em percentual)
				EndIf						
				cXML		+= "</COFINSOutr>"								
				cXML		+= "</COFINS>"							
							
		ENDCASE
		
		LjGrvLog( "SAT", "COFINS Substituicao Tributaria - SF4->F4_PSCFST: ", SF4->F4_PSCFST )

		If SF4->F4_PSCFST == "1"
			cXML		+= "<COFINSST>"
			If lFront
				cXML		+= "<vBC>" 		+ LjconvType( LjFindTriSat(nItem,"IT_BASECF2"),15,2 )  +	"</vBC>" //Valor da Base de Cálculo do COFINS
				cXML		+= "<pCOFINS>" 	+ LjconvType( LjFindTriSat(nItem,"IT_ALIQCF2") / 100 ,10,4 ) +	"</pCOFINS>" //Alíquota do COFINS (em percentual)
			Else
				cXML		+= "<vBC>" 		+ LjconvType( MaFisRet(nItem,'IT_BASECF2'),15,2 )  +	"</vBC>" //Valor da Base de Cálculo do COFINS
				cXML		+= "<pCOFINS>" 	+ LjconvType( MaFisRet(nItem,'IT_ALIQCF2') / 100 ,10,4 ) +	"</pCOFINS>" //Alíquota do COFINS (em percentual)
			EndIf
			cXML		+= "</COFINSST>"
		EndIf
					
		cXML	+= '</imposto>'
		
		cXML	+= '</det>'
		
		SL2->( dbSkip() )
		
	ENDDO
Else
	LjGrvLog( "SAT", "Nao entrou no dbSeek do produto " )
	
ENDIF

If lImpEntTrb
	
	LjGrvLog( SL1->L1_NUM, "SAT - Lei da transparencia por ente tributario - lImpEntTrb = .T." )
	
	aAdd(aSATImp, {"TOTIMPNCM"	, nTotImpNCM} )
	LjGrvLog( "SAT", "TOTIMPNCM - nTotImpNCM: ", nTotImpNCM )
	aAdd(aSATImp, {"TOTVLRNCM"	, nTotVLRNCM} )
	LjGrvLog( "SAT", "TOTVLRNCM - nTotVLRNCM: ", nTotVLRNCM )
	aAdd(aSATImp, {"TOTFED"	, nTotFed} )
	LjGrvLog( "SAT", "TOTFED - nTotFed: ", nTotFed )
	aAdd(aSATImp, {"TOTEST"	, nTotEst} )
	LjGrvLog( "SAT", "TOTEST - nTotEst: ", nTotEst )
	aAdd(aSATImp, {"TOTMUN"	, nTotMun} )
	LjGrvLog( "SAT", "TOTMUN - nTotMun: ", nTotMun )
EndIf

RestArea(aAreaSBx)

SF4->( dbSetOrder( nIndexSF4 ) )
SF4->( dbGoTo( nRecnoSF4 ) )

SL2->( dbSetOrder( nIndexSL2 ) )
SL2->( dbGoTo( nRecnoSL2 ) )
LjGrvLog( "SAT", "Monta tag det (detalhes da venda - produtos) - Fim" )

Return cXML


//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATxTot
Monta XML dados de Totalizacao	

@param   	
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	cXML              - String com parte do XML
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function LjSATxTot()

Local cXML := "" //XML da venda

    cXML += "<total>"
   // cXML +=     "<ICMSTot>"
    cXML +=         "<BC>" + SL2->L2_BASEICM+ "</BC>"
    cXML +=         "<ICMS>" + LjConvType( aNFCeW02[02], 15, 2) + "</ICMS>"
    //cXML +=         "<ICMSDeson>" + LjConvType( aNFCeW02[03], 15, 2) + "</vICMSDeson>"
    cXML +=         "<BCST>" + LjConvType( aNFCeW02[04], 15, 2) + "</BCST>"
    //cXML +=         "<ST>" + LjConvType( aNFCeW02[05], 15, 2) + "</vST>" não necessário SAT
    cXML +=         "<vProd>" + LjConvType( aNFCeW02[06], 15, 2) + "</vProd>"
    //cXML +=         "<vFrete>0</vFrete>" não necessário SAT
    //cXML +=         "<vSeg>0</vSeg>" não necessário SAT
    //cXML +=         "<vDesc>" + LjConvType( (aNFCeW02[09][1] + aNFCeW02[09][2]), 15, 2) + "</vDesc>"
    //cXML +=         "<vII>0</vII>" não necessário SAT
    cXML +=         "<vIPI>0</vIPI>"
    cXML +=         "<vPIS>" + LjConvType( aNFCeW02[12], 15, 2) + "</vPIS>"
    cXML +=         "<vCOFINS>" + LjConvType( aNFCeW02[13], 15, 2) + "</vCOFINS>"
    //cXML +=         "<vOutro>" + LjConvType( aNFCeW02[14], 15, 2) + "</vOutro>"
    //cXML +=         "<vNF>" + LjConvType( aNFCeW02[15], 15, 2) + "</vNF>"
   // If aNFCeW02[16] > 0
     //   cXML +=     "<vTotTrib>" + LjConvType( aNFCeW02[16], 15, 2) + "</vTotTrib>"
   // EndIf
    cXML +=     "</ICMSTot>"
    cXML += "</total>"

return cXML

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATxPag
Monta XML dados de Pagto	

@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	cXML              - String com parte do XML
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function LjSATxPag(aItensSat)                                                                               
	
Local	cXML					:= "" 										//Xml da venda
Local	nIndexSL4				:= 0  										//Posicionamento SL4
Local	nRecnoSL4				:= 0  										//Posicionamento SL4
Local 	aFormas					:= {{"R$","01"},{"CH","02"},{"CC","03"},{"CD","04"},{"CR","05"},{"VA","10"},{"VR","11"},{"VP","12"},{"VC","13"}} //Formas de pagamento
Local	aFormasPag				:= {} 										//Info formas de pagamento
Local	nX						:= 0  										//Contador        
Local	cFormaCod				:= "" 										//Código da forma de pagamento
Local	cSatAdmin				:= "" 										//administradora cartão SAT
Local 	nDescAcre				:= 0  										// Desconto / Acrescimo 
Local	nTotDesc				:= 0 										//total de desconto
Local	nNotFiscalFactor		:= 0 										//porcentagem da venda nao fiscal                  
Local	nFiscalFactor 			:= 0 										//porcentagem da venda fiscal
Local	nTotAcres				:= 0 										//valor total de acressimo
Local	lPOS 					:= STFIsPOS() //Pos?
Local	lFront					:= IIF( nModulo == 23 .AND. !lPOS,.T.,.F.)  // Front?
Local	lValid 					:= .F.
Local	nVlrForma				:= 0 										// Valor da forma de pagamento
Local	lMvLjTroco				:= SuperGetMV("MV_LJTROCO", ,.F.) 			// Verifica se utiliza troco nas diferentes formas de pagamento
Local	nMvLjTrDin				:= SuperGetMV("MV_LJTRDIN", , 0 ) 			// Determina se utiliza troco para diferentes formas de pagamento
Local	nPayFactor				:= 0										//Fator para pagamento
Local	nTotNaoFiscal			:= 0										//Valor total nao fiscal
Local	nPropFormas				:= 0										//Valor proporcional (fiscal) das formas 
Local	nPropRFormas			:= 0										//Valor proporcional (fiscal) das formas arredondadas
Local	nArredCentavo			:= 0										//Valor de centavos a arredondar
Local	cVlrForma				:= ""										//Valor da forma de pgto
Local	nValIPI					:= 0										//Valor do IPI
Local	nPosDin					:= 0  										//Guarda a posição da forma de pagamento em dinheiro
Local	nTotJuros				:= 0										//Juros
Local 	nDif					:= 0										//Diferença
local 	nFatorNaoFiscal			:= 0										//Fator não fiscal para ajuste de pagamento em dinheiro
Local	nFatorFiscal			:= 1 										//Fator fiscal para ajuste de pagamento em dinheiro
Default   aItensSat				:= {}   // Variavel para o acumulo de valores dos itens para verificar com o total da SL4

LjGrvLog( "SAT", "Monta total/pgto (dados do pagamento) **INICIO**" )
LjGrvLog( "SAT", "Valor parametro - MV_LJTROCO: ", lMvLjTroco)
LjGrvLog( "SAT", "Valor parametro - MV_LJTRDIN: ", nMvLjTrDin )

//Desconto na venda
If !Empty(SL1->L1_DESCONT) .AND. SL1->L1_DESCONT > 0
	nTotDesc := SL1->L1_DESCONT
EndIf	 		 

//Desconto financeiro
If lFront
	If !Empty(SL1->L1_DESCFIN) .And. SL1->L1_DESCFIN > 0 
		nTotDesc += SL1->L1_DESCFIN
	EndIf
EndIf

//Valor do IPI
nValIPI := SL1->L1_VALIPI
LjGrvLog("SAT", "Valor de IPI embutido:", nValIPI)

//Valor total dos itens da venda fiscal
LjGrvLog( "SAT", "Total Total dos itens da venda fiscal: ", aTotVenda[1]  )

//Valor total dos itens da venda nao fiscal
LjGrvLog( "SAT", "Total Total dos itens da venda nao fiscal: ", aTotVenda[2]  )
//Fator nao fiscal da venda
/*
Obs.: O fato de venda para descobrir a proporção do desconto é:
O valor do (desconto) deve ser multiplciado (*) pelo (valor bruto da venda fiscal) / (valor bruto das soma das vendas mistas).
*/
nTotNaoFiscal		:= aTotVenda[2]
nNotFiscalFactor	:= nTotNaoFiscal / (aTotVenda[1]+aTotVenda[2])
LjGrvLog( "SAT", "Fator nao fiscal da venda - nNotFiscalFactor: ", nNotFiscalFactor )

//Fator fiscal da venda                       
nFiscalFactor := ( 1 - nNotFiscalFactor )
LjGrvLog( "SAT", "Fator fiscal da venda - nFiscalFactor: ", nFiscalFactor )

//Total desconto fiscal
nTotDesc := nTotDesc * nFiscalFactor
LjGrvLog( "SAT", "Total desconto fiscal - nTotDesc : ", nTotDesc  )

//Fator para as formas de pagamento
/*Obs.: O fato de venda para as formas de pagamento é diferente do fator do desconto, ou seja, para este valor de fator de venda o calculo é:
nFatorPgto = (valor liquido da venda fiscal com desconto e sem frete) / (valor liquido da soma das vendas mistas com frete e desconto).
Obs.: So adiciona frete caso nao tenha nenhum item nao fiscal */
If nTotNaoFiscal == 0 
	//Total acrescimo
	nTotAcres := SL1->L1_FRETE + SL1->L1_DESPESA + SL1->L1_SEGURO
	LjGrvLog( "SAT", "Total acrescimo - nTotAcres: ", nTotAcres )
EndIf

//Cálculo do nPayFactor
If lPos .AND. SL1->L1_JUROS > 0		//Os juros são subtraídos dentro do nPayFactor. O divisor é: Valor Líquido (SL1->L1_VLRLIQ) menos o valor do totais não fiscais (nTotNaoFiscal)

	//Acréscimo financeiro
	If SL1->(ColumnPos("L1_VLRJUR"))
		nTotJuros +=  SL1->L1_VLRJUR
	Else
		nTotJuros += (SL1->L1_VLRLIQ * SL1->L1_JUROS) / 100
	EndIf
	
	//Nem sempre o valor dos juros não está totalmente correto, divergente de alguns centavos devido ao campo L1_JUROS ter somente duas casas decimais.
	nDif := ((aTotVenda[1] - nTotDesc - nTotJuros) + nValIPI + nTotAcres) - (SL1->L1_VLRLIQ-nTotNaoFiscal)
	If nDif <= 0.25 .AND. nTotJuros > nDif	//Estabeleci uma margem de 0.25 para deixar igual à soma da SL4, pois interfere no cálculo de troco do SAT.
		nTotJuros += nDif
	EndIf
	LjGrvLog( "SAT", "Total de Juros - nTotJuros: ", nTotJuros )
	nPayFactor := ((aTotVenda[1] - nTotDesc - nTotJuros) + nValIPI + nTotAcres) / (SL1->L1_VLRLIQ-nTotNaoFiscal)
	//Em seguida, deverá ser subtraído lá em baixo o nTotNaoFiscal em aFormasPag[nX][2] caso a forma for Outros. 

Else//Neste caso, os juros NÃO são subtraídos dentro do nPayFactor

	nPayFactor := ((aTotVenda[1] - nTotDesc) + nValIPI + nTotAcres) / SL1->L1_VLRLIQ
	//Acrescimo financeiro
	If !Empty(SL1->L1_JUROS) .And. SL1->L1_JUROS > 0
		If SL1->(ColumnPos("L1_VLRJUR"))
			nTotAcres +=  SL1->L1_VLRJUR
		Else
			nTotAcres += (SL1->L1_VLRLIQ * SL1->L1_JUROS) / 100
			LjGrvLog( "SAT", "Total de Acréscimos com Juros - nTotAcres: ", nTotAcres )
		EndIf
	EndIf

EndIf

LjGrvLog( "SAT", "Fator da venda fiscal para formas de pagamento - nPayFactor: ", nPayFactor )

If lPOS
	If nTotAcres > 0
		lValid := .T.
	EndIf
Else
	If !(SL1->L1_TPFRET == "0" .OR. SL1->L1_TPFRET == "S" .OR. Empty(SL1->L1_TPFRET)) .And. (nTotAcres > 0)
		lValid := .T.
	EndIf	
EndIf

//Se tiver desconto ou frete/seguro/despesas
If nTotDesc > 0 .OR. lValid 
	
	cXML	+= '<total>' //Grupo de Valores Totais do CF-e
	cXML	+= '<DescAcrEntr>' //Grupo de valores de entrada de Desconto/Acréscimo sobre Subtotal
	
	//Se existir desconto e acressimo junto
	If ( nTotDesc > 0 ) .And. !(SL1->L1_TPFRET == "0" .OR. SL1->L1_TPFRET == "S" .OR. Empty(SL1->L1_TPFRET))
		nDescAcre := nTotDesc - ( nTotAcres )
		//Se o desconto for maior que o acressimo entra como desconto
		If nDescAcre > 0
			cXML	+= '<vDescSubtot>' + LjconvType(nDescAcre,15,2) + '</vDescSubtot>' //Valor de Entrada de Desconto sobre Subtotal			  
		Else
			cXML	+= '<vAcresSubtot>' + LjconvType(nDescAcre*-1,15,2) +'</vAcresSubtot>' //Valor de Entrada de Acréscimo sobre Subtotal
		EndIf
		
	ElseIf nTotDesc > 0 //se existir apenas desconto
		cXML	+= '<vDescSubtot>' + LjconvType(nTotDesc,15,2) + '</vDescSubtot>' //Valor de Entrada de Desconto sobre Subtotal
	ElseIf nTotAcres > 0 
		cXML	+= '<vAcresSubtot>' + LjconvType(nTotAcres,15,2) +'</vAcresSubtot>' //Valor de Entrada de Acréscimo sobre Subtotal
	EndIf	
	
	cXML	+= '</DescAcrEntr>'
	
	If Len(aSATImp) > 0
		cXML	+= '<vCFeLei12741>' + LjconvType( aSATImp[1][2], 15, 2) + '</vCFeLei12741>'
		LjGrvLog( "SAT", "Total de Impostos - LjconvType( aSATImp[1][2], 15, 2): ", LjconvType( aSATImp[1][2], 15, 2) )
	EndIf
	
	cXML	+= '</total>'
ElseIf Len(aSATImp) > 0
	cXML	+= '<total>' //Grupo de Valores Totais do CF-e (declarações em valor)
	cXML	+= '<vCFeLei12741>' + LjconvType( aSATImp[1][2], 15, 2) + '</vCFeLei12741>'	
	LjGrvLog( "SAT", "Total de Impostos - LjconvType( aSATImp[1][2], 15, 2): ", LjconvType( aSATImp[1][2], 15, 2) )
	cXML	+= '</total>' 
Else
	LjGrvLog( "SAT", "Nao possui valores a serem preenchidos na tag total" )
	cXML	+= '<total/>' //Grupo de Valores Totais do CF-e (declarações em valor)
EndIf

nIndexSL4	:= SL4->( indexOrd() )
nRecnoSL4	:= SL4->( recno() )

//Verifica se houve utilização de NCC (05-Crédito Loja)
If SL1->L1_CREDITO > 0
	LjGrvLog( "SAT", "Utiliza NCC - SL1->L1_CREDITO: ", SL1->L1_CREDITO )
	aAdd( aFormasPag, {"05",SL1->L1_CREDITO, Nil} )
EndIf

//Se houve Retencao de PCC, o valor da venda sera maior que os pagamentos, pois o abatimento somente é feito financeiramente,
// por esse motivo é necessário incluir o valor abatido, pois senao os pagamentos nao baterao com o valor da venda.
If SL1->L1_ABTOPCC > 0
	aAdd( aFormasPag, {"99", SL1->L1_ABTOPCC, Nil} )
EndIf

SL4->( dbSetOrder( 1 ) )
If SL4->( dbSeek( xFilial( "SL4" ) + SL1->L1_NUM ) )
	     
	DO WHILE !SL4->( EOF() ) .and. SL4->L4_NUM == SL1->L1_NUM
		                                                   
		If SL4->L4_VALOR > 0 .AND. Empty( SL4->L4_ORIGEM )
			//Pesquisa codigo da forma de pagto, quando não encontra envia como Outros - 99
			If (nX := aScan(aFormas,{|x| Alltrim(x[1]) == Alltrim(SL4->L4_FORMA) })) > 0 
				cFormaCod := aFormas[nX][2]
			Else             
				cFormaCod := "99"
			EndIf
			
			LjGrvLog( "SAT", "Forma de pagamento - cFormaCod: ", cFormaCod )
			LjGrvLog( "SAT", "Valor da forma de pagamento - SL4->L4_VALOR: ", SL4->L4_VALOR )
			nVlrForma := SL4->L4_VALOR

			If lMvLjTroco .And. (lIsPos .Or. lFront) // Tratamento para o troco para TotvsPdv
				nVlrForma := nVlrForma + IIf(nMvLjTrDin == 0,0,SL4->L4_TROCO)
			EndIf

			//Verifica se Forma de Pagto ja foi adicionada no Array e soma
			If (nX := aScan(aFormasPag,{|x| Alltrim(x[1]) == Alltrim(cFormaCod) })) > 0		
				aFormasPag[nX][2] += nVlrForma
			Else
				aAdd( aFormasPag, {cFormaCod, nVlrForma, SL4->L4_ADMINIS} )	
			EndIf
			
			//Tratamento para diferença de centavos
			nPropFormas += nVlrForma * nPayFactor
			nPropRFormas += Round(nVlrForma * nPayFactor,2)
			If Alltrim(SL4->L4_FORMA) == "R$"
				If nX > 0
					nPosDin := nX
				Else
					nPosDin := Len(aFormasPag)
				EndIf
			EndIf
		EndIf
			
		SL4->( dbSkip() )
		
	ENDDO

	// Função para verificar se o total dos itens calculados no SAT eh divergente do valor do Total.
	LJSATDirv(aItensSat,aFormasPag,nTotDesc)	
	
ENDIF

SL4->( dbSetOrder( nIndexSL4 ) )
SL4->( dbGoTo( nRecnoSL4 ) )

cXML	+= '<pgto>' 
LjGrvLog( "SAT", "Quantidade de formas de pagamento - Len(aFormasPag): ", Len(aFormasPag) )

//Se TotvsPDV e Outros, eu desconto o valor do não-fiscal. Exemplo: Multinegociação com Garantia Estendida ou Serviços Financeiros
If lIsPos .AND. (nTotNaoFiscal > 0) .AND. (nX := aScan(aFormasPag,{|x| Alltrim(x[1]) == "99" })) > 0 .AND. nPosDin > 0 //Somente PDV e não-fiscal satisfaz a condição.
	//Rateio para pagamento em dinheiro
	nFatorNaoFiscal 		:= nTotNaoFiscal / (SL1->L1_VLRLIQ + nTotJuros)
	nFatorFiscal 			:= 1 - nFatorNaoFiscal
	aFormasPag[nX][2]		:= Round((aFormasPag[nX][2] + (aFormasPag[nPosDin][2] * nFatorNaoFiscal )) - nTotNaoFiscal,2)
	aFormasPag[nPosDin][2] 	:= Round(aFormasPag[nPosDin][2]  * nFatorFiscal,2)
EndIf

//tratamento para arredondamento da forma de pagamento dinheiro
If Round(nPropFormas,2) <> nPropRFormas	
	If nPosDin > 0
		nArredCentavo := Round(nPropFormas,2) - nPropRFormas 
	Endif
	LjGrvLog( "SAT", "Pagamento com valores diferentes", nArredCentavo )
EndIf

For nX	:= 1 To Len(aFormasPag)
	
	cVlrForma := LjconvType( aFormasPag[nX][2] * nPayFactor, 15, 2 )

	If nPosDin == nX .And. nArredCentavo > 0
		cVlrForma := LjconvType( (aFormasPag[nX][2] * nPayFactor ) + nArredCentavo , 15, 2 )	
	EndIf

	cXML	+= '<MP>'
	cXML	+= '<cMP>' + aFormasPag[nX][1] + '</cMP>' //Código do Meio de Pagamento 
	LjGrvLog( "SAT", "Meio de Pagamento - aFormasPag[nX][1]: ", aFormasPag[nX][1] )
	
	cXML	+= '<vMP>' + cVlrForma + '</vMP>' //Valor do Meio de Pagamento	
	LjGrvLog( "SAT", "Valor do Pagamento - cVlrForma: ", cVlrForma )
	
	If !Empty(aFormasPag[nX][3])
		cSatAdmin := LjGetAESAT(Left(aFormasPag[nX][3], TamSx3("AE_COD")[1]))
		LjGrvLog( "SAT", "Administradora cartao credito/debito - cSatAdmin: ", cSatAdmin )
		If !Empty(cSatAdmin)
			cXML	+= '<cAdmC>'+ cSatAdmin +'</cAdmC>' //aFormasPag[nX][3] //Credenciadora de cartão de débito ou crédito ( Exemplos: 001, 002, 003 )
		EndIf	
	EndIf
	cXML	+= '</MP>'
	
Next nX		

cXML	+= '</pgto>'
LjGrvLog( "SAT", "Monta total/pgto (dados do pagamento) **FIM**" )

Return cXML

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  LjconvType  ºAutor ³Vendas Cliente      º Data ³  16/04/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Converte Tipo Numerico/Data/String para padrao esperado no º±±
±±º            XML                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpC1 - String com parte do XML                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Venda Assistida                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjconvType( xValor, nTam, nDec )

Local cNovo     := ""
Local lLojxFunB := ExistFunc("LjDataConv")

DEFAULT nDec    := 0

do case
    case valType( xValor ) == "N"
        cNovo   := allTrim( str( xValor, nTam, nDec ) )
    case valType( xValor ) == "D"
        If lLojxFunB
            cNovo := LjDataConv( xValor, "YYYYMMDD" )
        Else
            cNovo := FsDateConv( xValor, "YYYYMMDD" )
        EndIf
        cNovo   := subStr( cNovo, 1, 4 ) + "-" + subStr( cNovo, 5, 2 ) + "-" + subStr( cNovo, 7 )
    case valType( xValor ) == "C"
        if nTam == nil
            xValor  := allTrim( xValor )
        endif
        default nTam    := 60
        cNovo   := allTrim( enCodeUtf8( noAcento( subStr( xValor, 1, nTam ) ) ) )
endcase

Return cNovo

//-------------------------------------------------------------------
/*/{Protheus.doc} LojSATImprimir
Function para impressao Extrato SAT 

@param   	
@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LojSATImprimir( cXML, cXMLEnv, cSerie, cDocSat, cSerieSat, lReimp, aSATDoc ) 

Local cTexto 			:= "" 	//Texto
Local oExtratoSAT   	:= Nil //Obj do xml de retorno do sat
Local oExtSATEnv   	:= Nil //Obj do xml de envio do sat
Local nTotalBruto 	:= 0	// Valor unitario total dos itens
Local nTotal 			:= 0	// Total geral
Local cCGC				:= ""	//CPF ou CNPJ para ser informado no QRCODE
Local lLj7085			:= ExistBlock("LJ7085")          //indica se o ponto de entrada está compilado
Local lRet				:= .F.	//Retorno
Local lMVLJCOND		:= SuperGetMV("MV_LJCONDE",,.F.)	//Define se utilizar condensado ou não
Local lPOS				:= STFIsPOS() //Pos?
Local lParse			:= .F. //Se efetuou o parse do xml de retorno do equipamento SAT

Default cXML 			:= ""
Default cXMLEnv 		:= ""
Default cDocSat 		:= ""
Default cSerieSat		:= ""
Default cSerie		:= ""
Default lReimp		:= .F.
Default aSATDoc		:= {}

nLarCup := IIF(lPOS,STFGetStation("LARGCOL"),LJGetStation("LARGCOL"))	//largura do cupom

LjGrvLog( "SAT", "Rotina de impressao do comprovante SAT - ID_INICIO" )
LjGrvLog( "SAT", "Largura do cupom - nLarCup: ", nLarCup )
LjGrvLog( "SAT", "Parametro - MV_LJCONDE: ", lMVLJCOND )
LjGrvLog( "SAT", "Ponto de Entrada - LJ7085: ", lLj7085 )

//Caso o usuário não informe no cadastro de estação a largura do cupom ou edite pelo APSDU uma largura inválida
If nLarCup <= 0
	nLarCup := 47
EndIf

//tratamento para impressão na condensado
If lMVLJCOND
	cCondIni 	:= TAG_CONDEN_INI
	cCondFim 	:= TAG_CONDEN_FIM
EndIf

If !Empty(cXML)
	oExtratoSAT := TXMLManager():New()
	//executa o PARSE na string XML de retorno
	lRet := oExtratoSAT:Parse( cXML )
	LjGrvLog("SAT","Efetuou o Parse do XML retornado do equipamento - lRet", lRet)
	If !lRet
		LjGrvLog( "SAT", "Objeto oExtratoSAT não alimentado pelo Parse", oExtratoSAT )
		If !Empty( oExtratoSAT:Error() )
			LjGrvLog( "SAT", "ERRO AO EXECUTAR O METODO PARSE: ", oExtratoSAT:Error() )
		ElseIf !Empty( oExtratoSAT:Warning() )
			LjGrvLog( "SAT", "AVISO AO EXECUTAR O METODO PARSE: ", oExtratoSAT:Warning() )
		EndIf
		//executa o PARSE na string XML de envio
		oExtSATEnv := TXMLManager():New()
		lRet := oExtSATEnv:Parse( cXMLEnv )
	Else
		lParse := lRet	
	EndIf 	
EndIf
	
//Validacao se nao houver informacoes suficientes para imprimir mesmo com o xml de envio
If ( !lParse .And. Len(aSATDoc) == 0 ) .And. !lReimp
	LjGrvLog("SAT","Venda nao podera ser impressa pois nao possui todas informacoes necessarias")
	lRet := .F.
EndIf 

If lRet 
	//Cabeçalho
	cTexto += LjSATHead(oExtratoSAT,oExtSATEnv,lParse,@cCGC,@cDocSat,lReimp)
	//Item
	cTexto += LjSATItem(oExtratoSAT,oExtSATEnv,lParse,@nTotalBruto,@nTotal)
	//Pagamento
	cTexto += LjSATPag(oExtratoSAT,oExtSATEnv,lParse,nTotal)
	//Observações do Contribuinte
	cTexto += LjSATObsCont()
	//Rodapé
	cTexto += LjSATFooter(oExtratoSAT,oExtSATEnv,lParse,cCGC,nTotal,aSATDoc,@cSerieSat, lReimp)
	//Impressão
	LjSATEnvImp(cTexto,nTotalBruto,lReimp)
EndIf	

LjGrvLog( "SAT", "Rotina de impressao do comprovante SAT - ID_FIM" )
Return        

//-------------------------------------------------------------------
/*/{Protheus.doc} LJCancelCupSat
Envia comando de Cancelamento da ultima venda SAT

@param      
@author     Varejo
@version    P11.8
@since      13/04/2015
@return     
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJCancelCupSat(cChave, cXML, cSerie, lRollBack, cNFisCanc) 

Local cPass 		:= "" // código de ativação do SAT
Local cSitua		:= ""
Local lRet  		:= .F.
Local lPOS			:= STFIsPOS() //Pos? 
Local aRet			:= {} //Retorno Sat
Local lLjRmvChEs	:= ExistFunc("LjRmvChEs") //Retira os caracteres especiais pois a função DecodeUTF8 nao suporta e da erro.
Local lReimp		:= .F.
Local lShowMsg		:= .T.
Local aRetSitC		:= {}

Default cXML 		:= "" // XML de cancelamento
Default cChave 		:= "" // Chave SAT
Default cSerie 		:= "" // Chave SAT
Default lRollBack 	:= .F. 
Default cNFisCanc 	:= "" 

aRetSitC:= LjSaTraCtr(LjSaCtrCnc(.F.,.F.,.T.,.F.,""))
cSitua := aRetSitC[1]
//Confere se é igual pra prosseguir com o cancelamento, caso nova venda e arquivo ainda exista
If cSitua $ "C2|C3|C4" .And. (aRetSitC[2]+aRetSitC[3]+aRetSitC[4] == SL1->(L1_FILIAL + L1_PDV + L1_DOC))
 	If cSitua $ "C4"
 		lReimp := .T.
 	EndIf
 	lShowMsg:= .F.
	aRet	:= GetConsNS()
	LjGrvLog("SAT" , "Restaura o cancelamento de venda", aRet)	
Else
	LjSaCtrCnc(.F.,.T.,.F.,.F.,"") //Apaga o arquivo de sinal de cancelamento caso exista
	LjSaCtrCnc(.T.,.T.,,.T.,"C1") //Inicio do processo de cancelamento do SAT

	If lPOS
		cPass	:= STFGetStation("CODSAT",,.F.) 
	Else
		cPass	:= IIF(LJGetStation("CODSAT",.F.) == Nil,"",LJGetStation("CODSAT",.F.))
	Endif
	
	LjGrvLog( "SAT", "Envia comando de cancelamento para o equipamento" )
	aRet := LJSATComando({"12","CancelarUltimaVenda",LJSATnSessao(),cPass, cChave, cXML})
EndIf

//Caso o retorno do SAT seja OK
If Len(aRet) > 2 .And. Val(aRet[2]) == 7000
	LjSaCtrCnc(.F.,.F.,,.T.,"C2") //SAT Cancelado no equipamento
	
	If lShowMsg
		If (Type("lExcAuto") <> "L" .OR. !lExcAuto) .And. !lRollBack 
			
			If lPOS
				STFMessage("SAT", "STOP", "SAT - Cancelado com sucesso" )
	   			STFShowMessage( "SAT")			
			Else
				MsgAlert("SAT - Cancelado com sucesso" ) //"SAT - Cancelado com sucesso"
			EndIf	
			
		Else	
			Conout("SAT - Cancelado com sucesso" ) //"SAT - Cancelado com sucesso"
		EndIf
	EndIf
	
	LjGrvLog( "SAT", "SAT Cancelado com sucesso" )

	LjSaCtrCnc(.F.,.F.,,.T.,"C3") //Inicio impressão do comprovante de cancelamento
	
	// Se conseguiu cancelar o SAT efetua a impressão do comprovante
	If Len(aRet) > 4 .And. Len(aRet[5]) > 100 
		LJImpCanSat(Decode64(aRet[5]), cXML, cSerie, @cNFisCanc,lReimp) // Imprime extrato de cancelamento
	Else
		LJImpCanSat(Decode64(aRet[4]), cXML, cSerie, @cNFisCanc,lReimp) // Imprime extrato de cancelamento
	EndIf	
	lRet := .T.
	
Else

	If Len(aRet) == 1
 
		If lLjRmvChEs
			aRet[1] := LjRmvChEs(aRet[1])
		EndIf

		LjGrvLogSAT(;
			cSerie,;
			/*numero da venda*/,;
			/*chave da venda*/,;
		 	cXML,;
		 	/*xml retorno*/,;
		 	"CANCEL",;
		 	"ERRO",;
		 	DecodeUTF8(aRet[1]);
		)
	ElseIf Len(aRet) > 3
		
		If lLjRmvChEs
			aRet[4] := LjRmvChEs(aRet[4])
		EndIf

		//Log SAT
		LjGrvLogSAT(;
			cSerie,;
			/*numero da venda*/,;
			/*chave da venda*/,;
		 	cXML,;
		 	/*xml retorno*/,;
		 	"CANCEL",;
		 	"ERRO",;
		 	aRet[2] + "-" + aRet[3] + "-"+ DecodeUTF8(aRet[4]);
		)
		
		LjGrvLog( "SAT", "Erro no cancelamento SAT" )
	    /*
	    	aRet[2] - Codigo do erro
	    	aRet[4] - Descrição
	    */
	   If lPOS
			STFMessage("SAT", "POPUP", "Erro no cancelamento SAT: " + aRet[2] + "-" + aRet[3] + "-" + DecodeUTF8(aRet[4]) )
			STFShowMessage( "SAT")
	   Else
	   		If lRollBack
	    		Conout("Erro no cancelamento SAT: " + aRet[2] + "-" + aRet[3] + "-" + DecodeUTF8(aRet[4]))
	    	Else	
	    		MsgAlert("Erro no cancelamento SAT: " + aRet[2] + "-" + aRet[3] + "-" + DecodeUTF8(aRet[4]))
	    	EndIf	
		EndIf
	EndIf	
	     
   lRet := .F.
   
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LJSatxCanc
Gera o XML de cancelamento da ultima venda

@param      
@author     Varejo
@version    P11.8
@since      13/04/2015
@return     
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJSatxCanc(lRollBack,cNFisCanc,aInfo, lRecovery)

Local cChave	:= ""   // Chave 
Local cXML      := ""   // Xml
Local lRet      := .F. 	// retorno do cancelamento
Local cCGC		:= ""
Local cSerie  	:= ""
Local lPOS 		:= STFIsPOS() //Pos?
Local cCaixa	:= "" // numero do caixa
Local cMVVerSat	:= SuperGetMv("MV_VERSAT",,'0.07') //Versão do layout do arquivo de dados do AC(Aplicativo Comercial)

Default lRollBack	:= .F.
Default cNFisCanc	:= ""
Default aInfo		:= {}
Default lRecovery	:= .F. //Se for recuperação de venda

LjGrvLog( "SAT", "Rotina de Cancelamento do comprovante SAT **INICIO**" )

cChave  := "CFe" + SL1->L1_KEYNFCE
cCGC	:= SL1->L1_CGCCLI
cSerie	:= SL1->L1_SERIE

//recovery totvs pdv
If Len(aInfo) > 0
	cChave := "CFe" + aInfo[1]
	If Len(aInfo) > 2
		cCGC	:= aInfo[2]
		cCaixa	:= aInfo[3]
	Else	
		cCaixa	:= aInfo[2]
	EndIf
	If lPOS .And. !lRecovery
		cSerie	:= STDLastSat("L1_SERIE")
	EndIf
EndIf

cXML  += "<?xml version='1.0' encoding='UTF-8'?>"
cXML  += '<CFeCanc>'
cXML  += "<infCFe chCanc='" + AllTrim(cChave) + "'>"
cXML  += '<ide>'

If !Empty(SuperGetMV("MV_SATTEST",,""))
	If cFabSat = NIL
		If lIsPos = NIL
			lIsPos := STFIsPOS()
		EndIf
		If !lIsPos
			cFabSat := LjGetStation("FABSAT")
		Else	
			cFabSat := STFGetStation("FABSAT")
		EndIf
	EndIf

	If Upper(cFabSat) <> "EMULADOR"
		cXML  += '<CNPJ>16716114000172</CNPJ>'
		cXML  += '<signAC>SGR-SAT SISTEMA DE GESTAO E RETAGUARDA DO SAT</signAC>'
	Else
		cXML	+= "<CNPJ>11111111111111</CNPJ>" //CNPJ Software House
		cXML	+= "<signAC>"+Replicate("1", 344) +"</signAC>" //Assinatura de (CNPJ Software House + CNPJ Emitente) que gerou o CF-e		
	EndIf
Else
	cXML  += '<CNPJ>53113791000122</CNPJ>'
	cXML	+= "<signAC>" + IIF(ExistFunc("LjGetChSat"),LjGetChSat(),"") + "</signAC>" //Assinatura de (CNPJ Software House + CNPJ Emitente) que gerou o CF-e
EndIf

If Empty(AllTrim(SL1->L1_PDV))
	cCaixa := AllTrim(LJGetStation("PDV"))
Else
	cCaixa := AllTrim(SL1->L1_PDV)
EndIf

cXML  += '<numeroCaixa>'+ cCaixa +'</numeroCaixa>'

cXML  += '</ide>'
cXML  += '<emit></emit>'

//----------------------------------------------------------------------------------
// Tratamento para não enviar o CPF no Cancelamento a partir da versão 0.07. Pois 
// a partir desta versão a responsabilidade do preencimento do CPF é do aparelho 
// SAT, caso for enviado o CPF no cancelamento ocorrerá Rejeição.
//----------------------------------------------------------------------------------
If cMVVerSat < '0.07' .And. !Empty(SL1->L1_CGCCLI) .And. LjVldCGC(AllTrim(SL1->L1_CGCCLI))
	If Len(AllTrim(SL1->L1_CGCCLI)) < 14
		cXML  += '<dest><CPF>'+ AllTrim(SL1->L1_CGCCLI) +'</CPF></dest>'
	Else	
		cXML  += '<dest><CNPJ>'+ AllTrim(SL1->L1_CGCCLI) +'</CNPJ></dest>'
	EndIf	
Else
	cXML  += '<dest></dest>'
EndIf	
cXML  += '<total />'
cXML  += '</infCFe>'
cXML  += '</CFeCanc>'

lRet := LJCancelCupSat(cChave, cXML, cSerie, lRollBack, @cNFisCanc) // Envia comando de cancelamento para o equipamento SAT.

LjGrvLog( "SAT", "Rotina de Cancelamento do comprovante SAT **FIM**" )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LJImpCanSat
Imprime o Extrato de Cancelamento do SAT

@param      
@author     Varejo
@version    P11.8
@since      14/04/2015
@return     Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJImpCanSat(cXML, cXMLEnv, cSerie, cNFisCanc, lReimp)

Local cHora 	:= ""
Local cData 	:= "" 															//data
Local oCanSAT 	:= Nil															//Objeto do cancelamento do SAT
Local cTexto  	:= "" 															// Aramzena o texto que será impresso
Local cLinha  	:= "" 															// Linha
Local lPOS 		:= STFIsPOS() 						//Pos?
Local cCGC		:= "" 															// CPF / CNPJ
Local nLarCup	:= IIF(lPOS,STFGetStation("LARGCOL"),FTVDGetStation("LARGCOL"))	//largura do cupom
Local cCondIni	:= ""															//tag abertura para texto condensado 
Local cCondFim	:= ""															//tag fechamento para texto condensado
Local cModelo	:= IIF(lPOS,STFGetStation("IMPFISC"),FTVDGetStation("IMPFISC"))
Local lMVLJCOND	:= SuperGetMV("MV_LJCONDE",,.F.)								//Define se utilizar condensado ou não
Local lRet		:= .F.
Local nRetImp	:= -1
Local cMsgApp	:= LjSatMgApp()													// Mensagem com o nome do aplicativo leitor do documento fiscal para SP

Default cXML 		:= "" // XML do cancelamento
Default cXMLEnv 	:= "" // XML enviado para o cancelamento
Default cSerie 		:= "" // Serie
Default cNFisCanc	:= "" // nota de cancelamento sat
Default lReimp		:= .F.// reimpressao

LjGrvLog( "SAT", "Rotina de impressao do cancelamdo SAT **INICIO**" )

//tratamento para impressão condensado
If lMVLJCOND
	cCondIni 	:= TAG_CONDEN_INI
	cCondFim 	:= TAG_CONDEN_FIM
EndIf

cLinha := Replicate("-",nLarCup) + Chr(10)

If !Empty(cXML)
	//instancia um objeto da classe TXML Manager
	oCanSAT := TXMLManager():New()
	
	//executa o PARSE na string XML
	lRet := oCanSAT:Parse( cXML )
	LjGrvLog( "SAT", "Efetua o Parse no XML retornado do equipamento - lRet: ", lRet )
	
	If !lRet
		If !Empty( oCanSAT:Error() )
			LjGrvLog( "SAT", "ERRO AO EXECUTAR O METODO PARSE: ", oCanSAT:Error() )
		ElseIf !Empty( oCanSAT:Warning() )
			LjGrvLog( "SAT", "AVISO AO EXECUTAR O METODO PARSE: ", oCanSAT:Warning() )
		EndIf
	EndIf 	
	
EndIf

If lRet .And. oCanSAT <> Nil

	LjGrvLog("SAT","Inicio da montagem de estrutura do comprovante para impressao")
	
	cHora := SUBSTR(OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/ide/hEmi" ),1,2) + ":" +  SUBSTR(OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/ide/hEmi" ), 3, 2)
	cData := SUBSTR(OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/ide/dEmi" ), 7, 8) +"/"+ SUBSTR(OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/ide/dEmi" ), 5,2) + "/" + SUBSTR(OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/ide/dEmi" ), 3,2)
	
	If !lReimp
		LjGrvLog("SAT","Grava na MH2")
		//Log SAT
		LjGrvLogSAT(;
						cSerie,;
						OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/ide/nCFe" ),;
						SUBSTR(OCANSAT:XPathGetAtt( "/CFeCanc/infCFe", "Id" ),4),;
					 	cXMLEnv,;
					 	cXML,;
					 	"CANCEL",;
					 	"SUCESSO";
					)
		LjSaCtrCnc(.F.,.F.,,.T.,"C4")
	EndIf
	
	//Cabeçalho
	cTexto += cCondIni + PADC(OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/emit/xNome" ), nLarCup) + cCondFim + Chr(10) //Nome do estabelecimento
	
	//Endereço
	cTexto += cCondIni + PADC(OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/emit/enderEmit/xLgr" ) + ", "; 			//Logradouro 
			+ OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/emit/enderEmit/nro" ) + " - "	;							//Número 
			+ OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/emit/enderEmit/xBairro" ), nLarCup) + cCondFim + Chr(10) 	//Municipio 	
			
	//Município,UF,CEP
	cTexto += cCondIni + PADC(OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/emit/enderEmit/xMun" ) + " - "	; //Municipio 
			+ SM0->M0_ESTCOB + " - "	;	//UF 
			+ "CEP:" + OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/emit/enderEmit/CEP" ), nLarCup) + cCondFim + Chr(10)	//CEP			

	//CNPJ, IE e IM do estabelecimento
	cTexto += cCondIni + PADC("CNPJ:" + OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/emit/CNPJ" ) + Space(1);
			+ "IE:" + OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/emit/IE" ) + Space(1);
			+ "IM:" + OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/emit/IM" ), nLarCup) + cCondFim + Chr(10)	
	
	cTexto += cCondIni + cLinha + cCondFim
	
	//Corpo
	cTexto += cCondIni + TAG_NEGRITO_INI + PADC("Extrato No." + OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/ide/nCFe" ), nLarCup) + TAG_NEGRITO_FIM + cCondFim + Chr(10) //Número da venda
	cNFisCanc := OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/ide/nCFe" )
	
	cTexto += cCondIni + TAG_NEGRITO_INI + PADC("CUPOM FISCAL ELETRONICO - SAT", nLarCup) + TAG_NEGRITO_FIM + cCondFim + Chr(10) //mensagem obrigatória
	cTexto += cCondIni + TAG_NEGRITO_INI + PADC("CANCELAMENTO", nLarCup) + TAG_NEGRITO_FIM + cCondFim + Chr(10) //mensagem obrigatória
	
	cTexto += cCondIni + cLinha + cCondFim
	 
	cTexto += cCondIni + TAG_NEGRITO_INI + PADR("DADOS DO CUPOM FISCAL ELETRONICO CANCELADO", nLarCup) + TAG_NEGRITO_FIM + cCondFim + Chr(10) //mensagem obrigatoria
	
	//Valida se foi informado o CPF ou CNPJ para venda
	If OCANSAT:XPathHasNode( "/CFeCanc/infCFe/dest" )
	 	//CPF
		If OCANSAT:XPathHasNode( "/CFeCanc/infCFe/dest/CPF" )
			cTexto += cCondIni + PADR("CPF/CNPJ do Consumidor: " + OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/dest/CPF" ), nLarCup) + cCondFim +  Chr(10) 
			cCGC := OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/dest/CPF" )
		//CNPJ	
		ElseIf OCANSAT:XPathHasNode( "/CFeCanc/infCFe/dest/CNPJ" )
			cTexto += cCondIni + PADR("CPF/CNPJ do Consumidor: " + OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/dest/CNPJ" ), nLarCup) + cCondFim +  Chr(10)
			cCGC := OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/dest/CNPJ" )
		Else
		//Default
			cTexto += cCondIni + PADR("CPF/CNPJ do Consumidor: Nao identificado", nLarCup) + cCondFim +  Chr(10)
		EndIf
	EndIf	
	
	cTexto += cCondIni + TAG_NEGRITO_INI + PADR("TOTAL:" + OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/total/vCFe" ), nLarCup) + TAG_NEGRITO_FIM + cCondFim + Chr(10) + Chr(10)  //total
	
	cTexto += cCondIni + PADC("SAT No. " + OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/ide/nserieSAT" ), nLarCup) + cCondFim + Chr(10) //numero de serie do SAT
	
	cTexto += cCondIni + PADC(cData + "  -  "  + cHora, nLarCup) + cCondFim + Chr(10) //Data venda 
	
	//Codigo de Barras
	cTexto += cCondIni + TAG_NEGRITO_INI + PADC(SUBSTR(OCANSAT:XPathGetAtt( "/CFeCanc/infCFe", "Id" ),4), nLarCup) + TAG_NEGRITO_FIM + cCondFim + CHR(10) //ID venda
	cTexto += TAG_CENTER_INI + TAG_COD128_INI + ALLTRIM(SUBSTR(OCANSAT:XPathGetAtt( "/CFeCanc/infCFe", "Id" ),4,22)) + TAG_COD128_FIM + TAG_CENTER_FIM + Chr(10) 
	cTexto += TAG_CENTER_INI + TAG_COD128_INI + ALLTRIM(SUBSTR(OCANSAT:XPathGetAtt( "/CFeCanc/infCFe", "Id" ),26,44)) + TAG_COD128_FIM + TAG_CENTER_FIM + Chr(10)	
	 
	//QrCode
	//chaveConsulta|timeStamp|valorTotal|CPFCNPJValue|assinaturaQRCODE
	cKeyQrCode := SUBSTR(OCANSAT:XPathGetAtt( "/CFeCanc/infCFe", "Id" ),4) + "|" // Chave Consulta
	cKeyQrCode += OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/ide/dEmi" ) + OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/ide/hEmi" ) + "|" // Data e Hora
	cKeyQrCode += OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/total/vCFe" ) + "|" // Valor Total do CFe-SAT
	cKeyQrCode += IIF(!Empty(cCGC),cCGC,"") + "|" // CNPJ adquirente (se existir) (sem pontuações)
	cKeyQrCode += OCANSAT:XPathGetNodeValue( "/CFeCanc/infCFe/ide/assinaturaQRCODE" ) // AssinaturaQRCODE	

	If 'DARUMA' $ cModelo
		cTexto += Chr(10) 
		cTexto += TAG_CENTER_INI + TAG_QRCODE_INI + cKeyQrCode + "<lmodulo>4</lmodulo>" + TAG_QRCODE_FIM + TAG_CENTER_FIM //QRCODE
		cTexto += Chr(10) + TAG_CENTER_INI + cCondIni + TAG_NEGRITO_INI + cMsgApp + TAG_NEGRITO_FIM + cCondFim + TAG_CENTER_FIM
		cTexto += Chr(10) + Chr(10) + Chr(10) 
	Else	
		cTexto += TAG_CENTER_INI + TAG_QRCODE_INI + cKeyQrCode + TAG_QRCODE_FIM + TAG_CENTER_FIM + Chr(10) //QRCODE
		cTexto += TAG_CENTER_INI + cCondIni + TAG_NEGRITO_INI + cMsgApp + TAG_NEGRITO_FIM + cCondFim + TAG_CENTER_FIM
	EndIf		
	
	//Imprime 
	LjGrvLog("SAT","Envia comando para impressora imprimir comprovante de cancelamento")
	If lPos
		STWPrintTextNotFiscal(cTexto)
		cTexto := TAG_GUIL_INI+TAG_GUIL_FIM
		STWPrintTextNotFiscal(cTexto)
	Else
		If ExistFunc("LjAskSat")
			//Tratamento paliativo para impressora Bematech, ate a solucao de problema de comunicacao por parte da BEMATECH
			nRetImp := 999
			While nRetImp <> 0 .And. LjAskSat(nRetImp)
				nRetImp := INFTexto(cTexto)  //Envia comando para a Impressora
			End
		Else
			INFTexto(cTexto)  //Envia comando para a Impressora
		EndIf
		If nRetImp == 0
			cTexto := TAG_GUIL_INI+TAG_GUIL_FIM
			INFTexto(cTexto)
		EndIf
	EndIf
	
	LjSaCtrCnc(.F.,.F.,,.T.,"C5")
Else
	LjGrvLog( "SAT", "Objeto oCanSAT não alimentado", oCanSAT )
EndIf	
LjGrvLog( "SAT", "Rotina de impressao do cancelamdo SAT **FIM**" )
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} LJSatReImp
Imprime a venda novamente

@param      
@author     Varejo
@version    P11.8
@since      06/07/2015
@return     
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJSatReImp(cDoc , cSerie)

Local cChave	:= ""
Local lReimp	:= .T.
Local lPOS 		:= STFIsPOS() //Pos?
Local nFatorP	:= 1 // Fator de reserva para venda do tipo pedido
Local aRetImp	:= {}
Local aArea		:= {}			// Armazena Area corrente

Default cDoc 		:= ""
Default cSerie 	:= ""

LjGrvLog( "SAT", "Rotina de Reimpressao **INICIO**" )

aArea := SL1->(GetArea())

DbSelectArea("MH2")

If ValType(cDoc) == "C" .And. ValType(cSerie) == "C" .And. !Empty(cDoc) .And. !Empty(cSerie)
	cChave := cSerie + cDoc 
	MH2->( DbSetOrder(3) ) 
	//Força posicionamento na SL1
	SL1->(DbSetOrder(2)) //"L1_FILIAL+L1_SERIE+L1_DOC+L1_PDV"
	SL1->( DbSeek(xFilial("SL1") + cChave) )	
Else
	cChave := SL1->L1_KEYNFCE
	
	If lPOS
		cChave := STDCSLastSale("L1_KEYNFCE")
	EndIf	
	MH2->( DbSetOrder(2) )
EndIf

If !Empty(SL1->L1_KEYNFCE) .And. MH2->( DbSeek(xFilial("MH2") + cChave) )
	
	If AllTrim(MH2->MH2_TIPO) == "VENDA"
		LojSATImprimir(MH2->MH2_XMLRET, MH2->MH2_XMLENV, , , ,lReimp)
	Else	
		LJImpCanSat(MH2->MH2_XMLRET, MH2->MH2_XMLENV, , , lReimp)
	EndIf	
	
	If lPOS
		STFMessage(ProcName(),"STOP", "SAT - Reimpressão executada com sucesso!" ) //"SAT - Transmitido com sucesso"
		STFShowMessage(ProcName())	
	Else
		MsgAlert("Reimpressão executada com sucesso!")
	EndIf
	
	LjGrvLog( "SAT", "Reimpressao executada com sucesso" )

ElseIf !Empty(SL1->L1_DOCPED)
	// Reimpressão do cupom não fiscal (Pedido)
	/* Foi adicionado na reimpressão do cupom SAT a reimpressão do cupom SCRPED em caso de venda Mista.
	Necessário pois caso haja perda de comunicação com a impressora será necessário imprimir os comprovantes.*/
	aRetImp := Lj7ImpCNF(,nFatorP,,,,,,,,,,,,,,lReimp)
	If aRetImp[1]
		MsgAlert("Reimpressão do pedido executada com sucesso!")
		LjGrvLog( "SAT", "Reimpressao do SCRPED executada com sucesso" )
	Else
		MsgAlert("Problemas na reimpressão do pedido. Verifique!")
		LjGrvLog( "SAT", "Problemas na reimpressão do SCRPED" )
	EndIf
Else
	If lPOS
		STFMessage(ProcName(),"STOP", "SAT - Não foi possível realizar a reimpressão!" ) //"SAT - Transmitido com sucesso"
		STFShowMessage(ProcName())	
	Else
		MsgAlert("Não foi possível realizar a reimpressão. Verifique se a venda é uma venda referente ao SAT.")
	EndIf
	
	LjGrvLog( "SAT", "Nao foi possivel realizar a reimpressao" )
EndIf

RestArea(aArea)

LjGrvLog( "SAT", "Rotina de Reimpressao **FIM**" )

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} LjUseSat
Valida se esta usando o SAT 

@author  	Varejo
@version 	P11.8
@since   	17/02/2014
@return  	lUseSAT		
@sample
/*/
//-------------------------------------------------------------------
Function LjUseSat()
Local lJob	:= IsBlind()

/*  Verifico se estou em Job pois existem casos que temos
	NFC-e e SAT na mesma retaguarda e no processo do gravabatch
	a estação não é setada todas as vezes, tratando todas as vendas
	igualmente. */
If lUseSAT == Nil
	If lJob
		lUseSAT := !Empty(AllTrim(SL1->L1_SERSAT))
	Else
		If LjAnalisaLeg(70)[1]
			If STFIsPOS()
				lUseSAT	:= STFGetStation("USESAT")
			Else
				lUseSAT := IIF(LJGetStation("USESAT") == Nil .OR. !LJGetStation("USESAT"),.F.,.T.)
			EndIf
		Else
			lUseSAT := .F.	
		Endif
	EndIf
Endif
		
Return lUseSAT

//-------------------------------------------------------------------
/*/{Protheus.doc} LjGetAESAT
Retorna administradora referente ao SAT

@param   	
@author  	Varejo
@version 	P11.8
@since   	01/07/2015
@return  	lUseSAT		
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LjGetAESAT(cCOD)
	
Local cRetorno	:= "" //Codigo administradora SAT
Default cCOD		:= ""

DbSelectArea("SAE")
DbSetOrder(1)
	
If DbSeek(xFilial("SAE") + cCOD)
	If !Empty(AllTrim(SAE->AE_SAT))
		cRetorno := SAE->AE_SAT
	EndIf		
EndIf
	
Return cRetorno


//-------------------------------------------------------------------
/*/{Protheus.doc} LjGrvLogSAT
Grava Log SAT

@param   	
@author  	Varejo
@version 	P11.8
@since   	03/07/2015
@return  			
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LjGrvLogSAT(cSerie, cVenda, cKey, cXMLEnv, cXMLRet, cTipo, cStatus, cMsgErro)

Local cNumLog	:= 0

Default cSerie 	:= "" 
Default cVenda 	:= "" 
Default cKey 		:= "" 
Default cXMLEnv 	:= "" 
Default cXMLRet 	:= "" 
Default cTipo 	:= "" 
Default cStatus 	:= "" 
Default cMsgErro 	:= "" 

DbSelectArea("MH2")
MH2->(DbSetOrder(1))

If !MH2->(DbSeek(xFilial("MH2")))
	cNumLog	:= StrZero(1, TamSx3("MH2_NUM")[1])
Else
	cNumLog := GetSX8Num("MH2","MH2_NUM")
EndIf

Reclock("MH2",.T.)

MH2->MH2_FILIAL := xFilial("MH2")
MH2->MH2_NUM	:= cNumLog
MH2->MH2_SERIE	:= cSerie
MH2->MH2_DOC	:= cVenda
MH2->MH2_DOCCHV	:= cKey
MH2->MH2_XMLENV	:= cXMLEnv
MH2->MH2_XMLRET	:= cXMLRet 
MH2->MH2_TIPO	:= cTipo
MH2->MH2_STATUS	:= cStatus
MH2->MH2_MSGERR	:= cMsgErro
MH2->MH2_TIME	:= FWTimeStamp( 1, Date(), Time() )
MH2->MH2_SITUA	:= "00"

MH2->(ConfirmSX8())
MH2->(MsUnlock())	

//Grava o arquivo XML da Venda ou Cancelamento
If AllTrim(cStatus) <> "ERRO"
	LjGerAqXml(cXMLRet, cTipo, cKey)
EndIf

Return 



//-------------------------------------------------------------------
/*/{Protheus.doc} LjAssinaInfo
Assina texto informado

@param   	cSignInfo	- Conteúdo a ser assinado
@param   	nTpCrypt - Tipo de algortimo
			Tipo do algortimo digest que poderá ser utilizado:
				1 - MD5
				2 - RIPEMD160
				3 - SHA1
				4 - SHA224
				5 - SHA256
				6 - SHA384
				7 - SHA512 
@author  	Varejo
@version 	P11.8
@since   	01/07/2015
@return  	cHash		
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LjAssinaInfo(cSignInfo, nTpCrypt)
	
Local cCert		:= '\certs\000001_key.pem'	//Chave Primária 
Local cMacro		:= "" 							//Execução da macro
Local cError		:= "" 							//Erro
Local cSignature	:= "" 							//Conteúdo assinado
Local cHash		:= "" 							//Hash do conteúdo assinado
Local cPass		:= "SENHA CERTIFICADO"		//Senha chave privada

Default cSignInfo	:= "" 							
Default nTpCrypt	:= 5  //Tipo de algortimo necessário para o SAT (SHA256)

cMacro   := "EVPPrivSign" //Assina determinado conteúdo usando uma chave privada.

cSignature := &cMacro.(cCert , cSignInfo , nTpCrypt , cPass , @cError) //Assinando

cHash := Encode64(cSignature) 	
	
Return cHash


//-------------------------------------------------------------------
/*/{Protheus.doc} LjGetSig
Retorna chave de ativação SAT

@param   				
@author  	Varejo
@version 	P11.8
@since   	01/07/2015
@return  	cChSat		
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LjGetSig()

LOCAL cPath 		:= GETCLIENTDIR() //diretorio raiz smartclient	
LOCAL cArquivo	:= "sat-" + ALLTRIM(SM0->M0_CGC) + ".txt"
LOCAL nHandle		:= FOPEN(cPath + cArquivo) //arquivo do cliente
LOCAL nTamanho	:= 0	//tamanho do arquivo
LOCAL cChSat		:= ""	//chave de ativação do sat
LOCAL cMsgErr		:= ""	//mensagem de erro

IF FERROR() <> 0
	LjGrvLog( "SAT","Não foi possivel abrir o arquivo ou não foi localizado - cPath + cArquivo", cPath + cArquivo )
	cMsgErr := STR0088 //"SAT - Atenção. Código de Vinculação não encontrado ou com erro." 
	cMsgErr += CRLF+CRLF
	cMsgErr += STR0089 + cPath + cArquivo + STR0090 //"Não foi possível abrir o arquivo " + cPath + cArquivo + " ou não foi localizado."
	cMsgErr += CRLF 
	cMsgErr += STR0091 + " tdn.totvs.com" //"Este código é obtido via abertura de chamado para o CST. Para mais informações acesse o item 3 da FAQ do SAT em nosso portal:"
ELSE
	nTamanho := FSEEK(nHandle,0,2) 
	FSeek( nHandle, 0 )
	cChSat := Space( nTamanho )
	FRead( nHandle, @cChSat, nTamanho )
	FCLOSE(nHandle)
	
	cChSat := Replace(cChSat,Chr(10),"")
	
	If Empty(AllTrim(cChSat))
		LjGrvLog( "SAT","Arquivo em branco. - cPath + cArquivo", cPath + cArquivo )
		cMsgErr := STR0088 //"SAT - Atenção. Código de Vinculação não encontrado ou com erro." 
		cMsgErr += CRLF+CRLF		
		cMsgErr += STR0092 //"Arquivo em branco. Verifique o conteúdo e tente acessar o sistema novamente."
		cMsgErr += CRLF
		cMsgErr += STR0091 + " tdn.totvs.com"//"Este código é obtido via abertura de chamado para o CST. Para mais informações acesse o item 3 da FAQ do SAT em nosso portal:"		
	EndIf
	
ENDIF  
 
Return {cChSat,cMsgErr}


//-------------------------------------------------------------------
/*/{Protheus.doc} LjGetNextSat
Retorna proximo numero de documento do SAT de acordo com a Serie 

@param   	cSerie numero de serie da estação			
@author  	Varejo
@version 	P11.8
@since   	16/07/2015
@return  	cRetNexSat		
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LjGetNextSat(cSerie)
	Local cRetNexSat 	:= ""
	
	DbSelectArea("MH2")
	DbSetOrder(3) //FILIAL + SERIE + DOC 
	
	If DbSeek(xFilial("MH2")+cSerie, .T.)
		cRetNexSat := StrZero(Val(MH2->MH2_DOC) + 1, Len(MH2->MH2_DOC))
		
		//Caso seja o ultimo documento de acordo com a numeração do SAT ele retorna para o primeiro número
		If cRetNexSat == "999999"
			cRetNexSat := "000001"
		EndIf
		
	Else
		cRetNexSat := "000001" //Verificar para quando o SAT já foi utilizado não pode pegar o primeiro numero pois não é o ultimo 
	EndIf
	
Return cRetNexSat

//-------------------------------------------------------------------
/*/{Protheus.doc} LjGetTriSat
Retorna array com a tributação dos produtos

@param   			
@author  	Varejo
@version 	P11.8
@since   	16/09/2015
@return  	aSATTrib		
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LjGetTriSat()
Return aSATTrib

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSetTriSat
Define valores das tributações dos produtos 

@param   	aArr		array das tributações		
@author  	Varejo
@version 	P11.8
@since   	16/09/2015
@return  	aSATTrib		
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LjSetTriSat(aArr)

Default aArr := {}

aSATTrib := aArr

Return aSATTrib

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSetTriSat
Recupera valores das tributações dos produtos 

@param   	nItem		posiçao do item 
@param   	cCampo		tributo a ser pesquisado 
@author  	Varejo
@version 	P11.8
@since   	16/09/2015
@return  	nValor		
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LjFindTriSat(nItem, cCampo)

Local nValor 		:= 0
Local nPos			:= 0

Default nItem 		:= 0
Default cCampo 	:= ""

/*	Exemplo:
	aSATTrib[1][1] Numero do item 
	aSATTrib[1][2] Campo a ser pesquisado
	aSATTrib[1][3] Valor do campo
*/

If Len(aSATTrib) > 0 .And. nItem > 0 .And. !Empty(cCampo)
	nPos := aScan(aSATTrib, {|x| x[1] == nItem .And. x[2] == cCampo } )
	//Caso encontre o numero do item e o campo desejado, recupera o valor
	If nPos > 0
		nValor	:= aSATTrib[nPos][3]
	EndIf
EndIf

Return nValor

//-------------------------------------------------------------------
/*/{Protheus.doc} LjFindImpSat
Recupera valores dos impostos dos produtos 

@param   	cCampo		imposto a ser pesquisado 
@author  	Varejo
@version 	P11.8
@since   	16/09/2015
@return  	nValor		
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LjFindImpSat(cCampo)

Local nValor 		:= 0
Local nPos			:= 0

Default cCampo 	:= ""

If Len(aSATImp) > 0 .And. !Empty(cCampo)
	nPos := aScan(aSATImp, {|x| x[1] == cCampo } )
	//Caso encontre o numero do item e o campo desejado, recupera o valor
	If nPos > 0
		nValor	:= aSATImp[nPos][2]
	EndIf
EndIf

Return nValor


//-------------------------------------------------------------------
/*/{Protheus.doc} LjCreaImpSat
Recupera valores dos impostos dos produtos da venda selecionada 

@param   	cCampo		imposto a ser pesquisado 
@author  	Varejo
@version 	P11.8
@since   	16/09/2015
@return  	nValor		
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LjCreaImpSat()

Local nTotImpNCM 	:= 0		//Total Imposto
Local nTotVLRNCM 	:= 0		//Total do produto
Local nTotFed 		:= 0		//Total Federal
Local nTotEst 		:= 0		//Total Estadual
Local nTotMun 		:= 0		//Total Municipal

DbSelectArea("SL2")
DbSetOrder(1)	
	
If SL2->( DbSeek( xFilial( "SL2" ) + SL1->L1_NUM ) )

	Do While !SL2->( EOF() ) .And. SL2->L2_FILIAL == xFilial("SL1") .And. SL2->L2_NUM == SL1->L1_NUM
		nTotImpNCM 	+= SL2->L2_TOTIMP		
		nTotVLRNCM 	+= SL2->L2_VLRITEM		
		nTotFed 		+= SL2->L2_TOTFED		
		nTotEst 		+= SL2->L2_TOTEST		
		nTotMun 		+= SL2->L2_TOTMUN	
		
		SL2->( dbSkip() )
	EndDo
	
	aAdd(aSATImp, {"TOTIMPNCM"	, nTotImpNCM} )
	aAdd(aSATImp, {"TOTVLRNCM"	, nTotVLRNCM} )
	aAdd(aSATImp, {"TOTFED"	, nTotFed} )
	aAdd(aSATImp, {"TOTEST"	, nTotEst} )
	aAdd(aSATImp, {"TOTMUN"	, nTotMun} )
	
EndIf

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} LjGerArqXml
Gera arquivo XML do retorno do SAT 
Como existem clientes que nao estao com a rotina atualizada e com isso
nao esta criando os arquivos, a funcao ficou generica, ou seja, se o 
cliente criar uma User Function chamando a funcao LjGerAqXml sem passar
nenhum parametro, eh criado os arquivos XML de toda a MH2.

@param   	 
@author  	Varejo
@version 	P11.8
@since   	01/12/2015
@return  			
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LjGerAqXml(cXmlSat, cTipo, cChave)

Local aArea := GetArea() //Guarda a area
Local cName := "" //Nome do arquivo XML
Local nHandle := 0 //Arquivo
Local cPathXml := SuperGetMV("MV_SATXML",,"") //Pega o caminho do diretorio onde sera gravado o XML
Local aDire := {} //Estrutura de diretorios

Default cXmlSat := ""
Default cTipo   := ""
Default cChave  := ""

//Cria o diretorio onde sera gravado o arquivo XML
If Empty(cPathXml)
	MakeDir("\AUTOCOM")
	MakeDir("\AUTOCOM\SATXML\")
	cPathXml := "\AUTOCOM\SATXML\"
Else
	cPathXml := AllTrim(cPathXml)
	cPathXml := IIF(SubStr(cPathXml, Len(cPathXml), 1) == "\", SubStr(cPathXml,1,Len(cPathXml)-1), cPathXml)
	aDire := Directory(cPathXml,"D")
	If Len(aDire) == 0	
		LjGrvLog( SL1->L1_NUM, "SAT - Nao foi possivel gerar o XML porque o diretorio nao existe!", cPathXml )
		Return .F.
	EndIf	
	cPathXml := cPathXml + "\"
EndIf

If Empty(cXmlSat)
	dbSelectArea("MH2")
	MH2->(dbGoTop())
	While MH2->(!Eof())
	
		If AllTrim(MH2->MH2_TIPO) == 'VENDA'
			cName := cPathXml + "AD" + AllTrim(MH2->MH2_DOCCHV) + ".XML"
		Else
			cName := cPathXml + "ADC" + AllTrim(MH2->MH2_DOCCHV) + ".XML"
		EndIf
			
		cXmlSat := AllTrim(MH2->MH2_XMLRET)
		
		If !Empty(cXmlSat) .AND. !File( cName )
				
			nHandle := FCreate( cName )
			FClose( nHandle )
			
			nHandle := FOpen( cName, 2 )
			FSeek ( nHandle, 0, 2 )
			FWrite( nHandle, cXmlSat + CRLF, Len(cXmlSat) + 2 )
			FClose( nHandle )
			
			//Renomeia o arquivo para deixar as letras em maiusculo
			FRenameEx( cName, Upper(cName) )
			
		EndIf
		
		MH2->(DbSkip())
				
	End
Else

	If AllTrim(cTipo) == 'VENDA'
		cName := cPathXml + "AD" + AllTrim(cChave) + ".XML"
	Else
		cName := cPathXml + "ADC" + AllTrim(cChave) + ".XML"
	EndIf

	If !Empty(cXmlSat) .AND. !File( cName )
			
		nHandle := FCreate( cName )
		FClose( nHandle )
		
		nHandle := FOpen( cName, 2 )
		FSeek ( nHandle, 0, 2 )
		FWrite( nHandle, cXmlSat + CRLF, Len(cXmlSat) + 2 )
		FClose( nHandle )
		
		//Renomeia o arquivo para deixar as letras em maiusculo
		FRenameEx( cName, Upper(cName) )
		
	EndIf
	
EndIf

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} LJSATDirv
Caso exista uma diferenca de valores adicionamos a diferenca em uma forma de pagamento.

@param   	 
@author  	Varejo
@version 	P11.8
@since   	23/09/2016
@return  			
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function LJSATDirv(aItensSat,aFormasPag,nTotDesc)
Local nX := 0
Local nTotFormas := 0
Local nDif := 0
Local nPosF := 0     // posicção do numero da forma de pagamento
Local nValTotIt := 0

Default aItensSat := {}
Default aFormasPag := {}
Default nTotDesc   := 0

LjGrvLog( "SAT", "Validacao caso exista uma diferenca de valores adicionamos a diferenca em uma forma de pagamento.  - **INICIO** " )

If Len(aItensSat) > 0 .And.  Len(aFormasPag) > 0

	For nX := 1 to Len(aFormasPag)
		nTotFormas += aFormasPag[nX][2] 	
	Next nX
	
	LjGrvLog( "SAT", "Total das formas de pagamento - nTotFormas: ", nTotFormas )
	
	For nX := 1 to Len(aItensSat) // Essa Divisao e multiplicação se faz necessaria para verificar se existe diferenca no arredondamento
		nValTotIt += Round(Round(aItensSat[nX][1] / aItensSat[nX][2], 2 ) * aItensSat[nX][2], 2 )	
	Next nX
	
	LjGrvLog( "SAT", "Total dos itens - nValTotIt: ", nValTotIt)
	
	If (nValTotIt - nTotDesc) > nTotFormas
	
		LjGrvLog( "SAT", "Valor dos itens maior que os da forma de pagamento")
		
		nDif := (nValTotIt - nTotDesc) - nTotFormas
		// Se a diferenca for maior que 0.02 centavos o problema j nao eh arrendodamento.
		If nDif <= 0.02
			LjGrvLog( "SAT", "Valor da diferenca - nDif: ", nDif)
			// Adiciono a Diferenca na forma de pagamento outros para envio no SAT.
			// Adiciono a Diferenca na forma de pagamento Dinheiro caso nao tenha adiciono outros com a diferenca.
			nPosF := aScan(aFormasPag,{|x| Alltrim(x[1]) == "01" })
			If nPosF > 0 
				aFormasPag[nPosF][2] := aFormasPag[nPosF][2] +  nDif	
			Else
				nPosF := aScan(aFormasPag,{|x| Alltrim(x[1]) == "99" })
				If nPosF > 0 
					aFormasPag[nPosF][2] := aFormasPag[nPosF][2] +  nDif
				Else		 
					AAdd(aFormasPag, {"99", nDif ,Replicate(" ",20)  } )
				EndIf	  
			EndIf
			
			LjGrvLog( "SAT", "Foi adicionado o Valor de 0.01 centavo por consequencia de Arredondamento dos itens. " )
		Else
			LjGrvLog( "SAT", "Valor da diferenca maior que 0.02 - nDif: ", nDif)				
		EndIf
	EndIf
	
EndIf

LjGrvLog( "SAT", "Validacao caso exista uma diferenca de valores adicionamos a diferenca em uma forma de pagamento.  - **FIM** " )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LjZeraNFisc
Responsável por limpar os valores da venda.

@param   	Nil
@author  	Varejo
@version 	P11.8
@since   	14/10/2016
@return	Nil  			
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function LjZeraNFisc()
aTotVenda	:= {0,0}
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSatTotVenda
Soma no array aTotVenda na posição referente ao tipo do tipo:
[1] - Valor total dos itens fiscais
[2] - Valor total dos itens não fiscais.

Este valor deve ser o valor bruto, ou seja, o valor original do item (sem desconto e sem frete)

@param   	Nil
@author  	Varejo
@version 	P11.8
@since   	14/10/2016
@return	Nil  			
@obs		Este valor deve ser o valor bruto, ou seja, o valor original do item (sem desconto e sem frete)     
@sample
/*/
//-------------------------------------------------------------------
Static Function LjSetTotVenda(nValor,lFiscal)
Default nValor	:= 0
Default lFiscal	:= .T.

If lFiscal
	aTotVenda[1] += nValor 
Else
	aTotVenda[2] += nValor
EndIf

LjGrvLog( "SAT", "Item " + Iif(!lFiscal,"NÃO ", "" )  + "fiscal - Valor: ", SL2->L2_VLRITEM + SL2->L2_DESCPRO )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} LJSATRetDoc
Retorna a numeração do doc e serie da venda do SAT.

@param		cXML - Xml de retorno do SAT
@author  	Varejo
@version 	P11.8
@since   	21/10/2016
@return	aRet - [1] - numero do doc do sat / [2] - serie do sat / [3] - chave do sat
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function LJSATRetDoc(cXML, aInfoSat, lShowMsg)
Local cDoc			:= ""
Local cSerie		:= ""
Local cChave		:= ""
Local oExtratoSAT	:= Nil
Local lPOS 			:= STFIsPOS() //Pos?
Local cAssQRCODE	:= "" //Assinatura qrcode da venda
Local lRet			:= .F.

Default cXML			:= "" 
Default aInfoSat		:= {}
Default lShowMsg		:= .F.

If !Empty(cXML)
	oExtratoSAT := TXMLManager():New()
	//executa o PARSE na string XML de retorno
	lRet := oExtratoSAT:Parse( cXML )
	
	LjGrvLog("SAT","Efetuou o Parse do XML retornado do equipamento - lRet", lRet)
	
	If !lRet 
		If Len(aInfoSat) > 4
			LjGrvLog( "SAT", "XML ANTES DO DECODE - cXMLEncode", aInfoSat[5] )
		EndIf	
		If !Empty( oExtratoSAT:Error() )
			LjGrvLog( "SAT", "ERRO AO EXECUTAR O METODO PARSE: ", oExtratoSAT:Error() )
		ElseIf !Empty( oExtratoSAT:Warning() )
			LjGrvLog( "SAT", "AVISO AO EXECUTAR O METODO PARSE: ", oExtratoSAT:Warning() )
		EndIf
	EndIf 		
	
	If lRet .And. oExtratoSAT <> Nil  
		cDoc 	:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/nCFe" )
		cSerie	:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/nserieSAT" )
		cChave	:= 	SUBSTR(OEXTRATOSAT:XPathGetAtt( "/CFe/infCFe", "Id" ),4)
		cAssQRCODE := OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/assinaturaQRCODE" )
	ElseIf Len(aInfoSat) > 8
		LjGrvLog("SAT","A venda sera finalizada sem as informacoes do XML de retorno, com base nos outros campos de retorno do equipamento.")
		cChave	:= SUBSTR(aInfoSat[7],4)
		cDoc 	:= SUBSTR(cChave,32,6)
		cSerie	:= SUBSTR(cChave,23,9)
		cAssQRCODE	 := aInfoSat[9]
	ElseIf lShowMsg		
    	If lPOS
    		STFMessage("STWFINISHSALE","POPUP", "SAT - Não conformidade encontrada com o dados de retorno do EQUIPAMENTO SAT, por esse motivo não é possível imprimir o comprovante.")
			STFShowMessage("STWFINISHSALE")
		Else
			MsgAlert("SAT - Não conformidade encontrada com o dados de retorno do EQUIPAMENTO SAT, por esse motivo não é possível imprimir o comprovante.")
		EndIf
	EndIf
EndIf	

Return {cDoc, cSerie, cChave, cAssQRCODE}

//-------------------------------------------------------------------
/*/{Protheus.doc} LJSatCSEFAZ
Realiza a Consulta no SEFAZ, no retorno estamos buscando a data da ultima comunicação com o SEFAZ. 

@param		cXML - Xml de retorno do SAT
@author  	Varejo
@version 	P11.8
@since   	21/10/2016
@return	aRet - [1] - numero do doc do sat / [2] - serie do sat	
/*/
//-------------------------------------------------------------------
Static Function LJSATCSEFAZ()
Local aSATConsultar := {}
Local cRet          := ""

If LjSatGetSO() == nil
	LjSatSetSO()
EndIf

aSatConsultar := LjSatGetSO()

If Len(aSATConsultar) == 28 .Or. Len(aSATConsultar) == 56 
	LjGrvLog( "SAT - 03. LJSATCSEFAZ", "Verificação do Comando " + Time()+ " aSATConsultar[2]: ", aSATConsultar[2]  )
	If aSATConsultar[2] == '10000' // Busco a data do ultima Comunicação com o SEFAZ 
		cRet := DtoC(StoD(subStr(aSATConsultar[25],1,8)))		
	EndIf
EndIf

LjGrvLog( "SAT - 03. LJSATCSEFAZ", "Fim da Rotina " + Time(), )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LJSatComunic
Essa funcção tem o objetivo não permitir a venda com o Sat caso esse fique um periodo
sem comunicação com o SEFAZ pois caso essa perda de comunicação com o SEFAZ ultrapasse
mais de 10 dias as vendas repesadas serão invalidadas. mesmo o cliente tendo o 
comprovante impresso.

@param		-
@author  	Varejo
@version 	P11.8
@since   	21/10/2016
@return	aRet - [1] - numero do doc do sat / [2] - serie do sat	
/*/
//-------------------------------------------------------------------
Function LJSatComunic()
Local lRet		  := .T.
Local cData		  := ""
Local nDiasDif    := 0
Local nDiasTRv    := 0
Local nDiasMens   := 0
Local nPosAux	  := 0
Local cMV_SATTRDT := AllTrim(SuperGetMv("MV_SATTRDT",,"3;5"))
Local aSATTRDT    := Array(2)
Local cMensagem   := ""

If !Empty(cMV_SATTRDT)
	nPosAux := At(";",cMV_SATTRDT)
	If nPosAux == 0 .Or. (Len(cMV_SATTRDT) < 3)
		cMensagem := " A configuração do parametro MV_SATTRDT está incorreta, por favor " +;
					" corrija a configuração conforme link do TDN: http://tdn.totvs.com/display/PROT/DT_MV_SATTRDT " + CHR(13) +;
					" Ajuste o separador para ponto-e-vírgula(;), por exemplo: 3;5 "
		STPosMSG( "Inconsistência na Configuração de Parâmetro" , cMensagem, .T., .F., .F.)
		LjGrvLog(Nil,cMensagem)
		Conout(cMensagem)
		cMV_SATTRDT := "3;5"
	EndIf

	aSATTRDT := Separa(cMV_SATTRDT,";")
EndIf

nDiasMens := If(Val(aSATTRDT[1]) == 0 , 3 , If(Val(aSATTRDT[1]) > 05 , 3 , Val(aSATTRDT[1])))
nDiasTRv  := If(Val(aSATTRDT[2]) == 0 , 5 , Val(aSATTRDT[2])  )
LjGrvLog( "SAT - 00. LJSatComunic", "Inicio da função " + Time(), )
LjGrvLog( "SAT - 01. LJSatComunic", "Conteudo do Parametro cMV_SATTRDT = " + cMV_SATTRDT + "  - "  + Time(), )

If !Empty(cMV_SATTRDT) .and. Empty(dDtComSFZ) 
	cData := LJSatCSEFAZ()
	cData := IIf(Empty(cData),CtoD("  /  /    "), If(cData == '00/00/0000',CtoD("  /  /    "),CtoD(cData))  )
    dDtComSFZ := cData	         
EndIf

If nDiasTRv >= 10
	cMensagem := STR0068 + chr(13) + chr(10) //"Conteúdo do Parâmetro MV_SATTRDT está acima do valor aceito pelo SEFAZ para a transmissão das vendas."
	cMensagem := cMensagem + STR0069   //"Entre em contato com o Administrador do Sistema"
	MsgStop(cMensagem) 
EndIf

LjGrvLog( "SAT - 02. LJSatComunic", "Verificação " + Time()+ " Data do SEFAZ :" , cData)
nDiasDif := dDataBase -  dDtComSFZ 	         

LjGrvLog( "SAT - 03. LJSatComunic","Hora : " + Time() + "Diferenças de dias ",nDiasDif )
LjGrvLog( "SAT - 04. LJSatComunic","Hora : " + Time() + "Dias para Verificação ",nDiasTRv )
If nDiasDif >= nDiasTRv
	lRet := .F.
	MsgStop(STR0070 + AllTrim(Str(nDiasDif)) + STR0071 +chr(13) +chr(10) + STR0072 )    //"Este Equipamento SAT esta a com " /  " dias sem Comunicação com o Site do SEFAZ." / "Não será permitido realizar vendas."		
	If nModulo == 23		
		Final(STR0073 + chr(13) + chr(10) + STR0074)   // "Favor Entrar em contato com o responsável pelo sistema" / "Sistema será Finalizado"
	EndIf	
ElseIf nDiasDif >= nDiasMens
	MsgAlert(STR0070 + AllTrim(Str(nDiasDif)) + STR0071 +chr(13) +chr(10) + STR0072 )	// "Este Equipamento SAT esta a com " / " dias sem Comunicação." / "Entre em contato com o Suporte"
EndIf    	            

LjGrvLog( "SAT - 05. LJSatComunic","Hora : " + Time() + "Fim da Rotina ", )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SATValidCanc
Essa funcção tem o objetivo validar se o cancelamento a ser realizado no equipamento
SAT refere-se a uma venda que não esta no sistema, utilizado na recuperação de venda
onde não se sabe se o SAT recebeu a venda que por algum motivo nao foi finalziada no sistema
devido a queda ou erro.

@param
@author  	Varejo
@version 	P11.8
@since   	24/11/2016
@return	lRet -> .T. -> Pode cancelar a venda que esta so no SAT/
			lRet -> .F. -> Não pode cancelar pois a venda esta no sistema e no SAT
/*/
//-------------------------------------------------------------------
Function SATValidCanc() 
Local lRet			:= .F.
Local cArqSessao	:= GetClientDir() + "sessaosat.txt"
Local cPass			:= STFGetStation("CODSAT",,.F.)
Local cCOd			:= GetPvProfString("SAT","SESSAO","",cArqSessao )
Local aUC	 		:= {}
Local aCso			:= {}
Local cDoc			:= ""
Local cSerie		:= ""
Local oExtratoSAT	:= Nil
Local aSL1Area		:= SL1->(GetArea())
Local aSL2Area		:= SL2->(GetArea())
Local aSL4Area		:= SL4->(GetArea())
Local lLoja			:= nModulo == 12

aUC := LJSATComando({"12","ConsultarNumeroSessao",LJSATnSessao(), cPass,cCOd}) //Ultimo comando

SetConsNS(aUC)

aCso := LJSATComando({"12","ConsultarStatusOperacional",LJSATnSessao(),cPass }) //retorna CSO

If Len(aUC) > 6 .And. Len(aCso) > 20
	cUCChave	:= AllTrim(SubStr(aUC[7],4))
	cCsoChave	:= AllTrim(aCso[21])

	lRet := cUCChave == cCsoChave

	If lRet
		//Verifica se é referente a ultima venda finalizada com sucesso
		oExtratoSAT := TXMLManager():New()

		//executa o PARSE na string XML
		lRet := oExtratoSAT:Parse(Decode64(aUC[5]) )
		
		LjGrvLog("SAT","Efetuou o Parse do XML retornado do equipamento - lRet", lRet)
		
		If !lRet
			If !Empty( oExtratoSAT:Error() )
				LjGrvLog( "SAT", "ERRO AO EXECUTAR O METODO PARSE: ", oExtratoSAT:Error() )
			ElseIf !Empty( oExtratoSAT:Warning() )
				LjGrvLog( "SAT", "AVISO AO EXECUTAR O METODO PARSE: ", oExtratoSAT:Warning() )
			EndIf
		EndIf		
		
		If lRet .And. oExtratoSAT <> Nil
			cSerie	:= STFGetStation("SERIE",,.F.)
			cDoc	:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/nCFe" )
			SL1->(DBSetOrder(2)) //L1_FILIAL + L1_SERIE + L1_DOC
			If SL1->(DBSeek(xFilial("SL1")+cSerie+cDoc))
				If lLoja
					lRet := (AllTrim(SL1->L1_SITUA) $ "T1|T2|T3") 
				Else
					lRet := .F.
				EndIf
			Else
				lRet := .T.
			EndIf
		EndIf
	Endif

EndIf

RestArea(aSL4Area)
RestArea(aSL2Area)
RestArea(aSL1Area)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetConsNS

@param		
@author  	Varejo
@version 	P11.8
@since   	24/11/2016
@return	aCNS - Array com a consulta para o equipamento "ConsultarNumeroSessao"
/*/
//-------------------------------------------------------------------
Static Function GetConsNS()
Return aCNS

//-------------------------------------------------------------------
/*/{Protheus.doc} SetConsNS


@param		aConsNS - 
@author  	Varejo
@version 	P11.8
@since   	24/11/2016
@return	lRet -> .T. -> Pode cancelar a venda que esta so no SAT/
			lRet -> .F. -> Não pode cancelar pois a venda esta no sistema e no SAT
/*/
//-------------------------------------------------------------------
Static Function SetConsNS(aConsNS)
Default aConsNS := {}
aCNS := aConsNS
Return Nil

//----------------------------------------------------------
/*/{Protheus.doc} LjAskSat
Pergunta se deseja tentar imprimir novamente caso ocorra algum erro durante a impressao.

@type function

@author  Varejo
@version P11.8
@since   11/11/2016

@param	nRetImp Retorno anterior da impresora	 
@return lRet - Retorna .T. se deve tentar imprimir novamente.
/*/
//----------------------------------------------------------
Function LjAskSat(nRetImp, lMsgAlert)
Local lRet 			:= .T.
Local lTenta 		:= .T.
Local lGuil			:= SuperGetMV("MV_FTTEFGU",, .T.)	// Ativa guilhotina
Local lPOS 			:= STFIsPOS() //Pos?
Local nHdlECF		:= -1
Local cImpressora	:= LjGetStation("IMPFISC")
Local nContPerg		:= 1
Local nTSleep		:= 7

Default lMsgAlert 	:= .T.

If nRetImp <> 0 .And. nRetImp <> 999
	
	If lMsgAlert
		//Fecha a comunicacao com a impressora para tentar nova comunicação
		cPorta	:= LjGetStation("PORTIF")
		INFFechar()		
		
		MsgInfo("Ocorreu algum problema durante a impressão." + " " + " Será realizado nova tentativa de comunicação!"; // "Ocorreu algum problema durante a impressão. Será realizado nova tentativa de comunicação!"
		+ Chr(10)+Chr(13) + STR0053, STR0003) //"Verifique se a impressora esta LIGADA." ### "Atenção"
		
		//Abre a comunicacao com a impressora.
		LjMsgRun( STR0050,, { || nHdlECF := INFAbrir( cImpressora, cPorta ) } ) //"Aguarde. Comunicando com a Impressora Não Fiscal..."
		
		If nHdlECF == -1 // Verifica se a impressora voltou a responder apos a msg acima	
			While lTenta .And. nContPerg <= 3
			
				// Mesmo com parametro MV_NFCEIMP configurado para o Front ele nao foi implementado
				If nContPerg == 3
					MsgInfo("SAT TRANSMITIDO COM SUCESSO!", STR0003) //"SAT TRANSMITIDO COM SUCESSO!" ### Atenção

					MsgInfo(STR0056+ Chr(10)+Chr(13) +; // "******************************************"
				 			 STR0057+ Chr(10)+Chr(13) +; // "ATENÇÃO: DESLIGUE E LIGUE A IMPRESSORA!"
				 	        STR0056) 						 // "******************************************"				
				EndIf
				If nContPerg > 1	
					//Fecha a comunicacao com a impressora.
					INFFechar()
					cPorta	:= LjGetStation("PORTIF")
					// Espera a impressora se recomunicar (Necessário após uma perda de comunicação)
					Processa({||LJSleep(nTSleep)},"Preparando impressão!") //"Preparando impressão!"
					
					//Abre a comunicacao com a impressora.
					LjMsgRun( STR0050,, { || nHdlECF := INFAbrir( cImpressora, cPorta ) } ) //"Aguarde. Comunicando com a Impressora Não Fiscal..."
				EndIf				
				If nHdlECF == -1
					If nContPerg <= 2
						MsgInfo(STR0051 + cImpressora; // "Não foi possível estabelecer comunicação com a Impressora:"
						+ Chr(10)+Chr(13) + STR0054, STR0003) // "SERÁ REALIZADO NOVA TENTATIVA DE COMUNICAÇÃO." ### Atenção
					EndIf
					lTenta := .T.
					lRet 	:= .F.
				Else
					lTenta := .F.
					lRet 	:= .T.
				EndIf
				
				// Atualiza contador
				nContPerg := nContPerg + 1
			End
		EndIf		
	EndIf	
	/*Se após várias tentativas não for possível a impressão do cupom (SAT)
	orientamos o operador a reiniciar o PDV. */ 
	If !lRet .And. nHdlECF == -1
		MsgInfo("******************************************"+ Chr(10)+Chr(13) +;
				 "REINICIE O PDV. APÓS, SERÁ NECESSÁRIO"+ Chr(10)+Chr(13) +;
				 "UTILIZAR A ROTINA DE REIMPRIMIR SAT F12+34."+ Chr(10)+Chr(13) +;
				 "******************************************", STR0003)
	EndIf	
EndIf

Return lRet

//----------------------------------------------------------
/*/{Protheus.doc} LjSleep
Aguarda x segundos para iniciar o processamento

@type function

@author  Varejo
@version P11.8
@since   21/11/2016

@param	nTempSleep: Tempo de sleep	 
@return 
/*/
//---------------------------------------------------------
Function LjSleep(nTempSleep)

Local i := 0
Default nTempSleep := 1

ProcRegua(nTempSleep)

For i:= nTempSleep to 1 step -1
	IncProc("Aguarde... "+cValToChar(i)) //"Aguarde..."
	Sleep(1000)
Next

Return

//----------------------------------------------------------
/*/{Protheus.doc} LjSatErrCan
Mensagem de erro da tentativa de cancelamento do SAT no Protheus apos 
recuoperação de venda.

@type		Function
@author		Varejo
@version	P11.8
@since		14/12/2016
@return	Nil 
/*/
//----------------------------------------------------------
Function LjSatErrCan()
Local cMvInutCli := SuperGetMV("MV_INUTCLI", .F., "")
Local cMvInutPro := SuperGetMV("MV_INUTPRO", .F., "")
Local cMvInutTES := SuperGetMV("MV_INUTTES", .F., "")
Local cMsg			:= ""

If Empty(cMvInutCli) .Or. Empty(cMvInutPro) .Or. Empty(cMvInutTES)
	cMsg := STR0076 + CHR(10) + CHR(13) +; //'Para a recuperação de venda SAT, os parametros "MV_INUTCLI" , "MV_INUTPRO" e "MV_INUTTES" devem estar configurados corretamente.'
			 STR0077 //'Favor configura-los, caso contrário após a recuperação da venda SAT, os livros fiscais ficarão inconsistentes com os cancelamentos presente no equipamento SAT.'

	LjGrvLog( "SAT", cMsg )
	MsgAlert(cMsg,STR0003) //##"Atenção"
EndIf

Return Nil  

//-------------------------------------------------------------------
/*/{Protheus.doc} LJSatCDataHora
Realiza a Consulta no SEFAZ, no retorno estamos buscando a data da ultima comunicação com o SEFAZ. 

@param		-
@author  	Varejo
@version 	P11.8
@since   	13/12/2016
@return	lRet	
/*/
//-------------------------------------------------------------------
Static Function LJSATCDataHora()
Local aSATConsultar := {}				//Array para trazer informações do aparelho SAT.
Local lRet			:= .T.				//Variável de retorno
Local cTempoSat		:= ""				//Conteúdo do aSATConsultar[18] - data/hora configurada no SAT
Local dDataSat		:= cTod("")			//Data SAT
Local cHoraSat		:= ""				//Hora SAT
Local cMsg			:= ""				//Mensagem
Local cDif			:= ""				//Diferença
Local dDate			:= cTod("")			//Date()
Local cTime			:= ""				//Time()

If LjSatGetSO() == nil
	LjSatSetSO()
EndIf
aSatConsultar := LjSatGetSO() 

If Len(aSATConsultar) == 28 .Or. Len(aSATConsultar) == 56
	cTempoSat := aSATConsultar[18]
	dDataSat	:= StoD(Substr(cTempoSat,1,8))
	cHoraSat	:= Transform(Substr(cTempoSat,9,6),"@R 99:99:99")
	dDate		:= Date()
	cTime		:= Time()
	
	If DTOC(dDataSat) <> DTOC(dDate)
		//"As datas estão diferentes entre o CAIXA e o equipamento SAT:" "Data do SAT: " "Data do CAIXA: "
		cMsg := STR0085 + CHR(10) + STR0086 + DTOC(dDataSat) + CHR(10) + STR0087 + DTOC(dDate) + CHR(10) 
		LjGrvLog( "SAT - LJSATCDataHora", cMsg )
		lRet := .F. 
	EndIf
EndIf

If !Empty(AllTrim(cMsg))
	MsgStop(cMsg)
EndIf

Return lRet
 
//-------------------------------------------------------------------
/*/{Protheus.doc} LJSatGetSO
Busco as informações armazenadas no equipamento SAT sem uma nova requisição. 

@param		-
@author  	Varejo
@version 	P11.8
@since   	13/12/2016
@return	aSatSO	
/*/
//-------------------------------------------------------------------
Static Function LjSatGetSO()
LjVldSATSO()
Return aSatSO

//-------------------------------------------------------------------
/*/{Protheus.doc} LJSatSetSO
Obtenho os dados armazenados no equipamento SAT. 

@param		-
@author  	Varejo
@version 	P11.8
@since   	13/12/2016
@return	aSATSO	
/*/
//-------------------------------------------------------------------
Static Function LjSatSetSO()
Local lPOS	:= STFIsPOS() //Pos?
Local cPass	:= "" // código de ativação do SAT

If lPOS
	cPass	:= STFGetStation("CODSAT",,.F.) 
Else
	cPass	:= IIF(LJGetStation("CODSAT",.F.) == Nil,"",LJGetStation("CODSAT",.F.))
Endif

LjGrvLog( "SAT - 01. LJSATSetSO", "Antes de executar o LJSATComando. " + Time(),  )
If LjAnalisaLeg(77)[1]
	aSATSO	:= LJSATComando({"12","ConsultarStatusOperacionalMFE",LJSATnSessao(),cPass})
Else
	aSATSO := LJSATComando({"12","ConsultarStatusOperacional",LJSATnSessao(),cPass })
EndIf
LjGrvLog( "SAT - 02. LJSATSetSO", "Apos de executar o LJSATComando. " + Time()+ " tamanho aSATSO: ", Len(aSATSO)  )

LjVldSATSO()

Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} LjVldSATSO
Validação do array aSATSO 

@param		-
@author  	julio.nery
@version 	P12
@since   	21/3/2017
@return		nil
/*/
//-------------------------------------------------------------------
Static Function LjVldSATSO()
Local cMsg	:= ""

If ValType(aSATSO) == "A"
	If !(Len(aSATSO) > 1)
		If Len(aSATSO) > 0 .And. ValType(aSATSO[1]) == "C"
			cMsg := aSATSO[1]
		EndIf
		
		If !Empty(cMsg)
			cMsg := "Retorno SAT: " + CHR(13) + cMsg + Replicate(CHR(13),2)
		EndIf
		
		cMsg += "Acesso Negado ao ambiente, verifique as configurações/equipamento."
		STPosMSG( "ATENÇÃO!!" , cMsg, .T., .F., .F.)
		LjGrvLog("Finalização Sistema",cMsg)
		Final("Acesso Negado devido inconsistências do SAT")
	EndIf
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} LjVldCGC
Validação de CNPJ / CPF válido 

@param		-
@author  	Varejo
@version 	P11.8
@since   	06/01/2017
@return	lRet	
/*/
//-------------------------------------------------------------------
Function LjVldCGC(cCgc)

Local lRet := .F.

// Se repetir todos os numeros informados o retorno sera invalido
If !( Repl(Substr(cCgc,1,1), If(Len(cCgc) == 11, 11, 14)) == cCgc )
	lRet := CGC(cCgc)	   
Endif

If !lRet
	LjGrvLog( "SAT", "CPF ou CNPJ informado inválido - cCgc", cCgc )
EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATHead
Retorna conteúdo do cabeçalho do comprovante SAT

@param		-
@author  	Varejo
@version 	P11.8
@since   	13/01/2017
@return	lRet	
/*/
//-------------------------------------------------------------------
Static Function LjSATHead(oExtratoSAT,oExtSATEnv,lParse,cCGC,cDocSat,lReimp)

Local cConteudo		:= ""										//conteudo a ser retornado
Local cLinha 		:= Replicate( "-" , nLarCup )				//linha
Local lPOS			:= STFIsPOS()	//Pos?
Local cNome			:= "" 										//Nome do estabelecimento
Local cLogradouro	:= "" 										//Logradouro
Local cNumero		:= "SN"										//Número
Local cBairro		:= "" 										//Bairro
Local cMunicipio	:= "" 										//Municipio
Local cUF			:= "" 										//UF
Local cCEP			:= "" 										//CEP
Local cCNPJ			:= "" 										//CNPJ do estabeleciomento
Local cIE			:= "" 										//Inscricao Estatual
Local cIM			:= "" 										//Inscricao Municipal
Local cTpAmb		:= "1"										//Tipo de Ambiente Produção (1) / Homologação (2) 
Local cNCFe			:= ""										//Numero do doc da venda 
Local cCpfCnpj		:= ""										//Cpf ou Cnpj informado na venda ]
Local lEndFis   	:= .F. 										//Se estiver como F refere-se ao endereço de Cobrança se estiver T  ao  endereço de Entrega.
Local aEndCob		:= {}										//array com Logradouro[C], Numero[N], Numero[C] e Complemento[C] de Cobrança
Local aEndEnt		:= {}										//array com Logradouro[C], Numero[N], Numero[C] e Complemento[C] de Entrega
Local aAreaSA1		:= {}
Local cRazaoSoc		:= ""										//Razão Social/Nome

Default oExtratoSAT	:= Nil										//objeto do XML de retorno SAT
Default oExtSATEnv	:= Nil										//objeto do XML de envio SAT
Default lParse		:= .F.										//se conseguiu executar o parse no oExtratoSAT
Default cCGC		:= ""										//CPF ou CNPJ para ser informado no QRCODE
Default cDocSat		:= ""										//Doc SAT
Default lReimp		:= .F.										//Se Reimpressao

cUF := SM0->M0_ESTCOB
 											
If lParse .And. oExtratoSAT <> Nil
	cNome		:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/emit/xNome" )
	cLogradouro	:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/emit/enderEmit/xLgr" )
	cNumero		:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/emit/enderEmit/nro" )
	cBairro		:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/emit/enderEmit/xBairro" )
	cMunicipio	:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/emit/enderEmit/xMun" )
	cCEP		:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/emit/enderEmit/CEP" )
	cCNPJ		:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/emit/CNPJ" )
	cIE			:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/emit/IE" )
	cIM			:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/emit/IM" )
	cTpAmb		:= AllTrim(OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/tpAmb" ))
	cNCFe		:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/nCFe" )
	
	//Valida se foi informado o CPF ou CNPJ para venda
	If OEXTRATOSAT:XPathHasNode( "/CFe/infCFe/dest" )
	 	//CPF
		If OEXTRATOSAT:XPathHasNode( "/CFe/infCFe/dest/CPF" )
			cCpfCnpj := OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/dest/CPF" )
		//CNPJ	
		ElseIf OEXTRATOSAT:XPathHasNode( "/CFe/infCFe/dest/CNPJ" )
			cCpfCnpj := OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/dest/CNPJ" )
		EndIf
				
		aAreaSA1 := SA1->(GetArea())
		If AllTrim(cCpfCnpj) != AllTrim(SA1->A1_CGC)
			DbSelectArea("SA1")
			SA1->(DbSetOrder(3))	// A1_FILIAL+A1_CGC
			SA1->(DbSeek(xFilial("SA1") + cCpfCnpj))
		EndIf
		
		cRazaoSoc := AllTrim(SA1->A1_NOME)
		RestArea(aAreaSA1)
	EndIf
Else

	If ExistFunc("LjFiGetEnd")
		aEndEnt := LjFiGetEnd( SM0->M0_ENDENT, SM0->M0_ESTENT, .T. )
		aEndCob := LjFiGetEnd( SM0->M0_ENDCOB, SM0->M0_ESTCOB, .T. )
	Else
		aEndEnt := FisGetEnd( SM0->M0_ENDENT, SM0->M0_ESTENT )
		aEndCob := FisGetEnd( SM0->M0_ENDCOB, SM0->M0_ESTCOB )
	EndIf
	
	lEndFis 	:= SuperGetMV("MV_SPEDEND",.F.)
	cNome		:= AllTrim(SM0->M0_NOMECOM)
	cLogradouro	:= Left( AllTrim( IIF(!lEndFis,aEndCob[1],aEndEnt[1]) ), 60 )
	
	//tratamento para o Numero
	If lEndFis .AND. aEndEnt[2] <> 0
		cNumero := AllTrim( aEndEnt[3] )
	ElseIf aEndCob[2] <> 0
		cNumero := AllTrim( aEndCob[3] )
	EndIf 
	
	cBairro		:= AllTrim( IIF(!lEndFis,SM0->M0_BAIRCOB,SM0->M0_BAIRENT) )
	cMunicipio	:= AllTrim( IIF(!lEndFis,SM0->M0_CIDCOB,SM0->M0_CIDENT) )
	cCEP		:= AllTrim( IIF(!lEndFis,SM0->M0_CEPCOB,SM0->M0_CEPENT) )
	cCNPJ		:= AllTrim( SM0->M0_CGC )
	cIE			:= AllTrim( SM0->M0_INSC )
	cIM			:= AllTrim( SM0->M0_INSCM )
	
	If lPos .And. !lReimp
		cNCFe		:= AllTrim( STDGPBasket("SL1","L1_DOC") )
		cCpfCnpj	:= AllTrim( STDGPBasket("SL1","L1_CGCCLI") )
	Else
		cNCFe		:= AllTrim( SL1->L1_DOC )
		cCpfCnpj	:= AllTrim( SL1->L1_CGCCLI )
	EndIf	
EndIf

cDocSat := cNCFe

cConteudo += cCondIni + PADC(cNome, nLarCup) + cCondFim + Chr(10) //Nome do estabelecimento
//Endereço,Número,Bairro
cConteudo += cCondIni + PADC(cLogradouro + ", " + cNumero + " - "	+ cBairro, nLarCup) + cCondFim + Chr(10)		//Logradouro Número Bairro 
//Município,UF,CEP
cConteudo += cCondIni + PADC(cMunicipio + " - "	+ cUF + " - "	+ "CEP:" + cCEP, nLarCup) + cCondFim + Chr(10)	//Municipio UF CEP
//CNPJ, IE e IM do estabelecimento
cConteudo += cCondIni + PADC("CNPJ:" + cCNPJ + Space(1)	+ "IE:" + cIE + Space(1)	+ "IM:" + cIM, nLarCup) + cCondFim + Chr(10) //CNPJ IE IM
cConteudo += cCondIni + cLinha + cCondFim + Chr(10)

If cTpAmb == "2"
	cConteudo += cCondIni + Replicate("*",nLarCup) + cCondFim + Chr(10)
	cConteudo += cCondIni + " IMPRESSO EM AMBIENTE DE TESTE" + cCondFim  + Chr(10) 
	cConteudo += cCondIni + Replicate("*",nLarCup) + cCondFim + Chr(10)
EndIf

cConteudo += cCondIni + TAG_NEGRITO_INI + PADC("Extrato No." + cNCFe, nLarCup) + TAG_NEGRITO_FIM + cCondFim + Chr(10) //Número da venda
cConteudo += cCondIni + TAG_NEGRITO_INI + PADC("CUPOM FISCAL ELETRONICO - SAT", nLarCup) + TAG_NEGRITO_FIM + cCondFim + Chr(10) //mensagem obrigatória
cConteudo += cCondIni + cLinha + cCondFim +  Chr(10)

If !Empty(cCpfCnpj)
	cConteudo += cCondIni + PADC("CPF/CNPJ do Consumidor: " + cCpfCnpj, nLarCup) + cCondFim + Chr(10)
	cConteudo += cCondIni + PADC("Razão Social/Nome: " + cRazaoSoc, nLarCup) + cCondFim +  Chr(10)
	cCGC := cCpfCnpj
Else
	cConteudo += cCondIni + PADC("CPF/CNPJ do Consumidor: Nao identificado", nLarCup) + cCondFim + Chr(10)	
	cConteudo += cCondIni + PADC("Razão Social/Nome: Nao identificado", nLarCup) + cCondFim +  Chr(10)
EndIf	

Return cConteudo

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATItem
Retorna conteúdo dos itens da venda do comprovante SAT

@param		-
@author  	Varejo
@version 	P11.8
@since   	13/01/2017
@return	lRet	
/*/
//-------------------------------------------------------------------
Static Function LjSATItem(oExtratoSAT,oExtSATEnv,lParse,nTotalBruto,nTotal)

Local cConteudo 	:= ""																	//conteudo a ser retornado
Local cLinha 		:= Replicate( "-" , nLarCup )										//linha
Local cXPath		:= ""																	//caminho para validacao do produto
Local cTxtDescIt	:= "desconto sobre item"												//descricao quando houver desconto no item
Local nElemento	:= 0 																	//contador
Local aPrintItem	:= {}																	//impressão dos itens
Local lLjPrintIt	:= ExistFunc("LjPrintIt")											//define se utilizar condensado ou não
Local aColunasIt	:= IIF(ExistFunc("LjDefColun"),LjDefColun( nLarCup ),{})		//Definicao das colunas para impressao dos itens da venda
Local cAcresSub	:= ""																	//Acressimo no Subtotal
Local cDescSub	:= ""																	//Desconto no Subtotal
Local cTotal		:= ""																	//Total
Local aItem		:= ""																	//Array dos produtos
Local aPrintDesc	:= {}																	//Array dos descontos dos produtos
Local nI			:= 0																	//Contador
Local cVlrProd	:= ""																	//Valor total do produto
Local nDescont	:= 0																	//Desconto no produto

Default oExtratoSAT	:= Nil																//objeto do XML de retorno SAT
Default oExtSATEnv	:= Nil																//objeto do XML de envio SAT
Default lParse		:= .F.																//se conseguiu executar o parse no oExtratoSAT
Default nTotalBruto	:= 0																//somatorio do total da venda
Default nTotal		:= 0																//Somatória Total

If !lParse 
	oExtratoSAT := oExtSATEnv
EndIf

If oExtratoSAT <> Nil
	//Produtos
	While .T.
		nElemento ++
		
		cXPath := "/CFe/infCFe/det[" + cValToChar(nElemento) + "]"
		
		If OEXTRATOSAT:XPathHasNode( cXPath )
			
			If lParse //quando ocorre erro de parse, valor total da venda nao existe no XML de envio
				cVlrProd := OEXTRATOSAT:XPathGetNodeValue( cXPath + "/prod/vProd" )
			Else
				cVlrProd := Str(Val(OEXTRATOSAT:XPathGetNodeValue( cXPath + "/prod/vUnCom" )) * Val(OEXTRATOSAT:XPathGetNodeValue( cXPath + "/prod/qCom" )))
			EndIf
			
			nTotal += Val(cVlrProd)
			
			aItem := {;
							STRZERO(nElemento,3,0)															,;
							OEXTRATOSAT:XPathGetNodeValue( cXPath + "/prod/cProd" )						,;
							OEXTRATOSAT:XPathGetNodeValue( cXPath + "/prod/xProd" ) 					,;
							AllTrim(Str(Val(OEXTRATOSAT:XPathGetNodeValue( cXPath + "/prod/qCom" ))))	,;
							OEXTRATOSAT:XPathGetNodeValue( cXPath + "/prod/uCom" )						,;
							"x"																					,;
							OEXTRATOSAT:XPathGetNodeValue( cXPath + "/prod/vUnCom" )					,;
							cVlrProd																			;
					  }
			aAdd(aPrintItem,aItem)
			
			If OEXTRATOSAT:XPathHasNode( cXPath + "/prod/vDesc" )
				aAdd(aPrintDesc,{OEXTRATOSAT:XPathGetNodeValue( cXPath + "/prod/vDesc" )})
				nTotal := nTotal - Val(OEXTRATOSAT:XPathGetNodeValue( cXPath + "/prod/vDesc" ))
			Else
				aAdd(aPrintDesc,{"0"})	 
			EndIf
		Else
			nElemento := 0
			Exit	
		EndIf
	EndDo
	
	If OEXTRATOSAT:XPathHasNode( "/CFe/infCFe/total/DescAcrEntr" )
		If OEXTRATOSAT:XPathHasNode( "/CFe/infCFe/total/DescAcrEntr/vAcresSubtot" )
			cAcresSub	:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/total/DescAcrEntr/vAcresSubtot" )
			nTotal := nTotal + Val(cAcresSub)
		EndIf
		
		If OEXTRATOSAT:XPathHasNode( "/CFe/infCFe/total/DescAcrEntr/vDescSubtot" )
			cDescSub	:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/total/DescAcrEntr/vDescSubtot" )
			nTotal := nTotal - Val(cDescSub)
		EndIf
	EndIf
	
	If lParse	//quando ocorre erro de parse, valor do troco nao existe no XML de envio															
		cTotal := OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/total/vCFe" )
	Else
		cTotal := Str(nTotal)
	EndIf	
EndIf

cConteudo += cCondIni + cLinha + cCondFim + Chr(10)
cConteudo += cCondIni + TAG_NEGRITO_INI + "#| COD | DESC" + PADL(" | QTD | UN | VL UN R$ |VL ITEM R$", nLarCup - Len("#| COD | DESC")) + TAG_NEGRITO_FIM + cCondFim + Chr(10)  //cabeçalho informaçoes dos produtos a serem vendidos
cConteudo += cCondIni + cLinha + cCondFim + Chr(10)

For nI := 1 to Len( aPrintItem )
	nDescont := 0
	If Len(aColunasIt) > 0 .And. lLjPrintIt
		cConteudo += LjPrintIt( aColunasIt[1], aColunasIt[2], aColunasIt[3], aPrintItem[nI], nLarCup, cCondIni, cCondFim )
	Else
				  	  //Linha 1
		cConteudo += cCondIni + PADR(PADR(aPrintItem[nI][1],3) + SPACE(1) + ;			// Sequencia
	                PADR(aPrintItem[nI][2],15) + SPACE(1) + ;							// Codigo
		            PADR(aPrintItem[nI][3],nLarCup-20 ),nLarCup) + cCondFim				// Descricao		            
		cConteudo += Chr(10)
		            
		            //Linha 2
		cConteudo += cCondIni + PADR(PADL(VAL(aPrintItem[nI][4]),5) + ;							// Quantidade
		            PADL(aPrintItem[nI][5],3) + SPACE(1) + aPrintItem[nI][6] + SPACE(1) +;	// Unidade
		            PADR(aPrintItem[nI][7],7) + SPACE(6) + ;										// Valor unitário            
		            PADL(aPrintItem[nI][8],nLarCup-24),nLarCup) + cCondFim 					// Valor Item		
		cConteudo += Chr(10)
	EndIf
	//Desconto no item
	If aPrintDesc[nI][1] <> "0"
		cConteudo += cCondIni + cTxtDescIt + PADL("-" + aPrintDesc[nI][1],nLarCup - Len(cTxtDescIt)) + cCondFim + Chr(10)
		nDescont := Val(aPrintDesc[nI][1])
	EndIf	
	nTotalBruto += (VAL(aPrintItem[nI][7]) * VAL(aPrintItem[nI][4])) - nDescont//acumulador
Next

cConteudo += Chr(10)

If !Empty(cAcresSub) .Or. !Empty(cDescSub)
	//SubTotal 
	cConteudo += cCondIni + "SUBTOTAL" + PADL(Transform(nTotalBruto,'@E 999,999.99'),nLarCup - Len("SUBTOTAL")) + cCondFim + Chr(10)
	//Acréscimo
	If !Empty(cAcresSub)
		cConteudo += cCondIni + "ACRESCIMO" + PADL(Transform(Val(cAcresSub),'@E 999,999.99'),nLarCup - Len("ACRESCIMO")) + cCondFim + Chr(10)
	EndIf
	//Desconto
	If !Empty(cDescSub)
		cConteudo += cCondIni + "DESCONTO" + PADL(Transform(Val(cDescSub),'@E 999,999.99'),nLarCup - Len("DESCONTO")) + cCondFim + Chr(10)
	EndIf
EndIf
//TOTAL
cConteudo += cCondIni + "TOTAL R$" + PADL(Transform(Val(cTotal),'@E 999,999.99'),nLarCup - Len("TOTAL R$")) + cCondFim + Chr(10)
	
Return cConteudo

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATPag
Retorna conteúdo do pagamento do comprovante SAT

@param		-
@author  	Varejo
@version 	P11.8
@since   	13/01/2017
@return	lRet	
/*/
//-------------------------------------------------------------------
Static Function LjSATPag(oExtratoSAT,oExtSATEnv,lParse,nTotal)

Local cConteudo	:= ""											//conteudo a ser retornado
Local cMeioPag	:= ""											//descrição meio de pagamento
Local cXPath		:= ""											//caminho para validacao do produto
Local nFormPgto	:= 0											//contador
Local nTotPgto	:= 0											//Somatória dos pagamentos
Local nTroco		:= 0											//Troco

Default oExtratoSAT	:= Nil										//objeto do XML de retorno SAT
Default oExtSATEnv	:= Nil										//objeto do XML de envio SAT
Default lParse		:= .F.										//se conseguiu executar o parse no oExtratoSAT
Default nTotal		:= 0										//Somatória Total

If !lParse
	oExtratoSAT := oExtSATEnv
EndIf

If oExtratoSAT <> Nil

	//FORMA PAGAMENTO
	While .T.
		nFormPgto ++
		
		cXPath := "/CFe/infCFe/pgto/MP[" + cValToChar(nFormPgto) + "]"
		
		If OEXTRATOSAT:XPathHasNode( cXPath )
			cMeioPag := UPPER(LojSATMeioPag( OEXTRATOSAT:XPathGetNodeValue( cXPath + "/cMP" )))
			cConteudo += cCondIni + cMeioPag + PADL(Transform(Val(OEXTRATOSAT:XPathGetNodeValue( cXPath + "/vMP" )),'@E 999,999.99'),nLarCup - Len(cMeioPag)) + cCondFim + Chr(10)
			nTotPgto += Val(OEXTRATOSAT:XPathGetNodeValue( cXPath + "/vMP" ))
		Else
			nFormPgto := 0
			Exit
		EndIf
	EndDo
	
	//TROCO 
	If OEXTRATOSAT:XPathHasNode( "/CFe/infCFe/pgto/vTroco" )
		nTroco := Val(OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/pgto/vTroco" ))
	Else
		nTroco := nTotPgto - nTotal
	EndIf
	
	cConteudo += cCondIni + "TROCO R$" + PADL(Transform(nTroco,'@E 999,999.99'),nLarCup - Len("TROCO R$")) + cCondFim + Chr(10)		

EndIf
	
Return cConteudo

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATObsCont
Retorna conteúdo da observação do contribuinte do comprovante SAT

@param		-
@author  	Varejo
@version 	P11.8
@since   	13/01/2017
@return	lRet	
/*/
//-------------------------------------------------------------------
Static Function LjSATObsCont()

Local cConteudo		:= ""												//conteudo a ser retornado
Local cLinha 		:= Replicate( "-" , nLarCup ) 
Local lLjSimpNac 	:= SuperGetMV("MV_LJSIMPN",,.F.) 				//verifica se a empresa e optante do Simples Nacional
Local lImpEntTrb 	:= SuperGetMv("MV_ENTETRB",.F.,.F.) 			//verifica se esta apto a utilizar a Nova Lei da Transparencia 
Local lPOS 			:= STFIsPOS()		//Pos?
Local lLj7085		:= ExistBlock("LJ7085")          				//indica se o ponto de entrada está compilado
Local cMensagem		:= SuperGetMV("MV_LJFISMS",, "") 				//Mensagem personalizada 
Local aInfAdic		:= {}												//Informações adicionais do contribuinte
Local nGrupos		:= 0												//Quantiade de grupos de informações adicionais
Local nTamVar		:= 0												//Tamanho da variavel de retorno
Local n1			:= 0												//Contador

//Simples Nacional
If lLjSimpNac
	LjGrvLog("SAT","Utiliza Simples Nacional")
	cConteudo += Chr(10)
	cConteudo += cCondIni + PADR("ICMS a ser recolhido conforme LC 123/2006 ", nLarCup ) + cCondFim + Chr(10)
	cConteudo += cCondIni + PADR("Simples Nacional", nLarCup ) + cCondFim + Chr(10)
EndIf	

cConteudo += cCondIni + cLinha + cCondFim + Chr(10)

cConteudo += cCondIni + PADR("OBSERVACOES DO CONTRIBUINTE", nLarCup) + cCondFim + Chr(10)

If lPos
	cConteudo += cCondIni + PADR("CX: " + ALLTRIM(SLI->LI_ESTACAO) + "  OP: " + ALLTRIM(SLI->LI_USUARIO), nLarCup) + cCondFim + Chr(10)
Else
	cConteudo += cCondIni + PADR("CX: " + ALLTRIM(xNumCaixa()) + "  OP: " + ALLTRIM(cUserName), nLarCup) + cCondFim + Chr(10)
EndIf

//Informação adicional nas Observações do Contribuinte
If lLj7085
	LjGrvLog("SAT","Adiciona mensagem de acordo com o ponto de entrada LJ7085")
	LjGrvLog("SAT","Antes da Chamada do Ponto de Entrada:LJ7085",aInfAdic)
	aInfAdic := ExecBlock( "LJ7085", .F., .F. )
	LjGrvLog("SAT","Apos a Chamada do Ponto de Entrada:LJ7085", aInfAdic)
	If ValType(aInfAdic) <> "A"
		aInfAdic := {}
	EndIf
Else
	//macro-executa o parametro MV_LJFISMS
	If Substr(cMensagem,1,1)=="&"
		LjGrvLog("SAT","Adiciona mensagem de acordo com o parametro MV_LJFISMS")
		cMensagem := &( Substr(cMensagem,2,Len(cMensagem)) )
	EndIf
	cMensagem := AllTrim(cMensagem)

	//se o parametro tiver vazio, verifica a mensagem do campo LG_MSGCUP do Cadastro de Estacao
	If Empty(cMensagem)
		LjGrvLog("SAT","Adiciona mensagem de acordo com o campo do cadastro de estacao LG_MSGCUP")
		cMensagem := LJGetStation("LG_MSGCUP",.F.)
	EndIf

	If !Empty(cMensagem)
		aInfAdic := { {Nil, cMensagem} }
	EndIf
	
EndIf

//os grupos são: infAdic / obsCont / obsFisco / procRef
nGrupos := Len(aInfAdic)
If nGrupos > 0 .AND. nGrupos <= 4
	For n1 := 1 to nGrupos
		If n1 == 1
			If ValType(aInfAdic[1][2]) == "C"
				nTamVar := Len( aInfAdic[1][2] )
				//tamanho maximo para a tag infCpl
				If nTamVar > 1 .AND. nTamVar <= 5000
					cMensagem :=	aInfAdic[1][2]
				EndIf
			Else
				Loop
			EndIf
		EndIf
	Next			
EndIf	

If !Empty(cMensagem)
	cConteudo += cCondIni + cMensagem + cCondFim +  Chr(10)
EndIf

/*
	Lei da transparencia
*/
If lImpEntTrb .AND. ExistFunc("Lj950ImpNC")
	cConteudo += Chr(10)  
	
	If Len(aSATImp) == 0
		LjCreaImpSat()
	EndIf	
	
	cConteudo += cCondIni + Lj950ImpNC(LjFindImpSat("TOTVLRNCM"),LjFindImpSat("TOTIMPNCM"),2,/*NFC-E*/,LjFindImpSat("TOTFED"),LjFindImpSat("TOTEST"),LjFindImpSat("TOTMUN")) + cCondFim + Chr(10)
	
EndIf	

cConteudo += cCondIni + cLinha + cCondFim + Chr(10) 

Return cConteudo

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATFooter
Retorna conteúdo da rodapé do comprovante SAT

@param		-
@author  	Varejo
@version 	P11.8
@since   	13/01/2017
@return	lRet	
/*/
//-------------------------------------------------------------------
Static Function LjSATFooter(oExtratoSAT,oExtSATEnv,lParse,cCGC,nTotal,aSATDoc,cSerieSat,lReimp)

Local cConteudo		:= ""															//conteudo a ser retornado
Local cSerieEqp		:= ""															//serie do equipamento sat
Local cHora			:= ""															//hora da venda
Local cData			:= ""															//data da venda
Local lPOS 			:= STFIsPOS()						//Pos?
Local cModelo		:= IIF(lPOS,STFGetStation("IMPFISC"),FTVDGetStation("IMPFISC"))	//modelo da impressora configurada
Local cKeyQrCode	:= ""															//QrCode do SAT
Local cChvDoc		:= ""															//Chave da venda do SAT
Local cTotal		:= ""															//Total
Local cAssQRCODE	:= ""															//Assinatura QRCODE
Local cDataEmi		:= ""															//Data de Emissão
Local cHoraEmi		:= ""															//Hora de Emissão
Local cMsgApp		:= LjSatMgApp()	

Default oExtratoSAT	:= Nil		//objeto do XML de retorno SAT
Default oExtSATEnv	:= Nil		//objeto do XML de envio SAT
Default lParse		:= .F.		//se conseguiu executar o parse no oExtratoSAT
Default cCGC		:= ""		//CPF ou CNPJ para ser informado no QRCODE
Default nTotal		:= 0		//Somatória Total
Default aSATDoc		:= {}		//Retorno das informaçoes do equipamento
Default cSerieSat	:= ""		//Serie Equipamento
Default lReimp		:= .F.		//Se Reimpressão

If lParse .And. oExtratoSAT <> Nil
	cSerieEqp	:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/nserieSAT" )
	cDataEmi	:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/dEmi" )
	cHoraEmi	:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/hEmi" )
	cChvDoc		:= SubStr(OEXTRATOSAT:XPathGetAtt( "/CFe/infCFe", "Id" ),4)
	cTotal		:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/total/vCFe" )
	cAssQRCODE	:= OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/assinaturaQRCODE" )
Else
	If lPos .And. !lReimp
		cSerieEqp	:= STDGPBasket("SL1","L1_SERSAT")
		cDataEmi	:= DToS(STDGPBasket("SL1","L1_EMISSAO"))
		cHoraEmi	:= StrTran( STDGPBasket("SL1","L1_HORA"), ":", "" ) 
		cChvDoc		:= STDGPBasket("SL1","L1_KEYNFCE")
	Else
		cSerieEqp	:= SL1->L1_SERSAT		 
		cDataEmi	:= DToS(SL1->L1_EMISSAO)
		cHoraEmi	:= StrTran( SL1->L1_HORA, ":", "" )		
		cChvDoc		:= SL1->L1_KEYNFCE
	EndIf
	cTotal		:= AllTrim(Str(nTotal))
	cAssQRCODE	:= IIF( Len(aSATDoc) > 3,aSATDoc[4],"" )
EndIF

cSerieSat := cSerieEqp 

cHora 	:= SUBSTR(cHoraEmi,1,2) + ":" +  SUBSTR(cHoraEmi, 3, 2)
cData 	:= SUBSTR(cDataEmi, 7, 8) +"/"+ SUBSTR(cDataEmi, 5,2) + "/" + SUBSTR(cDataEmi, 3,2)

cConteudo += cCondIni + PADC("SAT No. " + cSerieEqp, nLarCup) + cCondFim + Chr(10) //Número de série
cConteudo += cCondIni + PADC(cData + "  -  "  + cHora, nLarCup) + cCondFim + Chr(10) //Data venda

//Codigo de Barras
cConteudo += cCondIni + TAG_NEGRITO_INI + PADC(cChvDoc, nLarCup) + TAG_NEGRITO_FIM + cCondFim + CHR(10) //ID venda
cConteudo += TAG_CENTER_INI + TAG_COD128_INI + ALLTRIM(SUBSTR(cChvDoc,1,22)) + TAG_COD128_FIM + TAG_CENTER_FIM + Chr(10) 
cConteudo += TAG_CENTER_INI + TAG_COD128_INI + ALLTRIM(SUBSTR(cChvDoc,23,44)) + TAG_COD128_FIM + TAG_CENTER_FIM + Chr(10)

//QrCode
//chaveConsulta|timeStamp|valorTotal|CPFCNPJValue|assinaturaQRCODE
cKeyQrCode := cChvDoc + "|" 					// Chave Consulta
cKeyQrCode += cDataEmi + cHoraEmi + "|" 		// Data e Hora
cKeyQrCode += cTotal + "|" 						// Valor Total do CFe-SAT
cKeyQrCode += IIF(!Empty(cCGC),cCGC,"") + "|" 	// CNPJ adquirente (se existir) (sem ponuações)
cKeyQrCode += cAssQRCODE 						// AssinaturaQRCODE	

If 'DARUMA' $ cModelo
	cConteudo += TAG_CENTER_INI + TAG_QRCODE_INI + cKeyQrCode + "<lmodulo>4</lmodulo>" + TAG_QRCODE_FIM + TAG_CENTER_FIM + CHR(10) //QRCODE
	cConteudo += TAG_CENTER_INI + cCondIni + TAG_NEGRITO_INI + cMsgApp + TAG_NEGRITO_FIM + cCondFim + TAG_CENTER_FIM + CHR(10)
	cConteudo += "<sl>2</sl>" 
Else	
	cConteudo += TAG_CENTER_INI + TAG_QRCODE_INI + cKeyQrCode + TAG_QRCODE_FIM + TAG_CENTER_FIM + CHR(10) //QRCODE
	cConteudo += TAG_CENTER_INI + cCondIni + TAG_NEGRITO_INI + cMsgApp + TAG_NEGRITO_FIM + cCondFim + TAG_CENTER_FIM
EndIf	

aSATImp  := {} //Zerar variavel	lei dos impostos por item

Return cConteudo

//-------------------------------------------------------------------
/*/{Protheus.doc} LjSATEnvImp
Responsável pela impressão do comprovante SAT

@param		-
@author  	Varejo
@version 	P11.8
@since   	13/01/2017
@return	lRet	
/*/
//-------------------------------------------------------------------
Static Function LjSATEnvImp(cTexto,nTotalBruto,lReimp)

Local cConteudo	:= ""												//conteudo a ser retornado
Local cLinha 		:= Replicate( "-" , nLarCup )
Local nRetImp 	:= -1												//retorno da impressora
Local nTSleep		:= 6												// Tempo do Sleep
Local nTotnFis	:= 0												// Fator não fiscal
Local nDesc   	:= 0												// Desconto calculado com fator fiscal
Local nFatorP 	:= 0												// Fator para impressão do pedido (SRCPED)
Local nFatNFis	:= 0 												// Fator não fiscal
Local aRetImp	:= {}
Local lPOS 		:= STFIsPOS()		//Pos?

Default cTexto		:= ""
Default nTotalBruto	:= 0
Default lReimp		:= .F.

LjGrvLog("SAT","Envia para impressora imprimir o comprovante SAT")   
If lPos
	STWPrintTextNotFiscal(cTexto)
	cTexto := TAG_GUIL_INI+TAG_GUIL_FIM
	STWPrintTextNotFiscal(cTexto)
Else
	If ExistFunc("LjAskSat")
		//Tratamento paleativo para impressora Bematech, ate a solucao de problema de comunicacao por parte da BEMATECH
		nRetImp := 999
		While nRetImp <> 0 .And. LjAskSat(nRetImp)
			If lReimp
				// Espera a impressora se recomunicar (Necessário após uma perda de comunicação)
				Processa({||LJSleep(nTSleep)},"Preparando impressão!") //"Aguarde. Preparando impressão!"
				nRetImp := INFTexto(cTexto,.T.)  //Envia comando para a Impressora
			Else
				nRetImp := INFTexto(cTexto)  //Envia comando para a Impressora
			EndIf
		End
	Else
		INFTexto(cTexto)  //Envia comando para a Impressora
	EndIf
	If nRetImp == 0
		cTexto := TAG_GUIL_INI+TAG_GUIL_FIM
		INFTexto(cTexto)
	EndIf
	
	// Reimpressão do cupom não fiscal (Venda-Mista)
	/* Foi adicionado na reimpressão do cupom SAT e reimpressão do cupom SCRPED em caso de venda Mista.
	Necessário pois caso haja perda de comunicação com a impressora será necessário imprimir os comprovantes.*/
	If lReimp .And. !Empty(SL1->L1_DOCPED)			
		nTotNFis := (SL1->L1_VLRLIQ - SL1->L1_FRETE + SL1->L1_DESCONT - nTotalBruto)
		nFatNFis := nTotNFis /(nTotNFis + nTotalBruto)
		nDesc   := SL1->L1_DESCONT * nFatNFis
		nFatorP := (nTotNFis - nDesc + SL1->L1_FRETE)/SL1->L1_VLRLIQ
		// Imprime cupom não fiscal
		aRetImp := Lj7ImpCNF(,nFatorP,,,,,,,,,,,,,,lReimp)
		If aRetImp[1]
			LjGrvLog( "SAT", "Reimpressao do SCRPED executada com sucesso" )
		Else
			LjGrvLog( "SAT", "Problemas na reimpressão do SCRPED" )
		EndIf
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} LJSATVlSer
Responsável pela validação do número de série do SAT

@param		
@author  	Varejo
@version 	P11.8
@since   	03/02/2017
@return		lRet	
/*/
//-------------------------------------------------------------------
Static Function LJSATVlSer()

Local lRet          := .F.
Local aSATConsultar := {}		// Retorno consultar SAT
Local cSerSatok     := SLG->LG_SERSAT
Local cMensagem		:= ""
Local lPOS          := STFIsPOS() //Pos?

If LjSatGetSO() = nil
	LjSatSetSO()
EndIf
aSatConsultar := LjSatGetSO()   //posicao 6 do array contém a série do equipamento

//Esse trecho tem o objetivo de atualizar a SLG uma única vez para manter o legado e evitar que ocorra impedimento de uso por ter SERSAT já cadastrada incorreta.
If Alltrim(SLG->LG_PAFMD5) <> 'LJSATVlSer'
	SLG->(RecLock("SLG",.F.))
	SLG->LG_SERSAT := aSatConsultar[6]
	SLG->LG_PAFMD5 := 'LJSATVlSer'
	SLG->(MsUnlock())
EndIf

If AllTrim(cSerSatok) == AllTrim(aSatConsultar[6])
	lRet := .T.
Else

	cMensagem := STR0093 + CHR(10) + CHR(13) ;  					//"O número de série do equipamento SAT é diferente da série configurada na estação."   
				+ STR0094 + aSatConsultar[6] + CHR(10) + CHR(13) ;	//"Serie do equipamento SAT conectado: "
				+ STR0095 + SLG->LG_SERSAT + CHR(10) + CHR(13) ;	//"Serie do equipamento configurada na estação (LG_SERSAT): "
				+ STR0096 + CHR(10) + CHR(13) ; 					//"Possível causa: troca de equipamento"
				+ STR0097 + CHR(10) + CHR(13) ;						//"Solução: Acessar o cadastro de estação (aba SAT) e atualizar a série do equipamento (LG_SERSAT)." 
				+ STR0098   										//"Importante: Verifique no TDN as regras para o cadastro de estação na FAQ do SAT."
	
	If lPOS
	    STFMessage("SAT", "POPUP", cMensagem )
	    STFShowMessage("SAT")           
	Else
	    MsgAlert( cMensagem, STR0003 ) // Atenção!
	EndIf  		
EndIf

Return lRet

//--------------------------------------------------------
/*/{Protheus.doc} LjSatValDll
Valida DLL do SAT
@type function
@author  	rafael.pessoa
@since   	07/02/2017
@version 	P12
@param 		
@return	lRet - Retorna se a DLL do SAT é valida
/*/
//--------------------------------------------------------
Static Function LjSatValDll()

Local cPath 		:= GETCLIENTDIR() //diretorio raiz smartclient	
Local cMsg			:= ""	
Local nStatus		:= 0 //Variavel auxiliar para rename de arquivo
Local lRet			:= .F.	

//Busca DLL no Diretório smartclient 
If File( cPath + "dllsat.dll" )
	lRet	:= .T.
Else
	If File( cPath + "bemasat.dll" ) //Valida se exite Dll Bematech para renomear para dllsat.dll
		nStatus := fRename(cPath + "bemasat.dll" , cPath + "dllsat.dll" )
		If nStatus == 0
			lRet := .T. //Arquivo renomeado com sucesso
		EndIf
	EndIf
	
	If !lRet
		cMsg := "ATENÇÃO, Não foi encontrada a dllsat.dll em " + cPath + "dllsat.dll" + CRLF + ;
				"A DLL do fabricante deverá ser renomeada para dllsat.dll e copiada para pasta SmartClient " + CRLF + ;
				"Exemplo: Bematech renomeie a BemaSat.dll para dllsat.dll"  + CRLF + ;
				"Para mais informações acesse o item Check List da FAQ do SAT em nosso portal: " + " tdn.totvs.com"
		Alert( cMsg )
		LjGrvLog( "SAT", cMsg )
	EndIf		
EndIf
 
Return lRet

//--------------------------------------------------------
/*/{Protheus.doc} LjSatMgApp
Retorna a mensagem com o nome do aplicativo leitor específico de cada Unidade Federada
@type 		function
@author 	eduardo.sales
@since  	21/02/2017
@version 	P12.1.14
@param 		
@return		cRet - Retorna mensagem com o nome do aplicativo para consulta
/*/
//--------------------------------------------------------
Static Function LjSatMgApp()

Local cRet := ""

// Mensagem com o nome do aplicativo leitor do documento fiscal para SP 
cRet := 'Consulte o QR Code pelo aplicativo "De olho na nota", disponível na AppStore (Apple) e PlayStore (Android)' 

Return cRet

//--------------------------------------------------------
/*/{Protheus.doc} LjSatVerSX5
Ajusta o SX5 para a venda SAT
@type 		function
@author 	julio.nery
@since  	15/03/2017
@version 	P11.8
@return		lRet - Sucesso ?
/*/
//--------------------------------------------------------
Function LjSatVerSX5()
Local nTam := Len(SX5->X5_TABELA)
Local lRet := .T.

SX5->(DBSetOrder(1)) //X5_FILIAL + X5_TABELA + X5_CHAVE

//Faz a inclusao da natureza do SAT na tabela SX5
If !SX5->(DbSeek(xFilial("SX5")+Padr("42",nTam)+"SATCE"))
	If SX5->(RecLock("SX5",.T.))
		SX5->X5_FILIAL	:= xFilial("SX5")
		SX5->X5_TABELA	:= "42"
		SX5->X5_CHAVE	:= "SATCE"
		SX5->X5_DESCRI	:= "Venda SAT"
		SX5->(MSUnlock())
		LjGrvLog(Nil,"Inclusao da Natureza do SAT no SX5")
	EndIf
EndIf

//Faz a inclusao da serie do SAT na tabela SX5 para evitar erro na finalização da venda
If !SX5->(DbSeek(xFilial("SX5")+Padr("01",nTam)+AllTrim(LjGetStation("SERIE"))))
	
	nTam := TamSX3("L1_DOC")[1] //Captura o tamnanho para preencher com uma numeração
	If SX5->(RecLock("SX5",.T.))
		SX5->X5_FILIAL	:= xFilial("SX5")
		SX5->X5_TABELA	:= "01"
		SX5->X5_CHAVE	:= AllTrim(LjGetStation("SERIE"))
		SX5->X5_DESCRI	:= StrZero(1, nTam )
		SX5->(MSUnlock())
		LjGrvLog(Nil,"Inclusao da série (configurado no LG_SERIE) do SAT no SX5")
		Conout("Inclusao da série (configurado no LG_SERIE) do SAT no SX5")
	EndIf
EndIf

Return lRet

//--------------------------------------------------------
/*/{Protheus.doc} LjSatVldSX
Validação da aplicação dos campos necessários no SAT
@type 		function
@author 	julio.nery
@since  	21/03/2017
@version 	P2
@return		lRet - prossegue ?
/*/
//--------------------------------------------------------
Function LjSatVldSX()
Local lRet	:= .T.
Local cMsg	:= ""

DbSelectArea("SFT")
DbSelectArea("SF3")

If !(SFT->(ColumnPos("FT_NFISCAN")) > 0 .And. SF3->(ColumnPos("F3_NFISCAN")) > 0)
	cMsg := " O(s) campo(s) F3_NFISCAN e/ou FT_NFISCAN não existe(m) na base de dados." + CHR(13) +;
			" Por favor, atualize seu dicionário de dados efetuando as alterações" +;
			" necessários para a criação do(s) campo(s), aplique o UPDDISTR ou " +;
			" acesse o link http://tdn.totvs.com/display/PROT/TTZKUZ_DT_CANCELAMENTO_SAT para criação manual dos campos" + CHR(13) +;
			" Cancelamento não será efetuado! "

	If IsBlind()
		Conout(cMsg)
	Else
		STPosMSG( "Atualização de Dicionário" , cMsg, .T., .F., .F.)
	EndIf

	LjGrvLog(Nil,cMsg)
	lRet := .F.
EndIf

Return lRet

//----------------------------------------------------------
/*/{Protheus.doc} LjSefazSat
Consulta as vendas SAT que foram enviadas para SEFAZ
@type	Function
@param	cNserieSat	- Numero de Serie do Equipamento SAT (Ex: 999999999)
@param	cDtIni		- Data Inicial da Pesquisa (Ex: DDMMAAAA = 01122016)
@param	cDtFim		- Data Final da Pesquisa (Ex: DDMMAAAA = 01122016)
@param	cChave		- Código gerado na retaguarda da SEFAZ para utilizar no WebService
@param	cUF			- Código do Estado (Ex: SP = "35")
@param	cVerLayout	- Versão do Layout do Cupom (Ex: "0.06")
@author bruno.inoue
@since  21/02/2017
@return	aCfeInfo - [1] - Venda
				   [2] - Cancelamento
					   [1][1] > Tipo da Venda (Ex: "Movimento" ou "Cancelamento")
					   [1][2] > Chave da Venda (CFe35160611111111111111591234567890001049048855) 
					   [1][3] > Doc (000104) 
					   [1][4] >	Situação (Processado com Sucesso)				
/*/
//----------------------------------------------------------
Function LjSefazSat(cNserieSat,cDtIni,cDtFim,cChave,cUF,cVerLayout)

Local oNfe			:= Nil	//Objeto do WebService SEFAZ
Local cCfeDadosMsg	:= ""	//XML de envio para consulta na SEFAZ
Local lConsult		:= .F.	//Retorno da consulta no WebService
Local cXml			:= ""	//XML de retorno da consulta da SEFAZ
Local oExtrato		:= Nil	//Objeto para Parse do XML de retorno
Local lRet			:= .T.	//Validacao de dados para prosseguir
Local cXPath		:= ""	//Caminho do Lote
Local cXPath2		:= ""	//Caminho do Cfe
Local nLote			:= 0	//Contador Lote
Local nCfe			:= 0	//Contador Cfe
Local aCfeInfo		:= {}	//Array de Retorno da consulta da SEFAZ
Local bOldError		:= Nil	//Bloco de erro caso ocorre algum problema
Local aInfoVenda	:= {}	//Todas vendas
Local aInfoCanc		:= {}	//Todos cancelamentos

Default cNserieSat	:= ""	//Numero de serie do equipamento
Default cDtIni		:= ""	//Data inicio da consulta
Default cDtFim		:= ""	//Data final da consulta 
Default cChave		:= ""	//Token de acesso as informações das vendas
Default cUF			:= "35"	//Codigo do UF do Estado para a consulta
Default cVerLayout	:= ""	//Versao do Layout

bOldError := ErrorBlock( {|x| LjVerIfErro(x) } ) // Code-Block de erro
BEGIN SEQUENCE
	If Empty(cNserieSat) .Or. Empty(cDtIni) .Or. Empty(cDtFim) .Or. Empty(cChave);
	   .Or. Empty(cUF) .Or. Empty(cVerLayout)
	   lRet := .F.
	EndIf
	
	If lRet
		If AllTrim(cUF) <> "35"
			lRet := .F.
		EndIf 
	EndIf
	
	If lRet
		cDtIni := cDtIni + "000000" 
		cDtFim := cDtFim + "235959"
		oNfe := WSCfeConsultaLotes():New()
		
		cCfeDadosMsg := "<![CDATA["
		cCfeDadosMsg += '<consLote xmlns="http://www.fazenda.sp.gov.br/sat" versao="'+cVerLayout+'">'
		cCfeDadosMsg += "<nserieSAT>"  		+ cNserieSat + "</nserieSAT>" 		//NUMERO DE SERIE DO SAT  SEM O DIGITO VERIFICADOR
		cCfeDadosMsg += "<dhInicial>"  		+ cDtIni	 + "</dhInicial>" 		//DATA INICIAL DA CONSULTA FORMATO DDMMAAAAHHMMSS
		cCfeDadosMsg += "<dhFinal>"    		+ cDtFim   	 + "</dhFinal>"   		//DATA FINAL   DA CONSULTA FORMATO DDMMAAAAHHMMSS
		cCfeDadosMsg += "<chaveSeguranca>" 	+ cChave 	 + "</chaveSeguranca>"  //CHAVE DE SEGURANÇA PARA A CONSULTA NO SEFAZ 36 DIGITOS ALFANUMERICO
		cCfeDadosMsg += "</consLote>"                                           //OBS. A CHAVE TEM QUE SER IGUAL A GERADA PELO SEFAZ COM OS IFENS
		cCfeDadosMsg += "]]>"
		
		lConsult := oNfe:ConsultarLotesEnviados(cCfeDadosMsg,cUF,cVerLayout) //ENVIA OS DADOS PARA O SEFAZ
		If lConsult
			cXml := EncodeUtf8( oNfe:CCFECONSULTARLOTESRESULT )
			LjGrvLog("LOTE_SEFAZ", "Tamanho do retorno do XML: ", Len(cXml))
			oExtrato := TXMLManager():New()
			lRet := oExtrato:Parse( cXML )
			If lRet
				While .T.
					nLote++
					cXPath := "/resLote/Lote[" + cValToChar(nLote) + "]"
					If OEXTRATO:XPathHasNode( cXPath )
						While .T.
							nCfe++
							cXPath2 := "/resLote/Lote[" + cValToChar(nLote) + "]/InfCfe/Cfe[" + cValToChar(nCfe) + "]"
							If OEXTRATO:XPathHasNode( cXPath2 )
								If OEXTRATO:XPathGetNodeValue( cXPath  + "/TipoLote" ) <> "Cancelamento"
									aAdd(aInfoVenda, ;
											{OEXTRATO:XPathGetNodeValue( cXPath  + "/TipoLote" 	),;	
											 OEXTRATO:XPathGetNodeValue( cXPath2 + "/Chave" 	),;	
											 OEXTRATO:XPathGetNodeValue( cXPath2 + "/nCupom" 	),;	
											 OEXTRATO:XPathGetNodeValue( cXPath2 + "/Situacao" 	)};
										)
								Else	
									aAdd(aInfoCanc, ;
											{OEXTRATO:XPathGetNodeValue( cXPath  + "/TipoLote" 	),;	
											 OEXTRATO:XPathGetNodeValue( cXPath2 + "/Chave" 	),;	
											 OEXTRATO:XPathGetNodeValue( cXPath2 + "/nCupom" 	),;	
											 OEXTRATO:XPathGetNodeValue( cXPath2 + "/Situacao" 	)};
										)
								EndIf
							Else
								nCfe := 0
								Exit		
							EndIf		
						EndDo
					Else
						nLote := 0
						Exit
					EndIf
				EndDo
				aAdd(aCfeInfo,aInfoVenda)	//Vendas
				aAdd(aCfeInfo,aInfoCanc)	//Cancelamento
			EndIf
		Else
			MsgAlert(STR0099) //"Não foi possível se conectar no servidor da SEFAZ. Tente novamente."
		EndIf
	EndIf	
END SEQUENCE
ErrorBlock( bOldError )

Return aCfeInfo

//----------------------------------------------------------
/*/{Protheus.doc} LjVerifErro
Efetua tratamento caso ocorra erro no BEGIN SEQUENCE
@type 	Function
@author bruno.inoue
@since  21/02/2017
@return lRet 		
/*/
//----------------------------------------------------------
Static Function LjVerifErro( e )
Local lRet := .F.	// Retorno da funcao 

If e:gencode > 0  
	Conout( "Ocorreu o erro: " + e:DESCRIPTION ) 
	Conout( "Pilha de chamada: " + e:ERRORSTACK ) 
	MsgAlert(STR0100) //"Ocorreu uma inconsistência com a tratativa das informações ao recuperar os dados dos Lotes da SEFAZ."
    lRet := .T.
    Break
Endif  

Return lRet

//--------------------------------------------------------
/*/{Protheus.doc} LjSatFinCnc
Usada para finalizar um cancelamento que foi interrompido
@type 		function
@author 	julio.nery
@since  	10/04/2017
@version 	P11.8
@return		lRet - prossegue ?
/*/
//--------------------------------------------------------
Function LjSatFinCnc(lClearSessao)
Local aRet		:= {}
Local cPass		:= STFGetStation("CODSAT",,.F.) 		//Retorna o código de ativação do SAT
Local cCOd		:= ""
Local lRet		:= .F.
Local cArqSessao:= GetClientDir() + "sessaosat.txt"

Default lClearSessao := .F.

If !lClearSessao
	LjGrvLog( "SAT", "Processo de Recuperacao do Cancelamento da Venda - Inicio " )
	cCOd := GetPvProfString("SAT","SESSAO","",cArqSessao )
	LjGrvLog( "SAT", "Codigo da sessao recuperado do arquivo:"+cArqSessao, cCOd )
	
	aRet := GetConsNS()
	If Len(aRet) == 0
		aRet := LJSATComando({"12","ConsultarNumeroSessao",LJSATnSessao(), cPass,cCOd})
		SetConsNS(aRet)
	EndIf
	
	LjGrvLog( "SAT", "Tamanho do array retornado do comando enviado ao SAT - aRetorno : ", Len(aRet))
	
	If Len(aRet) > 2 .And. Val(aRet[2]) == 7000
		LjGrvLog( "SAT", "Cancelamento recuperado do equipamento com sucesso" )
		lRet := .T.
	EndIf
EndIf

If lClearSessao .Or. !lRet
	SetConsNS()
	WritePProString("SAT","SESSAO","", cArqSessao)
	LjGrvLog( "SAT", "Processo de Recuperacao do Cancelamento de Venda - Fim" )
EndIf

Return lRet

//--------------------------------------------------------
/*/{Protheus.doc} LjSaCtrCnc
Usada para fazer o controle de cancelamento, para 
evitar problemas de queda de energia no cancelamento
- Criado em arquivo pois no meio do processo existe um 
controle de transação e ao derrubar o server volta 
qualquer alteração do BD

@type 		function
@author 	julio.nery
@since  	10/04/2017
@version 	P11.8
@return		lRet - prossegue ?
/*/
//--------------------------------------------------------
Function LjSaCtrCnc(lCria,	lDeleta, lRead , lWrite,;
					cStatus)
Local cPath	:= GetClientDir()
Local cNome := "LjSaCtrCnc.pac"
Local nHndTXT:= 0
Local nTamanho:= 0
Local cRet	:= ""
Local cSeek	:= ""

Default lCria	:= .F.
Default lDeleta := .F.
Default lRead	:= .F.
Default lWrite	:= .F.
Default cStatus	:= ""

LjGrvLog("SAT_CTRL_DLT","Inicia Controle de Arquivo de Cancelamento SAT")

If lCria .Or. lDeleta
	If File(cPath + cNome)
		LjGrvLog("SAT_CTRL_DLT","Deleta arquivo de controle de cancelamento [" + cPath + cNome + "] ")
		If FErase(cPath + cNome) <> -1
			LjGrvLog("SAT_CTRL_DLT","Deleta arquivo de controle de cancelamento [" + cPath + cNome + "] ")
		Else
			LjGrvLog("SAT_CTRL_DLT","Arquivo de controle de cancelamento NÃO DELETADO [" + cPath + cNome + "] ")
		EndIf
	EndIf
	
	If lCria
		nHndTXT := FCREATE(cPath + cNome)
		If nHndTXT > 0							    
			LjGrvLog("SAT_CTRL_DLT","Arquivo de log de cancelamento criado : [" + cPath + cNome + "]")
			FCLOSE( nHndTXT )
		Else
			LjGrvLog("SAT_CTRL_DLT","Erro na criação do arquivo de log de cancelamento - arquivo : [" + cPath + cNome + "]")
		EndIf
	EndIf
EndIf

If (lRead .Or. lWrite) .And. (File(cPath + cNome))
	nHndTXT := FOpen(Upper(cPath + cNome),FO_READWRITE+FO_EXCLUSIVE)
	
	If nHndTXT > 0
		If lRead
			nTamanho := FSeek(nHndTXT,0,FS_END)
			FSeek(nHndTXT,0,FS_SET)
			cRet := FReadStr(nHndTXT,nTamanho)
			LjGrvLog("SAT_CTRL_DLT","Arquivo " + cNome + " lido - Retorno [" + cRet + "]")

		ElseIf lWrite .And. ! Empty(cStatus)			
			//Necessário para o Seek após a leitura do arquivo
			cSeek := "|" + SL1->L1_FILIAL + "|" + SL1->L1_PDV + "|" + SL1->L1_DOC
			fWrite(nHndTXT,cStatus + cSeek)
			LjGrvLog("SAT_CTRL_DLT","Arquivo " + cNome + " escrito - Conteúdo [" + cSeek + "]")
		EndIf
		
		FCLOSE( nHndTXT )
	EndIf
EndIf

LjGrvLog("SAT_CTRL_DLT","Fim Controle de Arquivo de Cancelamento SAT")

Return cRet

//--------------------------------------------------------
/*/{Protheus.doc} LjSaTraCtr
Faz o tratamento do conteudo do arquivo LjSaCtrCnc.pac
@type 		function
@author 	julio.nery
@since  	10/04/2017
@version 	P11.8
@return		lRet - prossegue ?
/*/
//--------------------------------------------------------
Function LjSaTraCtr(cStatus)
Local aRet	:= {"","","",""} //1 - Status / 2 - Filial / 3 - PDV /4 - Documento (L1_DOC)
Local cSep	:= "|"

If ! Empty(cStatus) 
	aRet	:= StrToKArr(cStatus,cSep)
	aRet[1]	:= Alltrim(aRet[1])
EndIf

Return aRet

//--------------------------------------------------------
/*/{Protheus.doc} LjSatAjTab
Faz a gravação dos dados da venda cancelada
@type 		function
@author 	julio.nery
@since  	13/04/2017
@version 	P11.8
@return		lRet - prossegue ?
/*/
//--------------------------------------------------------
Function LjSatAjTab(lFront	,	lLoja		,	lPos	,	cNFisCanc,;
					cLiMsg	,	OEXTRATOSAT	)
Local cDocVenda		:= ""

Default lFront		:= nModulo == 23 .And. !(ExistFunc("STFIsPOS") .AND. STFIsPOS())
Default lLoja		:= nModulo == 12
Default lPos		:= ExistFunc("STFIsPOS") .AND. STFIsPOS()
Default cNFisCanc	:= ""
Default cLiMsg		:= ""
Default OEXTRATOSAT := NIL

If lFront 
	If SL1->(RecLock("SL1",.F.))
		SL1->L1_SITUA := "00"
		SL1->L1_STORC := "A"
		SL1->(MsUnlock())
		
		If OEXTRATOSAT <> NIL
			cDocVenda := OEXTRATOSAT:XPathGetNodeValue( "/CFe/infCFe/ide/nCFe" )
		Else
			cDocVenda := SL1->L1_DOC
		EndIf
		
		cLiMsg := SL1->L1_NUMORIG+"|"+ cDocVenda +"|"+SL1->L1_PDV+"|"+cNfisCanc 	// Monta mensagem para cancelamento na Retaguarda via SLI
	Else
		LjGrvLog("SAT","Sem lock na SL1")
	EndIf

	If !Empty(cLiMsg)
		FR271BGerSLI("    ", "CAN", cLiMsg, "NOVO")
	EndIf
	FR271BCancela()
ElseIf lLoja
	//chamar o cancelamento do livro fiscal
	If LJCancSAT(SL1->L1_DOC, SL1->L1_SERIE,cNFisCanc)
		If SL1->(RecLock("SL1",.F.))
			SL1->L1_DOC		:= ""
			SL1->L1_SERIE		:= ""
			SL1->L1_ESPECIE	:= ""
			SL1->L1_SERSAT	:= ""
			SL1->L1_KEYNFCE	:= ""
			SL1->L1_SITUA		:= ""
			SL1->(MsUnlock())
		EndIf
	Else
		If SL1->(RecLock("SL1",.F.))
			SL1->L1_SITUA	:= "ER"
			SL1->(MsUnlock())
		EndIf
	EndIf
	
ElseIf lPOS
	If SL1->(RecLock("SL1",.F.))
		SL1->L1_SITUA := "00"
		SL1->L1_STORC := "C"
		SL1->(MsUnlock())
	EndIf
	STDCSRequestCancel( SL1->L1_NUM , Nil, cNFisCanc )					
EndIf

Return NIL

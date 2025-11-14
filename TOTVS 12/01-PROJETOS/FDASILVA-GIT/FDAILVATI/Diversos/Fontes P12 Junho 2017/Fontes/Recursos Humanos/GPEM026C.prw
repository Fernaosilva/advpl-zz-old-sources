#Include 'Protheus.ch'
#INCLUDE "GPEM026.CH"
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GPEM026C ³ Autor ³ Gabriel de Souza Almeida                    ³ Data ³ 04/01/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funções para envio de Aviso Prévio... ao TAF                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                       ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³Chamado³Motivo da Alteracao                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Gabriel A.   ³04/01/2016³                ³TUCT15 ³Criação da função inclusão e alteração de avi³±±
±±³             ³          ³                ³       ³so Prévio                                    ³±±
±±³Marcia Moura ³08/09/2016³                ³TVZVHZa ³Alteracao do evento, para que gere o codigo ³±±
±±³             ³          ³                ³        ³unico ao inves da matricula para identificar³±±
±±³             ³          ³                ³        ³o funcionario no TAF                        ³±±
±±³Marcos Cout. ³17/05/2017³ DRHESOCP-278   ³        ³Criação do evento S-2298 do eSocial - Reint ³±±
±±³Marcos Cout. ³26/05/2017³ DRHESOCP-282   ³        ³Criação do evento S-2299 do eSocial - Deslig³±±
±±³Marcos Cout. ³01/06/2017³ DRHESOCP-320   ³        ³Criação do evento S-2299 do eSocial         ³±±
±±³             ³          ³                ³        ³S-2299 - Desligamento Coletivo              ³±±
±±³Marcos Cout. ³02/06/2017³DRHESOCP-331    ³        ³Ajustes para geração de LOG. Evento         ³±±
±±³             ³          ³                ³        ³S-2299 - Desligamento Coletivo.             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fAvsPrvEso    ³ Autor ³ Gabriel A.      ³ Data ³ 05/01/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Função que gera o XML de aviso prévio para integração com o³±±
±±³          ³ TAF                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fAvsPrvEso(nOpca,lCanc,aDados)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GPEM026B                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fAvsPrvEso(nOpca,aDados,oGridAvPrv)

	Local aFilInTaf := {}
	Local aArrayFil := {}
	Local cFilEnv := ""
	Local cXml := ""
	Local nI := 0
	Local cMsgErro:= ""
	Private aErros := []
	
	fGp23Cons(@aFilInTaf, @aArrayFil)
	cFilEnv := aFilInTaf[1,2]
	
	For nI := 1 To oGridAvPrv:Length()
		oGridAvPrv:GoLine(nI) //Posiciona objeto na linha corrente
		
		If (oGridAvPrv:IsUpdated(nI) .And. !oGridAvPrv:IsDeleted()) .Or. nOpca == 5 //Verifica se a linha foi modificada e não está deletada
			
			If nOpca <> 5
				cXml +=	'<eSocial>'
				cXml +=		'<evtAvPrevio>'
				cXml +=			'<ideVinculo>'
				cXml +=				'<cpfTrab>' + AllTrim(SRA->RA_CIC) + '</cpfTrab>'
				cXml +=				'<nisTrab>' + AllTrim(SRA->RA_PIS) + '</nisTrab>'
				cXml +=				'<matricula>' + SRA->RA_CODUNIC + '</matricula>'
				cXml +=			'</ideVinculo>'
				cXml +=			'<infoAvPrevio>'
				If Empty(oGridAvPrv:GetValue("RFY_DTCAP"))
					cXml +=			'<detAvPrevio>'
					cXml +=				'<dtAvPrv>' + Dtos(oGridAvPrv:GetValue("RFY_DTASVP")) + '</dtAvPrv>'
					cXml +=				'<dtPrevDeslig>' + Dtos(oGridAvPrv:GetValue("RFY_DTPJAV")) + '</dtPrevDeslig>'
					cXml +=				'<tpAvPrevio>' + oGridAvPrv:GetValue("RFY_TPAVIS") + '</tpAvPrevio>'
					cXml +=				'<observacao>' + FwNoAccent(oGridAvPrv:GetValue("RFY_OBSAV")) + '</observacao>'
					cXml +=			'</detAvPrevio>'
				Else
					cXml +=			'<cancAvPrevio>'
					cXml +=				'<dtCancAvPrv>' + Dtos(oGridAvPrv:GetValue("RFY_DTCAP")) + '</dtCancAvPrv>'
					cXml +=				'<observacao>' + FwNoAccent(oGridAvPrv:GetValue("RFY_OBSCAP")) + '</observacao>'
					cXml +=				'<mtvCancAvPrevio>' + oGridAvPrv:GetValue("RFY_TPCAP") + '</mtvCancAvPrevio>'
					cXml +=			'</cancAvPrevio>'
				EndIf
				cXml +=			'</infoAvPrevio>'
				cXml +=		'</evtAvPrevio>'
				cXml +=	'</eSocial>'
			Else //Exclusão
				//InExc3000(cXml,ctpEvento,cRecibo,cCpf,cPis,lFol,cIndApur,cPerApur)
				InExc3000(@cXml,'S-2250',(SRA->RA_CIC+SRA->RA_CODUNIC+Dtos(oGridAvPrv:GetValue("RFY_DTASVP"))),SRA->RA_CIC,SRA->RA_PIS,,)
			EndIf
			
			If nOpca <> 5 .And. !oGridAvPrv:IsDeleted(nI)
				aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S2250")
				lRet:= IIF(aErros[1]!='000026',.F.,.T.)
			Else
				aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S3000")
			EndIf
			
			If Len( aErros ) > 0
				FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
				fEFDMsgErro(cMsgErro)
				If aErros[1]!='000026'
					aAdd(aDados, cMsgErro)
				EndIf
			EndIf
		EndIf
	Next nI
	If !Empty(cXml) .Or. lRet
		fEFDMsg()
	EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fInt2298 ³ Autor ³ Alessandro Santos     ³ Data ³ 14/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por integrar as acoes realizadas na roti³±±
±±³          ³ na de Reintegracao GPEA810 com o ambiente TAF.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±³          ³ Na rotina GPEA810 - Reintegracao de Funcionarios - S2820   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aInfoTaf - Array com informacoes de reintegracao.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fInt2298(aInfoTaf,aErros,cReg)

	Local aArea := GetArea()
	Local aFilInTaf := {}
	Local aArrayFil := {}
	Local cFilEnv := ""	
	Local cXml := ""
	Local cTipoReint := ""
	Local lGravou 			:= .T.
	Local cTrabVincu 	:= "101|102|103|104|105|106|301|302|303|306|307|309" //Trabalhador com vinculo
	Local cCatEFD
	Default cReg := "S2298"
	
	fGp23Cons(@aFilInTaf, @aArrayFil)
	cFilEnv := aFilInTaf[1,2]
	
	//Geracao do evento S2298
	If !Empty(cFilEnv)
	
		If( Len(aInfoTaf[4]) == 2 ) 
			cTipoReint := SubStr(aInfoTaf[4], 1,1) //Recupera só a 1a posicao
		Else
			cTipoReint := aInfoTaf[4]
		EndIf
	
		cCatEFD := AllTrim(SRA->RA_CATEFD)
	
		If (cCatEFD $ '101*102*103*104*105*106*301*302*303*306*307*309')
			cXml +=	'<eSocial>'
			cXml +=		'<evtReintegr>'
			cXml +=			'<ideVinculo>'
			cXml +=				'<cpfTrab>' + AllTrim(SRA->RA_CIC) + '</cpfTrab>'
			cXml +=				'<nisTrab>' + AllTrim(SRA->RA_PIS) + '</nisTrab>'
			cXml +=				'<matricula>' + SRA->RA_CODUNIC + '</matricula>'
			cXml +=			'</ideVinculo>'
			cXml +=			'<infoReintegr>'
			cXml +=				'<tpReint>' + cTipoReint + '</tpReint>'
			cXml +=				'<nrProcJud>' + aInfoTaf[5] + '</nrProcJud>'
			cXml +=				'<nrLeiAnistia>' + aInfoTaf[6] + '</nrLeiAnistia>'
			cXml +=				'<dtEfetRetorno>' + Dtos(aInfoTaf[7]) + '</dtEfetRetorno>'
			cXml +=				'<dtEfeito>' + Dtos(aInfoTaf[8]) + '</dtEfeito>'
			cXml +=				'<indPagtoJuizo>' + IIf(SubStr(aInfoTaf[4],2,1) == "A","S","N") + '</indPagtoJuizo>'
			cXml +=			'</infoReintegr>'
			cXml +=		'</evtReintegr>'
			cXml +=	'</eSocial>'
			
			aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S2298")
			
			If Len(aErros) > 0
				MsgAlert(OemToAnsi(STR0035) + SRA->RA_MAT + OemToAnsi(STR0036) + aErros[1], OemToAnsi(STR0001) ) 			//  "Atencao"
				lGravou := .F.
			Endif
		EndIf
		
	EndIf
	
	RestArea(aArea)

Return lGravou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fInt2299   ³ Autor ³ Marcos Coutinho      ³ Data ³ 20/05/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao responsavel por realizar a integracao de dados gera_³±±
±±³          ³ dos na rescicao com o TAF. Evento S-2299 - Desligamento    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±³          ³ Na rotina GPEM040 - Rescisao de Funcionario S-2299         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oModel   - Array com informacoes de rescisao.              ³±±
±±³          ³ aErros   - Variavel responsavel por armazenar os erros     ³±±
±±³          ³ cReg     - Codigo do evento em questao                     ³±±
±±³          ³ cCodDslg - Codigo do eSocial de Desligamento               ³±±
±±³          ³ cTpRes   - 1 = Rescisao Simples / 2 = Rescisao Coletiva    ³±±
±±³          ³ aPd      - Array com as verbas do desligamento coletivo    ³±±
±±³          ³ dDataRes - Data do Aviso Previo do funcionario (Coletivo)  ³±±
±±³          ³ cDiaInde - Dias de Aviso indenizado (Coletivo)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fInt2299( oModel, aErros, cReg, cCodDslg, cTpRes, aPd, dDataRes, cDiaInde )

	Local aArea 		:= GetArea()
	Local aAreaCTT 		:= {} //Centro de Custo
	Local aAreaRHR 		:= {} //Plano de Saude
	Local aAreaSRV 		:= {} //Verbas
	Local aAreaRAZ 		:= {} //Multiplos Vinculos
	Local aFilInTaf 	:= {}
	Local aArrayFil 	:= {}
	Local cFilEnv 		:= ""	
	Local cXml 			:= ""
	Local cTipoReint 	:= ""
	Local lGravou 		:= .T.
	Local cTrabVincu 	:= "101|102|103|104|105|106|301|302|303|306|307|309" //Trabalhador com vinculo
	Local cCatEFD
	Local oGrid 		
	Local oModelSRG	
	
	Local nI 			:= 0
	Local nY 			:= 0
	Local aErros 		:= {}
	Local aCodBenef 	:= {}
	Local nPerPens		:= 0
	Local cMtvDeslig 	:= ""
	Local aCC 			:= fGM23CTT()
	Local aEstb 		:= fGM23SM0()
	Local cTpInscr		:= ""
	Local cInscr 		:= ""
	Local nPosEstb		:= 0
	Local lSemFilCTT 	:= .F.
	Local lSemFilSRV 	:= .F.
	Local nPosPd 		:= 0
	Local nPosValor 	:= 0
	Local nPosHoras 	:= 0
	Local cVerba		:= ""
	Local aVerba 		:= {}
	Local aColsAux 		:= {}
	Local cIntegra 		:= ""
	Local aASO 			:= {}
	Local cSimples 		:= ""
	Local cIndSimp 		:= ""
	Local nValor 		:= 0
	Local nPensao		:= 0
	Local dDtProj 		:= ""
	Local cStatus 		:= ""
	Local cStat   		:= ""
	Local cCpf			:= ""
	Local lRet 			:= .T.
	Local aCols 		:= {}
	Local	nPosPd 
	Local	nPosValor 
	Local nPosHoras
	Local cLogRub 		:= ""
	Local aDadosRAZ 	:= {}
	Local aDadosCCT 	:= {}
	Local aDadosSRV 	:= {}
	Local aDadosRHR 	:= {}
	Local cCodLot 		:= ""
	Local cCodRubr		:= ""
	Local cIdeRubr		:= ""
	Local lGeraCod		:= .F.
	Local nQtd 			:= 1 
	Local nZ 			:= 0
	Local nX 			:= 0
	Local nW 			:= 0
	Local nOperation := oModel:GetOperation()  
	Local cFilPlaS 	:= ""
	Local cMatPlaS 	:= ""
	Local cCFOPlaS 	:= ""
	Local cCDEPlaS 	:= ""
	Local cPDPlaS  	:= ""
	Local cVLRPlaS 	:= ""
	Local cMsgErro:= ""
	Default cReg 		:= "S2299"
	
	//------------------------
	//| Tipo Rescisao Simples
	//| Caso a chamada da funcao tenha vindo da GPEM040()
	//----------------------------------------------------
	If( cTpRes == "1" ) .And. nOperation != 5
		oGrid 		:= oModel:GetModel('GPEM040_MGET')
		oModelSRG	:= oModel:GetModel('GPEM040_MSRG')
	
		fGp23Cons(@aFilInTaf, @aArrayFil)
		cFilEnv := aFilInTaf[1,2]
		
		//----------------
		//| Evento S-2299
		//| Inicio da geracao do evento de desligamento
		//----------------------------------------------
		If !Empty(cFilEnv)
	
			//------------------------
			//| Verificacao de Filial 
			//| Verificar o compartilhamento das tabelas CTT e SRV
			//--------------------------------------------------------------			
			If FWModeAccess("CTT", 1) == "C" .AND. FWModeAccess("CTT", 2) == "C" .AND. FWModeAccess("CTT", 3) == "C" //CTT compartilhada
				lSemFilCTT := .T.
			EndIf
		
			//-----------------------------
			//| Varrendo o grid das verbas 
			//| Looping para centralizar dentro do aCols as rubricas iguais
			//--------------------------------------------------------------
			For nI := 1 To oGrid:Length()
				oGrid:GoLine(nI)
				
				//--------------------------------
				//| Montagem da chave de pesquisa
				//| Realiza a montagem da chave de auxilio para localizar registro
				//----------------------------------------------------------------- 
				cChaveCCPD	:= oGrid:GetValue("RR_CC") + oGrid:GetValue("RR_PD")
				cChaveCC		:= oGrid:GetValue("RR_CC")
				
				nPosCCPD		:= Ascan( @aCols,{|X| X[1] == cChaveCCPD })
				nPosCC		:= Ascan( @aCols,{|X| X[12] == cChaveCC })				
				
				//----------------------------------
				//| Centro de Custo x Verba/Rubrica 
				//| Realiza o filtro para saber se a verba incide IRRF
				//| Seleciona a Verba dentro do SRA e pega seus respectivos dados
				//| Seleciona o CC    dentro da CTT e pega seus respectivos dados  
				//----------------------------------------------------------------
				If( !PosSrv( oGrid:GetValue("RR_PD"), SRA->RA_FILIAL, "RV_INCIRF" ) $ "31*32*33*34*35*51*52*53*54*55*81*82*83" )
					//--------------------
					//| Verbas / Rubricas
					//| Guarda a area atual, entra na SRV e recupera os dados da verba
					//------------------------------------------------------------------
					aAreaSRV := GetArea()
					DBSelectArea("SRV")
					SRV->(DbSetOrder(1))
					If( SRV->( dbSeek( oModelSRG:GetValue("RG_FILIAL") + oGrid:GetValue("RR_PD")  ) ) )
					
						//Tratamento de compartilhamento da tabela SRV
						If Empty(SRV->RV_FILIAL)
							lSemFilSRV := .T.
						Else 
							lGeraCod := .T.
						EndIf	
						
						If lGeraCod
							cIdeRubr := SRV->RV_FILIAL
						Else
							cIdeRubr := ""
						Endif
					
						cCodRubr := SRV->RV_COD		//Codigo  da Rubrica
						cPrcRubr :=	SRV->RV_PERC	//Percent da Rubrica
						
						//----------------------------------------
						//| Recuperar a natureza da verba
						//| Se estiverem vazias, vão para a geração do log
						//-------------------------------------------------
						If Empty( SRV->RV_NATUREZ )
							If( Len(aErros) == 0 )
								aAdd(aErros, OemToAnsi( STR0054 ))
							Else
								aAdd(aErros, SRV->RV_COD + " - " + AllTrim( SRV->RV_DESC ) )
							EndIf
						ElseIf( SRV->RV_NATUREZ == "9219" )
							//-----------------
							//| Plano de Saude 
							//| Se a verba corrente tiver natureza de rubrica '9219' de plano de saude
							//| Entra na tabela RHR - Plano de Saude, localiza o registro do funcionário
							//| Verifica se o registro foi integrado com a folha, se sim: alimenta array
							//---------------------------------------------------------------------------
							aDadosRHR := GetAssMed( oModelSRG:GetValue("RG_FILIAL"), oModelSRG:GetValue("RG_MAT"), "S016" )
						EndIf
						
					EndIf
					RestArea(aAreaSRV)
				
					//------------------------------------------------
					//| Centro de Custo
					//| Guarda a area atual, entra na CTT e recupera os dados do cc
					//---------------------------------------------------------------
					aAreaCTT := GetArea()
					DBSelectArea("CTT")
					CTT->(DbSetOrder(1))
					If( CTT->( dbSeek( oModelSRG:GetValue("RG_FILIAL") + oGrid:GetValue("RR_CC")  ) ) )
						cCodLot := IIf(lSemFilCTT, CTT->CTT_CUSTO, CTT->CTT_FILIAL+CTT->CTT_CUSTO )
						cTpInsc := CTT->CTT_TIPO2	// Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
						cNrInsc := CTT->CTT_CEI		// Codigo da inscricao 
						cTpLot  := CTT->CTT_TPLOT	// Tipo de Lotação (?!?)
					EndIf
					
					If EMPTY(cTpInsc) .OR. EMPTY(cNrInsc)
						nPosEstb 	:= aScan(aEstb, {|x| x[1] == ALLTRIM(SRA->RA_FILIAL)})
						If nPosEstb > 0
							cTpInsc:= aEstb[nPosEstb,3]
							cNrInsc	:= aEstb[nPosEstb,2]
						EndIf
					EndIf 	
						
					aAdd(aDadosCCT, {CTT->CTT_CUSTO, cTpInsc, cNrInsc, cCodLot  } )
					RestArea(aAreaCTT)
	
					//------------------------------------------------
					//| Array de Dados
					//| Montagem do array com os dados a utilizar para o XML
					//-------------------------------------------------------
					If( nPosCCPD > 0 )
						aCols[nPosCCPD, 17] += oGrid:GetValue("RR_VALOR")	//Incrementa Valor
						aCols[nPosCCPD, 18] := aCols[nPosCCPD, 18] + 1	  	//Incrementa Contador	
					Else
						aAdd(aCols, { 	oGrid:GetValue("RR_CC")+ oGrid:GetValue("RR_PD"),;	//01 - Chave para pesquisa (CC+PD)
											"Dados da Verba",;											//02 - Separador - Verbas/Rubricas
											cCodRubr,;														//03 - Codigo da Rubrica
											cIdeRubr,;														//04 - Ident   da Rubrica
											cPrcRubr,;														//05 - Percent da Rubrica
											"Dados do CC",;												//06 - Separador - Centro de Custo
											cCodLot,;														//07 - Codigo da Lotação
											cTpInsc,;														//08 - Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
											cNrInsc,;														//09 - Codigo da inscricao 
											cTpLot,;															//10 - Tipo de Lotação (?!?)
											"Dados da Grid",;												//11 - Separador - Centro de Custo
											oGrid:GetValue("RR_CC"),;									//12 - Centro de Custo
											oGrid:GetValue("RR_PD"),;									//13 - Verba da rescisão
											oGrid:GetValue("RR_DESCPD"),;								//14 - Descricao da verba
											oGrid:GetValue("RR_HORAS"),;								//15 - Horas da verba
											oGrid:GetValue("RR_VALOR"),;								//16 - Valor da verba
											oGrid:GetValue("RR_VALOR"),;								//17 - Acumulado da verba (valor inicial para soma)
											1}) 																//18 - Numero de registro repetidos (CC + PD)
					EndIf
	
				EndIf
	
				//----------------------
				//| Liquido da Rescisão 
				//| Se a verba corrente tiver o ID de Calculo igual
				//| a 0126 O Sistema receberá o valor líquido da rescisão
				//--------------------------------------------------------				
				If ( PosSrv( oGrid:GetValue("RR_PD"), SRA->RA_FILIAL, "RV_CODFOL" ) ) $ "0126"
					nValor := oGrid:GetValue("RR_VALOR")
				EndIf
				
				//---------------------
				//| Pensão Alimenticia
				//| Se a verba corrente tiver valor de DIRF igual aos informados
				//| Realizará a soma do montante pago de pensão Alimenticia
				//-----------------------------------------------------------
				If AllTrim( PosSrv( oGrid:GetValue("RR_PD"), SRA->RA_FILIAL, "RV_DIRF" ) ) $ "8/C/C1/C2/C3"
					nPensao += oGrid:GetValue("RR_VALOR")
				EndIf
				
				//------------------------------
				//| Verba de Multiplos Vinculos
				//| Se a verba corrente, tiver seu ID de Calculo igual a 0318
				//| realizará a procura dos multiplos vínculos do funcionário
				//------------------------------------------------------------
				If AllTrim( PosSrv( oGrid:GetValue("RR_PD"), SRA->RA_FILIAL, "RV_CODFOL" ) ) $ "0318"
					aAreaRAZ := GetArea()
					DBSelectArea("RAZ")
					RAZ->(DbSetOrder(1))
					If( RAZ->( dbSeek( oGrid:GetValue("RR_FILIAL") + oGrid:GetValue("RR_MAT") ) ) )
						aDadosRAZ := GetMulVin(oGrid:GetValue("RR_FILIAL") , oGrid:GetValue("RR_MAT"))
						
					EndIf
					RestArea(aAreaCTT)
				EndIf
				
			Next nI
			
			//Tratando o Log
			 
			//aErros := {}
			If( Len(aErros) > 1 ) //Maior que 1 pois sempre vai existir o cabeçalho do log de erros
				aAdd(aErros, OemToAnsi( STR0055 ) + " " + OemToAnsi( STR0056 ) ) //"estão sem código de rubrica cadastrada (RV_NATUREZ)." "Não será possível integração com o TAF e a efetivação da rescisão."
				Return !lGravou
			EndIf
	
			//Ordena o Array separando por centro de custo
			//ASORT(aCols, , , { | x,y | x[2] < y[2] } )
			
			If !Empty(SRA->RA_CC) .AND. Len(aCC) > 0
				nPosLot := aScan(aCC, {|x| x[1] == FWxFilial("CTT") .AND. x[2] == SRA->RA_CC} )
				If nPosLot > 0
					cTpInscr := aCC[nPosLot,3]
					cInscr := aCC[nPosLot,4]
				EndIf
			EndIf
				
			If Empty(cTpInscr) .OR. Empty(cInscr)
				nPosEstb := aScan(aEstb, {|x| x[1] == AllTrim(SRA->RA_FILIAL)})
				If nPosEstb > 0
					cTpInscr := aEstb[nPosEstb,3]
					cInscr := aEstb[nPosEstb,2]
				EndIf
			EndIf
				
			fGp23Cons(@aFilInTaf, @aArrayFil)
			cFilEnv := aFilInTaf[1,2]
			
			fBusCadBenef(@aCodBenef,"FOL")
		 	For nI := 1 to len(aCodBenef)
				If ( aCodBenef[nI,15] == "S" ) //Apenas se Imprime % no Termo de Rescisao.
					nPerPens += aCodBenef[nI,2]
				EndIf
			Next nI
	
			nI := 0
			
			DbSelectArea("SRX")
			SRX->(DbSetOrder(1))
			If SRX->(MsSeek(xFilial("SRX",SRA->RA_FILIAL) + "14"))
				DbSkip(3)
				cSimples := SubsTr(SRX->RX_TXT,17,1)
				If cSimples == "1"
					cIndSimp := SubsTr(SRX->RX_TXT,49,1)
				EndIf
			EndIf
			
			If AllTrim(aIncRes[02]) == "I"
				dDtProj := oModelSRG:GetValue("RG_DTPROAV") + nDiaInde + 1
			EndIf
				
			//-------------------
			//| Inicio do XML
			//------------------- 
			cXml := "<eSocial>"
			cXml += "	<evtDeslig>"
			
			//Dados do Trabalhador
			cXml += "		<ideVinculo>"
			cXml += "			<cpfTrab>" + AllTrim(SRA->RA_CIC) + "</cpfTrab>"
			cXml += "			<nisTrab>" + AllTrim(SRA->RA_PIS) + "</nisTrab>"
			cXml += "			<matricula>" + AllTrim(SRA->RA_CODUNIC) + "</matricula>"
			cXml += "		</ideVinculo>"
			
			//Dados do Desligamento
			cXml += "		<infoDeslig>"
			cXml += "			<mtvDeslig>" + cCodDslg + "</mtvDeslig>"
			cXml += "			<dtDeslig>" + Dtos(M->RG_DATADEM) + "</dtDeslig>"
			cXml += "			<indPagtoAPI>" + IIf(AllTrim(aIncRes[02]) == "I","S","N") + "</indPagtoAPI>"
			If !Empty(dDtProj) .And. AllTrim(aIncRes[02]) == "I"
				cXml +=			'<dtProjFimAPI>' + Dtos(dDtProj) + '</dtProjFimAPI>'
			EndIf
			
			//Pensao Alimenticia
			if nPerPens <> 0 .and. nPensao <> 0  
				cXml +=				'<pensAlim>3</pensAlim>'
			elseif nPerPens == 0 .and. nPensao == 0  
				cXml +=				'<pensAlim>0</pensAlim>'
			elseif nPerPens <> 0 .and. nPensao == 0  
				cXml +=				'<pensAlim>1</pensAlim>'
			elseif nPerPens == 0 .and. nPensao <> 0  
				cXml +=				'<pensAlim>2</pensAlim>'
			Endif
			
			//Percentual Alimenticio
			if nPerPens <>0
				cXml +=				'<percAliment>' + Str(nPerPens) + '</percAliment>'
			endif
			
			//VR Alimentacao
			if nPensao <>0
				cXml +=				'<vrAlim>' + Str(nPensao) + '</vrAlim>'
			endif
			
			//Numero Certidao Obito
			If cCodDslg $ "09*10"
				cXml +=			'<nrCertObito>' + AllTrim(M->RG_OBITO) + '</nrCertObito>'
			EndIf
			
			//Numero Processo Trabalhista
			If !Empty(AllTrim(M->RG_NPROC))
				cXml +=			'<nrProcTrab>' + AllTrim(M->RG_NPROC) + '</nrProcTrab>'
			EndIf
			
			//Detalhes Indicador Cumprimento Aviso Previo Parcial
			cXml += "			<indCumprParc>" + AllTrim(M->RG_NPROC) + "</indCumprParc>"
			If !Empty(AllTrim(M->RG_OBS))
				cXml +=			'<observacao>' + AllTrim(M->RG_OBS) + '</observacao>'
			EndIf
			
			//Sucessao Vinculos
			If !Empty(AllTrim(M->RG_SUCES))
				cXml +=			'<sucessaoVinc>'
				cXml +=				'<cnpjSucessora>' + AllTrim(M->RG_SUCES) +'</cnpjSucessora>'
				cXml +=			'</sucessaoVinc>'
			Endif
			
			//Verbas de Rescisao
			cXml += "			<verbasResc>"
			
			//Looping para varrer as verbas
			cXml += "				<dmDev>"
			cXml += "					<ideDmDev></ideDmDev>"
			cXml += "					<infoPerApur>"
			
			//Looping para detalhar os Centros de Custos que o Trab Atuou
			For nZ := 1 To Len( aDadosCCT )
				cXml += "						<ideEstabLot>"
				cXml += "							<tpInsc>" + aDadosCCT[nZ,2] + "</tpInsc>"
				cXml += "							<nrInsc>" + aDadosCCT[nZ,3] + "</nrInsc>"
				cXml += "							<codLotacao>" + aDadosCCT[nZ,4] + "</codLotacao>"
				
				//Looping nas verbas vindas	
				For nX := 1 To Len( aCols )
					//Se a verba corrente, tiver o mesmo centro custo do CTT corrente
					If( aCols[nX, 12] == aDadosCCT[nZ,1] )
						cXml += "							<detVerbas>"
						cXml += "								<codRubr>" + aCols[nX,3] + "</codRubr>"
						cXml += "								<ideTabRubr>" + aCols[nX,4] + "</ideTabRubr>"
						cXml += "								<fatorRubr>" + AllTrim( Transform(aCols[nX,5],"@E 999999999.99") ) + "</fatorRubr>"
						cXml += "								<vrUnit>" + AllTrim( Transform(aCols[nX,16],"@E 999999999.99") ) + "</vrUnit>"
						cXml += "								<vrRubr>" + AllTrim( Transform(aCols[nX,17],"@E 999999999.99") ) + "</vrRubr>"
						cXml += "							</detVerbas>"
					EndIf
				Next
							
				//Plano de Saude //Necessário rever o dependente
				If( Len(aDadosRHR) > 0 )
					cXml += "							<infoSaudeColet>"
					For nW := 1 To Len(aDadosRHR)			
						cXml += "								<detOper>"
						cXml += "									<cnpjOper>" + aDadosRHR[nW,6] + "</cnpjOper>"
						cXml += "									<regANS>" + aDadosRHR[nW,7] + "</regANS>"
						cXml += "									<vrPgTit>" + AllTrim( Transform(aDadosRHR[nW,8],"@E 999999999.99") ) + "</vrPgTit>"
						cXml += "								</detOper>"
					Next
					cXml += "							</infoSaudeColet>"
				EndIf
				
				cXml += "							<infoAgNocivo>"
				cXml += "								<grauExp>" + AllTrim(SRA->RA_OCORREN) + "</grauExp>"
				cXml += "							</infoAgNocivo>"
				cXml += "							<infoSimples>"
				cXml += "								<indSimples>" + cIndSimp + "</indSimples>"
				cXml += "							</infoSimples>"
				cXml += "						</ideEstabLot>"
			Next
			
			cXml += "					</infoPerApur>"
			cXml += "				</dmDev>"
			
			//Informações Multiplos Vinculos
			If ( Len( aDadosRAZ ) > 0 )
				cXml += "				<infoMV>"
				cXml += "					<indMV>" + aDadosRAZ[1,5] + "</indMV>"
				
				For nX := 1 To Len( aAreaRAZ )
					cXml += "					<remunOutrEmpr>"
					cXml += "						<tpInsc>" + aDadosRAZ[nX,9] + "</tpInsc>"
					cXml += "						<nrInsc>" + aDadosRAZ[nX,10] + "</nrInsc>"
					cXml += "						<codCateg>" + SRA->RA_CATEFD + "</codCateg>"
					cXml += "						<vlrRemunOE>" + AllTrim( Transform(aDadosRAZ[nX,11],"@E 999999999.99") ) + "</vlrRemunOE>"
					cXml += "					</remunOutrEmpr>"
				Next
				cXml += "				</infoMV>"
			EndIf
			cXml += "			</verbasResc>"
			
			//Fechamentos de Tags
			cXml += "		</infoDeslig>"
			cXml += "	</evtDeslig>"
			cXml += "</eSocial>"
			//-------------------
			//| Final do XML
			//-------------------	
		EndIf
	ElseIf nOperation != 5
		//------------------------
		//| Tipo Rescisao Coletiva
		//| Caso a chamada da funcao tenha vindo da GPEM630()
		//----------------------------------------------------
		fGp23Cons(@aFilInTaf, @aArrayFil)
		cFilEnv := aFilInTaf[1,2]
		
		//----------------
		//| Evento S-2299
		//| Inicio da geracao do evento de desligamento
		//----------------------------------------------
		If !Empty(cFilEnv)
	
			//------------------------
			//| Verificacao de Filial 
			//| Verificar o compartilhamento das tabelas CTT e SRV
			//--------------------------------------------------------------			
			If FWModeAccess("CTT", 1) == "C" .AND. FWModeAccess("CTT", 2) == "C" .AND. FWModeAccess("CTT", 3) == "C" //CTT compartilhada
				lSemFilCTT := .T.
			EndIf
		
			//-----------------------------
			//| Varrendo o grid das verbas 
			//| Looping para centralizar dentro do aCols as rubricas iguais
			//--------------------------------------------------------------
			For nI := 1 To Len( aPd )
				
				//--------------------------------
				//| Montagem da chave de pesquisa
				//| Realiza a montagem da chave de auxilio para localizar registro
				//----------------------------------------------------------------- 
				cChaveCCPD	:= aPd[nI,2] + aPd[nI,1]
				cChaveCC		:= aPd[nI,2]
				
				nPosCCPD		:= Ascan( @aCols,{|X| X[1] == cChaveCCPD })
				nPosCC		:= Ascan( @aCols,{|X| X[12] == cChaveCC })				
				
				//----------------------------------
				//| Centro de Custo x Verba/Rubrica 
				//| Realiza o filtro para saber se a verba incide IRRF
				//| Seleciona a Verba dentro do SRA e pega seus respectivos dados
				//| Seleciona o CC    dentro da CTT e pega seus respectivos dados  
				//----------------------------------------------------------------
				If( !PosSrv( aPd[nI,1], SRA->RA_FILIAL, "RV_INCIRF" ) $ "31*32*33*34*35*51*52*53*54*55*81*82*83" )
					//--------------------
					//| Verbas / Rubricas
					//| Guarda a area atual, entra na SRV e recupera os dados da verba
					//------------------------------------------------------------------
					aAreaSRV := GetArea()
					DBSelectArea("SRV")
					SRV->(DbSetOrder(1))
					If( SRV->( dbSeek( SRA->RA_FILIAL + aPd[nI,1]  ) ) )
					
						//Tratamento de compartilhamento da tabela SRV
						If Empty(SRV->RV_FILIAL)
							lSemFilSRV := .T.
						Else 
							lGeraCod := .T.
						EndIf	
						
						If lGeraCod
							cIdeRubr := SRV->RV_FILIAL
						Else
							cIdeRubr := ""
						Endif
					
						cCodRubr := SRV->RV_COD		//Codigo  da Rubrica
						cPrcRubr :=	SRV->RV_PERC	//Percent da Rubrica
						
						//----------------------------------------
						//| Recuperar a natureza da verba
						//| Se estiverem vazias, vão para a geração do log
						//-------------------------------------------------
						If Empty( SRV->RV_NATUREZ )
							If( Len(aErros) == 0 )
								aAdd(aErros, OemToAnsi( STR0054 ))
							Else
								aAdd(aErros, SRV->RV_COD + " - " + AllTrim( SRV->RV_DESC ) )
							EndIf
						ElseIf( SRV->RV_NATUREZ == "9219" )
							//-----------------
							//| Plano de Saude 
							//| Se a verba corrente tiver natureza de rubrica '9219' de plano de saude
							//| Entra na tabela RHR - Plano de Saude, localiza o registro do funcionário
							//| Verifica se o registro foi integrado com a folha, se sim: alimenta array
							//---------------------------------------------------------------------------
							aDadosRHR := GetAssMed( SRA->RA_FILIAL, SRA->RA_MAT, "S016" )
						EndIf
						
					EndIf
					RestArea(aAreaSRV)
				
					//------------------------------------------------
					//| Centro de Custo
					//| Guarda a area atual, entra na CTT e recupera os dados do cc
					//---------------------------------------------------------------
					aAreaCTT := GetArea()
					DBSelectArea("CTT")
					CTT->(DbSetOrder(1))
					If( CTT->( dbSeek( SRA->RA_FILIAL + aPd[nI,2]  ) ) )
						cCodLot := IIf(lSemFilCTT, CTT->CTT_CUSTO, CTT->CTT_FILIAL+CTT->CTT_CUSTO )
						cTpInsc := CTT->CTT_TIPO2	// Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
						cNrInsc := CTT->CTT_CEI		// Codigo da inscricao 
						cTpLot  := CTT->CTT_TPLOT	// Tipo de Lotação (?!?)
						
						//Contagem da quantidade de CCs citados na rescisao
						If(nPosCC == 0)
							aAdd(aDadosCCT, {CTT->CTT_CUSTO, cTpInsc, cNrInsc, cCodLot  } )
						EndIf
						
					EndIf
					RestArea(aAreaCTT)
	
					//------------------------------------------------
					//| Array de Dados
					//| Montagem do array com os dados a utilizar para o XML
					//-------------------------------------------------------
					If( nPosCCPD > 0 )
						aCols[nPosCCPD, 17] += aPd[nI,5]	//Incrementa Valor
						aCols[nPosCCPD, 18] := aCols[nPosCCPD, 18] + 1	  	//Incrementa Contador	
					Else
						aAdd(aCols, { 	aPd[nI,2]+ aPd[nI,1],;	//01 - Chave para pesquisa (CC+PD)
											"Dados da Verba",;		//02 - Separador - Verbas/Rubricas
											cCodRubr,;					//03 - Codigo da Rubrica
											cIdeRubr,;					//04 - Ident   da Rubrica
											cPrcRubr,;					//05 - Percent da Rubrica
											"Dados do CC",;			//06 - Separador - Centro de Custo
											cCodLot,;					//07 - Codigo da Lotação
											cTpInsc,;					//08 - Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
											cNrInsc,;					//09 - Codigo da inscricao 
											cTpLot,;						//10 - Tipo de Lotação (?!?)
											"Dados da Grid",;			//11 - Separador - Centro de Custo
											aPd[nI,2],;					//12 - Centro de Custo
											aPd[nI,1],;					//13 - Verba da rescisão
											"",;							//14 - Descricao da verba
											aPd[nI,4],;					//15 - Horas da verba
											aPd[nI,5],;					//16 - Valor da verba
											aPd[nI,5],;					//17 - Acumulado da verba (valor inicial para soma)
											1}) 							//18 - Numero de registro repetidos (CC + PD)
					EndIf
	
				EndIf
	
				//----------------------
				//| Liquido da Rescisão 
				//| Se a verba corrente tiver o ID de Calculo igual
				//| a 0126 O Sistema receberá o valor líquido da rescisão
				//--------------------------------------------------------				
				If ( PosSrv( aPd[nI,1], SRA->RA_FILIAL, "RV_CODFOL" ) ) $ "0126"
					nValor := aPd[nI,5]
				EndIf
				
				//---------------------
				//| Pensão Alimenticia
				//| Se a verba corrente tiver valor de DIRF igual aos informados
				//| Realizará a soma do montante pago de pensão Alimenticia
				//-----------------------------------------------------------
				If AllTrim( PosSrv( aPd[nI,1], SRA->RA_FILIAL, "RV_DIRF" ) ) $ "8/C/C1/C2/C3"
					nPensao += aPd[nI,5]
				EndIf
				
				//------------------------------
				//| Verba de Multiplos Vinculos
				//| Se a verba corrente, tiver seu ID de Calculo igual a 0318
				//| realizará a procura dos multiplos vínculos do funcionário
				//------------------------------------------------------------
				If AllTrim( PosSrv( aPd[nI,1], SRA->RA_FILIAL, "RV_CODFOL" ) ) $ "0318"
					aAreaRAZ := GetArea()
					DBSelectArea("RAZ")
					RAZ->(DbSetOrder(1))
					If( RAZ->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT ) ) )
						aDadosRAZ := GetMulVin( SRA->RA_FILIAL , SRA->RA_MAT)
						
					EndIf
					RestArea(aAreaCTT)
				EndIf
				
			Next nI
			
			//Tratando o Log
			If( Len(aErros) > 1 ) //Maior que 1 pois sempre vai existir o cabeçalho do log de erros
				aAdd(aErros, OemToAnsi( STR0055 ) + " " + OemToAnsi( STR0056 ) ) //"estão sem código de rubrica cadastrada (RV_NATUREZ)." "Não será possível integração com o TAF e a efetivação da rescisão."
				Return !lGravou
			EndIf
	
			//Ordena o Array separando por centro de custo
			//ASORT(aCols, , , { | x,y | x[2] < y[2] } )
			
			If !Empty(SRA->RA_CC) .AND. Len(aCC) > 0
				nPosLot := aScan(aCC, {|x| x[1] == FWxFilial("CTT") .AND. x[2] == SRA->RA_CC} )
				If nPosLot > 0
					cTpInscr := aCC[nPosLot,3]
					cInscr := aCC[nPosLot,4]
				EndIf
			EndIf
				
			If Empty(cTpInscr) .OR. Empty(cInscr)
				nPosEstb := aScan(aEstb, {|x| x[1] == AllTrim(SRA->RA_FILIAL)})
				If nPosEstb > 0
					cTpInscr := aEstb[nPosEstb,3]
					cInscr := aEstb[nPosEstb,2]
				EndIf
			EndIf
				
			fGp23Cons(@aFilInTaf, @aArrayFil)
			cFilEnv := aFilInTaf[1,2]
			
			fBusCadBenef(@aCodBenef,"FOL")
		 	For nI := 1 to len(aCodBenef)
				If ( aCodBenef[nI,15] == "S" ) //Apenas se Imprime % no Termo de Rescisao.
					nPerPens += aCodBenef[nI,2]
				EndIf
			Next nI
	
			nI := 0
			
			DbSelectArea("SRX")
			SRX->(DbSetOrder(1))
			If SRX->(MsSeek(xFilial("SRX",SRA->RA_FILIAL) + "14"))
				DbSkip(3)
				cSimples := SubsTr(SRX->RX_TXT,17,1)
				If cSimples == "1"
					cIndSimp := SubsTr(SRX->RX_TXT,49,1)
				EndIf
			EndIf
			
			If AllTrim(aIncRes[02]) == "I"
				dDtProj := dDataRes + cDiaInde + 1
			EndIf
				
			//-------------------
			//| Inicio do XML
			//------------------- 
			cXml := "<eSocial>"
			cXml += "	<evtDeslig>"
			
			//Dados do Trabalhador
			cXml += "		<ideVinculo>"
			cXml += "			<cpfTrab>" + AllTrim(SRA->RA_CIC) + "</cpfTrab>"
			cXml += "			<nisTrab>" + AllTrim(SRA->RA_PIS) + "</nisTrab>"
			cXml += "			<matricula>" + AllTrim(SRA->RA_CODUNIC) + "</matricula>"
			cXml += "		</ideVinculo>"
			
			//Dados do Desligamento
			cXml += "		<infoDeslig>"
			cXml += "			<mtvDeslig>" + cCodDslg + "</mtvDeslig>"
			cXml += "			<dtDeslig>" + Dtos(M->RG_DATADEM) + "</dtDeslig>"
			cXml += "			<indPagtoAPI>" + IIf(AllTrim(aIncRes[02]) == "I","S","N") + "</indPagtoAPI>"
			If !Empty(dDtProj) .And. AllTrim(aIncRes[02]) == "I"
				cXml +=			'<dtProjFimAPI>' + Dtos(dDtProj) + '</dtProjFimAPI>'
			EndIf
			
			//Pensao Alimenticia
			if nPerPens <> 0 .and. nPensao <> 0  
				cXml +=				'<pensAlim>3</pensAlim>'
			elseif nPerPens == 0 .and. nPensao == 0  
				cXml +=				'<pensAlim>0</pensAlim>'
			elseif nPerPens <> 0 .and. nPensao == 0  
				cXml +=				'<pensAlim>1</pensAlim>'
			elseif nPerPens == 0 .and. nPensao <> 0  
				cXml +=				'<pensAlim>2</pensAlim>'
			Endif
			
			//Percentual Alimenticio
			if nPerPens <>0
				cXml +=				'<percAliment>' + Str(nPerPens) + '</percAliment>'
			endif
			
			//VR Alimentacao
			if nPensao <>0
				cXml +=				'<vrAlim>' + Str(nPensao) + '</vrAlim>'
			endif
			
			//Numero Certidao Obito
			If cCodDslg $ "09*10"
				cXml +=			'<nrCertObito>' + AllTrim(M->RG_OBITO) + '</nrCertObito>'
			EndIf
			
			//Numero Processo Trabalhista
			If !Empty(AllTrim(M->RG_NPROC))
				cXml +=			'<nrProcTrab>' + AllTrim(M->RG_NPROC) + '</nrProcTrab>'
			EndIf
			
			//Detalhes Indicador Cumprimento Aviso Previo Parcial
			cXml += "			<indCumprParc>" + AllTrim(M->RG_NPROC) + "</indCumprParc>"
			If !Empty(AllTrim(M->RG_OBS))
				cXml +=			'<observacao>' + AllTrim(M->RG_OBS) + '</observacao>'
			EndIf
			
			//Sucessao Vinculos
			If !Empty(AllTrim(M->RG_SUCES))
				cXml +=			'<sucessaoVinc>'
				cXml +=				'<cnpjSucessora>' + AllTrim(M->RG_SUCES) +'</cnpjSucessora>'
				cXml +=			'</sucessaoVinc>'
			Endif
			
			//Verbas de Rescisao
			cXml += "			<verbasResc>"
			
			//Looping para varrer as verbas
			cXml += "				<dmDev>"
			cXml += "					<ideDmDev></ideDmDev>"
			cXml += "					<infoPerApur>"
			
			//Looping para detalhar os Centros de Custos que o Trab Atuou
			For nZ := 1 To Len( aDadosCCT )
				cXml += "						<ideEstabLot>"
				cXml += "							<tpInsc>" + aDadosCCT[nZ,2] + "</tpInsc>"
				cXml += "							<nrInsc>" + aDadosCCT[nZ,3] + "</nrInsc>"
				cXml += "							<codLotacao>" + aDadosCCT[nZ,4] + "</codLotacao>"
				
				//Looping nas verbas vindas	
				For nX := 1 To Len( aCols )
					//Se a verba corrente, tiver o mesmo centro custo do CTT corrente
					If( aCols[nX, 12] == aDadosCCT[nZ,1] )
						cXml += "							<detVerbas>"
						cXml += "								<codRubr>" + aCols[nX,3] + "</codRubr>"
						cXml += "								<ideTabRubr>" + aCols[nX,4] + "</ideTabRubr>"
						cXml += "								<fatorRubr>" + AllTrim( Transform(aCols[nX,5],"@E 999999999.99") ) + "</fatorRubr>"
						cXml += "								<vrUnit>" + AllTrim( Transform(aCols[nX,16],"@E 999999999.99") ) + "</vrUnit>"
						cXml += "								<vrRubr>" + AllTrim( Transform(aCols[nX,17],"@E 999999999.99") ) + "</vrRubr>"
						cXml += "							</detVerbas>"
					EndIf
				Next
							
				//Plano de Saude //Necessário rever o dependente
				If( Len(aDadosRHR) > 0 )
					cXml += "							<infoSaudeColet>"
					For nW := 1 To Len(aDadosRHR)			
						cXml += "								<detOper>"
						cXml += "									<cnpjOper>" + aDadosRHR[nW,6] + "</cnpjOper>"
						cXml += "									<regANS>" + aDadosRHR[nW,7] + "</regANS>"
						cXml += "									<vrPgTit>" + AllTrim( Transform(aDadosRHR[nW,8],"@E 999999999.99") ) + "</vrPgTit>"
						cXml += "								</detOper>"
					Next
					cXml += "							</infoSaudeColet>"
				EndIf
				
				cXml += "							<infoAgNocivo>"
				cXml += "								<grauExp>" + AllTrim(SRA->RA_OCORREN) + "</grauExp>"
				cXml += "							</infoAgNocivo>"
				cXml += "							<infoSimples>"
				cXml += "								<indSimples>" + cIndSimp + "</indSimples>"
				cXml += "							</infoSimples>"
				cXml += "						</ideEstabLot>"
			Next
			
			cXml += "					</infoPerApur>"
			cXml += "				</dmDev>"
			
			//Informações Multiplos Vinculos
			If ( Len( aDadosRAZ ) > 0 )
				cXml += "				<infoMV>"
				cXml += "					<indMV>" + aDadosRAZ[1,5] + "</indMV>"
				
				For nX := 1 To Len( aAreaRAZ )
					cXml += "					<remunOutrEmpr>"
					cXml += "						<tpInsc>" + aDadosRAZ[nX,9] + "</tpInsc>"
					cXml += "						<nrInsc>" + aDadosRAZ[nX,10] + "</nrInsc>"
					cXml += "						<codCateg>" + SRA->RA_CATEFD + "</codCateg>"
					cXml += "						<vlrRemunOE>" + AllTrim( Transform(aDadosRAZ[nX,11],"@E 999999999.99") ) + "</vlrRemunOE>"
					cXml += "					</remunOutrEmpr>"
				Next
				cXml += "				</infoMV>"
			EndIf
			cXml += "			</verbasResc>"
			
			//Fechamentos de Tags
			cXml += "		</infoDeslig>"
			cXml += "	</evtDeslig>"
			cXml += "</eSocial>"
			//-------------------
			//| Final do XML
			//-------------------	
		EndIf
	Else
		//InExc3000(cXml,ctpEvento,cRecibo,cCpf,cPis,lFol,cIndApur,cPerApur)
		InExc3000(@cXml,'S-2299',(SRA->RA_CIC+SRA->RA_CODUNIC),SRA->RA_CIC,SRA->RA_PIS,,)
	EndIf
	//GrvTxtArq(alltrim(cXml))
	
	aErros := {} //Limpa o campo de erro que foi utilizado acima na validação das verbas
	if nOperation <> 5 
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S2299")
	Else
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S3000")
	EndIf
	If Len(aErros) > 0
		FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
		lGravou:= IIF(aErros[1]!='000026',.F.,.T.)
		
		if aErros[1]=='000026'
			ADEL(aErros, 1)      
			ASIZE(aErros,0) 
			fEFDMsgErro(cMsgErro) 
		Else
			aErros[1]:= cMsgErro 		    
		EndIf	
	
		//Só exibe a mensagem se for Rescisão Simples 
		If( cTpRes == "1"  .And. Len(aErros) > 0)
			MsgAlert(OemToAnsi(STR0035) + SRA->RA_MAT + OemToAnsi(STR0036) + CRLF + cMsgErro, OemToAnsi(STR0001) ) 			//  "Atencao"
		EndIf
	Endif
	

	RestArea(aArea)

Return lGravou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GetAssMed       ºAutor ³Marcos Coutinho³ Data ³  25/05/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Obtem os valores de Assistencia Medica                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM026C                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetAssMed( cFil, cMat, cTab )

Local cGetAlias  := ""
Local nSomaTotal := 0
Local aDados := {}

	cGetAlias  := GetNextAlias()

	BeginSql Alias cGetAlias
		SELECT 
			RHR_FILIAL,
			RHR_MAT,
			RHR_CODFOR,
			RHR_PD,
			RHR_CODIGO,
			SUM(RHR_VLRFUN) TOTAL,
			RCC_CONTEU
		 FROM 
			%Table:RHR% RHR
		JOIN 
			%Table:RCC% RCC
		ON 
			RHR_CODFOR = RCC_SEQUEN AND
			RHR_FILIAL = RCC_FIL
		WHERE 
			RHR_FILIAL = %Exp:( cFil )% AND
			RHR_MAT = %Exp:( cMat )% AND
			RCC.RCC_CODIGO = %Exp:( cTab )% AND
			RHR.RHR_INTFOL = '1' AND
			RHR_CODIGO = '' AND 
			RCC.%NotDel% AND
			RHR.%NotDel%
		GROUP BY
			RHR_FILIAL, RHR_MAT, RHR_CODFOR, RHR_PD, RHR_CODIGO, RCC_CONTEU
	EndSql
	
	While ( (cGetAlias)->( !Eof() ) )
		aAdd(aDados, { 	(cGetAlias)->RHR_FILIAL ,;	//Filial da RHR - Plano de Saude
								(cGetAlias)->RHR_MAT		,; //Matric da RHR - Plano de Saude
								(cGetAlias)->RHR_CODFOR	,; //CodFor da RHR - Plano de Saude
								(cGetAlias)->RHR_PD		,; //Verba  da RHR - Plano de Saude
								(cGetAlias)->RHR_CODIGO	,; //Depend da RHR - Plano de Saude
								Substr( (cGetAlias)->RCC_CONTEU, 153, 14 ),; //CNPJ Fornecedor
								Substr( (cGetAlias)->RCC_CONTEU, 167,6 )  ,; // ANS Fornecedor
								(cGetAlias)->TOTAL		}) //Soma GastaRHR - Plano de Saude    
		DbSkip()
	EndDo

	( cGetAlias )->( dbCloseArea() )

Return aDados

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GetMulVin       ºAutor ³Marcos Coutinho³ Data ³  25/05/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Obtem os Valores de Multiplos Vinculos do Funcionario       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM026C                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GetMulVin( cFil, cMat )

Local cGetAlias  := ""
Local nSomaTotal := 0
Local aDados := {}

	cGetAlias  := GetNextAlias()

	BeginSql Alias cGetAlias
		SELECT 
			RAW_FILIAL,
			RAW_MAT,
			RAW_FOLMES,
			RAW_TPFOL,
			RAW_TPREC,
			RAW_PROCES,
			RAW_SEMANA,
			RAW_ROTEIR,
			RAZ_TPINS,
			RAZ_INSCR,
			RAZ_VALOR
		FROM 
			%Table:RAW% AW
		JOIN
			%Table:RAZ% AZ
		ON 
			AW.RAW_FILIAL = AZ.RAZ_FILIAL AND
			AW.RAW_MAT = AZ.RAZ_MAT
		WHERE
			AW.RAW_FILIAL = %Exp:( cFil )% AND
			AW.RAW_MAT = %Exp:( cMat )% AND
			AW.%NotDel% AND
			AZ.%NotDel%
	EndSql
	
	While ( (cGetAlias)->( !Eof() ) )
		aAdd(aDados, { 	(cGetAlias)->RAW_FILIAL ,;	//Filial Funcionario
								(cGetAlias)->RAW_MAT		,; //Matricula Funcionario
								(cGetAlias)->RAW_FOLMES	,; //Periodo de Apuracao
								(cGetAlias)->RAW_TPFOL	,; //Tipo da Folha
								(cGetAlias)->RAW_TPREC	,; //Tipo de Recolhimento
								(cGetAlias)->RAW_PROCES	,; //Codigo do Processo
								(cGetAlias)->RAW_SEMANA	,; //Numero de pagemento
								(cGetAlias)->RAW_ROTEIR	,; //Roteiro
								(cGetAlias)->RAZ_TPINS	,; //Tipo de Inscricao (CNPJ / CPF)
								(cGetAlias)->RAZ_INSCR	,; //Valor da Inscricao (N CPF ou CNPJ)
								(cGetAlias)->RAZ_VALOR	}) //Valor Pago  
		DbSkip()
	EndDo

	( cGetAlias )->( dbCloseArea() )

Return aDados
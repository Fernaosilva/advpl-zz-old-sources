#Include 'Protheus.ch'
#INCLUDE "GPEM026.CH"

Static lXmlVerbas := Val(SuperGetMv("MV_FASESOC",,'2')) == 2
	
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
±±³Eduardo Vice ³02/08/2017³DRHESOCP-744    ³        ³ Ajustes na chamada da Função fGp23Cons	  ³±±
±±³Eduardo V    ³11/08/2017³DRHESOCP-781    ³        ³Correções de erros apontadas a issue 592    ³±±
±±³Eduardo V    ³14/08/2017³DRHESOCP-866    ³        ³Declaração de Variaveis                     ³±±
±±³Marcos Cout  ³24/08/2017³DRHESOCP-868    ³        ³Realizado ajustes para gerar rescisão cor_  ³±±
±±³             ³          ³                ³        ³_retamente. Problema ao ponteirar a filial  ³±±
±±³Marcos Cout  ³25/08/2017³DRHESOCP-791    ³        ³Realizando ajustes para que o Aviso Previo  ³±±
±±³             ³          ³DRHESOCP-949    ³        ³seja gerado corretamente para funcionarios  ³±±
±±³             ³          ³                ³        ³de outras filiais que não sejam a matriz    ³±±
±±³Eduardo Vic  ³28/08/2017³DRHESOCP-871    ³        ³inclusão de tratativa quando exclusão 000026³±±
±±³Cecília C.   ³21/08/2017³DRHESOCP-736    ³        ³Gravação do campo RG_INDAV no registro      ³±±
±±³             ³          ³                ³        ³S-2299 - Desligamento.                      ³±±
±±³Eduardo Vic  ³30/08/2017³DRHESOCP-848    ³        ³Tratativa de quando é feito a exclusão da   ³±±
±±³Eduardo Vic  ³		   ³			    ³        ³linha com a ação de alteração				  ³±±
±±³Cecília C.   ³08/09/2017³DRHESOCP-1015   ³        ³Inclusão da TAG tpDep na geração do evento  ³±±
±±³             ³          ³                ³        ³S-2299 - Desligamento.                      ³±±
±±³Marcos Cout  ³04/09/2017³DRHESOCP-950    ³        ³Realizando a tratativa do FwModelPos do MVC ³±±
±±³             ³		   ³			    ³        ³da tela de Cadastro de Aviso Previo         ³±±
±±³Eduardo Vic  ³12/09/2017³DRHESOCP-963    ³        ³Tratada array aDadosRAZ corrigindo erro.    ³±±
±±³Marcos Cout  ³28/09/2017³DRHESOCP-1362   ³        ³Realizando ajustes necessários para integrar³±±
±±³             ³          ³                ³        ³a tag <indCumprParc> com o valor correto    ³±±
±±³             ³          ³                ³        ³Ajustes para layout 2.2 e 2.3               ³±±
±±³Cecília C.   ³05/10/2017³DRHESOCP-1327   ³        ³Ajuste na geração dos valores do plano de   ³±±
±±³             ³          ³                ³        ³saúde do dependente para o evento S-2299.   ³±±
±±³Cecília Carv ³08/01/2018³DRHESOCP-2682   ³        ³Ajuste para geração de contrato intermitente³±±
±±³             ³          ³                ³        ³ - evento S-2200.                           ³±±
±±³Cecília Carv ³31/01/2018³DRHESOCP-2687   ³        ³Ajuste na gravação das tag's <ideTabRubr>   ³±±
±±³             ³          ³DRHESOCP-2220   ³        ³(DRHESOCP-2687) e <ideDmDev> (DRHESOCP-2220)³±±
±±³             ³          ³                ³        ³do evento S-2299.                           ³±±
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
	
	fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)

	If Empty(cFilEnv)
		cFilEnv:= cFilAnt
	EndIf
	
	nI := oGridAvPrv:Length()
	oGridAvPrv:GoLine(nI) //Posiciona objeto na linha corrente
	If nOpca <> 5 .And. !oGridAvPrv:IsDeleted()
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

	If !Empty(cXml)
		//Realiza geração de XML na System
		GrvTxtArq(alltrim(cXml))
	Endif
	
	If nOpca <> 5 .And. !oGridAvPrv:IsDeleted(nI)
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S2250")
		lRet:= IIF(Len(aErros) > 0,.F.,.T.)
	Else
		aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S3000")
		lRet:= IIF(Len(aErros) > 0,.F.,.T.)
	EndIf
	
	If Len( aErros ) > 0
		FeSoc2Err( aErros[1], @cMsgErro ,IIF(aErros[1]!='000026',1,2))
		//Anula a mensagem de erro devido ao MVC da tela original
		//fEFDMsgErro(cMsgErro)
		If aErros[1]!='000026'
			aAdd(aDados, cMsgErro)
		EndIf
	EndIf
	If !Empty(cXml) .And. lRet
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
	Local cTrabVincu 	:= fCatTrabEFD("TCV") //"101|102|103|104|105|106|111|301|302|303|306|307|309" //Trabalhador com vinculo
	Local cCatEFD
	Default cReg := "S2298"
	
	fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)

	If Empty(cFilEnv)
		cFilEnv:= cFilAnt
	EndIf
	
	//Geracao do evento S2298
	If !Empty(cFilEnv)
	
		If( Len(aInfoTaf[4]) == 2 ) 
			cTipoReint := SubStr(aInfoTaf[4], 1,1) //Recupera só a 1a posicao
		Else
			cTipoReint := aInfoTaf[4]
		EndIf
	
		cCatEFD := AllTrim(SRA->RA_CATEFD)
	
		If (cCatEFD $ '101*102*103*104*105*106*111*301*302*303*306*307*309')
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
Function fInt2299( oModel, aErros, cReg, cCodDslg, cTpRes, aPd, dDataRes, cDiaInde, cVersaoEnv, cIndAvPrv )

	Local aArea 		:= GetArea()
	Local aAreaCTT 		:= {} //Centro de Custo
	Local aAreaRHR 		:= {} //Plano de Saude
	Local aAreaSRV 		:= {} //Verbas
	Local aAreaRAZ 		:= {} //Multiplos Vinculos
	Local aAreaRCH 		:= {} //Periodos
	Local aFilInTaf 	:= {}
	Local aArrayFil 	:= {}
	Local cFilEnv 		:= ""	
	Local cXml 			:= ""
	Local cTipoReint 	:= ""
	Local lGravou 		:= .T.
	Local cTrabVincu 	:= fCatTrabEFD("TCV") //"101|102|103|104|105|106|111|301|302|303|306|307|309" //Trabalhador com vinculo
	Local bEstab 		:= {|| aScan(aEstb, {|x| x[1] == ALLTRIM(SRA->RA_FILIAL)})}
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
	Local cCEIObra		:= ""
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
	Local cPrcRubr		:= ""
	Local cTpLot		:= ""
	Local lRet 			:= .T.
	Local aCols 		:= {}
	Local	nPosPd 
	Local	nPosValor 
	Local nPosHoras
	Local cLogRub 		:= ""
	Local aDadosRAZ 	:= {}
	Local aDadosCCT 	:= {}
	Local aDadosSRV 	:= {}
	Local aDadosTRHR 	:= {}
	Local aDadosDRHR 	:= {}	
	Local cCodLot 		:= ""
	Local cCodRubr		:= ""
	Local cIdeRubr		:= ""
	Local lGeraCod		:= .F.
	Local nQtd 			:= 1 
	Local nZ 			:= 0
	Local nX 			:= 0
	Local nW 			:= 0
	Local nD          	:= 0
	Local nOperation 		:= Iif(cTpRes == "1", oModel:GetOperation(), 3)  
	Local cFilPlaS 		:= ""
	Local cMatPlaS 		:= ""
	Local cCFOPlaS 		:= ""
	Local cCDEPlaS 		:= ""
	Local cPDPlaS  		:= ""
	Local cVLRPlaS 		:= ""
	Local cMsgErro    	:= ""
	Local cIdDmDev   	:= ""
	Local lVer2_3	    := .F.
	Local cProcess    	:= ""
	Local cRoteiro    	:= fGetCalcRot("C")  // Plano de Saude
	Local cPeriodo    	:= ""
	Local cNumPag     	:= "" 
	Local cTabRH      	:= ""
	Local cComprovou		:= ""
	Local cMsg				:= ""
	Local lCarrDep		:= .F.
	Local aTabS037      := {} // Tabela S037.
	Local nCntS037      := 0 // Contador Tabela S037

	Default cReg 		:= "S2299"
	Default aPd			:= {}
	Default dDataRes 	:= CTOD("//")
	Default cDiaInde	:= ""
	Default cVersaoEnv 	:= '2.2'

	lVer2_3 := (cVersaoEnv >= '2.3')

	If Len(aEstb) > 0 .And. Len(aEstb[1]) > 4
		bEstab := {|| aScan(aEstb, {|x| x[5]+x[1] == FWGrpCompany() + ALLTRIM(SRA->RA_FILIAL)})}
	EndIf
	 	
	//------------------------
	//| Tipo Rescisao Simples
	//| Caso a chamada da funcao tenha vindo da GPEM040()
	//----------------------------------------------------
	If( cTpRes == "1" ) .And. nOperation != 5
		oGrid 		:= oModel:GetModel('GPEM040_MGET')
		oModelSRG	:= oModel:GetModel('GPEM040_MSRG')
	
		fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)

		cComprovou := If( Type("cNewEmpAvP") == "U", "" , cNewEmpAvP)
	
		If Empty(cFilEnv)
			cFilEnv:= cFilAnt
		EndIf
		
		If cVersaoEnv >= '2.3'
			cIdDmDev := "R" + cEmpAnt + Alltrim(xFilial("SRG")) +  SRA->RA_MAT
		EndIf
		
		//----------------
		//| Evento S-2299
		//| Inicio da geracao do evento de desligamento
		//----------------------------------------------
		If !Empty(cFilEnv)
	
			//------------------------
			//| Verificacao de Filial 
			//| Verificar o compartilhamento das tabelas CTT e SRV
			//--------------------------------------------------------------			
			If Empty(xFilial("CTT")) //CTT compartilhada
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
				If( !(PosSrv( oGrid:GetValue("RR_PD"), SRA->RA_FILIAL, "RV_INCIRF" ) $ "31*32*33*34*35*51*52*53*54*55*81*82*83" ) )
					//--------------------
					//| Verbas / Rubricas
					//| Guarda a area atual, entra na SRV e recupera os dados da verba
					//------------------------------------------------------------------
					aAreaSRV := GetArea()
					DBSelectArea("SRV")
					SRV->(DbSetOrder(1))
				   If( SRV->( dbSeek( xFilial("SRV") + oGrid:GetValue("RR_PD")  ) ) )
					
						//Tratamento de compartilhamento da tabela SRV
			          If !Empty(SRV->RV_FILIAL) .Or. FWModeAccess( "SRV", 1) + FWModeAccess( "SRV", 2) + FWModeAccess( "SRV", 3) != "CCC"
						    lGeraCod := .T.
						Else 
							lSemFilSRV := .T.
						EndIf							
						
						//------------------
						//| Lógica lGeraCod
						//| .T. -> Exclusiva | .F. -> Compartilhada
						//------------------------------------------
						If lGeraCod
							cIdeRubr := Iif(!Empty(SRV->RV_FILIAL),SRV->RV_FILIAL , (xFilial("SRV"),SRV->RV_FILIAL) )
						Else
							If cVersaoEnv >= "2.3"
								cIdeRubr := cEmpAnt
							Else
								cIdeRubr := ""
							EndIf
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
								aAdd(aErros, SRV->RV_COD + " - " + AllTrim( SRV->RV_DESC )+ " " )
							EndIf
						ElseIf( SRV->RV_NATUREZ == "9219" ) .And. !lCarrDep
							//-----------------
							//| Plano de Saude 
							//| Se a verba corrente tiver natureza de rubrica '9219' de plano de saude
							//| Entra na tabela RHR - Plano de Saude, localiza o registro do funcionário
							//| Verifica se o registro foi integrado com a folha, se sim: alimenta array
							//---------------------------------------------------------------------------
                         //se o cálculo do plano de saúde estiver fechado, ler RHS, senão RHR
                         aAreaRCH := GetArea()
							DbSelectArea("RCH")
							RCH->( dbsetOrder( Retorder( "RCH" , "RCH_FILIAL+RCH_PROCES+RCH_ROTEIR+RCH_PER+RCH_NUMPAG" ) ) )
							cProces  := oGrid:GetValue("RR_PROCES")
							cPeriodo := oModelSRG:GetValue("RG_PERIODO")
							cNumPag  := oModelSRG:GetValue("RG_SEMANA")
							RCH->( dbSeek( xFilial("RCH") + cProces + cRoteiro + cPeriodo + cNumPag ) )
							If Empty(RCH->RCH_DTFECH)
								 cTabRH := "RHR"
							Else
							    cTabRH := "RHS"
							EndIf
							RestArea(aAreaRCH)
						   GetRAssMed( xFilial("SRG"), oModelSRG:GetValue("RG_MAT"), "S016", cVersaoEnv, cPeriodo, @aDadosTRHR, @aDadosDRHR, cTabRH )
						   lCarrDep := .T.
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
                 	If( CTT->( dbSeek( xFilial("CTT") + oGrid:GetValue("RR_CC") ) ) )
						cCodLot := IIf(lSemFilCTT, CTT->CTT_CUSTO, CTT->CTT_FILIAL+CTT->CTT_CUSTO )
						cTpLot  := CTT->CTT_TPLOT	// Tipo de Lotação (?!?)

						//Verifica se eh uma obra por meio do campo CTT_TIPO2
						If CTT->CTT_TPLOT == "01" .And. CTT->CTT_TIPO2 == "4" .And. CTT->CTT_CLASSE == "2"
							cTpInscr := CTT->CTT_TIPO2 // Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
							cInscr := CTT->CTT_CEI2 // Codigo da inscricao						
						Endif
                        
						//Verifica na tabela F0F se a Filial eh uma obra
						If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
							cCEIObra := ""
							If fBuscaOBRA( cFilEnv, @cCEIObra )   
								cTpInscr := "4" // Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
								cInscr := cCEIObra // Codigo da inscricao							
							EndIf							
						EndIf
					
						If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
							nPosEstb := eVal(bEstab)
							If nPosEstb > 0
								cTpInscr:= aEstb[nPosEstb,3]
							    cInscr	:= aEstb[nPosEstb,2]
							EndIf
						EndIf 	
						
						If(nPosCC == 0)
							aAdd(aDadosCCT, {CTT->CTT_CUSTO, cTpInscr, cInscr, cCodLot  } )
						EndIf
						
						RestArea(aAreaCTT)
					EndIf	
	
					//------------------------------------------------
					//| Array de Dados
					//| Montagem do array com os dados a utilizar para o XML
					//-------------------------------------------------------
					If( nPosCCPD > 0 )
						aCols[nPosCCPD, 17] += oGrid:GetValue("RR_VALOR")	//Incrementa Valor
						aCols[nPosCCPD, 18] := aCols[nPosCCPD, 18] + 1	  	//Incrementa Contador	
					Else
						aAdd(aCols, { 	oGrid:GetValue("RR_CC")+ oGrid:GetValue("RR_PD"),;	    //01 - Chave para pesquisa (CC+PD)
											"Dados da Verba",;											//02 - Separador - Verbas/Rubricas
											cCodRubr,;														//03 - Codigo da Rubrica
											cIdeRubr,;														//04 - Ident   da Rubrica
											cPrcRubr,;														//05 - Percent da Rubrica
											"Dados do CC",;												//06 - Separador - Centro de Custo
											cCodLot,;														//07 - Codigo da Lotação
											cTpInscr,;														//08 - Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
											cInscr,;														//09 - Codigo da inscricao 
											cTpLot,;														//10 - Tipo de Lotação (?!?)
											"Dados da Grid",;												//11 - Separador - Centro de Custo
											oGrid:GetValue("RR_CC"),;									//12 - Centro de Custo
											oGrid:GetValue("RR_PD"),;									//13 - Verba da rescisão
											oGrid:GetValue("RR_DESCPD"),;								//14 - Descricao da verba
											oGrid:GetValue("RR_HORAS"),;								//15 - Horas da verba
											oGrid:GetValue("RR_VALOR"),;								//16 - Valor da verba
											oGrid:GetValue("RR_VALOR"),;								//17 - Acumulado da verba (valor inicial para soma)
											1}) 															//18 - Numero de registro repetidos (CC + PD)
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
					If( RAZ->( dbSeek( xFilial("RAZ") + oGrid:GetValue("RR_MAT") ) ) )
						aDadosRAZ := GetMulVin(oGrid:GetValue("RR_FILIAL") , oGrid:GetValue("RR_MAT"))
						
					EndIf
					RestArea(aAreaCTT)
				EndIf
				
			Next nI
			
			//Tratando o Log
			cMsg:= ""
			//aErros := {}
			If( Len(aErros) > 1 ) //Maior que 1 pois sempre vai existir o cabeçalho do log de erros
				aAdd(aErros, OemToAnsi( STR0055 ) + " " + OemToAnsi( STR0056 ) ) //"estão sem código de rubrica cadastrada (RV_NATUREZ)." "Não será possível integração com o TAF e a efetivação da rescisão."
				For nx:=1 to Len(aErros)
					cMsg+= aErros[Nx]
				Next			
				Help(,,,OemToAnsi(STR0001),OemToAnsi(cMsg),1,0)
				Return .F.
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
				nPosEstb := eVal(bEstab)
				If nPosEstb > 0
					cTpInscr := aEstb[nPosEstb,3]
					cInscr := aEstb[nPosEstb,2]
				EndIf
			EndIf
				
		fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)
	
		If Empty(cFilEnv)
			cFilEnv:= cFilAnt
		EndIf
			
			fBusCadBenef(@aCodBenef,"FOL")
		 	For nI := 1 to len(aCodBenef)
				If ( aCodBenef[nI,15] == "S" ) //Apenas se Imprime % no Termo de Rescisao.
					nPerPens += aCodBenef[nI,2]
				EndIf
			Next nI
	
			nI := 0
			
			//Carregad Dados do Tabela S037, passando a data da Demissão como parâmetro.
			fCarrTab( @aTabS037, "S037", dDataRes, .T. , , , SRA->RA_FILIAL)
			For nCntS037 :=1 to Len(aTabS037)
				cSimples := aTabS037[nCntS037,11] // Simples Nacional
				If cSimples == "1"	
					cIndSimp := aTabS037[nCntS037,18] // Indicador do Tipo de Simples Nacional.
				EndIf
			Next nCntS037

			If AllTrim(aIncRes[02]) $ "I/A"
				dDtProj := oModelSRG:GetValue("RG_DTPROAV")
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
			cXml += "			<indPagtoAPI>" + IIf(AllTrim(aIncRes[02]) $ "I/A","S","N") + "</indPagtoAPI>"
			If !Empty(dDtProj) .And. AllTrim(aIncRes[02]) $ "I/A"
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
			If cVersaoEnv >= '2.3'
			     cXml += "			<indCumprParc>" + AllTrim(M->RG_INDAV) + "</indCumprParc>"
			Else
				  cXml += "			<indCumprParc>" + If(Alltrim(cComprovou) == "Sim","1","0") + "</indCumprParc>"
			EndIf
			
			If !Empty(AllTrim(M->RG_OBS))
                If cVersaoEnv >= "2.4.02"
                     cXml +=         '<observacoes>'
                        cXml +=         '<observacao>' + AllTrim(M->RG_OBS) + '</observacao>'
                     cXml +=          '</observacoes>'
                Else
                   cXml +=         '<observacao>' + AllTrim(M->RG_OBS) + '</observacao>'
                EndIf
			EndIf
			
			//Sucessao Vinculos
			If !Empty(AllTrim(M->RG_SUCES))
				cXml +=			'<sucessaoVinc>'
				cXml +=				'<cnpjSucessora>' + AllTrim(M->RG_SUCES) +'</cnpjSucessora>'
				cXml +=			'</sucessaoVinc>'
			Endif

			//Só gera as verbas caso o MV_FASESOC esteja igual a 2 (Manutenção, Não Periódicos e Periódicos)
			If lXmlVerbas
				//Verbas de Rescisao
				cXml += "			<verbasResc>"
				
				//Looping para varrer as verbas
				cXml += "				<dmDev>"
				cXml += "					<ideDmDev>" + cIdDmDev +  "</ideDmDev>"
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
								
					//Plano de Saude 
					If( Len(aDadosTRHR) > 0 )
						cXml += "							<infoSaudeColet>"
						For nW := 1 To Len(aDadosTRHR)			
							cXml += "								<detOper>"
							cXml += "									<cnpjOper>" + aDadosTRHR[nW,6] + "</cnpjOper>"
							cXml += "									<regANS>" + aDadosTRHR[nW,7] + "</regANS>"
							cXml += "									<vrPgTit>" + AllTrim( Transform(aDadosTRHR[nW,8],"@E 999999999.99") ) + "</vrPgTit>"
	
							If lVer2_3 .And. Len(aDadosDRHR) > 0
								 For nD := 1 To Len(aDadosDRHR)			
									 cXml += "								<detPlano>"
									 cXml += "				                 <tpDep>"+aDadosDRHR[nD,5]+"</tpDep>"
									 cXml += "									<cpfDep>" + aDadosDRHR[nD,1] + "</cpfDep>"
									 cXml += "									<nmDep>" + aDadosDRHR[nD,2] + "</nmDep>"
									 cXml += "									<dtNascto>" + aDadosDRHR[nD,3] + "</dtNascto>"						
									 cXml += "									<vlrPgDep>" + AllTrim( Transform(aDadosDRHR[nD,4],"@E 999999999.99") ) + "</vlrPgDep>"
									 cXml += "								</detPlano>"
								 Next
						    EndIf
	
							cXml += "								</detOper>"
						Next
						cXml += "							</infoSaudeColet>"
		          EndIf
					
					cXml += "							<infoAgNocivo>"

					If !Empty(SRA->RA_OCORREN) .And. AllTrim(SRA->RA_OCORREN) $ "02#03#04"
						cXml += "							<grauExp>" + cValToChar(Val(SRA->RA_OCORREN)) + "</grauExp>"
					Else
						cXml += "							<grauExp>1</grauExp>"
					EndIf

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
					
					For nX := 1 To Len( aDadosRAZ )
						cXml += "					<remunOutrEmpr>"
						cXml += "						<tpInsc>" + aDadosRAZ[nX,9] + "</tpInsc>"
						cXml += "						<nrInsc>" + aDadosRAZ[nX,10] + "</nrInsc>"
						cXml += "						<codCateg>" + SRA->RA_CATEFD + "</codCateg>"
						cXml += "						<vlrRemunOE>" + AllTrim( Transform(aDadosRAZ[nX,11],"@E 999999999.99") ) + "</vlrRemunOE>"
						cXml += "					</remunOutrEmpr>"
					Next
					cXml += "				</infoMV>"
				EndIf

				If cVersaoEnv >= "2.4.02" .And. SRG->(ColumnPos("RG_NPROCS")) > 0 .And. !Empty(oModelSRG:GetValue("RG_NPROCS"))  
				    cXml += "<procCS>"
				    cXml += "   <nrProcJud>"+oModelSRG:GetValue("RG_NPROCS")+"</nrProcJud>"
        			cXml += "</procCS>"
				EndIf
				cXml += "			</verbasResc>"
			Endif
			If cVersaoEnv >= '2.4' .And. (Len(aPd_Aux) > 0 .Or. (cVersaoEnv < "2.4.02"  .And. Len(aPd_Aux) == 0 ))
				cXml += "			<consigFGTS>"
				IF Len(aPd_Aux) > 0
					If fBuscConsig(aPd_Aux)
                        If cVersaoEnv <= "2.4
                            cXml += "             <idConsig>S</idConsig>"
                        EndIf
						cXml += "				<insConsig>" + Alltrim(SRK->RK_BCOCONS )+ "</insConsig>"
						cXml += "				<nrContr>" + Alltrim(SRK->RK_NRCONTR) + "</nrContr>"
					EndIf
				EndIf
                If cVersaoEnv < "2.4.02"  .And. (Len(aPd_Aux) == 0 .Or. !("idConsig" $ cXml))
                    cXml += "               <idConsig>N</idConsig>"
                EndIf
				cXml += "			</consigFGTS>"
			EndIf
			
			//Fechamentos de Tags
			cXml += "		</infoDeslig>"
			cXml += "	</evtDeslig>"
			cXml += "</eSocial>"
			//-------------------
			//| Final do XML
			//-------------------	
		EndIf
		
	ElseIf (cTpRes == "2" .AND. nOperation != 5)
		//------------------------
		//| Tipo Rescisao Coletiva
		//| Caso a chamada da funcao tenha vindo da GPEM630()
		//----------------------------------------------------
		fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)
	
		If Empty(cFilEnv)
			cFilEnv:= cFilAnt
		EndIf
		
		If cVersaoEnv >= '2.3'
			cIdDmDev := "R" + cEmpAnt + xFilial("SRA") + SRA->RA_MAT
		EndIf
		
		
		//----------------
		//| Evento S-2299
		//| Inicio da geracao do evento de desligamento
		//----------------------------------------------
		If !Empty(cFilEnv)
	
			//------------------------
			//| Verificacao de Filial 
			//| Verificar o compartilhamento das tabelas CTT e SRV
			//--------------------------------------------------------------			
			If Empty(xFilial("CTT")) //CTT compartilhada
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
				cChaveCC	:= aPd[nI,2]
				
				nPosCCPD	:= Ascan( @aCols,{|X| X[1] == cChaveCCPD })
				nPosCC		:= Ascan( @aCols,{|X| X[12] == cChaveCC })					
				
				//----------------------------------
				//| Centro de Custo x Verba/Rubrica 
				//| Realiza o filtro para saber se a verba incide IRRF
				//| Seleciona a Verba dentro do SRA e pega seus respectivos dados
				//| Seleciona o CC    dentro da CTT e pega seus respectivos dados  
				//----------------------------------------------------------------
				If !(PosSrv( aPd[nI,1], SRA->RA_FILIAL, "RV_INCIRF" ) $ "31*32*33*34*35*51*52*53*54*55*81*82*83")
					//--------------------
					//| Verbas / Rubricas
					//| Guarda a area atual, entra na SRV e recupera os dados da verba
					//------------------------------------------------------------------
					aAreaSRV := GetArea()
					DBSelectArea("SRV")
					SRV->(DbSetOrder(1))
					If( SRV->( dbSeek( xFilial("SRV") + aPd[nI,1]  ) ) )
					
						//Tratamento de compartilhamento da tabela SRV
			          If !Empty(SRV->RV_FILIAL) .Or. FWModeAccess( "SRV", 1) + FWModeAccess( "SRV", 2) + FWModeAccess( "SRV", 3) != "CCC"
						    lGeraCod := .T.
						Else 
							lSemFilSRV := .T.
						EndIf							
						
						//------------------
						//| Lógica lGeraCod
						//| .T. -> Exclusiva | .F. -> Compartilhada
						//------------------------------------------
						If lGeraCod
							cIdeRubr := Iif(!Empty(SRV->RV_FILIAL),SRV->RV_FILIAL , (xFilial("SRV"),SRV->RV_FILIAL) )
						Else
							If cVersaoEnv >= "2.3"
								cIdeRubr := cEmpAnt
							Else
								cIdeRubr := ""
							EndIf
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
								aAdd(aErros, SRV->RV_COD + " - " + AllTrim( SRV->RV_DESC ) + " ")
							EndIf
						ElseIf( SRV->RV_NATUREZ == "9219" ) .And. !lCarrDep
							//-----------------
							//| Plano de Saude 
							//| Se a verba corrente tiver natureza de rubrica '9219' de plano de saude
							//| Entra na tabela RHR - Plano de Saude, localiza o registro do funcionário
							//| Verifica se o registro foi integrado com a folha, se sim: alimenta array
							//---------------------------------------------------------------------------
                         //se o cálculo do plano de saúde estiver fechado, ler RHS, senão RHR
							aAreaRCH := GetArea()
							DbSelectArea("RCH")
							RCH->( dbsetOrder( Retorder( "RCH" , "RCH_FILIAL+RCH_PROCES+RCH_ROTEIR+RCH_PER+RCH_NUMPAG" ) ) )
							cProces  := SRA->RA_PROCES
							cPeriodo := ANoMes(M->RG_DATADEM)
							cNumPag  := M->RG_SEMANA
							RCH->( dbSeek( xFilial("RCH") + cProces + cRoteiro + cPeriodo + cNumPag ) )
							If Empty(RCH->RCH_DTFECH)
								cTabRH := "RHR"
							Else
							    cTabRH := "RHS"
							EndIf
							RestArea(aAreaRCH)
                         GetRAssMed( SRA->RA_FILIAL, SRA->RA_MAT, "S016", cVersaoEnv, ANoMes(M->RG_DATADEM), @aDadosTRHR, @aDadosDRHR, cTabRH )
						    lCarrDep := .T.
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
						cTpLot  := CTT->CTT_TPLOT	// Tipo de Lotação (?!?)

						//Verifica se eh uma obra por meio do campo CTT_TIPO2
						If CTT->CTT_TPLOT == "01" .And. CTT->CTT_TIPO2 == "4" .And. CTT->CTT_CLASSE == "2"
							cTpInscr := CTT->CTT_TIPO2 // Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
							cInscr := CTT->CTT_CEI2 // Codigo da inscricao						
						Endif
                        
						//Verifica na tabela F0F se a Filial eh uma obra
						If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
							cCEIObra := ""
							If fBuscaOBRA( cFilEnv, @cCEIObra )   
								cTpInscr := "4" // Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
								cInscr := cCEIObra // Codigo da inscricao							
							EndIf							
						EndIf
					
						If EMPTY(cTpInscr) .OR. EMPTY(cInscr)
							nPosEstb := eVal(bEstab)
							If nPosEstb > 0
								cTpInscr:= aEstb[nPosEstb,3]
								cInscr	:= aEstb[nPosEstb,2]
							EndIf
						EndIf
						
						//Contagem da quantidade de CCs citados na rescisao
						If(nPosCC == 0)
							aAdd(aDadosCCT, {CTT->CTT_CUSTO, cTpInscr, cInscr, cCodLot  } )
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
											"Dados da Verba",;			//02 - Separador - Verbas/Rubricas
											cCodRubr,;					//03 - Codigo da Rubrica
											cIdeRubr,;					//04 - Ident   da Rubrica
											cPrcRubr,;					//05 - Percent da Rubrica
											"Dados do CC",;				//06 - Separador - Centro de Custo
											cCodLot,;					//07 - Codigo da Lotação
											cTpInscr,;					//08 - Tipo da inscricao (1CNPJ/2CPF/3CAEPF/4CNO)
											cInscr,;					//09 - Codigo da inscricao 
											cTpLot,;					//10 - Tipo de Lotação (?!?)
											"Dados da Grid",;			//11 - Separador - Centro de Custo
											aPd[nI,2],;					//12 - Centro de Custo
											aPd[nI,1],;					//13 - Verba da rescisão
											"",;						//14 - Descricao da verba
											aPd[nI,4],;					//15 - Horas da verba
											aPd[nI,5],;					//16 - Valor da verba
											aPd[nI,5],;					//17 - Acumulado da verba (valor inicial para soma)
											1})							//18 - Numero de registro repetidos (CC + PD)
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
				nPosEstb := eVal(bEstab)
				If nPosEstb > 0
					cTpInscr := aEstb[nPosEstb,3]
					cInscr := aEstb[nPosEstb,2]
				EndIf
			EndIf
				
			fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)
		
			If Empty(cFilEnv)
				cFilEnv:= cFilAnt
			EndIf
			
			fBusCadBenef(@aCodBenef,"FOL")
		 	For nI := 1 to len(aCodBenef)
				If ( aCodBenef[nI,15] == "S" ) //Apenas se Imprime % no Termo de Rescisao.
					nPerPens += aCodBenef[nI,2]
				EndIf
			Next nI
	
			nI := 0
			
			//Carregad Dados do Tabela S037, passando a data da Demissão como parâmetro.
			fCarrTab( @aTabS037, "S037", dDataRes, .T. , , , SRA->RA_FILIAL)
			For nCntS037 :=1 to Len(aTabS037)
				cSimples := aTabS037[nCntS037,11] // Simples Nacional
				If cSimples == "1"	
					cIndSimp := aTabS037[nCntS037,18] // Indicador do Tipo de Simples Nacional.
				EndIf
			Next nCntS037

			If AllTrim(aIncRes[02]) $ "I/A"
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
			cXml += "			<indPagtoAPI>" + IIf(AllTrim(aIncRes[02]) $ "I/A","S","N") + "</indPagtoAPI>"
			If !Empty(dDtProj) .And. AllTrim(aIncRes[02]) $ "I/A"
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
			cXml += "			<indCumprParc>" + AllTrim(cIndAvPrv) + "</indCumprParc>"
			
			
			If !Empty(AllTrim(M->RG_OBS))
				cXml +=        '<observacoes>'
				cXml +=				'<observacao>' + AllTrim(M->RG_OBS) + '</observacao>'
				cXml +=			'</observacoes>'
			EndIf
			
			//Sucessao Vinculos
			If !Empty(AllTrim(M->RG_SUCES))
				cXml +=			'<sucessaoVinc>'
				cXml +=				'<cnpjSucessora>' + AllTrim(M->RG_SUCES) +'</cnpjSucessora>'
				cXml +=			'</sucessaoVinc>'
			Endif

			//Só gera as verbas caso o MV_FASESOC esteja igual a 2 (Manutenção, Não Periódicos e Periódicos)
			If lXmlVerbas
				//Verbas de Rescisao
				cXml += "			<verbasResc>"
				
				//Looping para varrer as verbas
				cXml += "				<dmDev>"
				cXml += "					<ideDmDev>" + cIdDmDev + "</ideDmDev>"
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
								
					//Plano de Saude 
					If( Len(aDadosTRHR) > 0 )
						cXml += "							<infoSaudeColet>"
						For nW := 1 To Len(aDadosTRHR)			
							cXml += "								<detOper>"
							cXml += "									<cnpjOper>" + aDadosTRHR[nW,6] + "</cnpjOper>"
							cXml += "									<regANS>" + aDadosTRHR[nW,7] + "</regANS>"
							cXml += "									<vrPgTit>" + AllTrim( Transform(aDadosTRHR[nW,8],"@E 999999999.99") ) + "</vrPgTit>"
	
							If lVer2_3 .And. Len(aDadosDRHR) > 0
								 For nD := 1 To Len(aDadosDRHR)			
									 cXml += "								<detPlano>"
									 cXml += "				                 <tpDep>"+aDadosDRHR[nD,5]+"</tpDep>"
									 cXml += "									<cpfDep>" + aDadosDRHR[nD,1] + "</cpfDep>"
									 cXml += "									<nmDep>" + aDadosDRHR[nD,2] + "</nmDep>"
									 cXml += "									<dtNascto>" + aDadosDRHR[nD,3] + "</dtNascto>"						
									 cXml += "									<vlrPgDep>" + AllTrim( Transform(aDadosDRHR[nD,4],"@E 999999999.99") ) + "</vlrPgDep>"
									 cXml += "								</detPlano>"
								 Next
						    EndIf
	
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
					
					For nX := 1 To Len( aDadosRAZ )
						cXml += "					<remunOutrEmpr>"
						cXml += "						<tpInsc>" + aDadosRAZ[nX,9] + "</tpInsc>"
						cXml += "						<nrInsc>" + aDadosRAZ[nX,10] + "</nrInsc>"
						cXml += "						<codCateg>" + SRA->RA_CATEFD + "</codCateg>"
						cXml += "						<vlrRemunOE>" + AllTrim( Transform(aDadosRAZ[nX,11],"@E 999999999.99") ) + "</vlrRemunOE>"
						cXml += "					</remunOutrEmpr>"
					Next
					cXml += "				</infoMV>"
				EndIf
				If cVersaoEnv >= "2.4.02" .And. SRG->(ColumnPos("RG_NPROCS")) > 0 .And. !Empty(M->RG_NPROCS)  
				    cXml += "<procCS>"
				    cXml += "   <nrProcJud>"+M->RG_NPROCS+"</nrProcJud>"
        			cXml += "</procCS>"
				EndIf
				cXml += "			</verbasResc>"
			Endif
             If cVersaoEnv >= '2.4' .And. (Len(aPd_Aux) > 0 .Or. (cVersaoEnv < "2.4.02"  .And. Len(aPd_Aux) == 0 ))
                cXml += "           <consigFGTS>"
                IF Len(aPd_Aux) > 0
                    If fBuscConsig(aPd_Aux)
                        If cVersaoEnv <= "2.4
                            cXml += "             <idConsig>S</idConsig>"
                        EndIf
                        cXml += "               <insConsig>" + Alltrim(SRK->RK_BCOCONS )+ "</insConsig>"
                        cXml += "               <nrContr>" + Alltrim(SRK->RK_NRCONTR) + "</nrContr>"
                    EndIf
                EndIf
                If cVersaoEnv < "2.4.02"  .And. (Len(aPd_Aux) == 0 .Or. !("idConsig" $ cXml))
                    cXml += "               <idConsig>N</idConsig>"
                EndIf
                cXml += "           </consigFGTS>"
            EndIf
			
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
	GrvTxtArq(alltrim(cXml))
	fGp23Cons(@aFilInTaf, @aArrayFil,@cFilEnv)

	If Empty(cFilEnv)
		cFilEnv:= cFilAnt
	EndIf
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
			Help(,,,OemToAnsi(STR0001),OemToAnsi(STR0035) + SRA->RA_MAT + OemToAnsi(STR0036) + CRLF + cMsgErro,1,0)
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
Function GetAssMed( cFil, cMat, cTab, cFilRCC, cQual, cComp, cTabR )
Local cGetAlias  := ""
Local cRHSAlias  := GetNextAlias()
Local cChave     := ""
Local nSomaTotal := 0
Local nBusca     := 0
Local aDados     := {}

Default cFilRCC := "        "
Default cQual   := " "

cGetAlias  := GetNextAlias()

If cQual == "T"

    If cTabR == "RHR" //cálculo do plano de saúde aberto
		BeginSql Alias cGetAlias
				SELECT 
					RHR_FILIAL,
					RHR_MAT,
					RHR_CODFOR,
					RHR_PD,
					RHR_CODIGO,
					RHR_ORIGEM,
					RHR_TPLAN,
					RHR_TPFORN,
					RHR_VLRFUN,
					RHR_COMPPG,
					RCC_CONTEU,
					RCC_FIL,
					RCC_FILIAL
				 FROM 
					%Table:RHR% RHR
				JOIN 
					%Table:RCC% RCC
				ON 
					RHR_CODFOR = SUBSTRING(RCC_CONTEU,1,3)				
				WHERE 
					RHR_FILIAL = %Exp:( cFil )% AND
					RHR_MAT = %Exp:( cMat )% AND
					RHR_COMPPG = %Exp:( cComp )% AND
					RCC.RCC_CODIGO = %Exp:( cTab )% AND
					(RCC.RCC_FIL = ' ' OR RCC_FILIAL = %Exp:( cFilRCC )% ) AND
					RHR_ORIGEM = '1' AND //titular
					RHR_TPLAN = '1' OR RHR_TPLAN = '2'  AND //plano ou co-paticipacao
					RCC.%NotDel% AND
					RHR.%NotDel%
				GROUP BY
					RHR_FILIAL, RHR_MAT, RHR_CODFOR, RHR_PD, RHR_CODIGO, RHR_ORIGEM, RHR_TPLAN, RHR_TPFORN, RHR_VLRFUN, RHR_COMPPG, RCC_CONTEU, RCC_FIL, RCC_FILIAL
		EndSql
		
		While (cGetAlias)->(!Eof())
		   cChave := (cGetAlias)->RHR_FILIAL + (cGetAlias)->RHR_MAT + Substr( (cGetAlias)->RCC_CONTEU, 154, 14 ) + Substr( (cGetAlias)->RCC_CONTEU, 168,6 )
		   nBusca := Ascan( @aDados,{|X| X[1]+X[2]+X[3]+X[4] == cChave })
	  	   If nBusca > 0
	  	       aDados[nBusca, 5] += (cGetAlias)->RHR_VLRFUN
	  	   Else
	  	       aAdd(aDados, { (cGetAlias)->RHR_FILIAL ,;	//Filial da RHR - Plano de Saude
				    		     (cGetAlias)->RHR_MAT		,; //Matric da RHR - Plano de ADMSaude
						  	     Substr( (cGetAlias)->RCC_CONTEU, 154, 14 ),; //CNPJ Fornecedor 
							     Substr( (cGetAlias)->RCC_CONTEU, 168,6 )  ,; // ANS Fornecedor
							     (cGetAlias)->RHR_VLRFUN	 })
			EndIf					
		   ( cGetAlias )->(DbSkip())	
	   End   
   Else //cálculo do plano de saúde fechado
		BeginSql Alias cGetAlias
				SELECT 
					RHS_FILIAL,
					RHS_MAT,
					RHS_CODFOR,
					RHS_PD,
					RHS_CODIGO,
					RHS_ORIGEM,
					RHS_TPLAN,
					RHS_TPFORN,
					RHS_VLRFUN,
					RHS_COMPPG,
					RCC_CONTEU,
					RCC_FIL,
					RCC_FILIAL
				 FROM 
					%Table:RHS% RHS
				JOIN 
					%Table:RCC% RCC
				ON 
					RHS_CODFOR = SUBSTRING(RCC_CONTEU,1,3)					
				WHERE 
					RHS_FILIAL = %Exp:( cFil )% AND
					RHS_MAT = %Exp:( cMat )% AND					
					RCC.RCC_CODIGO = %Exp:( cTab )% AND
					(RCC.RCC_FIL = ' ' OR RCC_FILIAL = %Exp:( cFilRCC )% ) AND
					RHS_COMPPG = %Exp:( cComp )% AND
					RHS_ORIGEM = '1' AND //titular
					RHS_TPLAN = '1' OR RHS_TPLAN = '2'  AND //plano ou co-paticipacao
					RCC.%NotDel% AND
					RHS.%NotDel%
				GROUP BY
					RHS_FILIAL, RHS_MAT, RHS_CODFOR, RHS_PD, RHS_CODIGO, RHS_ORIGEM, RHS_TPLAN, RHS_TPFORN, RHS_VLRFUN, RHS_COMPPG, RCC_CONTEU, RCC_FIL, RCC_FILIAL
		EndSql
		
		While (cGetAlias)->(!Eof())
		   cChave := (cGetAlias)->RHS_FILIAL + (cGetAlias)->RHS_MAT + Substr( (cGetAlias)->RCC_CONTEU, 154, 14 ) + Substr( (cGetAlias)->RCC_CONTEU, 168,6 )
		   nBusca := Ascan( @aDados,{|X| X[1]+X[2]+X[3]+X[4] == cChave })
	  	   If nBusca > 0
	  	       aDados[nBusca, 5] += (cGetAlias)->RHS_VLRFUN
	  	   Else
	  	       aAdd(aDados, { (cGetAlias)->RHS_FILIAL ,;	//Filial da RHS - Plano de Saude
				    		     (cGetAlias)->RHS_MAT		,; //Matric da RHS - Plano de ADMSaude
						  	     Substr( (cGetAlias)->RCC_CONTEU, 154, 14 ),; //CNPJ Fornecedor 
							     Substr( (cGetAlias)->RCC_CONTEU, 168,6 )  ,; // ANS Fornecedor
							     (cGetAlias)->RHS_VLRFUN	 })
			EndIf					
		   ( cGetAlias )->(DbSkip())	
	   End
    EndIf
Else
    If cTabR == "RHR" //cálculo do plano de saúde aberto
		BeginSql Alias cGetAlias
				SELECT 
					SRB.RB_NOME,
					SRB.RB_DTNASC,
					SRB.RB_CIC,
					SRB.RB_TPDEP,
					RHR.RHR_FILIAL,
					RHR.RHR_MAT,
					RHR.RHR_CODIGO,
					RHR.RHR_ORIGEM,
					RHR.RHR_TPLAN,
					RHR.RHR_COMPPG,
					RHR.RHR_VLRFUN 
			    FROM 
					%Table:RHR% RHR
				JOIN 
					%Table:SRB% SRB
				ON 
					RHR.RHR_FILIAL = SRB.RB_FILIAL AND
					RHR.RHR_MAT    = SRB.RB_MAT    AND 
					RHR.RHR_CODIGO = SRB.RB_COD //sequencia do dependente 
				WHERE 
					RHR.RHR_FILIAL     = %Exp:( cFil )% AND
					RHR.RHR_MAT        = %Exp:( cMat )% AND
					RHR.RHR_COMPPG     = %Exp:( cComp )% AND
					RHR.RHR_ORIGEM     = '2' AND //pegar apenas dependentes
					RHR.RHR_TPLAN = '1' OR RHR.RHR_TPLAN = '2'  AND //plano ou co-paticipacao
					RHR.%NotDel%  AND 
					SRB.%NotDel%
		EndSql
	
		While (cGetAlias)->(!Eof())
		   cChave := (cGetAlias)->RB_CIC
		   nBusca := Ascan( @aDados,{|X| X[1] == cChave })
	  	   If nBusca > 0
	  	       aDados[nBusca, 4] += (cGetAlias)->RHR_VLRFUN
	      Else 
	  	       aAdd(aDados, { (cGetAlias)->RB_CIC ,;	
				    		     (cGetAlias)->RB_NOME,; 
				    		     (cGetAlias)->RB_DTNASC,;
				    		     (cGetAlias)->RHR_VLRFUN,;
							     (cGetAlias)->RB_TPDEP})
			EndIf					
		   ( cGetAlias )->(DbSkip())	
	   End
    Else //cálculo do plano de saúde fechado
		BeginSql Alias cGetAlias
				SELECT 
					SRB.RB_NOME,
					SRB.RB_DTNASC,
					SRB.RB_CIC,
					SRB.RB_TPDEP,
					RHS.RHS_FILIAL,
					RHS.RHS_MAT,
					RHS.RHS_CODIGO,
					RHS.RHS_ORIGEM,
					RHS.RHS_TPLAN,
					RHS.RHS_COMPPG,
					RHS.RHS_VLRFUN 
			    FROM 
					%Table:RHS% RHS
				JOIN 
					%Table:SRB% SRB
				ON 
					RHS.RHS_FILIAL = SRB.RB_FILIAL AND
					RHS.RHS_MAT    = SRB.RB_MAT    AND 
					RHS.RHS_CODIGO = SRB.RB_COD //sequencia do dependente 
				WHERE 
					RHS.RHS_FILIAL     = %Exp:( cFil )% AND
					RHS.RHS_MAT        = %Exp:( cMat )% AND
					RHS.RHS_COMPPG     = %Exp:( cComp )% AND
					RHS.RHS_ORIGEM     = '2' AND //pegar apenas dependentes
					RHS.RHS_TPLAN = '1' OR RHS.RHS_TPLAN = '2'  AND //plano ou co-paticipacao
					RHS.%NotDel%             AND 
					SRB.%NotDel%
		EndSql
	
		While (cGetAlias)->(!Eof())
		   cChave := (cGetAlias)->RB_CIC
		   nBusca := Ascan( @aDados,{|X| X[1] == cChave })
	  	   If nBusca > 0
	  	       aDados[nBusca, 4] += (cGetAlias)->RHS_VLRFUN
	      Else 
	  	       aAdd(aDados, { (cGetAlias)->RB_CIC ,;	
				    		     (cGetAlias)->RB_NOME,; 
				    		     (cGetAlias)->RB_DTNASC,;
				    		     (cGetAlias)->RHS_VLRFUN,;
							     (cGetAlias)->RB_TPDEP})
			EndIf					
		   ( cGetAlias )->(DbSkip())	
	   End
    EndIf
EndIf
( cGetAlias )->( dbCloseArea() )

Return aDados

Function GetRAssMed( cFil, cMat, cTab, cVersao, cPer, aDadosTRHR, aDadosDRHR, cTabRH )
Local cGetAlias  := ""
Local cRHRAlias  := GetNextAlias()
Local nSomaTotal := 0
Local nPos			:= 0
Local nX			:= 0

cGetAlias  := GetNextAlias()

If cTabRH == "RHR" //cálculo do plano de saúde aberto

	BeginSql Alias cGetAlias
		SELECT 
			RHR_FILIAL,
			RHR_MAT,
			RHR_CODFOR,
			RHR_PD,
			RHR_CODIGO,
			RHR_TPLAN,
			RHR_ORIGEM,
			RHR_COMPPG,
			RHR_TPFORN,
			SUM(RHR_VLRFUN) TOTAL,
			RCC_CONTEU
		 FROM 
			%Table:RHR% RHR
		JOIN 
			%Table:RCC% RCC
		ON 
			RHR_CODFOR = SUBSTRING(RCC_CONTEU,1,3)

		WHERE 
			RHR_FILIAL = %Exp:( cFil )% AND
			RHR_MAT = %Exp:( cMat )% AND
           (RHR_TPLAN = '1' OR RHR_TPLAN = '2') AND //plano ou co-paticipacao   
           RHR_ORIGEM = '1'AND //titular
           RHR_COMPPG =  %Exp:( cPer )% AND
			(RCC.RCC_FIL = ' ' OR RCC.RCC_FIL = RHR_FILIAL) AND
			RCC.RCC_CODIGO = %Exp:( cTab )% AND

			RCC.%NotDel% AND
			RHR.%NotDel%
		GROUP BY
			RHR_FILIAL, RHR_MAT, RHR_CODFOR, RHR_PD, RHR_CODIGO, RHR_TPLAN, RHR_ORIGEM, RHR_COMPPG, RHR_TPFORN, RCC_CONTEU
	EndSql
	
	While ( (cGetAlias)->( !Eof() ) )
	
		BeginSql Alias cRHRAlias
				SELECT 
					SRB.RB_NOME,
					SRB.RB_DTNASC,
					SRB.RB_CIC,
					SRB.RB_TPDEP,
					SRB.RB_COD,
					RHR.RHR_VLRFUN 
			    FROM 
					%Table:RHR% RHR
				JOIN 
					%Table:SRB% SRB
				ON 
					RHR.RHR_FILIAL = SRB.RB_FILIAL AND
					RHR.RHR_MAT    = SRB.RB_MAT    AND 
					RHR.RHR_CODIGO = SRB.RB_COD //sequencia do dependente 
				WHERE 
					RHR.RHR_FILIAL     = %Exp:( (cGetAlias)->RHR_FILIAL )% AND
					RHR.RHR_MAT        = %Exp:( (cGetAlias)->RHR_MAT )%    AND
					RHR.RHR_TPFORN     = %Exp:( (cGetAlias)->RHR_TPFORN )%    AND
					RHR.RHR_ORIGEM     = '2' AND //apenas dependentes
                  (RHR.RHR_TPLAN = '1' OR  RHR.RHR_TPLAN = '2') AND //plano ou co-paticipacao  
					RHR.%NotDel%             AND 
					SRB.%NotDel%
		EndSql
	
	   While (cRHRAlias)->(!Eof())
		  nPos := ascan(aDadosDRHR,{|X| X[6]==(cRHRAlias)->(RB_COD) })
		  If nPos == 0
			  AAdd ( aDadosDRHR, {(cRHRAlias)->(RB_CIC), (cRHRAlias)->(RB_NOME), (cRHRAlias)->(RB_DTNASC),  (cRHRAlias)->(RHR_VLRFUN), fTpDep(Alltrim((cRHRAlias)->(RB_TPDEP)),cVersao),(cRHRAlias)->(RB_COD)} )
		  Else
			  aDadosDRHR[nPos,4] += (cRHRAlias)->(RHR_VLRFUN)
		  EndIf
		  (cRHRAlias)->(DBSkip())
	   End

	   (cRHRAlias)->(DBCloseArea())
			
	   nPos := ascan(aDadosTRHR,{|X| X[6]+x[7] == Substr( (cGetAlias)->RCC_CONTEU, 154, 14 ) + Substr( (cGetAlias)->RCC_CONTEU, 168,9 ) })
	   If nPos == 0
		   aAdd(aDadosTRHR, { 	(cGetAlias)->RHR_FILIAL ,;	//Filial da RHR - Plano de Saude
									(cGetAlias)->RHR_MAT		,; //Matric da RHR - Plano de Saude
									(cGetAlias)->RHR_CODFOR	,; //CodFor da RHR - Plano de Saude
									(cGetAlias)->RHR_PD		,; //Verba  da RHR - Plano de Saude
									(cGetAlias)->RHR_CODIGO	,; //Depend da RHR - Plano de Saude
									Substr( (cGetAlias)->RCC_CONTEU, 154, 14 ),; //CNPJ Fornecedor 
									Substr( (cGetAlias)->RCC_CONTEU, 168,9 )  ,; // ANS Fornecedor
									(cGetAlias)->TOTAL	 })
	  Else
		  If Empty((cGetAlias)->RHR_CODIGO)
			  aDadosTRHR[nPos,8] += (cGetAlias)->TOTAL
		  EndIf
	  EndIf    								
								
	  ( cGetAlias )->(DbSkip())
  EndDo
  ( cGetAlias )->( dbCloseArea() )
  
Else //cálculo do plano de saúde fechado

	BeginSql Alias cGetAlias
		SELECT 
			RHS_FILIAL,
			RHS_MAT,
			RHS_CODFOR,
			RHS_PD,
			RHS_CODIGO,
			RHS_TPLAN,
			RHS_ORIGEM,
			RHS_COMPPG,
			RHS_TPFORN,
			SUM(RHS_VLRFUN) TOTAL,
			RCC_CONTEU
		 FROM 
			%Table:RHS% RHS
		JOIN 
			%Table:RCC% RCC
		ON 
			RHS_CODFOR = SUBSTRING(RCC_CONTEU,1,3)

		WHERE 
			RHS_FILIAL = %Exp:( cFil )% AND
			RHS_MAT = %Exp:( cMat )% AND
           (RHS_TPLAN = '1' OR RHS_TPLAN = '2') AND //plano ou co-paticipacao   
           RHS_ORIGEM = '1'AND //titular
           RHS_COMPPG =  %Exp:( cPer )% AND
			(RCC.RCC_FIL = ' ' OR RCC.RCC_FIL = RHS_FILIAL) AND
			RCC.RCC_CODIGO = %Exp:( cTab )% AND

			RCC.%NotDel% AND
			RHS.%NotDel%
		GROUP BY
			RHS_FILIAL, RHS_MAT, RHS_CODFOR, RHS_PD, RHS_CODIGO, RHS_TPLAN, RHS_ORIGEM, RHS_COMPPG, RHS_TPFORN, RCC_CONTEU
	EndSql
	
	While ( (cGetAlias)->( !Eof() ) )
	
		BeginSql Alias cRHRAlias
				SELECT 
					SRB.RB_NOME,
					SRB.RB_DTNASC,
					SRB.RB_CIC,
					SRB.RB_TPDEP,
					SRB.RB_COD,
					RHS.RHS_VLRFUN 
			    FROM 
					%Table:RHS% RHS
				JOIN 
					%Table:SRB% SRB
				ON 
					RHS.RHS_FILIAL = SRB.RB_FILIAL AND
					RHS.RHS_MAT    = SRB.RB_MAT    AND 
					RHS.RHS_CODIGO = SRB.RB_COD //sequencia do dependente 
				WHERE 
					RHS.RHS_FILIAL     = %Exp:( (cGetAlias)->RHS_FILIAL )% AND
					RHS.RHS_MAT        = %Exp:( (cGetAlias)->RHS_MAT )%    AND
					RHS.RHS_TPFORN     = %Exp:( (cGetAlias)->RHS_TPFORN )%    AND
					RHS.RHS_ORIGEM     = '2' AND //apenas dependentes
                  (RHS.RHS_TPLAN = '1' OR  RHS.RHS_TPLAN = '2') AND //plano ou co-paticipacao  
					RHS.%NotDel%             AND 
					SRB.%NotDel%
		EndSql
	
	   While (cRHRAlias)->(!Eof())
		  nPos := ascan(aDadosDRHR,{|X| X[6]==(cRHRAlias)->(RB_COD) })
		  If nPos == 0
			  AAdd ( aDadosDRHR, {(cRHRAlias)->(RB_CIC), (cRHRAlias)->(RB_NOME), (cRHRAlias)->(RB_DTNASC),  (cRHRAlias)->(RHS_VLRFUN), fTpDep(Alltrim((cRHRAlias)->(RB_TPDEP)),cVersao),(cRHRAlias)->(RB_COD)} )
		  Else
			  aDadosDRHR[nPos,4] += (cRHRAlias)->(RHS_VLRFUN)
		  EndIf
		  (cRHRAlias)->(DBSkip())
	   End

	   (cRHRAlias)->(DBCloseArea())
			
	   nPos := ascan(aDadosTRHR,{|X| X[6]+x[7] == Substr( (cGetAlias)->RCC_CONTEU, 154, 14 ) + Substr( (cGetAlias)->RCC_CONTEU, 168,9 ) })
	   If nPos == 0
		   aAdd(aDadosTRHR, { 	(cGetAlias)->RHS_FILIAL ,;	//Filial da RHR - Plano de Saude
									(cGetAlias)->RHS_MAT		,; //Matric da RHR - Plano de Saude
									(cGetAlias)->RHS_CODFOR	,; //CodFor da RHR - Plano de Saude
									(cGetAlias)->RHS_PD		,; //Verba  da RHR - Plano de Saude
									(cGetAlias)->RHS_CODIGO	,; //Depend da RHR - Plano de Saude
									Substr( (cGetAlias)->RCC_CONTEU, 154, 14 ),; //CNPJ Fornecedor 
									Substr( (cGetAlias)->RCC_CONTEU, 168,9 )  ,; // ANS Fornecedor
									(cGetAlias)->TOTAL	 })
	  Else
		  If Empty((cGetAlias)->RHS_CODIGO)
			  aDadosTRHR[nPos,8] += (cGetAlias)->TOTAL
		  EndIf
	  EndIf    								
								
	  ( cGetAlias )->(DbSkip())
  EndDo
  ( cGetAlias )->( dbCloseArea() )

EndIf  
Return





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

/*/{Protheus.doc} fTpDep(aDependent,lVer23)
Função que retorna a string xml do tipo de dependente
@type  Function
@author Eduardo
@since 08/09/2017
@version 1.0
@param aDependent, array, array com o dependente
@param lVer23, boolean, Checagem da versão do esocial
@return cXml,String, retorno do tipo de dependente tratando as duas versões do eSocial.
/*/
static function fTpDep(cDependent,cVersEnvio)
Local cDep:= ""

Default cVersEnvio := "2.2"
If cVersEnvio == "2.3"
	if val(cDependent)<03 
		cDep := cDependent
	elseif val(cDependent)==03 .or. val(cDependent) ==05
		cDep := '03'
	elseif val(cDependent)==04 
		cDep := '04'					     	
	elseif val(cDependent)>=06 .and. val(cDependent) <=08							     	
		cDep := '06'
	elseif val(cDependent)==09
		cDep := '09'
	elseif val(cDependent)==10
		cDep := '10'
	elseif val(cDependent)==11
		cDep := '11'
	elseif val(cDependent)==12
		cDep := '12'
	elseif val(cDependent)==13						
		cDep := '99'
	Endif
Else
	if val(cDependent)<03 
		cDep := cDependent
	elseif val(cDependent)==03 .or. val(cDependent) ==05
		cDep := '03'
	elseif val(cDependent)==04 
		cDep := '08'					     	
	elseif val(cDependent)>=06 .and. val(cDependent) <=08							     	
		cDep := '04'
	elseif val(cDependent)==09
		cDep := '05'
	elseif val(cDependent)==10
		cDep := '06'
	elseif val(cDependent)==11
		cDep := '07'
	elseif val(cDependent)==12
		cDep := '15'
	elseif val(cDependent)==13						
		cDep := '99'
	Endif
EndIF
Return cDep


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³fBuscConsig     ºAutor ³Renan Borges   ³ Data ³  06/11/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Procura o registro da SRK com consig. com fgts.	          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM026C                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function fBuscConsig(aVerbas)
Local lRet	:= .F.
Local nX	:= 0
Local aArea := GetArea()

DbSelectArea("SRK")
DbSetOrder(1)
For nx := 1 to Len(aVerbas)
	If SRK->( DbSeek(SRA->RA_FILIAL+SRA->RA_MAT+aVerbas[nx,1]))
		If SRK->RK_CONSFGT == '1'
			lRet := .T.
			Exit
		EndIf
	EndIf
Next

RestArea(aArea)
Return lRet

/*/{Protheus.doc} fTrf2299
Funcao responsavel por realizar a integracao com o TAF na transferencia entre Grupo/Empresas diferentes
@author jose.silveira
@since 28/03/2018
@version 12.1.17
/*/
Function fTrf2299( cCodDslg, cFilEnv, cCgcPara, dDataTRF, cVersaoEnv, cMsgRet )

	Local aArea 		:= GetArea()
	Local lGravou		:= .T.
	Local cMsgErro    	:= ""
	
	Default cVersaoEnv 	:= '2.2'
	
	//----------------
	//| Evento S-2299
	//| Inicio da geracao do evento de desligamento
	//----------------------------------------------
	//-------------------
	//| Inicio do XML
	//------------------- 
	cXml :=	'<eSocial>'
	cXml += 	'<evtDeslig>'
	
	//Dados do Trabalhador
	cXml +=			'<ideVinculo>'
	cXml +=				'<cpfTrab>' + AllTrim(SRA->RA_CIC) + '</cpfTrab>'
	cXml +=				'<nisTrab>' + AllTrim(SRA->RA_PIS) + '</nisTrab>'
	cXml +=				'<matricula>' + AllTrim(SRA->RA_CODUNIC) + '</matricula>'
	cXml +=			'</ideVinculo>"
	
	//Dados do Desligamento
	cXml += 		'<infoDeslig>'
	cXml += 			'<mtvDeslig>' + cCodDslg + '</mtvDeslig>'
	cXml += 			'<dtDeslig>' + Dtos(dDataTRF) + '</dtDeslig>'
	cXml += 			'<indPagtoAPI>N</indPagtoAPI>'

	//Indicador de cumprimento de aviso prévio => 4 - Aviso prévio indenizado ou não exigível.
    cXml += 			'<indCumprParc>4</indCumprParc>'

	//Pensao Alimenticia => 0 - Não existe pensão alimentícia;
	cXml +=				'<pensAlim>0</pensAlim>'
	
	//Sucessao Vinculos
	If !Empty(AllTrim(cCgcPara))
		cXml +=			'<sucessaoVinc>'
		cXml +=				'<cnpjSucessora>' + AllTrim(cCgcPara) +'</cnpjSucessora>'
		cXml +=			'</sucessaoVinc>'
	Endif

	If cVersaoEnv >= '2.4'
		cXml += 		'<consigFGTS>'
		cXml += 			'<idConsig>N</idConsig>'
		cXml += 		'</consigFGTS>'
	EndIf

	//Fechamentos de Tags
	cXml += 		'</infoDeslig>'
	cXml +=		'</evtDeslig>'
	cXml +=	'</eSocial>'
	//-------------------
	//| Final do XML
	//-------------------	

	GrvTxtArq(alltrim(cXml))

	aErros := TafPrepInt( cEmpAnt, cFilEnv, cXml, , "1", "S2299")
	
	If Len(aErros) > 0
		lGravou := .F.
		cMsgRet := aErros[1]
	Endif

	RestArea(aArea)

Return lGravou
#Include 'Protheus.ch'
#include 'Fileio.ch'

#Define D_EVENT	 1 //Eventos
#Define D_BENEF	 2 //Beneficiarios
#Define D_DESPE	 3 //Despesas
#Define D_AMD "ambulatorial"
#Define D_HOS "hospitalar"
#Define D_OBS "hospitalarObstetricia"
#Define D_ODO "odontologico"
#Define F_BLOCK  512
#Define MV_PLQDOBS	GetNewPar("MV_PLQDOBS",.T.)//Indica para o SIP na central se imprime T o quadro obstetrico ou F hospitalar
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLCNXMLSIP

Gera o arquivo XML para o SIP 

@param cCodOpe		Numero de registro da operadora na ANS
@param cCodObr		Chave da obrigacao
@param cCodComp		Chave do compromisso
@param cAno			Ano do compromisso

@author timoteo.bega
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLCNXMLSIP(cCodOpe,cCodObr,cCodComp,cAno,cTipo)
	Local 	cSequen 	:= GetNewPar("MV_PLSEQSIP","000000000001")	
	Local nCod			:= val(cCodComp)
	Local lOk			:= .T.
	Local cTexto		:= ""
	Private cDir    	:= "c:\"//MV_PAR06
	Private cMesIni		:= AllTrim(StrZero(nCod + 2*(nCod-1),2)) //Calcula o m๊s inicial do trimestre Ex.: 3บ trimestre -> 3 + 2*(3-1) = m๊s 7
	Private cPerData	:= Alltrim(cAno)+SUBSTR(cCodComp,2,2)//Periodo
	Private cDtOcorren	:= ""//Referencia
	Private cPicEvento	:= "@E 99999999999" 
	Private cPicBenefi 	:= "@E 99999999999" 
	Private cPicTotal 	:= "@E 99999999999.99" 	
	Private isXMLOnFile	:= .F.//Quando o XML maior que .7 MB, e usado um arquivo secundario para nao estourar o String do Protheus.
	Private lCriaHashFi	:= .T.	
	Private cXmlTempFile	:= ""
	Private cXmlSwapFile := ""
	Private cHashFile	:= "siphashfile.txt"  	
	Private cTipPla		:= ""	
	Private cUF			:=	Space(2)
	Private cAnoSel		:=	cAno
	
	If Pergunte("PLSSIPXML",.T.)
		
		cDir := IIf(alltrim(MV_PAR01)=="","C:\",alltrim(MV_PAR01))
		cXmlTempFile	:= Alltrim(cDir)+"sipbuffer.xml"
		cXmlSwapFile:= Alltrim(cDir)+"sipswap.xml"
		
		
		//Valido se os XSDs estใo na pasta do SIP
		if !existDir("\sip")
			nRet := makeDir( "\sip" )
			if nRet != 0
				lAdminEmp := .T.
				lOk := .F.
				cTexto := "Nใo foi possํvel criar o diret๓rio " + GetPvProfString(cEnvServ, "RootPath", "C:\MP811\Protheus_Data", GetADV97()) + "\sip" + " "  //"Nใo foi possํvel criar o diret๓rio \cfglog no servidor"###"C:\MP811\Protheus_Data"
				cTexto += Replicate("-",30) + Chr(13)
				cTexto += Replicate("-",30) + Chr(13)
			endIf
		endif
		
		if lOk
			
			cDirSip := "\sip"
		
			cArq := ""
			aArqSch := directory(cDirSip + "\SIPV1_02.XSD")
			If len(aArqSch) = 0
				If Len(aArqSch) == 0
					cArq += IIf(Empty(cArq),"",",") + " SIPV1_02.XSD"
				EndIf 
			EndIf
			aArqSch1 := directory(cDirSip + "\SIPSIMPLETYPEV1_02.XSD")
			If Len(aArqSch1) == 0
				cArq += IIf(Empty(cArq),"",",") + " SIPSIMPLETYPEV1_02.XSD"
			EndIf 
			aArqSch2 := directory(cDirSip + "\SIPCOMPLEXTYPEV1_02.XSD")
			If Len(aArqSch2) == 0
				cArq += IIf(Empty(cArq),"",",") + " SIPCOMPLEXTYPEV1_02.XSD"
			EndIf
			If !Empty(cArq)
				cTexto += "O(s) arquivo(s) "+ cDirSip +"\" + cArq + " nใo foi(ram) encontrado(s) no servidor." + Chr(13)
				cTexto += Replicate("-",30) + Chr(13)
				cTexto += Replicate("-",30) + Chr(13)
				LogGerArq(cTexto)
			Else
				BA0->(DbSetOrder(5))
				If BA0->(DbSeek(xFilial("BA0")+cCodOpe))
					//Organiza o XML para envio.
					Processa( {||MontaSIPXml(cSequen,cCodOpe) } , "Processando" , "Aguarde gera็ใo do XML SIP" , .F. )
				Else
					MsgAlert("Operadora nใo localizada.")
				EndIf
			EndIf
		Else
			LogGerArq(cTexto)
		EndIf
	EndIf	
Return .T.
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MontaSIPXml

Monta as mensagens do SIP XML

@param cSequen		Sequencial do arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function MontaSIPXml(cSequen,cCodOpe)
	Local cXmlOnMemory	:=	""
	//Atencao nao mudar a ordem de declaracao das variaveis cTag?????
	Local cTagMsgSip 	:=	TMensagemSIP()
	Local cTagCabecalho	:=	TCabecalho(cSequen)	
	Local cTagMensagem	:=	""
	Local cTagFimSip	:=	SIPMontaXML("mensagemSIP",,,,,,,.F.,.T.,,,,.F.)
	Default cCodOpe	:= ""
	
	cTagMensagem := TagMensagem(cSequen,cCodOpe)
	
	If isXMLOnFile
		//Insere os itens que estao faltando do XML.
		InsInXMLTemp(cTagCabecalho,.T.)
		InsInXMLTemp(cTagMsgSip,.T.) 
		
		InsInXMLTemp(TEpilogo(),.F.)		
		InsInXMLTemp(cTagFimSip,.F.)				
	Else
		cXmlOnMemory	+= cTagMsgSip
		cXmlOnMemory	+= cTagCabecalho
		cXmlOnMemory	+= cTagMensagem
		cXmlOnMemory 	+=	TEpilogo()		
		cXmlOnMemory	+= cTagFimSip
	EndIf
   
   
	IncProc("Gravando arquivo....")
	ProcessMessage()
	//Grava o arquivo do SIP
	WriteXMLFile(cXmlOnMemory,cSequen)
	If MsgYesNo("Deseja marcar o compromisso como 4-Em processamento ANS ?","TOTVS")
		MarcaComp()
	EndIf
	
Return .T.
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMensagemSIP

Inicializa o cabecalho do arquivo e chama a montagem do arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function TMensagemSIP()
	Local cXMLCabec	:=	""
	Local cTmpTag		:=	""
	
	cTmpTag := "version="+'"1.0"'+" encoding="+'"ISO-8859-1"'+"?"
	cXMLCabec += SIPMontaXML("?xml",,,,,,,.T.,.F.,.T.,cTmpTag,,.F.)
		
	cTmpTag :='xsi:noNamespaceSchemaLocation="http://www.ans.gov.br/padroes/sip/schemas/sipV1_02.xsd" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"'
	cXMLCabec += SIPMontaXML("",,,,,,,.F.,.F.,,cTmpTag,,.F.)

	cXMLCabec += SIPMontaXML("mensagemSIP",,,,,,,.T.,.F.,.T.,cTmpTag,,.F.)
	
Return cXMLCabec
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TCabecalho

Escreve o cabecalho do arquivo e chama a montagem do arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function TCabecalho(cSequen)
	Local cTag	:=	""
	ProcRegua(1)
	IncProc("Gerando cabe็alho do arquivo...")
	
	cTag += SIPMontaXML("cabecalho",,,,,,4,.T.,.F.,,,,.T.)
	
	cTag += SIPMontaXML("identificacaoTransacao",,,,,,8,.T.,.F.,,,,.T.)
	cTag += SIPMontaXML("tipoTransacao","ENVIO_SIP",,,,,12,.T.,.T.,,,,.T.)
	cTag += SIPMontaXML("sequencialTransacao",cSequen,,,,,12,.T.,.T.,,,,.T.) //MV_PLSEQSIP
	cDate:=  Gravadata(ddatabase,.F.,8)
	cTag += SIPMontaXML("dataHoraRegistroTransacao",Substr(cDate,1,4)+"-"+Substr(cDate,5,2)+"-"+Substr(cDate,7,2)+"T"+Time(),,,,,12,.T.,.T.,,,,.T.)
	cTag += SIPMontaXML("identificacaoTransacao",,,,,,8,.F.,.T.,,,,.T.)
	
	cTag += SIPMontaXML("origem",,,,,,8,.T.,.F.,,,,.T.)
	//
	If ! Empty(BA0->BA0_SUSEP)
		cTag += SIPMontaXML("registroANS",PadL(Trim(BA0->BA0_SUSEP),6,"0"),,,,,12,.T.,.T.,,,,.T.)
	Else
		cTag += SIPMontaXML("cnpj",PadL(Trim(BA0->BA0_CGC),14,"0"),,,,,12,.T.,.T.,,,,.T.)
	EndIf
	
	cTag += SIPMontaXML("origem",,,,,,8,.F.,.T.,,,,.T.)
	
	cTag += SIPMontaXML("destino",,,,,,8,.T.,.F.,,,,.T.)
	//CNPJ da ANS : 03.589.068/0001-46
	cTag += SIPMontaXML("cnpj",PadL("03589068000146",14,"0"),,,,,12,.T.,.T.,,,,.T.)

	cTag += SIPMontaXML("destino",,,,,,8,.F.,.T.,,,,.T.)
	
	cTag += SIPMontaXML("versaoPadrao","1.02",,,,,8,.T.,.T.,,,,.T.)
	
	cTag += SIPMontaXML("identificacaoSoftwareGerador",,,,,,8,.T.,.F.,,,,.T.)
	cTag += SIPMontaXML("nomeAplicativo","Microsiga Protheus Serie T",,,,,12,.T.,.T.,,,,.T.)
	cTag += SIPMontaXML("versaoAplicativo","11",,,,,12,.T.,.T.,,,,.T.)
	cTag += SIPMontaXML("fabricanteAplicativo","TOTVS",,,,,12,.T.,.T.,,,,.T.)
	cTag += SIPMontaXML("identificacaoSoftwareGerador",,,,,,8,.F.,.T.,,,,.T.)
	
	cTag += SIPMontaXML("cabecalho",,,,,,4,.F.,.T.,,,,.T.)             
	
	If isXMLOnFile	
		InsInXMLTemp(cTag,.T.)
	EndIf

Return cTag
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TagMensagem

Escreve a mensagem do SIP

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------                
Static Function TagMensagem(cSequen,cCodOpe)
	Local cTagMsg			:=	"" 
	Local cTagFormCont	:=	""
	Default cSequen		:= "" 
	Default cCodOpe		:= ""

	IncProc("Carregando detalhes do arquivo...")
	ProcessMessage()  

	//Forma de Contratacao
	cTagMsg += SIPMontaXML("mensagem",,,,,,4,.T.,.F.,,,,.T.)
	cTagMsg += SIPMontaXML("operadoraParaANS",,,,,,8,.T.,.F.,,,,.T.) //OpeANS
	cTagMsg += SIPMontaXML("sipOperadoraParaAns",,,,,,8,.T.,.F.,,,,.T.) //sipOperadoraParaAns

		cTagMsg += SIPMontaXML("envioSip",,,,,,12,.T.,.F.,,,,.T.) //EnvioSIP	 
			//dataTrimestreReconhecimento na abertura
			cTagMsg += SIPMontaXML("dataTrimestreReconhecimento",,,,,,16,.T.,.F.,,,,.T.) 
			cTagMsg += SIPMontaXML("dia","01",,,,,20,.T.,.T.,,,,.T.)     
			cTagMsg += SIPMontaXML("mes",cMesIni,,,,,20,.T.,.T.,,,,.T.)  
			cTagMsg += SIPMontaXML("ano",cAnoSel,,,,,20,.T.,.T.,,,,.T.) 
			cTagMsg += SIPMontaXML("dataTrimestreReconhecimento",,,,,,16,.F.,.T.,,,,.T.)		
			//fim dataTrimestreReconhecimento
	
			cTagMsg += SIPMontaXML("formaContratacao",,,,,,16,.T.,.F.,,,,.T.) 

			//Segmentacao
			cTagFormCont := TFormaContratacao(20,cCodOpe)		
			
			If isXMLOnFile
				InsInXMLTemp(cTagMsg,.T.)				
				cTagMsg	:= ""
			Else
				cTagMsg	+=	cTagFormCont
			EndIf
	
			cTagMsg += SIPMontaXML("formaContratacao",,,,,,16,.F.,.T.,,,,.T.)
		cTagMsg += SIPMontaXML("envioSip",,,,,,12,.F.,.T.,,,,.T.) //EnvioSIP
		
	cTagMsg += SIPMontaXML("sipOperadoraParaAns",,,,,,8,.F.,.T.,,,,.T.) // OpeANS
	cTagMsg += SIPMontaXML("operadoraParaANS",,,,,,8,.F.,.T.,,,,.T.) // OpeANS
	cTagMsg += SIPMontaXML("mensagem",,,,,,4,.F.,.T.,,,,.T.) //Mensagem

	If isXMLOnFile
		InsInXMLTemp(cTagMsg,.F.)
		cTagMsg	:= ""
	EndIf

Return cTagMsg
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TEpilogo

Escreve o epilogo do arquivo 

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function TEpilogo()
	Local	cTag := ""

	cTag += SIPMontaXML("epilogo",,,,,,4,.T.,.F.,,,,.F.)
		cTag += SIPMontaXML("hash",GetXmlEpilogo(),,,,,4,.T.,.T.,,,.T.,.F.)
	cTag += SIPMontaXML("epilogo",,,,,,4,.F.,.T.,,,,.F.)

Return cTag
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} QueryEspostos

Monta a area de trabalho com os dados dos beneficiarios expostos

@param cTipPla		Tipo de contratacao do plano
@param cItem		Item assistencial

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function QueryEspostos(cTipPla, cItem)
Local cSql	:=	""

	//cChave := "B3M_FORCON+B3M_SEGMEN+B3M_ITEM"
	//Recupero os beneficiแrios por Tipo de contrato, segmenta็ใo e classifica็ใo
	cSql	+=	"Select B3M_FORCON,B3M_ITEM,MAX(B3M_QTDBEN) B3M_QTDBEN"
	cSql	+=	"From   " + RetSqlName("B3M")
	cSql	+=	"	Where		"+RetSqlName("B3M")+".D_E_L_E_T_ = ' ' "
	cSql	+=	"	AND B3M_FILIAL = '" + xFilial("B3M") + "' " 
	cSql	+=	"	AND B3M_TRIREC = '" + cPerData + "' " 
	cSql	+=	"	AND B3M_FORCON = '" + cTipPla + "' "
	//cSql	+=	"	AND B3M_SEGMEN = '" + cSeg + "' "
	cSql	+=	"	AND B3M_ITEM = '" + cItem + "' "
	cSql	+=	"	AND B3M_QTDEVE > 0 AND B3M_VLRTOT > 0 "
	cSql	+=	" GROUP BY B3M_FORCON,B3M_ITEM "
	cSql	+=	" ORDER BY B3M_QTDBEN DESC "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TrbEspo",.F.,.T.)

Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} QueryEspostos

Monta a area de trabalho com os dados dos beneficiarios expostos

@param cTipPla		Tipo de contratacao do plano
@param cItem		Item assistencial

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function QueryUF(cTipPla)
Local cSql	:=	""
Local lRet	:= .T. 
	//cChave := "B3M_FORCON+B3M_SEGMEN+B3M_UF"
	//Recupero os registros da tabela sintetica por Tipo de contrato, segmenta็ใo e classifica็ใo
	cSql	+=	"Select DISTINCT B3M_FORCON,B3M_UF,B3M_TRIOCO "
	cSql	+=	"From   " + RetSqlName("B3M")
	cSql	+=	"	Where		"+RetSqlName("B3M")+".D_E_L_E_T_ = ' ' "
	cSql	+=	"	AND B3M_UF <> 'FC' "
	cSql	+=	"	AND B3M_FILIAL = '" + xFilial("B3M") + "' " 
	cSql	+=	"	AND B3M_TRIREC = '" + cPerData + "' " 
	cSql	+=	"	AND B3M_FORCON = '" + cTipPla + "' "
	//cSql	+=	"	AND B3M_SEGMEN = '" + cSeg + "' "
	cSql	+=	" ORDER BY B3M_UF, B3M_TRIOCO, B3M_FORCON "
	
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TrbUF",.F.,.T.)
	
	lRet := !TrbUF->(Eof())
Return lRet
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} QueryEventos

Monta a area de trabalho com os dados das despeas

@param cTipPla		Tipo de contratacao do plano
@param cUF			Unidade federativa / estado
@param cItem		Item assistencial

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function QueryEventos(cTipPla,cUF,cItem)
Local cSql	:=	""
//cChave := "B3M_FORCON+B3M_SEGMEN+B3M_UF+B3M_ITEM"
//Recupero os registros da tabela sintetica por Tipo de contrato, segmenta็ใo e classifica็ใo
	cSql	+=	"Select B3M_FORCON,B3M_UF,B3M_ITEM,B3M_VLRTOT,B3M_QTDEVE,B3M_TRIOCO "
	cSql	+=	"From   " + RetSqlName("B3M")
	cSql	+=	"	Where		"+RetSqlName("B3M")+".D_E_L_E_T_ = ' ' "
	cSql	+=	"	AND B3M_UF <> 'FC' "
	cSql	+=	"	AND B3M_FILIAL = '" + xFilial("B3M") + "' " 
	cSql	+=	"	AND B3M_TRIREC = '" + cPerData + "' " 
	cSql	+=	"	AND B3M_TRIOCO = '" + cDtOcorren + "' "
	cSql	+=	"	AND B3M_FORCON = '" + cTipPla + "' "
	//cSql	+=	"	AND B3M_SEGMEN = '" + cSeg + "' "
	cSql	+=	"	AND B3M_UF = '" + cUF + "' "
	cSql	+=	"	AND B3M_ITEM = '" + cItem + "' "
	cSql	+=	"	AND B3M_QTDEVE > 0 AND B3M_VLRTOT > 0 "
	cSql	+=	" ORDER BY B3M_FORCON,B3M_UF "
	cSql := ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TrbEve",.F.,.T.)
Return
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TFormaContratacao

Monta as tags por forma de contratacao

@param nIdent		Tamanho do deslocamento

@return cTag		Conteudo da Tag que ira para o arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function TFormaContratacao(nIdent,cCodOpe)
Local nForCont	:= 0
Local cTag		:=	""
Local aForCon	:= {}
Default cCodOpe	:= ""

aForCon := GetFormaContratacao(cCodOpe)
	
	For nForCont := 1 to Len(aForCon)	//Trazer apenas 
		If aForCon[nForCont,1] == '1'
			cContTag		:= "individualFamiliar"
		ElseIf aForCon[nForCont,1] == '2'
			cContTag		:= "coletivoEmpresarial"
		ElseIf aForCon[nForCont,1] == '3'
			cContTag		:= "coletivoAdesao"
		EndIf
	
		IncProc("Carregando dados da tag " + cContTag)
		ProcessMessage()  
	
		cTag += SIPMontaXML(cContTag,,,,,,nIdent,.T.,.F.,,,,.T.)
		cTag += SIPMontaXML("segmentacao",,,,,,nIdent+4,.T.,.F.,,,,.T.)
		
		cTipPla := aForCon[nForCont,1]
		cSegEmAnalise	:=	""
		//'1=Ambulatorial;2=Hospitalar;3=Hospitalar obstetrico;4=Odontologico'
		
		cSegEmAnalise		:= D_AMD
		IncProc("Carregando dados do segmento " + cSegEmAnalise)
		ProcessMessage()  
		cTag += TagAmbulatorial(nIdent+8,cTipPla)
		ChkXMLSize(@cTag)
	
		If MV_PLQDOBS

			cSegEmAnalise		:= D_OBS
			IncProc("Carregando dados do segmento " + cSegEmAnalise)
			ProcessMessage()
			cTag += TagObsHospitalar(nIdent+8,cTipPla)
			ChkXMLSize(@cTag)
		
		Else

			cSegEmAnalise		:= D_HOS
			IncProc("Carregando dados do segmento " + cSegEmAnalise)
			ProcessMessage()
			cTag += TagHospitalar(nIdent+8,cTipPla)
			ChkXMLSize(@cTag)
		
		EndIf
	
		cSegEmAnalise		:= D_ODO
		IncProc("Carregando dados do segmento " + cSegEmAnalise)
		ProcessMessage()
		cTag += TagOdontologico(nIdent+8,cTipPla)

		cTag += SIPMontaXML("segmentacao",,,,,,nIdent+4,.F.,.T.,,,,.T.)				
		cTag += SIPMontaXML(cContTag,,,,,,nIdent,.F.,.T.,,,,.T.)		

		ChkXMLSize(@cTag)
		
	Next nForCon

Return cTag 
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TagAmbulatorial

Monta e retorna a tag ambulatorial

@param nIdent		Tamanho do deslocamento
@param cTipPla		Tipo de contratacao do plano

@return cTag		Conteudo da Tag que ira para o arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function TagAmbulatorial(nIdent,cTipPla)
	Local cTag		:=	""	
	
	If QueryUF(cTipPla)
		cTag += SIPMontaXML("ambulatorial",,,,,,nIdent,.T.,.F.,,,,.T.)

		
			Do While !TrbUF->(Eof()) .and. TrbUF->(B3M_FORCON) == cTipPla
				cTag += SIPMontaXML("quadro",,,,,,nIdent+4,.T.,.F.,,,,.T.)	
				cDtOcorren := Alltrim(TrbUF->B3M_TRIOCO)
					//Cabecalho
					cTag += TagDataTrimestreOcorrencia(cDtOcorren,TrbUF->B3M_UF)  
									
					//ItenConsultas Medicas
					cTag += TItensConsultasMedicas(nIdent+8)
			
					//ItensOutrosAtendAmbu
					cTag += TItensOutrosAtendAmbu(nIdent+8)				
			
					//ItensExames
					cTag += TItensExames(nIdent+8)				
			
					//ItensTerapias
					cTag += TItensTerapias(nIdent+8)				
			
					//ItensDemDespMedHosp
					cTag += 	TItensDemDespMedHosp(nIdent+8)
					cTag += SIPMontaXML("quadro",,,,,,nIdent+4,.F.,.T.,,,,.T.) 
					cDtOcorren := ""	
		
				TrbUF->(DbSkip())
			EndDo
							
		cTag += SIPMontaXML("ambulatorial",,,,,,nIdent+4,.F.,.T.,,,,.T.)
	EndIf				
	TrbUF->(Dbclosearea())

Return cTag       
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TagHospitalar

Monta e retorna a tag hospitalar

@param nIdent		Tamanho do deslocamento
@param cTipPla		Tipo de contratacao do plano

@return cTag		Conteudo da Tag que ira para o arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function TagHospitalar(nIdent,cTipPla)
	Local cTag	:=	""

	//A tag hospitalar obstreticia contem todos os iten do hospitalar + obstrtecia.
	cTag	:=	TagObsHospitalar(nIdent,cTipPla)

Return cTag
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TagObsHospitalar

Monta e retorna a tag observacao hospitalar

@param nIdent		Tamanho do deslocamento
@param cTipPla		Tipo de contratacao do plano

@return cTag		Conteudo da Tag que ira para o arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function TagObsHospitalar(nIdent,cTipPla)
	Local cTag	:=	""

	If QueryUF(cTipPla)

		cTag += SIPMontaXML(cSegEmAnalise,,,,,,nIdent,.T.,.F.,,,,.T.)
		
			Do While !TrbUF->(Eof()) .AND.TrbUF->(B3M_FORCON) == cTipPla

				cDtOcorren := Alltrim(TrbUF->B3M_TRIOCO)
				
				cTag += SIPMontaXML("quadro",,,,,,nIdent+4,.T.,.F.,,,,.T.)	
					//Cabecalho
					cTag += TagDataTrimestreOcorrencia(cDtOcorren,TrbUF->B3M_UF)    
					
					//ct_quadroHospInternacoes
					cTag += TCtQuadroHospInternacoes(nIdent+8)
					//
					cTag += TInterObstetricas(nIdent+8)
					//parto    
					If cSegEmAnalise == D_OBS
						cTag += TParto(nIdent+8)
					EndIf
					//
					cTag += TCausaInterna(nIdent+8)
					//nascidoVivo
					If cSegEmAnalise == D_OBS
						cTag +=	TNascidoVivo(nIdent+8)
					EndIf
					//
					cTag += TDemDespMedHosp(nIdent+8)					
	
				cTag += SIPMontaXML("quadro",,,,,,nIdent+4,.F.,.T.,,,,.T.)				
				cDtOcorren := ""									
				TrbUF->(dbSkip())

			EndDo

		cTag += SIPMontaXML(cSegEmAnalise,,,,,,nIdent+4,.F.,.T.,,,,.T.)				

	EndIf

	TrbUF->(Dbclosearea())

Return cTag
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TagOdontologico

Monta e retorna a tag odontologico

@param nIdent		Tamanho do deslocamento
@param cTipPla		Tipo de contratacao do plano

@return cTag		Conteudo da Tag que ira para o arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function TagOdontologico(nIdent,cTipPla)
	Local cTag		:=	""         

	If QueryUF(cTipPla)
		cTag += SIPMontaXML("odontologico",,,,,,nIdent,.T.,.F.,,,,.T.)
		
			Do While !TrbUF->(Eof()) .AND.TrbUF->(B3M_FORCON) == cTipPla
				cDtOcorren := Alltrim(TrbUF->B3M_TRIOCO)				
				cTag += SIPMontaXML("quadro",,,,,,nIdent+4,.T.,.F.,,,,.T.)	
					
					//Cabecalho
					cTag += TagDataTrimestreOcorrencia(cDtOcorren,TrbUF->B3M_UF)    
										
					//procOdonto
					cTag += TagProcOdonto(nIdent+8)
	
				cTag += SIPMontaXML("quadro",,,,,,nIdent+4,.F.,.T.,,,,.T.)				
				TrbUF->(dbSkip())
			EndDo
		cTag += SIPMontaXML("odontologico",,,,,,nIdent+4,.F.,.T.,,,,.T.)				
	EndIf
	TrbUF->(Dbclosearea())
Return cTag  
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TagDataTrimestreOcorrencia

Monta e retorna a tag trimestre de ocorrencia

@param cAnoMes		Trimestre de ocorrencia
@param cUF			Unidade federativa / estado

@return cTag		Conteudo da Tag que ira para o arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------                                                    
Static Function TagDataTrimestreOcorrencia(cAnoMes,cUf)
	Local cTag		:=	""
	Local cMes		:=	"10"  
	
	cTag += SIPMontaXML("dataTrimestreOcorrencia",,,,,,36,.T.,.F.,,,,.T.)  // data trimestre de ocorrencia
	
	If Substr(cAnoMes,5,2)=='01'
		cMes := "01"
	ElseIF Substr(cAnoMes,5,2)=='02'
		cMes := "04"
	ElseIf Substr(cAnoMes,5,2)=='03'
		cMes := "07"
	EndIf
	
	cTag += SIPMontaXML("dia","01",,,,,40,.T.,.T.,,,,.T.)
	cTag += SIPMontaXML("mes",cMes,,,,,40,.T.,.T.,,,,.T.)
	cTag += SIPMontaXML("ano",Substr(cAnoMes,1,4),,,,,40,.T.,.T.,,,,.T.)
	cTag += SIPMontaXML("dataTrimestreOcorrencia",,,,,,36,.F.,.T.,,,,.T.) 
	cTag += SIPMontaXML("uf",cUf,,,,,36,.T.,.T.,,,,.T.)
	
Return cTag
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TItensConsultasMedicas

Monta e retorna a tag itens consultas medicas

@param nIdent		Tamanho do deslocamento

@return cTag		Conteudo da Tag que ira para o arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//-------------------------------------------------------------------------------------------------- 
Static Function TItensConsultasMedicas(nIdent)
	Local cTag			:=	""

	cTag += SIPMontaXML("itensConsultasMedicas",,,,,,nIdent,.T.,.F.,,,,.T.)
		cTag += SIPMontaXML("consultasMedicas",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
		//Monta o Totalizador
		cTag += GetTagEvento("",{D_EVENT,D_BENEF,D_DESPE},nIdent+8,"A")
		//
		cTag += TagMedicasAmbConsulta(nIdent+12)
		
		cTag += TagMedProntSocConsulta(nIdent+12)

		cTag += SIPMontaXML("consultasMedicas",,,,,,nIdent+4,.F.,.T.,,,,.T.)				
	cTag += SIPMontaXML("itensConsultasMedicas",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TagMedicasAmbConsulta

Monta e retorna a tag itens consultas medicas ambulatoriais

@param nIdent		Tamanho do deslocamento

@return cTag		Conteudo da Tag que ira para o arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------               
Static Function TagMedicasAmbConsulta(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("consultasMedicasAmb",,,,,,nIdent,.T.,.F.,,,,.T.)		
		//Totais
		cTag += GetTagEvento("",{D_EVENT,D_BENEF,D_DESPE},nIdent+4,"A1")
		
		//Eventos
		cTag += GetTagEvento("alergiaImunologia"			,{D_EVENT},nIdent+4	,"A11")
		cTag += GetTagEvento("angiologia" 					,{D_EVENT},nIdent+4	,"A12")
		cTag += GetTagEvento("cardiologia" 			  	,{D_EVENT},nIdent+4	,"A13")
		cTag += GetTagEvento("cirurgiaGeral" 				,{D_EVENT},nIdent+4	,"A14")
		cTag += GetTagEvento("clinicaMedica" 				,{D_EVENT},nIdent+4	,"A15")
		cTag += GetTagEvento("dermatologia" 				,{D_EVENT},nIdent+4	,"A16")
		cTag += GetTagEvento("endocrinologia" 		  		,{D_EVENT},nIdent+4	,"A17")
		cTag += GetTagEvento("gastroenterologia" 	  		,{D_EVENT},nIdent+4	,"A18")
		cTag += GetTagEvento("geriatria" 					,{D_EVENT},nIdent+4	,"A19")
		cTag += GetTagEvento("ginecologiaObstetricia" 	,{D_EVENT},nIdent+4	,"A110")
		cTag += GetTagEvento("hematologia" 					,{D_EVENT},nIdent+4	,"A111")
		cTag += GetTagEvento("mastologia" 					,{D_EVENT},nIdent+4	,"A112")
		cTag += GetTagEvento("nefrologia" 					,{D_EVENT},nIdent+4	,"A113")
		cTag += GetTagEvento("neurocirurgia" 				,{D_EVENT},nIdent+4	,"A114")
		cTag += GetTagEvento("neurologia" 					,{D_EVENT},nIdent+4	,"A115")
		cTag += GetTagEvento("oftalmologia" 				,{D_EVENT},nIdent+4	,"A116")
		cTag += GetTagEvento("oncologia" 					,{D_EVENT},nIdent+4	,"A117")
		cTag += GetTagEvento("otorrinolaringologia"		,{D_EVENT},nIdent+4	,"A118")
		cTag += GetTagEvento("pediatria" 					,{D_EVENT},nIdent+4	,"A119")
		cTag += GetTagEvento("proctologia" 			  		,{D_EVENT},nIdent+4	,"A120")
		cTag += GetTagEvento("psiquiatria" 			  		,{D_EVENT},nIdent+4	,"A121")
		cTag += GetTagEvento("reumatologia" 				,{D_EVENT},nIdent+4	,"A122")
		cTag += GetTagEvento("tisiopneumologia" 			,{D_EVENT},nIdent+4	,"A123")
		cTag += GetTagEvento("traumatologiaOrtopedica"	,{D_EVENT},nIdent+4	,"A124")
		cTag += GetTagEvento("urologia" 				  		,{D_EVENT},nIdent+4	,"A125")

	cTag += SIPMontaXML("consultasMedicasAmb",,,,,,nIdent,.F.,.T.,,,,.T.)	
	
Return cTag 
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TagMedProntSocConsulta

Monta e retorna a tag itens consultas medicas me pronto socorro

@param nIdent		Tamanho do deslocamento

@return cTag		Conteudo da Tag que ira para o arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//-------------------------------------------------------------------------------------------------- 
Static Function TagMedProntSocConsulta(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("consultaMedProntSoc",,,,,,nIdent,.T.,.F.,,,,.T.)		
		//Totais
		cTag += GetTagEvento("",{D_EVENT,D_BENEF,D_DESPE},nIdent+4,"A2")			

	cTag += SIPMontaXML("consultaMedProntSoc",,,,,,nIdent,.F.,.T.,,,,.T.)	

Return cTag
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TItensOutrosAtendAmbu

Monta e retorna a tag outros atendimentos ambulatoriais

@param nIdent		Tamanho do deslocamento

@return cTag		Conteudo da Tag que ira para o arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//-------------------------------------------------------------------------------------------------- 
Static Function TItensOutrosAtendAmbu(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("itensOutrosAtendAmbu",,,,,,nIdent,.T.,.F.,,,,.T.)
		cTag += SIPMontaXML("outrosAtendAmb",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
		//Monta o Totalizador
		cTag += GetTagEvento("",{D_EVENT,D_BENEF,D_DESPE},nIdent+8,"B")
		//
		cTag += 	TOutrosAtendAmb(nIdent+12)

		cTag += SIPMontaXML("outrosAtendAmb",,,,,,nIdent+4,.F.,.T.,,,,.T.)	 
	cTag += SIPMontaXML("itensOutrosAtendAmbu",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag  
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TItensOutrosAtendAmbu

Monta e retorna a tag outros atendimentos ambulatoriais por especialidade

@param nIdent		Tamanho do deslocamento

@return cTag		Conteudo da Tag que ira para o arquivo

@author TOTVS PLS Team
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------               
Static Function TOutrosAtendAmb(nIdent)
	Local cTag	:=	""

	cTag += GetTagEvento("consultaSessaoFisio" 	,{D_EVENT},nIdent+4	,"B1")
	cTag += GetTagEvento("consultaSessaoFono"	,{D_EVENT},nIdent+4	,"B2")
	cTag += GetTagEvento("consultaSessaoNutri"	,{D_EVENT},nIdent+4	,"B3")
	cTag += GetTagEvento("consultaSessaoTerap"	,{D_EVENT},nIdent+4	,"B4")
	cTag += GetTagEvento("consultaSessaoPsico"	,{D_EVENT},nIdent+4	,"B5")

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TItensExames(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("itensExames",,,,,,nIdent,.T.,.F.,,,,.T.)
		cTag += SIPMontaXML("exames",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
		//Monta o Totalizador
		cTag += GetTagEvento("",{D_EVENT,D_BENEF,D_DESPE},nIdent+8,"C")			
		//
		cTag += 	TExames(nIdent+12)

		cTag += SIPMontaXML("exames",,,,,,nIdent+4,.F.,.T.,,,,.T.)	 
	cTag += SIPMontaXML("itensExames",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TExames(nIdent)
	Local cTag	:=	""

	cTag += GetTagEvento("ressonanciaMagnet" 			,{D_EVENT},nIdent+4	,"C1")
	cTag += GetTagEvento("tomografiaComputa"			,{D_EVENT},nIdent+4	,"C2")
	//procedDiagnCitopat
	cTag += SIPMontaXML("procedDiagnCitopat",,,,,,nIdent+4,.T.,.F.,,,,.T.)		
	cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+8,"C3")//
	cTag += SIPMontaXML("procedDiagnCitopat",,,,,,nIdent+4,.F.,.T.,,,,.T.)	
	cTag += GetTagEvento("densitometriaOssea"			,{D_EVENT},nIdent+4	,"C4")
	cTag += GetTagEvento("ecodopplerTranstora"		,{D_EVENT},nIdent+4	,"C5")
	cTag += GetTagEvento("broncoscopiabiopsia"		,{D_EVENT},nIdent+4	,"C6")
	cTag += GetTagEvento("endoscopiaDigestiva"		,{D_EVENT},nIdent+4	,"C7")
	cTag += GetTagEvento("colonoscopia"					,{D_EVENT},nIdent+4	,"C8")
	cTag += GetTagEvento("holter24h"						,{D_EVENT},nIdent+4	,"C9")
	//Tag mamografia cont้m subItens
	cTag += SIPMontaXML("mamografiaConvDig",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
	cTag += GetTagEvento("",{D_EVENT},nIdent+4,"C10")		
		cTag += SIPMontaXML("mamografia50a69",,,,,,nIdent+4,.T.,.F.,,,,.T.)		
		cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+8,"C101")//
		cTag += SIPMontaXML("mamografia50a69",,,,,,nIdent+4,.F.,.T.,,,,.T.)	
	cTag += SIPMontaXML("mamografiaConvDig",,,,,,nIdent+4,.F.,.T.,,,,.T.)				
	//	
	cTag += GetTagEvento("cintilografiaMiocard"		,{D_EVENT},nIdent+4	,"C11")
	cTag += GetTagEvento("cintilografiaRenal"			,{D_EVENT},nIdent+4	,"C12")
	cTag += GetTagEvento("hemoglobinaGlicada"			,{D_EVENT},nIdent+4	,"C13")
	cTag += SIPMontaXML("pesqSangueOculto",,,,,,nIdent+4,.T.,.F.,,,,.T.)		
	cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+8,"C14")//
	cTag += SIPMontaXML("pesqSangueOculto",,,,,,nIdent+4,.F.,.T.,,,,.T.)	
	cTag += GetTagEvento("radiografia"					,{D_EVENT},nIdent+4	,"C15")
	cTag += GetTagEvento("testeErgometrico"			,{D_EVENT},nIdent+4	,"C16")
	cTag += GetTagEvento("ultraSonAbdoTotal"			,{D_EVENT},nIdent+4	,"C17")
	cTag += GetTagEvento("ultraSonAbdoInfer"			,{D_EVENT},nIdent+4	,"C18")
	cTag += GetTagEvento("ultraSonAbdoSuper"			,{D_EVENT},nIdent+4	,"C19")
	cTag += GetTagEvento("ultraSonObstMorfo"			,{D_EVENT},nIdent+4	,"C20")

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/              
Static Function TItensTerapias(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("itensTerapias",,,,,,nIdent,.T.,.F.,,,,.T.)
		cTag += SIPMontaXML("terapias",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
		//Monta o Totalizador
		cTag += GetTagEvento("",{D_EVENT,D_BENEF,D_DESPE},nIdent+8,"D")			
		//
		cTag += 	TTerapias(nIdent+12)

		cTag += SIPMontaXML("terapias",,,,,,nIdent+4,.F.,.T.,,,,.T.)	 
	cTag += SIPMontaXML("itensTerapias",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ  
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TTerapias(nIdent)
	Local cTag	:=	""

	cTag += GetTagEvento("transfusaoAmbulatorial" 	,{D_EVENT},nIdent+4	,"D1")
	cTag += GetTagEvento("quimioSistemica" 			,{D_EVENT},nIdent+4	,"D2")
	cTag += GetTagEvento("radioterapiaMegavolt" 		,{D_EVENT},nIdent+4	,"D3")
	cTag += GetTagEvento("hemodialiseAguda" 			,{D_EVENT},nIdent+4	,"D4")
	cTag += GetTagEvento("hemodialiseCronica" 		,{D_EVENT},nIdent+4	,"D5")
	cTag += GetTagEvento("implanteDispIntrauterino" ,{D_EVENT},nIdent+4	,"D6")
	
Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/                 
Static Function TItensDemDespMedHosp(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("itensDemDespMedHosp",,,,,,nIdent,.T.,.F.,,,,.T.)
		cTag += GetTagEvento("demaisDespMedHosp",{D_DESPE},nIdent+4,"H")
	cTag += SIPMontaXML("itensDemDespMedHosp",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TCtQuadroHospInternacoes(nIdent)
	Local cTag			:=	""
	Local cTagQuadro  :=	"ct_quadroHospInternacoes"
	
	If cSegEmAnalise == D_OBS
		cTagQuadro	:=	"ct_quadroHospObstInternacoes"
	EndIf

	cTag += SIPMontaXML(cTagQuadro,,,,,,nIdent,.T.,.F.,,,,.T.)
		cTag += SIPMontaXML("internacoes",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
		//Monta o Totalizador
		cTag += GetTagEvento("",{D_EVENT,D_BENEF,D_DESPE},nIdent+8,"E")
		//
		cTag += TTipoInternacao(nIdent+12)
		//
		cTag += SIPMontaXML("internacoes",,,,,,nIdent+4,.F.,.T.,,,,.T.)	 
	cTag += SIPMontaXML(cTagQuadro,,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TTipoInternacao(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("tipoInternacao",,,,,,nIdent,.T.,.F.,,,,.T.)
	cTag += GetTagEvento("",{D_EVENT},nIdent+8,"E1")//Totalizando tipoInternaxao
	//Clinica
	cTag += GetTagEvento("clinica" 	,{D_EVENT},nIdent+8	,"E11")			
	//Cirurgica
	cTag += TCirurgica(nIdent+8) 
	//Pediatrica
	cTag += TPediatrica(nIdent+8) 
	//Psiquiatrica
	cTag += GetTagEvento("psiquiatrica" 	,{D_EVENT},nIdent+8	,"E15")			

	//Regime de internacao
	cTag += TRegimeInterncao(nIdent+8)

	cTag += SIPMontaXML("tipoInternacao",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/             
Static Function TCirurgica(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("cirurgica",,,,,,nIdent,.T.,.F.,,,,.T.)
		cTag += GetTagEvento("",{D_EVENT},nIdent+4	,"E12")//cirurgica

		cTag += GetTagEvento("cirurgiaBariatrica" 	,{D_EVENT},nIdent+4	,"E121")
		cTag += GetTagEvento("laqueaduraTubaria"	,{D_EVENT},nIdent+4	,"E122")
		cTag += GetTagEvento("vasectomia" 			,{D_EVENT},nIdent+4	,"E123")
		cTag += SIPMontaXML("fraturaFemur60",,,,,,nIdent+4,.T.,.F.,,,,.T.)		
		cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+8,"E124")//
		cTag += SIPMontaXML("fraturaFemur60",,,,,,nIdent+4,.F.,.T.,,,,.T.)	
		cTag += GetTagEvento("revisaoArtroplastia" 	,{D_EVENT},nIdent+4	,"E125")
		cTag += GetTagEvento("implanteCdi" 				,{D_EVENT},nIdent+4	,"E126")
		cTag += GetTagEvento("implantacaoMarcap" 		,{D_EVENT},nIdent+4	,"E127")

	cTag += SIPMontaXML("cirurgica",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TPediatrica(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("pediatrica",,,,,,nIdent,.T.,.F.,,,,.T.)
		cTag += GetTagEvento("" 	,{D_EVENT},nIdent+4	,"E14")//Pediatrica
		cTag += SIPMontaXML("internacaoRespira",,,,,,nIdent+4,.T.,.F.,,,,.T.)		
		cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+8,"E141")//
		cTag += SIPMontaXML("internacaoRespira",,,,,,nIdent+4,.F.,.T.,,,,.T.)	
		
		//
		cTag += SIPMontaXML("internacaoUtiNeo",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
		cTag += GetTagEvento(""	,{D_EVENT},nIdent+4,"E142")//internacaoUtiNeo
			cTag += GetTagEvento("internacoesUtiNeo48"	,{D_EVENT},nIdent+4,"E1421")		
		cTag += SIPMontaXML("internacaoUtiNeo",,,,,,nIdent+4,.F.,.T.,,,,.T.)				
		//
	cTag += SIPMontaXML("pediatrica",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TRegimeInterncao(nIdent)
Local cTag	:=	""

	cTag += SIPMontaXML("regimeInternacao",,,,,,nIdent,.T.,.F.,,,,.T.)

	cTag += GetTagEvento("",{D_EVENT},nIdent	,"E2")//regimeInternacao
	cTag += SIPMontaXML("hospitalar",,,,,,nIdent+4,.T.,.F.,,,,.T.)		
	cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+8,"E21")//
	cTag += SIPMontaXML("hospitalar",,,,,,nIdent+4,.F.,.T.,,,,.T.)	
		
	//Hospital Dia
	cTag += SIPMontaXML("hospitalDia",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
	cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+4	,"E22")
	cTag += GetTagEvento("hospitalSaudeMental"	,{D_EVENT},nIdent+8,"E221")
	cTag += SIPMontaXML("hospitalDia",,,,,,nIdent+4,.F.,.T.,,,,.T.)

	//
	cTag += SIPMontaXML("domiciliar",,,,,,nIdent+4,.T.,.F.,,,,.T.)		
	cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+8,"E23")//
	cTag += SIPMontaXML("domiciliar",,,,,,nIdent+4,.F.,.T.,,,,.T.)	
	cTag += SIPMontaXML("regimeInternacao",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TInterObstetricas(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("interObstetricas",,,,,,nIdent,.T.,.F.,,,,.T.)
		cTag += GetTagEvento("obstetrica" 	,{D_EVENT},nIdent+8	,"E13")			
	cTag += SIPMontaXML("interObstetricas",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TParto(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("parto",,,,,,nIdent,.T.,.F.,,,,.T.)
		//partoNormal
		cTag += GetTagEvento("partoNormal",{D_EVENT},nIdent+4	,"E131")
		//partoCesareo
		cTag += GetTagEvento("partoCesareo",{D_EVENT},nIdent+4	,"E132")
	cTag += SIPMontaXML("parto",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TCausaInterna(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("causaInterna",,,,,,nIdent,.T.,.F.,,,,.T.)
		//Neoplasias
		cTag += SIPMontaXML("neoplasias",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
		cTag += GetTagEvento("" 	,{D_EVENT},nIdent+8	,"F1")//neoplasias
			//cancerMamaFem
			cTag += SIPMontaXML("cancerMamaFem",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
			cTag += GetTagEvento("" 	,{D_EVENT},nIdent+8	,"F11")//cancerMamaFem
				cTag += GetTagEvento("tratCirurgCancerMam",{D_EVENT},nIdent+8	,"F111")							
			cTag += SIPMontaXML("cancerMamaFem",,,,,,nIdent+4,.F.,.T.,,,,.T.)	 			
			//cancerColoUtero
			cTag += SIPMontaXML("cancerColoUtero",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
			cTag += GetTagEvento("" 	,{D_EVENT},nIdent+8	,"F12")//cancerColoUtero
				cTag += GetTagEvento("tratCirurgCancerColo",{D_EVENT},nIdent+8	,"F121")							
			cTag += SIPMontaXML("cancerColoUtero",,,,,,nIdent+4,.F.,.T.,,,,.T.)	 			
			//cancerColonReto						
			cTag += SIPMontaXML("cancerColonReto",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
			cTag += GetTagEvento("" 	,{D_EVENT},nIdent+8	,"F13")//cancerColonReto			
				cTag += GetTagEvento("tratCirurgCancerColoReto",{D_EVENT},nIdent+8	,"F131")							
			cTag += SIPMontaXML("cancerColonReto",,,,,,nIdent+4,.F.,.T.,,,,.T.)	 			
			//cancerProstata
			cTag += SIPMontaXML("cancerProstata",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
			cTag += GetTagEvento("" 	,{D_EVENT},nIdent+8	,"F14")//cancerProstata			
				cTag += GetTagEvento("tratCirurgCancerProst",{D_EVENT},nIdent+8	,"F141")							
			cTag += SIPMontaXML("cancerProstata",,,,,,nIdent+4,.F.,.T.,,,,.T.)	 			
			//			
		cTag += SIPMontaXML("neoplasias",,,,,,nIdent+4,.F.,.T.,,,,.T.)	 
		
		//diabetesMellitus
		cTag += GetTagEvento("diabetesMellitus",{D_EVENT},nIdent+4	,"F2")
		
		//doencasAparelhoCirc
		cTag += SIPMontaXML("doencasAparelhoCirc",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
		cTag += GetTagEvento("" 	,{D_EVENT},nIdent+8	,"F3")//doencasAparelhoCirc			
			cTag += GetTagEvento("infartoAgudoMiocardio",{D_EVENT},nIdent+4	,"F31")			
			cTag += GetTagEvento("doencasHipertensivas",{D_EVENT},nIdent+4	,"F32")		
			cTag += GetTagEvento("insuficienciaCardCong",{D_EVENT},nIdent+4	,"F33")			
			//
			cTag += SIPMontaXML("doencasCerebrovasc",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
			cTag += GetTagEvento("" 	,{D_EVENT},nIdent+8	,"F34")//doencasCerebrovasc
				cTag += GetTagEvento("acidenteVascularCere",{D_EVENT},nIdent+8	,"F341")							
			cTag += SIPMontaXML("doencasCerebrovasc",,,,,,nIdent+4,.F.,.T.,,,,.T.)	 
		cTag += SIPMontaXML("doencasAparelhoCirc",,,,,,nIdent+4,.F.,.T.,,,,.T.)	 		
		//doencasAparelhoResp
		cTag += SIPMontaXML("doencasAparelhoResp",,,,,,nIdent+4,.T.,.F.,,,,.T.)	 
		cTag += GetTagEvento("" 	,{D_EVENT},nIdent+8	,"F4")//doencasAparelhoResp			
			cTag += GetTagEvento("doencaPulmoObstrCron",{D_EVENT},nIdent+4	,"F41")			
		cTag += SIPMontaXML("doencasAparelhoResp",,,,,,nIdent+4,.F.,.T.,,,,.T.)
		//causasExternas
		cTag += GetTagEvento("causasExternas",{D_EVENT},nIdent+4	,"F5")		
	cTag += SIPMontaXML("causaInterna",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TNascidoVivo(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("nascidoVivo",,,,,,nIdent,.T.,.F.,,,,.T.)
		//nascidoVivo
		cTag += GetTagEvento("nascidoVivo",{D_EVENT},nIdent+4	,"G")

	cTag += SIPMontaXML("nascidoVivo",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/                 
Static Function TDemDespMedHosp(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("demDespMedHosp",,,,,,nIdent,.T.,.F.,,,,.T.)
		//Deveria ser o Item H da tabela da ANS, porem o sistema de totalizacao esta separando 
		//o que e despesas Desp. Med. Hosp. do segmento ambulatorial e o que e do segmento hospitalar.
		//conforme alinhamento com o lider foi decido que sera enviado apenas o item despesas medicos hospitalar 
		//para o segmento ambulatorial.
		cTag += GetTagEvento("demaisDespMedHosp",{D_DESPE},nIdent+4	,"OO")			
	cTag += SIPMontaXML("demDespMedHosp",,,,,,nIdent,.F.,.T.,,,,.T.)

Return cTag	

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPXML    บAuthor ณPLS-Team            บ Date ณ  23/09/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function TagProcOdonto(nIdent)
	Local cTag	:=	""

	cTag += SIPMontaXML("procOdonto",,,,,,nIdent,.T.,.F.,,,,.T.)		
		//Totais
		cTag += SIPMontaXML("procedimentosOdonto",,,,,,nIdent+4,.T.,.F.,,,,.T.)		
			cTag += GetTagEvento("",{D_EVENT,D_BENEF,D_DESPE},nIdent+8,"I")//procedimentosOdonto
			//		
			cTag += SIPMontaXML("consultasOdontoInic",,,,,,nIdent+8,.T.,.F.,,,,.T.)	 
				cTag += GetTagEvento("",{D_EVENT,D_BENEF,D_DESPE},nIdent+12,"I1")	//Monta o Totalizador
			cTag += SIPMontaXML("consultasOdontoInic",,,,,,nIdent+8,.F.,.T.,,,,.T.)	 
			//
			cTag += SIPMontaXML("examesRadiograficos",,,,,,nIdent+8,.T.,.F.,,,,.T.)	 
				cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+12,"I2")	//Monta o Totalizador
			cTag += SIPMontaXML("examesRadiograficos",,,,,,nIdent+8,.F.,.T.,,,,.T.)	 
			//procedimentosPrevent
			cTag += SIPMontaXML("procedimentosPrevent",,,,,,nIdent+8,.T.,.F.,,,,.T.)	
				cTag += GetTagEvento("",{D_EVENT,D_BENEF,D_DESPE},nIdent+8,"I3")//procedimentosPrevent
				//
				cTag += GetTagEvento("atividadeEduIndividual" 	,{D_EVENT},nIdent+12	,"I31")          
				//
				cTag += GetTagEvento("aplicTopProfFluorHemi" 	,{D_EVENT},nIdent+12	,"I32")
				//
				cTag += SIPMontaXML("selanteElemDentario",,,,,,nIdent+8,.T.,.F.,,,,.T.)	 
					cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+12,"I33")	//Monta o Totalizador
				cTag += SIPMontaXML("selanteElemDentario",,,,,,nIdent+8,.F.,.T.,,,,.T.)	 
			cTag += SIPMontaXML("procedimentosPrevent",,,,,,nIdent+8,.F.,.T.,,,,.T.)				
			//procedimentosPrevent
			cTag += SIPMontaXML("raspSupraGengHemi",,,,,,nIdent+8,.T.,.F.,,,,.T.)	 
				cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+12,"I4")	//Monta o Totalizador
			cTag += SIPMontaXML("raspSupraGengHemi",,,,,,nIdent+8,.F.,.T.,,,,.T.)	 
   		//
			cTag += SIPMontaXML("restauraDenteDeciduo",,,,,,nIdent+8,.T.,.F.,,,,.T.)	 
				cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+12,"I5")	//Monta o Totalizador
			cTag += SIPMontaXML("restauraDenteDeciduo",,,,,,nIdent+8,.F.,.T.,,,,.T.)	 
			//
			cTag += SIPMontaXML("restauraDentePerma",,,,,,nIdent+8,.T.,.F.,,,,.T.)	 
				cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+12,"I6")	//Monta o Totalizador
			cTag += SIPMontaXML("restauraDentePerma",,,,,,nIdent+8,.F.,.T.,,,,.T.)	 
			//
			cTag += SIPMontaXML("exodontiasSimplesPer",,,,,,nIdent+8,.T.,.F.,,,,.T.)	 
				cTag += GetTagEvento("",{D_EVENT,D_BENEF,D_DESPE},nIdent+12,"I7")	//Monta o Totalizador
			cTag += SIPMontaXML("exodontiasSimplesPer",,,,,,nIdent+8,.F.,.T.,,,,.T.)	 
			//
			cTag += SIPMontaXML("trataEndoConclDentesD",,,,,,nIdent+8,.T.,.F.,,,,.T.)	 
				cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+12,"I8")	//Monta o Totalizador
			cTag += SIPMontaXML("trataEndoConclDentesD",,,,,,nIdent+8,.F.,.T.,,,,.T.)	 
			//
			cTag += SIPMontaXML("trataEndoConclDentesP",,,,,,nIdent+8,.T.,.F.,,,,.T.)	 
				cTag += GetTagEvento("",{D_EVENT,D_BENEF},nIdent+12,"I9")	//Monta o Totalizador
			cTag += SIPMontaXML("trataEndoConclDentesP",,,,,,nIdent+8,.F.,.T.,,,,.T.)	 
			//
			cTag += SIPMontaXML("protesesOdontologicas",,,,,,nIdent+8,.T.,.F.,,,,.T.)	 
				cTag += GetTagEvento("",{D_EVENT,D_BENEF,D_DESPE},nIdent+12,"I10")	//Monta o Totalizador
			cTag += SIPMontaXML("protesesOdontologicas",,,,,,nIdent+8,.F.,.T.,,,,.T.)	 
			//
			cTag += GetTagEvento("protesesOdontoUnitarias"	,{D_EVENT,D_DESPE},nIdent+8	,"I11")
		cTag += SIPMontaXML("procedimentosOdonto",,,,,,nIdent+4,.F.,.T.,,,,.T.)		
	cTag += SIPMontaXML("procOdonto",,,,,,nIdent,.F.,.T.,,,,.T.)	

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณGetTagEvenบAuthor ณMicrosiga           บ Date ณ  08/19/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GetTagEvento(cTagName,aReqEvent,nIdent,cItemSip)
	Local cTag		:=	""
	Local cValor	:=	"0"
	Local cTagItem	:=	""
	Local	cPicture	:=	""
	Local nReqIte	:=	0
	Local nValor	:=	0
	Local aValores := RetQtdEveVlr(TrbUF->B3M_FORCON,TrbUF->B3M_UF,cItemSip,aReqEvent)
	
	Default cTagName := ""
	
	If ! Empty(cTagName)
		cTag += SIPMontaXML(cTagName,,,,,,nIdent,.T.,.F.,,,,.T.)	 
	EndIf
		
		For nReqIte := 1 To Len(aReqEvent)
			nValor	:=	0
			//
			If aReqEvent[nReqIte] == D_EVENT
				cPicture	:= cPicEvento//"@E 9999999999" 
				cTagItem	:=	"eventos"
				nValor	:=	aValores[1]
			ElseIf aReqEvent[nReqIte] == D_BENEF
				cPicture	:= cPicBenefi//"@E 9999999999"
				cTagItem	:=	"beneficiarios"		
				nValor	:=	aValores[2]
			ElseIf aReqEvent[nReqIte] == D_DESPE
				cPicture 	:= cPicTotal//"@E 9999999999.99" 
				cTagItem	:=	"despesas"		
				nValor	:=	aValores[3]
			EndIf
			cValor	:=	Transform(nValor,cPicture)			
			cTag 		+= SIPMontaXML(cTagItem,cValor,,,,,nIdent+4,.T.,.T.,,,,.T.)		
		Next nReqIte

	If ! Empty(cTagName)		
		cTag += SIPMontaXML(cTagName,,,,,,nIdent,.F.,.T.,,,,.T.)				
	EndIf

Return cTag

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณTagMedicasบAuthor ณMicrosiga           บ Date ณ  08/19/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCriacao da tag consultasMedicasAmb                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/               
Static Function RetQtdEveVlr(cTipPla,cUF,cItem,aReqEvent)
Local aArea	:= GetArea()
Local aRet := {0,0,0}
Local nQtdEve := 0
Local nVlrTot := 0
Local nQtdBenef := 0
Local nPos		:= 0

nPos := Ascan(aReqEvent, D_EVENT) + Ascan(aReqEvent, D_DESPE) //Se estแ solicitando Evento e/ou Despesa
If nPos > 0 
	QueryEventos(cTipPla,cUF,cItem)
	If TrbEve->(!Eof())
		nQtdEve := TrbEve->B3M_QTDEVE
		nVlrTot := TrbEve->B3M_VLRTOT
	EndIf
	TrbEve->(Dbclosearea())
EndIf
nPos := Ascan(aReqEvent, D_BENEF) //Se estแ solicitando beneficiแrio
If nPos > 0
	QueryEspostos(cTipPla,cItem,cUF)
	If !TrbEspo->(Eof())
		nQtdBenef	:=	TrbEspo->B3M_QTDBEN
	EndIf
	TrbEspo->(Dbclosearea())
EndIf
aRet := {nQtdEve,nQtdBenef,nVlrTot}
RestArea(aArea)
	
Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณInsInXMLTeบAuthor ณMicrosiga           บ Date ณ  08/19/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function InsInXMLTemp(cXMLText,lOnTop)
	Local nFile			:=	0  
	Local nSwapFile	:=	0
	Local nBytesRead	:=	0
	Local cBuffer 		:= Space(F_BLOCK)
	Local lDone 		:= .F.

	If lOnTop
      //Cria um arquivo de swap.
		nSwapFile	:= FCreate(cXmlSwapFile,0,,.F.)
		FWrite(nSwapFile,StrTran(cXmlText,"> ","> "+chr(10)))
		
		//Abre o arquivo que contem os dados que serao adicionados ao final do arquivo de Swap
		nFile := FOpen(cXmlTempFile,FO_READWRITE + FO_SHARED)			
	   If nFile <> - 1
			Do While !lDone  
				nBytesRead := FRead(nFile,@cBuffer,F_BLOCK)
				If FWrite(nSwapFile,cBuffer, nBytesRead) < nBytesRead
					lDone := .T.
	    		Else
					lDone := (nBytesRead == 0)
	      		EndIf
			EndDo
			FClose(nSwapFile)
			FClose(nFile)		
		Else
			MsgInfo("Nao foi possivel localizar o arquivo contendo o XML.")
		EndIf
		//Renomeia de Swap para o nome correto.
		FErase(cXmlTempFile)
		FRename(cXmlSwapFile,cXmlTempFile) 
	Else
		//
		nFile := FOpen(cXmlTempFile,FO_READWRITE + FO_SHARED)	
		If nFile > 0
			FSeek(nFile, 0, FS_END) //Posiciona no fim do arquivo
			FWrite(nFile,StrTran(cXmlText,"> ","> "+chr(10)) ) 
		EndIf        
		FClose(nFile)
	EndIf
	
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณSIPMontaXMบAuthor ณMicrosiga           บ Date ณ  08/19/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFoi necessario a criacao de uma nova funcao para calcular o บฑฑ
ฑฑบ          ณHash do arquivo para seguir a normas da ANS.                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function SIPMontaXML(cTag,cCampo,cTipo,nTam,nDec,cMask,nDesloc,lTagIn,lTagFim,lQuebra,cAtrib,lAcento,lDiopsfin)
	Local cSIPTag		:=	""	
	Local nFile		:=	0
	
	cSIPTag		:=	MontaXML(cTag,cCampo,cTipo,nTam,nDec,cMask,nDesloc,lTagIn,lTagFim,.F.,cAtrib,lAcento,.F.)//mata950
	cSipTag	:=	Alltrim(cSipTag)
	//Grava no arquivo para geracao do Hash.	
	If lDiopsfin 
		If lCriaHashFi 
			nFile			:= FCreate(cHashFile,0,,.F.)   
			lCriaHashFi	:=	.F.
		Else		
			nFile := FOpen(cHashFile,FO_READWRITE + FO_SHARED)
			FSeek(nFile, 0, FS_END) //Posiciona no fim do arquivo				
		EndIf

     	If nFile <> -1 
			FWrite(nFile,cSipTag)
		Else
			MsgInfo("Erro na gravacao do arquivo temporario para calculo do hash.")
		EndIf
		
		FClose(nFile)
	EndIf		
	
Return cSIPTag

Static Function AddNode(aArray,cTag,xValor,nCont,nNivel)
	nLen := Len(aArray)
	If nCont = nNivel
		aAdd(aArray,{cTag,xValor})
	Else
		AddNode(aArray[nLen],cTag,xValor,nCont++,nNivel)
	EndIf
Return aArray

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณChkXMLSizeบAuthor ณMicrosiga           บ Date ณ  08/19/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCaso o tamanho do XML que esta sendo gerado ultrapasse o li-บฑฑ
ฑฑบ          ณmite da String do Protheus 1Mb, inicia o processo de grava- บฑฑ
ฑฑบ          ณcao em arquivo temporario.                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ChkXMLSize(cXML)
	Local nXMLSize	:=	 Len(cXML)/1048576 //Tamanho da variavel em MB 
	Local nFile	:=	0

	If nXMLSize > 2
		If ! isXMLOnFile
			nFile	:= FCreate(cXmlTempFile,0,,.F.) 
		Else		
			nFile := FOpen(cXmlTempFile,FO_READWRITE + FO_SHARED)
			FSeek(nFile, 0, FS_END) //Posiciona no fim do arquivo				
		EndIf

     	If nFile <> -1 
			FWrite(nFile,StrTran(cXML,"> ","> "+chr(10)) )
			cXML	:=	Nil
			cXML	:=	""			
		Else
			MsgInfo("Erro na gravacao do XML")		
		EndIf
		
		FClose(nFile)
		isXMLOnFile	:=	.T. 		
	EndIf
	
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณWriteXMLFiบAuthor ณMicrosiga           บ Date ณ  08/19/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function WriteXMLFile(cXMLContent,cSequen)
	Local	cFileName	:= BA0->BA0_SUSEP+"_"+ "01"+cMesIni+cAnoSel+"_"+Gravadata(ddatabase,.F.,5)+StrTran(Time(),":","")+".xsip"
	Local cFileDest	:= Alltrim(cDir)+cFileName
	Local nXMLFile		:= 0
	Local lGravado		:=	.T.
	Local cError := ""
	Local cWarning := ""
	Local cTexto :=	""

	If isXMLOnFile	
		FRename(cXmlTempFile,cFileDest) 
	Else
		
		cDirSip := "\sip"
	
		aArqSch   := directory(cDirSip + "\SIPV1_02.XSD")
		If len(aArqSch) > 0
			cSchemaPath :="\sip\" + aArqSch[1,1]
			lValidXML := XmlSVldSch (cXMLContent,cSchemaPath, @cError, @cWarning )
		Else
			lValidXML	:= .F.
			cTexto += "O arquivo "+ cDirSip + "\SIPV1_02.XSD nใo foi encontrado." + Chr(13)
			cTexto += Replicate("-",30) + Chr(13)
			cTexto += Replicate("-",30) + Chr(13)
		EndIf
		
		If lValidXML
			nXMLFile		:= FCreate(cFileDest,0,,.F.)
			If nXMLFile > 0
				FWrite( nXMLFile,StrTran(cXMLContent,"> ","> " + Chr(13)) )
			Else
				cTexto += "Nao foi possivel gravar o xml no local indicado." + Chr(13)
				cTexto += Replicate("-",30) + Chr(13)
				cTexto += Replicate("-",30) + Chr(13) 
				lGravado	:= .F.
			EndIf
			FClose( nXMLFile )	
		Else
			lGravado := .F.
		EndIf
		
		If lGravado
			cTexto += "XML gravado em: " + Alltrim(cDir) + Chr(13)
			cTexto += Replicate("-",30) + Chr(13)
			cTexto += Replicate("-",30) + Chr(13)	
			PutMV("MV_PLSEQSIP",Soma1(cSequen))		
		Else
			cTexto += "Avisos: " + cWarning + Chr(13)
			cTexto += Replicate("-",30) + Chr(13)
			cTexto += Replicate("-",30) + Chr(13)
			cTexto += "Erros: " + cError + Chr(13)
			
		EndIf
			

	EndIf

	
	LogGerArq(cTexto)

Return .T.

Function LogGerArq(cTexto)

Local oDlg
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"

	cTexto := "Log da atualiza็ใo "+CHR(13)+CHR(10)+cTexto 
	
	__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
	
	DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
	
	DEFINE MSDIALOG oDlg TITLE "XML SIP." From 3,0 to 340,417 PIXEL
	
	@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
	
	oMemo:bRClicked := {||AllwaysTrue() } 
	
	oMemo:oFont:=oFont
	oMemo:lReadOnly:=.T.
	
	DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
	
	DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
	
	ACTIVATE MSDIALOG oDlg CENTER
	

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบProgram   ณgetXmlEpilบAuthor ณMicrosiga           บ Date ณ  08/19/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o valor da hash para a tag epilogo.                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUse       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GetXmlEpilogo()
	Local cHash			:=	""	
	Local cBuffer		:=	""	
	Local cHashBuffer	:=	""	
	Local nBytesRead	:=	0
	Local nFileSize	:=	0   
	Local nInfile		:=	0

	aFile := Directory(cHashFile,"F")
	If Len(aFile) > 0 
		nFileSize := aFile[1,2]/1048576
		
		If nFileSize > 0.9
			cHash	:= MD5File(cHashFile)
		Else
        cBuffer 	:= Space(F_BLOCK)
        nInfile 	:= FOpen(cHashFile, FO_READ)
	    nFileSize	:= aFile[1,2]//Tamnho em bytes
        //
        Do While nFileSize > 0
			nBytesRead := FRead(nInfile, @cBuffer, F_BLOCK)
			nFileSize -= nBytesRead
			cHashBuffer	+= cBuffer
        EndDo
        	//
        	FClose(nInfile)
			FErase(cHashFile)	        	
			//memoWrite("c:\hashB.txt",cHashBuffer)
			cHash	:= MD5(cHashBuffer,2)		        
		EndIf
	Else
		MsgInfo("Nใo foi possivel fazer o calculo da hash. O arquivo "+cHashFile+ " nใo foi encontrado.")		
	EndIf
	 
Return cHash

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณR992DirectบAutor  ณ TOTVS S/A          บ Data ณ  08/08/2012 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao criada para a consulta padrao que seleciona o CNX    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SIPXMLDIR(cCPO)
Local cRet := ""
Local nOptions := GETF_LOCALHARD

If !FWISINCALLSTACK("PLSSIBRPX") .AND. !FWISINCALLSTACK("PLSSIBCNX") 
	nOptions += GETF_RETDIRECTORY
Else
	nOptions += 0
EndIf

cRet := cGetFile(,"Selecione o diretorio",,"",,nOptions)

&(cCPO)	:= cRet

Return (!Empty(cRet))

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} DataReconPeg

Funcao criada para retornar numa matriz as formas de contratacao e segmentacao dos produtos da central

@author timoteob.bega
@since 31/08/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function GetFormaContratacao(cCodOpe)
Local aForCon		:= {}
Local cSql			:= ""
Default cCodOpe	:= ""

cSql := "SELECT B3J_FORCON, B3J_SEGMEN FROM " + RetSqlName("B3J") + " WHERE B3J_FILIAL='" + xFilial("B3J") + "' AND B3J_CODOPE = '" + cCodOpe + "' AND B3J_STATUS='2' AND D_E_L_E_T_=' '"
cSql := ChangeQuery(cSql)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRBF",.F.,.T.)

While !TRBF->(Eof())

	aAdd(aForCon,{TRBF->B3J_FORCON,TRBF->B3J_SEGMEN})
	TRBF->(dbSkip())

EndDo

TRBF->(dbCloseArea())

Return aForCon

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MarcaComp

Marca o compromisso como Em Processamento ANS ao termino da geracao do xml de envio do SIP

@author timoteob.bega
@since 20/03/2018
/*/
//--------------------------------------------------------------------------------------------------

Static Function MarcaComp()

	B3D->(dbSetOrder(1))//B3D_FILIAL+B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO
	If B3D->(dbSeek(xFilial("B3D")+B3D->(B3D_CODOPE+B3D_CDOBRI+B3D_ANO+B3D_CODIGO)))
		RecLock("B3D",.F.)
		B3D->B3D_STATUS = "4"
		B3D->(msUnLock())
	End

Return
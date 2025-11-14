#INCLUDE	"STPOS.CH"
#INCLUDE	"FILEIO.CH"
#INCLUDE	"DIRECTRY.CH"
#INCLUDE	"AUTODEF.CH"
#INCLUDE	"STBFISCALMENU.CH"
#INCLUDE	"PROTHEUS.CH"

#DEFINE	_PICTURE	16
#DEFINE	_FORMATEF	"CC;CD"															// Formas de pagamento que utilizam operação TEF para validação
#DEFINE	_RAZSOC		"TOTVS S.A."	  												// Denominacao da empresa desenvolvedora do PAF-ECF - Razao social
#DEFINE	_CNPJTOT	"53113791000122"												// CNPJ da empresa desenvolvedora do PAF-ECF - Totvs
#DEFINE	_ENDTOTVS	"Av Braz Leme,1631 - Sao Paulo-SP"								// Endereco da empresa desenvolvedora do PAF-ECF - Totvs
#DEFINE	_CEPTOTVS	"02511-000"														// Endereco da empresa desenvolvedora do PAF-ECF - Totvs
#DEFINE	_TELTOTVS	"0800 709 8100"													// Telefone da empresa desenvolvedora do PAF-ECF - Totvs
#DEFINE	_CONTOTVS	"Gilsinei Valcir Hansen"									   	// Contato da empresa desenvolvedora do PAF-ECF - Totvs
#DEFINE	_INSCEST	"111010945111"	  												// Inscricao Estadual da empresa desenvolvedora do PAF-ECF, se houver
#DEFINE	_INSCMUN	"90814274"		   												// Inscricao Municipal da empresa desenvolvedora do PAF-ECF, se houver
#DEFINE	F_NAME					1

Static	aDadosEcf	:= {}															// PAF-ECF: Salva dados do ECF, movimento por ecf é emitido com o ECF desligado
Static	cModPaf		:= "PROTHEUS"
Static	lHomolPaf	:= STBHomolPaf()
Static	aArqLstPaf	:= {}															// Armazena Relacao de Arquivos do PAF-ECF com o MD5  
Static	aAliquotas	:= {} 															// Array de Aliquotas // Tipo do Imposto, Indice, Aliquota
Static	lTotvsPdv	:= FindFunction("STFIsPOS") .AND. STFIsPOS()
Static	lAjstInfos	:= NIL

//--------------------------------------------------------
/*{Protheus.doc}STBFiscalMenu
Menu Fiscal PAF-ECF.
@author  	Varejo
@version 	P11.8
@since   	14/01/14
@return  	Nil
@obs     	
@sample
*/
//--------------------------------------------------------
Function STBFiscalMenu()

Return NIL

//--------------------------------------------------------
/*{Protheus.doc}STBFMImpECF
Realiza a Criação e a Gravação dos dados relacionados ao
Movimento por ECF para o PAF-ECF.
Opcao "08" "Movimento por ECF" 
@author		Varejo
@version	P11.8
@since		03/09/2012
@return		.T. se conseguiu reposicionar.
@obs		LjxImpECF
@sample
*/
//--------------------------------------------------------
Function STBFMImpECF( dDataIni, dDataFim, cPDV, 	lReducao,;
					  lPOS ,	cWSServer, nHandle,	lIncManual)

Local	lRet		:= .F.					// Retorno de Processamento
Local	nX			:= 0   					// Variavel contadora For(laço de repetição)
Local	nY      	:= 0  					// Variavel contadora For(laço de repetição)
Local	nValor		:= 0					// Valor da rotina
Local	nAux		:= 0
Local	cPath     	:= ""                 	// Variavel contendo o caminho para os arquivos do PAF-ECF
Local	cFile		:= ""                   // Variavel contendo o Nome do Arquivo que sera gerado
Local	cConteudo	:= ""					// Variavel contendo o Conteudo do Arquivo
Local	cSeriePDV	:= ""					// Variavel contendo a Serie PDV
Local	cVersao		:= ""			     	// Versao corrente do sistema
Local 	cDataAtu	:= Dtos(dDataBase)		// Variavel contendo a Data Base
Local	cECF		:= ""					// Variavel contendo o ECF
Local	cCodECF		:= ""                   // Codigo Nacional de Identificação de ECF 
Local	cMarca    	:= ""					// Variavel contendo o Marca do Equipamento // Marca do ECF
Local	cModelo   	:= ""					// Variavel contendo o Modelo do Equipamento // Modelo do ECF
Local	aRetWs		:= {}					// Retorno do WebService
Local	oWS			:= Nil 					// Objeto Web Service
Local	cMfAdic   	:= ""              		// Letra indicativa de MF adicional 
Local	cTipoEcf  	:= ""              		// Tipo de ECF 
Local	cVerSB    	:= ""              		// Versão atual do Software Basico do ECF gravada na MF 
Local	cDtInsSB  	:= ""              		// Data de instalacao da versao atual do Software Basico do ECF
Local	cHrInsSB  	:= ""              		// Horario de instalacao da versao atual do Software Basico do ECF
Local	nUsuEcf   	:= 0               		// Numero de ordem do usuario do ECF relativo respectiva Reducao Z
Local	cRet		:= ""					// Retorno de Processamento
Local	aAux		:= {}					// Variavel auxiliar      						
Local	aArea    	:= {}					// Armazena o Status da tabela atual		  
local	oRetSFI   	:= Nil             		// Objeto que contem o retorno dos dados da SFI Local
Local	aRetImps  	:= {}					// Retorno da Impressora
Local	cModeloAux	:= ""		   			// Modelo do ECF auxiliar para validação de alteração no Banco
Local	cCnpjTotvs	:= ""					// CNPJ Totvs
Local	cNomeCom  	:= ""					// Nome comercial do Aplicativo PAF-ECF
Local	cMd5Master	:= ""					// Modelo do ECF auxiliar para validação de alteração no Banco
Local	cMd5Exe	:= ""					// Modelo do ECF auxiliar para validação de alteração no Banco
Local	cCnpjCli  	:= ""					// Modelo do ECF auxiliar para validação de alteração no Banco
Local	cHora		:= "" 					// Verificar se precisa mesmo de uma variavel para isso, não consegui manipular os dados de outra forma
Local	nTotOpNFis	:= 0 					// Totaliza operação não fiscal
Local	cSerieR01	:= ""					// Serie do registro R01
Local	cPafMd5		:= ""					// MD5 do paflista.txt
Local	cERPAFECF	:= ""					// ER do PAF-ECF
Local	lCancelado	:= .F.					// Cancelado?
Local	nContDoc	:= 0					// Contador de documento
Local	lCodTotSFI	:= .F.					// Utiliza Codigo do totalizador no SFI
Local	cRazaoSoc	:= ""					// Denominacao da empresa desenvolvedora do PAF-ECF - Razao social	
Local	aDatVendas	:= {}					// Array que contém data de Vendas
Local	nI			:= 0					// Variavel contadora
Local	aResult		:= {}  					// Resultado do array
Local	nPos		:= 0					// Posição do Campo	
Local	lAllPDV		:= .F.  				// Todos PDVs?
Local	aRetPDV		:= {}  					// Array de Retorno do PDV
Local	cModelTmp	:= ""					// Armazena temporariamente o modelo  
Local	nZ			:= 0					// Variavel contadora
Local	aResultR06	:= {}					// Array de Documento emitidos pelo ECF
Local	nPosR06		:= 0					// Numero da Posição do registro do Documento emitidos pelo ECF
Local	cTipoEcfE 	:= ""					// Tipo do ECF
Local	cModeloE	:= ""					// Modelo do ECF
Local	cVerSBE		:= ""					// Versão do SB do ECF
Local	cDtInsSBE	:= ""					// Tipo do SB do ECF
Local	cHrInsSBE 	:= "" 					// Hora do SB do ECF
Local	cIEE		:= ""					// IEE do ECF
Local	cECFInfo	:= ""					// Informações do ECF
Local	cCGCE	   	:= ""					// CGC do ECF
Local	cMD5PAF		:= ""					// MD5 do Arquivo
Local	cMD5		:= ""					// MD5
Local	cCodNacEcf	:= ""					//Codigo Nacional do ECF
Local	nCont		:= 0							
Local cAuxVar		:= ""
Local lPesqDados	:= .F.
Local cUltCup		:= ""		

Default	dDataIni	:=	CtoD("  /  /  ")
Default	dDataFim	:=	CtoD("  /  /  ")
Default	cPDV		:=	""
Default	lReducao	:=	.F.
Default	lPOS		:=	.F.
Default	cWSServer	:= ""
Default	nHandle	:= 0 
Default	lIncManual	:= .F.

If lPOS
	cECF		:= STFGetStat("IMPFISC")
	cWSServer	:= AllTrim(STFGetStat("WSSRV"))
Else 
	cWSServer	:= AllTrim(LjGetStation("WSSRV"))
	cECF		:= LJGetStation("IMPFISC")
EndIf

cERPAFECF	:=	STBVerPAFECF("ERPAFECF")
cERPAFECF	:=	PadR(StrTran(cERPAFECF,"."),4)

//Altera o nome da versao, substituindo a letra 'P' pela palavra 
//'Protheus '. Ex: 'P10' -> 'Protheus 10'
cVersao := STBFMModPaf() 

DBSelectArea("SFI")
SFI->(DbSetOrder(1)) //FI_FILIAL+DTOS(FI_DTMOVTO)+FI_PDV+FI_NUMREDZ
SFI->(DbSeek(xFilial("SFI") + DTOS(dDataIni),.T.))

//PAF-ECF: Atualiza dados do ECF para ser utilizado no Movimento por ECF
STBDadosEcf(lPOS)

cPDV	:= AllTrim(cPDV)
lAllPDV:= Empty(cPDV)
aDatVendas := STBPerVendas(dDataIni, dDataFim)

If lPos
	STFMessage("STBFMImpECF1", "RUN","Buscando dados da estação" ,{||lRet := ;
 													STBBuscaDados(	@cMfAdic, @cTipoEcf, @cModelo, @cVerSB, ;
																	@cDtInsSB, @cHrInsSB, @cCodECF, @nUsuEcf, ;
																	@cSeriePDV, @cMarca, @cIEE, @cCGCE)})
	STFShowMessage("STBFMImpECF1")
Else
	LjMsgRun("Buscando dados da estação" ,, {||lRet := ;
 													STBBuscaDados(	@cMfAdic, @cTipoEcf, @cModelo, @cVerSB, ;
																	@cDtInsSB, @cHrInsSB, @cCodECF, @nUsuEcf, ;
																	@cSeriePDV, @cMarca, @cIEE, @cCGCE) })																		
EndIf

If lHomolPAF
	If lPOS
		cECFInfo	:= AllTrim(STFGEtStat("ECFINFO"))
		cMD5PAF		:= AllTrim(Upper(STFGEtStat("PAFMD5")))
	Else
		cECFInfo	:= AllTrim(LJGetStation("ECFINFO"))
		cMD5PAF		:= AllTrim(Upper(LJGetStation("PAFMD5")))
	EndIf

	cMD5	:= Upper(Md5(AllTrim(cECFInfo)+AllTrim(cECF), 2))
	
	STDBusDEst(cECFInfo, @cTipoEcfE, @cModeloE, @cVerSBE,; 
				@cDtInsSBE, @cHrInsSBE, @cIEE, @cCGCE,;
				@cMarca, @cSeriePDV, @cPDV,@cCodNacEcf,;
				@cMfAdic)
	cPDV := ""
				
	If Empty(cMD5PAF)
		lIncManual := .T.  		
	EndIf

	If !lIncManual
		lIncManual := STDEstDel()
	EndIf
EndIf														

If !lRet 
	Return .F.
EndIf

If nHandle <= 0
	STFMessage("STBFMImpECF2", "STOP", STR0002 + cFile) //"Erro ao criar o arquivo "
	STFShowMessage("STBFMImpECF2")
	Return Nil
EndIf

cModeloAux := cModelo

If lReducao

	oRetSFI := LJCRetSFI():New()
	
	//Executa consulta SFI base local
	If lPos
		STFMessage("STBFMImpECF3","RUN", STR0001 + " -> oRetSFI:BuscaDados ", {||lRet := oRetSFI:BuscaDados(dDataIni, dDataFim, cPDV, lHomolPAF)})  //"Executando consulta"
		STFShowMessage("STBFMImpECF3")
	Else
		LJMsgRun(STR0001 + " -> oRetSFI:BuscaDados ",,{|| lRet := oRetSFI:BuscaDados(dDataIni, dDataFim, cPDV, lHomolPAF) }) //"Executando consulta na retaguarda"
	EndIf
 	
	If (lRet == Nil) .OR. (!lRet)
		STFMessage("STBFMImpECF4", "STOP", STR0003)  //"Erro na execução da Consulta"
		STFShowMessage("STBFMImpECF4")
		Return .F.
	Else 
		Aadd(aRetWs  , aClone(oRetSFI:aRedZRet) )
		oRetSFI := Nil
	EndIf
Else

	//Executa a consulta no WebService
	oWS := WsFrtPafEcf():New()
	
	//Ajusta o caminho do servico
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"

	If lAllPDV
		If lPos
			STFMessage("STBFMImpECF5", "RUN", STR0004 + " -> Metodo LstInfoPDV",{||lRet := oWs:LstInfoPDV(cEmpAnt,cFilAnt, STFGetStat("PDV"))}) //"Executando consulta na retaguarda"
			STFShowMessage("STBFMImpECF5")
		Else
			LJMsgRun(STR0004+ " -> Metodo LstInfoPDV",,{||lRet := oWs:LstInfoPDV(cEmpAnt,cFilAnt,LjGetStation("PDV")) }) //"Executando consulta na retaguarda"
		EndIf
	EndIf       

	If (lRet == Nil) .OR. !lRet  
		STFMessage("STBFMImpECF6", "STOP", STR0005)   //"Erro na execução do WebService"
		STFShowMessage("STBFMImpECF6")
		FCLOSE( nHandle )
		Return .F.
	Else
		STBPDVBusca(oWs:oWsLstInfoPDVResult:oWsLstInfoPDV, @aRetPDV)
		oWs:RESET()
		oWs := Nil
	EndIf
	
	oWS := WsFrtPafEcf():New()
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
	
	//Executa o web service	
	If lPOS
		STFMessage("STBFMImpECF7", "RUN", STR0004 + "-> LstRedZ", {||lRet := oWs:LstRedZ(	dDataIni,	dDataFim, cPDV, cEmpAnt,;
																		cFilAnt, lHomolPAF, .T.)}) //"Executando consulta na retaguarda"
		STFShowMessage("STBFMImpECF7")
	Else
		LJMsgRun(STR0004+ "-> LstRedZ",,{||lRet := oWs:LstRedZ(	dDataIni,	dDataFim, cPDV, cEmpAnt,;
																cFilAnt, lHomolPAF, .T.) }) //"Executando consulta na retaguarda"
	EndIf
	
	If (lRet == Nil) .OR. !lRet
		STFMessage("STBFMImpECF8", "STOP", STR0005) //"Erro na execução do WebService"
		STFShowMessage("STBFMImpECF8")
		FCLOSE( nHandle )
		Return .F.
	Else
		If Len(oWs:oWsLstRedZResult:oWsRedZList) > 0
			Aadd( aRetWs , aClone(oWs:oWsLstRedZResult:oWsRedZList) )
		EndIf
		oWs:RESET()
	EndIf
EndIf

//PAF-ECF: Atualiza com dados do ECF, devendo funcionar com o ECF desligado
STBFMArqIdEmp(@cCnpjTotvs, @cNomeCom, @cMd5Master, @cCnpjCli, lPOS)

//PAF-ECF: Valida se houve modificações
If lHomolPAF .and. (cMD5 <> cMD5PAF)
	cModeloAux	:= StrTran(PADR( cModeloE , 20 )," ","?")
	cTipoEcf	:= cTipoEcfE 
	cModelo		:= StrTran(PADR( cModeloE , 20 )," ","?") //Reflete nos demais registros PAF-ECF
	cVerSB		:= cVerSBE
	cDtInsSB	:= cDtInsSBE 
	cHrInsSB	:= cHrInsSBE
	cCnpjCli	:= cCGCE		
EndIf       
	
//PAF-ECF: Atualiza cSerieR01 para a serie armazenada no banco SLG, devido a validação do Movimento por ECF
cSerieR01 := IIF(lPOS, STFGetStat("SERPDV") , LjGetStation("SERPDV"))     

//PAF-ECF: Valida se houve modificações na SLG Serie
If lHomolPAF 
 	If ((cModeloAux == cModelo) .AND. (Upper(cSeriePDV) <> cSerieR01)) .OR.;
 		(cIEE <> AllTrim(SM0->M0_INSC)) .Or.;
 		(Substr(LjGetStation("IMPFISC"),13,7) <> AllTrim(cModelo) )
 	
 		cModeloAux :=  Substr(LjGetStation("IMPFISC"),13,7)
 		cModeloAux := strtran(PADR( cModeloAux , 20 )," ","?")
 	Else

		 IFStatus(nHdlECF, "26", @cAuxVar)
		 If cMarca <> AllTrim(cAuxVar)
		 	cModeloAux := strtran(PADR( cModeloAux , 20 )," ","?")
		 EndiF
		 	
		 IFStatus(nHdlECF, "25", @cAuxVar)
		 If cTipoEcfE <> AllTrim(cAuxVar)
		 	cModeloAux := strtran(PADR( cModeloAux , 20 )," ","?")
		 EndiF
		 
		 IFStatus(nHdlECF, "27", @cAuxVar)
		 If cModeloE <> AllTrim(cAuxVar)
		 	cModeloAux := strtran(PADR( cModeloAux , 20 )," ","?")
		 EndIf
		 
		 STBGetInfEcf("28",@cAuxVar)
		 If cVerSBE <> AllTrim(cAuxVar)
		 	cModeloAux := strtran(PADR( cModeloAux , 20 )," ","?")
		 EndIf
		 
		 STBGetInfEcf("29",@cAuxVar)
		 If cDtInsSBE <> AllTrim(cAuxVar)
		 	cModeloAux := strtran(PADR( cModeloAux , 20 )," ","?")
		 EndIf
		 
		 STBGetInfEcf("30",@cAuxVar)
		 If cHrInsSBE <> AllTrim(cAuxVar)
		 	cModeloAux := strtran(PADR( cModeloAux , 20 )," ","?")
		 EndIf
	
		 If cCnpjCli <> cCGCE
		 	cModeloAux := strtran(PADR( cModeloAux , 20 )," ","?")
		 EndIf
	EndIf
EndIf

If lHomolPaf .And. !lReducao
	
	For nX := 1 to Len(aRetWs) 		
		//Valida R02
		If lHomolPaf .And. aRetWs[nX]:lIncManual
			lIncManual := .T.
			Exit
		EndIf
	Next

	//R04
	oWS := WsFrtPafEcf():New()
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
	If lPos	
		STFMessage("STBFMImpECF9", "RUN", STR0004 + "-> LstVendas", {||lRet := oWs:LstVendas(dDataIni, dDataFim, cPDV, cEmpAnt,cFilAnt,lHomolPaf)}) //"Executando consulta na retaguarda"
		STFShowMessage("STBFMImpECF9")
	Else
		LJMsgRun(STR0004 + "-> LstVendas",,{||lRet := oWs:LstVendas(dDataIni, dDataFim, cPDV, cEmpAnt,cFilAnt,lHomolPaf) }) //"Executando consulta na retaguarda"
	EndIf
	
	For nX := 1 to Len(oWs:oWsLstVendasResult:oWsVendaList)
		If lHomolPaf .And. oWs:oWsLstVendasResult:oWsVendaList[nX]:lIncManual
			lIncManual := .T.
			Exit
		EndIf
	Next nX

	//R06
	For nX := 1 to Len(oWs:oWsLstVendasResult:oWsVendaList)    
	    aAux := STBFMTipoDoc( oWs:oWsLstVendasResult:oWsVendaList[nX])
	    
	    If (Len(aAux) > 0) .AND. oWs:oWsLstVendasResult:oWsVendaList[nX]:lIncManual
	    	lIncManual	:= .T.
	    	Exit
	    EndIf	
	Next nX
	
	//R05
	oWS := WsFrtPafEcf():New()
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"	
	If lPos
		STFMessage("STBFMImpECF10", "RUN", STR0004 + "-> LstItens", {||lRet := oWs:LstItens(dDataIni, dDataFim, cPDV, cEmpAnt,cFilAnt,lHomolPaf)})   //"Executando consulta na retaguarda"
		STFShowMessage("STBFMImpECF10")
	Else
		LJMsgRun(STR0004 + "-> LstItens",,{||lRet := oWs:LstItens(dDataIni, dDataFim, cPDV, cEmpAnt,cFilAnt,lHomolPaf) }) //"Executando consulta na retaguarda"
	EndIf
	
	For nX:= 1 to Len(oWs:oWsLstItensResult:oWsItVndList)
		If oWs:oWsLstItensResult:oWsItVndList[nX]:lIncManual
			lIncManual	:= .T.
			Exit
		EndIf
	Next nX
	
	//R06
	oWS := WsFrtPafEcf():New()
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
	If lPOS
		STFMessage("STBFMImpECF11", "RUN", STR0004,{||lRet := oWs:LstDocEmit(dDataIni,dDataFim, cEmpAnt, cFilAnt,lHomolPaf, cPDV)}) // "Executando consulta na retaguarda"
		STFShowMessage("STBFMImpECF11")
	Else
		LJMsgRun(STR0004 + "-> LstDocEmit",,{||lRet := oWs:LstDocEmit(dDataIni,dDataFim, cEmpAnt, cFilAnt,lHomolPaf, cPDV) }) //"Executando consulta na retaguarda"
	EndIf
	
	For nX:= 1 to Len(oWs:oWsLstDocEmitRESULT:oWsDocList)
		If oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:lIncManual
			lIncManual := .T.
			Exit
		EndIf
	Next nX
	
	//R07
	oWS := WsFrtPafEcf():New()
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
	If lPos
		STFMessage("STBFMImpECF12", "RUN", STR0004,{||lRet := oWs:LstMePagto(dDataIni,dDataFim,cPDV, cEmpAnt, cFilAnt,lHomolPaf,lHomolPaf)}) //  "Executando consulta na retaguarda"
		STFShowMessage("STBFMImpECF12")
	Else
		LJMsgRun(STR0004 + "-> LstMePagto",,{||lRet := oWs:LstMePagto(dDataIni,dDataFim,cPDV, cEmpAnt, cFilAnt,lHomolPaf,lHomolPaf) }) //"Executando consulta na retaguarda"
	EndIf
	
	For nX := 1 to Len(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList)
		If oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:lIncManual
			lIncManual := .T.
			Exit
		EndIf
		
		For nY := 1 to Len(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList)
			If oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:lIncManual
				lIncManual := .T.
				Exit
			EndIf	
		Next nY
	Next nX
EndIf

/* REGISTRO TIPO R01 - IDENTIFICACAO DO ECF,
DO USUARIO, DO PAF-ECF E DA EMPRESA      
DESENVOLVEDORA E DADOS DO ARQUIVO        */
aResult := {}
aAdd(aResult, Array(22) ) 
nPos := Len(aResult)
aResult[nPos][01] := "R01"  							//1
aResult[nPos][02] := PADR( cSerieR01 			, 20 ) // 2 Numero de fabricacao do ECF
aResult[nPos][03] := PADR( cMfAdic				, 01 ) // 3 Letra indicativa de MF adicional 
aResult[nPos][04] := PADR( cTipoEcf				, 07 ) // 4 Tipo de ECF
aResult[nPos][05] := PADR( cMarca				, 20 ) // 5 Marca do ECF
aResult[nPos][06] := PADR( cModeloAux			, 20 ) // 6 Modelo do ECF já validado com o PAFMD5
aResult[nPos][07] := PADR( StrTran(cVerSB, ".")	, 10 ) // 7 Versão atual do Software Basico do ECF gravada na MF
aResult[nPos][08] := PADR( cDtInsSB 			, 08 ) // 8 Data de instalacao da versao atual do Software Basico do ECF
aResult[nPos][09] := PADR( cHrInsSB 			, 06 ) // 9 Horario de instalacao da versao atual do Software Basico do ECF
aResult[nPos][10] := StrZero(Val(cPDV)			, 03 ) // 10 No. de ordem sequencial do ECF no estabelecimento usuario - Num do PDV
aResult[nPos][11] := StrZero(Val(cCnpjCli)		, 14 ) // 11 CNPJ do estabelecimento usuario do ECF - Sigamat
aResult[nPos][12] := PADL( cIEE		, 14 ) // 12 Inscricao Estadual do estabelecimento usuario - Sigamat
aResult[nPos][13] := StrZero(Val(cCnpjTotvs)	, 14 ) // 13 CNPJ da empresa desenvolvedora do PAF-ECF - Totvs
aResult[nPos][14] := StrZero(Val(_INSCEST)		, 14 ) // 14 Inscricao Estadual da empresa desenvolvedora do PAF-ECF, se houver - Totvs
aResult[nPos][15] := StrZero(Val(_INSCMUN)		, 14 ) // 15 Inscricao Municipal da empresa desenvolvedora do PAF-ECF, se houver - Totvs

cRazaoSoc :=  PADR( _RAZSOC				, 40 ) // Denominacao da empresa desenvolvedora do PAF-ECF - Razao social

aResult[nPos][16] := cRazaoSoc	                              //16
aResult[nPos][17] := PADR( cNomeCom	+ " " + STBVerPAFECF("VERSAOAPLIC" ), 40 ) // 17 Nome Comercial do PAF-ECF - GetVersao
aResult[nPos][18] := PADR( STBVerPAFECF("VERSAOAPLIC" ), 10 )  //18 Versão atual do PAF-ECF
aResult[nPos][19] := PADR( cMd5Master			, 32 ) // 19 Codigo MD5 do principal arquivo executavel do PAF-ECF - Lojxecf - Ljxmd5
aResult[nPos][20] := PADR( DtoS(dDataIni)		, 08 ) // 20 Data do inicio do periodo informado no arquivo
aResult[nPos][21] := PADR( DtoS(dDataFim)		, 08 ) // 21 Data do fim do periodo informado no arquivo
aResult[nPos][22] := PADR( cERPAFECF			, 04 ) // 22 	Versão da Especificacao de Requisitos do PAF-ECF
  
For nX := 1 to Len(aRetPDV)
	If !Empty(Alltrim(aRetPDV[nX]:cSerPDV))
	
		aAdd(aResult, Array(22) ) 
		nPos := Len(aResult)  
		
		aResult[nPos][01] := "R01"  //1
		aResult[nPos][02] := PADR( aRetPDV[nX]:cSerPDV 			, 20 ) // 2 Numero de fabricacao do ECF
		aResult[nPos][03] := PADR( STBGetPDVInfo("24", aRetPDV[nX]:cECFInfo )				, 01 ) // 3 Letra indicativa de MF adicional 
		aResult[nPos][04] := PADR( STBGetPDVInfo("25", aRetPDV[nX]:cECFInfo )				, 07 ) // 4 Tipo de ECF		
		aResult[nPos][05] := PADR( IIF(At(" ",aRetPDV[nX]:cImpfisc) == 0 , "", SubStr(aRetPDV[nX]:cImpfisc,1, At(" ",aRetPDV[nX]:cImpfisc)-1))				, 20 ) // 5 Marca do ECF
		aResult[nPos][06] := PADR( STBGetPDVInfo("27", aRetPDV[nX]:cECFInfo )			, 20 ) // 6 Modelo do ECF já validado com o PAFMD5
		aResult[nPos][07] := PADR( StrTran(STBGetPDVInfo("28", aRetPDV[nX]:cECFInfo )	,".")			, 10 ) // 7 Versão atual do Software Basico do ECF gravada na MF
		aResult[nPos][08] := PADR( STBGetPDVInfo("29", aRetPDV[nX]:cECFInfo )			, 08 ) // 8 Data de instalacao da versao atual do Software Basico do ECF
		aResult[nPos][09] := PADR( STBGetPDVInfo("30", aRetPDV[nX]:cECFInfo ) 			, 06 ) // 9 Horario de instalacao da versao atual do Software Basico do ECF
		aResult[nPos][10] := StrZero(Val(STBGetPDVInfo("PDV", aRetPDV[nX]:cECFInfo ))	, 03 ) // 10 No. de ordem sequencial do ECF no estabelecimento usuario - Num do PDV
		aResult[nPos][11] := StrZero(Val(cCnpjCli)	, 14 ) // 11 CNPJ do estabelecimento usuario do ECF - Sigamat
		aResult[nPos][12] := PADL( cIEE		, 14 ) // 12 Inscricao Estadual do estabelecimento usuario - Sigamat
		aResult[nPos][13] := StrZero(Val(cCnpjTotvs)	, 14 ) // 13 CNPJ da empresa desenvolvedora do PAF-ECF - Totvs
		aResult[nPos][14] := StrZero(Val(_INSCEST)		, 14 ) // 14 Inscricao Estadual da empresa desenvolvedora do PAF-ECF, se houver - Totvs
		aResult[nPos][15] := StrZero(Val(_INSCMUN)		, 14 ) // 15 Inscricao Municipal da empresa desenvolvedora do PAF-ECF, se houver - Totvs		
		aResult[nPos][16] := cRazaoSoc	                              //16
		aResult[nPos][17] := PADR( cNomeCom	+ " " + STBVerPAFECF("VERSAOAPLIC" ), 40 ) // 17 Nome Comercial do PAF-ECF - GetVersao
		aResult[nPos][18] := PADR( STBVerPAFECF("VERSAOAPLIC" ), 10 )  //18
		aResult[nPos][19] := PADR( cMd5Master			, 32 ) // 19 Codigo MD5 do principal arquivo executavel do PAF-ECF - Lojxecf - Ljxmd5
		aResult[nPos][20] := PADR( DtoS(dDataIni)		, 08 ) // 20 Data do inicio do periodo informado no arquivo
		aResult[nPos][21] := PADR( DtoS(dDataFim)		, 08 ) // 21 Data do fim do periodo informado no arquivo
		aResult[nPos][22] := PADR( cERPAFECF			, 04 ) // 22 	Versão da Especificacao de Requisitos do PAF-ECF
	EndIf
	
Next nX

aSort(aResult, , , {|a, b| a[2] < b[2]})
For nX := 1 to Len(aResult) 
	cConteudo:= ""
	For nPos := 1 to Len(aResult[nX])
		cConteudo += aResult[nX][nPos]
	Next nPos   
	cConteudo += CHR(13) + CHR(10)
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
Next nX

aResult := {}

For nX := 1 to Len(aRetWs)  
	For nZ := 1 to Len(aRetWs[nX])

		//REGISTRO TIPO R02 - RELACAO DE REDUCOES Z   
		aAdd(aResult, Array(13)) 
		nPos := Len(aResult)
		
		aResult[nPos][01] :=  "R02"  //1
		If lReducao 
			aResult[nPos][02] :=  PADR( cSeriePDV , 20 )	                           //2    
		    nI := 0
		Else
			aResult[nPos][02] := PADR( aRetWs[nX][nZ]:cSerie  	   , 20 )		// 2 Numero de fabricacao do ECF 
			nI := aScan(aRetPDV, { |u| AllTrim(u:cSerPDV) == AllTrim(aRetWs[nX][nZ]:cSerie)})
		EndIf
		
		If nI == 0	
			aResult[nPos][03] := PADR( cMfAdic			  	  	   		, 01 )		// 3Letra indicativa de MF adicional
		
			//PAF-ECF: Validação chave MD5, quando redução Z não precisa validar
			If !lReducao .AND. lHomolPaf
		
				If aRetWs[nX]:LPAFMD5OK
					cModeloAux := PADR( cModelo, 20)			//  Modelo do ECF			
				Else 
					cModeloAux := strtran(PADR( cModeloAux , 20 )," ","?") // Modelo do ECF quando ocorre modificação nos registros TESTE 103
				EndIf				
			Else 
				cModeloAux := PADR( cModelo, 20)			// 4 Modelo do ECF				
			EndIf
				
			aResult[nPos][04] :=  cModeloAux 										// 4 Modelo do ECF	
			aResult[nPos][05] := StrZero( nUsuEcf		   	   	   		, 02 ) 		// 5 No. de ordem do usuario do ECF relativo a respectiva Reducao Z  
		Else
			aResult[nPos][03] :=  PADR( STBGetPDVInfo("24", aRetPDV[nI]:cECFInfo )			  	  	   		, 01 )		// 3Letra indicativa de MF adicional	  		
		
			//PAF-ECF: Validação chave MD5, quando redução Z não precisa validar
			cModeloTmp := STBGetPDVInfo("27", aRetPDV[nI]:cECFInfo )
			
			If !lReducao .AND. lHomolPaf
		
				If aRetWs[nX]:LPAFMD5OK
					cModeloAux := PADR( cModeloTmp, 20)			//  Modelo do ECF			
				Else 
					cModeloAux := strtran(PADR( cModeloTmp , 20 )," ","?") // Modelo do ECF quando ocorre modificação nos registros TESTE 103
				EndIf
				
			Else 
				cModeloAux := PADR( cModeloTmp, 20)			// 4 Modelo do ECF				
			EndIf
				
			aResult[nPos][04] :=  cModeloAux 										// 4 Modelo do ECF	
			aResult[nPos][05] := StrZero( Val(STBGetPDVInfo("PDV", aRetPDV[nI]:cECFInfo ))		   	   	   		, 02 ) 		// 5 No. de ordem do usuario do ECF relativo a respectiva Reducao Z				
		EndIf
	
		aResult[nPos][06] := StrZero(aRetWs[nX][nZ]:nContRedZ  	   		, 06 ) 		// 6 No. do Contador de Reducao Z relativo a respectiva reducao
		aResult[nPos][07] := StrZero(aRetWs[nX][nZ]:nContOrdOp 	  		, 09 ) 	// 7 No. do Contador de Ordem de Operacao relativo a respectiva Reducao Z	
		aResult[nPos][08] := StrZero(aRetWs[nX][nZ]:nContReinic	   		, 06 ) 		// 8 No. do Contador de Reinício de Operacao relativo a respectiva Reducao Z
		aResult[nPos][09] := PADR(DtoS(aRetWs[nX][nZ]:dDataMovto)		, 08 ) 		// 9 Data das operacoes relativas a respectiva Reducao Z
		aResult[nPos][10] :=  PADR(DtoS(aRetWs[nX][nZ]:dDataRedZ)		, 08 ) 		// 10 Data de emissão da Reducao Z
		aResult[nPos][11] := PADR(StrTran(aRetWs[nX][nZ]:cHoraRedZ,":"), 06 ) 			// 11 Hora de emissão da Reducao Z 
		aResult[nPos][12] := StrTran(StrZero(aRetWs[nX][nZ]:nTotBrutDia,15,2),'.')	// 12 Valor acumulado no totalizador relativo a respectiva Reducao Z, com 2 decimais
		aResult[nPos][13] := PADR( "N"				   	   	  		, 01 )				// 13 Parametro do ECF para incidencia de desconto sobre itens sujeitos ao ISSQN conforme item 7.2.1.4 (abaixo) *** DEFINIR
		//7.2.1.4  - Campo 13:  Informar apenas quando o ECF            
		//possibilitar ao PAF-ECF  ler estas  informacoes,  utilizando  
		//'S'  caso  o  ECF  esteja  parametrizado  para  aceitar  ou   
		//ratear desconto  sobre  item  sujeito  ao  ISSQN  ou  'N' caso
		//o  ECF  esteja  parametrizado  para  nao aceitar ou ratear    
		//desconto sobre item sujeito ao ISSQN.
	Next nZ
Next nX

aSort(aResult, , , {|a, b| a[2] + a[5] + a[6] + a[8] < b[2] + b[5] + b[6] + b[8] })
For nX := 1 to Len(aResult) 
	cConteudo:= ""
	For nPos := 1 to Len(aResult[nX])
		cConteudo += aResult[nX][nPos]
	Next nPos   
	cConteudo += CHR(13) + CHR(10)
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
Next nX


aResult := {}

//REGISTRO TIPO R03 - DETALHE DA REDUCAO Z
For nX := 1 to Len(aRetWs)
	For nZ := 1 to Len(aRetWs[nX])
	
		If lReducao 
			aRetImps := aClone(aRetWs[nX][nZ]:aImpsSFI)
		Else
			aRetImps := aClone(aRetWs[nX][nZ]:oWsImpsSFI:oWsImpList)
		EndIf
		  
		// 2 Numero de fabricacao do ECF 
		nI := aScan(aRetPDV, { |u| AllTrim(u:cSerPDV) == AllTrim(aRetWs[nX][nZ]:cSerie)})     
		
		If nI == 0
			cModelTmp := cModelo
		Else
			cModelTmp := STBGetPDVInfo("27", aRetPDV[nI]:cECFInfo )
		EndIf
	
		If Len(aRetImps) == 0
	
			aAdd(aResult, Array( 8 ) ) 
			nPos := Len(aResult)
			
			aResult[nPos][01] :=  "R03"
			If lReducao 
				aResult[nPos][02] := PADR( cSeriePDV , 20 )	
			Else
				aResult[nPos][02] := PADR( aRetWs[nX][nZ]:cSerie  	  	   		, 20 )		     // Numero de fabricacao do ECF
			EndIf	
			aResult[nPos][03] :=  PADR( cMfAdic			  	  	   		, 01 )		     // Letra indicativa de MF adicional 
			   
			If !lReducao	.AND. lHomolPaf
		
				If !aRetWs[nX]:lIncManual //aRetWs[nX]:LPAFMD5OK
					cModeloAux := PADR( cModelTmp, 20)			// Modelo do ECF			
				Else 
					cModeloAux := strtran(PADR( cModelTmp , 20 )," ","?") // Modelo do ECF quando ocorre modificação nos registros TESTE 103
				EndIf
				
			Else 
				cModeloAux := PADR( cModelTmp, 20)			// Modelo do ECF				
			EndIf

			If nI == 0
				aResult[nPos][03] := PADR( cMfAdic			  	  	   		, 01 )		     // 3 Letra indicativa de MF adicional 
				aResult[nPos][04] := PADR( cModeloAux		  	   	   		, 20 ) 		     // 4 Modelo do ECF
				aResult[nPos][05] := StrZero( nUsuEcf		   	   	   		, 02 ) 		     // 5 No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
	
			Else
				aResult[nPos][03] :=  PADR( STBGetPDVInfo("24", aRetPDV[nI]:cECFInfo ) , 01 )		     // 3 Letra indicativa de MF adicional 
				aResult[nPos][04] := PADR( cModeloAux		  	   	   		, 20 ) 		     // 4 Modelo do ECF
				aResult[nPos][05] := StrZero( Val(STBGetPDVInfo("PDV", aRetPDV[nI]:cECFInfo )	)	   	   	   		, 02 ) 		     // 5 No. de ordem do usuario do ECF relativo a respectiva Reducao Z 	
			EndIf
								
			aResult[nPos][06] :=  StrZero(aRetWs[nX][nZ]:nContRedZ  	   		, 06 ) 		     	// No. do Contador de Reducao Z relativo a respectiva reducao
			aResult[nPos][07] := PADR( "", 07 )                                         	// Codigo do totalizador
			aResult[nPos][08] := StrTran(StrZero(0 , 14, 2), '.')                       	// Valor acumulado no totalizador
	
		Else
		
			For nY := 1 To Len(aRetImps)
	            
				aAdd(aResult, Array( 8 ) ) 
				nPos := Len(aResult)
		    	//Busca o Codigo do Totalizador ICMS
				If !lReducao 
					If nI > 0
						If lPos
							cRet := STBBuscaTotECF( aRetImps[nY]:cCodigo, lPOS, aRetPdv[nI]:cAlqInfo )					
						Else
							cRet := LjBuscaTot( aRetImps[nY]:cCodigo )
						EndIf
					Else
						If lPos
							cRet := STBBuscaTotECF( aRetImps[nY]:cCodigo, lPOS )
						Else
							cRet := LjBuscaTot( aRetImps[nY]:cCodigo )
						EndIf	 
					EndIf 
					
				Else
					If lPos
						cRet := STBBuscaTotECF( aRetImps[nY][1], lPOS)
					Else
						cRet := LjBuscaTot( aRetImps[nY][1] )
					EndIf
				EndIf
						
				//PAF-ECF:						 
				If !lReducao .AND. lHomolPAF
					
					//Valida se nao houve alteração no código da aliquota
					lCodTotSFI := (aRetImps[nY]:cCodigo == aRetImps[nY]:cCodSfi)
					
					If !aRetImps[nY]:lIncManual 
						cModeloAux := If( lCodTotSFI , cModelTmp, StrTran(PADR( cModelTmp , 20 )," ","?") )
					Else 
						cModeloAux := strtran(PADR( cModelTmp , 20 )," ","?") // Modelo do ECF quando ocorre modificação nos registros TESTE 103
					EndIf
					
				Else 
					cModeloAux := PADR( cModelTmp, 20)			// Modelo do ECF				
				EndIf
				
				aResult[nPos][01] := "R03"  //1
				aResult[nPos][02] := PADR( aRetWs[nX][nZ]:cSerie  	  	   		, 20 )		     // 2 Numero de fabricacao do ECF
				If nI == 0
					aResult[nPos][03] := PADR( cMfAdic			  	  	   		, 01 )		     // 3 Letra indicativa de MF adicional 
					aResult[nPos][04] := PADR( cModeloAux		  	   	   		, 20 ) 		     // 4 Modelo do ECF
					aResult[nPos][05] := StrZero( nUsuEcf		   	   	   		, 02 ) 		     // 5 No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
				Else
					aResult[nPos][03] :=  PADR( STBGetPDVInfo("24", aRetPDV[nI]:cECFInfo ) , 01 )		     // 3 Letra indicativa de MF adicional 
					aResult[nPos][04] := PADR( cModeloAux		  	   	   		, 20 ) 		     // 4 Modelo do ECF
					aResult[nPos][05] := StrZero( Val(STBGetPDVInfo("PDV", aRetPDV[nI]:cECFInfo )	)	   	   	   		, 02 ) 		     // 5 No. de ordem do usuario do ECF relativo a respectiva Reducao Z					
				EndIf
				
				aResult[nPos][06] := StrZero(aRetWs[nX][nZ]:nContRedZ  	   	, 06 ) 		     //6  No. do Contador de Reducao Z relativo a respectiva reducao
				
				If lCodTotSFI .OR. lReducao
					aResult[nPos][07] :=  PADR( cRet , 07 )                                      //7  Codigo do totalizador
				Else
					//se estiver diferente deve mostrar a diferença
					aResult[nPos][07] :=  PADR( '00' + aRetImps[nY]:cCodSfi , 07 )
				EndIf				
				
				If !lReducao
					aResult[nPos][08] := StrTran(StrZero(aRetImps[nY]:nValor , 14, 2), '.')  						   //8  Valor acumulado no totalizador
				Else
					If Valtype(aRetImps[nY][2]) == "N"					 
						aResult[nPos][08]	:=  StrTran(StrZero(aRetImps[nY][2] , 14, 2), '.')  						   // 8 Valor acumulado no totalizador			
					Else
						aResult[nPos][08] :=  StrTran(StrZero(Val(aRetImps[nY][2]) , 14, 2), '.')
					EndIf
				EndIf
				
			Next nY
		EndIf
	
		//PAF-ECF: Cancelamentos
		If aRetWs[nX][nZ]:nTotCanIss > 0
	
			aAdd(aResult, Array( 8 ) ) 
			nPos := Len(aResult)
	   
			aResult[nPos][01] := "R03"
			aResult[nPos][02] := PADR( aRetWs[nX][nZ]:cSerie  	  	   			, 20 )		     // Numero de fabricacao do ECF
			If nI == 0
				aResult[nPos][03] := PADR( cMfAdic			  	  	   		, 01 )		     // 3 Letra indicativa de MF adicional 
				aResult[nPos][04] := PADR( cModeloAux		  	   	   		, 20 ) 		     // 4 Modelo do ECF
				aResult[nPos][05] := StrZero( nUsuEcf		   	   	   		, 02 ) 		     // 5 No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
	
			Else
				aResult[nPos][03] :=  PADR( STBGetPDVInfo("24", aRetPDV[nI]:cECFInfo ) , 01 )		     // 3 Letra indicativa de MF adicional 
				aResult[nPos][04] := PADR( cModeloAux		  	   	   		, 20 ) 		     // 4 Modelo do ECF
				aResult[nPos][05] := StrZero( Val(STBGetPDVInfo("PDV", aRetPDV[nI]:cECFInfo )	)	   	   	   		, 02 ) 		     // 5 No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
				
			EndIf
	
			aResult[nPos][06] := StrZero(aRetWs[nX][nZ]:nContRedZ  	   	, 06 ) 		     // No. do Contador de Reducao Z relativo a respectiva reducao
			aResult[nPos][07] :=  PADR( 'Can-S' , 07 )                                    // Codigo do totalizador
			aResult[nPos][08] := StrTran(StrZero(aRetWs[nX][nZ]:nTotCanIss , 14, 2), '.')   // Valor acumulado no totalizador
			
	    EndIf
		 
	    If aRetWs[nX][nZ]:nTotCancDia > 0
	   
			aAdd(aResult, Array( 8 ) ) 
			nPos := Len(aResult)
	
			aResult[nPos][01] :=  "R03"
			aResult[nPos][02] :=  PADR( aRetWs[nX][nZ]:cSerie  	  	   		, 20 )		     // Numero de fabricacao do ECF
			If nI == 0
				aResult[nPos][03] := PADR( cMfAdic			  	  	   		, 01 )		     // 3 Letra indicativa de MF adicional 
				aResult[nPos][04] := PADR( cModeloAux		  	   	   		, 20 ) 		     // 4 Modelo do ECF
				aResult[nPos][05] := StrZero( nUsuEcf		   	   	   		, 02 ) 		     // 5 No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
	
			Else
				aResult[nPos][03] :=  PADR( STBGetPDVInfo("24", aRetPDV[nI]:cECFInfo ) , 01 )		     // 3 Letra indicativa de MF adicional 
				aResult[nPos][04] := PADR( cModeloAux		  	   	   		, 20 ) 		     // 4 Modelo do ECF
				aResult[nPos][05] := StrZero( Val(STBGetPDVInfo("PDV", aRetPDV[nI]:cECFInfo )	)	   	   	   		, 02 ) 		     // 5 No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
				
			EndIf
	
			aResult[nPos][06] :=  StrZero(aRetWs[nX][nZ]:nContRedZ  	   	, 06 ) 		     // No. do Contador de Reducao Z relativo a respectiva reducao
			aResult[nPos][07] :=  PADR( 'Can-T' , 07 )                                    // Codigo do totalizador
			aResult[nPos][08] :=  StrTran(StrZero(aRetWs[nX][nZ]:nTotCancDia , 14, 2), '.')   // Valor acumulado no totalizador
			
	    EndIf
	      
		//PAF-ECF: Op. não fiscal
	    If aRetWs[nX][nZ]:nTotOpNFis > 0
	
			aAdd(aResult, Array( 8 ) ) 
			nPos := Len(aResult)
	   
			aResult[nPos][01] :=  "R03"
			aResult[nPos][02] :=  PADR( aRetWs[nX][nZ]:cSerie  	  	   		, 20 )		     // Numero de fabricacao do ECF
			If nI == 0
				aResult[nPos][03] := PADR( cMfAdic			  	  	   		, 01 )		     // 3 Letra indicativa de MF adicional 
				aResult[nPos][04] := PADR( cModeloAux		  	   	   		, 20 ) 		     // 4 Modelo do ECF
				aResult[nPos][05] := StrZero( nUsuEcf		   	   	   		, 02 ) 		     // 5 No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
	
			Else
				aResult[nPos][03] :=  PADR( STBGetPDVInfo("24", aRetPDV[nI]:cECFInfo ) , 01 )		     // 3 Letra indicativa de MF adicional 
				aResult[nPos][04] := PADR( cModeloAux		  	   	   		, 20 ) 		     // 4 Modelo do ECF
				aResult[nPos][05] := StrZero( Val(STBGetPDVInfo("PDV", aRetPDV[nI]:cECFInfo )	)	   	   	   		, 02 ) 		     // 5 No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
				
			EndIf
	
	
			aResult[nPos][06] := StrZero(aRetWs[nX][nZ]:nContRedZ  	   		, 06 ) 		     // No. do Contador de Reducao Z relativo a respectiva reducao
			aResult[nPos][07] := PADR( 'OPNF' , 07 ) 	                                 // Codigo do totalizador
			aResult[nPos][08] := StrTran(StrZero(aRetWs[nX][nZ]:nTotOpNFis , 14, 2), '.')   // Valor acumulado no totalizador
	    EndIf
	Next nZ
Next nX

aSort(aResult, , , {|a, b| a[2] + a[5] + a[6] + a[7] < b[2] + b[5] + b[6] + b[7] })
For nX := 1 to Len(aResult) 
	cConteudo:= ""
	For nPos := 1 to Len(aResult[nX])
		cConteudo += aResult[nX][nPos]
	Next nPos   
	cConteudo += CHR(13) + CHR(10)
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
Next nX 

/*
	REGISTRO  TIPO  R04  -  CUPOM  FISCAL,  NOTA  FISCAL  DE  VENDA
 	A CONSUMIDOR E BILHETE DE PASSAGEM                             
 */
/*Executa a consulta no WebService*/
aResultR06	:= {}
aResult := {}
aDatVendas := STBPerVendas(dDataIni, dDataFim)
For nY := 1 to Len(aDatVendas)

	aRetWs		:= {}
	aRetImps	:= {}
	
	/*Executa o web service*/
	lPesqDados	:= .T.
	cUltCup	:= ""
	
	oWs := Nil
	oWS := WsFrtPafEcf():New()
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
	
	While lPesqDados			
		
		STFMessage("STBFMImpECF13", "RUN", STR0004,{||lRet := oWs:LstVendas(aDatVendas[nY][1],;
						aDatVendas[nY][2], cPDV, cEmpAnt,cFilAnt,lHomolPaf, cUltCup)}) //"Executando consulta na retaguarda"
	    STFShowMessage("STBFMImpECF13")
			
		If (lRet == Nil) .OR. (!lRet)
			STFMessage("STBFMImpECF14", "STOP", STR0005 + ":LstVendas")  //"Erro na execução do WebService"
			STFShowMessage("STBFMImpECF14")
			FCLOSE( nHandle )
			Return .F.
		Else
			aRetWs := aClone(oWs:oWsLstVendasResult:oWsVendaList)
		EndIf
	
		For nX := 1 to Len(oWs:oWsLstVendasResult:oWsVendaList)   
				
			aAdd(aResult, array(19))
			nPos := Len(aResult)    
			cModeloTmp := cModelo
				
			If ( nI := aScan(aRetPDV, { |u| AllTrim(u:cSerPDV) == AllTrim(oWs:oWsLstVendasResult:oWsVendaList[nX]:cSerPDV)}))  > 0   
				cModeloTmp := STBGetPDVInfo("27", aRetPDV[nI]:cECFInfo )
				aResult[nPos][03] :=  PADR(STBGetPDVInfo("24", aRetPDV[nI]:cECFInfo ),  01)	   								// 03 - Letra indicativa de MF adicional
				aResult[nPos][05] := StrZero(Val(STBGetPDVInfo("PDV", aRetPDV[nI]:cECFInfo )),2)									// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
			Else
				aResult[nPos][03] :=  PADR(cMfAdic, 01)	   								// 03 - Letra indicativa de MF adicional
				aResult[nPos][05] := StrZero(nUsuEcf,2)									// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z
			Endif
				
			If !lReducao .AND. lHomolPAF
				If oWs:oWsLstVendasResult:oWsVendaList[nX]:LPAFMD5OK
					aResult[nPos][04] := PADR( cModeloTmp ,20)			// Modelo do ECF			
				Else 
					aResult[nPos][04]  := PADR( strtran(PADR( cModeloTmp , 20 )," ","?"),20) // Modelo do ECF quando ocorre modificação nos registros TESTE 103
				EndIf
			Else 
				aResult[nPos][04] :=  PADR( cModeloTmp, 20)			// Modelo do ECF				
			EndIf
			
			aResult[nPos][01]  := "R04"						 								// 01 - Tipo
			aResult[nPos][02] := PADR( AllTrim(oWs:oWsLstVendasResult:oWsVendaList[nX]:cSerPDV), 20)		//Série do ECF
			aResult[nPos][06] := StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nNumContDoc,9) 			// 06 - CCF, CVC ou CBP, conforme o documento
			aResult[nPos][07] := StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nContOrdOp, 9) 			// 07 - COO (Contador de Ordem de Operacao)
			aResult[nPos][08] := PADR(DtoS(oWs:oWsLstVendasResult:oWsVendaList[nX]:dDataEmiss)	, 8 )	   		// 08 - Data de inicio da emissao
			aResult[nPos][09] := StrTran(StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nSubTotal,15,2),'.')	// 09 - Subtotal do Documento
			aResult[nPos][10] := StrTran(StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nDescTotal,14,2),'.')	// 10 - Desconto sobre subtotal 
			aResult[nPos][11] := PadR(oWs:oWsLstVendasResult:oWsVendaList[nX]:cTpDescon, 01)	   				// 11 - Indicador do Tipo de Desconto sobre subtotal
			aResult[nPos][12] := StrTran(StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nAcreTotal,14,2),'.')	// 12 - Acrescimo sobre subtotal 
			aResult[nPos][13] := PadR(oWs:oWsLstVendasResult:oWsVendaList[nX]:cTpAcresc,01)	   				// 13 - Indicador do Tipo de Acrescimo sobre subtotal
			aResult[nPos][14] := StrTran(StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nTotLiquido,15,2),'.') ///14 - Valor Total Liquido			
			aResult[nPos][15]:= IIF(oWs:oWsLstVendasResult:oWsVendaList[nX]:lCancelado,"S","N")	     // 15 - Indicador de Cancelamento 
			aResult[nPos][16] := StrTran(StrZero(oWs:oWsLstVendasResult:oWsVendaList[nX]:nValCancTot,14,2),'.')		//16 - Cancelamento de Acrescimo no Subtotal 
			aResult[nPos][17] := PadR(oWs:oWsLstVendasResult:oWsVendaList[nX]:cOrdAplDesc,01)				// 17 - Ordem de aplicacao de Desconto e Acrescimo 
			aResult[nPos][18] := PadR(oWs:oWsLstVendasResult:oWsVendaList[nX]:cNomeClient, 40)				// 18 - Nome do adquirente
			aResult[nPos][19] := StrZero(Val(oWs:oWsLstVendasResult:oWsVendaList[nX]:cCNPJClient),14)			// 19 - CPF/CNPJ do adquirente 

			/*
				REGISTRO TIPO R06 - DEMAIS DOCUMENTOS EMITIDOS PELO ECF			
				Processamento dos Dados do R06
				Define Tipos dos Documentos
			*/
			aAux := STBFMTipoDoc( aRetWs[nX] )
			For nZ := 1 To Len( aAux )
				aAdd(aResultR06, Array(12))
				nPosR06 := Len(aResultR06)
				aResultR06[nPosR06][01] :=  "R06"
				aResultR06[nPosR06][02] :=  aResult[nPos][02] 
				aResultR06[nPosR06][03] :=  aResult[nPos][03]	   								// 03 - Letra indicativa de MF adicional
				aResultR06[nPosR06][04] :=  aResult[nPos][04]									// 02 - Numero de fabricacao do ECF
				aResultR06[nPosR06][05] :=  aResult[nPos][05] 								// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z
				aResultR06[nPosR06][06] :=  StrZero(aRetWs[nX]:nContOrdOp      , 09 )									// 06 - COO (Contador de Ordem de Operacao)
				aResultR06[nPosR06][07] :=  StrZero(aAux[nZ][1]					, 06 )									// 07 - Número do GNF relativo ao respectivo documento, quando houver
				aResultR06[nPosR06][08] :=  StrZero(aAux[nZ][2] 					, 06 )									// 08 - Número do GRG relativo ao respectivo documento (vide item 7.6.1.2)
				aResultR06[nPosR06][09] :=  StrZero(aAux[nZ][3]					, 04 )  								// 09 - Número do CDC relativo ao respectivo documento (vide item 7.6.1.3)
				aResultR06[nPosR06][10] :=  PADR( aAux[nZ][4]		  	   	   		, 02 ) 	  								// 10 - Símbolo referente à denominação do documento fiscal, conforme tabela abaixo
				aResultR06[nPosR06][11] :=  PADR( aAux[nZ][5]			  	   		, 08 ) 	  								// 11 - Data final de emissão (impressa no rodape do documento)
				aResultR06[nPosR06][12] :=  PADR( StrTran(aAux[nZ][6] , ":")   	, 06, "0" )   							// 12 - Hora final de emissão (impressa no rodape do documento)				
			Next nZ
		Next nX
		
		If Len(oWs:oWsLstVendasResult:oWsVendaList) > 0
			lPesqDados := oWs:oWsLstVendasResult:oWsVendaList[Len(oWs:oWsLstVendasResult:oWsVendaList)]:lContLoop
			cUltCup := StrZero(oWs:oWsLstVendasResult:oWsVendaList[Len(oWs:oWsLstVendasResult:oWsVendaList)]:nNumDoc,6)
		Else 
			lPesqDados := .F.
		EndIf
		
		oWs:Reset()
	EndDo
Next nY

//Captura Informação de Vendas Canceladas
For nY := 1 to Len(aDatVendas)

	aRetWs		:= {}
	aRetImps	:= {}
	
	/*Executa o web service*/
	lPesqDados	:= .T.
	cUltCup	:= ""
	
	oWs := Nil
	oWS := WsFrtPafEcf():New()
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
	
	While lPesqDados			
		
		STFMessage("STBFMImpECF13", "RUN", STR0004,{||lRet := oWs:LstVndCanc(aDatVendas[nY][1],;
						aDatVendas[nY][2], cPDV, cEmpAnt,cFilAnt,lHomolPaf, cUltCup)}) //"Executando consulta na retaguarda"
	    STFShowMessage("STBFMImpECF13")
			
		If (lRet == Nil) .OR. (!lRet)
			STFMessage("STBFMImpECF14", "STOP", STR0005 + ":LstVndCanc")  //"Erro na execução do WebService"
			STFShowMessage("STBFMImpECF14")
			FCLOSE( nHandle )
			Return .F.
		Else
			aRetWs := aClone(oWs:oWsLstVndCancResult:oWsVendaList)
		EndIf
	
		For nX := 1 to Len(oWs:oWsLstVndCancResult:oWsVendaList)   
				
			aAdd(aResult, array(19))
			nPos := Len(aResult)    
			cModeloTmp := cModelo
				
			If ( nI := aScan(aRetPDV, { |u| AllTrim(u:cSerPDV) == AllTrim(oWs:oWsLstVndCancResult:oWsVendaList[nX]:cSerPDV)}))  > 0   
				cModeloTmp := STBGetPDVInfo("27", aRetPDV[nI]:cECFInfo )
				aResult[nPos][03] :=  PADR(STBGetPDVInfo("24", aRetPDV[nI]:cECFInfo ),  01)	   								// 03 - Letra indicativa de MF adicional
				aResult[nPos][05] := StrZero(Val(STBGetPDVInfo("PDV", aRetPDV[nI]:cECFInfo )),2)									// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
			Else
				aResult[nPos][03] :=  PADR(cMfAdic, 01)	   								// 03 - Letra indicativa de MF adicional
				aResult[nPos][05] := StrZero(nUsuEcf,2)									// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z
			Endif
				
			If !lReducao .AND. lHomolPAF
				If oWs:oWsLstVndCancResult:oWsVendaList[nX]:LPAFMD5OK
					aResult[nPos][04] := PADR( cModeloTmp ,20)			// Modelo do ECF			
				Else 
					aResult[nPos][04]  := PADR( strtran(PADR( cModeloTmp , 20 )," ","?"),20) // Modelo do ECF quando ocorre modificação nos registros TESTE 103
				EndIf
			Else 
				aResult[nPos][04] :=  PADR( cModeloTmp, 20)			// Modelo do ECF				
			EndIf
			
			aResult[nPos][01]  := "R04"						 								// 01 - Tipo
			aResult[nPos][02] := PADR( AllTrim(oWs:oWsLstVndCancResult:oWsVendaList[nX]:cSerPDV), 20)
			aResult[nPos][06] := StrZero(oWs:oWsLstVndCancResult:oWsVendaList[nX]:nNumContDoc,9) 			// 06 - CCF, CVC ou CBP, conforme o documento
			aResult[nPos][07] := StrZero(oWs:oWsLstVndCancResult:oWsVendaList[nX]:nContOrdOp, 9) 			// 07 - COO (Contador de Ordem de Operacao)
			aResult[nPos][08] := PADR(DtoS(oWs:oWsLstVndCancResult:oWsVendaList[nX]:dDataEmiss)	, 8 )	   		// 08 - Data de inicio da emissao
			aResult[nPos][09] := StrTran(StrZero(oWs:oWsLstVndCancResult:oWsVendaList[nX]:nSubTotal,15,2),'.')	// 09 - Subtotal do Documento
			aResult[nPos][10] := StrTran(StrZero(oWs:oWsLstVndCancResult:oWsVendaList[nX]:nDescTotal,14,2),'.')	// 10 - Desconto sobre subtotal 
			aResult[nPos][11] := PadR(oWs:oWsLstVndCancResult:oWsVendaList[nX]:cTpDescon, 01)	   				// 11 - Indicador do Tipo de Desconto sobre subtotal
			aResult[nPos][12] := StrTran(StrZero(oWs:oWsLstVndCancResult:oWsVendaList[nX]:nAcreTotal,14,2),'.')	// 12 - Acrescimo sobre subtotal 
			aResult[nPos][13] := PadR(oWs:oWsLstVndCancResult:oWsVendaList[nX]:cTpAcresc,01)	   				// 13 - Indicador do Tipo de Acrescimo sobre subtotal				
			aResult[nPos][14] := StrTran(StrZero(oWs:oWsLstVndCancResult:oWsVendaList[nX]:nTotLiquido,15,2),'.') ///14 - Valor Total Liquido
			aResult[nPos][15]:= IIF(oWs:oWsLstVndCancResult:oWsVendaList[nX]:lCancelado,"S","N")	     // 15 - Indicador de Cancelamento 
			aResult[nPos][16] := StrTran(StrZero(oWs:oWsLstVndCancResult:oWsVendaList[nX]:nValCancTot,14,2),'.')		//16 - Cancelamento de Acrescimo no Subtotal 
			aResult[nPos][17] := PadR(oWs:oWsLstVndCancResult:oWsVendaList[nX]:cOrdAplDesc,01)				// 17 - Ordem de aplicacao de Desconto e Acrescimo 
			aResult[nPos][18] := PadR(oWs:oWsLstVndCancResult:oWsVendaList[nX]:cNomeClient, 40)				// 18 - Nome do adquirente
			aResult[nPos][19] := StrZero(Val(oWs:oWsLstVndCancResult:oWsVendaList[nX]:cCNPJClient),14)			// 19 - CPF/CNPJ do adquirente 
			
			/*
				REGISTRO TIPO R06 - DEMAIS DOCUMENTOS EMITIDOS PELO ECF						
				Processamento dos Dados do R06
				Define Tipos dos Documentos
			*/
			aAux := STBFMTipoDoc( aRetWs[nX] )
			For nZ := 1 To Len( aAux )
				aAdd(aResultR06, Array(12))
				nPosR06 := Len(aResultR06)
				aResultR06[nPosR06][01] :=  "R06"
				aResultR06[nPosR06][02] :=  aResult[nPos][02] 
				aResultR06[nPosR06][03] :=  aResult[nPos][03]	   								// 03 - Letra indicativa de MF adicional
				aResultR06[nPosR06][04] :=  aResult[nPos][04]									// 02 - Numero de fabricacao do ECF
				aResultR06[nPosR06][05] :=  aResult[nPos][05] 								// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z
				aResultR06[nPosR06][06] :=  StrZero(aRetWs[nX]:nContOrdOp      , 09 )									// 06 - COO (Contador de Ordem de Operacao)
				aResultR06[nPosR06][07] :=  StrZero(aAux[nZ][1]					, 06 )									// 07 - Número do GNF relativo ao respectivo documento, quando houver
				aResultR06[nPosR06][08] :=  StrZero(aAux[nZ][2] 					, 06 )									// 08 - Número do GRG relativo ao respectivo documento (vide item 7.6.1.2)
				aResultR06[nPosR06][09] :=  StrZero(aAux[nZ][3]					, 04 )  								// 09 - Número do CDC relativo ao respectivo documento (vide item 7.6.1.3)
				aResultR06[nPosR06][10] :=  PADR( aAux[nZ][4]		  	   	   		, 02 ) 	  								// 10 - Símbolo referente à denominação do documento fiscal, conforme tabela abaixo
				aResultR06[nPosR06][11] :=  PADR( aAux[nZ][5]			  	   		, 08 ) 	  								// 11 - Data final de emissão (impressa no rodape do documento)
				aResultR06[nPosR06][12] :=  PADR( StrTran(aAux[nZ][6] , ":")   	, 06, "0" )   							// 12 - Hora final de emissão (impressa no rodape do documento)				
			Next nZ
		Next nX
		
		If Len(oWs:oWsLstVndCancResult:oWsVendaList) > 0
			lPesqDados	:= oWs:oWsLstVndCancResult:oWsVendaList[Len(oWs:oWsLstVndCancResult:oWsVendaList)]:lContLoop
			cUltCup	:= StrZero(oWs:oWsLstVndCancResult:oWsVendaList[Len(oWs:oWsLstVndCancResult:oWsVendaList)]:nNumDoc,6)
		Else 
			lPesqDados := .F.
		EndIf
		
		oWs:Reset()
	EndDo
Next nY

If Len(aResult) > 1	
	/*For nX := 1 to Len(aResult)
		VarInfo('aResult'+AllTrim(cValToChar(nX)),aResult[nX])
	Next nX*/
   
   Begin Sequence 
	 aSort(aResult , , , { |l, k| ;
						AllTrim(cValToChar(l[2])) + AllTrim(cValToChar(l[5])) +;
						AllTrim(cValToChar(l[6])) + AllTrim(cValToChar(l[7])) < ;
						AllTrim(cValToChar(k[2])) + AllTrim(cValToChar(k[5])) +;
						AllTrim(cValToChar(k[6])) + AllTrim(cValToChar(k[7])) })  //ordena
	Recover
		Conout('ERRO na ordenação')
		MsgInfo("Erro na ordenação","aResult")		
	End Sequence
EndIf

nPos := Len(aResult) 

For nX := 1 to Len(aResult) 
	cConteudo:= ""
	For nPos := 1 to Len(aResult[nX])
		If ValType(aResult[nX]) == "A" .And. ValType(aResult[nX][nPos]) == "C" 
			cConteudo += aResult[nX][nPos]
		EndIf
	Next nPos   
	cConteudo += CHR(13) + CHR(10)
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
Next nX

/*
REGISTRO TIPO R05 - DETALHE DO CUPOM FISCAL, DA NOTA FISCAL
DE VENDA A CONSUMIDOR OU DO BILHETE DE PASSAGEM
*/
aResult :={}
For nY := 1 to Len(aDatVendas)
	
	lPesqDados	:= .T.
	cUltCup	:= ""
	
	oWs := Nil
	oWS := WsFrtPafEcf():New()
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
	
	While lPesqDados
	
		/* Executa o web service */
		STFMessage("STBFMImpECF15", "RUN", STR0004,{||lRet := oWs:LstItens(aDatVendas[nY][1],;
			 			aDatVendas[nY][2], cPDV, cEmpAnt,cFilAnt,lHomolPaf, cUltCup)}) //"Executando consulta na retaguarda"
		STFShowMessage("STBFMImpECF15")
		
		If (lRet == Nil) .OR. (!lRet)
			STFMessage("STBFMImpECF16", "RUN", STR0005 + ":LstItens")  //"Erro na execução do WebService" 
			STFShowMessage("STBFMImpECF16")
			FCLOSE( nHandle )
			Return .F.
		EndIf

		For nX := 1 to Len(oWs:oWsLstItensResult:oWsItVndList)		
			    
		   	aAdd(aResult, Array(25))
		   	nPos := Len(aResult) 
		   	cModeloTmp := cModelo
	
			If ( nI := aScan(aRetPDV, { |u| AllTrim(u:cSerPDV) == AllTrim(oWs:oWsLstItensResult:oWsItVndList[nX]:cSerPdv) }))  > 0   
				cModeloTmp := STBGetPDVInfo("27", aRetPDV[nI]:cECFInfo )				
				aResult[nPos][03] :=  PADR(STBGetPDVInfo("24", aRetPDV[nI]:cECFInfo ),  01)	   								// 03 - Letra indicativa de MF adicional				
				aResult[nPos][05] := StrZero(Val(STBGetPDVInfo("PDV", aRetPDV[nI]:cECFInfo )),2)									// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
					
				If lPos
					cRet := STBBuscaTotECF( oWs:oWsLstItensResult:oWsItVndList[nX]:cTotParc, lPOS, aRetPDV[nI]:cAlqInfo )
				Else
					cRet := LjBuscaTot( oWs:oWsLstItensResult:oWsItVndList[nX]:cTotParc )
				EndIf
			Else
				aResult[nPos][03] :=  PADR(cMfAdic, 01)	   								// 03 - Letra indicativa de MF adicional				
				aResult[nPos][05] := StrZero(nUsuEcf,2)									// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
					
				If lPos
					cRet := STBBuscaTotECF( oWs:oWsLstItensResult:oWsItVndList[nX]:cTotParc, lPOS )
				Else
					cRet := LjBuscaTot( oWs:oWsLstItensResult:oWsItVndList[nX]:cTotParc )
				EndIf
			Endif
	
			aResult[nPos][01] := "R05"											 								// 01 - Tipo
		 	aResult[nPos][02] := PADR( oWs:oWsLstItensResult:oWsItVndList[nX]:cSerPdv 		, 20 ) 		// 02 - Numero de fabricacao do ECF
			cModeloAux := PADR( cModeloTmp, 20)			// Modelo do ECF				  
			
			If !lReducao .AND. lHomolPAF
		
				If oWs:oWsLstItensResult:oWsItVndList[nX]:LPAFMD5OK
					cModeloAux := PADR( cModeloTmp, 20)			// Modelo do ECF			
				Else 
					cModeloAux := strtran(PADR( cModeloTmp , 20 )," ","?")// Modelo do ECF quando ocorre modificação nos registros TESTE 103
				EndIf
			
			Else 
				cModeloAux := PADR( cModeloTmp, 20)			// Modelo do ECF				
			EndIf
					
			aResult[nPos][04] := cModeloAux							// 04 - Modelo do ECF
			aResult[nPos][06] := StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nContOrdOp ,09 )				// 06 - COO (Contador de Ordem de Operacao) 
			aResult[nPos][07] := StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nNumContDoc,09 )				// 07 - CCF, CVC ou CBP, conforme o documento
			aResult[nPos][08] := StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nItemNum	,03 )				// 08 - Numero do item
			aResult[nPos][09] := PADR( oWs:oWsLstItensResult:oWsItVndList[nX]:cCodProd		,14 )				// 09 - Codigo do Produto ou Servico
			aResult[nPos][10] := PADR( oWs:oWsLstItensResult:oWsItVndList[nX]:cDescricao	,100)				// 10 - Descricao
			aResult[nPos][11] := StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nQuantidade,07 )				// 11 - Quantidade
			aResult[nPos][12] := PADR( oWs:oWsLstItensResult:oWsItVndList[nX]:cUnMedida	,03 )				// 12 - Unidade
			aResult[nPos][13] := StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nVlrUnit	,08 )				// 13 - Valor unitario
			aResult[nPos][14] := StrTran(StrTran(StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nDescItem,9,2),'-','0'),'.')	// 14 - Desconto sobre item 
			aResult[nPos][15] := StrTran(StrTran(StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nAcreItem,9,2),'-','0'),'.')	// 15 - Acrescimo sobre item 
			aResult[nPos][16] := StrTran(StrTran(StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nVlrLiq,15,2),'-','0'),'.')		// 16 - Valor total liquido
			aResult[nPos][17] := PADR( cRet													,07 )				// 17 - Totalizador parcial 
			aResult[nPos][18] := If(oWs:oWsLstItensResult:oWsItVndList[nX]:lItCancel,"S","N")		// 18 - Indicador de cancelamento 
			aResult[nPos][19] := StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nQtdCanc	,07 )				// 19 - Quantidade cancelada
			aResult[nPos][20] := StrTran(StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nValCanc,14,2),'.')	// 20 - Valor cancelado
			aResult[nPos][21] := StrTran(StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nCancAcrIt,14,2),'.')	// 21 - Cancelamento de acrescimo no item 
			aResult[nPos][22] := PADR(oWs:oWsLstItensResult:oWsItVndList[nX]:cIndArrTru	,01 )	   			// 22 - Indicador de Arredondamento ou Truncamento(IAT) 
			aResult[nPos][23] := PADR(oWs:oWsLstItensResult:oWsItVndList[nX]:cIPPT	   		,01 )	   			// 23 - Indicador de Producao Propria ou de Terceiro(IPPT) 
			aResult[nPos][24] := StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nQtdDecQtd	,01 )				// 24 - Casas decimais da quantidade
			aResult[nPos][25] := StrZero(oWs:oWsLstItensResult:oWsItVndList[nX]:nQtdDecVUn	,01 )				// 25 - Casas decimais de valor unitario	    
		Next nX
		
		If Len(oWs:oWsLstItensResult:oWsItVndList) > 0
			lPesqDados := oWs:oWsLstItensResult:oWsItVndList[Len(oWs:oWsLstItensResult:oWsItVndList)]:lContLoop
			cUltCup := StrZero(oWs:oWsLstItensResult:oWsItVndList[Len(oWs:oWsLstItensResult:oWsItVndList)]:nNumDoc,6)
		Else
			lPesqDados := .F.
		EndIf
	EndDo
	oWs:Reset()
Next nY

//Retorna Itens Cancelados 
For nY := 1 to Len(aDatVendas)
	
	lPesqDados	:= .T.
	cUltCup	:= ""

	oWs := Nil
	oWS := WsFrtPafEcf():New()
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
		
	While lPesqDados
	
		/* Executa o web service */
		STFMessage("STBFMImpECF15", "RUN", STR0004,{||lRet := oWs:LstItCanc(aDatVendas[nY][1],;
			 aDatVendas[nY][2], cPDV, cEmpAnt,cFilAnt,lHomolPaf, cUltCup)}) //"Executando consulta na retaguarda"
		STFShowMessage("STBFMImpECF15")
		
		If (lRet == Nil) .OR. (!lRet)
			STFMessage("STBFMImpECF16", "RUN", STR0005 + ":LstItens")  //"Erro na execução do WebService" 
			STFShowMessage("STBFMImpECF16")
			FCLOSE( nHandle )
			Return .F.
		EndIf
	
		For nX := 1 to Len(oWs:oWsLstItCancResult:oWsItVndList)
			    
		   	aAdd(aResult, Array(25))
		   	nPos := Len(aResult) 
		   	cModeloTmp := cModelo
	
			If ( nI := aScan(aRetPDV, { |u| AllTrim(u:cSerPDV) == AllTrim(oWs:oWsLstItCancResult:oWsItVndList[nX]:cSerPdv) }))  > 0   
				cModeloTmp := STBGetPDVInfo("27", aRetPDV[nI]:cECFInfo )				
				aResult[nPos][03] :=  PADR(STBGetPDVInfo("24", aRetPDV[nI]:cECFInfo ),  01)	   								// 03 - Letra indicativa de MF adicional				
				aResult[nPos][05] := StrZero(Val(STBGetPDVInfo("PDV", aRetPDV[nI]:cECFInfo )),2)									// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
					
				If lPos
					cRet := STBBuscaTotECF( oWs:oWsLstItCancResult:oWsItVndList[nX]:cTotParc, lPOS, aRetPDV[nI]:cAlqInfo )
				Else
					cRet := LjBuscaTot( oWs:oWsLstItCancResult:oWsItVndList[nX]:cTotParc )
				EndIf
			Else
				aResult[nPos][03] :=  PADR(cMfAdic, 01)	   								// 03 - Letra indicativa de MF adicional				
				aResult[nPos][05] := StrZero(nUsuEcf,2)									// 05 - No. de ordem do usuario do ECF relativo a respectiva Reducao Z 
					
				If lPos
					cRet := STBBuscaTotECF( oWs:oWsLstItCancResult:oWsItVndList[nX]:cTotParc, lPOS )
				Else
					cRet := LjBuscaTot( oWs:oWsLstItCancResult:oWsItVndList[nX]:cTotParc )
				EndIf
			Endif
	
			aResult[nPos][01] := "R05"											 								// 01 - Tipo
		 	aResult[nPos][02] := PADR( oWs:oWsLstItCancResult:oWsItVndList[nX]:cSerPdv 		, 20 ) 		// 02 - Numero de fabricacao do ECF
			cModeloAux := PADR( cModeloTmp, 20)			// Modelo do ECF				  
			
			If !lReducao .AND. lHomolPAF
		
				If oWs:oWsLstItCancResult:oWsItVndList[nX]:LPAFMD5OK
					cModeloAux := PADR( cModeloTmp, 20)			// Modelo do ECF			
				Else 
					cModeloAux := strtran(PADR( cModeloTmp , 20 )," ","?")// Modelo do ECF quando ocorre modificação nos registros TESTE 103
				EndIf
			
			Else 
				cModeloAux := PADR( cModeloTmp, 20)			// Modelo do ECF				
			EndIf
					
			aResult[nPos][04] := cModeloAux							// 04 - Modelo do ECF
			aResult[nPos][06] := StrZero(oWs:oWsLstItCancResult:oWsItVndList[nX]:nContOrdOp ,09 )				// 06 - COO (Contador de Ordem de Operacao) 
			aResult[nPos][07] := StrZero(oWs:oWsLstItCancResult:oWsItVndList[nX]:nNumContDoc,09 )				// 07 - CCF, CVC ou CBP, conforme o documento
			aResult[nPos][08] := StrZero(oWs:oWsLstItCancResult:oWsItVndList[nX]:nItemNum	,03 )				// 08 - Numero do item
			aResult[nPos][09] := PADR( oWs:oWsLstItCancResult:oWsItVndList[nX]:cCodProd		,14 )				// 09 - Codigo do Produto ou Servico
			aResult[nPos][10] := PADR( oWs:oWsLstItCancResult:oWsItVndList[nX]:cDescricao	,100)				// 10 - Descricao
			aResult[nPos][11] := StrZero(oWs:oWsLstItCancResult:oWsItVndList[nX]:nQuantidade,07 )				// 11 - Quantidade
			aResult[nPos][12] := PADR( oWs:oWsLstItCancResult:oWsItVndList[nX]:cUnMedida	,03 )				// 12 - Unidade
			aResult[nPos][13] := StrZero(oWs:oWsLstItCancResult:oWsItVndList[nX]:nVlrUnit	,08 )				// 13 - Valor unitario
			aResult[nPos][14] := StrTran(StrTran(StrZero(oWs:oWsLstItCancResult:oWsItVndList[nX]:nDescItem,9,2),'-','0'),'.')	// 14 - Desconto sobre item 
			aResult[nPos][15] := StrTran(StrTran(StrZero(oWs:oWsLstItCancResult:oWsItVndList[nX]:nAcreItem,9,2),'-','0'),'.')	// 15 - Acrescimo sobre item 
			aResult[nPos][16] := StrTran(StrTran(StrZero(oWs:oWsLstItCancResult:oWsItVndList[nX]:nVlrLiq,15,2),'-','0'),'.')		// 16 - Valor total liquido
			aResult[nPos][17] := PADR( cRet													,07 )				// 17 - Totalizador parcial 
			aResult[nPos][18] := If(oWs:oWsLstItCancResult:oWsItVndList[nX]:lItCancel,"S","N")		// 18 - Indicador de cancelamento 
			aResult[nPos][19] := StrZero(oWs:oWsLstItCancResult:oWsItVndList[nX]:nQtdCanc	,07 )				// 19 - Quantidade cancelada
			aResult[nPos][20] := StrTran(StrZero(oWs:oWsLstItCancResult:oWsItVndList[nX]:nValCanc,14,2),'.')	// 20 - Valor cancelado
			aResult[nPos][21] := StrTran(StrZero(oWs:oWsLstItCancResult:oWsItVndList[nX]:nCancAcrIt,14,2),'.')	// 21 - Cancelamento de acrescimo no item 
			aResult[nPos][22] := PADR(oWs:oWsLstItCancResult:oWsItVndList[nX]:cIndArrTru	,01 )	   			// 22 - Indicador de Arredondamento ou Truncamento(IAT) 
			aResult[nPos][23] := PADR(oWs:oWsLstItCancResult:oWsItVndList[nX]:cIPPT	   		,01 )	   			// 23 - Indicador de Producao Propria ou de Terceiro(IPPT) 
			aResult[nPos][24] := StrZero(oWs:oWsLstItCancResult:oWsItVndList[nX]:nQtdDecQtd	,01 )				// 24 - Casas decimais da quantidade
			aResult[nPos][25] := StrZero(oWs:oWsLstItCancResult:oWsItVndList[nX]:nQtdDecVUn	,01 )				// 25 - Casas decimais de valor unitario   
		Next nX
		
		If Len(oWs:oWsLstItCancResult:oWsItVndList) > 0
			lPesqDados	:= oWs:oWsLstItCancResult:oWsItVndList[Len(oWs:oWsLstItCancResult:oWsItVndList)]:lContLoop
			cUltCup	:= StrZero(oWs:oWsLstItCancResult:oWsItVndList[Len(oWs:oWsLstItCancResult:oWsItVndList)]:nNumDoc,6)
		Else
			lPesqDados := .F.
		EndIf
		
		oWs:Reset()
	EndDo
Next nY

If Len(aResult) > 1	
	/*For nX := 1 to Len(aResult)
		VarInfo('aResult'+AllTrim(cValToChar(nX)),aResult[nX])
	Next nX*/
   
   Begin Sequence 
	 aSort(aResult , , , { |l, k| ;
						AllTrim(cValToChar(l[2])) + AllTrim(cValToChar(l[5])) +;
						AllTrim(cValToChar(l[7])) + AllTrim(cValToChar(l[6])) + AllTrim(cValToChar(l[8])) < ;
						AllTrim(cValToChar(k[2])) + AllTrim(cValToChar(k[5])) +;
						AllTrim(cValToChar(k[7])) + AllTrim(cValToChar(k[6])) + AllTrim(cValToChar(k[8]))})  //ordena
	Recover
		Conout('ERRO na ordenação')
		MsgInfo("Erro na ordenação","aResult")		
	End Sequence
EndIf

For nX := 1 to Len(aResult) 
	cConteudo:= ""
	For nPos := 1 to Len(aResult[nX])
		If ValType(aResult[nX]) == "A" .And. ValType(aResult[nX][nPos]) == "C" 
			cConteudo += aResult[nX][nPos]
		EndIf
	Next nPos   
	cConteudo += CHR(13) + CHR(10)
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
Next nX

/*REGISTRO TIPO R06 - DEMAIS DOCUMENTOS EMITIDOS PELO ECF */
For nY := 1 to Len(aDatVendas)
	aRetWs := {}

	/*REGISTRO TIPO R06 - DEMAIS DOCUMENTOS EMITIDOS PELO ECF Tabela de apoio MDZ */	
	oWs := Nil
	oWS := WsFrtPafEcf():New()
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa o web service³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	STFMessage("STBFMImpECF17", "RUN", STR0004,{||lRet := oWs:LstDocEmit(aDatVendas[nY][1], aDatVendas[nY][2], cEmpAnt, cFilAnt,lHomolPaf, cPDV)}) // "Executando consulta na retaguarda"
	STFShowMessage("STBFMImpECF17")
	
	If (lRet == Nil) .OR. (!lRet)
		STFMessage("STBFMImpECF20", "STOP", STR0005 + ":LstDocEmit" )  //"Erro na execução do WebService"
		STfShowMessage("STBFMImpECF20")
		FCLOSE( nHandle )
		Return .F.
	EndIf
	
	For nX := 1 to Len(oWs:oWsLstDocEmitRESULT:oWsDocList)
		aAdd(aResultR06, Array(12))
		nPosR06 := Len(aResultR06)
        cModeloTmp := cModelo
        
        If ( nI := aScan(aRetPDV, { |u| AllTrim(u:cSerPDV) == AllTrim(oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:cSerPdv) }))  > 0     
        	aResultR06[nPosR06][03] := PADR( STBGetPDVInfo("24", aRetPDV[nI]:cECFInfo )		  	  	   		, 01 )
        	aResultR06[nPosR06][05] := StrZero( Val(STBGetPDVInfo("PDV", aRetPDV[nI]:cECFInfo ))		   	   	   		, 02 )
 			cModeloTmp := STBGetPDVInfo("27", aRetPDV[nI]:cECFInfo )        	
        Else
        
        	aResultR06[nPosR06][03] := PADR( cMfAdic			  	  	   		, 01 )
        	aResultR06[nPosR06][05] := StrZero( nUsuEcf		   	   	   		, 02 )
        EndIf 
	                       	
		aResultR06[nPosR06][01] := "R06"											 				 									// 01 - Tipo
		aResultR06[nPosR06][02] := PADR( oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:cSerPdv	, 20 ) 			// 02 - Numero de fabricação do ECF
		
		If !lHomolPAF .OR. oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:LPAFMD5OK	
			cModeloAux := PADR( cModeloTmp, 20)			// Modelo do ECF			
		Else 
			cModeloAux := strtran(PADR( cModeloAux , 20 )," ","?") // Modelo do ECF quando ocorre modificação nos registros TESTE 103
		EndIf
		
		aResultR06[nPosR06][04] := cModeloAux							// 04 - Modelo do ECF
		aResultR06[nPosR06][06] := StrZero(Val(oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:CCOO)		       , 09 )									// 06 - COO (Contador de Ordem de Operacao)
		aResultR06[nPosR06][07] := StrZero(Val(oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:CGNF)				, 06 )									// 07 - Número do GNF relativo ao respectivo documento, quando houver
		aResultR06[nPosR06][08] := StrZero(Val(oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:CGRG)				, 06 )									// 08 - Número do GRG relativo ao respectivo documento (vide item 7.6.1.2)
		aResultR06[nPosR06][09] := StrZero(Val(oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:CCDC)				, 04 )  								// 09 - Número do CDC relativo ao respectivo documento (vide item 7.6.1.3)
		aResultR06[nPosR06][10] := PADR( oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:CSIMBOL	  	   	   		, 02 ) 	  								// 10 - Símbolo referente à denominação do documento fiscal, conforme tabela abaixo	
		aResultR06[nPosR06][11] := PADR( DtoS(oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:DDATAEMISS)	   	, 08 ) 	  								// 11 - Data final de emissão (impressa no rodape do documento)	
		cHora 		:= RTrim(StrTran(oWs:oWsLstDocEmitRESULT:oWsDocList[nX]:CHORAEMISS, ":")) + "00"	
		aResultR06[nPosR06][12]  := cHora	  	  													// 12 - Hora final de emissão (impressa no rodape do documento)			
	Next nX
	
	oWs:Reset()
Next nY


aResult := {}

If Len(aResultR06) > 1	
	/*For nX := 1 to Len(aResultR06)
		VarInfo('aResultR06'+AllTrim(cValToChar(nX)),aResultR06[nX])
	Next nX*/
   
   Begin Sequence 
	 aSort(aResultR06 , , , { |a, b| ;
						AllTrim(cValToChar(a[2])) + AllTrim(cValToChar(a[5])) +;
						AllTrim(cValToChar(a[6])) < ;
						AllTrim(cValToChar(b[2])) + AllTrim(cValToChar(b[5])) +;
						AllTrim(cValToChar(b[6])) })  //ordena
	Recover
		Conout('ERRO na ordenação')
		MsgInfo("Erro na ordenação","aResult")		
	End Sequence
EndIf

nPos := Len(aResultR06) 

For nX := 1 to Len(aResultR06) 
	cConteudo:= ""
	For nPos := 1 to Len(aResultR06[nX])
		If ValType(aResultR06[nX]) == "A" .And. ValType(aResultR06[nX][nPos]) == "C" 
			cConteudo += aResultR06[nX][nPos]
		EndIf
	Next nPos   
	cConteudo += CHR(13) + CHR(10)
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
Next nX

/*REGISTRO TIPO R07 - DETALHE DO CUPOM FISCAL E DO DOCUMENTO
	NAO FISCAL - MEIO DE PAGAMENTO */
oWs := Nil
oWS := WsFrtPafEcf():New()
oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
 
For nY := 1 to Len(aDatVendas)
	
	STFMessage("STBFMImpECF18", "RUN", STR0004,{||lRet := oWs:LstMePagto(aDatVendas[nY][1], aDatVendas[nY][2],cPDV, cEmpAnt, cFilAnt,lHomolPaf, .T.)}) //  "Executando consulta na retaguarda"
	STFShowMessage("STBFMImpECF18")
	
	If (lRet == Nil) .OR. (!lRet)
		STFMessage("STBFMImpECF19", "STOP", STR0005 + ":LstMePagto" )  //"Erro na execução do WebService"		
		STFShowMessage("STBFMImpECF19")
		FCLOSE( nHandle )
		Return .F.
	EndIf	
	
	aArea:= GetArea()			
	For nX := 1 to Len(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList)
	  	For nZ := 1 to Len(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList)
	  	
			If !Empty(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nZ]:cSerPdv)
				aAdd(aResult, Array(12))
		   		nPos := Len(aResult)
		   		cModeloTmp := cModelo
		   		
		        If ( nI := aScan(aRetPDV, { |u| AllTrim(u:cSerPDV) == AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nZ]:cSerPdv) }))  > 0     
		        	aResult[nPos][3] := PADR( STBGetPDVInfo("24", aRetPDV[nI]:cECFInfo )		  	  	   		, 01 )
		        	aResult[nPos][5] := StrZero( Val(STBGetPDVInfo("PDV", aRetPDV[nI]:cECFInfo ))		   	   	   		, 02 )
					cModeloTmp := STBGetPDVInfo("27", aRetPDV[nI]:cECFInfo )		        	
		        Else       
		        	aResult[nPos][3]:= PADR( cMfAdic			  	  	   		, 01 )
		        	aResult[nPos][5] := StrZero( nUsuEcf		   	   	   		, 02 )
		        EndIf 


			    //Pega a descricao do Totalizador (Forma de Pagamento)
			    cRet := Posicione("SX5", 1, xFilial("SX5")+ "24" + SubStr(AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nZ]:cTipoPag), 1, 2), "X5_DESCRI") 
											
				aResult[nPos][1] := "R07"												 				 									// 01 - Tipo
				aResult[nPos][2] :=  PADR( AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nZ]:cSerPdv) , 20 )	// 02 - Numero de fabricação do ECF

				//Verificar conteudo da chave
				cModeloAux := PADR( cModeloTmp, 20)			// Modelo do ECF				  
		
				If !lReducao	.AND. lHomolPAF 
			
					If oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nZ]:LPAFMD5OK			
						cModeloAux := PADR( cModeloTmp, 20)			// Modelo do ECF			
					Else 
						cModeloAux := StrTran(PADR( cModeloTmp , 20 )," ","?") // Modelo do ECF quando ocorre modificação nos registros TESTE 103
					EndIf
				Else 
					cModeloAux := PADR( cModeloTmp, 20)			// Modelo do ECF				
				EndIf
					
				aResult[nPos][4] :=  cModeloAux							// 04 - Modelo do ECF
				aResult[nPos][6] :=  StrZero( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nZ]:nContOrdOp , 09 )			// 06 - COO (Contador de Ordem de Operacao) 
				aResult[nPos][7] :=  StrZero( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nZ]:nNumContDoc, 09 )			// 07 - Numero do Contador de Cupom Fiscal relativo ao respectivo Cupom Fiscal emitido
				aResult[nPos][8] :=  StrZero( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nZ]:nNumContOnf, 06 )				// 08 - Numero do Contador Geral Não Fiscal relativo ao respectivo Comprovante Não Fiscal emitido
				aResult[nPos][9] :=  PADR( cRet	, 15 )					// 09 - Descricao do totalizador parcial de meio de pagamento
				aResult[nPos][10] :=  StrTran(StrZero( oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nZ]:nValor, 14, 2),'.')	// 10 - Valor do pagamento efetuado, com duas casas decimais
				
				lCancelado	:=	oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nZ]:lCancelado
				nValor		:=	oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nZ]:nValor
				
				//Qdo indicado como cancelado deve mostrar o valor do cancelamento
				If lCancelado
					aResult[nPos][11] :=  PADR( "S" , 01 )	// 11 - Informar "S" ou "N", conforme tenha ocorrido ou não, o estorno do pagamento, ou “P” para estorno parcial do pagamento
					aResult[nPos][12] :=  StrTran(StrZero( nValor , 14, 2),'.',"") // 12 - Valor do estorno efetuado, com duas casas decimais
				Else
					aResult[nPos][11] :=  PADR("N", 01 )		// 11 - Informar "S" ou "N", conforme tenha ocorrido ou não, o estorno do pagamento, ou “P” para estorno parcial do pagamento
					aResult[nPos][12] :=  StrZero(0, 13 )	// 12 - Valor do estorno efetuado, com duas casas decimais
				EndIf

			EndIf
		Next nZ
	Next nX
	oWs:Reset()
Next nY

If Len(aResult) > 1	
	/*For nX := 1 to Len(aResult)
		VarInfo('aResult'+AllTrim(cValToChar(nX)),aResult[nX])
	Next nX*/
   
   Begin Sequence 
	 aSort(aResult , , , { |l, k| ;
						AllTrim(cValToChar(l[2])) + AllTrim(cValToChar(l[5])) +;
						AllTrim(cValToChar(l[6])) + AllTrim(cValToChar(l[8])) < ;
						AllTrim(cValToChar(k[2])) + AllTrim(cValToChar(k[5])) +;
						AllTrim(cValToChar(k[6])) })  //ordena
	Recover
		Conout('ERRO na ordenação')
		MsgInfo("Erro na ordenação","aResult")		
	End Sequence
EndIf

nPos := Len(aResult) 

For nX := 1 to Len(aResult) 
	cConteudo:= ""
	For nPos := 1 to Len(aResult[nX])
		If ValType(aResult[nX]) == "A" .And. ValType(aResult[nX][nPos]) == "C" 
			cConteudo += aResult[nX][nPos]
		EndIf
	Next nPos   
	cConteudo += CHR(13) + CHR(10)
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
Next nX


RestArea(aArea)
aRetWs := {}
oWs:Reset()
oWs := Nil	 

Return Nil

//--------------------------------------------------------
/*{Protheus.doc}STBFMImpEst
Realiza a Criação e a Gravação dos dados relacionados ao
Estoque para PAF-ECF.
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil
@obs     	LjxImpEst
@sample
*/
//--------------------------------------------------------
Function STBFMImpEst(cWSServer, lPOS, lSelEst, nHandle,;
					 dDataIni, dDataFim, lIncManual	,;
					 lReducao)
Local nTotRecno	:= 0
Local cConteudo                                  // Variavel Para a Foracao da Linha.
Local cPath                                      // Variavel contendo o Caminho para os arquivos do PAF-ECF
Local cFile                                      // Variavel contendo o Nome do Arquivo que sera gerado
Local cTabela		:= ""                        //Arquivo
Local cCodBusca		:= ""           				// Codigo de barras
Local lRet			:= .F.                          //Retorno
Local lEstPerProd	:= .F.							//Verifica se selecinou estoque por produto
Local nX			:= 0                        // Contador 
Local aSB 			:= {}							// Amazena informacoes dos Produtos
Local aRetWs		:= {}							//Array contendo retorno do WebService
Local cPafMd5		:= ""							//Chave MD5
Local cNumFabEcf	:= ""                           //Numero de Fabricação
Local cMFAdic		:= ""                           //Memória adicional
Local cTipoEcf		:= ""
Local cMarcaEcf		:= ""
Local cModelEcf 	:= ""
Local cSeriePDV		:= ""
Local cDtEmissao	:= ""
Local cHrEmissao	:= ""
Local cRazaoSoc		:= ""
Local oItensProd	:= NIL							//Objeto do Client do WebService
Local aItens		:= {}
Local aRetPDV		:= {}
Local aRestEst		:= {}
// Variaveis referentes a tela de seleção
Local oDlg 
Local oGpTela
Local oGpTipo   
Local oCodProd  
Local oProdutos
Local oBtAdd
Local oBtRemov 
Local oRbTpSel 
Local oBtnOK
Local oBtnCancel
Local oSayProd
Local cCodProd 	:= Space( TamSx3("B1_COD")[1] )
Local aProdutos	:= {{"",""}}
Local nTpSel 		:= 1   
Local lProssegue	:= .T.
Local aRet			:= {}  
Local lInterrogacao := .F.
Local nI		:= 0
Local nPagina	:= 0 //Paginas
Local cLastProd := "" //Ultimo Produto
Local lFim		:= .F. //Final de Arquivo
Local aTmp		:= {}
Local nTotReg	:= 0
Local nSize		:= 0
Local cBuffer	:= ""
Local cLinha	:= ""
Local cSerieEcf	:= ""
Local aAreaL2	:= {}
Local lGeraE2	:= .F.

Default lPOS		:= .F.
Default nHandle		:= 0
Default cWSServer	:= ""
Default lSelEst		:= .T. 
Default dDataIni	:= dDataBase 
Default dDataFim	:= dDataBase
Default lIncManual	:= .F.
Default lReducao	:= .F.

nPagina	:= Val(GetPvProfString("PAF-ECF","Registros_LstEstoque"	,"2900", GetClientDir()+"SIGALOJA.INI")) //Paginas
nTotReg	:= Val(GetPvProfString("PAF-ECF","Registros_TotLstEstoque"	,"5000", GetClientDir()+"SIGALOJA.INI"))

If nModulo == 12 .Or. lPOS
	cTabela := "SB1"
Else
	cTabela := "SBI"		
EndIf

If lSelEst
	oDlg := MSDIALOG():Create()
		oDlg:cName := "oDlg"
		oDlg:cCaption := "Estoque"
		oDlg:nLeft := 0
		oDlg:nTop := 0
		oDlg:nWidth := 700
		oDlg:nHeight := 530
		oDlg:lShowHint := .F.
		oDlg:lCentered := .T.
		
		oGpTela := TGROUP():Create(oDlg)
		oGpTela:cName := "oGpTela"
		oGpTela:cCaption := ""
		oGpTela:nLeft := 2
		oGpTela:nTop := 2
		oGpTela:nWidth := 690
		oGpTela:nHeight := 450
		oGpTela:lShowHint := .F.
		oGpTela:lReadOnly := .F.
		oGpTela:Align := 0
		oGpTela:lVisibleControl := .T.
		
		oGpTipo := TGROUP():Create(oDlg)
		oGpTipo:cName := "oGpTipo"
		oGpTipo:cCaption := "Tipo de Seleção"
		oGpTipo:nLeft := 9
		oGpTipo:nTop := 16
		oGpTipo:nWidth := 115
		oGpTipo:nHeight := 90
		oGpTipo:lShowHint := .F.
		oGpTipo:lReadOnly := .F.
		oGpTipo:Align := 0
		oGpTipo:lVisibleControl := .T.
		
		oRbTpSel := TRADMENU():Create(oDlg)
		oRbTpSel:cName := "oRbTpSel"
		oRbTpSel:nLeft := 18
		oRbTpSel:nTop := 40
		oRbTpSel:nWidth := 100
		oRbTpSel:nHeight := 100
		oRbTpSel:lShowHint := .F.
		oRbTpSel:Align := 0
		oRbTpSel:cVariable := "nTpSel"
		oRbTpSel:bSetGet := {|u| If(PCount()>0,nTpSel:=u,nTpSel) }
		oRbTpSel:lVisibleControl := .T.
		oRbTpSel:aItems  := {"Estoque Total","Estoque Parcial"} //"Estoque Total","Estoque Parcial"
		oRbTpSel:nOption := nTpSel
		oRbTpSel:bChange := {|| STBFMVlProd(nTpSel,@oCodProd,@cCodProd,@oProdutos)}
		
		oSayProd:= TSAY():Create(oDlg)
		oSayProd:cName := "oSayProd"
		oSayProd:cCaption := "Produto:" //"Produto: "
		oSayProd:nLeft := 150
		oSayProd:nTop := 20
		oSayProd:nWidth := 100
		oSayProd:nHeight := 16
		oSayProd:lShowHint := .F.
		oSayProd:lReadOnly := .F.
		oSayProd:Align := 0
		oSayProd:lVisibleControl := .T.
		oSayProd:lWordWrap := .F.
		oSayProd:lTransparent := .F.
		
		oCodProd:= TGET():Create(oDlg)
		oCodProd:cName := "oCodProd"
		oCodProd:nLeft := 195
		oCodProd:nTop := 18
		oCodProd:nWidth := 200
		oCodProd:nHeight := 20
		oCodProd:lShowHint := .F.
		oCodProd:Align := 0
		oCodProd:cVariable := "cCodProd"
		oCodProd:bSetGet := {|u| If(PCount()>0,cCodProd:=u,cCodProd) }
		oCodProd:lVisibleControl := .T.
		oCodProd:lPassword := .F.
		oCodProd:Picture := "@!"
		oCodProd:lHasButton := .F.
		oCodProd:cF3:= cTabela
		oCodProd:bWhen	 := {|| nTpSel == 2 }
		
		oBtAdd	:= TBtnBmp2():New( 18,400, 30, 20, "DOWN"  , /*<cResName2>*/, /*<cBmpFile1>*/, /*<cBmpFile2>*/, {|| STBFMAdd(cTabela,@oProdutos,@aProdutos,@cCodProd,@oCodProd) } , oDlg, "Adicionar" /*"Adicionar" <cMsg>*/,{ ||If(nTpSel==2,.T.,.F.) }, /*<.adjust.>*/, /*<.lUpdate.>*/ ) //"Mover para cima"
		oBtRemov:= TBtnBmp2():New( 18,430, 30, 20, "UP"  , /*<cResName2>*/, /*<cBmpFile1>*/, /*<cBmpFile2>*/, {|| STBFMRemov(@oProdutos,@aProdutos) } , oDlg, "Remover"  /*"Remover" <cMsg>*/, { ||If(nTpSel==2,.T.,.F.) }/*{|| oListVar:nAt > 1 }*/ /*<{uWhen}>*/, /*<.adjust.>*/, /*<.lUpdate.>*/ ) //"Mover para cima"
		
		oProdutos := TWBrowse():New( 20/*<nRow>*/, 75/*<nCol>*/, 265 /*<nWidth>*/, 200/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, {"Código","Descrição"} ;
					/*{"Código","Descrição"}*/ /*[\{<aHeaders>\}]*/, {70, 180}/*[\{<aColSizes>\}]*/, oDlg/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/,;
					/*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/,;
					 /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ ) //
		oProdutos :SetArray(aProdutos)
		oProdutos :bLine := {|| { aProdutos[oProdutos:nAt,1], aProdutos[oProdutos:nAt,2] } }
		
		oBtnOK:= TButton():Create(oDlg)
		oBtnOK:cName := "oBtnOK"
		oBtnOK:cCaption := "OK" //"OK"
		oBtnOK:nLeft := 450
		oBtnOK:nTop := 460
		oBtnOK:nWidth := 90
		oBtnOK:nHeight := 25
		oBtnOK:lShowHint := .F.
		oBtnOK:lReadOnly := .F.
		oBtnOK:Align := 0
		oBtnOK:bAction := {|| lRet := .T., oDlg:End() }
		
		oBtnCancel:= TButton():Create(oDlg)
		oBtnCancel:cName := "oBtnCancel"
		oBtnCancel:cCaption := "Cancelar" //"Cancelar"
		oBtnCancel:nLeft := 550
		oBtnCancel:nTop := 460
		oBtnCancel:nWidth := 90
		oBtnCancel:nHeight := 25
		oBtnCancel:lShowHint := .F.
		oBtnCancel:lReadOnly := .F.
		oBtnCancel:Align := 0
		oBtnCancel:bAction := {|| lRet := .F., oDlg:End() }
		
		oDlg:lEscClose := .F.
	oDlg:Activate()

Else
	lRet := .T.
EndIF

If lRet	
	
	If Len(aProdutos) > 0 .AND. !Empty(AllTrim(aProdutos[1][1]))
		lEstPerProd	:= .T.
	EndIf
	
	// ****** Executa a consulta no WebService *****
	oWS := WsFrtPafEcf():New()
	
	//Ajusta o caminho do servico
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
		
	// ******* Executa o web service  ************
	If lPOS
		STFMessage("STBFMImpEst1", "RUN",STR0004 + ' LstVendEst ',{||lRet := oWs:LstVendEst(dDataIni, dDataFim, cEmpAnt , cFilAnt , lHomolPaf)}) // "Executando consulta na retaguarda"
		STFShowMessage("STBFMImpEst1")
	Else
		LjMsgRun(STR0004 +  ' LstVendEst ' ,, {||lRet := oWs:LstVendEst(dDataIni, dDataFim, cEmpAnt , cFilAnt , lHomolPaf)}) // "Executando consulta na retaguarda"
	EndIf

	If (lRet == Nil) .OR. (!lRet)
		STFMessage("STBFMImpEst2", "STOP", STR0005 + ":LstVendEst") //"Erro na execução do WebService"
		STFShowMessage("STBFMImpEst2")
		Return .F.
	Else
		aRetEst := aClone(oWs:oWsLstVendEstResult:oWsLstEstInfo)
		
		oWs:RESET()
		oWs := Nil 
		
		If Len(aRetEst) > 0
			If lHomolPaf .And. !aRetEst[1]:lPAFMD5OK 
				lInterrogacao := .T.
			Else
				lInterrogacao := .F.
			EndIf
			
			If aRetEst[1]:lIncManual
				IncManual :=	.T.
			Else
				IncManual :=	.F. 
			EndIf
			
			//Executa a consulta no WebService
			oWS := WsFrtPafEcf():New()
			
			//Ajusta o caminho do servico
			oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"

			cDtEmissao := PadR(DTOS(aRetEst[1]:dEmissao),8)
			cHrEmissao := aRetEst[1]:cHora			
		
			STFMessage("STBFMImpEst3", "RUN", STR0004,{||lRet := oWs:LstInfoPDV(cEmpAnt,cFilAnt, STFGetStat("PDV"))}) // "Executando consulta na retaguarda"
			STFShowMessage("STBFMImpEst3")
								
			If (lRet == Nil) .OR. (!lRet)
				STFMessage("STBFMImpEst4", "STOP", STR0005 + ":LstInfoPDV") //"Erro na execução do WebService"						
				STFShowMessage("STBFMImpEst4")
				Return .F.
			Else
				STBPDVBusca(oWs:oWsLstInfoPDVResult:oWsLstInfoPDV, @aRetPDV)
				(nI := aScan(aRetPDV, { |u| AllTrim(u:cSerPDV) == AllTrim(aRetEst[1]:cSerPDV)}))
			EndIf
		EndIf
	EndIf
	
	//o E2 somente é gerado para o primeiro ECF que mandou a RedZ, os outros não mostra o E2
	If lReducao
		lGeraE2 := .T.
	Else
		lGeraE2 := StbVldE2Paf(lPOS,.F.,"")[1]
	EndIf
	
	If lGeraE2
		
		// ****** Executa a consulta no WebService *****
		oWS := WsFrtPafEcf():New()
		
		//Ajusta o caminho do servico
		oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
		
		If lEstPerProd
			oWs:oWsAProdutos:oWsACodProduto := FRTPAFECF_ARRAYOFCODPROD():NEW()
			
			For nX := 1 to Len(aProdutos)
				oItensProd := FRTPAFECF_CODPROD():NEW()
				oItensProd:cxProduto := aProdutos[nX][1]
				
				Aadd( aItens , oItensProd )
			Next nX
			
			oWs:oWsAProdutos:oWsACodProduto:oWSCODPROD := AClone(aItens)
		Else
			oWs:oWsAProdutos:oWsACodProduto := NIL
		EndIf
			
		
		CursorWait()
		//Executa a Paginação do WebService
	
		Do While !lFim
		
			// ******* Executa o web service  ************
			If lPos
				STFMessage("STBFMImpEst5", "RUN", STR0004 + " LstEstoque - " + cLastProd,{||lRet :=;
				 				oWs:LstEstoque(cEmpAnt , cFilAnt , /*aProdutos*/ , lHomolPaf, !lSelEst, nPagina, cLastProd )}) // "Executando consulta na retaguarda"
				STFShowMessage("STBFMImpEst5")
			Else
				LjMsgRun(STR0004 + " LstEstoque - " + cLastProd,, {||lRet := ;
								oWs:LstEstoque(cEmpAnt , cFilAnt , /*aProdutos*/ , lHomolPaf, !lSelEst, nPagina, cLastProd )}) // "Executando consulta na retaguarda"
			EndIf
			
			If (lRet == Nil) .OR. (!lRet)
				STFMessage("STBFMImpEst6", "STOP", STR0005 + ":LstEstoque") //"Erro na execução do WebService"
				STFShowMessage("STBFMImpEst6")
	
				lFim := .T.
				lRet := .F.
				Loop
			Else
				aTmp := aClone(oWs:oWsLstEstoqueResult:oWsEstList)
				aEval(aTmp, { |e| nX := nX + 1, IIF(nTotReg == 0 .OR. nX <= nTotReg,   aAdd(aRetWS, e), ) }) //Insere os dados do Produto
				If len(aTmp) > 0
				   cLastProd := aTail(aTmp):cCodigo
					lFim := aTail(aTmp):lFimLista .or. (nTotReg > 0 .AND. nX > nTotReg) 
				EndIf
				aTmp := NIL
				oWs:RESET()
			 
				If nPagina == 0
					lFim := .T.
				EndIf			
			EndIf
		EndDo
	
		CursorArrow()
	
		oWs:RESET()
		oWs := Nil
		nX := 0
		If !Len(aRetWs) > 0
			If lPos
				STFMessage("STBFMImpEst8", "STOPPOPUP", STR0006) //"Nenhum produto encontrado."
				STFShowMessage("STBFMImpEst8")
			Else
				MsgStop(STR0006)
			EndIf
			lRet := .F.
		EndIf
	Else
		lRet := .T.
    EndIf
                     
	If lRet
		If nHandle > 0
			If nI == 0
				STBDadosEcf(lPOS)
				STBGetInfEcf("24",@cMFAdic)
				STBGetInfEcf("25",@cTipoEcf)
				STBGetInfEcf("26",@cMarcaEcf)
				STBGetInfEcf("27",@cModelEcf)
				
				If lPos
					cNumFabEcf := STFGetStat("SERPDV")
				Else					
					cNumFabEcf := LjGetStation("SERPDV")				
				EndIf
			Else
				cMFAdic :=  STBGetPDVInfo("24", aRetPDV[nI]:cECFInfo )
				cTipoEcf := STBGetPDVInfo("25", aRetPDV[nI]:cECFInfo )
				cModelEcf := STBGetPDVInfo("27", aRetPDV[nI]:cECFInfo )
				cMarcaEcf := aRetPDV[nI]:cImpFisc
				cNumFabEcf := aRetEst[1]:cSerPDV
			EndIf
			
			nX := At(" ",cMarcaEcf)
			cMarcaEcf := SubStr(cMarcaEcf,1,nX-1)			
			cRazaoSoc := PADR( SM0->M0_NOMECOM, 50 ) 	// Razao Social
			cSeriePDV := PADR( cNumFabEcf , 20 )		// Numero de Serie

			If lHomolPaf
				For nX := 1 to Len(aRetWs)				
					If aRetWs[nX]:lIncManual 
						cRazaoSoc := StrTran( PADR( SM0->M0_NOMECOM, 50 ), " " ,"?") 	// Razao Social
						lIncManual := aRetWs[nX]:lIncManual 
					EndIf
				Next nX
		   	EndIf
		
			If lInterrogacao
				cModelEcf := StrTran(PADR(cModelEcf,20) ," ","?")
			Else
				cModelEcf := PADR(cModelEcf,20)
			EndIf
			
			If lGeraE2
				For nX := 1 To   Len(aRetWs)
					If aRetWs[nX]:nQtdeAtu <> 0
						cConteudo := "E2"
						cConteudo += PADR( SM0->M0_CGC, 14 ) // CNPJ	
		  
						If !Empty(aRetWs[nX]:cCodBar)					 
							cConteudo += PADR( aRetWs[nX]:cCodBar , 14 )
						Else
							cConteudo += PADR( aRetWs[nX]:cCodigo, 14 )
						EndIf
		
						cConteudo += PADR( aRetWs[nX]:cDescricao , 50 ) 		// Descricao
						
						//Unidade - qdo há alteração no banco este campo deve demonstrar a alteração
						If lHomolPaf
							If !aRetWs[nX]:lIncManual .And. aRetWs[nX]:lPAFMD5OK .And. ;
								StbVldE3Paf(lPos,.F.,@cSeriePDV,@cMFAdic,@cTipoEcf,@cMarcaEcf,@cModelEcf,@cDtEmissao,@cHrEmissao)[1]
								
								cConteudo += PADR( aRetWs[nX]:cUM, 6 )
							Else
								cConteudo += StrTran(PADR( aRetWs[nX]:cUM , 6 ) ," ","?")
							EndIf
							
						ElseIf !lHomolPaf .OR. aRetWs[nX]:lPAFMD5OK 
							cConteudo += PADR( aRetWs[nX]:cUM, 6 )
						Else
							cConteudo += StrTran(PADR( aRetWs[nX]:cUM , 6 ) ," ","?") 	
						EndIf
						
						cConteudo	+= If(aRetWs[nX]:nQtdeAtu < 0,"-","+")	//Mensuração do estoque			
						cQATU	:= StrZero(Abs(aRetWs[nX]:nQtdeAtu), TamSx3("B2_QATU")[1],3) //Colocado o TamSx3 para impedir vir com '***', qdo qtde maior que 9 caracteres 
						cQATU	:= StrTran(StrTran(cQATU,"."),",")
						cConteudo += PadL(Substr(cQATU,Len(cQATU)-9,9), 9, "0") // Quantidade em estoque	
						cConteudo += CHR(13) + CHR(10)
						nTotRecno++ // contador de registros
						FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
					EndIf
				Next nX
			EndIf
				
			If Len(aRetEst) > 0				
				cConteudo := "E3"
				cConteudo += cSeriePDV	//Numero de fabricação do ECF
				cConteudo += PADR( cMFAdic , 1 )	//Letra indicativa de MF adicional
				cConteudo += PADR( cTipoEcf, 7 )	//Tipo de ECF
				cConteudo += PADR( cMarcaEcf, 20 )	//Marca do ECF
				cConteudo += Padr( cModelEcf, 20 )	//Modelo do ECF					
				cConteudo += cDtEmissao // data do estoque
				
				cHrEmissao := StrTran(cHrEmissao,":")
				If !(Len(cHrEmissao) == 6)
					cHrEmissao += "00"
				EndIf
				
				cConteudo += cHrEmissao //Hora do estoque
				cConteudo += CHR(13) + CHR(10)
				FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			EndIf

		EndIf
	EndIf
EndIf
				
Return Nil
				
//--------------------------------------------------------
/*{Protheus.doc}STBFMVlProd
Valid para atualizar o objeto oProdutos.

@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil
@obs     	LjxVlProd
@sample
*/
//--------------------------------------------------------
Static Function STBFMVlProd(nTpSel,oCodProd,cCodProd,oProdutos)
Local lRet := .F.

cCodProd  := Space( TamSx3("B1_COD")[1] )
If nTpSel == 1
	oProdutos:SetFocus()
Else
	oCodProd:SetFocus()
EndIf	

Return lRet

//--------------------------------------------------------
/*{Protheus.doc}STBFMAdd
Adiciona o produto selecionado do objeto oProdutos

@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil
@obs     	LjxDAdd
@sample
*/
//--------------------------------------------------------
Static Function STBFMAdd(cTabela,oProdutos,aProdutos,cCodProd,oCodProd)
Local lRet := .T.
Local nX
Local aProd  	:= aClone(aProdutos) 
Local lVerif 	:= .F.  
Local cPrefixo 	:= SubStr(cTabela,2,2)

If !Empty(Alltrim(cCodProd))

	If lRet .AND. Len( aProd )== 1 .AND. Empty(aProd[1][1])
		aProd	:=	{}
	EndIf

	If lRet 
		(cTabela)->( DbSetOrder(1) )
		If (cTabela)->( DbSeek(xFilial(cTabela)+cCodProd) )
	
			lVerif :=  Ascan( aProd , {|x| x[1]== cCodProd} ) > 0 		
			If !lVerif
				Aadd( aProd, { cCodProd, (cTabela)->(&(cPrefixo + "_DESC")) } )
			Else
				STFMessage("STBFMAdd", "POPUP",STR0007)  //"Produto já adicionado"
				STFShowMessage("STBFMAdd")
			EndIf
			aProdutos:=aClone(aProd)
			oProdutos:SetArray(aProdutos)
			oProdutos:bLine := {|| { aProdutos[oProdutos:nAt,1], aProdutos[oProdutos:nAt,2] } }	
			oProdutos:Refresh() 
		
			cCodProd := space(TamSx3("B1_COD")[1])
		   	oCodProd:Refresh()	   
		Else
			STFMessage("STBFMAdd", "POPUP",STR0008)  //Produto não encontrado"
			STFShowMessage("STBFMAdd")
		EndIf
	EndIf
Else
	STFMessage("STBFMAdd", "POPUP",STR0009) //"Informe um produto."
	STFShowMessage("STBFMAdd")
	cCodProd := Space(TamSx3("B1_COD")[1])
   	oCodProd:Refresh()	  
Endif

Return lRet

//--------------------------------------------------------
/*{Protheus.doc}STBFMRemov
Remove o produto selecionado do objeto oProdutos

@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	Nil
@obs     	LjxDRemov
@sample
*/
//--------------------------------------------------------
Static Function STBFMRemov(oProdutos,aProdutos)
Local lRet := .T.
Local aProd := aClone(aProdutos)

If Len( aProd )== 1 .AND. Empty(aProd[oProdutos:nAt,1])
	 lRet := .F.
Endif 

If lRet
	aDel(aProd,oProdutos:nAt)
	aProdutos := {}

	ASize(aProd, Len(aProd)-1)	
	If Len( aProd ) == 0
		aProdutos := { {"",""} }
	Else
		aProdutos := aClone(aProd)	
	Endif
	
	oProdutos :SetArray(aProdutos)
	oProdutos :bLine := {|| { aProdutos[oProdutos:nAt,1], aProdutos[oProdutos:nAt,2] } }	
	oProdutos :Refresh()
EndIf

Return lRet 

//--------------------------------------------------------
/*/{Protheus.doc}STBFMMeiPgto
Realiza a impressao de um relatorio gerencial onde passa a
ser Movimento por ECF para o PAF-ECF.
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil
@obs     	LjxMeiPgto
@sample
/*/
//--------------------------------------------------------
FUNCTION STBFMMeiPgto( 	dDataIni, dDataFim, lPOS, 		cPDV, ;
						cWSServer, lIncManual, nHandle, lReducao,;
						lAllPDV )

Local aArea		:= GetArea()			// Armazena o Status da tabela atual
Local oWs			:= WsFrtPafEcf():New() 
Local cConteudo	:= ""
Local nPos			:= 0
Local nRet			:= 0  
Local nX			:= 0 
Local nY			:= 0
Local nI			:= 0
Local nTamDesc	:= 15
Local nTotalDia	:= 0
Local nPosTipDoc	:= 0
Local nPosFormaPgto:= 0
Local nPosData	:= 0
Local aTextoImp	:= {}  //Array de 4 Posições que trara : Data , Forma Pagto , Tipo Doc , Valor
Local cData		:= DtoC(dDataBase)
Local cPictVal	:= "@E 9,999,999.99"
Local aTotais		:= {{},{}}
Local aPrinter	:= {}
Local aPDV			:= {""}
Local cSimbMoeda	:= ""   
Local cTipoDoc	:= ""
Local cForma		:= ""
Local aAuxForma	:=	{}
Local aDatVendas	:= {}

Default cPDV		:= ""
Default lIncManual:= .F. 
Default cWSServer	:= "" 
Default nHandle	:= 0  
Default lReducao	:= .f.

If !lAllPDV
	If lPOS
		cSimbMoeda	:= SuperGetMV( "MV_SIMB" + Str( STBGetCurrency(),1 ) )
	
		aPrinter := STFFireEvent( ProcName(0) , "STGetPDV" , aPDV )		
		If ValType(aPrinter) <> "A" .OR. Len(aPrinter) == 0 .OR. aPrinter[1] <> 0 .OR. Len(aPDV) < 1     
			STFMessage("STBFMGerFile1", "STOP", STR0067)	//"Erro ao pegar o número do PDV após a impressão do pedido. Verifique o ECF."
			STFShowMessage("STBFMGerFile1")
		Else
			cPDV := aPDV[1]
		EndIf
		
		cWSServer	:= AllTrim(STFGetStat("WSSRV")) 
	Else 
		cWSServer	:= AllTrim(LjGetStation("WSSRV"))
		cSimbMoeda:= SuperGetMV("MV_SIMB1")
		cPDV := Space(TamSX3("L1_PDV")[1])   // Armazena o numero do PDV
		If IFPegPDV(nHdlECF, @cPDV) <> 0 
			STFMessage("STBFMMeiPgto1", "STOP",STR0010)//"Erro ao conectar com a Impressora Fiscal."
			STFShowMessage( "STBFMMeiPgto1")
			Return .F.
		EndIf
	EndIf 
EndIf

oWs:_URL	:= "http://" + cWSServer + "/FRTPAFECF.apw"

aDatVendas := STBPerVendas(dDataIni, dDataFim)
For nI := 1 to Len(aDatVendas)	

	//³Executa o web service³
	If lPOS
		STFMessage("STBFMMeiPgto2", "RUN", STR0004 + "-> Metodo LstMePagto",{||lRet := oWs:LstMePagto(aDatVendas[nI][1],aDatVendas[nI][2],cPDV,;
												cEmpAnt,cFilAnt,lHomolPaf, .T.)}) //"Executando consulta na retaguarda"
		STFShowMessage("STBFMMeiPgto2")
	Else
		LjMsgRun( STR0004 + "-> Metodo LstMePagto"  ,, { || lRet := oWs:LstMePagto(aDatVendas[nI][1],aDatVendas[nI][2],cPDV,;
												cEmpAnt,cFilAnt,lHomolPaf, .T.) } )
	EndIf
	
	//Segundo o Ato Cotepe deve estar agrupado por : Dia + Forma de Pagto(Dinheiro, Cheque, CC, CD, etc) + Tipo De doc( CF, NF, CNF, etc)
	For nX := 1 to Len(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList) 
	
		If oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:lIncManual 
			lIncManual := .T.
		EndIf 
		
		For nY := 1 to Len(oWs:OWSLSTMEPAGTORESULT:OWSMEIPGTLIST[nX]:OWSDADOSPAG:OWSPAGLIST)
			If Len(aTextoImp) > 0
				nPosData := aScan(aTextoImp,{ |x| AllTrim(x[1]) == AllTrim(DtoC(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:dEmissao)) })
			EndIf
									
			If nPosData == 0
									
				cTipoDoc := space(1)
						    
	    		If AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cTipoDoc) == "Nota Fiscal"
					cTipoDoc := "3"
				ElseIf AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cTipoDoc) == "Cupom Fiscal"
					cTipoDoc := "1"
				ElseIf AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cTipoDoc) == "Documento Não Fiscal"
					cTipoDoc := "2"
				EndIf
					
				AAdd( aTextoImp , {	AllTrim(DtoC(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:dEmissao))								,;
										AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cDescTpPag)	,;
										AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cTipoDoc) 		,;
										oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:nValor				   ,;
										cTipoDoc,;
										oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:LPAFMD5OK	} )
			Else
				cData	:= AllTrim(DtoC(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:dEmissao))
				cForma	:= AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cDescTpPag)
				cTipoDoc :=  AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cTipoDoc)
				nPosData := aScan(aTextoImp,{ |x| 	AllTrim(x[1]) == cData .and. AllTrim(x[2]) == cForma .AND. AllTrim(x[3]) == cTipoDoc })
					
				If nPosData > 0
			
					aTextoImp[nPosData][4] += oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:nValor   
					aTextoImp[nPosData][6] := aTextoImp[nPosData][6] .AND. ;
					 							oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:LPAFMD5OK
					
				Else//If (nPosFormaPgto = 0) .OR. (nPosTipDoc = 0)
					cTipoDoc := space(1)
		    		If AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cTipoDoc) == "Nota Fiscal"
						cTipoDoc := "3"
					ElseIf AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cTipoDoc) == "Cupom Fiscal"
						cTipoDoc := "1"
					ElseIf AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cTipoDoc) == "Documento Não Fiscal"
						cTipoDoc := "2"
					EndIf
			
					AAdd( aTextoImp , {	AllTrim(DtoC(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:dEmissao))							,;
											AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cDescTpPag)	,;
											AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cTipoDoc) 		,;
											oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:nValor					,;
											cTipoDoc,;
											oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:LPAFMD5OK} )							
				EndIf						
			EndIf
			
			// Totaliza formas de pagamento
			nPos := aScan(aTotais[1],AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cDescTpPag))
			If nPos == 0
				AAdd(aTotais[1],AllTrim(oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:cDescTpPag))
				AAdd(aTotais[2],oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:nValor)
			Else
				aTotais[2][nPos] += oWs:oWsLstMePagtoRESULT:oWsMeiPgtList[nX]:oWsDadosPag:oWsPagList[nY]:nValor
			EndIf	
		Next nY						
	Next nX
	
	oWs:Reset()
Next nI

//Realiza a gravação do arquivo
If nHandle > 0
	For nX := 1 to Len(aTextoImp)
	    cConteudo := "A2" //Tipo de Registro 02 - 01/02 X
	    cConteudo += DtoS(CtoD(aTextoImp[nX][1]))    //Data 08 - 03/10 YYYYMMDD 
	    If (!lReducao	.AND. lHomolPAF) .AND.  !aTextoImp[nX][6]
	    	cConteudo += StrTran(PadR(aTextoImp[nX][2],25), " " , "?")
	    Else
	    	cConteudo += PadR(aTextoImp[nX][2],25)   //Meio de Pagamento 25 - 11/35 X
	    EndIf
	    cConteudo += aTextoImp[nX][5] //Codigo do Tipo de documento 01 - 36/36 X
	    cConteudo += StrTran(StrZero(aTextoImp[nX][4],13,2),".") + CHR(13) + CHR(10) //Valor 12 - 37/48 N + CRLF
	    
	    FWRITE( nHandle, cConteudo, LEN( cConteudo ) )	
    Next
EndIf

oWs := FreeObj( oWs )
RestArea( aArea )

Return .T.


//--------------------------------------------------------
/*/{Protheus.doc}STBFMMenAbrECF
Abre comunicao com a impressora qdo o menu fiscal for
executado pelo menu do protheus.
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	.T. se conseguiu reposicionar.
@obs       	LjxMenAbrECF
@sample
/*/
//--------------------------------------------------------
Static Function STBFMMenAbrECF(cPortaMenu, lPOS)

Local nRet		:= 0				
Local cImpMenu	:= ""
Local lRetPrint	:= .T.
Local lRet		:= .T.
Local aRetPrint	:= {}      

Default lPos := .F.

If Empty(cEstacao)
	Help(" ",1,"NOESTACAO")
	cEstacao := "001"
EndIf
DbSelectArea("SLG")
If !DbSeek(xFilial("SLG")+cEstacao)
	Help(" ",1,"NOESTACAO")
	lRet := .F.
EndIf

If lRet 

	If lPos
		cImpMenu	:= STFGetStation("IMPFISC")
		cPortaMenu	:= STFGetStation("PORTIF")
		
		//Abertura da Impressora Fiscal 
		aRetPrint := STFFireEvent( ProcName(0), "STOpenCom", {cImpMenu,cPortaMenu,.T. } )   		
				
		If Len(aRetPrint) == 0 .OR. aRetPrint[1] <> 0 
			
			STFMessage("STBFMMenAbrECF1", "STOP", STR0010 + AllTrim(cImpMenu) + STR0018 +cPortaMenu+".") //"Erro ao conectar com a Impressora Fiscal "#" na porta " 
			STFShowMessage("STBFMMenAbrECF1")		
			If !lHomolPaf
				lRet := .F.
			EndIf
		
		EndIf
		
		If lRet
			lRetPrint := STBOpenECF()
			If !lRetPrint
				If lHomolPaf //no Ato Cotepe 01.13 deve permitir acesso ao sistema mesmo sem comunicação com o ECF
					STFMessage("STBFMMenAbrECF2", "STOP", STR0019) //"Sem comunicação com o ECF! Vendas não estão acessíveis."
					STFShowMessage("STBFMMenAbrECF2")
				Else
					// "Não consegui abrir o ECF. É possível que esteja desligado. Erro: " ###, "Atenção"
					//"Sem comunicação com o ECF! Vendas não estão acessíveis."
					STFMessage("STBFMMenAbrECF6", "STOP", STR0020)   //"Não foi possivel abrir o ECF."
					STFShowMessage("STBFMMenAbrECF6")    

					If Len(aRetPrint) > 0 .AND. aRetPrint[1] >= 0
						STFFireEvent( ProcName(0), "STCloseCom", {cPortaMenu } )
					EndIf
					lRet := .F.
				EndIf
			EndIf
		EndIf   
	Else  
		cImpMenu	:= LjGetStation("IMPFISC") 
		cPortaMenu	:= LjGetStation("PORTIF") 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abertura da Impressora Fiscal ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nHdlECF := IFAbrir(cImpMenu, cPortaMenu)
		If nHdlECF == -1
			// "Erro ao conectar com a Impressora Fiscal " ### " na porta ", "Atenção"
			STFMessage("STBFMMenAbrECF3", "STOP", STR0010 + AllTrim(cImpMenu) + STR0018 +cPortaMenu+".")  //"Erro ao conectar com a Impressora Fiscal " #" na porta "
			STFShowMessage("STBFMMenAbrECF3")

			//MsgStop("Erro ao conectar com a Impressora Fiscal " + AllTrim(cImpMenu) + " na porta " +cPortaMenu+".", "Atenção") 
			If !lHomolPaf
				lRet := .F.
			EndIf
		EndIf
		
		If lRet
			nRet := IFAbrECF(nHdlECF)
			
			If nRet <> 0
				If lHomolPaf //no Ato Cotepe 01.13 deve permitir acesso ao sistema mesmo sem comunicação com o ECF
					STFMessage("STBFMMenAbrECF4", "STOPPOPUP", STR0019) //"Sem comunicação com o ECF! Vendas não estão acessíveis."
			   		STFShowMessage("STBFMMenAbrECF4")
				Else
					// "Não consegui abrir o ECF. É possível que esteja desligado. Erro: " ###, "Atenção"
					STFMessage("STBFMMenAbrECF5", "STOP", STR0020) //"Não foi possivel abrir o ECF."
			   		STFShowMessage("STBFMMenAbrECF5")
			
					If nHdlECF >= 0
						IFFechar( nHdlECF, cPortaMenu )
					EndIf
			
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

Return lRet

//--------------------------------------------------------
/*/{Protheus.doc}STBFMGerPath
Realiza o retorno do caminho onde serão gerados os arquivos
para o PAF-ECF.
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Logico
@obs     	LjxGerPath
@sample
/*/
//--------------------------------------------------------
FUNCTION STBFMGerPath( cPath )

Local lRetValue := .T.

DEFAULT cPath := ""        	// Define o Caminho onde serao gravados os arquivos do PAF-ECF

// Monta o path do arquivo de acordo com o SIGALOJA.INI
cPath := GetPvProfString("paf-ecf", "patharquivo", "C:\TOTVS PAF-ECF", GetClientDir() + "SIGALOJA.INI") 
cPath := AllTrim(cPath)  

If cPath == ""
	lRetValue := .F. 
Else
    If SubStr(cPath, Len(cPath), 1) <> "\"
    	cPath += "\"
    EndIf 

	//Cria pasta para salvar arquivos Paf-Ecf
    If !ExistDir(cPath)
    	lRetValue := (MakeDir(cPath) == 0)
    EndIf
EndIf

Return lRetValue 


//--------------------------------------------------------
/*/{Protheus.doc}STBFMSignPaf
Rotina de geracao de chave RSA sobre o MD5 do conteudo do
arquivo passado via parametro. 
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Logico
@obs     	LjxDSignPaf
@sample
/*/
//--------------------------------------------------------
Static Function STBFMSignPaf(cFile, lMensagem, lCreateTXT,lAltera)

Local lRet			:= .T.
Local nHdl			:= 0
Local nTamanho		:= 0
Local cTexto		:= ""
Local cAssinat		:= "EAD"  
Local cErro			:= ""
Local cArqChPri		:= ""
Local cArqChPub		:= ""
Local cAssRSA		:= ""
Local lArqAssinado	:= .F.
Local cMd5File		:= "Md5File"				// Nome do MD5
Local lMd5File		:= FindFunction("Md5File")	// Verifica se usa MD5 novo  
Local lQuebra		:= .F.
Local lGravado		:= .F.
Local cFiles		:= ""

Default cFile := ""
Default lMensagem := .T.
Default lCreateTXT := .f. //Cria TXT com o EAD
Default lAltera	:= .T. //Valida se altera o arquivo

//Realiza o MD5 utilizando o novo metodo do binario
If lMd5File
	cTexto := chr(16) + &cMd5File.(cFile,1) + Space(111)
	lQuebra	:= .F.
EndIf

nHdl := FOpen(Upper(cFile),FO_READWRITE+FO_EXCLUSIVE) //Exclusivo

If nHdl <=0  
	STFMessage("STBFMSignPaf1", "STOP", STR0021 + cFile + STR0022)  //"Problemas ao tentar abrir o arquivo "  # " para gravação."
	STFShowMessage("STBFMSignPaf1")
	lRet := .F.
EndIf

If lRet
	//Calcula o tamanho a ser lido             
	nTamanho := FSeek(nHdl,0,FS_END) 
	
	If !(lMd5File)
		//Retorna ao comeco do arquivo
		FSeek(nHdl,0,FS_SET) 
		
		cTexto := FReadStr(nHdl,nTamanho)
	    
		If Len(cTexto) > 2
			If Right(cTexto, 2) <> CRLF
				lQuebra	:= .T.
			EndIf 
		EndIf
		If At(Chr(10)+cAssinat,cTexto) > 0
	  		lRet := .F.
			STFMessage("STBFMSignPaf2", "STOPPOPUP", STR0023 + " " + cFile) //"Arquivo já assinado!"
			STFShowMessage("STBFMSignPaf2")
			lArqAssinado := .T.
		EndIf 
		
		cTexto := chr(16) + MD5(cTexto,1) + Space(111)
	EndIf
EndIf 


If lRet
	lRet := STBGrChPubRSA(@cArqChPri,@cArqChPub)
EndIf

If lRet
	cAssRSA	:= PrivSignRSA(cArqChPri,cTexto,1,"",@cErro,3)
Else
	If !(lArqAssinado)
		STFMessage("STBFMSignPaf3", "STOPPOPUP", STR0024 + cFile) //"Problemas na geração da chave RSA para assinatura do arquivo "
		STFShowMessage("STBFMSignPaf3")
	EndIf
	lRet := .F.
EndIf 

//O arquivo sempre deve ser apagado
If !Empty(cArqChPri) .AND. File(cArqChPri)
	FErase(cArqChPri)
EndIf

If lRet .AND. PrivVeryRSA(cArqChPub,cTexto,1,cAssRSA,"",3)
	cAssinat := IIF(lQuebra , CRLF, "") + cAssinat + STBAsc2Hex(cAssRSA)
	
	If !(Upper(Substr(cFile,At('.',cFile)+1,Len(cFile))) $ "MF|BIN|MFD") //Os arquivos citados não podem ter a assinatura - Homologacao PAF 2015 - Julio
		FWRITE( nHdl, cAssinat, LEN(cAssinat) )
	EndIf
	
	lGravado := .T.
	lRet := .T.
Else
	If !(lArqAssinado)
		STFMessage("STBFMSignPaf4", "STOPPOPUP", STR0025 + cFile) //"Problema na geração da assinatura EAD do arquivo "
		STFShowMessage("STBFMSignPaf4")
	EndIf
EndIf

If nHdl > 0 
	FClose(nHdl)
EndIf

If lRet
	cFiles := cFile
	If lGravado .AND. lCreateTXT
		nTamanho := At( ".", cFile)
		If nTamanho > 0
			cFile :=  Left(cFile, nTamanho) + "TXT"
		EndIf
		If File(cFile)
			fErase(cFile)
		EndIf
		nHdl := 0
		
		nHdl := FCREATE( cFile, FC_NORMAL )	 		
		
		If nHdl > 0
			If lQuebra
				cAssinat := Substr(cAssinat, 2, Len(cAssinat)-1)
			EndIf
			
			FWRITE( nHdl, cAssinat, LEN(cAssinat) )
			FClose(nHdl)
		    cFiles += "," + cFile
		EndIf
		
	EndIf
	
	If lMensagem 
		STFMessage("STBFMSignPaf4", "POPUP", STR0237 + cFiles) //"Arquivo(s) gerado(s) com sucesso: "
		STFShowMessage("STBFMSignPaf4")
	Else 
		Sleep(3000) //Para mostrar a mensagem
	EndIf
EndIf

Return lRet

//--------------------------------------------------------
/*{Protheus.doc}STBGrChPubRSA
Gera a chave publica e privada para assinatura digital.
@author  	Varejo
@version 	P11.8
@since   	24/07/2013
@return  	Logico
@obs     	GrChPubRSA - LOJXFUND.PRW
@sample
/*/
//--------------------------------------------------------
Static Function STBGrChPubRSA(cChPriv,cChPubl)

Local cTxtCh 	:= ""			// Conteudo do arquivo
Local nHandle	:= 0			// Handler para manipulacao do arquivo
Local lRet		:= .T.			// Retorno da rotina
Local cXml		:= "TotvsSA.xml"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³########################### I M P O R T A N T E ############################³
//³As chaves publica e privada de 1024 bits foram geradas utilizando o OpenSSL.³
//³As duas chaves devem sempre ser geradas em conjunto.                        ³
//³Comandos para geracao das chaves no OpenSSL:                                ³
//³                                                                            ³
//³1) Chave privada (1024 bits):                                               ³
//³openssl genrsa -out chvpriv.pem 1024                                        ³
//³                                                                            ³
//³2) Chave publica:                                                           ³
//³openssl rsa -in chvpriv.pem -pubout -out chvpubl.pem                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para a chave publica, o nome pode ser fixo.                                ³
//³Para a chave privada, o arquivo recebera um nome aleatorio e sera apagado  ³
//³em seguida, por seguranca. A rotina PrivSignRSA exige um arquivo fisico com³
//³a chave privada RSA.                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cChPubl := "ljpafpub.pem"
cChPriv	:= GetNextAlias()+".dbf"

//Chave privada
cTxtCh := "-----BEGIN RSA PRIVATE KEY-----"+CHR(10)
cTxtCh += "MIICXQIBAAKBgQDBRrRlwN41DhPma3uQx6XGhIKGgoMQop3yg3760q0jOoUcPJzS"+CHR(10)
cTxtCh += "Yb6Ab7MZewBuXec1jHIX6TakTiUQDDy/SLZ4RtNfa7utYTd8rvRWOxF4oYlUOoZd"+CHR(10)
cTxtCh += "gFwEJ8lWDk76qLxLtsir4aqQQ6Q6xYGc3qkiGwrfGZTrVBlKv8aKCUdJewIDAQAB"+CHR(10)
cTxtCh += "AoGAEn8xxIswuOMgBG1E5hY1R0pnM3hKEs19UDhFbru61iRDmPA0Ee5IzQHjogyj"+CHR(10)
cTxtCh += "fex+tCE8yg0HrbHM2jxRk/zheXZX3uR3LyzoavWk9rnp8/1UcGbR0EvJ1BSAFRYn"+CHR(10)
cTxtCh += "eYW+l63HciCpwfRq8VtMcmiw21287HXpgPq+CVVivLwYyAECQQD+aIYZkV1qMCMD"+CHR(10)
cTxtCh += "aRcosX8O3Gekj/0AyvyT8fCHXZ8mxWABJxNAvVlFAJQHMsw5twh23/XrRKKsVm/m"+CHR(10)
cTxtCh += "WD9FsFUjAkEAwnxEkpIAH9yUhlKUA/rWAqhyAPlaEMkyv201mV5uj1j8LyLn+JrS"+CHR(10)
cTxtCh += "f2tAnHA29xkeRSKoaX+tDa3KYhS8cbtbyQJATpPWJ3uAkNXBWsJQxt7b0ak90dQv"+CHR(10)
cTxtCh += "XtlTXhayJf1CtOTtnC2Hgs15Dxj4n6iO75ya3qyZ9krCu9wOv+St1kZ6ZQJBAJ8q"+CHR(10)
cTxtCh += "WmhlympI+NixTmevamREfQClEXu5Xanic8Iv0WXJmqHs/FGuS2VyXi9peuJhES/d"+CHR(10)
cTxtCh += "fFzS28rdF0uL0ul1P1kCQQDL5ChSsIcmhirHeAJtcp0Ylz6NXDyD3uOsaTlZee2d"+CHR(10)
cTxtCh += "fAgvlAHKFQY0B2gBZhpLFTTmvuKI6+xb5DTzifLchwsg"+CHR(10)
cTxtCh += "-----END RSA PRIVATE KEY-----"+CHR(10)

//Cria o arquivo
If ( nHandle := FCREATE( cChPriv, FC_NORMAL+FC_HIDDEN ) ) > 0 
	FWRITE( nHandle, cTxtCh, LEN( cTxtCh ) )
	FClose(nHandle)
Else
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se ja existe a chave publica. Se nao existir, esta sera gerada.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File(cChPubl)

	nHandle:= 0

	cTxtCh := "-----BEGIN PUBLIC KEY-----"+CHR(10)
	cTxtCh += "MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDBRrRlwN41DhPma3uQx6XGhIKG"+CHR(10)
	cTxtCh += "goMQop3yg3760q0jOoUcPJzSYb6Ab7MZewBuXec1jHIX6TakTiUQDDy/SLZ4RtNf"+CHR(10)
	cTxtCh += "a7utYTd8rvRWOxF4oYlUOoZdgFwEJ8lWDk76qLxLtsir4aqQQ6Q6xYGc3qkiGwrf"+CHR(10)
	cTxtCh += "GZTrVBlKv8aKCUdJewIDAQAB"+CHR(10)
	cTxtCh += "-----END PUBLIC KEY-----"+CHR(10)
	
	If  ( nHandle := FCREATE( cChPubl, FC_NORMAL ) ) > 0 
		FWRITE( nHandle, cTxtCh, LEN( cTxtCh ) )
		FClose(nHandle)	
	Else
		lRet := .F.
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria o arquivo xml com informacoes da empresa, conforme o³
//³ATO COTEPE/ICMS Nº 9, DE 19 DE MARÇO DE 2009             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File(cXml)

	nHandle := 0

	cTxtCh 	:= '<?xml version="1.0"?>'+CRLF
	cTxtCh 	+= '<empresa_desenvolvedora>'+CRLF
	cTxtCh 	+= '<nome>TOTVSSA</nome>'+CRLF
	cTxtCh 	+= '<chave>'+CRLF		
	cTxtCh 	+= '<modulo>C146B465C0DE350E13E66B7B90C7A5C6848286828310A29DF2837EFAD2AD233A851C3C9CD261BE806FB3197B006E5DE7358C7217E936A44E25100C3CBF48B67846D35F6BBBAD61377CAEF4563B1178A189543A865D805C0427C9560E4EFAA8BC4BB6C8ABE1AA9043A43AC5819CDEA9221B0ADF1994EB54194ABFC68A0947497B</modulo>'+CRLF
	cTxtCh 	+= '<expoente_publico>0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010001</expoente_publico>'+CRLF
	cTxtCh 	+= '</chave>'+CRLF
	cTxtCh 	+= '</empresa_desenvolvedora>'

	If  ( nHandle := FCREATE( cXml, FC_NORMAL ) ) > 0 
		FWRITE( nHandle, cTxtCh, LEN( cTxtCh ) )
		FClose(nHandle)	
	Else
		lRet := .F.
	EndIf
		
EndIf

Return lRet


//--------------------------------------------------------
/*{Protheus.doc}STBFMImpTabProd
Realiza a Criação e a Gravação dos dados relacionados ao
tabela de Produtos e servicos para PAF-ECF. 
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Logico
@obs     	LjxImpTabProd
@sample
/*/
//--------------------------------------------------------
Function STBFMImpTabProd(cWSServer, lPOS, nHandle, lIncManual,;
 						lReducao)
Local nTotRecno		:= 0
Local cConteudo		:= ""                            // Variavel Para a Foracao da Linha.
Local cPath    		:= ""                            // Variavel contendo o Caminho para os arquivos do PAF-ECF
Local cFile			:= ""                            // Variavel contendo o Nome do Arquivo que sera gerado
Local cPreco   		:= ""							 // Campo do Preco
Local lRet			:= .T.
Local cRazaoSoc		:= ""
Local nX			:= 0
Local aRetWs		:= {}
Local oWS			:= NIL
Local cLastProd		:= ""	//Ultimo Produto
Local lFim			:= .F.	//Final de Arquivo
Local aTmp			:= {}
Local cSerieEcf		:= ""
Local aAreaL2		:= {}
Local cIndex		:= ""
Local cChave		:= ""
Local nIndex		:= 0
Local nPagina		:= 0
Local nTotReg		:= 0
Local lGeraP2		:= .F.

Default nHandle		:= 0
Default lIncManual	:= .F.
Default lReducao	:= .F.

If !lReducao
	lGeraP2 := StbVldE2Paf(lPOS,.F.,"")[1]
Else
	lGeraP2 := .T.
EndIf

If lGeraP2
	nPagina	:= Val(GetPvProfString("PAF-ECF","Registros_LstProduto"	,"2650", GetClientDir()+"SIGALOJA.INI")) //Paginas
	nTotReg	:= Val(GetPvProfString("PAF-ECF","Registros_TotLstProduto"	,"5000", GetClientDir()+"SIGALOJA.INI"))
	
	/*Executa a consulta no WebService*/
	oWS := WsFrtPafEcf():New()
	
	//Ajusta o caminho do servico
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
	
	/*Executa o web service*/
	CursorWait()
	While !lFim
		STFMessage("STBFMImpTabProd1", "RUN", STR0004,{||lRet := oWs:LstProduto(cEmpAnt , cFilAnt , lHomolPaf, nPagina,;
		 																		cLastProd)})  //"Executando consulta na retaguarda"
		STFShowMessage("STBFMImpTabProd1")
				
		If (lRet == Nil) .OR. !lRet
			STFMessage("STBFMImpTabProd2", "STOP", STR0005 + ":LstProduto") //"Erro na execução do WebService"
			STFShowMessage("STBFMImpTabProd2")
			If !lPOS
				FCLOSE( nHandle )
			EndIf
			lFim := .T.
			lRet := .F.
			Loop
		Else
			aTmp := aClone(oWs:oWsLstProdutoResult:oWsProdList)
			aEval(aTmp, { |e| nX := nX + 1, IIF(nTotReg == 0 .OR. nX <= nTotReg,   aAdd(aRetWS, e), ) }) //Insere os dados do Produto
			If len(aTmp) > 0
			   cLastProd := aTail(aTmp):cCodigo
				lFim := aTail(aTmp):lFimLista .or. (nTotReg > 0 .AND. nX > nTotReg) 
			EndIf
			aTmp := NIL
			//Reseta o Ws
			oWs:RESET()
			
			If nPagina == 0
				lFim := .T.
			EndIf
		EndIf
	End
	
	STFMessage("STBFMImpTabProd6", "STOP", "")  //"Executando consulta na retaguarda"
	STFShowMessage("STBFMImpTabProd6")
	
	CursorArrow()
	oWs:RESET()
	oWs := Nil
	If !Len(aRetWs) > 0
		STFMessage("STBFMImpTabProd3", "STOP", STR0006) //"Nenhum produto encontrado."
		STFShowMessage("STBFMImpTabProd3")
		lRet := .F.
	EndIf
	
	nX := 0
	
	If lRet .AND. lHomolPaf
		For nX := 1 to Len(aRetWs)
			If aRetWs[nX]:lIncManual
				lIncManual := .T.
			EndIf
		Next nX
	EndIf
	
	If lRet
		
		For nX := 1 to Len(aRetWs)
		
			cConteudo := "P2"
			//Trazer Cnpj da Retaguarda
			cConteudo += PADR( SM0->M0_CGC, 14 ) // CNPJ
			
			If Empty(AllTrim(aRetWs[nX]:cCodBar))				
				cConteudo += PADR( aRetWs[nX]:cCodigo , 14 )
			Else
				cConteudo += PADR( aRetWs[nX]:cCodBar , 14 )
			EndIf
				
			cConteudo += PADR( aRetWs[nX]:cDescricao , 50 ) 
			
			If !lHomolPAF .OR. aRetWs[nX]:lPAFMD5OK
				cConteudo += PADR( aRetWs[nX]:cUM , 6 )
			Else 
				cConteudo += StrTran(PADR( aRetWs[nX]:cUM , 6 ) ," " ,"?")
			EndIf
	
			cConteudo += PADR( aRetWs[nX]:cIAT , 1 )
			cConteudo += PADR( aRetWs[nX]:cIPPT , 1 )
	
			// Situacao tributaria
			If lHomolPAF
				//deve mostrar caso seja feita alteração no Banco de Dados - TESTE BLOCO VII
				If aRetWs[nX]:nPIcm > 0
					cSitTrib := AllTrim(aRetWs[nX]:cSitTrib) + AllTrim(cValToChar( aRetWs[nX]:nPICM ))
				Else
					cSitTrib := AllTrim(aRetWs[nX]:cSitTrib) + AllTrim(cValToChar( aRetWs[nX]:nAliqIss ))
				EndIf
			Else
				cSitTrib := STBFMSitTrib(aRetWs[nX]:cCodigo)
			EndIf
			
			cConteudo += PadL( cSitTrib , 1 ) // sit tributaria         
			
			// aliquota
			If SubStr(cSitTrib,1,1) == "T" .OR. SubStr(cSitTrib,1,1) == "S"
				cSitTrib := StrZero(Val(SubStr(cSitTrib,2,5)),5,2)
				cSitTrib := StrTran(cSitTrib,".")
				cSitTrib := StrTran(cSitTrib,",")		
				cConteudo += PadL(cSitTrib, 4 )    	// aliquota
	    	Else        
				cConteudo += "0000"       			// aliquota                
	       EndIf
	
			cPreco := StrZero( aRetWs[nX]:nPreco , 13 , 2 )
			cPreco := StrTran(cPreco,".")
			cPreco := StrTran(cPreco,",")		
			cConteudo += PadR( cPreco, 12 )						
			
			cConteudo += CHR(13) + CHR(10)
			nTotRecno++			
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )			
		Next nX	
	EndIf
EndIf

Return Nil 
                

//--------------------------------------------------------
/*/{Protheus.doc}STBFMDavEmt
Retorna a lista de DAVs emitidos para a data selecionada 
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Logico
@obs        LjxDavEmt
@sample
/*/
//--------------------------------------------------------
Function STBFMDavEmt(dDataIni, 	dDataFim, 	lArqTxt, cFile,;
					lPOS,	cWSServer,  lIncManual, nHandle )

Local cLista	:= ""
Local cECF		:= ""
Local cPictTot	:= "@E 99,999,999.99"  
Local cMarca	:= ""
Local cModelo	:= ""          
Local cModeloAux:= "" 
Local cTipoEcf	:= "ECF-IF" 
Local cCabec	:= "" 
Local cPath		:= ""
Local cConteudo	:= ""
Local cNumSerie	:= "" 
Local cTotalDAV	:= ""      
Local cCOO		:= ""       
Local cCOODAV	:= "" 
Local nTotDAV	:= 0
Local nNumDav	:= 0
Local nVias		:= 1 
Local nX		:= 0         
Local nY		:= 0  
Local oWs 		:= WsFrtPafEcf():New() 
Local lRet		:= .F.    
Local cRet		:= ""
Local nTotItDAV	:= 0
Local nTamL2Qtd	:= TamSX3("L2_QUANT")[2]
Local nTamL2Vlt	:= TamSX3("L2_VRUNIT")[2]
Local lMvLjDAVOS:= SuperGetMv("MV_LJDAVOS",,.F.)
Local lCooDav	:= .F.
Local cRazaoSoc	:= ""
Local aDatVendas	:= {}
Local nI			:= 0
Local aPrinter	:= {}

Default dDataIni	:= dDataBase
Default lIncManual:= .F.   
Default cWSServer	:= ""
Default lIncManual:= .F.
Default nHandle	:= 0

If lPOS
	cECF		:= STFGetStation("IMPFISC")
Else
	cWSServer	:= AllTrim(LjGetStation("WSSRV"))   
	cECF		:= LjGetStation("IMPFISC")	
EndIf

//PAF-ECF: Remove a versão e envia apenas o modelo
nX := At(" ",cECF)            
nY := At("-",cECF) 
cMarca := SubStr(cECF,1,nX-1)
cModelo:= SubStr(cECF,nX+1,nY-nX-2)

If At('[FW]',cModelo) > 0
	cModelo := allTrim(Substr(cModelo,5,Len(cModelo)))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o servidor de WS esta configurado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cWSServer)   
	STFMessage("STBFMDavEmt1", "STOP", STR0027) //"O servidor de Web Services não está configurado nesta estação"
	STFShowMessage("STBFMDavEmt1")
	Return .F.
EndIf

aDatVendas := STBPerVendas(dDataIni, dDataFim)       

For nI := 1 to Len(aDatVendas)

	//Ajusta o caminho do servico
	oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa o web service³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	STFMessage("STBFMDavEmt2", "RUN",STR0004,{||lRet := oWs:LstDavEmit(aDatVendas[nI][1], aDatVendas[nI][2], cEmpAnt, cFilAnt, lHomolPaf)}) //"Executando consulta na retaguarda"
	STFShowMessage("STBFMDavEmt2")
	
	If !lRet
		STFMessage("STBFMDavEmt3", "STOP",STR0027 + GetWSCError()) //"Falha no Web Service: "
		STFShowMessage("STBFMDavEmt3")
		Return .F.
	EndIf
	
	If !lArqTxt
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Prepara o texto a ser impresso³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len(oWs:oWsLstDavEmitResult:oWsDavList)	           
		
			cCOO	  := AllTrim(oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCOO)
			cCOODAV  := SubStr(oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCOODAV,1,6) 
	
			cLista += PADR(oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCodigo,15) + "  "
			cLista += oWs:oWsLstDavEmitResult:oWsDavList[nX]:cTitulo + "  "
			cLista += PADR( If(Empty(cCOODAV),"000000",cCOODAV), 13) 
			cLista += CRLF //PulaLinha
			                                                        		
			cLista += DtoC(oWs:oWsLstDavEmitResult:oWsDavList[nX]:dEmissao) + "  "
			cLista += PADR( AllTrim(Transform(oWs:oWsLstDavEmitResult:oWsDavList[nX]:nValor,cPictTot)), 16)
			cLista += PADR( If(Empty(cCOO),"000000",cCOO), 13) 
			cLista += CRLF //PulaLinha
			
			cLista += CRLF //PulaLinha - Insere uma linha em branco para separar os DAV
		Next nX
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta o cabecalho e imprime, se houver itens. Caso contrario³
		//³notifica o usuario                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cLista)         
			If lMvLjDAVOS
				cCabec	:= PadC(STR0028,40) + CRLF //"D A V - O S   E M I T I D O S"
			Else
				cCabec	:= PadC(STR0029,40) + CRLF //"D A V   E M I T I D O S"
			EndIf
			
			cCabec += " " + CRLF
			cCabec	+= STR0030 + Dtoc(dDataIni) + STR0031 + Dtoc(dDataFim) + CRLF  //"Periodo Solicitado : "#" a "
			cCabec += " " + CRLF
			  
			If lMvLjDAVOS
				cCabec 	+= STR0032		+ CRLF  //"Numero DAV-OS     Titulo       COO RG"
				cCabec 	+= STR0033 	+ CRLF   //"Data DAV-OS        Valor       COO Venda"
			Else
				cCabec 	+= STR0034 		+ CRLF //"Numero DAV        Titulo       COO RG"
				cCabec 	+= STR0035	+ CRLF	 //"Data DAV           Valor       COO Venda" 
			EndIf
			
			lRet := .T.
			If STBImpItMF( "LjxDavEmt" , cCabec+cLista , nVias, lPOS ) <> 0
				STFMessage("STBFMDavEmt4", "STOP",STR0010)   //"Erro ao conectar com a Impressora Fiscal."
				STFShowMessage("STBFMDavEmt4")
				lRet := .F.
			EndIf		
		Else
			STFMessage("STBFMDavEmt5", "OK", STR0036) //"Não foram encontrados registros de DAV para o período solicitado."
			STFShowMessage("STBFMDavEmt5")
		EndIf
	
	Else 
		
		If Len(oWs:oWsLstDavEmitResult:oWsDavList) == 0
			lRet := .F.
		EndIf                                          
		
		If lRet
			
			If nHandle < 0
				STFMessage("STBFMDavEmt6", "STOP",STR0037 + cPath + cFile) //"Erro ao criar arquivo "
				STFShowMessage("STBFMDavEmt6")
				Return .F.
			EndIf
			
			cRazaoSoc := PADR( SM0->M0_NOMECOM, 50 ) // Razao Social
			
			For nX := 1 to Len(oWs:owsLstDavEmitResult:oWsDavList)
				If oWs:oWsLstDavEmitResult:oWsDavList[nX]:lIncManual
					cRazaoSoc := StrTran( PADR( SM0->M0_NOMECOM, 50 ) , " " , "?" ) // Razao Social 
					lIncManual := oWs:oWsLstDavEmitResult:oWsDavList[nX]:lIncManual
				EndIf
			Next nX
		
			//Recupera série do PDV sem conectar com o ECF - "VI  -  Consultas:  funções  do  PAF-ECF  que  não  necessitam  de  informações coletadas diretamente do ECF.". 
			STBDadosEcf(lPOS)
			STBGetInfEcf("SERIE",@cNumSerie)		
			
			//³ REGISTRO TIPO D2 - RELAÇÃO DOS DAV EMITIDOS³	
			For nX := 1 to Len(oWs:oWsLstDavEmitResult:oWsDavList)
				
				nTotDav++              
				cCOO	:= oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCOO
				cCOODAV	:= oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCOODAV
				lCooDav	:= If(Empty(AllTrim(cCOODAV)) .OR. (cCOODAV == "000000   ") .OR. (Val(cCOODAV) == 0), .F., .T.)
	                                     
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Quando possui alteração na DAV, conforme legislação PAF,³
				//³ deverá ser evidenciada.                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lHomolPAF
					If oWs:oWsLstDavEmitResult:oWsDavList[nX]:LPAFMD5OK
						cModeloAux := PADR( If(!lCooDav ," ",cModelo), 20)			// Modelo do ECF			
					ElseIf lCooDav
						cModeloAux := StrTran(PADR(cModelo,20) , " ", "?") // Modelo do ECF quando ocorre modificação nos registros TESTE 103
					ElseIf !oWs:oWsLstDavEmitResult:oWsDavList[nX]:LPAFMD5OK .AND. !lCooDav
						cModeloAux := REPLICATE("?",20)
					Else
						cModeloAux := REPLICATE(" ",20)   // Modelo do ECF quando ocorre modificação nos registros TESTE 103
					EndIf
				Else
					cModeloAux := PADR( cModelo, 20 )
				EndIf	
	
				cTotalDAV := StrZero(oWs:oWsLstDavEmitResult:oWsDavList[nX]:nValor,9,2)
				cTotalDAV := StrTran(cTotalDAV,".")
				cTotalDAV := StrTran(cTotalDAV,",")
				
				cConteudo := "D2"
				cConteudo += PADL( SM0->M0_CGC, 14 ) 						 					//02- CNPJ
				cConteudo += PADR( IIF(!lCooDav ,"",cNumSerie), 20 )							//03- Num. de fabricação do ECF  
				cConteudo += Space(1)								  							//04- Letra indicativa de MF adicional 
				cConteudo += PADR( IIF(!lCooDav ,"",cTipoEcf), 7)							//05- Tipo do ECF 								
				cConteudo += PADR( IIF(!lCooDav ,"",cMarca), 20)	  							//06- Marca do ECF
				cConteudo += cModeloAux															//07- Modelo do ECF
				cConteudo += PADL( If(Empty(cCOODAV),"000000000",cCOODAV), 9 , '0')				//08- COO DA IMPRESSÃO DA DAV por ECF
				cConteudo += PADR( oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCodigo, 13)		//09- DAV
				cConteudo += PADR( DtoS(oWs:oWsLstDavEmitResult:oWsDavList[nX]:dEmissao),8)	//10- Data da operacao
				cConteudo += PADR( oWs:oWsLstDavEmitResult:oWsDavList[nX]:cTitulo,30)			//11- Titulo atribuido ao DAV
				cConteudo += PADL( cTotalDAV,8)														//12- Valor total do DAV	
				cConteudo	+= PADL( If(Empty(cCOO),"000000000",cCOO), 9, '0')
				cConteudo += StrZero( Val(oWs:oWsLstDavEmitResult:oWsDavList[nX]:cSerie), 3)			//14- Número sequencial do ECF emissor do documento fiscal vinculado
				cConteudo += PADR( oWs:oWsLstDavEmitResult:oWsDavList[nX]:cNomeClient, 40)			//15- Nome do Cliente 
				cConteudo += StrZero( Val(oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCnpjClient), 14)	//16- CPF ou CNPJ do adquirente			
				cConteudo += CHR(13) + CHR(10)
				
				FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			Next nX
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ REGISTRO  TIPO  D3  -  DETALHE  DO  DOCUMENTO  AUXILIAR  DE VENDA - DAV  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nX := 1 to Len(oWs:oWsLstDavEmitResult:oWsDavList)
	
				For nY := 1 to Len(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList)
				                       
					nTotItDav++ 
				   	//Busca o Codigo do Totalizador
				   	If lPos
				   		cRet := STBBuscaTotECF( oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:cTotParc, lPOS )
					Else
						cRet := LjBuscaTot( oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:cTotParc )
					EndIf
					
					cRet := SubStr(cRet,3,5)
					
					cConteudo := "D3"             																							// 01-Tipo
					
					nNumDav	:= Val(oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCodigo)
					cConteudo += StrZero( nNumDav, 13)																							// 02-Número do DAV onde está contido este item
					cConteudo += PADR( DtoS(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:dEmissao),08)				// 03-Data de inclusão do item							                    
					cConteudo += StrZero( oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:nNumItem, 03)				// 04-Número  sequencial  do  item  registrado no documento 																																	
					cConteudo += PADR(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:cCodProd, 14) 				 	// 05-Código  do  produto  ou  serviço registrado no documento.
					
					If lHomolPAF .AND. !oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:lPAFMD5OK
						cConteudo += StrTran(PADR(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:cDescricao, 100)," ","?") 				// 06-Descrição  do  produto  ou  serviço constante no Cupom Fiscal
					Else
						cConteudo += PADR(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:cDescricao, 100) 				// 06-Descrição  do  produto  ou  serviço constante no Cupom Fiscal
					EndIf	
						
					cConteudo += StrZero(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:nQuantidade, 07)				// 07-Quantidade,  sem  a  separação  das casas decimais 
					cConteudo += PADR( oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:cUnMedida	,03 )				// 08-Unidade de medida
					cConteudo += StrZero(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:nVlrUnit	,08 )				// 09-Valor  unitário  do  produto  ou  serviço, sem a separação das casas decimais. 
					cConteudo += StrTran(StrZero(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:nDescItem,9,2),'.')	// 10-Valor  do  desconto  incidente  sobre  o valor  do  item,  com  duas  casas decimais.				
					cConteudo += StrTran(StrZero(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:nAcreItem,9,2),'.')	// 11-Valor  do  acréscimo  incidente  sobre  o valor  do  item,  com  duas  casas decimais. 		
					cConteudo += StrTran(StrZero(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:nVlrLiq,15,2),'.')	// 12-Valor  total  líquido  do  item,  com  duas casas decimais. 
					
					//Ajustar a formação dependendo do tipo de alíquota
					If ("S" $ cRet) .OR. ("T" $ cRet)
						cConteudo += PADR( cRet	,05 )		// 13 e 14-Código  do  totalizador  relativo  ao produto  ou  serviço  conforme  tabela abaixo.					 
					Else                                                                        
						cConteudo += PadR(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:cTotParc + "0000", 05)
					EndIf
					
					cConteudo += PADR(If(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItemDav:oWsItDavList[nY]:lItCancel,"S","N"), 01 )		// 15-Informar  "S"  ou  "N",  conforme  tenha ocorrido  ou  não,  a  marcação  do cancelamento  do  item  no  documento auxiliar de venda.  
					cConteudo += CVALTOCHAR(nTamL2Qtd)																						// 16-Casas decimais da qtde
					cConteudo += CVALTOCHAR(nTamL2Vlt)																						// 17-Casas decimais do valor unitario
					cConteudo += CHR(13) + CHR(10)			
					FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
		   		Next nY
			Next nX  
			                                                                                                  
			/*REGISTRO  TIPO  D4  -  LOG DE ALTERACAO DE ITENS DO DAV           - DAV  */
			For nX := 1 to Len(oWs:oWsLstDavEmitResult:oWsDavList)
			
	            If ValType(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg) == "A"
	            
					For nY := 1 to Len(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg)
					                       
					   //	nTotItDav++              
					   	//Busca o Codigo do Totalizador ICMS
					   	If lPos
					   		cRet := STBBuscaTotECF( oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:cTotParc, lPOS )
					   	Else
							cRet := LjBuscaTot( oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:cTotParc )
						EndIf	

						cRet := SubStr(cRet,3,5)
						
						cConteudo := "D4"             																							// 01-Tipo
						
						nNumDav	:= Val(oWs:oWsLstDavEmitResult:oWsDavList[nX]:cCodigo)
						cConteudo += StrZero( nNumDav, 13)																							// 02-Número do DAV onde está contido este item
						cConteudo += PADR( DtoS(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:dAlteracao),08)				// 03-Data de alteracao do item							                    
						cConteudo += PADR( StrTran(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:cHora,":"),06)				// 04-Horade alteracao do item	
						cConteudo += PADR(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:cCodProd, 14) 				 	// 06-Código  do  produto  ou  serviço registrado no documento.
						
						cConteudo += PADR(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:cDescricao, 100) 				// 07-Descrição  do  produto  ou  serviço constante no Cupom Fiscal	
							
						cConteudo += StrZero(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:nQuantidade, 07)				// 08-Quantidade,  sem  a  separação  das casas decimais 
						cConteudo += PADR(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:cUnMedida	,03 )				// 09-Unidade de medida
						cConteudo += StrZero(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:nVlrUnit	,08 )				// 10-Valor  unitário  do  produto  ou  serviço, sem a separação das casas decimais. 
						cConteudo += StrTran(StrZero(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:nDescItem,9,2),'.')	// 11-Valor  do  desconto  incidente  sobre  o valor  do  item,  com  duas  casas decimais.				
						cConteudo += StrTran(StrZero(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:nAcreItem,9,2),'.')	// 12-Valor  do  acréscimo  incidente  sobre  o valor  do  item,  com  duas  casas decimais. 		
						cConteudo += StrTran(StrZero(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:nVlrLiq,15,2),'.')	// 13-Valor  total  líquido  do  item,  com  duas casas decimais. 
						
						//Ajustar a formação dependendo do tipo de alíquota
						If ("S" $ cRet) .OR. ("T" $ cRet)
							cConteudo += PADR( cRet	,05 )		// 14 e 15-Código  do  totalizador  relativo  ao produto  ou  serviço  conforme  tabela abaixo.					 
						Else                                                                        
							cConteudo += PADR(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:cTotParc + "0000", 5)
						EndIf
						
						cConteudo += PADR(If(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:lItCancel,"S","N"), 01 )		// 16-Informar  "S"  ou  "N",  conforme  tenha ocorrido  ou  não,  a  marcação  do cancelamento  do  item  no  documento auxiliar de venda.  
						cConteudo += CVALTOCHAR(nTamL2Qtd)																						// 17-Casas decimais da qtde
						cConteudo += CVALTOCHAR(nTamL2Vlt)
						cConteudo += PADR(oWs:oWsLstDavEmitResult:oWsDavList[nX]:oWsLstItDavLog:oWsItDavLstLg[nY]:cTipoAlt, 01 )	//18 - Tipo de Alteracao																				
						cConteudo += CHR(13) + CHR(10)			
						FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
		
			   		Next nY
			   	EndIf
			Next nX
			
			lRet := .T.
		EndIf
	EndIf
Next nI

Return lRet

//--------------------------------------------------------
/*/{Protheus.doc}STBFMImpIdPE
Impressão do Relatório Gerencial (via ECF) "IDENTIFICACAO DO
PAF-ECF", com informacoes do Laudo de Analise Funcional 
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Logico
@obs     	LjxImpIdPE
@sample
/*/
//--------------------------------------------------------
Function  STBFMImpIdPE(lPOS)
Local cConteudo	:= ""					// Texto a ser impresso pelo ECF
Local cNomCom		:= ""					// Versao corrente do sistema
Local cArquivo	:= ""					//Nome do Arquivo que foi realizado o MD5
Local cMd5Paf		:= ""					//MD5 do Arquivo
Local nX			:= 0					//For
Local nPos			:= 0					//Posicao do Caracter separador(asterisco)
Local cNumSerie	:= "" 					//Nr. de Serie da Impressora
Local cERPAFECF	:= ""
Local aPrinter	:= {}
Local aDados		:= {}
Local cNumLaudo	:= ""				// No. do Laudo
Local cVerAplic	:= ""				// Versao do Aplicativo   
Local cSerPdv		:= ""
Local cPDV			:= ""
Local lRet			:= .T.					// Retorno da funcao

//Verifica se usa Md5 novo 
If !(FindFunction("Md5File"))
	STFMessage("STBFMImpIdPE1", "STOP",STR0038)  //"O binário está desatualizado. Por favor, realize o update da referência 090818P ou atualize o binário para a referência igual ou superior a 100601A.
	STFShowMessage("STBFMImpIdPE1")
	Return NIL
EndIf

cNumLaudo	:= STBVerPAFECF("NUMLAUDO")	
cVerAplic	:= STBVerPAFECF("VERSAOAPLIC")
cERPAFECF	:= STBVerPAFECF("ERPAFECF")
	
If lPos
	cSerPDV 	:= STFGetStat("SERPDV")
	cPDV		:= STFGetStat("PDV")
Else
	cSerPDV		:= LjGetStation("SERPDV")
	cPDV 		:= LjGetStation("PDV")
EndIf

cNomCom := STBFMModPaf()

cConteudo := STR0039 + CRLF + CRLF //"IDENTIFICAÇÃO DO PAF-ECF" 

cConteudo += STR0040 + CRLF 							//"---EMPRESA DESENVOLVEDORA---"
cConteudo += STR0041 + cNumLaudo	+ CRLF 				//"Numero do laudo: "
cConteudo += STR0042 + _CNPJTOT 	+ CRLF 				//"CNPJ: "
cConteudo += STR0043 + _RAZSOC 		+ CRLF				//"Razão Social: "
cConteudo += STR0044 + _ENDTOTVS	+ CRLF 				//"Endereço: "
cConteudo += STR0045 + _CEPTOTVS	+ CRLF				//"CEP: "
cConteudo += STR0046 + _TELTOTVS	+ CRLF				//"Telefone: "
cConteudo += STR0047 + _CONTOTVS	+ CRLF + CRLF 		//"Contato: "

cConteudo += STR0048 + CRLF 				   	 				//"---IDENTIFICAçãO DO PAF-ECF---" 
cConteudo += STR0049 + cModPaf 			+ CRLF 					//"Nome comercial: "
cConteudo += STR0050 + cVerAplic		+ CRLF 	//"Versão: "

//Pega MD5 da Array aArqLstPaf, alimentada na Function LjxArqIdPaf(), função da LIB MD5FILE não funciona quando arquivo em Uso ou Somente Leitura
For nX := 1 To Len(aArqLstPaf)
	
	cArquivo 	:= aArqLstPaf[nX][1]
	cMd5Paf		:= aArqLstPaf[nX][2]
	
	If nX = 1 
		cConteudo +=  STR0051 + cArquivo + CRLF //"Principal Arquivo:"
	ElseIf nX = 2
		cConteudo += STR0052 + CRLF + cArquivo + CRLF	//"Demais arquivos utilizados:"
	Else 
		cConteudo += cArquivo + CRLF	
	EndIf
	
	cConteudo += STR0053 + cMd5Paf + CRLF
Next nX


//c5) Nome do arquivo texto que contém a lista de arquivos autenticados
cMd5Paf	:= STBMd5CF()
cConteudo += STR0054 + CRLF	    			//"Arquivo com lista de arquivos autenticados:"
cConteudo += "paflista.txt" + CRLF	   
cConteudo += STR0055 + cMd5Paf + CRLF 		//"MD-5:"
cConteudo += STR0056 + cERPAFECF + CRLF 	//"VERSAO DA ER PAF-ECF(Versão do Ato Cotepe)
                       
//Busca série dos ecf's cadastrados na retaguarda
oWS 		:= WsFrtPafEcf():New()
cWSServer	:= IIF(lPOS, STFGetStat("WSSRV") , LjGetStation("WSSRV"))

//Ajusta o caminho do servico
oWs:_URL := "http://" + cWSServer + "/FRTPAFECF.apw"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa o web service³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
STFMessage("STBFMImpIdPE2", "RUN", STR0004 ,{||lRet := oWs:LstPdvs(cEmpAnt, cFilAnt, "LG_SERPDV",lHomolPaf,cPDV, cSerPDV)})  //"Executando consulta na retaguarda"
STFShowMessage("STBFMImpIdPE2")

If !lRet 
	STFMessage("STBFMImpIdPE3", "STOP", STR0005)//"Erro na execução do WebService"
	STFShowMessage("STBFMImpIdPE3")
	oWs := Nil

	If lPOS
		aDados := {space(30), Nil} 
		aPrinter := STFFireEvent(	ProcName(0) ,;		// Nome do processo
	 						"StGetSerie" ,;		// Nome do evento
	 						aDados )
	
		If Len(aPrinter) > 0 .AND. aPrinter[1] == 0 .AND. Len(aDados) > 0 .AND. !Empty(aDados[1])
			cNumSerie := AllTrim(aDados[1])
		ElseIf Len(aRet) = 0 .OR. aRet[1] <> 0
			STFMessage("STBFMImpIdPE4", "STOP", STR0010) //"Erro ao conectar com a Impressora Fiscal."
			STFShowMessage("STBFMImpIdPE4")
			lRet := .F.
        EndIf

	Else
		If IFPegSerie(nHdlECF, @cNumSerie) <> 0
			STFMessage("STBFMImpIdPE4", "STOP", STR0010)  //"Erro ao conectar com a Impressora Fiscal."
			STFShowMessage("STBFMImpIdPE4")
			Return .F.
		EndIf
	EndIf
	
	cConteudo += STR0057 + cNumSerie + CRLF //"Nr. Serie:" 	
Else
	For nX := 1 To Len(oWS:oWsLstPdvsResult:cString)
		cConteudo += STR0057 + oWS:oWsLstPdvsResult:cString[nX] + CRLF //"Nr. Serie:" 	
	Next nX
EndIf


If STBImpItMF( "LjxImpIdPE" , cConteudo , 1, lPOS ) <> 0
	STFMessage("STBFMImpIdPE4", "STOP", STR0010) //"Erro ao conectar com a Impressora Fiscal."
	STFShowMessage("STBFMImpIdPE4")
	lRet := .F.
EndIf

Return lRet

//--------------------------------------------------------
/*/{Protheus.doc}STBFMTipArq
Realiza a montagem da tela para que possa ser informado
o tipo de arquivo que sera gerado 1=Sintegra 2=Sped
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	.T. Se for precionado o botao de Ok.   
@obs     	LjxTipArq
@sample
/*/
//--------------------------------------------------------
Static Function STBFMTipArq(	cTitulo	, nOpcao )	

Local oDlg          := Nil
Local oTipoRel		:= Nil			   // Objeto para o tipo de arquivo a ser gerado
Local nTipoRel		:= 1			   // Variavel que tera o tipo de relatorio 1= Sintegra 2=Sped
Local lRetValue     := .F.

	DEFINE MSDIALOG oDlg FROM  15,6 TO 260,300 TITLE cTitulo PIXEL
	
	@ 013,008 Radio oTipoRel Var nTipoRel Items STR0058, STR0059 3D Size 85,10 PIXEL OF oDlg //"CONVENIO 57/95" #"ATO COTEPE 09/08" 
	
	nOpcao := nTipoRel	
				
	DEFINE 	SBUTTON   oBtnOk     ;
            FROM      100, 087   ;
            TYPE      1          ;
            ENABLE OF oDlg       ;
            ACTION    ( lRetValue := .T., oDlg:End() )
	
	DEFINE 	SBUTTON   oBtnCancel ;
            FROM      100, 115   ;
            TYPE      2          ;
            ENABLE OF oDlg       ;
            ACTION    ( lRetValue := .F., oDlg:End() )
	
	ACTIVATE MSDIALOG oDlg CENTERED 
	
nOpcao := nTipoRel

Return lRetValue 


//--------------------------------------------------------
/*/{Protheus.doc}STBFMSinteg
Gera arquivo CONVENIO 57/95(Sintegra) para o PAF-ECF
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil
@obs     	LjxSinteg
@sample
/*/
//--------------------------------------------------------
Function STBFMSinteg(lPOS) 

Local aParamPerg	:= {}   
Local aItem			:= {}
Local cTitulo		:= STR0060 	//"SINTEGRA"
Local cText1		:= STR0061 	//"Esta rotina tem como objetivo gerar o arquivo pre-formatado de acordo com os"
Local cText2		:= STR0062 	//"Convenios ou Portarias indicado nos parametros"
Local cPerg			:= "MTA940"
Local aSays			:= {}
Local aButtons		:= {}
Local nOpca			:= 0
Local nTamSX1		:= 0
Local cPathSrv		:= ""	
Local cFileSrv		:= ""
Local cPathLocal	:= ""	
Local cFileLocal	:= "" 
Local lRet			:= .F.
Local lProssegue	:= .F.  
Local cFilA940		:= ""

//Chama Rotina Static de Atualizacao SX1 do Mata940
StaticCall(MATA940,AjustaSX1)  //Incluir mata940 no projeto

Pergunte(cPerg,.F.)

AADD(aSays,OemToAnsi( cText1 ) )
AADD(aSays,OemToAnsi( cText2 ) )
AADD(aButtons, {17,.T.,{|| StaticCall( MATA940, A940Filtro, 1,@cFilA940,"SF3") } } )
AADD(aButtons, { 1,.T.,{|o| nOpca:= 1,o:oWnd:End()}} )
AADD(aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
FormBatch( cTitulo, aSays, aButtons )

    
If nOpca == 1 
	//Nao deve informar diretorio, adotando dessa forma StartPath como default
	MV_PAR13 := ""                  
	
	//Emite Alerta e permite ajuste caso não tenha selecionado o Lay-Out esperado para essa rotina, 
	STFMessage("STBFMSinteg1", "YESNO", STR0063 + AllTrim(MV_PAR03) + STR0064)	//"LayOut informado:"#" não é o padrão esperado para o PAF-ECF. Deseja ajustar defindo o LayOut para SINTEG05 ?"
	If !("SINTEG05"$Upper(ALLTRIM(MV_PAR03))) .AND. STFShowMessage("STBFMSinteg1") //"LayOut informado:" //" não é o padrão esperado para o PAF-ECF. Deseja ajustar defindo o LayOut para SINTEG05 ?" //"Atenção"
		MV_PAR03 := "SINTEG05"
	EndIf
	
	//Alimenta Parametros no Array para passar como parametro no CallProc
	DbSelectArea("SX1")
	SX1->(DbSetOrder(1))
	nTamSX1   := Len(SX1->X1_GRUPO)
	
	SX1->(DbSeek(Padr(cPerg,nTamSX1)))
	
	While !SX1->(EOF()) .AND. AllTrim(SX1->X1_GRUPO) == cPerg
		aItem := {}

		Aadd(aItem,SX1->X1_VAR01)
		Aadd(aItem,&("MV_PAR" + SX1->X1_ORDEM))

		Aadd(aParamPerg,aItem)
		SX1->(DbSkip())
	EndDo 
	
	//Chama rotina(RPC) para gerar arquivo na Retaguarda
	If !lPOS
		STFMessage("STBFMSinteg2", "RUN", STR0065, { || FR271CMyCall( "MATA940",Nil,aParamPerg)} )
		STFShowMessage("STBFMSinteg2")
	Else 
		//to do: chamada da função pelo componente de comunicação
		lProssegue := STBRemoteExecute(	"MATA940"		,;
										{ aParamPerg }	,;
										Nil				,;
										.F. 			,;
										@lRet			)   
		If lHomolPaf
			If lProssegue
				ConOut("Execução com sucesso  - MATA940")
			Else
				ConOut("erro na execução - MATA940")
			EndIf  
		EndIf
			
	EndIf

	//StartPath no servidor(RPC), local onde eh gerado o arquivo
	If lPos
		cPathSrv := STBFMPathSrv(.T.)				
	Else
		cPathSrv := LjxPathSrv()
	EndIf
	
	//Arquivo que será gerado no servidor(RPC)
	cFileSrv := AllTrim(MV_PAR04)	
	
	//Path local padrao PAF-ECF para armazenar o arquivo
	STBFMGerPath( @cPathLocal )
	
	//Nome do arquivo padrao PAF-ECF
	cFileLocal := STBFMNomeArq(lPOS)  	
				
	//Chama rotina(RPC) para copiar o conteudo do arquivo na pasta padrao do PAF-ECF
	If lPos
		STBFMGetFile( cPathSrv,	cFileSrv,	cPathLocal,	cFileLocal,; 
						.T. ,		lPOS)
	Else	
		LjxGetFile( cPathSrv,	cFileSrv,	cPathLocal,	cFileLocal,; 
		.T. )	
	EndIf			
	
	//Assina arquivo conforme previsto no PAF-ECF
	If File(cPathLocal + cFileLocal)
		STBFMSignPaf( cPathLocal + cFileLocal  )
	Else 
		STFMessage("STBFMSinteg3", "STOPPOPUP", STR0026 + cPathLocal + cFileLocal)  //"Não foi possível gerar o arquivo:"	
		STFShowMessage("STBFMSinteg3")
	EndIf
EndIf

Return Nil

//--------------------------------------------------------
/*/{Protheus.doc}STBFMSpedPaf
Gera arquivo "ATO COTEPE 09/08"(SpedFiscal) para o PAF-ECF
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil 
@obs      	LjxSpedPaf
@sample
/*/
//--------------------------------------------------------
Function STBFMSpedPaf(lPOS)  
  
Local cNomWiz	:=	"SPEDFIS"
Local cPerfil	:=	SuperGetMv("MV_PRFSPED",.F.,"")
Local aWizard	:=	{}  
Local aRet		:= 	{}
Local cPathSrv		:= ""	
Local cFileSrv		:= ""
Local cPathLocal	:= ""	
Local cFileLocal	:= ""
Local lProssegue	:= .F.
Local lRet			:= .F.
         
//Monta Wizard 
If SpedMntWiz(cNomWiz,cPerfil) 
	If !xMagLeWiz(cNomWiz,@aWizard,.T.)
		Return	//Se por algum motivo a leitura do CFP falhar aborta a rotina.
	EndIf                         
	
	//Limpa diretorio destino, mantendo como default a mesma pasta onde eh gerado o arquivo CTRAB do Sped(StarPath)
	aWizard[1][4]	:= ""
		
	//Deve informar o arquivo destino, caso nao tenha informado adota nome Default
	If Empty(AllTrim(aWizard[1][5]))                         	
		aWizard[1][5] := "SPEDFISPAF.TXT"
	EndIf

	If !lPOS
		STFMessage("STBFMSpedPaf1", "RUN", STR0065, { || FR271CMyCall( "SPEDFISCAL",Nil,aWizard)})	
		STFShowMessage("STBFMSpedPaf1")
	Else 

		lProssegue := STBRemoteExecute(	"SPEDFISCAL"		,;
										{aWizard}	,;
										Nil				,;
										.F. 			,;
										@lRet			)
		If lHomolPaf	
			If lProssegue
				ConOut("Execução com sucesso")
			Else
				ConOut("erro na execução")
			EndIf
		EndIf
	EndIf
	

	If lPos
		//StartPath no servidor(RPC), local onde eh gerado o arquivo
		cPathSrv := STBFMPathSrv(.T.)				
	Else
		cPathSrv := LjxPathSrv()
	EndIf
		
	//Arquivo que sera gerado no servidor(RPC)
	cFileSrv := AllTrim(aWizard[1][5])	
	
	//Path local padrao PAF-ECF para armazenar o arquivo
	STBFMGerPath( @cPathLocal )
	
	//Nome do arquivo padrao PAF-ECF
	cFileLocal := STBFMNomeArq(lPOS)

	//Chama rotina(RPC) para copiar o conteudo do arquivo na pasta padrao do PAF-ECF
	If lPos			
		STBFMGetFile( cPathSrv,	cFileSrv,	cPathLocal,	cFileLocal,; 
					.T. , .T.)
	Else
		LjxGetFile( cPathSrv,	cFileSrv,	cPathLocal,	cFileLocal,; 
		.T. )
	EndIf  	

	//Assina arquivo conforme previsto no PAF-ECF
	If File(cPathLocal + cFileLocal)
		STBFMSignPaf( cPathLocal + cFileLocal  )
	Else 
		STFMessage("STBFMSpedPaf2", "STOPPOPUP", STR0026 + cPathLocal + cFileLocal)	 //"Não foi possível gerar o arquivo:"
		STFShowMessage("STBFMSpedPaf2")
	EndIf		
EndIf

Return Nil
 
                                                           
//--------------------------------------------------------
/*/{Protheus.doc}STBFMModPaf
Gera arquivo Realiza o retorno do Modulo Usado no PafEcf 
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Caracter 
@obs      	LjxModPaf
@sample
/*/
//--------------------------------------------------------
Static Function STBFMModPaf()
Local cRet			:= ""

cRet	:= "PROTHEUS " + STBVerPAFECF("NUMLAUDO")
cModPaf:= cRet

Return cRet

//--------------------------------------------------------
/*/{Protheus.doc}STBFMArqIdEmp
Cria arquivo PAFLISTA.TXT 
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Caracter 
@obs      	LjxArqIdEmp
@sample
/*/
//--------------------------------------------------------
Static Function STBFMArqIdEmp(cCnpjTotvs, cNomeCom, cMd5Master, cCnpjCli, lPos )

Local cArquivo		:= ""
Local nHandle 		:= 0 						// Handle para tratamento do arquivo a ser utilizado
Local cPath			:= ""
Local cLinha		:= ""						//Conteúdo da linha
Local cBuffer		:= ""						//Conteúdo do arquivo
Local nSize 		:= 0						// Tamanho do arquivo a ser lido
Local nPos			:= 0						//Posição de leitura do conteúdo do arquivo
Local cVariavel		:= ""						//Variavel que será atualizada

Default	cCnpjTotvs 	:= ""
Default	cNomeCom    := ""
Default	cMd5Master  := ""
Default	cCnpjCli    := ""    


//PAF-ECF teste 106 do Roteiro 1.4 Ato Cotepe 0106: Armazenar CNPJ da TOTVS, nome comercial do PAF-ECF e MD5 do principal.
//arquivo executável, para não alterar a estrutura do SIGAMAT.EMP a validação será através do arquivo PAFEMP.TXT.		   
                             
//Path do Clent                                                               
cPath 		:= GetClientDir()

//Caminho completo do arquivo(Path do client + nome do arquivo)
cArquivo 	:= cPath + "PAFEMP.TXT"

//Carrega dados da Versao Homologada 
If !lPos
	cMd5Master	:= LjVerPAFECF("MD5MASTER")
Else  
	If !lHomolPaf
		cMd5Master	:= STBVerPAFECF("MD5MASTER")
	Else
		cMd5Master := STBRETMD5()
	EndIf
EndIf

	                                             
//PAF-ECF: Arquivo deverá ser criado quando não existir
If !File( cArquivo )
	cCnpjTotvs 	:= _CNPJTOT
	cNomeCom    := STBFMModPaf()
	cCnpjCli    := SM0->M0_CGC	
	
	//Cria o arquivo
	nHandle := fCreate(cArquivo)

	cLinha 		:=  "CnpjTotvs:" + Encript(cCnpjTotvs) //"CnpjTotvs:" 
	fWrite(nHandle,cLinha + Chr(10) )
	
	cLinha 		:=  "NomeCom:" + Encript(cNomeCom) //
	fWrite(nHandle,cLinha + Chr(10) )

	cLinha 		:=  "Md5Master:" + Encript(cMd5Master) //
	fWrite(nHandle,cLinha + Chr(10) )

	cLinha 		:=  "CnpjCli:" + Encript(cCnpjCli) //
	fWrite(nHandle,cLinha + Chr(10) )
	
	fClose(nHandle)                           	
Else
	//Abre arquivo com dados CNPJTOTVS, NomeComercial, MD5Principal, CNPJCliente
	nHandle := fOpen(cArquivo)
	
	If nHandle == -1
		STFMessage("STBFMArqIdEmp1", "STOPPOPUP", STR0066 + cArquivo) //"Ocorreu um erro ao ler o arquivo criptografado:"	
		STFShowMessage("STBFMArqIdEmp1")
	EndIf
	
	nSize 	:= FSeek( nHandle, 0, 2 )
	FSeek( nHandle, 0 )
	cBuffer := Space( nSize )	
	FRead( nHandle, @cBuffer, nSize )
	fClose(nHandle)		
	  
	//Atualiza Posicao a ser lida
	nPos := At(Chr(10), cBuffer)
	
	While nPos > 0
		//Atualiza Linha
		cLinha := SubStr(cBuffer,1,nPos)
		
		//Atualiza Conteudo do arquivo
		cBuffer := SubStr(cBuffer,nPos+1,Len(cBuffer)-nPos)

		//Atualiza Posicao a ser lida na linha
		nPos := At(":", cLinha)

		//Atualiza o nome da Variavel
		cVariavel := "c" + SubStr(cLinha,1,nPos-1)
		                                                  		
		cLinha	:= SubStr(cLinha,nPos+1,Len(cLinha))
		cLinha	:= Encript(cLinha,0)					//Decript do conteúdo
		cLinha 	:= SubStr(cLinha,1,Len(cLinha)-1) 		//PH -> Estava retornando um caracter a mais no final

		If cVariavel == "cCnpjTotvs"
        	cCnpjTotvs 	:= cLinha
		ElseIf cVariavel == "cNomeCom"
			cNomeCom	:= cLinha
		ElseIf cVariavel == "cMd5Master"		
			cMd5Master	:= cLinha
		ElseIf cVariavel == "cCnpjCli"		
			cCnpjCli	:= cLinha
		EndIf
		
		//Atualiza Posicao a ser lida
		nPos := At(Chr(10), cBuffer)
	End	
EndIf
	
Return Nil                   
 
                                                        
//--------------------------------------------------------
/*/{Protheus.doc}STBFMTipoDoc
Define i Tipo do Documento usado no registro R06 
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Caracter 
@obs      	LjxTipoDoc
@sample
/*/
//--------------------------------------------------------
Static Function STBFMTipoDoc(aRetWs)
Local aRet := {}   

//aRet[1] - Contador de Comprovante Nao Fiscal
//aRet[2] - Contador de Relatorio Gerencial
//aRet[3] - Contador de Comprovante de Credito ou Debito
//aRet[4] - Tipo de Documento
//aRet[5] - Data de Impressao 
//aRet[6] - Hora de Impressoao dDataEmiss
If aRetWs:nNumContRg  > 0
	AADD( aRet, {0, aRetWs:nNumContRg, 0, "RG", aRetWs:cDataTef, aRetWs:cHoraTef} )  //Relatorio Gerencial RG
EndIf  
             
If aRetWs:nNumContCdc > 0
	AADD( aRet, {aRetWs:nNumContOnf, 0, aRetWs:nNumContCdc, "CC", aRetWs:cDataTef, aRetWs:cHoraTef} ) //Comprovante de Credito ou Debito CC
EndIf

Return aRet 


//--------------------------------------------------------
/*/{Protheus.doc}STBFMGerFile
Realiza a montagem do nome do arquivo que sera gerado para o PAF-ECF.  
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Caracter 
@obs      	LjxGerFile
@sample
/*/
//--------------------------------------------------------
Static Function STBFMGerFile( cTipo, lPOS )

Local cPDV		:=	Space(TamSX3("L1_PDV")[1])           // Armazena o numero do PDV
Local aPDV		:=	{""}			// Retorno evento pegar PDV
Local aPrinter:=	{}

DEFAULT cTipo := ""        // Define a posicao inicial na geração do nome do arquivo

If lPOS
	aPrinter := STFFireEvent( ProcName(0) , "STGetPDV" , aPDV )		
	If ValType(aPrinter) <> "A" .OR. Len(aPrinter) == 0 .OR. aPrinter[1] <> 0 .OR. Len(aPDV) < 1     
		STFMessage("STBFMGerFile1", "STOP", STR0067)	//"Erro ao pegar o número do PDV após a impressão do pedido. Verifique o ECF."
		STFShowMessage("STBFMGerFile1")
	Else
		cPDV := aPDV[1]
	EndIf
Else
	If IFPegPDV(nHdlECF, @cPDV) <> 0 
		STFMessage("STBFMGerFile2", "STOP", STR0067)	//"Erro ao pegar o número do PDV após a impressão do pedido. Verifique o ECF."
		STFShowMessage("STBFMGerFile2")
	EndIf 
EndIf

Return( cTipo + Dtos( dDataBase ) + Right( cPDV, 2 ) + SM0->M0_CODIGO + SM0->M0_CODFIL + ".TXT" )



//--------------------------------------------------------
/*/{Protheus.doc}STBFMSitTrib
 Realizao o retorno da situação tributaria do produto. 
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Caracter 
@obs      	LjxSitTrib
@sample
/*/
//--------------------------------------------------------
Function STBFMSitTrib( cProduto, cTipo , cTabPesq)

Local cRetValue 	:= ""        // Contem a situação tributaria do produto
Local cTabela		:= ""
Local bPrefixo	:= Nil
Local cTpSolCf	:= SuperGetMv("MV_TPSOLCF")                //Parametro para validacao do tipo de cliente para o calculo do solidario
Local nMV_ICMPAD	:= SuperGetMv("MV_ICMPAD")
Local lPOS			:= FindFunction("STFIsPOS") .AND. STFIsPOS()
Local aAreaSB1 	:= SB1->(GetArea())
Local aAreaSA1 	:= SA1->(GetArea())
Local aAreaSF4	:= SF4->(GetArea())
Local aAreaSB0	:= SB0->(GetArea())
Local aAreaSBI	:= SBI->(GetArea())	

DEFAULT cTabPesq	:= ""
DEFAULT cTipo		:= ""

If Empty(cTabPesq)

	If nModulo == 12  .or. lPos
		cTabela := "SB1"
	Else
		cTabela := "SBI"
	EndIf
Else
	cTabela	:= cTabPesq
EndIf	

	bPrefixo := { |x| &(cTabela + "->" + SubStr(cTabela,2,2) + x ) }
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SA1   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SA1->(DbSeek( xFilial("SA1") + SuperGetmv("MV_CLIPAD") + SuperGetmv("MV_LOJAPAD") ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SB1   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	&(cTabela)->(DbSeek( xFilial(cTabela) + cProduto ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SB0   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SB0->(DbSeek(xFilial("SB0")+Eval(bPrefixo, "_COD")))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona o SF4   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SF4->(DbSeek(xFilial("SF4")+Eval(bPrefixo, "_TS")))
	
	If SF4->F4_ISS == "S" .AND. ( ( ( SA1->A1_RECISS == "1" .AND. SuperGetMv("MV_DESCISS",,.F.) ) .OR. ( SA1->A1_RECISS <> "1" ) ) )
		If Eval(bPrefixo, "_ALIQISS") > 0
			cRetValue := "S" + AllTrim (Str( Eval(bPrefixo, "_ALIQISS"),5,2 ))
		Else
			cRetValue := "S" + AllTrim (Str( SuperGetMv("MV_ALIQISS"),5,2 ))
		EndIf
	ElseIf Eval(bPrefixo, "_PICMRET") > 0 .AND. SA1->A1_TIPO $ cTpSolCf .AND. SF4->F4_BSICMST <> 100 
		cRetValue := "F"										// Substituicao tributaria (Icms Solidario)				
	ElseIf SF4->F4_BASEICM > 0 .AND. SF4->F4_BASEICM < 100 // Com redução de Icms na Base de Cálculo do Imposto
		cRetValue := "T" + AllTrim( Str( SB0->B0_ALIQRED, 5, 2 ) )		
	ElseIf SF4->F4_LFICM == "I"								// Isento                     
		cRetValue := "I"
	ElseIf SF4->F4_LFICM == "N" .OR. SF4->F4_LFICM == "O"	// N„o sujeito a ICMS
		cRetValue := "N"
	Else												// Com ICMS
		cRetValue := "T" + AllTrim( Str( IIF(Empty(Eval(bPrefixo, "_PICM")), nMV_ICMPAD,Eval(bPrefixo, "_PICM" ) ), 5, 2 ) )
	ENDIF
	
    If cTipo == "P"
    	cRetValue := SubStr(cRetValue,1,1)
    EndIf
   
RestArea(aAreaSF4)   
RestArea(aAreaSB0)
RestArea(aAreaSA1)
RestArea(aAreaSBI)
RestArea(aAreaSB1)    
Return cRetValue

//--------------------------------------------------------
/*/{Protheus.doc}STBFMPathSrv
Retorna  StatrPath do Servidor RPC 
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Caracter 
@obs      	LjxPathSrv
@sample
/*/
//--------------------------------------------------------
Static Function STBFMPathSrv(lPOS)    

Local aRet	:= {}  
Local cRet	:= "" 
Local lProssegue := .T.


//StartPath no servidor(RPC) 
If !lPOS
	aRet :=	FR271CMyCall( "GetSrvProfString",Nil,"StartPath","")

	If Len(aRet) > 0
		cRet := aRet[1]
		
		//Tratamento para Linux onde a barra e invertida
		If GetRemoteType()==2 // REMOTE_LINUX  
			If (SubStr(cRet,1,1)<>"/")
				cRet	:=	"/"+cRet
			EndIf
			
			If (SubStr(cRet,Len(cRet),1)<>"/")
				cRet	+=	"/"
			EndIf
		Else
			If (SubStr(cRet,1,1)<>"\")
				cRet	:=	"\"+cRet
			EndIf
			
			If (SubStr(cRet,Len(cRet),1)<>"\")
				cRet	+=	"\"
			EndIf	
		EndIf
	EndIf

Else

   	lProssegue := STBRemoteExecute("GetSrvProfString",;
					{ "StartPath",""  }	,;
					Nil				,;
					.F. 			,;
					@cRet			) 
					
	If lHomolPaf
		If lProssegue  .And. Valtype(cRet) == "C"
			ConOut("Execução com sucesso - " + "GetSrvProfString")
		Else
			ConOut("Erro na execução - " + "GetSrvProfString")
		EndIf
	EndIf		   			
 
EndIf
                 
Return cRet


//--------------------------------------------------------
/*/{Protheus.doc}STBFMNomeArq
Realiza a montagem do nome do arquivo para opcao 12 no menu fiscal 
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Caracter 
@obs      	LjxNomeArq
@sample
/*/
//--------------------------------------------------------
Static Function STBFMNomeArq(lPOS)	 

Local cDiaMes   := SubStr(StrTran(DtoC(Date()), "/"), 1 , Len(StrTran(DtoC(Date()), "/")) - 2) 
Local cAno      := cValToChar(Year(Date())) 
Local cNomeArq  := ""
Local cLaudo	  := ""

Default lPos := .F.

cLaudo	:= STBVerPAFECF("NUMLAUDO")
cNomeArq := cLaudo + cDiaMes + cAno + StrTran( Time(), ":") + ".txt"

Return cNomeArq     


//--------------------------------------------------------
/*{Protheus.doc}STBDadosEcf
Atualiza aDadosEcf.
@param1 	lPos - PDV Pos?
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	Nil 
@obs      	LjDadosEcf
@sample
*/
//--------------------------------------------------------
Function STBDadosEcf(lPOS)
Local cMfAdic 	:= ""
Local cTipoEcf	:= ""
Local cModelo	:= ""
Local cVerSB	:= ""
Local cDtInsSB	:= ""
Local cHrInsSB	:= ""
Local cCodECF	:= ""
Local nUsuEcf	:= 0
Local cSeriePDV	:= ""
Local cMarca	:= "" 
Local cRet 		:= ""      
Local aRet		:= {}
Local aDados	:= {}   
Local lRedZPend	:= .F.
Local lOnlyMenuFiscal := If(lPos,STFGetCfg( "lOnlyMenuFiscal" ),.F.)
Local lECFINFO := SLG->(FieldPos("LG_ECFINFO")) > 0

If Len(aDadosEcf) < 1 .AND. !lOnlyMenuFiscal
    If lPOS				
		// Recupera letra indicativa de MF adicional
	    aDados := {"24", cMfAdic}
		aRet :=	STFFireEvent(	ProcName(0) ,;		// Nome do processo
									"STPrinterStatus"	,;		// Nome do evento
									aDados )
		
		If Len(aRet) > 0 .AND. aRet[1] == 0 .AND. Len(aDados) > 1 .AND. !Empty(aDados[2])
	    	cMfAdic := aDados[2]
	 	ElseIf Len(aRet) = 0 .OR. aRet[1] <> 0
	 		Return .T.
	 	EndIf	
		
		// Recupera Tipo de ECF 
	    aDados := {"25", cTipoEcf}
		aRet :=	STFFireEvent(	ProcName(0) ,;		// Nome do processo
	 													  "STPrinterStatus"																,;		// Nome do evento
	 													  aDados )
		
		If Len(aRet) > 0 .AND. aRet[1] == 0 .AND. Len(aDados) > 1 .AND. !Empty(aDados[2])
	    	cTipoEcf := AllTrim(aDados[2])
	 	ElseIf Len(aRet) = 0 .OR. aRet[1] <> 0
	 		Return .F.
	 	EndIf
	 	
	 	// Recupera Marca do ECF 
	    aDados := {"26", cMarca}
		aRet :=	STFFireEvent(	ProcName(0) ,;		// Nome do processo
	 													  "STPrinterStatus"																,;		// Nome do evento
	 													  aDados )
		
		If Len(aRet) > 0 .AND. aRet[1] == 0 .AND. Len(aDados) > 1 .AND. !Empty(aDados[2])
	    	cMarca := AllTrim(aDados[2])
	 	ElseIf Len(aRet) = 0 .OR. aRet[1] <> 0
	 		Return .F.
	 	EndIf
		
		// Recupera Modelo do ECF 
	    aDados := {"27", cModelo}
		aRet :=	STFFireEvent(	ProcName(0) ,;		// Nome do processo
	 													  "STPrinterStatus"																,;		// Nome do evento
	 													  aDados )
		
		If Len(aRet) > 0 .AND. aRet[1] == 0 .AND. Len(aDados) > 1 .AND. !Empty(aDados[2])
	    	cModelo := AllTrim(aDados[2])
	 	ElseIf Len(aRet) = 0 .OR. aRet[1] <> 0
	 		Return .F.
	 	EndIf
	
		
		// Recupera Versão atual do Software Basico do ECF gravada na MF 
	    aDados := {"28", cVerSB}
		aRet :=	STFFireEvent(	ProcName(0) ,;		// Nome do processo
	 													  "STPrinterStatus"																,;		// Nome do evento
	 													  aDados )
		
		If Len(aRet) > 0 .AND. aRet[1] == 0 .AND. Len(aDados) > 1 .AND. !Empty(aDados[2])
	    	cVerSB := AllTrim(aDados[2])
	 	ElseIf Len(aRet) = 0 .OR. aRet[1] <> 0
	 		Return .F.
	 	EndIf
		
		// Recupera Data de instalacao da versao atual do Software Basico do ECF
	    aDados := {"29", cDtInsSB}
		aRet :=	STFFireEvent(	ProcName(0) ,;		// Nome do processo
	 													  "STPrinterStatus"																,;		// Nome do evento
	 													  aDados )
		
		If Len(aRet) > 0 .AND. aRet[1] == 0 .AND. Len(aDados) > 1 .AND. !Empty(aDados[2])
	    	cDtInsSB := AllTrim(aDados[2])
	 	ElseIf Len(aRet) = 0 .OR. aRet[1] <> 0
	 		Return .F.
	 	EndIf
	
		// Recupera Horario de instalacao da versao atual do Software Basico do ECF
	    aDados := {"30", cHrInsSB}
		aRet :=	STFFireEvent(	ProcName(0) ,;		// Nome do processo
	 													  "STPrinterStatus"																,;		// Nome do evento
	 													  aDados )
		
		If Len(aRet) > 0 .AND. aRet[1] == 0 .AND. Len(aDados) > 1 .AND. !Empty(aDados[2])
	    	cHrInsSB := AllTrim(aDados[2])
	 	ElseIf Len(aRet) = 0 .OR. aRet[1] <> 0
	 		Return .F.
	 	EndIf
	   		
		// Recupera Codigo Nacional do ECF
	    aDados := {"40", cCodECF}
		aRet :=	STFFireEvent(	ProcName(0) ,;		// Nome do processo
	 													  "STPrinterStatus"																,;		// Nome do evento
	 													  aDados )
		
		If Len(aRet) > 0 .AND. aRet[1] == 0 .AND. Len(aDados) > 1 .AND. !Empty(aDados[2])
	    	cCodECF := AllTrim(aDados[2])
	 	ElseIf Len(aRet) = 0 .OR. aRet[1] <> 0
	 		Return .F.
	 	EndIf
	 		
		// Recupera N de ordem do usuario do ECF relativo respectiva Reducao Z
		aDados := {space(20), Nil}
		aRet := STFFireEvent(	ProcName(0) ,;		// Nome do processo
	 													  "STGetPDV"																,;		// Nome do evento
	 													  aDados )
	 													  
		If Len(aRet) > 0 .AND. aRet[1] == 0 .AND. Len(aDados) > 0 .AND. !Empty(aDados[1])
			cRet := AllTrim(aDados[1])
		ElseIf Len(aRet) = 0 .OR. aRet[1] <> 0
			Return .F.
		EndIf
		
		nUsuEcf := Val(cRet) 
		
		// Serie do Ecf 
		aDados := {space(30), Nil} 
		aRet := STFFireEvent(	ProcName(0) ,;		// Nome do processo
	 													  "StGetSerie"																,;		// Nome do evento
	 													  aDados )
	 													  	
		If Len(aRet) > 0 .AND. aRet[1] == 0 .AND. Len(aDados) > 0 .AND. !Empty(aDados[1])
			cSeriePDV := AllTrim(aDados[1])
		ElseIf Len(aRet) = 0 .OR. aRet[1] <> 0
			Return .F.
		EndIf  
	
		//Grava em arquivo para que possa recuperar as informações quando ECF estiver desligado
		//verifica se a Z esta pendente porque qdo nesse status nao captura todas as informações
		// do ECF e causa falta de informação prejudicando o relatorio de Movimento por ECF
		aRet1 :=	STFFireEvent(	ProcName(0)																,;		// Nome do processo
									"STPrinterStatus"																,;		// Nome do evento
									{"8"													,;	
									" "} )
		
		//Verifica se Redução Z esta pendente 
		lRedZPend :=  Len(aRet) > 0 .AND. aRet[1] == 10
	
	Else 
		If IFStatus(nHdlECF, "24", @cMfAdic) <> 0  
			Return .F.
		EndIf                                      
		
		// Recupera Tipo de ECF 
		If IFStatus(nHdlECF, "25", @cTipoEcf) <> 0  
			Return .F.
		EndIf
		
		// Recupera Modelo do ECF 
		If IFStatus(nHdlECF, "26", @cMarca) <> 0  
			Return .F.
		EndIf  
		
		// Recupera Modelo do ECF 
		If IFStatus(nHdlECF, "27", @cModelo) <> 0  
			Return .F.
		EndIf  
		
		// Recupera Versão atual do Software Basico do ECF gravada na MF 
		If IFStatus(nHdlECF, "28", @cVerSB) <> 0  
			Return .F.
		EndIf 
		
		// Recupera Data de instalacao da versao atual do Software Basico do ECF
		If IFStatus(nHdlECF, "29", @cDtInsSB) <> 0  
			Return .F.
		EndIf  
		
		// Recupera Horario de instalacao da versao atual do Software Basico do ECF
		If IFStatus(nHdlECF, "30", @cHrInsSB) <> 0  
			Return .F.
		EndIf    
		
		// Recupera Codigo Nacional do ECF
		If IFStatus(nHdlECF, "40", @cCodECF) <> 0  
			Return .F.
		EndIf    
		
		// Recupera N de ordem do usuario do ECF relativo respectiva Reducao Z
		If IFPegPDV(nHdlECF, @cRet) <> 0 
			Return .F.
		EndIf  
		nUsuEcf := Val(cRet) 
		
		// Serie do Ecf 
		If IFPegSerie(nHdlECF, @cSeriePDV) <> 0  
			Return .F.
		EndIf	
		
		lRedZPend := (IFStatus(nHdlECF, "8", @cRet) == 10)
	EndIf 
	                              
	//Atualiza Matriz
	aAdd(aDadosEcf, {"24"	,	cMfAdic})
	aAdd(aDadosEcf, {"25"	,	cTipoEcf})
	aAdd(aDadosEcf, {"26"   ,   cMarca})
	aAdd(aDadosEcf, {"27"	,	cModelo})
	aAdd(aDadosEcf, {"28"	,	cVerSB})
	aAdd(aDadosEcf, {"29"	,	cDtInsSB})
	aAdd(aDadosEcf, {"30"	,	cHrInsSB})
	aAdd(aDadosEcf, {"40"	,	cCodECF})
	aAdd(aDadosEcf, {"PDV"	,	nUsuEcf})
	aAdd(aDadosEcf, {"SERIE",	cSeriePDV})
	If lECFINFO
		aAdd(aDadosEcf, {"IE",	Alltrim(SM0->M0_INSC)})
		aAdd(aDadosEcf, {"CNPJ",	Alltrim(SM0->M0_CGC)})
	EndIf
	
    If !lRedZPend
		STBLeCria(.T.,aDadosEcf, lECFINFO) 
	EndIf

EndIf
	
Return Nil    

//--------------------------------------------------------
/*{Protheus.doc}STBLeCria
Cria e le arquivo contando infos ECF	
@param1		lCria - Cria o arquivo 
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	Nil 
@obs      	LjDadosEcf
@sample
*/
//--------------------------------------------------------
Static Function STBLeCria( lCria , aConteudoTXT, lECFInfo)
Local cPathSmart:= "" 
Local cNomeArq	:= "DTECF.LOJ"
Local nHandleTXT:= 0
Local nX		:= 0
Local cConteudo	:= ""
Local cVarTXT	:= ""
Local cDadoTXT	:= ""
Local aTXT		:= {}
Local lRet		:= .T.
Local aSLG		:= ""
Local lContinua	:= .F.
Local lOK		:= .F.
Local cVariavel	:= ""
Local aArea		:= {}

DEFAULT lCria			:=	.F.
DEFAULT aConteudoTXT	:=	{}
Default lECFInfo		:= .f.

cPathSmart := GetClientDir()

If lCria .AND. Len(aConteudoTXT) > 0	
	If File(cPathSmart + cNomeArq)
		FErase(cPathSmart + cNomeArq)
	EndIf
	nHandleTXT := FCREATE( cPathSmart + "Dado.TXT", FC_NORMAL )
	
	If nHandleTXT < 0 
		If lHomolPaf
			Conout(" STBFiscalMenu -> Erro ao criar arquivo " + cPathSmart + cNomeArq) //"Erro ao criar arquivo "
		EndIf			
	Else
		cConteudo := ""
		For nX := 1 to Len(aConteudoTXT)
			If aConteudoTXT[nX][1] == "PDV" //Campo numerico
				cConteudo += aConteudoTXT[nX][1] + "|" + IIf(empty(AllTrim(aConteudoTXT[nX][2])), "0" ,aConteudoTXT[nX][2]) + CHR(10)	 
				cVariavel += aConteudoTXT[nX][1] + "|" + IIf(empty(AllTrim(aConteudoTXT[nX][2])), "0" ,aConteudoTXT[nX][2]) + "#"
			Else
				cConteudo += aConteudoTXT[nX][1] + "|" + IIf(empty(AllTrim(aConteudoTXT[nX][2])), "  " ,aConteudoTXT[nX][2]) + CHR(10)
				cVariavel += aConteudoTXT[nX][1] + "|" + IIf(empty(AllTrim(aConteudoTXT[nX][2])), "  " ,aConteudoTXT[nX][2]) + "#"
			EndIf	
		Next nX		
		FWRITE( nHandleTXT, cConteudo, LEN( cConteudo ) )
		FCLOSE( nHandleTXT )
		FRENAME(cPathSmart + "Dado.TXT" ,cPathSmart + cNomeArq)
		FERASE(cPathSmart + "Dado.TXT") 
		If lHomolPaf
			Conout(" STBFiscalMenu - STBLeCria -> Arquivo " + cPathSmart + cNomeArq + " Gerado com Sucesso")
		EndIf

		If lECFInfo
			If lTotvsPDV
				cConteudo := AllTrim(STFGetStat("IMPFISC"))
			Else
				cConteudo := AllTrim(LjGetStation("IMPFISC"))
			EndIf
			
			aSLG	:= {	{"LG_ECFINFO", AllTrim(cVariavel)},;
							{"LG_PAFMD5",  MD5(AllTrim(cVariavel+cConteudo),2) } }
			
			Conout('STBLeCria - cVariavel :' + cVariavel)
			ConOut("STBLeCria - cConteudo :" + cConteudo)
			
			If lTotvsPDV
				cConteudo := STFGetStat("ECFINFO")
			Else
				cConteudo := LjGetStation("ECFINFO")
			EndIf
			
			SetStat( xFilial("SLG") , Iif(lTotvsPDV , STFGetStat("CODIGO") , LjGetStation("CODIGO") ),  aSLG)
			
			If lTotvsPDV
				STBRemoteExecute( "SetStat" , { xFilial("SLG") , STFGetStation("CODIGO") , aSLG }, Nil, .F. , @lOk )
			Else
				FR271CMyCall("SetStat",{"SLG"},xFilial('SLG'),LjGetStation("CODIGO") , aSLG)				
			EndIf
			lContinua := .T.
			
			lRet := lRet .AND. lContinua	
		EndIf	
	EndIf
	
ElseIf !lCria
	
	aTXT := STWReadFile( cPathSmart , cNomeArq, 0, .F. ) //Pega conteudo de cFile , no caminho cPathDLLArq com indice 0 e permite a deleção do arquivo 

	If ValType(aTXT) == "A" .AND. Len(aTXT) > 1
		aConteudoTXT := {}
		For nX := 1 To Len(aTXT)
			If !Empty(AllTrim(aTXT[nX]))				
				cVarTXT	:= Substr(aTXT[nX] ,1,At("|",aTXT[nX])-1)
				cDadoTXT	:= Substr(aTXT[nX] ,At("|",aTXT[nX])+1,Len(aTXT[nX]))
				If cVarTXT == "PDV" //Campo numerico
					Aadd( aConteudoTXT , {cVarTXT,Val(cDadoTXT)})
				Else				
					Aadd( aConteudoTXT , {cVarTXT,cDadoTXT} )
				EndIf	
			EndIf							
		Next nX				
	EndIf
EndIf	

Return lRet     

//--------------------------------------------------------
/*{Protheus.doc}STWReadFile
Le o arquivo	
@param1		cPath - Caminho o arquivo 
@param2		cFile - Nome do arquivo
@param3		nRecNo - Posicao do arquivo 
@param4		lDelFile - Apaga o arquivo ?
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	aRet - Linhas do arquivo 
@obs      	STWReadFile
@sample
*/
//--------------------------------------------------------
Static Function STWReadFile( cPath, cFile, nRecNo, lDelFile )
Local aRet	 		:= {}		//array de retorno 
Local nHandle		:= 0		//handle do arquivo
Local cLine			:= ""		//conteudo a ser adicionado no array
Local nLength		:= 0        //bytes lidos
Local nBytesCrLf	:= 2      	//bytes
Local lProcessa		:= .T.		//sinaliza erro na leitura
                        
Default cPath			:= "" 		//Path do arquivo
Default cFile			:= ""       //Nome do arquivo
Default nRecNo			:= 0		//Recno para leitura a partir de uma posicao, quando 0(zero) inicio do arquivo
Default lDelFile		:= .F.		//Delete arquivo apos leitura finalizada(nRecno==0)

    
//Verifica se o arquivo existe
If !File(cPath + cFile)
	lProcessa := .F.                   
	cLine	:= STR0068 + cPath + cFile //"Arquivo não encontrado:"											//"Arquivo não encontrado:"
	Aadd(aRet,cLine) 
EndIf
     
//Abre o arquivo
If lProcessa
	nHandle := FT_FUse(cPath + cFile)
	If nHandle = -1
		lProcessa 	:= .F.	
		cLine		:= STR0069 + cPath + cFile		//"Não foi possível abrir o arquivo:"
		Aadd(aRet,cLine) 
	EndIf
EndIf
  
//Realiza leitura do arquivo texto
If lProcessa
	//Posiciona o cursor no inicio ou no ponto onde parou
	If nRecNo == 0
		FT_FGoTop() 	
	Else
		FT_FGoto( nRecNo )
	EndIf
	
	While !FT_FEOF() //.OR. nLength < nMaxLength
		 
		cLine 	:= FT_FReadLn() // Retorna dados da linha corrente
		        
		nLength += Len(cLine) + nBytesCrLf //Soma 2 bytes da linha
		
		Aadd(aRet,cLine) //Inclui linha na Array
		
		//Proxima linha
		FT_FSKIP()
		
		nRecNo	:= FT_FRecno() // Retorna o ponteiro da linha atual
	End              
	
	//Se final de arquivo(EOF), sinaliza que terminou a leitura
	If FT_FEOF()                        
		nRecNo := 0
	EndIf
	
	//Sinaliza na ultima posicao do array se finalizou leitura do arquivo(nRecNo=0) ou (nRecNo=Recno onde parou)
	Aadd(aRet,Str(nRecNo))
	
	// Fecha o Arquivo
	FT_FUSE()
	
	//Remove arquivo lido
	If nRecNo == 0 .AND. lDelFile
		FErase(cPath + cFile)
	EndIf
EndIf	

Return aRet           


//--------------------------------------------------------
/*{Protheus.doc}STBBuscaDados
Busca Informações do ECF	
@param1		cMfAdic - Memoria adicional 
@param2		cTipoEcf - Tipo do ECF
@param3		cModelo - Modelo do ECF 
@param4		cVerSB - Versao do Software Basico
@param5		cDtInsSB - Data de Instalação do Software Basico 
@param6		cHrInsSB - Hora de Instalação do software Basico
@param7		cCodECF - Codigo do ECF
@param8		cSeriePDV - Serie do PDV
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	NIL
@obs      	STBBuscaDados
@sample
*/
//--------------------------------------------------------

Static Function STBBuscaDados(cMfAdic , cTipoEcf, cModelo, cVerSB, ;
                             cDtInsSB, cHrInsSB, cCodECF, nUsuEcf,;
                             cSeriePDV, cMarcaEcf , cIEECF, cCnpjECF)
Local lRet := .T. 

// Recupera letra indicativa de MF adicional
STBGetInfEcf("24",@cMfAdic)

// Recupera Tipo de ECF 
STBGetInfEcf("25",@cTipoEcf)

//Recupera Marca do ECF
STBGetInfEcf("26",@cMarcaEcf)

// Recupera Modelo do ECF  
STBGetInfEcf("27",@cModelo)

// Recupera Versão atual do Software Basico do ECF gravada na MF 
STBGetInfEcf("28",@cVerSB)

// Recupera Data de instalacao da versao atual do Software Basico do ECF
STBGetInfEcf("29",@cDtInsSB)

// Recupera Horario de instalacao da versao atual do Software Basico do ECF
STBGetInfEcf("30",@cHrInsSB)

// Recupera Codigo Nacional do ECF
STBGetInfEcf("40",@cCodECF)

// Recupera N de ordem do usuario do ECF relativo respectiva Reducao Z
STBGetInfEcf("PDV",@nUsuEcf)

//Serie do ECF
STBGetInfEcf("SERIE",@cSeriePDV)

//IE do ECF
STBGetInfEcf("IE",@cIEECF)

//Cnpj do ECF
STBGetInfEcf("CNPJ",@cCnpjECF)


Return lRet

//--------------------------------------------------------
/*{Protheus.doc}STBGetInfEcf
Busca Informações do ECF	
@param1		cTipo - Tipo da Informação
@param2		cValor - Valor da Informação
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	NIL
@obs      	STBGetInfEcf
@sample
*/
//--------------------------------------------------------
Static Function STBGetInfEcf(cTipo, cValor )
Local nPos			

//PAF-ECF: Atualiza dados do ECF para ser utilizado no Movimento por ECF

If Len(aDadosEcf) == 0 //Caso necessario busca do arquivo de backup, quando o ECF estiver desligado
	STBLeCria( .F. , @aDadosEcf)
EndIf

nPos 	:= Ascan(aDadosEcf, { |x| x[1] == cTipo } )

If nPos > 0
	cValor 	:= aDadosEcf[nPos][2]
	
	If Empty(AllTrim(cValor)) .AND. (cTipo == "29" .OR. cTipo == "30")
		STBLeCria( .F. , @aDadosEcf)
		nPos 	:= Ascan(aDadosEcf, { |x| x[1] == cTipo } )
		If nPos > 0
			cValor 	:= aDadosEcf[nPos][2]
		EndIf				
	EndIf
EndIf

Return Nil

//--------------------------------------------------------
/*{Protheus.doc}STBMenFis
Menu Fiscal PAF-ECF	
@param1		lFrontMenu - Menu Front?
@param2		lPOS - PDV POS? 
@param2		lECFOK - ECF ok?
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	NIL
@obs      	STBMenFis
@sample
*/
//--------------------------------------------------------
FUNCTION STBMenFis(lFrontMenu, lPOS, lECFOK)
Local oDlg
Local oTPane1
Local oTPane2
Local oOpcao                       // Objeto para as Opções Disponiveis para o Usuário
Local lMenFisOnLog:= IsInCallStack("LjMenFiLog")//Valida se foi chamado Menu Fiscal da Tela de Login
Local lConfirma      
Local lUsaTrocoSC	:= .F.
Local cOpcao		:= SPACE(02)       // Opção a ser selecionada pelo usuário
Local dDataIni	:= CTOD("")        // Data Inicial da Memoria Fiscal
Local dDataFim	:= CTOD("")        // Data Final da Memoria Fiscal
Local cContIni	:= SPACE(04)       // Contador Inicial da Memoria Fiscal
Local cContFim	:= SPACE(04)       // Contador Final da Memoria Fiscal
Local cPDV			:= SPACE(04)       // Numero do PDV
Local cCpfCnpj	:= Space(14)		//Numero do Cpf/Cnpj do cliente para relatorio de vendas identificadas 
Local lArqTxt		:= .F.             // Indica se sera gerado arquivo texto
Local lAto1704	:= .F.				//Gera Ato Cotepe
Local cTipo		:= ""				// indica o filtro por data ou COO
Local lRet			:= .F.
Local cPortaMenu	:= ""
Local cPathMFD	:= ""
Local cPath		:= ""
Local cFile		:= ""    
Local aFile		:= {}
Local nCont		:= 1
Local lMd5File	:= FindFunction("Md5File") // Verifica se usa Md5 novo
Local nRet			:= 0
Local nOpcao		:= 0
Local cSeriePDV	:= ""
Local nHdl 		:= 0
Local nTamanho	:= 0
Local cFileTmp	:= "c:\tmp.txt"
Local nHandle	:= 0   
Local nLnMenu	:= 0					//Controle de Linha dos itens do Menu Fiscal
Local lLinux	:= (GetRemoteType() == REMOTE_LINUX)
Local cPathDLLArq	:= ""
Local cSep			:= Iif( lLinux, "/", "\" )
Local nHndTXT		:= 0
Local nI			:= 0
Local nMaxLength	:= 32768	//bytes(32kb)
Local aTXT			:= {}
Local aArqsDir	:= {}
Local aRetPrinter	:= {}     
Local lTplAbPend	:= HasTemplate("PCL") .AND. FindFunction("T_TpPclAPend")    
Local aMenuOpt	:= {} 
Local cERPAFECF	:= "" 
Local nPOS			:= 0 
Local nLimite		:= 0    
Local nC			:= 0
Local lLjSimpNac	:= SuperGetMV("MV_LJSIMPN",,.F.)
Local cRetEcf		:= ""	

Default lFrontMenu	:=	.F.
Default lPOS			:=	FindFunction("STFIsPOS") .AND. STFIsPOS()  //Chamada a partir do PDV Pos
Default lEcfOk		:=	.F.

If lPos
	cRetEcf:=  space(20)
	aRetPrinter	:=	STFFireEvent(	ProcName(0) , "STPrinterStatus",{"1",@cRetEcf} )
	   	
	If Len(aRetPrinter) > 0 .AND. aRetPrinter[1] == 0
		lEcfOk := .T.		
	Else
		lEcfOk := .F.
	EndIf 
Else
	lEcfOk	:= IFStatus( nHdlECF, '1', @cRetEcf ) == 0
EndIf

cERPAFECF		:= STBVerPAFECF("ERPAFECF")
lUsaTrocoSC	:= lHomolPaf .AND. LJAnalisaLeg(63)[1] //Verifica o troco em cartão para Santa Catarina

If !(lMd5File)
	//"O binário está desatualizado. Por favor, realize o update da referência 090818P ou atualize o binário para a referência igual ou superior a 100601A."
	STFMessage("STBMenFis1", "STOPPOPUP", STR0070)	//"O binário está desatualizado. Por favor, realize o update da referência 090818P ou atualize o binário para a referência igual ou superior a 100601A."
	STFShowMessage("STBMenFis1")
	Return NIL
EndIf

If !AliasInDic( "MDZ" ) .OR. SL1->(FieldPos("L1_PAFMD5")) == 0 .OR. SL1->(FieldPos("L1_SERPDV")) == 0 .OR. ; //Verifica a existencia de alguns campos para validar se aplicou o U_UPDLOJ72 
	SL2->(FieldPos("L2_SERPDV")) == 0 .OR. SL2->(FieldPos("L2_PAFMD5")) == 0 .Or. SLG->(FieldPos('LG_ECFINFO')) == 0
	STFMessage("STBMenFis2", "ALERT", STR0071) //"Necessário realizar os procedimentos para execução do U_UPDLOJ72/U_UPDLO127 conforme o Boletim Técnico: Adequação do PAF-ECF para o Roteiro de Análise Funcional"	
	STFShowMessage("STBMenFis2")
	Return Nil
EndIf

//PAF-ECF: Não permitir abrir menu fiscal quando cupom fiscal aberto
If lECFOK .AND. STBIsCupOpen(lPOS)     
	STFMessage("STBMenFis3", "ALERT", STR0072) //"Não é permitido acessar o Menu Fiscal durante a emissão de Cupom Fiscal."	
	STFShowMessage("STBMenFis3")
	Return Nil
EndIf

If lPOS          
	lEcfOk := lECFOK .AND. !(!STWValGT() .OR. !STWValSerie())  
Else 
	lEcfOk := lECFOK .And. IIF( lMenFisOnLog , .T. , !(!LJValGT() .OR. !LjVldSerie()))
EndIf

If ( ( (!lFrontMenu) .AND. IIF(lPOS, STFProfile(3)[1] , LJProfile(3)  .AND. !(nModulo == 12) )) )
	STFMessage("STBMenFis4", "RUN", STR0073 , { || lRet := STBFMMenAbrECF(@cPortaMenu, lPOS) })	 //"Aguarde. Abrindo a Impressora Fiscal..."
	STFShowMessage("STBMenFis4")
	If !(lRet)
		Return NIL
	EndIf
EndIf

	DEFINE MSDIALOG oDlg TITLE STR0074 FROM 0,0 TO 330,255 PIXEL //"Menu Fiscal" //COM SPEDFISCAL, DEIXAR O TAMANHO DEFAULT E O MENU FIXO

	oTPane1 := TPanel():New(0,0,"",oDlg,NIL,.T.,.F.,NIL,NIL,170,070,.T.,.F.)   //"Menu Fiscal"
	oTPane1:Align := CONTROL_ALIGN_ALLCLIENT
	
	oTPane2 := TPanel():New(0,0,"",oDlg,NIL,.T.,.F.,NIL,NIL,170,020,.T.,.F.)
	oTPane2:Align := CONTROL_ALIGN_BOTTOM
	nLnMenu := 002 
	nPOS := 0
	If Len(aMenuOpt) == 0  
		aMenuOpt := StbLoadFisMenu(cERPAFECF, lUsaTrocoSC, lTplAbPend, @nLimite, nLnMenu)
	EndIf

	For nC := 1 to Len(aMenuOpt)
	    tSay():New( &(StrZero(aMenuOpt[nC, 04],3)),  004  , &("{ || '" + aMenuOpt[nC, 01] + " - " + aMenuOpt[nC, 02] +  "' } "),oTPane1,,,,,,.T.,,, 100, 008  )
	Next nC
 
   	@ 004,004 SAY   STR0075                       SIZE 050, 008 OF oTPane2 PIXEL //"Opcao:"
	@ 004,024 MSGET oOpcao VAR cOpcao PICTURE "99" SIZE 040, 010 OF oTPane2 PIXEL VALID VAL( cOpcao ) >= 1 .AND. VAL( cOpcao ) <= nLimite
	
	DEFINE 	SBUTTON   oBtnOk     ;
            FROM      003, 072   ;
            TYPE      1          ;
            ENABLE OF oTPane2    ;
            ACTION    ( lConfirma := .T.,  oDlg:End() )
	
	DEFINE 	SBUTTON   oBtnCancel ;
            FROM      003, 100   ;
            TYPE      2          ;
            ENABLE OF oTPane2    ;
            ACTION    ( lConfirma := .F., oDlg:End() )
	
	ACTIVATE MSDIALOG oDlg CENTERED  
	
	
	cOpcao := StrZero( VAL( cOpcao ), 2 ) 
	nPos := aScan(aMenuOpt, { |x| x[1] == cOpcao })    
	
	If nPos == 0
		lConfirma := .F.
	EndIf
		
	If lConfirma
		 
		Do Case			
			
			Case aMenuOpt[nPos, 03] == "01"  // LX
			
				If lEcfOk
					STWFMLX(lPOS)
				Else
					Alert('ECF desligado')
				EndIf
				
			Case aMenuOpt[nPos, 03] == "02"  // "02 - LMFC"  - to do: este requisito mudou a memória é extraída em formato binário - talvez tenha que alterar a STFECFControl
			
				If lEcfOk					
					STWFMLMF( aMenuOpt[nPos, 01], lPOS ) //To do: mudar a rotina para exibir somente os gets de data/hora e redução
				Else
					Alert('ECF desligado')
				EndIf
								
			Case aMenuOpt[nPos, 03] == "03"  // "02 - LMFC" 
				If lEcfOk			
					STWFMLMF( aMenuOpt[nPos, 01], lPOS )
				Else
					Alert('ECF desligado')
				EndIf	
				
			Case aMenuOpt[nPos, 03] == "19"  // LMF
				
				If lEcfOk			
					STWFMLMF( aMenuOpt[nPos, 03], lPOS )
				Else
					Alert('ECF desligado')
				EndIf	
				
			Case aMenuOpt[nPos, 03] == "20"  // Arq MF
				
				If lEcfOk			
					STWFMLMFD( aMenuOpt[nPos, 03], lPOS )
				Else
					Alert('ECF desligado')
				EndIf	

			Case aMenuOpt[nPos, 03] == "04" .Or. aMenuOpt[nPos, 03] == "23" // Espelho MFD
				
				If lEcfOk			
					STWFMMirrorMFD( aMenuOpt[nPos, 01], lPOS )
				Else
					Alert('ECF desligado')
				EndIf 
				
			Case aMenuOpt[nPos, 03] == "05" .or. aMenuOpt[nPos, 03] == "21"  // Arq mfD - to do: este requisito mudou a memória é extraída em formato binário - talvez tenha que alterar a STFECFControl
				If lEcfOk
					STWFMFileMFD( aMenuOpt[nPos, 03], lPOS )
				Else
					Alert('ECF desligado')					
				EndIf
				
			Case aMenuOpt[nPos, 03] == "06"  // Tab. Prod.

				STBFMImpTabProd(IIF(lPOS, AllTrim(STFGetStation("WSSRV")), AllTrim(LjGetStation("WSSRV")) ), lPOS)
				
			Case aMenuOpt[nPos, 03] == "07"  // Estoque

				STBFMImpEst(IIF(lPOS, AllTrim(STFGetStation("WSSRV")), AllTrim(LjGetStation("WSSRV"))), lPOS)
				
			Case aMenuOpt[nPos, 03] == "08"  // Mov por ECF
			
				STWFMMovEcf( aMenuOpt[nPos, 01], lPOS )
			
			Case aMenuOpt[nPos, 03] == "09"   // Meios de Pagtos.
			
			    If lEcfOk
					STWFMTypePay( aMenuOpt[nPos, 01], lPOS )
				Else
					Alert('ECF desligado')	
				EndIf
				
			Case aMenuOpt[nPos, 03] == "10"   // DAV Emitidos
			
				STWFMIssuedDAV( aMenuOpt[nPos, 01], lPOS )
			
			Case aMenuOpt[nPos, 03] == "11"   // Identificação do PAF-ECF
				If lEcfOk
					STBFMImpIdPE(lPOS)
				Else
					Alert('ECF desligado')
				EndIf

			Case aMenuOpt[nPos, 03] == "12"   // Vendas no período *Não busca dados na retaguarda sendo necessário conectar direto na retaguarda para processar
				If !lPOS .OR. !lLjSimpNac
					STWFMSellReport(lPOS)
				EndIf
			Case aMenuOpt[nPos, 03] == "13"   // Tab.Ind.Tec.Producao 
				
				If !lLjSimpNac
					STFMessage("STBMenFis5", "STOPPOPUP", STR0077)	//"Este PAF-ECF não executa funções de baixa de estoque com base em índices técnicos de produção, não podendo ser utilizado por estabelecimento que necessite deste recurso."
					STFShowMessage("STBMenFis5")
				EndIf
				 
			Case aMenuOpt[nPos, 03] == "14"   // Parâmetros de Configuração"
				If lEcfOk
					STBPConfig(lPOS)
				Else
					Alert('ECF desligado')
				EndIf

			Case aMenuOpt[nPos, 03] == "15"   //Troco em Cartao 
				If lEcfOk .AND. lUsaTrocoSC .AND. ;
					STITelMenFis( STR0078 , aMenuOpt[nPos, 01], @dDataIni, @dDataFim ,;
									NIl,				nil, 	nil, 	nil,;
									nil,			lPOS) //"Troco em Cartão"
					
					If STBTrcCard(dDataIni, dDataFim, @cFile, lPOS) //manda por padrão a geração do TXT
						STBFMGerPath( @cPath )
						STBFMSignPaf( cPath + cFile )
					EndIf
				Else
					Alert('ECF desligado')
				EndIf
			
			Case aMenuOpt[nPos, 03] == "16"   // TPL Posto: Abastecimentos Pendentes
				If lEcfOk
					If lTplAbPend
						T_TpPclAPend()
					EndIf
				Else
					Alert('ECF desligado')
				EndIf
				
			Case aMenuOpt[nPos, 03] == "17"   // TPL Posto: Encerrantes
				If STITelMenFis( STR0079 , cOpcao, @dDataIni, @dDataFim, /* Nil */, /* Nil */, @cPDV, NIL, NIL,	lPOS ) //"Encerrantes"
													
					If HasTemplate("PCL") .AND. FindFunction("T_TpPclEncer") .AND. T_TpPclEncer(dDataIni,dDataFim,@cFile)
						STBFMGerPath( @cPath )   
						STBFMSignPaf(cPath + cFile)					
					EndIf
				EndIf

			Case aMenuOpt[nPos, 03] == "18"   //TPL Posto: Manutencão da Bomba
				If lTplAbPend .AND. ;
					STITelMenFis( STR0080 , cOpcao, @dDataIni, @dDataFim, /* Nil */, /* Nil */, /* Nil */ , /*@lArqTxt*/ , NIL,	 lPOS) //"Manutenção da Bomba"
										
					If FindFunction("LjxManBomb") .AND. LjxManBomb(@dDataIni, @dDataFim, .T. /*@lArqTxt*/, @cFile) //manda por padrão a geração do TXT
						STBFMGerPath( @cPath )   
						STBFMSignPaf(cPath + cFile)
      				EndIf
				EndIf  
				
			Case aMenuOpt[nPos, 03] == "22"  // Registros PAF-ECF
				STWRegPAF(aMenuOpt[nPos, 03], lPOS)
			
			Case aMenuOpt[nPos, 03] == "24"  // Envio ao FISCO-REDUÇÃO Z
				MsgAlert("Esta versão de PAF-ECF não possui este item disponível") //STWFiscoRedZ(.F.,lPos,dDataIni)
			
			Case aMenuOpt[nPos, 03] == "25"  // Envio ao FISCO-ESTOQUE
				MsgAlert("Esta versão de PAF-ECF não possui este item disponível") //STWFiscoEstMen(.F.,lPos,dDataIni)
			
			Case aMenuOpt[nPos, 03] == "26"  // Vendas Identificadas pelo CPF/CNPJ
				If STITelMenFis( "Vendas Identificadas pelo CPF/CNPJ" , aMenuOpt[nPos, 03], @dDataIni, @dDataFim,;
									/* Nil */, /* Nil */, /* Nil */ , /*@lArqTxt*/ , NIL,lPOS,/*nTipoMfd*/,@cCpfCnpj) //"Vendas Identificadas pelo CPF/CNPJ"
					STBVndsId(dDataIni,dDataFim,cCpfCnpj,lPos) 
				EndIf
			
			Case aMenuOpt[nPos, 3] == "27"
				If lEcfOk
					STWFMFileMFD( aMenuOpt[nPos, 03], lPOS , "Arq. AC 17/04")
				Else
					Alert('ECF desligado')					
				EndIf

			EndCase
	EndIf

	If !lFrontMenu .AND. (IIF(lPOS, STFProfile(3)[1] , LJProfile(3)  .AND. !(nModulo == 12))) 
		If lPOS
			STFFireEvent( ProcName(0), "STCloseCom", {cPortaMenu} )  
		Else
			IFFechar( nHdlECF, cPortaMenu )
		EndIf
	EndIf

Return  Nil

//--------------------------------------------------------
/*{Protheus.doc}STxArqIdPaf
Gera o arquivo de MD5 do PAF-ECF (AppServer e SmartClient)	
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	NIL
@obs      	STxArqIdPaf
@sample
*/
//-------------------------------------------------------- 
Function STxArqIdPaf()
Local nHandle 		:= 0 						// Handle para tratamento do arquivo a ser criado
Local cPathSmart	:= ""                 // Caminho onde deve ser gravado o arquivo, conforme previsto no PAF-ECF
Local cPathServer	:= ""					 // Caminho da pasta server
Local cArqNome		:= ""						// Nome do arquivo da lista
Local cArqMd5		:= ""							// MD-5 do arquivo da lista
Local cArqLista		:= "paflista.txt"			// Nome do arquivo contendo a lista de arquivos  
Local cLinha		:= ""						// Conteudo do arquivo de Identificação do PAF, no formato definido no Ato Cotepe
Local nX			:= 0						// Controle do Looping
Local cNumLaudo		:= ""						// No. do Laudo
Local cMd5Master	:= ""						// MD-5 do principal executavel
Local cVerAplic		:= ""						// Versao do Aplicativo 
Local aArqPAFSmart	:= {} 						// lista com todos os arquivos do PAF e seu MD-5 da pasta SmartClient
Local aArqPAFServer	:= {} 						// lista com todos os arquivos do PAF e seu MD-5 da pasta Server
Local cERPAFECF		:= ""						//ER do PAF-ECF
Local aRet			:= ""
	
cPathSmart := GetClientDir() 		//Path do client

//Forma encontrada para resgatar caminho da appserver por nao achar função adequada ( que até o momento nao existe )
If lHomolPAF
	cPathServer:= AllTrim(GetPvProfString("GENERAL","INSTALLPATH","",GetAdv97()))			//Path do Server
	If !Empty(cPathServer)
	    If Right(cPathServer,1) <> "\"
	        cPathServer	+=	"\"
	    EndIf
	    If cPathServer+"bin\" $ cPathSmart
	    	cPathServer	+=	"bin\appserver\"
	    Else
			STFMessage("STxArqIdPaf1", "STOPPOPUP", STR0081 ) //"Diretorio de instalação do Protheus não informado no arquivo de configuração do servidor (Appserver.ini)"	
			STFShowMessage("STxArqIdPaf1")
	    EndIf
	Else
		STFMessage("STxArqIdPaf1", "STOPPOPUP", STR0081 ) //"Diretorio de instalação do Protheus não informado no arquivo de configuração do servidor (Appserver.ini)"	
		STFShowMessage("STxArqIdPaf1")
	EndIf
EndIf

//Carrega dados da Versao Homologada
cNumLaudo	:= STBVerPAFECF("NUMLAUDO")
cERPAFECF	:= STBVerPAFECF("ERPAFECF")
cMd5Master	:= STBVerPAFECF("MD5MASTER")
cVerAplic	:= STBVerPAFECF("VERSAOAPLIC")

If FindFunction("LjxDMD5Arqs")
	aRet := LjxDMD5Arqs( lTotvsPdv , cNumLaudo )
	aArqPAFSmart := aRet[1]
Else
	If lTotvsPdv
		STFMessage("STxArqIdPaf2", "STOPPOPUP", "Atualize o fonte LOJXFUND" ) //"Atualize o fonte LOJXFUND."	
		STFShowMessage("STxArqIdPaf2")
	Else
		MsgStop("Atualize o fonte LOJXFUND")
	EndIf
	
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Requisito: IX                                                                                    ³
//³O PAF-ECF deve, a cada inicializacao:                                                            ³
//³a) gerar, por meio do algoritmo Message Digest-5 (MD-5), código de autenticação para cada arquivo³
//³executável que realize os requisitos estabelecidos nesta especificação;                          ³
//³b) gerar um arquivo texto, conforme o leiaute estabelecido no Anexo X do Ato                     ³
//³COTEPE/ICMS 06/08, contendo a lista de arquivos autenticados, e seus respectivos códigos MD-5;   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*	Carrega Array com relacao de arquivos para montar registro tipo N3								
	Obs.: Durante a homologacao nao foi solicitado colocar essa lista em ordem,mas no ato cotepe
	pede que seja ascendente, modificar na proxima homologacao para nao afetar o MD-5  			*/
aArqLstPaf	:= {}			//Limpa Array

cArqNome	:= "SIGAPAF.EXE" //Principal arquivo executavel
cArqMd5	:= IIf(lHomolPAF,STBMd5File(cPathSmart + cArqNome),cMd5Master)
Aadd(aArqLstPaf,{cArqNome,cArqMd5})				

cArqNome	:= Upper("SmartClient.exe")
If lHomolPAF
	cArqMd5	:= STBMd5File(cPathSmart + cArqNome)
Else
	cArqMd5	:= "DE4F5EEEE5B4B32AA05CC45AE0C276FC"
EndIf

If Empty(AllTrim(cArqMd5))
	cArqMd5	:= "DE4F5EEEE5B4B32AA05CC45AE0C276FC"
EndIf

Aadd(aArqLstPaf,{cArqNome,cArqMd5})				

//Captura os arquivos das pasta SmartClient
For nX:= 1 to Len(aArqPAFSmart)
	cArqNome	:= Upper(AllTrim(aArqPAFSmart[nX][2]))
	cArqMd5	:= IIf(lHomolPAF, STBMd5File(cPathSmart + cArqNome),AllTrim(Upper(aArqPAFSmart[nX][1])))
	If Empty(AllTrim(cArqMd5)) 
		cArqMd5	:= AllTrim(Upper(aArqPAFSmart[nX][1]))
	EndIf	
	Aadd(aArqLstPaf,{cArqNome,cArqMd5})
Next nX

If File(cPathSmart + cArqLista)
	fErase(cPathSmart + cArqLista) 	//Regra do Requisito IX: Gerar o arquivo a cada inicializacao..
EndIf

//Cria o arquivo
nHandle := fCreate(cPathSmart + cArqLista)

//REGISTRO TIPO N1 - IDENTIFICAÇÃO DO DESENVOLVEDOR DO PAFECF:
cLinha	:= "N1"						// 01 - Tipo de registro 
cLinha	+= PADL( _CNPJTOT, 	14)		// 02 - CNPJ
cLinha 	+= PADR( _INSCEST,	14)		// 03 - Inscrição Estadual
cLinha	+= PADR( _INSCMUN, 	14)		// 04 - Inscrição Municipal 	
cLinha	+= PADR( _RAZSOC,	50)	+ CHR(10)+CHR(13)	// 05 - Razão Social
fWrite(nHandle,cLinha + Chr(10) )

//REGISTRO TIPO N2 - IDENTIFICAÇÃO DO PAF-ECF
cLinha	:= "N2"							// 01 - Tipo de registro 
cLinha	+= PADR( cNUMLAUDO, 	10)		// 02 - Laudo do PAFECF
cLinha	+= PADR( cModPaf,50)	// 03 - Nome do PAF-ECF
cLinha	+= PADR( cVerAplic,10)	+ CHR(10)+CHR(13)			// 04 - Versão do PAFECF
fWrite(nHandle,cLinha + Chr(10) )

//REGISTRO TIPO N3 - RELAÇÃO DOS EXECUTÁVEIS E SEUS CÓDIGOS DE AUTENTICAÇÃO (MD5):
For nX := 1 To Len(aArqLstPaf)
	cLinha 	:= "N3"							// 01 - Tipo de registro	
	cLinha	+= PADR(aArqLstPaf[nX][1],50)		// 02 - Nome do arquivo "executavel" * Conforme orientação Polimg, arquivos DLL´s deverão ser listados
	cLinha	+= PADR(aArqLstPaf[nX][2],32) + CHR(10)+CHR(13)	// 03 - Código de autenticação (MD-5)		
	fWrite(nHandle,cLinha + Chr(10) )	
Next nX

// REGISTRO TIPO N9 - TOTALIZAÇÃO DO ARQUIVO 
cLinha	:= "N9"								// 01 - Tipo de registro 
cLinha	+= PADL( _CNPJTOT, 	14)				// 02 - CNPJ
cLinha 	+= PADR( _INSCEST,	14)				// 03 - Inscrição Estadual
cLinha	+= ALLTRIM( StrZero(Len(aArqLstPaf),6) )	+ CHR(10)+CHR(13)// 04 - Total de registros tipo N3

fWrite(nHandle,cLinha + Chr(10) )
             
fClose(nHandle)                           

//(REQUISITO IX)
//Assina Arquivo conforme previsto para o PAF-ECF(Ato Cotepe): REGISTRO TIPO EAD - ASSINATURA DIGITAL
//O arquivo deverá ser gravado em disco rígido do computador do usuário, devendo o programa aplicativo informar o local da gravação.
//MsgRun("Arquivo com lista de arquivos autenticados(PAF-ECF):" + AllTrim(cPathSmart + "paflista.txt") ,, { || AllTrim(STBFMSignPaf(cPathSmart + "paflista.txt",.F.))} ) //"Arquivo com lista de arquivos autenticados(PAF-ECF):"
Processa({ || AllTrim(STBFMSignPaf(cPathSmart + "paflista.txt",.F.))}, STR0082 + AllTrim(cPathSmart + "paflista.txt") ) //"Arquivo com lista de arquivos autenticados(PAF-ECF):"

//Chama rotina para armazenar MD-5 do arquivo paflista.txt no arquivo criptografado, para utilizar na impressao do Cupom 
//Requisito IX: "...gravar o resultado no arquivo auxiliar criptografado" 
If FindFunction("STBGrvMd5Ls")
	STBGrvMd5Ls()
EndIf

Return Nil

//--------------------------------------------------------
/*{Protheus.doc} STBPConfig
Emite relatorio Gerencial com Parametros de Configuracao (PAF-ECF). Opcao "14" "Parametros de configuracao" 
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	.T. se conseguiu reposicionar.
@obs     	LjxPConfig
@sample
*/
//--------------------------------------------------------
Function STBPConfig(lPOS) 

Local cConteudo	:= ""					// Texto a ser impresso pelo ECF
Local lRet			:= .T.					// Retorno da funcao
Local lUsaTrocoSC	:= lHomolPaf .AND. LJAnalisaLeg(63)[1] //Verifica o troco em cartão para Santa Catarina
Local cPulaLinha	:= REPLICATE("-",48)	// Texto para separar as linhas
Local cVerAplic	:= ""					// Versao do Aplicativo Protheus
Local nMaxColuna	:= 48					// Quantidade de colunas por linha    
Local nCentraliza	:= 0					// Posicao para centralizar o texto 

cConteudo += cPulaLinha + CRLF

nCentraliza	:= INT( (nMaxColuna - Len(AllTrim(STR0083))) / 2) + Len(AllTrim(STR0083))
cConteudo += PadL( AllTrim(STR0083), nCentraliza ) + CRLF	//"PARAMETROS DE CONFIGURACAO"
  
cConteudo += STR0096 + STBPerfPAF() + CRLF //"Perfil de Requisitos...........: "                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 
cConteudo += STR0097+ SM0->M0_ESTCOB + CRLF	 //"Unidade de Federação...........: "
cConteudo += cPulaLinha + CRLF

If STBImpItMF( "LjxPConfig" , cConteudo , 1, lPOS ) <> 0
	If lPOS
		STFMessage("STxArqIdPaf", "STOP",STR0177) //"Erro ao conectar com a Impressora Fiscal "
		STFShowMessage("STxArqIdPaf")
	Else
		MsgStop(STR0177)
	EndIf
	lRet := .F.
EndIf

Return Nil

//--------------------------------------------------------
/*{Protheus.doc} STBImpItMF
Impressão dos Itens do Menu Fiscal por Relatorio Gerencial

@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	.T. se conseguiu reposicionar.
@obs     	LjxImpItMF
@sample
*/
//--------------------------------------------------------
Function STBImpItMF( cItem , cTexto , nVias, lPOS )
Local aTotalizadores := {}
Local cDirClient	:= GetClientDir()
Local cIndTotaliz	:= ""
Local nPos			:= 0
Local nRet			:= -1
Local lTplAbPend	:= HasTemplate("PCL") .AND. FindFunction("T_TpPclAPend")   //Indica que esta utilizando o template de posto e a Rotina de Abastecimentos Pendentes 
Local aPrinter		:= {}

DEFAULT cItem	:= ""
DEFAULT cTexto:= ""
DEFAULT nVias	:= 1

//aTotalizadores[1] = Item do Menu Fiscal
//aTotalizadores[2] = Indice do Relatorio Gerencial Cadastrado no ECF
//- Nao pega valor default para as chaves pois se não estiver cadastrado imprime um Rel Gerencial Comum
If SuperGetMV("MV_LJDAVOS",,.F.)
	AAdd(aTotalizadores , { "LjxDavEmt" 	, GetPvProfString("PAF-ECF","OrdemServico"	, "" /*"DAVOSS"*/	, cDirClient+"SIGALOJA.INI") })	   	
Else   	
	AAdd(aTotalizadores , { "LjxDavEmt" 	, GetPvProfString("PAF-ECF","DAV"			, "" /*"DAVS"*/		, cDirClient+"SIGALOJA.INI") })
EndIf
AAdd(aTotalizadores , { "LjxMeiPgto"	, GetPvProfString("PAF-ECF","MeiosPagto"	, "" /*"MEIOSPGTO"*/, cDirClient+"SIGALOJA.INI") })
AAdd(aTotalizadores , { "LjxPConfig"	, GetPvProfString("PAF-ECF","ParamConfig"	, "" /*"PARAMCFG"*/	, cDirClient+"SIGALOJA.INI") })
AAdd(aTotalizadores , { "LjxImpIdPE" 	, GetPvProfString("PAF-ECF","IdPaf"			, "" /*"IDPAF"*/	, cDirClient+"SIGALOJA.INI") })
AAdd(aTotalizadores , { "ImpRelECF"	    , GetPvProfString("PAF-ECF","DavEcf"		, "" /*"DAVECF"*/	, cDirClient+"SIGALOJA.INI") })

If lTplAbPend
	AAdd(aTotalizadores , {   "TpPclAPend"	, GetPvProfString("PAF-ECF","AbastePendente"	, "" /*"ABASTEPENDE"*/				, cDirClient+"SIGALOJA.INI") })
	AAdd(aTotalizadores , {   "TpPclEcfTo"	, GetPvProfString("PAF-ECF","Encerrantes"		, "" /*"Controle de Encerrantes"*/	, cDirClient+"SIGALOJA.INI") })
EndIf

Aadd(aTotalizadores , { "LojNfce" , GetPvProfString("PAF-ECF","danfenfce"		, "" /*"DanfeNfce"*/	, cDirClient+"SIGALOJA.INI") })

nPos := aScan( aTotalizadores , { |x| Upper(AllTrim(x[1])) == Upper(AllTrim(cItem))} )
cIndTotaliz := AllTrim(Upper(aTotalizadores[nPos][2]))

If lPOS
	
	If nPos > 0 .AND. !Empty(cIndTotaliz)
		aPrinter :=	STFFireEvent(	ProcName(0) 		,;	// Nome do processo
	 								"STMenuFiscReport",;	// Nome do evento
	 								{cTexto, nVias, cIndTotaliz} )
	 								
	Else	
		aPrinter :=	STFFireEvent(	ProcName(0) 		,;	// Nome do processo
	 								"STManagReportPrint",;	// Nome do evento
	 								{cTexto, nVias} )
	EndIf

	If Len(aPrinter) > 0
		nRet := aPrinter[1]
		
		If nRet == 0
			aPrinter := STFFireEvent( ProcName(0) ,; // Nome do processo
						"STManagReportPrint",;
						{"FechaRelatorioGerencial",;
						1})
		EndIf
	EndIf

Else	
	If nPos > 0 .AND. !Empty(cIndTotaliz)
		nRet := IFRelMFisc( nHdlECF , cIndTotaliz  , cTexto, nVias )
	Else
		nRet := IFRelGer( nHdlECF, cTexto, nVias )
	EndIf
EndIf


Return nRet

//--------------------------------------------------------
/*{Protheus.doc} STBTrcCard
Impressão dos Itens do Menu Fiscal por Relatorio Gerencial

@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	.T. se conseguiu reposicionar.
@obs     	LjxTrcCard
@sample
*/
//--------------------------------------------------------
Function STBTrcCard(dDataIni, dDataFim, cFile, lPOS, ;
						cWSServer, nHandle )
Local cLista	:= ""
Local cCabec	:= ""
Local cPath		:= ""
Local cConteudo	:= ""
Local cCnpj		:= ""
Local cStrAux	:= "" //Variavel auxiliar para efetuar as conversões, remover caractres, etc.
Local cNumFabEcf:= ""
Local cMFAdic	:= ""
Local cTipoEcf	:= ""
Local cMarcaEcf := ""
Local cModelEcf := ""
Local nValor	:= 0  
Local nX		:= 0
Local oWs 		:= WsFrtPafEcf():New() 
Local lRet		:= .T.    
Local nTotReg	:= 0
Local aRet		:= {}

Default dDataIni	:= dDataBase
Default dDataFim	:= dDataBase
Default cFile		:= "" 
Default nHandle	:= 0
Default cWSServer	:= ""

If !Empty(cWSServer)
	cWSServer	:= IIF(lPOS, AllTrim(STFGetStation("WSSRV")), AllTrim(LjGetStation("WSSRV")) )   
EndIf

If dDataIni > dDataFim
	If lPos
		STFMessage("STBTrcCard1", "STOP", STR0178)//"Data de início maior que a data final. Verifique"
		STFShowMessage("STBTrcCard1")
	Else
		MsgStop(STR0178)
	EndIf
	lRet := .F.
EndIf


If lRet
	//Verifica se o servidor de WS esta configurado
	If Empty(cWSServer)
		If lPos
			STFMessage("STBTrcCard2", "STOP", STR0179)//"O servidor de Web Services não está configurado nesta estação"
			STFShowMessage("STBTrcCard2")
		Else
			MsgStop(STR0179)
		EndIf
		lRet := .F.
	EndIf
	
	If lRet
		//Ajusta o caminho do servico
		oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
	
		//Executa o web service
		If lPos
			STFMessage("STBTrcCard3", "RUN", STR0004 + " -> LstTrcCard ", {||lRet := oWs:LstTrcCard(dDataIni,dDataFim, cEmpAnt, cFilAnt, lHomolPaf)}) // "Executando consulta na retaguarda"
			STFShowMessage("STBTrcCard3")
		Else
			LjMsgRun(STR0004 + " -> LstTrcCard ",,{|| lRet := oWs:LstTrcCard(dDataIni,dDataFim, cEmpAnt, cFilAnt, lHomolPaf) })
		EndIf
	EndIf

	If !lRet
		If lPos
			STFMessage("STBTrcCard4", "ALERT", STR0027)//"Data de início maior que a data final. Verifique"
			STFShowMessage("STBTrcCard4")
		Else
			MsgAlert(STR0027)
		EndIf
	EndIf
EndIf

If lRet	 
	
	If Len(oWs:oWsLstTrcCardResult:oWsTrcCrdList) == 0
		STFMessage("STBTrcCard5", "OK", STR0180)//"Não foram encontrados registros de Troco em Cartão para o período solicitado"
		STFShowMessage("STBTrcCard5")
		lRet := .F.
	ElseIf !oWs:oWsLstTrcCardResult:oWsTrcCrdList[1]:lUsaTroco
		STFMessage("STBTrcCard6", "OK", STR0181)//"Ative o troco em Cartão no ambiente da retaguarda: MV_LJTROCO com .T. e/ou crie o campo L1_TROCO1"
		STFShowMessage("STBTrcCard6")
	    lRet := .F.
	EndIf
		
	If lRet
		
		If nHandle < 0
			STFMessage("STBTrcCard7", "STOP", STR0002 +  cPath + cFile)//"Erro ao criar arquivo "
			STFShowMessage("STBTrcCard7")
			lRet := .F.
		Else
			cCnpj := PADR( SM0->M0_CGC, 14 ) //CNPJ   
			STBDadosEcf(lPOS)
			STBGetInfEcf("SERIE",@cNumFabEcf)
			STBGetInfEcf("24",@cMFAdic)
			STBGetInfEcf("25",@cTipoEcf)
			STBGetInfEcf("26",@cMarcaEcf)
			nX := At(" ",cMarcaEcf)
			cMarcaEcf := SubStr(cMarcaEcf,1,nX-1)
			
			STBGetInfEcf("27",@cModelEcf)

			For nX := 1 to Len(oWs:oWsLstTrcCardResult:oWsTrcCrdList)		 
				cStrAux := AllTrim(oWs:oWsLstTrcCardResult:oWsTrcCrdList[nX]:cCnpjAdm)
				If !Empty(cStrAux)
					cStrAux := StrTran(cStrAux,".","")
					cStrAux := StrTran(cStrAux,"/","")
					cStrAux := StrTran(cStrAux,"-","")
					cStrAux := Replicate("0", 14-Len(cStrAux)) + cStrAux
				Else
				    cStrAux := StrZero(0,14,0)
				EndIf  
				
				cConteudo  := "H2"
				cConteudo += PADR( cStrAux , 14 )

				cConteudo += PADR( cNumFabEcf, 20 )	//Numero de fabricação do ECF
				cConteudo += PADR( cMFAdic , 1 )	//Letra indicativa de MF adicional
				cConteudo += PADR( cTipoEcf, 7 )	//Tipo de ECF
				cConteudo += PADR( cMarcaEcf, 20 )	//Marca do ECF
				
				If lHomolPaf .And. !oWs:oWsLstTrcCardResult:oWsTrcCrdList[nX]:LPAFMD5OK 
			    	cModelEcf := StrTran(PadR(cModelEcf, 20), " " , "?")   
			    Else
			    	cConteudo += PADR( cModelEcf, 20 )	//Modelo do ECF 
			    EndIf
				
				cConteudo += PADR(AllTrim(oWs:oWsLstTrcCardResult:oWsTrcCrdList[nX]:cCOO),9)
				cConteudo += PADR(AllTrim(oWs:oWsLstTrcCardResult:oWsTrcCrdList[nX]:cCCF),9)				
				
				nValor := oWs:oWsLstTrcCardResult:oWsTrcCrdList[nX]:nTroco
				cStrAux:= PadL(StrTran(StrTran(AllTrim(Str(nValor)), "." , ""),"," , ""),  13, "0")
				cConteudo += PADR(cStrAux,13)
				
				cConteudo += PADR(Dtos(oWs:oWsLstTrcCardResult:oWsTrcCrdList[nX]:dDtEmissao),8)		//11 - Data do Troco (formato aaaammdd)
				
				cStrAux := AllTrim(oWs:oWsLstTrcCardResult:oWsTrcCrdList[nX]:cCpfCli)
				cStrAux:= StrTran(StrTran(cStrAux , "." , ""), "-" , "")

				If Empty(cStrAux)
					Loop
				EndIf
				
				cConteudo += PADR(PadL(cStrAux, 14, "0"), 14) // 12 - CPF do adquirente do título de capitalização ou do doador
				cConteudo += PADR(AllTrim(oWs:oWsLstTrcCardResult:oWsTrcCrdList[nX]:cTitulo), 7 ) // 13 - Número do titulo de capitalização 
				
				cStrAux	:= AllTrim(oWs:oWsLstTrcCardResult:oWsTrcCrdList[nX]:cCnpjEnti) // 14 - CNPJ da entidade recebedora da doação
				cStrAux	:= StrTran(StrTran(StrTran(cStrAux , "." , ""), "-" , ""),"/","") 
				cConteudo += PADR(PadL(cStrAux, 14, "0"), 14)

				cConteudo += CHR(13) + CHR(10)
				FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			Next nX

			lRet := .T.
		EndIf
	EndIf
EndIf

Return lRet

//--------------------------------------------------------
/*{Protheus.doc} STBAsc2Hex
Converte um texto com caracteres ASCII em texto com caracteres HEXA.

@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	cResult - Resultado da conversao
@obs     	LjAsc2Hex
@sample
*/
//--------------------------------------------------------
Function STBAsc2Hex(cString)

Local nX     	:= 1 
Local cResult	:= ""
Local nVal		:= 0

For nX := 1 to Len(cString)
	nVal 	:= Asc(SubStr(cString,nX,1))
	cResult += STFDec2Hex(nVal)
Next nX     

cResult := Lower(cResult)

Return cResult

//--------------------------------------------------------
/*{Protheus.doc} STBPAFMD5
PAF-ECF

@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	cPafMd5 - valor(PAFMD5) para validacao do Registro(PAF-ECF)
@obs     	LjxPAFMD5
@sample
*/
//--------------------------------------------------------
Function STBPAFMD5(cAlias , cDadoAdic , cTipo)    

Local cPafMd5	:= ""

If FindFunction("LjxPAFMD5") 
	cPafMd5 := LjxPAFMD5(cAlias , cDadoAdic , cTipo)
Else
	STFMessage("STBPAFMD51", "STOPPOPUP", "Atualize o fonte LOJXFUND")
	STFShowMessage("STBPAFMD51")
EndIf

Return cPafMd5

//--------------------------------------------------------
/*{Protheus.doc} STBBuscaTotECF
Busca o codigo do Totalizador no ECF

@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	
@obs     	STBBuscaTotECF
@sample
*/
//------------------------------------------------------
Static Function STBBuscaTotECF( cImposto, lPOS, aAlq )
Local cRet := ""
Local aAux := {}
Local nPos := 0
Local nAux := 0
Local cTpImp	:= IIF("T" $ cImposto , "ICMS", IIF( "S" $ cImposto,"ISS",""))   
Local aRet		:= {}
Local aDados	:= {} 
Local lOnlyMenuFiscal := Iif(lPos,STFGetCfg( "lOnlyMenuFiscal" ),.F.)
Local aAliqICM:= {}
Local aAliqISS:= {}
Local nC		:= 0   

If ValType(aAlq) == "U" //Len(aAlq) == 0  
	aAlq := aClone(aAliquotas)
EndIf

If lOnlyMenuFiscal  .OR. Len(aAlq) > 0

	If Len(aAliquotas) == 0
		STBLeArq( .F. , @aAliquotas)
	EndIf
	
	If (nPos := AScan(aAlq, { |x| AllTrim(x[2]) == AllTrim(cImposto) } ) ) > 0
	
	
		cImposto := AllTrim(aAlq[nPos, 1]) + cImposto	
	EndIf
	
 Else
	If lPos .And. Len(aAliquotas)== 0
	           aDados := {space(100)} 
	           aRet := STFFireEvent(	ProcName(0) ,;		// Nome do processo
	 									"STGetAliq"																,;		// Nome do evento 
	 									aDados )
	 													  
	 		   If Len(aRet) > 0 .AND. aRet[1] == 0  .AND. Len(aDados) > 0 
	 		   	
	 		   		If At("," , aDados[1] ) > 0
	 		   			aDados[1] := AllTrim(Substr(aDados[1], At("," , aDados[1] )+ 1) )
	 		   		EndIf
	 		   		
	 		   		aAliqICM := StrTokArr( aDados[1] , "|" )
	 														 
	           		aDados := {space(100)} 
	           		aRet := STFFireEvent(	ProcName(0) ,;		// Nome do processo
	             						"STGetAliISS",;	
	 			                         aDados )   
	 			    If Len(aRet) > 0 .AND. aRet[1] == 0  .AND. Len(aDados) > 0
	 			    
		 		   		If At("," , aDados[1] ) > 0
		 		   			aDados[1] := AllTrim(Substr(aDados[1], At("," , aDados[1] )+ 1) )
		 		   		EndIf 
		 		   			 			    
	 			    	 aAliqISS := StrTokArr( aDados[1] , "|" )
	
	 			    EndIf                     
	 
	 				
	 			EndIf
	 			
	      	aEval(aAliqICM, { |a| IIF(Val(a) > 0, (nC := nC + 1, aAdd(aAliquotas, {StrZero(nC, 2), "T"+StrTran(StrZero( Val(a), 5,2), ".") } )), NIL )})  
	      	nC := 0
	      	aEval(aAliqISS, { |a| IIF(Val(a) > 0, (nC := nC + 1, aAdd(aAliquotas, {StrZero(nC, 2), "S"+StrTran(StrZero( Val(a), 5,2), ".")} )), NIL )})
	      	
	     STBLeArq( .T. , aAliquotas)
	
	EndIf
	
	If !Empty(cTpImp)
		nAux := Val( SubStr(cImposto, 2, 2) + "." + SubStr(cImposto, 4, 2) )
	 	If lPOS
	 		aRet := STFFireEvent( ProcName(0) , "STSetAliq" , { cTpImp, aDados} )
	 		If Len(aRet) > 1 .AND. aRet[1] == 0
	 			aAux := aClone(aDados)    //mudar para stategy
	 		EndIf
	 	Else 
	 	    aAux := LjSetAliq( cTpImp )
	 	EndIf
	 	nPos := aScan( aAux, {|x| x[1] == nAux } )   
		cImposto := StrZero( nPos, 2 ) + cImposto
	EndIf

EndIf

Return cImposto

//-------------------------------------------------------- 
/*{Protheus.doc} STBFMDtoC
Realiza conversao de data para caracter.

@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	cRet : retorna data transformada em tipo caracter
@obs     	LjxEDtoC
@sample
*/
//--------------------------------------------------------
Static Function STBFMDtoC( xValor )
Local cValor := ""

 If ValType(xValor) == "D"
 	cValor :=	Dtos(xValor)
ElseIf ValType(xValor) == "C"
 	If Empty(AllTrim(xValor))
 		cValor := ""
 	Else
 		cValor := Dtos(stod(xValor))
 	EndIf
EndIf

Return cValor

//--------------------------------------------------------
/*{Protheus.doc} STBGetB0Prv
Se o preco do produto na tabela SB1 for zerado, utilizamos o preco da tabela SB0.

@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	nPreco - Valor do produto, segundo a tabela de preco (MV_TABPAD)
@obs     	LjGetB0Prv
@sample
*/
//--------------------------------------------------------
Static Function STBGetB0Prv(cCod, cTabPreco)

Local aArea		:= GetArea()
Local nPreco	:= 0	//preco do produto, conforme a tabela de preco

Default cCod		:= ""
Default cTabPreco	:= SuperGetMV("MV_TABPAD",,"1")

cTabPreco := AllTrim(cTabPreco)

DbSelectArea("SB0")
SB0->( DbSetOrder(1) )	//B0_FILIAL + B0_COD
If SB0->( DbSeek(xFilial("SB0") + cCod) )
	nPreco := &("B0_PRV" + cTabPreco)
EndIf

RestArea( aArea )

Return nPreco
                                
//--------------------------------------------------------
/*{Protheus.doc} STBMd5File
Recebe Arquivo com Path para calculo do codigo MD-5 

@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	cRet - Codigo MD-5 do arquivo	
@obs     	LjxMd5File
*/
//--------------------------------------------------------
Function STBMd5File( cFile )

Local cMd5File		:= "MD5FILE"					// Nome da Rotina para calcular MD5
Local lMd5File		:= FindFunction("Md5File")		// Verifica se binario possui a rotina
Local cRet			:= ""
Local aAttrib		:= {}

DEFAULT cFile 		:= ""

If lMd5File
                
	cFile := Alltrim(cFile)
	
	If File(cFile)  
		cRet := &cMd5File.(cFile,2) //Retorna Chave MD5 do arquivo
		
		//Function MD5FILE retorna vazio quando atributo do arquivo somente leitura, verifica se arquivo somente leitura e envia mensagem
		If Empty(cRet) .AND. FindFunction("Directory")
			
			aAttrib := Directory( cFile )
			
			If !Empty(aAttrib) .AND. "R" $ aAttrib[1][5] 
				STFMessage("STBMd5File1", "STOPPOPUP", STR0182 + CHR(13) + ;	//"Não foi possível extrair código MD-5 do arquivo:"#"Remova o atributo Somente Leitura do arquivo"
														cFile + CHR(13) +;
														STR0183)
				STFShowMessage("STBMd5File1")
			
			EndIf
		EndIf
    Else
	   STFMessage("STBMd5File2","STOP" , STR0184 + cFile ) //"Não foi possível localizar o arquivo:" 
	   STFShowMessage("STBMd5File2")
	EndIf  
Else       
	//"O binário está desatualizado. Por favor, realize o update da referência 090818P ou atualize o binário para a referência igual ou superior a 100601A."
	STFMessage("STBMd5File3","STOP" , STR0038) //"Não foi possível localizar o arquivo:" 
	STFShowMessage("STBMd5File3")
EndIf

Return Upper(cRet)

//--------------------------------------------------------
/*{Protheus.doc} STBFMGetFile
PAF-ECF

@param1		cPathOri 	- Path do arquivo no server que sera acessado via RPC;
@param2		cFileOri 	- Nome do arquivo no server que sera acessado via RPC;
@param3		cPathDest	- Path local onde sera gerado o arquivo;  
@param4		cFileDest 	- Nome do arquivo que ser gerado;
@param5		lDelOri 	- Apos a leitura se deve excluir o arquivo origem	

@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	lRet	
@obs     	LjxGetFile
*/
//--------------------------------------------------------
Static Function STBFMGetFile( cPathOri, cFileOri, cPathDest, cFileDest, ;
						lDelOri,	lPOS )
Local lRet 			:= .F.                      
Local aRet			:= {}
Local aBuffer		:= {}
Local lContinua		:= .T.
Local oRPCServer
Local cRPCServer	:= ""
Local nRPCPort      := 0
Local cRPCEnv       := ""
Local nPos			:= 0
Local nHandle		:= 0
Local nX			:= 0      
Local nMaxLength	:= 1022	//Tamanho máximo da linha
Local cMsgErro		:= ""

Local cRPCEmp       := ""
Local cRPCFil       := ""
Local lProssegue	  := ""
Local aParamPerg	  := {}

Default cFileOri		:= ""		//Nome do arquivo no server que sera acessado via RPC
Default cPathOri		:= ""		//Path do arquivo no server que sera acessado via RPC

Default cFileDest		:= ""		//Nome do arquivo local que gerado
Default cPathDest		:= ""		//Path do arquivo local                    

Default lDelOri		:= .F.		//Sinaliza se apos a leitura devera excluir o arquivo no server

If !lPOS
	aRet := LjGetStation({"RPCSRV", "RPCPORT", "RPCENV", "RPCEMP","RPCFIL" })
Else 
	aRet := STFGetStation({"RPCSRV", "RPCPORT", "RPCENV", "RPCEMP","RPCFIL" })
EndIf                 
//Apaga destino caso já exista
If File(cFileDest)
	FErase(cFileDest)
EndIf   


If !lPOS               

	cRPCServer	:= aRet[1]
	nRPCPort	:= Val(aRet[2])
	cRPCEnv		:= aRet[3]	
	
	cRPCEmp     := aRet[4]	
	cRPCFil     := aRet[5]	
	
	oRPCServer:=FwRpc():New( cRPCServer, nRPCPort , cRpcEnv ) 
	                                
	oRPCServer:SetRetryConnect(1)   
	
	If !oRPCServer:Connect( cRPCServer, nRPCPort )
		lContinua := .F.
	EndIf 
	
	While lContinua
		oRPCServer:CallProc("RPCSetType", 3 )
		oRPCServer:SetEnv(cRPCEmp, cRPCFil)
		aBuffer := oRPCServer:CallProc( 'LjxReadFile', cPathOri, cFileOri, nPos, lDelOri )
		If ValType(aBuffer) == "A"
			//Grava conteudo de aBuffer no arquivo destino
			If Len(aBuffer) > 1 
				If nHandle == 0
					nHandle := FCREATE(cPathDest + cFileDest)
				EndIf
			    
				For nX := 1 To Len(aBuffer)-1       
					//Escreve linha e adiciona caracter de fim de linha quando for o caso
					If Len(aBuffer[nX]) <= nMaxLength 
						fWrite(nHandle,aBuffer[nX]+Chr(13)+Chr(10))
					Else 
						fWrite(nHandle,aBuffer[nX]) 
					EndIf
			
				Next nX         		
			ElseIf Len(aBuffer) == 1 //Retorna uma posicao com a mensagem de erro no Server(RPC)
				MsgStop(aBuffer[1])
			EndIf
			nPos		:= Val(aBuffer[Len(aBuffer)])
			lContinua 	:= IIF( nPos > 0, .T., .F. )  //Quando arquivo maior que 32kb, realiza leitura em partes		
		Else                 
			lContinua := .F.
			cMsgErro := STR0185	//"Funcao LjxReadFile não retornou conteúdo da Retaguarda. Verifique se o Arquivo origem foi gerado:"
			cMsgErro += cPathOri
			cMsgErro += cFileOri
			
			If !IsBlind()     
				MsgAlert(cMsgErro)  	
			Else
				Conout(cMsgErro)  	
			EndIf						
		EndIf                                           
	End
Else

	While lContinua
	
		aParamPerg := {cPathOri, cFileOri, nPos, lDelOri}
	
		lProssegue := STBRemoteExecute(	"LjxReadFile"		,;
										aParamPerg 	,;
										Nil				,;
										.F. 			,;
										@aBuffer			)   

		lContinua := lProssegue
		
		If lHomolPaf
			If lProssegue
				ConOut("Execução com sucesso  - LjxReadFile")
			Else
				ConOut("erro na execução - LjxReadFile")
			EndIf 
		EndIf
	

		If ValType(aBuffer) == "A"
			//Grava conteudo de aBuffer no arquivo destino
			If Len(aBuffer) > 1 
				If nHandle == 0
					nHandle := FCREATE(cPathDest + cFileDest)
				EndIf
			    
				For nX := 1 To Len(aBuffer)-1       
					//Escreve linha e adiciona caracter de fim de linha quando for o caso
					If Len(aBuffer[nX]) <= nMaxLength 
						fWrite(nHandle,aBuffer[nX]+Chr(13)+Chr(10))
					Else 
						fWrite(nHandle,aBuffer[nX]) 
					EndIf
			
				Next nX         		
			ElseIf Len(aBuffer) == 1 //Retorna uma posicao com a mensagem de erro no Server(RPC)
				MsgStop(aBuffer[1])
			EndIf
			nPos := 0
			If Len(aBuffer) > 0
				nPos		:= Val(aBuffer[Len(aBuffer)])
			EndIf
			lContinua 	:= IIF( nPos > 0, .T., .F. )  //Quando arquivo maior que 32kb, realiza leitura em partes		
		Else                 
			lContinua := .F.
			cMsgErro := STR0185 	//"Funcao LjxReadFile não retornou conteúdo da Retaguarda. Verifique se o Arquivo origem foi gerado:"
			cMsgErro += cPathOri
			cMsgErro += cFileOri
			
			If !IsBlind()     
				MsgAlert(cMsgErro)  	
			Else
				Conout(cMsgErro)  	
			EndIf						
		EndIf                                           
	End


EndIf
	
//Fecha arquivo 
If nHandle > 0
	fClose(nHandle)   
	lRet := .T.
EndIf

Return lRet  

//--------------------------------------------------------
/*{Protheus.doc} STBIsCupOpen
Verifica se o cupom está aberto
@param1		lPOS 	- PDV POS?
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	lRet  - Cupom aberto?	
@obs     	STBIsCupOpen
*/
//--------------------------------------------------------
Static Function STBIsCupOpen(lPOS)
Local lRet := .F. 
Local cRetorno := ""
Local aRetPrinter := {}

If lPOS
	aRetPrinter := STFFireEvent( ProcName(0),"STPrinterStatus",{"5",""}) // Verifica Cupom Fechado 
	
	lRet := ( Len(aRetPrinter) > 0 .AND. ValType(aRetPrinter[1]) == "N"	.AND. aRetPrinter[1] == 7 )	
Else   
	nRet := IFStatus(nHdlECF, '5', @cRetorno)
	lRet :=  nRet == 7 
EndIf

Return lRet                                                                                                                                                                                                                  


//-------------------------------------------------------------------
/*/{Protheus.doc} STWFMLX
imprimir leitura X - Opcao "01" "LX"
@param 	oNewTEF - Objeto TEF
@author  Varejo
@version P11.8
@since   29/03/2012
@return  Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STWFMLX(lPos)
Local lTplAbPend := HasTemplate("PCL") .AND. FindFunction("T_TpPclAPend")   //Indica que esta utilizando o template de posto e a Rotina de Abastecimentos Pendentes 

Default lPos := .F.

If lPos
	If STFProFile(21)[1]
		STBReadingX()
	EndIf
Else
	FR271CPrintLeitX()
Endif

STBLeRelGer(lPOS)

If lTplAbPend
	T_TpPclEcfTo(dDatabase)
EndIf				

Return Nil     


//-------------------------------------------------------------------
/*{Protheus.doc} STITelMenFis
Realiza a montagem da tela, referente ao menu fiscal, para que possa ser solicitado os dados para o usuário.

@param 	oNewTEF - Objeto TEF
@author  Varejo
@version P11.8
@since   29/03/2012
@return  Nil
@obs     
@sample
*/
//-------------------------------------------------------------------
Static Function STITelMenFis(	cTitulo	, cOpcao	, dDataIni	, dDataFim	,;
									cContIni	, cContFim	, cPDV		, lArqTxt	,;
									lAto1704	, lPOS		, nTipoMF	, cCpfCnpj,;
									lCheckPDV	)
Local oDlg
Local oDataIni                     // Objeto para a Data Inicial
Local oDataFim                     // Objeto para a Data Final
Local oContIni                     // Objeto para o Contador Inicial
Local oContFim                     // Objeto para o Contador Final
Local oPDV                         // Objeto para o PDV
Local oChkBox					   // Objeto para o Checkbox
Local oChkBoxAto				   // Objeto para o Checkbox
Local oCPFCNPJ					// Objeto que guarda o número do CPF/CNPJ
Local oMes						//Objeto do Mes da seleção
Local oAno						//Obejto do ano da seleção
Local oWS						   // Objeto do WebService
Local lRetValue                    // Retorno da janela
Local cWsServer					   // Server do WS configurado 
Local lRet						   // Retorno no WS   
Local oTipo		:= NIL             // Objeto da rotina
Local aMeses	:= {}
Local aAno		:= {}
Local cMes		:= ""
Local nAno		:= 0
Local nX		:= 0
Local cMskCont	:= "@K 9999"
Local oCheckBox	:= Nil

Default dDataIni 	:= CTOD("")        	// Data Inicial da Memoria Fiscal
Default dDataFim 	:= CTOD("")        	// Data Final da Memoria Fiscal
Default cContIni 	:= SPACE(04)       	// Contador Inicial da Memoria Fiscal
Default cContFim 	:= SPACE(04)       	// Contador Final da Memoria Fiscal
Default cPDV     	:= SPACE(04)       	// Numero do PDV
Default lArqTxt		:= .F.             	// Indica se gera arquivo texto
Default lAto1704	:= .F.				// Indica se gera Ato Cotepe 17/04 para LMFC     
Default nTipoMF		:= 1
Default lPOS		:= .F.
Default cCpfCnpj	:= Space(14)			//Número do CPF/CNPJ
Default lCheckPDV	:= .F.					

	DEFINE MSDIALOG oDlg FROM  15,6 TO 260,300 TITLE cTitulo PIXEL
	
	If !cOpcao == "26"	
		@ 013,008 SAY  	STR0186			   			SIZE 035, 007 OF oDlg PIXEL //"Periodo De"
		@ 011,050 MSGET oDataIni VAR dDataIni       PICTURE "@E 99/99/99" SIZE 050, 10 OF oDlg PIXEL
		
		@ 033,008 SAY   STR0187			    		SIZE 035, 007 OF oDlg PIXEL //"Periodo Ate"
		@ 031,050 MSGET oDataFim VAR dDataFim       PICTURE "@E 99/99/99" SIZE 050, 10 OF oDlg PIXEL

		If cOpcao == "22"
			@ 053,008 CHECKBOX oCheckBox VAR lCheckPDV PROMPT STR0240  SIZE 60,08 ; // "Somente deste PDV (Apos Redução Z)"
			VALID ((lCheckPDV .And. MsgYesNo(STR0239)) .Or.; //"Caso a redução Z não tenha sido realizada, o arquivo pode ser gerado com inconsistencias. Deseja continuar?"
					!lCheckPDV) ;
			OF oDlg PIXEL
		EndIf 

	EndIf
	
	Do Case
		Case (cOpcao == "02" .Or. cOpcao == "03" .Or. cOpcao == "27")  .or. ( cOpcao == "19"  .OR.  cOpcao == "20")
			
			If cOpcao == "27"
				cContIni := space(6)
				cContFim := space(6)
				cMskCont := "@K 999999"
			EndIf
			
			@ 053,008 SAY   STR0188		       			SIZE 035, 007 OF oDlg PIXEL //"Contador Ini"
			@ 051,050 MSGET oContIni VAR cContIni       PICTURE cMskCont SIZE 050, 10 OF oDlg PIXEL
			
			@ 073,008 SAY   STR0189		  				SIZE 035, 007 OF oDlg PIXEL //"Contador Final"
			@ 071,050 MSGET oContFim VAR cContFim       PICTURE cMskCont SIZE 050, 10 OF oDlg PIXEL
			
			If cOpcao == "27"
				lAto1704 := .T.
			EndIf
			
			If cOpcao <> "19" .AND. cOpcao <> "20" .And. cOpcao <> '27'			

				@ 093,008 CheckBox oChkBox Var lArqTxt Prompt STR0190 Size 105,008 PIXEL OF oDlg //"Saida em disco"

				If cOpcao == "02"
					@ 105,008 CheckBox oChkBoxAto Var lAto1704 Prompt STR0191 Size 105,008 PIXEL OF oDlg //"Ato Cotepe 17/04" 
				EndIf
				
			ElseIf cOpcao == "19"
	        	@ 093, 008 RADIO oTipo VAR nTipoMF SIZE 105,008 PROMPT STR0192, STR0193 OF oDlg //"Leitura Completa"###"Leitura Simplificada"
			Else
				If !(cOpcao == '27')  //"20"
					lArqTxt := .T.
				EndIf
			EndIf
			
			
		Case cOpcao == "04" .Or. cOpcao == "05" .or.  cOpcao == "21" .Or. cOpcao == "11" 
			cMskCont := "@K 999999"
			cContIni := space(6)
			cContFim := space(6)
			@ 053,008 SAY   STR0194		          		SIZE 035, 007 OF oDlg PIXEL //"COO Ini"
			@ 051,050 MSGET oContIni VAR cContIni       PICTURE cMskCont SIZE 050, 10 OF oDlg PIXEL
			
			@ 073,008 SAY  STR0195		            	SIZE 035, 007 OF oDlg PIXEL //"COO Final"
			@ 071,050 MSGET oContFim VAR cContFim       PICTURE cMskCont SIZE 050, 10 OF oDlg PIXEL
			
		Case cOpcao == "08"
			
			oWS 		:= WsFrtPafEcf():New()
			cWSServer	:= AllTrim(IF(lPOS, STFGetStation("WSSRV"),LjGetStation("WSSRV") ))

			//Ajusta o caminho do servico
			oWs:_URL := "http://"+cWSServer+"/FRTPAFECF.apw"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executa o web service³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			STFMessage("STITelMenFis1", "RUN", STR0004, {||lRet := oWs:LstPdvs(cEmpAnt, cFilAnt, ,lHomolPaf)}) //"Executando consulta na retaguarda"
			STFShowMessage("STITelMenFis1")

			If !lRet 
				MsgStop(STR0005 + ":LstPdvs" ) //"Erro na execução do WebService"
				oWs := Nil  
				Return Nil
			EndIf
			
			@ 053,008 SAY   "PDV"		           		  SIZE 035, 007 OF oDlg PIXEL //"PDV"
			//@ 051,050 MSGET oPDV     VAR cPDV           PICTURE "@E 9999" SIZE 050, 10 OF oDlg PIXEL
			@ 051,050 COMBOBOX oPDV VAR cPDV ITEMS oWS:oWsLstPdvsResult:cString  SIZE 50,10 OF oDlg PIXEL
			

		Case cOpcao == "10"
			
			@ 053,008 CheckBox oChkBox Var lArqTxt Prompt STR0196 Size 105,008 PIXEL OF oDlg //"Geração de arquivo texto"
		
		Case cOpcao == "26" //"Vendas Identificadas pelo CPF/CNPJ"
			
			aMeses := {"Janeiro","Fevereiro","Março","Abril","Maio","Junho","Julho","Agosto","Setembro","Outubro","Novembro","Dezembro"}
			
			@ 013,008 SAY  	"Mês"			   			SIZE 035, 007 OF oDlg PIXEL //"Mes"
			@ 011,050 COMBOBOX oMes VAR cMes ITEMS aMeses SIZE 50, 10 OF oDlg PIXEL
			
			@ 033,008 SAY   "Ano"			    		SIZE 035, 007 OF oDlg PIXEL //"Ano"
			@ 031,050 MSGET oAno VAR nAno  PICTURE "@E 9999" SIZE 50, 10 OF oDlg PIXEL
		    
			@ 053,008 SAY   "CPF/CNPJ"		       		SIZE 035,007 OF oDlg PIXEL									//"CPF/CNPJ:"
			@ 051,050 MSGET oCPFCNPJ VAR cCpfCnpj       PICTURE "@K 99999999999999" SIZE 55,10 OF oDlg PIXEL
	EndCase
				
	DEFINE 	SBUTTON   oBtnOk     ;
            FROM      110, 087   ;
            TYPE      1          ;
            ENABLE OF oDlg       ;
            ACTION    ( lRetValue := .T., oDlg:End() )
	
	DEFINE 	SBUTTON   oBtnCancel ;
            FROM      110, 115   ;
            TYPE      2          ;
            ENABLE OF oDlg       ;
            ACTION    ( lRetValue := .F., oDlg:End() )
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	If !lRetValue	    
		dDataIni := CTOD("")
		dDataFim := CTOD("")
		cContIni := SPACE(04)
		cContFim := SPACE(04)
		cPDV     := SPACE(04)
		cCpfCnpj := Space(14)
	Else
		If (cOpcao == "26") .And. !Empty(cMes) .And. (nAno > 0)
	    	nX := 0
	    	nX := Ascan(aMeses,cMes)

	    	If nX > 0
	    		dDataIni := CTOD('01/'+StrZero(nX,2)+'/'+cValToChar(nAno))
	    		dDataFim := LastDay(dDataIni,0)
	    	EndIf
	    EndIf
	EndIf    
	
Return lRetValue
								
//-------------------------------------------------------------------
/*/{Protheus.doc}STWFMLMF
Opcao "02" "LMFC"
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STWFMLMF( cOpcao, lPOS )
Local dDataIni  	:= CTOD("")        	// Data Inicial da Memoria Fiscal
Local dDataFim  	:= CTOD("")        	// Data Final da Memoria Fiscal
Local cContIni  	:= SPACE(04)       	// Contador Inicial da Memoria Fiscal
Local cContFim  	:= SPACE(04)       	// Contador Final da Memoria Fiscal
Local lArqTxt		:= .F.         		// Indica se sera gerado arquivo texto
Local lAto1704	:= .F.					// Gera Ato Cotepe
Local cChPriv		:= ""				// Cahave primaria
Local cChPubl 	:= ""					// Chave publica
Local cPath		:= ""					// Caminho
Local cSeriePDV	:= ""					// Serie PDV
Local cFile		:= ""    				// Arquivo
Local cFileTmp	:= "c:\tmp.txt"			// Arquivo temporario
Local aRet		:= {}                   // Retorno do Strategy
Local aDados	:= {}                   // Dados do Strategy
Local cPathDLLArq := ""                 // Path do Arquivo 
Local nI		:= 0                    //Contador
Local lLinux	:= (GetRemoteType() == REMOTE_LINUX) //Remote Linux?
Local cSep 		:= Iif( lLinux, "/", "\" ) 	//Separador de Diretorio
Local aArqsDir  := {}                   // Diretorio
Local lRet		:= .T.                  // Retorno de execução
Local cTipoMem	:= "C"                  // Tipo da Memoria 
Local cDescrMen := STR0197          // Completa Descrição do tipo da Memoria
Local nTipoMem	:= 1                    // Tipo de Memoria

DEFAULT cOpcao	:= SPACE(02)       	// Opção a ser selecionada pelo usuário   

If cOpcao == "03"

	cTipoMem	:= "S" 
	cDescrMen := STR198  //Simplificada
	nTipoMem := 2  
	
ElseIf Val(cOpcao) >= 19  

	cTipoMem	:= ""
	cDescrMen	:= ""

EndIf

If STITelMenFis( STR0199 + cDescrMen, cOpcao, 	@dDataIni, @dDataFim, ;
				@cContIni, 					@cContFim,			 ,@lArqTxt, ;
				@lAto1704, 						lPOS ,		@nTipoMem) //"Memoria Fiscal"						    
	
	If nTipoMem == 2     
		cTipoMem	:= "S" 
		cDescrMem := STR0198 //"Simplificada"
	Else
		cTipoMem	:= "C" 
		cDescrMem := STR0197 //"Completa"
	EndIf
	
	If lAto1704
		cChPriv := 'CHAVEPUBLICA'
		cChPubl	:= 'CHAVEPRIVADA'
								
		STBFMGerPath( @cPath )
		 
		If lPOS
			aDados := {Space(30), Nil}
			aRet := STFFireEvent( ProcName(0), "StGetSerie", aDados )
		
			If Len(aRet) > 0 .AND. aRet[1] == 0 .AND. Len(aDados) > 0 .AND. !Empty(aDados[1])
				cSeriePDV := AllTrim(aDados[1])
			ElseIf Len(aRet) = 0 .OR. aRet[1] <> 0
				lRet := .F.
				STFMessage(ProcName(),"STOP",STR0200) //"Erro na comunicação com o ECF."
				STFShowMessage(ProcName())
			EndIf  
		Else 
			IFPegSerie(nHdlECF, @cSeriePDV)
		EndIf
		
		If lRet						
			cFile := cSeriePDV
			cFile += "_" + SubStr(DTOS(dDataIni),7,2) + SubStr(DTOS(dDataIni),5,2) + SubStr(DTOS(dDataIni),3,2)
			cFile += "_" + SubStr(DTOS(dDataFim),7,2) + SubStr(DTOS(dDataFim),5,2) + SubStr(DTOS(dDataFim),3,2)
		
			//Gera arquivo pelo ECF	
			If lPOS
				STFMessage("STWFMLMF1","RUN", STR0201,{ || STFFireEvent(ProcName(0), "STArqMFD", { DTOC(dDataIni), DTOC(dDataFim), cContIni,cContFim,; //"Gerando Arquivo..."
														 		cChPriv, cChPubl, cPath, cFile + '.TXT' })})     //"Gerando Arquivo..."
				STFShowMessage("STWFMLMF1")

			Else 
				STFMessage("STWFMLMF2","RUN", STR0201,{ || lRet := IFArqMFD(nHdlECF, DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim, cPath+cFile) } ) //"Gerando Arquivo..."
				STFShowMessage("STWFMLMF2")
			EndIf
				
			cPathDLLArq := GetPvProfString("PAF-ECF", "PathArqMFD", cPath , GetClientDir() + "sigaloja.ini") // Pega chave do SIGALOJA.INI onde o arquivo MFD do ECF é gerado
			cPathDLLArq := AllTrim(cPathDLLArq)
   			If !Subs(cPathDLLArq,Len(cPathDLLArq)-1,1) == cSep
   				cPathDLLArq := cPathDLLArq + cSep
   			EndIf
   					    	
    		If lLinux							   
				If At(":",cPathDLLArq) == 0 .AND. !Empty(cPathDLLArq)
					cPathDLLArq := "i:"+cPathDLLArq
			   Endif
			Endif	 

			aArqsDir := Directory(cPathDLLArq + "*.TXT")   //Lista os arquivos .TXT do diretorio
			For nI:= 1 To Len(aArqsDir)
				If Upper(cSeriePDV) $ Upper(aArqsDir[nI][F_NAME]) //Pega o arquivo que possui a serie, arquivo criado pelo ECF nao possui o mesmo nome.
					cFile := aArqsDir[nI][F_NAME]
					Exit
				EndIf
			Next nI							
			
			aTXT := STWReadFile( cPathDLLArq, cFile, 0, .T. ) //Pega conteudo de cFile , no caminho cPathDLLArq com indice 0 e permite a deleção do arquivo 

			If ValType(aTXT) == "A" .AND. Len(aTXT) > 1
				If File(cPath + cFile)
					FErase(cPath + cFile)
				EndIf
				
				nHndTXT := FCREATE(cPath + cFile)
				If nHndTXT > 0							    
					For nI := 1 To Len(aTXT)-1
						If !Subs(aTXT[nI],1,3) == 'EAD' //Não Insere a linha que possui a assinatura
							//Escreve linha e adiciona caracter de fim de linha quando for o caso									
							If Len(aTXT[nI]) <= nMaxLength
								fWrite(nHndTXT,aTXT[nI]+Chr(13)+Chr(10))
							Else
								fWrite(nHndTXT,aTXT[nI])
							EndIf
						EndIf							
					Next nI
					FCLOSE( nHndTXT )
					STBFMSignPaf(cPath + cFile + ".txt") 
				Else
					STFMessage("STWFMLMF3", "POPUP", STR0026 + cFile + STR0202+ cPath )   //' Não foi possível gerar o arquivo :' #" na pasta "
					STFShowMessage("STWFMLMF3")
				EndIf
			Else
				STFMessage("STWFMLMF4", "ALERT", STR0203) //"Problemas na geração do Arquivo. Verifique ! "
				STFShowMessage("STWFMLMF4")
			EndIf
																																						
		EndIf	 							
	Else				    
		If lArqTxt
			If lPOS
				STFMessage("STWFMLMF5", "RUN", STR0201, { || STFFireEvent(	ProcName(0),;
														"STMemFisc", ;
														{DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim,'A'+  cTipoMem} )})    //"Gerando Arquivo...",
				STFShowMessage("STWFMLMF5")

			Else 
				STFMessage("STWFMLMF6", "RUN", STR0201,, { || lRet := IFMemFisc(nHdlECF, DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim, 'A'+  cTipoMem) } ) //"Gerando Arquivo..."
				STFShowMessage("STWFMLMF6")

			EndIf
			STBFMGerPath( @cPath ) 				
			STBFMSignPaf(cPath + "LMF"+ cTipoMem + ".TXT")
		Else
			If lPOS
				STFFireEvent(	ProcName(0),;
								"STMemFisc", ;
								{DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim,'I'+cTipoMem} ) 
			Else 
				IFMemFisc( nHdlECF, DTOC(dDataIni), DTOC(dDataFim), cContIni, cContFim, 'I'+ cTipoMem)
			EndIf
	
		EndIf	
    EndIf
EndIf

Return Nil   

//-------------------------------------------------------------------
/*/{Protheus.doc}STWFMLMFD
Opcao "03" Arquivo MF
@param1		cOpcao - Opcao do relatorio
@param2		lPOS - PDV POS?
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STWFMLMFD( cOpcao, lPOS )
Local cPath	:= ""
Local nRet		:= ""	

STBFMGerPath( @cPath )				// Caminho
cPath += "mfiscal.bin"
If File( cPath )
	FErase(cPath)
EndIf

If lPOS
	STFMessage("STWFMLMFD1", "RUN", STR0201, { || STFFireEvent(	ProcName(0),;
											"STDownMF", ;
											{} )}) //"Gerando Arquivo...",

	STFShowMessage("STWFMLMFD1")
Else 
	LjMsgRun( STR0201 ,, { || nRet := IFMFDown(nHdlECF) } )
EndIf

If File( cPath )				
	STBFMSignPaf(cPath, , .T.)	
EndIf

Return Nil   

//-------------------------------------------------------------------
/*/{Protheus.doc}STWFMMirrorMFD
Opcao "04" "Espelho MFD" 
@param1		cOpcao - Opcao do relatorio
@param2		lPOS - PDV POS?
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil
@obs     
@sample
/*/

//-------------------------------------------------------------------
Static Function STWFMMirrorMFD( cOpcao, lPOS )

Local dDataIni  := CTOD("")        			// Data Inicial da Memoria Fiscal
Local dDataFim  := CTOD("")        			// Data Final da Memoria Fiscal
Local cContIni  := SPACE(04)       			// Contador Inicial da Memoria Fiscal
Local cContFim  := SPACE(04)       			// Contador Final da Memoria Fiscal
Local lArqTxt	:= .F.          			// Indica se sera gerado arquivo texto
Local cPath		:= ""						// Caminho
Local cTipo		:= ""						// Tipo
Local lRet		:= .F.						// Retorno

DEFAULT cOpcao	:= SPACE(02)       	// Opção a ser selecionada pelo usuário

If STITelMenFis( STR0205, cOpcao, 	@dDataIni, @dDataFim,;
				 @cContIni, 			@cContFim, 			,			,;
				 						, lPOS) //"Memoria Fita Detalhe"
	If DTOC(dDataIni) <> "  /  /  " .AND. DTOC(dDataFim) <> "  /  /  "
		cTipo := "1"
	Else
		cTipo := "2"
	EndIf

	If lPOS
		STFMessage("STWFMMirrorMFD1", "RUN", STR0201, { || 	STFFireEvent(	ProcName(0),;
											"STDownMFD", ;
											{cTipo, If(cTipo == "1",DTOC(dDataIni),cContIni), If(cTipo == "1",DTOC(dDataFim),cContFim)}) } ) //"Gerando Arquivo"
		STFShowMessage("STWFMMirrorMFD1")
	Else
		LjMsgRun(STR0201,, { || lRet := IFDownMFD( nHdlECF, cTipo,;
		 						If(cTipo == "1",DTOC(dDataIni),cContIni), If(cTipo == "1",DTOC(dDataFim),cContFim)) } ) //"Gerando Arquivo"		
	EndIf

	STBFMGerPath( @cPath ) 
	If File(cPath + "DOWNLOAD.TXT")
		STBFMSignPaf(cPath + "DOWNLOAD.TXT")
	EndIf
EndIf

Return Nil 
 
//-------------------------------------------------------------------
/*/{Protheus.doc}STWFMFileMFD
Opcao "05"  "Arquivo MFD"
@param1		cOpcao - Opcao do relatorio
@param2		lPOS - PDV POS?
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil
@obs     
@sample
/*/

//-------------------------------------------------------------------
Static Function STWFMFileMFD( cOpcao, lPOS , cTitulo)
Local dDataIni  := CTOD("")        						// Data Inicial da Memoria Fiscal
Local dDataFim  := CTOD("")        						// Data Final da Memoria Fiscal
Local cContIni  := SPACE(04)       						// Contador Inicial da Memoria Fiscal
Local cContFim  := SPACE(04)       						// Contador Final da Memoria Fiscal
Local lArqTxt	:= .F.          					// Indica se sera gerado arquivo texto
Local cPath		:= ""									// Caminho
Local cTipo		:= ""				   					// Tipo
Local lRet		:= .F.									// Retorno     
Local nCont		:= 0 									// Contador
Local lLinux	:= (GetRemoteType() == REMOTE_LINUX)   	//Remote Linux?
Local lArqCopy	:= .F.
Local cPathMFD	:= ""                                   //Arquivo MFD
Local cBinario	:= "0" 									//Formato Binário?
Local cInicio	:= ""
Local cFinal	:= ""
Local cBarPath	:= ""
Local cNewPath	:= ""
Local cNewName	:= ""
Local cNameFile	:= ""
Local aFile		:= {}                                   //Array de Arquivos
Local aDados	:= {}
Local cNumSerie	:= ""

DEFAULT cOpcao	:= SPACE(02)       	// Opção a ser selecionada pelo usuário
Default cTitulo	:= STR0206			//"Arquivo MFD"

LjGrvLog("", ProcName(0) + "-> Inicio" )
Conout(ProcName(0) + "-> Inicio")

If STITelMenFis( cTitulo, 		cOpcao, 	@dDataIni, 	@dDataFim,;
				@cContIni, 			@cContFim,			,			,;
							,			lPOS )
	
	LjGrvLog("", ProcName(0) + "-> cOpcao =" + cOpcao )
	Conout(ProcName(0) + "-> cOpcao =" + cOpcao)
	
	If cOpcao == "21"
		cBinario  := "1"
	EndIf
	
	If DTOC(dDataIni) <> "  /  /  " .AND. DTOC(dDataFim) <> "  /  /  "
		cTipo	:= "1"
		cInicio	:= DTOC(dDataIni)
		cFinal	:= DTOC(dDataFim)
	Else
		cTipo	:= "2"
		cInicio	:= cContIni
		cFinal	:= cContFim
	EndIf
	
	LjGrvLog("",ProcName(0) + "-> cBinario:" + cBinario + " / cTipo:" + cTipo + " / cInicio:" + cInicio + " / cFinal:" + cFinal )
	Conout(ProcName(0) + "-> cBinario:" + cBinario + " / cTipo:" + cTipo + " / cInicio:" + cInicio + " / cFinal:" + cFinal)
	
	If lPos
		aDados	:= {Space(30), Nil} 
		aFile	:= STFFireEvent( ProcName(0), "StGetSerie", aDados  )
		If Len(aFile) > 0 .AND. aFile[1] == 0 .AND. Len(aDados) > 0 .AND. !Empty(aDados[1])
			cNumSerie	:= AllTrim(aDados[1])
		ElseIf Len(aFile) = 0 .OR. aFile[1] <> 0
			STFMessage(ProcName(),"STOP","Erro na comunicação com o ECF.") //"Erro na comunicação com o ECF."
			STFShowMessage(ProcName())
		EndIf
		aFile := {}
	Else
		IFPegSerie(nHdlECF, @cNumSerie)
	EndIf
	
	STBFMGerPath( @cPath )   
	cPathMFD := cPath

	LjGrvLog("", ProcName(0) + "-> cPathMFD =" + cPathMFD )
	Conout(ProcName(0) + "-> cPathMFD =" + cPathMFD)
	
	If lLinux
	   cPathMFD := cPath + "arq_mfd/"
	   If (At(":",cPathMFD) == 0) .And. !Empty(cPathMFD)
			cPathMFD := "i:"+cPathMFD
	   Endif
	   cBarPath := '/'
	Else
		cPathMFD += "ARQ MFD\"
		cBarPath := '\'
	Endif
	
	/*Exclui o arquivo para evitar problemas de duplicidade*/	
	If cBinario <> "1" .And. cTipo == "2"
		//Efetua a assinatura	
		aFile := Directory(cPathMFD + "*.TXT")
		For nCont:= 1 To Len(aFile)
			If File(cPathMFD + aFile[nCont][F_NAME])
				FErase(cPathMFD + aFile[nCont][F_NAME])
			EndIf
		Next nCont
	EndIf

	If lPOS
		STFMessage("STWFMFileMFD1", "RUN", STR0201, { || STFFireEvent(ProcName(0), "STGerRegTypE", ;
															{ cTipo, cInicio, cFinal, cBinario})}) //"Gerando Arquivo"
		STFShowMessage("STWFMFileMFD1")
	Else
		LjMsgRun( STR0201,, { || lRet := IFGerRegTipoE( nHdlECF, cTipo, cInicio, cFinal, cBinario) } ) //"Gerando Arquivo"
	EndIf
	
	If cBinario <> "1"
		/*Na impressora Daruma o arquivo do tipo por COO não é copiado para a pasta pela DLL, 
		portanto faço a cópia pelo Protheus de forma generica, caso alguma outra impressora 
		apresente este problema	*/
		aFile := Directory(cPathMFD + "*.TXT")
		If	cTipo == "2" .And. !(Len(aFile) > 0)
		
			If lPOS
				STFMessage(ProcName()+"_2","ALERT",'Arquivo não encontrado no Local padrão! ' + CHR(10)+CHR(13) +;
									"Configure o arquivo SIGALOJA.INI seção [PAF-ECF] a chave pathatoecf com o caminho do arquivo gerado ")
				STFShowMessage(ProcName()+"_2")
			Else
				MsgAlert('Arquivo não encontrado no Local padrão! ' + CHR(10)+CHR(13) +;
						"Configure o arquivo SIGALOJA.INI seção [PAF-ECF], na chave pathatoecf com o caminho do arquivo gerado")
			EndIf
			
			cNewPath := GetPvProfString("PAF-ECF","pathatoecf"	, ""	, GetClientDir() +"SIGALOJA.INI") 
			
			If Empty(AllTrim(cNewPath))
				If lPOS
					STFMessage(ProcName()+"_1","ALERT","Diretorio não informado! Arquivo não encontrado")
					STFShowMessage(ProcName()+"_1")
				Else
					MsgAlert("Diretorio não informado! Arquivo não encontrado")
				EndIf
			Else
				cNewPath += IIf(SubStr(cNewPath,Len(cNewPath)-1,1) <> cBarPath,cBarPath,"")

				aFile := Directory(cNewPath+"*.TXT")
				For nCont := 1 to Len(aFile)
					If !lArqCopy .And. File(cNewPath + aFile[nCont][F_NAME])
						cNameFile := cPathMFD + "MFD" + cNumSerie + "_" +  StrTran(DtoC(dDatabase),'/') + "_" + StrTran(Time(),":") + ".TXT"
						__CopyFile(cNewPath + aFile[nCont][F_NAME], cNameFile)
						lArqCopy := .T.
					endIf
					FErase(cNewPath + aFile[nCont][F_NAME])
				Next nCont
			EndIf
		EndIf
		
		//Efetua a assinatura	
		aFile := Directory(cPathMFD + "*.TXT")

		LjGrvLog("", ProcName(0) + "-> variavel aFile ", aFile)
		VarInfo(ProcName(0) + "-> variavel aFile", aFile)
		
		For nCont:= 1 To Len(aFile)
			If File(cPathMFD + aFile[nCont][F_NAME])
				STBFMSignPaf(cPathMFD + aFile[nCont][F_NAME]) //Se alterado o nome do arquivo tera que ser alterado na Sigaloja.Dll
			EndIf
		Next nCont
	Else
		If File(cPathMFD + "DOWNLOAD.BIN")
			STBFMSignPaf(cPathMFD + "DOWNLOAD.BIN", , .T.)
		Else
			LjGrvLog("", ProcName(0) + "-> Arquivo DOWNLOAD.BIN não encontrado em : [" + cPathMFD  + "]")
			Conout(ProcName(0) + "-> Arquivo DOWNLOAD.BIN não encontrado em : [" + cPathMFD  + "]")
			MsgAlert(ProcName(0) + "-> Arquivo DOWNLOAD.BIN não encontrado em : [" + cPathMFD  + "]")
		EndIf
	EndIf
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc}STWFMMovEcf
Opcao "08" "Mov por ECF"
@param1		cOpcao - Opcao do relatorio
@param2		lPOS - PDV POS?
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STWFMMovEcf(cOpcao, lPOS)
Local dDataIni  := CTOD("")        // Data Inicial da Memoria Fiscal
Local dDataFim  := CTOD("")        // Data Final da Memoria Fiscal
Local cPdv		:= ""				// Numero do pdv

DEFAULT cOpcao	:= SPACE(02)       	// Opção a ser selecionada pelo usuário

If STITelMenFis( STR0207, cOpcao, @dDataIni, @dDataFim, ;
					Nil, Nil, @cPDV, nil,;
					Nil, lPOS ) //"Movimento por ECF"
	STBFMImpECF( dDataIni, dDataFim, cPDV, .F.,;
				 lPOS )
EndIf

Return Nil       


//------------------------------------------------------------------
/*/{Protheus.doc}STWFMTypePay
Opcao "09"  "Meios de Pagtos"
@param1		cOpcao - Opcao do relatorio
@param2		lPOS - PDV POS?
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STWFMTypePay( cOpcao, lPOS )

Local dDataIni  := CTOD("")        // Data Inicial da Memoria Fiscal
Local dDataFim  := CTOD("")        // Data Final da Memoria Fiscal

DEFAULT cOpcao	:= SPACE(02)       	// Opção a ser selecionada pelo usuário

If STITelMenFis( STR0208, cOpcao, @dDataIni, @dDataFim,;
									,		,			,			,;
									,	lPOS ) //"Meios de Pagamento"
	STBFMMeiPgto( @dDataIni, @dDataFim, lPOS )
EndIf	

Return Nil      


//-------------------------------------------------------------------
/*/{Protheus.doc}STWFMIssuedDAV
Opcao "10" "DAV Emitidos" 
@param1		cOpcao - Opcao de Geração
@param2		lPOS - PDV POS?
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STWFMIssuedDAV( cOpcao, lPOS )

Local	dDataIni	:= CTOD("")		// Data Inicial da Memoria Fiscal
Local	dDataFim	:= CTOD("")		// Data Final da Memoria Fiscal
Local	lArqTxt		:= .F.          // Indica se sera gerado arquivo texto
Local	cPath		:= ""			// Variavel contendo o caminho para os arquivos do PAF-ECF
Local	cFile		:= ""    		// Arquivo

DEFAULT	cOpcao		:= SPACE(02)	// Opção a ser selecionada pelo usuário
DEFAULT	lPOS		:= .F.

If !SuperGetMv("MV_LJPRVEN",,.T.)
   	If STITelMenFis( STR0209, cOpcao, @dDataIni, @dDataFim, ;
   						Nil			, Nil	, Nil		, @lArqTxt,;
   						NIL,		lPOS  ) //"DAV Emitidos"   
   						
		STBFMDavEmt(@dDataIni, @dDataFim, @lArqTxt, @cFile, lPOS)
	
		If lArqTxt
			STBFMGerPath( @cPath )   
			STBFMDSignPaf(cPath + cFile)
        EndIf
   	EndIf
Else 
	STFMessage("STWFMIssuedDAV", "STOP", STR0210) //"Opcao indisponivel para Pre-Venda"
	STFShowMessage("STWFMIssuedDAV") 
EndIf

Return Nil      


//-------------------------------------------------------------------
/*/{Protheus.doc}STWFMSellReport
Opcao "12" "Vendas no periodo"
@param1		lPOS - PDV POS?
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STWFMSellReport(lPOS)

Local nOpcao := 0					// Variavel que armazena a opção digitada

DEFAULT lPOS		:= .F.

If STBFMTipArq(STR0211, @nOpcao) 	//Selecione o Relatorio
	If nOpcao == 1
		STBFMSinteg(lPOS)
	Else 
		STBFMSpedPaf(lPOS)
	EndIf
EndIf
	
Return Nil   


//-------------------------------------------------------------------
/*/{Protheus.doc}STBPerVendas
Pega o intervalo de datas informado e retorna em array
@param dDataIni - Data Inicial
@param dDAtaFim - Data Final
@author  	Varejo
@version 	P11.8
@since   	03/09/2012
@return  	array
@obs     
@sample
/*/
//-------------------------------------------------------------------
Static Function STBPerVendas(dDataIni, dDataFim, nAtuStep)
Local aPeriodos 	:= {}   					//Periodos 
Local nX			:= 0                        //Contador
Local nDifDias  	:= 0
Local nNextStep 	:= 0
Local lContinua	:= .T.
Local dDtIni		:= CtoD("  /  /  ")
Local dDtFim		:= CtoD("  /  /  ")

DEFAULT dDataIni	:= CtoD("  /  /  ")
DEFAULT dDataFim	:= CtoD("  /  /  ")
DEFAULT nAtuStep	:= 4

nDifDias := dDataFim - dDataIni  // Diferenca de dias

If nDifDias >= 0 .And. nDifDias <= 1
	Aadd( aPeriodos, { dDataIni, dDataFim })
	lContinua := .F.			
Endif

If lContinua
	dDtIni		:= dDataIni
	dDtFim		:= dDataFim
	
	while dDtIni <= dDtFim
		Aadd(aPeriodos,{dDtIni,dDtIni})
		dDtIni := dDtIni + 1 
	End
EndIf
	
Return aPeriodos  

               
//-------------------------------------------------------------------
/*{Protheus.doc} STBLeRelGer
Efetua a leitura dos Relatorios Gerenciais cadastrados no ECF.
@param1		lPOS - PDV POS?
@author  Varejo
@version P11.8
@since   29/03/2012
@return  Nil
@obs     
@sample
*/
//-------------------------------------------------------------------
Static Function STBLeRelGer(lPOS)
Local aTot		 		:= {} 					//Array de Totalizadores
Local cDirClient 		:= GetClientDir()		//Diretorio do Cliente
Local cMsg		 		:= ""					//Mensagem
Local nI		 		:= 0					//Contador
Local lTplAbPend 		:= HasTemplate("PCL") .AND. FindFunction("T_TpPclAPend")   //Indica que esta utilizando o template de posto e a Rotina de Abastecimentos Pendentes 

Default lPOS := .F.

If !lPOS

	If SuperGetMV("MV_LJDAVOS",,.F.)
		AAdd(aTot , {	"DAV-OS's Emitidos"			, GetPvProfString("PAF-ECF","OrdemServico"	, ""	, cDirClient+"SIGALOJA.INI") })
	Else
		AAdd(aTot , {	"DAVs Emitidos"				, GetPvProfString("PAF-ECF","DAV"			, ""	, cDirClient+"SIGALOJA.INI") })
	EndIf	
	AAdd(aTot , {   "Meios de Pagamento"		, GetPvProfString("PAF-ECF","MeiosPagto"	, ""	, cDirClient+"SIGALOJA.INI") })
	AAdd(aTot , {   "Parametros de Configuracao", GetPvProfString("PAF-ECF","ParamConfig"	, ""	, cDirClient+"SIGALOJA.INI") })
	AAdd(aTot , {   "Identificação do PAF"		, GetPvProfString("PAF-ECF","IdPaf"			, ""	, cDirClient+"SIGALOJA.INI") })
	AAdd(aTot , {"Documento Auxiliar de Venda - Orcamento", GetPvProfString("PAF-ECF","DAVECF", "", cDirClient+"SIGALOJA.INI") })
	If lTplAbPend
		AAdd(aTot , {   "Abastecimentos Pendentes"	, GetPvProfString("PAF-ECF","AbastePendente"	, ""	, cDirClient+"SIGALOJA.INI") })
		AAdd(aTot , {   "Controle de Encerrantes"	, GetPvProfString("PAF-ECF","Encerrantes"		, "" 	, cDirClient+"SIGALOJA.INI") })
	EndIf
	
	//PafNfce - não pode liberar
	//Aadd(aTot , { "LojNfce" , GetPvProfString("PAF-ECF","danfenfce"		, "" /*"DanfeNfce"*/	, cDirClient+"SIGALOJA.INI") })
	
Else
	AAdd(aTot , {   "Parametros de Configuracao", GetPvProfString("PAF-ECF","ParamConfig"	, ""	, cDirClient+"SIGALOJA.INI") })
	AAdd(aTot , {   "Identificação do PAF"		, GetPvProfString("PAF-ECF","IdPaf"			, ""	, cDirClient+"SIGALOJA.INI") })
EndIf	

For nI := 1 to Len(aTot)
	If AllTrim(aTot[nI][2]) == ""
		cMsg += " - " + aTot[nI][1] +CHR(13)
	EndIf
Next nI

If !(AllTrim(cMsg) == "")    
	
	If lPos
		STFMessage("STBLeRelGer", "STOPPOPUP", STR0212 +; //"Verifique se o Relatório(s) Gerencial(is) para impressão de: "
			 								CHR(13) + cMsg +;
			 								STR0213) //"Exigido(s) no PAF-ECF, está(ão) cadastrado(s) no arquivo SIGALOJA.INI e no ECF"
			 
		STFShowMessage( "STBLeRelGer")
	Else
		MsgStop( STR0212 +; //"Verifique se o Relatório(s) Gerencial(is) para impressão de: "
			 	CHR(13) + cMsg +;
			 	STR0213) //"Exigido(s) no PAF-ECF, está(ão) cadastrado(s) no arquivo SIGALOJA.INI e no ECF"
	EndIf                                          
EndIf


Return
//-------------------------------------------------------------------
/*{Protheus.doc} STBMd5CF
Efetua a leitura do MD5.
@author  Varejo
@version P11.8
@since   29/03/2012
@return  cRet		- MD5
@obs     
@sample
*/
//-------------------------------------------------------------------
Function STBMd5CF()
Local nHandle	:= 0		//handle do arquivo
Local cRet		:= ""		//MD-5 gravado no arquivo criptografado
Local nSize 	:= 0		//Tamanho do arquivo a ser lido
Local cBuffer	:= ""		//Buffer para captura do conteudo do arquivo
Local cFile		:= GetClientDir()+"SIGALOJA.VLD" //Arquivo Binário

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conforme Requisito IX Ato Cotepe 0608: O MD-5 impresso deve  ³
//³ser o codigo armazenado no arquivo Criptografado.            ³
//³No processo de homologacao o arquivo criptografado eh        ³
//³alterado e um cupom eh emitido para teste da origem do codigo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            
//Verifica se possui rotina para gravacao do MD-5 no arquivo criptografado, ou pega valor padrao da homologacao de 05/2011 - Laudo: POL2002011
//Durante homologacao sempre realiza a leitura do MD-5 do arquivo ou armazena em variavel Static(LOJXECF) cLojMD5
If FindFunction("STBGrvMd5Ls")

	nHandle := fOpen(cFile)
	
	If nHandle <> -1            
	
		//Le o arquivo criptografado
		nSize 	:= FSeek( nHandle, 0, 2 ) 
		FSeek( nHandle, 0 )
		cBuffer := Space( nSize )
		FRead( nHandle, @cBuffer, nSize )
		fClose(nHandle)
				
		//Remove 1º Linha
		nPos	:= At(chr(10),cBuffer)
		cBuffer	:= Substr(cBuffer,nPos+1,Len(cBuffer)-nPos)				
		
		//Remove 2º Linha
		nPos	:= At(chr(10),cBuffer)
		cBuffer	:= Substr(cBuffer,nPos+1,Len(cBuffer)-nPos)				

		While At(Chr(10),cBuffer) > 0
			cBuffer := StrTran(cBuffer,Chr(10),'')
		endDo
				
		//Pega 3º Linha com o MD-5 do PAFLISTA.TXT
		cRet	:= Encript(cBuffer,1) 	// Descriptografa
	Else
		STFMessage("STBMd5CF", "STOP", STR0069 + cFile)   //"Não foi possível abrir o arquivo:"
		STFShowMessage("STBMd5CF")
	EndIf
Else 
	cRet	:= IIF(LJAnalisaLeg(57)[1],"EC28FFF525A8851AC2A3EAE572CCD26F",; 	//Versão especial Credenciada no RJ via Laudo POL2002011
										"B300947472D4C482B759DDE8BC07B828") 	//Versão padrão laudo POL2002011
EndIf

Return cRet 

//--------------------------------------------------------
/*{Protheus.doc}STBLoadFisMenu
Carrega o Menu Fiscal - PAF-ECF
@param1		cERPAFECF - ER PAF-ECF
@param2		lUsaTrocoSC - Usa Troco SC?
@param3		lTplAbPend - Tabela Abastecimentos Pendentes
@param4		nLimite - Limite Menu fiscal
@param5		nLnMenu - Linha do Menu
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	aRet - Array de Retorno 
@obs   
@sample
*/
//-------------------------------------------------------
Function STBLoadFisMenu(cERPAFECF, lUsaTrocoSC, lTplAbPend, nLimite,;
							nLnMenu)
Local aRet 				:= {}																//Retorno da Rotina
Local lOnlyMenuFiscal 	:= FindFunction("STFGetCfg") .AND. STFGetCfg( "lOnlyMenuFiscal" ) //Somente Menu Fiscal

Default cERPAFECF			:= ""
Default lUsaTrocoSC 		:= .F. 
Default lTplAbPend 		:= .F.  
Default nLnMenu 			:= 2
Default nLimite			:= ""

//Posicao do Array aREt
//1 - Códgo da Função selecionada pelo usuário
//2 - Descrição do Menu
//3 - Código Interno da Função
If Val(Left(cERPAFECF,2)) <= 1   
	aAdd(aRet, {"01",STR0214, "01",  nLnMenu } )  //"LX"  
	aAdd(aRet, {"02",STR0215 ,"02", nLnMenu := nLnMenu + 8}) //"LMFC"
	aAdd(aRet, {"03",STR0216 ,"03", nLnMenu := nLnMenu + 8})   //"LMFS"
	aAdd(aRet, {"04",STR0217 ,"04", nLnMenu := nLnMenu + 8})//"Espelho MFD"	
	aAdd(aRet, {"05",STR0218 ,"05", nLnMenu := nLnMenu + 8})	//"Arq. MFD"
	aAdd(aRet, {"06",STR0219 ,"06", nLnMenu := nLnMenu + 8})  //"Tab. Prod."
	aAdd(aRet, {"07",STR0220,"07", nLnMenu := nLnMenu + 8})  //"Estoque"
	aAdd(aRet, {"08",STR0221,"08", nLnMenu := nLnMenu + 8}) //"Movimento por ECF"
	aAdd(aRet, {"09",STR0222,"09", nLnMenu := nLnMenu + 8})   //"Meios de Pagtos."
	
	If !SuperGetMv("MV_LJPRVEN",,.T.)
		aAdd(aRet, {"10",STR0223,"10", nLnMenu := nLnMenu + 8})  //"DAV Emitidos"
	EndIf
	aAdd(aRet, {"11",STR0224,"11", nLnMenu := nLnMenu + 8})  //"Identificação do PAF-ECF"
	aAdd(aRet, {"12",STR0225,"12", nLnMenu := nLnMenu + 8}) //"Vendas do Periodo"
	aAdd(aRet, {"13",STR0226,"13", nLnMenu := nLnMenu + 8}) //"Tab.Ind.Tec.Producao"
	aAdd(aRet, {"14",STR0227,"14", nLnMenu := nLnMenu + 8}) //"Parâmetros de Configuração"
	nLimite := 14
	If lUsaTrocoSC
		aAdd(aRet, {"15",STR0228,"15", nLnMenu := nLnMenu + 8})   //"Troco em cartao"
		nLimite := 15
	EndIf	
	
	If lTplAbPend
		aAdd(aRet, {"16",STR0229, "16", nLnMenu := nLnMenu + 8})  //"Abastecimentos Pendentes"
		aAdd(aRet, {"17", STR0230,"17", nLnMenu := nLnMenu + 8})   //"Encerrantes
		aAdd(aRet, {"18",STR0231,"18", nLnMenu := nLnMenu + 8}) //"Manutenção de Bomba" 
		nLimite := 18
	EndIf
				
Else
	If !lOnlyMenuFiscal
		aAdd(aRet, {"01",STR0214, "01", nLnMenu} )   //"LX" 
		aAdd(aRet, {"02",STR0232 ,"19", nLnMenu := nLnMenu + 8})   //"LMF"
		aAdd(aRet, {"03",STR0233 ,"20", nLnMenu := nLnMenu + 8})  //"Arq. MF"
		aAdd(aRet, {"04",STR0218 ,"21", nLnMenu := nLnMenu + 8}) //"Arq. MFD"
		aAdd(aRet, {"05","Arq. AC 17/04", "27", nLnMenu := nLnMenu + 8})		
		aAdd(aRet, {"06",STR0224,"11", nLnMenu := nLnMenu + 8})  //"Identificação do PAF-ECF"
		aAdd(aRet, {"07",STR0225,"12", nLnMenu := nLnMenu + 8})    //"Vendas do Periodo"
		aAdd(aRet, {"08",STR0226,"13", nLnMenu := nLnMenu + 8})    //"Tab.Ind.Tec.Producao"
		aAdd(aRet, {"09",STR0227,"14", nLnMenu := nLnMenu + 8}) //"Parâmetros de Configuração"
		aAdd(aRet, {"10",STR0234,"22", nLnMenu := nLnMenu + 8})    //"Registros do PAF-ECF"
		aAdd(aRet, {"11","Espelho MFD","23", nLnMenu := nLnMenu + 8})    //"Espelho MFD"
		aAdd(aRet, {"12","Envio ao FISCO-REDUÇÃO Z","24", nLnMenu := nLnMenu + 8})    //"Envio ao FISCO-REDUÇÃO Z"		
		aAdd(aRet, {"13","Envio ao FISCO-ESTOQUE","25", nLnMenu := nLnMenu + 8})    //"Envio ao FISCO-ESTOQUE"
		aAdd(aRet, {"14","Vendas Identificadas pelo CPF/CNPJ","26", nLnMenu := nLnMenu + 8})    //"Vendas Identificadas pelo CPF/CNPJ"
		nLimite := 14
	Else
		aAdd(aRet, {"01",STR0225,"12", nLnMenu })    //"Vendas do Periodo"
		aAdd(aRet, {"02",STR0226,"13", nLnMenu := nLnMenu + 8}) //"Tab.Ind.Tec.Producao"
		aAdd(aRet, {"03",STR0234,"22", nLnMenu := nLnMenu + 8})	//"Registros do PAF-ECF"
		nLimite := 3
	EndIf
EndIf

Return aRet  

//--------------------------------------------------------
/*{Protheus.doc}STBImRgPAF
Gera o Arquivo do PAF-ECF
@param1		dDataIni - Data Inicial
@param2		dDataFim - Data Final
@param3		cPDV - Código do PDV
@param4		lReducao - Execução após Redução?
@param5		lPOS - PDV POS
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	NIL 
@obs   
@sample
*/
//-------------------------------------------------------
Function STBImRgPAF( dDataIni	, dDataFim		, cPDV, lReducao,;
						lPOS		)  
					  
Local lRet					:= .F.					//Retorno de Processamento
Local nHandle				:= 0					//Handle do arquivo
Local nX					:= 0 					//Variavel contadora  
Local nY      				:= 0					//Variavel contadora  
Local nValor				:= 0					//Valor da rotina
Local cPath					:= ""     	        	//Variavel contendo o Caminho para os arquivos do PAF-ECF
Local cFile     			:= ""               	//Variavel contendo o Nome do Arquivo que sera gerado
Local cConteudo				:= ""					//Conteudo do arquivo
Local cSeriePDV				:= ""					//Serie do PDV	
Local cVersao				:= ""			        //Versao corrente do sistema
Local cDataAtu				:= Dtos(dDataBase) 	//Data Base
Local cECF					:= ""					//ECF
Local cCodECF				:= ""                   //Codigo Nacional de Identificação de ECF 
Local cMarca    			:= ""					//Marca do ECF
Local cModelo   			:= ""					//Modelo do ECF
Local aRetWs				:= {}					//Retorno do WS  
Local oWS					:= Nil 					//Obejto WS
Local cMfAdic   			:= ""              		//Letra indicativa de MF adicional 
Local cTipoEcf  			:= ""              		//Tipo de ECF 
Local cVerSB    			:= ""              		//Versão atual do Software Basico do ECF gravada na MF 
Local cDtInsSB  			:= ""             		//Data de instalacao da versao atual do Software Basico do ECF
Local cHrInsSB  			:= ""              		//Horario de instalacao da versao atual do Software Basico do ECF
Local nUsuEcf   			:= 0               		//N de ordem do usuario do ECF relativo respectiva Reducao Z
Local cRet     				:= ""					//Retorno
Local aAux      			:= {}					//Variavel auxiliar   
Local aArea     			:= {}  					//WorArea
local oRetSFI   			:= Nil             		//Objeto que contem o retorno dos dados da SFI Local
Local aRetImps  			:= {}					//Retorno
Local cModeloAux			:= ""		   			//Modelo do ECF auxiliar para validação de alteração no Banco
Local cCnpjTotvs			:= ""					//CNPJ totvs
Local cNomeCom    			:= ""					//Nome comercial do Aplicativo PAF-ECF
Local cMd5Master  			:= ""					//Modelo do ECF auxiliar para validação de alteração no Banco
Local cMd5Exe				:= ""					//Modelo do ECF auxiliar para validação de alteração no Banco
Local cCnpjCli    			:= ""					//Modelo do ECF auxiliar para validação de alteração no Banco
Local cHora					:= "" 					//Verificar se precisa mesmo de uma variavel para isso, não consegui manipular os dados de outra forma
Local nTotOpNFis			:= 0 					//totaliza operação não fiscal
Local cSerieR01				:= ""					//Serie do registro R01					
Local cPafMd5				:= ""					//MD5 do paflista.txt
Local cERPAFECF				:= ""					//ER do PAF-ECF
Local lCancelado			:= .F.					//Cancelado?				
Local nContDoc				:= 0					//Contado de documento
Local lCodTotSFI			:= .F.					//Utiliza Codigo do totalizador no SFI
Local cRazaoSoc				:= ""					//Razão Social
Local cIEECF				:= ""
Local cCnpjECF				:= ""
Local lIncManual 			:= .F.					//Inclusão Manual	
Local aDatVendas			:= {}					//Data de Vendas
Local nI					:= 0 					//Contador 
Local nHandle2				:= 0					//handle do arquivo2    
Local cWSServer				:= ""  //Server WS
Local lUsaTrocoSC   		:= .F.					//Usa troco SC?
Local lLjSimpNac 	 		:= SuperGetMV("MV_LJSIMPN",,.F.) //Simples Nacional?
Local lPreVenda	 	   		:= SuperGetMV("MV_LJPRVEN",,.F.)	//Pre-Venda?
Local lIncManu		 		:= .F.					//Inclusão Manual
Local lAllPDV				:= .f.					//Todos PDVs?
Local aECFs					:= {}					//Dados do ECF

Default dDataIni 		:= CtoD("  /  /  ")
Default dDataFim 		:= CtoD("  /  /  ")
Default cPDV 			:= ""
Default lReducao 		:= .F.
Default lPOS 			:= .F.

//Validação de tabelas necessárias para geração do arquivo
If !lReducao
	If !StbVldTab()
		Return .F.
	EndIf
	
	//Validação dos dados para geração do arquivo
	If !StbVldArq(dDataIni, dDataFim)
		If lPos
			STFMessage("STBMenFis3", "STOP",	'Verifique :' + CHR(10) + CHR(13) +;
												'- Cancelamentos que não foram para o PDV (Tabela SLI)'+ CHR(10) + CHR(13) +;
												'- Vendas que não foram para o PDV (Tabela SL1)')
			STFShowMessage("STBMenFis3")
		Else
			MsgInfo('Verifique :' + CHR(10) + CHR(13) +;
					'- Cancelamentos que não foram para o PDV (Tabela SLI)'+ CHR(10) + CHR(13) +;
					'- Vendas que não foram para o PDV (Tabela SL1)', 'Orientação')
		EndIf
		
		If ! MsgYesNo("Arquivo de Registro do PAF será gerado com inconsistência. Deseja Continuar ?","Registros do PAF-ECF")
			Return .F.
		EndIf
	EndIf
EndIf

If lPOS
	cERPAFECF	:= STBVerPAFECF("ERPAFECF")
	cECF		:= STFGetStat("IMPFISC")
	cWSServer	:= AllTrim(STFGetStat("WSSRV"))
Else
	cERPAFECF	:= LjVerPAFECF("ERPAFECF")
	cECF		:= LJGetStation("IMPFISC")
	cWSServer	:= AllTrim(LjGetStation("WSSRV"))
EndIf

lUsaTrocoSC := lHomolPaf .AND. LJAnalisaLeg(63)[1] 			//Verifica o troco em cartão para Santa Catarina

/* Recupera marca e modelo do ECF */
nX := At(" ",cECF)
cMarca := SubStr(cECF,1,nX-1)

cVersao := STBFMModPaf() 

DBSelectArea("SFI")
SFI->(DbSetOrder(1)) //FI_FILIAL+DTOS(FI_DTMOVTO)+FI_PDV+FI_NUMREDZ
SFI->(DbSeek(xFilial("SFI") + DTOS(dDataIni),.T.))

//PAF-ECF: Atualiza dados do ECF para ser utilizado no Movimento por ECF
STBDadosEcf(lPOS)

cPDV	:= AllTrim(cPDV)
lAllPDV := Empty(cPDV)
If lPos
	STFMessage("STBImRgPAF1", "RUN","Buscando dados da estação" ,{||lRet := ;
 													STBBuscaDados(	@cMfAdic, @cTipoEcf, @cModelo, @cVerSB, ;
																	@cDtInsSB, @cHrInsSB, @cCodECF, @nUsuEcf, ;
																	@cSeriePDV, @cMarca , @cIEECF, @cCnpjECF)})
	STFShowMessage("STBImRgPAF1")
Else
	LjMsgRun("Buscando dados da estação" ,, {||lRet := ;
 													STBBuscaDados(	@cMfAdic, @cTipoEcf, @cModelo, @cVerSB, ;
																	@cDtInsSB, @cHrInsSB, @cCodECF, @nUsuEcf, ;
																	@cSeriePDV, @cMarca , @cIEECF, @cCnpjECF) })																		
EndIf

If !lRet 
	Return .F.
EndIf    

nHandle := STBCrtRegPAF(dDataIni, dDataFim, cPDV, lReducao, ;
						cSeriePDV, cCodECF, cDataAtu, @cFile)	

If nHandle > 0
	//Primeiro Registro
   	cConteudo := Replicate("X",94) + CHR(13) + CHR(10)
	FWRITE( nHandle, cConteudo, LEN( cConteudo ) )

	//Gera o Registros A´s
	If !lLjSimpNac				  
		STBFMMeiPgto( 	dDataIni, dDataFim, 	lPOS, 	cPDV, ;
						cWSServer, @lIncManu, nHandle, 	lReducao,;
						lAllPDV)
	EndIf
	
	lIncManual :=  lIncManual .OR. lIncManu
	lIncManu := .F.	
	lIncManual:= .F.					
	
	//Gera os Registros P´s
	STBFMImpTabProd(cWSServer, lPOS, nHandle, @lIncManu ,;
	 				lReducao)
	 				 
	lIncManual :=  lIncManual .OR. lIncManu
	lIncManu := .F.
	lIncManual:= .F.	
	
	//Gera os Registros E2, E3 (verificando a selecao)
	If !lLjSimpNac	
		STBFMImpEst(	cWSServer, lPOS , !lReducao, nHandle, ;
						dDataIni, dDataFim, @lIncManu   ,;
						lReducao	)
		lIncManual	:=  lIncManual .OR. lIncManu
		lIncManu	:= .F.
		lIncManual:= .F.	  
	EndIf
	
	If !lPreVenda
		//Gera os Registros D2,D3,D4 
		STBFMDavEmt(dDataIni, 	dDataFim, 	.T.,  			"",;
					lPOS,		cWSServer,  @lIncManu, nHandle)  
		lIncManual	:=  lIncManual .OR. lIncManu
		lIncManual:= .F.
		lIncManu	:= .F.	
	EndIf
				
	//Gera o registros H2 
	If lUsaTrocoSC
		STBTrcCard(dDataIni, dDataFim, cFile, lPOS, cWSServer, nHandle)  
	EndIf
    
	lIncManu := .F.
	//Gera registros R01, R02, R03, R04, R05, R06, R07
	STBFMImpECF(	dDataIni, dDataFim, cPDV, lReducao,;
					lPOS ,	cWSServer, nHandle, @lIncManu)
	
	lIncManual :=  lIncManual .OR. lIncManu		
	lIncManual := .F.
	
	cRazaoSoc := PADR( SM0->M0_NOMECOM, 50 )			
	If lHomolPaf .AND. lIncManual
		cRazaoSoc := StrTran( PADR( SM0->M0_NOMECOM, 50 ) , " ", "?" ) 	// Razao Social
	EndIf
	cConteudo := "U1"
	cConteudo += PADR( SM0->M0_CGC, 14 ) 		// CNPJ
	cConteudo += PADR( SM0->M0_INSC, 14 )	 	// Incricao Estadual                      
	cConteudo += PADR( SM0->M0_INSCM, 14 ) 		// Incricao Municipal
	cConteudo += cRazaoSoc
	cConteudo += CHR(13) + CHR(10)
	
	FSEEK(nHandle, 0, 0)
	FWRITE(nHandle, cConteudo, LEN( cConteudo ))
	FCLOSE(nHandle)	

	STBFMSignPaf(cFile)
EndIf
aAliquotas := {}
					  
Return   


//--------------------------------------------------------
/*{Protheus.doc}STBCrtRegPAF
Cria o Arquivo do PAF-ECF
@param1		dDataIni - Data Inicial
@param2		dDataFim - Data Final
@param3		cPDV - Código do PDV
@param4		lReducao - Execução após Redução?
@param5		cSeriePDV - Serie do PDV
@param6		cCodECF - Codido do ECF
@param7		cDataAtu - Data de Atualização
@param8		cFile - Arquivo
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	nHandle - Handle do Arquivo 
@obs   
@sample
*/
//--------------------------------------------------------
Static Function STBCrtRegPAF(	dDataIni, 	dDataFim, cPDV	, lReducao, ;
								cSeriePDV, 	cCodECF, cDataAtu, cFile)
Local	nHandle	:= -1				// Handle do Arquivo
Local	cRet		:= ""     			// Variavel Temporaria
Local	cPath		:= ""    			// Variavel contendo o caminho para os arquivos do PAF-ECF
Local	lRet		:= .T.
	
Default	dDataIni	:= CtoD("  /  /  ")
Default	dDataFim	:= CtoD("  /  /  ")
Default	cPDV		:= ""
Default	lReducao	:= .F. 
Default	cSeriePDV	:= ""
Default	cCodECF	:= ""
Default	cDataAtu	:= ""
Default	cFile		:= ""

cSeriePDV := AllTrim(cSeriePDV) // 14 (quatorze) ultimos dígitos do numero de fabricação do ECF

//Gera Arquivo
cFile	:= PadR(cCodECF  , 6, "0")
cFile	+= PADR(Right(cSeriePDV,14) , 14, "_")
If lReducao
	cRet    := Dtos( dDataIni )
	cFile	+= SubStr(cRet,7,2)+SubStr(cRet,5,2)+SubStr(cRet,1,4)
Else
	cFile	+= SubStr(cDataAtu,7,2)+SubStr(cDataAtu,5,2)+SubStr(cDataAtu,1,4)
EndIf
cFile	+= ".TXT"

//Pega Path e verifica se o Arquivo ja existe
If !STBFMGerPath( @cPath )
	lRet	:= .F.
	nHandle:= -1
EndIf

If lRet
	If File(cPath + cFile)
		FErase(cPath + cFile)
	EndIf
	
	nHandle := FCREATE(cPath + cFile, FC_NORMAL )
	
	If nHandle <= 0
		STFMessage("STBCrtRegPAF1","STOPPOPUP",STR0002 + cFile) //"Erro ao criar o arquivo "
		STFShowMessage("STBCrtRegPAF1")
	Else
		cFile := cPath + cFile
	EndIf
EndIf
	
Return nHandle  

//--------------------------------------------------------
/*{Protheus.doc}STWRegPAF
Função do Menu Fiscal - Registros do PAF-ECF
@param1		cOpcao - Opção do Menu Fiscal
@param2		lPOS - PDV POS?
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	NIL 
@obs   
@sample
*/
//--------------------------------------------------------
Static Function STWRegPAF(cOpcao, lPOS)
Local dDataIni	:= CtoD("")		// Data Inicial
Local dDataFim	:= CtoD("")		// Data Final	
Local cPDV			:= ""				// PDV
Local lCheckPDV	:= .F.
Local lRedZ		:= .F.

Default	cOpcao	:= ""
Default	lPOS	:= .F.

If STITelMenFis(	STR0234, cOpcao	, @dDataIni	, @dDataFim	,;
					Nil		, Nil		, @cPDV		, nil			,;
					Nil		, lPOS		, Nil			, Nil			,;
					@lCheckPDV ) //"Registros do PAF-ECF"

	/* Efetua ajuste de acordo com os dados que necessitam estar 
	preenchidos para correta geração do arquivo de Registro do PAF */
	AjstPAFECF(lPOS)

	If lCheckPDV
		cPDV	:= STFGetStat("PDV") 
		lRedZ	:= .T.
	Else
		cPDV := ""
	EndIf

	STBImRgPAF(dDataIni, dDataFim, cPDV, lRedZ,;
	  			lPOS)
EndIf

Return


//--------------------------------------------------------
/*{Protheus.doc}STDRetagPDV
Verifica se existe algum PDV cadastrado como POS na retaguarda
@param1		cFilSLG - Filial do SLG
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	lRet - PDV Pos cadastrado 
@obs  - Função criada neste fonte para ter somente um fonte PAF na retaguarda     
@sample
*/
//--------------------------------------------------------
Function STDRetagPDV(cFilSLG) 
Local aArea		:= GetArea()			//WorkArea Ativa
Local aAreaSLG 	:= SLG->(GetArea()) 	//WorkAreaSLG
Local lRet 		:= .F.					//Retorno da rotina 
	
Default cFilSLG := xFilial("SLG") 

If SLG->(FieldPos("LG_ISPOS")) > 0
	SLG->(DbSetOrder(1)) //LG_FILIAL+LG_CODIGO
	SLG->(DbSeek(cFilSLG))
	Do While !lRet .AND. SLG->(!Eof() .AND. LG_FILIAL == cFilSLG)  
		lRet := SLG->LG_ISPOS == "1"
		SLG->(DbSkip())
	EndDo
	                                                                                                                                             
EndIf

RestArea(aAreaSLG)
RestArea(aArea)

Return lRet


//-----------------------------------------------------------------
/*{Protheus.doc} STBCotepe3505
Efetua a geração do arquivo do Ato Cotepe 35/2005.
@author  Varejo
@version P11.8
@since   17/09/2013
@return  Nil
@obs     
@sample
*/
//-------------------------------------------------------------------
Function STBCotepe3505(lPos)
Local	aFiliais	:= ""				   	// Filiais do Arquivo
Local	lEnd		:= .F.					// Final da rotina	
Local	lProssegue	:= .F.					// Prossegue com o processamento?
Local	aWizard 	:= {}					// Wizard da rotina
Local	cFileDest 	:= ""					// Arquivo destino
Local	cNomWiz		:= "COTEPE35"+ FWGrpCompany() + FWGETCODFILIAL	// Nome do Wizard
Local	lRet		:= .F.					// Retorno da rotina
Local	cPathSrv  	:= "\SYSTEM\"			// Path do sistema 
Local	cFileSrv	:= "COTEPE3505.TXT"		// Arquivo gerado
Local	cPathLocal	:= ""					// Path destino
Local	cPerg		:= ""					// Pergunta

StaticCall( COTEPE35, AjustaSx1, cPerg)

cPerg := PadR("COTEPE",Len(SX1->X1_GRUPO))

PERGUNTE(cPerg, .F.)

aFiliais := MatFilCalc(.F.)
MV_PAR01 := 2
MV_PAR02 := 2
MV_PAR03 := 1

lProssegue := Cot35MontWiz( cNomWiz )

If lProssegue

	If !xMagLeWiz(cNomWiz,@aWizard,.T.)
		lProssegue := .F.
	EndIf
	
	If lProssegue
	    cPathSrv := aWizard[1][4] := "\system\"
	    
	    If Empty(aWizard[1][5])
	    	aWizard[1][5] := cFileSrv
	    Else
	    	cFileSrv := aWizard[1][5]
	    EndIf	
	   
		If !lPOS  
	   		LjMsgRun(STR0235 ,, { || FR271CMyCall( "PAFCot35",Nil,@lEnd, aWizard, @cFileSrv,aFiliais, .T.)} ) //"Processando dados..."			
		Else
						                
			lProssegue := STBRemoteExecute(	"PAFCot35"		,;
											{lEnd, aWizard, cFileSrv,aFiliais, .T.}	,;
											Nil				,;
											.F. 			,;
											@lRet			)
			STFShowMessage("STBCotepe3505_1")
		EndIf
						
		If lProssegue
			If lHomolPaf
				ConOut("Execução com sucesso - PAFCot35")
			EndIf				
			
			If lPos
				//StartPath no servidor(RPC), local onde eh gerado o arquivo
				cPathSrv := STBFMPathSrv(.T.)				
			Else
				cPathSrv := LjxPathSrv()
			EndIf
			
			//Path local padrao PAF-ECF para armazenar o arquivo
			STBFMGerPath( @cPathLocal )				
						
			//Chama rotina(RPC) para copiar o conteudo do arquivo na pasta padrao do PAF-ECF
			If lPos			
				STBFMGetFile( cPathSrv,	cFileSrv,	cPathLocal,	cFileSrv,; 
							.T. , .T.)
			Else
				LjxGetFile( cPathSrv,	cFileSrv,	cPathLocal,	cFileSrv,; 
				.T. )
			EndIf			
			
			//Assina arquivo conforme previsto no PAF-ECF
			If File(cPathLocal + cFileSrv)
				STBFMSignPaf( cPathLocal + cFileSrv  )
			Else
				If lPos
					STFMessage("STBCotepe3505_2","STOPPOPUP",  STR0236 + cPathLocal + cFileSrv) //"Não foi possível gerar o arquivo:"
					SFTShowMessage("STBCotepe3505_2")
				Else
					Alert(STR0236 + cPathLocal + cFileSrv) //"Não foi possível gerar o arquivo:"
				EndIf
			EndIf			
	
	
		ElseIf lHomolPaf
			ConOut("erro na execução - " + "PAFCot35")
		EndIf
	EndIf
EndIf

Return

//--------------------------------------------------------
/*{Protheus.doc}STBLeArq
Cria e le arquivo contando infos ECF	
@param1		lCria - Cria o arquivo
@param2		aConteudoTXT - Conteudo do Arquivo 
@author  	Varejo
@version 	P11.8
@since   	02/08/2013
@return  	lRet - Arquivo Criado/Lido 
@obs     
@sample
*/
//--------------------------------------------------------
Static Function STBLeArq( lCria , aConteudoTXT)
Local cPathSmart:= "" 				//Caminho da pasta Smart Client
Local cNomeArq	:= "ALECF.LOJ" 		//Nome do Arquivo de Aliquotas do ECF
Local nHandleTXT:= 0				//Handle do arquvio			
Local nX		:= 0				//Variavel Contadora
Local cConteudo	:= ""				//Conteudo do Arquivo
Local cVarTXT	:= ""				//Conteudo do Arquivo
Local cDadoTXT	:= ""				//Conteudo do Arquivo
Local aTXT		:= {}				//Linhas do Arquivo
Local lRet		:= .T.				//Retorno da Rotina
Local cVariavel	:= ""               //Variável de gravação
Local lOk		:= .F.				//Retorno da rotina
Local lContinua	:= .T.              //Continua processamento?

DEFAULT lCria			:=	.F.
DEFAULT aConteudoTXT	:=	{}
 
cPathSmart := GetClientDir()

If lCria .AND. Len(aConteudoTXT) > 0	
	If File(cPathSmart + cNomeArq)
		FErase(cPathSmart + cNomeArq)
	EndIf	
	
	nHandleTXT := FCREATE( cPathSmart + "DadoAr.TXT", FC_NORMAL )
	
	If lHomolPaf
		ConOut(" STBFiscalMenu - STBLeArq-> hANDLE " + cValToChar(nHandleTXT))
	EndIf
	
	If nHandleTXT < 0  
		If lHomolPaf
			Conout(" STBFiscalMenu - STBLeArq-> Erro ao criar arquivo " + cPathSmart + cNomeArq) //"Erro ao criar arquivo "
		EndIf			
	Else
		cConteudo := ""
		cVariavel := ""
		For nX := 1 to Len(aConteudoTXT)
			cConteudo := aConteudoTXT[nX][1] + "|" + aConteudoTXT[nX][2] + CHr(13) + CHR(10)
			cVariavel += aConteudoTXT[nX][1] + "|" + aConteudoTXT[nX][2] + "#"
			FWRITE( nHandleTXT, cConteudo, LEN( cConteudo ) )
		Next nX				
		
		FCLOSE( nHandleTXT )
		FRENAME(cPathSmart + "DadoAr.TXT" ,cPathSmart + cNomeArq)
		FERASE(cPathSmart + "DadoAr.TXT")     
		If lHomolPaf
			Conout(" STBFiscalMenu - STBLeArq -> Arquivo " + cPathSmart + cNomeArq + " Gerado com Sucesso")
		EndIf
		
		aSLG := {{"LG_ALQINFO", AllTrim(cVariavel)}}
		
		lContinua := .T.
		SetStat( xFilial("SLG") , Iif(lTotvsPDV , STFGetStat("CODIGO") , LjGetStation("CODIGO") ),  aSLG)
		If lTotvsPDV
			STBRemoteExecute( "SetStat" , { xFilial("SLG") , STFGetStation("CODIGO") , aSLG }, Nil, .F. , @lOk )
		Else
			FR271CMyCall("SetStat",{"SLG"},xFilial('SLG'),LjGetStation("CODIGO") , aSLG)				
		EndIf
		
		lRet := lRet .AND. lContinua
	EndIf
	

ElseIf !lCria
	
	aTXT := STWReadFile( cPathSmart , cNomeArq, 0, .F. ) //Pega conteudo de cFile , no caminho cPathDLLArq com indice 0 e permite a deleção do arquivo 

	If ValType(aTXT) == "A" .AND. Len(aTXT) > 1
		aConteudoTXT := {}
		For nX := 1 To Len(aTXT)
			If !Empty(AllTrim(aTXT[nX]))				
				cVarTXT	:= Substr(aTXT[nX] ,1,At("|",aTXT[nX])-1)
				cDadoTXT	:= Substr(aTXT[nX] ,At("|",aTXT[nX])+1,Len(aTXT[nX]))
				Aadd( aConteudoTXT , {cVarTXT,cDadoTXT} )	
			EndIf							
		Next nX				
	EndIf
EndIf	

Return lRet    

//--------------------------------------------------------
/*{Protheus.doc}STBPDVBusca
Formata as informações do PDV retornadas pela retaguarda	
@param1		aRetPDV - Dados da Estação
@param2		aECF - Retorno da Função (tratado) 
@author  	Varejo
@version 	P11.8
@since   	15/10/2013
@obs     
@sample
*/
//--------------------------------------------------------
Static Function STBPDVBusca(aRetPDV, aECF)
  
Local	nX			:= 0	// Variavel contadora
Local	nY			:= 0	// Varivavel contadora    
Local	cAlqInfo	:= ""	// Informações da Alíquota
Local	cECFInfo	:= ""	// Informações do ECF
Local	nZ			:= 0	// Contador
Local	cTmp		:= ""	// Variável temporária
	
Default	aRetPDV:= {}
Default	aECF	:= {}	
	
For nX	:= 1 to Len(aRetPDV) 
	aAdd(aECF, aRetPDV[nX] )
	nZ 					:= Len(aECF)
	cAlqInfo			:= aECF[nZ]:cAlqInfo
	cECFInfo			:= aECF[nZ]:cECFInfo
	aECF[nZ]:cAlqInfo	:= {}
	aECF[nZ]:cECFInfo	:= {}
	aECF[nZ]:cImpFisc	:= Substr(aECF[nZ]:cImpFisc, 1, At(" - ",  aECF[nZ]:cImpFisc))
	
	Do While !Empty(cAlqInfo)
		nY := AT("#", cAlqInfo)
		
		If nY > 0
			cTmp := Substr(cAlqInfo, 1, nY-1)
			cAlqInfo := Substr(cAlqInfo, nY+1)
			nY := AT("|", cTmp)
			If nY > 0
				aAdd(aECF[nZ]:cAlqInfo, {Substr(cTmp, 1, nY-1),Substr(cTmp, nY+1) })
			EndIf
		Else
			cAlqInfo := ""
		EndIf
	 EndDo

	Do While !Empty(cECFInfo)
		nY := AT("#", cECFInfo)
		
		If nY > 0
			cTmp := Substr(cECFInfo, 1, nY-1)
			cECFInfo := Substr(cECFInfo, nY+1)
			nY := AT("|",cTmp)
			If nY > 0
				aAdd(aECF[nZ]:cECFInfo, {Substr(cTmp, 1, nY-1),Substr(cTmp, nY+1) })
			EndIf
		Else
			cECFInfo := ""
		EndIf
	 EndDo
Next nX

Return

//--------------------------------------------------------
/*{Protheus.doc}STBGetPDVInfo
Retorna as informações do PDV	
@param1		cTipo - Tipo da Informação
@param2		aECF - Dados da Estação
@author  	Varejo
@version 	P11.8
@since   	15/10/2013
@return  	cRet - Informação 
@obs     
@sample
*/
//--------------------------------------------------------
Static Function STBGetPDVInfo(cTipo, aDados)

Local	cRet 	:= ""  // Retorno da função
Local	nPos	:= ""  // Posição do Campo

Default	cTipo 	:= ""
Default	aDados	:= {}
	
If (nPos := aScan(aDados, { |x| x[1] == cTipo}) ) > 0
	cRet := aDados[nPos][02]
EndIf

Return cRet

//--------------------------------------------------------
/*{Protheus.doc}STDBusDEst
Busca as informações do ECF	
@param1		cECFInfo - String com informações do ECF
@param2		cTipoEcfE - Tipo do ECF
@param3		cModeloE - Modelo do ECF
@param4		cVerSBE - Versão do SB do ECF
@param5		cDtInsSBE - Tipo do SB do ECF
@param6		cHrInsSBE - Hora do SB do ECF
@param7		cIEE - IEE do ECF
@param8		cCGCE - CGC do ECF
@param9		cMarcaEcf - Marca do ECF
@param10	cSerEcf - Serie do ECF
@param11	cPdvEcf - PDV do ECF
@param12	cCodNacEcf - Codigo Nacional do ECF
@param13	cMFAdicEcf - Mf Adicional do ECF
@author  	Varejo
@version 	P11.8
@since   	15/10/2013
@obs     
@sample
*/
//--------------------------------------------------------
Static Function STDBusDEst(	cECFInfo, cTipoEcfE, cModeloE, cVerSBE,; 
							cDtInsSBE, cHrInsSBE, cIEE, cCGCE ,;
							cMarcaEcf, cSerEcf	, cPdvEcf , cCodNacEcf,;
							cMFAdicEcf)
						
Local	nPoS 		:= ""		// Posição do Campo
Local	cTmp 		:= ""		// Variável temporária				
Local	aECFInfo	:= {}		// Informações ECF
Local	nY 			:= ""		// Variavel contadora For(laço de repetição)

Default	cECFInfo	:= ""
Default	cTipoEcfE	:= ""
Default	cModeloE	:= ""
Default	cVerSBE		:= ""
Default	cDtInsSBE	:= ""
Default	cHrInsSBE	:= ""
Default	cIEE		:= ""
Default	cCGCE		:= ""
Default cMarcaEcf	:= ""
Default cSerEcf		:= ""
Default cPdvEcf		:= ""
Default cCodNacEcf	:= ""
Default cMFAdicEcf	:= ""
	
	Do While !Empty(cECFInfo)
		nY := AT("#", cECFInfo)
		
		If nY > 0
			cTmp := Substr(cECFInfo, 1, nY-1)
			cECFInfo := Substr(cECFInfo, nY+1)
			nY := AT("|",cTmp)
			If nY > 0
				aAdd(aECFInfo, {Substr(cTmp, 1, nY-1),Substr(cTmp, nY+1) })
			EndIf
		Else
			cECFInfo := ""
		EndIf
	EndDo	
	
	If ( nPos := aScan(aEcfInfo, {|a| a[1] == "24"}) ) > 0
		cMFAdicEcf := aECFInfo[nPos,2]
	EndIf

	If ( nPos := aScan(aECFInfo, {|a| a[1] == "25"}) ) > 0
		cTipoEcfE := aECFInfo[nPos, 2]
	EndIf
	
	//Modelo do ECF
	If ( nPos := aScan(aECFInfo, {|a| a[1] == "26"}) ) > 0
		cMarcaEcf := aECFInfo[nPos, 2]
	EndIf
	
	// Recupera Modelo do ECF  
	If ( nPos := aScan(aECFInfo, {|a| a[1] == "27"}) ) > 0
		cModeloE := aECFInfo[nPos, 2]
	EndIf	
	
	// Recupera Versão atual do Software Basico do ECF gravada na MF 
	If ( nPos := aScan(aECFInfo, {|a| a[1] == "28"}) ) > 0
		cVerSBE := aECFInfo[nPos, 2]
	EndIf
	
	// Recupera Data de instalacao da versao atual do Software Basico do ECF
	If ( nPos := aScan(aECFInfo, {|a| a[1] == "29"}) ) > 0
		cDtInsSBE := aECFInfo[nPos, 2]
	EndIf
	
	// Recupera Horario de instalacao da versao atual do Software Basico do ECF
	If ( nPos := aScan(aECFInfo, {|a| a[1] == "30"}) ) > 0
		cHrInsSBE := aECFInfo[nPos, 2]
	EndIf
	
	//NUmero do Cadastro Nacional do ECF
	If ( nPos := aScan(aECFInfo, {|a| a[1] == "40"}) ) > 0
		cCodNacEcf := aECFInfo[nPos, 2]
	EndIf
	
	If ( nPos := aScan(aECFInfo, {|a| a[1] == "PDV"}) ) > 0
		cPdvEcf := aECFInfo[nPos, 2]
	EndIf
	
	If ( nPos := aScan(aECFInfo, {|a| a[1] == "SERIE"}) ) > 0
		cSerEcf := aECFInfo[nPos, 2]
	EndIf	
	
	If ( nPos := aScan(aECFInfo, {|a| a[1] == "IE"}) ) > 0
		cIEE := aECFInfo[nPos, 2]
	EndIf
	
	If ( nPos:= aScan(aECFInfo, {|a| a[1] == "CNPJ"}) ) > 0
		cCGCE := aECFInfo[nPos, 2]
	EndIf

Return  


//--------------------------------------------------------
/*{Protheus.doc}STDEstDel
Verifica se existe estação excluída
@author  	Varejo
@version 	P11.8
@since   	15/10/2013
@return  	lRet  - Existe estação excluída 
@obs     
@sample
*/
//--------------------------------------------------------
Static Function STDEstDel() 
 
//Verifica se existe estação excluída
Local	lRet		:= .F.					// Retorno de Processamento 
Local	aArea		:= GetArea() 			// Armazena o Status da tabela atual
Local	aAreaSLG	:= SLG->(GetArea())		// WorkAreaSLG  
Local	cFilSLG		:= xFilial("SLG")			// Filial Cadastro de Estações       
	
SET DELETED OFF    
	SLG->(DbSeek(cFilSLG))
	Do While !lRet .AND. SLG->(!Eof() .AND. LG_FILIAL == cFilSLG) .And. Empty(AllTrim(SLG->LG_PAFMD5))
		lRet := SLG->(Deleted())
		SLG->(DbSkip())		
	EndDo
SET DELETED ON	   

RestArea(aAreaSLG)
RestArea(aArea)
Return lRet 


//--------------------------------------------------------
/*{Protheus.doc}STBVndsId
Relatorio de Vendas Identificadas com CPF/CNPJ
@author  	Varejo
@version 	P11.8
@since   	03/07/2015
@return  	lRet  - Relatorio emitido com sucesso 
@obs     
@sample
*/
//--------------------------------------------------------
Function STBVndsId(dDataIni,dDataFim,cCpfCnpj,lPos)
Local aDados		:= {}
Local lRet			:= .T.

Local cWSServer	:= ""
Local cFile		:= ""
Local cConteudo	:= ""
Local cPath		:= ""
Local cPictVal	:= "@E 99999999999.99"

Local oWs			:= Nil 

Local nHandle		:= -1
Local nI			:= 0	//Contador

Default dDataIni	:= Stod("")
Default dDataFim	:= Stod("")
Default cCpfCnpj	:= ""
Default lPos		:= .F.

If Empty(dDataIni) .Or. Empty(dDataFim)
	If lPos
		STFMessage("STBFMImpECF23", "ALERT", "Selecione o período") //"Selecione o período"
		STFShowMessage("STBFMImpECF23")
	Else
		MsgAlert("Selecione o período") 
	EndIf
	
	lRet := .F.
EndIf

If lRet
	If lPos
		cWSServer	:= AllTrim(STFGetStat("WSSRV"))
		oWS := WsFrtPafEcf():New()
		oWs:_URL := "http://" + cWSServer + "/FRTPAFECF.apw"		
		STFMessage("STBFMImpECF21", "RUN", STR0004 + ' -> LstVndCpf', {||lRet := oWs:LstVndCpf(dDataIni, dDataFim,cEmpAnt,cFilAnt,cCpfCnpj,lHomolPAF)}) //"Executando consulta na retaguarda"
		STFShowMessage("STBFMImpECF21")	
	Else
		cWSServer	:= AllTrim(LjGetStation("WSSRV"))
		oWS			:= WsFrtPafEcf():New()
		oWs:_URL	:= "http://" + cWSServer + "/FRTPAFECF.apw"
		LJMsgRun(STR0004 + '-> LstVndCpf ',,{||lRet := oWs:LstVndCpf(dDataIni, dDataFim,cEmpAnt,cFilAnt,cCpfCnpj,lHomolPAF) }) //"Executando consulta na retaguarda"
	EndIf
EndIf

If (lRet == Nil) .OR. !lRet
	If lPos	
		STFMessage("STBFMImpECF22", "STOP", STR0005 + '-> LstVndCpf ')   //"Erro na execução do WebService"
		STFShowMessage("STBFMImpECF22")
	Else
		MsgAlert(STR0005 + '-> LstVndCpf ')
	EndIf
	lRet := .F.
Else
	aDados := aClone(oWs:oWSLSTVNDCPFRESULT:oWsVndsIdent)
	oWs:RESET()
	oWs := Nil
EndIf

If lRet .And. Len(aDados) > 0
	cFile	:= STBFMGerFile( "VndId", lPOS )
	lRet	:= STBFMGerPath( @cPath )
	
	If lRet	
		nHandle := FCREATE( cPath + cFile, FC_NORMAL )
		
		If nHandle > 0
			cConteudo := PadC(STR0011, 30, "-") + CRLF + CRLF //"MEIOS DE PAGAMENTO"
			cConteudo += STR0012 + DtoC(dDataIni) + STR0013 + DtoC(dDataFim) + CRLF + CRLF //"Periodo Solicitado: de "
			cConteudo += Replicate( "-", 40 ) + CRLF
			
			//Registro "Z1"
			cConteudo := "Z1"							//01 - Tipo de Registro
			cConteudo += PADL( SM0->M0_CGC, 14 )	//02 - CNPJ
			cConteudo += PADR( SM0->M0_INSC, 14 )	//03 - Incricao Estadual
			cConteudo += PADR( SM0->M0_INSCM, 14 )	//04 - Incricao Municipal		
			cConteudo += PADR( SM0->M0_NOMECOM, 50 )	//05 - Razao Social
			cConteudo += CHR(13) + CHR(10)
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			
			//Registro "Z2"
			cConteudo := "Z2"									//01-Tipo do registro
			cConteudo += PADL(_CNPJTOT,14)					//02 - CNPJ da empresa desenvolvedora do PAF-ECF - Totvs
			cConteudo += PADR(Upper(_INSCEST),14)					//03 - Inscricao Estadual da empresa desenvolvedora do PAF-ECF
			cConteudo += PADR(Upper(_INSCMUN),14)					//04 - Inscricao Municipal da empresa desenvolvedora do PAF-ECF
			cConteudo += PADR(Upper(_RAZSOC),50)					//05 - Denominacao da empresa desenvolvedora do PAF-ECF - Razao social
			cConteudo += CHR(13) + CHR(10)
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			
			//Registro "Z3"
			cConteudo := "Z3"										//01-Tipo do registro
			cConteudo += PADR(Upper(STBVerPAFECF("NUMLAUDO")),10)	//02 - Número do Laudo de Análise Funcional
			cConteudo += PADR(Upper("SIGAPAF"),50)						//03 - Nome do aplicativo indicado no Laudo de Análise Técnica
			cConteudo += PADR(Upper(STBVerPAFECF("VERSAOAPLIC")),10)//04 - Versão atual do aplicativo indicado no Laudo de Análise Técnica
			cConteudo += CHR(13) + CHR(10)
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			
			//Registro "Z4"
			//Criar função para buscar dados na retaguarda
			For nI := 1 to Len(aDados)
				cConteudo := "Z4"											//01-Tipo do registro
				cConteudo += PADL(aDados[nI]:cCpfCnpj,14,"0")				//02 - Número do CPF/CNPJ identificado no campo previsto no item 2 do Requsito VIII
				cConteudo += PADL(StrTran(StrTran(AllTrim(Transform(aDados[nI]:nTotalVnd,cPictVal)),","),"."),14,"0")			//03 - Total de vendas no mês, com duas casas decimais, ao CPF/CNPJ indicado no campo 02
				cConteudo += PADR(Dtos(aDados[nI]:dDtFirstS),8)		//04 - Primeiro dia do mes do relatorio
				cConteudo += PADR(Dtos(aDados[nI]:dDtLastS),8)		//05 - Ultimo dia do mes do relatorio
				
				//caso precise validar
				//cConteudo += aDados[nI]:lPafMD5OK
				
				cConteudo += PADR(DtoS(dDatabase),8)					//06 - Data da Geração do Relatorio
				cConteudo += PadR( StrTran(Time(),":",""), 6 )	//07 - Hora da Geração do Relatorio
				cConteudo += CHR(13) + CHR(10)
				FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			Next nI
			
			//Registro "Z9"
			cConteudo := "Z9"									//01-Tipo do registro
			cConteudo += PADL(_CNPJTOT,14)					//02 - CNPJ da empresa desenvolvedora do PAF-ECF - Totvs
			cConteudo += PADR(Upper(_INSCEST),14)			//03 - Inscricao Estadual da empresa desenvolvedora do PAF-ECF
			cConteudo += PADR(AllTrim(StrZero(Len(aDados),6)),6)	//04 - Totalizador do Z4
			cConteudo += CHR(13) + CHR(10)
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			lRet := .T.
		EndIf
	EndIf
EndIf

If nHandle > 0
	FCLOSE( nHandle )
	STBFMSignPaf(cPath + cFile)
EndIf

Return lRet

//-----------------------------------------------------------
/*/
{Protheus.Doc}STWFiscoRedZ()
	
Função para criação do arquivo de informações ao fisco
sobre a Redução Z

@param1 lGeraArquivo: Gera arquivo ?
@param2 lPos		: TotvsPdv?
@param3 dData		: data do arquivo

@author  	Varejo
@version 	P11.8
@since   	10/11/2015
@return  	lRet  - função executada com sucesso 
@obs     
@sample


/*/
//-----------------------------------------------------------
Function STWFiscoRedZ(lGeraArquivo,lPos,dData)
Local cRet		:= ''
Local cFile		:= ''
Local cPath		:= ''
Local cConteudo	:= ''
Local cNumFabEcf:= ''
Local cMFAdic	:= ''
Local cTipoEcf	:= ''
Local cModelEcf	:= ''			
Local cMarcaEcf	:= ''
Local cVerSB	:= ''
Local cModelo	:= ''
Local cDtInsSB	:= ''
Local cHrInsSB	:= ''
Local cCodECF	:= ''
Local cIEECF	:= ''
Local cCnpjECF	:= ''
Local cCodPDV	:= ''
Local cUsuEcf	:= ''
Local cIndex	:= ''
Local cChave	:= ''
Local cPath		:= ''
Local cLocalPath:= ''
Local aDados	:= {}
Local aRet		:= {}

Local nUsuEcf	:= 0
Local nI		:= 0
Local nX		:= 0
Local nIndex	:= 0
Local nHandle	:= 0

Local PLINHA	:= CHR(13) + CHR(10)

Local aArea	:= {}
Local aProdutos:= {}

Default lPos := .F.
Default dData	:= Date()

cFile	:= "FiscoRedZ" + DTOS(dData) + ".TXT"

If lGeraArquivo
	Aadd(aRet,{.F.})
	nHandle := StbFunNme(cFile)
		
	If nHandle > 0
		cConteudo := PADL(_CNPJTOT,14)  + " "//+ PLINHA				//01 - CNPJ da empresa desenvolvedora do PAF-ECF - Totvs
		cConteudo += PADR(Upper(_RAZSOC),50) + " "//+ PLINHA			//02 - Denominacao da empresa desenvolvedora do PAF-ECF - Razao social
		cConteudo += PADR(Upper("SIGAPAF"),50) + " "//+ PLINHA		//03 - Nome do aplicativo indicado no Laudo de Análise Técnica
		cConteudo += PADR(Upper(STBVerPAFECF("VERSAOAPLIC")),10) + " "// + PLINHA //04 - Versão atual do aplicativo indicado no Laudo de Análise Técnica
		cConteudo += PADL( SM0->M0_CGC, 14 ) + " "//+ PLINHA			//05 - CNPJ do estabelecimento do usuario
		cConteudo += PADR( SM0->M0_NOMECOM, 50 ) + " "// + PLINHA	//06 - Razao Social
		cConteudo += PADR( SM0->M0_INSC, 14 ) + PLINHA		//07 - Incricao Estadual		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
		
		DbSelectArea('SLG')
		If Select('SFI') > 0
			aArea := {SFI->(GetArea())}
		Else
			DbSelectArea('SFI')			
		EndIf
		
		If Select('SL2') > 0
			aAdd( aArea , SL2->(GetArea()) )
		Else
			DbSelectArea('SL2')
		EndIf
					
		aAdd(aArea ,SX3->(GetArea()) )
		
		SFI->(DbSetOrder(1)) //FI_FILIAL+DTOS(FI_DTMOVTO)+FI_PDV+FI_NUMREDZ
		SLG->(DbGoTop())
		
		While ! SLG->(Eof())
			cCodPDV := SLG->LG_PDV
				
			STDBusDEst(	AllTrim(SLG->LG_ECFINFO) , @cTipoEcf,@cModelo,@cVerSB,;
						@cDtInsSB, @cHrInsSB, @cIEECF, @cCnpjECF ,;
						@cMarcaEcf, @cNumFabEcf, @cUsuEcf , @cCodECF,;
						@cMfAdic)
		 
			nUsuEcf := Val(cUsuEcf)
		
			cConteudo := PADR( cNumFabEcf , 20 ) + " "				//08 - Numero de Serie
			cConteudo += PADR( cTipoEcf				, 07 ) + " "	// 09 - Tipo de ECF
			cConteudo += PADR( cMarcaEcf			, 20 )  + " "	// 10 - Marca do ECF
			cConteudo += PADR( cModelo			, 20 )  + " " 		// 11 - Modelo do ECF já validado com o PAFMD5
			cConteudo += PADR( StrTran(cVerSB, ".")	, 10 )  + " "	// 12 - Versão atual do Software Basico do ECF gravada na MF
			cConteudo += StrZero(Val(cCodPDV)	, 03 ) + PLINHA 	/// 13 - No. de ordem sequencial do ECF no estabelecimento usuario - Num do PDV
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			
			If SFI->(DbSeek(xFilial("SFI") + DTOS(dData) + PadR(cCodPDV,TamSX3('LG_PDV')[1])))
				cConteudo := PADR( DtoC(SFI->FI_DTMOVTO)	, 20 ) + " "//+ PLINHA	//14 - Data das operações da RedZ
				cConteudo += PADR( SFI->FI_NUMERO			, 20 ) + " "//+ PLINHA	//15 - Numero do contador da RedZ
				cConteudo += PADR( SFI->FI_COO			, 20 ) + " "//+ PLINHA	//16 - Nº do Contador de Ordem de Operação relativo à respectiva Redução Z
				cConteudo += PADR( SFI->FI_CRO			, 20 ) + " "//+ PLINHA	//17 - Nº do Contador de Reinício de Operação relativo à respectiva Redução Z
				cConteudo += StrTran(StrZero(SFI->(FI_VALCON+FI_DESC+FI_CANCEL+FI_ISS),20,2), "." ) + PLINHA	//18 - Valor acumulado no totalizador Venda Bruta Diária relativo à respectiva Redução Z
				cConteudo += PADR( AllTrim(cValToChar(SFI->FI_GTFINAL))	, 50 ) + PLINHA	//19 - Valor acumulado no Totalizador Geral (GT)
				FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
			
				SX3->(DbSetOrder(1))
				SX3->(DbSeek('SFI'))
				
				cIndex	:= CriaTrab(Nil,.F.)
				cChave	:= "L2_FILIAL+L2_SITTRIB"
				IndRegua("SL2",cIndex,cChave,,,)
				DbSelectArea("SL2")
				nIndex  := RetIndex("SL2") 
				SL2->(DbSetIndex( cIndex + OrdBagExt() ))
				SL2->(DbSetOrder( nIndex + 1 ))
			
				cConteudo := ""
				While SX3->(Eof()) .And. (SX3->X3_ARQUIVO == "SFI")
					/*
						20 - Identificação de cada Totalizador Parcial relativo à respectiva Redução Z
						21 - Valor acumulado em cada Totalizador Parcial relativo à respectiva Redução Z
						22 - Relativamente a cada produto ou serviço lançado no Totalizador Parcial do item 1.20
							a) Código do Produto ou Serviço
							b) Unidade de medida relativa ao Código do Produto ou Serviço
							c) Descrição do Produto ou Serviço relativa ao Código do Produto ou Serviço
							d) Quantidade acumulada do Produto ou Serviço cujo valor foi acumulado no Totalizador Parcial respectivo
							e) Valor total líquido do Produto ou Serviço cujo valor foi acumulado no Totalizador Parcial respectivo.					
					*/
					If (Substr(SX3->X3_CAMPO,1,6) == "FI_COD") .And. ;
						SL2->(DbSeek(xFilial("SL2")+&(SX3->X3_CAMPO)))
							
						cConteudo := PADR(SX3->X3_CAMPO + ' '+;
											AllTrim(cValToChar(SFI->(&('FI_BAS'+Substr(SX3->X3_CAMPO,7,Len(SX3->X3_CAMPO)))))), 50 ) + PLINHA
						
						While SL2->(Eof()) .And. (SL2->L2_SITTRIB == &(SX3->X3_CAMPO))
							nX	:= aScan(aProdutos, { |x| AllTrim(x[1]) == AllTrim(SL2->L2_PRODUTO)})
							
							If nX == 0
								aAdd(aProdutos,{SL2->L2_PRODUTO,SL2->L2_UM,SL2->L2_DESCRI,SL2->L2_QUANT,SL2->L2_VLRITEM})
							Else
								aProdutos[nX][4] += SL2->L2_QUANT
								aProdutos[nX][5] += SL2->L2_VLRITEM
							EndIf
							 
							SL2->(DbSkip())						
						EndDo
						FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
						cConteudo := ""
					EndIf					
					
					If (Substr(SX3->X3_CAMPO,1,7) == "FI_ICOD") .And. ;
						SL2->(DbSeek(xFilial("SL2")+&(SX3->X3_CAMPO)))
						
						cConteudo := PADR(SX3->X3_CAMPO + ' '+;
											AllTrim(cValToChar(SFI->(&('FI_BI'+&(SX3->X3_CAMPO))))), 50 ) + PLINHA
						
						While SL2->(Eof()) .And. (SL2->L2_SITTRIB == &(SX3->X3_CAMPO))
							nX	:= aScan(aProdutos, { |x| AllTrim(x[1]) == AllTrim(SL2->L2_PRODUTO)})
							
							If nX == 0
								aAdd(aProdutos,{SL2->L2_PRODUTO,SL2->L2_UM,SL2->L2_DESCRI,SL2->L2_QUANT,SL2->L2_VLRITEM})
							Else
								aProdutos[nX][4] += SL2->L2_QUANT
								aProdutos[nX][5] += SL2->L2_VLRITEM
							EndIf
							 
							SL2->(DbSkip())						
						EndDo
						FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
						cConteudo := ""
					EndIf
				
					For nX := 1 to Len(aProdutos)
						cConteudo +=	aProdutos[nX][1] + ' ' + aProdutos[nX][2] + ' ' + aProdutos[nX][3] + ' ' +;
										AllTrim(cValToChar(aProdutos[nX][4])) + ' ' + AllTrim(cValToChar(aProdutos[nX][5])) + ' ' + PLINHA
					Next nX
				
					SX3->(DbSkip())
					aProdutos := {}
					
					If Len(cConteudo) > 0				
						FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
					EndIf
				EndDo
				
				If nHandle > 0
					FCLOSE( nHandle )
					aRet := {}
					Aadd(aRet,{.T.}) 
				EndIf								
			EndIf
			
			SLG->(DbSkip())
		End
	Else
		aRet := {}
		Aadd(aRet,{.F.})
	EndIf
Else
	If lPos
		STBRemoteExecute(	"STWFiscoRedZ",;
							{.T.,.F.,dData}	,;
							Nil				,;
							.F. 			,;
							@aRet			)
		cPath := STBFMPathSrv(.T.)
	Else
		LjMsgRun("Gerando arquivo de Reducao Z",, { || aRet := FR271CMyCall( "STWFiscoRedZ",{"SFI","SL1","SL2"},.T.,.F.,dData)})
		cPath := LjxPathSrv()
	EndIf
	
	STBFMGerPath( @cLocalPath )
	
	If Len(aRet) > 0 .And. aRet[1][1]
		If lPos			
			STBFMGetFile( cPath,	cFile,	cLocalPath,	cFile,; 
							.T. , .T.)
		Else
			LjxGetFile( cPath,	cFile,	cLocalPath,	cFile,; 
						.T. )
		EndIf
		
		If File(cLocalPath + cFile)
			STBFMSignPaf(cLocalPath + cFile)
			aRet := {}
			Aadd(aRet , .T. )
		EndIf
	Else
		If lPos
			STFMessage("STWFiscoRedZ1", "STOPPOPUP", STR0026 + cLocalPath + cFile)	 //"Não foi possível gerar o arquivo:"
			STFShowMessage("STWFiscoRedZ1")
		Else
			MsgAlert(STR0026 + cLocalPath + cFile)
		EndIf
		aRet := {}
		Aadd(aRet , .F. )
	EndIf
EndIf

For nI:= 1 to Len(aArea)
	RestArea(aArea[nI])
Next nI

Return aRet

//-----------------------------------------------------------
/*/
{Protheus.Doc} STWFisVldEnvio
	
Função para validação do envio do arquivo de informações ao fisco
sobre a Redução Z

@author  	Varejo
@version 	P11.8
@since   	10/11/2015
@return  	lRet  - função executada com sucesso 
@obs     
@sample	
/*/
//-----------------------------------------------------------
Function STWFisVldEnvio(lPos,lEnvia,cTipoArq)
Local cPath	:= ""
Local cFile	:= ""
Local cFileRZ	:= ""
Local cFileES	:= ""
Local cMensagem:= ""

Local lRet		:= .T.
Local lSentOK := .T.
Local lExistF	:= .F.

Local nContRZ	:= 0
Local nContES	:= 0

Local aMenArq	:= {}
Local aFileRZ	:= {}
Local aFileES:= {}

Default lPos	:= .F.
Default lEnvia:= .F.
Default cTipoArq := 'RZ' //'RZ' (Reducao Z) ou 'ES' (Estoque)

STBFMGerPath( @cPath )

cFileRZ	:= "FiscoRedZ" + DTOS(Date()) + ".TXT"
cFileES	:= "FiscoEstoque" + DTOS(Date()) + ".TXT"

If lEnvia

	If cTipoArq == 'RZ'
		aAdd(aMenArq ,{ 'da Redução Z do PAF-ECF' , '' , '' } )
		cFile := cFileRZ
		
	ElseIf cTipoArq == 'ES'
		aAdd(aMenArq ,{ 'do Estoque Mensal do Estabelecimento', '', ''} )
		cFile := cFileES
	EndIf


	lExistF	:= File(cPath + cFile)
	
	//1 - Faz o processo de envio, programa da SEFAZ
	lSentOK := .T. //Não há função para envio no momento	
	
	If lExistF	
		Alert("Arquivo com informações " + aMenArq[1][1] + " transmitido com sucesso")
		
		//2 - Apaga registro de enviou com sucesso
		If lSentOK .And. (FERASE(cPath + cFile) <> -1)
			Alert("Arquivo Eliminado com Sucesso")
		Else
			If !lSentOk
				Alert("Arquivo não enviado")
			Else
				Alert("Arquivo não foi apagado, verifique!")
			EndIf
		EndIf
	Else
		Alert(	"Arquivo " + cFile	+ " não encontrado. Verifique! " + CHR(10) + CHR(13) +;
				"Caminho do arquivo: " + cPath ) 	
	EndIf
Else
	aFileRZ := Directory(cPath + "FiscoRedZ*.TXT")
	aFileES := Directory(cPath + "FiscoEstoque*.TXT")
	If Len(aFileRZ) > 0
		AEVAL( aFileRZ, {|aFileRZ| nContRZ += 1} )
	EndIf
	
	If Len(aFileES) > 0
		AEVAL( aFileES, {|aFileES| nContES += 1} )
	EndIf
	
	If nContRZ > 0		
		If nContRZ <= 9
			cMensagem := "HÁ " + AllTrim(cValToChar(nCont)) + " ARQUIVOS COM INFORMAÇÕES DA REDUÇÃO Z DO PAFECF " +;
						"PENDENTES DE TRANSMISSÃO AO FISCO. O CONTRIBUINTE PODE TRANSMITIR OS ARQUIVOS PELO MENU " +;
						"FISCAL POR MEIO DO COMANDO 'Envio ao FISCO - REDUÇÃO Z' "
						
			If nContRZ >= 5 .And. nContRZ <= 8 
				cMensagem += CHR(10) + CHR(13) + "VERIFIQUE COM O FORNECEDOR DO PROGRAMA A SOLUÇÃO DA PENDÊNCIA."
			EndIf

			If nContRZ == 9 
				cMensagem += CHR(10) + CHR(13) + "A PARTIR DA 10ª TRANSMISSÃO PENDENTE, O SEU PROGRAMA SERÁ BLOQUEADO" +;
								"E SOMENTE SERÁ LIBERADO APÓS TODAS AS TRANSMISSÕES SEREM REALIZADAS. VERIFIQUE URGENTEMENTE "+;
								" COM O FORNECEDOR DO PROGRAMA A SOLUÇÃO DA PENDÊNCIA."
			EndIf
		
		Else
			cMensagem := "Atenção seu PDV não pode efetuar vendas devido a pendencia de " + AllTrim(cValToChar(nContRZ)) + " transmissões "+;
					" do arquivo de informações ao fisco sobre a Redução Z ." +CHR(10) +CHR(13) +;
					" Somente será permitido acesso ao Menu Fiscal para efetuar o envio das informações."
			lRet := .F.	 
		EndIf

		Alert(cMensagem)
	EndIf
	
	
	If nContES > 0
		If nContES <= 9
			cMensagem := "HÁ UM ARQUIVOS COM INFORMAÇÕES DO ESTOQUE MENSAL DO ESTABELECIMENTO " +;
						"PENDENTE DE TRANSMISSÃO AO FISCO. O CONTRIBUINTE PODE TRANSMITIR OS ARQUIVOS PELO MENU " +;
						"FISCAL POR MEIO DO COMANDO 'Envio ao FISCO - ESTOQUE' "
		EndIf
		
		If nContRZ >= 10 
			cMensagem += CHR(10) + CHR(13) + "VERIFIQUE COM O FORNECEDOR DO PROGRAMA A SOLUÇÃO DA PENDÊNCIA"
		EndIf
		
		Alert(cMensagem)
	EndIf
EndIf

Return lRet

//-------------------------------------------------
/*/
{Protheus.doc}StbFunNme

Função que cria o arquivo na pasta de instalação

@Param1 cFile - nome do arquivo
@author  	Varejo
@version 	P11.8
@since   	10/11/2015
@return  	lRet  - função executada com sucesso 
@obs     
@sample
/*/
//--------------------------------------------------
Function StbFunNme(cFile)
Local	nHandle	:= -1				// Handle do Arquivo
Local	cPath		:= ""    			// Variavel contendo o caminho para os arquivos do PAF-ECF
Local	lRet		:= .T.

Default cFile		:= ""

cPath := LjxGetPath()[1]

If lRet
	If File(cPath + cFile)
		FErase(cPath + cFile)
	EndIf
	
	nHandle := FCREATE(cPath + cFile, 0 )
	
	If nHandle <= 0
		Conout( "Erro ao criar arquivo " + cFile) //"Erro ao criar o arquivo "
	Else
		cFile := cPath + cFile
	EndIf
EndIf
		
Return nHandle

//-----------------------------------------------------------
/*/
{Protheus.doc} STWFiscoEstMen()
	
Função para criação do arquivo de informações ao fisco
sobre o Estoque Mensal

@author  	Varejo
@version 	P11.8
@since   	10/11/2015
@return  	lRet  - função executada com sucesso 
@obs     
@sample
	
/*/
//-----------------------------------------------------------
Function STWFiscoEstMen(lGeraArquivo,lPos,dData)
Local cFile		:= ''
Local cPath		:= ''
Local cLocalPath:= ''
Local cConteudo	:= ''
Local nX		:= 0
Local nHandle	:= 0
Local PLINHA	:= CHR(13) + CHR(10)
Local lRet		:= .F.
Local aRet		:= {}
Local aArea		:= {}
Local aSb		:= {}
Local cLOCPAD := ""
Local nALIQISS:= 0 
Local nPICM	:= 0 

Default	lGeraArquivo:= .F.
Default lPos		:= .F.
Default dData		:= Date()

cFile	:= "FiscoEstoque" + DTOS(dData) + ".TXT"

If lGeraArquivo
	nHandle := StbFunNme(cFile)
			
	If nHandle > 0
		cConteudo := PADL(_CNPJTOT,14) + PLINHA				//01 - CNPJ da empresa desenvolvedora do PAF-ECF - Totvs
		cConteudo += PADR(Upper(_RAZSOC),50)+ PLINHA			//02 - Denominacao da empresa desenvolvedora do PAF-ECF - Razao social
		cConteudo += PADR(Upper("SIGAPAF"),50)+ PLINHA		//03 - Nome do aplicativo indicado no Laudo de Análise Técnica
		cConteudo += PADR(Upper(STBVerPAFECF("VERSAOAPLIC")),10) + PLINHA //04 - Versão atual do aplicativo indicado no Laudo de Análise Técnica
		cConteudo += PADL( SM0->M0_CGC, 14 )+ PLINHA			//05 - CNPJ do estabelecimento do usuario
		cConteudo += PADR( SM0->M0_NOMECOM, 50 ) + PLINHA	//06 - Razao Social
		cConteudo += PADR( DtoS(Date())		, 08 ) + PLINHA		//07 - Data do Estoque		
		FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
		
		DbSelectArea('SB1')
		DbSelectArea('SB2')
		DbSelectArea('SB0')
		aAdd( aArea , SB1->(GetArea()))
		aAdd( aArea , SB0->(GetArea()))
		
		SB1->(DbSetOrder(1))
		SB1->(DbSeek(xFilial('SB1')))
		
		While !SB1->(Eof())
			cConteudo := PADR( SB1->B1_COD , 20 ) + PLINHA	//8-Código da mercadoria ou produto cadastrado na tabela a que se refere o requisito XIII
			cConteudo += PADR( SB1->B1_COD , 20 ) + PLINHA	//9-Código da mercadoria ou produto utilizado para preencher o campo Código do Item do registro 0200
			cConteudo += PADR( SB1->B1_DESC , 50 ) + PLINHA	//10-Descrição da mercadoria ou produto cadastrado na tabela a que se refere o requisito XIII
			cConteudo += PADR( SB1->B1_UM , 2 ) + PLINHA		//11 - Unidade de medida cadastrada na tabela a que se refere o requisito XIII
			
			cConteudo += PADR( AllTrim(cValToChar(LjGetB0Prv(SB1->B1_COD, cTabPreco))) , 20 ) + PLINHA	//12 - Valor unitário da mercadoria
			
			nALIQISS := RetFldProd(SB1->B1_COD,"B1_ALIQISS") 
			nALIQISS := Iif(Empty(nALIQISS), SB1->B1_ALIQISS, nALIQISS)
			nPICM	  := RetFldProd(SB1->B1_COD,"B1_PICM") 
			nPICM	  := Iif(Empty(nPICM), SB1->B1_PICM, nPICM)
			
			If nPICM > 0
				cConteudo += PADR( "T" + AllTrim(Transform(nPICM,"@E 9999")) , 5 ) + PLINHA	//13 - Situação Tributaria do Item	
			ElseIf nALIQISS > 0
				cConteudo += PADR( "S" + AllTrim(Transform(nALIQISS,"@E 9999")) , 5 ) + PLINHA	//13 - Situação Tributaria do Item
			//ElseIf.....
			//Validar se tem substituição, se é não tributado, etc... 	
			EndIf
			
			
			cConteudo += PADR( SB1->B1_IAT, 1 ) + PLINHA	 //14 - Indicador de Arredondamento ou Truncamento (IA) correspondente à mercadoria, devendo ser utilizado o indicador 'A' para arredondamento ou 'T' para truncamento
			cConteudo += PADR( SB1->B1_IPPT , 1 ) + PLINHA //15 - Indicador de Produção Própria ou de Terceiro (IPPT) correspondente à mercadoria, devendo ser utilizado o indicador 'P' para mercadoria manufaturada pelo próprio contribuinte usuário, ou 'T' para mercadoria manufaturada por terceiros
							
			aSb := {}
			cLOCPAD		:= RetFldProd(SB1->B1_COD,"B1_LOCPAD") 
			cLOCPAD := Iif(Empty(cLOCPAD), SB1->B1_LOCPAD, cLOCPAD)
			Aadd( aSb , {SB1->B1_COD , cLOCPAD, "" , "" } )
			aRet := LjConPrEst( aSb )
	   		
	   		If aSb[1][3] >= 0
	   			cConteudo += PADR( '+', 1 ) + PLINHA	// 16 - Informação de estoque positivo (+) ou negativo (-)	
	   		Else
	   			cConteudo += PADR( '-', 1 ) + PLINHA	// 16 - Informação de estoque positivo (+) ou negativo (-)
	   		EndIf
			
			cConteudo += StrTran(StrZero( aSb[1][3] , 14, 3),'.',"") + PLINHA	// 17 - Quantidade da mercadoria ou produto constante no estoque, com três casas decimais
			
			SB1->(DbSkip())
			FWRITE( nHandle, cConteudo, LEN( cConteudo ) )
		End

		FCLOSE( nHandle )
		For nX := 1 to Len(aArea)
			RestArea(aArea[nX])
		Next nX
		
		Aadd(aRet, {.T.})
	Else
		AAdd(aRet,{.F.})
	EndIf
Else
	If lPos
		STBRemoteExecute(	"STWFiscoEstMen",;
							{.T.,.F.,dData}	,;
							Nil				,;
							.F. 			,;
							@aRet			)
		cPath := STBFMPathSrv(.T.)
	Else
		LjMsgRun("Gerando arquivo de Estoque",, { || aRet := FR271CMyCall( "STWFiscoEstMen",{"SB1","SB0","SB2"},.T.,.F.,dData)})
		cPath := LjxPathSrv()
	EndIf
	
	STBFMGerPath( @cLocalPath )
	
	If Len(aRet) > 0 .And. aRet[1][1]
		If lPos			
			STBFMGetFile( cPath,	cFile,	cLocalPath,	cFile,; 
							.T. , .T.)
		Else
			LjxGetFile( cPath,	cFile,	cLocalPath,	cFile,; 
						.T. )
		EndIf
		
		If File(cLocalPath + cFile)
			STBFMSignPaf(cLocalPath + cFile)
			aRet := {}
			Aadd(aRet , .T. )
		EndIf
	Else
		If lPos
			STFMessage("STWFiscoEstMen1", "STOPPOPUP", STR0026 + cLocalPath + cFile)	 //"Não foi possível gerar o arquivo:"
			STFShowMessage("STWFiscoEstMen1")
		Else
			MsgAlert(STR0026 + cLocalPath + cFile)
		EndIf
		aRet := {}
		Aadd(aRet , .F. )
	EndIf
EndIf

Return aRet
  
//------------------------------------------
/*/
{Protheus.Doc} AjstPAFECF

Ajusta valores que precisam estar preenchidos para a geração 
dos registros do PAF-ECF

@author  	Varejo
@version 	P11.8
@since   	10/11/2015
@return  	
@obs     
@sample

/*/
//--------------------------------------------
Function AjstPAFECF(lPos)

Default lPos	:= FindFunction("STFIsPOS") .AND. STFIsPOS()

If lAjstInfos == NIL
	aDadosEcf := {}
	If  lPos
		STFMessage("AjstPAFECF1", "RUN", "Ajustando Informações do PDV" , { || STBDadosEcf(lPOS) } )
		STFShowMessage("AjstPAFECF1") 
	Else
		LJMsgRun("Ajustando Informações do PDV",,{|| STBDadosEcf(lPOS) })
	EndIf

	lAjstInfos := .T.
EndIf

Return lAjstInfos

//------------------------------------------------------------------------
/*/
{Protheus.doc}	SetStat

Altera os dados da estação (SLG)

@author  	Varejo
@version 	P11.8
@since   	10/11/2015
@return  	lRet  - função executada com sucesso 
@obs     
@sample

/*/
//-------------------------------------------------------------------------
Function SetStat(cFilStation, cCodigo , aCampos)

Local aArea		:= {}
Local lSet		:= .T. //Retorno da função
Local nI		:= 0	

If Select("SLG") > 0
	aArea := SLG->(GetArea())
Else
	DbSelectArea("SLG")
EndIf
                                     
SLG->(DbSetOrder(1))
Conout('SetStat - Inicio')
Conout('SetStat -> Pesquisa : ' + cFilStation + cCodigo )
If SLG->(DbSeek( cFilStation + cCodigo))
	Conout('SetStat - Estação encontrada')	
	RecLock("SLG", .F.)		
	For nI := 1 To Len(aCampos)
		FieldPut( FieldPos( If(! Left(aCampos[nI, 1],3) == "LG_","LG_","") + aCampos[nI, 1]), aCampos[nI, 2])
		Conout('Campo Alterado : ' + aCampos[nI, 1])			
	Next nI
	SLG->(MsUnLock())
	Conout('SetStat - OK')
Else
	lSet := .F.
	Conout('SetStat - Inconsistência')
EndIf

If Len(aArea) > 0
	RestArea(aArea)
EndIf

Conout('SetStat - Fim')

Return lSet

//--------------------------------------------------------------
/*/
{Protheus.doc} Função AtuSerPDV

atualiza a série do PDV caso não esteja preenchida
@author  	Varejo
@version 	P11.8
@since   	10/11/2015
@return  	lRet  - função executada com sucesso 
@obs     
@sample

/*/
//---------------------------------------------------------------
Function AtuSerPDV()
Local nI
Local nX
Local nZ
Local cAux,cAux2,cAux3 := ""
Local lL1PafMd5 := .F.
Local lL2PafMd5 := .F.
Local lL4PafMd5 := .F.
Local lAtuMD5		:= .F.

DbSelectArea('SLG')
DbSelectArea('SL1')
DbSelectArea('SL2')
DbSelectArea('SL4')
SLG->(dbSetOrder(1))
SL1->(dbSetOrder(8))
SL2->(dbSetOrder(1))
SL4->(dbSetOrder(1))

lL1PafMd5 := SL1->(FieldPos('L1_PAFMD5')) > 0
lL2PafMd5 := SL2->(FieldPos('L2_PAFMD5')) > 0
lL4PafMd5 := SL4->(FieldPos('L4_PAFMD5')) > 0
lAtuMD5 := FindFunction('LjxPafMD5')

SLG->(dbGoTop())

While !SLG->(Eof()) 
	If SL1->(DbSeek(xFilial('SLG')+SLG->LG_PDV)) .And. (AllTrim(SL1->L1_SERIE) == AllTrim(SLG->LG_SERIE)) .And.;
		!Empty(AllTrim(SLG->LG_SERPDV))
		
		cAux := AllTrim(SLG->LG_SERPDV)
		
		While !SL1->(Eof()) .And. SL1->(L1_FILIAL+L1_PDV) == xFilial('SLG')+SLG->LG_PDV .And. Empty(AllTrim(SL1->L1_SERPDV)) 	

			RecLock('SL1',.F.)
			Replace L1_SERPDV With cAux
			/*If lL1PafMd5 .And. lAtuMD5
				Replace L1_PAFMD5 with LjxPafMD5("SL1")
			EndIf*/
			SL1->(MsUnlock())
			
			If SL2->(DbSeek(SL1->L1_FILIAL+SL1->L1_NUM))
				While !SL2->(Eof()) .And. (SL2->L2_FILIAL+SL2->L2_NUM) == (SL1->L1_FILIAL+SL1->L1_NUM) .And. Empty(AllTrim(SL2->L2_SERPDV))
					RecLock('SL2',.F.)
					Replace L2_SERPDV With cAux
					/*If lL2PafMd5 .And. lAtuMD5
						Replace L2_PAFMD5 with LjxPafMD5("SL2")
					EndIf*/
					SL2->(MsUnlock())
							
					SL2->(DbSkip())
				End
			EndIf
			
			If SL4->(DbSeek(SL1->L1_FILIAL+SL1->L1_NUM))
				While !SL4->(Eof()) .And. (SL4->(L4_FILIAL+L4_NUM)) == (SL1->(L1_FILIAL+L1_NUM)) .And. Empty(AllTrim(SL4->L4_SERPDV))
					RecLock('SL4',.F.)
					Replace L4_SERPDV With cAux
					/*If lL4PafMd5 .And. lAtuMD5
						Replace L4_PAFMD5 with LjxPafMD5("SL4")
					EndIf*/
					SL4->(MsUnlock())
							
					SL4->(DbSkip())
				End
			EndIf
			
			SL1->(DbSkip())
		End
	EndIf
	SLG->(DbSkip())
End

Return 

//-----------------------------------------------------
/*/
{protheus.doc}StbVldE2Paf

Valida qual ECF emitiu a Redução Z 
@author  	Varejo
@version 	P11.8
@since   	10/11/2015
@return  	lRet  - função executada com sucesso 
@obs     
@sample

/*/
//------------------------------------------------------
Function StbVldE2Paf(lTotvsPDV,lConsulta,cFilSLG,dData)
Local lEmiteE2:= .F.
Local lAchou	:= .F.
Local aRet		:= {}
Local cRet		:= ""
Local cSeriePDV := ""
Local cSerieRet := ""

If lConsulta
	If AliasInDic('MDZ')
		DbSelectArea("MDZ")
		MDZ->(DbSetOrder(1))
		If MDZ->(DbSeek(cFilSLG+DtoS(dData)))
			While MDZ->(!Eof()) .And. !lAchou
				If MDZ->MDZ_SIMBOL == "RP"
					cRet	:= MDZ->MDZ_SERPDV //Retorna a série do PDV que emitiu a primeira RedZ 
					lAchou := .T.
				EndIf
				MDZ->(DbSkip())
			End
		EndIf
	EndIf
	
	Aadd(aRet, {lAchou , cRet } )
Else
	If lTotvsPDV
		lRet := STBRemoteExecute("StbVldE2Paf", {lTotvsPDV,.T.,xFilial('SLG'),dDatabase}, NIL, .F.,;
									@aRet)
		
		cSeriePDV := STFGetStation("SERPDV")	
	Else
		
		aRet := FR271CMyCall("StbVldE2Paf",{"SLG","MDZ"},lTotvsPDV,.T.,;
								xFilial('SLG'),dDataBase)
		
		cSeriePDV := LjGetStation("SERPDV")
	EndIf
	
	If ValType(aRet) == "A" .And. Len(aRet) > 0 .And. ValType(aRet[1]) == "A"
		cSerieRet := aRet[1][2]
	Else
		lRet := .F.
	EndIf
	Conout('StbVldE2Paf -> Serie Ret:' + cSerieRet +' - Serie PDV: ' + cSeriePDV)
	lEmiteE2:=  (AllTrim(cSerieRet) == AllTrim(cSeriePDV))		
	aRet	:= {}
	Aadd( aRet , lEmiteE2 )
EndIf

Return  aRet

//--------------------------------------------------------
/*/
{Protheus.doc}StbVldE3Paf
Função para validar a alteração do E3 

@author  	Varejo
@version 	P11.8
@since   	10/11/2015
@return  	lRet  - função executada com sucesso 
@obs     
@sample
/*/
//--------------------------------------------------------
Function StbVldE3Paf(	lTotvsPDV, lPesquisa,cFilSL1, dData,; 
						cSeriePDV,cMFAdic,cTipoEcf,cMarcaEcf,;
						cModelEcf, cDtEmissao, cHrEmissao) 
Local cAux			:= ""
Local cMD5			:= ""
Local cLGPafMd5		:= ""
Local lRet 			:= .T.
Local aRet			:= {}

//Variaveis da RET
Local cRetTipoEcfE	:= ""
Local cRetModeloE	:= ""
Local cRetVerSBE	:= ""
Local cRetDtInsSBE	:= ""
Local cRetHrInsSBE	:= ""
Local cRetIEE		:= ""
Local cRetCGCE		:= ""
Local cRetMarcaEcf	:= ""
Local cRetSerEcf	:= ""
Local cRetPdvEcf 	:= ""
Local cRetCodNacEcf	:= ""
Local cRetMFAdicEcf	:= ""

Default lTotvsPDV	:= .F.
Default lPesquisa	:= .F.
Default cFilSL1		:= xFilial('SL1')
Default cSeriePDV	:= ""
Default	cMFAdic		:= ""
Default cTipoEcf	:= ""
Default cMarcaEcf	:= ""
Default cModelEcf	:= ""
Default cDtEmissao	:= "" 
Default cHrEmissao	:= ""


/*
Para fazer as validações caso haja alteração do banco altere os dados
do campo LG_ECFINFO
*/
If lPesquisa
	DbSelectArea('SL1')
	DbSelectArea('SF2')
	DbSelectArea('SLG')
	SL1->(DbSetOrder(4)) //Filial + Data Emissao
	SF2->(DbSetOrder(1))
	If SL1->(DbSeek(cFilSL1 +Dtos(dData))) 
		cAux	:= AllTrim(LjPesqPdv( SL1->L1_PDV , SL1->L1_SERIE , "LG_ECFINFO"))
		cMD5	:= AllTrim(MD5(cAux+AllTrim(LjPesqPdv( SL1->L1_PDV , SL1->L1_SERIE , "LG_IMPFISC")),2))
		cLGPafMd5 := AllTrim(LjPesqPdv( SL1->L1_PDV , SL1->L1_SERIE , "LG_PAFMD5"))
		
		/*Para validar a alteração da data pego um campo diferente de L1_EMISSAO, pois
		o registro será encontrado mas não será validado devido a diferença de data*/
		If SF2->(DbSeek(cFilSL1+SL1->L1_DOC+SL1->L1_SERIE))		
			Aadd(aRet, {AllTrim(cAux), Dtos(SL1->L1_EMISSAO) , Dtos(SL1->L1_DTLIM) , StrTran(SL1->L1_HORA,":") , StrTran(SF2->F2_HORA,":") , cMD5, cLGPafMd5})
		Else
			Aadd(aRet, {AllTrim(cAux), Dtos(SL1->L1_EMISSAO) , Dtos(SL1->L1_DTLIM) , StrTran(SL1->L1_HORA,":") , StrTran(Time(),":")		, cMD5 , cLGPafMd5})
		EndIf
	EndIf	
Else
	//Faz Conexao RPC e retorna a pesquisa da primeira venda do dia
	If lTotvsPDV
		lRet := STBRemoteExecute("StbVldE3Paf", {.T.,.T.,xFilial('SLG'),dDatabase}, NIL, .F.,;
									@aRet)
	Else
		aRet := FR271CMyCall("StbVldE3Paf",{"SLG","SL1","SF2"},.F.,.T.,;
								xFilial('SLG'),dDataBase)
	EndIf
	
	If Len(aRet) > 0		
		If (aRet[1][6] <> aRet[1][7]) .Or. (aRet[1][2] <> aRet[1][3]) .Or. (aRet[1][4] <> SubStr(aRet[1][5],1,4))
			lRet := .F.
			
			STDBusDEst(			aRet[1][1]	, @cRetTipoEcfE, @cRetModeloE, @cRetVerSBE,; 
								@cRetDtInsSBE, @cRetHrInsSBE, @cRetIEE, @cRetCGCE ,;
								@cRetMarcaEcf, @cRetSerEcf  , @cRetPdvEcf , @cRetCodNacEcf,;
								@cRetMFAdicEcf)
							
			cSeriePDV	:= cRetSerEcf			
			cMFAdic		:= cRetMFAdicEcf
			cTipoEcf	:= cRetTipoEcfE
			cMarcaEcf	:= cRetMarcaEcf
			cModelEcf	:= cRetModeloE
			cDtEmissao	:= aRet[1][2]
			cHrEmissao	:= aRet[1][4]
			/*
			STDBusDEst(			cAux	, cPdvTipoEcfE, cPdvModeloE, cPdvVerSBE,; 
								cPdvDtInsSBE, cPdvHrInsSBE, cPdvIEE, cPdvCGCE ,;
								cPdvMarcaEcf, cPdvSerEcf	, cPdvPdvEcf , cPdvCodNacEcf,
								cPdvMFAdicEcf)*/
		Else
			lRet := .T.
		EndIf
	Else
		//Se retornar array vazio está OK também
		lRet := .T.
	EndIf
	
	Aadd(aRet,lRet)
EndIf

Return aRet

//--------------------------------------------------------
/*{Protheus.doc}StbVldTab
Função para validação das tabelas do registro do PAF

@author  	Varejo
@version 	P11.8
@since   	16/11/2015
@return  	lRet  - função executada com sucesso 
@obs     
@sample
*/
//--------------------------------------------------------
Function StbVldTab()
Local lRet	:= .F.
Local nX	:= 0
Local aRet	:= {}
Local cMsg	:= ""

If FindFunction("LstTabPaf")
	Conout('LstTabPaf -> Consultando Tabelas...')

	If lTotvsPDV
		STBRemoteExecute("LstTabPaf",Nil,Nil,.F.,@aRet)
	Else
		LJMsgRun("Consultando dados....",,{||aRet := FR271CMyCall("LstTabPaf",Nil) })
	EndIf

	If ValType(aRet) == "A" .And. Len(aRet) > 0 .And. ValType(aRet[1]) == "A"
		lRet := .T.
	EndIf

	If lRet
		For nX := 1 to Len(aRet)
			If !aRet[nX][1]
				cMsg += aRet[nX][2] + ','
			EndIf
		Next nX
		
		If !Empty(cMsg)
			cMsg := Substr(cMsg,1,Len(cMsg)-1)
			cMsg := "Tabelas não encontradas -> " + cMsg + ". Não será possível gerar arquivo" +CHR(10)+Chr(13)
			cMsg += " Aplique os Updates : UPDLOJ72,UPDLO127,UPDSIGAFIS" 
			
			If lTotvsPDV
				STFMessage("StbVldTab1", "ALERT", cMsg)
				STFShowMessage("StbVldTab1")
			Else
				MsgInfo(cMsg,"Tabelas não encontradas")
			EndIf
			
			If FindFunction("LjGrvLog")
				LjGrvLog("StbVldTab",cMsg,NIL)
			Endif
		EndIf
	EndIf
EndIf

lRet := Empty(AllTrim(cMsg))

Return lRet

//--------------------------------------------------------
/*/{Protheus.doc}StbVldArq
Função para validação dos dados do registro do PAF

@author  	Varejo
@version 	P11.8
@since   	10/11/2015
@return  	lRet  - função executada com sucesso 
@obs     
@sample
/*/
//--------------------------------------------------------
Function StbVldArq(dDataIni, dDataFim)
Local aRet	:= {}
Local aMsg	:= {} 
Local nX	:= 0
Local cMsg	:= ""
Local lRet	:= .T.

If FindFunction("LstSumReg")
	Conout('StbVldArq -> Consultando dados...')

	If lTotvsPDV
		STBRemoteExecute(	"LstSumReg"		,;
							{dDataIni, dDataFim},;
							Nil				,;
							.F. 			,;
							@aRet)
	Else
		LJMsgRun("Consultando dados....",,{||aRet := FR271CMyCall( "LstSumReg",{"SL1","SL2","SL4","SLX","MDZ","SFI"},dDataIni, dDataFim) })
	EndIf

	If ValType(aRet) == "A" .And. Len(aRet) > 0 .And. ValType(aRet[1]) == "A"
		aMsg := aRet
		lRet := .T.
	Else
		lRet := .F.
	EndIf

	If lRet
		For nX := 1 to Len(aMsg)
			cMsg += "ECF Série " + aMsg[nX][4] + ' PDV ' + aMsg[nX][3] + aMsg[nX][2] + " no dia " + Dtoc(aMsg[nX][1]) + CHR(10) + CHR(13)	
		Next nX

		If lTotvsPDV
			STFMessage("StbVldArq01", "ALERT", cMsg)
			STFShowMessage("StbVldArq01")
		Else
			MsgInfo(cMsg,"Dados da Inconsistência")
		EndIf
		
		If FindFunction("LjGrvLog")
			LjGrvLog("StbVldArq",cMsg,NIL)
		Endif
	EndIf
EndIf

lRet := Empty(AllTrim(cMsg))

Return lRet